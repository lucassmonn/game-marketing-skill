# Communities, social platforms, creators and press: research notes

Compiled 2026-12-09 for the `game-marketing` skill. Scope: Reddit, X/Bluesky/Threads/Mastodon,
YouTube devlogs and Twitch, Discord, creator outreach, press outreach, newsletters and Steam
announcements, community management, ethics and law.

Conventions:
- Every number or rule has a source URL and the source's date (or "undated").
- **[ANECDOTE]** means one developer's self-reported result. **[CONTESTED]** means sources disagree.
  **[VENDOR]** means the source sells a tool or service in that space.
- Subreddit rules change without notice. Reddit's own pages could not be fetched (reddit.com blocks
  automated fetches), so per-sub rules below are second-hand. The skill must tell users to read the
  sidebar and pinned posts on the day they post.
- Research gaps are listed at the end. The web search quota ran out before the last few checks.

---

## 0. The big picture: what actually moves wishlists

- Steam's own traffic (Discovery Queue, tag pages, trending lists) is the main driver. Outside
  channels matter mostly because they *trigger* Steam's algorithm. Chris Zukowski: Twitter drove
  "just 0.08%–1.78% of the total traffic a game gets" across past clients and friendly devs, in both
  quiet and launch months. Source: https://howtomarketagame.com/2023/07/10/where-visibility-comes-from/
  (2023-07-10). [ANECDOTE: informal sample, but widely cited]
- Laysara's viral Reddit post: Discovery Queue was the top traffic source *after* the post, ahead of
  direct Reddit traffic. https://howtomarketagame.com/2022/01/10/how-a-two-person-team-earned-11000-wishlists-with-one-reddit-post/ (2022-01-10)
- Order of impact the sources point to, roughly: creators (YouTube/Twitch/short video) > a viral
  Reddit post or clip > niche press > mainstream press > text social media. This is a synthesis of the
  sources below, not a measured ranking. [CONTESTED in the details, consistent in direction]
- Harvest Shadows (220k wishlists in 3 months): creators drove "the vast majority" of wishlists, mostly
  after finding the demo on Steam's free trending tab. Cold emails to creators had "little effect";
  showcase slot + IGN trailer (290k views) triggered Discovery Queue spikes of 11,010 and 5,322
  wishlists/day. https://howtomarketagame.com/2024/11/18/how-we-harvest-shadows-220000-wishlists-in-3-months/ (2024-11-18) [ANECDOTE]
- DREADMOOR (~200k wishlists): closed playtest +4,000/week; IGN Fan Fest + creators + press +44,000 in
  a month; TikTok/Reels +13,000 in a week; IndieGameJoe creator repost across X/FB/IG/TikTok/YT gave
  10,000 day one and 25,000+ in a week; an unannounced repost by Indie Games Hub on YouTube +17,000 in
  a week. https://gameworldobserver.com/2026/05/21/case-study-how-dreadmoor-reached-200000-wishlists-and-where-they-came-from (2026-05-21) [ANECDOTE]
- GameDiscoverCo player survey (via secondary summary): short-form video was the most-cited discovery
  channel (37.5%); Reddit/forums and text social (X, Bluesky) about 27.5% each. Source is a sponsored
  summary, original not verified: https://gamedevreports.substack.com/p/gamediscoverco-how-players-of-different (undated in fetch) [CONTESTED: secondary]

Implication for the skill: treat community/social work as (a) a trigger for Steam's algorithm,
(b) a way to reach creators and press who then amplify, and (c) an owned audience (email, Discord,
Steam followers) for launch-day conversion. Do not promise wishlists from posting volume alone.

---

## 1. Reddit

### 1.1 Sitewide norms

- Official content policy bans "spamming, vote manipulation, ban evasion, or subscriber fraud" and
  asks users to "post authentic content into communities where you have a personal interest."
  Archived copy: https://webarchive.library.unt.edu/web/20201218091247/https://www.reddit.com/help/contentpolicy (archived 2020-12-18; current wording may differ)
- Vote manipulation explicitly covers coordinated voting "with an organized group of people (or bots)."
  Mirror of Reddit help article "Disrupting Communities": https://kelaenderkoe.pages.dev/patterns-https-support.reddithelp.com/hc/articles/360043066412 (undated mirror)
  -> Never ask Discord members or friends to upvote a post. That is coordinated voting.
- Reddiquette principle often quoted: it is fine to be "a redditor with a website," not "a website with
  a Reddit account." Primary page could not be fetched (403). [Unverified wording]
- The "9:1" or "10:1" ratio: Reddit's old official 10:1 self-promo guideline was retired years ago;
  its spirit lives on in subreddit rules and mod judgment.
  https://www.steampageanalyzer.com/blog/reddit-indie-game-marketing (2026-09-07). Several marketing
  blogs still call 9:1 "official." [CONTESTED: treat as a community norm, not a sitewide rule]
- Practical version: Laysara's dev commented only for the first 1–2 weeks, then made ~11 non-promo posts
  (gamedev thoughts, Rocket League clips, pet photos) over several weeks before the first game post,
  to stay near a 10% promo ratio. Account was ~2 months old.
  https://howtomarketagame.com/2022/01/10/how-a-two-person-team-earned-11000-wishlists-with-one-reddit-post/ (2022-01-10)
- Steam Page Analyzer suggests keeping promotion "well under a quarter" of activity (2026-09-07, URL above). [opinion]
- Common subreddit minimums: ~20 karma and an account at least a week old.
  https://impress.games/blog/how-to-promote-your-indie-game-on-reddit (2024-08-28) [VENDOR]

### 1.2 Bans, removals, shadowbans

- Shadowban = account flagged for spam/inauthentic activity, usually with no notice; sitewide and
  indefinite until appealed. Temporary suspension is the most common first penalty. Appeals via
  Reddit's appeal form if you were notified. https://www.auditsocials.com/blog/reddit-ban-suspension-policy-2026-shadowban-appeal-guide (2026) [third-party, unverified against Reddit]
- Ban evasion with a second account can lead to a sitewide suspension; Reddit links accounts by IP,
  device and behavior (third-party claim, same source). [unverified]
- Scale: Reddit transparency data showed ~2.5M admin sanctions for content manipulation in one quarter
  of 2023 and ~301k for ban evasion (per search summary of Reddit transparency report, H2 2023).
