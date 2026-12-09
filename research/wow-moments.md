# Wow moments: finding, making and picking the clip-worthy moments of a game

Research notes for the `game-marketing` skill. Compiled 2026-12-09.
Scope: what makes a moment clip-worthy, how to find those moments in a game that already exists, how to design more of them, how to rank them, and how to detect them automatically.
Out of scope, because other notes cover it: Steam page mechanics, short-form platform algorithms, press and creator outreach, genre planning.

Conventions:
- Every concrete claim has a source URL and the source's publication date where known.
- `[ANECDOTAL]` marks a single person's claim, a vendor's claim or a sponsored piece with no data behind it.
- `[SYNTHESIS]` marks a recommendation that combines sources or is my own working method. No source backs it directly.
- `[UNVERIFIED]` marks a figure that only one outlet reports or that disagrees with other outlets.
- Research gap: the web search budget ran out before I could cover Vlambeer's "Art of Screenshake", near-miss psychology papers, NVIDIA Highlights or Overwolf/Outplayed auto-capture. Those sections use only sources fetched before that point, plus local ffmpeg tests.

---

## 0. Core thesis, in sources' own terms

- The "unit of conversation" has become the roughly 15-second video, and clips that friends share act like word-of-mouth, which people trust more than sponsored content. Medal's advice: "Leave the weird in the game." Medal CEO Ken Colton and VP Alexandra Takei, GamesBeat Summit 2026 session recap, 2026-06-23. https://blog.medal.tv/posts/gamesbeat-medal `[ANECDOTAL: sponsored, and the sponsor is a clipping company]`
- "For some games, the hook is the game": in DON'T SCREAM, the microphone hears you scream and resets the run, and streamer reactions carried most of the marketing. He reports 100k+ copies sold in under a week and 1M+ across the IP. Joe Henson (Indie Game Joe), 80.lv interview, 2026-08-18. https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe `[ANECDOTAL: self-reported sales]`
- In the same interview, Henson says unscripted funny footage usually beats footage a team staged for weeks, that viewers decide in about 1.5 s, and that clips around 1 minute at the highest available quality work well. Same source. `[ANECDOTAL]`
- Day[9] at GDC Next, 2013: make the game readable at a glance, give viewers choices they want to argue about ("What would I do differently?"), and make moments recordable in discrete chunks. He also said community-made video was close to 50% of a game's YouTube content. Game Developer, 2013-11-05. https://gamedeveloper.com/business/how-to-make-your-games-better-to-stream-according-to-day-9-
- Rami Ismail and Adam Saltsman: spectators and first-time players need the same thing, which is clarity about what is happening, whether the player is in danger and what might happen next. Ismail calls "designing for spectatorship" a design specialization of its own. Game Developer, 2015-10-20. https://gamedeveloper.com/business/spectators-and-players-need-the-same-thing-from-your-game-design
- A 2026 GodotCon talk treats shareable moments as something you design rather than leave to chance, using five levers: pacing, anticipation, novelty, clarity and payoff. Cory Darby (A Game About Feeding A Black Hole, which he says grossed over $1M), "Making Gameplay Moments Stick", GodotCon Boston, 2026-07-21. https://talks.godotengine.org/godotcon-boston-2026/talk/KS9XRD/

Takeaway for the agent `[SYNTHESIS]`: marketing does not invent a wow moment. It finds one the game already produces, cuts it so that a stranger can read it, and pushes the team to make that kind of moment happen more often and read more clearly.

---

## 1. What makes a moment clip-worthy: taxonomy

Every clip-worthy moment breaks an expectation that the viewer formed within the clip itself. The categories below are different ways of setting up that expectation and breaking it `[SYNTHESIS]`.

### 1.1 Evidence on what actually gets clipped

- **Twitch "epic moments" study.** About 2 million viewer-recommended Twitch clips (5–60 s) plus their chat logs. The MINT model used chat, emotes, video frames, view counts and streamer information. Emotes and audience reactions turned out to be the critical signals. Detected moments spanned victories, humor, awkwardness and embarrassment: failing, funny, outplay and non-game moments. Humans mostly picked game-winning moments. The algorithm surfaced more variety, and raters found those picks as enjoyable as human ones. Song, Park and Cha, EPJ Data Science 10, published 2021-08-18. https://doaj.org/article/397f582cfeed40cdaf9164a91fcc586a ; authors' summary 2021-09-02: https://blogs.biomedcentral.com/on-physicalsciences/2021/09/02/epic-moments-live-streaming/
  - Implication: people over-weight wins when they pick clips by hand. Fails, awkward moments and comedy are under-picked and also get clipped.
  - The same authors distinguish "epic moments", which are enjoyable, from "highlights", which are informative. Marketing clips are epic moments. Tutorials and patch notes are highlights.
- **Twitch's own analysis** used emote mixes per time bin (PogChamp for awe/hype, Kappa for irony, WutFace for disgust/shock) as signals of the content theme around a clip. Ariel Sagalovsky, Twitch blog, 2017-10-05. https://blog.twitch.com/en/2017/10/05/using-chat-emotes-as-signals-for-content-themes-13c31d4a0f74/ (page refused automated fetch; details from search snippets)
- **Medal's list of what players clip:** competitive highlights, unexpected bugs, narrative reveals, funny interactions, memorable experiences. 2026-06-23. https://blog.medal.tv/posts/gamesbeat-medal `[ANECDOTAL]`
- **Mega Cat Studios:** physics bugs, co-op failures and hard-to-repeat wins often beat traditional marketing because they read as authentic. Their "viral loop" is a simple player action, an unexpected game response and an instantly understandable result. 2026-05-08. https://megacatstudios.com/blogs/gaming-news/mega-cat-gaming-news-clip-it-or-skip-it `[ANECDOTAL: editorial, no data]`

