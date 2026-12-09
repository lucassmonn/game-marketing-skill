# Marketing metrics and analytics for games (research notes)

Compiled 2026-12-09 for the `game-marketing` skill. Scope: wishlists, Steam traffic, UTM
attribution, social and video analytics, spike attribution, experiments, post-launch metrics,
and a benchmarks table.

How to read these notes:
- Every number carries a source URL and a date. "Dataset" means a survey or scrape across many
  games. "Anecdote" means one game or one developer's report. "Vendor" means a tool company's
  blog; their numbers are often self-referential and less verifiable.
- Benchmarks drift. Wishlists in particular have lost value since 2020 (section 1.4). Always
  prefer the newest dataset, and prefer the developer's own history over any external benchmark.
- Where a fact could not be verified against a primary source during this research, it is
  flagged `[unverified]`.

---

## 0. Ten rules an agent should apply before quoting any number

1. Steam numbers are medians of wide distributions. GameDiscoverCo says conversion rates "vary by
   an order of magnitude between projects" (https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam, 2025-11-03).
   Quote a range and a percentile, never a single "expected" figure.
2. Valve itself says there is no formula that predicts sales from wishlists
   (https://partner.steamgames.com/doc/marketing/wishlist, fetched 2026-12-09).
3. Compare a game against its own past weeks first, against benchmarks second.
4. "Views" mean different things on each platform and changed definition in 2024-2025
   (section 2.1). Never compare raw view counts across platforms.
5. UTM attribution on Steam only captures logged-in visitors in the same browser within 72 hours
   (section 1.6). It undercounts, especially from mobile social apps.
6. Wishlist spikes from festivals and bundles convert worse than slow organic growth
   (sections 1.4, 3.4).
7. Low-impression games show inflated CTR because the denominator is small
   (https://howtomarketagame.com/2022/09/14/what-is-a-normal-click-through-rate-or-wishlist-rate-on-steam/, 2022-09-14).
8. Record every marketing action with a date. Without an annotation log, spike attribution is guesswork.
9. Measure outcomes on Steam (visits, wishlists, sales), not on social platforms (likes, followers).
10. Seasonal sales, Next Fest and other festivals distort week-over-week comparisons. Tag those weeks.

---

## 1. Steam

### 1.1 Wishlist report: where it is and what it contains

Location: Steamworks > Sales & Activation Reports > the app's details page > Wishlists section.
Valve: the report "tracks additions, purchases, and deletions by users that have your game on
their wishlist." Data refreshes daily, through the previous day (Pacific time)
(https://partner.steamgames.com/doc/marketing/wishlist and
https://partner.steamgames.com/doc/marketing/wishlist/reporting, both fetched 2026-12-09).

Fields as they appear in the report (names confirmed in a developer's published screenshot
summary, Headliner, https://www.gamedeveloper.com/business/headliner-indie-game-sale-marketing-stats-3-months-after-steam-release, 2017-12-28):

| Field | Meaning | Notes |
|---|---|---|
| Adds | New wishlist additions in the period | Includes re-adds. Daily average shown. |
| Deletes | Users who removed the game | Spikes during seasonal sales (1.3). |
| Purchases & activations | Wishlisters who bought or activated a key | Key activations by wishlisters count here, so key giveaways inflate it. |
| Gifts | Wishlisters who received the game as a gift | Usually small. |
| Outstanding wishlists (balance) | Adds minus deletes minus purchases/activations/gifts, lifetime | This is the "wishlist count" people quote. |
| Conversion rate (lifetime) | Purchases & activations / total adds | Shown on the page after release. |

Example of the fields with real numbers (Headliner, anecdote, 2017-12-28): 5,398 adds
(49/day), 507 deletes (5/day), 801 purchases and activations (7/day), 16 gifts, 4,307 outstanding,
"conversion rate: 14%".

Breakdowns:
- By region and country: in the Regional sales report; expand a region with the plus icon
  (https://partner.steamgames.com/doc/marketing/wishlist/reporting, fetched 2026-12-09).
- By platform: counts only players who set a platform preference, so "this will almost always be
  a subset of total wishlists" (same URL).
- Cohort CSV (after release): `DateLocal` = date the wishlist purchase happened (Pacific);
  `MonthCohort` = month the user added the game (same URL). Monthly resolution only.

Wishlist notifications that drive conversion (https://partner.steamgames.com/doc/marketing/wishlist, fetched 2026-12-09):
- Launch (Early Access or 1.0) emails and mobile pushes go to wishlisters. Leaving Early Access sends another.
- Discount emails only if the discount is at least 20%, applies to the lowest-priced package, and lasts over 8 hours.
- One manual notification to wishlisters within two weeks of releasing a free demo.
- At most one email per app per user every two weeks (longer during big sales). Emails delayed over a week are dropped.
- Users without a verified email or who opted out get nothing. Keep this in mind when modelling conversion.

### 1.2 Healthy add/delete ratio

| Source | Finding | Type |
|---|---|---|
| howtomarketagame, 58 developers, 2021 data (https://howtomarketagame.com/2022/09/16/benchmark-what-is-a-normal-number-of-wishlist-deletes/, 2022-09-16) | Deletes as % of adds: average 9.8%, median 7.75%. By revenue tier: 9% / 12.7% / 10.5% / 11.65%. Two gag games above 30%. | Dataset |
| Trapster, 22 connected games (https://www.trapster.gg/blog/steam-wishlist-conversion-rate, 2025-2026) | Median deletes 7% of adds | Vendor |
| Steam Page Analyzer (https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics, 2026-08-12) | "Under about 15% of adds" called a rule of thumb, not a benchmark | Vendor, opinion |

Working rule: 7-13% deletes/adds is normal. Above 20% sustained, check where the adds came from
(festivals, giveaways, meme traffic) and whether the page promises something the trailer or demo
does not deliver. Delete spikes during Summer/Winter sales are normal because shoppers prune
wishlists (howtomarketagame, 2022-09-16 above). More visible games and longer-listed games show
more deletes; Zukowski advises not to delay the page over it.

### 1.3 Wishlist velocity and Popular Upcoming

- Definition: wishlists added per unit of time, usually per week or per day
  (https://howtomarketagame.com/2024/06/04/what-is-wishlist-velocity-and-is-it-a-better-indicator-of-success/, 2024-06-04).
- Resting-week velocity (no active promotion), survey of 100+ games
  (https://howtomarketagame.com/2022/09/14/what-is-a-normal-click-through-rate-or-wishlist-rate-on-steam/, 2022-09-14):
  - gross revenue $0-10K: 0-40/week
  - $10K-249K: 15-120/week
  - $250K-999K: 100-700/week
  - $1M+: 300-3,000/week
  - overall median: 23/week
  Zukowski: tiers overlap heavily; velocity must be "consistent even if you aren't actively promoting" (2024-06-04 post).
- Predictive power (Zukowski, 160 games 2020-2025, https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/, 2026-10-13):
  log-log R² for first-month sales, pooled: total launch wishlists 0.73; adds in the last 30 days
  0.72; adds in the last 7 days 0.68; total plus 30-day adds 0.75. Velocity adds little alone;
  track both.
- Why velocity matters for visibility: Popular Upcoming and other widgets rank by recent
  interest, and front-page time compounds into more wishlists.
- Popular Upcoming thresholds have moved:
  - "typically needs 5000-7000 wishlists" (howtomarketagame, 2024-06-04 post above).
  - January 2026 scrape: 163 games hit Popular Upcoming; average 2.1 days, median 1 day, max 8 days on the list
    (https://howtomarketagame.com/2026/02/18/the-counterintuitive-advantage-of-launching-during-steams-busiest-event/, 2026-02-18).
    Same scrape: New & Trending paid median 4 days (max 14); New & Trending Free median 4 days.
  - June 2026: Valve changed the tab "in response to player feedback"; Zukowski estimates the bar
    went from roughly 7,000 to around 100,000 wishlists. Valve added a Personal Calendar widget
    that gives upcoming games more front-page time
    (https://howtomarketagame.com/2026/06/25/how-the-steam-personal-calendar-affects-your-launch/, 2026-06-25).
  Implication for 2026-27 advice: small indies should no longer plan around Popular Upcoming;
  plan around wishlist-email conversion, the Discovery Queue and New & Trending.
- Post-launch Discovery Queue (10 days after launch), howtomarketagame
  (https://howtomarketagame.com/2025/02/19/what-is-the-post-launch-discovery-queue/, 2025-02-19):
  median DQ impressions 22K (54% of traffic) for games under $30K; ~126K (45%); ~250K (45%);
  665K (32%) for $1M+. Days 1-2 are roughly equal across tiers (24-35K impressions); from day 3
  Steam throttles or boosts based on early performance.

### 1.4 Wishlist-to-sales conversion

Definition used by most studies: units sold in week 1 (or month 1) divided by the outstanding
wishlist balance at launch. Units include buyers who never wishlisted, so this is a multiplier,
not a true conversion rate. Steamworks' own "conversion rate" in 1.1 is different
(wishlister purchases / adds).

Week 1:

| Study | Sample | Median | Spread |
|---|---|---|---|
| GameDiscoverCo dev survey (https://newsletter.gamediscover.co/p/steam-the-new-wishlists-to-first, June 2020) | 50 games, self-reported | 0.20 (1.0: 0.22; EA: 0.16) | By launch wishlists: <5K 15%, 5-40K 20%, 40-100K 23%, 100K+ 25% |
| GameDiscoverCo dev survey (https://newsletter.gamediscover.co/p/revealed-the-state-of-steam-wishlist, April 2024) | 100+ games launched since 2020 | 0.20; 0.17 for >10K wishlists | 1/10th to 5x the median |
| Gamalytic (https://gamalytic.com/blog/exploring-steam-wishlist-sale-ratio, 2024-04-29) | ~700 games after Sept 2023, ≥5K wishlists, ≥500 month-1 copies | 0.22 (0.17 without the 500-copy filter) | month 1: 0.27 (0.23 unfiltered); top 10% 1.34x, bottom 10% 0.06x; EA ~0.20 vs 1.0 ~0.30 (month 1) |
| GameDiscoverCo estimates (https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist, Dec 2024) | ~420 games launched Aug-Oct 2024, mostly ≥5K wishlists | 0.105 | p10 1.9%, p25 4.8%, p75 26%, p90 59.9%. Month 1 median estimated 13-14% |
| GameDiscoverCo (https://newsletter.gamediscover.co/p/the-state-of-steam-wishlist-conversions, Oct 2025; summary https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam, 2025-11-03) | Launches Sept 2024-Sept 2025 with >25K wishlists | 0.15 (0.14 without adult games); 0.10 for games priced above $10 | Top 20: Peak 29.3x, Mage Arena 8.7x, R.E.P.O. 7.5x |

Survivorship warning: the Gamalytic 0.22 excludes games selling fewer than 500 copies in month 1.
The GameDiscoverCo Dec 2024 estimate (0.105) covers the broad market and is the better planning
default for an unknown indie.

Longer horizons:
- Zukowski, 160 games with Steamworks data (2026-10-13 post above): 2023-2025 games sold roughly
  half as many units per wishlist in month 1 as 2020-2022 games. A secondary summary of the same
  post reports month 1 ≈ 0.45 (2020-22, n=34) vs 0.22 (2023-25, n=126), six months 0.43 and one year
  0.70 for 2023-25 (https://flockbay.com/blog/wishlist-conversion-rate/, accessed 2026-12-09)
  `[unverified against the primary; the primary fetch did not show those exact ratios]`.
- Revenue multipliers vs week 1 gross (GameDiscoverCo survey, April 2024, URL above): month 1
  1.39x, year 1 3.16x (range under 2x to over 6x), year 2 4.2x, year 3 5.5x (~10 games).
- Proposed causes of "wishlist inflation": one-click wishlist stars on hover capsules, more
  festival featuring, and everyone pushing wishlists (Zukowski 2026-10-13).

What separates over- and under-performers (GameDiscoverCo Oct 2025): median 7-day review score
91% for the top 20 converters vs 67% for underperformers; average pre-release page age 214 vs
411 days. Long Coming Soon periods filled with festival wishlists correlate with weak
conversion.

Do wishlists get old? Zukowski's cohort analysis of Song of Iron found no age decay; monthly
cohorts averaged 8.02% conversion (SD ~2%). The Next Fest cohort converted worst (5.51%), a
Popular Upcoming month converted 9.13%, friends-and-family month 15.38%. Cosmoteer averaged
19.31% across cohorts (https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/, 2025-01-27; 2 games, anecdote).
Lesson: wishlist source quality matters more than wishlist age.

Bad-launch anecdote (Power Of Ten, https://www.gamedeveloper.com/business/when-steam-wishlists-don-t-convert-a-case-study, 2021-07-26):
~12K wishlists, 80%+ from festival features (600-900/day during the February 2021 festival
vs 3-4/day baseline), 1.9% launch-day conversion. Sharp right-angle follower jumps on SteamDB
signal short-lived festival interest.

### 1.5 Followers vs wishlists

Followers are public (store page, SteamDB); wishlists are not. The ratio is used to estimate
competitors' wishlists.

| Study | Sample | Wishlists per follower |
|---|---|---|
| Jake Birkett rule, pre-2019 (cited by https://impress.games/blog/steam-benchmarks-and-estimates-analysis, 2023-10-18) | rule of thumb | ~5x |
| GameDiscoverCo 2021 (https://newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and) | 113 unreleased games | median 9.6x, mostly 5-14x |
| GameDiscoverCo June 2023 (https://gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier, 2023-06-22) | 125+ developers, unreleased games | median 12x, average 12.37x, range 7-20x. Genre: 4X 7.5x, turn-based 9x, survival 9.5x, story-rich 13.2x, relaxing 15.7x, puzzle 15.9x |

Use only for unreleased games; after launch the ratio breaks. Festival-heavy games show higher
ratios because festival visitors wishlist without following.
For your own game, a rising wishlist/follower ratio means growth from low-commitment sources.

### 1.6 Traffic breakdown report (Store & Steam Platform Traffic Breakdown)

Location: Steamworks > Marketing & Visibility > Store & Steam Platform Traffic Breakdown
(https://partner.steamgames.com/doc/marketing/traffic_reporting, fetched 2026-12-09).

Definitions (Valve, same URL):
- Impression: "tracked when your game brand is displayed on screen to a player" (capsules,
  recommendations, friend-launch notifications). It does not prove the player looked.
- Visit: "unique page loads of your product's store page."
- Click-thru rate: share of impressions that result in a visit. Not measurable for impressions
  that do not link to the store (friend-in-game pop-ups).
- Since 2021-03-23 the report excludes users who opted out of applicable cookies. "Direct
  Navigation" exists since 2019-04-17; region and ownership data since 2018-10-17.

Source groups you will see in the report (labels from the Steamworks UI; Valve's doc page
describes placements rather than listing them, so verify names in your own report):
Home page (featured, recommended, Discovery Queue, New & Trending, Popular Upcoming, Personal
Calendar, Top Sellers), Search results and search suggestions, Tag pages and category hubs,
Sale/event pages (Next Fest, seasonal sales), "More like this" and other app pages, Wishlist page
and wishlist emails, Community and friend activity, External websites (broken down by referring
domain), Direct navigation, Steam mobile app.

How to read it:
- Steam-internal impressions are the engine. Each external visit that turns into a wishlist or
  sale feeds Steam's own recommendation signals, so external spikes often produce delayed
  Steam-internal impressions a few days later.
- Compare the CTR of one placement with itself over time; do not compare CTR across placements.
- A good capsule raises CTR in the same placements. A good page raises visit→wishlist.
- External referrers: social in-app browsers often show up as the platform domain, as "unknown",
  or not at all; mobile traffic is under-represented when the user opens the Steam app.

CTR benchmarks:
- Zukowski survey, 100+ games (2022-09-14 URL above): CTR (page views / capsule impressions)
  has "very slight", "noisy" correlation with wishlists or revenue; "stop worrying about
  Clickthrough rate". Impressions and page views both correlate with wishlists.
- Vendor bands: below 2% poor, 2-4% indie average, 4-7% good, 7%+ excellent
  (https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics, 2026-08-12, vendor, no dataset shown).
- No Valve-published CTR benchmark exists.

Visit→wishlist benchmarks:
- Resting week, all sources: 4.7% and 2.7% for two games (howtomarketagame,
  https://howtomarketagame.com/2020/11/23/why-your-steam-page-matters/, 2020-11-23, anecdote, cited via
  https://steamforecast.app/guides/steam-page-conversion-rate, updated 2026-09-07).
- Vendor bands for Coming Soon pages: median 8-12% (Steam Page Analyzer,
  https://www.steampageanalyzer.com/blog/steam-store-page-conversion-benchmarks), "~10% is good"
  (Immutable, https://www.immutable.com/insights/steam-page-conversion-rate). Accessed 2026-12-09; vendor.
- Demo players who then wishlist, June 2026 Next Fest: p30 15.9%, median 19.3%, p70 23.2%
  (https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/, 2026-06-30; sample size not stated).
- Paid Reddit ads, UTM-tracked visits → wishlists: 0-25% depending on audience (This Grand Life 2,
  https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study, 2024-05-31; anecdote).

Agent guidance: compute visit→wishlist per source by dividing the wishlist adds on a quiet week by
total visits. Under 3% for all-source traffic on a quiet week usually means the page (capsule
promise, trailer first 5 seconds, screenshots, short description) is not matching the audience.
Do not compare it with vendor 8-12% bands, which mix definitions.

### 1.7 UTM tracking for Steam links

Official doc: https://partner.steamgames.com/doc/marketing/utm_analytics (fetched 2026-12-09).

Setup:
- Enabled by default. Requires "View Marketing Traffic Data" permission. Tab in Marketing & Visibility.
- Link must point to `store.steampowered.com/app/<APPID>` or `store.steampowered.com/sale/<NAME>`.
  Developer homepages, bundles and other pages are not tracked.
- Must include `utm_source` or `utm_campaign`. Supported: utm_source, utm_campaign, utm_medium,
  utm_content, utm_term. Any URL-safe value.
- Use the "Test a UTM Link" button before publishing.
- Since 2025-04-22, UTM parameters on external links to sale pages pass through to games on the page.
- Store widgets: put UTM parameters in the widget iframe URL.

What is counted:
- Total visits (all, including repeats and shared links); Trusted visits (minus bots and crawlers);
  Tracked visits (user logged into Steam in that browser, abnormal behavior excluded).
- Conversions, only for tracked visits: wishlists, purchases, activations (free licenses, keys).
  Counted if within 72 hours of the click, even after browsing other pages.
- Not counted: in-game purchases, playtests, demo or DLC downloads without the base game,
  conversions for other app IDs.

Timing and privacy:
- Visits update hourly; conversions finalize 4 days after the visit; refunds after 4 days are not reflected.
- UTM combinations below an unstated minimum visit count are hidden in the breakdown table.
- CSV export available.

Limitations (Valve's own list):
- Attribution breaks when the user switches browser, device or app. Social in-app browsers are
  rarely logged into Steam, so TikTok/Instagram/X traffic is badly undercounted.
- The "open in Steam app" banner hands off the visit; attribution continues only if the handoff works.
- UTM report and Traffic Breakdown show different visit counts.
- Valve has no affiliate program and warns against paying rewards from UTM data.
- One vendor claims UTM under-reports campaign-driven wishlists by ~75%
  (https://steamforecast.app/guides/steam-page-conversion-rate, 2026-09-07; vendor estimate, method not shown).

Practical consequences:
- Treat UTM wishlists as a floor, useful for comparing campaigns with each other, not for absolute ROI.
- Track the uplift in total daily wishlists around the post (section 4.3) next to the UTM count.
- Mobile dominates social clicks: This Grand Life 2's Reddit ads got 90% of tracked visits and 96%
  of tracked wishlists from mobile, for a PC-only game (2024-05-31 URL above).

UTM naming convention (recommended for the skill):

```
https://store.steampowered.com/app/<APPID>/?utm_source=<platform>&utm_medium=<type>&utm_campaign=<yyyymm>_<beat>&utm_content=<asset-id>
```

| Parameter | Rule | Allowed values (lowercase, no spaces, use `-` inside a value, `_` only between parts) |
|---|---|---|
| utm_source | Where the click happened | `tiktok`, `instagram`, `youtube`, `reddit`, `x`, `bluesky`, `threads`, `discord`, `newsletter`, `presskit`, `itch`, `website`, `creator-<handle>`, `press-<outlet>`, `ads-reddit`, `ads-meta`, `ads-tiktok` |
| utm_medium | Kind of placement | `organic`, `bio`, `comment`, `post`, `video-desc`, `pinned`, `email`, `paid`, `creator`, `press`, `qr` |
| utm_campaign | Marketing beat, date-prefixed | `202612_demo-launch`, `202702_nextfest`, `202705_launch`, `evergreen` |
| utm_content | One specific asset | `<yyyymmdd>-<short-slug>` e.g. `20261209-boss-clip`, or ad id `ad03-capsule-b` |
| utm_term | Optional: subreddit, audience, keyword | `r-roguelites`, `lookalike-1pct` |

Rules for the convention:
- One link per asset that can be counted separately. A bio link is a separate link (`utm_medium=bio`) from a link in a post.
- Keep a link registry (sheet tab "links") with the full URL, created date, where it was posted.
- Never reuse an `utm_content` value. Shorteners (bit.ly etc.) are fine; keep the long URL in the registry.
- Creators and press get their own `utm_source`; give each creator a unique link in the key email.
- Low-volume combinations disappear under Valve's privacy threshold, so do not over-split; aggregate by campaign when counts are small.
- Do not tag internal Steam links (events, announcements) with UTM; Steam attributes those itself.

### 1.8 Other Steam reports worth tracking

- Next Fest / demo: Steamworks shows demo total players and the "Percentage of players who went
  on to wishlist the game after playing the demo" after Next Fest (howtomarketagame, 2026-06-30).
  Demo median playtime by tier: 7 / 18 / 38 / 65 minutes
  (https://howtomarketagame.com/2022/10/26/what-is-a-good-median-play-time-for-a-demo-benchmark/, no study date listed).
- Next Fest wishlist benchmarks by tier: 0-999 / 1,000-6,999 / 7,000-9,999 / 10,000+
  (https://howtomarketagame.com/2025/03/26/benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/, study Feb 2026).
- Wishlists earned on the day a Coming Soon page launches: 23-68 / 79-441 / 134-1,575 / 426-4,275
  by tier (https://howtomarketagame.com/2021/12/12/how-many-wishlists-can-you-expect-when-you-launch-your-games-coming-soon-steam-page/, study Sept 2026 per benchmarks page).
- Launch wishlist tiers quoted by howtomarketagame: 5,000 / 8,000 / 50,000 / 90,000 (updated June 2026,
  https://howtomarketagame.com/2022/09/26/how-many-wishlists-should-i-have-when-i-launch-my-game/).

---

## 2. Social analytics

### 2.1 What a "view" means on each platform

| Platform | View definition | Source / date |
|---|---|---|
| YouTube Shorts | Since 2025-03-31, a view counts whenever a Short starts or replays, no minimum watch time. The old metric is now "engaged views" (Advanced Mode in Analytics). Monetization and YPP still use engaged views. YouTube advises engaged views when comparing with pre-2025-03-31 content. | TechCrunch https://techcrunch.com/2025/03/26/youtube-is-changing-how-youtube-shorts-views-are-counted (2025-03-26); Search Engine Journal https://www.searchenginejournal.com/youtube-changes-shorts-view-counts-no-change-to-monetization/543005/ |
| YouTube long-form | View counted when the video starts playing (YouTube does not publish the exact rule; validation filters spam). Includes TV co-viewing estimates. | https://support.google.com/youtube/answer/9314486 (fetched 2026-12-09) |
| TikTok | Organic analytics count a view when a video starts or loops; replays count. Rewards-program "qualified views" = unique For You views of 5+ seconds. Ads reporting uses a stricter rule. | Sprout Social https://sproutsocial.com/insights/tiktok-metrics/ ; TikTok ads glossary https://ads.tiktok.com/help/article/video-play?lang=en (accessed 2026-12-09) |
| Instagram | Since Aug 2024 announcement, "Views" is the primary metric for Reels, Stories, photos and carousels; Reel "plays" relabelled Views; repeat views count. Reach = unique accounts. Mosseri recommends "sends per reach" (DM shares / reach). One secondary source dates full replacement of impressions to 2025-04-21 `[unverified]`. | https://www.tubefilter.com/2024/08/07/instagram-views-reels-posts-multi-format-adam-mosseri/ (2024-08-07); https://petapixel.com/2024/08/08/reels-stories-carousels-likes-followers-instagram-will-now-focus-on-views-in-metrics-for-photos (2024-08-08); https://www.socialpilot.co/instagram-marketing/instagram-views-metrics-changes |
| Facebook / Threads | Meta extended "views": counts each time a post appears on screen, repeats included. | https://searchengineland.com/meta-views-primary-content-metric-448357 |
| X | Impressions = times a post was seen; analytics also show engagements, link clicks, profile visits. Detailed analytics have been gated to paid tiers at times. `[official help page blocked fetch; verify in-product]` | https://help.x.com/en/managing-your-account/using-x-analytics |
| Reddit | Post insights show views, upvote ratio, comments, shares for your own posts. `[help page blocked fetch; verify in-product]` | https://support.reddithelp.com/ |
| Bluesky | Public like/repost/reply/quote counts; no native impressions or reach analytics as of this research `[unverified]`. Rely on UTM clicks. | n/a |

Consequence: a 100K-view Short in 2026 is not the same as a 100K-view Short in 2024, and a TikTok
view is close to an impression, not a watch. Compare reach-normalized metrics (shares/reach,
completion, average watch time %) and downstream Steam outcomes.

### 2.2 Metrics that predict reach (and those that do not)

Strong signals (platform statements and developer reports):
- Watch time and completion. Mortal Rite's developer named "Average Watch Time" and "Watch Full
  Video %" as the metrics that marked the "sweet spot" for their videos
  (https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-, 2022-08-22, anecdote).
- Shares, especially DM sends. Instagram's head recommends "sends per reach" (Tubefilter, 2024-08-07).
- YouTube impressions CTR together with average view duration. YouTube: "Half of all channels and
  videos on YouTube have an impressions CTR that can range between 2% and 10%"; new videos and
  videos under 100 views vary more (https://support.google.com/youtube/answer/7628154, fetched 2026-12-09).
  A thumbnail impression counts when shown >1 second and ≥50% visible
  (https://support.google.com/youtube/answer/9314486, fetched 2026-12-09).
- Retention curve shape: a steep drop in the first 1-3 seconds is a hook problem; a cliff mid-video
  marks the moment to cut; a bump means rewatch (good). Use the platform's retention graph for
  every short (TikTok, Reels and YouTube all provide one).

Vanity metrics (log them, do not optimize for them):
- Follower counts on social platforms, likes, raw views, hashtag counts, Discord member totals, "impressions" on X.
- Steam followers (only useful for estimating competitor wishlists).
- Total wishlists without velocity and deletes context.

Outcome metrics (optimize these):
- Steam visits from the channel, wishlists added per day around the post, visit→wishlist rate,
  UTM tracked wishlists per 1,000 clicks, cost per wishlist for paid work, and later sales.

### 2.3 Views → visits → wishlists: case numbers

All anecdotes. Use for orders of magnitude only.

| Game / channel | Views | Result | Views per wishlist | Source |
|---|---|---|---|---|
| Mortal Rite, TikTok, 253 videos | 126.1M total | 61,749 wishlists | ~2,000 ("about 1 in every 2,000+") | https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists- (2022-08-22) |
| The Matriarch, one TikTok | ~1M | +1,500 day 1, +3,500 day 2, +2,500 day 3 (with demo launch) | ~140 | https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral (2022-04-08) |
| Infinitum, Instagram Reel | 1.2M | 8,000+ in the following week; dev rule "330K views ≈ 1,000 wishlists" | 150-330 | https://howtomarketagame.com/2023/09/11/three-inspiring-marketing-success-stories/ (2023-09-11) |
| Tiny Glade, aggregator repost (Facebook) | 1.7M+ | ~4,000 wishlist spike, cause unconfirmed | ~425 | same URL |
| The Cabin Factory, X/TikTok creator posts | n/a | 20,000 wishlists in 10 days; the original post lacked a Steam link, which likely lowered conversion | n/a | https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist (Dec 2024) |
| Headliner, YouTube creators | 250K views (ChilledChaos) | ~1,000 sales; ~0.4-0.5% views→sales | n/a (sales) | https://www.gamedeveloper.com/business/headliner-indie-game-sale-marketing-stats-3-months-after-steam-release (2017-12-28) |
| Six Ages, Twitch stream (~1,200 peak CCV) | n/a | 117 bit.ly clicks (9.7% CTR of link), ~60% sales lift for 2 days during a sale | n/a | https://newsletter.gamediscover.co/p/the-impact-of-one-streamer-on-a-game (April 2020) |
| Dwarves: Glory, Death and Loot | SplatterCat video | +2.5K wishlists (2022-11-18); Spanish YouTuber ~+500 | n/a | https://howtomarketagame.com/2023/09/11/three-inspiring-marketing-success-stories/ (2023-09-11) |

Rules of thumb derived from the above (planning only):
- Viral short-form on a matching audience: roughly 150-2,000 views per wishlist. The low end needs
  a game that reads instantly in the clip and a visible Steam call to action.
- A post without a Steam link or name visible converts much worse (Cabin Factory note).
- Indirect traffic (seeing a clip, then searching Steam) shows up as Steam search, not external,
  so trackable referral numbers understate social impact (Game Developer, 2022-04-08 context).

### 2.4 Paid social metrics

This Grand Life 2 (Reddit ads, 2024-05-31 URL above, anecdote): $4,365 spend, ~4,000 wishlists,
$1.10 average cost per wishlist (ad groups $0.80-2.50); Reddit CTR usually >0.8%, 1.5-2% on
relevant subreddits, best 5.8%; X had "terrible CTR"; non-English CPC 60-70% of English CPC.
Vendor guidance: $1-2 per wishlist healthy, stop above $3
(https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics, 2026-08-12, attributed to Zukowski and Patrick Tang, no URL).
Remember the wishlist inflation discount (1.4): a $2 wishlist in 2026 buys roughly half the
month-1 sales it did in 2021.

---

## 3. YouTube, Reddit, press and creators

### 3.1 YouTube trailer and devlog metrics

Track per video (YouTube Studio > Analytics > Advanced Mode):
- Impressions and impressions CTR (2-10% is the middle half of YouTube, 7628154 URL above).
- Average view duration and average percentage viewed; for a trailer, % still watching at 0:05,
  0:15, 0:30. A trailer's first 5-10 seconds decide most retention.
- Traffic source types: Browse, Suggested, Search, External, Shorts feed, Notifications, Playlists.
  For trailers, External (embeds on the Steam page, press articles) often dominates.
- End-screen and description link clicks: use a UTM'd Steam link in the description
  (`utm_source=youtube&utm_medium=video-desc&utm_content=<date>-<slug>`).
- For devlogs: subscribers gained per video and returning viewers; the useful signal is whether
  devlog viewers show up as Steam visits in the following 72 hours.
- A trailer embedded at the top of the Steam page gets most of its views there; judge the store
  trailer by visit→wishlist on Steam, not by YouTube views.

### 3.2 Reddit

- Native insights: views, upvote ratio, comments, shares on your own posts `[verify in-product]`.
- What to log: subreddit, title, format (gif/video/image), post time (UTC), upvotes at 24 h,
  views, comments, UTM clicks, wishlist uplift on day 0-2.
- Anecdote: Power Of Ten's Reddit posts and YouTube demo videos gave "spikes of 30-40 per day for a
  few days"; a viral Imgur post (~70K views, 1,200 upvotes) the night before launch
  (https://www.gamedeveloper.com/business/when-steam-wishlists-don-t-convert-a-case-study, 2021-07-26).
- Put the Steam link in a comment when the subreddit forbids links in posts, and tag it
  (`utm_source=reddit&utm_medium=comment&utm_term=r-<sub>`).

### 3.3 Press and creator impact measurement

Method:
1. Before outreach, generate one UTM link per creator or outlet and include it in the key email.
2. Log the publish date and time of each video or article in the annotation log (section 4.2).
3. Read the daily wishlist adds for D-3..D+7 around the date; compute excess over baseline (4.3).
4. Check Traffic Breakdown > External for the referring domain (youtube.com, outlet domain).
5. Check redemption of the creator's key (Steamworks key reports) to confirm they played it.
6. For streams, a chat bot posting a short tracked link gives a direct click count (Six Ages, April 2020).

Expected magnitudes (anecdotes): one mega-creator day ≈ +3,000 wishlists in a single day, described
as "great" but "not viral"
(search summary of howtomarketagame content, https://howtomarketagame.com/?p=3248 `[exact post not confirmed]`);
mid-size Spanish YouTuber ≈ +500; SplatterCat ≈ +2,500 (2023-09-11 URL). Curator Connect:
3 of 25 keys redeemed for Headliner (2017-12-28 URL).

### 3.4 Festival and showcase effects

- Next Fest wishlists convert worse than average in cohort data (5.51% vs 8.02% average for Song
  of Iron; 2025-01-27 URL). Festival-heavy wishlists inflated Power Of Ten's balance and it converted
  at 1.9% on launch day (2021-07-26 URL).
- Zukowski still recommends opting in to Next Fest's free wishlists (2026-10-13 URL); the fix is
  to discount festival wishlists in forecasts, not to skip festivals.
- Mark festival weeks in the dashboard so they are excluded from baseline velocity.

---

## 4. A tracking setup for a solo developer

Time budget: 20 minutes on Monday, plus 30 seconds per action logged.

### 4.1 Weekly dashboard (spreadsheet tab "weekly")

One row per ISO week. Pull Steam data from Steamworks (Wishlists, Traffic Breakdown, UTM),
social data from each platform's analytics.

| Column | Source | Formula / note |
|---|---|---|
| week_start (Mon) | | ISO week |
| phase | | `pre-page`, `coming-soon`, `demo`, `festival`, `launch`, `post-launch`, `sale` |
| wl_adds | Steamworks Wishlists | sum of the week |
| wl_deletes | Steamworks Wishlists | |
| wl_purchases_act | Steamworks Wishlists | 0 before launch unless keys |
| wl_balance_end | Steamworks Wishlists | outstanding at week end |
| net_wl | | `= wl_adds - wl_deletes - wl_purchases_act` |
| delete_ratio | | `= wl_deletes / wl_adds` (flag > 0.20) |
| followers_end | store page / SteamDB | |
| impressions | Traffic Breakdown | all sources |
| visits | Traffic Breakdown | all sources |
| ctr | | `= visits / impressions` |
| visit_to_wl | | `= wl_adds / visits` |
| visits_external | Traffic Breakdown | External websites total |
| visits_search | Traffic Breakdown | search + suggestions |
| visits_home_dq | Traffic Breakdown | home page incl. Discovery Queue |
| utm_clicks | UTM Analytics | total visits with UTM |
| utm_tracked_wl | UTM Analytics | tracked wishlists |
| demo_players | Steamworks demo app | if any |
| demo_to_wl | Steamworks Next Fest / demo report | % |
| posts_published | annotation log | count |
| best_post_id | annotation log | id of top post by Steam outcome |
| short_views_total | TikTok + Reels + Shorts | note the definitions in 2.1 |
| avg_completion | per platform | weighted by views |
| spend_usd | ads | |
| cost_per_wl | | `= spend_usd / utm_tracked_wl` (floor) and `= spend_usd / excess_wl` (ceiling estimate) |
| baseline_wl_day | | median daily adds over the last 4 quiet weeks |
| excess_wl | | `= wl_adds - 7 * baseline_wl_day` |
| notes | | one line: what changed |

Post-launch columns to add: units_gross, units_net, refunds, refund_rate, revenue_net_usd,
reviews_total, reviews_pos_pct, reviews_new, median_playtime_min, peak_ccu, top_3_countries,
discount_pct.

Charts to keep: daily wishlist adds (bar) with annotation markers; weekly net_wl and
delete_ratio; visits by source (stacked); visit_to_wl line.

### 4.2 Event annotation log (tab "log")

| date_utc | time_utc | action | channel | asset_id / utm_content | link_id | owner | expected_effect | notes |
|---|---|---|---|---|---|---|---|---|
| 2026-12-09 | 17:00 | posted 15s boss clip | tiktok | 20261209-boss-clip | L042 | dev | +50 wl | used hook B |
| 2026-12-10 | 14:00 | key sent to creator | email | creator-<handle> | L043 | dev | video in 1-3 weeks | |
| 2026-12-12 | 09:00 | capsule v3 live | steam | capsule-v3 | n/a | dev | CTR +? | experiment E05 |

Also log things you did not do but that affect traffic: Steam sales, Next Fest, a competitor's
launch, a big event (The Game Awards), a Steam outage, a viral repost by someone else.

### 4.3 Attributing a spike

1. Baseline: median daily wishlist adds of the previous 14-28 days excluding annotated spikes.
2. Excess for each day D0..D+6: `adds - baseline`. Sum = spike size. Most social spikes decay
   within 2-4 days; Steam-internal features (festival, DQ) last as long as the placement.
3. Match the spike start to the log (posts in the 0-48 h before). Check Traffic Breakdown for the
   source that moved (external domain vs Steam search vs home page).
4. Split: UTM tracked wishlists = direct floor. Search visits rising at the same time usually =
   people who saw the content and searched (count them as influenced). Home/DQ increases 2-5
   days later = Steam's algorithm amplifying; attribute partially.
5. If two actions overlap, do not split by guesswork; record "joint" and stagger future actions
   by at least 3 days when you want a clean read.
6. Write the result into the log row: `excess_wl`, `utm_wl`, `cost_per_wl`.

### 4.4 Estimating launch sales from wishlists

Model (state the assumptions, show three scenarios):

```
week1_units ≈ launch_wishlist_balance × conversion_multiplier
  low  = balance × 0.05   (around the p25 of Aug-Oct 2024 launches, 4.8%)
  mid  = balance × 0.10   (Dec 2024 median 10.5%; Oct 2025 median for >$10 games 0.10)
  high = balance × 0.20   (older survey medians; strong demo, 90%+ reviews)
month1_units ≈ week1_units × 1.3-1.4   (GameDiscoverCo April 2024: month-1 revenue 1.39x week 1)
year1_units  ≈ week1_units × 2-5       (median 3.16x revenue; range <2x to >6x)
net_revenue  ≈ units × price × (1 - avg_discount) × (1 - regional_price_drag) × (1 - refund_rate) × 0.70
```

Adjustments:
- Early Access: lower (week 1 EA 0.16 vs 1.0 0.22 in 2020 survey; month-1 EA ~0.20 vs 1.0 ~0.30 in Gamalytic 2024).
- Price above $10: use the lower end (GameDiscoverCo Oct 2025: 0.10 vs 0.15 overall).
- Festival-heavy or giveaway-heavy wishlists: lower by a third or more (cohort data in 1.4).
- Strong last-30-day velocity: higher; it predicts as well as total (Zukowski 2026-10-13).
- Reviews: under 80% positive in week 1 pulls everything down (GameDiscoverCo Oct 2025: 67% vs 91%).
- Developer receives roughly 30-45% of gross after Steam's cut, refunds, regional pricing and
  discounts (napkin estimate, https://impress.games/blog/steam-benchmarks-and-estimates-analysis, 2023-10-18).

Estimating other games' sales (competitive research):
- Reviews × multiplier ("Boxleiter"): 2018 38; 2019 36; 2020 31; 2021 20-55 (median 31)
  (VG Insights June 2021 and GameDiscoverCo Aug 2020, cited at https://howtomarketagame.com/benchmarks/).
  IMPRESS: 20-50 sales per review (2023-10-18). The VG Insights URL now redirects to Sensor Tower's blog (checked 2026-12-09).
- Gamalytic claims its estimates fall within 30% error in 77% of cases (2024-04-29 URL).

### 4.5 Cohort thinking

- Pre-launch, tag each week's wishlists with its main source (festival, creator, paid, organic,
  social). After launch, download the MonthCohort CSV and compute conversion per cohort month
  (method: 2025-01-27 howtomarketagame post). This tells you which channels gave buyers.
- Post-launch, compare discount events as cohorts: units, wishlist-attributed purchases and
  refunds in the 14 days after each sale.
- Paid campaigns: compare tracked wishlists per campaign, then check after launch whether that
  month's cohort converted.

---

## 5. Experiments on Steam (no native A/B)

Steam has no A/B testing for capsules, trailers or descriptions (Valve docs describe none;
fetched 2026-12-09). Methods developers use instead:

1. Before/after with a holdout period: change one element, hold it 14 days (two full weekly
   cycles), compare with the previous 14 days on CTR per placement and visit→wishlist. Avoid
   periods with sales, festivals or posts.
2. Off-Steam pre-test: run the same ad budget on two capsule or trailer variants (Reddit/Meta
   ads with UTM links), compare CTR and tracked wishlists per click, then ship the winner. Paid
   CTR measures the art for a paid audience, not Steam browsers; use it to rank variants.
3. Social pre-test: post two hooks of the same clip on different days, compare completion and
   3-second hold. Use the winner's opening for the Steam trailer.
4. Interleaved switching (A-B-A): A for 7 days, B for 7, A again; if the metric follows the
   switch both ways, the effect is real.
5. Localized tests: short descriptions and capsules can differ per language on Steam. Changing one
   language and comparing that country's trend against untouched countries is a rough
   difference-in-differences.

Sample size caveats:
- CTR differences under ~20% relative are usually noise at indie volumes. Rough check: with p as
  CTR and n impressions, the standard error is √(p(1-p)/n). For p = 3% and n = 20,000, SE ≈ 0.12
  percentage points, so 3.0% vs 3.3% is about 2 SE apart (borderline). With 5,000 impressions
  the same gap is noise.
- Visit→wishlist needs more data: at 5% conversion and 2,000 visits per arm, SE ≈ 0.5 pp.
- Steam impressions depend on Steam's own decisions; a CTR drop can come from Steam showing the
  capsule in more (worse-fitting) placements. Look at impressions per placement, not totals.
- Zukowski's warning: high CTR on tiny impression counts is meaningless (2022-09-14 URL).

Seasonality and calendar effects to annotate:
- Four seasonal sales (Spring, Summer, Autumn, Winter); seasonal sales are exempt from the 30-day
  discount cooldown but not from release and price-increase cooldowns
  (https://partner.steamgames.com/doc/marketing/discounts, fetched 2026-12-09).
- Deletes spike during big sales (1.2).
- Next Fest runs three times a year (https://howtomarketagame.com/benchmarks/).
- Popular Upcoming games stayed listed longer during the Winter Sale because few games launched
  (2026-02-18 URL). Launch timing changes the visibility you get for the same wishlists.

---

## 6. Post-launch metrics

| Metric | Where | What is normal / thresholds | Source |
|---|---|---|---|
| Refund rate (units) | Steamworks Sales & Activations > package > Refund Data (week, month, lifetime, with reasons and written notes) | Survey ~150 devs, late 2024: median 9.5%, average 10.8%. Non-EA median 8%; EA-only 12.4%; former EA 10.4%. <$5 games 8% avg, $30+ 11.9%. Review 90-95%+: ~7.2-7.4%; below 80%: >11%. Playtime >50 h: 7.4%; <2 h: 12.6%. Genre: visual novel 5.5%, puzzle 6.2%, roguelike 8%, roguelite 8.8%, base building 13.7%, sandbox 13.9%. One respondent: China 28%. | https://newsletter.gamediscover.co/p/steam-refunds-how-many-should-you (2025-02-04); definition https://partner.steamgames.com/doc/finance/refunds |
| Refund policy | | 14 days and under 2 hours playtime; pre-release purchases: 14 days start at release, EA playtime counts | https://store.steampowered.com/steam_refunds/ (fetched 2026-12-09) |
| Review score | Store page; two scores (30 days and lifetime) | Only Steam purchases count (not key activations). Under 40% ("Mostly Negative") review score becomes a visibility factor; at Mixed or above it is not. | https://partner.steamgames.com/doc/store/reviews (fetched 2026-12-09) |
| Review labels | Store | Community-documented, not official: Overwhelmingly Positive 95%+ with 500+ reviews; Very Positive 80%+ with 50+; Positive 80%+ with 10-49; Mostly Positive 70-79%; Mixed 40-69%; fewer than 10 reviews shows no label | https://www.steampageanalyzer.com/blog/steam-review-score-thresholds ; https://bugnet.io/blog/steam-review-score-thresholds-explained (accessed 2026-12-09, community/vendor) |
| Recent review score | | Shown if released >45 days and enough recent reviews | https://store.steampowered.com/reviews/ (fetched 2026-12-09) |
| Language-specific scores | | Steam shows review scores per language (introduced 2024) | https://www.pcgamer.com/games/steam-launches-language-specific-review-scores-because-customers-in-different-regions-of-the-world-may-have-vastly-different-experiences-from-each-other-for-the-same-game |
| Review velocity | Count reviews per day | 2024 cohort: games with <150 reviews in 30 days rarely recovered; only 28 (0.156% of 2024 releases) reached 500+ by Feb 2026. Hits often reach ~1,000 reviews in the first month. | https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/ (2026-02-12) |
| Reviews → sales | | ~30x reviews (2020-21 median 31; range 20-55) | https://howtomarketagame.com/benchmarks/ |
| Median playtime | Steamworks Lifetime Play Time | Use with refunds: under 2 h median plus high refunds = onboarding or expectation problem. Recovered 2024 games tended to have medians above 2.5 h (author's judgement). | 2026-02-12 URL above |
| Peak CCU | Steamworks / SteamDB | No reliable CCU→sales ratio was found from a primary dataset during this research; use reviews for sales estimates. A demo at ~90 CCU reportedly reached New & Trending Free (anecdote). | 2026-02-18 URL above |
| Sales by region | Steamworks Regional sales report | Headliner (2017): US 40%, UK 9%, Canada 6%, Germany 6%. Compare with wishlist country split before launch to decide localization. | 2017-12-28 Headliner URL |
| Platform split | Sales reports | Headliner: Windows 85%, Mac 13%, Linux 2% (adjusted period) | same |
| Discount performance | Sales reports + wishlist report | Each ≥20% discount notifies wishlisters (max one per 2 weeks); 30-day cooldown between discounts; launch discount up to 40% for 7-14 days; curated promo slots usually once per year. Track units and wishlist purchases in the 7 days after each discount start vs the previous 7 days; refunds rise after discounts. | https://partner.steamgames.com/doc/marketing/discounts ; https://partner.steamgames.com/doc/finance/refunds (fetched 2026-12-09) |
| Revenue tail | | Year 1 ≈ 3.16x week-1 revenue (median); year 2 4.2x; year 3 5.5x | GameDiscoverCo April 2024 |

Post-launch weekly read order: (1) review % and count velocity, (2) refunds and reasons,
(3) median playtime, (4) units by source (Traffic Breakdown still applies), (5) wishlist balance
and adds (wishlists keep coming after launch and convert at discounts), (6) region split.

---

## 7. Benchmarks table

Type: D = dataset (survey or scrape across many games), A = anecdote (one game/dev), V = vendor
blog, O = official platform statement.

| # | Metric | Value | Context | Source | Date | Type |
|---|---|---|---|---|---|---|
| 1 | Week-1 sales / launch wishlists, median | 0.20 (1.0 0.22, EA 0.16) | 50 games | https://newsletter.gamediscover.co/p/steam-the-new-wishlists-to-first | 2020-06 | D |
| 2 | Week-1 by launch wishlists | <5K 15%, 5-40K 20%, 40-100K 23%, 100K+ 25% | same survey | https://howtomarketagame.com/benchmarks/ | 2020-06 | D |
| 3 | Week-1 median | 0.20; 0.17 for >10K wishlists | 100+ games since 2020 | https://newsletter.gamediscover.co/p/revealed-the-state-of-steam-wishlist | 2024-04 | D |
| 4 | Week-1 / month-1 median | 0.22 / 0.27 (0.17 / 0.23 unfiltered) | ~700 games, ≥5K WL, ≥500 copies | https://gamalytic.com/blog/exploring-steam-wishlist-sale-ratio | 2024-04-29 | D |
| 5 | Month-1 p90 / p10 | 1.34x / 0.06x | same | same | 2024-04-29 | D |
| 6 | Week-1 median and percentiles | median 10.5%, p10 1.9%, p25 4.8%, p75 26%, p90 59.9% | ~420 launches Aug-Oct 2024 | https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist | 2024-12 | D |
| 7 | Week-1 median, large launches | 0.15 (0.14 excl. adult); 0.10 if price >$10 | >25K WL, Sept 2024-Sept 2025 | https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam | 2025-11-03 | D |
| 8 | 7-day review score, top vs under | 91% vs 67% | same | same | 2025-11-03 | D |
| 9 | Pre-release page age, top vs under | 214 vs 411 days | same | same | 2025-11-03 | D |
| 10 | Units per wishlist, 2023-25 vs 2020-22 | roughly half | 160 games (34 + 126) | https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/ | 2026-10-13 | D |
| 11 | R² launch wishlists → month-1 sales | 0.73 pooled; 30-day adds 0.72; 7-day 0.68; both 0.75 | same | same | 2026-10-13 | D |
| 12 | Revenue multipliers vs week 1 | M1 1.39x, Y1 3.16x, Y2 4.2x, Y3 5.5x | 100+ games (Y3 ~10) | https://newsletter.gamediscover.co/p/revealed-the-state-of-steam-wishlist | 2024-04 | D |
| 13 | Deletes / adds | avg 9.8%, median 7.75% | 58 devs, 2021 data | https://howtomarketagame.com/2022/09/16/benchmark-what-is-a-normal-number-of-wishlist-deletes/ | 2022-09-16 | D |
| 14 | Deletes / adds | median 7% | 22 games | https://www.trapster.gg/blog/steam-wishlist-conversion-rate | 2025-26 | V |
| 15 | Resting weekly wishlists | median 23/wk; tiers 0-40 / 15-120 / 100-700 / 300-3,000 | 100+ games | https://howtomarketagame.com/2022/09/14/what-is-a-normal-click-through-rate-or-wishlist-rate-on-steam/ | 2022-09-14 | D |
| 16 | Wishlists / follower | median 9.6x (5-14x) | 113 unreleased games | https://newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and | 2021 | D |
| 17 | Wishlists / follower | median 12x, avg 12.37x (7-20x) | 125+ devs | https://gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier | 2023-06-22 | D |
| 18 | Popular Upcoming threshold | ~5-7K wishlists | author estimate | https://howtomarketagame.com/2024/06/04/what-is-wishlist-velocity-and-is-it-a-better-indicator-of-success/ | 2024-06-04 | A |
| 19 | Popular Upcoming threshold after June 2026 change | ~100K wishlists | author estimate after Valve change | https://howtomarketagame.com/2026/06/25/how-the-steam-personal-calendar-affects-your-launch/ | 2026-06-25 | A |
| 20 | Days on Popular Upcoming | avg 2.1, median 1, max 8 | 163 games, Jan 2026 scrape | https://howtomarketagame.com/2026/02/18/the-counterintuitive-advantage-of-launching-during-steams-busiest-event/ | 2026-02-18 | D |
| 21 | Post-launch DQ impressions (10 days) | 22K (54% of traffic) to 665K (32%) by tier | tiered medians | https://howtomarketagame.com/2025/02/19/what-is-the-post-launch-discovery-queue/ | 2025-02-19 | D |
| 22 | Capsule CTR vs success | very weak correlation | 100+ games | https://howtomarketagame.com/2022/09/14/what-is-a-normal-click-through-rate-or-wishlist-rate-on-steam/ | 2022-09-14 | D |
| 23 | Capsule CTR bands | <2% poor, 2-4% avg, 4-7% good, 7%+ excellent | no dataset shown | https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics | 2026-08-12 | V |
| 24 | Visit→wishlist, resting week all sources | 4.7% and 2.7% | 2 games | https://howtomarketagame.com/2020/11/23/why-your-steam-page-matters/ | 2020-11-23 | A |
| 25 | Visit→wishlist, Coming Soon | median 8-12% | vendor data | https://www.steampageanalyzer.com/blog/steam-store-page-conversion-benchmarks | 2026 | V |
| 26 | Demo player→wishlist | p30 15.9%, median 19.3%, p70 23.2% | June 2026 Next Fest submissions | https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/ | 2026-06-30 | D |
| 27 | Demo median playtime by tier | 7 / 18 / 38 / 65 min | tiers | https://howtomarketagame.com/2022/10/26/what-is-a-good-median-play-time-for-a-demo-benchmark/ | ~2022 | D |
| 28 | Next Fest wishlists by tier | 0-999 / 1K-7K / 7K-10K / 10K+ | tiers | https://howtomarketagame.com/2025/03/26/benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/ | 2026-02 | D |
| 29 | Next Fest cohort conversion | 5.51% vs 8.02% average | Song of Iron | https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/ | 2025-01-27 | A |
| 30 | YouTube impressions CTR | middle half of channels 2-10% | YouTube-wide | https://support.google.com/youtube/answer/7628154 | fetched 2026-12-09 | O |
| 31 | TikTok views per wishlist | ~2,000 | Mortal Rite, 253 videos | https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists- | 2022-08-22 | A |
| 32 | TikTok single viral video | ~1M views → +7,500 WL over 3 days | The Matriarch, with demo launch | https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral | 2022-04-08 | A |
| 33 | Instagram Reel views per wishlist | 150-330 | Infinitum | https://howtomarketagame.com/2023/09/11/three-inspiring-marketing-success-stories/ | 2023-09-11 | A |
| 34 | YouTube views→sales | ~0.4-0.5% | Headliner | https://www.gamedeveloper.com/business/headliner-indie-game-sale-marketing-stats-3-months-after-steam-release | 2017-12-28 | A |
| 35 | Reddit ads cost per wishlist | $1.10 avg ($0.80-2.50); CTR 1.5-2% | This Grand Life 2, $4,365 | https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study | 2024-05-31 | A |
| 36 | Mobile share of UTM ad traffic | 90% visits, 96% wishlists | same | same | 2024-05-31 | A |
| 37 | Cost per wishlist guidance | $1-2 healthy, stop above $3 | attributed opinion | https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics | 2026-08-12 | V |
| 38 | Refund rate (units) | median 9.5%, avg 10.8%; 1.0 8%; EA 12.4% | ~150 devs | https://newsletter.gamediscover.co/p/steam-refunds-how-many-should-you | 2025-02-04 | D |
| 39 | Bad-launch recovery | 28 of 2024 releases (0.156%) went from <150 reviews at day 30 to 500+ | all 2024 releases via VG Insights | https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/ | 2026-02-12 | D |
| 40 | Sales per review | 2018 38, 2019 36, 2020 31, 2021 20-55 (median 31) | VG Insights / GameDiscoverCo | https://howtomarketagame.com/benchmarks/ | 2020-21 | D |
| 41 | Sales per review | 20-50 | IMPRESS summary | https://impress.games/blog/steam-benchmarks-and-estimates-analysis | 2023-10-18 | V |
| 42 | Review visibility threshold | below 40% affects visibility | Valve | https://partner.steamgames.com/doc/store/reviews | fetched 2026-12-09 | O |
| 43 | Wishlist discount email threshold | ≥20%, >8 h, lowest package | Valve | https://partner.steamgames.com/doc/marketing/wishlist | fetched 2026-12-09 | O |
| 44 | UTM conversion window | 72 h; conversions final after 4 days | Valve | https://partner.steamgames.com/doc/marketing/utm_analytics | fetched 2026-12-09 | O |
| 45 | Launch-day conversion, festival-heavy game | 1.9% | Power Of Ten, ~12K WL | https://www.gamedeveloper.com/business/when-steam-wishlists-don-t-convert-a-case-study | 2021-07-26 | A |

---

## 8. Agent playbook: questions to ask the developer before analysing

1. Steam page live date, current outstanding wishlists, last 4 quiet weeks of daily adds.
2. Deletes ratio and any festival or giveaway weeks.
3. Traffic Breakdown for the last 28 days: impressions, visits, top 5 sources.
4. UTM report export (CSV) and the list of tagged links.
5. Annotation log, or reconstruct one from post history before analysing spikes.
6. Price, Early Access or 1.0, demo yes/no, planned launch date and whether it overlaps a sale or Next Fest.
7. Post-launch: refund rate and top reasons, review % and count, median playtime, region split.

Red flags an agent should call out:
- Large balance but low last-30-day velocity: forecast at the low scenario.
- Balance mostly from festivals: forecast low; push for creator coverage and a demo update before launch.
- Delete ratio above 20%: audience mismatch.
- All-source visit→wishlist under 3% on quiet weeks: fix capsule/trailer/description before buying traffic.
- High social views with no matching Steam visits: the content does not show the game clearly or lacks a call to action.
- Refunds above ~15% with median playtime under 2 h: expectation gap between marketing and the first hour.
