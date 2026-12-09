#!/usr/bin/env bash
# find-highlights.sh - rank candidate highlight moments in a gameplay recording.
#
# Signals (ffmpeg only, no Python needed):
#   audio  EBU R128 momentary loudness (400 ms window), max per bin
#   scene  scdet scene-change score per frame, max per bin (cuts, flashes, big motion)
#   events optional game event log: lines "seconds [weight]" (the strongest signal when you have it)
#
# Each signal is turned into a robust z-score against the whole recording (median and MAD),
# negatives are clipped to 0 because only peaks matter, and the weighted sum is smoothed with a
# moving max. Peaks are picked greedily, best first, at least --gap seconds apart.
#
# Output: tab-separated table on stdout, best first:
#   rank  peak_s  clip_start_s  clip_end_s  score  audio_z  scene_z  event  peak_hms
# Feed the start/end straight into make-vertical.sh -s/-e or an ffmpeg cut.

set -euo pipefail

usage() {
  cat <<'EOF'
Usage: find-highlights.sh [options] VIDEO

Options:
  -n N        number of candidates to output (default 10)
  -g SECONDS  minimum gap between candidates (default 10)
  -b SECONDS  bin size for scoring (default 0.5)
  -p SECONDS  pre-roll before the peak, where the cause usually sits (default 6)
  -a SECONDS  tail after the peak, for the payoff and reaction (default 3)
  -A WEIGHT   weight of the audio signal (default 2)
  -S WEIGHT   weight of the scene/motion signal (default 1)
  -E FILE     game event log: one event per line, "seconds [weight]"; '#' lines ignored
  -W WEIGHT   weight of event log entries (default 3)
  -t INDEX    audio stream index to analyse, e.g. 1 for a separate mic track (default 0)
  -c FILE     also write a contact sheet PNG (one frame per candidate, at its peak)
  -h          show this help

Examples:
  find-highlights.sh session.mkv
  find-highlights.sh -n 20 -g 15 -c sheet.png session.mp4
  find-highlights.sh -t 1 -E events.tsv session.mkv     # mic on track 2, game event log

Tips: analyse the game-audio track without music, or the mic track for human reactions.
Loud is not always interesting; always watch the candidates before cutting.
EOF
}

die() { echo "find-highlights: $*" >&2; exit 1; }

top_n=10; gap=10; bin=0.5; pre=6; post=3
w_audio=2; w_scene=1; w_event=3
events_file=""; audio_index=0; sheet=""

while getopts ":n:g:b:p:a:A:S:E:W:t:c:h" opt; do
  case "$opt" in
    n) top_n="$OPTARG" ;;
    g) gap="$OPTARG" ;;
    b) bin="$OPTARG" ;;
    p) pre="$OPTARG" ;;
    a) post="$OPTARG" ;;
    A) w_audio="$OPTARG" ;;
    S) w_scene="$OPTARG" ;;
    E) events_file="$OPTARG" ;;
    W) w_event="$OPTARG" ;;
    t) audio_index="$OPTARG" ;;
    c) sheet="$OPTARG" ;;
    h) usage; exit 0 ;;
    :) die "option -$OPTARG needs a value (see -h)" ;;
    *) die "unknown option -$OPTARG (see -h)" ;;
  esac
done
shift $((OPTIND - 1))
[ $# -eq 1 ] || { usage >&2; exit 2; }
video="$1"

command -v ffmpeg >/dev/null || die "ffmpeg not found"
command -v ffprobe >/dev/null || die "ffprobe not found"
[ -f "$video" ] || die "no such file: $video"
if [ -n "$events_file" ] && [ ! -f "$events_file" ]; then die "no such event log: $events_file"; fi

tmp="$(mktemp -d "${TMPDIR:-/tmp}/highlights.XXXXXX")"
trap 'rm -rf "$tmp"' EXIT

duration="$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$video")"
[ -n "$duration" ] && [ "$duration" != "N/A" ] || die "could not read duration of $video"

has_audio="$(ffprobe -v error -select_streams "a:$audio_index" -show_entries stream=index -of csv=p=0 "$video" || true)"
has_video="$(ffprobe -v error -select_streams v:0 -show_entries stream=index -of csv=p=0 "$video" || true)"

