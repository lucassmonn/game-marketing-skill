# Short-form video for games (TikTok, Instagram Reels, YouTube Shorts) and capture

Research notes for the `game-marketing` skill. Compiled 2026-12-09.

Conventions:
- Every number carries a source URL and the date of that source. "(acc. 2026-12-09)" means the page was undated and I read it on that date.
- **[ALGO, date]** marks anything about recommendation systems. These change often. Re-check before quoting to a user.
- **[ANECDOTAL]** = one developer's self-report or one agency's case, not audited.
- **[CONTESTED]** = sources disagree.
- **[VENDOR]** = marketing agency or tool vendor with something to sell. Use as a lead, not as proof.
- **[CONSENSUS]** = repeated across many practitioner sources but no primary data found.

---

## 0. The ten things an agent should say first

1. Short video is a lottery ticket you can buy cheaply, not a plan. Most organic videos get under 1,000 views (presskit.gg, 2026-02-02, https://presskit.gg/field-guides/tiktok-indie-game-marketing) [VENDOR].
2. Realistic conversion is single digits of wishlists per 1,000 views. Plan with 2 to 7 per 1K; treat 10 to 20 per 1K as a great outcome (sources in section 5.6).
3. The game itself is the hook. If the core mechanic can't be understood with the sound off in about 2 seconds, editing won't save it (80.lv / Indie Game Joe, 2026-08-18, https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe).
4. Gameplay beats cinematics. Trailers cut for TV or Steam underperform as shorts (same source; also Matriarch case, 2022-04-08).
5. Lead with the best moment. No logo, no studio splash, no "Hey guys".
6. One idea per video (Game Developer Q&A with Jenny Windom, https://www.gamedeveloper.com/business/video-games-tiktok-how-to-get-discovery-right-2, acc. 2026-12-09).
7. Volume and iteration beat polish: re-edit and repost what almost worked. A near-identical re-edit went from ~10k to ~7M views for The Matriarch (Game Developer, 2022-04-08, https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral) [ANECDOTAL].
8. Short video is kindling, Steam beats (demo, Next Fest, launch) are the logs. Viral spikes fade in days unless they land near a Steam event (howtomarketagame, 2026-08-21, https://howtomarketagame.com/2026/08/21/part-3-the-week-of-the-golden-age-how-many-dudes/).
9. Post natively on each platform with no other platform's watermark. Export clean masters yourself.
10. Measure wishlists per 1,000 views per clip, weekly, and kill formats that get views but no wishlists (gamemarketinggenie, undated, acc. 2026-12-09, https://gamemarketinggenie.com/blog/short-form-video-marketing-for-games-and-what-converts/) [VENDOR].

---

## 1. How each platform recommends videos (practical level)

### 1.1 Shared model across all three [ALGO, 2024-2026]

All three use the same rough loop. A new video goes to a small test audience. If that group watches, rewatches, shares, saves or comments at a high rate, it moves to a bigger pool. Instagram states this officially: qualified content "is first shown to a small audience, then to larger audiences if it performs well" and "followers are not required" (Instagram for Creators, 2024-04-30, https://creators.instagram.com/recommendations-and-originality). Third-party guides describe the same seed-audience step for Shorts, but YouTube has not published thresholds (vidiq, acc. 2026-12-09, https://vidiq.com/blog/post/youtube-shorts-algorithm/) [CONSENSUS].

Practical consequences:
- Each video is judged largely on its own. Follower count is not a direct ranking factor on TikTok (TikTok newsroom, 2020-06-18, https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/). A flop does not poison the next post (Grace Curtis, GDC 2023, reported 2023-04-14, https://www.gamedeveloper.com/marketing/6-tips-for-finding-your-voice-on-tiktok-and-making-your-game-go-viral).
- Most reach comes from non-followers. Few people use the Following feed (howtomarketagame, 2022-02-07, https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/).
- Retention is the gate. Everything else (likes, shares) only matters if people stayed.
- **Any precise threshold you read online ("70% completion", "65% retention") is unsourced.** A 2026 review of TikTok coverage flagged the "70% completion" claim as unsupported (search summary of shortgen.io / socialscalehub, 2026, https://shortgen.io/blog/tiktok-algorithm-change-2026); vidiq-type retention thresholds for Shorts are not confirmed by YouTube [CONTESTED].

### 1.2 TikTok [ALGO]

- Official description (2020, still the primary source): recommendations weigh user interactions (likes, shares, comments, watching to the end), video info (captions, sounds, hashtags) and device/account settings; "whether a user finishes watching a longer video from beginning to end" is a strong signal; follower count and past hits are not direct factors (TikTok newsroom, 2020-06-18, https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/). The transparency page describes multi-stage ML ranking by predicted enjoyment (https://www.tiktok.com/transparency/recommendation-system/, acc. 2026-12-09).
- Loops count. A seamless loop gets counted as additional views and raises watch time; keep videos as short as possible (howtomarketagame, 2022-02-07) [ALGO, 2022].
- Saves/bookmarks: for Unpacking, bookmarks were the best predictor of reach in their sample; comments and shares were not strongly predictive (Victoria Tran, Unpacking, post covers Jul-Dec 2021, https://www.victoriatran.com/writing/unpacking-tiktok-strategy) [ANECDOTAL, 2021].
- **Search**: TikTok works as a search engine for younger users. Put the keywords people would search ("cozy game", "roguelike", "horror game demo") in the caption, in on-screen text and in speech. Third-party SEO guides say TikTok indexes captions, OCR'd on-screen text and transcribed audio, but this is not official documentation (search summary, seosherpa/shopify, 2026, https://seosherpa.com/tiktok-search-engine/) [CONSENSUS, not official]. Grace Curtis (GDC 2023) also advised keyword-heavy captions "since teens use TikTok like a search engine" (2023-04-14, link above). Note that Adobe's own 2026 survey reported Gen Z preferring TikTok over Google fell from 8% (2024) to 4% (2026) (summarised at https://www.adobe.com/express/learn/blog/using-tiktok-as-a-search-engine, 2026) [CONTESTED: "Gen Z uses TikTok as Google" is overstated].
- Length incentives: TikTok's Creator Rewards Program (launched 2024-03) only pays for videos over 1 minute (TikTok newsroom, 2024-03-18, https://newsroom.tiktok.com/introducing-the-new-creator-rewards-program). This rewards creators, not reach directly, but it is why "longer is better on TikTok" advice exists. For a game dev who isn't monetising, length should follow retention, not the payout rule.
- US ownership: the TikTok USDS joint venture formed in January 2026 and committed to retraining the recommender on US data. TikTok told NPR in February 2026 the algorithm had not changed; as of November 2026 no completed retraining had been announced (9to5mac, 2026-01-23, https://9to5mac.com/2026/01/23/tiktok-is-officially-us-owned-for-american-users-heres-whats-changing/; summary of later reporting via https://www.socialscalehub.com/academy/tiktok-us-ownership-2026-how-algorithm-changes-impact) [ALGO, 2026-11; watch for change]. Any blog claiming a "new US algorithm" with specific new rules is unverified.
- Timing anecdote: same video got 4K views in 6 hours at the wrong time vs 4K in 30 minutes posted ~8am or 2pm PST (howtomarketagame, 2022-02-07) [ANECDOTAL, 2022].
- Hashtags: TikTok itself suggested max five; use one game-specific tag plus related ones (Larian at GDC 2024, Game Developer, 2024-03-19, https://gamedeveloper.com/marketing/5-tips-for-a-successful-tiktok-account-from-the-guy-who-runs-baldur-s-gate-3-s-). Hashtags help targeting, not raw views (howtomarketagame, 2022).
- Trending sounds: can boost reach even when the sound is muted under your own audio (howtomarketagame, 2022) [ANECDOTAL]. Larian used trending sounds but warned about legal risk; business accounts are limited to the Commercial Music Library (Game Developer, 2024-03-19).
- Trend-jacking caveat: trend videos may get shown first to people who engaged with that trend, who aren't your game's audience; Acorn Games found trend content did not yield wishlists for their game (acorngames.gg, 2025-08-10, https://acorngames.gg/blog/2025/8/10/the-indie-devs-guide-to-mastering-tiktok-in-2025) [VENDOR, ANECDOTAL].
- Shelf life: TikTok videos "live and die within 48 hours"; Shorts keep collecting via search for months (bugnet.io, 2026-06-10, https://bugnet.io/blog/youtube-shorts-for-indie-game-marketing) [VENDOR, CONSENSUS]. Counter-example: older TikToks re-ignite when a new video goes viral (Matriarch 2022; Acorn 2025).

### 1.3 Instagram Reels [ALGO]

- Top three Reels signals per Adam Mosseri (January 2025): **watch time, likes, sends** (shares via DM). Track average watch time, likes per reach, sends per reach. Likes matter slightly more for followers ("connected"), sends slightly more for non-followers ("unconnected") (keywordseverywhere tracker quoting Mosseri, updated 2026-09-06, https://keywordseverywhere.com/news/instagram-algorithm-updates/how-the-instagram-algorithm-works/). No weights published; "sends count 3-5x" claims are unsupported (same source) [ALGO, 2025-01].
- Practical read for games: make Reels people send to a friend. Co-op/party chaos ("this is us"), relatable fails, "tag the friend who…" framing. That fits sends, which matter most for reaching non-followers.
- Length: Reels up to 3 minutes since January 2025 (was 90 s) (Social Media Today, 2025-01, https://www.socialmediatoday.com/news/instagram-officially-expands-reels-length-to-3-minutes/737766/). Profile grid went vertical 3:4 at the same time, so keep key content inside a centred 3:4 area for the grid preview (Business Today, 2025-01-21, https://www.businesstoday.in/technology/news/story/instagram-head-announces-big-changes-3-minute-reels-and-new-look-for-profile-grid-461527-2025-01-21).
- **Trial Reels** (launched 2024-12-10): toggle "Trial" when posting; the reel goes to non-followers first, not to your followers' feed or grid. Insights after ~24 h; you can auto-share to followers after 72 h if it performs, or share manually anytime (Meta newsroom, 2024-12, https://about.fb.com/news/2024/12/trial-reels-try-content-non-followers/; TechCrunch, 2024-12-10, https://techcrunch.com/2024/12/10/instagram-rolls-out-trial-reels-that-arent-shown-to-a-creators-followers). Trial reels are ranked independently and don't affect your normal reels' ranking (Meta help, quoted in secondary sources, see keywordseverywhere link) [ALGO, 2024-12]. Eligibility: public professional account; a 1,000-follower requirement is reported by third parties but unverified [CONTESTED].
  - Use for games: A/B test hooks. Post the same clip with two different first 2 seconds as two trial reels; promote the winner. Useful for small accounts whose followers are mostly friends/other devs (wrong audience for testing).
- Originality: since 2024-04-30, when Instagram finds identical content it recommends only the original; aggregators that repost without "significantly creating or improving" are removed from recommendations; eligible content has "no visible watermarks" (Instagram for Creators, 2024-04-30, https://creators.instagram.com/recommendations-and-originality). The TikTok-watermark penalty dates to February 2021 (The Next Web, 2021-02-10, https://thenextweb.com/news/instagram-wont-recommend-reels-with-a-tiktok-logo-and-its-unfair). Your own logo is fine (Mosseri via Social Media Today, https://www.socialmediatoday.com/news/instagram-clarifies-including-your-own-logo-on-a-reel-is-ok/730852/). In April 2026 the originality rules reportedly extended to photos/carousels, with watermarks, minor crops and borders not counting as "original" (PetaPixel, 2026-04-30, https://petapixel.com/2026-04-30/new-instagram-policies-target-reposted-content/, page blocked to fetch; details from secondary blogs) [ALGO, 2026-04; specific thresholds like "10 reposts in 30 days" and "60-80% reach drop" are unverified].
- Hashtags capped at five per post since December 2025; not a reach lever (keywordseverywhere, 2026-09-06).
- Links: Reels captions don't have clickable links; bio link only (gamemarketinggenie, acc. 2026-12-09) [CONSENSUS].

### 1.4 YouTube Shorts [ALGO]

- Separate recommender from long-form. YouTube (official blog, 2025-05-06): "we've built separate recommendation systems optimized for each. Consequently, we haven't seen evidence of Shorts negatively impacting long-form performance" (https://blog.youtube/creator-and-artist-stories/debunking-common-myths-about-youtube-shorts/). So: posting Shorts on your devlog channel won't hurt your long videos, per YouTube.
- Key metric in Studio: **"Viewed vs. swiped away"** (share of feed impressions where people chose to watch). YouTube exposes it; it has not said it is *the* ranking signal (vidiq, acc. 2026-12-09) [CONTESTED as a direct signal, useful as a diagnostic]. Low "viewed" = first frame/hook problem; high "viewed" but low average % watched = payoff/pacing problem.
- View counting changed 2025-03-31: a view now counts every time a Short starts or replays, no minimum watch time; the old metric is now "engaged views" and still drives monetisation (YouTube Help, https://support.google.com/youtube/answer/10059070; TechCrunch, 2025-03-26, https://techcrunch.com/2025/03/26/youtube-is-changing-how-youtube-shorts-views-are-counted). **Implication: Shorts view counts after March 2025 are inflated vs TikTok/older Shorts. Use engaged views when computing wishlists per 1K.**
- Length: vertical or square videos up to 3 minutes uploaded after 2024-10-15 are classified as Shorts (YouTube Help, https://support.google.com/youtube/answer/15424877). A 2-minute vertical gameplay video will become a Short whether you want it or not; upload 16:9 if you want it treated as long-form.
- Links: since 2023-08-31, links in Shorts descriptions and comments are not clickable (TechCrunch, 2023-08-10, https://techcrunch.com/2023/08/10/youtube-is-disabling-links-on-shorts-to-cut-down-on-spam). Use (a) the channel-page links, and (b) the "Related video" field in Studio, which shows a tappable link under the Short to another video on your channel (e.g. a long-form trailer whose description has the Steam link) (Tubefilter, 2023-09-01, https://tubefilter.com/2023/09/01/youtube-related-links-multi-format-creators-shorts-live-long-form/). Note: some 2026 advice still says "put the Steam link in a pinned comment" on Shorts (bugnet.io, 2026-06-10); it shows as plain text, so viewers must copy it [CONTESTED / outdated].
- Shelf life is longer than TikTok because Shorts are search-indexed and recommended off titles; write titles as search queries ("indie roguelike with ... ", "physics-based sledding game") rather than "check this out" (bugnet.io, 2026-06-10) [VENDOR, CONSENSUS].
- Evidence it can move wishlists: How Many Dudes got 769 wishlists from two successful Shorts, but Steam's algorithm didn't react; growth came after the demo (howtomarketagame, 2026-08-21, https://howtomarketagame.com/2026/08/21/part-3-the-week-of-the-golden-age-how-many-dudes/).

### 1.5 Platform differences, cheat sheet

| | TikTok | Instagram Reels | YouTube Shorts |
|---|---|---|---|
| Max length (dates) | upload up to 60 min (secondary sources, 2025) | 3 min (since 2025-01) | 3 min (since 2024-10-15) |
| Named top signals | completion/rewatch, interactions (2020 official) | watch time, likes, sends (2025-01) | viewed vs swiped, watch %, satisfaction (no official weights) |
| Test-before-followers tool | none built in | Trial Reels | none |
| Clickable link | bio (1,000 followers for personal accounts; business route varies [CONTESTED]) | bio only | channel page + "Related video" link; not in description/comments |
| Search | strong, caption/on-screen/speech | moderate | strong (YouTube search, titles) |
| Shelf life | short (days) [CONSENSUS] | days to weeks | months [CONSENSUS] |
| Audience skew | Gen Z, young millennials (presskit.gg 2026-02-02) | broader, older | broad, "gamer" intent |
| Watermark issue | n/a | other-platform watermarks not recommended | re-uploads of others' content not eligible for monetisation |

---

## 2. Hooks

### 2.1 Time budget
- "You have 1 second to hook people" (howtomarketagame, 2022-02-07).
- "About 1.5 seconds to capture somebody's attention", assume sound off (Indie Game Joe, 80.lv, 2026-08-18).
- "Stop the scroll in the first half-second"; concept understandable within 5 seconds (presskit.gg, 2026-02-02) [VENDOR].
- TikTok's ad creative guidance: introduce the core proposition in the first 3 seconds; 63% of the highest-CTR ads put the key message in the first 3 seconds (TikTok for Business, quoted secondhand by opus.pro/hubspot, https://www.opus.pro/blog/tiktok-hook-formulas) [secondhand; ads not organic].

Working rule: frame 1 must already be gameplay in motion, at the most interesting moment. Seconds 0-2: what is this. Seconds 2-5: why it's different. Payoff before the viewer's patience runs out.

### 2.2 Visual hook vs text hook
- **Visual hook**: the image alone stops the scroll. Examples: ragdoll sled crash (Sledding Game; "crashes need no explanation", everything-pr, 2026-10-19, https://everything-pr.com/indie-games-viral-tiktok); a new object appearing in frame in the first seconds (Unpacking, 2021); a striking art style (howtomarketagame 2022 tip 3). Best for faceless accounts.
- **Text hook**: 3-8 words on screen in the first frame that frame the clip as a question, a challenge or a premise. Must be readable in 1 second, high contrast, inside the safe area.
- **Spoken hook**: dev on camera saying the premise. Mortal Rite found face + subtitles performed best (GameDiscoverCo via Game Developer, 2022-08-22, https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-) [ANECDOTAL].
- Best results stack them: strong visual + short text that adds the "why".
- Pitch the gameplay, not the genre: "Play as cute baby piglets and build your house hay-by-hay!" beats "a cozy building sim" (Indie Game Joe, 2026-08-18).
- One-line rule mechanics are the strongest hooks: DON'T SCREAM = "If you scream, you restart" (same source). Content Warning = "film scary stuff to go viral" (everything-pr, 2026-10-19).
- Lead with a feeling (fear, curiosity, love, confusion…) in the first moment (Indie Game Joe, 2026-08-18).
- Unpacking found specific words worked as openers: "organize", "calming", "puzzle" (Victoria Tran, 2021).

### 2.3 Pattern interrupts [CONSENSUS]
Something in the first second that doesn't look like the surrounding feed: an unexpected cut, a zoom punch, a sound sting, a sudden failure, a character looking at camera, a weird physics glitch. For games the cheapest interrupt is a fail/crash or an absurd outcome in frame 1. Grace Curtis: "make a TikTok that looks like a TikTok", polished ads get skipped (GDC 2023, reported 2023-04-14).

### 2.4 Hook formulas used for games (templates)
Sourced examples marked; the rest are common practitioner patterns [CONSENSUS], to be adapted.
- Challenge: "Can YOU beat this?" beats "This level is impossible" (howtomarketagame, 2022-02-07).
- Question to the viewer, then the clip, then CTA (Matriarch structure: catchy description or question → video → CTA; Game Developer, 2022-04-08).
- Rule premise: "If you [X], you [Y]" (DON'T SCREAM, 80.lv 2026-08-18).
- Premise + stakes + challenge for "advanced" players (Schrodinger's Cat Burglar, Acorn Games, 2025-08-10) [VENDOR].
- Show the main menu / title screen when it is itself striking (I Just Want to be Single!!: "my game's main menu" got 571K views and ~2,900 wishlists; howtomarketagame, 2022-02-07).
- Relatable debate inside the game (Unpacking's toilet-paper orientation: 1.3M views in a week; Victoria Tran, 2021).
- "I made a game where [absurd premise]" (dev-on-camera or text).
- "POV: you [player fantasy]".
- "Day N of making [game]" (presskit.gg 2026-02-02 recommends serialized Day N, needs ≥2 posts/week; bugnet.io 2026-06-10 argues evergreen framing like "how our roguelike generates dungeons" outlives "day 47") [CONTESTED].
- "Before vs after" with hard cut, lead with the biggest jump (presskit.gg, 2026-02-02).
- "This bug was too funny to fix" / "Should I keep this bug?" (bugs are humanising and shareable; presskit.gg 2026-02-02).
- "Rate my [boss/level/ability] 1-10" or "Which one should I keep, A or B?" (requests for input drove hundreds of comments for The Matriarch, 2022-04-08).
- Niche reference only genre fans get (obscure anime refs fuelled comments; howtomarketagame 2022-02-07).
- Leave one question unanswered to farm comments, then answer with a follow-up video (Acorn 2025-08-10; Matriarch; The Hive 2025 reportedly reposted similar hooks fast once one worked, itch.io devlog summary, https://itch.io/devlog/1164902/10000-wishlists-in-10-days-what-changed-for-the-hive, page not fetched) [ANECDOTAL].

### 2.5 Hook post-mortem diagnostics
- Low "viewed vs swiped" (Shorts) or high 2-second drop (TikTok retention graph): first frame fails. Change the first frame, not the rest.
- Good first 3 s but steep fall at 5-8 s: premise unclear or no escalation.
- Good retention, low wishlists: hook is entertaining but doesn't sell the game (e.g. trend content, generic memes), or the store page doesn't match the clip.
- Indie Game Joe's weakest clips had weak first 3-4 seconds or slow no-gameplay intros (I Am A Caterpillar 18.9K views; The Void 11.3K) vs Retro Rewind opening straight on VHS tapes, 13.7M views (howtomarketagame, 2026-05-07, https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/; that data is X/Twitter video, not TikTok, but the hook lesson transfers).

---

## 3. Content formats for games

Each line: format → why it works → faceless or dev-on-camera → evidence.

1. **Raw gameplay moment (the "clip")**: best 5-20 s of real play, no explanation needed. Faceless. Sledding Game crashes, best Instagram clip 2.3M views (everything-pr citing WN Hub, 2026-10-19). Real gameplay outperforms cinematic trailers on social (80.lv, 2026-08-18).
2. **"This mechanic" explainer**: show the USP plainly and early, then escalate. Faceless with text, or voice-over. Schrodinger's Cat Burglar: 1+ min mechanic video, 100K+ views, ~2K wishlists overnight, 40% of viewers kept watching from the point the mechanic appeared (Acorn Games, 2025-08-10) [VENDOR, ANECDOTAL].
3. **Before/after**: hard cut, biggest improvement first (presskit.gg, 2026-02-02). Faceless. Works for art upgrades, juice/feel passes, lighting.
4. **Satisfying loops**: loops raise rewatch; suits physics, building, idle, cleaning games (presskit.gg, 2026-02-02; Unpacking "task completed" clips, 2021). Faceless. Tiny Glade's first viral TikTok ~9.7M views, part of a campaign that reached 1M+ wishlists with no paid marketing (OP Game Marketing, 2024-08-07, https://opgamemarketing.substack.com/p/tiny-glade-an-indie-game-by-2-devs) [secondary].
5. **Fails, near-misses, chaos**: ragdolls, physics bugs, co-op disasters. Faceless. One 15-second bug clip with a text overlay reportedly reached 500K views (search summary, source unclear) [ANECDOTAL]. Bugs/glitches recommended by presskit.gg (2026-02-02).
6. **Player/streamer reactions**: recorded playtests or creator clips of people screaming/laughing. Needs permission. DON'T SCREAM's marketing was effectively streamer reactions (80.lv, 2026-08-18). Content Warning flooded TikTok/YouTube within hours of its free launch: 6.2M free downloads in 24 h, 1M paid copies in ~2 weeks (everything-pr citing Game World Observer/PCGamesN, 2026-10-19). Playtests double as capture sessions (80.lv, 2026-08-18).
7. **Dev on camera / "game dev reacting"**: dev reacts to their own bug, to player feedback, to comments. Mortal Rite: 253 videos, 126M views, 61,749 wishlists, $0 ads; face + subtitles performed best (Game Developer, 2022-08-22). Presskit.gg says to-camera tends to get higher engagement, not guaranteed (2026-02-02).
8. **"I made a game where…"** / premise pitch: dev or text. Works for high-concept games. Tiny Glade's viral clip was the dev clarifying what the game is (OP Game Marketing, 2024-08-07).
9. **Devlog shorts / "Day N"**: progression, work-in-progress, asking for feedback. Dev-on-camera or voice-over. Mortal Rite formats: concept→final progression, half-finished work asking feedback, simplified game-dev explanations, replies to comments, trends, general game news (Game Developer, 2022-08-22).
10. **Reply-to-comment videos**: TikTok "reply with video". Turns a viral comment into a sequel. Acorn's next-day sequel re-energised both videos (2025-08-10); Larian: fan exchanges become future content (2024-03-19).
11. **Comparisons**: your game vs a famous one, "realistic vs our version", low-poly vs final. Risky with IP; works with the "obscure reference" effect.
12. **Character intro series**: one character per video (howtomarketagame, 2022-02-07); recurring character as face of the channel (Matriarch plan, 2022-04-08).
13. **Challenge/meme formats and trending audio**: cheap (Mortal Rite: trend videos ~1 h vs 3-8 h for standard), but low wishlist yield unless the trend is early and on-theme (Acorn 2025-08-10). Larian used them for BG3, with legal review (2024-03-19).
14. **Creator showcase reposts (earned, not owned)**: "upcoming games you should wishlist" creators. YAPYAP's 1.5M-view announcement reach came mostly from showcase creators repurposing the trailer (howtomarketagame, 2025-10-20, https://howtomarketagame.com/2025/10/20/steam-next-fest-october-2025-checking-in-on-the-games-that-broke-through/). Momento: creator videos totalled 1.6M+ views; the biggest (1M) came from a 62.9K-follower account, not the largest one; only one creator asked for payment (howtomarketagame, 2024-02-07, https://howtomarketagame.com/2024/02/07/how-to-get-tiktok-influencers-to-cover-your-game-and-earn-millions-of-impressions/).
15. **TikTok LIVE**: indie games streamed on TikTok Live found audiences (NBC News, 2024, https://www.nbcnews.com/tech/video-games/tiktok-live-streamers-indie-games-finding-audience-rcna147629) [not analysed in depth].

Faceless vs dev-on-camera:
- Faceless wins when the game is visually self-explanatory (physics, cozy, horror atmosphere, striking art). Lower effort, easier to batch, easier to hand off.
- Dev-on-camera wins when the game needs explaining, when the dev's story is the hook (solo dev, weird project, "I quit my job"), and for devlog/feedback content. It builds follower loyalty that converts better later. It costs more time and exposure.
- Homemade/low-production style often beats polished: higher production value performed worse for one VN dev (howtomarketagame, 2022-02-07); "low production values so your video looks like a typical TikTok" (GDC 2023).

---

## 4. Genre fit

Evidence is thin and mostly anecdotal. General pattern: short video rewards games readable in one glance with sound off, with visible cause→effect, emotional spikes (fear, laughter, satisfaction), or social chaos.

| Genre | Fit | Best formats | Evidence / examples |
|---|---|---|---|
| Horror | Very strong | jump-scare/reaction, atmosphere tease, "rule" premise, streamer reactions | Gamesight data: horror short-form averaged 700K views vs 300K for long-form, "blew all other genres out of the water" (Digiday, 2023-06-01, https://digiday.com/marketing/how-gamers-engagement-with-short-form-video-is-changing/). Horror top genre in Indie Game Joe's clip data (howtomarketagame 2026-05-07). DON'T SCREAM, Content Warning, R.E.P.O. |
| Multiplayer/party/co-op ("friendslop") | Very strong | chaos clips, friend reactions, "send to your group" | Top Steam converters 2024-25 went viral "with influencers and friend groups", especially online co-op (GameDiscoverCo, 2025-10-17, https://newsletter.gamediscover.co/p/the-state-of-steam-wishlist-conversions). YAPYAP 200K+ wishlists pre-Next Fest (howtomarketagame 2025-10-20). The Matriarch (hide-and-seek party). R.E.P.O. ~20K wishlists from ~3.1M short-form views [VENDOR, gamemarketinggenie]. |
| Cozy / building / sim | Strong | satisfying loops, task completion, "organize" hooks, before/after builds | Unpacking 120K followers in ~5 months, toilet-paper video 1.3M views (Victoria Tran, 2021). Tiny Glade 9.7M-view TikTok, 1M+ wishlists (2024-08-07). Momento 1.6M creator views, ~75K wishlists, Discovery Queue boost (2024-02-07). Furnish Master: viral TikToks among top sales drivers, ad-bought wishlists converted worse (GameDiscoverCo, 2025-10-17). |
| Physics / sports / ragdoll | Strong | crashes, near-misses, tricks, fail compilations | Sledding Game: ~15.8K wishlists day one, ~80K first week vs ~7K hoped; 100K copies in 5 days of EA (everything-pr, 2026-10-19, citing WN Hub/Notebookcheck) [secondary; date of first-week figure CONTESTED]. Gamesight: sports *esports-style* content does better long-form (Digiday 2023). |
| Puzzle | Medium-strong if the rule is visual | "can you solve this?", the mechanic's aha moment | Schrodinger's Cat Burglar (Acorn, 2025-08-10). Industry commentary calls puzzle a "surprising viral draw" (indie-games.eu, https://www.indie-games.eu/?p=40375, acc. 2026-12-09) [weak]. |
| Roguelite / action | Medium | broken-build moments, "this run got out of hand", number-go-up escalation, boss one-shots, synergy reveals | No strong sourced short-video case found. Mortal Rite (action RPG) is the best documented: 126M views, 61.7K wishlists via devlog-style content (2022-08-22). Treat as: show the power fantasy peak in frame 1. |
| Platformer | Medium | hard-jump near-misses, speedrun tech, rage moments | An Eggstremely Hard Game video: 945K views, 6,387 wishlists (X/Twitter video, howtomarketagame 2026-05-07). The only 2D sidescroller in that dataset got ~125K views. |
| Shooter / PvP | Medium-weak for short form | clutch plays, movement tech, weapon feel | Gamesight: FPS and PvP get more viewership from 8-20 min long-form than shorter (Digiday, 2023-06-01). |
| Strategy / 4X / management | Weak | "it started small…" time-lapse, huge battle zoom-out, absurd outcome | presskit.gg: poor fit for "spreadsheet-style strategy" (2026-02-02); industry summary: less suited for strategy (gameindustrylibrary, acc. 2026-12-09) [CONSENSUS]. Prefer Reddit/YouTube long-form. |
| Narrative / visual novel / text-heavy RPG | Weak, exceptions | striking art, character intros, emotional single line, main menu | presskit.gg lists narrative and text-heavy RPG as poor fits, A Short Hike as the exception due to visual charm (2026-02-02). Exception: I Just Want to be Single!! menu video 571K views, ~2,900 wishlists (2022-02-07). |
| Simulation (job sims, weird sims) | Strong when absurd | "POV you work at…", satisfying task loops | Furnish Master (GameDiscoverCo 2025-10-17); robot-vacuum cozy sim went viral after making the vacuum sound/cleaning more satisfying (80.lv 2026-08-18). |

Audience caveat: TikTok skews Gen Z and young millennials; fits poorly for audiences 35+ (presskit.gg, 2026-02-02) [VENDOR].

---

## 5. Specs, cadence, captions, cross-posting, conversion

### 5.1 Format
- 9:16 vertical, 1080×1920 export, 30 or 60 fps. 60 fps for fast action; platforms re-encode heavily, so record at the highest quality you can (80.lv, 2026-08-18). Never ask viewers to rotate the phone (Larian, 2024-03-19).
- Safe zones [CONSENSUS]: keep text and key action out of the bottom ~20% (caption, audio name), the right edge (like/comment/share rail) and the top strip. Place text in the upper-middle (search summary, nestscale/quickframe, https://help.quickframe.com/en/articles/10011318-tiktok-creative-best-practices). Design one safe area that works for all three apps.
- Instagram grid shows a 3:4 crop of the cover; keep the cover's subject centred (2025-01).
- Videos up to 3 min that are vertical/square become Shorts on YouTube (2024-10-15).

### 5.2 Length [CONTESTED]
- Old advice: as short as possible, under 15 s, loops (howtomarketagame 2022; Matriarch plan 2022; presskit.gg 2026 says ~15 s works).
- Newer counter-evidence: a 1+ minute mechanic explainer outperformed 15 s clips for Schrodinger's Cat Burglar (Acorn, 2025-08-10); Indie Game Joe posts ~1 minute clips (80.lv, 2026-08-18; howtomarketagame 2026-05-07).
- Synthesis: length = as long as retention holds. Pure spectacle/loop: 6-15 s. Mechanic explainer or story: 30-75 s, with a new beat every 2-3 s. Don't pad to hit TikTok's 1-minute monetisation threshold.

### 5.3 Cadence
- TikTok recommended 3-4 posts/week; start at 1/week minimum (Larian at GDC 2024, 2024-03-19).
- presskit.gg: 2-3/week, batch-edit, 1-2 hours/week total, cross-post a day later (2026-02-02) [VENDOR].
- Mortal Rite posted every ~1.96 days; 3-8 h per standard video (2022-08-22).
- Indie Game Joe: one clip a week, ~30 min of marketing weekly is enough to start (80.lv, 2026-08-18).
- Bugnet: pick a rhythm you can keep in your worst week and hold it for months (2026-06-10).
- Synthesis: 2-3 per week is a sustainable indie target. A burst of many variations matters more around a breakout (post follow-ups within 24-48 h).

### 5.4 Captions / subtitles
- Assume sound off; burn in captions (80.lv 2026-08-18; bugnet 2026-06-10). Mortal Rite: subtitles + face performed best (2022-08-22).
- "~80% scroll with sound off at some point" and "captions +40% watch time" are unsourced vendor stats [CONTESTED, don't quote].
- Burned-in text also feeds TikTok on-screen-text search [CONSENSUS].
- Keep the game's audio meaningful anyway; sound-on viewers decide shares.
- Don't over-text: one hook line + occasional short labels. A wall of text competes with the gameplay (Matriarch plan: "more video and less text", 2022-04-08).

### 5.5 Cross-posting and watermarks
- Export one clean master (no platform watermark) and upload natively to each app. Instagram does not recommend reels with other apps' watermarks (since 2021-02; reaffirmed in 2024-04-30 originality rules).
- Stagger posts by a day or two (presskit.gg 2026-02-02) [VENDOR]. No evidence of a penalty for posting the same own clip on different platforms; the penalty is for watermarks and for reposting others' content.
- Native edits beat straight reposts; Larian found TikTok-specific videos outperformed cross-posts (2024-03-19).
- Instagram's duplicate detection only replaces copies of *someone else's* original; your own clip on your own accounts is fine (2024-04-30).

### 5.6 Converting views to wishlists

Reality-check numbers (all self-reported unless noted):

| Case | Views | Wishlists | WL per 1K views | Source |
|---|---|---|---|---|
| Mortal Rite (TikTok, cumulative) | 126.1M | 61,749 | ~0.5 | Game Developer/GameDiscoverCo, 2022-08-22 |
| The Matriarch (single TikTok) | ~7M (reworked video) | ~7,500 in 3 days | ~1 | Game Developer, 2022-04-08 |
| I Just Want to be Single!! (TikTok) | 571K | ~2,900 | ~5 | howtomarketagame, 2022-02-07 |
| Schrodinger's Cat Burglar (TikTok) | 100K+ | ~2,000 | ~20 (upper bound) | Acorn Games, 2025-08-10 [VENDOR] |
| R.E.P.O. (short-form) | ~3.1M | ~20,000 | ~6.5 | gamemarketinggenie, acc. 2026-12-09 [VENDOR] |
| Fallen Aces (short-form) | ~6.5M | ~25,600 | ~4 | same [VENDOR] |
| 8 X/Twitter video posts by Indie Game Joe | 109K-2.9M | 300-25,424 | median 7.15 (range 2.5-21.2) | howtomarketagame, 2026-05-07 |
| How Many Dudes (2 YouTube Shorts) | n/a | 769 | n/a | howtomarketagame, 2026-08-21 |
| East Asian indie example | 800K | page had ~300 total | <0.5 | eafangames, acc. 2026-12-09, https://eafangames.com/east-asian-indie-games-viral-tiktok-twitch-but-no-steam-sales/ [ANECDOTAL] |

- Mortal Rite: ~1 in 2,000+ viewers wishlisted; daily views correlated closely with daily new wishlists (2022-08-22).
- 2022 rule of thumb: a viral tweet ~50-70 wishlists vs a viral TikTok ~1,000-2,000 (howtomarketagame, 2022-02-07) [2022; dated].
- Planning numbers: 2-7 wishlists per 1K (TikTok views; use *engaged* views for Shorts after 2025-03-31). 10+ per 1K means the clip and the game's pitch line up very well.
- **Wishlist quality**: viral-organic wishlists convert reasonably; ad-bought ones converted worse for Furnish Master (GameDiscoverCo, 2025-10-17). Median week-1 sales ≈ 0.10-0.17× launch wishlists depending on price and size (same source). But: under-converting launches had median 67% reviews vs 91% for top sellers, so virality can't fix a weaker game (same).
- **Spikes fade**: How Many Dudes' Shorts spikes didn't trigger Steam's algorithm; the demo did (2026-08-21). Momento's biggest sustained gain came from Steam's Discovery Queue after external visibility, ~2 weeks of DQ featuring (2024-02-07). Plan short-video pushes so a spike lands within days of a demo launch, Next Fest or launch.

CTA mechanics:
- Make the Steam page exist before the clip that might go viral. Sledding Game posted clips for a month before the page; day-one 15.8K wishlists (2026-10-19, secondary).
- End card: game name + key art + "Wishlist on Steam", on screen ≥3 s (howtomarketagame, 2022-02-07). Key art in the last frames helps people who can't spell the title (Acorn, 2025-08-10).
- Say openly that wishlisting is a free way to support the dev (Mortal Rite, 2022-08-22).
- Link: TikTok bio (personal accounts reportedly need 1,000 followers; business-account route varies by region [CONTESTED], https://buffer.com/resources/how-to-put-a-link-in-tiktok-bio), Instagram bio, YouTube channel links + Related video. Linktree used by The Matriarch (2022).
- Pinned comment with the game's exact Steam name (works as copyable text even where links aren't clickable).
- Reply to commenters ("demo is playable now") instead of hammering "wishlist" (Acorn, 2025-08-10).
- Dedicated "please wishlist" videos underperform (howtomarketagame, 2022-02-07). The CTA goes at the end of a good video, not as the video.
- Tracking: Steam UTM links tracked only ~10% of TikTok traffic for one dev (howtomarketagame, 2022-02-07); most viewers search Steam by name instead (Acorn saw direct Steam searches rise, 2025-08-10). Correlate daily views vs daily wishlists instead of trusting UTM.
- Paid TikTok ads: rarely pay off for indies (long funnel). Exception: Spark Ads boosting an organic winner with $50-100 (presskit.gg, 2026-02-02) [VENDOR]. LORT spent on TikTok ads at announcement and was disappointed (same). Zukowski's ballpark for paid social is ~1 wishlist per dollar (as reported by gamemarketinggenie) [secondhand].

---

## 6. Capture and editing for games

### 6.1 Build a capture mode into the game (biggest lever)
- Toggles for: HUD off, UI off, debug overlays off, cursor off, damage numbers on/off, photo mode / free camera, slow motion, time-of-day lock.
- A **vertical camera mode**: render at 1080×1920 (or a 9:16 viewport) with the camera re-framed for portrait (pulled back, higher FOV, or follow offset), instead of cropping 16:9 later. Cropping a 16:9 frame to 9:16 keeps only ~32% of the width; HUD and action at the edges get cut. If you must crop, design the game's action to stay central or keyframe the crop.
- **Replay/seed tools**: deterministic seed + input recording lets you reproduce a great moment and re-render it with a different camera, HUD off, at higher quality. Use seeds to farm rare outcomes (a 10-enemy chain, a perfect near-miss) on purpose. Ground clips in real play events; staged-looking clips read as fake.
- Godot: Movie Maker mode (`--write-movie out.avi --fixed-fps 60`) renders non-real-time with perfect frame pacing, no dropped frames, even if the PC can't run the scene in real time; PNG+WAV output for lossless editing (Godot docs, https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html, acc. 2026-12-09). Can't toggle while running; launch a second instance to record.
- Unity: Recorder package (Editor only, not in builds), constant frame rate via Target FPS; H.264/VP8/ProRes outputs (https://docs.unity3d.com/Packages/com.unity.recorder@latest/index.html, acc. 2026-12-09).
- Unreal: Movie Render Queue for offline, deterministic renders (not researched in depth here).
- Real-time capture: OBS (with Aitum Vertical plugin for a simultaneous 9:16 canvas; recent versions need OBS 31.1+, https://github.com/Aitum/obs-vertical-canvas/releases); Steam Game Recording (beta June 2024) records in the background and exports clips to MP4 (Steam Support, https://help.steampowered.com/faqs/view/23B7-49AD-4A28-9590). Good for catching unplanned moments during playtests.
- Record playtests always; unscripted funny moments often beat staged footage (80.lv, 2026-08-18). Content Warning built footage export into the game itself, turning players into distributors (everything-pr, 2026-10-19).

### 6.2 Recording settings
- Record at 60 fps (or 120 for slow-mo), high bitrate (CQP/CRF ~15-18 or lossless intermediate), native resolution or higher; deliver 1080×1920.
- Record game audio and SFX on separate tracks from music if possible, so you can remix.
- Keep a "clip library": tag every capture by mechanic, emotion and genre-hook so batch-editing takes minutes (presskit.gg: 10-15 min per edit when batched, 2026-02-02).

### 6.3 Sound in clips
- Sound is a hook for sound-on viewers: a crunchy impact, a scream, a satisfying "ding". The robot-vacuum game went viral after making vacuum sounds and wall bumps more satisfying (80.lv, 2026-08-18). A small personality sound effect correlated with a like spike for Acorn (2025-08-10) [ANECDOTAL].
- Mix SFX above music; music under gameplay at low level. Trending audio at very low volume under game audio is a common trick (howtomarketagame 2022 says trending sound helps even muted) [ANECDOTAL].
- Business/brand accounts can't use most commercial music on TikTok/IG; use your soundtrack or licensed libraries (Larian legal warning, 2024-03-19).
- Never put a voiceover that waits 3 seconds before saying anything.

### 6.4 Editing pace [CONSENSUS]
- Cut every 1-3 s on spectacle clips; hold long enough for a mechanic to read on explainers.
- Start mid-action; cut the wind-up. End on the payoff or loop point (last frame flows into first).
- Zoom/crop in post to emphasise the key object; the phone screen is small.
- Escalate: each beat bigger than the last. Payoff before the end card.
- The Matriarch's ~1M overnight TikTok was the trailer re-cut with "more dynamic editing and many quick clips" (2022-04-08).

---

## 7. Common mistakes

1. **Posting the cinematic or Steam trailer as a short.** Logo and mood shots eat the first 3 seconds. Real gameplay outperforms cinematics (80.lv, 2026-08-18). Re-cut it, gameplay first.
2. **Logo/studio splash first.** Brand at the end only.
3. **No hook / slow build.** "The Void" (slow no-gameplay intro) 11.3K views vs immediate-hook clips in millions (howtomarketagame, 2026-05-07).
4. **Saving the best moment for the end.** Strangers need it up front (80.lv, 2026-08-18).
5. **Genre description instead of player action** ("a roguelite deckbuilder" vs what you *do*).
6. **Too much text**, tiny text, or text under the UI overlays.
7. **Landscape video with black bars**, or a 16:9 crop that cuts off the action.
8. **Other platforms' watermarks** on Reels/Shorts.
9. **Too polished / ad-like**; "make a TikTok that looks like a TikTok" (GDC 2023).
10. **Chasing unrelated trends** for views that don't convert (Acorn 2025-08-10).
11. **Only posting "please wishlist" videos** (underperform; howtomarketagame 2022).
12. **No Steam page / no link ready** when a clip pops.
13. **Judging by views alone.** Track wishlists per 1K and retention (Mortal Rite: watch-through matters more than raw views, 2022-08-22).
14. **Deleting flops / giving up after 5 posts.** Each video is a fresh roll; old videos can revive (howtomarketagame 2022; Acorn 2025).
15. **Not following up a hit.** Post sequels and variations within 24-48 h; reply to comments with video.
16. **Expecting virality to rescue a weak game or replace Steam beats.** Social media is "tiny kindling"; demos and Next Fest are the logs (howtomarketagame, 2026-08-21). Viral-driven games with poor reviews under-convert (GameDiscoverCo, 2025-10-17).
17. **Policy violations** that kill reach (Larian's "Don't show hole", 2024-03-19); check recommendation guidelines for gore/sexual content, which may be allowed but not recommended (Instagram, 2024-04-30).
18. **Paid TikTok ads at announcement** without an organic winner to boost (LORT, presskit.gg 2026-02-02).
19. **Clip promises a different game than the store page.** Capsule and trailer opening must match the clip's promise (gamemarketinggenie, acc. 2026-12-09).

---

## 8. Workflow template for the skill

1. Find 3-5 "clippable" moments per week during normal dev/playtests (capture mode always available).
2. For each moment, write 2-3 hooks (visual-first frame + text line variants).
3. Edit vertical master, clean, captions burned in, end card 3 s.
4. Post to TikTok; Trial Reel variants on Instagram; Short with a search-style title and Related video link; stagger by a day.
5. After 48 h: log views (engaged views on Shorts), retention at 3 s, avg % watched, shares/sends, saves, and Steam wishlists that day.
6. Kill, iterate or double down: re-edit near-misses with a new first 2 seconds; make 2-3 follow-ups for any winner within 48 h.
7. Time bursts to land just before a demo drop, Next Fest or launch.

---

## 9. Source list (with dates)

Official platform sources
- TikTok, How TikTok recommends videos #ForYou, 2020-06-18: https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/
- TikTok, Creator Rewards Program, 2024-03-18: https://newsroom.tiktok.com/introducing-the-new-creator-rewards-program
- TikTok transparency, recommendation system (undated): https://www.tiktok.com/transparency/recommendation-system/
- Instagram for Creators, recommendations and originality, 2024-04-30: https://creators.instagram.com/recommendations-and-originality
- Meta, Trial Reels, 2024-12: https://about.fb.com/news/2024/12/trial-reels-try-content-non-followers/
- YouTube Help, Shorts view counting (2025-03-31 change): https://support.google.com/youtube/answer/10059070
- YouTube Help, three-minute Shorts: https://support.google.com/youtube/answer/15424877
- YouTube blog, Debunking Shorts myths, 2025-05-06: https://blog.youtube/creator-and-artist-stories/debunking-common-myths-about-youtube-shorts/
- YouTube Help, links: https://support.google.com/youtube/answer/13748639
- Godot docs, Creating movies: https://docs.godotengine.org/en/stable/tutorials/animation/creating_movies.html
- Unity Recorder docs: https://docs.unity3d.com/Packages/com.unity.recorder@latest/index.html
- Steam Game Recording support: https://help.steampowered.com/faqs/view/23B7-49AD-4A28-9590

Game-marketing sources
- howtomarketagame, Seven tips for TikTok, 2022-02-07: https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/
- howtomarketagame, TikTok influencers (Momento), 2024-02-07: https://howtomarketagame.com/2024/02/07/how-to-get-tiktok-influencers-to-cover-your-game-and-earn-millions-of-impressions/
- howtomarketagame, Next Fest Oct 2025 breakouts, 2025-10-20: https://howtomarketagame.com/2025/10/20/steam-next-fest-october-2025-checking-in-on-the-games-that-broke-through/
- howtomarketagame, Viral tweets 2026 (WL per 1K), 2026-05-07: https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/
- howtomarketagame, How Many Dudes part 3, 2026-08-21: https://howtomarketagame.com/2026/08/21/part-3-the-week-of-the-golden-age-how-many-dudes/
- GameDiscoverCo, Mortal Rite 120M views / 60K wishlists, 2022-08-22: https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-
- GameDiscoverCo, State of wishlist conversions 2024-25, 2025-10-17: https://newsletter.gamediscover.co/p/the-state-of-steam-wishlist-conversions
- Game Developer, The Matriarch 400→20K wishlists, 2022-04-08: https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral
- Game Developer, Grace Curtis GDC 2023, 2023-04-14: https://www.gamedeveloper.com/marketing/6-tips-for-finding-your-voice-on-tiktok-and-making-your-game-go-viral
- Game Developer, Larian BG3 TikTok GDC 2024, 2024-03-19: https://gamedeveloper.com/marketing/5-tips-for-a-successful-tiktok-account-from-the-guy-who-runs-baldur-s-gate-3-s-
- Victoria Tran, Unpacking TikTok strategy (covers 2021): https://www.victoriatran.com/writing/unpacking-tiktok-strategy
- 80.lv, Indie Game Joe, 2026-08-18: https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe
- presskit.gg TikTok field guide, 2026-02-02: https://presskit.gg/field-guides/tiktok-indie-game-marketing [VENDOR]
- Acorn Games, TikTok 2025 guide, 2025-08-10: https://acorngames.gg/blog/2025/8/10/the-indie-devs-guide-to-mastering-tiktok-in-2025 [VENDOR]
- Everything-PR, Content Warning and Sledding Game, 2026-10-19: https://everything-pr.com/indie-games-viral-tiktok
- OP Game Marketing, Tiny Glade, 2024-08-07: https://opgamemarketing.substack.com/p/tiny-glade-an-indie-game-by-2-devs
- Digiday/Gamesight, genres and short-form, 2023-06-01: https://digiday.com/marketing/how-gamers-engagement-with-short-form-video-is-changing/
- Bugnet, YouTube Shorts for indie marketing, 2026-06-10: https://bugnet.io/blog/youtube-shorts-for-indie-game-marketing [VENDOR]
- Game Marketing Genie, short-form conversion (undated, acc. 2026-12-09): https://gamemarketinggenie.com/blog/short-form-video-marketing-for-games-and-what-converts/ [VENDOR]
- Keywords Everywhere Instagram tracker (Mosseri quotes), updated 2026-09-06: https://keywordseverywhere.com/news/instagram-algorithm-updates/how-the-instagram-algorithm-works/

Gaps worth filling later: an official 2025-26 TikTok statement on ranking or search; a sourced roguelite or strategy short-video case with numbers; Unreal Movie Render Queue specifics; primary text of Instagram's April 2026 originality update.