### 1.2 Taxonomy with real examples

| Type | The expectation it breaks | Real example (source) | What the viewer needs to see |
|---|---|---|---|
| **Surprise / reversal** | "This is going one way" | Lethal Company: a scream that fades into the distance because proximity voice follows room acoustics, funny and scary at once. Windows Central / inkl, late 2023. https://www.inkl.com/news/this-viral-lethal-company-clip-perfectly-illustrates-why-this-pc-game-is-blowing-up-right-now | A calm baseline for 1–3 s, then the break |
| **Escalation / chain reaction** | "It will stop soon" | Balatro: hands that score millions or billions, numbers ticking up while the sound effects escalate (PC Gamer interview; GMTK analysis). https://www.pcgamer.com/i-dont-play-poker-at-all-says-solo-developer-who-made-the-poker-roguelike-i-cant-stop-playing/ ; https://gmtk.substack.com/p/balatros-cursed-design-problem. LocalThunk: the fun is setting up "your Rube Goldberg machine and watch it go" before you know if the hand wins (quoted from a video transcript, `[ANECDOTAL]`) | A visible counter or meter, with each step bigger than the last |
| **Near-miss / clutch** | "They're dead" | Overwatch's Play of the Game "Life Saver" and "Shutdown" categories (patent coverage). https://www.pcgamer.com/blizzard-wants-to-patent-overwatchs-play-of-the-game-feature | Danger shown in the UI (health, timer) before the save |
| **Fail / downfall** | "They've got this" | Only Up! (June 2023): big streamers losing long climbs in one fall. One Streams Charts report says a single streamer passed 1M hours watched on it that month. https://streamscharts.com/news/onlyup-stats ; https://dexerto.com/gaming/best-only-up-streamer-fails-from-dr-disrespect-nickmercs-ishowspeed-more-2195253. PEAK's award citation praised "amazing clips of your friends falling down a 100 ft cliff". The Streamer Awards, Dec 2025. https://x.com/StreamerAwards/status/1997457243785322978 | Height or progress shown on screen, so the loss has a size |
| **Absurd physics / emergence** | "Games don't do that" | Goat Simulator: the alpha video passed 1M views in two days. The studio fixed only crash bugs and left the physics glitches in. https://en.wikipedia.org/wiki/Goat_Simulator ; https://www.gamasutra.com/business/the-hilarious-success-story-of-i-goat-simulator-i-. R.E.P.O.: physics plus proximity chat, where the character's jaw opens in proportion to mic volume (developer quote in Yahoo/PC Gamer coverage, 2025). https://tech.yahoo.com/gaming/articles/repo-kinda-blew-developer-asks-144451294.html | One clean cause, then the absurd effect |
| **Comedy of character** | "That's a normal protagonist" | Untitled Goose Game: the October 2017 reveal trailer went viral on social media, and the team took that as proof the concept worked. It shipped almost 2 years later. https://en.wikipedia.org/wiki/Untitled_Goose_Game | The goal and the victim are both readable |
| **Horror jump / scream** | "Quiet means safe" | PEAK's viral clip "THE SCREAM", which Nick Kaman showed at GDC 2026 to argue that a first-person camera plus eyes and mouths that animate with voice amplify proximity chat. Game Developer, 2026-03-10. https://www.gamedeveloper.com/business/peak-co-developer-aggro-crab-shares-lessons-in-friendslop. DON'T SCREAM, where the player's own scream is the failure condition (80.lv, 2026-08-18) | A real human reaction (voice, face cam) is the payload |
| **Skill expression / outplay** | "That's impossible" | Overwatch Sharpshooter scoring counts distance and whether the shooter or target is airborne (patent). https://www.pcgamer.com/blizzard-wants-to-patent-overwatchs-play-of-the-game-feature. Day[9]'s Super Meat Boy run as a "discrete chunk" (2013) | The difficulty has to be legible without the game's vocabulary |
| **Big numbers / power fantasy** | "Numbers stay small" | Balatro (above). Vampire-Survivors-style screen fill `[SYNTHESIS: no fetched source]` | A number readable at phone size |
| **"How did that happen?" / systemic story** | "Events are scripted" | RimWorld, designed as a "story generator" that leans on apophenia, the way players read more story into events than the mechanics encode. Named characters, about 12 colonists. https://gamedeveloper.com/design/the-simulation-dream ; https://hn.jakechampion.name/reader/https://www.rockpapershotgun.com/2016/08/12/how-rimworld-generates-great-stories (RPS 2016-08-12) | Fewer, named agents, so viewers can track who did what |
| **Social betrayal / friendship test** | "Teammates help" | PEAK's "Rule Zero: never abandon a friend in need", which players quote to each other in character. Ghosts keep voice chat after death. GDC 2026 recap, 2026-03-10 (link above) | Two or more voices, and a clear moment of choice |
| **Meta / the game knows** | "The game can't hear or see me" | DON'T SCREAM (mic input). Content Warning, whose core loop is filming scary things to go "viral" in-game. Landfall gave it away free for 24 h and ~6.2M claimed it. GamesRadar / Game Developer, April 2024. https://gamedeveloper.com/business/content-warning-opens-to-near-205k-players-nets-6-2m-owners-at-launch | The real-world input and the in-game consequence in one frame |
| **Satisfying feedback / juice** | Expectation is met, but louder | "Juice It or Lose It" (Jonasson & Purho, 2012): a plain breakout clone gains particles, screenshake, sound and animation one layer at a time. GDC Vault listing: https://gdcvault.com/play/1016487/contactUs ; summary: https://en.wikipedia.org/wiki/Game_feel. Later critique: not all juice is good juice, so use it in moderation and in context (https://arxiv.org/abs/2011.09201) | Works muted only if the visuals carry it (see 4.3) |