- Causes of dead accounts listed by Steam Page Analyzer (2026-09-07): vote manipulation, cross-posting
  blitzes, promo-only accounts, ban evasion, fake grassroots posts. One removed post is routine;
  arguing with mods or reposting removed content gets accounts killed.
- Removal is often an automod error. Laysara's post was removed at ~11,000 upvotes, 5 hours in; a
  polite modmail got it restored in ~30 minutes. (howtomarketagame, 2022-01-10)
- How to check for a shadowban: open your profile in a logged-out/private window; if it 404s, the
  account is shadowbanned. [common practice, not sourced to Reddit]

### 1.3 Subreddit map (rules second-hand; verify the sidebar before posting)

Member counts from https://subriff.com/guides/best-subreddits-for-indie-game-promotion (updated 2026-09-29, counts 2026-10-12) unless noted.

| Subreddit | Members | Role | Self-promo rules (second-hand) |
|---|---|---|---|
| r/gaming | ~46M (steampageanalyzer, 2026-09-07) | Highest ceiling, strictest filter | Dev posts survive only if they work as content on their own; many removed fast |
| r/Games | ~3.58M | News, discussion | Own game ≤1/10 of your submissions; Indie Sunday is the sanctioned slot (weekly per steampageanalyzer 2026; older howtomarketagame page said once per month per dev) [CONTESTED cadence] |
| r/pcgaming | ~3.8M (steampageanalyzer) | News-oriented | Announcements/launches fit; dev diaries do not |
| r/gamedev | ~2.07M | Developers, not players | Not for showcasing; link-only game posts can get a ban. Postmortems with real numbers do well. Little wishlist impact: readers make games (howtomarketagame 2022-01-10) |
| r/IndieGaming | ~532k | Players + devs | One self-promo submission every two weeks (subriff 2026; also okara.ai) ; low-effort static screenshots filtered |
| r/indiegames | ~342k | Players + devs | Footage required in the post; promoting YouTube/Twitch/social channels banned; mandatory flair ("Promotion", "Upcoming", "Video"); bare store links removed |
| r/IndieDev | ~458k | Devs, progress posts | No formal limit listed; progress, feedback, milestones fit |
| r/SoloDevelopment | ~159k | Devs | Showcase with context, up to twice a week |
| r/playmygame | ~147k | Playtesters | Post must lead with a link to a free build, demo or key; pure trailers removed |
| r/DestroyMyGame | ~65k | Harsh feedback on trailers/gameplay | No promotion in titles; links in one top-level comment |
| r/gamedevscreens | ~102k | WIP screenshots | No self-promo rule listed |
| r/godot / r/Unity3D | ~378k / ~482k | Engine communities | Godot: promotion flair required; Unity: more than a bare store link |
| r/CozyGamers | ~448k | Genre (cozy) | Game Developer flair; other promo in weekly thread |
| r/iosgaming | ~269k | Mobile | Dev promo only on Developer Saturday |
| r/AndroidGaming | ~431k | Mobile | Established accounts may self-promote; tag [DEV] |
| Art subs: r/PixelArt, r/low_poly, r/VoxelGameDev | n/a | Art-led games | impress.games 2024-08-28 lists them as good fits for art-style posts |

- Weekly threads: r/gamedev has run Screenshot Saturday, Feedback Friday and similar threads;
  Gamezebo also lists Marketing Monday, Soundtrack Sunday. https://www.gamezebo.com/game-development/how-to-get-reddit-to-notice-your-game/ (undated) [verify current names]
- Genre subreddits and the subreddits of comparable games are often the best match (smaller reach,
  stronger fit). Steam Page Analyzer: "Dev diary in genre subs: small but compounding, with the strongest
  audience match" (2026-09-07).
- Do not create your own subreddit early: little visibility; only after you have a community elsewhere.
  (impress.games, 2024-08-28) [VENDOR]

### 1.4 What works

Ranked by results, per https://www.steampageanalyzer.com/blog/reddit-indie-game-marketing (2026-09-07):
1. Edited GIF/clip with a personal title: usually 0–150 wishlists, rare breakouts in the thousands.
   Hook in the first seconds; no logo, no slow pans.
2. Postmortem with real numbers (r/gamedev, r/IndieDev): steady trickle plus credibility and press pickup.
3. Dev diary in genre subs: small but compounding.
4. Bare store link or "wishlist now" post: removed or ignored, and it hurts account standing.

- Typical successful post for a game without breakout visuals: ~100–150 wishlists. Power of Ten: modest
  Reddit traffic gave 30–40 extra wishlists/day for a few days. (same source) [ANECDOTE]
- Laysara (r/gaming, 2021-12-29): 30-second re-cut of the trailer, not the full trailer. Structure: genre
  read at 0s, hook reveal ~5s, core verbs ~6–10s, antagonist 13s, variety 20s, glory shot 25s,
  "Wishlist Now" 28s. All logos, title cards, cinematics and slow establishing shots cut. Result: ~3.2M
  views, 73k upvotes, 11k+ wishlists in <24h, ~30k total within a week. Pre-post baseline 1,800 wishlists.
  https://howtomarketagame.com/2022/01/10/how-a-two-person-team-earned-11000-wishlists-with-one-reddit-post/ (2022-01-10) [ANECDOTE, outlier]
- Title formula that keeps working: personal stakes + what it is. Laysara: "I spent a whole year and all my
  personal savings making this game (with a friend)." The sob-story frame only works if the game looks
  good, and overuse is noticed. (howtomarketagame, 2022-01-10)
- Other post types that fit: telling a story, celebrating a milestone, sharing a "secret" or technique,
  asking for specific feedback; AMAs need mod agreement. (impress.games, 2024-08-28) [VENDOR]
- Cross-posting: adapt the title to each community; spread posts across days instead of many subs in
  one hour. (steampageanalyzer, 2026-09-07)
- Disclose it is your game. Generic copy pasted everywhere "reads as an outsider."
  https://www.threadotter.com/subreddit-rules/indiegaming (2026-10)
- Reply to comments in the first hours; that is where the account earns goodwill.

### 1.5 Timing

