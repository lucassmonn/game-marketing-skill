# Store art direction and Steam page approval

Purpose: direct the capsule, logo, screenshots and page visuals so they sell the game at thumbnail size, and get the
store page through Valve's review without lost weeks. Last reviewed: 2026-12

Valve's Steamworks pages carry no publish dates; "Valve, 2026" means the page as fetched on 2026-12-09. Sources are
listed at the bottom. Steam strategy (tags, trailers, Coming Soon timing, Next Fest) lives in `steam.md`; this file
covers how the page looks and how it passes review.

## Contents

1. What the art has to do
2. Capsule and key art principles
3. Logo for small sizes
4. Asset list
5. Screenshots
6. About section, GIFs and video
7. Library assets
8. Testing a capsule
9. Commissioning an artist
10. The no-budget path
11. AI art
12. Getting approved
13. When to redo the art

## 1. What the art has to do

Most people meet a Steam game as a 120-184 px wide rectangle in a list, a carousel or a recommendation row. In that
moment the capsule has two jobs: say what kind of game this is, and look good enough that the player expects a
competent game behind it. If it does the first, the right players click; if it does the second, they trust what
they find. Screenshots then have to confirm the promise the capsule made, which is why capsule and screenshots are
one decision.

Evidence that the capsule matters is real but anecdotal: Imagine Earth's daily sales went from 0-3 to 40-60 after a
new capsule, with the developers saying nothing else changed ([HTMAG][htmag-20x], 2020) (anecdotal); Graffiti Games
reported key art changes that doubled daily visitors and daily wishlists ([GDC Vault][gdc-graffiti], 2021); a
Kingdom Workshop capsule swap went from ~5 to ~20 wishlists a day alongside tag changes ([HTMAG][htmag-kw], 2020)
(anecdotal). No public dataset ties capsule features to CTR at scale, so treat every rule below as craft
consensus, then check your own CTR in the Steamworks traffic report.

## 2. Capsule and key art principles

**Design for 120 px wide first.** The small capsule shows at 184x69 and 120x45 in search, top sellers and new
releases ([Valve assets][v-assets], 2026). Anything that only reads at 920 px is decoration. Zach Gage's "band
poster" rule from GDC 2018 says the same thing more generally: the game should read at three distances
([Game Developer][gage], 2018).

**One focal point.** A character, a creature, a vehicle or an object, large, in the middle third, cropped tight. Two
heroes facing each other count as one focal unit if they overlap. A row of party members becomes noise at 120 px.
When Nathan Fouts fixed his weakest-performing banner he shrank the title and enlarged the mech and the monster
([Game Developer][fouts], 2015) (anecdotal).

**The logo is half the job.** At small sizes the logo is often the only thing that reads, and Valve asks for a logo
that "nearly fill[s]" the small capsule ([Valve assets][v-assets], 2026). Section 3 covers logo design.

**Signal the genre through comps, not words.** Players read genre from conventions: a top-down party for a tactics
game, a lone figure against a huge landscape for exploration, a cute character with a tool for a cozy sim, one
lit face in darkness for horror. Look at 10-20 capsules of the games in your top tags (`comps.md`) and borrow the
convention, then change one thing that is yours. In a 373-page audit, capsules that never said what kind of game it
was scored a median 59.5 against 70.0 ([SPA capsule guide][spa-capsule], 2026) (vendor data, rubric scores, not CTR).
Imagine Earth's winning redesign mostly made "space strategy" legible ([HTMAG][htmag-20x], 2020).

**Value contrast beats colour.** Steam's UI is dark blue-grey. A dark capsule with a dark logo disappears; give it at
least one bright area and a logo with a light/dark edge. Check in greyscale (section 8): if the focal point and logo
vanish without colour, the contrast is not there. Horror can stay dark if one element (an eye, a lamp, blood red)
carries the light ([SPA capsule guide][spa-capsule], 2026).

