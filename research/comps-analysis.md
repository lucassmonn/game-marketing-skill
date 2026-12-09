# Comps analysis: finding comparable games and reverse-engineering their marketing

Research notes for the `game-marketing` skill. Compiled 2026-12-09.
Each claim carries a source URL and the source's publication date ("pub."). "Checked" means the page was fetched on 2026-12-09.

Source-quality legend used below:
- **[survey]**: developer-submitted data (GameDiscoverCo, Birkett). Best public evidence, small samples.
- **[vendor]**: a commercial tool grading itself, or a tool vendor's blog (Gamalytic, VG Insights, Steam Page Analyzer). Treat accuracy claims as an upper bound.
- **[practitioner]**: experienced marketer's method (howtomarketagame / Chris Zukowski, GameDiscoverCo / Simon Carless).
- **[official]**: Valve/Steamworks docs.

Research limits: the web-search budget ran out partway through. Some tool pages (SteamDB stats pages, SullyGnome, TwitchTracker) returned HTTP 403 to automated fetches; they are listed as tools to open in a browser, without claims about their current features beyond what is cited. Game Data Crunch, recommended in 2021–2022 articles, did not resolve (DNS failure on 2026-12-09); treat it as gone.

---

## 0. TL;DR for the agent

1. Build a long list of ~10–15 candidates, keep **3–5 real comps** plus a separate "influences/ceiling" list. Sources: Steam "More Like This" → See All, SteamDB/Steam tag pages filtered to recent releases, Gamalytic game list filters.
2. A valid comp: released in the last ~3 years, shares your **top 4–5 Steam tags** (not just the broad genre), launch price within ~$5, similar team size / art fidelity / publisher status, and **at least one underperformer**.
3. Estimate units as `reviews × multiplier`. For 2022+ releases use **~30x (working range 20–40x, plausible 20–60x)**, always print the multiplier and give a range. Cross-check with Gamalytic/VG Insights and any announced sales milestone.
4. Pre-launch interest: `followers × ~10–12 ≈ wishlists` (most games 7–20x; genre-dependent).
5. Reverse-engineer the timeline from SteamDB (follower chart, price history, app change history), Steam news/events, Wayback snapshots of the store page, YouTube/Twitch/social search around each follower spike.
6. Present a range anchored on the **weakest recent comp**, never the median of famous hits.

---

## 1. Finding comps

### 1.1 Discovery sources

| Source | How to use | Source |
|---|---|---|
| Steam "More Like This" | On the closest game's store page click "See All" for the expanded list. Start from one "target game" (the one that plays most like yours) and branch out. | Zukowski, howtomarketagame.com/2021/01/25/how-to-spy-on-your-competition/ (pub. 2021-01-25) |
| Steam tags (store search) | Filter the store search by several tags at once from the right-hand tag list. Rare tags identify similar games better than common ones. | Steamworks, partner.steamgames.com/doc/store/tags (checked 2026-12-09) [official] |
| SteamDB tag pages | Open your main genre tag, sort/filter to recent releases (last ~3 years). | howtomarketagame.com/2022/08/23/4-tips-to-help-you-price-your-indie-game/ (pub. 2022-08-23); steampageanalyzer.com/blog/steam-comparable-games (pub. 2026-09-14) |
| Steam Interactive Recommender | `store.steampowered.com/recommender`, mentioned as a way to narrow lists. | howtomarketagame.com/2022/08/23/... (pub. 2022-08-23) |
| Gamalytic game list | Filters: price min/max, main genre, sub-genre, tags, **exclude tags**, game features, release-date window, revenue, reviews, copies sold, review score, followers, wishlists, playtime, publisher class, publishing type; "Download complete table". | gamalytic.com/game-list (checked 2026-12-09) [vendor] |
| Related Games browsing | "Spend a day or two browsing Steam", walk each game's related list, sort into two tiers: "most like yours" and "shares some elements". | Wagner, gamedeveloper.com/business/marketing-for-indie-devs-market-research (pub. 2021-04-06) |
| Alt Shift market-study spreadsheet | Paste AppIDs to pull Steam data with rough unit/revenue estimates (make a copy first). | Carless, newsletter.gamediscover.co/p/sales-comps-for-your-game-how-not (pub. 2022-08-03) |
| Reddit / YouTube "games like X" / curator lists | Useful for finding what *players* consider adjacent (audience overlap), which tag matching misses. No quantitative source; use as candidate generator only. | (practice; no source found within budget) |

How Steam builds similarity, which matters when you pick tags to search on:
- Only the top 20 tags count for visibility and recommendations; some store filters read only the first 15. "The tags given the most weight govern your visibility more than those given less." Steamworks tags doc (checked 2026-12-09) [official].
- For recommendations "the order is less important than the overlap between multiple tags", and less common tags weigh more than "Action"-style tags. Same source.
- Implication: search with the 3–5 *rarest* tags you share with the target game, not with "Indie"/"Action". Weinbaum found tags with <30 games unreliable and >2,000 games too broad; "Indie" nearly useless. gamedeveloper.com/business/genre-viability-on-steam-and-other-trends---an-analysis-using-review-count (pub. 2019-11-15).