### 1.3 Underlying ingredients

These come from Darby's five levers, Ismail/Saltsman's clarity, Mega Cat's viral loop and the MINT categories. `[SYNTHESIS]`
1. **Baseline**: the viewer must understand the normal state within about 1–2 s. Zukowski's "anchor" (the familiar, at-a-glance part) does this job. GameDiscoverCo, 2022-11-07. https://newsletter.gamediscover.co/p/how-to-get-to-your-games-hook-quick
2. **Stakes**: something visible can be lost or won (a health bar, height, a score, a friend).
3. **Anticipation**: a short build. Darby lists anticipation as its own lever (2026-07-21).
4. **Break**: the surprise, escalation, fail or outplay.
5. **Payoff and reaction**: the result stays on screen long enough to read, ideally with a human reaction (voice, face, chat). The MINT study found reactions are the strongest signal of an epic moment (2021).

---

## 2. How to find these moments in an existing game

### 2.1 Playtest observation (cheapest, highest signal)
- Valve's GDC 2009 talk ("Valve's Approach to Playtesting", Mike Ambinder) lists direct observation, including reading players' expressions, as a core method. It notes that face recording gives a strong emotional signal but is intrusive. https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf (slides; detail from search summary)
- Valve's GDC 2011 work went as far as biofeedback (skin conductance, heart rate, eye tracking) on Portal 2, L4D2 and Alien Swarm. https://gamedeveloper.com/design/video-how-valve-uses-biofeedback-to-make-better-games. A solo dev does not need sensors: laughter, shouting, leaning in and "wait, what?" are the cheap version.
- Brian Cronin, GDC 2026, "Playtesting Process for Ultra Small Teams": run one-on-one live sessions and note moments that drew a laugh or other emotional reaction, alongside pain points and confusion. Slides: https://media.gdcvault.com/gdc2026/Slides/Cronin_Brian_PlaytestingProcessForUltraSmallTeams.pdf ; related article https://www.gamedeveloper.com/design/how-you-yes-you-can-benefit-from-1-on-1-synchronous-playtesting
- Indie practice: timestamp every line of the session log. ModDB post on playtesting Sequence Storm. https://www.moddb.com/features/get-testers-playing-your-indie-game-now `[ANECDOTAL]`

**Solo-dev protocol** `[SYNTHESIS]`:
1. Record every playtest: screen, game audio, mic and face if the tester agrees. OBS replay buffer or Steam Game Recording (2.4) are fine.
2. While watching, press a hotkey that writes `t, tag` to a CSV. Tags: `LAUGH`, `SHOUT`, `LEAN`, `WHAT`, `SILENCE-FOCUS`, `TELL` (the tester turns to someone to describe what happened).
3. After the session, ask three questions and write the answers verbatim:
   - "What would you tell a friend about what just happened?" (this gives the one-sentence test, 4.2)
   - "What was the moment you'll remember?"
   - "Did anything happen that you didn't think the game could do?"
4. Cut ±10 s around every tagged timestamp. Watch only those cuts.
5. Repeated tags at the same game event across testers mark a *reliable* wow moment, which is the kind worth designing more of. A one-off is a clip candidate only.

### 2.2 Telemetry triggers: log "interesting events" in the game itself
- Steam already gives games a way to mark clip-worthy events. `ISteamTimeline::AddInstantaneousTimelineEvent` / `AddRangeTimelineEvent` take a title, icon, priority, time offset and a clip priority. `k_ETimelineEventClipPriority_Featured` means "user is likely to want a clip", and "Featured events will be offered before Standard events". `_Standard` means the user may want a clip. `_None` means not clip material. `SetTimelineTooltip` describes the current game state, and `StartGamePhase`/`AddGamePhaseTag` group a run or match. https://partner.steamgames.com/doc/api/ISteamTimeline (accessed 2026-12-09)
- Valve's own Left 4 Dead example marks "Healed" as Standard and "Incapacitated" as Featured. Valve treats a near-death setback as more clip-worthy than a routine heal. https://partner.steamgames.com/doc/features/timeline
- Overwatch's Play of the Game is the canonical in-game version of this. Events are scored across categories (High Score, Life Saver, Sharpshooter, Shutdown), with modifiers such as shot distance and whether players were airborne. The highest-scoring category wins. Environmental kills rank high, and some area-of-effect ultimates were weighted down. https://www.pcgamer.com/blizzard-wants-to-patent-overwatchs-play-of-the-game-feature ; https://dotesports.com/overwatch/news/how-does-overwatch-decide-play-of-the-game
  - Lesson from Blizzard's lead engineer Rowan Hamilton (GameSpot, 2016): they tuned the weights by replaying recorded games with tweaked numbers, and healing burst ultimates kept "freaking out" the algorithm (Zenyatta won POTG too often). https://www.gamespot.com/articles/how-overwatch-picks-play-of-the-game-moments/1100-6440308/ → **Any interest score needs normalisation by event type, or one event type will dominate.**

