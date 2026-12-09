# Capture and editing

How to get clean, re-shootable gameplay footage and turn it into clips, shorts and trailers that meet each
platform's specs. Last reviewed: 2026-12

Contents

1. Pick the capture route
2. Engine-native capture
3. Real-time capture (OBS, GPU tools)
4. Build a capture mode in the game
5. Reproducible re-shoots
6. Clipping workflow
7. Editing tools and their licences
8. Captions
9. Vertical safe zones
10. Loudness
11. Trailers: structure, sound, music licensing
12. Export specs per platform
13. AI video and voice
14. Scripts in this skill
15. Pre-flight checklist

## 1. Pick the capture route

- **Trailer shots, hero clips, slow motion:** render offline from the engine (section 2). Frame pacing is perfect
  and resolution is decoupled from the monitor, so you can render 4K or 240 fps on a laptop and just wait longer.
- **Playtests, streams, "that just happened" moments:** real-time capture with a replay buffer (section 3).
- **Anything you will want again in another aspect ratio:** make it reproducible first (section 5). One replayable
  moment can become a 16:9 trailer shot, a 9:16 short and a Steam store loop without luck being involved twice.

If you can edit the game's code, spend a day on the capture mode (section 4) before spending a week posting. It pays
back on every clip for the rest of the campaign.

## 2. Engine-native capture

**Godot 4 Movie Maker.** Renders frames non-real-time, so there are no dropped frames and the output does not
depend on hardware speed ([Godot docs](https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html), 2026).
Works from the editor (movie-reel button) or the command line, including exported builds:

```bash
godot --path . --write-movie out/take01.avi --fixed-fps 60 --resolution 1920x1080 --quit-after 1800
godot --path . --write-movie out/frames/take01.png --fixed-fps 60     # PNG sequence + WAV, keeps alpha
```

- Formats: AVI (MJPEG + PCM, 4 GB cap), PNG sequence + WAV, OGV in editor builds, or your own `MovieWriter` (same source).
- Use `--quit-after N` rather than closing the window; an interrupted AVI/WAV can end up with broken headers.
- Keep the audio mix rate divisible by the FPS or audio drifts (same source).
- `OS.has_feature("movie")` lets the game switch on expensive settings only while recording. Raise 3D scaling above
  1.0 for supersampling; for 2D, render a larger viewport.
- Slow motion: render at 240 fps and blend down with `ffmpeg -i in.avi -vf "tmix=frames=4,fps=60" -crf 15 out.mp4`.
- Live play is out of scope for Movie Maker; record that with OBS.

