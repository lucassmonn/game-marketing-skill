# Steam: store page, wishlists, demos, Next Fest, sales, launch, reviews

Purpose: decide what goes on a Steam page, when to pull each Steam lever, and which Steam rules constrain the
marketing. Last reviewed: 2026-12

Valve's Steamworks docs carry no publish dates; "Valve, 2026" means the page as fetched on 2026-12-09. Link targets
are listed at the bottom.

Contents: 1 Recent changes · 2 Store page · 3 Coming Soon timing · 4 Wishlists · 5 Demos and Playtests · 6 Next Fest
· 7 Other events and visibility · 8 Discounts · 9 Launch timing · 10 Early Access · 11 Reviews · 12 Rules that bite
· 13 Default plan

## 1. Recent changes (2025-2026)

Read this before any advice that depends on visibility. Several long-standing rules of thumb stopped holding in 2026.

- **Popular Upcoming is out of reach for small games.** The home page redesign (beta April 2026, live June 2026)
  retuned it to the most anticipated releases of the coming month. The old ~7k-wishlist bar is gone; practitioners
  estimate roughly 80k-150k now, and Valve publishes no number ([GameMarketing][gm-update], 2026; [HTMAG
  calendar][htmag-cal], 2026) (contested) (volatile). Zukowski archived his "7,000 wishlists" advice for this reason
  ([HTMAG archive][htmag-7k], 2026).
- **The Personal Calendar is the indie discovery surface.** The front-page module shows the current week ±2 weeks;
  the dedicated page shows 8 weeks. No wishlist minimum, but it needs a Coming Soon page with a *specific* visible
  date ([Valve calendar][v-cal], 2026) (volatile). It became a full store feature in October 2026 ([Trapster][trapster],
  2026; single source).
- **The February 2027 Next Fest is cancelled.** Valve announced it on 2026-11-30, citing a review backlog from a large
  rise in submissions. June 14-21, 2027 is still scheduled, with an update promised "early 2027" and no replacement
  fest ([Steam news][v-nf-cancel], 2026; [VGC][vgc], 2026) (volatile).
- **Daily Deal invitations have stopped.** Valve says Discounts & Events changes in 2027 and retired the
  Support-request route ([Valve daily deal][v-dd], 2026) (volatile).
- **Volume exploded.** About 29,300 releases projected for 2026, up 41% on 2025. October 2026 Next Fest had 7,240
  games, against 4,382 in June 2026 and 887 in June 2023 ([GameDevReports][gdr-oct], 2026). Build review took up to 12
  business days in November 2026 instead of 3-5 ([Trapster][trapster], 2026) (volatile).

So: add slack for review queues, expect fewer free front-page slots, set a specific date early so the Calendar can
work, and lean on accurate tags plus traffic the developer brings in.

## 2. Store page

### 2.1 Required graphics ([Valve assets][v-assets], 2026)

| Asset | Size (px) | Where it shows |
|---|---|---|
| Header capsule | 920x430 | Top of store page, recommendations |
| Small capsule | 462x174 (scaled to 184x69 and 120x45) | Search, top sellers, new releases |
| Main capsule | 1232x706 | Front-page carousel |
| Vertical capsule | 748x896 | Front page and sale pages during seasonal sales |
| Screenshots | 5+, min 1920x1080, 16:9 | Store page; 4+ marked suitable for all ages, or placements suffer |
| Library capsule | 600x900 | Library ([SPA capsule guide][spa-capsule], 2026) |

### 2.2 Capsule rules ([Valve asset rules][v-rules], in force since 2022)

Base capsules may show only game art, the name and an official subtitle. No review scores, laurels, discount text,
calls to action ("Wishlist now"), other products or any other text. Event text goes only in **Artwork Overrides**:
14 days at most, localized into every supported language, about something available now. Breaking this costs
visibility and eligibility for featuring.

### 2.3 Capsule craft

- Design the small capsule first: it gets the most traffic and must work at 120x45, so the logo should nearly fill it
  ([Valve assets][v-assets], 2026; [SPA capsule guide][spa-capsule], 2026).
