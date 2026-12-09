# Metrics: Steam reports, social analytics, attribution, experiments, forecasts

Purpose: measure whether marketing work turns into Steam visits, wishlists and sales, and read the numbers without
fooling yourself. Last reviewed: 2026-12

Link targets are at the bottom. Valve docs have no publish dates; "Valve, 2026" means fetched on 2026-12-09.
Templates: `templates/weekly-tracker.csv` (+ `.md`), `templates/event-log.csv`, `templates/utm-convention.md`.

Contents: 1 Rules before quoting a number · 2 Steam reports · 3 Social "views" · 4 Signal vs vanity · 5 Funnel
benchmarks · 6 Attribution · 7 Experiments without A/B · 8 Sales forecast · 9 Post-launch · 10 Red flags

## 1. Rules before quoting a number

1. Steam figures are medians of wide distributions; GameDiscoverCo says conversion rates "vary by an order of
   magnitude between projects" ([GameDevReports][gdr-conv], 2025). Quote a range and a percentile.
2. Valve says no formula predicts sales from wishlists ([Valve wishlist][v-wl], 2026).
3. Compare a game with its own past weeks first, benchmarks second.
4. "Views" differ by platform and changed meaning in 2024-2025 (section 3). Never compare raw views across platforms.
5. Steam UTM data is a floor, not a count (section 2.4).
6. Festival and giveaway wishlists convert worse than slow organic ones.
7. Small impression counts inflate CTR ([HTMAG CTR][htmag-ctr], 2022).
8. Log every action with a date. Without the log, spike attribution is guesswork.
9. Tag weeks with sales, Next Fest and other festivals; they distort week-over-week comparisons.

## 2. Steam reports

### 2.1 Wishlist report

Steamworks > Sales & Activation Reports > the app > Wishlists. It tracks additions, purchases and deletions, refreshed
daily through the previous day, Pacific time ([Valve wishlist reporting][v-wlr], 2026).

| Field | Meaning | Watch out |
|---|---|---|
| Adds | New wishlist additions in the period | Includes re-adds |
| Deletes | Removals | Spike during seasonal sales as shoppers prune |
| Purchases & activations | Wishlisters who bought or activated a key | Key giveaways inflate it |
| Gifts | Wishlisters who received it as a gift | Usually small |
| Outstanding (balance) | Lifetime adds − deletes − purchases/activations − gifts | The number people quote |
| Conversion rate (lifetime) | Purchases & activations / total adds | Not the same as week-1 sales / balance (section 5) |

Field names as shown in a developer's published report ([Game Developer: Headliner][gd-headliner], 2017). Breakdowns
([Valve wishlist reporting][v-wlr], 2026): by country in the Regional report; by platform, counting only users who set
a platform preference (always a subset); and after release a cohort CSV where `MonthCohort` is the month a user added
the game and `DateLocal` the purchase date. Monthly cohorts are the finest resolution.

Notifications that drive conversion ([Valve wishlist][v-wl], 2026): launch and leaving EA; discounts of 20%+ on the
lowest-priced package lasting over 8 hours; one manual demo notice within 2 weeks of release. Max one email per app per
user per 2 weeks. Users without a verified email or who opted out get nothing.

### 2.2 Adds, deletes, velocity

- Normal deletes are 7-13% of adds: average 9.8%, median 7.75% across 58 developers ([HTMAG deletes][htmag-del], 2022);
  median 7% across 22 games ([Trapster][trapster-conv], 2025-26) (vendor data). Above 20% sustained, check where the
  adds came from and whether the page promises something the game does not show.
- Resting-week velocity (no promotion), 100+ games: median 23/week; 0-40/week for games that grossed under $10k,
  15-120 for $10k-249k, 100-700 for $250k-999k, 300-3,000 for $1M+ ([HTMAG CTR][htmag-ctr], 2022). Tiers overlap.
- Predictive power across 160 games (log-log R² against first-month sales): launch balance 0.73, adds in the last 30
  days 0.72, last 7 days 0.68, balance plus 30-day adds 0.75 ([HTMAG inflation][htmag-infl], 2026). Track both.
- The old Popular Upcoming threshold (~5-7k) is gone; after June 2026 Zukowski estimates ~100k ([HTMAG
  calendar][htmag-cal], 2026) (volatile). Small games should plan around wishlist emails, the Calendar, the Discovery
  Queue and Popular New Releases.