**Cut clutter, but fix the genre read first.** In the same audit, "cluttered at thumbnail size" did not predict lower
scores, while the missing genre read did ([SPA capsule guide][spa-capsule], 2026) (vendor). Simplify by removing
whatever does not help the genre read or the focal point: secondary characters, UI elements, small props, borders.

**Match the game.** Illustrated key art is normal and accepted, but the palette, character designs and mood must be
what the player sees in the screenshots. Valve checks that marketing is consistent with the game, and a capsule that
promises a different game costs refunds and reviews. For pixel art games, an illustrated capsule that keeps the
palette and silhouettes is fine; Zukowski's advice is "Don't just screenshot your game and make it a capsule"
([HTMAG][htmag-kw], 2020).

**Compose each size separately.** The aspect ratios run from 2.65:1 (small) to 0.83:1 (vertical) and 0.67:1
(library). One image cannot be cropped into all of them. Ask for layered key art (background, focal character,
logo on separate layers) so each size can be rebuilt: horizontal, vertical and small each get their own layout. Pages
that reused a shrunk header as the small capsule scored worse in the audit ([SPA capsule guide][spa-capsule], 2026)
(vendor).

**No text but the name.** Base capsules may carry only art, the game name and an official subtitle; no scores, laurels,
"Wishlist now", "Demo out" or quotes ([Valve rules][v-rules], 2022 rules, fetched 2026). Kingdom Workshop's 2020
capsule had "ADD TO WISHLIST!" on it; that would be rejected today. Time-bound text belongs in a 14-day Artwork
Override (details in `steam.md` 2.2).

## 3. Logo for small sizes

- Make two logo versions: the full lockup (title, subtitle, ornament) for 920 px and up, and a compact version for
  the small capsule. The compact version drops the subtitle and ornaments and stacks long titles onto two lines.
- Heavy, wide letterforms with simple counters survive downscaling; thin serifs, script and outline-only type do not.
  Test the word at 45 px tall before falling in love with the font.
- Give the logo its own contrast: a dark outline or drop shadow on light art, a light edge on dark art. Valve's
  library rules require it be "easily legible against the background" ([Valve library][v-library], 2026).
- Short titles are an asset. If the name is long, let one word carry the visual weight and set the rest smaller.
- Deliver the logo as a transparent PNG at 1280 px wide or more; the library logo, press kit, trailer end card and
  streamers' thumbnails all reuse it ([HTMAG Clanfolk][htmag-clanfolk], 2022).
- A logo designed by the illustrator usually beats one set by the programmer in a default font with a gradient
  ([HTMAG][htmag-kw], 2020).

## 4. Asset list (volatile)

Sizes as fetched 2026-12-09 ([Valve assets][v-assets]; [Valve library][v-library]). Re-check before commissioning;
older guides list superseded sizes (460x215, 231x87, 374x448).

| Asset | Size (px) | Text allowed | Priority |
|---|---|---|---|
| Small capsule | 462x174 (shown at 184x69 and 120x45) | Logo only, nearly filling the frame | Highest: lists and search |
| Header capsule | 920x430 | Name, official subtitle | Highest: top of page, recommendations |
| Screenshots | min 1920x1080, 16:9; 5+ | None added | Highest: hover, Discovery Queue |
| Main capsule | 1232x706 | Name, subtitle | High: front-page carousel |
| Vertical capsule | 748x896 | Name, subtitle | Medium: seasonal sale pages |
| Library capsule | 600x900 | Logo, optional subtitle | Medium: every owner's library |
| Library header | 920x430 | Name only (falls back to store header) | Low |
| Library hero | 3840x1240, safe area 860x380 centred | None at all | Medium: top of library page |
| Library logo | 1280 wide and/or 720 tall, transparent PNG | Logotype and logomark only | Medium |
| Page background | 1438x810, optional | None; keep it ambient | Low: auto-made from last screenshot |
| Community icon | 184x184 ([uhiyama-lab][uhiyama], 2025) (unverified) | - | Low |

All capsules, store and library, must be PG-13 and must contain a readable name ([Valve rules][v-rules], 2026).
Breaking capsule rules costs visibility and featuring eligibility.