- Make the genre readable at a glance. In an audit of 373 pages, 23.6% had capsules that never said what kind of game
  it was; they scored a median 59.5 against 70.0 ([SPA capsule guide][spa-capsule], 2026) (vendor data, rubric scores,
  not CTR). In the same audit "cluttered" did not predict lower scores, so fix the genre read before polishing.
- One focal point, strong value contrast (dark capsules vanish on Steam's dark UI), 0-3 words, art that matches the
  screenshots. Test at real thumbnail size in a grid beside 5-10 comparable games' capsules.

### 2.4 Short description and About section ([Valve description][v-desc], 2026)

- Short description: plain text, "a few hundred characters" (the field limit is often given as 300, unverified). No
  time-bound text such as "Now available". Open with genre + what the player does + the hook, then one or two concrete
  differentiators, never lore (practitioner consensus; copy craft in `writing.md`).
- About: skimmable, headers and GIFs allowed, each image under 5 MB, all under 15 MB. Prefer textless images, since
  text in images must be re-uploaded per language.
- **No links** anywhere in descriptions or graphics (no URLs, QR codes, spelled-out addresses); use the Basic Info
  link fields. No fake Steam buttons or price tags. No advertising other Steam products in the description.

### 2.5 Screenshots

Gameplay only: no concept art, pre-rendered stills, award badges or marketing text; menus only when distinctive
([Valve assets][v-assets], 2026). Accolades go in the Accolades field. The first screenshots appear on hover and in
the Discovery Queue, so lead with the clearest shot of the core loop.

### 2.6 Trailer slots ([Valve trailer][v-trailer], 2026, unless noted)

- Up to 1920x1080, 30/60 fps, 5,000+ Kbps, H.264 + AAC, 16:9 preferred.
- **The first two trailers play before the screenshots**; the rest come after.
- Steam auto-builds a 6-second **microtrailer** (six 1-second clips) from the first trailer and plays it on hubs, sale
  pages and the home page on hover ([heise][heise], 2026). You cannot edit it, so every second of trailer #1 must read
  alone.
- Valve wants trailer #1 mostly gameplay, player's view, HUD visible, and warns viewers may give it under 10 seconds,
  often muted.
- A trailer is reportedly no longer required for page approval ([Playio][playio], 2026) (unverified), but Next Fest
  uses only public trailers. A trailer still transcoding blocks release, so upload days ahead.

Slot rule: #1 is a 60-90 second gameplay trailer, gameplay from frame one, readable muted; any story cut goes in #2.
Length advice conflicts, about one minute (Zukowski) against up to 90-180 seconds (Derek Lieu) ([Playio][playio],
2026) (contested). No public large dataset ties trailer structure to wishlists. Editing: `capture-and-editing.md`.

### 2.7 Tags and languages ([Valve tags][v-tags], 2026)

At least 5 tags before launch, up to 20; only the top 20 count and some filters read 15. Higher-ranked tags weigh
more and **rare tags weigh more than broad ones**; "More like this" uses the overlap of all 20. Players can vote tags
up; remove wrong ones in the tag wizard.

Decision rule: copy the overlapping specific tags of 5-10 games your audience plays (SteamDB lists them) and put
subgenre plus defining mechanics in the top 5. After June 2026 the Calendar and recommendations lean on this
personalization more ([GameMarketing][gm-update], 2026).

Steam favours showing games to users whose language they support ([Valve visibility][v-vis], 2026). Valve said in
2025 that Simplified Chinese is the primary language of ~33.6% of users against ~33% for English ([Playio][playio],
2026). Translate at least the store page into Simplified Chinese early.

## 3. Coming Soon page timing

Rules ([Valve coming soon][v-cs], 2026; [Valve calendar][v-cal], 2026): the page must be live **2+ weeks** before
release and submitted **7+ business days** before you want it public (expect longer in late 2026). Valve says go live
"as early as possible". For the Calendar, show a specific date **60+ days out** for the dedicated page and **3+ weeks
out** for the front-page module (volatile).

A page going live is not a traffic event. Wishlists on page-launch day: Bronze 23-68, Silver 79-441, Gold 134-1,575,
Diamond 426-4,275 ([HTMAG benchmarks][htmag-bench], 2026). Pair it with an announcement trailer, showcase or press beat.

Decision rules:
- Default: page live 6-12 months before launch, enough for festivals and capsule iterations (practitioner advice).
- Do not park a page for years collecting festival wishlists. Top-converting launches had pages live a median of 214
  days, under-performers 411 ([GameDevReports][gdr-conv], 2025).
- Switch from a vague window to a specific date as soon as you trust it, 60+ days out.

## 4. Wishlists

### 4.1 What a wishlist does ([Valve wishlist][v-wl], 2026)

Wishlisters get an email and push at launch (EA or 1.0) and again on leaving EA; on a discount of **20%+** that covers
the lowest-priced package and lasts over 8 hours; and once per demo, sent manually within 2 weeks of its release.
Cap: one email per app per user per 2 weeks; emails delayed over a week are dropped.

Valve contradicts itself on ranking: the wishlist page calls wishlists an important factor, the visibility page says
they mostly are not, and that purchases and play matter while page traffic does not ([Valve visibility][v-vis],
2026) (contested). Treat wishlists as the launch email list and the Calendar's input, not an algorithm score.

### 4.2 Targets and conversion

- Launch tiers (Zukowski, updated June 2026): Bronze 5,000, Silver 8,000, Gold 50,000, Diamond 90,000 wishlists
  ([HTMAG benchmarks][htmag-bench], 2026) (volatile).
- If a game sits around 3k wishlists after ~6 months of real effort, ship it and save money for the next game rather
  than buying ads ([HTMAG archive][htmag-7k], 2026).
- Plan on week-1 units ≈ 10% of the launch balance, with a wide band: broad-market median 10.5%, p25 4.8%, p10 1.9%
  ([GameDiscoverCo][gdco-wl24], 2024); 0.15 for launches over 25k wishlists and 0.10 above $10 ([GameDevReports][gdr-conv],
  2025). Units per wishlist roughly halved from 2020-22 to 2023-25 ([HTMAG inflation][htmag-infl], 2026). Scenarios
  are in `metrics.md`.
- Source beats age. One game's Next Fest cohort converted 5.51% against an 8.02% average ([HTMAG cohorts][htmag-old],
  2025) (anecdote); a game with ~12k wishlists, 80%+ from festival features, converted 1.9% on launch day ([Game
  Developer][gd-pot], 2021) (anecdote).