**What to log** `[SYNTHESIS]`. Emit one structured line per event: `{t, run_id, seed, type, actors, magnitude, before_state, after_state}`. Good event types:
- *Magnitude spikes*: damage, score or combo multiplier above the run's p95, or above the all-time p99 for the build.
- *State swings*: win probability, health or lead changing sign or moving more than X within Y seconds (comebacks, collapses).
- *Near-miss*: survived at ≤5% HP, scored at the buzzer, caught the ledge.
- *Rarity*: an event type or combination with a base rate under 1% across all logged runs.
- *Chains*: N or more causally linked events within a short window (a chain-reaction depth counter).
- *Firsts*: first time a player sees content X (reaction clips).
- *Social*: several players within proximity-chat range when an event fires.
- *Player input anomalies*: a burst of inputs, a long pause followed by action, a rage-quit within 5 s.

### 2.3 Ask what players tell friends
- The epic-moment literature identifies moments by the crowd's reactions, not the designer's intent (MINT, 2021). Outside playtests, the equivalent is reading what players write. PEAK's team found that players shared reactions to each day's map on Reddit and Discord without being asked, and Kaman says this became community nobody planned. GDC 2026 recap, 2026-03-10. https://www.gamedeveloper.com/business/peak-co-developer-aggro-crab-shares-lessons-in-friendslop
- Sources to mine `[SYNTHESIS]`: Steam reviews (sentences that begin "I", "my friend", "we" and contain an event), Discord channels where players post clips, Reddit post titles, YouTube comments with timestamps (viewers timestamp the moment they loved, which is free labelled data).