### 1.2 Selection criteria (filter the long list)

Combine the practitioner checklists:

| Criterion | Rule | Source |
|---|---|---|
| Recency | Released in the last ~3 years. Older titles only as a labelled "ceiling/legacy" reference. | steampageanalyzer.com/blog/steam-comparable-games (pub. 2026-09-14) [vendor]; howtomarketagame 2022-08-23 |
| Era floor | Never pre-2016 (pre-Steam Direct). Zukowski's 2021 cut-off; 2019+ preferred because Valve's 2019 algorithm change shifted visibility to top sellers. | howtomarketagame 2021-01-25; howtomarketagame.com/2022/04/18/what-genres-are-popular-on-steam-in-2022/ (pub. 2022-04-18) |
| Subgenre | Share your top 4–5 Steam tags, not only the umbrella genre. | steampageanalyzer 2026-09-14 |
| Price band | Launch price within ~$5 of your planned price. | steampageanalyzer 2026-09-14 |
| Scale / fidelity | Similar graphic fidelity (pixel art ≠ full 3D), similar team size and budget. | howtomarketagame 2021-01-25 |
| Publishing model | Solo indie ≠ studio with many hits; a comp backed by a big publisher "mostly measures that publisher". Record publisher yes/no. | howtomarketagame 2021-01-25; steampageanalyzer 2026-09-14 |
| Remakes | For retro-inspired games use the modern equivalent (e.g. Bloodstained rather than old Castlevania). | howtomarketagame 2021-01-25 |
| Honesty | Include failures and under-the-radar sellers, not only the hit everyone discusses. At least one underperformer. | howtomarketagame 2022-08-23; steampageanalyzer 2026-09-14 |
| Evergreen hits | Avoid as base comps; e.g. Dead Cells launched 2018 into a less crowded genre and had years of DLC/updates. At most one, labelled high-end. | Carless, GameDiscoverCo 2022-08-03 |
| Zero comps found | "A big red flag" (either the market doesn't exist or the search was too narrow). | Carroll, gamedeveloper.com/business/how-to-research-your-next-game-s-target-audience-for-free (pub. 2017-03-13) |

### 1.3 How many

- Long list ~10 candidates (pricing exercise) → final **3–5** in the comp table. howtomarketagame 2022-08-23; steampageanalyzer 2026-09-14.
- For a revenue/market range, 10–15 titles, then read median and 25th–75th percentile. steampageanalyzer.com/blog/boxleiter-method-explained (pub. 2026-03-03) [vendor].
- Minimum 3 (one "target game" + 2). howtomarketagame 2021-01-25.

---

## 2. Estimating comp performance

### 2.1 Reviews × multiplier (Boxleiter / "NB number")

Formula: `units ≈ total Steam reviews (positive + negative) × multiplier`.

The multiplier has fallen over time, mainly because Steam began prompting players to review after 2–3 hours of play (late Oct 2019):

| Data point | Value | Source |
|---|---|---|
| Birkett survey 2018 | avg 82, median 77 | via gamedeveloper.com/business/how-that-game-sold-on-steam-using-the-nb-number-2 (pub. 2020-08-03) [survey] |
| Carless NB survey, 237 games | avg 63, median 58; middle 80% ≈ 25–100 | same (pub. 2020-08-03) [survey] |
| By launch year in that survey | pre-2017 median 74; 2019 median 51; 2020 median 38 (range ~20–60) | same |
| Review prompt effect | Clone Drone: lifetime 30, 2020-only 14, 2017–19 67 | same |
| 2021 releases (common estimates) | 20–55x, median 30x | Carless, newsletter.gamediscover.co/p/steam-sales-estimates-why-game-popularity (pub. 2022-11-14) |
| ~200 games 2020–22, by units sold | <1k units: 20x; 1k–10k: 36x; 10k–50k: 49x; 50k–100k: 59x; >100k: 48x; 2022 median 29x | same [survey] |
| Gamalytic simple Boxleiter | median ~35 | gamalytic.com/blog/how-to-accurately-estimate-steam-sales (pub. 2023-05-13) [vendor] |
| Post-2020 general | 20–50 sales per review | impress.games/blog/steam-benchmarks-and-estimates-analysis (pub. 2023-10-18) |
| 2022–2026 working value | ~30x, range 20–40x ("projection from the trend, not a measured value") | steampageanalyzer.com/blog/steam-review-to-sales-multiplier (pub. 2026-06-16); .../boxleiter-method-explained (pub. 2026-03-03) [vendor] |

**Adjust the multiplier (direction, not magic numbers):**
- Small games (<1k units) have *low* multipliers (friends/devs review): use ~20x. GameDiscoverCo 2022-11-14.
- Early Access: 20–30% fewer reviews per sale → add ~25% to the multiplier. GameDiscoverCo 2022-11-14.
- Fresh launches: reviews lag sales by 5–7 days, so early multipliers run high (The Wandering Village: 100k week-1 units, 1,148 reviews = 87x). GameDiscoverCo 2022-11-14.
- Review score: >90% positive ≈ 30 sales/review; ~70% ≈ 60; <60% ≈ 30. Cheaper and heavily discounted/bundled games have more sales per review; free games almost 2× paid. Milenovic, gamedeveloper.com/marketing/what-makes-people-review-your-game-a-deep-dive-into-the-steam-s-sales-review-ratio (pub. 2023-07-28).
- Very popular/controversial AAA and tiny niche indies have the lowest multiples (Elden Ring ≈ 20). Same source; Carless estimated 1 in 20–25 Elden Ring players reviewed vs typical 1 in 50–60 (GameDiscoverCo 2022-11-14).
- Price-tier and genre tables exist (e.g. <$5: 35–55x … $40+: 15–25x; visual novel 15–25x, action 50–80x) but the publisher states **no measured sample behind the genre table**. Use only as a tie-breaker. steampageanalyzer 2026-06-16 [vendor].
- Unreliable below ~50 reviews, for F2P, very new, very old and AAA games; review manipulation breaks it. steampageanalyzer 2026-03-03.

**Accuracy reality check:**
- Gamalytic test on ~120 games (>1k copies): simple ~35x multiple put only **42.7% of games within ±30%** and 70.9% within ±50%; review-based estimation is "relatively inaccurate". gamalytic.com/blog/how-to-accurately-estimate-steam-sales (pub. 2023-05-13) [vendor].
- Milenovic concludes the ratio "varies widely… reviews are a poor basis for estimating sales". gamedeveloper 2023-07-28.
- Weinbaum's tag study: estimates may be 50%–300% of actual. gamedeveloper 2019-11-15.
- **Agent rule:** always output a range (e.g. 20x–40x), label "est. via review multiplier, Nx", and never a single number.

### 2.2 Units → money

- Optimistic gross = units × list price. Developers keep roughly **30–50%** of that after Steam cut, refunds, VAT, discounting. Carless, gamedeveloper NB number (pub. 2020-08-03).
- Weinbaum's net factor ≈ 0.38 × (owners × US price): VAT 0.93 × returns 0.92 × regional price 0.8 × avg discount 0.8 × platform 0.7. gamedeveloper 2019-11-15.
- Steam 30%, refunds 5–10%, regional + discounts 30–50% lower revenue; devs keep ~30–45% of gross. impress.games (pub. 2023-10-18).
- Bundles/keys at $1–3 still generate reviews → revenue overstated; regional sales (35–40% from cheaper regions) overstate by ~20–30%. steampageanalyzer 2026-03-03.
- Lifetime curve (rough): 13% of 5-year revenue at week 1, 33% at 3 months, 58% at 1 year, 75% at 2 years. Weinbaum, gamedeveloper 2019-11-15. Year-1 ≈ 2–5× week-1. impress.games 2023-10-18.

### 2.3 Followers → wishlists (unreleased comps)

| Data | Median | Typical range | Sample | Source |
|---|---|---|---|---|
| GameDiscoverCo survey | 9.6x | 5–14x | 113 games | newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and (pub. 2021-02-24) [survey] |
| GameDiscoverCo follow-up | 12x | 7–20x | 125+ games | newsletter.gamediscover.co/p/why-your-steam-follower-to-wishlist (pub. 2023-06-21) [survey] |
| Zukowski rule of thumb | — | 7–10x | — | howtomarketagame 2021-01-25 |

- By genre (2023): 4X 4–7.5x, turn-based strategy 9.0x, survival 9.5x, story-rich 13.2x, relaxing 15.7x, puzzle 15.9x. Strategy/survival players follow more because those games post frequent news. GameDiscoverCo 2023-06-21.
- Exposure (2021): no festival/feature 7.77x; Steam festival 10x; festival + pre-release feature 10.45x. GameDiscoverCo 2021-02-24.
- No newer public survey found as of 2026-07 (any "9.6x, 2024" figure is likely the 2021 number mis-dated). steampageanalyzer.com/blog/steam-followers-vs-wishlists [vendor].
- Breaks down after release (wishlists convert and disappear). Use reviews post-launch. Same sources.
- Viral spikes add low-intent wishlists; expect ±1.5x accuracy at best. steampageanalyzer followers-vs-wishlists.
- Where to read followers: SteamDB game page → charts → "Steam game hub followers" chart; SteamDB showed only ~18 months of follower history in 2021. howtomarketagame 2021-01-25. Gamalytic also offers min/max followers and wishlist filters (gamalytic.com/game-list, checked 2026-12-09).

### 2.4 Wishlists → launch sales and visibility thresholds (to sanity-check comps)

- Median week-1 sales ≈ 0.2× wishlists at launch (full release 0.22, EA 0.16), mid-2020 data. impress.games 2023-10-18 citing Carless.
- Popular Upcoming after Valve's change (June 2026 survey): wishlist counts at placement 30th pct 8,470 / median 13,270 / 70th pct 20,000. Tiers: Gold 10k–20k (~1 month placement), Silver 7k–10k, Bronze <6k (rare). howtomarketagame.com/2022/09/26/how-many-wishlists-should-i-have-when-i-launch-my-game/ (pub. 2022-09-26, updated 2026-06).
- Comp signal: a follower uptick in the ~2 weeks before launch suggests a Popular Upcoming placement; aim to match that comp's follower count before your own launch. howtomarketagame 2021-01-25.

### 2.5 Peak CCU → week-one units

- Valve publishes CCU (SteamDB pulls it "directly from the Steam API"; top 800 games every 5 min, others every 10 min). steamdb.info/faq/ (checked 2026-12-09) [official-ish].
- Medians (from GameDiscoverCo's top-50 Steam debuts of March 2025): all-time peak × 11.4 (no pre-orders 14.1, pre-ordered 7.8); day-1 peak × ~20 (no pre-orders 21.8). Week-one units only. Cohort spread 10x–224x; errors of 50%+ common. steampageanalyzer.com/blog/estimate-steam-sales-from-ccu (pub. 2026-08-21) [vendor summarizing GameDiscoverCo].
- Roguelikes/co-op/stream-heavy games convert above median; short narrative below; MMO/survival overshoot; F2P not convertible. Same.
- Peak usually lands 2.5–4 days after launch; an all-time peak during a later sale is invalid input. Same.

### 2.6 Third-party estimators

| Tool | Method | Accuracy claim | Price / access | Source |
|---|---|---|---|---|
| **SteamDB** | No sales estimate of its own. Exact CCU, price history, follower counts, full app/package change history ("We do not delete history entries"). Shows owner estimates from SteamSpy, PlayTracker, VG Insights, Gamalytic. | n/a | Free | steamdb.info/faq/ (checked 2026-12-09) |
| **Gamalytic** | Top-seller rank + CCU + regression Boxleiter (year, score, playtime) + calibration to disclosed sales | 77% of games within ±30%, 98% within ±50%, ~99% aggregate (self-graded, ~120 games, excludes <1k copies) | Free tier; Starter $25/mo; Pro $75/mo or $810/yr (archived Dec 2025) | gamalytic.com/about (checked 2026-12-09); steampageanalyzer.com/blog/gamalytic-vs-vg-insights (pub. 2026-08-15) [vendor] |
| **VG Insights** (owned by Sensor Tower) | Adjusted review multiples + profile sample + top sellers (2024 method) | 46/55 public figures within 15%, total units 3% high (self-graded, 2024) | Free game pages; business plan by demo | vginsights.com/about; steampageanalyzer 2026-08-15 & /steamdb-vs-steamspy-vs-vginsights (pub. 2026-09-21) |
| **SteamSpy** | Profile sampling broke after Steam's April 2018 privacy default; now inference model; wide owner bands (2–2.5× wide) | Own about page: unreliable for recent releases | Free; Patreon extras | steampageanalyzer 2026-09-21; /steam-sales-estimate-accuracy (pub. 2026-08-20) |
| **PlayTracker** | Owner estimates shown on SteamDB | not published | — | steamdb.info/faq/ |

Caveats to state every time:
- Gamalytic aggregate accuracy hides per-game error; smaller, F2P and bundled games are worse; scraper bugs can make "wildly off" estimates. gamalytic.com/about, blog 2023-05-13.
- A developer reported on Reddit that Gamalytic's player count was close but gross revenue was under 25% of actual (anecdote; via search result summary of r/gamedev, 2023-05-14). Use as a reminder that revenue ≠ units × price.
- Owners ≠ units sold (keys, Humble Choice redemptions inflate profile-scanned owners). GameDiscoverCo 2022-11-14.
- **Triangulate**: reviews×multiplier range, Gamalytic, VG Insights, CCU method, and any public milestone ("X copies sold" posts). Where they disagree by >2x, report the spread, not an average.

### 2.7 Price and discount history

From the comp's SteamDB page, Price tab/graph (howtomarketagame 2022-08-23):
- Did the price go up or down after launch? How often discounted, how deep?
- Lowest-ever price and **how many months after launch** it first hit it.
- Early Access → 1.0: did the price rise at 1.0?
- Bundle flags appear in SteamDB price history (howtomarketagame 2021-01-25).
- Pricing heuristic from comps rated "equal to mine": charge ~20% more if you believe indies underprice. howtomarketagame 2022-08-23.

---

## 3. Reverse-engineering a comp's marketing

### 3.1 Spike-attribution workflow (the core method)

From Zukowski, howtomarketagame.com/2021/01/25/how-to-spy-on-your-competition/ (pub. 2021-01-25):

1. Open the comp's SteamDB follower chart. Note the daily slope (1 follower/day ≈ 7–10 wishlists/day), the size of the initial spike (big = pre-existing audience; slow = built from zero), "bumpy" periods, and the pre-launch uptick.
2. For each spike, list the date and search ±3 days around it:
   - Steam community hub → **News** tab (announcements, update posts).
   - Developer/publisher social accounts (X advanced search with `from:handle since:YYYY-MM-DD until:YYYY-MM-DD`).
   - Google "[date] game event/showcase".
   - Steam festival/Next Fest dates.
   - YouTube search filtered to the date range (creator coverage).
   - SteamDB price history (a sale explains a spike in reviews/CCU).
3. Rank causes by follower lift. This tells you which channels/events were worth it for *this genre*, e.g. whether a paid festival fee is justified.
4. Zukowski's 2021 finding: Twitter rarely drove more than a few dozen wishlists; check that against your comps instead of assuming social virality.

### 3.2 Timeline milestones to collect

| Milestone | Where to find it | Notes / source |
|---|---|---|
| Steam page (Coming Soon) live | SteamDB app history (first store/state changes); Wayback first capture of `store.steampowered.com/app/<id>`; first Steam news post | SteamDB keeps history of all app/package changes (steamdb.info/faq/, checked 2026-12-09) |
| Announce trailer | YouTube upload date on dev/publisher channel and on IGN/GameTrailers-type channels; view counts | Compare views per channel, not just total |
| Demo release | SteamDB: a separate demo app appears linked to the game; Steam news post | — |
| Next Fest participation | Steam news ("join us in Next Fest"), follower spike in the Fest week, demo live during Fest dates | A game may join **only one** Next Fest; demo must be live at the start; store page public; game can't release before the edition ends; most-played demos get a public wrap-up page. partner.steamgames.com/doc/marketing/upcoming_events/nextfest (checked 2026-12-09) [official] |
| Other festivals / showcases | Steam news, publisher's announcements, follower spikes on known event dates; festival curator pages | Festival + feature lifted follower→wishlist ratio to ~10.45x vs 7.77x without (GameDiscoverCo 2021-02-24) |
| Popular Upcoming | Follower uptick ~2 weeks pre-launch | howtomarketagame 2021-01-25 |
| Launch / EA / 1.0 | SteamDB release date, price history, CCU chart | EA → 1.0 price change: howtomarketagame 2022-08-23 |
| Launch discount, first sale, lowest price | SteamDB price graph | §2.7 |
| Kickstarter | Kickstarter page (backers, funding, date); Kicktraq for daily pledge history | Kicktraq was mostly paused due to bot abuse but "still collecting data in the background" (kicktraq.com, checked 2026-12-09) |
| Publisher deal | Steam page publisher field changes (SteamDB history), announcement posts | Big-publisher comps measure the publisher (steampageanalyzer 2026-09-14) |
| Post-launch updates/DLC | SteamDB patch/depot history, Steam news | Evergreen hits grew via years of updates (GameDiscoverCo 2022-08-03) |

### 3.3 Store page evolution (Wayback Machine)

- Use the CDX API to list captures, one per month:
  `http://web.archive.org/cdx/search/cdx?url=store.steampowered.com/app/<APPID>*&from=2023&to=2026&collapse=timestamp:6&filter=statuscode:200`
  Parameters (`url`, `from`/`to` as yyyyMMddhhmmss prefixes, `filter=field:regex` with `!` to invert, `collapse=field:N`) per github.com/internetarchive/wayback/tree/master/wayback-cdx-server (checked 2026-12-09).
- Open snapshots before/after each follower slope change and note: capsule art, short description, first trailer, tags order, price, "Coming soon" date text. A capsule change followed by a steeper slope is a lead, not proof (other events may coincide).
- Steam store pages are often age-gated or region-redirected, so captures can be thin; SteamDB's history of asset/metadata changes fills the gaps (steamdb.info/faq/).

### 3.4 Creator / streamer coverage

- Note which streamers played comps and whether they are **variety or genre-specific**; target their audiences, not only the individuals. Wagner, gamedeveloper 2021-04-06.
- YouTube: search the game name, filter by upload date around launch/demo/Fest; sort by view count; record channel subscriber count vs video views (over-performance = the game itself drew viewers).
- Twitch: SullyGnome and TwitchTracker show per-game watch time, peak viewers and streamer lists (both returned 403 to automated fetch on 2026-12-09; open manually). Record peak viewers on launch week and top 5 channels by hours watched.
- CCU-to-sales conversion is higher for "games streamers play for weeks" (roguelikes, co-op). steampageanalyzer 2026-08-21.

### 3.5 Social accounts

- Record follower counts on X, TikTok, Bluesky, Reddit (subreddit size), Discord member count, YouTube subscribers, at the time of research (date it).
- Find top posts: sort by engagement (Social Bearing did this for Twitter in 2021, howtomarketagame 2021-01-25; socialbearing.com now 301-redirects to a personal site, checked 2026-12-09, so assume it no longer works). Use platform-native sorting or manual review instead.
- For each viral post, check whether SteamDB followers moved in the next 1–3 days. If not, the post built reach, not demand.
- Reddit: search the game across subreddits for dev posts (r/indiegaming, genre subs); note upvotes and date, match to follower chart.

### 3.6 Reviews as audience research

- Read comp reviews for recurring complaints and for how often players say "not worth the price". howtomarketagame 2022-08-23.
- Collect the words players use (positive reviews) for store copy and the hook; collect what disappointed them for your differentiation slide.
- Gather sales, critic/user reviews, social accounts, tags, mechanics, devlogs, postmortems per comp; review monthly. Wagner, gamedeveloper 2021-04-06.

### 3.7 Postmortems and disclosed numbers

- Search "<game> postmortem", "<game> sales", "<game> wishlists" on gamedeveloper.com, GameDiscoverCo, howtomarketagame, Reddit r/gamedev. Disclosed numbers calibrate your multiplier for that genre (steampageanalyzer 2026-09-14: "check estimates against any sales milestones the developer has announced").

---

## 4. Turning findings into strategy

### 4.1 Comp sheet template

One row per comp. Copy into a spreadsheet; dates are ISO; every estimated number carries its method.

| # | Column | How to fill |
|---|---|---|
| 1 | Game / AppID / Steam URL | — |
| 2 | Role | `core comp` / `underperformer` / `ceiling (labelled)` / `influence (not a comp)` |
| 3 | Developer, team size, publisher (Y/N + name) | Credits, LinkedIn-free sources (store page, press kit) |
| 4 | Top 5 Steam tags (in store order) | Store page |
| 5 | Shared tags with us (count) | — |
| 6 | Art fidelity / perspective | pixel 2D, low-poly 3D, etc. |
| 7 | Hook in one line | Their own short description, condensed |
| 8 | Quality vs ours | `better` / `equal` / `worse` (howtomarketagame 2022-08-23) |
| 9 | Coming Soon date | SteamDB history / Wayback |
| 10 | Announce date + trailer views (channel, views, date read) | YouTube |
| 11 | Demo date / Next Fest edition | Steam news, SteamDB |
| 12 | Other festivals & showcases | Steam news, follower spikes |
| 13 | Kickstarter (Y/N, backers, amount) | Kickstarter |
| 14 | Months Coming Soon → launch | computed |
| 15 | Followers at launch (or today if unreleased) | SteamDB |
| 16 | Est. wishlists at launch | followers × 10–12 (genre-adjusted), state multiplier |
| 17 | Release date (EA / 1.0) | Store / SteamDB |
| 18 | Launch price; current price; price at 1.0 | SteamDB price |
| 19 | Launch discount; first discount date; lowest price + months to reach it | SteamDB price |
| 20 | Reviews total / % positive (date read) | Store |
| 21 | Est. units low–high | reviews × 20–40x (or adjusted), state multiplier |
| 22 | Gamalytic / VG Insights units & gross (date read) | vendor pages |
| 23 | Peak CCU (date) + implied week-1 units | SteamDB; × ~11–14 (all-time) |
| 24 | Est. net revenue range | gross × 0.3–0.5 |
| 25 | Biggest follower spikes (date → cause) | §3.1 |
| 26 | Top creators (name, platform, views/peak viewers) | YouTube, Twitch trackers |
| 27 | Socials (platform: followers, date read; best post + reach) | platforms |
| 28 | Press: notable outlets + date | Google News / Metacritic / OpenCritic |
| 29 | Capsule/page changes (date → what changed) | Wayback |
| 30 | Player praise (top 3 themes) / complaints (top 3) | reviews |
| 31 | Why it over/under-performed (one line) | synthesis |
| 32 | Lesson for us / what we do differently | synthesis |
| 33 | Confidence (H/M/L) + sources | — |

Summary block under the table:
- Units: min / 25th pct / median / 75th pct / max across core comps.
- Base case = weakest recent core comp; upside = median; ceiling row shown separately.
- Typical timeline: median months of Coming Soon, % of comps with demo, % in Next Fest, median followers at launch.
- Channel that most often preceded the biggest spike.

### 4.2 Patterns to look for

- **Where did the first 50% of followers come from?** One big event spike (showcase, viral trailer, Next Fest) vs steady slope (sustained posting, creator drip). Big initial spike = pre-existing audience. howtomarketagame 2021-01-25.
- **Demo and Next Fest:** do the successful comps in the genre all have demos? Was the Fest week their biggest spike?
- **Page duration:** how long did comps sit in Coming Soon, and did follower rate grow or decay?
- **Pre-launch Popular Upcoming uptick** present or missing.
- **Price behaviour:** launch price vs genre, depth/frequency of discounts, price increase at 1.0.
- **Creator dependency:** did sales/CCU track a few big creator videos? Roguelike/co-op comps convert creator play better (steampageanalyzer 2026-08-21).
- **Genre follow behaviour:** strategy/4X/survival audiences follow more (lower follower→wishlist ratio), puzzle/relaxing follow less. GameDiscoverCo 2023-06-21. Don't compare raw follower counts across these genres.
- **Hook vs genre:** Zukowski argues genre and art style set most of the revenue potential; release-day tactics matter much less. howtomarketagame 2022-04-18.

### 4.3 Using comps in publisher pitches

- One table, 3–5 comps: release date, price, review count, estimated units (labelled with method), one line on why each over/under-performed; give a **range** anchored on the weakest recent comp; add what you'll do differently from the underperformer; move hits/inspirations to a separate "influences" slide. steampageanalyzer.com/blog/steam-comparable-games (pub. 2026-09-14) [vendor].
- Credibility benchmark: "three comps that are all 1 million+ units sold" reads as naive; two comps plus one around 50,000 units reads as credible. Carless, GameDiscoverCo 2022-08-03.
- Publishers expect ~20% of their slate to break out and fund the rest; your pitch should show a realistic base case, not a breakout. Same.
- Don't use Epic Games Store review counts to predict sales (they track playtime/unique players). Same.
- Self-funded devs: build a conservative case and a fallback (e.g. contract work); wishlist math may show recoup needs unrealistic wishlists. Same.
- Pre-launch comps: show their followers at the equivalent point before launch and your current followers, so the publisher sees trajectory.

### 4.4 Mistakes

| Mistake | Why it's wrong | Source |
|---|---|---|
| Using the median of famous older hits as your expectation | "Exactly what not to do"; survivorship bias | GameDiscoverCo 2022-08-03 |
| Only hits in the list | "If every comp is a big hit, you have inspiration, not comps" | via steampageanalyzer 2026-09-14; GameDiscoverCo 2022-08-03 |
| Copying a breakout (Superhot in VR, Celeste in platformers) | Outliers in genres with poor medians; building a platformer hoping the genre turns is "filling an inside straight" | howtomarketagame 2022-04-18 |
| Comparing to evergreen titles | Launched into less competition, years of DLC/updates | GameDiscoverCo 2022-08-03 |
| One multiplier for all comps, no range | Multiplier varies by year, size, score, price, EA; simple method within ±30% only ~43% of the time | gamalytic blog 2023-05-13; GameDiscoverCo 2022-11-14 |
| Mixing owners, units, gross and net | Owners include keys/bundles; net ≈ 30–50% of gross | GameDiscoverCo 2022-11-14; gamedeveloper 2020-08-03 |
| Comparing follower counts across genres | Ratio ranges 4x (4X) to 16x (puzzle) | GameDiscoverCo 2023-06-21 |
| Ignoring publisher weight | A big-publisher comp measures the publisher | steampageanalyzer 2026-09-14 |
| Treating vendor accuracy claims as fact | All published accuracy figures are self-graded | steampageanalyzer 2026-08-20 |
| Correlation as causation in spike attribution | Several events often coincide; check ±3 days and mark confidence | howtomarketagame 2021-01-25 (method) |
| Pre-2016 comps | Different Steam (pre-Direct, pre-2019 algorithm) | howtomarketagame 2021-01-25, 2022-04-18 |

---

## 5. Market sizing and saturation checks

### 5.1 Baseline numbers (2025)

| Metric | Value | Source |
|---|---|---|
| Steam releases 2025 | 20,282 (VG Insights count; other trackers 19,000–21,400); ~11% over 2024 | howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/ (pub. 2026-01-27); steampageanalyzer.com/blog/median-steam-game-2026 (updated 2026-11-02) |
| Games reaching 1,000 reviews | 608 (2.99%); 2022 2.74%, 2023 2.56%, 2024 2.44% | howtomarketagame 2026-01-27 |
| 2025 releases with <10 reviews at year end | 48.7% (43.56% in 2024); ~2,200 with zero | SteamDB via steampageanalyzer (updated 2026-11-02) |
| 2025 releases with 500+ reviews | ~6.2% (7.2% in 2024) | same |
| Median lifetime gross | Estimates disagree ~3x+ ($249–$3,482 depending on method and F2P inclusion) | same; treat any single "median game" figure as approximate |
| Games grossing $1M+ | ~300 of ~20,000 (~1.5%) | Alinea Analytics via steampageanalyzer (updated 2026-11-02) |
| Median launch price | $4.99 (2025, all priced games); top-50 sellers median $15.64 (Oct 2025) | same |
| Weekly competition | ~200 Steam releases in any given week (2021) | Wagner, gamedeveloper 2021-04-06 |

Note: <10-review games are mostly not real competition for a career indie; filter them out before judging saturation. Weinbaum, gamedeveloper 2019-11-15; Zukowski applied the same filter (howtomarketagame 2022-04-18).

### 5.2 Hit rate per genre (Zukowski method)

Method: count genre games reaching 1,000 reviews in a year ÷ releases tagged with that genre (denominator from tag combos, so approximate; mis-tagging is common; famous IP and Chinese-only games removed). howtomarketagame 2026-01-27.

2025 selection (hits / releases / %): Open World Survival Craft 15/72/20.8%; Farming 5/60/8.3%; Roguelike Deckbuilder 11/212/5.1%; Simulation 43/1,048/4.1%; Management 19/549/3.4%; Horror 39/1,208/3.2% (up from 1.81%); RPG 28/1,158/2.4%; Racing 14/654/2.1%; Metroidvania 3/269/1.1%; Souls-like 3/340/0.8%; City Builder 2/397/0.5% (down from 2.7%); Puzzle 14/4,022/0.34%; 2D Platformer 3/1,658/0.18%. Narrative was #1 by count of hits (51), rising every year, partly due to translated Chinese FMV titles. Same source. (Small denominators like Farming and OWSC are volatile; the published 3D Platformer % looks like a typo: 8/1,390 ≈ 0.58%.)

Older but consistent pattern: indies overproduce platformers, puzzle, FPS, VR, shmups, tower defense; Steam buyers favour deep strategy/sim (4X, builders, survival craft, roguelike deckbuilders); "winner-take-all" genres (battle royale, VR, FPS, 3D platformer) have extreme tops and very low medians. howtomarketagame 2022-04-18. Weinbaum (2019) ranked tags by share of games over $200k: platformer 7% of 1,166 games vs FPS 21%, crafting high; niche micro-genres (wrestling, submarine) do well due to low competition. via newsletter.gamediscover.co/p/analyzing-the-top-steam-tags (pub. 2020-01-07).

### 5.3 How the agent should run a saturation check

1. Pick the 2–3 rarest tags that define the hook. Count releases per year for that tag combination (SteamDB tag page or Gamalytic filter with release-date window), last 3 years.
2. From the same set, drop games with <10 reviews; compute share reaching 100 / 1,000 reviews and the median and 75th-percentile review count. Prefer "% over threshold" to median alone; the median hides boom-or-bust genres (Weinbaum, gamedeveloper 2019-11-15).
3. Convert thresholds to units with the §2.1 multiplier range.
4. Compare with the genre table in §5.2 and with your budget: what percentile must you hit to recoup?

**Red-ocean signals**
- Release count per year for the tag combo rising fast while the 1,000-review hit rate falls (e.g. City Builder 2.7% → 0.5% in a year; howtomarketagame 2026-01-27).
- Thousands of releases with a hit rate under ~0.5% (Puzzle, 2D Platformer).
- Top 3–5 games take nearly all reviews; median after the <10-review filter still tiny ("winner take all").
- All recent hits backed by large publishers or IP.
- Comps' follower slopes flat outside paid events.

**Blue-ish signals**
- Modest release count with a high hit rate (OWSC, Farming, Roguelike Deckbuilder at 5%+), "voracious" audiences that buy several games in the genre (deckbuilders, VNs, couch co-op, 4X; howtomarketagame 2022-04-18).
- Niche micro-genres with few competitors (GameDiscoverCo 2020-01-07).
- Zero comps at all is a warning, not a blue ocean (gamedeveloper 2017-03-13).

---

## 6. Source list (all checked 2026-12-09)

- howtomarketagame.com/2021/01/25/how-to-spy-on-your-competition/ (2021-01-25)
- howtomarketagame.com/2022/04/18/what-genres-are-popular-on-steam-in-2022/ (2022-04-18)
- howtomarketagame.com/2022/08/23/4-tips-to-help-you-price-your-indie-game/ (2022-08-23)
- howtomarketagame.com/2022/09/26/how-many-wishlists-should-i-have-when-i-launch-my-game/ (2022-09-26, upd. 2026-06)
- howtomarketagame.com/2026/01/27/what-the-hell-happened-in-2025/ (2026-01-27)
- newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and (2021-02-24)
- newsletter.gamediscover.co/p/why-your-steam-follower-to-wishlist (2023-06-21)
- newsletter.gamediscover.co/p/sales-comps-for-your-game-how-not (2022-08-03)
- newsletter.gamediscover.co/p/steam-sales-estimates-why-game-popularity (2022-11-14)
- newsletter.gamediscover.co/p/analyzing-the-top-steam-tags (2020-01-07)
- gamedeveloper.com/business/how-that-game-sold-on-steam-using-the-nb-number-2 (2020-08-03)
- gamedeveloper.com/marketing/what-makes-people-review-your-game-a-deep-dive-into-the-steam-s-sales-review-ratio (2023-07-28)
- gamedeveloper.com/business/genre-viability-on-steam-and-other-trends---an-analysis-using-review-count (2019-11-15)
- gamedeveloper.com/business/marketing-for-indie-devs-market-research (2021-04-06)
- gamedeveloper.com/business/how-to-research-your-next-game-s-target-audience-for-free (2017-03-13)
- gamalytic.com/blog/how-to-accurately-estimate-steam-sales (2023-05-13); gamalytic.com/about; gamalytic.com/game-list
- impress.games/blog/steam-benchmarks-and-estimates-analysis (2023-10-18)
- steampageanalyzer.com/blog/: steam-comparable-games (2026-09-14), steam-review-to-sales-multiplier (2026-06-16), boxleiter-method-explained (2026-03-03), estimate-steam-sales-from-ccu (2026-08-21), steam-followers-vs-wishlists, gamalytic-vs-vg-insights (2026-08-15), steamdb-vs-steamspy-vs-vginsights (2026-09-21), steam-sales-estimate-accuracy (2026-08-20), median-steam-game-2026 (upd. 2026-11-02) [vendor blog: useful aggregator, verify primary sources]
- steamdb.info/faq/
- partner.steamgames.com/doc/store/tags; partner.steamgames.com/doc/marketing/upcoming_events/nextfest
- github.com/internetarchive/wayback/tree/master/wayback-cdx-server
- kicktraq.com
