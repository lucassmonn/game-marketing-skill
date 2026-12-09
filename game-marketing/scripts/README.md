# Scripts

Small ffmpeg wrappers for the capture-to-post pipeline described in `references/capture-and-editing.md`.
Each prints its options with `-h`.

## Requirements

- bash (written to avoid bash 4 features so the macOS default 3.2 should work; tested only on bash 5), ffmpeg and ffprobe on `PATH`, plus `awk`, `sort`, `sed`.
- ffmpeg needs libx264 and libvpx (VP9) for exports, and libass for burned-in captions. Most distro packages and
  the static builds from johnvansickle.com and gyan.dev include all three. Check with
  `ffmpeg -hide_banner -filters | grep subtitles` and `ffmpeg -hide_banner -encoders | grep -E 'libx264|libvpx-vp9'`.
- Tested with ffmpeg 7.0.2 on Linux, 2026-12.

## find-highlights.sh

Ranks candidate highlight moments in a long recording. It measures EBU R128 momentary loudness and the `scdet`
scene-change score in half-second bins, converts each to a robust z-score (median and MAD of the whole recording),
adds an optional game event log, and picks the strongest peaks at least `-g` seconds apart. Each row gives the peak
time and a suggested clip window with pre-roll before the peak, because the cause of a moment usually comes first.

```bash
./find-highlights.sh session.mp4                        # top 10, 10 s apart
./find-highlights.sh -n 20 -g 15 -c sheet.png session.mkv   # plus a contact sheet of the peaks
./find-highlights.sh -t 1 session.mkv                   # analyse the second audio track (e.g. the mic)
./find-highlights.sh -E events.tsv session.mkv          # add the game's event log
```

Output is tab-separated, best first:

```
rank  peak_s  clip_start_s  clip_end_s  score  audio_z  scene_z  event  peak_hms
1     23.25   17.25         26.25       68.20  33.98    0.24     0      00:00:23.250
```

The event log is plain text, one event per line: seconds from the start of the video, then an optional weight
(default 1). Lines starting with `#` are ignored. Align the game clock with the recording, for example with a sync
flash at the start.

Limits: loud is not always interesting, and a single continuous gameplay camera gives a weak scene signal (it acts
as a motion meter). Watch every candidate before cutting. Analysing a 60 s 1080p60 clip takes about 5 s.

## make-vertical.sh

Converts a landscape clip to 9:16 (1080x1920 by default).

| Mode | What it does | Use when |
|---|---|---|
| `center` | Crops the middle 9:16 slice | Action stays in the middle third |
| `offset` | Crops a 9:16 slice whose left edge is at `-x` source pixels (clamped) | Action sits off-centre |
| `blur` | Shows the whole frame over a blurred, zoomed copy | The whole screen matters (UI, cards, strategy) |

Options: `-s`/`-e` trim (seconds or `HH:MM:SS.ms`), `-c captions.srt` burns in captions in the lower-middle safe
area, `-l` normalises to -14 LUFS / -1 dBTP in two passes (`-L` for another target), `-W 720` for 720x1280.
Caption times are read against the source video, so a transcript of the whole recording works with any trim.

```bash
./make-vertical.sh gameplay.mp4 short.mp4
./make-vertical.sh -m offset -x 300 -s 12.5 -e 24 gameplay.mp4 short.mp4
./make-vertical.sh -m blur -s 00:01:10 -e 00:01:25 -c captions.srt -l gameplay.mp4 short.mp4
```

Output: H.264 High, yuv420p, BT.709 tags, CRF 18, source frame rate capped at 60, AAC 192 kbps 48 kHz, fast start.
Clips that are mostly quiet with one loud hit can land 1-2 LU away from the loudness target, because loudnorm
switches to dynamic mode; measure with `ffmpeg -i short.mp4 -af ebur128 -f null -` if it matters.

## export-variants.sh

Renders platform files from one finished master. Targets follow the master's orientation: a vertical master gives
`tiktok`, `reels`, `shorts`, `x`; a landscape master gives `x`, `steam-trailer`, `steam-webm`, `steam-gif`.
Targets that do not fit the orientation are skipped with a warning.

| Target | Output |
|---|---|
| `tiktok` | 1080x1920, source fps up to 60, CRF 20, AAC 192k |
| `reels` | 1080x1920, 30 fps, CRF 20, AAC 192k |
| `shorts` | 1080x1920, source fps up to 60, CRF 20, AAC 192k |
| `x` | 720x1280 or 1280x720, 5 Mbps, AAC 128k (`-P` keeps 1080p for Premium) |
| `steam-trailer` | Up to 1920x1080, up to 60 fps, 16 Mbps H.264, AAC 320k, BT.709 |
| `steam-webm` | Silent VP9 loop, up to 1170 px wide, 30 fps, at most 12 s |
| `steam-gif` | GIF loop, 616 px wide (`-w`), 20 fps, 128-colour palette, at most 12 s; warns above 5 MB |

```bash
./export-variants.sh -l short_master.mp4                         # vertical set into ./exports
./export-variants.sh -t steam -s 14 -d 6 -o out trailer_master.mov
./export-variants.sh -t x,steam-gif -n mygame_v3 trailer_master.mov
```

`-l` measures the master's loudness once and applies the same correction to every file with audio. The script warns
when a file is longer than a platform's limit as researched in 2026-12; those limits change, so re-check the
platform before a campaign.

## capsule-preview.sh

Renders a Steam small capsule at the sizes players see (184x69 and 120x45) plus greyscale and blurred copies on a
Steam-coloured background; pass comp capsules after yours for a fake search column (`-p` sets your row, `-z` zooms
for sharing). Used by the capsule tests in `references/store-art-direction.md` section 8.

```bash
./capsule-preview.sh -p 4 -o grid.png mine.png comps/*.jpg
```

## Typical chain

```bash
./find-highlights.sh -c sheet.png session.mkv > candidates.tsv   # pick moments, look at sheet.png
./make-vertical.sh -m offset -x 420 -s 731.2 -e 740.2 -l session.mkv clip07_vertical.mp4
# ...hook text, end card and music in your editor, export short_master.mp4...
./export-variants.sh -l short_master.mp4
```