### 2.4 Review streams and recordings of your playtesters
- Steam Game Recording (beta from 2024-06-27) records in the background, places markers automatically for achievements and screenshots, and lets players save clips, export MP4 and share them by link or QR. Developers can feed it events through the Timeline API. Game Developer, 2024-06-27. https://gamedeveloper.com/pc/steam-debuts-new-game-recording-tool-in-beta-form
- With playtesters' consent, ask them to turn on recording and send the clips they saved. A tester saving a clip is a strong vote that the moment is worth sharing `[SYNTHESIS]`.
- On live streams, chat bursts and emote spikes are the best documented crowd signal (MINT 2021; Twitch blog 2017; Google patent US10972524B1, "Chat based highlight algorithm", which uses chat activity volume. https://patents.google.com/patent/US10972524).

### 2.5 Scan long recordings for audio and visual peaks
See section 5 for commands. Audio loudness (mic plus game) is the cheapest proxy for excitement. Research on esports broadcasts finds caster pitch, tone and volume useful for spotting highlights (Valero et al., CEUR Vol-4055. https://ceur-ws.org/Vol-4055/icaiw_wdea_5.pdf), and multimodal audio+video models beat single-signal ones (Ringer, Nicolaou & Walker, "Autohighlight", Machine Learning with Applications, published 2022-06-03, DOI 10.1016/j.mlwa.2022.100338. https://eprints.whiterose.ac.uk/186731).

### 2.6 Deterministic simulation: mass-produce candidates, then filter
This works when the game's rules are deterministic from a seed plus inputs (roguelikes, auto-battlers, sports or physics sims with fixed timestep). `[SYNTHESIS]`, with precedents:
- Overwatch re-ran recorded matches with changed POTG weights to tune its highlight picker (GameSpot 2016, above). That is replay-based candidate scoring.
- Seeds are already a sharing currency. Spelunky 2 seeded runs fix layout, items and enemies, and players swap seed codes for good starts. https://primagames.com/gaming/spelunky-2-guide-seeded-runs. A 2014 community tool for Spelunky 1 existed so players could share seeds for friendly competition. https://pcgamer.com/spelunky-custom-seed-utility-lets-you-generate-and-repeat-your-own-set-of-levels
- PEAK's daily mountain is the same for everyone, which turned the map into a shared talking point (GDC 2026 recap).

**Workflow**:
1. Headless sim: run N thousand seeds/matches at max speed with AI or scripted inputs and log events (2.2). No rendering.
2. Score each event window with the criteria in 4.1, normalised per event type (the Overwatch lesson).
3. Keep the top K (20–50). Store `(seed, inputs, frame range)`.
4. Re-run only those with rendering and capture. With determinism, the same seed and inputs reproduce the same moment frame for frame.
5. A human or vision model reviews the renders against the checks in 4.2–4.5. Expect most to fail on readability even when the numbers look good.
6. Feed what you learn back into the score.

Pitfalls:
- **The sim lies about context.** A moment that scores high on numbers can be unreadable because the camera is wrong, the actors overlap or the cause happened off-screen. Always look at the rendered frames before choosing.
- **AI players produce AI-looking play.** Clips that look like bots (perfect pathing, no hesitation) read as fake. Prefer real playtest inputs replayed on seeds, or human-like noise.
- **Be honest about provenance.** A clip from a cherry-picked seed is still real gameplay. Presenting a 1-in-10,000 event as typical misleads buyers. Captions such as "this happened once in our testing" stay honest and often perform better ("how did that happen" framing).
- **Paid push only amplifies.** Test candidates organically at low volume first; paid promotion multiplies footage that already works. https://findclout.com/blog/how-to-market-an-indie-game-on-tiktok `[ANECDOTAL: vendor blog]`

---

## 3. How to make a game more clip-able (design side)

### 3.1 Readable at a glance
- Zach Gage, GDC 2018: design for the person glancing at a stranger's screen on a train or in a feed. His "band poster" rule says the game should read at three distances. Game Developer, 2018-05-03. https://gamedeveloper.com/design/video-how-to-build-games-that-can-be-understood-at-a-glance
- Ismail/Saltsman 2015: big obvious indicators (health bars, meters, timers); keep critical information on screen continuously, not only when it is introduced. Nuclear Throne shows the name of a mutation for a few seconds after it is picked so spectators can follow. Street Fighter's state reads from a single screenshot. https://gamedeveloper.com/business/spectators-and-players-need-the-same-thing-from-your-game-design
- Day[9] 2013: viewers who skipped the tutorial need summary information, meaning the objective and how strong the player currently is. https://gamedeveloper.com/business/how-to-make-your-games-better-to-stream-according-to-day-9-
- Mega Cat 2026: clips come without a tutorial, so they need readable silhouettes, clear stakes and recognisable outcomes. https://megacatstudios.com/blogs/gaming-news/mega-cat-gaming-news-clip-it-or-skip-it `[ANECDOTAL]`
- Fall Guys: Mediatonic aimed at streamers and wanted players to share it that way. Controls anyone can pick up, a spectator mode, and they skipped an in-game announcer because streamers' own commentary fit the game better. The closed beta reportedly drew 5M+ hours watched on Twitch. https://wccftech.com/fall-guys-interview-with-joe-walsh-bloodless-battle-royale-incoming/ ; https://www.gamesradar.com/fall-guys-interview (2020) `[hours-watched figure UNVERIFIED in fetched sources]`

### 3.2 Juice and game feel, but in the service of reading
- Juice is abundant feedback layered on an interaction (particles, shake, sound, animation). "Juice It or Lose It" (Jonasson & Purho, 2012) is still the reference demonstration. https://gdcvault.com/play/1016487/contactUs
- Academic follow-up: juice is part of game feel, not all of it, and too much of it hurts. https://arxiv.org/abs/2011.09201 (2020)
- Clip rule `[SYNTHESIS]`: juice should *mark* the moment (a freeze frame on impact, a camera punch-in, a score pop), not bury it. Clips often run muted (4.3), so visual juice matters more than audio juice for the share, while audio juice drives the player's own reaction, which is what makes a stream clip.
- A practitioner example: Henson says a robot-vacuum game went viral after the developers acted on his notes about louder sound, more visible dirt and wall-bump feedback, then cut a new trailer. 80.lv, 2026-08-18 `[ANECDOTAL: game unnamed]`

### 3.3 Visible cause and effect
- A good viral loop is one simple player action, one unexpected response and a result anyone can read (Mega Cat 2026, `[ANECDOTAL]`). Chaos still needs consistent rules, or it becomes noise (same source).
- Goat Simulator kept its physics glitches and fixed only crashes. https://en.wikipedia.org/wiki/Goat_Simulator ; Medal: "Leave the weird in the game" (2026). Careful `[SYNTHESIS]`: keep the *funny* weirdness that is visible, and fix anything that loses progress or confuses cause and effect.
- R.E.P.O. ties the avatar's jaw to mic volume, so a voice event becomes a visible event and the clip reads without audio (Yahoo/PC Gamer coverage 2025, link above).
- PEAK: a first-person camera plus eyes and mouths that animate with voice make proximity chat visible. Requiring players to take items out of each other's backpacks adds "one more layer of friction" that pushes them to interact. GDC 2026 recap, 2026-03-10.

### 3.4 Social and voice systems as clip engines
- Lethal Company, R.E.P.O., PEAK and Content Warning all went viral on proximity voice chat. Voice that fades with distance and room acoustics turns ordinary moments into funny or scary ones. https://www.inkl.com/news/this-viral-lethal-company-clip-perfectly-illustrates-why-this-pc-game-is-blowing-up-right-now ; https://www.gamedeveloper.com/business/peak-co-developer-aggro-crab-shares-lessons-in-friendslop
- PEAK: dead players stay in voice chat as ghosts, which keeps the commentary going after a death. The airport chess board exists partly to give streamers something to play with. https://www.gamespot.com/articles/the-inexplicable-features-of-peak-explained/1100-6538762/ (2026)
- Numbers: PEAK passed 5M sales in under a month (developer-reported) and was named Stream Game of the Year at The Streamer Awards (Dec 2025). https://www.notebookcheck.net/Peak-climbs-past-5-million-sales-in-under-a-month-earning-devs-millions-off-a-month-long-jam.1056949.0.html. A 10M+ figure from Aliena Analytics is `[UNVERIFIED]`. GamesRadar later cited 11M copies. https://www.gamesradar.com/games/co-op/after-a-few-months-of-work-led-to-11-million-copies-sold-on-steam-peak-devs-embrace-what-many-companies-refuse-to-learn-were-not-going-to-continually-have-a-graph-go-up/
- R.E.P.O.: early access launched 2025-02-26, peak concurrent users were reported between 230k and 271k depending on the date, and reviews were ~96% positive. The studio's previous game had peaked just over 600 players. https://80.lv/articles/this-indie-co-op-horror-goes-viral-seeing-over-230k-concurrent-players ; https://www.gamepressure.com/newsroom/lets-just-fail-quickly-how-a-game-meant-to-flop-became-a-steam-hi/z07dad (2025-04-24)
- Caution `[SYNTHESIS]`: voice-driven clips sell the *experience with friends*, and they only work if the target buyer has friends to play with. Single-player games should look for a different clip engine (big numbers, physics, reversals).

### 3.5 Shareable outcomes, seeds and replay
- **Seeds**: put the seed on the results or death screen and make it copyable. A seed lets viewers reproduce the clip or attempt the same run, which turns a clip into a challenge (Spelunky 2, see 2.6). Daily or shared maps create common reference points (PEAK daily mountain).
- **Discrete chunks**: let players capture a short, complete feat such as a level, a run or a round (Day[9] 2013).
- **Replay / instant replay / killcam**: Overwatch's POTG shows that the game can pick and present the highlight itself at the end of a match. Precedents beyond POTG were not fetched this session `[gap]`.
- **Photo mode**: no developer-published usage rates turned up. The best proxy is a 2021 study of Instagram posts in which Ghost of Tsushima accounted for 12.9% of photo-mode-style posts among the games measured. https://europeangaming.eu/portal/latest-news/2021/07/05/95608/its-official-ghost-of-tsushima-is-the-most-beautiful-open-world-game-ever-made `[ANECDOTAL: PR-style study]`. Photo mode helps scenic and character-driven games and adds little to systemic or comedy games `[SYNTHESIS]`.
- **Built-in clip hooks**: implement the Steam Timeline API so that your most clip-worthy events (2.2) are tagged Featured. Players' Steam recordings then offer your moments first. https://partner.steamgames.com/doc/api/ISteamTimeline

### 3.6 Streamer mode
- Common features: mute or replace licensed music (Rocket League "Streamer Safe Music", Guardians of the Galaxy), hide player and server names (Fortnite, Rust), and one-switch presets (Sea of Thieves turns off names, invite notifications and copyrighted music). https://www.epicgames.com/help/rocket-league-c-202300000001622/a202300000015836 ; https://support.seaofthieves.com/articles/360025627113-Streaming-Support ; https://www.digitalmusicnews.com/2020/11/19/games-adapt-streamer-friendly-mode/ (2020-11-19)
- Failure mode: Life Is Strange: True Colors' streamer mode replaced music with silence, and clips showed characters dancing to nothing. https://www.pcgamer.com/life-is-strange-streamer-mode (2021-09). Replacement tracks beat silence.
- Indie default: commission or license music that is cleared for streaming in the first place, which makes a streamer mode for music unnecessary. Twitch Creator Camp makes a similar suggestion. https://twitch.tv/creatorcamp/en/paths/copyrights-and-your-channel/resources-and-tools-to-help-streamers-build-good-habits
- Publisher guideline pages also help, for example Annapurna's creator guidelines for Mixtape. https://annapurnainteractive.com/mixtape/creator-guidelines

### 3.7 Pressure toward clip moments, used carefully
- Design levers from Darby (2026): pacing (space between peaks, so peaks stand out), anticipation (telegraph the coming peak), novelty, clarity, payoff.
- Frustration is a clip engine too (Getting Over It, Only Up!). Streamers channelled rage into Getting Over It, and it briefly outsold PUBG on Steam's sales chart (Kotaku, Dec 2017. https://kotaku.com/1821198169, via search snippet). Whether Foddy designed it *for* streamers is disputed. Treat that as a by-product, not a recipe.
- Players' own reactions are the payload in many viral clips (DON'T SCREAM, Lethal Company, PEAK). A design that provokes a vocal reaction (a scare, a fall, a betrayal, a reveal) produces more clips per hour of play than one that produces quiet satisfaction `[SYNTHESIS]`.

---

## 4. Ranking and selecting moments

### 4.1 Scoring rubric (0–2 each, 20 max)
`[SYNTHESIS]` built from the sources above. Score every candidate before editing.

| # | Criterion | 0 | 2 | Basis |
|---|---|---|---|---|
| 1 | **First-frame strength**: is the first frame interesting as a still? | Menu, fade-in, logo, empty scene | Action in progress, a clear subject, stakes visible | Henson: ~1.5 s attention window (80.lv 2026-08-18); FindClout: the first second decides retention `[ANECDOTAL]` |
| 2 | **Baseline in ≤2 s**: does a stranger know the genre and the goal? | Needs the tutorial | The anchor is obvious | Zukowski anchor; Lieu order genre→hook→content (GameDiscoverCo 2022-11-07) |
| 3 | **One-sentence test**: can you caption it in ≤12 words without jargon? | Needs a paragraph | "He survives on 1 HP and wins the cup" | Day[9] "what would I do differently" (2013); Mega Cat "understandable result" |
| 4 | **Works muted** | The payoff is a sound or a voice line | The payoff reads visually; captions cover voice | Common feed behaviour; R.E.P.O.'s jaw makes voice visible `[SYNTHESIS]` |
| 5 | **Context-free readability**: silhouettes, stakes and outcome are clear | Cluttered, ambiguous | Clean | Ismail/Saltsman 2015; Gage 2018; Mega Cat 2026 |
| 6 | **Expectation break**: is there a clear surprise, escalation, reversal or fail? | Routine | Strong | Taxonomy 1.2; MINT categories 2021 |
| 7 | **Human reaction available**: voice, face or chat | None | Real reaction synced to the payoff | MINT: reactions are the critical signal (2021) |
| 8 | **Representative of the game**: would a buyer get this experience? | One-off bug, or debug-only | A core loop at its best | Indie Game Joe: "the hook is the game" (2026) |
| 9 | **Hook shown, not only anchors** | Generic genre action | Shows what makes this game different | Lieu via GameDiscoverCo 2022-11-07 |
| 10 | **Loop or rewatch value** | Over once understood | Viewers rewatch to see "how" | `[SYNTHESIS]` |

Hard filters, regardless of score `[SYNTHESIS]`: debug UI visible, an obvious crash or progress-loss bug presented as a feature, misleading provenance, unlicensed music, other players' names or faces without consent.

### 4.2 The one-sentence test
Write the caption *before* cutting. If the caption needs "because" more than once, or names a mechanic only players know, the moment is not context-free. Fix it by finding a better moment, adding a ≤1 s setup shot, or adding an on-screen label (like Nuclear Throne's mutation-name flash).

### 4.3 The muted test
Watch the cut with no sound on a phone at arm's length. Score it again. If the score falls by more than 2 points, add burned-in captions for voice or switch candidates. In voice-driven games, a mouth or jaw animation and a caption carry the moment.

### 4.4 The stranger test
Show the clip with no explanation to someone who has never seen the game, then ask "what happened?" and "what's the game?". Two wrong answers means it fails. Zukowski's observation applies: strangers name the familiar game the footage reminds them of first, not your hook (GameDiscoverCo 2022-11-07 summarising Zukowski). Make sure the hook is what they remember second.

### 4.5 Proven-asset reuse
- Hypercharge: Unboxed. Joe Henson reused only GIFs that had already engaged people, after testing them with ads, on Reddit and against his own past tweets. The mega-viral tweet of 2022-07-03 reused a GIF that had already done well on TikTok: ~4M impressions and 25k link clicks on the tweet, then reposts with 10M+ views. Chris Zukowski, howtomarketagame.com, 2022-08-01 (updated 2026-02-16). https://howtomarketagame.com/2022/08/01/how-to-go-viral-on-twitter/ `[ANECDOTAL: sales doubling is self-reported]`
- Rule `[SYNTHESIS]`: a moment that tested well in one channel is the best candidate for the next. Keep a "proven moments" library with performance notes.

### 4.6 Cut structure for a single moment
`[SYNTHESIS]`, consistent with Henson, Lieu and Darby:
- 0.0–0.5 s: mid-action, with stakes visible (no logo, no fade).
- 0.5–2 s: baseline and anchor.
- 2–N s: build and anticipation.
- Payoff, held 1–2 s longer than feels natural, with the reaction.
- Optional: a seed or "how" caption. Title card or capsule last, not first.
- Total length depends on the platform (covered in the short-form research notes). Henson suggests ~1 min clips work for him on social (2026), while Medal frames the unit as ~15 s (2026). Make both lengths from the same moment.

---

## 5. Automated highlight detection

### 5.1 What exists (research and products)
- **Chat-based**: chat message rate and emote spikes. Google patent US10972524B1 ("Chat based highlight algorithm"). https://patents.google.com/patent/US10972524. Twitch emote themes (2017). The MINT multimodal model, ~2M clips (EPJ Data Science 2021).
- **Chat plus video**: Fu, Lee, Bansal & Berg, "Video Highlight Prediction Using Audience Chat Reactions", EMNLP 2017. Built on League of Legends championship streams from NA and Taiwanese Twitch, with character-level CNN-RNN models over chat plus visual features. https://arxiv.org/abs/1707.08559
- **Audio plus video multimodal**: Ringer et al., Autohighlight (LoL broadcasts, crowd-sourced labels, hybrid fusion plus temporal smoothing), MLWA 2022. https://eprints.whiterose.ac.uk/186731. Ringer's PhD thesis (York 2022) also covers audience-based methods for personality livestreams. https://etheses.whiterose.ac.uk/32406
- **Caster audio excitement**: pitch, tone and volume (MFCCs) in a real-time LoL pipeline. Valero et al., CEUR Vol-4055. https://ceur-ws.org/Vol-4055/icaiw_wdea_5.pdf
- **Audio events plus commentary NLP**: YAMNet audio event features plus transcript NLP beat single-modality baselines (validated on SoccerNet). Costa et al., DOI 10.5220/0014585200004052.
- **LLM clip understanding**: Gemini 2.5 with chain-of-thought prompting summarised key audio-visual moments and chat reactions in Twitch clips, rated on 56 clips. Jyväskylä, ACM 2026, DOI 10.1145/3789624.3789641. https://jyx.jyu.fi/jyx/Record/jyx_123456789_109439
- **In-engine**: Overwatch POTG (category scoring, see 2.2). The Steam Timeline API (developer-tagged Featured events, see 2.2).
- **Products**: Medal (automatic clipping, millions of clips a week per Medal 2026, `[ANECDOTAL]`), Steam Game Recording (2024-), Powder (chat-spike detection, TechCrunch). Vendor claims are marketing, not evidence.

Main lesson from the research: **no single signal is enough, and fusing signals with temporal smoothing wins.** For a solo dev's own footage, the game's event log is by far the strongest signal, because it knows *why* something happened, then audio, then visual change `[SYNTHESIS]`.

### 5.2 Heuristics an agent can implement today

Tested locally with ffmpeg 7.0.2 on 2026-12-09 using a synthetic clip with a 1 s loud section at 3–4 s. The loudness parser found the peak at 3.7–3.9 s.

**A. Audio loudness peaks (EBU R128 momentary loudness, 10 Hz)**
```bash
ffmpeg -hide_banner -nostats -i in.mp4 -map 0:a \
  -af "ebur128=metadata=1,ametadata=mode=print:key=lavfi.r128.M:file=loud.txt" -f null -
# -> lines "frame:N pts:P pts_time:T" followed by "lavfi.r128.M=-21.7"
awk '/pts_time/{for(i=1;i<=NF;i++) if($i~/^pts_time:/){sub("pts_time:","",$i);t=$i}}
     /lavfi.r128.M=/{split($0,a,"=");print t, a[2]}' loud.txt > loud.tsv
```
- Momentary loudness (M) uses a 400 ms window. Short-term (S, `lavfi.r128.S`) uses 3 s and is better for "sustained excitement". Filter docs: https://ayosec.github.io/ffmpeg-filters-docs/4.3/Filters/Multimedia/ebur128.html
- Score with a *relative* threshold: a peak counts when M exceeds the rolling median of the previous 30 s by ≥8–10 LU `[SYNTHESIS: starting value, tune on your footage]`. Absolute thresholds fail because game mixes differ.
- Split mic and game audio into separate tracks when recording (OBS supports multi-track). A mic loudness spike means a *human reaction*, the strongest signal per MINT. A game-audio spike is only an event.
- Alternative: `astats=metadata=1:reset=1:length=0.5` and read `lavfi.astats.Overall.RMS_level`. `silencedetect=n=-35dB:d=1.5` finds *quiet* tension before a payoff (defaults `n=0.001`, `d=2`).

**B. Visual change / scene cuts**
```bash
# scdet: threshold 0-100 (default 10); prints lavfi.scd.score per frame, lavfi.scd.time on detected changes
ffmpeg -hide_banner -nostats -i in.mp4 -map 0:v \
  -vf "scdet=threshold=10,metadata=mode=print:file=sc.txt" -f null -
# older route: select scene score 0-1
ffmpeg -nostdin -i in.mp4 -map 0:v:0 -vf "select='gt(scene,0.3)',metadata=print:file=ts.txt" -an -f null -
```
- Transloadit's highlight recipe uses `select gt(scene,0.3)`, 2 s pre-roll, 5 s clips, a 10 s minimum gap and a cap of 20 clips. It warns that scene scores are only a heuristic and miss moments that have no cut. https://transloadit.com/devtips/automate-video-highlights-with-ruby-and-ffmpeg/ (2025-04-11, updated 2026-10-06)
- In gameplay (one continuous camera), use the `lavfi.scd.mafd` / `scene` score as a *motion-intensity* curve rather than as a cut detector. Explosions, screen shake and flashes spike it.
- `freezedetect` (default `n=0.001`, `d=2`) and `blackdetect` (default `d=2`, `pic_th=0.98`) find dead time to *exclude*: menus, loading, pauses.

**C. Game event log (best signal)**
- Have the game write `events.jsonl` with the timestamps from 2.2, aligned to the video clock. Record the game's start time from the same clock as the recorder, or emit a visible and audible sync flash at the start.
- Or use Steam Timeline events so they appear in players' recordings with Featured priority.

**D. Fuse and rank**
`[SYNTHESIS]` A per-second score:
```
score(t) = 3.0*event_weight(t)          # from game log, normalised per event type
         + 2.0*z(mic_loudness_M(t))     # human reaction
         + 1.0*z(game_loudness_S(t))
         + 1.0*z(motion_scd(t))
         - 5.0*is_menu_or_freeze(t)
smooth with a 2-3 s moving max; pick local maxima >= 10 s apart;
clip window = [peak - 6 s, peak + 3 s]  (cause before effect, short tail for reaction)
```
- Why pre-roll is long: the *cause* sits before the peak. Transloadit uses 2 s pre-roll for cuts. Gameplay setups need more, 4–8 s `[SYNTHESIS]`.
- Enforce diversity: at most N picks per event type, as the Overwatch lesson about one event type dominating suggests.
- Output a contact sheet (one frame per candidate, at its first frame and at its payoff) so a human or vision model can judge first-frame strength (4.1 #1) quickly:
```bash
ffmpeg -ss <start> -i in.mp4 -frames:v 1 cand_<n>_first.png
ffmpeg -ss <peak>  -i in.mp4 -frames:v 1 cand_<n>_peak.png
```
- Validate outputs: ffmpeg can warn about damaged packets and still exit 0, so check durations with ffprobe (Transloadit caveat).

**E. LLM/vision pass (optional, last)**
- Give a multimodal model each candidate clip, or its first, mid and payoff frames plus a transcript, and ask it to fill in the rubric in 4.1 and write the one-sentence caption. The Jyväskylä 2026 study shows recent Gemini models can summarise key moments in a clip reasonably well. Treat the scores as triage, not a verdict, and keep human review before publishing `[SYNTHESIS]`.

### 5.3 Signal reliability, ranked for a solo dev
`[SYNTHESIS]`
1. Game event log with rarity and magnitude scores. It knows causes, and it is precise and cheap.
2. Mic loudness or laughter from playtesters. This is the human-reaction signal (MINT).
3. Chat or emote spikes, only if you have streams with live chat.
4. Game audio loudness. Correlated, but explosions are not always interesting.
5. Visual motion or scene score. Noisy alone, useful for excluding dead time.
6. LLM/vision judgement. Good for captions and the readability check, and the weakest at spotting rare emergent cause and effect.

---

## 6. Agent playbook (condensed)
`[SYNTHESIS]`
1. Ask: "What do players tell friends about this game?" Collect the answers from reviews, Discord, playtests and comments. Group them into taxonomy types (1.2).
2. Instrument: add event logging (2.2), and Steam Timeline Featured tags if the game ships on Steam.
3. Harvest: record playtests with a hotkey tag log. Scan long recordings (5.2). If the game is deterministic, sim seeds and re-render the top candidates (2.6).
4. Rank with the 4.1 rubric. Apply the one-sentence, muted and stranger tests.
5. Cut in two lengths with a strong first frame and the payoff held. Caption it honestly.
6. Test organically at low volume. Reuse the winners across channels (Hypercharge pattern).
7. Feed back into design: make the winning moment type happen more often and read more clearly (readability, visible cause and effect, reactions, seeds). Do not remove the weirdness that players clip.

## 7. Open gaps for a later pass
- Vlambeer "Art of Screenshake" (Nijman 2013) technique list: not fetched (search budget).
- Data on near-miss arousal in games, as opposed to gambling: not fetched.
- NVIDIA Highlights SDK status and Overwolf/Outplayed event-based capture: not fetched.
- Twitch blog 2017 emote findings: page blocked automated fetch; only search snippets used.
- Solid numbers on photo mode usage: none found publicly.
