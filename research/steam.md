# Steam and the store side: research notes

Compiled 2026-12-09. Practical notes for an agent advising indie/AA developers.
Convention: every number or rule carries `[source, date]`. "Valve doc" = partner.steamgames.com (Steamworks docs
carry no publish dates; treat them as "current as fetched 2026-12-09"). Tags: **UNCERTAIN**, **CONTESTED**, **OLD**.

Research gap: the web-search budget ran out before Daily Deal and late-2026 Next Fest data could be cross-checked
further. Where only one secondary source exists, the note says so.

---

## 0. The five things that changed in 2025-2026 (read first)

1. **Popular Upcoming is no longer an indie tool.** Steam's home page refresh (beta from 2026-04-01, live 2026-06-04)
   retuned Popular Upcoming to "the most anticipated releases of the coming month." The old ~7k wishlist bar is gone.
   Reported new bar: ~80k-150k wishlists; Valve publishes no number. **CONTESTED/UNCERTAIN**.
   [gamemarketing.substack.com/p/steam-just-released-an-update-that, 2026-06-09];
   [steampageanalyzer.com/blog/steam-popular-upcoming-list, 2026-06];
   [howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/, archived 2026-06]
2. **The Personal Calendar is the new indie discovery surface.** Front page shows current week ±2 weeks; dedicated page
   shows 8 weeks. No wishlist minimum. Requires a Coming Soon page with a *specific* date.
   [partner.steamgames.com/doc/marketing/visibility/personalcalendar, fetched 2026-12-09]