### 4.3 Followers as a proxy

Followers are public on SteamDB, wishlists are not. Before launch wishlists ran ~10-12x followers: median 9.6x in 2021
([GameDiscoverCo][gdco-fol], 2021), 12x (range 7-20x) in 2023 ([GWO][gwo-fol], 2023). The ratio breaks after launch
and with heavy festival or Calendar traffic: one game added ~100k wishlists against ~1,900 followers ([GameDiscoverCo
calendar][gdco-cal], 2026) (contested). Use it for comps, not for your own game.

### 4.4 What brings wishlists

Practitioner ranking, strongest first: creators playing a demo, a short video that takes off, Steam festivals,
showcases, genre subreddits; press brings the fewest (opinion). Bot wishlists are worthless; Valve checks validity
for the Calendar ([Valve calendar][v-cal], 2026).

## 5. Demos and Playtests

### 5.1 Demo mechanics ([Valve demos][v-demo], 2026)

Separate App ID linked to the base game. An optional demo store page (trailer, 5 screenshots, "demo" on capsules)
lets the demo collect its own reviews. Republish the base page after the demo goes live so the button appears. One
wishlist notification per demo, within 2 weeks of first release; that date is permanent. Demos can reach New &
Trending but not the Discovery Queue ([HTMAG demos][htmag-demo], 2024). End the demo with an overlay link to the page.

### 5.2 When to release

