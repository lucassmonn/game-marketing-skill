# Store page pre-submission checklist

Run this before pressing submit on the Steam store page. Every failed review pass waits in the queue again (up to 12
business days in late 2026, volatile), so catch problems here. Reasons and sources: `references/store-art-direction.md`
section 12 and `references/steam.md`. Sizes as of 2026-12.

## Capsules and library art

- [ ] Small 462x174, header 920x430, main 1232x706, vertical 748x896: exact sizes
- [ ] Library capsule 600x900, library hero 3840x1240, library logo (transparent PNG) uploaded
- [ ] No text on any capsule except the game name and official subtitle: no tagline, "Demo", "Early Access", "Wishlist
      now", quotes, scores, laurels, platform or engine logos
- [ ] Library hero has no words at all; library logo is only the logotype (and logomark)
- [ ] Name readable on the small capsule at 120x45 (`scripts/capsule-preview.sh`)
- [ ] Artwork PG-13, and characters and palette match the game
- [ ] Game name identical on capsules, logo and every text field

## Screenshots and media

- [ ] At least 5 screenshots, 1920x1080 or larger, 16:9
- [ ] Gameplay only: no concept art, renders, cinematics, captions, quotes, award badges, overlays or watermarks
- [ ] At least 4 marked suitable for all ages; none with gore or suggestive content marked that way
- [ ] Strongest core-loop shot first; first four tell the game on their own
- [ ] At least one trailer uploaded and showing gameplay; first trailer is the gameplay one
- [ ] About section loops under 12 s, images under 5 MB each, alt text added

## Text

- [ ] English filled in for every required field, even if the game's main language is another one
- [ ] No prices, discount talk or time-bound wording ("now available", "coming this summer", "launch week")
- [ ] No links, URLs, QR codes or social handles in text or images; links go in the Basic Info fields
- [ ] No fake Steam buttons, mock capsules or price tags in images
- [ ] No mentions or ads for other games, including your own (use "More from" and DLC sections)
- [ ] Review quotes and awards only in the dedicated review and accolade fields
- [ ] Every feature and language claimed matches the build
- [ ] Early Access answers describe the current state, no promised dates or features
- [ ] Text inside images is localized for each store language, or the images are textless

## Rules and forms

- [ ] Content survey accurate, including AI: anything generated that players see, store assets included
- [ ] Mature content: instructions or a save file for the reviewer in the Notes field
- [ ] 5+ tags set, specific ones on top
- [ ] Release date or window set; specific date if you want the Steam Calendar (see `steam.md` 3)
- [ ] Support email or URL, developer and publisher names filled in
- [ ] EULA, if any, in its own section rather than in the description

## Timing

- [ ] Submitted 3-4 weeks before the date the page needs to be public (Valve's minimum advice is 7 business days)
- [ ] Announcement date not published until the page is approved
- [ ] Page will be live 2+ weeks before release, with separate time for build review