### 2.3 Traffic breakdown

Steamworks > Marketing & Visibility > Store & Steam Platform Traffic Breakdown ([Valve traffic][v-traffic], 2026):

- **Impression**: the game's brand shown on screen (capsule, recommendation, friend notification). Not proof of a look.
- **Visit**: unique page loads of the store page.
- **CTR**: share of impressions that become visits; not measurable for non-linking impressions.
- Excludes users who opted out of applicable cookies since 2021.

Source groups appear as home page (featured, Discovery Queue, Calendar, new releases), search, tag and category hubs,
sale and event pages, other app pages, wishlist page and emails, community, external websites (by domain), direct
navigation and the mobile app. Valve's doc describes placements rather than a fixed label list, so check the names in
your own report.

How to read it:
- Steam's own impressions are the engine. External visits that become wishlists or purchases feed Steam's signals, so
  an external spike often brings Steam-internal impressions a few days later.
- Compare a placement's CTR with itself over time, never across placements.
- A better capsule raises CTR within the same placements; a better page raises visit→wishlist.
- Zukowski's survey found capsule CTR only "very slight[ly]" and noisily linked to wishlists or revenue ([HTMAG
  CTR][htmag-ctr], 2022). Impressions and visits matter more. Valve publishes no CTR benchmark.

### 2.4 UTM analytics and its limits

From [Valve UTM][v-utm] (2026):

- Links must point to `store.steampowered.com/app/<APPID>` or `/sale/<NAME>` and carry `utm_source` or
  `utm_campaign`. Developer homepages and bundles are not tracked. Test with "Test a UTM Link". Since 2025-04-22,
  UTM on links to sale pages passes through to the games on them. For store widgets, put UTM in the iframe URL.
- Counts total visits, trusted visits (bots removed) and **tracked visits** (logged into Steam in that browser).
- Conversions (wishlists, purchases, activations) count only for tracked visits and only **within 72 hours**.
  Visits update hourly; conversions finalize after 4 days. Demo downloads, playtests and in-game purchases are not
  counted.
- Low-volume combinations are hidden below an unstated threshold. CSV export is available.
- Attribution breaks when the user changes browser, device or app. Social in-app browsers are rarely logged into
  Steam, so TikTok, Instagram and X traffic is badly undercounted. The UTM report and Traffic Breakdown disagree on
  visits. Valve has no affiliate program and warns against paying anyone from UTM data.

Consequences: compare campaigns with each other, not as absolute ROI. Read total daily adds around a post (section
6) next to the UTM figure. Expect mobile to dominate social clicks: This Grand Life 2's Reddit ads got 90% of tracked
visits and 96% of tracked wishlists from mobile, for a PC-only game ([GWO ads][gwo-ads], 2024) (anecdote). People who
see a clip and then search Steam show up as search traffic, not external. Naming rules:
`templates/utm-convention.md`.

### 2.5 Other reports

- After Next Fest, Steamworks shows demo players and the share who went on to wishlist ([HTMAG demos][htmag-nodemo],
  2026).
- Refunds: Sales & Activations > package > Refund Data, with reasons and written notes ([Valve refunds][v-refunds],
  2026).
- Key redemptions (Steamworks key reports) confirm whether a creator actually played.

## 3. What a "view" means

| Platform | Definition | Source |
|---|---|---|
| YouTube Shorts | Since 2025-03-31 a view counts each time a Short starts or replays, no minimum watch time. The old metric is "engaged views" (Advanced Mode); use it to compare with older Shorts | [TechCrunch][tc-shorts], 2025 |
| YouTube long-form | Counted when playback starts; exact rule unpublished; spam filtered | [YouTube help][yt-metrics], 2026 |
| TikTok | Organic analytics count a start or loop, replays included. Rewards-program "qualified views" are unique For You views of 5+ seconds | [Sprout Social][sprout], 2026; [TikTok ads][tt-ads], 2026 |
| Instagram | Since an August 2024 announcement "Views" is the main metric for Reels, Stories, photos and carousels; repeats count. Reach = unique accounts | [Tubefilter][tubefilter], 2024 |
| Facebook / Threads | Views count each time a post appears on screen, repeats included | [Search Engine Land][sel-meta], date not recorded |
| X | Impressions = times a post was seen; detailed analytics have at times been paid-only (unverified, check in product) | [X help][x-help], 2026 |
| Reddit | Your own posts show views, upvote ratio, comments, shares (unverified, check in product) | in product |
| Bluesky | Public interaction counts only; no native reach analytics (unverified). Rely on UTM clicks | n/a |

