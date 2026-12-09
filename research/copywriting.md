# Research notes: game copywriting and writing that does not read as machine-made

Compiled 2026-12-09 for the `game-marketing` skill. Dense notes, not skill text.
Every claim carries a source URL and the source's date (or "n.d." when the page shows none).
"Accessed" dates are 2026-12-09 unless stated. Quoted snippets are short and attributed.

Scope: copy types (Steam, taglines, trailers, social, press, patch notes, newsletter),
principles, research on what makes text read as LLM output, voice guides, localization.

Method caveat: web search budget ran out partway through; a few planned lookups
(Bluesky/X post craft, specific journalist quotes on subject lines) rest on fewer sources
than the rest. Gaps are marked **[thin]**.

---

## 0. Source key (short names used below)

| Key | Source | Date |
|---|---|---|
| VALVE-DESC | Steamworks docs, "Store page: description" https://partner.steamgames.com/doc/store/page/description | n.d., live 2026-12 |
| VALVE-EVENTS | Steamworks docs, "Events and Announcements" https://partner.steamgames.com/doc/marketing/event_tools | n.d., live 2026-12 |
| ZUK-CHECK | Chris Zukowski, Steam Page Checklist v1 (PDF) https://howtomarketagame.com/wp-content/uploads/2020/03/SteamPageChecklistv1.pdf | 2020-03 |
| ZUK-UNITY | Unity blog interview with Zukowski, "5 tips & strategies for marketing indie games" https://unity.com/blog/tips-strategies-for-marketing-indie-games | n.d. (c. 2024) |
| ZUK-TIKTOK | Zukowski, "Seven great tips for marketing your indie game on TikTok" https://howtomarketagame.com/seven-great-tips-for-marketing-your-indie-game-on-tiktok/ | 2022-02-07 |
| ZUK-EMAIL | Zukowski, "Email marketing 101" (Game Developer) https://www.gamedeveloper.com/business/email-marketing-101-how-to-actually-use-your-mailing-list | 2017-11-29 |
| HENSON | Joe Henson, "How to improve the About This Game section" (Game Developer) https://www.gamedeveloper.com/business/how-to-improve-the-about-this-game-section-on-your-steam-store-page | 2021-05-10 |
| SPA | Steam Page Analyzer team, "How to write a Steam game description that converts" https://www.steampageanalyzer.com/blog/steam-description-writing-guide | 2026-01-18, upd. 2026-09-15 |
| NIKI | Niki (GameDev's Journey), "4 types of Steam short descriptions" https://gamedevsjourney.substack.com/p/4-types-of-steam-short-descriptions | 2024-04-25 |
| STEAM-API | Steam store API `appdetails` short_description field, fetched by me, e.g. https://store.steampowered.com/api/appdetails?appids=2379780 | fetched 2026-12-09 |
| PRESSKIT | presskit.gg, "How to write a press email for your indie game" https://presskit.gg/field-guides/how-to-write-press-email-indie-game | 2025-12-26, upd. 2026-11-01 |
| PORTMAN | George Portman, "Contacting the press as an indie developer" (Game Developer) https://www.gamedeveloper.com/business/contacting-the-press-as-an-indie-developer- | 2016-01-22 |
| AFTERMATH | Luke Plunkett, Aftermath, on the volume of game press releases https://aftermath.site/video-game-press-releases | 2026-10-29, upd. 2026-12-07 (partly paywalled) |
| PLESA | Luka Plesa, "Don't get downvoted: tips for promoting your indie game on Reddit" (Game Developer) https://www.gamedeveloper.com/business/don-t-get-downvoted-some-tips-for-promoting-your-indie-game-on-reddit | 2020-11-02 |
| WIKI-AI | Wikipedia, "Wikipedia:Signs of AI writing" (WikiProject AI Cleanup) https://en.wikipedia.org/wiki/Wikipedia:Signs_of_AI_writing | living page, read 2026-12-09 |
| KOBAK | Kobak et al., "Delving into ChatGPT usage in academic writing through excess vocabulary", arXiv 2406.07016; final version in Science Advances (2025-07) https://arxiv.org/abs/2406.07016 | 2024-06, rev. 2025 |
| LIANG-PR | Liang et al., "Monitoring AI-Modified Content at Scale: ... AI Conference Peer Reviews", arXiv 2403.07183 https://arxiv.org/abs/2403.07183 | 2024-03 |
| LIANG-SCI | Liang et al., "Mapping the Increasing Use of LLMs in Scientific Papers", arXiv 2404.01268 https://arxiv.org/abs/2404.01268 | 2024-04 |
| JUZEK | Juzek & Ward, "Why does ChatGPT 'delve' so much?", COLING 2025 https://aclanthology.org/2025.coling-main.426 | 2024-12 (arXiv), 2025-01 |
| REINHART | Reinhart et al., "Do LLMs write like humans? Variation in grammatical and rhetorical styles", arXiv 2410.16107, PNAS 2025; CMU summary https://www.cmu.edu/dietrich/news/news-stories/2025/large-language-models-writing-text | 2024-10 / 2025-02-21 |
| RUSSELL | Russell, Karpinska & Iyyer, "People who frequently use ChatGPT for writing tasks are accurate and robust detectors of AI-generated text", ACL 2025 https://aclanthology.org/2025.acl-long.267 | 2025 |
| PADMA | Padmakumar & He, "Does writing with language models reduce content diversity?", arXiv 2309.05196 https://arxiv.org/abs/2309.05196 | 2023-09, rev. 2024 |
| SHRINK | "The shrinking landscape of linguistic diversity in the age of LLMs", arXiv 2502.11266 https://arxiv.org/abs/2502.11266 | 2025-02 |
| SHARMA | Sharma et al., "Towards understanding sycophancy in language models", arXiv 2310.13548 https://arxiv.org/abs/2310.13548 | 2023-10 |
| QF | Quantic Foundry, gamer attitudes to gen AI https://quanticfoundry.com/2025/12/18/gen-ai/ (403 to my fetcher; figures via Boing Boing https://boingboing.net/2025/12/20/survey-finds-very-negative-attitude-toward-gen-ai-in-games.html and GamesMarket https://www.gamesmarket.global/quantic-foundry-most-gamers-are-negative-about-the-use-of-gen-ai-in-video-games) | 2025-12-18 |
| CARLESS-LOC | Simon Carless, "Game localization for discovery: it's trickier than you think" (Game Developer) https://www.gamedeveloper.com/business/game-localization-for-discovery-it-s-trickier-than-you-think-2 | 2021-06-23 |

---

## 1. Copy types and what good looks like

### 1.1 Steam short description (the capsule blurb at the top right of the page)

What the platform says
- Valve calls it "a brief synopsis" for places "where real estate is limited", and says it should "quickly convey why a customer would want to learn more about this game in particular." Plain text only; bullets and extra line breaks will not render. Avoid time-bound text such as "Now Available" or "Prepurchase now" because it goes stale. Limit described only as "a few hundred characters." (VALVE-DESC, n.d.)
- Third-party guide claims the field caps at 300 characters; its sample of 405 pages had a median of 232 characters. Treat the cap as unverified; Valve does not publish a number. (SPA, 2026-01-18)

The "what do I do in this game" rule
- Zukowski: shoppers skim the short description "looking for keywords that establish the genre and what you actually do in the game." It should contain "very specific verbs of the game's primary mechanics and loops" and avoid "over-generalized video game verbs such as 'battle evil' or 'save the world'." It should also name the hook. (ZUK-CHECK, 2020-03)
- Zukowski: the store page "tells players exactly what kind of game they're looking at" and proves it is worth their time. (ZUK-UNITY, c. 2024)
- SPA formula: hit at least two of three beats: what you do, what makes it different, how it feels. Short sentences, active verbs, match the capsule's tone. (SPA, 2026)

Four archetypes (NIKI, 2024-04-25), with the examples that article cites:
1. Technical: genre + what you do.
2. Hook: the twist. Undertale: "The RPG game where you don't have to destroy anyone." Alaloth: "Baldur's Gate and Dark Souls had a baby!"
3. Story synopsis: risky for unknown indies; better in the long description.
4. One-liner: Slay the Princess: "You're here to slay the princess. Don't believe her lies." Pentiment: "Art imitates death."
NIKI suggests drafting one of each and combining.

Real short descriptions (STEAM-API, fetched 2026-12-09), annotated by me:
- Balatro: "The poker roguelike. Balatro is a hypnotically satisfying deckbuilder where you play illegal poker hands, discover game-changing jokers, and trigger adrenaline-pumping, outrageous combos." → genre label in 3 words first, then three verbs (play, discover, trigger) attached to concrete nouns (poker hands, jokers, combos). Note "illegal poker hands": a specific, slightly funny detail.
- Lethal Company: "A co-op horror about scavenging at abandoned moons to sell scrap to the Company." → one sentence; mode, genre, verb, setting, goal. 15 words.
- Untitled Goose Game: "It's a lovely morning in the village and you are a horrible goose." → pure voice; premise and tone in one line; no genre word at all (works because the premise is the hook).
- Getting Over It: "A game I made for a certain kind of person. To hurt them." → first-person dev voice, joke with a payoff.
- Papers, Please: opens in the game's fiction: "Congratulations. The October labor lottery is complete. Your name was pulled." → in-world voice sells the tone (bureaucratic dread).
- SUPERHOT: "the smash-hit FPS where time moves only when you move. No regenerating health bars. No conveniently placed ammo drops." → one-line mechanic hook, then fragments that say what the game is not.
- Dead Cells: "...No checkpoints. Kill, die, learn, repeat." → loop stated as four verbs.
- Lethal Company, R.E.P.O. ("An online co-op horror game with up to 6 players."), PEAK ("a co-op climbing game where the slightest mistake can spell your doom") → co-op games lead with player count / mode, because that is the buying question for friend groups.
- Hades: "...from the creators of Bastion, Transistor, and Pyre." → social proof slot when the studio has a track record.
- Slay the Spire: "We fused card games and roguelikes together to make the best single player deckbuilder we could." → "we" voice; genre fusion stated plainly.
- Weaker AAA counterexamples, same fetch: EA SPORTS FC 26: "Experience The World's Game like never before"; Diablo IV: "the ultimate action RPG adventure. Experience the critically acclaimed campaign". Monster Hunter Wilds: "This is a story of monsters and humans and their struggles to live in harmony in a world of duality." These lean on brand recognition; an unknown indie cannot borrow that. Note the "Experience X" verb and "like never before" (see section 2.3).

### 1.2 Steam long description ("About This Game")

- Valve: for players who already saw screenshots and trailer and want more. Avoid "long paragraphs or 'walls of text'"; bold key features and headers because most readers skim; assume a newcomer and avoid insider jargon; pair headlines with images (Valve's own example headline: "Build Beautiful Bouquets" for a flower-shop game). Keep images textless so they need no per-language re-upload. No links, no fake Steam UI, no promotion of other games. (VALVE-DESC, n.d.)
- Henson: about 600 words show before "Read More", so put the strongest material first. The overview is "the second hook" after the short description; do not repeat it verbatim; avoid overpromising. Short feature list where "each word has a purpose"; too many features dilute. (HENSON, 2021-05-10)
  - Conflict to flag: HENSON recommends a clickable Discord image link; VALVE-DESC now bans links in description sections (use the Basic Info link fields). Follow Valve.
- SPA's suggested order: bold hook line → 2-3 sentence hook paragraph with new information → 4-6 specific feature bullets with numbers → "what you'll do" loop in present tense → brief world/story → real social proof only → call to action. Medians from its 405-page sample: long description 4,404 characters. Leave out dev story, engine specs, excess lore, apologies (including Early Access apologies). It admits nobody publishes description-level conversion data. (SPA, 2026)
- Valve formatting uses a BBCode subset, not HTML. (SPA, 2026; consistent with VALVE-DESC)

### 1.3 Taglines and loglines

- A logline is a one-to-two-sentence pitch of the core experience that often becomes the elevator pitch. (MasterClass, "How to pitch a video game", https://www.masterclass.com/articles/how-to-pitch-a-video-game, n.d.)
- A pitch guide for tabletop games suggests under 30 words and a comprehension test on a stranger. (Scott Malthouse, https://buymeacoffee.com/scottmalthouse/how-create-great-ttrpg-elevator-pitch, n.d.) [thin, adjacent field]
- "X meets Y": compare to the closest rival, not a giant franchise, or readers dismiss the game as derivative when the difference is unclear. (Game Developer, Project Ascension elevator pitch post, https://gamedeveloper.com/business/elevator-pitch-and-unique-selling-points-for-project-ascension-an-ambient-puzzle-adventure-game, n.d.) Journalists want a familiar anchor, so comparisons help in pitches (PRESSKIT, 2025-12-26). Tension: SPA says leave comparisons out of the Steam description (SPA, 2026). Resolution I'd propose: comparisons belong in pitches and posts; the store page should stand alone.
- Good taglines in the wild tend to be one of: a premise with a twist (Untitled Goose Game), a genre label with an odd noun (Balatro's "The poker roguelike"), a rule of the game (SUPERHOT, "time moves only when you move"), or an in-world line (Pentiment, "Art imitates death"). (STEAM-API, NIKI)

### 1.4 Trailer text cards

[thin on primary sources for text cards specifically]
- Valve's own advice on store images ("keep images textless" for localization) applies to trailer cards too: every word on a card must be re-made per language. (VALVE-DESC)
- Short-form guidance: assume sound off and a phone screen; viewers decide in about a second; cut logos and self-introductions at the start. (Indie Game Joe via 80.lv, https://80.lv/articles/the-secrets-to-viral-success-in-game-marketing-according-to-indie-game-joe, n.d.; ZUK-TIKTOK, 2022)
- Practical inference for cards: one idea per card, verbs over adjectives, readable in the time it is on screen. Avoid cards that only praise ("An epic adventure awaits"); cards should name a mechanic, a stake, or a fact (player count, release date, platform).

### 1.5 TikTok / Shorts on-screen text and captions

- Viewers decide within about a second; each video must make sense to someone who knows nothing about the game; hook types: challenge/question, joke with a later payoff, striking aesthetic; target a niche. Polished production did worse for the dev in the case study; phone screen-recording plus text-to-speech was the popular style. CTA: "BIG clear and stay on screen for 3 seconds." About four relevant hashtags. (ZUK-TIKTOK, 2022-02-07)
- Case: FREERIDE's video reached 715k views and about 13,000 wishlists after several failed recuts; the version that worked used shorter clips, 130% speed, "shorter and catchier text". (Game Developer, "From 400 to 20,000 wishlists with 1 video", https://www.gamedeveloper.com/game-platforms/from-400-to-20-000-wishlists-with-1-video-how-tiktok-can-make-your-game-go-viral, n.d.)
- One guide: on-screen text of five words or fewer that raises a question instead of describing the game. (findclout, https://findclout.com/blog/how-to-market-an-indie-game-on-tiktok, n.d.) Vendor source; directional.
- Caveat repeated across sources: views are not wishlists. No dataset links specific opening text to wishlist gains.

### 1.6 Social posts: X/Bluesky, Reddit titles

Reddit (stronger sourcing)
- Avoid ad titles. The example to avoid: "My game is coming to Steam, check the description for a Wishlist link." Titles should describe what you are sharing (progress, art, music); "show, but don't sell"; rewording an ad does not hide it; participate before posting. (PLESA, 2020-11-02)
- Self-promotion ratio cited by Zukowski: one self-promo post per ten other posts; r/Games Indie Sunday allows promotion once a month. (howtomarketagame.com, via search summary, https://howtomarketagame.com/, n.d.) [check subreddit rules live; they change]
- Personal titles outperform spammy ones per a game-dev wiki. (https://gamedevelopmentwiki.readthedocs.io/en/latest/business/marketing_for_indie_developers.html, n.d.)

X/Bluesky **[thin]**: no fresh source gathered. Carry over the short-video findings (first line is the hook; a GIF or clip does the selling; text names what is happening in the clip) and the Reddit finding (describe, don't advertise). Mark as inference in the skill.

### 1.7 Press releases and pitch emails

Inbox reality
- Aftermath (Luke Plunkett) describes a press release landing about every four minutes in a shared inbox, mostly for indie Steam games; PR firms may send the same outlet 2-4 emails a day; about one email in 1,000 needs a reply. He mocks all-caps subject lines as "meticulously crafted". (AFTERMATH, 2026-10-29) Implication: the subject line is the pitch.

Subject lines
- Portman (ex-TV station): "most e-mails are not even opened, simply because the subject header isn't interesting enough." Match the subject to the recipient; his example for a Zelda fan: "Zelda's still months away. Try out this game until then!" Write one email per contact. (PORTMAN, 2016-01-22)
- presskit.gg formulas: genre + hook + timing; comparison + differentiator; social proof + news; reference to the writer's own work; question (sparingly). Example: "Roguelike deckbuilder where you play as a debt collector, launching March 20". (PRESSKIT, 2025-12-26)
- Bracket tags at the front, e.g. "[Review Key]", "[Announcement]", tell the reader what the email is. (impress.games, https://impress.games/blog/indie-game-press-releases-ultimate-guide, n.d.)
- No published open-rate data on subject-line formulas was found. Everything above is practitioner opinion.

Body
- Fits on one screen. Hook in the first sentence; genre, platform, price, date; a reason to write now; links (press kit, trailer, Steam) instead of attachments; end with a specific offer (key, 15-minute call). Avoid "Dear Sir/Madam", unfilled merge tags, studio history as opener, "I know you're busy", mass BCC, invented social proof. Follow up once after 5-7 days with new information, shorter than the first. (PRESSKIT, 2025-12-26)
- "Just be yourself and be personal"; personal writing is "the advantage of being indie." (PORTMAN, 2016)

### 1.8 Patch notes and devlogs

- Funny patch notes get press of their own; PC Gamer keeps running roundups, and Dwarf Fortress notes like "Made all undead respectful of one another." get quoted. (PC Gamer, https://pcgamer.com/the-most-ridiculous-patch-notes-from-10-years-of-dwarf-fortress, n.d.; https://www.pcgamer.com/games/can-you-guess-which-games-these-bizarre-2025-patch-notes-are-from, 2025)
- Much of that humour is accidental: literal changelog lines read as absurd out of context. (PC Gamer, "The funniest patch notes in PC gaming", https://pcgamer.com/the-funniest-patch-notes-in-pc-gaming, n.d.) Lesson: write the change literally and specifically; the comedy comes from the game's own weirdness, not from added jokes.
- Kotaku praised Hades for having its narrator read patch notes aloud. (Kotaku, https://kotaku.com/a-game-whose-patch-notes-are-actually-worth-reading-514178486, n.d.)
- Counterpoint from readers: some dislike devs "trying to sound cool" and prefer clear, edited notes over raw commit dumps. (MetaFilter thread, https://metafilter.com/183562/makes-for-an-almost-ASMR-like-experience, n.d.) So: clarity first, voice second.

### 1.9 Steam announcements (events)

- Visibility: last two announcements show on the store page; they also go to the community hub, the library detail page, the library home, followers' activity feed, and an RSS feed. (VALVE-EVENTS, n.d.)
- Valve's writing advice: define a goal; treat announcements as part of the product; reward players with fan art, community memes, teases; "If you don't have a reason to post an announcement, don't post one" (player fatigue). Pick the right event type (Major Update vs Small Update/Patch Notes); mark cross-promotions. (VALVE-EVENTS)

### 1.10 Newsletter

- Write as if to one close friend; avoid "Hi All"; single column, minimal graphics; one action per email; at least every two weeks; "give-give-give-ask" (three value emails per ask). Launch sequence: one week before, launch day, last day, final hours; the final email often sells the most. Sale subject example: "Last day to save X% on <game_title>." (ZUK-EMAIL, 2017-11-29) Old source; cadence advice still matches 2025-26 practitioner guides but treat specifics as a starting point.

---

## 2. Principles

### 2.1 Specificity beats adjectives
- "Exciting," "immersive," and "stunning" are "empty words that apply to literally any game"; replace an adjective with a concrete detail. Before: "An exciting adventure game with immersive gameplay and stunning visuals." Before: "Experience a unique journey through a handcrafted world full of mystery and wonder." (SPA, 2026)
- GameAnalytics also flags "great" and "unique" as reflex words and warns against formal wording and needless capitals. (https://gameanalytics.com/?p=15445, n.d.)
- Zukowski: specific verbs for the core loop; no "battle evil", "save the world". (ZUK-CHECK, 2020)
- Numbers carry specificity cheaply: "up to 6 weapons at a time" (Brotato), "up to 6 players" (R.E.P.O.), "hundreds of hand-crafted challenges" (Celeste). (STEAM-API)
- Valve's example headline pairs a verb with the actual object ("Build Beautiful Bouquets") next to a screenshot of it. (VALVE-DESC)

### 2.2 Genre vocabulary players search for
- Steam discovery leans on tags; Zukowski advises using the full tag allowance. (ZUK-UNITY) Tags docs: https://partner.steamgames.com/doc/store/tags (n.d.)
- Choosing the genre is "the biggest marketing decision." (Zukowski in ZUK-UNITY)
- The words players use are genre labels: "roguelike deckbuilder", "co-op horror", "metroidvania", "cozy farming sim", "bullet heaven". Successful short descriptions place one in the first clause (Balatro, Lethal Company, Brotato, Dead Cells). (STEAM-API)
- Labels are contested: forum users note roguelike vs roguelite are used inconsistently on Steam and itch. (itch.io forum, https://itch.io/post/16137715, n.d.) Use the label your audience uses for the closest comparables, not the purist one.
- "Rogue-like elements" / "rogue-lite elements" appear in older pages (Binding of Isaac: "heavy Rogue-like elements"; Vampire Survivors: "rogue-lite elements"). (STEAM-API) The phrase hedges: it says the game borrows something without saying what. Better: name the element (permadeath, run-based upgrades, randomized maps).

### 2.3 Game-marketing clichés
Observed in sources above (my consolidated list, original wording):
- Adjectives any game can claim: immersive, unique, epic, stunning, beautiful, exciting, amazing (SPA, 2026; GameAnalytics).
- "Experience" as a verb ("Experience the campaign") and "like never before" (both present in AAA blurbs in STEAM-API; SPA flags "experience").
- "Journey" / "adventure" for games that are neither (SPA).
- Generic stakes: "save the world", "battle evil" (ZUK-CHECK).
- "X elements" without naming them (section 2.2).
- "Do you have what it takes?" closers (PEAK uses one, STEAM-API) are common enough to be invisible; acceptable only if everything before them is concrete.
- Time-stamped hype ("Now available!") in places that persist (VALVE-DESC).

### 2.4 Dev voice vs brand voice
- Indie advantage is personal writing (PORTMAN). Write emails as to one friend (ZUK-EMAIL). Reddit readers reject ad tone (PLESA). Polished TikToks underperformed rough ones for one dev (ZUK-TIKTOK).
- Store examples with dev voice: Slay the Spire's "We fused card games and roguelikes together to make the best single player deckbuilder we could." and Getting Over It's "A game I made for a certain kind of person." (STEAM-API)
- Brand voice still fits when the game has a strong in-world narrator (Papers, Please). The point is a recognizable speaker, not necessarily "I".

### 2.5 Humour
- Works when it rides on the premise (Goose, Getting Over It) or on accurate description of strange systems (Dwarf Fortress patch notes). (STEAM-API; PC Gamer roundups)
- Fails when bolted on; readers object to patch notes "trying to sound cool". (MetaFilter, n.d.)
- Humour often does not survive literal translation (see section 5).

### 2.6 Honesty
- Do not overpromise in the overview (HENSON, 2021). Do not invent social proof; include real metrics only if you have them (PRESSKIT, 2025).
- Steam has required AI-content disclosure since January 2024; around 20% of 2025 releases disclosed gen-AI use, 7,818 titles (about 7% of the catalog) as of July 2025. (Totally Human data via Tom's Hardware, https://www.tomshardware.com/video-games/pc-gaming/1-in-5-steam-games-released-in-2025-use-generative-ai-up-nearly-700-percent-year-on-year-7-818-titles-disclose-genai-asset-usage-7-percent-of-entire-steam-library, 2025-07) A dev who hides AI use and gets caught pays more than one who discloses (section 3.6).

---

## 3. What makes text read as machine-generated: research summary

Framing: none of these markers proves authorship. WIKI-AI says its signs are observations, not rules, and that detectors and unaided humans both make errors. The marketing reason to care is perception: readers who suspect AI tune out or turn hostile (3.6), whether or not AI was used.

### 3.1 Vocabulary that rose after ChatGPT (population studies)
- KOBAK (PubMed abstracts 2010-2024, 15M+ abstracts in final version): compares observed word frequency in 2024 with a counterfactual projected from earlier years. Excess words were mostly style words, not content words; e.g. "delves" (frequency ratio about 28), "showcasing" (about 10), "underscores" (about 11), plus common words like "potential", "findings", "crucial". Lower bound: at least 13.5% of 2024 abstracts processed with LLMs, up to 40% in some subgroups. The authors note the vocabulary shift exceeds that caused by COVID. (KOBAK, 2024-06/2025)
- LIANG-PR (ICLR 2024 / EMNLP reviews): "commendable", "meticulous", "intricate" became about 9.8x, 34.7x and 11.2x more likely per sentence. Estimated 6.5-16.9% of review text substantially modified by LLMs; usage spiked near deadlines; reviews with scholarly citations were less likely to be AI-modified. (LIANG-PR, 2024-03)
- LIANG-SCI: the same method on papers found the fastest growth in computer science (up to about 17.5% of sentences estimated LLM-modified by early 2024) and the slowest in mathematics and Nature-family journals. (LIANG-SCI, 2024-04)
- REINHART: "camaraderie" and "tapestry" about 150x more frequent in ChatGPT output than human text; Llama variants used "unease" 60-100x more; both families favoured "palpable" and "intricate". (REINHART / CMU, 2025-02-21)
- JUZEK: 21 "focal words" over-represented in ChatGPT-3.5 scientific text. Found no evidence that training data, architecture or decoding explain it; mixed evidence for preference tuning (RLHF) as a cause. (JUZEK, 2024-12)
- WIKI-AI groups favoured words by era: 2023-mid 2024 ("delve", "tapestry", "intricate", "testament", "pivotal"); mid 2024-mid 2025 ("align with", "fostering", "showcasing", "enhance"); mid 2025 onward ("emphasizing", "highlighting", notability phrasing); "delve" fell sharply in 2025. (WIKI-AI, read 2026-12-09)
- Takeaway for the skill: a fixed word blacklist decays as models change. The durable signal is the function those words serve: inflating importance and decorating rather than informing.

### 3.2 Grammar and rhetoric
- REINHART: instruction-tuned models use present participial clauses at 2-5x the human rate ("..., highlighting its role in ...") and nominalizations at 1.5-2x; GPT-4o used agentless passives at about half the human rate. Gaps were largest for instruction-tuned models; the authors link this to training toward dense, noun-heavy, "informational" prose. (REINHART, 2024-10 / 2025-02)
- WIKI-AI patterns (paraphrased):
  - Puffery about significance ("pivotal role", "stands as a testament", "marking a shift").
  - Trailing "-ing" commentary that adds an unsupported claim of importance (matches REINHART's participle finding).
  - Swapping plain "is/has" for "serves as", "features", "boasts".
  - Negative parallelism: "not just X, but Y", "not X but Y", rebutting a claim nobody made.
  - Habitual groups of three.
  - Vague attribution ("experts say", "observers note").
  - Formulaic closing sections ("challenges", "future outlook") ending on vague optimism.
  - Title Case headings, heavy bold, bullets with bold lead-ins, emoji at the start of headings or bullets, curly quotes, leftover Markdown.
  - Chat residue: "Certainly!", "I hope this helps", offers of further help, "based on available information".
  (WIKI-AI)

### 3.3 Punctuation
- The em dash became a folk marker in 2024-25 (Reddit, LinkedIn); commentary is mostly anecdotal. Rolling Stone found "at best" anecdotal support; an independent analysis reported GPT-4.1 using em dashes about 3.3x more than human essayists; the AP Stylebook still treats it as valid. (Rolling Stone, https://www.rollingstone.com/culture/culture-features/chatgpt-hypen-em-dash-ai-writing-1235314945/, 2025; TechRadar, https://www.techradar.com/ai-platforms-assistants/chatgpt/the-days-of-the-em-dash-being-a-chatgpt-giveaway-are-over-its-time-to-bring-it-back, 2025; Salon, https://www.salon.com/2025/06/11/ai-cant-have-my-em-dash, 2025-06-11)
- WIKI-AI moved em-dash overuse into its "historical indicators" (older model behaviour).
- Practical reading: whatever the evidence, a share of the audience now treats dense em dashes as a tell. In marketing copy the cost of using them is perception, not grammar.

### 3.4 Sameness, hedging and positivity
- Homogenisation: co-writing with an instruction-tuned model reduced lexical and content diversity and made different authors' essays more alike; the base model condition did not. (PADMA, 2023/2024) LLM rewrites of human text narrowed stylistic variance while keeping meaning. (SHRINK, 2025-02)
- Positivity and agreement: preference-trained assistants tend to tell users what they want to hear (sycophancy), and human preference data rewards it. (SHARMA, 2023-10) In copy this shows as relentless upbeat framing and praise with no trade-offs.
- Hedging: WIKI-AI flags vague connections ("associated with") and filler disclaimers.
- Symmetry: rule-of-three lists and balanced "not X, but Y" pairs (WIKI-AI) produce prose with even rhythm and paragraph lengths; human drafts are lumpier.

### 3.5 Who notices
- People who use LLMs often for writing are strong detectors: majority vote of five such annotators misclassified 1 of 300 articles, beating most commercial detectors, including on paraphrased/"humanized" text. Non-users did poorly and overrated their skill. Cues they cited: "AI vocabulary" (e.g. "vibrant", "crucial", "significantly"), formality, uniform clarity. (RUSSELL, ACL 2025)
- Implication: game press, streamers and very online players are heavy LLM exposure groups. Assume the audience can tell.

### 3.6 Gamer hostility toward perceived AI
- Quantic Foundry survey (N=1,799, Oct-Dec 2025, self-selected): 85% negative toward gen AI in games, about 62-63% "very negative"; most negative for creative uses incl. narrative/dialogue; teens most negative (3% positive among 13-17). In 2024, "AI-generated quests/dialogue" drew 46% negative, so attitudes hardened. (QF, 2025-12-18, via Boing Boing 2025-12-20 and GamesMarket)
- A G2A survey found lower hostility among people who had knowingly bought an AI-enabled game (about 7% negative vs 37% among those who had not). Vendor survey; note the selection effect. (https://www.g2a.com/news/features/gaming-entries/what-players-think-about-ai-in-games/, 2026)
- Developers: 52% of GDC 2026 survey respondents said gen AI is harming the industry (30% the year before, 18% two years before). (PC Gamer / TechSpot coverage, https://techspot.com/news/111128-more-than-50-game-developers-generative-ai-harming.html, 2026)
- Accusations hit text too: Steam reviewers accused the RPG Shrine's Legacy of a narrative "made in ChatGPT"; the devs denied it and showed process evidence. (Outlook Respawn, https://respawn.outlookindia.com/gaming/gaming-news/shrines-legacy-devs-deny-ai-slop-chatgpt-rumors, 2025; PC Gamer headline: "we ... only worked with real human artists on everything", https://www.pcgamer.com/games/rpg/rpg-dev-pushes-back-against-steam-review-ai-accusations-we-poured-years-of-our-lives-into-this-game-and-only-worked-with-real-human-artists-on-everything)
- False positives are a real cost: Kotaku reported a wave of wrong AI accusations against Next Fest demos (https://kotaku.com/steam-next-fest-feb-2026-gen-ai-art-demos-2000673280, 2026-02); one dev replaced non-AI capsule art because so many people thought it was AI (Creative Bloq, https://www.creativebloq.com/3d/video-game-design/how-should-game-developers-respond-to-ai-art-accusations, n.d.); Plagiarism Today covered a false accusation case (https://www.plagiarismtoday.com/2026/04/07/game-developer-falsely-accused-of-using-ai/, 2026-04-07).
- Games that did use AI and backtracked under pressure: The Alters ("We should have simply let you know", Windows Central, https://www.windowscentral.com/gaming/we-should-have-simply-let-you-know-the-alters-creators-respond-to-generative-ai-controversy, 2025); Alive Inc. (PC Gamer Steam Week in Review, late 2025).
- Takeaway: copy that merely sounds generated invites the same accusations as generated assets, and the label sticks to the whole game.

### 3.7 Revising toward a human voice (original guidance, derived from 3.1-3.6)
Each step comes from a finding above, not from any existing rule list.
1. Find the claim. For each sentence ask what a player learns. If the answer is "that the game is good", cut it or replace it with the fact that makes it good (2.1; WIKI-AI puffery).
2. Return to plain verbs. Replace "serves as / features / boasts / offers" with is/has or an action the player takes (WIKI-AI copulas; REINHART nominalizations). Turn nouns back into verbs: "the exploration of ruins" → "explore ruins".
3. Cut the trailing commentary. Sentences ending in ", creating/highlighting/ensuring ..." usually add an unproven effect; delete it or make it its own sentence with evidence (REINHART participles).
4. Break symmetry deliberately. If a list has three items, ask whether it really has two or five. Vary sentence length; allow a fragment. Don't pair every claim with a "not X but Y" (WIKI-AI; PADMA homogenisation).
5. Name the people. Replace "players will love" or "critics say" with the actual quote and outlet, or drop it (WIKI-AI vague attribution; PRESSKIT on invented proof).
6. Keep one rough edge. Admit a limit or a trade-off ("It's hard. You will lose runs."). Unbroken positivity reads as assistant output (SHARMA).
7. Use your own words for your own game: internal names, the joke your playtesters repeat, the actual number. Models default to the most probable phrasing; idiosyncratic detail is the strongest counter-signal (PADMA; RUSSELL's annotators keyed on generic vocabulary).
8. Format like a person on that platform: sentence-case headings, little bold, no emoji bullets, straight quotes in plain-text fields (WIKI-AI formatting).
9. Read it aloud as the dev. If you would not say it to a friend at a booth, rewrite it (PORTMAN; ZUK-EMAIL).
10. Don't chase a blacklist. Word lists shift with each model generation (WIKI-AI eras). Check what a sentence does, not just which words it uses.

---

## 4. Writing in the game's own voice

### 4.1 Building a mini voice guide
No single authoritative source; the structure below is synthesized from Valve's "treat announcements as part of the product" (VALVE-EVENTS), localization style-guide practice (LocalizeDirect, https://www.localizedirect.com/posts/brazilian-portuguese-game-localization-factsheet, n.d., which recommends a style guide before translation starts) and the examples in 1.1.

Proposed fields (one page):
- Speaker: who is talking? the dev ("we"/"I"), an in-world narrator (Papers, Please's ministry), or a neutral narrator? Pick one per channel.
- Three adjectives for tone, each with a "but not": e.g. "dry, not cynical".
- Word bank: genre labels we use (exact spelling: "roguelite" or "roguelike"), names of mechanics as they appear in-game, the 3-5 nouns that define the setting.
- Words we avoid: section 2.3 clichés plus any word our genre overuses.
- Two before/after pairs from our own copy.
- Reference lines: 3 sentences that sound most like us (from trailer, store page, a good tweet).
- Humour rule: where jokes are allowed (posts, patch notes) and where not (press release facts, pricing).
- Language notes: which terms stay in English in each locale (section 5).

### 4.2 Same message, different platforms
Example message: "Demo is live, now with co-op."
- Steam short description: none (time-bound text goes stale; VALVE-DESC). Put it in an event instead.
- Steam event: title states the news; body shows the change with a GIF; reward players with community references (VALVE-EVENTS).
- Press email subject: "[Demo] <Game>: co-op roguelike deckbuilder, 2-player demo live today" (genre + hook + timing; PRESSKIT).
- Reddit title: describes the thing shown, e.g. "Added 2-player co-op to our deckbuilder; here's the first run my brother and I lost" (describe, don't sell; PLESA).
- TikTok on-screen text: a question or a stake in five words or fewer; CTA at the end, large, three seconds (ZUK-TIKTOK; findclout).
- Newsletter: one action, written to one person (ZUK-EMAIL).
- Patch notes: literal list of what changed; jokes only where the change itself is funny (1.8).

---

## 5. Localization of marketing copy (transcreation)

### 5.1 Why bother
- Spanish localization accounted for slightly over half of post-announcement Spanish-market wishlists for a Hooded Horse title (a little over 100% uplift); French/German 35-40%; East Asian languages over 90% of post-announcement wishlists. Fellow Traveller's Chris Wright ranked Simplified Chinese first for "bang for the buck"; localization plus local PR moved some titles from 5% or less of units in China to 20%+. Japanese, Russian and Brazilian Portuguese next on his list. (CARLESS-LOC, 2021-06-23)
- Steam's language survey is volatile: Simplified Chinese typically 22-27% of respondents in mid/late 2025, with suspected data-collection spikes (about 50% Feb 2025, 54.6% Feb 2026). (GamingOnLinux, https://www.gamingonlinux.com/2026/03/steam-survey-for-february-2026-shows-a-big-swing-to-simplified-chinese, 2026-03; PC Gamer, https://www.pcgamer.com/chinese-is-now-steams-most-popular-language-according-to-its-hardware-survey)
- Without Simplified Chinese support, many players in China won't see the game by default in the store. (Game Developer, "Steam games in China", https://www.gamedeveloper.com/audio/steam-games-in-china-making-the-most-of-a-lucrative-opportunity, n.d.)

### 5.2 Transcreation, shown in real store copy (STEAM-API, fetched 2026-12-09; glosses mine)
- Untitled Goose Game, EN: "...you are a horrible goose."
  - PT-BR: "Faz um lindo dia na vila e você é um ganso muito malvado." "horrible" became "muito malvado" (very mean/naughty), which keeps the playful tone; a literal "horrível" would read as "ugly/awful".
  - ES-LATAM: "...y tú eres un ganso muy malo." Same move.
  - ZH-Hans: "今天村里天气真不错，而你是一只可怕的鹅。" ("the weather in the village is really nice today, and you are a terrible goose"). Closer to literal.
- Balatro, EN: "The poker roguelike."
  - PT-BR keeps "O pôquer roguelike" (English genre loanword retained).
  - ES-LATAM: "El roguelike de póquer".
  - ZH-Hans drops the loanword and opens with "循环不息的扑克之旅" (roughly "an endless, looping poker journey"), and renders "deckbuilder" as "策略构建游戏" (strategy-building game). The translator rewrote the label rather than borrowing it.
- Lesson: genre loanwords (roguelike, deckbuilder, metroidvania) often survive in PT-BR and ES because players search with them; Chinese copy may substitute descriptive phrases. Check the target-language store pages of 3-5 comparable games before deciding.

### 5.3 Brazilian Portuguese
- Expect text 25-30% longer than English; plan layout and on-image text accordingly. Localize screenshot text, not just metadata. Use Brazilian, not "neutral" or European Portuguese ("você" vs "tu"). Bad translation pushes players back to English, and many Brazilian players read English well enough to switch. Local currency matters; seasonal moments (Carnaval) are campaign hooks. (AppTweak, https://www.apptweak.com/en/aso-blog/how-to-localize-your-app-in-brazilian-portuguese, n.d.; Alconost, https://alconost.com/en/blog/brazilian-market, 2026 update; LocalizeDirect factsheet, n.d.) Mostly mobile/ASO sources; apply to Steam copy with judgment.
- Engine/data must handle "õ", "ç", etc. before localization starts. (LocalizeDirect)

### 5.4 Spanish
- Steam lists "Español - España" and "Español - Latinoamérica" separately. "Neutral" LATAM Spanish is the usual compromise but is really a blend of regional variants; players often prefer their own variant. Vocabulary differs (computadora vs ordenador). (Keywords Studios, https://www.keywordsstudios.com/en/about-us/news-events/news/localization-guide-choosing-between-eu-and-latam-spanish-for-your-video-game/, n.d.; LocalizeDirect, https://localizedirect.com/posts/which-spanish, n.d.)
- One vendor estimate: Spain ~1.43% of Steam users vs ~6% across Spanish-speaking countries. (ModDB tutorial, https://www.moddb.com/tutorials/localization-for-steam-what-are-the-best-languages, n.d.) Directional.

### 5.5 Chinese basics
- Keep Simplified (mainland) and Traditional (Taiwan/HK) separate. Google services are unavailable in China; community platforms are Bilibili, Youku, QQ etc. (LocalizeDirect, https://localizedirect.com/posts/chinese-game-localization-factsheet, n.d.)
- Title: one vendor advises under five characters, no word-for-word translation, and putting the core gameplay into the name (e.g. 车 "car" in a racing title). Single-vendor advice. (LocalizeDirect)
- Rename when the original is ambiguous, contains a Western name, or says nothing about the game. (Game Developer, "The indie dev's guide to the Chinese market", https://gamedeveloper.com/audio/the-indie-dev-s-guide-to-the-chinese-market, n.d.)
- Search cost the other way: a Chinese-titled game can be hard for Western players to find (PC Gamer on Tale of Immortal, https://pcgamer.com/chinese-hit-tale-of-immortal-english-translation-confirmed, n.d.).

### 5.6 Transcreation brief (synthesis for the skill)
Give the translator: the voice guide (4.1); the purpose of each line (hook, joke, search keyword, legal); which terms must stay identical (game name, mechanic names, genre tags); character limits per field; permission to replace jokes and idioms rather than translate them; comparables' localized store pages (5.2). Never machine-translate store copy and ship it unchecked: players notice and switch to English (AppTweak), and in 2025-26 a stiff localized page also risks the AI-slop label (3.6).

---

## 6. Open gaps
- No public data ties short-description wording to wishlist conversion (SPA admits this). Recommendations are practitioner consensus plus examples.
- Bluesky/X post craft and trailer text cards: thin primary sourcing in this pass.
- WIKI-AI is a living page; re-read it when the skill is updated, since its model-era vocabulary lists change.
- QF survey sample is self-selected; G2A is a vendor. Cite both when talking about player hostility.