Order of work: small capsule and header together, then screenshots, then main and vertical, then library. The first
three cover nearly every impression a Coming Soon game gets.

## 5. Screenshots

Rules ([Valve assets][v-assets], 2026): at least 5, 1920x1080 minimum, 16:9, gameplay only. No concept art,
pre-rendered cinematics, awards, marketing copy or captions burned in. Menus only if a menu is a distinctive part of
play. In-game UI is welcome because it shows how the game is played. Mark at least 4 as suitable for all ages or
the game may be left out of some placements; mature screenshots must not carry that tag.

Selection:

- The first four are the ones most players see, in the hover preview and the Discovery Queue. Treat shot 1 as a
  second capsule: mid-action, core loop visible, readable when shrunk.
- A workable order ([SPA screenshot order][spa-shots], 2026) (vendor): 1 the core loop mid-action; 2 the thing only
  your game does; 3 a systems or UI screen (build menu, deck, skill tree); 4 progression or a late-game state; 5+
  variety of biomes, enemies, modes. In that sample the most-requested missing images were UI/systems, progression
  and combat.
- 8-12 total is typical: the median across 785 pages was 9, released games 10 ([SPA screenshot order][spa-shots],
  2026) (vendor). More shots do not rescue a weak first one.
- Capture at native 1920x1080 or 4K with HUD on, a clean save (no debug text, no placeholder art, no dev cheats
  showing), and the moment at its peak. Use a capture mode or seeded scene (`capture-and-editing.md`).
- Vary composition in sequence: wide, close, busy, calm. Players click through in order and a run of near-identical
  shots reads as a small game.
- Mark which shots contain text in the UI if you localize; localized versions go in with a language suffix such as
  `shot1_japanese.jpg` ([Valve assets][v-assets], 2026).
- Captions, quotes and award badges never go on screenshots. Put them in the About section or the Accolades field.

## 6. About section, GIFs and video

Valve now accepts PNG, JPG, GIF, WEBP, MP4 and WEBM in the description; animations play only in About This Game and
Special Announcements ([Valve page assets][v-page-assets], 2026). Recommended width is 1170 px, up to 4096 px for
roadmaps opened full screen; animated assets max 12 seconds; export video with BT.709 colour info (volatile). Older
limits still on the description page: each image under 5 MB, all screenshots and GIFs under 15 MB ([Valve
description][v-desc], 2026). Prefer short MP4/WEBM loops over GIFs: smaller files, better colour.

Layout that works for most indie pages:

1. One or two sentences of hook text (copy in `writing.md`), then an animated clip of the core loop within the
   first screen of scrolling.
2. Three to five feature blocks, each a header image or bold line plus a 4-8 second loop that proves the feature.
   The loop shows the thing; the text names it.
3. Optional: roadmap or mode list (static image, can be wide), content warnings, credits for notable contributors.

Keep it to what a buyer reads in a minute. Header images with text must be re-made per language, so use few of them,
make them simple text-on-colour bars, or put the text in HTML headers instead ([Valve description][v-desc], 2026).
Add alt text to every image ([Valve page assets][v-page-assets], 2026). No links, QR codes, fake Steam buttons, mock
capsules or price tags in images, and no ads for your other games (`steam.md` 2.4).

## 7. Library assets

Players who own the game see these every time they open the library, and streamers often screenshot the library
page. They are cheap once the key art is layered:

- Library capsule 600x900: the vertical key art with the logo.
- Library hero 3840x1240: the key art background with the characters and logo removed, since Steam overlays the
  logo separately; keep anything important inside the centred 860x380 safe area.
- Library logo: the transparent logo; pick its position in the preview tool.

Library assets only show once the store page is published ([Valve library][v-library], 2026), but they are on the
review checklist, so make them before submitting.

## 8. Testing a capsule

Do these before paying for final rendering, and again with the final art. Each takes minutes.

- **Real-size check.** View the small capsule at 120x45 and 184x69 at 100% zoom, not scaled up. The bundled
  `scripts/capsule-preview.sh` renders both sizes plus greyscale and blurred versions on a Steam-coloured background.