- **Not at announcement**: the single notification is wasted on a small list. Put up the demo page early; release
  when wishlists, creator coverage and a festival can land together ([HTMAG demos][htmag-demo], 2024).
- Release or update **3-4 weeks before** a big fest so press and creators see it before inboxes flood; plan a quiet
  demo beat and a fest beat ([GameDiscoverCo demo timing][gdco-demo], 2025). The top 25 demos of October 2026 Next
  Fest went live ~18.8 days before it on average ([GameDevReports][gdr-oct], 2026).
- A live, updated demo can carry months: Half Sword's April 2025 demo patch passed 1M downloads that month
  ([GameDiscoverCo demo timing][gdco-demo], 2025).
- Median demo playtime by tier: 7 / 18 / 38 / 65 minutes ([HTMAG benchmarks][htmag-bench], study date not stated).
  Long, replayable demos correlate with top results; a short demo is fine if its first 10 minutes sell the game.

### 5.3 Playtests ([Valve playtest][v-play], 2026)

Child App ID with a sign-up button; limited batches or open. Free only, no paid access, no NDA. A Playtest does **not**
spend the demo notification ([HTMAG demos][htmag-demo], 2024), so use it for early feedback and streamer access before
the demo. Do not run one during Next Fest ([Valve Next Fest][v-nf], 2026).

## 6. Next Fest

### 6.1 Rules ([Valve Next Fest][v-nf], 2026)

- **Once per game, ever.** Public base page, public demo by the start, and no release (EA counts) before it ends.
- Register from the base game, pick 1-2 categories; tags drive placement.
- Deadlines before the start: −5 weeks Developer Preview and demo review for Press Preview; −3 weeks review to be live
  at start; −11 days Press Preview; −4 days fest trailer. Placement is random at first, then personalized by play.
- Normally February, June, October. **February 2027 cancelled; next is June 14-21, 2027** (volatile).

### 6.2 What it brings

February 2025 survey, 208 of 2,244 games ([HTMAG Next Fest][htmag-nf], 2025):

| Wishlists before | Median gained | 30th-70th pct | Median increase |
|---|---|---|---|
| 0-999 | 462 | 303-720 | 150% |
| 1k-9.9k | 1,513 | 962-2,359 | 45% |
| 10k-99.9k | 6,360 | 3,415-8,745 | 28% |
| 100k+ | 23,731 | 12,919-35,112 | 13% |

The fest amplifies existing momentum: lift seems to start near 2,000 pre-fest wishlists and no game under 1k reached
10k+. 68-88% of fest wishlists came from people who never played the demo. In October 2026 the long tail of 6,942
games had a median of **15 followers** the day before, the top 25 a median of 5,519 ([GameDevReports][gdr-oct], 2026).

### 6.3 Decision rules

- Use the **last Next Fest before launch**; you get one.
- Enter with ~2k+ wishlists. Below that, build first with creators, short video and themed fests.
- Do not launch the demo during the fest or the game the week after; a few weeks later is fine ([HTMAG Next
  Fest][htmag-nf], 2025).
- Before: polish the first 5-10 minutes, current trailer first, creators contacted 2-4 weeks ahead. During: patch fast
  and post update events. After: keep the demo up and post a thank-you event ([GameDiscoverCo demo
  timing][gdco-demo], 2025).
- A game aimed at Q1-Q2 2027 now either moves past June 21, 2027 or launches without Next Fest. Under ~2k wishlists
  and no demo yet, waiting is usually better; with strong momentum, launching without it is reasonable (judgement).

## 7. Other events and visibility

### 7.1 Seasonal sales and themed fests ([Valve events][v-events], 2026) (volatile)

- Four seasonal sales a year; the game must be out 30+ days before the start. Winter Dec 17, 2026 - Jan 4, 2027;
  Spring Mar 18-25, 2027; Summer Jun 24 - Jul 8, 2027.
