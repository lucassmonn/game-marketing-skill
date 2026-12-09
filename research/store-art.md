# Research notes: store art direction and Steam page approval

Collected 2026-12-09 for `game-marketing/references/store-art-direction.md`. Valve's Steamworks pages carry no
publish date; "fetched 2026-12-09" means the page as read that day. Tags: (anecdotal) single developer account,
(vendor) a company selling a related service, (unverified) secondary report not checked against the original,
(volatile) rules or timings that change. Also see `research/steam.md` sections 1.1-1.3 for overlapping capsule notes.

## 1. Valve: graphical assets

Source: https://partner.steamgames.com/doc/store/assets/standard (fetched 2026-12-09)

- Shared capsule rule: "Do not include quotes or other strings of text beyond the title of your game." Logotype
  should be easily legible; art should be "graphically-centric". Valve suggests reusing key art and logos from
  retail/marketing. Templates downloadable.
- Header capsule 920x430. Shows top of store page, "Recommended For You", Big Picture, Daily Deals. "Generally, this
  artwork should not change." Time-sensitive text goes into Artwork Overrides, which expire.
- Small capsule 462x174; Steam generates 184x69 and 120x45. Lists: search, top sellers, new releases. "Small Capsule
  should contain readable logo, even at smallest size." Logo should nearly fill the capsule. Its art does NOT need to
  match the other capsules.
- Main capsule 1232x706, front-page carousel.
- Vertical capsule 748x896, top of front page during seasonal sales and on sale pages.
- Screenshots: at least 5; min 1920x1080, 16:9. "Screenshots should exclusively show the gameplay of your game."
  Avoid concept art, pre-rendered cinematic stills, awards, marketing copy, written descriptions. Menus only if a unique
  component. In-game UI is fine. Not marked all-ages by default; mark at least 4 or the game may be left out of some
  places (front-page hover). Localized screenshots: drag onto thumbnail, filename suffix e.g. foo_japanese.jpg.
- Page background (optional) 1438x810, "should be ambient"; auto-generated from last screenshot if absent.
- Bundle header 707x232.

Source: https://partner.steamgames.com/doc/store/assets/libraryassets (fetched 2026-12-09)

- Library capsule 600x900 (300x450 auto); Library header 920x430 (falls back to store header); Library hero
  3840x1240 (1920x620 auto), no text at all, centred safe area 860x380; Library logo 1280 wide and/or 720 tall,
  transparent PNG, only logotype + optional logomark; position chosen in preview tool (bottom-left, top-centre,
  centre, bottom-centre). Library assets only visible once the store page is published. Fallback without hero/logo: a
  store screenshot with app name overlaid.
- Community icon 184x184 per uhiyama-lab checklist (below) (unverified against Valve page).

Source: https://partner.steamgames.com/doc/store/assets/rules (fetched 2026-12-09; rules effective 2022-09-01)

- Base capsules: "limited to game artwork, the game name, and any official subtitle." Banned: review scores, award
  names/symbols/logos, discount copy, calls to action ("Wishlist now"), promotion of other products incl. sequels,
  other text.
- Text only via Artwork Override, max 14 days, localized into at least the game's supported languages, only about
  content available now (major update, event, DLC). "DLC now available!" OK; future dates or other CTAs not.
- Library capsule: logo + optional subtitle only. Hero: no words. Logo: logotype/logomark on transparent background.
- All capsules (store and library) must have readable logo/name, accurate dimensions, and "PG-13 appropriate
  artwork".
- Penalty: reduced visibility, ineligible for featuring in sales and events.
- Note: Playio (vendor, 2026-10) says override text limited to "one month"; contradicts Valve's 14 days. Use Valve.

Source: https://partner.steamgames.com/doc/store/page/assets (fetched 2026-12-09)

- About-section media: PNG, JPG, GIF, WEBP, MP4, WEBM. Animations display only in About This Game and Special
  Announcement sections. Recommended width 1170 px; up to 4096 px accepted (opens full screen; for roadmaps).
  "Animated assets can be a maximum of 12 seconds in duration." Export with colour space info, BT.709 if possible.
  Localized image groups: Steam shows the right language. Alt text supported.
- MP4/WebM in descriptions added around August 2025:
  https://www.gamingonlinux.com/2025/08/steam-is-getting-wider-and-more-responsive-store-pages/ (secondary).

