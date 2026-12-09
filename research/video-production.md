# Video production for game marketing: capture, clipping, editing, export

Research notes for the `game-marketing` skill. Compiled 2026-12-09.
Scope: the production side (capture, reproducible shots, clipping, editing, programmatic video, trailers, music, AI tools and their rules, export specs). Platform algorithms and hook writing are covered in a separate file and are not repeated here.

Conventions:
- Every claim carries a source as `[S: URL, accessed 2026-12-09]` or a date of publication where known.
- `[practice]` marks working conventions from editing practice with no single authoritative source. Treat them as defaults to test, not facts.
- `[verified]` marks ffmpeg commands that were run against a synthetic 1920x1080/60 test clip with ffmpeg 7.0.2 on 2026-12-09.
- Platform limits change often. Where sources conflict, both figures are given. Re-check the official page before promising a number to a client.

---

## 0. The short version (for the agent)

1. Capture the cleanest source you can: engine-native offline rendering (Godot Movie Maker, Unity Recorder, Unreal Movie Render Queue) beats screen capture for trailers, because frame pacing is perfect and resolution is decoupled from the monitor.
2. Make moments re-shootable: seed + recorded inputs + a "director" script that can replay a moment with a different camera, framing (16:9 or 9:16) and HUD state.
3. Record long, clip short: markers during capture, scene/audio-peak detection after, a tagged clip library.
4. Edit in an NLE for trailers (Resolve is free up to UHD 60p); use ffmpeg/Remotion/MoviePy for batch social variants.
5. Export per platform. 1080x1920 H.264 High, yuv420p, 30 or 60 fps, AAC 48 kHz, loudness around -14 LUFS integrated / -1 dBTP is a safe default for vertical social. Steam trailers: 1920x1080, H.264/AAC, 5,000+ kbps.
6. Show real gameplay. Misleading footage gets ads banned (UK ASA) and AI-made marketing has caused public pull-downs in 2025-2026. Steam's AI disclosure covers marketing material on the store page.

---

## 1. Gameplay capture

### 1.1 Engine-native offline recording (preferred for trailers and hero shots)

**Godot 4 Movie Maker mode**
- Renders non-real-time: "frame pacing is always perfect, with no dropped frames or stutter." Faster hardware only shortens render time; output is identical. [S: https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html, accessed 2026-12-09]
- Enable in editor via the movie-reel button (not persisted), or via CLI. Flags work in exported projects too. [S: same]
```bash
# Record a scene to AVI (MJPEG + PCM) at fixed 60 fps, 1080p
godot --path /path/to/project --write-movie out/take01.avi --fixed-fps 60 --resolution 1920x1080
# PNG sequence + WAV (lossless, supports transparency if root viewport transparent_bg = true)
godot --path /path/to/project --write-movie out/frames/take01.png --fixed-fps 60
# Stop cleanly after N frames (avoids corrupt AVI/WAV headers from Ctrl+C / F8)
godot --path /path/to/project --write-movie out/take01.avi --fixed-fps 60 --quit-after 1800
```
- Formats: OGV (Theora/Vorbis, editor builds only), AVI (MJPEG + uncompressed audio, 4 GB cap), PNG sequence + WAV (lossless, alpha), or a custom `MovieWriter`. [S: same]
- Quality knobs (Editor > Movie Writer): video quality 0.75-0.9 recommended for OGV/AVI; mix rate must be divisible by the FPS to avoid audio desync. [S: same]
- Supersampling: raise Rendering > Scaling 3D > Scale above 1.0 (3D only); for 2D/UI use `viewport` stretch mode with a larger viewport size, or `--resolution`. Use Window Width/Height Override to keep the window small while rendering large. [S: same]
- `OS.has_feature("movie")` lets you switch on higher-quality settings (e.g. more SDFGI cascades) only while recording. [S: same]
- Motion blur: render at 240 fps and blend down: [S: same]
```bash
ffmpeg -i input.avi -vf "tmix=frames=4, fps=60" -crf 15 output.mp4
```
- Official conversion commands from the same page:
```bash
ffmpeg -i input.avi -crf 15 output.mp4
ffmpeg -r 60 -i input%08d.png -i input.wav -crf 15 output.mp4
ffmpeg -r 60 -i input%08d.png -i input.wav -c:v libvpx-vp9 -crf 15 -pix_fmt yuva420p output.webm   # alpha
```
- Limitation: not meant for capturing live play (Godot points to OBS for that); audio is not audible while recording; window size is clamped to display resolution. [S: same]