- **Themed fests** are opt-in and also take Coming Soon games and demos (discounted games get priority). 2027 examples:
  Shop Keeper (Jan 25 - Feb 1), Couch Co-Op (Feb 8-15, local co-op required), Rhythm (Mar 8-15), Racing (Apr 12-19),
  RTS (May 10-17). For an unreleased game with a fitting genre, this is a free wishlist beat; register early. They
  matter more with no February Next Fest.

### 7.2 Launch visibility, Calendar, update rounds

From [Valve visibility][v-vis] and [Valve calendar][v-cal] (2026) unless noted:

- Post-launch Discovery Queue impressions over 10 days run from ~22k (54% of traffic) at the lowest tier to 665k (32%)
  at $1M+. Days 1-2 are similar for everyone; from day 3 Steam boosts or throttles on performance ([HTMAG DQ][htmag-dq],
  2025). Launch week is when your own audience's purchases count most.
- Calendar: collaborative filtering on owned games and playtime; games only, not demos; Monday-Friday, so weekend
  releases show on Monday. **Delaying more than 24 hours inside the final 2 weeks removes the game until release.**
  Moving earlier is fine. A review score under 40% suppresses it (volatile).
- Valve says the Calendar has no wishlist minimum; GameDiscoverCo saw a ~1,000-wishlist horror game double in two
  days ([GameDiscoverCo calendar][gdco-cal], 2026). Higher thresholds circulate without data; do not quote them.
- **Update Visibility Rounds**: a "Recently Updated" slot for owners and wishlisters, needs an announcement from the
  last 30 days, lasts up to 30 days or 1M impressions, only after launch visibility ends. One Valve page says 5 per
  product, shared by EA and 1.0; another says no limit ([Valve update rounds][v-ur], 2026) (contested). Spend them on
  real major updates.
- Visibility cannot be bought. Valve: "We don't sell placement on the Steam Personal Calendar, or anywhere else on
  Steam" ([Trapster][trapster], 2026).

## 8. Discounts ([Valve discounts][v-disc], 2026)

- No discount for **30 days after release** (EA included), except a launch discount configured before release:
  **10-40%** (Valve suggests 10-15%), 7-14 days, ending 10am Pacific.
- Standard discounts 10-95% for 1-14 days, **30-day cooldown** between them; seasonal sales skip the cooldown.
- **Any price increase**, in any currency, blocks discounts for 30 days.
- **20%+** triggers wishlist emails (2-week cap applies).

Decision rules: launch discount 10-20%. First post-launch discount 30+ days later, 20%+, ideally inside a seasonal
sale. Raise the price at 1.0 only if losing the 1.0 launch discount is acceptable ([Valve EA][v-ea], 2026). Compare
units and wishlist purchases in the 7 days after each discount with the 7 days before.

## 9. Launch timing

- No rigorous day-of-week data exists; sources variously favour Thursday, Tuesday or Monday/Friday, and Zukowski
  thinks the day matters less than indies assume ([HTMAG release day][htmag-day], 2023) (contested).
- Use a weekday (Calendar) and a US-morning time (launch discounts end 10am Pacific); never slip inside 2 weeks.
- A busy Steam event can help: in January 2026 games stayed on Popular Upcoming longer during the Winter Sale since
  few launched ([HTMAG busiest event][htmag-busy], 2026).
- Avoid big launches in your genre (SteamDB upcoming) and Next Fest week; leave 3+ weeks of review slack (judgement).

## 10. Early Access ([Valve EA][v-ea], 2026)

Sell on the current state; no promises of future features or dates; EA price no higher than elsewhere; no permanent
EA discount. Wishlisters are emailed at EA launch and at 1.0, but full launch visibility comes only at 1.0. Pages show
a stale notice after 12 months without an update.

- **The EA launch is the big launch; market it like one.** Of 45 EA games that hit 1.0, only 20% earned more after 1.0
  than in their first EA month; the median 1.0 month made 40% of the median first EA month ([Speedrun][speedrun],
  2025) (secondary).
- Newzoo found EA periods of 4-9 months showed stronger new-player growth at 1.0 ([Automaton][automaton], 2025).

## 11. Reviews

