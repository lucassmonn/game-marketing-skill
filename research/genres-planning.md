# Research notes: marketability, genres, campaign planning, metrics, budget, regions, AI

Compiled 2026-12-09 for the `game-marketing` skill. Dense working notes, not prose for end users.

Conventions:
- Every number carries `(source URL, date)`. "Date" is the publication date of the source unless noted.
- `[ANECDOTE]` = single game / self-reported. `[CONTESTED]` = sources disagree. `[VENDOR]` = SEO/vendor blog with a commercial interest, weak evidence. `[UNSOURCED]` = general practice or model knowledge I could not verify in this pass; verify before stating as fact.
- Primary data sources ranked by trust: Steamworks docs (Valve, rules) > GameDiscoverCo (Simon Carless, estimates from Steam data) ≈ How To Market A Game / HTMAG (Chris Zukowski, self-reported dev surveys + VGInsights data) > press reports of dev numbers > vendor blogs.
- Research gap: the web-search budget ran out before Japan, Brazil-specific sales data, publisher deal terms, TikTok ad results, and puzzle/metroidvania/VN/sports marketing case studies could be covered. Those sections are thinner and flagged.

---

## 0. Big-picture context (late 2026)

- Steam releases: 20,282 games in 2025; 608 (≈2.99%) reached 1,000 reviews. Hit rate by year: 2.74% (2022), 2.56% (2023), 2.44% (2024), 2.99% (2025). (https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/, 2026-01-27)
- 2026 projected at ~29,300 releases (+41% vs 2025), possibly far higher; Next Fest demos equal 51.7% of 2026 releases. (HTMAG via https://gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-21/28)
- 34.6% of Oct 2026 Next Fest games disclosed AI use (2,502 games). (same, 2026-10-28)
- GameDiscoverCo: of ~20,000 2025 launches, ~600 (≈3%) grossed >$500k in launch year. [secondary report of GDCo; not verified at primary] (https://gamedevreports.substack.com/p/weekly-gaming-reports-recap-september-b88, 2025-09)
- Recovery after a weak launch is extremely rare: only 28 of 2024's releases (0.156%) had <150 reviews in month one and later reached 500+. (https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/, 2026-02-12)
- Every 2025 game that reached 1,000 reviews had ≥715 reviews in its first month. "Games don't grind their way to success." (https://howtomarketagame.com/2025/08/04/2025-q2-games-that-are-selling/, 2025-08-04)
- Implication for the skill: launch outcome is mostly decided before launch (genre choice, hook, wishlists, demo). Post-launch marketing rarely rescues a game.

### Steam store changes that alter older advice (IMPORTANT)
- **June 2026 homepage redesign**: "Popular Upcoming" now focuses on "the most anticipated releases of the coming month"; niche games are pointed to the **Personal Calendar**. (reported by several outlets, 2026-06-04/05; summary in GameDiscoverCo https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging, 2026-06-19)
- Old rule "7,000 wishlists gets you into Popular Upcoming" is **out of date**. HTMAG archived its benchmark series in June 2026 "when Valve launched its Personalized Calendar". (https://howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/, updated 2026-06-25)
- Claim that the new Popular Upcoming bar is ~80,000 wishlists is third-party, not Valve. `[CONTESTED]` (trapster.gg / steampageanalyzer, 2026) `[VENDOR]`
- Personal Calendar: homepage section showing wishlisted/recommended games ±30 days around release; recommendations from players with similar playtime profiles, retrained daily. Reported effects: one title 300–500 → 5,000–6,000 wishlists/day after redesign, ~100k wishlists but only ~1,900 followers (>50:1 ratio, i.e. casual wishlists); a ~1,000-wishlist game doubled in two days. GameDiscoverCo: boosts scale with prior interest, won't help games nobody knows; many of these wishlists may not convert day one. (https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging, 2026-06-19) `[ANECDOTE]` for individual numbers.

---

## 1. Marketability and hooks

### Definitions
- **Hook** (Ryan Clark, Crypt of the NecroDancer): "some interesting bit of information about the game that compels people to try it, or to discuss it." Hooks work before people play. More and stronger hooks raise odds; every aspect (mechanic, art, audio, name, story, team) can be a hook; hooks must translate into trailers and store text. (https://www.gamedeveloper.com/business/what-makes-an-indie-hit-how-to-choose-the-right-design, 2015-09-17)
- Clark's test: watch behavior, not words. Crowding a booth, coming back, spending money count; "I had fun" doesn't. He predicted Darkest Dungeon would sell ~2x NecroDancer on hook strength and says it did. (same) `[ANECDOTE]`
- **HTMAG hook**: what makes your game different from the leading games in its genre. Method: list the best-seller in your genre, the next three, and some failures and why; list your differentiating features and the genre expectations superfans have. (https://howtomarketagame.com/2021/07/12/how-to-market-your-indie-game-a-10-step-plan/, 2024 edition)
- **Familiar + hook (MAYA, "Most Advanced Yet Acceptable")**: shoppers first name the game a page reminds them of; that anchor matters more than the hook. Too many hooks push a game past acceptable. Market the familiar parts; let the advanced parts be the surprise. (https://howtomarketagame.com/2020/04/05/how-to-make-your-game-acceptable/, 2020-04-05)
- HTMAG estimate: "90% of your game's success is based on the type of game you are making and how good it looks." Opinion, not measured. (10-step plan, above)

### Pre-marketing marketability checklist (synthesized from the sources above)
1. **Genre-market fit**: is the genre one with many hits (an audience that buys many games), or a hard genre (puzzle, platformer, puzzle-platformer, match-3, SHMUP, VR, educational, kids)? (10-step plan) Use the hit-rate table in section 2.
2. **Anchor test**: show the capsule + 3 screenshots to strangers from the genre's audience; ask "what game does this remind you of?" Vague/wrong answers = messaging or genre-signal problem. (10-step plan; acceptable post)
3. **Silent-GIF / watchability test** `[UNSOURCED as a named test; consistent with Clark's "hooks must translate into trailers"]`: can a 5–10 s silent clip of real gameplay make someone in the target audience stop scrolling? If the fun only appears after 30 minutes of systems understanding, plan for demo + creators rather than ads/short video.
4. **First seconds**: Steam autoplays the first trailer; open with the most visually compelling gameplay moment, no logo/text/setup in 0–5 s. (https://presskit.gg/field-guides/game-trailers-screenshots-guide, undated) `[VENDOR]` Many trailer guides converge on ~5 s. (PC Gamer "The art of creating the perfect first game trailer", https://www.pcgamer.com/the-art-of-creating-the-perfect-first-game-trailer)
5. **Behavior signals before launch**: demo play-to-wishlist, wishlist velocity, creator pickup without payment, booth crowding. (Clark; HTMAG Next Fest data below)
6. **Screenshots that sell**: in-game screenshots outperformed trailers and cover art in Reddit ads for a life sim (except for fast action games); ad titles should lead with the gameplay hook, not the game name. (This Grand Life 2 case, https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study, 2024-05-31) `[ANECDOTE]`

### Diagnosing "game problem vs marketing problem"
- Valve's trust hierarchy: traffic (lowest) < wishlists < purchases (highest); revenue most drives promotion. (Erik Peterson via https://howtomarketagame.com/2024/01/29/do-wishlists-matter-any-more/, 2024-01-29)
- Zukowski's theory: "game excitement, not Steam visibility, is the limiting factor." Valve reportedly says there are no "black marks" for past poor conversion. (bad-launch post, 2026-02-12)
- Funnel diagnosis (from Steamworks metrics; thresholds are vendor/rule-of-thumb, see section 4):
  - Low impressions → not enough external traffic / wrong tags / no festivals. Marketing reach problem.
  - Normal impressions, low CTR → capsule/name/genre signal problem.
  - Normal visits, low visit→wishlist → page/trailer/hook problem, or the hook does not land with this audience.
  - Good wishlists, demo played but low wishlists → don't over-read: median demo play→wishlist is ~16–19%, and Zukowski advises against changing gameplay because of lopsided demo charts. (https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/, 2026-06-30)
  - Creators accept keys but don't post, or post and views are flat → often the game (not watchable / not clip-worthy).
  - After 6 months of marketing still ~3,000 wishlists → HTMAG: release it and move on. (archive benchmarks, 2022, updated 2026-06-25)
  - Launch: <150 reviews at day 30 → probably won't recover; HTMAG suggests one patch + beta-branch creator outreach + deeper discount + update visibility round, then move on after a month. (bad-launch post, 2026-02-12)
  - First 7 days reviews: underperformers had median 67% (Mixed); overperformers 91%. (GameDiscoverCo, https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam, 2025-11-03) Reviews are a game-quality signal marketing can't fix.
- Linear narrative games struggle unless visuals rival AAA; horror and visual novels are exceptions that work at indie budgets. (10-step plan, 2024 edition)

---

## 2. Genre matrix

### 2a. Data: Steam hit rate by genre (share of releases reaching 1,000 reviews)
Source: HTMAG, tag-based denominators, approximate (https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/, 2026-01-27)

| Genre (Steam tag) | Hits 2025 | Released 2025 | Hit rate 2025 | Hit rate 2024 |
|---|---|---|---|---|
| Open World Survival Craft | 15 | 72 | 20.8% | 24.47% |
| Farming | 5 | 60 | 8.3% | 20.83% |
| Roguelike Deckbuilder | 11 | 212 | 5.1% | 6.71% |
| Simulation | 43 | 1,048 | 4.1% | 3.76% |
| Management | 19 | 549 | 3.4% | 5.43% |
| Horror | 39 | 1,208 | 3.2% | 1.81% |
| Idle | 27 | 965 | 2.79% | 3.05% |
| RPG | 28 | 1,158 | 2.4% | 1.46% |
| Racing | 14 | 654 | 2.1% | 1.34% |
| Tower Defense | 9 | 511 | 1.76% | 1.44% |
| Automation | 5 | 420 | 1.19% | 1.57% |
| Metroidvania | 3 | 269 | 1.1% | 2.21% |
| Colony Sim | 2 | 193 | 1.0% | 0.63% |
| RTS | 4 | 442 | 0.9% | 0.82% |
| Souls-like | 3 | 340 | 0.8% | 0.83% |
| 3D Platformer | 8 | 1,390 | ~0.58% (page shows 0.05%, likely typo) | 0.72% |
| City Builder | 2 | 397 | 0.5% | 2.70% |
| Puzzle | 14 | 4,022 | 0.34% | 0.36% |
| VR | 1 | 368 | 0.27% | 0.43% |
| 2D Platformer | 3 | 1,658 | 0.18% | 0.25% |

- Top genres by absolute number of 2025 hits: Narrative 51 (19 of them translated Chinese FMV games), Simulation 43, Horror 39, RPG 28, Idle/Incremental 27, Roguelike 22, Sexual Content 21, Multiplayer Shooter 21, Shooter 21, Management 19. (same)
- Zukowski's thesis: favor genres with many hits (audiences that buy many games) over genres with one giant winner. Avoid battle royale ("winner take all"). (same)
- Small farming/city-builder samples swing a lot year to year (farming 20.8% → 8.3%). Treat as direction, not law.
- Oct 2026 Next Fest: share of demos reaching 10+ peak CCU was 7.6% overall; best Action RPG (~17–19.5%) and Crafting (16%); worst Precision Platformer (1.5%), 2D Platformer (1.9%), Walking Simulator (2.6%). "Players favor crafting, building, strategy, and simulation; platformers least." (https://gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-28)
- "Push-ups" table (single-tag VGInsights, 2025 hits; lower = easier): OWSC 69, Job Simulator 115 (34.7% reach 1k reviews), Roguelike Deckbuilder 205, Metroidvania 270, City Builder 388, Tower Defense 504, Idle 936, Puzzle Platformer 947, 3D Platformer 1,365. Half-researched by the author's own description. (https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/, 2025-12-15)
- HTMAG's broad heuristic: Steam players favor "BUILDY-CRAFTY-SIMULATIONY-STRATEGY" sandbox games where systems combine emergently. (10-step plan, 2024 edition)

### 2b. Data: revenue concentration (games >$1M gross, Steam all-time)
(GameDiscoverCo via https://gamedevreports.substack.com/p/gamediscoverco-steam-revenue-distribution, 2025-07-17)
- Action 58.37%, RPG 17.11%, Strategy 13.97%, Simulation 9.76%, Sports last (no share given).
- Lowest average revenue among $1M+ subgenres: Action Roguelike $8.4M (104 games), Metroidvania $7.9M (53), JRPG $7.5M (121).
- Visual novels 3.18% of RPG revenue; puzzles 2.8% of strategy; farming sims 10.15% of simulation; job sims 16.21% of simulation.
- Sports perform much better on PlayStation than Steam (6 sports titles in PS top 20, 2025). (GameDiscoverCo 2025 platform data as reported in search summary; https://gamedevreports.substack.com/p/gamediscoverco-most-successful-new, 2026) `[secondary]`

### 2c. Per-genre notes
Format: what sells it (clips/moments) · audience cares about · platforms/channels · tags · examples with how · Steam outlook.

**Roguelike / roguelite deckbuilder**
- Sells: "one more run" escalation, broken synergies, big number go up, a single-screen readable combo. Demo is the main weapon.
- Audience: depth, build variety, replayability, fair RNG; the audience tries many games in the genre (HTMAG: deckbuilder, VN, couch co-op, 4X audiences "more likely to try more than just 1 game") (https://howtomarketagame.com/2022/05/30/more-evidence-of-which-genres-steam-shoppers-love-to-play/, 2022-05-30).
- Channels: YouTube/Twitch run-based creators (long sessions), Next Fest, Reddit genre subs.
- Tags: Roguelike Deckbuilder, Deckbuilding, Card Game, Roguelite, Turn-Based.
- Outlook: 5.1% hit rate 2025 (above average), 212 releases (crowded). (HTMAG 2026-01-27)
- **Balatro** (how): Steam page + demo May 2023 → 43 wishlists end of May; 183 by June 10 after small creators; Dan Gheesling streamed late June → 2,440; Northern Lion end of July → 28,661; signed with Playstack July; demo released alongside (not in) Oct 2023 Next Fest; Jan 2024 6-streamer tournament on new demo; most-played in Feb 2024 Next Fest; 208,401 wishlists at launch (2024-02-20), ~119k units launch day. (dev timeline via https://opgamemarketing.substack.com/p/do-great-games-actually-sell-themselves, 2025-03-21) Playstack: "a pain in the ass to market" until players started playing the demo; pillars = playable demo, influencers, community. (https://www.gamesradar.com/games/roguelike/balatro-was-a-pain-in-the-ass-to-market-but-it-started-getting-better-once-players-started-cracking-open-the-demo-so-they-could-play-forever) Lesson: abstract systems games are hard to sell in a trailer; the demo plus run-based streamers sold it.

**Cozy / farming / life sim**
- Sells: satisfying loops (place, grow, decorate), soft visuals, before/after builds, ambient audio; "this'll be so fun to build things in."
- Audience: low pressure, aesthetics, self-expression, comfort; many on TikTok/Instagram/Reddit cozy communities.
- Channels: short video, Reddit (r/CozyGamers performed in a Reddit-ad case: https://buttondown.com/melodicambient/archive/danchi-days-3600-wishlists-through-reddit-ads-was, 2026-04-12), Sims/city-builder creators, Next Fest.
- Tags: Cozy, Farming Sim, Life Sim, Relaxing, Building, Cute, Pixel Graphics.
- Outlook: Farming hit rate fell 20.83% → 8.3% (2024→2025, small sample). Stardew-likes still surface: Emberville gained +79,200 wishlists in Oct 2026 Next Fest (#4). (https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october, 2026-11-06)
- **Tiny Glade** (how): two devs; frequent viral WIP posts on Twitter/X; Future Games Show 2023 trailer; heavy pickup by Sims/city-builder creators; top-10 June 2024 Next Fest (~20k wishlists/day spike); 1,375,441 wishlists at launch; 616k copies in under a month at $15; 97% positive; median playtime 1h04m. (https://newsletter.gamediscover.co/p/how-tiny-glade-built-its-way-to-600k, 2024-10-29) Reported ~800k wishlists before Next Fest. (mein-mmo, https://mein-mmo.de/en/developers-thought-their-title-on-steam-was-too-niche-now-players-want-it-even-more-than-path-of-exile-2,1143593) "Zero paid marketing" claim is third-party, unverified. Lesson: a toy whose every GIF is shareable markets itself through WIP clips.

**Horror**
- Sells: one disturbing or funny-scary moment, a strong premise in one line, streamer reaction faces; short games are fine.
- Audience: atmosphere, a premise people retell, streamer-friendliness, often short and cheap.
- Channels: YouTube/Twitch horror creators (the key channel), TikTok clips of streamer reactions, itch.io as a proving ground, Next Fest.
- Tags: Horror, Psychological Horror, Survival Horror, Atmospheric, Short, First-Person.
- Outlook: hit rate rose 1.81% → 3.2% (2024→2025); 39 hits, #3 genre by count. (HTMAG 2026-01-27) Horror over-represented (21%) among rare late recoveries. (bad-launch post 2026-02-12) "Horror" in short descriptions of $100k+ games rose 203% 2020→2025 (GameDiscoverCo, via dev.to summary https://dev.to/yosmanalens/horror-games-on-steam-market-data-for-developers-2022-to-2025-25g1) `[secondary]`
- **Buckshot Roulette**: itch.io first, then Steam via Critical Reflex; >1M copies in just over a week after Steam launch. (https://gamedeveloper.com/press-release/viral-horror-hit-buckshot-roulette-crosses-1-million-copies-sold-on-steam) Creator coverage from single-player indie horror channels credited. `[press, no marketing breakdown]`
- **Mouthwashing** (Wrong Organ / Critical Reflex, Sept 2024): viral through style and disturbing story; 500k copies and ~24k Steam reviews before console announcement. (https://gamesradar.com/games/horror/after-hitting-500-000-copies-sold-and-nearly-24-000-reviews-on-steam-viral-usd13-horror-game-mouthwashing-is-coming-to-consoles-this-year) `[no wishlist data found]`
- The Children of Clay (free 15-minute photographic horror) cited as an inspiring small hit. (HTMAG Q2 2025, 2025-08-04)

**Strategy / 4X / tactics / city builder / colony / tower defense**
- Sells: scale (zoom from one unit to a huge map/city), clear systems readouts, emergent stories; long-form YouTube "let's play" series.
- Audience: depth, replayability, honest feature lists, mod support, dev roadmaps; older, higher willingness to pay; tolerant of Early Access if communication is good.
- Channels: long-form YouTube strategy creators, Reddit genre subs, Next Fest, publisher-run genre festivals.
- Tags: Strategy, 4X, Grand Strategy, City Builder, Colony Sim, Turn-Based Tactics, Tower Defense, RTS.
- Outlook: strategy 13.97% of $1M+ revenue (GameDiscoverCo 2025-07-17); HTMAG says 4X/grand strategy and city builders were long-run top sellers (older posts), but City Builder hit rate fell to 0.5% in 2025 (2 of 397). Tower defense works when merged with city building/roguelike/colony layers (5 TD hits by mid-2025 vs 8 all of 2024). (HTMAG Q2 2025, 2025-08-04) Strategy RPG and RTS had the highest AI disclosure in Oct 2026 Next Fest (54.5%, 50.4%), linked to Chinese studios. (2026-10-28)
- **Manor Lords** (Hooded Horse): 2022 demo alone produced >500k wishlists; Next Fest demo credited; publisher avoided flashy CG trailers and didn't oversell; delayed 6 months for quality; reached 3M wishlists; 173k Steam CCU at launch despite Game Pass. CEO Tim Bender: wishlists from an ad blitz don't tell you natural reception. (https://www.pcgamesn.com/manor-lords/interview-hooded-horse-ceo) `[press interview]`
- Cosmoteer: 4.5-year campaign; wishlists didn't go stale. (https://howtomarketagame.com/2023/02/06/how-cosmoteers-4-5-year-marketing-campaign-shows-that-wishlists-dont-get-stale/, 2023-02-06)

**Puzzle**
- Sells: the "aha" in one GIF (rule shown, twist shown); elegant minimal visuals.
- Audience: cleverness, fairness, no filler; buys few games per year relative to supply.
- Channels: press/curators and awards matter more than for most genres `[UNSOURCED]`; short video works only if the rule reads in 3 seconds.
- Tags: Puzzle, Logic, Minimalist, Puzzle Platformer.
- Outlook: worst supply/demand ratio: 4,022 releases, 14 hits (0.34%). (HTMAG 2026-01-27) Puzzles 2.8% of strategy revenue. HTMAG lists puzzle and puzzle-platformer as hard genres. (10-step plan) Exceptions cited by HTMAG include Baba Is You (22,787 reviews) in its "black background" list. (2025-12-15) Blue Prince took an Indie Game Awards GOTY after Clair Obscur's was rescinded (https://www.engadget.com/gaming/the-indie-game-awards-snatches-back-two-trophies-from-clair-obscur-over-its-use-of-generative-ai-164730842.html, 2025-12). Advice: pair puzzle with a stronger-selling frame (roguelike, horror, mystery, sim) or keep scope small.

**Multiplayer / party / co-op ("friendslop")**
- Sells: funny failures with friends, proximity-chat chaos, ragdoll physics; clips are streamer group reactions.
- Audience: friend groups needing a cheap shared night; price matters (group buy).
- Channels: streamer groups, TikTok/Shorts clips of streams, Discord; Next Fest leaders in Oct 2026 were "many co-op friendslop games" (Worst Class Ever 600k demo players; Probably Stolen +160,900 wishlists, 39,787 peak demo CCU). (https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october, 2026-11-06)
- Tags: Online Co-Op, Co-op, Multiplayer, Funny, Physics, Proximity Voice Chat `[UNSOURCED tag name]`, Party Game.
- Outlook: friendslop over-represented (14%) among late recoveries (2026-02-12). Top 2024–25 wishlist converters: Peak 29.29x, Mage Arena 8.67x, R.E.P.O. 7.51x first-week sales per wishlist — co-op virality makes buyers who never wishlisted. (GameDiscoverCo 2025-11-03) R.E.P.O. ~18.5M and Peak ~15.4M copies on Steam (AppMagic estimate, https://appmagic.rocks/blog/friendslop-steam-games-2025) `[estimate]`. R.E.P.O. at $9.99 "easy group buy". Risk: indie multiplayer shooters "just aren't possible" — 7 hit 1k reviews in H1 2025 but most died quickly (Steel Hunters 4,473 → 45 CCU). (HTMAG Q2 2025) Player-count death spiral is the main risk for PvP; co-op with 1–4 friends avoids matchmaking dependence `[UNSOURCED reasoning]`.

**Sports**
- Sells: one highlight-reel play (impossible goal, trick shot), physics comedy, or a fresh rule twist on a known sport.
- Audience: fans of the real sport (knowledge, authenticity) vs. game-first players (novelty, arcade feel). Licensed realism is AAA territory.
- Channels: sport-specific communities and creators, TikTok/Shorts (sport highlights are native to short video) `[UNSOURCED]`, major-event timing (World Cup cycles) — e.g. a football roguelite "made in one month for World Cup season" (https://www.indiedb.com/games/rogue-striker/news/rogue-striker-announced-a-football-roguelite-made-in-one-month-for-world-cup-season) `[ANECDOTE, no results data]`.
- Tags: Sports, Soccer/Football, Management (for manager sims), Roguelite, Arcade, Local Multiplayer.
- Outlook: Sports is last of the main genres in Steam $1M+ revenue (GameDiscoverCo 2025-07-17); sports does far better on PlayStation. Sports roguelites (Squiggle Football 93% of 144 reviews, Goaldeck) are a small emerging niche with no proven breakout found. (Steam store pages, seen 2026-12) Practical framing: market a sports roguelite/management game primarily under its stronger-selling genre (roguelite/deckbuilder/management) and use the sport as the hook, not the category `[UNSOURCED, consistent with MAYA + genre data]`. Racing 2.1% hit rate 2025.

**Narrative / visual novel / FMV**
- Sells: a premise or line of dialogue that provokes ("what would you do?"), characters, a twist teased; art quality is judged instantly.
- Audience: story, characters, choices, writing quality; VN audience tries many games (HTMAG 2022-05-30).
- Channels: creators who do story playthroughs, Tumblr/Twitter fandom, TikTok edits; translated Asian markets.
- Tags: Visual Novel, Story Rich, Choices Matter, FMV, Multiple Endings, Interactive Fiction, Dating Sim.
- Outlook: Narrative #1 by hits 2025 (51), but 19 were translated Chinese FMV games; FMV works best "basic and melodramatic, slightly trashy"; Blippo+ too weird (250 reviews). (HTMAG 2026-01-27) VNs 3.18% of RPG revenue (GDCo). Linear narrative without AAA visuals struggles (10-step plan); Walking Simulator 2.6% 10+CCU rate in Next Fest Oct 2026.

**Simulation / management / job sim**
- Sells: the job itself shown satisfyingly (stocking shelves, power-washing), visible progression, absurd moments; extremely streamer- and TikTok-friendly.
- Audience: competence fantasy, routine, progress; broad casual reach.
- Channels: streamers (the main driver), short video, Next Fest, prologue/demo.
- Tags: Simulation, Management, Job Simulator `[UNSOURCED tag name]`, Building, First-Person, Economy.
- Outlook: Simulation 43 hits / 4.1%, Management 3.4% (2025). Job Simulator 34.7% reach 1k reviews in single-tag analysis. (HTMAG 2025-12-15)
- **Supermarket Simulator** (Nokta Games): free prologue + demo, Next Fest; ~33k wishlists shortly before launch; slow start (~3k CCU day 1) then streamer-driven climb to 38,056 CCU. (https://wnhub.io/news/stores-and-publishing/item-43033, 2024-03) No evidence found of a deliberate TikTok campaign.
- **This Grand Life 2** (solo, life/management sim): $4,365 Reddit ads → ~4,000 wishlists, 5,228 total, reached old Popular Upcoming. (2024-05-31) `[ANECDOTE]`
- Abyssal Lapidary (gothic gem-cutting sim) +121,400 wishlists in Oct 2026 Next Fest (+427%), demo launched right before fest. (2026-11-06)

**Platformer / metroidvania**
- Sells: movement feel, boss moments, art direction; hard to differentiate in a clip because the genre is saturated.
- Audience: tight controls, map design, challenge; values reviews and word of mouth.
- Channels: press, speedrun/challenge creators, console storefronts (Switch) `[UNSOURCED]`.
- Tags: Metroidvania, 2D Platformer, Precision Platformer, Souls-like, Action-Adventure.
- Outlook: among the hardest on Steam: 2D Platformer 0.18% (3 of 1,658), 3D Platformer ~0.58%, Metroidvania 1.1% (2025, down from 2.21%). Precision Platformer 1.5% of demos reached 10+ CCU (Oct 2026). Metroidvania average among $1M+ games is low ($7.9M). Platformers that do well usually blend other genres (roguelike, metroidvania). (HTMAG; https://wnhub.io/news/stores-and-publishing/item-44107) Platformer audiences also show the lowest AI-disclosure rates (15.3%), i.e. craft-sensitive audience. (2026-10-28)

**Shooter**
- Sells: kinetic feel, style (boomer-shooter aesthetics), a mechanical twist in the first seconds.
- Audience: feel, speed, difficulty, aesthetic identity; PvP players need a live population.
- Channels: YouTube creators, Reddit (r/boomershooters etc. `[UNSOURCED]`), Next Fest demos.
- Tags: FPS, Boomer Shooter, Arena Shooter, Roguelite, Bullet Hell, Twin Stick Shooter.
- Outlook: Shooter 21 hits and Multiplayer Shooter 21 hits in 2025 (top 10 by count). (HTMAG 2026-01-27) GameDiscoverCo (Sept 2025): only 29 games in shooter subcategories have passed $1M; among post-2020 releases only Naraka, Overwatch 2, Marvel Rivals passed $25M (secondary report). Avoid indie PvP/battle royale; single-player/co-op shooters are the viable indie path.

**Survival / crafting / open world survival craft**
- Sells: base reveal before/after, co-op chaos, a novel setting twist; long-term content.
- Audience: friends playing together, progression over dozens of hours, roadmaps, dedicated servers.
- Channels: streamers and creators (co-op sessions), Early Access with roadmap, Next Fest.
- Tags: Open World Survival Craft, Survival, Crafting, Base Building, Co-op, Sandbox.
- Outlook: best hit rate on Steam (20.8% in 2025, 24.47% in 2024), only 72 tagged releases (HTMAG). OWSC is 10.65% of Action revenue among $1M+ games (GameDiscoverCo). Crafting 16% of demos hit 10+ CCU (best non-RPG) in Oct 2026 Next Fest. Caveat: scope/cost is high; the hit rate reflects survivorship and production values. `[interpretive]`

**Idle / incremental / desktop companion**
- Sells: numbers going up, satisfying cascades, a cute thing living on your desktop; cheap impulse buy.
- Audience: background play while working, low commitment; Steam overlap with mobile idle players.
- Channels: Steam itself (algorithmic), short video, Reddit r/incremental_games `[UNSOURCED]`.
- Tags: Idler, Clicker, Incremental, Casual, Relaxing.
- Outlook: 27 hits / 2.79% (2025). Idle hits rose from 3 (2022), 3 (2023) to 16 (2024) and 12 by mid-2025; 9 paid hits averaged $3.89; Cast n Chill sells at $14.99; Zukowski: "charge more for your idler," and suggests idlers as a short side project to tap a desired audience. (HTMAG Q2 2025, 2025-08-04) Idler-tagged releases: 572 (2024) → 940 (2025) → 1,566 so far in 2026 (steampageanalyzer tracker `[VENDOR]`); PC Gamer counted 54 idlers in one week, "many look eerily similar" (https://pcgamer.com/gaming-industry/steam-week-in-review-54-idle-games-released-on-steam-last-week-and-many-look-eerily-similar). Saturation risk rising.
- Desktop buddies (Rusty's Retirement 13,974 reviews) listed among HTMAG pixel-art hits. (2025-12-15)

**Other notes**
- Adult/Sexual Content: 1,846 releases 2025 (9.1% of all), 21 hits; adult over-represented (11%) in recoveries; NSFW games convert wishlists unusually well (removing them drops GDCo median 0.15 → 0.14). (HTMAG; GDCo)
- Holiday-themed games almost never hit (only one with 1,000+ reviews since 2020: Christmas Massacre, a horror game). (HTMAG 2025-12-15)
- Visual: HTMAG lists "black background" minimalist hits (Baba Is You, Loop Hero, Caves of Qud) and pixel-art hits (9 Kings, Cloverpit, Ball x Pit), showing art budget isn't the only route if the hook is clear. (2025-12-15)

---

## 3. Campaign timeline by phase

### Hard rules (Valve)
- Coming Soon page must be live ≥2 weeks before release. (https://partner.steamgames.com/doc/store/coming_soon)
- A game may participate in only ONE Next Fest; editions in February, June, October. Demo review: submit ≥3 weeks before the fest; press preview needs earlier submission (~5 weeks review deadline) and release ~10 days before. Check the specific edition page. (https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest)
- Steam treats Early Access as the launch; the 1.0 transition sends a second wishlist email. (10-step plan; https://partner.steamgames.com/doc/marketing/wishlist)
- Wishlist emails: at launch; on discounts ≥20% off the lowest-priced package lasting >8 h; once at demo launch (button on demo page, within 2 weeks of demo release). 2-week cooldown across all email types per app. (https://partner.steamgames.com/doc/marketing/wishlist)
- Valve: "there's no formula to accurately predict sales from wishlists." (same)

### Lead times (benchmarks)
- Steam page live ≥6 months, ideally 1 year before launch. (HTMAG 10-step plan) VGI found top performers create pages ~1 year before launch. (https://vginsights.com/assets/reports/VGI_Wishlist_Report_July_2025.pdf, 2025-07) But GameDiscoverCo found underperformers averaged 411 days pre-release vs 214 days for overperformers (2024–25 sample) — long Coming Soon periods don't guarantee anything; momentum matters. (2025-11-03) `[CONTESTED on ideal length; both say "have a page early, keep momentum"]`
- Old wishlists don't decay: Song of Iron cohorts averaged 8.02% conversion, flat across months, 18 months Coming Soon. (https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/, 2025-01-27)
- Velocity heuristic: total wishlists ÷ years on store; ~15k/year suggests "hot", <4k/year soft. (HTMAG 2024-01-29)
- Unfeatured games average ~25 wishlists/day baseline (HTMAG older benchmark, via search summary of https://howtomarketagame.com/2021/05/31/how-many-steam-wishlists-will-you-get-in-your-first-two-weeks/) `[dated]`

### Phase plan (synthesized; dates relative to launch L)
1. **Pre-announce (L−24 to L−12 months)**: validate genre and hook (section 1); prototype the most clip-worthy moment; post WIP GIFs to test the hook (Tiny Glade style) before a page exists; pick 3–5 comparable games and study their pages/tags. Don't spend on PR yet.
2. **Announce + Coming Soon page (L−12 to L−6 months)**: page before any big push ("build your Steam page before promoting anywhere") (10-step plan); announce trailer; capsule tested on strangers; tags matched to comparables; mailing list/Discord link on page.
3. **Playtest/demo (L−9 to L−4 months)**: Steam Playtest first, then public demo; enter every applicable third-party festival; send demo to creators who play similar games; save Next Fest for the last festival before launch. (10-step plan) Launch the demo well before Next Fest: earlier demos earned ~2.5x more Next Fest wishlists (weak correlation r=−0.205); don't shadow-drop. (https://howtomarketagame.com/2025/03/26/benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/, updated 2026-04-08) Oct 2026 Next Fest top-25 games had their demo out ~18.8 days before fest on average vs 36.6 for the rest — so "earlier" isn't monotonic; the top games had big follower bases first. (2026-10-28) `[CONTESTED on exact timing]`
4. **Next Fest (L−4 to L−2 months typical)**: results scale with pre-fest wishlists (Spearman 0.825) and two-week pre-fest velocity (0.819); enter with ~2,000+ wishlists for more upside. (HTMAG Feb 2026 data) Push your own audience to the demo in the week before and during the fest.
5. **Pre-launch (L−8 to L−1 weeks)**: release date announcement; creator key wave (demo keys got better creator response than EA keys in one case: ~60 demo vs ~300 EA keys sent, demo performed better — HTMAG 2025-12-15 `[ANECDOTE]`); press embargo; with the Personal Calendar expect a large wishlist run-up in the final 30 days if you already have interest (GDCo 2026-06-19). Check competing launches in your week; HTMAG says the count of other launches that week matters more than any single AAA. (10-step plan)
6. **Launch week**: wishlist email fires; aim for ≥10 paying reviews fast; creators live; reply to every review/bug; a 10–20% launch discount is common `[UNSOURCED]`. Old benchmark: New & Trending needed ~$8,000 in first 24 h (HTMAG estimate, pre-2026 store; treat as dated).
7. **Post-launch (L+1 to L+9 months)**: patches for game-breaking bugs, update visibility rounds, every Steam seasonal sale and discount; Valve promotes games earning ~$150k gross in first 6–9 months (HTMAG client experience) `[ANECDOTE]`. Long tail: Zukowski's 2023–25 cohort sold 0.22 units/wishlist by month 1, 0.43 by month 6, 0.70 by year 1 (as reported by https://flockbay.com/blog/wishlist-conversion-rate/ summarizing HTMAG Oct 2026) `[secondary]`; one solo game went 6.8% conversion month 1 → 13.7% at ~1 year, ~52k copies. (HTMAG 2025-12-15) If month-1 reviews <150: one recovery attempt then move on. (2026-02-12)
8. **Next game**: studios with multiple games have an advantage; cross-promote to existing audience. (10-step plan)

### Solo dev with limited hours (synthesized; `[UNSOURCED as a schedule; ordering follows channel data in this file]`)
- Budget ~10–20% of working hours for marketing pre-launch, rising to ~50% in the final 2 months.
- Weekly (≈4–6 h): 1 short gameplay clip (cut from dev footage) posted to 2–3 platforms; 1 Reddit post or comment-thread in a relevant sub (from an account with real community history — HTMAG found spam-flagged accounts had ~1 karma; https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/); 30 min creator research (add 5 names to a list of channels that cover comparables); 15 min Steamworks check (wishlists, deletes, UTM, CTR).
- Monthly: one devlog/Steam event post; one festival application; one capsule/trailer/screenshot iteration; mailing list update.
- Quarterly: a demo/build milestone; a press/creator outreach wave around a real event (announcement, demo, date).
- Channel priority by ROI for most indies (HTMAG survey ranking, 10-step plan 2024 edition): 1) Steam/virtual festivals with front-page features; 2) TikTok (not reliable for every game); 3) YouTube/Twitch creators; 4) Reddit (if posts pass moderation); 5) press; 6) Twitter/X (occasional viral). Festivals yield ~1,000–3,000 wishlists each (older HTMAG benchmark, archive page). Next Fest medians are much lower in 2026 (section 4).
- Cut list: paid PR agencies for a first small game, press releases to generic lists, boosted posts, Google search ads (HTMAG: "nobody searches for games"). (https://howtomarketagame.com/?p=1903, 2022-03-08)

---

## 4. Metrics

### What to measure (Steamworks)
- **Impressions**: brand visible on screen (capsule etc.); exposure, not attention. **Visits**: unique store page loads. **CTR**: % of impressions that become visits; some impression types aren't clickable. Reports since 2021-03-23 exclude users who opted out of cookies (undercount). (https://partner.steamgames.com/doc/marketing/traffic_reporting)
- **Wishlists**: adds, deletes, purchases-from-wishlist, regional breakdown, daily through previous day. (https://partner.steamgames.com/doc/marketing/wishlist) Track **net adds** and **deletes**; spikes in deletes after a discount or trailer can be a signal `[UNSOURCED]`.
- **UTM analytics**: Steam records utm_source/utm_campaign/utm_medium on links to your app or sale page and tracks visits → wishlists/purchases. Needs "View Marketing Traffic Data" permission; not-logged-in visitors aren't counted for conversions; low-volume UTM combos may be dropped. Widgets add `utm_source=steamwidget`. Since 2025-04-22 UTMs on links to sale pages pass through to individual games. (https://partner.steamgames.com/doc/marketing/utm_analytics) Example link: `https://store.steampowered.com/app/APPID/?utm_source=reddit&utm_medium=post&utm_campaign=demo_launch`.
- Attribution undercounts: ~90% of UTM clickers weren't logged into Steam in a 2021 ads analysis (https://www.gamedeveloper.com/business/can-paid-ads-for-pc-console-games-give-you-positive-roi-2, 2021-06-07); a dev estimated total Reddit-ad wishlists at 1.2–1.3x UTM-tracked (Danchi Days, 2026-04-12); ~90% of tracked visits and 96% of tracked wishlists came from mobile in one Reddit campaign (This Grand Life 2, 2024-05-31). So mobile-originated wishlists are real and big.
- **Followers**: GameDiscoverCo uses followers as a less-gameable proxy; Next Fest wishlists:followers often ~24:1 for top-10% (1,500 wishlists ≈ 63 followers) (2026-11-06); Personal Calendar inflows can exceed 50:1 (2026-06-19).
- **Demo**: unique players, play→wishlist ("played & wishlisted"), median playtime.
- **Post-launch**: reviews in first 30 days (the strongest early signal per HTMAG), review score at day 7, refunds, median playtime.

### Benchmarks (with dates; all third-party estimates unless Valve)
- **Wishlist→sales (first week)**: GameDiscoverCo median 0.15x for games with 25k+ wishlists; 0.10x for games priced >$10; year to ~Sept 2025. Counts all purchases, not just from wishlists. (https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam, 2025-11-03)
- **Wishlist→sales (first month)**: HTMAG survey: 2023–25 games sold about half as many units per wishlist as 2020–22 games ("wishlist inflation"), but wishlists still predict sales just as well (log-log R² 0.72; Spearman 0.87). (https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/, 2026-10-13) Reported figures from the same dataset: 0.22 month 1 / 0.43 month 6 / 0.70 year 1 (2023–25) vs 0.45 / 0.82 / 0.99 (2020–22, n=34). `[secondary summary, flockbay/steampageanalyzer]`
- Causes of inflation per HTMAG: hover-tooltip wishlisting (bookmark-like), many more festivals, everyone opting in to free festival wishlists. (2026-10-13) Plus Personal Calendar inflow from June 2026 (GDCo 2026-06-19).
- Total wishlists vs last-30-day velocity predict launch sales about equally (R² 0.73 vs 0.72). (HTMAG 2026-10-13)
- Old conversion range quoted by HTMAG: 1%–40% observed (2024-01-29); 10–30% at launch "depends on quality and genre" (10-step plan). Treat any single conversion number as a wide range.
- **Next Fest (Oct 2026, GameDiscoverCo estimates)**: 7,319 demos (+67% vs June 2026, ~2.5x Oct 2025); median 7-day wishlist gain 60, average 779; top 10% median 2,756; top-10 median 80,000 (−44% vs June); median game +5 followers. (https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october, 2026-11-06)
- **Next Fest (Feb 2026, HTMAG survey, ~170 games, self-selected = optimistic)**: median gain by pre-fest wishlists: 0–999 → 322; 1k–9.9k → 1,006; 10k–99k → 5,215; 100k+ → 12,882. Demo play→wishlist median ~16% (30th pct 12%, 70th 20%). (https://howtomarketagame.com/2025/03/26/benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/, updated 2026-04-08)
- **June 2026 Next Fest demo play→wishlist**: 30th pct 15.9%, median 19.3%, 70th 23.2%. (https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/, 2026-06-30)
- `[CONTESTED]` Survey medians (HTMAG ~806–1,006) vs GameDiscoverCo whole-population medians (~60–200) differ ~5–10x because survey respondents market harder. Tell users to expect the GDCo number unless they arrive with an audience.
- **Capsule CTR**: 2–4% "average", 7%+ "excellent" `[VENDOR]` (https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics). No Valve benchmark found.
- **Visit→wishlist (Coming Soon)**: median ~8–12% `[VENDOR]` (https://www.steampageanalyzer.com/blog/steam-store-page-conversion-benchmarks); ~10% good, 12%+ strong `[VENDOR]` (https://www.immutable.com/insights/steam-page-conversion-rate). Visits include off-Steam traffic, so visits ÷ impressions overstates CTR.
- **Reddit ad CTR**: 0.8% floor, 1.5–2% average on relevant subs, best subs 2.8–5.8% (This Grand Life 2, 2024-05-31) `[ANECDOTE]`.
- **Reviews ↔ sales**: traditional rule 20–60 purchases per Steam review, possibly ~100 in the first 72 h (2021). (https://www.gamedeveloper.com/business/can-paid-ads-for-pc-console-games-give-you-positive-roi-2, 2021-06-07) `[dated rule of thumb]`

### Vanity metrics to de-emphasize
- Raw social followers/likes/views without UTM-tracked wishlists.
- Wishlist totals without age/velocity context (30k over 7 years < 7k in one month). (HTMAG 2024-01-29)
- Demo play→wishlist percentile in isolation (Zukowski: don't conclude anything from being above/below median). (2026-06-30)
- Store page visits from impressions you didn't earn (festival hubs inflate visits with low intent).
- Valve itself advises against treating wishlist conversion as a key metric (GDCo 2026-06-19).

### Small experiments (synthesized `[UNSOURCED method, uses Valve tools above]`)
- Steam has no native store-page A/B test that I could verify (search budget ran out); vendors say comparisons are before/after. Do one change at a time, hold ≥7 days each (to cover weekday cycles), compare CTR and visit→wishlist from the same traffic source (e.g. Steam search/browse only, excluding festival weeks).
- Use paid Reddit/Meta ads as a cheap A/B lab for hooks: same budget, 2–3 creatives (screenshot vs GIF vs headline), each with its own `utm_content`/`utm_campaign`, compare cost per tracked wishlist. Adjust every 2–3 days, kill ad groups with zero wishlists after real traffic. (This Grand Life 2, 2024-05-31)
- Social posts as hook tests: post the same mechanic framed two ways a week apart; compare saves/shares and UTM wishlists, not likes.

---

## 5. Budget

### Paid ads (results with dates)
- HTMAG rule of thumb: ~$1 ad spend ≈ 1 wishlist; paid wishlists probably convert worse (1–10% depending on price). Reddit simple and converts; Facebook complicated but decent; TikTok "heard good things"; YouTube hard; Google Search useless for games; Twitter users don't click; Facebook boosted posts "a suckers bet"; Instagram users don't click game ads. Start $10–20/day, scale only after proof; don't cram budget into launch days. (https://howtomarketagame.com/?p=1903, 2022-03-08)
- **This Grand Life 2** (solo, management/life sim): $4,365, mostly Reddit; ~$1.10/wishlist (range $0.80–$2.50 by ad group); ~4,000 wishlists; avoid r/Games and r/gaming; target niche subs of comparable games; mobile targeting even for PC game; non-English countries CPC 60–70% of English. (https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study, 2024-05-31) `[ANECDOTE]`
- **Danchi Days** (cozy narrative, ~$15–20): $7,000 Reddit over 108 days (Dec 2025–Apr 2026) → ~3,000 tracked + ~600–900 untracked wishlists; ~$1.79–1.94 per wishlist; good subs r/CozyGamers, r/PixelArt, r/Undertale, r/OMORI; poor: r/Adventuregames, Japan-focused subs. **Edit 2026-10-31: Reddit-ad wishlists converted much worse than expected; author now thinks Reddit ads "likely not worth it" unless AAA or a very clear niche.** (https://buttondown.com/melodicambient/archive/danchi-days-3600-wishlists-through-reddit-ads-was, 2026-04-12 / edited 2026-10-31) `[ANECDOTE, important counterexample]`
- Break-even math: a $30 game can afford ~$17.25 per US user who wishlists AND buys; a $15 game ~$8.50. Reddit targeting by recent subreddit visitors is accurate; Meta interest targeting is unreliable for PC/console (use lookalikes/custom audiences). Ads don't create virality; launch-window spend for visibility is reasonable. (Simon Carless with Tim Bender/Hooded Horse, https://www.gamedeveloper.com/business/can-paid-ads-for-pc-console-games-give-you-positive-roi-2, 2021-06-07)
- Paid wishlists vs organic: Hooded Horse's CEO says ad-blitz wishlists don't tell you natural reception. (PCGamesN interview, above)
- Vendor ranges ($1–2/wishlist "well-optimized", stop above $3; Reddit $17–300, Meta $10–100 from creator-marketing vendors) conflict wildly `[VENDOR, CONTESTED]`. Use the dev case studies above.
- TikTok ad results for PC indie wishlists: no reliable data found in this pass. `[GAP]`

### What's usually worth paying for (synthesized from sources above + `[UNSOURCED]` practice)
1. Capsule art by a specialist (the capsule drives CTR everywhere on Steam) `[UNSOURCED but universal advice]`.
2. Trailer editing if you can't cut one yourself.
3. Store-page localization into top languages (cheap, section 6).
4. Small, tracked ad tests ($200–500) to learn which hook/screenshot converts, not as the main wishlist engine.
5. Festival fees where the festival gets Steam front-page features (HTMAG ranks festivals #1 source).
- Usually not worth it for a first small indie: generic PR wire distribution, paid "influencer packages" without view guarantees, boosted social posts, Google search ads. (HTMAG 2022-03-08 for the ad-platform claims)

### Publisher / agency
- What publishers can do: discovery (Playstack found Balatro via a scout who checked every new Steam release daily — https://pcgamer.com/games/card-games/balatro-publisher-playstack-only-discovered-it-because-they-had-a-guy-checking-all-the-new-releases-on-steam-every-day-i-saw-the-game-the-day-it-went-up-on-steam), creator tournaments and demo strategy (Balatro), festival access, quality-led delays (Manor Lords +6 months).
- Signals publishers watch: wishlist velocity, Next Fest/demo performance, organic creator pickup (Balatro was contacted at 183 wishlists, after a creator spike). (OP Game Marketing 2025-03-21)
- Deal terms (rev share, recoup, marketing commitments): **not researched — search budget exhausted.** `[GAP]` General guidance `[UNSOURCED]`: a publisher makes sense when it brings money for development, a genre-specific audience (e.g., Hooded Horse for strategy), porting/localization/QA, or festival/platform relationships; it makes less sense when the game already has organic momentum and the dev can handle Steam ops. Always ask for their last 3 comparable launches with wishlists and sales.
- Agencies: hire for a defined deliverable (trailer, capsule, creator outreach campaign with a list) rather than open-ended retainers `[UNSOURCED]`.

---

## 6. Regional markets and localization

### Language data
- Steam Hardware & Software Survey, November 2026: English 39.50%, Simplified Chinese 21.90%, Russian 10.22%, Spanish-Spain 4.68%, Portuguese-Brazil 4.34%, German 2.89%, French 2.44%, Japanese 2.27%, Korean 1.30%, Spanish-LatAm 0.86%. (https://store.steampowered.com/hwsurvey/Steam-Hardware-Software-Survey-Welcome-to-Steam, read 2026-12-09) Survey shares swing month to month (Chinese users spike around Lunar New Year; a Feb 2025 reading had >50% Chinese per https://automaton-media.com/articles/newsjp/steam-survey-20250306-330676/).
- Valve GDC 2025 (Erik Peterson): primary language set in 2024: Simplified Chinese 33.7%, English 33.5%, Russian 8.2%; Traditional Chinese ~1%; >66% of users have a non-English primary language; ~40M users had a secondary language. (https://newsletter.gamediscover.co/p/4-great-graphs-and-1-new-feature, 2025-03-25)
- Language setting ≠ buyers: median German player share for games >100k units is ~5.3% while only 2.5% use German as primary language. (same) So European languages can matter more than settings suggest; Chinese may matter less in revenue than in settings because of regional pricing `[CONTESTED; an older source put Chinese revenue share ~10%, not verified]`.
- Valve's own guidance: >60% of users use Steam in a non-English language; prioritize languages by your regional wishlists, store traffic, sales and community feedback; languages "that look less like English" tend to have higher expected return (many Asian customers don't read English); Steam favors localized products; localize the store page (description, images, trailers) once the game is localized; ship new languages as updates with announcements and update visibility rounds. Language support on the store is set by in-game languages. (https://partner.steamgames.com/doc/store/localization)

### Practical order (synthesized)
1. Check Steamworks regional wishlists first (Valve's advice). Real data beats any table.
2. Default first wave for a text-light indie: Simplified Chinese, then (by settings share and price sensitivity) Russian, Brazilian Portuguese, Spanish, German, French, Japanese, Korean. Vendors converge on Simplified Chinese + Brazilian Portuguese near the top `[VENDOR consensus, no hard ROI data]`.
3. Store-page-first: translating the short description, long description and capsule text is cheap; vendor estimate $150–300 for Simplified Chinese store text `[VENDOR]`. Only claim a language in "supported languages" when the game itself supports it (Valve: language support comes from in-game settings).
4. Revenue-lift claims (+140–220% from CN+FIGS; "5–10x ROI"; a solo dev $6k → $97k in 60 days) are unverified vendor/anecdotal numbers. `[VENDOR, ANECDOTE]`
5. Chinese players review in Chinese; Steam filters reviews by language, so check all-language totals (HTMAG notes VGInsights is needed for cross-language totals, 2026-01-27).
6. Text-heavy genres (narrative/VN) get the biggest benefit and the highest cost; systems games with little text are cheapest to localize.

### Brazil / LatAm
- Brazil ≈3.2% of Steam unit sales (GameDiscoverCo). (https://newsletter.gamediscover.co/p/does-steam-have-its-regional-pricing, 2025-10-31)
- Portuguese-Brazil 4.34% of survey users (Nov 2026, above).
- Steam created USD buckets (LATAM-USD, MENA-USD, CIS-USD) in November 2023 and moved Argentina and Turkey to USD. (GDCo 2025-10-31)
- Valve updated regional pricing recommendations in 2026 (reported to raise prices outside the US). (https://www.gamesradar.com/steams-new-regional-price-guides-make-games-more-expensive-pretty-much-everywhere-outside-the-us; https://www.gamingonlinux.com/2026/04/valve-recently-confirmed-steam-game-pricing-updates-across-different-regions/) `[details not verified]`
- Brazilian players are vocal about price; deluxe editions can approach a third of minimum wage (user comment, GamingOnLinux) `[ANECDOTE]`.
- Brazil-specific indie sales postmortems: not found. `[GAP]` Practical `[UNSOURCED]`: Brazilian Portuguese (not European Portuguese) on store page + game; use Valve's BRL suggestion (don't price above it); Brazilian creators on YouTube are a large, under-pitched audience for football/sports and co-op games.

### Japan
- Japanese 2.27% of survey users (Nov 2026). AAA games price ~14% above Valve's yen suggestion (GDCo 2025-10-31).
- Japan-focused Reddit ads performed poorly for one cozy game (Danchi Days, 2026) `[ANECDOTE]`.
- Deeper Japan data (BitSummit, Japanese creators, console share) not researched. `[GAP]` `[UNSOURCED]`: Japan is console-heavy (Switch/PlayStation); PC-only indies should treat Japanese mainly as a localization add on Steam, plus Twitter/X (still strong in Japan) and Japanese-language press.

### Regional pricing basics
- Steam prices in 37 currencies across 4 region groups; developers set prices; Valve suggests regional prices. (Steamworks pricing docs, via search summary)
- GameDiscoverCo: most indies keep Valve's suggestions; recommend pricing Polish zloty ~20–25% below the suggestion (Poland = 2.3% of Steam sales; zloty moved ~30% since 2022). AA/AAA price China ~26% and Brazil ~67% above suggestions, risking sales there. (2025-10-31)

---

## 7. AI in marketing, responsibly

### Rules (Valve)
- January 2026 (Jan 16–17) rewrite of the Steamworks AI disclosure: focus is AI-generated content players consume (art, sound, text/narrative, localization, store page and marketing assets); behind-the-scenes "efficiency tools" (code assistants etc.) don't need disclosure. Live-generated content needs its own disclosure; players can report illegal live AI content via overlay. (https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/, 2026-01; https://www.videogameschronicle.com/news/valve-has-significantly-rewritten-steams-rules-for-how-developers-much-disclose-ai-use)
- Store-page/marketing material is in scope per secondary coverage `[verify against the current Content Survey text]`.
- Report of mandatory per-asset AI tags in June 2026: uncorroborated. `[CONTESTED]`

### Audience attitudes
- Circana (US, Dec 2025): ~25%+ say gen-AI use makes them less likely to buy or they'd refuse (up from ~22% in Mar 2024); analyst calls it a vocal minority; majority don't care much. (https://www.gamespot.com/articles/genai-in-games-most-players-just-dont-care-study-finds/1100-6538972/)
- Quantic Foundry (late 2025, 1,799 mostly core gamers): ~85% negative on gen AI in games, 63% most-negative option; 77–83% negative on AI quests/dialogue. (https://quanticfoundry.com/2025/12/18/gen-ai/, 2025-12-18)
- GameDiscoverCo (July 2026, ~3,800 Steam players): 43% fine with AI in games, 31% not keen/unwilling, 8.1% would not play a game that uses it. (reported in search summary) `[secondary]`
- `[CONTESTED]` Different questions → different numbers. Core/enthusiast audiences (the ones who wishlist early, make clips, write reviews) skew more negative than the general market.
- Oct 2026 Next Fest: disclosed AI use 8% of top 25 vs 35% of the long tail; art/visuals 75.7% of disclosed uses. Platformer and dating-sim audiences had the lowest disclosure (~15–17%). Correlation, not causation, but AI disclosure is rare among breakout demos. (https://gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-28)
- Most accepted uses among devs (GameDiscoverCo survey): code generation, prototyping/placeholder assets, automating repetitive tasks. (same)

### Backlash cases
- Indie Game Awards rescinded Clair Obscur: Expedition 33's GOTY and Debut awards (Dec 2025) because Sandfall had declared no gen AI but confirmed AI placeholder textures had been used in production; IGA's rule bars gen AI at any stage. The game still swept The Game Awards. (https://www.engadget.com/gaming/the-indie-game-awards-snatches-back-two-trophies-from-clair-obscur-over-its-use-of-generative-ai-164730842.html, 2025-12-20) Lesson: the damage came from the inaccurate declaration as much as the use.
- "Games Without AI" Steam event (Nov 25–Dec 6, 2026) criticized after its organizer admitted using gen AI in promotional newsletters. (https://kotaku.com/games-without-ai-co-organizers-steam-event-pirate-pr-canva-2001005493, 2026-12-07)
- Tim Sweeney (Epic) called Steam's disclosure unfair because it associates AI with bad games. (https://www.gamesradar.com/games/epic-games-tim-sweeney-says-steams-ai-disclosure-is-unfair-to-developers-who-use-ai-to-make-good-games-because-it-associates-ai-with-bad-games/) Industry split.

### Guidance for the skill
- Never use gen-AI art, voices, or music in capsule, trailer, screenshots, or key art without disclosure; prefer not to use it in player-facing marketing at all for indie audiences. Capsule and trailer are judged in seconds and AI tells (hands, text, inconsistent style) get called out in comments.
- Acceptable with low risk: AI for internal drafts (copy variants you then rewrite), translation drafts reviewed by native speakers (disclose if shipped AI-translated text — Valve lists localization), data analysis, scheduling, research, code.
- Be accurate on every declaration form (Steam, festivals, awards, publisher contracts). Festivals and awards can have stricter rules than Steam (IGA bars AI at any stage).
- If AI is used in the game, say so plainly and early on the page and in FAQ rather than letting players discover it.
- Do not fake social proof (AI-written reviews, sockpuppet accounts); Reddit moderation already flags low-karma promo accounts (HTMAG 2025-12-15).

---

## 8. Open gaps to fill in a later pass
- Japan market data (Steam share by country, Japanese creators, BitSummit/Tokyo Game Show outcomes).
- Brazil/LatAm per-country sales share in indie postmortems; Valve's 2026 regional pricing update details.
- Publisher deal norms (rev share, recoup) from a primary source (e.g., publisher pitch guides, GDC talks).
- TikTok and Meta ad results for PC indies with UTM-tracked numbers.
- Case studies with numbers for puzzle, metroidvania, visual novel, sports indies.
- Whether Steam offers native capsule/store A/B testing (unverified).
- Valve's "Localizing your game's presence on Steam" GDC 2025 slides (PDF downloaded but not text-extractable in this environment: https://steamcdn-a.akamaihd.net/steamcommunity/public/images/steamworks_docs/english/LocalizingYourGamesPresenceonSteam.pdf).