**Unity Recorder** (package 5.1.x)
- Records gameplay/cinematics, sub-frame accumulation (motion blur, path-tracing convergence), AOVs to multi-part EXR, animation clips, Play-mode audio (separate WAV). Outputs video, animated GIF, image sequences. Recordings can be triggered from Timeline. [S: https://docs.unity3d.com/Packages/com.unity.recorder@5.1/manual/index.html, accessed 2026-12-09]
- Editor-only: "designed to work only in the Unity Editor in Play mode"; does not work in builds. [S: same]
- For in-build capture (player-side clips) you need your own solution or OS capture. [practice]

**Unreal Engine: Movie Render Queue (MRQ) / Movie Render Graph (MRG)**
- Offline renderer with higher quality than real-time (better GI/reflections, motion blur, fewer AA artifacts); "Quick Render" is the real-time review option. MRG still labeled Beta in the UE 5.9 docs. [S: https://dev.epicgames.com/documentation/en-us/unreal-engine/movie-render-pipeline-in-unreal-engine, accessed 2026-12-09]
- Default output is 8-bit JPG sequence; PNG, 16-bit linear HDR and alpha are available; Command Line Encoder adds playback formats; "Render (Remote)" writes its launch command to the Output Log so it can be scripted. [S: same]
- Workflow: block shots in Sequencer, then render the Level Sequence through MRQ with temporal sub-sampling for motion blur and AA. [S: same; sample-count tuning is `[practice]`]

**GameMaker / others (brief)**
- No built-in offline movie writer comparable to the three above was found in this research. Options: OS/GPU capture (below), or a debug mode that locks `game_set_speed`, steps the game manually and saves surfaces to PNG each step. [practice]

### 1.2 Real-time capture (OBS, NVIDIA, AMD)

**OBS Studio**
- The official Advanced Recording Settings Guide gives baselines per encoder; NVENC uses constant QP (CQP) rate control for recording. [S: https://obsproject.com/kb/advanced-recording-settings-guide, accessed 2026-12-09]
- Common values: CQP/CRF 16-23 for local recordings; ~18 is widely called visually near-lossless. Lower values cost RAM when the replay buffer is on. [S: https://obsproject.com/forum/threads/recommended-recording-settings-specs-in-post.142077/ ; https://www.vdocipher.com/blog/best-obs-recording-settings/ , accessed 2026-12-09]
- Replay buffer keeps the last N seconds in RAM and uses the recording encoder settings; save with a hotkey when something good happens. [S: https://github.com/StuckInLimbo/OBS-ReplayBuffer-Setup ; https://obsproject.com/forum/threads/replay-buffer-creates-a-diashow.169272/ , accessed 2026-12-09]
- Recommended setup for marketing capture [practice]:
  - Output mode Advanced; recording format MKV or Hybrid MP4 (crash-safe), remux later.
  - Encoder: NVENC HEVC/AV1 or x264; CQP 16-18 (x264 CRF 16-18, preset `veryfast`-`faster` if CPU allows).
  - Base and output resolution = native game resolution (no downscale in OBS). 60 fps.
  - Keyframe interval 1-2 s (better seeking/cutting later).
  - Separate audio tracks: track 1 game, track 2 mic, track 3 music (so music can be muted for licensed re-scoring).
  - Replay buffer 60-120 s with a hotkey; a second hotkey to add a chapter marker (Hybrid MP4 in OBS 30.2+ supports chapter markers; verify on your version).
  - Disable the in-game overlay/notifications (Steam, Discord) before recording.

**NVIDIA App (successor to ShadowPlay / GeForce Experience)**
- Instant Replay, Record and Highlights support AV1 (up to ~40% better compression than H.264, per NVIDIA), capture up to 4K 120 fps or 8K 60 fps on supported GPUs; codec under Settings > Video Capture > Codec. [S: https://www.nvidia.com/en-gb/geforce/news/nvidia-app-beta-update-av1-performance-tuning , June 2024]
- Note: AV1 masters may not import smoothly into older editors; transcode to an intra-frame mezzanine (ProRes/DNxHR) for editing. [practice]

**AMD Software (ReLive)**: Instant Replay and Record equivalents documented in AMD support FAQ DH-023. [S: https://www.amd.com/en/resources/support-articles/faqs/dh-023.html , accessed 2026-12-09]

### 1.3 Capture hygiene for marketing footage
- **Fixed timestep / offline render** gives perfect frames for slow-motion and speed ramps. Real-time capture at 60 fps cannot be slowed to 25% without frame blending; Godot can render 240 fps offline for this. [S: Godot docs above]
- **High-res / supersampled**: render at 1.5-2x and downscale with Lanczos for crisp pixel edges and room to punch in (reframe) without losing detail. For pixel art, use integer scaling with `flags=neighbor` instead to keep pixels square. [practice]
```bash
# Pixel art: integer 3x upscale from 640x360 to 1920x1080 without blur
ffmpeg -i raw_640x360.mp4 -vf "scale=iw*3:ih*3:flags=neighbor" -c:v libx264 -crf 14 -pix_fmt yuv420p up.mp4
```
- **Debug / director cameras**: build a free camera with smoothing, FOV and dutch-angle controls, and a toggle to hide HUD, cursor, debug text and dev watermarks. Steam's guidance says visible HUD is often beneficial in the first gameplay trailer, so keep HUD for gameplay trailers and hide it for cinematic/teaser beats. [S: https://partner.steamgames.com/doc/store/trailer , accessed 2026-12-09]
- **Native vertical vs crop**:
  - Cropping 16:9 to 9:16 keeps only ~31.6% of the width (1080x1920 from a 3413x1920 scaled frame). Anything outside the center third is lost. [arithmetic]
  - Better: a second camera/viewport rendered at 1080x1920 (Godot: `SubViewport` sized 1080x1920 with its own `Camera2D/3D`, or run the game with `--resolution 1080x1920` and a vertical-aware camera framing). Lay out HUD for vertical safe zones (section 7). [practice]
  - If you must crop, record at 4K/1440p and track the action with a keyframed crop (Resolve "Smart Reframe" in Studio, or keyframed crop x in ffmpeg/Remotion). [practice]

---

## 2. Reproducible capture (re-shooting a moment)

Goal: when a great moment happens in a playtest, be able to re-render it with a different camera, aspect ratio, resolution or HUD state, exactly.

- **Seeds**: all gameplay randomness from a seeded PRNG owned by the simulation; never `randi()`/wall clock inside rules. Log the seed and build hash with every capture. [practice]
- **Input recording**: record per-tick inputs (not per frame) with the tick index; replay feeds them back through the same code path. Only inputs are stored, so files are tiny; this is the same principle as deterministic lockstep networking. [S: https://gafferongames.com/post/deterministic_lockstep/ , accessed 2026-12-09]
- **Determinism caveats**: same build on the same machine replays reliably; cross-machine and debug-vs-release float differences can desync. Fixed-point or strict float control fixes it at a cost. For marketing re-shoots, re-render on the machine and build that recorded the inputs. [S: https://gafferongames.com/post/floating_point_determinism ; https://discussions.unity.com/t/floating-point-determinism-in-unity-intel-vs-amd/813566 , accessed 2026-12-09]
- **State snapshots ("ghost" / demo playback)**: if the sim is not deterministic, record transforms + animation state per tick (like racing-game ghosts) and replay visuals only. Heavier files, but robust. [practice]
- **Director script**: a small data file that says "load seed S, replay inputs I from tick A to B, camera rig C (path/target/zoom), aspect 9:16, HUD off, slow-mo 0.5x from tick X". Feed it to the offline renderer (Godot `--write-movie` + `--fixed-fps`; Unity Recorder + Timeline; UE Sequencer + MRQ). One moment can then be rendered as 16:9 trailer shot, 9:16 Short, and a 616-1170 px Steam loop. [practice; engine capabilities per sources in 1.1]
- **Event-anchored clipping**: have the game emit an event log (goal, crit, boss kill, rare drop) with tick timestamps. Clips are then cut from real events, not random windows, and the log doubles as the tag source for the clip library. [practice]

```bash
# Example: render the same replay twice, landscape and vertical (Godot; your game reads the replay/camera args)
godot --path . --write-movie out/goal_16x9.avi --fixed-fps 60 --resolution 1920x1080 -- --replay replays/goal_0412.json --camera broadcast --hud on
godot --path . --write-movie out/goal_9x16.avi --fixed-fps 60 --resolution 1080x1920 -- --replay replays/goal_0412.json --camera follow_tight --hud vertical
```
(Arguments after `--` are user args, read via `OS.get_cmdline_user_args()` in Godot 4.)

---

## 3. Clipping workflow: long recordings to short clips

### 3.1 Mark while recording
- Replay-buffer save hotkey (OBS/NVIDIA/AMD) for "that was good". [S: section 1.2 sources]
- A marker hotkey or in-game event log with timestamps (section 2). [practice]
- Speak a slate ("mark: double kill") on a mic track; Whisper can later find it. [practice]

### 3.2 Cut with ffmpeg
```bash
# Fast, lossless cut (snaps to keyframes; start may be off by up to one GOP)
ffmpeg -ss 00:12:03.5 -i rec.mkv -t 8 -c copy -avoid_negative_ts make_zero clip_raw.mkv

# Frame-accurate cut (re-encode). -ss after -i is exact but slower; before -i is fast and accurate when re-encoding
ffmpeg -ss 00:12:03.500 -i rec.mkv -t 8 -c:v libx264 -crf 16 -preset slow -pix_fmt yuv420p -c:a aac -b:a 192k clip.mp4

# Remux OBS MKV to MP4 without re-encoding
ffmpeg -i rec.mkv -c copy -movflags +faststart rec.mp4
```
Godot docs show the same `-ss`/`-t` pattern. [S: https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html]

### 3.3 Scene detection (PySceneDetect)
```bash
pip install scenedetect[opencv]
scenedetect -i rec.mp4 detect-adaptive list-scenes            # CSV of cuts
scenedetect -i rec.mp4 detect-content --threshold 27.5 split-video
scenedetect -i rec.mp4 detect-adaptive save-images --num-images 3 --width 640   # contact sheet frames
scenedetect -i rec.mp4 time --start 10s --end 00:05:00 detect-content
```
[S: https://www.scenedetect.com/docs/latest/cli.html , accessed 2026-12-09]
- Gameplay is often one continuous shot, so scene detection mostly finds menu/loading transitions and camera cuts. Use it to split sessions into rounds/levels, then use audio/event peaks for highlights. [practice]

### 3.4 Audio-peak detection (loud = exciting, usually)
```bash
# Per-30-frame RMS level written to a text file [verified]
ffmpeg -i rec.mp4 -af "astats=metadata=1:reset=30,ametadata=print:key=lavfi.astats.Overall.RMS_level:file=rms.txt" -f null -
# Momentary loudness (400 ms) via EBU R128 meter
ffmpeg -i rec.mp4 -af "ebur128=metadata=1,ametadata=print:key=lavfi.r128.M:file=loud.txt" -f null -
# Silences (inverse = action)
ffmpeg -i rec.mp4 -af silencedetect=noise=-35dB:d=2 -f null - 2>&1 | grep silence_
```
Then pick windows where level exceeds the session median by ~6-10 dB, pad 3 s before and 2 s after. Works best on the game-audio-only track (no mic, no music). [practice]

### 3.5 Clip library
- One folder per capture session; one sidecar row per clip: `id, source_file, in, out, seed, build, event_type, tags, aspect, hud, quality(1-5), used_in`. A CSV or SQLite file is enough. [practice]
- Tags that matter for marketing: mechanic shown, emotion (tension/triumph/funny/fail), readability without sound (yes/no), length, vertical-safe (action in center third), spoiler level. [practice]
- Keep masters (mezzanine/ProRes or high-CRF H.264) separate from platform exports; regenerate exports from masters, never re-encode an export. [practice]
- Generate a contact sheet per session for fast review:
```bash
ffmpeg -i rec.mp4 -vf "fps=1/10,scale=320:-1,tile=6x5" -frames:v 1 sheet.png
```

---

## 4. Editing and programmatic video

### 4.1 NLEs
- **DaVinci Resolve (free)**: exports up to UHD 3840x2160 at 60 fps; Studio ($295 one-time, per reviewers) adds higher resolutions/frame rates, 10-bit, multi-GPU, noise reduction, HDR delivery. Studio-only effects used in free leave a watermark. [S: https://www.cined.com/davinci-resolve-18-6-free-vs-paid-studio-version/ ; https://www.adorama.com/alc/davinci-resolve-free-studio , accessed 2026-12-09; check Blackmagic's comparison for the current version]
- **Premiere Pro**: subscription (Adobe Creative Cloud). Standard in agencies; no special licensing traps for footage. [practice]
- **CapCut**: in June 2025 a ToS update triggered backlash over a broad, perpetual, sub-licensable licence to user content; CapCut said it was a minor clarification. [S: https://www.techradar.com/pro/popular-video-editing-app-capcut-wants-to-use-any-content-you-produce-for-free-forever-heres-what-you-should-know , June 2025; https://capcut.com/resource/about-capcut-terms-of-service]
  - Music: CapCut's "Commercial sounds" are licensed for posting only on CapCut, TikTok and TikTok for Business. Do not use CapCut library tracks in a Steam trailer, YouTube ad or X post. [S: https://www.capcut.com/clause/material-license-agreement , accessed 2026-12-09]
  - Only templates labeled for commercial use may be used commercially. [S: https://www.capcut.com/trust/legal , accessed 2026-12-09]
  - Practical rule: CapCut is fine for TikTok-native edits with your own footage/music; keep the master edit elsewhere for unreleased game footage. [practice]

### 4.2 ffmpeg recipes (all `[verified]` unless noted)

```bash
# 16:9 -> 9:16 centre crop, 1080x1920
ffmpeg -i in.mp4 -vf "crop=ih*9/16:ih,scale=1080:1920:flags=lanczos,setsar=1" \
  -c:v libx264 -crf 18 -preset slow -pix_fmt yuv420p -c:a copy out_9x16.mp4

# Off-centre crop (action on the left third): x offset in pixels of the source
ffmpeg -i in.mp4 -vf "crop=ih*9/16:ih:200:0,scale=1080:1920:flags=lanczos" -c:v libx264 -crf 18 -pix_fmt yuv420p out.mp4

# 16:9 inside 9:16 with blurred background fill (keeps the whole frame)
ffmpeg -i in.mp4 -filter_complex "[0:v]split=2[bg][fg];[bg]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=20:2[bgb];[fg]scale=1080:-2[fgs];[bgb][fgs]overlay=(W-w)/2:(H-h)/2,setsar=1[v]" \
  -map "[v]" -map 0:a -c:v libx264 -crf 18 -pix_fmt yuv420p -c:a aac out_blurfill.mp4

# Speed ramp: 0-2 s normal, 2-4 s at half speed, 4-6 s normal (video only)
ffmpeg -i in.mp4 -filter_complex "[0:v]trim=0:2,setpts=PTS-STARTPTS[a];[0:v]trim=2:4,setpts=2*(PTS-STARTPTS)[b];[0:v]trim=4:6,setpts=PTS-STARTPTS[c];[a][b][c]concat=n=3:v=1:a=0[v]" \
  -map "[v]" -an -c:v libx264 -crf 18 ramp.mp4
# Smooth slow-mo from 60 fps real-time capture (motion interpolation; artifacts on UI/text) [not verified]
ffmpeg -i in.mp4 -vf "setpts=2*PTS,minterpolate=fps=60:mi_mode=mci" slow.mp4
# Audio speed: atempo accepts 0.5-2.0 per instance; chain for more
ffmpeg -i in.mp4 -filter:a "atempo=0.5" -vn half.wav

# Burned-in captions from SRT with style (ASS force_style; MarginV in script pixels)
ffmpeg -i out_9x16.mp4 -vf "subtitles=captions.srt:force_style='FontName=Arial,FontSize=14,Bold=1,Outline=3,Alignment=2,MarginV=110'" \
  -c:v libx264 -crf 18 -c:a copy captioned.mp4

# Loudness normalisation, two-pass EBU R128 (ffmpeg loudnorm defaults are I=-24, LRA=7, TP=-2)
ffmpeg -i in.mp4 -af loudnorm=I=-14:TP=-1:LRA=11:print_format=json -f null -     # pass 1: read input_i, input_tp, input_lra, input_thresh, target_offset
ffmpeg -i in.mp4 -af "loudnorm=I=-14:TP=-1:LRA=11:measured_I=-21.8:measured_TP=-17.7:measured_LRA=0.1:measured_thresh=-31.8:offset=0.01:linear=true" \
  -c:v copy -c:a aac -b:a 192k -ar 48000 out_norm.mp4

# Steam "About" animation as GIF (palette pass) and as WebM
ffmpeg -i clip.mp4 -vf "fps=20,scale=616:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128:stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle" -loop 0 about.gif
ffmpeg -i clip.mp4 -t 12 -an -vf "scale=1170:-2" -c:v libvpx-vp9 -b:v 0 -crf 34 -row-mt 1 about.webm

# Platform-safe H.264 master for social (fast start for streaming)
ffmpeg -i edit.mov -c:v libx264 -profile:v high -preset slow -crf 18 -maxrate 20M -bufsize 40M -pix_fmt yuv420p \
  -r 60 -c:a aac -b:a 192k -ar 48000 -movflags +faststart final.mp4

# Concatenate clips with the same codec/params (list.txt: file 'a.mp4' per line)
ffmpeg -f concat -safe 0 -i list.txt -c copy joined.mp4
```
- loudnorm option ranges/defaults (I -70..-5, default -24; LRA 1..50, default 7; TP -9..0, default -2; `linear` default true) taken from `ffmpeg -h filter=loudnorm` (ffmpeg 7.0.2). [verified] Docs: [S: https://ffmpeg.org/ffmpeg-filters.html#loudnorm]
- `subtitles` filter accepts `force_style` (ASS style overrides). [S: https://ffmpeg.org/ffmpeg-filters.html#subtitles ; verified locally]
- Steam requests BT.709 color info on exported store videos; add `-colorspace bt709 -color_primaries bt709 -color_trc bt709` to the encode. [S: https://partner.steamgames.com/doc/store/page/assets , accessed 2026-12-09]

### 4.3 Loudness targets
- YouTube's playback reference is widely reported as about -14 LUFS (turn-down only; quiet videos are not raised). YouTube does not publish it officially. [S: https://www.meterplugs.com/blog/2019/09/18/youtube-changes-loudness-reference-to-14-lufs.html , 2019-09-18; https://productionadvice.co.uk/stats-for-nerds/]
- TikTok and Instagram publish no loudness target; third-party claims range from -9 to -16 LUFS and conflict. [S: https://www.forasoft.com/learn/audio-for-video/articles-audio/lufs-targets-per-platform-2026 , accessed 2026-12-09]
- Default: master at -14 LUFS integrated, -1 dBTP true peak for all social; Steam transcodes to stereo, use 44.1 or 48 kHz. [S: Steam trailer doc for the audio part; loudness default is `practice`]
- Voice-over over music: duck music 8-12 dB under speech (sidechain or keyframed). [practice]

### 4.4 Programmatic video frameworks
- **Remotion** (React to MP4). Free licence for individuals and for-profit organisations with up to 3 employees (and non-profits per current LICENSE); larger companies need a Company License: "Creators" $25/seat/month, "Automators" $0.01/render with $100/month minimum, Enterprise from $500/month. Same features in both licences. Remotion 5.0 will change the licence slightly. [S: https://www.remotion.dev/docs/license/pricing ; https://github.com/remotion-dev/remotion/blob/main/LICENSE.md , accessed 2026-12-09]
  - Good for: caption animation, templated "patch notes", stat cards, countdowns, wishlist CTAs over gameplay, batch variants with different hooks.
- **Motion Canvas** (TypeScript, code-driven animation, editor with timeline). MIT licence (checked LICENSE in repo). [S: https://github.com/motion-canvas/motion-canvas/blob/main/LICENSE , accessed 2026-12-09] Better for explanatory motion graphics (mechanic explainers) than for cutting footage.
- **MoviePy 2.x** (Python, MIT). v2.0 broke the API: `moviepy.editor` removed, effects became classes, many methods renamed to `with_*`. Old tutorials will not run unchanged. [S: https://zulko.github.io/moviepy/getting_started/updating_to_v2.html , accessed 2026-12-09]
```python
# MoviePy 2.x: cut, crop to 9:16, add a title card, export
from moviepy import VideoFileClip, TextClip, CompositeVideoClip
clip = VideoFileClip("rec.mp4").subclipped(723.5, 731.5)
w, h = clip.size
clip = clip.cropped(x_center=w/2, width=int(h*9/16)).resized((1080, 1920))
title = TextClip(text="ONE CARD CHANGED THE MATCH", font_size=72, color="white",
                 stroke_color="black", stroke_width=4, font="Arial.ttf").with_duration(2).with_position(("center", 300))
CompositeVideoClip([clip, title]).write_videofile("short.mp4", fps=60, codec="libx264", audio_codec="aac")
```
(API names per the v2 migration guide; check font path on the host.) [S: same]

### 4.5 Automatic captions (Whisper)
- `openai-whisper` CLI flags (from `whisper/transcribe.py` on main): `--model` (default `turbo`), `--output_format {txt,vtt,srt,tsv,json,jsonl,all}`, `--word_timestamps True`, and (requiring word timestamps) `--max_line_width`, `--max_line_count`, `--highlight_words`. [S: https://github.com/openai/whisper/blob/main/whisper/transcribe.py , accessed 2026-12-09]
```bash
# Short-form captions: 1 line, ~22 chars, word-level timing
whisper vo.wav --model turbo --language en --output_format srt --word_timestamps True --max_line_width 22 --max_line_count 1
```
- Faster alternatives: faster-whisper (CTranslate2), WhisperX (forced alignment, `--highlight_words`), stable-ts (timestamp stabilisation, SRT/ASS writers). [S: https://github.com/linto-ai/whisper-timestamped ; https://pypi.org/project/stable-ts/ , accessed 2026-12-09]
- Always proofread names, game terms and numbers; Whisper invents plausible words on music beds. Transcribe the clean VO stem, not the final mix. [practice]
- Caption style for vertical [practice]: 1-2 short lines, bold sans with thick outline, placed in the middle-lower safe area (not the bottom 35%), high contrast, no full-screen karaoke unless it is the style of the piece.

---

## 5. Trailer production

### 5.1 What Valve asks for (Steam trailer)
- First trailer should be primarily gameplay from the player's view; visible HUD often helps; Discovery Queue viewers may give "less than 10 seconds"; viewers may watch without audio, so the trailer must read without sound. [S: https://partner.steamgames.com/doc/store/trailer , accessed 2026-12-09]
- The first two trailers appear before screenshots; Steam auto-generates a 6-second looping micro-trailer from the first visible trailer (not customisable), so the first seconds of trailer #1 should be strong standalone gameplay. [S: same]
- Categories: General/Cinematic, Teaser, Gameplay, Interview/Dev Diary. Custom poster frame 1920x1080 JPG/PNG from the video itself, avoid text. Localised trailers via language settings. [S: same]

### 5.2 Structure (editor practice)
- Don't open on logos; attention drops within seconds. Open on a title card that says something about the game, or straight into the most distinctive gameplay. [S: https://www.pcgamer.com/the-art-of-making-effective-game-trailers , accessed 2026-12-09 (interview with trailer editor Derek Lieu)]
- Lead with your most distinctive gameplay; trailers work "almost like video tutorials"; vary highs and lows; more editing is not better editing, flashy cuts can obscure the game. [S: same; https://derek-lieu-yrd2.squarespace.com/blog/2023/4/23/more-trailer-editing-is-not-better-trailer-editing]
- Working template for a 60-90 s gameplay trailer [practice]:
  1. 0-5 s: the hook. Best mechanic in motion, no logo.
  2. 5-20 s: what you do (core loop in 3-4 clear shots, each 1.5-3 s, HUD on).
  3. 20-45 s: escalation and variety (builds, enemies, biomes), one text card per idea, max ~5 words.
  4. 45-60 s: peak moment synced to the music drop.
  5. Last 5-8 s: logo, release window/date, "Wishlist on Steam", platforms. Hold end card at least 3 s.
- Write a shot list from the clip library tags before editing; every shot answers "what does the viewer learn?". [practice]

### 5.3 Music sync to beats
- Cut on downbeats for energy, on off-beats/sustains for tension; place the peak gameplay moment on the drop. [practice]
- Get beat times programmatically:
```python
import librosa
y, sr = librosa.load("track.wav")
tempo, beats = librosa.beat.beat_track(y=y, sr=sr, units="time")
onsets = librosa.onset.onset_detect(y=y, sr=sr, units="time")   # transients for hits/impacts
print(tempo, beats[:16])
```
(librosa `beat_track` / `onset_detect` API.) [S: https://librosa.org/doc/latest/generated/librosa.beat.beat_track.html , accessed 2026-12-09]
- Export beat times as markers (Resolve: import EDL/CSV of markers via script; Remotion: snap `<Sequence from>` to beat frames = `round(t*fps)`). [practice]
- Edit music to the picture length with stems/alt versions from the library (most trailer libraries ship 15/30/60 s cut-downs and stems). [practice]

### 5.4 Sourcing music legally
- **Your own game OST** (if you own the rights or the composer contract includes marketing use) is the best option: on-brand and no third-party claims. Register it with Content ID only if you understand it will also claim your fans' videos and streamers. [practice]
- **Subscription libraries** (Epidemic Sound, Artlist, Musicbed, Soundstripe, Uppbeat):
  - Epidemic Sound: content published during an active subscription stays cleared after cancelling; content published after cancelling gets claimed, even with previously downloaded tracks. "Safelist" the channel/video before posting; Business plan safelists one channel per platform per admin. [S: https://help.epidemicsound.com/hc/en-us/articles/26248340314258-Safelisting ; https://help.epidemicsound.com/hc/en-us/articles/26253712691730-Why-was-a-Content-ID-claim-received-from-Epidemic-Sound , accessed 2026-12-09]
  - Check plan tier: personal/creator plans often exclude paid ads and client work; trailers used as ads need a business/commercial tier. [practice; confirm per library]
  - Content ID false claims still happen; keep licence certificates per track and per video, and dispute with the licence ID. [S: Epidemic help pages above]
- **TikTok**: business accounts only see the Commercial Music Library; general-library songs are not cleared for brands; CML tracks are licensed for use on TikTok only. [S: https://ads.tiktok.com/resources/help/article/how-to-use-the-commercial-music-library ; https://ads.tiktok.com/business/en-US/blog/audio-library-royalty-free-music , accessed 2026-12-09]
- **YouTube Audio Library**: free tracks for YouTube; some require attribution; licence terms are YouTube-specific, check before reuse on Steam. [practice]
- **Never**: popular commercial songs without a sync licence, "no copyright intended" captions, or "royalty-free" packs from unknown uploaders. [practice]
- For Steam store trailers, Steam has no Content ID, but the same trailer uploaded to YouTube will be scanned; use one licence that covers both. [practice]

### 5.5 Sound design
- Silent-first: since Steam and feeds often autoplay muted, every beat must read visually; sound is a bonus layer. [S: Steam trailer doc, "without any audio"]
- Layer: game SFX (cleaned, from stems not the capture mix) + trailer hits/whooshes/risers on cuts + music. Mix game SFX hotter than in-game for punch; duck music under key SFX. [practice]
- Record game audio stems separately (OBS multitrack, or Godot Movie Maker WAV) so you can remix without the in-game music. [S: Godot docs; OBS practice]

---

## 6. AI video and voice in game marketing (2025-2026)

### 6.1 Rules
- **Steam**: AI disclosure (Jan 2024 framework) split into Pre-Generated and Live-Generated content. Pre-generated content must be non-infringing and "consistent with your marketing materials". [S: https://www.gamespot.com/articles/game-developers-will-need-to-disclose-ai-use-on-steam/1100-6520235/ , Jan 2024]
  - January 2026 form update: disclosure is about AI content "consumed by players" (artwork, sound, narrative, localization etc.); efficiency tools in the dev environment are out of scope. Coverage states the disclosure also covers marketing materials on the Steam page. [S: https://www.gamingonlinux.com/2026/01/valve-tweak-steam-ai-disclosure-form-for-developers-to-clarify-its-for-content-consumed-by-players , 2026-01-17; https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/]
  - Screenshots "should exclusively show the gameplay of your game" (no concept art, pre-rendered stills, awards or marketing copy). [S: https://partner.steamgames.com/doc/store/assets/standard , accessed 2026-12-09]
- **YouTube**: creators must disclose meaningfully altered/synthetic content that seems realistic (Studio: Details > Altered content). Unrealistic/animated content and minor edits need no disclosure. YouTube may auto-label from C2PA metadata or its own detection. Disclosure does not limit reach or monetisation, per YouTube. [S: https://support.google.com/youtube/answer/14328491 , accessed 2026-12-09]
- **TikTok**: creators must label AI-generated content with realistic images, audio or video; TikTok auto-labels content with C2PA Content Credentials, and auto-labels can't be removed. [S: https://support.tiktok.com/en/using-tiktok/creating-videos/ai-generated-content ; https://newsroom.tiktok.com/partnering-with-our-industry-to-advance-ai-transparency-and-literacy?lang=en , 2024-05-09]
- **Voice actors**: the 2025 SAG-AFTRA Interactive Media Agreement (ratified July 2025, 95.04% yes) requires informed consent and a "reasonably specific description" of use for digital replicas, and disclosure for real-time voice generation. Using an actor's cloned voice in trailers outside the scope agreed is a contract problem for signatory studios and a reputational one for everyone. [S: https://www.thewrap.com/sag-aftra-video-game-deal-details/ ; https://www.pcgamer.com/gaming-industry/the-videogame-voice-actors-strike-officially-ends-as-performers-ratify-agreement-between-sag-aftra-and-publishers , July 2025]

### 6.2 Misleading-footage rulings (ads)
- UK ASA, Playrix (Homescapes/Gardenscapes), 2020: Facebook ads showed pin-pull puzzles that were a small part of the games; a "not all images show actual gameplay" disclaimer did not save them; breach of CAP Code misleading advertising, qualification, exaggeration rules. [S: https://asa.org.uk/rulings/plr-worldwide-sales-ltd-g20-1061644-plr-worldwide-sales-ltd.html ; https://www.gamedeveloper.com/business/uk-regulator-bans-misleading-i-homescapes-i-i-gardenscapes-i-pin-puzzle-ads , Sept-Oct 2020]
- ASA's test: gameplay prominently shown must exist in the game and closely reflect the actual playing experience; ads may focus on one mode; small-print disclaimers rarely cure a misleading impression; a few matching elements do not make the overall experience representative. Recent rulings (Nov 2026) include King.com, Century Games, Vistrex (Idle Zombie Miner, CAP rules 3.1 and 3.7). [S: https://www.asa.org.uk/news/don-t-hate-the-player-hate-the-game-play-misleading-gameplay-in-videogame-ads.html ; https://www.asa.org.uk/rulings/king-com-ltd.html ; https://www.asa.org.uk/rulings/vistrex-ltd.html ; https://www.asa.org.uk/advice-online/entertainment-mobile-app-games.html , accessed 2026-12-09]
- Practical rule for the agent: footage in ads must be captured from the shipping (or clearly labeled pre-release) build; staged moments are fine if they are reachable in normal play; never show mechanics, graphics quality or modes that are not in the game. Label pre-release footage "Work in progress / pre-alpha footage". [practice derived from the rulings]

### 6.3 Backlash examples
- **ARK: Aquatica** (Snail Games, March 2025): AI-animated trailer made from still assets; developers said marketing made it without their knowledge; heavy dislike ratio. [S: https://heise.de/-10322260 ; https://80.lv/articles/ark-survival-evolved-s-ai-animated-trailer-was-created-by-the-marketing-department-said-dev , 2025]
- **Postal: Bullet Paradise** (Running With Scissors, Dec 2025): cancelled one day after reveal over AI-generated art in the promo material; the external developer later acknowledged AI-influenced promotional art and announced it would close. [S: https://decrypt.co/351204/new-postal-game-canceled-one-day-after-reveal-generative-ai-allegations , 2025-12-05]
- **RuneScape** (Jagex): trailer pulled after players spotted AI art; Jagex said a partner broke its no-AI rule. [S: https://kotaku.com/runescape-developer-jagex-takes-down-trailer-gen-ai-2000739980 ; https://www.videogameschronicle.com/news/runescape-studio-pulls-trailer-says-a-partner-broke-its-anti-ai-rule-without-its-knowledge-and-its-happened-before , date not verified]
- **Subnautica 2** (Unknown Worlds): "Tar Trek" ad pulled after backlash over AI use; studio promised "strict measures to ensure this doesn't happen again". [S: https://www.gamesradar.com/games/survival/subnautica-2-tar-trek-ad-sparks-backlash-over-ai-leading-unknown-worlds-to-swiftly-take-it-down-and-promise-strict-measures-to-ensure-this-doesnt-happen-again/ , date not verified]
- **Duke Nukem bundle promo** (Blaze/Evercade): publisher apologised for AI art by a contractor. [S: https://pcgamer.com/publisher-apologizes-after-fans-spot-signs-of-ai-generation-in-contract-artists-duke-nukem-promo-illustration]
- Pattern: studios blame contractors/marketing; audiences don't accept it. Contract clause for agencies and freelancers: "no generative AI in deliverables without written approval". [S: pattern noted across the above; clause is `practice`]

### 6.4 Where AI tools are low-risk vs high-risk [practice, grounded in 6.1-6.3]
| Use | Risk | Notes |
|---|---|---|
| Transcription/captions (Whisper) | Low | Not "content consumed" as AI art; proofread. |
| Upscaling/denoise of real captures, frame interpolation for slow-mo | Low-medium | Must not change what the game looks like; artifacts on pixel art/UI. |
| Rotoscoping/masking, background removal, audio cleanup | Low | Tool assist on real footage. |
| Translating captions/store text | Medium | Steam lists localization as disclosable content; get native review. |
| AI voice-over in your own cloned voice | Medium | Disclose on YouTube/TikTok if realistic; don't present as someone else. |
| AI music | Medium-high | Licence/ownership unclear; Content ID conflicts; audience reaction. |
| AI-generated key art, thumbnails, capsule art | High | Most backlash cases are here; Steam disclosure may apply. |
| AI-generated "gameplay" or animating stills into fake footage | Very high | Misleading under ASA logic; Steam requires consistency with the game; ARK case. |

---

## 7. Safe zones for vertical feeds (1080x1920)

None of the three platforms publishes one fixed organic pixel safe zone; use the official overlay files where they exist and test on devices.

- **TikTok**: official ad specs give downloadable safe-zone template files; the zone depends on aspect ratio, caption length and extra formats (anchors, RTL for Arabic). [S: https://ads.tiktok.com/help/article/video-ads-specifications?lang=en , accessed 2026-12-09]
  - Third-party measured values for 1080x1920 (approximate): top ~130-240 px, bottom ~370-540 px, right ~120-150 px (action buttons), left ~60 px. [S: https://www.socialync.io/tools/safe-zones/tiktok ; https://www.manypixels.co/blog/social-media-design/tiktok-ad-specs , accessed 2026-12-09]
- **Instagram/Facebook Reels**: widely cited Meta Ads Guide margins: 14% top (~270 px), 35% bottom (~670 px), 6% sides (~65 px); Meta's own pages are not consistent and were reorganised in 2026. [S: https://www.inro.social/tools/instagram-reels-safe-zone-checker ; https://www.sirency.com/blog/instagram-reels-safe-zone ; https://billo.app/blog/meta-ads-safe-zones , accessed 2026-12-09] Profile grid crops to ~3:4/1:1 and feed preview can crop to 4:5, so keep the title in the centre. [S: https://www.zebracat.ai/post/instagram-reel-dimensions]
- **YouTube Shorts**: Google publishes transparent "universal safe zone" overlays for ads (vertical 1080x1920); no guarantee per device. [S: https://services.google.com/fh/files/misc/universalsafezones-youtube.pdf ; https://support.google.com/google-ads/answer/9128498 , accessed 2026-12-09]
- **One conservative zone for all three** [practice, the intersection of the above]: keep text and the key action inside x 90-900, y 270-1250 on a 1080x1920 frame (roughly the centre 75% width, top 14% and bottom 35% clear, extra right margin for buttons).
```bash
# Draw the conservative safe zone on a test export to check framing (preview only)
ffmpeg -i short.mp4 -vf "drawbox=x=90:y=270:w=810:h=980:color=red@0.6:t=4" -t 5 check.mp4
```

---

## 8. Export specs per platform (check before each campaign)

| Platform | Resolution / aspect | FPS | Codec / container | Max length | Max size | Source |
|---|---|---|---|---|---|---|
| **Steam trailer** | Up to 1920x1080, 16:9 preferred (4:3 ok) | 30/29.97 or 60/59.94 | H.264 + AAC preferred; .mov/.wmv/.mp4; 5,000+ kbps; 44.1/48 kHz, downmixed to stereo | not stated | not stated | https://partner.steamgames.com/doc/store/trailer |
| **Steam store "About" animations** | Recommended 1170 px wide, up to 4096 px (full-screen option) | n/s | PNG, JPG, GIF, WEBP, MP4, WEBM; set BT.709 | 12 s max | not stated officially (forum reports of 5-8 MB GIF caps, unverified) | https://partner.steamgames.com/doc/store/page/assets ; https://steamcommunity.com/discussions/forum/10/4690027546080461289 |
| **Steam screenshots** | min 1920x1080, 16:9; at least 5 | - | - | - | - | https://partner.steamgames.com/doc/store/assets/standard |
| **TikTok (ads, non-Spark)** | 9:16 recommended, min 540x960 (1080x1920 standard) | n/s | .mp4 .mov .mpeg .3gp .avi; bitrate >= 516 kbps | up to 10 min | 500 MB | https://ads.tiktok.com/help/article/video-ads-specifications?lang=en |
| **TikTok (organic)** | 1080x1920 | 30/60 | MP4/MOV | reported 10 min in-app recording, up to 60 min upload (sources conflict, one says 30 min via Studio) | web ~1 GB reported (conflicting) | https://metricool.com/tiktok-video-length/ ; https://www.shopify.com/blog/how-long-can-a-tiktok-be |
| **Instagram Reels** | 1080x1920 9:16 | 30 | MP4/H.264 | 3 min (announced Jan 2025); 20 min uploads reported later in 2026, reels > 3 min not recommended to non-followers | n/s | https://www.socialmediatoday.com/news/instagram-officially-expands-reels-length-to-3-minutes/737766/ ; https://buffer.com/resources/instagram-reels-length |
| **YouTube Shorts** | Square or vertical (1080x1920 recommended) | up to 60 | MP4 H.264 | 3 min (uploads after 15 Oct 2024) | YouTube upload limits | https://support.google.com/youtube/answer/15424877 |
| **X (Twitter)** | 32x32 to 1280x1024 standard (720p playback); Premium 1080p; aspect 1:3-3:1 | <= 60 (30/60 recommended) | H.264 High, yuv420p, AAC LC >= 128 kbps, video >= 5,000 kbps recommended | Standard 20 min; Premium 6 h | Standard 512 MB; Premium 16 GB | https://docs.x.com/x-api/media/quickstart/best-practices |
| **Bluesky** | MP4 | n/s | MP4 | 3 min (Mar 2025), raised to 10 min (2026 reports) | 100 MB, raised to 300 MB (2026 reports) | https://techcrunch.com/2025/03/10/bluesky-now-lets-users-upload-videos-that-are-up-to-3-minutes-long/ ; https://www.androidheadlines.com/2026/08/blueskys-new-10-minute-video-limit-is-a-direct-shot-at-tiktok.html |
| **Reddit (native)** | 16:9, 1:1, 4:5, 4:3 reported | n/s | MP4/MOV | 15 min | 1 GB | secondary only: https://moviemaker.minitool.com/news/reddit-video-length-limit.html (no official page found) |

Notes:
- X docs list 1280x1024 as the dimension ceiling for standard uploads, which means a 1080x1920 vertical must be downscaled (720x1280 is the recommended portrait size) unless the account is Premium. [S: https://docs.x.com/x-api/media/quickstart/best-practices]
- Steam trailers: no file size or length cap on the trailer page; practical length 60-120 s for the first trailer. [S: Steam trailer doc for absence of cap; length is `practice`]
- Universal social master [practice]: 1080x1920, 60 fps (30 if the game is 30), H.264 High, CRF 18 / ~12-20 Mbps cap, yuv420p, BT.709, AAC 192 kbps 48 kHz, -14 LUFS / -1 dBTP, `+faststart`. Make a 720x1280 variant for X standard accounts.

```bash
# One master -> platform variants
ffmpeg -i master_1080x1920.mp4 -c:v libx264 -profile:v high -crf 20 -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart tiktok_reels_shorts.mp4
ffmpeg -i master_1080x1920.mp4 -vf "scale=720:1280:flags=lanczos" -r 30 -c:v libx264 -profile:v high -b:v 5M -maxrate 6M -bufsize 10M -pix_fmt yuv420p -c:a aac -b:a 128k -movflags +faststart x_standard.mp4
ffmpeg -i master_1080x1920.mp4 -c:v libx264 -crf 23 -maxrate 4M -bufsize 8M -pix_fmt yuv420p -c:a aac -b:a 128k -fs 95M -movflags +faststart bluesky.mp4
ffmpeg -i trailer_master.mov -c:v libx264 -profile:v high -preset slow -b:v 16M -maxrate 20M -bufsize 32M -pix_fmt yuv420p \
  -colorspace bt709 -color_primaries bt709 -color_trc bt709 -r 60 -c:a aac -b:a 320k -ar 48000 -movflags +faststart steam_trailer_1080p60.mp4
```
(`-fs` stops writing at the size limit and truncates; for a hard cap compute bitrate = size / duration instead.) [practice]

---

## 9. Checklists the skill can run

**Before capture**
- [ ] Build hash and seed logged; HUD/debug toggles mapped; dev watermarks off; overlays (Steam/Discord/NVIDIA) off.
- [ ] Engine offline render tested (Godot `--write-movie --fixed-fps`, Unity Recorder, UE MRQ) at 1.5-2x for punch-in, or integer scale for pixel art.
- [ ] Vertical camera/viewport ready if Shorts/Reels/TikTok are planned.
- [ ] Game audio, music and VO on separate stems.

**Before edit**
- [ ] Clips cut, tagged (mechanic, emotion, reads-without-sound, vertical-safe, spoiler).
- [ ] Music licence covers every destination (Steam, YouTube, ads, TikTok) and the account is safelisted.

**Before export**
- [ ] First 3-5 s show gameplay, no logo.
- [ ] Reads with sound off (captions/text cards).
- [ ] Text inside the conservative safe zone (section 7).
- [ ] Loudness -14 LUFS / -1 dBTP measured, not guessed.
- [ ] Every shot is real, reachable gameplay from the current build; pre-release footage labeled.
- [ ] AI use listed; Steam AI disclosure updated if any AI asset appears on the store page; YouTube/TikTok AI label set if realistic synthetic content is present.
- [ ] Specs match table 8 for each destination.

---

## 10. Open questions / to verify before shipping the skill
- Official TikTok organic upload length/size page (sources conflict: 10/30/60 min, 72 MB-4 GB).
- Official Steam per-file size cap for store-page GIF/MP4/WEBM animations (only forum reports found).
- Exact Meta Reels safe-zone numbers after the 2026 Ads Guide reorganisation.
- Reddit official native-video limits page (only secondary sources found).
- Dates for the RuneScape and Subnautica 2 AI ad incidents (not confirmed from fetched pages).
- OBS Hybrid MP4 chapter-marker behaviour by version (from practice; check OBS release notes).