Labels are community-documented; Valve does not publish the table ([SPA review thresholds][spa-reviews], 2026):

| Label | % positive | Min. reviews |
|---|---|---|
| Overwhelmingly Positive | 95-100% | 500 |
| Very Positive | 80-100% | 50 |
| Positive | 80-100% | 10 |
| Mostly Positive | 70-79% | 10 |
| Mixed | 40-69% | 10 |
| Mostly Negative | 20-39% | 10 |

Only reviews from accounts that **bought on Steam** count; key activations, free weekends and Family Sharing reviews
show but do not count ([Valve reviews][v-rev], 2026). Press and creator keys therefore do nothing for the 10-review
threshold; launch-week buyers from your own community do. Mixed or better is not an algorithmic factor; under 40%
makes featuring less likely. Top-converting launches had a median 7-day score of 91%, under-performers 67%
([GameDevReports][gdr-conv], 2025).

Responding ([Valve reviews][v-rev], 2026): never argue with opinions; acknowledge bugs and say when the fix is live.
Report review bombs to Partner Support. Ship launch-week fixes fast, then pace updates with sales and visibility rounds.

## 12. Steam rules that bite marketers

- **Reviews** ([Valve reviews][v-rev], 2026): nothing in exchange for reviews (games, items, money, giveaway entries).
  Free copies for coverage are fine and must be disclosed by the reviewer. **No review prompts inside the game.**
  Asking your community without a reward is common practice. Valve says manipulation is "really easy to spot" and
  bans developers for it ([PC Gamer][pcg-ban], date not recorded).
- **Keys** ([Valve keys][v-keys], 2026): "treat keys like cash". Up to 5,000 release keys by default. Steam customers
  must never get a worse deal than key buyers elsewhere; free giveaways need the same deal on Steam unless under 100
  keys. Never sell press or Dev Comp keys. Verify creators (email matches channel) or use Curator Connect; fake
  journalists resell keys.
- **AI disclosure** ([Valve content survey][v-ai], 2026): disclose AI in pre-generated content players consume and in
  live-generated content. A January 2026 rewrite extends it to marketing assets on the store page, as reported by
  PC Gamer and VGC (see `store-art-direction.md`) ([StraySpark][stray], 2026) (volatile). At October 2026 Next Fest 34.6% of games disclosed AI but only 2 of the top 25 did
  ([GameDevReports][gdr-oct], 2026). That is correlation, but AI-looking key art is a perception risk, and capsule art
  that does not match the game is a "misleading" risk too, because Valve checks marketing against the game.
- **Store content**: no links in text or graphics, no fake Steam UI, nothing but art and name on base capsules,
  gameplay-only screenshots, no feature promises in EA, no paid Playtests. Details in `ethics-and-rules.md`.

## 13. Default plan

| Moment | Default action |
|---|---|
| 6-12 months out | Page live with a news beat; small capsule first; 20 tags; Chinese store text |
| Before any demo | Playtest for feedback and creator access |
| Date known | Specific date 60+ days out; never slip inside the final 2 weeks |
| 3-4 weeks before your one Next Fest | Public demo or demo update; creator outreach |
| Next Fest | Only with ~2k+ wishlists; the last fest before launch |
| Launch | Weekday, US morning, 10-20% launch discount, own community for the first 10 reviews |
| 30+ days after | First 20%+ discount, ideally in a seasonal sale; visibility rounds for real updates |

Re-check before advising (volatile): Next Fest 2027 status, 2027 Discounts & Events changes, review times, Popular
Upcoming and Calendar behaviour.