Source: https://partner.steamgames.com/doc/store/page/description (fetched 2026-12-09)

- Each image under 5 MB; total screenshots + GIFs under 15 MB (may be legacy, predates MP4/WebM).
- Text in images must be re-uploaded per language; textless images recommended.
- No links, QR codes or implied URLs in images; no fake Steam UI (wishlist/buy buttons, mock capsules, prices); no
  advertising other Steam products.
- Older Valve statement quoted in a Game Developer post: heavy pages load slowly, Valve may remove GIFs on very large
  (~15 MB+) pages:
  https://www.gamedeveloper.com/business/how-to-improve-the-about-this-game-section-on-your-steam-store-page (date not
  recorded).

## 2. Valve: review process

Source: https://partner.steamgames.com/doc/store/review_process (fetched 2026-12-09)

- Store page and build both reviewed before release. Store page checks: English name, consistent naming, EULA in its
  own section, working external links; descriptions detailed, accurate, consistent with assets, no prices,
  time-specific wording, references to other games; content survey accurate incl. AI; mature content instructions or
  save file; planned release date; system requirements; at least 5 screenshots tagged as gameplay; mature screenshots
  not tagged all-ages; capsules + library assets art and name only, no text, scores, awards; support info,
  dev/publisher names; tags; EA questions.
- Build checks: platforms match, each platform has a working launch option, macOS 64-bit; price proposed and
  published; at least one trailer uploaded, at least one showing gameplay; depots on default branch and attached to
  packages; redistributables; Release configuration; reviewers install on a clean machine, play 5+ minutes via Play
  button; "Submit the full game, not the demo." Listed features (cloud, achievements, controller, languages) must work.
  IAP tested with real money. No in-game review prompts or intrusive ads.
- Timing: "submit your store page at least 7 business days before you want it live". Adult content takes longer.
  No formal rejection procedure: reviewer lists changes, you fix and resubmit. Notes field for test instructions,
  logins, server access.
- Common failures named: placeholder names, descriptions not matching build/assets, missing English in required
  fields, launch failures, missing redistributables, unpublished Steamworks changes ("invalid app config"), listed
  features or languages missing, incomplete achievements, unlisted third-party accounts, sandbox payments, IAP in a free
  demo or playtest.

Review delays, late 2026 (volatile):

- Valve said on 2026-11-03 that reviews could take up to 12 business days against a usual 3-5; repeat reviews after
  failed first passes cause much of the backlog. Sources disagree whether this covers store pages, builds or both.
  https://godisageek.com/2026/11/steam-game-review-12-business-days/ ;
  https://www.videogameschronicle.com/news/steam-says-its-running-behind-when-reviewing-pre-release-games-because-of-how-many-re-reviews-it-has-to-do/
  (403 on fetch; headline only) ; https://www.gamedeveloper.com/business/valve-warns-of-slower-steam-approval-process-due-to-flood-of-new-games
  (secondary, not fetched in full).
- Third-party guide: each rejection cycle costs 3-5 business days (unverified, pre-backlog).
  https://www.steampageanalyzer.com/tools/steam-page-review-check (vendor)

Developer reports of rejections:

- uhiyama-lab (2025-07-18, updated 2025-11-06): failed image review "several times". Rejections: any text besides the
  logo (incl. small text, quotes); capsule with embedded UI screenshots rejected for legibility, passed after removing
  UI and enlarging elements. Lists 14 required images incl. community icon 184x184.
  https://uhiyama-lab.com/en/blog/gamedev/steam-release-images-checklist/ (anecdotal)
- AI-related rejections: reviewers compare content survey answers against build and store page; advice: fix the
  named cause, reply in the review thread with what changed, resubmit.
  https://www.positioniseverything.net/steam-rejected-your-game-for-ai-assets-how-to-fix-the-submission/ (unverified)
- Review scores and awards belong in the dedicated description-tab sections, not "About this game"; all text fields
  need English (Steam Page Analyzer review check, vendor).

## 3. Capsule craft and evidence

Steam Page Analyzer capsule guide (vendor; published 2026-01-19, updated 2026-09-15)
https://www.steampageanalyzer.com/blog/steam-capsule-design-guide

