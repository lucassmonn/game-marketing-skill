# Style guide for this skill's files

This file is for anyone editing the skill, human or agent. The reader of every reference file is an AI agent
helping a game developer, so the files should read like notes from an experienced marketer to a capable colleague.

## Voice

- Imperative and direct: "Lead with the verb the player performs", not "It is recommended to consider...".
- Explain the reason behind each rule in a clause or a sentence. An agent that knows why can handle the case the
  rule did not foresee.
- Prefer decision rules over lists of facts: "If the game has under ~2k wishlists, skip Next Fest for now and..."
- Concrete beats abstract. Name the tool, the setting, the number, the example game.
- No filler openings ("In today's landscape..."), no closing summaries that repeat the section, no motivational tone.
- Avoid the habits that make text read as machine-written: stock intensifiers, the reflex of grouping things in
  threes, "not just X, it's Y" constructions, rhetorical questions answered in the next line, a dash in every
  sentence. Vary sentence length. Say the thing once.

## Evidence

- Every number, benchmark or platform rule carries a source link and a year: `([HTMAG](https://...), 2026)`.
- Tag weaker evidence inline: `(anecdotal)`, `(vendor data)`, `(unverified)`, `(contested)`.
- Platform behaviour changes. Mark anything about algorithms, festival schedules, fees or limits with
  `(volatile)` so the agent knows to re-check it on the web before relying on it.
- Give ranges, not single magic numbers, when the sources disagree, and say which way they disagree.
- Short quotes only (one sentence) and always attributed. Everything else is written in our own words.

## Shape

- Start each reference with a one-line purpose and `Last reviewed: 2026-12`.
- Files over ~300 lines get a table of contents at the top.
- Target 150-400 lines per reference. Cut what an agent would not act on.
- Put reusable artefacts (sheets, email skeletons, shot-list formats) in `templates/`, not inline walls of text.
- English only. No personal data about private individuals. No content specific to any one studio's game, except
  as a cited public case study.