A TikTok or Shorts view is close to an impression, not a watch, and a 2026 Shorts view is not a 2024 Shorts view.
Compare reach-normalized metrics (shares per reach, completion, average watch %) and Steam outcomes. (volatile)

## 4. Signal vs vanity

Optimize these: Steam visits from the channel; wishlist adds per day around a post; visit→wishlist; tracked
wishlists per 1,000 UTM clicks; cost per wishlist on paid work; later, sales and conversion by cohort.

Read these to improve content: watch time and completion (Mortal Rite's developer named average watch time and "Watch
Full Video %" as the markers of what worked; [Game Developer: Mortal Rite][gd-mortal], 2022); shares, especially DM
sends, which Instagram's head recommends tracking as "sends per reach" ([Tubefilter][tubefilter], 2024); YouTube
impressions CTR, where the middle half of channels sit between 2% and 10% ([YouTube CTR][yt-ctr], 2026), together
with average view duration. On every retention graph, a drop in seconds 1-3 is a hook problem, a mid-video cliff
marks a cut, and a bump means rewatching.

Log but do not chase: follower counts, likes, raw views, X impressions, Discord member totals, Steam followers (useful
only for estimating competitors), and total wishlists without velocity and deletes.

## 5. Funnel benchmarks

Types: D dataset, A anecdote, V vendor, O official. Prefer the developer's own history to any row here.

| Step | Value | Context | Source | Type |
|---|---|---|---|---|
| Steam impression → visit (CTR) | <2% poor, 2-4% average, 4-7% good, 7%+ excellent | No dataset shown | [SPA metrics][spa-metrics], 2026 | V |
| CTR vs success | Very weak correlation | 100+ games | [HTMAG CTR][htmag-ctr], 2022 | D |
| Visit → wishlist, quiet week, all sources | 4.7% and 2.7% | 2 games | [HTMAG page][htmag-page], 2020 | A |
| Visit → wishlist, Coming Soon | median 8-12% | Mixed definitions | [SPA conversion][spa-conv], 2026 | V |
| Demo player → wishlist | p30 15.9%, median 19.3%, p70 23.2% | June 2026 Next Fest | [HTMAG demos][htmag-nodemo], 2026 | D |
| Short-form views → wishlist | ~2,000 views per wishlist | Mortal Rite, 253 TikToks, 126M views | [Game Developer: Mortal Rite][gd-mortal], 2022 | A |
| Short-form views → wishlist | ~140 views per wishlist (1M views, ~7,500 in 3 days, with a demo launch) | The Matriarch | [Game Developer: Matriarch][gd-matriarch], 2022 | A |
| Reel views → wishlist | 150-330 views per wishlist | Infinitum | [HTMAG stories][htmag-stories], 2023 | A |
| YouTube views → sales | ~0.4-0.5% | Headliner, creator video | [Game Developer: Headliner][gd-headliner], 2017 | A |
| Paid Reddit ads | $1.10 per wishlist (groups $0.80-2.50), CTR 1.5-2% on relevant subs | This Grand Life 2, $4,365 | [GWO ads][gwo-ads], 2024 | A |
| Cost per wishlist guidance | $1-2 healthy, stop above $3 | Attributed opinion | [SPA metrics][spa-metrics], 2026 | V |
| Deletes / adds | avg 9.8%, median 7.75% | 58 devs | [HTMAG deletes][htmag-del], 2022 | D |
| Wishlists / follower (pre-launch) | median 12x, range 7-20x | 125+ devs | [GWO followers][gwo-fol], 2023 | D |
| Launch balance → week-1 units | median 10.5%; p10 1.9%, p25 4.8%, p75 26%, p90 59.9% | ~420 launches, Aug-Oct 2024 | [GameDiscoverCo][gdco-wl24], 2024 | D |
| Launch balance → week-1 units | 0.15; 0.10 if price >$10 | >25k wishlists, 2024-25 | [GameDevReports][gdr-conv], 2025 | D |
| Launch balance → week-1 / month-1 | 0.22 / 0.27 | ~700 games with ≥500 month-1 copies (survivorship) | [Gamalytic][gamalytic], 2024 | D |
| Units per wishlist trend | roughly halved, 2020-22 to 2023-25 | 160 games | [HTMAG inflation][htmag-infl], 2026 | D |
| Sales per review | median ~31 (range 20-55) | 2020-21 | [HTMAG benchmarks][htmag-bench], 2021 | D |
| Refund rate | median 9.5%; 1.0 8%, EA 12.4% | ~150 devs | [GameDiscoverCo refunds][gdco-refunds], 2025 | D |

Rules of thumb from the anecdotes: short video on a matching audience yields roughly one wishlist per 150-2,000 views,
the low end only when the game reads instantly and the Steam name or link is visible. The Cabin Factory gained 20,000
wishlists in 10 days from creator posts whose original post lacked a Steam link, which likely cost conversions
([GameDiscoverCo][gdco-wl24], 2024). Paid wishlists lose value with wishlist inflation: a $2 wishlist in 2026 buys
roughly half the month-1 sales it did in 2021 ([HTMAG inflation][htmag-infl], 2026).

## 6. Attribution

Keep an event log (`templates/event-log.csv`): every post, email, key, page change, demo patch and paid campaign with
UTC date and time, plus outside events you did not cause (Steam sales, Next Fest, a competitor's launch, The Game
Awards, someone else's viral repost).

To attribute a spike:
1. **Baseline**: median daily adds over the previous 14-28 days, excluding logged spikes and festival weeks.
2. **Excess**: for D0..D+6, adds minus baseline; the sum is the spike. Social spikes usually fade in 2-4 days;
   Steam features last as long as the placement.
3. **Match**: find log entries in the 0-48 hours before the start, then check which Traffic Breakdown source moved
   (external domain, search or home page).
4. **Split**: UTM tracked wishlists are the direct floor. Search visits rising at the same time are people who saw
   the content and searched; count them as influenced. Home and Discovery Queue gains 2-5 days later are Steam
   amplifying; attribute them partially.
5. **Overlap**: if two actions overlap, record "joint" rather than splitting by guesswork, and space future actions
   at least 3 days apart when you want a clean read.
6. Write excess, UTM wishlists and cost per wishlist back into the log row.

Press and creators: one UTM link per creator or outlet in the key email; log the publish time; read D-3..D+7 adds;
check the referring domain in Traffic Breakdown; check key redemption. For streams, a chat command that posts a short
tracked link gives a direct click count; one Twitch stream with ~1,200 peak viewers gave 117 clicks and a ~60% sales
lift for two days during a sale ([GameDiscoverCo streamer][gdco-stream], 2020) (anecdote).

Cohorts: tag each pre-launch week with its main source (festival, creator, paid, organic, social). After launch,
download the MonthCohort CSV and compute conversion per month; that shows which channels brought buyers. In one game's
data monthly cohorts averaged 8.02% conversion with no age decay, the Next Fest month 5.51%, and the friends-and-family
month 15.38% ([HTMAG cohorts][htmag-old], 2025) (anecdote).

## 7. Experiments without A/B

Steam offers no A/B testing for capsules, trailers or descriptions. Use one of these:

1. **Before/after**: change one element and hold it 14 days; compare per-placement CTR and visit→wishlist with the 14
   days before. Avoid windows with sales, festivals or big posts.
2. **A-B-A**: A for 7 days, B for 7, A again. If the metric follows both switches, the effect is real.
3. **Paid pre-test**: same budget on two capsule or trailer variants in Reddit or Meta ads with UTM links; compare CTR
   and tracked wishlists per click. Paid audiences differ from Steam browsers, so use it to rank variants only.
4. **Social pre-test**: post two hooks of the same clip on different days; compare completion and early hold. Put the
   winning opening at the top of the Steam trailer.
5. **Per-language test**: capsules and short descriptions can differ by language. Change one language and compare its
   country trend with untouched countries.

Sample size: standard error of a rate is √(p(1−p)/n). At 3% CTR on 20,000 impressions SE ≈ 0.12 points, so 3.0% vs
3.3% is borderline; on 5,000 impressions the same gap is noise. At 5% visit→wishlist on 2,000 visits per arm, SE ≈
0.5 points. Relative CTR differences under ~20% are usually noise at indie volumes. Also check impressions per
placement: a CTR drop can mean Steam showed the capsule in more, worse-fitting places.

## 8. Sales forecast

State the assumptions and give three scenarios:

```
week1_units  ≈ launch_wishlist_balance × multiplier
  low  0.05   near the p25 of Aug-Oct 2024 launches (4.8%)
  mid  0.10   Dec 2024 median 10.5%; Oct 2025 median for games over $10
  high 0.20   older survey medians; needs a strong demo and 90%+ reviews
month1_units ≈ week1_units × 1.3-1.4     (month-1 revenue 1.39x week 1)
year1_units  ≈ week1_units × 2-5        (median 3.16x; range under 2x to over 6x)
net_revenue  ≈ gross × 0.30-0.45        (after Steam's cut, refunds, regional pricing, discounts)
```

Sources: multipliers from [GameDiscoverCo][gdco-wl24] (2024) and [GameDevReports][gdr-conv] (2025); tail ratios from
a 100+ game survey ([GameDiscoverCo survey][gdco-survey], 2024); net share as a napkin estimate ([IMPRESS][impress],
2023).

Adjust:
- Early Access: lower; month-1 EA ~0.20 against 1.0 ~0.30 in one dataset ([Gamalytic][gamalytic], 2024).
- Price over $10: lower end ([GameDevReports][gdr-conv], 2025).
- Festival- or giveaway-heavy balance: cut by a third or more (section 6 cohorts).
- Strong last-30-day velocity: raise; it predicts as well as the total ([HTMAG inflation][htmag-infl], 2026).
- Week-1 reviews under 80%: lower; top converters had a median 7-day score of 91% against 67% ([GameDevReports][gdr-conv],
  2025).

Competitor sales: reviews × ~31 (range 20-55) ([HTMAG benchmarks][htmag-bench], 2021). See `comps.md`.

## 9. Post-launch

Weekly read order: review % and new reviews per day; refunds and reasons; median playtime; units by traffic source;
wishlist balance and adds (they keep coming and convert at discounts); region split.

| Metric | Normal / threshold | Source |
|---|---|---|
| Refund rate | median 9.5%, avg 10.8%; non-EA 8%, EA-only 12.4%; reviews 90%+ ~7.2-7.4%, under 80% over 11%; playtime under 2 h 12.6%; roguelike 8%, sandbox 13.9% | [GameDiscoverCo refunds][gdco-refunds], 2025 |
| Refund policy | 14 days and under 2 h played; pre-purchases count from release | [Steam refunds][steam-refunds], 2026 |
| Review score | Only Steam purchases count; under 40% hurts visibility, Mixed or above does not | [Valve reviews][v-rev], 2026 |
| Review velocity | Of 2024 releases with under 150 reviews at day 30, only 28 (0.156% of releases) later passed 500 | [HTMAG recovery][htmag-recover], 2026 |
| Median playtime | Under 2 h with high refunds = an onboarding or expectation gap | [HTMAG recovery][htmag-recover], 2026 (author judgement) |
| Discounts | Compare units and wishlist purchases in the 7 days after each discount with the 7 before; refunds rise after discounts | [Valve discounts][v-disc], 2026 |
| Revenue tail | year 1 ≈ 3.16x week-1 revenue, year 2 4.2x, year 3 5.5x (thin sample) | [GameDiscoverCo survey][gdco-survey], 2024 |

No reliable CCU-to-sales ratio was found in a primary dataset; estimate sales from reviews. Compare the post-launch
country split with the pre-launch wishlist split to decide on localization.

Tracker columns to add after launch: units_gross, units_net, refunds, refund_rate, revenue_net_usd, reviews_total,
reviews_pos_pct, reviews_new, median_playtime_min, peak_ccu, top_3_countries, discount_pct.

## 10. Red flags

Ask for these first: page live date and current balance; four quiet weeks of daily adds; delete ratio; 28 days of
Traffic Breakdown; the UTM CSV and link list; the event log; price, EA or 1.0, demo status, planned date.

| Signal | Likely meaning | Action |
|---|---|---|
| Big balance, low 30-day velocity | Old or festival interest | Forecast low; refresh demo, chase creators |
| Balance mostly from festivals | Weak buyer intent | Forecast low; get creator coverage before launch |
| Deletes over 20% of adds | Audience mismatch | Check sources and what the page promises |
| Quiet-week visit→wishlist under 3%, all sources | Page not selling | Fix capsule, trailer opening, screenshots, short description before buying traffic |
| Lots of social views, no Steam visits | Clip does not show the game, or no CTA | Put game name and Steam on screen; show the verb |
| Cost per wishlist over $3 | Wrong audience or creative | Stop the campaign; retest creative |
| Refunds over ~15% and median playtime under 2 h | Marketing promised a different first hour | Align trailer and page with the opening; fix onboarding |
| Reviews under 80% in week 1 | Conversion and visibility at risk | Patch fast, respond to bug reviews |

<!-- Links -->
[v-wl]: https://partner.steamgames.com/doc/marketing/wishlist
[v-wlr]: https://partner.steamgames.com/doc/marketing/wishlist/reporting
[v-traffic]: https://partner.steamgames.com/doc/marketing/traffic_reporting
[v-utm]: https://partner.steamgames.com/doc/marketing/utm_analytics
[v-refunds]: https://partner.steamgames.com/doc/finance/refunds
[v-rev]: https://partner.steamgames.com/doc/store/reviews
[v-disc]: https://partner.steamgames.com/doc/marketing/discounts
[steam-refunds]: https://store.steampowered.com/steam_refunds/
[gdr-conv]: https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam
[gdco-wl24]: https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist
[gdco-survey]: https://newsletter.gamediscover.co/p/revealed-the-state-of-steam-wishlist
[gdco-refunds]: https://newsletter.gamediscover.co/p/steam-refunds-how-many-should-you
[gdco-stream]: https://newsletter.gamediscover.co/p/the-impact-of-one-streamer-on-a-game
[gamalytic]: https://gamalytic.com/blog/exploring-steam-wishlist-sale-ratio
[htmag-ctr]: https://howtomarketagame.com/2022/09/14/what-is-a-normal-click-through-rate-or-wishlist-rate-on-steam/
[htmag-del]: https://howtomarketagame.com/2022/09/16/benchmark-what-is-a-normal-number-of-wishlist-deletes/
[htmag-infl]: https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/
[htmag-cal]: https://howtomarketagame.com/2026/06/25/how-the-steam-personal-calendar-affects-your-launch/
[htmag-nodemo]: https://howtomarketagame.com/2026/06/30/nobody-plays-demos-and-that-is-ok/
[htmag-page]: https://howtomarketagame.com/2020/11/23/why-your-steam-page-matters/
[htmag-stories]: https://howtomarketagame.com/2023/09/11/three-inspiring-marketing-success-stories/
[htmag-old]: https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/
[htmag-recover]: https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/
[htmag-bench]: https://howtomarketagame.com/benchmarks/
[trapster-conv]: https://www.trapster.gg/blog/steam-wishlist-conversion-rate
[spa-metrics]: https://www.steampageanalyzer.com/blog/indie-game-marketing-metrics
[spa-conv]: https://www.steampageanalyzer.com/blog/steam-store-page-conversion-benchmarks
[gwo-ads]: https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study
[gwo-fol]: https://gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier
[gd-headliner]: https://www.gamedeveloper.com/business/headliner-indie-game-sale-marketing-stats-3-months-after-steam-release
[gd-mortal]: https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-
[gd-matriarch]: https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral
[impress]: https://impress.games/blog/steam-benchmarks-and-estimates-analysis
[tc-shorts]: https://techcrunch.com/2025/03/26/youtube-is-changing-how-youtube-shorts-views-are-counted
[yt-metrics]: https://support.google.com/youtube/answer/9314486
[yt-ctr]: https://support.google.com/youtube/answer/7628154
[sprout]: https://sproutsocial.com/insights/tiktok-metrics/
[tt-ads]: https://ads.tiktok.com/help/article/video-play?lang=en
[tubefilter]: https://www.tubefilter.com/2024/08/07/instagram-views-reels-posts-multi-format-adam-mosseri/
[sel-meta]: https://searchengineland.com/meta-views-primary-content-metric-448357
[x-help]: https://help.x.com/en/managing-your-account/using-x-analytics