- **Squint test.** Blur or squint: the focal point and logo should still separate from the background. Greyscale
  tests value contrast the same way.
- **Fake search grid.** Put your capsule in a column of 8-10 real capsules from your top tags (save them from the
  store or SteamDB), in a random position. Show it to someone for two seconds and ask which one they remember. If
  it vanishes among comps, it fails; if it looks like it belongs to another genre, it fails differently. Pass comp
  images to `capsule-preview.sh` to build the grid.
- **Stranger question.** Show only the capsule to 5-10 people who don't know the game (Discord, a genre subreddit's
  feedback thread, a playtest group) and ask "What do you do in this game?" and "What other game does it remind you
  of?" The answers should name your genre and your comps. Record them; vague answers mean the genre read is missing.
- **Live check.** After the art ships, compare CTR in the Steamworks traffic report over equal traffic windows,
  ideally 2+ weeks each, and avoid comparing across a festival or sale since traffic mix changes CTR (`metrics.md`).
  Change one asset at a time.

## 9. Commissioning an artist

Brief with `templates/capsule-brief.md`. What makes a brief work: the one-line hook, the genre, 3-5 comp capsules
with what to take from each, the one focal point, the full deliverables list with sizes, layered source files, the
logo (existing or to design), deadline, and a hard rule on AI use.

Where to find artists: ArtStation and DeviantArt searches for "cover art", "key art" or "cover illustration" (artists
rarely say "capsule"); ask developers whose capsules you like who drew them, which is how Clanfolk found its artist
([HTMAG Clanfolk][htmag-clanfolk], 2022) (anecdotal). Check that the portfolio has capsules or covers that read at
small size, not only large illustrations. Book early; good capsule artists have queues of weeks.

Price ranges (anecdotal; no survey exists):

| Tier | Typical range | Source |
|---|---|---|
| Marketplace listings, single capsule | $100-200 | itch.io and Fiverr listings ([ink blade][inkblade]; [Fiverr][fiverr]) (vendor) |
| Dedicated indie capsule artist | $250-700 | r/gamedev artist post ([reddit][reddit-price], 2023); one illustrator's sheet ([cyanidesid][cyanide], 2026) (vendor) |
| Zukowski's 2020 estimate for a "good" capsule | $500-1,000 | [HTMAG][htmag-20x], 2020 |
| AA-level illustrator | $1,200-1,500+ | [cyanidesid][cyanide], 2026 (vendor) |

One illustrator quotes 3-4 weeks of turnaround ([cyanidesid][cyanide], 2026) (vendor); plan for a month. Ask whether the price covers the logo, every Steam size, library assets and
layered PSD; packages vary. Ask for usage rights covering store, press kit, ads, merchandise and streamers'
thumbnails, and a credit line. Pay in milestones: sketch (pick from 2-3 thumbnails), colour rough, final. Run the tests
in section 8 at the sketch stage, when changes are cheap.

## 10. The no-budget path

If the budget is zero, spend effort here, in this order:

1. **Logo first.** A strong logo on a plain or blurred in-game background beats weak art with a weak logo. Use a heavy
   free font with a commercial licence, add an outline and shadow, and test at 45 px.
2. **Staged in-game render.** Build a capsule scene in the engine: hide the HUD, pose the hero, push the camera close,
   raise contrast with lighting rather than filters, render at 2-4x size. 3D games get the most out of this.
3. **Paint-over.** Take the render or a pixel-art scene, upscale cleanly, then paint over: stronger rim light, a
   darker or simpler background, one added effect (glow, speed lines, dust). Keep palette and silhouettes from the game.
4. **Budget hybrid.** Commission only the focal character as an illustration and put it over a texture or in-game
   background, the cheap option Zukowski suggests ([HTMAG][htmag-kw], 2020).

Run section 8 on whatever you make. Plan to replace a DIY capsule with commissioned art before the big beats (Next
Fest, launch) if the game earns the money.

## 11. AI art

