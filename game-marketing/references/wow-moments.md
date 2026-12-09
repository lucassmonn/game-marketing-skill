# Wow moments: finding, making and ranking clip-worthy moments

Purpose: find the moments in a game that strangers want to watch and share, make the game produce more of them, and
pick which ones to cut.
Last reviewed: 2026-12

Contents
1. The principle
2. Taxonomy, with real examples
3. What actually gets clipped
4. Finding moments in an existing game
5. Design changes that make a game more clip-able
6. Ranking: rubric and tests
7. Automated detection
8. Reusing proven clips

## 1. The principle

Marketing does not invent a wow moment. It finds one the game already produces, cuts it so a stranger can read it,
and pushes the team to make that kind of moment happen more often and read more clearly. If a week of playtests
yields nothing a tester would describe to a friend, the problem is the game's hook, not the footage; say so and
route to `marketability-and-genres.md`.

Every clip-worthy moment sets up an expectation inside the clip and then breaks it. The viewer has to grasp the
normal state within a second or two, see what is at stake, feel the build, and get the break and the payoff while
still watching. Cory Darby framed the design side of this as five levers: pacing, anticipation, novelty, clarity and
payoff ([GodotCon Boston](https://talks.godotengine.org/godotcon-boston-2026/talk/KS9XRD/), 2026).

Ingredients to check in any candidate:

1. **Baseline**: the normal state is obvious within about 2 s. Zukowski's "anchor", the familiar part that says
   what kind of game this is, does this job
   ([GameDiscoverCo](https://newsletter.gamediscover.co/p/how-to-get-to-your-games-hook-quick), 2022).
2. **Stakes**: something visible can be won or lost: a health bar, a height, a score, a friend.
3. **Anticipation**: a short build the viewer can read.
4. **Break**: the surprise, escalation, fail or outplay.
5. **Payoff and reaction**: the result stays on screen long enough to read, ideally with a human voice or face.

## 2. Taxonomy, with real examples

| Type | Expectation it breaks | Real example | What the viewer must see |
|---|---|---|---|
| Surprise / reversal | "this goes one way" | Lethal Company: a scream fading into the distance as proximity voice follows the room ([Windows Central via inkl](https://www.inkl.com/news/this-viral-lethal-company-clip-perfectly-illustrates-why-this-pc-game-is-blowing-up-right-now), 2023) | 1-3 s of calm, then the break |
| Escalation / chain reaction | "it will stop soon" | Balatro hands climbing into millions while the sound rises ([PC Gamer](https://www.pcgamer.com/i-dont-play-poker-at-all-says-solo-developer-who-made-the-poker-roguelike-i-cant-stop-playing/)) | a visible counter, each step bigger |
| Near-miss / clutch | "they're dead" | Overwatch's Play of the Game has "Life Saver" and "Shutdown" categories ([PC Gamer](https://www.pcgamer.com/blizzard-wants-to-patent-overwatchs-play-of-the-game-feature)) | danger shown in the UI before the save |
| Fail / downfall | "they've got this" | Only Up!: streamers losing long climbs in one fall ([Dexerto](https://dexerto.com/gaming/best-only-up-streamer-fails-from-dr-disrespect-nickmercs-ishowspeed-more-2195253), 2023); PEAK's Streamer Awards citation praised clips of friends "falling down a 100 ft cliff" ([The Streamer Awards](https://x.com/StreamerAwards/status/1997457243785322978), 2025) | progress or height on screen, so the loss has a size |
| Absurd physics / emergence | "games don't do that" | Goat Simulator's alpha video passed 1M views in two days; the team fixed crashes and kept the physics glitches ([Wikipedia](https://en.wikipedia.org/wiki/Goat_Simulator), 2014) | one clean cause, then the absurd effect |
| Character comedy | "protagonists behave" | Untitled Goose Game's 2017 reveal went viral almost two years before release ([Wikipedia](https://en.wikipedia.org/wiki/Untitled_Goose_Game), 2017) | the goal and the victim are both readable |
| Horror / scream | "quiet means safe" | PEAK's "THE SCREAM" clip, shown at GDC to argue that animated faces amplify voice chat ([Game Developer](https://www.gamedeveloper.com/business/peak-co-developer-aggro-crab-shares-lessons-in-friendslop), 2026) | a real human reaction is the payload |
| Skill / outplay | "that's impossible" | Overwatch's "Sharpshooter" scoring counts distance and whether anyone is airborne (PC Gamer, above) | difficulty legible without game vocabulary |
| Big numbers / power fantasy | "numbers stay small" | Balatro (above); screen-filling survivor-likes | a number readable at phone size |
| Systemic story | "events are scripted" | RimWorld, built as a story generator around about a dozen named colonists ([Game Developer](https://gamedeveloper.com/design/the-simulation-dream)) | few, named agents, so viewers can follow who did what |
| Social betrayal / friendship test | "teammates help" | PEAK's "never abandon a friend" rule, with dead players still talking as ghosts (Game Developer, 2026, above) | two or more voices and a visible choice |
| Meta: the game notices you | "the game can't hear me" | DON'T SCREAM resets when the mic hears a scream ([80.lv](https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe), 2026); Content Warning's loop is filming scary things to go viral in-game, and ~6.2M people claimed it in its free 24 hours ([Game Developer](https://gamedeveloper.com/business/content-warning-opens-to-near-205k-players-nets-6-2m-owners-at-launch), 2024) | the real-world input and its in-game consequence in one frame |
| Satisfying feedback | the expectation is met, louder | "Juice It or Lose It" layering particles, shake and sound onto a plain breakout clone ([GDC Vault](https://gdcvault.com/play/1016487/contactUs), 2012) | must carry visually, since clips often play muted |

Single-player games without voice chat should look hardest at escalation, absurd physics, big numbers, near-misses
and systemic stories. Voice-driven moments sell "playing with friends", which only converts buyers who have a group.

## 3. What actually gets clipped

- **People pick wins; the crowd clips more than wins.** A study of about 2 million viewer-made Twitch clips found
  audience reactions and emotes were the critical signal, and the moments spanned victories, humour, awkwardness and
  embarrassment. Human editors mostly chose game-winning moments; the model surfaced more variety, and raters enjoyed
  its picks as much ([Song, Park and Cha, EPJ Data Science](https://doaj.org/article/397f582cfeed40cdaf9164a91fcc586a), 2021).
  Act on it: when the developer shortlists, push fails, comedy and awkward moments onto the list.
- The same authors separate "epic moments" (enjoyable) from "highlights" (informative). Marketing clips are epic
  moments; tutorials and patch notes are highlights. Don't mix them in one clip.
- **Valve ranks setbacks above routine wins.** Its own Left 4 Dead example in the Steam Timeline docs marks
  "Incapacitated" as a Featured clip event and "Healed" only as Standard
  ([Steamworks](https://partner.steamgames.com/doc/features/timeline), accessed 2026-12).
- **Clipping-tool claims**: Medal lists competitive highlights, unexpected bugs, narrative reveals, funny
  interactions and memorable experiences, and says "leave the weird in the game"
  ([Medal](https://blog.medal.tv/posts/gamesbeat-medal), 2026, vendor data). Mega Cat describes the viral loop as a
  simple action, an unexpected response and a result anyone can read
  ([Mega Cat Studios](https://megacatstudios.com/blogs/gaming-news/mega-cat-gaming-news-clip-it-or-skip-it), 2026, anecdotal).
- **Unscripted beats staged.** Indie Game Joe reports that unplanned funny footage usually beats footage a team spent
  weeks staging (80.lv, 2026, anecdotal). Record everything, especially playtests.

## 4. Finding moments in an existing game

Work through these in order of cost. The first two cost almost nothing.

### 4.1 Ask what players tell friends

Moments are defined by the audience's reaction, not the designer's intent. Mine Steam reviews for sentences with
"I", "we" or "my friend" plus an event; Discord clip channels; Reddit post titles; YouTube comments with timestamps,
which are free labelled data. PEAK's players posted reactions to each day's shared map without being asked
([Game Developer](https://www.gamedeveloper.com/business/peak-co-developer-aggro-crab-shares-lessons-in-friendslop), 2026).
Group what you find by taxonomy type.

### 4.2 Playtest protocol

Observation is the core of Valve's playtesting method, including reading faces
([Valve, GDC](https://cdn.fastly.steamstatic.com/apps/valve/2009/GDC2009_ValvesApproachToPlaytesting.pdf), 2009), and
Brian Cronin's guide for tiny teams recommends noting every laugh or emotional reaction in one-on-one sessions
([GDC Vault slides](https://media.gdcvault.com/gdc2026/Slides/Cronin_Brian_PlaytestingProcessForUltraSmallTeams.pdf), 2026).
A solo developer's version:

1. Record every session: screen, game audio, and, with consent, mic and face on separate tracks.
2. Watch live and press a hotkey that appends `time, tag` to a CSV. Tags: `LAUGH`, `SHOUT`, `LEAN` (leans in),
   `WHAT` ("wait, what?"), `QUIET` (silent focus), `TELL` (turns to someone to describe what happened).
3. After the session, ask and write down the answers word for word:
   - "What would you tell a friend about what just happened?"
   - "Which moment will you remember?"
   - "Did anything happen that you didn't think the game could do?"
4. Cut ±10 s around each tag and watch only those cuts.
5. A tag that repeats at the same game event across testers marks a reliable moment, worth designing more of. A
   one-off is a clip candidate only.

If the game is on Steam, ask testers to keep Steam Game Recording on and send the clips they chose to save; a saved
clip is a strong vote ([Game Developer](https://gamedeveloper.com/pc/steam-debuts-new-game-recording-tool-in-beta-form), 2024).

### 4.3 Event logging in the game

This is the highest-leverage tooling when you can touch the code. Write one structured line per interesting event:
`{t, run_id, seed, type, actors, magnitude, before_state, after_state}`, timestamped on the same clock as the
recorder (or flash a sync frame and beep at the start). Events worth logging:

- **Magnitude spikes**: damage, score or combo above the run's 95th percentile.
- **State swings**: lead, health or win chance flipping or moving sharply within seconds.
- **Near-misses**: survived on ≤5% health, scored at the buzzer, caught the ledge.
- **Rarity**: an event or combination seen in under 1% of logged runs.
- **Chains**: several causally linked events in a short window.
- **Firsts**: the first time a player meets a piece of content (reaction material).
- **Social**: several players within voice range when something fires.
- **Input anomalies**: a burst of inputs, a long pause then action, a quit within seconds.

On Steam, also emit the same events through `ISteamTimeline`, marking the best ones
`k_ETimelineEventClipPriority_Featured` so players' own recordings offer your moments first
([Steamworks API](https://partner.steamgames.com/doc/api/ISteamTimeline), accessed 2026-12) (volatile).

Normalise scores per event type. Overwatch tuned Play of the Game by replaying recorded matches with different
weights, and healing ultimates kept winning until they were weighted down
([GameSpot](https://www.gamespot.com/articles/how-overwatch-picks-play-of-the-game-moments/1100-6440308/), 2016). Any
raw "interest score" will let one event type dominate.

### 4.4 Seeds and simulation: mass-produce candidates

When the rules are deterministic from a seed plus inputs (roguelikes, auto-battlers, sports or physics sims on a
fixed timestep), you can farm moments instead of waiting for them:

1. Run thousands of seeds headless at full speed with scripted or AI inputs, logging events (4.3). No rendering.
2. Score each event window with the rubric criteria a log can see (stakes, break, rarity), normalised per event type.
3. Keep the top 20-50 as `(seed, inputs, frame range)`.
4. Re-run only those with rendering, capture mode on and the vertical camera (`capture-and-editing.md`). The same
   seed and inputs reproduce the moment frame for frame.
5. Look at every render before choosing. Expect most high scorers to fail on readability: wrong camera, actors
   overlapping, the cause off-screen.
6. Feed what failed back into the scoring.

Pitfalls:

- Bot inputs look like bots (perfect paths, no hesitation) and read as fake. Prefer replaying real playtest inputs on
  new seeds, or add human-like noise.
- Provenance must stay honest. A rare seed is still real gameplay, but presenting a one-in-ten-thousand event as
  typical misleads buyers. A caption like "this happened once in our testing" stays honest and often performs better.
- Put the seed on the results screen in the shipped game; seeds turn a clip into a challenge viewers can attempt, as
  Spelunky 2's shared seeds do ([Prima Games](https://primagames.com/gaming/spelunky-2-guide-seeded-runs)).

### 4.5 Scanning long recordings

For hours of footage, let a script propose timestamps and spend human time only on the proposals. Section 7 covers
the signals; `scripts/find-highlights.sh` does the work.

## 5. Design changes that make a game more clip-able

Spectators and first-time players need the same thing: what is happening, whether the player is in danger, and what
might happen next, according to Rami Ismail and Adam Saltsman
([Game Developer](https://gamedeveloper.com/business/spectators-and-players-need-the-same-thing-from-your-game-design), 2015).
Changes that serve both are the easiest to justify to a team that resents "marketing features".

- **Readable at a glance.** Zach Gage's test is a stranger glancing at your screen on a train
  ([Game Developer](https://gamedeveloper.com/design/video-how-to-build-games-that-can-be-understood-at-a-glance), 2018).
  Big indicators for health, meters and timers, kept on screen, not only shown at introduction. Nuclear Throne
  flashes a new mutation's name for a few seconds so spectators can follow (Ismail and Saltsman, 2015). Show the
  objective and the player's current strength for viewers who skipped the tutorial
  ([Day[9], Game Developer](https://gamedeveloper.com/business/how-to-make-your-games-better-to-stream-according-to-day-9-), 2013).
- **Visible cause and effect.** One simple action, one unexpected response, a result anyone can read (Mega Cat,
  2026, anecdotal). Chaos still needs consistent rules, or it turns into noise.
- **Juice that marks the moment.** A freeze frame on impact, a camera punch-in, a score pop. Juice should point at
  the payoff, not bury it; research on game feel warns that more is not always better
  ([arXiv](https://arxiv.org/abs/2011.09201), 2020). Visual juice carries muted clips; audio juice drives the
  player's own reaction, which is what makes a stream clip. Indie Game Joe credits louder cleaning sounds, more
  visible dirt and wall-bump feedback for a robot-vacuum game taking off (80.lv, 2026, anecdotal).
- **Make voice visible.** R.E.P.O. ties the avatar's jaw to mic volume
  ([Yahoo / PC Gamer](https://tech.yahoo.com/gaming/articles/repo-kinda-blew-developer-asks-144451294.html), 2025);
  PEAK animates eyes and mouths with voice and keeps dead players talking as ghosts (Game Developer, 2026). A voice
  event becomes a visual event and survives muted playback.
- **Keep the funny weirdness.** Goat Simulator shipped its physics glitches on purpose (Wikipedia, 2014). Keep
  visible, harmless oddities; fix anything that loses progress or hides cause and effect.
- **Provoke a vocal reaction.** A scare, a fall, a betrayal or a reveal yields more clips per hour of play than quiet
  satisfaction does, because a human reaction is the strongest clip signal (EPJ Data Science, 2021).
- **Space the peaks.** Pacing and anticipation (Darby, 2026): give the viewer a calm baseline and a telegraphed build
  so the peak stands out.
- **Discrete, shareable chunks.** Let a feat fit in a level, a round or a run (Day[9], 2013). Shared daily maps give
  everyone the same reference point, as PEAK's daily mountain did (Game Developer, 2026).
- **Capture support.** Seeds on the results screen, a replay or killcam, Steam Timeline events, a capture mode with
  HUD off and a vertical camera (`capture-and-editing.md`). Photo mode helps scenic and character-led games and does
  little for systemic or comedy games.
- **Streamer-safe music.** License or commission music cleared for streaming from the start. If a streamer mode
  swaps music, use replacement tracks; Life Is Strange: True Colors replaced it with silence and clips showed
  characters dancing to nothing ([PC Gamer](https://www.pcgamer.com/life-is-strange-streamer-mode), 2021).

## 6. Ranking: rubric and tests

Score every candidate before editing. Ten criteria, 0-2 each, 20 maximum. This rubric is our synthesis of the
sources above, not a published standard.

| # | Criterion | 0 | 2 |
|---|---|---|---|
| 1 | First frame works as a still | menu, fade, logo, empty scene | action in progress, clear subject, stakes visible |
| 2 | Baseline within 2 s | needs the tutorial | genre and goal obvious |
| 3 | One-sentence caption, ≤12 words, no jargon | needs a paragraph | "Survives on 1 HP and wins the cup" |
| 4 | Works muted | payoff is a sound or a line | payoff reads visually; captions cover voice |
| 5 | Readable without context | cluttered, ambiguous | clean silhouettes, stakes, outcome |
| 6 | Expectation break | routine | strong surprise, escalation, reversal or fail |
| 7 | Human reaction | none | real voice, face or chat synced to the payoff |
| 8 | Representative | one-off bug, debug-only | the core loop at its best |
| 9 | Shows the hook, not only the genre | generic genre action | what only this game does |
| 10 | Rewatch value | done once understood | viewers replay to see how |

Reading the total: 15+ cut it this week; 10-14 cut it if the weak criteria can be fixed in the edit (a label, a
setup shot, captions); under 10 keep it in the library and look for a better take.

Hard filters, whatever the score: debug UI visible; a crash or progress-loss bug presented as a feature; misleading
provenance; unlicensed music; other players' names, voices or faces without consent. See `ethics-and-rules.md`.

**One-sentence test.** Write the caption before cutting. If it needs "because" more than once, or names a mechanic
only players know, the moment isn't context-free. Fix it with a better moment, a setup shot of a second or less, or an
on-screen label.

**Muted test.** Watch the cut on a phone at arm's length with no sound. Score it again. A drop of more than two points
means burned-in captions or a different candidate.

**Stranger test.** Show it, unexplained, to someone who has never seen the game and ask "what happened?" and "what
game is this?". Two wrong answers is a fail. Strangers usually name the familiar game the footage resembles first
(Zukowski via [GameDiscoverCo](https://newsletter.gamediscover.co/p/how-to-get-to-your-games-hook-quick), 2022); the
hook should be what they mention second.

**Cut structure for one moment.** 0-0.5 s mid-action with stakes visible; 0.5-2 s baseline; then the build; the
payoff held 1-2 s longer than feels natural, with the reaction; the title card or capsule last. Cut a ~15 s version
and a ~1 min version from the same moment when unsure; Medal frames the unit as about 15 seconds (2026, vendor data)
while Indie Game Joe's ~1 minute clips work for him (80.lv, 2026). Platform lengths are in `short-video.md`.

Record each candidate as a row in `templates/shot-list.md` with its score.

## 7. Automated detection

Research on stream and esports highlights agrees on one point: no single signal is enough, and combining several
with temporal smoothing beats any one of them
([Ringer et al., Autohighlight](https://eprints.whiterose.ac.uk/186731), 2022;
[Fu et al., EMNLP](https://arxiv.org/abs/1707.08559), 2017). For a developer's own footage, signals ranked by
reliability:

1. **The game's event log** (4.3). It knows why something happened, and it is precise and cheap.
2. **Mic loudness or laughter from players.** This is the human-reaction signal. Record mic and game audio on
   separate tracks so a shout isn't confused with an explosion.
3. **Chat and emote spikes**, if the footage is a stream with live chat
   ([Google patent US10972524](https://patents.google.com/patent/US10972524)).
4. **Game audio loudness.** Correlated with action, but explosions are not always interesting. Use a threshold
   relative to the surrounding 30 s; absolute thresholds fail because game mixes differ.
5. **Visual motion or scene-change score.** Noisy alone; useful for spotting shake and flashes and for excluding dead
   time (menus, loading, pauses).
6. **A vision-language model pass.** Good at writing the one-sentence caption and checking readability, weakest at
   noticing rare emergent cause and effect. A 2026 study found Gemini summarised key moments of Twitch clips
   reasonably well ([University of Jyväskylä](https://jyx.jyu.fi/jyx/Record/jyx_123456789_109439), 2026). Treat its
   rubric scores as triage; a human approves before anything is published.

How the fusion works: score each second as a weighted sum of the signals, with the event log weighted highest and a
penalty for menus or frozen frames; smooth it over 2-3 s; take local peaks at least ~10 s apart; cut a window that
starts well before the peak (4-8 s, because the cause comes before the effect) and ends a few seconds after it, for
the reaction. Cap picks per event type so one kind of moment doesn't fill the list. Export the first frame and peak
frame of each candidate as a contact sheet, so criterion 1 can be judged in seconds.

Use `scripts/find-highlights.sh` for the commands (loudness, scene scores, dead-time exclusion, event-log fusion and
contact sheets); read its usage header for options. Check each output's duration afterwards, because ffmpeg can warn
about damaged packets and still exit successfully
([Transloadit](https://transloadit.com/devtips/automate-video-highlights-with-ruby-and-ffmpeg/), 2026).

## 8. Reusing proven clips

A moment that already worked in one channel is the best candidate for the next. Joe Henson only reused GIFs for
Hypercharge: Unboxed that had already engaged people in ads, on Reddit or in earlier posts; the tweet that went
mega-viral reused a GIF that had done well on TikTok, reaching ~4M impressions and 25K link clicks before reposts
pushed it past 10M views ([HTMAG](https://howtomarketagame.com/2022/08/01/how-to-go-viral-on-twitter/), 2022,
anecdotal).

- Keep a "proven moments" library: source file, seed and inputs if any, rubric score, and per-channel results
  (views, wishlists per 1,000, shares). The shot-list template has columns for this.
- When a clip wins, cut it again for every other channel before making anything new: a different length, a different
  first two seconds, a version with a reply-to-comment framing.
- When the same moment type wins twice, take it to the design side: make it happen more often and read more clearly.
- Test new moments organically at low volume. Paid promotion only amplifies footage that already works
  ([FindClout](https://findclout.com/blog/how-to-market-an-indie-game-on-tiktok), vendor data, undated).
