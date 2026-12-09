# Comps: comparable games

Purpose: find 3-5 comparable games, estimate how they sold, reconstruct how they were marketed, and turn that into
a plan and a pitch. Last reviewed: 2026-12

## Contents

1. Finding candidates
2. Choosing the final comps
3. Estimating sales (reviews, followers, CCU, vendor tools)
4. Reverse-engineering a campaign
5. Turning findings into strategy
6. Comps in a publisher pitch
7. Mistakes
8. Market saturation check

Record everything in `templates/comp-sheet.csv` (column guide in `templates/comp-sheet.md`). Date every number you
read; follower counts and review totals move daily.

Source shorthand: HTMAG = How To Market A Game (Chris Zukowski); GDCo = GameDiscoverCo (Simon Carless);
SPA = steampageanalyzer.com blog (vendor, useful aggregator, check its primary sources).

---

## 1. Finding candidates

Start from one **target game**, the released game that plays most like the user's, and branch out to a long list
of 10-15 ([HTMAG](https://howtomarketagame.com/2021/01/25/how-to-spy-on-your-competition/), 2021).

| Source | How |
|---|---|
| Steam "More Like This" | On the target game's page click See All; repeat on the best hits |
| Steam store search by tags | Combine 3-5 of the *rarest* tags you share. Recommendations weigh tag overlap more than order, and rare tags more than "Action" ([Steamworks tags](https://partner.steamgames.com/doc/store/tags)) |
| SteamDB tag pages | Open the genre tag, filter to the last ~3 years |
| Gamalytic game list | Filters for price, tags, excluded tags, release window, reviews, followers, publisher class; table export ([gamalytic.com/game-list](https://gamalytic.com/game-list), vendor, free tier) |
| Steam Interactive Recommender | `store.steampowered.com/recommender` to narrow a list ([HTMAG](https://howtomarketagame.com/2022/08/23/4-tips-to-help-you-price-your-indie-game/), 2022) |
| Reddit, YouTube "games like X", curator lists | Shows what *players* treat as adjacent, which tags miss. Candidate generator only |

Tag notes: only the top 20 tags count for visibility, and some filters read only the first 15 (Steamworks).
Tags with fewer than ~30 games are unreliable for this and tags with over ~2,000 are too broad; "Indie" is nearly
useless ([Weinbaum, Game Developer](https://www.gamedeveloper.com/business/genre-viability-on-steam-and-other-trends---an-analysis-using-review-count), 2019).

## 2. Choosing the final comps

Keep 3-5 core comps plus a separately labelled "influences / ceiling" list. Filters, combined from HTMAG (2021,
2022), GDCo and SPA:

| Criterion | Rule |
|---|---|
| Recency | Released in the last ~3 years. Never pre-2016 (before Steam Direct); 2019+ preferred because Valve's 2019 algorithm change shifted visibility to top sellers |
| Subgenre | Shares your top 4-5 Steam tags, not just the umbrella genre |
| Price | Launch price within ~$5 of yours |
| Scale | Similar art fidelity (pixel 2D is not full 3D), team size and budget |
| Publisher | Record it. A comp with a big publisher mostly measures that publisher |
| Retro games | Use the modern equivalent (Bloodstained, not old Castlevania) |
| Honesty | At least one underperformer. "If every comp is a big hit, you have inspiration, not comps" (SPA paraphrasing GDCo) |
| Evergreens | At most one, labelled ceiling. Dead Cells launched in 2018 into a thinner genre and grew through years of updates ([GDCo](https://newsletter.gamediscover.co/p/sales-comps-for-your-game-how-not), 2022) |

Zero comps after a real search is a red flag: either there is no market or the search was too narrow
([Game Developer](https://www.gamedeveloper.com/business/how-to-research-your-next-game-s-target-audience-for-free), 2017).

## 3. Estimating sales

Every estimate goes out as a range with its method printed next to it. Never a single number.

### 3.1 Reviews × multiplier (Boxleiter method)

`units ≈ total Steam reviews (all languages) × multiplier`

The multiplier fell after Steam began prompting players to review in late 2019:

| Data | Multiplier | Source |
|---|---|---|
| 2018 survey | median 77 | Birkett via [Game Developer](https://www.gamedeveloper.com/business/how-that-game-sold-on-steam-using-the-nb-number-2), 2020 |
| 237-game survey | median 58; 2019 launches 51; 2020 launches 38 | same |
| ~200 games 2020-22 | 2022 median 29; <1k units ~20; 10k-50k ~49; >100k ~48 | [GDCo](https://newsletter.gamediscover.co/p/steam-sales-estimates-why-game-popularity), 2022 |
| Simple Boxleiter as Gamalytic uses it | ~35 | [Gamalytic](https://gamalytic.com/blog/how-to-accurately-estimate-steam-sales), 2023, vendor |
| 2022-2026 working value | ~30, range 20-40 (a trend projection, not a measurement) | [SPA](https://www.steampageanalyzer.com/blog/steam-review-to-sales-multiplier), 2026, vendor |

**Default for 2022+ releases: 20x-40x, centre ~30x.** Widen to 20-60x when the game is unusual. Adjust:

- Under ~1k units (friends and devs review): use ~20x (GDCo, 2022).
- Early Access: 20-30% fewer reviews per sale, so raise the multiplier ~25% (GDCo, 2022).
- First week after launch: reviews lag sales by 5-7 days, so early ratios run high; The Wandering Village showed
  87x in week one (GDCo, 2022).
- Review score: above ~90% positive, ~30 sales per review; around 70%, ~60; below 60%, ~30. Cheap, heavily
  discounted or bundled games have more sales per review; free games almost double
  ([Milenovic, Game Developer](https://www.gamedeveloper.com/marketing/what-makes-people-review-your-game-a-deep-dive-into-the-steam-s-sales-review-ratio), 2023).
- Huge or controversial games and tiny niche games have the lowest ratios (Elden Ring ~20).
- Unreliable under ~50 reviews, for F2P, and when reviews were manipulated (SPA, 2026).
- Vendor tables by price tier and genre exist but SPA states there is no measured sample behind its genre table.
  Tie-breaker at most.

**Accuracy.** In Gamalytic's own test on ~120 games, a flat ~35x put only 42.7% of games within ±30% of actual
sales and 70.9% within ±50% (Gamalytic, 2023, vendor). Milenovic concluded reviews are a poor basis for estimating
sales (2023). Weinbaum saw estimates between 50% and 300% of actual (2019). Present the result as "about 9k-18k
units (est. via reviews × 20-40x)", and say it could be off by half.

### 3.2 Units to money

- Gross = units × list price, an overstatement. Developers keep roughly 30-50% of it after Steam's cut, refunds,
  VAT, regional pricing and discounts (Carless via Game Developer, 2020).
- Weinbaum's factor ≈ 0.38 × units × US price (VAT 0.93 × returns 0.92 × regional 0.8 × discount 0.8 × platform 0.7) (2019).
- Bundles and $1-3 keys still generate reviews, so revenue is overstated for bundled games.
- Rough lifetime curve: ~13% of 5-year revenue in week one, ~33% by 3 months, ~58% by 1 year (Weinbaum, 2019).

### 3.3 Followers to wishlists (unreleased comps)

Steam follower counts are public on SteamDB; wishlists are not.

| Data | Median | Typical range | Source |
|---|---|---|---|
| 113 games | 9.6x | 5-14x | [GDCo](https://newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and), 2021 |
| 125+ games | 12x | 7-20x | [GDCo](https://newsletter.gamediscover.co/p/why-your-steam-follower-to-wishlist), 2023 |

- By genre (GDCo, 2023): 4X 4-7.5x, turn-based strategy 9x, survival 9.5x, story-rich 13.2x, relaxing 15.7x,
  puzzle 15.9x. Strategy and survival players follow more because those games post more news.
- Viral and festival spikes add casual wishlists. GDCo saw ~24 wishlists per follower for top Next Fest games in
  October 2026, and over 50:1 for games boosted by Steam's Personal Calendar after June 2026
  ([GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october), 2026;
  [GDCo](https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging), 2026). So for games
  with a big 2026 spike, the 2023 ratios undercount. Treat this as volatile.
- After release, wishlists convert and disappear; switch to reviews.
- No newer public survey than 2023 was found as of 2026-12.

### 3.4 Peak concurrent players (CCU) to week-one units

SteamDB pulls CCU from the Steam API ([SteamDB FAQ](https://steamdb.info/faq/)). From GDCo's top-50 March 2025
debuts, as summarized by [SPA](https://www.steampageanalyzer.com/blog/estimate-steam-sales-from-ccu) (2026, vendor):
week-one units ≈ all-time peak CCU × ~11 (×14 without pre-orders, ×8 with), or day-one peak × ~20. The cohort
spread was 10x-224x, so 50%+ errors are common. Roguelikes, co-op and stream-heavy games convert above that median;
short narrative games below. Use launch-window peaks only; a peak during a later sale is invalid input.

### 3.5 Vendor estimators and triangulation

| Tool | What it gives | Accuracy claim (self-graded) |
|---|---|---|
| SteamDB | Exact CCU, price history, followers, full change history; shows other vendors' owner estimates | n/a, no own estimate |
| Gamalytic | Units and revenue from a regression model | 77% of ~120 games within ±30% ([about](https://gamalytic.com/about), vendor); paid tiers from ~$25/month (volatile) |
| VG Insights (Sensor Tower) | Units and revenue from adjusted review multiples and sampling | 46 of 55 public figures within 15% (2024, vendor) |
| SteamSpy | Wide owner bands | Unreliable for recent releases by its own account |

Every accuracy claim above is graded by the vendor itself. Owners are not units (keys, bundle redemptions), and
units × price is not revenue. Triangulate the review range, one or two vendors, the CCU method and any public
milestone ("100k copies sold" posts). If they disagree by more than 2x, report the spread, not an average.

Disclosed numbers calibrate everything. Search "<game> postmortem", "<game> sales", "<game> wishlists" on Game
Developer, GDCo, HTMAG and r/gamedev.

## 4. Reverse-engineering a campaign

### 4.1 Spike matching (the core method)

From [HTMAG](https://howtomarketagame.com/2021/01/25/how-to-spy-on-your-competition/) (2021):

1. Open the comp's SteamDB follower chart. Note the daily slope (1 follower/day ≈ 7-10 wishlists/day, using the
   2021-23 ratios), the size of the first spike (big means an existing audience; slow means built from zero), the
   bumpy periods, and any run-up before launch.
2. List each spike with its date. Search ±3 days around it:
   - Steam community hub, News tab.
   - Developer and publisher socials; on X: `from:handle since:YYYY-MM-DD until:YYYY-MM-DD`.
   - Showcase and festival calendars, Next Fest dates, Google "[date] games showcase".
   - YouTube filtered by upload date; Twitch history on SullyGnome or TwitchTracker (both block automated fetches; open them in a browser).
   - SteamDB price history (a sale explains a review or CCU spike).
3. Assign a cause and a confidence (H/M/L) to each spike, then rank causes by follower lift. That ranking tells
   you which channels paid off for this genre, for example whether a paid festival slot was worth it.
4. Check social virality against the chart. Zukowski found X posts rarely moved more than a few dozen wishlists
   in 2021. If followers did not move within 1-3 days of a viral post, the post built reach, not demand.

Several events often land in the same week. Mark low confidence rather than inventing a cause.

### 4.2 Milestones to collect

| Milestone | Where |
|---|---|
| Coming Soon page live | SteamDB app history; first Wayback capture; first Steam news post |
| Announce trailer | YouTube upload date and views per channel (dev, publisher, showcase channels) |
| Demo | SteamDB shows a linked demo app; Steam news |
| Next Fest | News post, demo live during fest dates, follower spike that week. A game may enter only one Next Fest ([Steamworks](https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest)) |
| Other festivals and showcases | News posts, publisher announcements, spikes on known event dates |
| Pre-launch run-up | Follower rise in the last weeks. Before June 2026 this suggested a Popular Upcoming placement; since the Personal Calendar redesign it may come from that instead (volatile) |
| Launch / EA / 1.0 | SteamDB release date, CCU chart, price history |
| Discounts | SteamDB price graph: launch discount, first sale, lowest price and months to reach it, price change at 1.0 |
| Kickstarter | Campaign page; Kicktraq for daily pledges (mostly paused, still collecting data per its site, 2026-12) |
| Publisher deal | Publisher field changes in SteamDB history, announcement posts |
| Updates and DLC | SteamDB depot history, Steam news |

### 4.3 Store page history (Wayback CDX)

List one capture per month of the store page:

```
http://web.archive.org/cdx/search/cdx?url=store.steampowered.com/app/<APPID>*&from=2023&to=2026&collapse=timestamp:6&filter=statuscode:200
```

`from`/`to` take timestamp prefixes, `collapse=timestamp:6` keeps one per month, `filter` takes `field:regex`
([Wayback CDX server docs](https://github.com/internetarchive/wayback/tree/master/wayback-cdx-server)). Open
captures before and after each slope change and note capsule, short description, first trailer, tag order, price
and release-date text. A capsule change followed by a steeper slope is a lead, not proof. Age gates and region
redirects make captures thin; SteamDB's asset and metadata history fills the gaps.

### 4.4 Creators, socials, reviews

- **Creators:** search YouTube for the game, filter by upload date around demo, fest and launch, sort by views.
  Compare views with channel size: over-performance means the game itself pulled viewers. Note whether creators
  are variety or genre channels; pitch the audience type, not only the names
  ([Wagner, Game Developer](https://www.gamedeveloper.com/business/marketing-for-indie-devs-market-research), 2021).
- **Socials:** record follower counts per platform with the date read, the top posts, and whether SteamDB
  followers moved after each.
- **Reviews:** collect the words players use in praise (raw material for store copy and the hook) and the top
  complaints, including how often they say it was not worth the price (HTMAG, 2022). Those complaints become your
  differentiation.

## 5. Turning findings into strategy

Look for these patterns across the comps:

- **Where did the first half of followers come from?** One event spike (showcase, viral trailer, Next Fest) or a
  steady slope (regular posting, creator drip)? Copy the mechanism that fits your resources.
- **Demo and Next Fest:** do all successful comps have demos? Was fest week their biggest spike?
- **Coming Soon length** and whether the follower rate grew or decayed.
- **Creator dependency:** did CCU track a few big videos? Roguelike and co-op comps convert creator play best (SPA, 2026).
- **Price behaviour:** launch price against genre, discount depth and timing, price rise at 1.0. If you rate a
  comp equal to your game, HTMAG suggests pricing ~20% above it, since indies tend to underprice (2022).
- **Genre and art set most of the potential**; launch-day tactics matter much less
  ([HTMAG](https://howtomarketagame.com/2022/04/18/what-genres-are-popular-on-steam-in-2022/), 2022). If every comp
  underperformed, the plan should change the positioning, not the posting schedule.

Output of this step, in the summary block of the sheet:

- Units: min / 25th / median / 75th / max across core comps.
- **Base case = the weakest recent core comp.** Upside = median. Ceiling shown separately.
- Typical timeline: median months in Coming Soon, share with a demo, share in Next Fest, median followers at launch.
- The channel or event that most often preceded the biggest spike.
- Three concrete moves for the plan, each tied to a comp row.

## 6. Comps in a publisher pitch

- One table, 3-5 comps: release date, price, reviews, estimated units with method, one line on why each over- or
  underperformed. Give a range anchored on the weakest recent comp. Put hits and inspirations on a separate
  "influences" slide ([SPA](https://www.steampageanalyzer.com/blog/steam-comparable-games), 2026, vendor).
- Carless: three comps that all sold over 1M units reads as naive; two comps plus one around 50,000 units reads as
  credible ([GDCo](https://newsletter.gamediscover.co/p/sales-comps-for-your-game-how-not), 2022). Publishers
  expect roughly a fifth of their slate to break out and fund the rest, so show a realistic base case.
- State what you will do differently from the underperformer.
- For an unreleased game, show the comps' followers at the same point before launch next to your own.
- Do not use Epic Games Store review counts to estimate sales; they work differently (GDCo, 2022).
- Self-funded: build the conservative case and a fallback. Wishlist math often shows that recouping needs an
  unrealistic wishlist count, which is worth knowing early.

## 7. Mistakes

| Mistake | Why it misleads |
|---|---|
| Median of famous older hits as the expectation | Survivorship bias; GDCo calls it exactly what not to do (2022) |
| Only hits in the list | Inspiration, not comps |
| Copying a breakout in a weak genre (Celeste for platformers) | Outlier in a genre with a poor median (HTMAG, 2022) |
| One multiplier, no range | A flat multiplier lands within ±30% only ~43% of the time (Gamalytic, 2023) |
| Mixing owners, units, gross and net | Owners include keys; net is ~30-50% of gross |
| Comparing follower counts across genres | Ratios run from ~4x (4X) to ~16x (puzzle) |
| Ignoring publisher weight | The comp measures the publisher |
| Trusting vendor accuracy claims | All published figures are self-graded |
| Treating a coincident event as the cause | Several things happen in a spike week; mark confidence |
| Pre-2016 comps | Different store, different algorithm |
| Using 2021-23 follower ratios for a game boosted by the 2026 Personal Calendar | Those wishlists are casual and inflate the ratio (volatile) |

## 8. Market saturation check

Baseline: 20,282 Steam releases in 2025, 2.99% reached 1,000 reviews
([HTMAG](https://howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/), 2026). 48.7% of 2025 releases
had under 10 reviews at year end (SteamDB via SPA, updated 2026-11). Filter those out before judging competition;
they are not real competitors for a serious indie (Weinbaum, 2019; HTMAG, 2022).

Steps:

1. Pick the 2-3 rarest tags that define the hook. Count releases per year for that combination over the last 3
   years (SteamDB tag pages or Gamalytic with a release window).
2. Drop games with under 10 reviews. Compute the share reaching 100 and 1,000 reviews, plus the median and
   75th-percentile review count. Prefer "% over threshold" to the median, which hides boom-or-bust genres.
3. Convert thresholds to units with the 20-40x range.
4. Compare with the genre table in `marketability-and-genres.md` and with the budget: which percentile must the
   game reach to recoup?

**Red-ocean signs:** release count rising fast while the hit rate falls (City Builder 2.7% to 0.5% in one year);
thousands of releases under a ~0.5% hit rate (Puzzle, 2D Platformer); the top 3-5 games take nearly all reviews;
every recent hit has a big publisher or IP; comps' follower slopes are flat outside paid events.

**Healthier signs:** modest release count with a high hit rate (Open World Survival Craft, Roguelike Deckbuilder);
an audience that buys several games in the genre; a niche micro-genre with few competitors
([GDCo](https://newsletter.gamediscover.co/p/analyzing-the-top-steam-tags), 2020). Zero comps at all is a warning,
not an opening.