- 373 public pages audited 2026-02-10 to 2026-07-26, self-selected, rubric scores not CTR.
- 88/373 (23.6%) never said what kind of game it was; median score 59.5 vs 70.0 (p<0.0001).
- "Cluttered/illegible at thumbnail" flagged on 265/373 but did not predict lower scores.
- 9 pages reused the header shrunk as small capsule; scored worse on capsule section (p=0.0018). Small capsule needs
  its own composition.
- Top indie capsules use 0-3 words. Dark capsules vanish on dark UI; horror needs one bright element.
- "Players spend about half a second deciding whether to click on your capsule." (claim, no source given)
- Aspect ratios differ too much to crop one image; plan at least one horizontal and one vertical composition.
  Legacy sizes 460x215, 231x87, 374x448 superseded.

Steam Page Analyzer screenshot order (vendor; 2026-09-16)
https://www.steampageanalyzer.com/blog/steam-screenshot-order

- 220 reports Feb-Sep 2026: 77.3% had a reservation about the first screenshot; of 170 reservations 40.0% "doesn't
  communicate", 39.1% "misses core loop/hook", 25.5% "pretty but wrong content". 11.8% had a better image already on
  the page. Most-requested missing: UI/systems 63.6%, progression 54.1%, combat 46.4%.
- 785 pages: median 9 screenshots; 11.6% exactly 5; 46.4% 10+; released median 10, unreleased 8.
- Suggested order: 1 mid-action core loop readable at thumbnail; 2 what only your game does; 3 UI/systems;
  4 progression/end state; later shots variety.

HTMAG / Zukowski

- Imagine Earth (Serious Bros): capsule replaced June 2015, ~a year into EA; daily sales 0-3 -> 40-60, devs say
  nothing else changed. New art made the genre readable. Zukowski estimated $500-1,000 for a good capsule (2020).
  https://howtomarketagame.com/2020/04/13/how-one-new-image-increased-sales-by-20x/ (anecdotal; 2020)
- Kingdom Workshop: late Oct 2020 replaced screenshot capsule with an illustrated dwarf portrait, ~5 -> ~20
  wishlists/day, mostly from Discovery Queue; same period also changed tags and had "ADD TO WISHLIST!" on the
  capsule (banned since 2022). Advice: hire capsule-experienced artist, budget option = illustrated headshot over a
  texture, let the artist design the title, send genre comps, "Don't just screenshot your game and make it a
  capsule." https://howtomarketagame.com/2020/12/21/how-to-increase-your-games-daily-wishlist-rate/ (anecdotal)
- Clanfolk: weak early capsule; same streamer's video got 74k views (about half their monthly average); after
  redesign by an ArtStation artist the next video got +230% views. Capsule also drives streamer thumbnails: ship a
  layered PSD and transparent logo in the press kit. Find artists on ArtStation/DeviantArt, ask devs whose capsules you
  like. "A good capsule increases your click through rate on Steam."
  https://howtomarketagame.com/2022/07/18/how-do-you-get-streamers-to-cover-your-game-get-a-better-capsule/ (anecdotal)
- HTMAG search snippets: capsule art prices "start around $250 and can reach several thousand" for top artists;
  search "cover art"/"cover illustration" on portfolio sites since artists rarely say "capsule" (seen via search
  summary only; unverified).
- Lofi Ping Pong vs Omen Exitio comparison: 9.6% vs ~6.7% CTR (search snippet only; unverified).

GDC

- Alex Van Lepp (Graffiti Games), "How Great Key Art Can Lead to Doubling Marketing Numbers", GDC 2021: 2020 key art
  changes doubled daily visitors and daily wishlists; iterative capsule changes; how to adapt art across banner sizes.
  https://gdcvault.com/play/1027091/How-Great-Key-Art-Can . HTMAG wrap-up cites a slide going ~8 -> ~25 wishlists/day:
  https://howtomarketagame.com/2021/07/27/gdc-2021-wrapup-the-best-slides-of-the-event/
- Zach Gage, GDC 2018: "band poster" rule, readable at three distances.
  https://gamedeveloper.com/design/video-how-to-build-games-that-can-be-understood-at-a-glance (2018)
- Nathan Fouts, Mommy's Best Games (Game Developer, 2015-09-29): four games launched same day; CTR vs Steam average
  3.5x / 1.8x / 1.8x / 1.0x. Fixes to the average one: smaller title, larger mech and monster, more context; brighter
  banner for another. Broad tags hurt. https://www.gamedeveloper.com/business/case-study-one-game-s-elevated-click-rate-on-steam (anecdotal; NDA, no absolute CTR)