- **Disclosure.** Since the January 2026 rewrite, Steam's content survey covers AI-generated content players consume,
  explicitly including store-page marketing assets and Community content; efficiency tools such as code helpers are
  exempt. The disclosure appears on the store page ([PC Gamer][pcg-ai], 2026; [VGC][vgc-ai], 2026) (volatile).
  Reviewers compare the survey with the build and the page, so an undisclosed AI capsule is a review problem as well
  as a trust problem.
- **Audience reaction.** Pocketpair's publishing lead said during February 2026 Next Fest that AI capsule art was an
  immediate turn-off when browsing ([GamesRadar][gr-pocketpair], 2026). One analysis of 9,879 paid 2025 releases
  estimated about 53% fewer first-month reviews for games with an AI disclosure, with moderate robustness and
  confounders such as team skill ([PC Gamer][pcg-burton], 2026) (contested); press reported it as a sales drop, which
  it did not measure. Only 2 of the top 25 October 2026 Next Fest games disclosed AI (`steam.md` 12).
- **Cases.** The backlash list (ARK: Aquatica, Postal: Bullet Paradise, Clair Obscur's awards) is in
  `ethics-and-rules.md` section 6. False accusations hit hand-made art too: Shrine's Legacy got review-bombed over AI
  claims its developers denied ([PC Gamer][pcg-shrine], 2025).
- **Rules for the user.** Do not use generated images as capsule or key art. Put "no generative AI" in the artist
  contract and ask for layered files and work-in-progress stages. Keep those files: they are the evidence if the art
  is ever accused. If AI was used anywhere in store assets, disclose it accurately; the inaccurate declaration did
  as much harm as the use in the Clair Obscur case.

## 12. Getting approved

### Process and timelines (volatile)

The store page and the build are reviewed separately, both before release ([Valve review][v-review], 2026). You
complete the Store Presence checklist, submit, and a reviewer either approves or lists the changes needed; you fix them
and resubmit. Valve's guide says submit the page 7+ business days before you want it public. In November 2026 Valve
said reviews could take up to 12 business days against a usual 3-5, mostly because of resubmissions after failed
first passes ([GodIsAGeek][giag-12], 2026) (sources disagree whether this covers page, build or both). Each failed
pass is a new wait in the queue, so the cheapest way to save time is to pass the first time.

Planning rule: submit the Coming Soon page 3-4 weeks before the date you want it live (an announcement, a showcase),
and keep that date off public posts until the page is approved. The page must be live 2+ weeks before release, and the
build needs its own review on top (`steam.md` 3). Adult-content pages take longer.

### Pre-submission checklist

The short version is `templates/store-page-checklist.md`. Causes of rejection from Valve's own list and developer
reports ([Valve review][v-review], 2026; [uhiyama-lab][uhiyama], 2025):

- Any text on capsules besides the name and official subtitle, including small taglines, quotes, "Demo", "Early
  Access", laurels and platform logos.
- Capsule or library assets with the wrong dimensions, or a logo that is not readable; one developer's capsule with
  embedded UI screenshots was rejected for legibility ([uhiyama-lab][uhiyama], 2025) (anecdotal).
- Library hero with any words; library logo with anything but the logotype.
- Fewer than 5 gameplay screenshots; concept art, renders or marketing text in screenshots; mature screenshots marked
  all-ages.
- Description problems: prices, time-bound wording ("now available", "coming this summer"), references to other games,
  links or QR codes in images, fake Steam buttons, text that doesn't match the build or the assets.
- Missing English in required fields; placeholder or inconsistent game name across fields and assets.
- Content survey answers, including AI, that don't match what the reviewer sees; mature content without
  instructions or a save file for the reviewer.
- Review scores and awards placed in About instead of the dedicated review and accolade fields.
- Features and languages listed that the build doesn't support (checked at build review).

### Responding to a rejection

- Read the reviewer's list and fix every item, plus anything else of the same kind you can find; a second rejection
  for a sibling issue costs another queue slot.
- Reply in the review thread with what you changed, item by item, in plain sentences. No arguing.
- If you think the reviewer misread something (art read as text, a menu that is the gameplay), explain why once,
  briefly, with where to see it in the game. If the answer is still no, change the asset.
- Use the Notes field for anything a reviewer needs: how to reach mature content, logins, server access.
- Do not change the release date publicly until the build is approved; inside the final two weeks a delay of more
  than 24 hours removes the game from the Steam Calendar (`steam.md` 7.2).

## 13. When to redo the art

- CTR clearly below the Steamworks average shown in the traffic report on comparable traffic: work on the small
  capsule first, then the header.
- Strangers can't say what the game is: the genre read is missing; change composition, not polish.
- The game's look changed (new art pass, new characters): update capsules and screenshots before the next big beat,
  since mismatched marketing is both a conversion and a review risk.
- Before Next Fest and before launch, re-run section 8 against current comps; the genre's capsule conventions drift.
- Updates and events get a 14-day Artwork Override, not a new base capsule ([Valve rules][v-rules], 2026).

<!-- Links -->
[v-assets]: https://partner.steamgames.com/doc/store/assets/standard
[v-rules]: https://partner.steamgames.com/doc/store/assets/rules
[v-library]: https://partner.steamgames.com/doc/store/assets/libraryassets
[v-page-assets]: https://partner.steamgames.com/doc/store/page/assets
[v-desc]: https://partner.steamgames.com/doc/store/page/description
[v-review]: https://partner.steamgames.com/doc/store/review_process
[htmag-20x]: https://howtomarketagame.com/2020/04/13/how-one-new-image-increased-sales-by-20x/
[htmag-kw]: https://howtomarketagame.com/2020/12/21/how-to-increase-your-games-daily-wishlist-rate/
[htmag-clanfolk]: https://howtomarketagame.com/2022/07/18/how-do-you-get-streamers-to-cover-your-game-get-a-better-capsule/
[gdc-graffiti]: https://gdcvault.com/play/1027091/How-Great-Key-Art-Can
[gage]: https://gamedeveloper.com/design/video-how-to-build-games-that-can-be-understood-at-a-glance
[fouts]: https://www.gamedeveloper.com/business/case-study-one-game-s-elevated-click-rate-on-steam
[spa-capsule]: https://www.steampageanalyzer.com/blog/steam-capsule-design-guide
[spa-shots]: https://www.steampageanalyzer.com/blog/steam-screenshot-order
[uhiyama]: https://uhiyama-lab.com/en/blog/gamedev/steam-release-images-checklist/
[inkblade]: https://itch.io/profile/ink-blade
[fiverr]: https://www.fiverr.com/alexnicee/create-concept-art-and-steam-capsule-art
[reddit-price]: https://www.reddit.com/r/gamedev/comments/17tinwy/
[cyanide]: https://cyanidesid.carrd.co/
[pcg-ai]: https://www.pcgamer.com/software/ai/steam-updates-ai-disclosure-form-to-specify-that-its-focused-on-ai-generated-content-that-is-consumed-by-players-not-efficiency-tools-used-behind-the-scenes/
[vgc-ai]: https://www.videogameschronicle.com/news/valve-has-significantly-rewritten-steams-rules-for-how-developers-much-disclose-ai-use
[gr-pocketpair]: https://www.gamesradar.com/games/there-are-a-zillion-demos-in-this-steam-next-fest-palworld-lead-says-and-i-dont-feel-very-compelled-to-check-out-any-that-feature-ai-art
[pcg-burton]: https://www.pcgamer.com/software/ai/data-analyst-finds-ai-stigma-on-steam-can-reduce-the-number-of-reviews-a-game-gets-by-around-53-percent-and-the-reviews-it-does-get-are-more-negative/
[pcg-shrine]: https://www.pcgamer.com/games/rpg/rpg-dev-pushes-back-against-steam-review-ai-accusations-we-poured-years-of-our-lives-into-this-game-and-only-worked-with-real-human-artists-on-everything
[giag-12]: https://godisageek.com/2026/11/steam-game-review-12-business-days/
