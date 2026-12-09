# game-marketing

An agent skill that turns Claude (or any agent that reads `SKILL.md` skills) into the marketing lead a small game
team cannot afford to hire.

It knows what to record for each kind of game, where and when to post it, how Steam's visibility actually works
after the 2026 store changes, which festivals to apply to, how to read a comparable game's campaign from public
data, what to measure, and how to write store copy, posts and pitch emails that do not read as generated. It also
ships tested scripts for finding highlights in gameplay recordings and exporting clips for each platform.

Every number in the references carries a source and a year, and anything that changes often is tagged
`(volatile)` so the agent re-checks it before relying on it.

## What's inside

```
game-marketing/
├── SKILL.md                      beliefs, workflow, routing table
├── references/
│   ├── marketability-and-genres.md   hooks, "is it the game or the marketing?", 13 genres, regions
│   ├── comps.md                      finding comparable games, sales estimates, reverse-engineering campaigns
│   ├── steam.md                      store page, wishlists, demos, Next Fest, discounts, launch, reviews
│   ├── store-art-direction.md        capsule and key art, screenshots, store visuals, getting approved
│   ├── campaign-plan.md              phases, lead times, weekly routines for 3/8/20 hours, ads, publishers
│   ├── short-video.md                TikTok, Reels, Shorts: ranking, hooks, formats by genre, conversion
│   ├── wow-moments.md                finding and designing clip-worthy moments, ranking rubric
│   ├── capture-and-editing.md        engine capture, re-shoots, clipping, trailers, export specs
│   ├── communities.md                Reddit, X, Bluesky, Threads, Discord, devlogs, newsletters
│   ├── creators-and-press.md         streamers, YouTubers, curators, press, keys, embargoes
│   ├── festivals-and-channels.md     Steam festivals, showcases, itch.io, jams, other stores, events
│   ├── metrics.md                    Steam reports, UTM, funnel benchmarks, attribution, forecasts
│   ├── writing.md                    copy for every format, and how to avoid machine-sounding text
│   └── ethics-and-rules.md           disclosure, reviews, AI use, platform and consumer-law rules
├── templates/                    comp sheet, weekly tracker, UTM convention, event log, shot list,
│                                 press and creator emails, creator list, festival tracker, voice guide,
│                                 capsule brief, store page checklist
└── scripts/                      ffmpeg tools: find-highlights, make-vertical, export-variants
```

## Install

**Claude Code** (personal skill):

```bash
git clone https://github.com/lucassmonn/game-marketing-skill
cp -r game-marketing-skill/game-marketing ~/.claude/skills/
```

Or per project: copy the folder to `.claude/skills/game-marketing` inside your game's repository.

**Claude.ai / Claude Desktop:** zip the `game-marketing` folder and upload it under Settings → Capabilities → Skills.

**Other agents** (Codex, Cursor, etc.): point the agent at `game-marketing/SKILL.md`; the files are plain Markdown.

The scripts need `ffmpeg` and `bash`. See `game-marketing/scripts/README.md`.

## Using it

Ask the way you would ask a marketer. The skill triggers on its own for game-marketing tasks:

- "My roguelite has 800 wishlists and launches in May. What should I do each week with 6 hours?"
- "Find three games like mine and tell me how they got their wishlists."
- "Here's a 40-minute recording of my playtest. Find the five best moments for TikTok."
- "Rewrite my Steam short description, it sounds like a press release."
- "Which festivals should I apply to before June?"

## Freshness

The research behind this skill was compiled in December 2026. Steam, TikTok, Instagram and YouTube change their
rules often; the skill tells the agent to verify volatile items on the web when it can. Pull requests that update a
number with a newer source are the most useful contribution. See `STYLE.md` for the house style.

## License

MIT. See `LICENSE`.
