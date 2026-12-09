# Marketability and genres

Purpose: decide whether the game can sell before spending effort on promotion, and know what each genre's audience
needs to see. Last reviewed: 2026-12

## Contents

1. What a hook is
2. Marketability checklist (run before any campaign)
3. Is it the game or the marketing? Funnel diagnosis
4. Genre hit rates on Steam
5. Genre matrix (13 genres)
6. Regional markets and localization

Source shorthand: HTMAG = How To Market A Game (Chris Zukowski); GDCo = GameDiscoverCo (Simon Carless).

---

## 1. What a hook is

Ryan Clark (Crypt of the NecroDancer) defines a hook as an interesting bit of information about the game that
makes people want to try it or talk about it
([Game Developer](https://www.gamedeveloper.com/business/what-makes-an-indie-hit-how-to-choose-the-right-design), 2015).
Hooks act before anyone plays, so they have to survive translation into a capsule, a 5-second clip and one line of
store text. Any part of the game can carry one: a mechanic, the art, the premise, the audio, the name.

HTMAG frames the hook relative to the genre: what makes this game different from the genre's leaders
([HTMAG 10-step plan](https://howtomarketagame.com/2021/07/12/how-to-market-your-indie-game-a-10-step-plan/), 2024 ed.).
The same author's "acceptable" rule matters as much: shoppers first decide which known game a page reminds them of,
and that anchor does more work than the hook. Market the familiar part, let the new part be the surprise, and do
not stack so many hooks that the game stops looking like anything
([HTMAG](https://howtomarketagame.com/2020/04/05/how-to-make-your-game-acceptable/), 2020).

Working definition for this skill: **hook = familiar genre anchor + one specific twist a stranger can see or
retell in a sentence.** "A deckbuilder where your cards are poker hands" works. "A unique roguelite experience"
does not.

Judge hooks by behaviour, never by compliments. Clark counts crowding a booth, coming back and paying; "I had fun"
counts for nothing (same source, 2015). Online equivalents: unprompted shares, saves, creators covering it without
being paid, wishlists per visit.

HTMAG's opinion, not a measurement: most of a game's commercial fate is set by the type of game and how good it
looks (10-step plan, 2024). Treat that as a reason to run section 2 early, ideally before production is locked.

## 2. Marketability checklist

Run this at intake. Each failed item is a design or positioning task, not a posting task.

| # | Check | How | Fail means |
|---|---|---|---|
| 1 | Genre-market fit | Find the genre in section 4. Is it a "many hits" genre or a hard one (puzzle, platformer, puzzle-platformer, match-3, shmup, VR, educational, kids)? (HTMAG 10-step plan, 2024) | Reframe under a stronger-selling genre, cut scope, or accept a smaller ceiling |
| 2 | Anchor test | Show capsule + 3 screenshots to people from the genre's audience. Ask "what game does this remind you of?" | Vague or wrong answers: genre signal problem (art, tags, capsule, name) |
| 3 | Watchability test | Can a 5-10 s silent clip of real play make a genre fan stop scrolling? (our synthesis of Clark's "hooks must translate into trailers") | If the fun needs 30 minutes of system knowledge, plan around a demo and long-form creators, not ads or short video |
| 4 | First seconds | Does the first trailer open on gameplay, no logo or setup in 0-5 s? Steam autoplays it ([PC Gamer](https://www.pcgamer.com/the-art-of-creating-the-perfect-first-game-trailer); presskit.gg, vendor) | Recut before any traffic push |
| 5 | Comps exist | 3-5 recent similar games with real sales (`comps.md`) | Zero comps is a red flag, not a blue ocean |
| 6 | Behaviour signal | Any of: demo play-to-wishlist, wishlist velocity, unpaid creator pickup, booth crowding | No signal after real exposure points at the game, see section 3 |
| 7 | Screenshot test | Do in-game screenshots read at thumbnail size? In one life-sim ad test, in-game screenshots beat trailers and key art, except for fast action games ([Game World Observer](https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study), 2024, anecdotal) | Rework UI scale, contrast, framing |

Two structural warnings from HTMAG (10-step plan, 2024): linear narrative games struggle unless the visuals rival
big-budget games, with horror and visual novels the exceptions; and holiday-themed games almost never reach 1,000
reviews, with one exception since 2020, a horror game
([HTMAG](https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/), 2025).

## 3. Is it the game or the marketing?

Valve trusts purchases more than wishlists, and wishlists more than traffic; revenue drives most promotion (Erik
Peterson via [HTMAG](https://howtomarketagame.com/2024/01/29/do-wishlists-matter-any-more/), 2024). Zukowski's
summary: the limiting factor is excitement about the game, not Steam visibility
([HTMAG](https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/), 2026).

Walk the funnel in Steamworks and stop at the first broken stage. Thresholds are in `metrics.md`.

| Symptom | Likely cause | Problem type |
|---|---|---|
| Low impressions | Too little outside traffic, wrong tags, no festivals | Marketing reach |
| Normal impressions, low CTR | Capsule, name or genre signal | Packaging |
| Normal visits, low visit-to-wishlist | Trailer, screenshots, short description, or the hook does not land with this audience | Packaging or game |
| Demo played, few wishlists | Usually nothing. Median demo play-to-wishlist was ~16-19% in 2025-26; Zukowski advises against redesigning because of a lopsided demo chart ([HTMAG](https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/), 2026) | Rarely actionable |
| Creators take keys but do not post, or post and views are flat | Game is not watchable or clip-worthy | Game |
| Viral post, no follower or wishlist movement in 1-3 days | The post built reach, not demand (entertaining clip that does not sell the game) | Content-to-game mismatch |
| ~3,000 wishlists after 6 months of real marketing | HTMAG's advice: ship it and move on ([HTMAG archive](https://howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/), benchmark from 2022, archived 2026) | Game or genre |
| Low first-week review score | Underperformers had a median 67% in their first 7 days, overperformers 91% ([GDCo via GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam), 2025) | Game quality; marketing cannot fix it |

Post-launch recovery is rare. Only 28 of 2024's releases (0.156%) went from under 150 reviews in month one to 500+
later, and every 2025 game that reached 1,000 reviews had at least 715 in its first month
([HTMAG](https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/), 2026;
[HTMAG](https://howtomarketagame.com/2025/08/04/2025-q2-games-that-are-selling/), 2025). So the diagnosis belongs
before launch. If a launched game sits under ~150 reviews at day 30, HTMAG suggests one recovery round (a patch,
creator outreach on a beta branch, a deeper discount, an update visibility round) and then moving on.

Say it plainly to the developer when the funnel points at the game. Offer the design-side fix (sharpen the first
minute, make the key moment visible, change the genre framing) next to the marketing plan.

## 4. Genre hit rates on Steam

Context: 20,282 Steam releases in 2025; 608 (2.99%) reached 1,000 reviews. The rate was 2.74% in 2022, 2.56% in
2023, 2.44% in 2024 ([HTMAG](https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/), 2026).
2026 is projected at ~29,300 releases (HTMAG via
[GameDevReports](https://gamedevreports.substack.com/p/how-to-market-a-game-first-results), 2026, volatile).

Share of tagged releases reaching 1,000 reviews (HTMAG, 2026-01). Denominators come from tag combinations and are
approximate; small samples swing hard year to year.

| Steam tag | Hits / releases 2025 | 2025 | 2024 |
|---|---|---|---|
| Open World Survival Craft | 15 / 72 | 20.8% | 24.5% |
| Farming | 5 / 60 | 8.3% | 20.8% |
| Roguelike Deckbuilder | 11 / 212 | 5.1% | 6.7% |
| Simulation | 43 / 1,048 | 4.1% | 3.8% |
| Management | 19 / 549 | 3.4% | 5.4% |
| Horror | 39 / 1,208 | 3.2% | 1.8% |
| Idle | 27 / 965 | 2.8% | 3.1% |
| RPG | 28 / 1,158 | 2.4% | 1.5% |
| Racing | 14 / 654 | 2.1% | 1.3% |
| Tower Defense | 9 / 511 | 1.8% | 1.4% |
| Metroidvania | 3 / 269 | 1.1% | 2.2% |
| RTS | 4 / 442 | 0.9% | 0.8% |
| Souls-like | 3 / 340 | 0.8% | 0.8% |
| 3D Platformer | 8 / 1,390 | ~0.6% (source page prints 0.05%, likely a typo) | 0.7% |
| City Builder | 2 / 397 | 0.5% | 2.7% |
| Puzzle | 14 / 4,022 | 0.3% | 0.4% |
| VR | 1 / 368 | 0.3% | 0.4% |
| 2D Platformer | 3 / 1,658 | 0.2% | 0.3% |

By count of 2025 hits: Narrative 51 (19 of them translated Chinese FMV games), Simulation 43, Horror 39, RPG 28,
Idle 27, Roguelike 22, Multiplayer Shooter 21, Shooter 21, Management 19 (same source).

Other angles that agree in direction:

- October 2026 Next Fest: 7.6% of demos reached 10+ peak concurrent players. Best: Action RPG (~17-19.5%) and
  Crafting (16%). Worst: Precision Platformer (1.5%), 2D Platformer (1.9%), Walking Simulator (2.6%)
  ([GameDevReports](https://gamedevreports.substack.com/p/how-to-market-a-game-first-results), 2026).
- Among games that grossed over $1M on Steam: Action 58%, RPG 17%, Strategy 14%, Simulation 10%, Sports last
  ([GDCo via GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-steam-revenue-distribution), 2025).
- HTMAG reports that deckbuilder, visual novel, couch co-op and 4X audiences tend to buy several games in their
  genre ([HTMAG](https://howtomarketagame.com/2022/05/30/more-evidence-of-which-genres-steam-shoppers-love-to-play/), 2022).
  Favour genres with many mid-size hits over genres with one giant winner; avoid battle royale.

Decision rule: if the game sits in a sub-1% genre, look for a secondary genre with a better rate (roguelite,
management, horror, crafting) and lead the marketing with it, keeping the original genre as the texture.

## 5. Genre matrix

Each entry: what sells it, what the audience cares about, best channels, key Steam tags (check exact names in the
Steamworks tag wizard), sourced examples, pitfalls. Short-video fit per genre is in `short-video.md`.

### Roguelite / deckbuilder

- **Sells:** a run escalating, a broken synergy, a number going absurdly high, a combo readable on one screen.
- **Audience:** build variety, depth, fair randomness, replay value. Buys many games in the genre.
- **Channels:** a demo above all; run-based YouTube and Twitch creators who play for hours; Next Fest; genre subreddits.
- **Tags:** Roguelike Deckbuilder, Deckbuilding, Card Game, Roguelite, Turn-Based Strategy.
- **Example:** Balatro had 43 wishlists at the end of May 2023 and 183 by June 10 after small creators. Dan
  Gheesling's stream took it to ~2,440, Northern Lion to ~28,700 by end of July. Playstack signed it, ran a
  streamer tournament on a new demo in January 2024, and it was the most-played Next Fest demo that February. It
  launched with ~208,000 wishlists
  ([OP Game Marketing](https://opgamemarketing.substack.com/p/do-great-games-actually-sell-themselves), 2025).
  Playstack called it hard to market until players got into the demo
  ([GamesRadar](https://www.gamesradar.com/games/roguelike/balatro-was-a-pain-in-the-ass-to-market-but-it-started-getting-better-once-players-started-cracking-open-the-demo-so-they-could-play-forever)).
- **Pitfalls:** abstract systems look dull in trailers; 212 Roguelike Deckbuilder releases in 2025 means the
  twist must be visible in the capsule. Do not wait for a trailer to carry it: get the demo to creators.

### Cozy / farming / life sim

- **Sells:** place-grow-decorate loops, before/after builds, soft visuals, ambient sound; the viewer thinking "I want to make things in that".
- **Audience:** low pressure, self-expression, comfort, aesthetics.
- **Channels:** short video, Reddit cozy communities (r/CozyGamers worked in a paid case:
  [Danchi Days](https://buttondown.com/melodicambient/archive/danchi-days-3600-wishlists-through-reddit-ads-was), 2026),
  Sims and city-builder creators, Next Fest.
- **Tags:** Cozy, Farming Sim, Life Sim, Relaxing, Building, Cute.
- **Example:** Tiny Glade (two developers) posted WIP clips on X often, had a Future Games Show trailer in 2023,
  was picked up widely by Sims and city-builder creators, made the top 10 of June 2024 Next Fest, launched with
  ~1.38M wishlists and sold ~616k copies in under a month at $15
  ([GDCo](https://newsletter.gamediscover.co/p/how-tiny-glade-built-its-way-to-600k), 2024). Emberville, a
  Stardew-like, gained ~79,200 wishlists in October 2026 Next Fest
  ([GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october), 2026).
- **Pitfalls:** Farming's hit rate fell from 20.8% to 8.3% in a year on a small sample; the genre is crowded with
  Stardew-likes, so the twist must show in one image. Paid Reddit wishlists for one cozy game converted much worse
  than expected (Danchi Days, author's edit 2026-10, anecdotal).

### Horror

- **Sells:** one disturbing or funny-scary moment, a premise people retell in a sentence, streamer reactions.
- **Audience:** atmosphere, a memorable premise, short and cheap is fine.
- **Channels:** YouTube and Twitch horror creators (the main channel), short clips of those reactions, itch.io as a proving ground, Next Fest.
- **Tags:** Horror, Psychological Horror, Survival Horror, Atmospheric, First-Person, Short.
- **Examples:** Buckshot Roulette started on itch.io, moved to Steam with Critical Reflex and sold over 1M copies in
  just over a week ([Game Developer](https://gamedeveloper.com/press-release/viral-horror-hit-buckshot-roulette-crosses-1-million-copies-sold-on-steam)).
  Mouthwashing ($13) reached 500k copies and ~24k Steam reviews before its console announcement
  ([GamesRadar](https://gamesradar.com/games/horror/after-hitting-500-000-copies-sold-and-nearly-24-000-reviews-on-steam-viral-usd13-horror-game-mouthwashing-is-coming-to-consoles-this-year)).
  Neither source breaks down the marketing.
- **Data:** hit rate rose from 1.8% to 3.2% (2024 to 2025); horror made up 21% of the rare late recoveries (HTMAG, 2026).
- **Pitfalls:** 1,208 releases in 2025; generic "creepy corridor" footage blends in. Make the premise a rule or a
  situation a streamer can react to.

### Strategy / 4X / tactics (incl. city builder, colony, tower defense, RTS)

- **Sells:** scale (zoom from one unit to the whole map), readable systems, emergent stories; long let's-play series.
- **Audience:** older, pays more, wants depth, honest feature lists, mods, roadmaps; tolerates Early Access when communication is good.
- **Channels:** long-form YouTube strategy creators, genre subreddits, Next Fest, genre-focused publishers and their festivals. Short video is a weak fit.
- **Tags:** Strategy, 4X, Grand Strategy, Turn-Based Tactics, City Builder, Colony Sim, Tower Defense, RTS.
- **Example:** Manor Lords (Hooded Horse): a 2022 demo produced over 500k wishlists, the publisher avoided flashy
  CG trailers and delayed six months for quality, and the game reached ~3M wishlists and 173k peak concurrent
  players at launch ([PCGamesN](https://www.pcgamesn.com/manor-lords/interview-hooded-horse-ceo), press interview).
  Cosmoteer ran a 4.5-year campaign and its wishlists did not go stale
  ([HTMAG](https://howtomarketagame.com/2023/02/06/how-cosmoteers-4-5-year-marketing-campaign-shows-that-wishlists-dont-get-stale/), 2023).
- **Pitfalls:** City Builder fell from 2.7% to 0.5% (2 of 397) in 2025. Tower defense did better when merged with
  city-building, roguelike or colony layers (HTMAG, 2025). Strategy audiences follow more than they wishlist,
  so raw follower counts look inflated next to other genres (`comps.md`).

### Puzzle

- **Sells:** the "aha" in one clip: rule shown, twist shown, solved.
- **Audience:** cleverness, fairness, no filler. Buys few games relative to the huge supply.
- **Channels:** short video only if the rule reads in 3 seconds ("can you solve this?"); awards, curators and press
  likely matter more than for other genres (unsourced, practitioner view).
- **Tags:** Puzzle, Logic, Minimalist, Puzzle Platformer.
- **Data:** worst supply-to-hits ratio on Steam: 4,022 releases, 14 hits, 0.34% (HTMAG, 2026). Baba Is You is
  the familiar exception (HTMAG, 2025).
- **Pitfalls:** pure puzzle is a hard genre. Pair it with a stronger frame (roguelike, horror, mystery, sim) or
  keep scope and budget small.

### Co-op / party ("friendslop")

- **Sells:** funny failures with friends, proximity-chat chaos, physics; the clip is usually a streamer group reacting.
- **Audience:** friend groups wanting a cheap night together. Price matters because the group buys several copies.
- **Channels:** streamer groups, clips of their streams on TikTok and Shorts, Discord, Next Fest.
- **Tags:** Online Co-Op, Multiplayer, Funny, Physics, Party Game.
- **Examples:** first-week sales per wishlist for 2024-25 breakouts: Peak 29.3x, Mage Arena 8.7x, R.E.P.O. 7.5x,
  against a typical 0.15x, because virality reaches buyers who never wishlisted
  ([GDCo via GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam), 2025).
  October 2026 Next Fest was led by co-op games: Probably Stolen gained ~160,900 wishlists, Worst Class Ever had
  ~600k demo players
  ([GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october), 2026).
- **Pitfalls:** PvP needs a live population; once it drains, the game dies (H1 2025 indie multiplayer shooters,
  see Shooter). Co-op for 1-4 friends avoids matchmaking dependence (our reasoning). Wishlist-based forecasts
  undershoot or overshoot wildly here.

### Sports

- **Sells:** one highlight play (impossible goal, trick shot), physics comedy, or a fresh rule on a known sport.
- **Audience:** split. Fans of the real sport want authenticity; game-first players want novelty and arcade feel.
  Licensed realism is big-budget territory.
- **Channels:** sport communities and creators; short video for highlights and physics fails (Sledding Game's
  crash clips, see `short-video.md`); timing around major events like a World Cup (unsourced, no results data found).
- **Tags:** Sports, the sport's own tag (e.g. Soccer), Arcade, Local Multiplayer; Management or Roguelite when they apply.
- **Data:** Sports is last among main genres in $1M+ Steam revenue (GDCo, 2025) and performs much better on
  PlayStation (GDCo 2025 platform data, secondary). Racing hit 2.1% in 2025. Sports roguelites are a small niche
  with no proven breakout found as of 2026-12.
- **Pitfalls:** do not lead with "sports game" on Steam. Market under the stronger genre (roguelite, deckbuilder,
  management) and use the sport as the hook, which follows the anchor-plus-twist rule (our inference).

### Narrative / visual novel / FMV

- **Sells:** a premise or a line of dialogue that provokes ("what would you do?"), characters, art judged in an instant.
- **Audience:** writing, characters, choices. VN players buy many games in the genre (HTMAG, 2022).
- **Channels:** story-playthrough creators, fandom spaces on Tumblr and X, edits on TikTok; translation for Asian markets.
- **Tags:** Visual Novel, Story Rich, Choices Matter, Multiple Endings, FMV, Interactive Fiction.
- **Data:** Narrative led 2025 by number of hits (51), but 19 were translated Chinese FMV games; HTMAG says FMV
  works when "basic and melodramatic, slightly trashy", and the stranger Blippo+ stalled at ~250 reviews (2026).
  Walking Simulator was among the weakest Next Fest tags in October 2026 (2.6% reached 10+ peak concurrent players).
- **Pitfalls:** linear stories without strong visuals struggle (HTMAG, 2024). Localization costs most here and also
  pays most. Short video is a weak fit except for striking art or a single line.

### Simulation / management / job sim

- **Sells:** the job done satisfyingly (stocking shelves, power-washing), visible progress, absurd moments.
- **Audience:** competence fantasy, routine, progress; broad casual reach.
- **Channels:** streamers (the main driver), short video ("POV you work at..."), Next Fest, a free prologue.
- **Tags:** Simulation, Management, Job Simulator, Building, First-Person, Economy.
- **Data:** Simulation 4.1%, Management 3.4% in 2025; in a single-tag analysis 34.7% of Job Simulator releases
  reached 1,000 reviews, though the author calls that research half-finished
  ([HTMAG](https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/), 2025).
- **Examples:** Supermarket Simulator had a free prologue, a demo and Next Fest, ~33k wishlists shortly before
  launch, ~3k peak players on day one, then climbed to ~38k through streamers
  ([WN Hub](https://wnhub.io/news/stores-and-publishing/item-43033), 2024). Abyssal Lapidary, a gothic gem-cutting
  sim, released its demo just before October 2026 Next Fest and gained ~121,400 wishlists (GameDevReports, 2026).
- **Pitfalls:** many job sims chase the same trend; the job itself has to be fresh or oddly satisfying.

### Platformer / metroidvania

- **Sells:** movement feel, boss moments, art direction. Hard to stand out in a clip because the genre is saturated.
- **Audience:** tight controls, map design, challenge; leans on reviews and word of mouth; sensitive to craft
  (platformer demos had the lowest AI-disclosure rate in October 2026 Next Fest, ~15%).
- **Channels:** press, speedrun and challenge creators, rage-moment clips (an Eggstremely Hard Game X video got
  945k views and ~6,400 wishlists, [HTMAG](https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/), 2026).
  Console stores are often suggested for this audience (unsourced).
- **Tags:** Metroidvania, 2D Platformer, Precision Platformer, Souls-like, Action-Adventure.
- **Data:** among the hardest genres on Steam: 2D Platformer 0.18%, Metroidvania 1.1% (down from 2.2%) in 2025;
  Precision Platformer 1.5% of Next Fest demos reached 10+ peak players. Metroidvania has one of the lowest average
  revenues among $1M+ subgenres (GDCo, 2025).
- **Pitfalls:** do not build a platformer hoping the genre turns around; HTMAG compares that to drawing to an
  inside straight (2022). Successful ones usually blend in another genre.

### Shooter

- **Sells:** kinetic feel, a strong style (boomer-shooter look), a mechanical twist in the first seconds.
- **Audience:** feel, speed, difficulty, aesthetic identity. PvP players need a full server.
- **Channels:** YouTube creators (FPS and PvP get more viewing from 8-20 minute videos than short ones,
  [Digiday](https://digiday.com/marketing/how-gamers-engagement-with-short-form-video-is-changing/), 2023), genre
  subreddits, Next Fest demos.
- **Tags:** FPS, Boomer Shooter, Arena Shooter, Roguelite, Bullet Hell, Twin Stick Shooter.
- **Data:** 21 Shooter and 21 Multiplayer Shooter hits in 2025 (HTMAG, 2026). HTMAG's mid-2025 review found 7
  indie multiplayer shooters reached 1,000 reviews in H1 but most collapsed; Steel Hunters went from 4,473 to 45
  concurrent players ([HTMAG](https://howtomarketagame.com/2025/08/04/2025-q2-games-that-are-selling/), 2025).
- **Pitfalls:** avoid indie PvP and battle royale. Single-player and co-op shooters are the viable indie route.

### Survival / crafting

- **Sells:** a base before/after, co-op chaos, a setting twist, dozens of hours of progression.
- **Audience:** friends playing together, long-term content, roadmaps, dedicated servers.
- **Channels:** creators running co-op sessions, Early Access with a public roadmap, Next Fest.
- **Tags:** Open World Survival Craft, Survival, Crafting, Base Building, Co-op, Sandbox.
- **Data:** best hit rate on Steam (20.8% in 2025, 24.5% in 2024, only 72 tagged releases); Crafting was the best
  non-RPG tag in October 2026 Next Fest (16% reached 10+ peak players).
- **Pitfalls:** the hit rate partly reflects survivorship and high production budgets (our reading). Scope is huge
  and the audience expects years of updates, so a small team should plan Early Access length honestly.

### Idle / incremental

- **Sells:** numbers going up, satisfying cascades, a cute thing living on the desktop; an impulse price.
- **Audience:** background play while working, low commitment.
- **Channels:** Steam's own recommendations, short video, r/incremental_games (unsourced).
- **Tags:** Idler, Clicker, Casual, Relaxing (check whether "Incremental" exists as a tag before using it).
- **Data:** 27 hits in 2025 (2.8%), up from 3 a year in 2022-23. Paid idle hits in H1 2025 averaged $3.89;
  Zukowski's advice is to charge more for an idler, and he suggests one as a short side project to reach an
  audience (HTMAG, 2025). Desktop companion Rusty's Retirement had ~14k reviews (HTMAG, 2025).
- **Pitfalls:** saturation is rising fast. Idler-tagged releases went from ~572 (2024) to ~940 (2025) to ~1,566
  by late 2026 (steampageanalyzer tracker, vendor); PC Gamer counted 54 in one week, many near-identical
  ([PC Gamer](https://pcgamer.com/gaming-industry/steam-week-in-review-54-idle-games-released-on-steam-last-week-and-many-look-eerily-similar)).
  Volatile: re-check the count before recommending the genre.

## 6. Regional markets and localization

### Who is on Steam

Steam Hardware & Software Survey, November 2026 (volatile; Chinese share spikes around Lunar New Year): English
39.5%, Simplified Chinese 21.9%, Russian 10.2%, Spanish (Spain) 4.7%, Portuguese (Brazil) 4.3%, German 2.9%, French
2.4%, Japanese 2.3%, Korean 1.3%, Spanish (LatAm) 0.9%
([Steam survey](https://store.steampowered.com/hwsurvey/Steam-Hardware-Software-Survey-Welcome-to-Steam), read 2026-12).
Valve at GDC 2025 gave primary-language shares for 2024 of Simplified Chinese 33.7%, English 33.5%, Russian 8.2%,
with over two thirds of users on a non-English primary language
([GDCo](https://newsletter.gamediscover.co/p/4-great-graphs-and-1-new-feature), 2025).

Language settings are not revenue. The median German player share for games over 100k units is ~5.3%, while only
2.5% of users set German as primary (same GDCo source). Chinese likely matters less in revenue than in settings
because of regional pricing (contested; no verified revenue share).

### What to localize, in what order

Valve's guidance: prioritize by your own regional wishlists, traffic, sales and community feedback; languages
"that look less like English" tend to return more; localize the store page (text, images, trailer) once the game
supports the language; ship new languages as updates with announcements
([Steamworks localization](https://partner.steamgames.com/doc/store/localization)). Store language support comes
from in-game languages, so never list a language the game does not have.

1. Read regional wishlists in Steamworks first. Real data beats any table.
2. Default first wave for a text-light game: Simplified Chinese, then Russian, Brazilian Portuguese, Spanish,
   German, French, Japanese, Korean. Vendors converge on Simplified Chinese and Brazilian Portuguese near the top
   (vendor consensus, no hard ROI data).
3. Store text first: short and long description and capsule text are cheap to translate (one vendor quotes
   $150-300 for Simplified Chinese store text, vendor). Use native reviewers.
4. Text-heavy genres (narrative, VN, RPG) gain and pay the most; systems games with little text are cheapest.
5. Chinese players review in Chinese, and Steam filters reviews by language, so check all-language totals when
   reading comps (HTMAG, 2026).

Dropped as unverifiable: revenue-uplift figures like "+140-220% from CN+FIGS" or "5-10x ROI". Do not quote them.

### Brazil and Latin America

- Brazil was ~3.2% of Steam unit sales ([GDCo](https://newsletter.gamediscover.co/p/does-steam-have-its-regional-pricing), 2025).
- Steam moved Argentina and Turkey to USD pricing and created LATAM-USD, MENA-USD and CIS-USD buckets in November 2023 (same).
- Big publishers price Brazil ~67% above Valve's suggestion, which costs them sales there (same). Indies should
  stay at or below the suggestion. Valve revised its regional recommendations in 2026, reportedly upward outside
  the US ([GamingOnLinux](https://www.gamingonlinux.com/2026/04/valve-recently-confirmed-steam-game-pricing-updates-across-different-regions/), 2026, volatile, details unverified).
- Use Brazilian Portuguese, never European Portuguese. Brazilian players are vocal about price (anecdotal).
- Brazilian YouTube creators are a large, under-pitched audience for football and co-op games (unsourced, practitioner view).

### China

- The largest non-English language on Steam. Prioritize Simplified Chinese store text early if wishlists show any Chinese interest.
- In October 2026 Next Fest, Strategy RPG and RTS had the highest AI-disclosure rates (54.5%, 50.4%), linked to
  Chinese studios (GameDevReports, 2026): expect heavy competition from Chinese teams in those tags.
- AA/AAA price China ~26% above Valve's suggestion (GDCo, 2025). Indies usually keep the suggestion.

### Japan

- Japanese is ~2.3% of survey users (2026). One cozy game's Japan-targeted Reddit ads performed poorly (Danchi Days, 2026, anecdotal).
- Japan data was not researched in depth. Practitioner view (unsourced): Japan is console-heavy, X is still
  strong there, and a PC indie should treat Japanese as a localization add-on with Japanese-language press, not a
  separate campaign.

### Regional pricing basics

Steam prices in dozens of currencies and Valve suggests regional prices; most indies keep the suggestions. GDCo
recommends pricing the Polish zloty ~20-25% below the suggestion (Poland ~2.3% of Steam sales) because the currency
moved ~30% since 2022 (GDCo, 2025). Recheck suggestions after any Valve update (volatile).