Prices for commissioned capsule art (all anecdotal/vendor, no market survey found)

- One illustrator: $500-700 indie capsule, $1,200-1,500 AA+, 3-4 weeks. https://cyanidesid.carrd.co/ (vendor, 2026 fetch via search)
- itch.io illustrator from $100 per capsule illustration. https://itch.io/profile/ink-blade (vendor)
- Fiverr "full capsule package" $200. https://www.fiverr.com/alexnicee/create-concept-art-and-steam-capsule-art (vendor)
- r/gamedev Nov 2023: dev paid ~$160; poster's own rates $250-600 depending on logo/art/sizes.
  https://www.reddit.com/r/gamedev/comments/17tinwy/ (anecdotal, via mirror)
- Zukowski 2020: $500-1,000 for a good one. Playio (vendor, 2026-10) repeats this and notes no published standard rate.
  https://blog.playio.co/steam-capsule-art-wishlist-conversion

## 4. AI art

- Steam content survey rewrite, January 2026: disclosure covers content players consume, including "anything that
  appears on the Steam Store, such as marketing assets and content on the Steam Community page"; efficiency tools
  (coding helpers) exempt. Short statement shown under About This Game, editable. Separate flag for live generation.
  https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/ ;
  https://www.videogameschronicle.com/news/valve-has-significantly-rewritten-steams-rules-for-how-developers-much-disclose-ai-use
  (both 2026-01; via search summaries). This resolves the steam.md "(unverified)" note: marketing assets are in scope.
- Pocketpair publishing head John Buckley, Feb 2026 Next Fest: AI capsule art an immediate turn-off; not compelled to
  check those demos. https://www.gamesradar.com/games/there-are-a-zillion-demos-in-this-steam-next-fest-palworld-lead-says-and-i-dont-feel-very-compelled-to-check-out-any-that-feature-ai-art (2026; secondary, original X post not seen)
- Ross Burton (Game Oracle), published 2025-12-17: 9,879 paid games Jan-Oct 2025, 17.9% with AI disclosure; model
  estimates ~53% fewer first-month reviews with disclosure; lower ratings. Reviews as proxy for sales; moderate
  robustness; confounders (dev skill, marketing). Press reported it as "53% worse sales" (loose).
  https://www.pcgamer.com/software/ai/data-analyst-finds-ai-stigma-on-steam-can-reduce-the-number-of-reviews-a-game-gets-by-around-53-percent-and-the-reviews-it-does-get-are-more-negative/ ;
  https://automaton-media.com/articles/newsjp/20260624-451676/
- Disclosure share rising: ~49.9% of new October 2026 releases disclosed AI (gadgetreview, secondary). steam.md
  already cites 34.6% of Oct 2026 Next Fest games, 2 of top 25.
- PC Gamer "Steam Week in Review" column: AI capsule art "is a pox" and makes browsing less fun (body not readable;
  headline only). https://www.pcgamer.com/gaming-industry/steam-week-in-review-spammy-ai-generated-capsule-art-is-a-pox-and-it-makes-browsing-steam-less-fun/
- False accusations: Shrine's Legacy (Oct 2025) got negative reviews accusing AI, devs denied
  (https://www.pcgamer.com/games/rpg/rpg-dev-pushes-back-against-steam-review-ai-accusations-we-poured-years-of-our-lives-into-this-game-and-only-worked-with-real-human-artists-on-everything);
  a developer ("Abandoned Sheep") changed non-AI capsule art because people assumed it was AI (search summary only;
  unverified). Creative Bloq 2026-02-02 "How should game developers respond to AI art accusations?" (body not readable).
- Hooded Horse publisher bans gen-AI art in its games (Kotaku, not fetched; unverified detail).
- Case list of AI marketing backlash already in ethics-and-rules.md section 6 (ARK Aquatica, Postal, Clair Obscur,
  RuneScape, Subnautica 2).

## 5. Not found / gaps

- No public dataset tying capsule features to measured CTR at scale. Valve shows each dev their CTR vs average in
  the traffic report, but under NDA-ish norms few publish absolute numbers.
- No Valve-published review SLA beyond "7 business days" advice; late-2026 12-day figure comes from a Valve
  announcement reported secondhand.
- No current (2026) survey of capsule art prices; all prices are individual listings.