<!-- Links -->
[v-assets]: https://partner.steamgames.com/doc/store/assets/standard
[v-rules]: https://partner.steamgames.com/doc/store/assets/rules
[v-desc]: https://partner.steamgames.com/doc/store/page/description
[v-trailer]: https://partner.steamgames.com/doc/store/trailer
[v-tags]: https://partner.steamgames.com/doc/store/tags
[v-cs]: https://partner.steamgames.com/doc/store/coming_soon
[v-rev]: https://partner.steamgames.com/doc/store/reviews
[v-ea]: https://partner.steamgames.com/doc/store/earlyaccess
[v-demo]: https://partner.steamgames.com/doc/store/application/demos
[v-play]: https://partner.steamgames.com/doc/features/playtest
[v-keys]: https://partner.steamgames.com/doc/features/keys
[v-ai]: https://partner.steamgames.com/doc/gettingstarted/contentsurvey
[v-vis]: https://partner.steamgames.com/doc/marketing/visibility
[v-cal]: https://partner.steamgames.com/doc/marketing/visibility/personalcalendar
[v-ur]: https://partner.steamgames.com/doc/marketing/visibility/update_rounds
[v-wl]: https://partner.steamgames.com/doc/marketing/wishlist
[v-disc]: https://partner.steamgames.com/doc/marketing/discounts
[v-dd]: https://partner.steamgames.com/doc/marketing/discounts/dailydeal
[v-events]: https://partner.steamgames.com/doc/marketing/upcoming_events
[v-nf]: https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest
[v-nf-cancel]: https://store.steampowered.com/news/group/4145017/view/696530069632320391
[vgc]: https://www.videogameschronicle.com/news/valve-has-cancelled-its-february-2027-steam-next-fest-so-it-can-take-time-to-improve-how-it-works/
[htmag-bench]: https://howtomarketagame.com/benchmarks/
[htmag-nf]: https://howtomarketagame.com/2025/03/26/archive-january-2026-benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/
[htmag-7k]: https://howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/
[htmag-cal]: https://howtomarketagame.com/2026/06/25/how-the-steam-personal-calendar-affects-your-launch/
[htmag-demo]: https://howtomarketagame.com/2024/07/31/what-steams-big-demo-update-means-for-your-marketing-strategy/
[htmag-day]: https://howtomarketagame.com/2023/02/14/whats-the-best-day-to-release-an-indie-game/
[htmag-infl]: https://howtomarketagame.com/2026/10/13/wishlist-inflation-is-real-but-they-are-still-important/
[htmag-old]: https://howtomarketagame.com/2025/01/27/do-wishlists-get-old/
[htmag-dq]: https://howtomarketagame.com/2025/02/19/what-is-the-post-launch-discovery-queue/
[htmag-busy]: https://howtomarketagame.com/2026/02/18/the-counterintuitive-advantage-of-launching-during-steams-busiest-event/
[gdco-wl24]: https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist
[gdco-cal]: https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging
[gdco-demo]: https://newsletter.gamediscover.co/p/why-timing-your-games-demo-release
[gdco-fol]: https://newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and
[gdr-oct]: https://gamedevreports.substack.com/p/how-to-market-a-game-first-results
[gdr-conv]: https://gamedevreports.substack.com/p/gamediscoverco-the-state-of-steam
[gm-update]: https://gamemarketing.substack.com/p/steam-just-released-an-update-that
[spa-capsule]: https://www.steampageanalyzer.com/blog/steam-capsule-design-guide
[spa-reviews]: https://www.steampageanalyzer.com/blog/steam-review-score-thresholds
[playio]: https://blog.playio.co/steam-trailer-wishlist-conversion
[trapster]: https://www.trapster.gg/blog/steam-personal-calendar
[heise]: https://www.heise.de/en/news/Valve-revamps-Steam-Store-layout-11244276.html
[gwo-fol]: https://gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier
[gd-pot]: https://www.gamedeveloper.com/business/when-steam-wishlists-don-t-convert-a-case-study
[speedrun]: https://speedrun.substack.com/p/works-in-progress-tips-steam-early-access
[automaton]: https://www.automaton-media.com/en/news/early-access-periods-should-ideally-be-around-six-months-research-suggests/
[stray]: https://strayspark.studio/blog/steam-ai-disclosure-rules-2026-indie-developer-guide
[pcg-ban]: https://www.pcgamer.com/valve-says-its-really-easy-to-spot-developers-manipulating-reviews-bans-them-all-the-time