# 1. Audio: momentary loudness, printed ten times a second as "pts_time:T" + "lavfi.r128.M=V".
: > "$tmp/audio.tsv"
if [ -n "$has_audio" ]; then
  echo "find-highlights: measuring loudness..." >&2
  ffmpeg -hide_banner -nostats -loglevel error -i "$video" -map "0:a:$audio_index" \
    -af "ebur128=metadata=1,ametadata=mode=print:key=lavfi.r128.M:file=$tmp/loud.txt" -f null -
  # Silence reads as about -120 LUFS; floor at -70 so it does not dominate the statistics.
  awk -v bin="$bin" '
    /pts_time:/ { for (i = 1; i <= NF; i++) if ($i ~ /^pts_time:/) { t = substr($i, 10) + 0 } }
    /lavfi\.r128\.M=/ {
      v = substr($0, index($0, "=") + 1) + 0; if (v < -70) v = -70
      b = int(t / bin); if (!(b in m) || v > m[b]) m[b] = v
    }
    END { for (b in m) print b "\t" m[b] }' "$tmp/loud.txt" > "$tmp/audio.tsv"
else
  echo "find-highlights: no audio stream a:$audio_index, using video only" >&2
fi

# 2. Video: scdet score (0-100) per frame. threshold=100 keeps it from flagging, we only want the score.
: > "$tmp/scene.tsv"
if [ -n "$has_video" ]; then
  echo "find-highlights: measuring scene change..." >&2
  ffmpeg -hide_banner -nostats -loglevel error -i "$video" -map 0:v:0 \
    -vf "scale=480:-2,scdet=threshold=100,metadata=mode=print:key=lavfi.scd.score:file=$tmp/sc.txt" -f null -
  awk -v bin="$bin" '
    /pts_time:/ { for (i = 1; i <= NF; i++) if ($i ~ /^pts_time:/) { t = substr($i, 10) + 0 } }
    /lavfi\.scd\.score=/ {
      v = substr($0, index($0, "=") + 1) + 0
      b = int(t / bin); if (!(b in m) || v > m[b]) m[b] = v
    }
    END { for (b in m) print b "\t" m[b] }' "$tmp/sc.txt" > "$tmp/scene.tsv"
fi

# 3. Events: sum of weights per bin.
: > "$tmp/events.tsv"
if [ -n "$events_file" ]; then
  awk -v bin="$bin" '
    /^[[:space:]]*#/ || NF == 0 { next }
    { w = (NF >= 2) ? $2 + 0 : 1; e[int(($1 + 0) / bin)] += w }
    END { for (b in e) print b "\t" e[b] }' "$events_file" > "$tmp/events.tsv"
fi

# Median and MAD of column 2 of a file, printed as "median mad" (POSIX awk + sort, no gawk needed).
med_mad() {
  local f="$1" med
  if [ ! -s "$f" ]; then echo "0 0"; return; fi
  med="$(cut -f2 "$f" | sort -g | awk '{ a[NR] = $1 } END { print (NR % 2) ? a[(NR + 1) / 2] : (a[NR / 2] + a[NR / 2 + 1]) / 2 }')"
  cut -f2 "$f" | awk -v m="$med" '{ d = $1 - m; print (d < 0) ? -d : d }' | sort -g |
    awk -v m="$med" '{ a[NR] = $1 } END { print m, (NR % 2) ? a[(NR + 1) / 2] : (a[NR / 2] + a[NR / 2 + 1]) / 2 }'
}
read -r a_med a_mad <<<"$(med_mad "$tmp/audio.tsv")"
read -r s_med s_mad <<<"$(med_mad "$tmp/scene.tsv")"

# 4. Score each bin, smooth with a moving max over +-1 s, pick peaks greedily.
#    MAD floors (1 LU, 1 scene point) stop near-constant signals from turning noise into huge z-scores.
awk -v bin="$bin" -v dur="$duration" \
    -v am="$a_med" -v amad="$a_mad" -v sm="$s_med" -v smad="$s_mad" \
    -v wa="$w_audio" -v ws="$w_scene" -v we="$w_event" \
    -v A="$tmp/audio.tsv" -v S="$tmp/scene.tsv" -v E="$tmp/events.tsv" '
  function z(x, med, mad) { mad = 1.4826 * mad; if (mad < 1) mad = 1; x = (x - med) / mad; return (x > 0) ? x : 0 }
  BEGIN {
    while ((getline line < A) > 0) { split(line, f, "\t"); au[f[1]] = f[2] }
    while ((getline line < S) > 0) { split(line, f, "\t"); sc[f[1]] = f[2] }
    while ((getline line < E) > 0) { split(line, f, "\t"); ev[f[1]] = f[2] }
    nb = int(dur / bin) + 1
    for (b = 0; b < nb; b++) {
      za[b] = (b in au) ? z(au[b], am, amad) : 0
      zs[b] = (b in sc) ? z(sc[b], sm, smad) : 0
      e = (b in ev) ? ev[b] : 0
      raw[b] = wa * za[b] + ws * zs[b] + we * e
      evb[b] = e
    }
    r = int(1 / bin); if (r < 1) r = 1
    for (b = 0; b < nb; b++) {
      best = raw[b]
      for (k = b - r; k <= b + r; k++) if (k >= 0 && k < nb && raw[k] > best) best = raw[k]
      # Keep only bins that are the raw maximum of their window, so the peak time is exact.
      if (raw[b] == best && raw[b] > 0) printf "%d\t%.4f\n", b, best
    }
  }' | sort -t "$(printf '\t')" -k2,2gr > "$tmp/peaks.tsv"