**Unity Recorder** (package 5.1). Records video, GIF, image sequences, AOVs and audio, with sub-frame accumulation for
motion blur, and can be driven from Timeline. It only runs in the Editor in Play mode, not in builds
([Unity docs](https://docs.unity3d.com/Packages/com.unity.recorder@5.1/manual/index.html), 2026). For clips from a
built game, use OS capture or your own frame dump.

**Unreal Movie Render Queue / Movie Render Graph.** Offline rendering of a Level Sequence with temporal sub-sampling,
better AA and motion blur than real-time; outputs image sequences (JPG default, PNG, 16-bit HDR, alpha) and can be
launched from the command line. Movie Render Graph is still marked Beta in the UE 5.9 docs
([Epic docs](https://dev.epicgames.com/documentation/en-us/unreal-engine/movie-render-pipeline-in-unreal-engine), 2026) (volatile).

**GameMaker and engines without a movie writer:** add a debug mode that locks the game speed, advances one step per
frame and saves the surface to PNG each step, then assemble with ffmpeg. Otherwise use OBS.

Pixel art: render at native size and upscale by an integer with nearest-neighbour so pixels stay square:
`ffmpeg -i in.mp4 -vf "scale=iw*3:ih*3:flags=neighbor" -c:v libx264 -crf 14 -pix_fmt yuv420p up.mp4`.
Everything else: render at 1.5-2x and downscale with Lanczos, which also leaves room to punch in during the edit.

## 3. Real-time capture (OBS, GPU tools)

OBS settings that work for marketing footage (OBS's own guide covers the encoder baselines,
[OBS KB](https://obsproject.com/kb/advanced-recording-settings-guide), 2026; the rest is editing practice):

| Setting | Value | Why |
|---|---|---|
| Output mode | Advanced | Needed for tracks and rate control |
| Container | MKV or Hybrid MP4 | Survives a crash; remux to MP4 later |
| Encoder | NVENC/AMF HEVC or AV1, or x264 | GPU encoders keep the game's frame rate |
| Rate control | CQP 16-18 (x264: CRF 16-18) | Around 18 is commonly called visually near-lossless ([OBS forum](https://obsproject.com/forum/threads/recommended-recording-settings-specs-in-post.142077/), 2026) (anecdotal) |
| Resolution | Base = output = game's native resolution | Scaling in OBS throws detail away before the edit |
| FPS | 60 | Room for half-speed slow motion |
| Keyframe interval | 1-2 s | Faster seeking and cleaner cuts |
| Audio tracks | 1 game, 2 mic, 3 music | Lets you drop the music and re-score with something licensed |
| Replay buffer | 60-120 s on a hotkey | Saves the moment after it happens |

- NVIDIA App instant replay and recording support AV1 and up to 4K 120 fps on supported GPUs
  ([NVIDIA](https://www.nvidia.com/en-gb/geforce/news/nvidia-app-beta-update-av1-performance-tuning), 2024). AMD
  Software has the same pair of features ([AMD FAQ DH-023](https://www.amd.com/en/resources/support-articles/faqs/dh-023.html), 2026).
- AV1 and HEVC masters can stutter in older editors. Transcode to an intra-frame mezzanine (ProRes, DNxHR) before
  editing long sessions.
- Turn off Steam, Discord and GPU overlays and notifications before recording. One toast in a trailer shot means a re-shoot.
- Real-time 60 fps footage cannot be slowed to quarter speed without blending or interpolation artifacts. For slow
  motion, go back to offline rendering.

## 4. Build a capture mode in the game

A capture mode is a set of debug toggles, all reachable by hotkey or command-line flag:

- **HUD and UI off/on**, plus cursor, debug text, FPS counter and build watermark off. Keep the HUD for gameplay
  trailers: Valve says a visible HUD often helps the first trailer read as gameplay
  ([Steam trailer docs](https://partner.steamgames.com/doc/store/trailer), 2026). Hide it for teaser and cinematic beats.
- **Director camera:** free camera with smoothing, zoom/FOV, follow-target and a "frame this actor" preset.
- **Vertical camera:** a second camera or viewport at 1080x1920 framed for portrait, with a HUD layout that keeps
  numbers inside the safe zone (section 9). Godot: a `SubViewport` at 1080x1920 with its own camera, or run with
  `--resolution 1080x1920` and a camera that knows the aspect.
- **Fixed timestep and time scale:** lock the simulation step during capture, and expose slow motion as a time-scale
  multiplier so the offline renderer gets real in-between frames.
- **Deterministic start:** seed and build hash shown on a debug key and written to the log for every take.

Native vertical vs crop: a 9:16 crop of a 16:9 frame keeps only about 32% of the width (607 of 1920 px at 1080p),
so anything outside the middle third is gone. Cropping is acceptable when the action is centred or moves
predictably (use `make-vertical.sh -m offset`); a native vertical render is better whenever the game has a camera
you control. The blurred-background fill keeps the whole frame but shows the game small; use it for UI-heavy games
where the whole screen matters (card games, strategy).

## 5. Reproducible re-shoots

The aim: when a playtest produces a great moment, re-render it exactly, with a different camera, aspect, resolution
or HUD state.

- **Seeds.** Every random roll in the rules comes from a seeded generator owned by the simulation. Wall-clock time and
  unseeded engine RNG inside the rules make re-shoots impossible.
- **Input replay.** Record inputs per simulation tick with the tick number and feed them back through the same code
  path. Files stay tiny; the principle is the one behind deterministic lockstep networking
  ([Gaffer On Games](https://gafferongames.com/post/deterministic_lockstep/), 2026). Floating-point results can
  differ across machines and between debug and release builds, so re-render on the machine and build that recorded
  ([Gaffer On Games](https://gafferongames.com/post/floating_point_determinism), 2026).
- **State snapshots** when the simulation is not deterministic: record transforms and animation state per tick and
  replay visuals only, like a racing ghost. Heavier, but it cannot desync.
- **Director scripts.** A small data file per shot: seed, input file, tick range, camera rig, aspect, HUD state,
  time-scale ramps. Pass it to the offline renderer as user arguments (Godot reads them with
  `OS.get_cmdline_user_args()`):

```bash
godot --path . --write-movie out/goal_16x9.avi --fixed-fps 60 --resolution 1920x1080 -- --shot shots/goal_0412.json --hud on
godot --path . --write-movie out/goal_9x16.avi --fixed-fps 60 --resolution 1080x1920 -- --shot shots/goal_0412.json --camera tight --hud off
```

- **Event log.** Have the game write one line per interesting event (goal, crit, near-death, rare drop, chain
  reaction) with the tick, seed and a magnitude. Clips are then cut around events that really happened, and the log
  doubles as the tag source for the clip library. If the game ships on Steam, the same events can go to the Steam
  Timeline API, where "Featured" events are offered first in players' own recordings
  ([Steamworks ISteamTimeline](https://partner.steamgames.com/doc/api/ISteamTimeline), 2026).
- With a deterministic game, mass-produce candidates: simulate thousands of seeds headless, score the logged events,
  re-render only the top 20-50. The method and its pitfalls (unreadable high scores, bot-looking play, honest
  captions for rare events) are in `wow-moments.md`.

## 6. Clipping workflow

Record long, clip short.

1. **Mark while recording.** Replay-buffer hotkey, a marker hotkey that writes a timestamp, or the in-game event
   log. A spoken slate on the mic track ("mark: triple kill") can be found later in a Whisper transcript.
2. **Find candidates automatically.** `scripts/find-highlights.sh` ranks moments by loudness peaks and scene change,
   and adds the game's event log when you pass one. The event log is by far the strongest signal because it knows why
   something happened; audio is next, visual change is the noisiest (see the ranking in `wow-moments.md`). Feed it
   the game-audio track (no music) or the mic track for human reactions. For splitting long sessions into
   rounds or levels, PySceneDetect works well (`scenedetect -i rec.mp4 detect-adaptive list-scenes`,
   [PySceneDetect docs](https://www.scenedetect.com/docs/latest/cli.html), 2026).
3. **Watch the candidates.** Loud is not the same as interesting. The script's contact sheet (`-c sheet.png`) gives a
   first pass in seconds.
4. **Cut with pre-roll.** The cause sits before the peak: start 4-8 s before it and end 2-3 s after
   (practice, tune per game). Lossless fast cut: `ffmpeg -ss 00:12:03.5 -i rec.mkv -t 8 -c copy clip.mkv` (snaps
   to keyframes). Frame-accurate cut: same with `-c:v libx264 -crf 16`.
5. **Tag in a clip library.** One row per clip in a CSV: source, in, out, seed, build, event type, mechanic shown,
   emotion, reads without sound (y/n), vertical-safe (y/n), spoiler level, quality 1-5, used in.
6. **Keep masters separate from exports.** Every platform file is rendered from a master, never from another export.

## 7. Editing tools and their licences

| Tool | Use it for | Licence notes |
|---|---|---|
| DaVinci Resolve (free) | Trailers, the master edit | Free version exports up to UHD at 60 fps; Studio is a one-time purchase (about $295) for higher resolutions, 10-bit, noise reduction; Studio effects in free leave a watermark ([CineD](https://www.cined.com/davinci-resolve-18-6-free-vs-paid-studio-version/), 2026) (volatile) |
| Premiere Pro | Teams already on Adobe | Subscription |
| CapCut | Fast TikTok-native edits | Library music is a trap, see below |
| ffmpeg + the scripts here | Batch variants, crops, loudness, loops | LGPL/GPL tool; no output restrictions |
| Remotion | Templated videos in React: captions, stat cards, patch-note videos, many hook variants | Free for individuals and companies with up to 3 employees; larger companies need a paid company licence ([Remotion](https://www.remotion.dev/docs/license/pricing), 2026) (volatile) |
| Motion Canvas | Code-driven explainer animations of a mechanic | MIT ([repo](https://github.com/motion-canvas/motion-canvas/blob/main/LICENSE), 2026) |
| MoviePy 2.x | Python batch editing | MIT. Version 2 removed `moviepy.editor` and renamed most methods (`subclipped`, `with_*`), so older tutorials fail ([MoviePy](https://zulko.github.io/moviepy/getting_started/updating_to_v2.html), 2026) |

**The CapCut music trap.** CapCut's licensed "commercial sounds" may be posted only on CapCut, TikTok and TikTok for
Business ([CapCut material licence](https://www.capcut.com/clause/material-license-agreement), 2026). A short cut in
CapCut with library music cannot be reposted as a Reel, a Short, an X post or a Steam trailer. Only templates
marked for commercial use may be used commercially ([CapCut legal](https://www.capcut.com/trust/legal), 2026). Its
June 2025 terms update also drew criticism for the broad licence it takes on uploaded content
([TechRadar](https://www.techradar.com/pro/popular-video-editing-app-capcut-wants-to-use-any-content-you-produce-for-free-forever-heres-what-you-should-know), 2025).
Rule: use CapCut with your own footage and your own music, and keep the master edit and unreleased footage elsewhere.

## 8. Captions

Most feed video plays muted at first, and Valve warns that store trailers may be watched without sound
([Steam trailer docs](https://partner.steamgames.com/doc/store/trailer), 2026). Every short needs on-screen text or
captions.

- Transcribe the clean voice stem, not the final mix; Whisper invents plausible words over music.
  `whisper vo.wav --model turbo --language en --output_format srt --word_timestamps True --max_line_width 22 --max_line_count 1`
  gives one short line per caption ([openai/whisper](https://github.com/openai/whisper/blob/main/whisper/transcribe.py), 2026).
  faster-whisper and WhisperX are faster or align words more tightly.
- Proofread names, game terms and numbers every time.
- Style for vertical: one or two short lines, bold sans-serif, thick dark outline, placed in the lower-middle of the
  frame, above the bottom third that the apps cover. `make-vertical.sh -c captions.srt` burns them in at that position.
- Keep a separate uncaptioned master; captions differ per language and sometimes per platform.

## 9. Vertical safe zones

No platform publishes one fixed pixel safe zone for organic posts (volatile):

- TikTok ships downloadable safe-zone templates with its ad specs, and the zone changes with caption length and ad
  format ([TikTok ads specs](https://ads.tiktok.com/help/article/video-ads-specifications?lang=en), 2026).
  Third-party measurements on 1080x1920 put the covered areas at roughly 130-240 px top, 370-540 px bottom and
  120-150 px on the right ([Socialync](https://www.socialync.io/tools/safe-zones/tiktok), 2026) (unverified).
- Reels: the commonly cited Meta margins are 14% top, 35% bottom and 6% at each side; Meta's own pages disagree with
  each other ([Billo](https://billo.app/blog/meta-ads-safe-zones), 2026) (contested). The profile grid crops to
  about 3:4, so keep the title near the middle.
- YouTube Shorts: Google publishes a universal safe-zone overlay for vertical ads
  ([Google](https://services.google.com/fh/files/misc/universalsafezones-youtube.pdf), 2026).

One conservative zone for all three: keep text and the key action inside **x 90-900, y 270-1250** on a 1080x1920
frame. Check a test export with
`ffmpeg -i short.mp4 -vf "drawbox=x=90:y=270:w=810:h=980:color=red@0.6:t=4" -t 5 check.mp4`.

## 10. Loudness

- YouTube turns loud videos down to a reference widely measured at about -14 LUFS and does not turn quiet ones up;
  YouTube does not publish the number ([Meterplugs](https://www.meterplugs.com/blog/2019/09/18/youtube-changes-loudness-reference-to-14-lufs.html), 2019) (unverified).
- TikTok and Instagram publish no target; third-party figures range from -9 to -16 LUFS and contradict each other
  ([Fora Soft](https://www.forasoft.com/learn/audio-for-video/articles-audio/lufs-targets-per-platform-2026), 2026) (contested).
- Default: master everything at **-14 LUFS integrated, -1 dBTP true peak**, stereo, 48 kHz. Two-pass ffmpeg
  `loudnorm` does this (`make-vertical.sh -l`, `export-variants.sh -l`). ffmpeg's own loudnorm default is -24 LUFS,
  which sounds weak next to other posts, so always set the target.
- Measure the result instead of trusting it: `ffmpeg -i out.mp4 -af ebur128=peak=true -f null -`. Clips with a long
  quiet stretch and one loud hit can land 1-2 LU off target, because loudnorm switches to dynamic mode.
- Under voice-over, duck the music 8-12 dB (practice).

## 11. Trailers: structure, sound, music licensing

What Valve asks for in a store trailer ([Steam trailer docs](https://partner.steamgames.com/doc/store/trailer), 2026):

- The first trailer should be mostly gameplay seen from the player's view. Discovery Queue viewers may give it less
  than 10 seconds.
- The first two trailers show before the screenshots. Steam cuts a 6-second looping micro-trailer from the first
  visible trailer automatically, with no control over which seconds, so trailer #1 must open on strong gameplay.
- Poster frame: 1920x1080 still from the video, ideally without text.

Structure that works for a 60-90 s gameplay trailer (editing practice, in line with trailer editor Derek Lieu's
advice to open on the most distinctive gameplay rather than logos,
[PC Gamer](https://www.pcgamer.com/the-art-of-making-effective-game-trailers), 2026):

| Time | Beat |
|---|---|
| 0-5 s | The hook: the most distinctive mechanic in motion. No logo, no studio card. |
| 5-20 s | What the player does: the core loop in 3-4 clear shots of 1.5-3 s, HUD on. |
| 20-45 s | Escalation and variety: builds, enemies, places. At most one short text card per idea. |
| 45-60 s | The peak moment, landing on the music drop. |
| last 5-8 s | Logo, release window, "Wishlist on Steam", platforms. Hold the end card 3 s or more. |

- Write the shot list from the clip library before opening the editor; every shot should teach the viewer something.
- More cuts are not better cuts. Fast flashy editing can hide the game
  ([Derek Lieu](https://derek-lieu-yrd2.squarespace.com/blog/2023/4/23/more-trailer-editing-is-not-better-trailer-editing), 2023).
- Cut on downbeats for energy. Get beat times with librosa (`librosa.beat.beat_track(y=y, sr=sr, units="time")`)
  and snap cuts to them ([librosa](https://librosa.org/doc/latest/generated/librosa.beat.beat_track.html), 2026).
- Sound: game SFX from clean stems, mixed hotter than in the game, plus whooshes and hits on cuts, plus music.
  Every beat must also read muted.

**Music licensing**

- Best: the game's own soundtrack, if the composer contract covers marketing use. Registering it with Content ID
  will also claim fans' and streamers' videos, so think before doing that.
- Subscription libraries (Epidemic Sound, Artlist, Musicbed, Uppbeat): with Epidemic, videos published during an
  active subscription stay cleared after cancelling, but anything published later gets claimed, even with tracks
  downloaded earlier; safelist channels before posting
  ([Epidemic Sound help](https://help.epidemicsound.com/hc/en-us/articles/26248340314258-Safelisting), 2026) (volatile).
  Personal plans usually exclude paid ads; a trailer you will promote needs a business tier. Keep the licence
  certificate per track and per video for disputes.
- TikTok business accounts only get the Commercial Music Library, and those tracks are licensed for TikTok only
  ([TikTok for Business](https://ads.tiktok.com/resources/help/article/how-to-use-the-commercial-music-library), 2026) (volatile).
- Steam has no Content ID, but the same trailer on YouTube will be scanned. Buy one licence that covers every
  destination.
- Never: a popular song without a sync licence, "no copyright intended" captions, or "royalty-free" packs from
  unknown uploaders.

## 12. Export specs per platform

All of this is volatile; re-check the linked page before a campaign. Researched 2026-12.

| Destination | Frame | FPS | Codec | Length / size limits | Source |
|---|---|---|---|---|---|
| Steam trailer | Up to 1920x1080, 16:9 preferred, 4:3 accepted | 30 or 60 | H.264 + AAC preferred (.mp4/.mov), 5,000+ kbps, 44.1/48 kHz, downmixed to stereo | No stated cap | [Steam](https://partner.steamgames.com/doc/store/trailer), 2026 |
| Steam description animation | 1170 px wide recommended, up to 4096 | - | GIF, WEBP, MP4, WEBM; BT.709 | 12 s max; file size cap not published (forum reports 5-8 MB for GIF, unverified) | [Steam](https://partner.steamgames.com/doc/store/page/assets), 2026 |
| Steam screenshots | 1920x1080 minimum, 16:9, at least 5, gameplay only | - | - | - | [Steam](https://partner.steamgames.com/doc/store/assets/standard), 2026 |
| TikTok | 1080x1920 (min 540x960 for ads) | 30/60 | MP4/MOV, ads need ≥516 kbps | Ads up to 10 min and 500 MB; organic upload length reported from 10 to 60 min (contested) | [TikTok ads](https://ads.tiktok.com/help/article/video-ads-specifications?lang=en), 2026 |
| Instagram Reels | 1080x1920 | 30 | MP4 H.264 | 3 min announced Jan 2025; longer uploads exist but are not recommended to non-followers | [Social Media Today](https://www.socialmediatoday.com/news/instagram-officially-expands-reels-length-to-3-minutes/737766/), 2025 |
| YouTube Shorts | 1080x1920 or square | up to 60 | MP4 H.264 | 3 min for uploads after 15 Oct 2024 | [YouTube Help](https://support.google.com/youtube/answer/15424877), 2026 |
| X | Standard: docs give a 1280x1024 ceiling yet recommend 720x1280 portrait and 1280x720 landscape (use those); Premium: 1080p | ≤60 | H.264 High, yuv420p, AAC-LC ≥128 kbps, ~5,000 kbps video | Standard 20 min / 512 MB; Premium longer | [X developer docs](https://docs.x.com/x-api/media/quickstart/best-practices), 2026 |
| Bluesky | MP4 | - | MP4 | 3 min and 100 MB in 2025; 10 min and 300 MB reported in 2026 (unverified) | [TechCrunch](https://techcrunch.com/2025/03/10/bluesky-now-lets-users-upload-videos-that-are-up-to-3-minutes-long/), 2025 |

Universal social master (practice): 1080x1920, 60 fps (30 if the game runs at 30), H.264 High, CRF 18 with a
~20 Mbps cap, yuv420p, BT.709 tags (Steam asks for BT.709 on store videos), AAC 192 kbps at 48 kHz, -14 LUFS,
`-movflags +faststart`. `export-variants.sh` renders every row above from it.

## 13. AI video and voice

Policy detail lives in `ethics-and-rules.md`. For production, the short version:

- **Low risk:** transcription, captions, audio cleanup, masking, upscaling or denoising real captures. They assist
  real footage without changing what the game looks like.
- **Medium:** machine-translated captions (get a native read; Steam counts localisation as disclosable content),
  your own cloned voice for narration (label realistic synthetic audio on YouTube and TikTok).
- **High:** AI key art, thumbnails or capsules; AI music. Most of the backlash below came from these.
- **Do not:** animate stills into fake "gameplay" or show anything the game does not do. UK advertising rulings treat
  footage that does not reflect real play as misleading, and small-print disclaimers do not fix it
  ([ASA](https://www.asa.org.uk/news/don-t-hate-the-player-hate-the-game-play-misleading-gameplay-in-videogame-ads.html), 2026).

Platform labels (volatile): YouTube requires disclosure of realistic altered or synthetic content
([YouTube Help](https://support.google.com/youtube/answer/14328491), 2026); TikTok requires labels on realistic
AI content and auto-labels files carrying C2PA credentials
([TikTok](https://support.tiktok.com/en/using-tiktok/creating-videos/ai-generated-content), 2026); Steam's AI
disclosure covers content players consume, which coverage says includes store-page marketing
([GamingOnLinux](https://www.gamingonlinux.com/2026/01/valve-tweak-steam-ai-disclosure-form-for-developers-to-clarify-its-for-content-consumed-by-players), 2026).
Voice actors: the 2025 SAG-AFTRA video game agreement requires informed consent and a specific description of use
for digital replicas ([TheWrap](https://www.thewrap.com/sag-aftra-video-game-deal-details/), 2025).

Backlash cases worth knowing: Snail's AI-animated ARK: Aquatica trailer, which the developers said marketing made
without them ([80.lv](https://80.lv/articles/ark-survival-evolved-s-ai-animated-trailer-was-created-by-the-marketing-department-said-dev), 2025);
Postal: Bullet Paradise, cancelled a day after its reveal over AI promo art
([Decrypt](https://decrypt.co/351204/new-postal-game-canceled-one-day-after-reveal-generative-ai-allegations), 2025);
a RuneScape trailer Jagex pulled after players spotted AI art from a partner
([Kotaku](https://kotaku.com/runescape-developer-jagex-takes-down-trailer-gen-ai-2000739980), date unverified).
In each case the studio blamed a contractor or department and players did not accept it. Put "no generative AI in
deliverables without written approval" in every agency and freelancer contract.

## 14. Scripts in this skill

All need bash and ffmpeg/ffprobe; see `scripts/README.md` for options and examples.

| Script | Does | Typical call |
|---|---|---|
| `find-highlights.sh` | Ranks candidate moments by loudness peaks, scene change and an optional event log; prints clip in/out times and an optional contact sheet | `find-highlights.sh -n 20 -c sheet.png session.mkv` |
| `make-vertical.sh` | 16:9 to 9:16: centre crop, crop at an x offset, or blurred fill; trim, burned captions, loudness | `make-vertical.sh -m offset -x 300 -s 12 -e 24 -c cap.srt -l in.mp4 short.mp4` |
| `export-variants.sh` | One master to TikTok, Reels, Shorts, X, Steam trailer, Steam WebM and GIF loops | `export-variants.sh -l short_master.mp4` |

Typical chain: `find-highlights.sh` on a session, watch the top candidates, `make-vertical.sh` with the chosen
in/out, final touches in an editor, then `export-variants.sh` on the finished master.

## 15. Pre-flight checklist

- [ ] Footage comes from the current build, every shot is reachable in normal play, pre-release footage is labelled.
- [ ] First 3 seconds show gameplay; no logo opening.
- [ ] Reads with the sound off.
- [ ] Text inside the safe zone (x 90-900, y 270-1250 on 1080x1920).
- [ ] Loudness measured at about -14 LUFS / -1 dBTP.
- [ ] Music licence covers every destination, channel safelisted.
- [ ] AI use listed; platform labels and Steam disclosure updated where they apply.
- [ ] Specs checked against section 12 on the day of upload.