- Big subs: US morning, roughly 8–11am Eastern, so early votes arrive while the US is awake. "Timing is a
  tiebreaker, not a strategy." (steampageanalyzer, 2026-09-07) [convention, not measured]
- Saturday matters only for subs and threads built around it (Screenshot Saturday, r/iosgaming Developer
  Saturday, r/Games Indie Sunday).

### 1.6 Reddit Ads

Cost per wishlist (CPW) in indie postmortems sits around $0.70–$2.50.
- This Grand Life 2: $4,365 total (mostly Reddit) -> ~4,000 wishlists, avg ~$1.10 CPW, range $0.80–$2.50
  by ad group. Niche subreddit targeting gave 1.5–2% CTR (best 2.8–5.8%); avoid r/Games/r/gaming targets.
  Mobile drove 90% of tracked visits and 96% of tracked wishlists even for a PC game. Non-English markets
  had CPC ~60–70% of English ones. Use in-game screenshots, not key art or trailers; titles describe the
  hook, not the name; kill ads with 0 wishlists per 100 tracked visits.
  https://gameworldobserver.com/2024/05/31/paid-ads-steam-wishlists-this-grand-life-2-case-study (2024-05-31) [ANECDOTE]
- Danchi Days: $7,000 over 108 days (2025-12-20 to 2026-04-07) -> 3,600–3,900 wishlists, CPW $1.79–$1.94.
  Best targets: r/CozyGamers, r/PixelArt, r/Undertale, r/OMORI, r/OneShot. Headlines <50 chars did better.
  Cost Cap for testing, Lowest Cost for scaling. Wait 2–3 days before changing ads. Reddit undercounts
  wishlists by ~1.2–1.3x. Reddit Max needs ~$50+/day and an account manager. Works best when one
  screenshot communicates the genre; cross-genre games need ~8–10 clicks per wishlist. **Edit 2026-10-31:**
  after launch, Reddit-ad wishlists converted worse than other sources; author concludes ads are likely
  not worth it unless the game is very niche or AAA.
  https://buttondown.com/melodicambient/archive/danchi-days-3600-wishlists-through-reddit-ads-was (2026-04-12, edited 2026-10-31) [ANECDOTE, important caveat]
- Guide rule of thumb: above ~$3 CPW, stop and fix creative or targeting. Steam UTM can overstate CPW
  (one Green Man Gaming campaign: UTM CPW £3.30 vs real £1.71). Via search summary of
  https://www.steampageanalyzer.com/blog/video-game-advertising-costs (2026) [VENDOR, not fetched directly]
- Skill guidance: Reddit ads are a test-small channel. Always UTM-tag, judge on tracked CPW and on later
  conversion, and expect ad-sourced wishlists to convert below organic ones. [CONTESTED]

---

## 2. X/Twitter, Bluesky, Threads, Mastodon (2025–2026)

### 2.1 Platform sizes (Similarweb via TechCrunch, 2026-08-11)
https://techcrunch.com/2026/08/11/blueskys-active-user-base-is-shrinking-as-its-focus-expands-beyond-the-app/
- Bluesky: ~10.4M mobile MAU (June 2026, -27.2% YoY); ~3M mobile DAU (July 2026, -25.6% YoY); quarterly
  avg MAU fell from ~22.1M (Q4 2024) to ~10.7M (Q2 2026); ~46M registered accounts. Bluesky publishes no
  official DAU/MAU.
- X: ~302M app MAU (June 2026); ~123.7M mobile DAU (July 2026, -7% YoY).
- Threads: ~147M DAU (July 2026, +21.3% YoY).
- Third-party DAU estimates for Bluesky in 2026 range 1.5–4.5M. https://getskyscraper.com/blog/bluesky-registered-users-vs-active-users-2026 (2026) [CONTESTED]

### 2.2 X: what still works
- Links: Musk (Apr 2025) said links are not explicitly throttled but the algorithm favors time on site;
  Nikita Bier (Oct 2025): "Links are not deboosted"; Musk (Oct 2025): link posts with almost no
  description "will get weak distribution"; X published ranking code Jan 2026 with no link-specific
  signal found; Musk (July 2026): "We haven't for over a year." Third-party claims of 80–94% link
  penalties are unverified. Compiled at https://www.trapster.gg/blog/twitter-for-game-developers (2026-11-18) [CONTESTED]
  -> Safe practice: video in the main post with a strong caption; store link in a reply.
- IndieGameJoe model (howtomarketagame, 2026-05-07,
  https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/):
  - Re-cut the trailer into a ~1-minute clip; "Don't post trailers, post clips of trailers."
  - Near-boilerplate text: "This indie team is making a [genre] where you [hook]", three features, game
    name, "would you play it?"
  - Gameplay or strongest visual in the first seconds; slow cinematic openings underperform; raw
    gameplay can beat polished trailers; sharp, uncompressed video.
  - Hashtags "don't matter any more."
  - Median ~7 wishlists per 1,000 views (range 2.5–21.2) across 8 self-reported devs; views vs wishlists
    Spearman r=0.95. Horror, nostalgia and cute animals performed best; pixel art is harder without a
    sharp hook; deep strategy games that reveal themselves only through play are "nearly impossible" to
    take viral. Views did not rise with follower count. [ANECDOTE, n=8]