3. **February 2027 Next Fest is cancelled** (announced 2026-11-30, citing a review backlog from a "substantial
   increase in games"). June 14-21, 2027 is still scheduled; Valve will update "early 2027"; no replacement fest.
   [videogameschronicle.com/news/valve-has-cancelled-its-february-2027-steam-next-fest..., 2026-12];
   [store.steampowered.com/news/group/4145017/view/696530069632320391, 2026-11-30];
   [partner.steamgames.com/doc/marketing/upcoming_events, fetched 2026-12-09]
4. **Daily Deal invitations are no longer being sent** (Discounts & Events section changing in 2027; Support request
   path retired). [partner.steamgames.com/doc/marketing/discounts/dailydeal, fetched 2026-12-09]
5. **Volume explosion.** Projected 2026 Steam releases ~29,300 (+41% vs 20,801 in 2025). Next Fest Oct 2026 had 7,240
   games vs 4,382 in June 2026 and 887 in June 2023. Build review currently up to 12 business days (normally 3-5).
   [gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-28];
   [trapster.gg/blog/steam-personal-calendar citing Steamworks announcement, 2026-11]

Implication for advice: plan for longer review queues, fewer "free" front-page slots, more reliance on personalization
(tags, real audience overlap) and on traffic you bring yourself.

---

## 1. Store page

### 1.1 Required graphical assets (Valve doc, fetched 2026-12-09)
Source: [partner.steamgames.com/doc/store/assets/standard]

| Asset | Size (px) | Where it shows |
|---|---|---|
| Header capsule | 920x430 | Top of store page, Recommended, Daily Deals |
| Small capsule | 462x174 (auto 184x69, 120x45) | Search, top sellers, new releases |
| Main capsule | 1232x706 | Front-page main carousel |
| Vertical capsule | 748x896 | Front page during seasonal sales, sale pages |
| Screenshots | min 1920x1080, 16:9; **at least 5** | Store page; >=4 should be "suitable for all ages" |
| Page background (optional) | 1438x810 | Auto-generated from last screenshot if missing |
| Library capsule | 600x900 | Library (per [steampageanalyzer.com/blog/steam-capsule-design-guide, checked 2026-09-15]) |

- Unflagged ("not all ages") screenshots can keep a game out of some placements. [assets/standard]
- Trailer is **no longer required** for page approval but still recommended (Zukowski, per
  [blog.playio.co/steam-trailer-wishlist-conversion, 2026-11]). **UNCERTAIN** (secondary).
  Next Fest requires at least one publicly visible base-game trailer (same source; Valve's Next Fest doc says trailer
  selection uses only public trailers).

### 1.2 Capsule rules (hard rules, Valve)
Source: [partner.steamgames.com/doc/store/assets/rules, rules effective 2022-09-01]
- Base capsules: only game artwork, game name, official subtitle.
- Banned on base capsules: review scores (any), award names/laurels, discount copy ("On Sale", "90% off"),
  calls to action ("Wishlist now", "Prepurchase"), promotion of other products (incl. sequels), other text.
- Event/update text only via **Artwork Overrides**: max 14 days, localized into all supported languages, only
  describing content available now ("Major Update now Live!"). No "Available Oct 4th".
- Library hero: no words. Library logo: logo only, transparent bg.
- Penalty: "may have limits to visibility" and ineligible for featuring in official sales/events.
- Small capsule: logo should nearly fill the frame and read at the smallest size; art need not match other capsules.
  [assets/standard]

### 1.3 Capsule craft (practitioner advice)
- Design the **small capsule first**; it is the highest-traffic capsule and renders down to 120x45.
  [steampageanalyzer.com/blog/steam-capsule-design-guide, updated 2026-09-15]
- **Genre signalling is the biggest capsule factor** in that audit: 23.6% of 373 audited pages had capsules that never
  said what kind of game it was; those scored median 59.5 vs 70.0. Self-selected sample, rubric-based, not CTR data.
  [same]
- "Cluttered/illegible" flag did *not* predict lower scores in that audit; prioritize genre read over polish. [same]
- Pages reusing the header as the small capsule (shrunk) scored worse on the capsule section (n=9, p=0.0018). [same]
- One focal point, strong value contrast (dark capsules vanish on Steam's dark UI), 0-3 words of text, art style that
  matches screenshots (no fake-AAA key art). [same]
- Tests: 1-second glance test ("what genre/mood?"), view at real thumbnail size, place in a grid beside competitors'
  capsules. [same]

### 1.4 Short description and "About this game"
Source: [partner.steamgames.com/doc/store/page/description, fetched 2026-12-09]
- Short description: plain text, "a few hundred characters" (Valve gives no hard number here; the editor field is
  commonly cited as 300 chars, **UNCERTAIN**). State genre + unique value proposition. No time-based text
  ("Now Available", "Prepurchase now").
- About section: short, skimmable, headers + bold; embedded GIFs allowed. Each image <5MB, all images <15MB total.
  Prefer textless images (text needs re-upload per language).
- **No links** in descriptions or graphical assets: no URLs, QR codes, "DOTA2 DOT COM" style text. Social/website
  links only via Basic Info link fields.
- No mimicking Steam UI (fake wishlist/buy buttons, fake price overlays, mock capsules).
- No referencing/advertising other Steam products in the description; use DLC / "More From" sections.
- Practical pattern (practitioner consensus, howtomarketagame/GameDiscoverCo): first line of short description =
  genre + hook + what you *do*; then 1-2 concrete differentiators. Avoid lore-first openings. **opinion**

### 1.5 Screenshots
Source: [partner.steamgames.com/doc/store/assets/standard]
- Gameplay only. No concept art, pre-rendered cinematic stills, awards, marketing copy, or text descriptions.
- Menus allowed only if a unique part of the game.
- Order matters: first screenshots are what show on hover/Discovery Queue; lead with the clearest shot of the core
  loop. **practitioner consensus**
- Misleading content: Pre-generated AI content is reviewed for "consistency with your marketing" (game must match its
  store page). [partner.steamgames.com/doc/gettingstarted/contentsurvey]

### 1.6 Trailers on the store page
Sources: [partner.steamgames.com/doc/store/trailer, fetched 2026-12-09]; [blog.playio.co/steam-trailer-wishlist-conversion, 2026-11]
- Specs: up to 1920x1080, 30 or 60 fps, 5,000+ Kbps, .mp4/.mov/.wmv, H.264 + AAC, 16:9 preferred.
- **First two valid trailers show before screenshots**; others after. (Two-trailer rule introduced ~May 2023 per
  PCGamesInsider, cited by Playio.)
- **Microtrailer**: 6-second loop auto-built (six 1-second clips) from the first visible trailer; not customizable;
  used on category hubs, sale pages, home page during seasonal sales. Means: the first trailer must read in any
  1-second slice. [Valve trailer doc; Playio]
- Valve: first trailer should be "primarily gameplay," player's perspective, HUD visible; viewers may give <10 seconds
  in the Discovery Queue and many watch muted. [Valve trailer doc]
- Autoplay: first trailer reportedly autoplays muted at top of page (default-on checkbox). **UNCERTAIN** (not in
  Valve docs; via Playio/Steam Page Analyzer). Home page (June 2026 redesign) plays micro-trailers on hover; users can
  switch to static screenshots. [heise.de/en/news/Valve-revamps-Steam-Store-layout-11244276.html, 2026-04]
- Trailers can be assigned per language and rated trailers geo-limited. Release is blocked while a trailer is still
  transcoding; re-uploading sends it to the back of the queue. [Playio citing Valve docs, 2026-11]

### 1.7 Tags
Source: [partner.steamgames.com/doc/store/tags, fetched 2026-12-09]
- Minimum 5 tags before launch; up to **20** recommended. Only top 20 shown and used for visibility; some filters use
  the first 15.
- Higher-ranked tags weigh more; **top 5 should describe the game clearly**.
- Similarity/"More Like This" uses top 20; overlap of many tags matters more than order; **rare tags weigh more than
  generic ones** ("Party-Based RPG" > "Action").
- Players can add tags; weight grows with player votes. Devs can remove tags (wizard or flag icon).
- Practical: pick tags that match the games your real audience plays (look at 5-10 comparable titles on SteamDB);
  don't spam broad tags. After June 2026, personalized surfaces (Calendar, recommendations) lean on tags even more.
  [gamemarketing.substack.com, 2026-06-09] **opinion + secondary**
- Language: Steam is more likely to show a game to users whose language it supports.
  [partner.steamgames.com/doc/marketing/visibility] Simplified Chinese ~33.6% vs English ~33% of users' primary
  language (Valve at Devcom Aug 2025, per [blog.playio.co, 2026-11]). Localizing the store page into Simplified
  Chinese is a cheap, high-leverage move. **secondary**

### 1.8 Coming Soon page timing
Sources: [partner.steamgames.com/doc/store/coming_soon]; [partner.steamgames.com/doc/marketing/wishlist]
- Must be live **at least 2 weeks** before release. Submit for review **at least 7 business days** before you want it
  live (expect longer: build review times up to 12 business days in Nov 2026 per Steamworks announcement cited by
  [trapster.gg/blog/steam-personal-calendar]).
- Valve: launch Coming Soon "as early as possible" so players can wishlist; only downside is confusing early
  wishlisters if the game changes a lot.
- Personal Calendar tip from Valve: set a specific date **at least 60 days out** to appear on the dedicated calendar
  page and **at least 3 weeks out** for the front-page module. [doc/marketing/visibility/personalcalendar]
- Benchmark: wishlists on the day a Coming Soon page launches: Bronze 23-68, Silver 79-441, Gold 134-1,575,
  Diamond 426-4,275 [howtomarketagame.com/benchmarks/, study Sept 2026]. A page launch alone is not a spike;
  pair it with an announcement beat (trailer, showcase, press).
- Typical weekly wishlists while Coming Soon: Bronze 0-40, Silver 15-120, Gold 100-700, Diamond 300-3,000
  [howtomarketagame.com/benchmarks/, study Aug 2022, **OLD**].
- Practitioner rule: page up 12+ months before launch for most indies (more festivals, more time to iterate capsule).
  **opinion** (Zukowski, long-standing advice; no single dated source fetched).

---

## 2. Wishlists

### 2.1 What they do (Valve's own framing)
- Wishlists trigger emails/push: at launch (EA or full), at EA→1.0, on discounts **>=20%** (must cover lowest-priced
  package, last >8 hours), and once per demo (manual button, within 2 weeks of demo release).
  [partner.steamgames.com/doc/marketing/wishlist]
- Frequency cap: no second email about the same app to a user within 2 weeks; emails held >1 week are dropped. [same]
- Valve contradicts itself on visibility: wishlist doc says wishlists "can be an important factor" in placement; the
  visibility doc says wishlists are mostly *not* an algorithmic factor except in places like Popular Upcoming.
  Purchases and active play are the strong signals; page traffic and conversion rate are **not** factors.
  [doc/marketing/wishlist vs doc/marketing/visibility, both fetched 2026-12-09] **CONTESTED within Valve docs**
- Personal Calendar: no minimum, but more wishlists raise odds; Valve checks wishlists come from valid accounts
  (bought/bot wishlists are discounted). [doc/marketing/visibility/personalcalendar]

### 2.2 Wishlist → sales conversion
| Metric | Value | Source |
|---|---|---|
| Median week-1 sales / launch wishlists, all games with GDCo hype >250 (Aug-Oct 2024) | **10.5%**; 25th pct 4.8%; 10th pct 1.9% | [newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist, 2024-12-03] |
| Implied month-1 median | ~13-14% (GDCo predictor uses 20%) | same |
| Dev survey, games launching >10k wishlists | median 17% by end of week 1 | same, survey Apr 2024 |
| Median for games >25k wishlists (Dec 2025 report) | 0.15x; 0.10x for games priced >$10 | GameDiscoverCo Dec 2025 report via [gam3s.gg/news/what-the-data-says-about-wishlist-conversion] **secondary** |
| Week-1 conversion by wishlists at launch (medians) | <5k: 15%; 5k-40k: 20%; 40k-100k: 23%; 100k+: 25% | [howtomarketagame.com/benchmarks/, Carless study June 2020, **OLD**] |
| Gamalytic median week-1 | 22% (17% if <500-copy games kept in) | [gamalytic.com/blog/exploring-steam-wishlist-sale-ratio] date unknown |

- Planning range: assume **~10-20% of launch wishlists in week 1**, lower for >$10 games and for wishlists gained
  from giveaways/festival spam. Conversion has been trending down as festival participation inflates wishlists
  ("wishlist inflation"). [gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-28]
- Wishlist deletes run ~9-13% [howtomarketagame.com/benchmarks/, study Sept 2022, **OLD**].
- Wishlist quality matters more than count: low-quality wishlists gathered to hit thresholds rarely convert.
  [gamemarketing.substack.com, 2026-06-09]

### 2.3 What counts as a "good" launch (wishlists at launch)
- Zukowski tiers, updated June 2026: Bronze 5,000 / Silver 8,000 / Gold 50,000 / Diamond 90,000.
  [howtomarketagame.com/benchmarks/, updated 2026-06]
- The old "7,000 minimum" target was tied to Popular Upcoming and is **archived/out of date** since June 2026.
  [howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/]
- Old decision rule (still useful logic): if ~3k wishlists after ~6 months of real effort, ship and save money for the
  next game rather than buying ads. [same, archived]
- Personal Calendar: Zukowski estimates a game starts appearing around 8k-30k wishlists and can then bring
  ~300-3,000 wishlists/day; Valve says no minimum. **UNCERTAIN** (via [tech-insider.org/steam-store-redesign-2026/] and
  [games.gg/news/steam-popular-upcoming-wishlist-guide/], 2026). Counter-data: GameDiscoverCo reported a ~1,000-wishlist
  horror game doubling in two days and a 65k game going to 163k around launch after the redesign.
  [newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging, 2026-06-19]

### 2.4 Followers vs wishlists
- Followers are public (SteamDB); wishlists are private. Multiplier wishlists ≈ followers × **~10-12** pre-launch.
  2021 survey: median 9.6x (range 5-14x, n=113); June 2023: median 12x (range 7-20x).
  [newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and; gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier, 2023-06-22] **OLD**
- Ratio breaks down after release and is inflated by festivals/showcases. [same]
- Example of drift: Calendar-driven run-up added ~100k wishlists vs only ~1,900 followers (multiplier >50x).
  [newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging, 2026-06-19] → the 10x rule is
  unreliable post-June 2026 for Calendar-heavy games. **CONTESTED**

### 2.5 What drives wishlists (ranked by practitioner consensus)
- Streamers/YouTubers playing a demo or preview build; viral short-form video; Steam festivals (Next Fest, themed
  fests); showcases; Reddit posts in genre subs; press is weakest per wishlist. **opinion** (Zukowski/GameDiscoverCo
  recurring theme; not a single dated dataset)
- Paid ads: ~1 wishlist per $1 cited as a rough ceiling in Zukowski's older guidance.
  [howtomarketagame.com/2026/06/25/archive..., archived] **OLD/UNCERTAIN**
- Festivals: ~1,000-3,000 wishlists each for a typical indie (same archived source). **OLD**

---

## 3. Steam Next Fest

### 3.1 Eligibility and timeline (Valve)
Source: [partner.steamgames.com/doc/marketing/upcoming_events/nextfest, fetched 2026-12-09]
- **Once per game, ever.** No re-entry with a new edition. Base game page public; public demo by fest start; game
  must not release before the fest ends (EA/F2P launch counts as release). Prologues/short versions of released games
  not allowed. No rule on demo length.
- Register from the base game (not the demo); pick 1-2 categories; tags must be accurate (affects placement).
- Timeline relative to start: −5 weeks Developer Preview + demo build review deadline for Press Preview;
  −3 weeks build review deadline for being live at start; −11 days Press Preview; −4 days fest trailer; +7 days end.
- Valve tips: release demo at least 30 min before start (earlier is fine); keep demo up after; **don't run a Playtest
  during Next Fest**; first days of placement are randomized, then personalized by play behavior; check Developer
  Preview page and adjust tags.
- Schedule: normally Feb / June / Oct. **Feb 2027 cancelled**; next is June 14-21, 2027. [doc/marketing/upcoming_events]

### 3.2 Typical gains
Feb 2025 survey (n=208 of 2,244 games) [howtomarketagame.com/2025/03/26/archive-january-2026-benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/, 2025-03-26]:

| Wishlists before | Median gained | 30th-70th pct | Median % increase |
|---|---|---|---|
| 0-999 | 462 | 303-720 | 150% |
| 1k-9.9k | 1,513 | 962-2,359 | 45% |
| 10k-99.9k | 6,360 | 3,415-8,745 | 28% |
| 100k+ | 23,731 | 12,919-35,112 | 13% |

- **Tier in = tier out**: Next Fest amplifies existing momentum; lift appears to start ~2,000 pre-fest wishlists.
  No game under 1k reached 10k+. [same]
- Most wishlists come from people who never play the demo (68-88% depending on tier). [same]
- Separate demo page vs main page: no clear performance difference; separate page lets the demo collect reviews. [same]
- Algorithm boosts everyone days 1-2, trims some by day 3. [same]
- Current tiers of wishlists gained during Next Fest: Bronze 0-999, Silver 1k-6,999, Gold 7k-9,999, Diamond 10k+.
  [howtomarketagame.com/benchmarks/, study Feb 2026]
- Oct 2026: 7,240 entrants; top-25 demos (by CCU) had median 5,519 followers the day before; the long tail
  (6,942 games) had median **15 followers**. Top-25 demos went live ~18.8 days before the fest on average.
  [gamedevreports.substack.com/p/how-to-market-a-game-first-results, 2026-10-28]
- Median wishlist gain of the top-10 games fell from +143k (June 2026) to +80k (Oct 2026). **secondary** (GameDiscoverCo
  via [ziva.sh/blogs/steam-next-fest-2026] summary; not verified against original)

### 3.3 Strategy
- Use your **last Next Fest before launch**; don't launch a demo *with* Next Fest; launching immediately after is
  not advised, launching a few weeks later "does ok." [howtomarketagame.com archive, 2025-03-26]
- Release/update the demo **3-4 weeks before** the fest to get press/creator attention before inboxes flood; plan two
  demo beats (quiet period + fest). [newsletter.gamediscover.co/p/why-timing-your-games-demo-release, 2025-05-23]
- Before: polish first 5-10 minutes of demo, accurate tags/categories, current trailer as first public trailer, outreach
  to creators 2-4 weeks ahead, prepare a fest livestream (optional, test it). During: watch reviews/feedback, patch
  fast, post update events. After: keep demo live; publish a "thanks + what's next" event.
  [Valve nextfest doc; GameDiscoverCo 2025-05-23]
- With Feb 2027 cancelled, games planning a Q1-Q2 2027 launch must either push to June 2027 (and not release before
  it ends) or launch without Next Fest. [Valve, 2026-11-30]

---

## 4. Festivals, events, sales and visibility tools

### 4.1 Event types (Valve)
Source: [partner.steamgames.com/doc/marketing/upcoming_events, fetched 2026-12-09]
- **Seasonal sales**: 4/year; game must be released ≥30 days before start; exempt from the 30-day discount cooldown.
  Winter Sale 2026: Dec 17, 2026 - Jan 4, 2027. Spring 2027: Mar 18-25. Summer 2027: Jun 24 - Jul 8.
- **Themed fests**: opt-in via links; discounted games prioritized, but free games, Coming Soon games, and games with
  demos can participate. 2027 list includes Desktop Companion (Jan 14-18), Shop Keeper (Jan 25-Feb 1), Couch Co-Op
  (Feb 8-15, local co-op required), Rhythm (Mar 8-15), Racing (Apr 12-19), Fighting (Apr 26-May 3), RTS (May 10-17), etc.
  → Unreleased games: themed fests are a free wishlist beat; check genre fit and register early.
- **Black Friday** (no official fest; normal cooldown applies): Nov 26-30, 2026.
- Third-party festivals (curated digital events) also get Steam event pages; value varies widely. **opinion**

### 4.2 Discount rules (Valve)
Source: [partner.steamgames.com/doc/marketing/discounts, fetched 2026-12-09]
- No discount for **30 days after release** (incl. EA), except a pre-configured **launch discount**.
- Launch discount: **10-40%** (Valve suggests 10-15%), runs 7-14 days from release, ends 10am PT, must be set up on the
  app landing page before release.
- Standard discounts: 10-95%, 1-14 days.
- **30-day cooldown** between discounts (was 28 days before 2023-01-01). Seasonal sales exempt from it.
- Any price increase (any currency) → 30-day discount ban, no exceptions. Price decreases don't trigger it.
- **≥20% discount** triggers wishlist emails (subject to 2-week email cap).
- Daily Deals: invites suspended (see §0). Historically: needed revenue momentum (tens of thousands of $/month), not
  for games <2-3 months old or first discounts, ~1 curated promo/year, deal ≥ your best previous discount, 24h
  front-page + 7-14 day discount. [partner.steamgames.com/doc/marketing/discounts/dailydeal]

### 4.3 Visibility surfaces
Source: [partner.steamgames.com/doc/marketing/visibility, fetched 2026-12-09] unless noted
- New releases queue prioritizes titles with fewest views since release; New & Trending (renamed **Popular New
  Releases** per [gamemarketing.substack.com, 2026-06-09]) is performance-based and can end fast in busy weeks.
- Discovery Queue share of impressions in 10 days after launch: Bronze 22k (54% of traffic) … Diamond 665k (32%).
  [howtomarketagame.com/benchmarks/, study Feb 2025]
- Review score: Mixed or above (≥40%) is not an algorithmic factor; below 40% (Mostly Negative) makes featuring less
  likely and also suppresses Calendar recommendations.
- Visibility cannot be bought. "We don't sell placement on the Steam Personal Calendar, or anywhere else on Steam."
  [Valve announcement Oct 2026, quoted by trapster.gg]
- **Personal Calendar** details [doc/marketing/visibility/personalcalendar]:
  - Collaborative filtering on owned games, playtime, achievements; shows games similar players wishlisted.
  - Needs Coming Soon page + specific visible date; games/software only (not demos); DLC only for base-game owners.
  - Shows Mon-Fri; weekend releases appear Monday.
  - **Delaying >24h inside the final 2 weeks removes the game from the calendar until release.** Moving earlier is fine.
  - Timeline: Labs experiment Oct 2025 [alternativeto.net/news/2025/10/..., 2025-10-23]; front page June 2026;
    full store feature Oct 2026 [trapster.gg, per Valve announcement]. **date of full release is single-source**
- **Update Visibility Rounds** [partner.steamgames.com/doc/marketing/visibility/update_rounds]:
  - Front-page "Recently Updated" slot for owners and wishlisters; needs a community announcement from the last
    30 days; round lasts up to 30 days or 1M impressions.
  - Start only after launch visibility ends (EA: wait 2 weeks).
  - **CONTESTED**: update_rounds page says 5 rounds per product (shared EA + 1.0; more for well-selling games); the
    general visibility page says no limit. Treat as limited; spend on real major updates.
  - Rounds usually don't show during seasonal sales but those days still count.

---

## 5. Demos and Playtests

### 5.1 Demo mechanics (Valve)
Source: [partner.steamgames.com/doc/store/application/demos, fetched 2026-12-09]
- Separate App ID linked to the base game. Optional separate demo store page (needs trailer + 5 demo screenshots;
  capsules must indicate "demo"). Separate page enables **demo reviews**. No community hub.
- Base page: sidebar link or prominent green box; must republish base page after demo release for button to appear.
- One wishlist/follower notification per demo, within 2 weeks of first playable release; 2-week cooldown per App ID.
- "First available as playable" date is permanent. Demos can reach New & Trending; they are not in Discovery Queue.
  [howtomarketagame.com/2024/07/31/what-steams-big-demo-update-means-for-your-marketing-strategy/, 2024-07-31]
- Valve tips: demo quality = real game quality; disable achievements in demo, carry saves via shared Steam Cloud;
  link to store page via overlay at the end.

### 5.2 When and how long
- Don't release the demo at announce: the one-time notification is wasted on a small wishlist base. Launch a demo
  Coming Soon page early; release when wishlists + creator coverage + a festival can land together.
  [howtomarketagame.com, 2024-07-31]
- Demo median playtime benchmark: Bronze 7 min, Silver 18, Gold 38, Diamond 65.
  [howtomarketagame.com/benchmarks/, no study date] Long, replayable demos correlate with top results (correlation,
  not proof).
- Always-on updated demos can be a growth engine: Half Sword's April 2025 demo patch had >1M downloads that month;
  Backpack Battles ran a demo ~9 months pre-launch (peak 18,960 CCU).
  [newsletter.gamediscover.co/p/why-timing-your-games-demo-release, 2025-05-23]
- Postmortem caution: making a demo page public only 1 week before launch barely moved wishlists (single dev,
  2025). [gamedevsjourney.substack.com/p/lessons-and-stats-from-my-demo-launch, 2025-04] anecdote
- Separate app vs on-page: no measurable difference in Next Fest results; separate page recommended for reviews.
  [howtomarketagame.com archive, 2025-03-26]

### 5.3 Playtest feature (Valve)
Source: [partner.steamgames.com/doc/features/playtest, fetched 2026-12-09]
- Child App ID; sign-up button on main store page; limited (batches, random, country filters) or open sign-up;
  experimental friend invites (1-3 friends, 30-day friendship).
- Free; cannot charge, sell access, or put Playtest keys in paid bundles. Not confidential (no NDA).
- Playtest does **not** trigger the demo wishlist notification, so it's a good pre-demo test and streamer-access tool.
  [howtomarketagame.com, 2024-07-31]
- Keys: >~50k Playtest keys treated as open beta, case by case.

---

## 6. Launch timing and Early Access

### 6.1 Day/time
- No rigorous public day-of-week dataset. Claims conflict: Thursday (vendor estimates, SteamData Apr 2026),
  Tuesday (Steam Page Analyzer), Monday/Friday (Zukowski musings). Zukowski's view: day matters less than indies
  think. [howtomarketagame.com/2023/02/14/whats-the-best-day-to-release-an-indie-game/, 2023-02-14] **CONTESTED**
- Calendar shows Mon-Fri only; weekend releases are shown Monday → avoid weekend dates.
  [doc/marketing/visibility/personalcalendar]
- Most Steam games launch ~6-10am US Pacific (GameDiscoverCo, via search summary). Launch discounts end 10am PT.
  [doc/marketing/discounts]
- Practical checklist (opinion): avoid launch weeks of big games in your genre (check SteamDB upcoming/calendar),
  avoid Steam seasonal sales and the week before them, avoid Next Fest week, set date ≥60 days out and don't slip
  inside the last 2 weeks.

### 6.2 Early Access vs 1.0
Source: [partner.steamgames.com/doc/store/earlyaccess, fetched 2026-12-09]
- Rules: no specific promises about future features/dates; sell on current state; EA price no higher than elsewhere;
  no permanent EA discount; Steam sale must not lag other stores; third-party EA key sales must carry EA branding.
- Wishlisters get an email at EA launch **and** again at 1.0. EA titles don't get full launch visibility until 1.0.
- Store page shows a stale notice after 12 months without a build/update event.
- Data: GameDiscoverCo (2025, 45 EA graduates): only 20% earned more post-1.0 than in their first EA month; median
  1.0 launch month = 40% of median first EA month revenue. → **EA launch is the big launch; market it like one.**
  [via gameworldobserver.com / speedrun.substack.com/p/works-in-progress-tips-steam-early-access, 2025] **secondary**
- Newzoo (2025): EA periods of 4-9 months showed stronger new-player growth at 1.0.
  [automaton-media.com/en/news/early-access-periods-should-ideally-be-around-six-months-research-suggests/, 2025]
- Price increase at 1.0 blocks a 1.0 launch discount for 30 days. [doc/store/earlyaccess]

---

## 7. Trailer anatomy

Sources: [partner.steamgames.com/doc/store/trailer]; [blog.playio.co/steam-trailer-wishlist-conversion, 2026-11];
[gameworldobserver.com/2022/09/22/common-game-trailer-mistkaes-indie-developers-steam, 2022 **OLD but stable**]
- **First 5 seconds: gameplay.** No studio logos, no publisher splash, no slow lore. Viewers scrub away if gameplay
  hasn't appeared by ~30s; aim for gameplay inside 10-15s, ideally frame 1. (Lieu, Zukowski Mar 2025, Carless 2022:
  practitioner consensus, not measured data.)
- Establish **what the game is** (genre, verb, goal) before selling world/story/vibe (Lieu).
- Store-page trailer #1 = gameplay trailer; cinematic/story trailer goes second if at all. Must work **muted**
  (on-screen verbs/captions minimal, readable at small size) and survive 1-second microtrailer slices.
- Length: ~60-90s for the main trailer; Zukowski (Sept 2025) says ~1 minute and longer showcase cuts didn't perform
  better; Lieu: 90-180s max, shorter if variety is thin; 30s is fine to get a Coming Soon page live.
  [Playio summary, 2026-11] **CONTESTED range**
- Common mistakes: logo-first opens, long crossfades, footage of the player taking damage/dying (unless it's the
  point), repetitive clips, music that fights the pacing, no clear core loop, ending without a wishlist CTA/date card.
  [gameworldobserver 2022; Lieu]
- Process tips: cut to music; capture many takes of each action; HUD visible (Valve).
- Release date/CTA card at the end ("Wishlist on Steam") is allowed in trailers (unlike capsules). **practitioner
  norm**
- No public large-scale data links trailer structure to wishlist conversion. [Playio, 2026-11]

---

## 8. Post-launch

### 8.1 Review score labels (community-documented; Valve does not publish the table)
Sources: [steampageanalyzer.com/blog/steam-review-score-thresholds, 2026]; [kwalee.com/blog/best-indie-game-2024, 2024]
| Label | % positive | Min reviews |
|---|---|---|
| Overwhelmingly Positive | 95-100% | 500 |
| Very Positive | 80-100% (80-94% at 500+) | 50 |
| Positive | 80-100% | 10 |
| Mostly Positive | 70-79% | 10 |
| Mixed | 40-69% | 10 |
| Mostly Negative | 20-39% | 10 |
| (Very/Overwhelmingly) Negative | 0-19% | 10/50/500 |
- Fewer than 10 counted reviews → no label ("N user reviews"). **UNCERTAIN** (community-documented, consistent).
- Only reviews from accounts that **bought on Steam** count toward the score; key activations, free weekends, Family
  Sharing reviews are visible but don't count. Scores shown for last 30 days and lifetime.
  [partner.steamgames.com/doc/store/reviews]
- Implication: press/creator keys don't help hit the 10-review threshold; launch-week buyers do.
- Boxleiter-style estimate: ~30 sales per review (2020-2021 medians 31; range 20-55).
  [howtomarketagame.com/benchmarks/, VG Insights Jun 2021 / Carless Aug 2020, **OLD**]

### 8.2 Responding to reviews (Valve)
Source: [partner.steamgames.com/doc/store/reviews]
- Use "Write Official Developer Response." Not required to answer every review. Don't argue or refute opinions
  (draws attention). Good uses: acknowledge bugs, say a fix is live, point to settings/support.
- Review bombs: flagged as off-topic; Valve can exclude the abnormal period; contact Partner Support. They usually
  calm within days. (Doc is internally inconsistent on whether off-topic reviews count.)

### 8.3 Updates
- Ship an early patch fast (launch-week bug fixes visibly answered in negative reviews), then content updates paced
  with Update Visibility Rounds (§4.3), seasonal sales, and discounts ≥20% for wishlist emails.
- DLC uses the base game's visibility rounds. [doc/marketing/visibility]
- DLC attach rate benchmarks (Mar 2026) vary wildly (1.5%-40%). [howtomarketagame.com/benchmarks/] low signal.

---

## 9. Steam rules that bite marketers

### 9.1 Reviews
Source: [partner.steamgames.com/doc/store/reviews, fetched 2026-12-09]
- Don't manipulate reviews. Don't offer games, DLC, money, or any reward for reviews (press/creator copies for
  coverage are fine). **Don't prompt for reviews from inside the game.** Reviewers must disclose free copies.
- Valve says it bans developers for review manipulation "all the time" and finds it "really easy to spot."
  [pcgamer.com/valve-says-its-really-easy-to-spot-developers-manipulating-reviews-bans-them-all-the-time]
- Key-activated reviews stopped counting toward scores in 2016 to curb incentivized reviews.
  [pcgamer.com/steams-review-system-is-changing-to-combat-abuse, 2016] **OLD but still in force**
- Grey zone: asking for reviews via social/Discord/newsletter is common practice; tying it to *any* reward
  (giveaway entry, in-game item) is not allowed. In-game "review us" prompts are explicitly banned.

### 9.2 Keys
Source: [partner.steamgames.com/doc/features/keys, fetched 2026-12-09]
- "Treat keys like cash." Default release keys: up to 5,000 at launch; more case by case. First-time devs wait 3 weeks
  after AppID creation.
- Selling keys elsewhere: Steam customers must not get a worse deal; comparable discounts within a reasonable time;
  pre-purchase keys unlock at Steam launch. Disproportionate key requests vs Steam sales get rejected.
- Free key giveaways only if Steam users get the same deal, **except promotional giveaways under 100 keys**.
- Release State Override (beta/press) keys and Dev Comp keys must never be sold/given to customers.
- Beware fake journalists/"storefronts" requesting keys for grey-market resale; verify creators (check channel
  email matches, use a key distribution platform or Curator Connect). Don't ban keys legitimately sold to customers.
- Crowdfunding keys: only with confirmed Steam distribution, campaigns ≤30 days (no ongoing late pledges).

### 9.3 AI content disclosure
- Content Survey requires disclosing AI used for **pre-generated** content that ships and players consume (art, sound,
  narrative, localization) and **live-generated** content (plus guardrails). Efficiency-only dev tools are not the
  focus. Live-generated AI adult sexual content not allowed.
  [partner.steamgames.com/doc/gettingstarted/contentsurvey, fetched 2026-12-09]
- Jan 2026 rewrite (reported 16-17 Jan): narrowed to player-facing content; reportedly includes store page/marketing
  assets. **UNCERTAIN** (secondary: [strayspark.studio/blog/steam-ai-disclosure-rules-2026-indie-developer-guide], 2026).
- Disclosure is visible on the store page and is a filterable signal for many players. Share of releases disclosing
  AI: ~50% in Oct 2026 (third-party counts) [dexerto.com/gaming/almost-half-of-all-new-steam-games-use-ai-now-3423933/,
  2026-11]; at Oct 2026 Next Fest 34.6% of games disclosed, but only 2 of the top 25 (8%).
  [gamedevreports.substack.com, 2026-10-28] Correlation only; still, AI-forward key art is a perception risk.
- Marketing must match the game (Valve reviews consistency with marketing). Using AI capsule art that doesn't match
  in-game art is both a disclosure and a "misleading" risk.

### 9.4 Store page content (recap)
- No links in description/assets; no Steam UI mimicry; no cross-promoting other Steam products in description
  [doc/store/page/description].
- Capsules: no review scores, laurels, CTAs, discount text [doc/store/assets/rules].
- Screenshots: gameplay only, no marketing text or awards; accolades go in the dedicated Accolades field
  [doc/store/assets/standard].
- EA: no promises about future features [doc/store/earlyaccess].
- Playtests: no paid access [doc/features/playtest].
- Visibility cannot be bought; anyone selling "Steam featuring" is lying [doc/marketing/visibility].
- Bought/bot wishlists: Valve checks wishlist validity for Calendar [doc/marketing/visibility/personalcalendar];
  practitioners warn they're worthless or harmful. Not explicitly banned in fetched docs. **UNCERTAIN on enforcement**

---

## 10. Quick decision rules for an agent

- Store page live ≥6-12 months pre-launch; specific date set ≥60 days out once confident; never slip inside final
  2 weeks (Calendar removal).
- Small capsule first; genre readable in 1 second; logo nearly fills small capsule; no text but the title.
- Trailer #1 = 60-90s gameplay, gameplay at second 0, works muted.
- 20 tags, top 5 = precise subgenre + defining mechanics; mirror comparable games' tags.
- Demo: Playtest first (no notification burn), public demo 3-4+ weeks before your one Next Fest, keep it live, patch it.
- Next Fest: the last one before launch; enter with ≥2k wishlists; don't launch the week after.
- Launch discount 10-20%; plan the first post-launch discount ≥30 days later and ≥20% to trigger wishlist emails.
- Get to 10 Steam-purchased reviews fast via your own community (no rewards, no in-game prompts).
- Use Update Visibility Rounds only with real updates; assume they're limited (5).
- Re-check: Next Fest 2027 status, Daily Deal program changes (2027), review-time backlog, Popular Upcoming behavior.

## Sources (primary first)
- https://partner.steamgames.com/doc/store/assets/standard
- https://partner.steamgames.com/doc/store/assets/rules
- https://partner.steamgames.com/doc/store/page/description
- https://partner.steamgames.com/doc/store/trailer
- https://partner.steamgames.com/doc/store/tags
- https://partner.steamgames.com/doc/store/coming_soon
- https://partner.steamgames.com/doc/store/reviews
- https://partner.steamgames.com/doc/store/earlyaccess
- https://partner.steamgames.com/doc/store/application/demos
- https://partner.steamgames.com/doc/features/playtest
- https://partner.steamgames.com/doc/features/keys
- https://partner.steamgames.com/doc/gettingstarted/contentsurvey
- https://partner.steamgames.com/doc/marketing/visibility
- https://partner.steamgames.com/doc/marketing/visibility/personalcalendar
- https://partner.steamgames.com/doc/marketing/visibility/update_rounds
- https://partner.steamgames.com/doc/marketing/wishlist
- https://partner.steamgames.com/doc/marketing/discounts
- https://partner.steamgames.com/doc/marketing/discounts/dailydeal
- https://partner.steamgames.com/doc/marketing/upcoming_events
- https://partner.steamgames.com/doc/marketing/upcoming_events/nextfest
- https://store.steampowered.com/news/group/4145017/view/696530069632320391 (Feb 2027 Next Fest update, 2026-11-30)
- https://www.videogameschronicle.com/news/valve-has-cancelled-its-february-2027-steam-next-fest-so-it-can-take-time-to-improve-how-it-works/
- https://howtomarketagame.com/benchmarks/
- https://howtomarketagame.com/2025/03/26/archive-january-2026-benchmarks-how-many-wishlists-can-i-get-from-steam-next-fest/
- https://howtomarketagame.com/2026/06/25/archive-how-many-wishlists-should-i-have-when-i-launch-my-game/
- https://howtomarketagame.com/2024/07/31/what-steams-big-demo-update-means-for-your-marketing-strategy/
- https://howtomarketagame.com/2023/02/14/whats-the-best-day-to-release-an-indie-game/
- https://newsletter.gamediscover.co/p/revealed-new-data-on-steam-wishlist
- https://newsletter.gamediscover.co/p/how-steams-personal-calendar-is-supercharging
- https://newsletter.gamediscover.co/p/why-timing-your-games-demo-release
- https://newsletter.gamediscover.co/p/deep-dive-how-steam-followers-and
- https://gamedevreports.substack.com/p/how-to-market-a-game-first-results
- https://gamemarketing.substack.com/p/steam-just-released-an-update-that
- https://www.steampageanalyzer.com/blog/steam-capsule-design-guide
- https://www.steampageanalyzer.com/blog/steam-popular-upcoming-list
- https://www.steampageanalyzer.com/blog/steam-review-score-thresholds
- https://blog.playio.co/steam-trailer-wishlist-conversion
- https://www.trapster.gg/blog/steam-personal-calendar
- https://www.alternativeto.net/news/2025/10/steam-launches-a-new-personal-calendar-tool-for-personalized-game-release-recommendations/
- https://www.heise.de/en/news/Valve-revamps-Steam-Store-layout-11244276.html
- https://gameworldobserver.com/2022/09/22/common-game-trailer-mistkaes-indie-developers-steam
- https://gameworldobserver.com/2023/06/22/how-to-count-wishlists-steam-followers-multiplier
- https://www.pcgamer.com/valve-says-its-really-easy-to-spot-developers-manipulating-reviews-bans-them-all-the-time
- https://www.automaton-media.com/en/news/early-access-periods-should-ideally-be-around-six-months-research-suggests/
- https://www.dexerto.com/gaming/almost-half-of-all-new-steam-games-use-ai-now-3423933/
