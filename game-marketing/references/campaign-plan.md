# Campaign plan

Purpose: lay out a campaign from before announcement to after launch, size it to the hours a small team really
has, and decide where money (ads, publisher, agency) is worth it. Last reviewed: 2026-12

## Contents

1. Ground rules for any plan
2. Valve rules that fix the calendar
3. Phases and lead times
4. Weekly routines (3 h, 8 h, 20 h)
5. Channel ROI ranking
6. Budget and paid ads
7. Publisher or agency

Source shorthand: HTMAG = How To Market A Game (Chris Zukowski); GDCo = GameDiscoverCo (Simon Carless).

---

## 1. Ground rules

- **Launch outcome is mostly decided before launch.** Every 2025 game that reached 1,000 reviews had at least 715
  in its first month ([HTMAG](https://howtomarketagame.com/2025/08/04/2025-q2-games-that-are-selling/), 2025), and
  only 0.156% of 2024 releases recovered from a weak first month
  ([HTMAG](https://howtomarketagame.com/2026/02/12/only-28-games-recovered-from-a-bad-launch-in-2024-what-do-they-have-in-common/), 2026).
  Front-load the effort.
- **Build every phase around a Steam moment**: page live, demo, festival, Next Fest, date announcement, launch,
  updates, sales. Outside posting matters mostly because it feeds those moments.
- **Wishlists are the running score, with caveats.** Wishlists still predict launch sales well (log-log R² 0.72),
  but 2023-25 games sold about half as many units per wishlist as 2020-22 games
  ([HTMAG](https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/), 2026).
  Median first-week sales were ~0.15x wishlists for games with 25k+ wishlists
  ([GDCo via GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam), 2025).
  Valve says there is no formula to predict sales from wishlists.
- **Old wishlists do not decay.** Song of Iron's cohorts converted ~8% regardless of age over 18 months in Coming
  Soon ([HTMAG](https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/), 2025). A long page is not a
  problem in itself; losing momentum is.
- **The store changed in June 2026 (volatile).** Popular Upcoming now focuses on the most anticipated releases of
  the coming month; smaller games surface through the **Personal Calendar**, which shows wishlisted and recommended
  games within ±30 days of release. Games with existing interest saw large wishlist inflows near launch; GDCo
  notes the boost scales with prior interest and many of those wishlists may not convert on day one
  ([GDCo](https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging), 2026). The old
  "7,000 wishlists gets you into Popular Upcoming" rule is out of date; HTMAG archived its benchmark series
  ([HTMAG](https://howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/), 2026).

## 2. Valve rules that fix the calendar

Volatile; check the linked pages before setting dates.

- Coming Soon page live at least 2 weeks before release ([Steamworks](https://partner.steamgames.com/doc/store/coming_soon)).
- One Next Fest per game, held in February, June and October. Demo submitted for review at least ~3 weeks before;
  the press-preview option needs earlier submission. The game cannot release before its edition ends
  ([Steamworks](https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest)).
- Early Access counts as the launch. The 1.0 release sends a second wishlist email.
- Wishlist emails go out at launch, on discounts of 20%+ lasting over 8 hours, and once for a demo (button on the
  demo page, within 2 weeks of demo release), with a 2-week cooldown across all types
  ([Steamworks](https://partner.steamgames.com/doc/marketing/wishlist)). Plan the demo email so it does not block a
  launch or discount email.

## 3. Phases and lead times

L = launch date. Durations are typical, not rules. Where sources disagree it is said in the row.

| Phase | When | Main goal | Metric that should move |
|---|---|---|---|
| 0. Pre-announce | L-24 to L-12 months | Validate the hook | Unprompted shares, saves, comments asking "where can I get this" |
| 1. Announce + Coming Soon | L-12 to L-6 months | Page live, first wishlists | Wishlists/day, CTR, visit-to-wishlist |
| 2. Playtest and demo | L-9 to L-4 months | Players' hands on it, creators, festivals | Demo players, play-to-wishlist, unpaid creator coverage |
| 3. Next Fest | L-4 to L-2 months | Biggest pre-launch spike | Fest-week wishlists, followers |
| 4. Pre-launch | L-8 to L-1 weeks | Date, keys, press | Wishlist velocity in last 30 days |
| 5. Launch week | L to L+7 days | Convert | Sales, reviews in first days, review score |
| 6. Post-launch | L+1 to L+9 months | Long tail | Reviews at day 30, sales per discount |

**How far ahead to open the page (contested).** HTMAG recommends at least 6 months, ideally a year
([10-step plan](https://howtomarketagame.com/2021/07/12/how-to-market-your-indie-game-a-10-step-plan/), 2024),
and VG Insights found top performers opened pages about a year out
([VGI report](https://vginsights.com/assets/reports/VGI_Wishlist_Report_July_2025.pdf), 2025). GDCo's 2024-25
sample found the opposite pattern: underperformers averaged 411 days on Coming Soon and overperformers 214 (2025).
Both agree on what matters: open the page before any big push and keep momentum. Recommend 6-12 months, and tell
the user a longer page does not help unless something keeps feeding it.

**When to release the demo before Next Fest (contested).** HTMAG's survey found games whose demo came out earlier
got ~2.5x more fest wishlists, with a weak correlation, and advises against shadow-dropping the demo on fest day
([HTMAG](https://howtomarketagame.com/2025/03/26/benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/),
updated 2026-04). In October 2026 the top-25 fest games had their demo out ~19 days before the fest on average, the
rest ~37 days, but the top games arrived with big audiences
([GameDevReports](https://gamedevreports.substack.com/p/how-to-market-a-game-first-results), 2026). Recommend
releasing the demo several weeks to a few months before the fest, so festivals and creators can feed it.

### Phase 0: pre-announce

- Run the checklist in `marketability-and-genres.md`; pick comps (`comps.md`).
- Make the single most clip-worthy moment real early. Post WIP clips to test the hook before any page exists, as
  Tiny Glade did with frequent X posts ([GDCo](https://newsletter.gamediscover.co/p/how-tiny-glade-built-its-way-to-600k), 2024).
- Start a mailing list or Discord only if someone will feed it. No PR spending yet.

### Phase 1: announce and Coming Soon

- Page before promotion: HTMAG says to build the Steam page before promoting anywhere (10-step plan, 2024).
- Capsule tested on strangers, tags matched to comps, short description that names the genre and the twist, a
  first trailer that opens on gameplay (`steam.md`).
- Announce with a trailer and one concentrated push (socials, Reddit, any showcase you can get), not a trickle.
- Every outside link carries a UTM (`metrics.md`).

### Phase 2: playtest and demo

- Steam Playtest first if you need feedback, then a public demo.
- Enter every applicable third-party festival; keep Next Fest for the last one before launch (HTMAG, 2024).
- Send the demo to creators who covered your comps (`creators-and-press.md`).
- If six months of real work leave the game near ~3,000 wishlists, HTMAG's advice is to ship and move on (archive, 2026).

### Phase 3: Next Fest

- Results scale with what you bring: in HTMAG's February 2026 data, fest wishlists correlated with pre-fest
  wishlists (Spearman 0.825) and with the two weeks of velocity before the fest (0.819). Enter with ~2,000+
  wishlists for more upside (HTMAG, updated 2026-04).
- Expect the population numbers, not the survey's. GDCo, October 2026: median 7-day gain 60 wishlists, top 10%
  median ~2,756, top 10 median ~80,000 across 7,319 demos
  ([GameDevReports](https://gamedevreports.substack.com/p/gamediscoverco-results-of-the-october), 2026). HTMAG's
  self-selected survey medians are 5-10x higher because respondents market harder.
- Drive your own audience to the demo the week before and during the fest; livestream if you can.

### Phase 4: pre-launch

- Announce the release date with a trailer; set up the press embargo.
- Creator key wave. In one case ~60 demo keys drew better creator response than ~300 Early Access keys
  ([HTMAG](https://howtomarketagame.com/2025/12/15/leftover-research-from-2025/), 2025, anecdotal).
- Check how many other launches share your week; HTMAG says that count matters more than any single big release
  (10-step plan, 2024).
- With the Personal Calendar, expect a wishlist run-up in the last 30 days if interest already exists (volatile).

### Phase 5: launch week

- The wishlist email fires on its own. Your job: get the first reviews quickly, have creators live, answer every
  review and bug report, fix game-breaking bugs the same day.
- Launch discounts of 10-20% are common practice (unsourced; check comps' SteamDB price history instead).
- An old HTMAG estimate put New & Trending at ~$8,000 gross in the first 24 hours; that predates the 2026 store and
  is dated.

### Phase 6: post-launch

- Patches, update visibility rounds, every seasonal sale and discount.
- HTMAG reports Valve tends to promote games earning ~$150k gross in their first 6-9 months (client experience,
  anecdotal).
- Long tail from HTMAG's 2023-25 cohort: ~0.22 units per wishlist in month one, ~0.43 by month six, ~0.70 by year
  one (reported via secondary summaries of HTMAG, 2026; check the primary before quoting).
- Under ~150 reviews at day 30: one recovery round (patch, beta-branch creator outreach, deeper discount, update
  round), then move on (HTMAG, 2026).
- Next game: cross-promote to the audience you built. Studios with several games have an advantage (HTMAG, 2024).

## 4. Weekly routines

The schedules below are our synthesis, ordered by the channel data in section 5. Pre-launch, a solo developer
usually spends ~10-20% of working time on marketing, rising to about half in the last two months (unsourced rule of
thumb). Every routine starts by reading Steamworks for 15 minutes: wishlists and deletes, UTM sources, CTR.

### 3 hours a week (side project, or deep in production)

| Time | Task |
|---|---|
| 15 min | Steamworks check, note numbers in the tracking sheet |
| 75 min | One short gameplay clip cut from dev footage, posted to 2 platforms with UTM links |
| 45 min | One Reddit post or real participation in a genre subreddit from an account with history (low-karma promo accounts get flagged; HTMAG, 2025) |
| 30 min | Add 5 creators who covered your comps to the list |
| 15 min | Answer comments |

Monthly add-on: one Steam event or devlog post. Skip: X threads, newsletters, paid anything.

### 8 hours a week (default for a solo dev with a page live)

| Time | Task |
|---|---|
| 15 min | Steamworks check |
| 3 h | Two or three short clips (batch-capture once, cut several), cross-posted |
| 1 h | Reddit: one post plus comment participation |
| 1 h | Creator outreach: 5-10 personal emails with keys or the demo link |
| 1 h | One festival application, or prep for the next one |
| 1 h | Community: Discord, replies, one Steam event per fortnight |
| 45 min | One store-page experiment (capsule, screenshot order, short description), one change at a time, held at least a week |

### 20 hours a week (final 2-3 months, or a small team's marketing person)

All of the 8-hour plan, plus:

- Daily short video for one platform where a format is already working, 3x a week elsewhere.
- Weekly devlog or dev-on-camera video.
- Press list and embargo prep for the date announcement.
- Creator follow-ups and a Next Fest or launch livestream plan.
- A small paid-ad test ($10-20/day) if section 6 says the numbers can work.
- Trailer and capsule iterations ahead of Next Fest and launch.

Monthly for all variants: festival application, one capsule/trailer/screenshot iteration, mailing-list update.
Quarterly: a real milestone (demo, update, date) with a press and creator wave around it.

## 5. Channel ROI ranking

From HTMAG's developer-survey ranking for most indies (10-step plan, 2024 edition):

1. Steam and online festivals that come with front-page features.
2. TikTok and short video (not reliable for every game; check the genre fit in `short-video.md`).
3. YouTube and Twitch creators.
4. Reddit, if posts pass moderation.
5. Press.
6. X / Twitter (occasional viral hit).

Adjust by genre: strategy and narrative games lean on long-form creators and Reddit rather than short video;
horror and co-op lean on creators and their clips. Older HTMAG benchmarks put each good festival at
~1,000-3,000 wishlists; 2026 Next Fest medians are much lower (section 3), so do not promise that number.

Usually cut for a first small game: paid PR agencies, press-release wires to generic lists, boosted social posts,
Google search ads ("nobody searches for games",
[HTMAG](https://howtomarketagame.com/?p=1903), 2022).

## 6. Budget and paid ads

### Worth paying for first

1. Capsule art by a specialist; the capsule drives CTR everywhere on Steam (universal practitioner advice).
2. Trailer editing if nobody on the team can cut one.
3. Store-page localization into top languages (`marketability-and-genres.md`, section 6).
4. Fees for festivals that bring Steam front-page features.
5. Small, tracked ad tests ($200-500) to learn which hook or screenshot converts.

### When ads are worth it

HTMAG's rule of thumb is ~$1 of ad spend per wishlist, with paid wishlists probably converting worse, around 1-10%
depending on price. Reddit is simple and converts; Meta is complicated but decent; Google search and boosted posts
are wasted; start at $10-20/day and scale only after proof
([HTMAG](https://howtomarketagame.com/?p=1903), 2022).

Case data (both anecdotal, single games):

| Game | Spend | Result | Cost per wishlist |
|---|---|---|---|
| This Grand Life 2 (solo life/management sim) | $4,365, mostly Reddit | ~4,000 wishlists | ~$1.10 (range $0.80-2.50 by ad group) ([Game World Observer](https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study), 2024) |
| Danchi Days (cozy narrative) | $7,000 Reddit over 108 days | ~3,000 tracked + 600-900 untracked | ~$1.79-1.94 ([dev blog](https://buttondown.com/melodicambient/archive/danchi-days-3600-wishlists-through-reddit-ads-was), 2026) |

The Danchi Days author added in October 2026 that the paid wishlists converted much worse than expected and that
Reddit ads are "likely not worth it" unless the game has a very clear niche. Weigh that above the cost-per-wishlist
figure. Lessons both cases share: target the niche subreddits of comparable games, not r/gaming; include mobile
placements even for a PC game (most tracked wishlists came from mobile in This Grand Life 2's campaign); non-English
countries had 60-70% of the English CPC.

### Break-even math

Carless and Hooded Horse's Tim Bender worked out that a $30 game can afford about $17.25 per US user who wishlists
and buys, and a $15 game about $8.50 ([Game Developer](https://www.gamedeveloper.com/business/can-paid-ads-for-pc-console-games-give-you-positive-roi-2), 2021).
That is ~57% of price, what remains after Steam's cut, tax and refunds. Turn it into a cost-per-wishlist ceiling:

```
max cost per paid wishlist = 0.57 × price × (share of paid wishlists that ever buy)
```

| Price | Paid wishlists that buy | Break-even cost per wishlist |
|---|---|---|
| $15 | 5% | ~$0.43 |
| $15 | 10% | ~$0.86 |
| $20 | 10% | ~$1.14 |
| $30 | 10% | ~$1.71 |

The two cases above paid $1.10-1.94 per wishlist. At HTMAG's 1-10% conversion for paid wishlists, direct sales
rarely cover the spend for a game under ~$20. Ads can still make sense when:

- they buy learning (which hook converts) on a small, capped budget;
- they push a game over a visibility threshold near launch, where organic algorithmic traffic is the real return
  (Carless and Bender, 2021). Bender also warned that ad-driven wishlists hide the game's natural reception
  ([PCGamesN](https://www.pcgamesn.com/manor-lords/interview-hooded-horse-ceo));
- the price is higher and the niche is precise.

Rules for running them: one UTM per ad group, adjust every 2-3 days, kill groups with no wishlists after real
traffic. Tracked numbers undercount: Danchi Days estimated total wishlists at 1.2-1.3x the UTM count. Reddit
targeting by subreddit is accurate; Meta interest targeting is weak for PC games, so use lookalike or custom
audiences (Carless, 2021). No reliable public data on TikTok ads for PC wishlists was found as of 2026-12.

Vendor cost-per-wishlist ranges conflict wildly; use the developer cases above instead.

## 7. Publisher or agency

### A publisher makes sense when it brings at least one of

- Development money the team cannot get otherwise.
- A genre audience and track record (Hooded Horse for strategy: Manor Lords' demo strategy and a six-month delay
  for quality, PCGamesN).
- Scouting and creator muscle: Playstack found Balatro because someone checked every new Steam release daily
  ([PC Gamer](https://pcgamer.com/games/card-games/balatro-publisher-playstack-only-discovered-it-because-they-had-a-guy-checking-all-the-new-releases-on-steam-every-day-i-saw-the-game-the-day-it-went-up-on-steam)),
  then ran streamer tournaments around the demo.
- Porting, localization, QA, festival and platform relationships.

It makes less sense when the game already has organic momentum and the developer can run Steam operations alone.
Publishers watch wishlist velocity, Next Fest and demo results, and unpaid creator pickup; Balatro was approached at
a few hundred wishlists right after a creator spike
([OP Game Marketing](https://opgamemarketing.substack.com/p/do-great-games-actually-sell-themselves), 2025).

Deal terms (revenue share, recoup, marketing commitments) were not researched from a primary source. Ask every
publisher for its last three comparable launches with wishlists and sales, and what marketing spend it commits in
writing. Pitch with comps (`comps.md`, section 6).

### Agencies

Hire for a defined deliverable (trailer, capsule, a creator campaign with a named list) rather than an open
retainer (practitioner view, unsourced). Generic PR distribution and paid influencer packages without view
guarantees are usually poor value for a first small game (HTMAG, 2022).