- Single-post spikes: TAMASHIKA 15-second clip reported a "1,000% increase" in wishlists (early 2025,
  https://www.pushtotalk.gg/p/tamashika-viral-tweet); Horticular candid dev post ~600 wishlists in a day
  (Nov 2023, https://hitmarker.net/news/solo-indie-developers-horticular-sees-steam-wishlists-surge-after-emotional-appeal-on-x-514252). [ANECDOTE]
- Paid X ads: Dead Weight ~14,000 UTM-tracked wishlists (est. ~25,000 real with 1.7x multiplier) at
  $50–60/day. https://wnhub.io/news/stores-and-publishing/item-48634 (via Trapster 2026-11-18) [ANECDOTE]
  This Grand Life 2 found X ads had poor CTR vs Reddit (gameworldobserver 2024-05-31).
- Hashtags: #screenshotsaturday, #indiedevhour, #PitchYaGame were Zukowski's 2021 recommendations
  (https://howtomarketagame.com/2021/02/08/how-to-use-twitter-to-market-your-game/, 2021-02-08). In 2026 they
  mainly connect you with other devs; they are not a player-reach lever. #indiedev/#gamedev audiences are
  mostly developers. [opinion consensus]
- Current role of X: professional network (press, publishers, festival scouts) more than player reach.
  Summary of Game Developer commentary via search; Diva Agency argues brands should stop spending on X.
  https://diva.agency/news-and-insights/how-do-you-solve-a-problem-like-gaming-communities-on-x (undated) [opinion]
- Suggested cadence (Trapster, 2026-11-18): one Saturday post, 1–2 more in the week, 20 minutes of replies. [VENDOR opinion]

### 2.3 Bluesky
- Nov 2024 migration wave: devs reported better engagement than X (Polygon Treehouse on Mythwrecked);
  Robert Yang: Bluesky does not suppress outside links, "Even when there were only like 5 people on
  Bluesky, that was already 5 more people than Twitter would let me reach." Downsides: no algorithm
  pushing posts to strangers, weak media upload and analytics at the time.
  https://www.gamedeveloper.com/business/what-are-game-developers-getting-out-of-bluesky- (2024-11-18) [ANECDOTE]
- Counterpoint: some devs say their actual fans are on X, Instagram and TikTok, not Bluesky; Asian dev
  communities did not move. https://itch.io/t/4789786/bluesky (2025) [ANECDOTE]
- Active users have roughly halved since Q4 2024 (TechCrunch 2026-08-11). Audience skews toward
  developers, artists and press; good for peer network and press contacts, small for player reach.
  [synthesis]
- Tactics specific to Bluesky: custom feeds and starter packs (e.g., game dev / indie game feeds) are the
  discovery mechanism, not hashtags alone (gamedeveloper 2024-11-18).

### 2.4 Threads and Mastodon
- Threads: largest of the text alternatives (147M DAU, July 2026, Similarweb/TechCrunch) and growing; no
  game-specific wishlist data found. Low-cost to cross-post if you already use Instagram. [gap]
- Mastodon: mastodon.gamedev.place is the main game-dev instance; works "if you're active and not just
  dropping links" (itch.io forum, https://itch.io/post/15418476, undated). Peer network only. No reach data found.

### 2.5 Skill rule
Pick one text platform as the "home" for peers/press (X or Bluesky, depending on where the genre's press
and creators are), post clips not trailers, put links in replies, and spend most effort on short video
and creators instead. Never buy followers: fake social indicators are illegal in the US (see section 9).

---

## 3. YouTube long-form, devlogs, Twitch

- Zukowski's position: "Should you start a youtube devlog? No." Most devs lack the on-camera appeal for
  it to pay off; many hits came from devs who skipped devlogs and TikTok and instead applied to festivals
  and built lists of YouTubers/streamers. https://howtomarketagame.com/?p=4835 (date not shown) [CONTESTED: devlog-focused blogs say yes]
- Who devlogs reach: largely other developers unless the channel is entertainment-first. One guide
  suggests writing ~50% for devs and 50% for everyone, republishing technical parts on r/gamedev etc.
  https://cone3d.gamedev.net/tutorials/business/business-and-law/how-to-double-your-devblog-traffic-with-republishing-r4626 (undated) [opinion]
- Video devlog traffic does not automatically flow to the store: one itch.io dev saw YouTube as a minority
  of page views despite videos over 350k views. https://greenpixels.itch.io/gamblers-table/devlog/945763/wishlists-0-to-10000-in-just-three-weeks- (undated) [ANECDOTE]
- Format guides: 8–20 minute YouTube episodes plus cut-down Shorts/TikToks.
  https://gtstu.com/indie-game-devlog-audience-growth-youtube-tiktok/ (undated) [opinion]
- Better long-form lever: other people's channels. A YouTube-led reveal (trailer on a big channel) was
  the most-used route among top-100 Steam titles and averaged ~175k wishlists; a plain YouTube upload often
  beats a showcase slot. Via search summary of https://80.lv/articles/steam-wishlists-by-the-numbers-what-actually-gets-wishlisted (2026) [secondary]
- Creator coverage has a long tail: Microcivilization's Baron Von Games video got ~487k views, half in
  the first 9 days and the rest over ~55 more days.
  https://howtomarketagame.com/2025/09/16/10-reasons-why-you-shouldnt-hold-back-on-contacting-content-creators/ (2025-09-16)
- Twitch: post-release hours watched correlate with copies sold, about one copy per 41 hours watched on
  average across big 2025 releases (Stream Hatchet + GameDiscoverCo, correlation not causation).
  https://newsletter.gamediscover.co/p/how-does-streamer-popularity-and (2025-09-16). Streams matter most
  around open betas/demos; less for hyped AAA. A streamer brings "thousands of views" but few immediate
  sales (howtomarketagame 2023-07-10).
- Your own Twitch streams: no data found showing dev self-streaming drives wishlists. Steam's own
  broadcast on the store page during festivals is the more useful "stream." [gap]

---

## 4. Discord

- When to start: Discord says "as early as possible." Practical reading: open it when you have something
  to do in it (playtests, builds, feedback). An empty server with one-way announcements hurts more than
  no server. https://discord.com/blog/the-game-developer-playbook-part-two-early-access-and-pre-launch (undated)
- Structure (Discord playbook): one game per server; few channels, each with a clear purpose; #rules;
  company-owned owner account; lean roles (add later rather than remove); test with "View Server As";
  consistent announcement format; VIP role for early playtesters when going public.
- Health metrics: activation (first-day message/explore), communication (messages and voice over time),
  retention (returns next week). Server Insights available to Community servers. (same source)
- Keep it alive: tailor announcements to Discord (not just links to other platforms) with a feedback
  thread; Stage town halls/AMAs; ambassador group with early info; themed contests (check contest law).
  Mistakes: read-only server, link-dumping, leaving mods to run it alone, no definition of success.
- Playtests are the bridge: they turn a follower into someone invested in the game. A few hundred active
  members beat a large idle server. https://firstlook.gg/blog/from-discord-to-steam-launch-community (undated) [VENDOR]
- Convert to wishlists: pin the Steam link, ask for wishlist + follow in onboarding, remind before
  Next Fest and launch. Track it: give Discord its own UTM link.
- Posting your game into big general dev Discords is largely ineffective. (search summary, itch.io/firstlook, undated) [opinion]
- Steam alternative: Steam playtest + community hub can replace Discord for small teams that cannot
  moderate daily. [opinion]

---

## 5. Creator (YouTube/Twitch/TikTok) outreach

### 5.1 Finding the right creators
- Start from 3–5 released comparable games. Look each up on SullyGnome, open the channels tab, filter last
  90 days or 1 year. Twitch target band ~50 to 2,000 average viewers. YouTube: search the comparable games
  for "first look"/demo videos from ~10k–500k subscriber channels. Top-20 list gets personal email;
  everyone else via platforms. https://www.steampageanalyzer.com/blog/how-to-get-streamers-to-play-your-game (2026-08-17, updated 2026-11-02) [VENDOR]
- SullyGnome pulls from the Twitch API every 5 minutes. https://sullygnome.com/about. TwitchTracker is better
  for real-time category snapshots (https://twitchtracker.com). Streams Charts filters by average viewers
  (https://streamscharts.com).
- Genre fit beats size. Real Civil Engineer (~2.67M subs) gave ~7,000 wishlists from one video, while a
  small new channel (Morequis) produced the dev's most popular videos. Creators cascade: Dome Keeper's demo
  spread across creators over several weeks; biggest single-creator day ~3,000 of ~40,000 that month.
  https://howtomarketagame.com/2025/09/16/10-reasons-why-you-shouldnt-hold-back-on-contacting-content-creators/ (2025-09-16) [ANECDOTE]
- Creators replay games they like: Sifd/Peglin 125+ episodes, Northernlion/Tape to Tape 24+,
  Wanderbots/The King Is Watching 13 (same source).
- A generic email to the top 50 streamers "is unlikely to yield any results."
  https://newsletter.gamediscover.co/p/is-your-streamer-game-discovery-strategy (undated, via search summary)

### 5.2 Volume, timing and follow-up
- Plan for volume: 100+ direct contacts plus an open platform campaign to land ~10 videos before launch
  (steampageanalyzer 2026-08-17). [VENDOR estimate]
- Results range: Coal LLC ~30 cold emails, 0% response at announcement; one creator covered it ~2 months
  later -> ~1,000 wishlists in 2 days. The Dungeon Beneath: 95 creators via Woovit, 69 covered (~73%).
  Single videos ~1,000–7,000 wishlists in dev reports. (steampageanalyzer + howtomarketagame 2025-09-16) [ANECDOTE]
- Send when there is something playable: a good demo, not a perfect one. "Demo coming next month" gets
  deleted. Re-send after a demo patch to escape "coverage limbo." (howtomarketagame 2025-09-16; steampageanalyzer)
- Launch timeline: direct outreach ~3 weeks before release; keys 1–2 weeks before; any embargo lifts at or
  before launch. Next Fest: demo to creators 2–4 weeks before the fest. Keep a slow drip between beats.
  (steampageanalyzer 2026-08-17)
- Early coverage is worth more: YouTube keeps surfacing older videos; early plays build awareness, later
  plays build wishlists. (howtomarketagame 2025-09-16)

### 5.3 Email elements
From steampageanalyzer (2026-08-17), Kate Gray via Simon Carless (2022-04-06), and dev posts:
- Subject: game name + comparable titles / "X meets Y". Short; 30-word subject lines get cut off.
- First line: a genuine reference to a specific video of theirs on a comparable game.
- Key (or demo link, no key needed), trailer link, a short GIF of the core loop.
- Launch date; "no embargo, no strings"; easy opt-out.
- Under ~150 words; from a studio-domain address; no long backstory; no call requests.
- One email per creator; never a mass "To:" list. Unique key per creator in a spreadsheet.
  https://blog.trampolinetales.com/how-to-email-youtubers-and-get-them-to-play-your-game/ (undated)
- Most YouTubers list a business email on the channel About page; Twitch streamers are harder (look at
  panels, socials). (same)

### 5.4 Key distribution platforms
- **Keymailer / Partnier**: creators request keys passively; Partnier is the publisher-side campaign
  product, keymailer.co the creator portal (steampageanalyzer 2026-08-17). Prices conflict across review
  sites: free tier up to $24.99–$299/month, or free to $99/month with managed bundles from $999.
  https://www.creator-hero.com/blog/keymailer-pricing-and-review (undated) [CONTESTED: check vendor]
- **Woovit**: opt-in campaigns to vetted creators; freemium with paid campaigns (steampageanalyzer).
  Publisher help: custom campaign link for use outside the platform; whitelists; can let trusted creators
  bypass minimums; Twitch data only captured while the channel is connected.
  https://intercom.help/woovit/en/articles/5952420-setting-up-a-campaign-publisher (undated)
- **Lurkit**: key campaigns, key marketplace, manually verified creators, paid "quests" (creators bid,
  paid on completion), managed campaigns; tracks Twitch, YouTube, Shorts, TikTok. Pricing not public;
  one roundup reports ~20% commission on paid quests. https://lurkit.gg/ (fetched 2026-12-09) [VENDOR; commission unverified]
- **Gamosy**: free distribution, PRO $49/month per game (vendor self-description, via search summary). [VENDOR]
- **Steam Curator Connect** (free): up to 100 curators per request, max 5 copies each, no keys (licenses
  granted on Steam), needs a live (coming soon) store page and an uploaded build, cannot be revoked once
  accepted. Do not judge curators by follower count alone.
  https://partner.steamgames.com/doc/marketing/curators (fetched 2026-12-09)

### 5.5 Scams and key hygiene
- Thomas Altenburger (Flying Oak Games) estimates "more than 95%" of key requests are scams, mainly for
  gray-market resale (G2A, Kinguin). Signs: lookalike email addresses, impersonation of real streamers,
  bot-inflated channels, tiny curators. Rules: never more than one key per request; send keys only to the
  contact listed on the creator's official channel, not to the requesting address; avoid generic
  contact@/press@ addresses; use platform verification but check manually.
  https://www.gamedeveloper.com/game-platforms/avoiding-ineffective-or-scam-discovery-interactions-with-influencers (2022-08-08)
- Zukowski: do not send 5 keys "for the team"; big streamers usually just buy the game (via search
  summary of howtomarketagame, undated).
- Tracking: separate key batch per channel (platform, Woovit, direct) to trace leaks; UTM link per creator;
  Steam UTM counts only logged-in visits within 72h, cross-device mostly drops out, demo installs do not
  count -> treat as a floor. Log publish dates and check Steamworks wishlist spikes within 24–48h.
  Key-activated Steam reviews are visible but excluded from the score. (steampageanalyzer 2026-08-17)
- Music: licensed music triggers Content ID claims; streamers avoid such games. Offer a streamer-safe
  music toggle and test by uploading gameplay privately to YouTube before release.
  https://newsletter.gamediscover.co/p/how-to-get-on-the-good-side-of-media (2020-10-14)
- Embargo sequencing: media embargoes earlier than creator embargoes cause friction (BRKsEDU, same source).
- Provide a set of GIFs; creators and writers otherwise reuse the same few images (Ellie Joy Panic, same source).

### 5.6 Paid sponsorships (rough ranges; agency-blog sources, treat as ceilings for indies)
- Gaming YouTube CPM quoted anywhere from $4–9 to $15–40 depending on source. [CONTESTED]
- By format (https://www.launchpointhq.com/guides/rates/how-much-do-gaming-youtubers-charge, updated 2026-03):
  60–90s mid-roll $1,000–15,000; dedicated 10+ min video $3,000–25,000; 30s post-roll $500–5,000;
  dedicated Short $500–5,000; community post $200–1,500; YouTube Live segment $1,500–10,000. Price is set by
  30-day average views, not subscribers. [VENDOR, no methodology]
- By size (https://dev.to/tryspansa/youtube-gaming-sponsorship-rates-2026-the-6-15-cpm-niche-13nb, 2026):
  1k–10k subs $50–500; 10k–50k $400–2,500; 50k–200k $1,500–8,000; 200k–1M $5,000–25,000 per integration.
  Launch sponsorships +30–50%; dedicated playthroughs often >2x; reuse in ads costs extra (usage rights). [VENDOR]
- Small creators paid a flat rate do not mind generic first emails (GameDiscoverCo via search summary).
- Skill guidance: for indies, try free keys + genre-matched outreach first; pay only creators whose recent
  videos on comparable games show real views; agree deliverables, dates, disclosure and usage rights in
  writing; track with UTM. No reliable indie cost-per-wishlist data for sponsorships was found. [gap]

---

## 6. Press outreach

### 6.1 Realistic expectations
- Mainstream news coverage: Zukowski's TL;DR on whether it helps: "No." https://howtomarketagame.com/2023/04/17 (2023-04-17) (full evidence not retrieved)
- Already in 2022 he wrote that press coverage is "no longer so vital."
  https://howtomarketagame.com/2022/04/27/elon-bought-twitter-what-should-indie-game-marketers-do/ (2022-04-27)
- Laysara got ~100 wishlists from a Polish site and ~500 from a Japanese site before its Reddit post
  (howtomarketagame 2022-01-10). [ANECDOTE]
- Raiders of Blackveil: wide press coverage, only a couple of thousand wishlists; columnist argues B2C PR
  often gets "jack diddly." https://ignitionfacility.substack.com/p/the-uneasy-state-of-games-journalism (undated) [opinion]
- Where press still helps: it stacks with other traffic to trigger Steam; niche and smaller outlets can
  convert better; industry press (GameDiscoverCo, GI.biz) reaches people who amplify (creators, publishers,
  platform holders). https://presskit.gg/field-guides/small-gaming-outlets-coverage (undated) [VENDOR]
- Press also feeds creators and festival curators, and quotes on the store page. [synthesis]

### 6.2 What journalists want (Kate Gray via Simon Carless, 2022-04-06)
https://www.gamedeveloper.com/game-platforms/the-best---and-worst---ways-to-pitch-media-for-game-discovery-
- Short, interesting subject lines (her "number one thing" to avoid is a boring one).
- Tone: an excited peer describing their project, not an overfamiliar friend.
- "X meets Y" says more than labels like "narrative adventure."
- Only sincere compliments; citing their latest article signals you just searched them.
- Stale hooks do not work: a Kickstarter or an ordinary sale is not news.
- Proofread; a misspelled game title kills the pitch.
- Key art in layers, including a version with no logo (logos make writers crop the art).
- Do not expect press releases to be turned into news as-is; send targeted, substantive notes.

### 6.3 Press release and timing
- Save releases for major beats: reveal, release date, launch. Structure: intro paragraph with date,
  location, embargo and all parties (it shows in previews); 2–3 paragraphs of detail with one short quote;
  media block (press kit, trailer, review-copy form); 2-sentence About; named press contact. Individual
  personalized emails; no bought or scraped lists. Review copies at least 2–3 weeks before release; one
  gentle follow-up ~2 days after the embargo lifts; no repeated follow-ups.
  https://impress.games/blog/indie-game-press-releases-ultimate-guide (2023-01-05) [VENDOR]
- News embargoes: send materials 24–36h before lift, embargo stated at the top, exact time with time zone.
  Use embargoes only when needed; avoid writers known to break them.
  Via search summaries of https://gamedeveloper.com/business/indie-pr-guide-getting-your-news-noticed and
  https://gamesbeat.com/the-deanbeat-tips-on-how-to-do-your-own-pr-for-game-related-stories/2 (undated) [secondary]
- No staggered embargoes (one outlet earlier than others): Rebekah Valentine (GI.biz).
  https://newsletter.gamediscover.co/p/how-to-get-on-the-good-side-of-media (2020-10-14)
- Exclusives can work for a single beat: Harvest Shadows gave IGN a 24-hour trailer exclusive (290k views)
  (howtomarketagame 2024-11-18).
- Review keys for press: Steam allows sending copies to "press or internet personalities" for previews and
  reviews; it is the one exception to the no-rewards-for-reviews rule.
  https://partner.steamgames.com/doc/store/reviews (fetched 2026-12-09)

### 6.4 Press kit
- presskit() (dopresskit) by Rami Ismail/Vlambeer: free, self-hosted, needs FTP and basic editing.
  https://dopresskit.com/. Competitors describe it as unmaintained on modern hosting.
  https://presskit.gg/ [VENDOR claim]. Alternatives: impress.games (Press Kitty), presskit.gg [VENDOR].
- Working contents: one public page with a fact sheet (title, developer, platforms, release date, price,
  website, contact), short description, directly downloadable trailer, 8–15 screenshots, a few GIFs, key
  art (with and without logo), logo pack, one-click "download all" zip.
  https://www.steampageanalyzer.com/blog/indie-game-press-kit-guide (2026) [VENDOR]. Optional: fonts,
  colors, team photos, quotes, awards. (impress.games, undated) [VENDOR]
- Ignore the unsourced "72% of journalists rank asset access first" figure circulating on vendor blogs.

---

## 7. Devlogs, newsletters, Steam announcements

### 7.1 Email list (owned channel)
- Failbetter (Mask of the Rose): one newsletter -> ~1,200 wishlists; 26% open, 2% CTR, 0.6% unsubscribe.
  Benchmarks quoted: 15–30% open (falls as lists age), 1–15% CTR, ~3% unsubscribe triggers spam flags.
  Monthly cadence, same single CTA each time; plain text, personal tone; open with a reminder of who you
  are; ask for the wishlist first; collect emails in-game, on a signup form, and with a freebie (beta,
  key); double opt-in for quality. https://howtomarketagame.com/2022/06/28/using-mailing-lists-to-gain-thousands-of-wishlists/ (2022-06-28)
- Crashlands 2: each newsletter send produced roughly the same number of wishlists, so waiting until the
  month before launch would reach ~1/10 as many people.
  https://howtomarketagame.com/2025/09/16/10-reasons-why-you-shouldnt-hold-back-on-contacting-content-creators/ (2025-09-16)
- Consent: newsletters need opt-in (GDPR/CAN-SPAM); never add press or creator contacts to a marketing list. [general law, not researched in depth here]

### 7.2 Steam announcements and followers
- Followers get announcements in their activity feed; the last two announcements show on the store page;
  announcements appear in the community hub and Library. Per-game RSS feed available.
  "If you don't have a reason to post an announcement, don't post one." Space featured events out; pair
  big posts with updates (Update Visibility Round). https://partner.steamgames.com/doc/marketing/event_tools (fetched 2026-12-09)
- Wishlisters are emailed by Steam at release and on discounts. Demo launches do not notify wishlisters or
  followers; post an event. (search summary of Steamworks docs + howtomarketagame, 2023-05-01:
  https://howtomarketagame.com/2023/05/01/what-is-the-difference-between-a-steam-wishlist-and-a-follower/)
- Harvest Shadows: the Steam notification for the demo launch was 1.27% of total store traffic
  (howtomarketagame 2024-11-18). [ANECDOTE]

### 7.3 Devlogs
- Text devlogs on Steam, itch.io and your site are cheap and feed SEO, press and existing fans; video
  devlogs are a separate content business (see section 3). Write for players when the goal is wishlists,
  for devs when the goal is peer network. [synthesis]

---

## 8. Negative comments, reviews, crisis basics

- Steam's own guidance (https://partner.steamgames.com/doc/store/reviews, fetched 2026-12-09):
  "Don't respond to every review" (a reply can draw attention); do not use responses "to refute customer
  opinions"; keep replies brief; never argue. Flag reviews that break rules (Abusive, Off-Topic, Violates
  Community Guidelines) via moderator controls; devs cannot delete reviews.
- Review bombs: contact Valve via Partner Support; find the cause. If your update caused it, fixing the
  problem is the response. "Don't censor or publicly argue with reviewers." Consider an anonymous developer
  account to protect staff. Off-topic bombs (since 2019) are excluded from the score; reviews remain visible;
  devs can opt out of the off-topic detection. (same source; policy history:
  https://www.pcgamer.com/valve-takes-steps-against-steam-review-bombs, 2019-03)
- Response craft (Joe Henson, 2022-02-09,
  https://www.gamedeveloper.com/game-platforms/the-ultimate-guide---how-to-respond-to-negative-reviews-on-steam-and-why-customer-relations-is-important-):
  reply only when calm; split long reviews into points; correct misconceptions without condescension;
  write for the readers watching, not the reviewer; ignore or report toxic ones; no copy-paste; fixed weekly
  time block; prioritize most-helpful reviews; follow up when you fix an issue.
- Triage: criticism (answer, log as product input) vs abuse/threats (report, block, do not engage).
  Do not feed trolls; let community members and ambassadors carry part of the defense.
  (search summaries: https://medium.com/beam-community-blog/how-to-deal-with-negative-posts-in-your-community-77e48381e160, undated) [opinion]
- Cautionary case: Ooblets devs drew sustained backlash after mocking players as "entitled" during the Epic
  exclusivity announcement (2019). [well known; secondary via search summary]
- Crisis basics for a small team [synthesis of above]: (1) pause scheduled posts; (2) find out what
  happened before speaking; (3) one statement in one owned place (Steam announcement + pinned Discord post),
  plain language, what you know, what you will do, when you will update; (4) fix the real cause if it is
  yours; (5) no deleting criticism, no sockpuppet defenders; (6) protect staff (anonymous accounts, mods,
  block lists); (7) follow up when done.

---

## 9. Ethics and law

### 9.1 US: FTC
- Endorsement disclosure (https://www.ftc.gov/business-guidance/resources/disclosures-101-social-media-influencers, 2019-11):
  free or discounted products are a material connection and must be disclosed, even if the creator was not
  asked to mention them. Disclosure goes with the endorsement, hard to miss; not only in a bio, at the end,
  behind "more", or buried in hashtags. Clear words: "ad", "advertisement", "sponsored", "Thanks to [Brand]
  for the free game." Avoid "sp", "spon", "collab", a bare "thanks". In video: in the video, audio and
  on screen, not just the description. Livestreams: repeat periodically. Platform tools alone may not suffice.
  -> Applies to gifted Steam keys for coverage. Ask creators to disclose; put it in the outreach email.
- Fake reviews rule (16 CFR 465), announced 2024-08-14, effective 2024-10-21: bans fake or AI-generated
  reviews/testimonials, buying positive or negative reviews, undisclosed insider reviews (employees,
  relatives), company-controlled "independent" review sites, review suppression by threats, and buying or
  selling fake social media indicators (bot followers/views) when you knew or should have known. Civil
  penalties up to $51,744 per violation (2024 figure, inflation-adjusted yearly).
  https://www.ftc.gov/news-events/news/press-releases/2024/08/federal-trade-commission-announces-final-rule-banning-fake-reviews-testimonials (2024-08-14);
  https://www.federalregister.gov/documents/2024/08/22/2024-18519/trade-regulation-rule-on-the-use-of-consumer-reviews-and-testimonials (2024-08-22)

### 9.2 UK: ASA / CMA
- https://www.asa.org.uk/advice-online/recognising-ads-social-media.html (2026-08-06):
  - CMA: any payment "or any other incentive (requested or unsolicited)" means the content must be obviously
    identifiable as advertising (consumer protection law). ASA's CAP Code applies where the brand has
    editorial control.
  - Labels likely acceptable: "Ad", "Advert", "Advertising", "Ad Feature", with or without "#".
  - Not enough: "Gifted", "Sponsored", "Supported by", "Funded by", "In association with", "sp", "spon",
    "aff", "affiliate", #BrandAmbassador tags, @mentions or discount codes alone.
  - Placement: upfront, before engagement. X: at the start. YouTube: in the title and/or thumbnail; clear
    before click-through, or from the outset if autoplay.
  - Note the US/UK difference: the FTC accepts "sponsored"; the ASA calls it insufficient. Use "Ad" for
    paid deals so both are covered. [synthesis]
- Influencer guide PDF: https://www.asa.org.uk/static/9cc1fb3f-1288-405d-af3468ff18277299/INFLUENCERGuidanceupdatev6HR.pdf (undated in fetch)
- Games marketing: if the game has in-game purchases or loot boxes, ads that name the game must say so
  (CAP in-game purchase guidance); 2026 ASA rulings (Argos, Xbox Game Pass) tightened this.
  https://www.rpclegal.com/snapshots/advertising-and-marketing/autumn-2026/asa-rulings-tighten-expectations-for-video-games-marketing/ (autumn 2026)
- EU and other markets have similar rules; not researched here. [gap]

### 9.3 Steam rules
- No reviews for rewards: "Don't solicit reviews in exchange for any games, DLC, money, or other rewards";
  no in-game prompts to review; no system manipulation. Exception: copies to press and creators for reviews.
  Free copies must be disclosed in the review. https://partner.steamgames.com/doc/store/reviews (fetched 2026-12-09)
- Precedent: in 2018 Steam pulled a studio's game after it pressured employees to write positive reviews.
  https://www.techdirt.com/2018/02/23/game-studio-threatens-employees-jobs-if-they-dont-write-positive-reviews-own-game-then-steam-pulls-game-entirely/ (2018-02-23)

### 9.4 Astroturfing and sockpuppets
- Never: fake "player" accounts, alt accounts praising your game, team members posting without disclosing,
  paid upvotes, Discord vote brigades, bought followers, fake curator reviews.
- Trap Plan / War Robots: Frontiers: a marketing firm seeded ~100 posts and comments (one campaign 40+ posts)
  written as "organic style" player posts in r/pcmasterrace, r/PlayStation5, r/Mecha, r/gaming; r/Games
  exposed it from the firm's own case study; blog posts deleted; outrage; CEO said it was the agency's own
  initiative, not the publisher's. https://www.notebookcheck.net/Marketing-company-Trap-Plan-gets-caught-boasting-about-astroturfing-Reddit-with-100-fake-player-posts-for-War-Robots-Frontiers.1160577.0.html (2025-11-11)
  Also https://www.pcgamer.com/games/game-marketing-company-takes-down-blog-post-bragging-about-how-good-it-is-at-astroturfing-reddit-after-reddit-finds-the-post (2025-11)
  -> Lesson for the skill: if you hire an agency, put "no undisclosed accounts, no fake players, no vote
  buying" in the contract; you carry the reputational damage either way.
- Team members may post about the game only from accounts that say they work on it.
- Review-bomb response is not counter-bombing: no asking fans to post positive reviews to "fix" the score.
  Steam's off-topic process and fixing real causes are the tools (section 8).

---

## 10. Quick playbook (for the skill)

1. Steam page live -> start the owned channels: email signup, Steam follow, Discord only if you will
   run playtests.
2. Build one Reddit account as a real participant for 2+ weeks before the first game post; keep promo well
   under a quarter of activity; read each sidebar the day you post.
3. Make 15–60s clips: gameplay in the first second, no logos, re-cut trailer moments. Use them on Reddit,
   X/Bluesky (link in reply), short video, and in creator emails.
4. Post a personal-stakes title with a clip to one genre sub or r/IndieGaming; spread other subs over days;
   reply to every comment; message mods politely if removed.
5. Creator list: 3–5 comparable games -> SullyGnome/YouTube search -> top 20 personal emails + platform
   campaign (Woovit/Keymailer/Lurkit) + Curator Connect. Unique keys, UTM per creator, one key per request,
   keys only to verified channel contacts.
6. Press: niche and genre outlets plus a few big ones for reveal, date, launch; short "X meets Y" subject;
   press kit with logo-free key art and GIFs; review copies 2–3 weeks early; one follow-up.
7. Disclosure: gifted keys -> ask creators to disclose; paid -> "Ad" upfront (UK) and in-video (US).
8. Never astroturf, buy reviews, buy followers, or ask for upvotes.

---

## Gaps and items not verified (search quota ran out)

- Current text of each subreddit's rules (reddit.com blocks fetches; all per-sub rules here are second-hand).
- Current Keymailer/Partnier and Woovit pricing; Lurkit commission.
- Paid creator sponsorships for indies: no trustworthy cost-per-wishlist data found.
- Threads and Mastodon: no wishlist or reach data for game devs.
- Zukowski's full evidence in the 2023-04-17 mainstream press post was not retrieved.
- EU disclosure rules (e.g., Germany, France influencer laws) not covered.
- GDC talks: none fetched directly in this slice. Zukowski's GDC 2025 talk on demos is referenced in
  https://gamesradar.com/games/valve-knows-it-i-know-it-and-you-need-to-know-it-steam-expert-tells-indie-devs-to-give-away-demos-because-actually-playing-a-game-beats-all-other-marketing (2025).