awk -v bin="$bin" -v dur="$duration" -v gap="$gap" -v n="$top_n" -v pre="$pre" -v post="$post" \
    -v am="$a_med" -v amad="$a_mad" -v sm="$s_med" -v smad="$s_mad" \
    -v A="$tmp/audio.tsv" -v S="$tmp/scene.tsv" -v E="$tmp/events.tsv" '
  function z(x, med, mad) { mad = 1.4826 * mad; if (mad < 1) mad = 1; x = (x - med) / mad; return (x > 0) ? x : 0 }
  function hms(s,  h, m) { h = int(s / 3600); m = int((s - h * 3600) / 60); return sprintf("%02d:%02d:%06.3f", h, m, s - h * 3600 - m * 60) }
  BEGIN {
    while ((getline line < A) > 0) { split(line, f, "\t"); au[f[1]] = f[2] }
    while ((getline line < S) > 0) { split(line, f, "\t"); sc[f[1]] = f[2] }
    while ((getline line < E) > 0) { split(line, f, "\t"); ev[f[1]] = f[2] }
    print "rank\tpeak_s\tclip_start_s\tclip_end_s\tscore\taudio_z\tscene_z\tevent\tpeak_hms"
  }
  {
    b = $1; t = (b + 0.5) * bin
    for (i = 1; i <= kept; i++) { d = t - acc[i]; if (d < 0) d = -d; if (d < gap) next }
    acc[++kept] = t
    s = t - pre; if (s < 0) s = 0
    e = t + post; if (e > dur) e = dur
    printf "%d\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%.2f\t%s\t%s\n", kept, t, s, e, $2,
      (b in au) ? z(au[b], am, amad) : 0, (b in sc) ? z(sc[b], sm, smad) : 0, (b in ev) ? ev[b] : 0, hms(t)
    if (kept >= n) exit
  }' "$tmp/peaks.tsv" > "$tmp/result.tsv"

cat "$tmp/result.tsv"

count=$(($(wc -l < "$tmp/result.tsv") - 1))
[ "$count" -gt 0 ] || echo "find-highlights: no peaks found (flat audio and no visual change?)" >&2

# 5. Optional contact sheet: one frame per candidate at its peak, 4 per row, rank drawn on top
#    only if this ffmpeg has drawtext (static builds usually do).
if [ -n "$sheet" ] && [ "$count" -gt 0 ]; then
  label=""
  if ffmpeg -hide_banner -filters 2>/dev/null | grep -q ' drawtext '; then label=1; fi
  tail -n +2 "$tmp/result.tsv" | while IFS="$(printf '\t')" read -r rank peak _rest; do
    out="$tmp/$(printf 'cand_%03d.png' "$rank")"
    # The label needs a usable default font; fall back to a plain frame if drawtext fails.
    if [ -z "$label" ] || ! ffmpeg -hide_banner -loglevel quiet -nostdin -y -ss "$peak" -i "$video" -frames:v 1 \
        -vf "scale=480:-2,drawtext=text='#$rank  $peak s':x=10:y=10:fontsize=28:fontcolor=white:box=1:boxcolor=black@0.6" "$out"; then
      ffmpeg -hide_banner -loglevel error -nostdin -y -ss "$peak" -i "$video" -frames:v 1 -vf "scale=480:-2" "$out"
    fi
  done
  rows=$(((count + 3) / 4))
  ffmpeg -hide_banner -loglevel error -nostdin -y -framerate 1 -i "$tmp/cand_%03d.png" \
    -vf "tile=4x${rows}:padding=4:color=black" -frames:v 1 "$sheet"
  echo "find-highlights: contact sheet written to $sheet" >&2
fi
