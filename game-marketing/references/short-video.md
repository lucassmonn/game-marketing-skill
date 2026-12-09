# Short video: TikTok, Instagram Reels, YouTube Shorts

Purpose: decide what to post on vertical-video platforms, how to open each clip, and how to turn views into wishlists.
Last reviewed: 2026-12

Contents
1. What short video can and cannot do
2. How the platforms rank content (volatile)
3. Hooks: the first 1-1.5 seconds
4. Format catalogue
5. Genre to format
6. Length, cadence, specs, captions, cross-posting
7. From views to wishlists
8. Common mistakes
9. Weekly workflow

## 1. What short video can and cannot do

Treat each clip as a cheap lottery ticket, not as the plan. Most organic videos stay under 1,000 views
([presskit.gg](https://presskit.gg/field-guides/tiktok-indie-game-marketing), 2026, vendor data), and the ones that
break out mostly do so because the game already had a moment a stranger wanted to watch. If the core mechanic can't
be understood with the sound off in about two seconds, editing will not rescue it
([80.lv, Indie Game Joe](https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe),
2026). When that is the case, say so and send the user to `marketability-and-genres.md` and `wow-moments.md` before
planning a posting schedule.

Short video pays off when three things line up: a readable moment, a Steam page that already exists, and a Steam
event (demo, Next Fest, launch) close enough to catch the spike. Section 7 explains why the third one matters most.

## 2. How the platforms rank content (volatile)

All three apps run roughly the same loop. A new video goes to a small test audience; if those people watch to the
end, rewatch, share or save at a high rate, it moves to a larger pool. Instagram states this officially and adds
that followers are not required
([Instagram for Creators](https://creators.instagram.com/recommendations-and-originality), 2024). TikTok says
follower count and past hits are not direct ranking factors and that finishing a longer video is a strong signal
([TikTok newsroom](https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/), 2020, still the primary
official statement).

What follows for the developer:

- Each video is judged mostly on its own. A flop does not poison the next post
  ([Grace Curtis, GDC](https://www.gamedeveloper.com/marketing/6-tips-for-finding-your-voice-on-tiktok-and-making-your-game-go-viral), 2023),
  so never delete flops and never stop after five posts.
- Retention is the gate. Likes and shares only count once people stayed.
- Precise thresholds you see online ("70% completion unlocks the next pool") have no primary source. Do not quote
  them to the user.

Platform specifics, all (volatile):

| | TikTok | Instagram Reels | YouTube Shorts |
|---|---|---|---|
| Named signals | completion, rewatch, interactions ([TikTok](https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you/), 2020) | watch time, likes, sends via DM ([Mosseri via Keywords Everywhere](https://keywordseverywhere.com/news/instagram-algorithm-updates/how-the-instagram-algorithm-works/), 2025) | no official weights; Studio shows "viewed vs. swiped away" |
| Max length | long uploads allowed | 3 min since Jan 2025 ([Social Media Today](https://www.socialmediatoday.com/news/instagram-officially-expands-reels-length-to-3-minutes/737766/), 2025) | vertical up to 3 min counts as a Short ([YouTube Help](https://support.google.com/youtube/answer/15424877), 2024) |
| Test before followers | none built in | Trial Reels ([Meta](https://about.fb.com/news/2024/12/trial-reels-try-content-non-followers/), 2024) | none |
| Clickable link | bio only, with follower or account-type conditions (contested) | bio only | channel links and the "Related video" field; not in description or comments ([TechCrunch](https://techcrunch.com/2023/08/10/youtube-is-disabling-links-on-shorts-to-cut-down-on-spam), 2023) |
| Shelf life | days (consensus) | days to weeks | months, via search ([Bugnet](https://bugnet.io/blog/youtube-shorts-for-indie-game-marketing), 2026, vendor data) |

Notes that change decisions:

- **TikTok search.** Put the words a player would search ("cozy game", "roguelike", "horror demo") in the caption,
  the on-screen text and the speech. Third-party guides say TikTok indexes all three; TikTok has not documented it
  ([Seosherpa](https://seosherpa.com/tiktok-search-engine/), 2026, unverified). The popular line "Gen Z uses TikTok
  instead of Google" is overstated: Adobe's own survey had that share falling from 8% to 4% between 2024 and 2026
  ([Adobe](https://www.adobe.com/express/learn/blog/using-tiktok-as-a-search-engine), 2026).
- **TikTok in the US.** The US joint venture formed in January 2026 and promised to retrain the recommender; as of
  November 2026 no finished retraining had been announced
  ([9to5Mac](https://9to5mac.com/2026/01/23/tiktok-is-officially-us-owned-for-american-users-heres-whats-changing/), 2026).
  Treat any blog describing "the new US algorithm rules" as unverified.
- **TikTok's 1-minute rule** is a payout rule for the Creator Rewards Program
  ([TikTok](https://newsroom.tiktok.com/introducing-the-new-creator-rewards-program), 2024), not a reach rule. A
  developer who isn't monetising should let retention set the length.
- **Reels: build for sends.** Sends matter most for reaching non-followers (Mosseri, 2025, link above). Co-op chaos,
  relatable fails and "this is us" moments are the clips people forward to a friend.
- **Trial Reels** go to non-followers first, show insights after about 24 hours, and don't affect your normal Reels'
  ranking ([TechCrunch](https://techcrunch.com/2024/12/10/instagram-rolls-out-trial-reels-that-arent-shown-to-a-creators-followers), 2024).
  Use them to A/B test openings: the same clip with two different first two seconds. This matters for small accounts
  whose followers are friends and other developers, who are the wrong audience to test on.
- **Instagram originality.** Reels carrying another app's watermark are not recommended, and when identical content
  exists only the original is pushed ([Instagram](https://creators.instagram.com/recommendations-and-originality), 2024).
  Your own logo is fine. Your own clip posted on your own accounts on several apps is fine.
- **Shorts view counts are inflated since 31 March 2025.** A view now counts on every start or replay; the old
  metric survives as "engaged views" ([YouTube Help](https://support.google.com/youtube/answer/10059070), 2025). Use
  engaged views for any wishlists-per-1,000 maths.
- **Shorts and long-form use separate recommenders.** YouTube says it has seen no evidence that Shorts hurt a
  channel's long videos ([YouTube blog](https://blog.youtube/creator-and-artist-stories/debunking-common-myths-about-youtube-shorts/), 2025).
  Posting Shorts on the devlog channel is safe.
- **Shorts titles work as search queries.** "Physics sledding game where every crash is different" outlives "check
  this out" (Bugnet, 2026, vendor data). A vertical video under 3 minutes becomes a Short whether you want it or not;
  upload 16:9 if you need long-form treatment.
- **Diagnostics.** Low "viewed vs. swiped" on Shorts or a cliff in the first 2 seconds of TikTok's retention graph
  means the first frame failed; change the opening only. Good opening, steep fall at 5-8 s: the premise is unclear or
  nothing escalates. Good retention, few wishlists: the clip entertains but does not sell the game, or the store page
  promises something else.

## 3. Hooks: the first 1-1.5 seconds

Budget: viewers decide in about 1.5 seconds, mostly with the sound off
([80.lv](https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe), 2026).
Working rule: frame 1 is gameplay already in motion at its most interesting point. Seconds 0-2 answer "what is
this"; seconds 2-5 answer "why is it different"; the payoff lands before patience runs out. No logo, no studio
splash, no "hey guys".

Three hook layers, best stacked:

- **Visual**: the image alone stops the thumb. A ragdoll crash, an object appearing, an unusual art style. This is
  the faceless account's main tool. Sledding Game's crashes "need no explanation"
  ([Everything-PR](https://everything-pr.com/indie-games-viral-tiktok), 2026).
- **Text**: 3-8 words on the first frame that add the "why". High contrast, readable in one second, inside the safe
  area (section 6).
- **Spoken**: the developer on camera saying the premise, always with burned-in subtitles. Mortal Rite found face
  plus subtitles performed best
  ([Game Developer](https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-), 2022, anecdotal).

Pitch the verb, not the genre. "Play as baby piglets and build your house hay by hay" beats "a cozy building sim"
(Indie Game Joe, 80.lv, 2026). A one-line rule is the strongest hook a game can have: DON'T SCREAM's is "if you
scream, you restart" (same source).

The cheapest pattern interrupt for a game is a fail, a crash or an absurd result in frame 1. Keep it looking like a
native post; Grace Curtis's advice was to "make a TikTok that looks like a TikTok"
([GDC](https://www.gamedeveloper.com/marketing/6-tips-for-finding-your-voice-on-tiktok-and-making-your-game-go-viral), 2023).

### Hook templates

Fill the brackets with the game's real verbs and numbers. Sourced patterns first, common practice after.

| Template | Example use | Source |
|---|---|---|
| "If you [action], you [consequence]." | rule-premise games | DON'T SCREAM ([80.lv](https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe), 2026) |
| "Can you beat this?" (a challenge, not a boast) | hard jumps, puzzles | beat "this level is impossible" ([HTMAG](https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/), 2022) |
| Question to the viewer, then the clip, then the CTA | any | The Matriarch ([Game Developer](https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral), 2022) |
| "My game's main menu" (only if striking) | art-led games | 571K views, ~2,900 wishlists (HTMAG, 2022, link above) |
| An in-game debate ("which way does the toilet roll go?") | cozy, sims | Unpacking, 1.3M views in a week ([Victoria Tran](https://www.victoriatran.com/writing/unpacking-tiktok-strategy), 2021) |
| "Which one should I keep, A or B?" / "Rate this boss 1-10" | devlog accounts | drove hundreds of comments for The Matriarch (2022, link above) |
| "I made a game where [absurd premise]." | high-concept games | common practice |
| "POV: you [player fantasy]." | sims, horror, job sims | common practice |
| "This bug was too funny to fix." | physics, comedy | [presskit.gg](https://presskit.gg/field-guides/tiktok-indie-game-marketing), 2026, vendor data |
| "Before / after" with the biggest jump first | art passes, juice passes | presskit.gg, 2026, vendor data |
| "This happened once in [N] runs." | roguelites, sims | honest framing for rare seeds (see `wow-moments.md`) |
| A reference only genre fans get | niche genres | fuelled comments (HTMAG, 2022) |

Leaving one question open in the clip earns comments; answer the best one with a reply video the next day
([Acorn Games](https://acorngames.gg/blog/2025/8/10/the-indie-devs-guide-to-mastering-tiktok-in-2025), 2025, vendor data).

## 4. Format catalogue

Faceless suits games that explain themselves visually (physics, cozy, horror atmosphere, striking art); it is
cheaper, easier to batch and easy to hand off. On-camera suits games that need explaining, or where the developer's
story is part of the hook; it builds loyalty but costs time and exposure. Low production often beats polish here
([HTMAG](https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/), 2022).

| Format | What it is | Fits when | Face | Evidence |
|---|---|---|---|---|
| Raw moment | 5-20 s of real play, no explanation | the moment reads alone | faceless | Sledding Game's best Instagram clip, 2.3M views ([Everything-PR](https://everything-pr.com/indie-games-viral-tiktok), 2026, secondary) |
| Mechanic explainer | show the unique mechanic early, then escalate | the twist needs 20-60 s | faceless with text, or voice-over | Schrodinger's Cat Burglar: 100K+ views, ~2K wishlists overnight ([Acorn](https://acorngames.gg/blog/2025/8/10/the-indie-devs-guide-to-mastering-tiktok-in-2025), 2025, vendor data) |
| Before/after | hard cut between old and new | art, lighting, feel upgrades | faceless | presskit.gg, 2026, vendor data |
| Satisfying loop | a task that completes, last frame flows into first | building, cleaning, physics, idle | faceless | Tiny Glade's first viral TikTok, ~9.7M views ([OP Game Marketing](https://opgamemarketing.substack.com/p/tiny-glade-an-indie-game-by-2-devs), 2024, secondary) |
| Fails and chaos | ragdolls, near-misses, co-op disasters | physics, party, platformers | faceless | presskit.gg, 2026; see `wow-moments.md` |
| Player or streamer reactions | real people screaming or laughing | horror, party, rule-premise games | faceless (needs consent) | DON'T SCREAM's marketing was mostly streamer reactions (80.lv, 2026) |
| Developer on camera | reacting to a bug, a comment, a playtest | the story is the dev or the game needs explaining | on-camera | Mortal Rite: 253 videos, 126M views, 61,749 wishlists, no ads ([Game Developer](https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-), 2022) |
| "I made a game where..." | the premise in one line | high-concept games | either | Tiny Glade's viral clip was the dev clarifying what it is (OP Game Marketing, 2024) |
| Devlog / "Day N" | work in progress, asking for feedback | long campaigns, solo devs | either | serial "Day N" needs 2+ posts a week (presskit.gg, 2026); evergreen titles outlive "day 47" (Bugnet, 2026) (contested) |
| Reply to comment | a video answering a comment | after any clip that drew questions | either | a next-day sequel revived both videos (Acorn, 2025, vendor data) |
| Character intro series | one character per post | games with a cast | faceless | HTMAG, 2022 |
| Trend or meme audio | trending format with your footage | the trend is early and on-theme | either | cheap to make, but trend audiences rarely wishlist (Acorn, 2025, vendor data) |
| Creator showcase (earned) | "upcoming games to wishlist" creators reuse your trailer | after a trailer or page launch | n/a | YAPYAP's 1.5M-view announcement reach came mostly from such creators ([HTMAG](https://howtomarketagame.com/2025/10/20/steam-next-fest-october-2025-checking-in-on-the-games-that-broke-through/), 2025); Momento's biggest creator video (1M) came from a 62.9K-follower account ([HTMAG](https://howtomarketagame.com/2024/02/07/how-to-get-tiktok-influencers-to-cover-your-game-and-earn-millions-of-impressions/), 2024) |

Never post the Steam or cinematic trailer as-is. Re-cut it gameplay first; The Matriarch's breakout was a trailer
recut with quicker, more dynamic cuts (2022, link above).

## 5. Genre to format

Short video rewards games that read in one glance with the sound off and that produce visible cause and effect,
emotional spikes or social chaos. Evidence per genre is thin and mostly anecdotal. For genre positioning beyond
video, see `marketability-and-genres.md`.

| Genre | Fit | Lead formats | Evidence |
|---|---|---|---|
| Horror | very strong | reactions, rule premise, atmosphere tease | horror short-form averaged 700K views vs 300K long-form in Gamesight data ([Digiday](https://digiday.com/marketing/how-gamers-engagement-with-short-form-video-is-changing/), 2023) |
| Co-op / party | very strong | chaos clips, friend reactions, "send this to your group" | top 2024-25 Steam converters spread through influencers and friend groups ([GameDiscoverCo](https://newsletter.gamediscover.co/p/the-state-of-steam-wishlist-conversions), 2025) |
| Cozy / building | strong | satisfying loops, before/after, in-game debates | Unpacking, Tiny Glade (above) |
| Physics / sports / ragdoll | strong | crashes, near-misses, trick shots | Sledding Game: ~15.8K wishlists on page day one after a month of clips ([Everything-PR](https://everything-pr.com/indie-games-viral-tiktok), 2026, secondary) |
| Job and absurd sims | strong | "POV: you work at...", task loops | a robot-vacuum sim took off after its cleaning sounds were made more satisfying (80.lv, 2026, anecdotal) |
| Puzzle | medium if the rule is visual | "can you solve this?", the aha moment | Schrodinger's Cat Burglar (Acorn, 2025) |
| Roguelite / action | medium | broken builds, number escalation, boss one-shots | no strong sourced short-video case; show the power peak in frame 1 |
| Platformer | medium | hard jumps, near-misses, rage | An Eggstremely Hard Game: 945K views, 6,387 wishlists, on X ([HTMAG](https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/), 2026) |
| Shooter / PvP | medium-weak | clutch plays, movement tech | FPS and PvP drew more views from 8-20 min videos (Digiday, 2023) |
| Strategy / 4X | weak | time-lapse "it started small", huge zoom-out | poor fit for spreadsheet strategy (presskit.gg, 2026, vendor data); put effort into Reddit and long YouTube instead |
| Narrative / VN | weak, with exceptions | striking art, one emotional line, character intro | the main-menu exception above (HTMAG, 2022) |

TikTok skews young; for an audience mostly over 35, weight Reels and Shorts more and TikTok less (presskit.gg, 2026,
vendor data).

## 6. Length, cadence, specs, captions, cross-posting

**Length** (contested). Older advice said under 15 seconds, looping
([HTMAG](https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/), 2022).
Newer cases have 1-minute explainers beating 15-second clips (Acorn, 2025; Indie Game Joe, 80.lv, 2026). Rule: as
long as retention holds. Spectacle and loops 6-15 s; mechanic explainers and stories 30-75 s with a new beat every
2-3 seconds. Cut both lengths from the same moment when unsure.

**Cadence.** Reported rhythms range from one clip a week (Indie Game Joe, 80.lv, 2026) through 3-4 a week
(TikTok's advice relayed by Larian, [Game Developer](https://gamedeveloper.com/marketing/5-tips-for-a-successful-tiktok-account-from-the-guy-who-runs-baldur-s-gate-3-s-), 2024)
to one every two days (Mortal Rite, 2022). Recommend 2-3 a week for a small team, at a rhythm they can hold in their
worst week for months. The exception is a breakout: post two or three follow-ups within 24-48 hours.

**Specs basics.** 9:16, 1080x1920, 30 or 60 fps (60 for fast action). Keep text and key action out of the bottom
fifth, the right-hand button rail and the top strip; one centred safe area works for all three apps (consensus).
Keep the cover subject centred, since Instagram's grid shows a 3:4 crop
([Business Today](https://www.businesstoday.in/technology/news/story/instagram-head-announces-big-changes-3-minute-reels-and-new-look-for-profile-grid-461527-2025-01-21), 2025).
Export settings, capture mode and vertical framing are in `capture-and-editing.md`.

**Captions.** Assume sound off and burn the captions in. One hook line plus the odd short label; a wall of text
competes with the gameplay. Keep game audio meaningful anyway, because sound-on viewers decide shares. Business
accounts can't use most commercial music; use the soundtrack or a licensed library (Larian, 2024, link above).

**Hashtags.** A handful at most: one game-specific tag plus genre tags (Larian, 2024). Instagram caps hashtags at
five per post since December 2025 (Keywords Everywhere, 2026) (volatile). They help targeting, not reach.

**Cross-posting.** Export one clean master with no platform watermark and upload it natively to each app, staggered
by a day (presskit.gg, 2026, vendor data). Edits made for one platform tend to beat straight reposts (Larian, 2024).

## 7. From views to wishlists

Plan with **2-7 wishlists per 1,000 views**; 10-20 per 1,000 means the clip and the game's pitch line up very well.
Use TikTok views and Shorts engaged views. Reported cases, all self-reported:

| Case | Views | Wishlists | Per 1K | Source |
|---|---|---|---|---|
| Mortal Rite, all TikToks | 126.1M | 61,749 | ~0.5 | [Game Developer](https://www.gamedeveloper.com/game-platforms/this-game-used-tiktok-to-get-120m-views-60k-steam-wishlists-), 2022 |
| The Matriarch, one TikTok | ~7M | ~7,500 in 3 days | ~1 | [Game Developer](https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral), 2022 |
| I Just Want to be Single!!, one TikTok | 571K | ~2,900 | ~5 | [HTMAG](https://howtomarketagame.com/2022/02/07/seven-great-tips-for-marketing-your-indie-game-on-tiktok/), 2022 |
| Fallen Aces, short-form | ~6.5M | ~25,600 | ~4 | [Game Marketing Genie](https://gamemarketinggenie.com/blog/short-form-video-marketing-for-games-and-what-converts/), 2026, vendor data |
| R.E.P.O., short-form | ~3.1M | ~20,000 | ~6.5 | same, vendor data |
| Eight Indie Game Joe video posts on X | 109K-2.9M each | 300-25,424 | median ~7 (2.5-21) | [HTMAG](https://howtomarketagame.com/2026/05/07/2026-tips-for-making-your-tweets-go-viral/), 2026 |
| Schrodinger's Cat Burglar, one TikTok | 100K+ | ~2,000 | up to ~20 | [Acorn](https://acorngames.gg/blog/2025/8/10/the-indie-devs-guide-to-mastering-tiktok-in-2025), 2025, vendor data |

Use these to set expectations out loud. A user hoping for 10,000 wishlists from short video needs somewhere around
1.5-5 million views at planning rates.

### The spike fades without a Steam moment

How Many Dudes got 769 wishlists from two successful Shorts, but Steam's own algorithm did not react; growth came
when the demo launched. Chris Zukowski calls social media "tiny kindling" next to demos and Next Fest
([HTMAG](https://howtomarketagame.com/2026/08/21/part-3-the-week-of-the-golden-age-how-many-dudes/), 2026).
Momento's largest sustained gain came after the external buzz, from about two weeks of Discovery Queue featuring
([HTMAG](https://howtomarketagame.com/2024/02/07/how-to-get-tiktok-influencers-to-cover-your-game-and-earn-millions-of-impressions/), 2024).

Decision rules:

- No Steam page yet: build the page before pushing clips. Sledding Game posted clips for a month before its page went
  up and collected ~15.8K wishlists on day one (Everything-PR, 2026, secondary).
- Page live, no event soon: keep a steady low cadence and save the strongest moments.
- Event within 2-3 weeks (demo, festival, Next Fest, launch): concentrate the best clips and follow-ups so any spike
  lands inside the event window, when Steam is already paying attention. Details in `steam.md` and
  `campaign-plan.md`.
- Virality cannot save a weaker game: launches that under-converted had a median 67% positive reviews against 91%
  for top converters ([GameDiscoverCo](https://newsletter.gamediscover.co/p/the-state-of-steam-wishlist-conversions), 2025).

### Call to action

- End card: name, key art and "Wishlist on Steam", held at least 3 seconds (HTMAG, 2022). Key art helps people who
  can't spell the title (Acorn, 2025).
- Put the exact Steam name in a pinned comment as copyable text, since links there are not clickable.
- Links live in the bio (TikTok, Instagram), the channel header and the Short's "Related video" field, pointing at a
  long video whose description carries the Steam link
  ([Tubefilter](https://tubefilter.com/2023/09/01/youtube-related-links-multi-format-creators-shorts-live-long-form/), 2023) (volatile).
- Say plainly that a wishlist is a free way to help (Mortal Rite, 2022). Answer commenters with "the demo is live"
  rather than repeating "wishlist". Videos whose whole point is "please wishlist" underperform (HTMAG, 2022).
- Don't trust UTM links alone here: one developer's links caught only ~10% of TikTok traffic (HTMAG, 2022), because
  most viewers search Steam by name. Compare daily views with daily wishlists instead; Mortal Rite saw the two track
  each other closely (2022). See `metrics.md`.
- Paid boosting: only for a clip that already won organically, with a small budget
  ([presskit.gg](https://presskit.gg/field-guides/tiktok-indie-game-marketing), 2026, vendor data). Ad-bought
  wishlists converted worse than viral-organic ones for Furnish Master (GameDiscoverCo, 2025).

## 8. Common mistakes

1. Posting the cinematic trailer as a short. Logo and mood shots eat the decision window.
2. Saving the best moment for the end. Strangers need it in frame 1.
3. Describing the genre instead of showing the verb.
4. Too much text, tiny text, or text under the app's buttons.
5. Landscape footage with black bars, or a 16:9 crop that cuts the action off the sides.
6. Another app's watermark on Reels or Shorts.
7. Looking like an ad. Native, slightly rough posts are skipped less.
8. Chasing unrelated trends for views that never become wishlists (Acorn, 2025, vendor data).
9. No Steam page, or no way to find it, when a clip takes off.
10. Judging by views. Track wishlists per 1,000 views and retention per clip.
11. Not following up a hit within 48 hours.
12. A clip that promises a different game from the store page. The capsule and the trailer's opening must match what
    the clip showed (Game Marketing Genie, 2026, vendor data).
13. Content that is allowed but not recommended (gore, sexual content, some dangerous acts) and quietly gets no reach
    ([Instagram](https://creators.instagram.com/recommendations-and-originality), 2024) (volatile).

## 9. Weekly workflow

About 2-4 hours a week once the capture setup exists.

1. **Collect (ongoing).** Keep a capture mode and background recording on during development and every playtest.
   Tag 3-5 candidate moments a week with `wow-moments.md` (rubric score, one-sentence caption).
2. **Pick (Monday, 20 min).** Choose 2-3 moments with the best rubric scores. Re-edits of last week's near-misses
   count.
3. **Write hooks (20 min).** For each moment, two or three first-frame and text-line variants from section 3. Write
   the caption with searchable words, plus a Shorts title phrased as a search query.
4. **Edit (batched, 60-90 min).** Vertical master, no watermark, burned-in captions, end card of 3 s or more. Make
   the short and the long cut when the moment supports both. Fill one row per clip in `templates/shot-list.md`.
5. **Post (spread over the week).** TikTok first; the same master as Trial Reels with two different openings; a
   Short with the "Related video" link set. One day between apps.
6. **Log (48 hours after each post, 10 min).** Views (engaged views on Shorts), viewed vs. swiped or 2-second
   retention, average percentage watched, shares or sends, saves, and that day's wishlists from Steamworks.
7. **Decide (Friday, 15 min).**
   - Weak opening numbers: re-cut only the first two seconds and repost next week.
   - Good retention, no wishlists: the clip isn't selling the game; pick a moment closer to the core loop, or check
     that the store page matches.
   - Clear winner: two or three follow-ups within 48 hours, a reply video to the best comment, then reuse the moment
     on other channels (`communities.md`).
   - Same format flopping four weeks running: drop it.
8. **Before a Steam event**, stockpile the best two weeks of material and release it into the event window.
