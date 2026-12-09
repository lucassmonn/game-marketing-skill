# UTM convention for Steam links

Use one tagged link per thing you want to count separately, so the Steamworks UTM report can compare posts,
creators and campaigns. Steam's limits (72-hour window, logged-in visitors only, hidden low-volume rows) are in
`references/metrics.md`, section 2.4.

## Format

```
https://store.steampowered.com/app/<APPID>/?utm_source=<source>&utm_medium=<medium>&utm_campaign=<yyyymm>_<beat>&utm_content=<yyyymmdd>-<slug>
```

Everything lowercase, no spaces. Use `-` inside a value and `_` only between the date and the beat in `utm_campaign`.
Steam only tracks links to `store.steampowered.com/app/<APPID>` or `/sale/<NAME>` that carry `utm_source` or
`utm_campaign` ([Valve UTM](https://partner.steamgames.com/doc/marketing/utm_analytics), 2026).

## Allowed values

| Parameter | Meaning | Allowed values |
|---|---|---|
| utm_source | Where the click happened | `tiktok`, `instagram`, `youtube`, `reddit`, `x`, `bluesky`, `threads`, `discord`, `newsletter`, `website`, `presskit`, `itch`, `creator-<handle>`, `press-<outlet>`, `ads-reddit`, `ads-meta`, `ads-tiktok` |
| utm_medium | Kind of placement | `post`, `bio`, `comment`, `pinned`, `video-desc`, `email`, `paid`, `creator`, `press`, `qr` |
| utm_campaign | The marketing beat, month-prefixed | `<yyyymm>_<beat>`, beats: `page-launch`, `announce`, `demo-launch`, `demo-update`, `playtest`, `nextfest`, `themed-fest`, `showcase`, `launch`, `update`, `sale`; or `evergreen` for bios and websites |
| utm_content | One specific asset | `<yyyymmdd>-<short-slug>` such as `20261209-boss-clip`; ads use `ad<nn>-<variant>` such as `ad03-capsule-b` |
| utm_term | Optional detail | Subreddit `r-<name>`, ad audience such as `lookalike-1pct` |

Add a new source or beat only by adding it to this table first, so the report does not split one channel into
three spellings.

## Examples

| Use | Link (after `/app/<APPID>/?`) |
|---|---|
| TikTok clip caption link | `utm_source=tiktok&utm_medium=post&utm_campaign=202612_demo-launch&utm_content=20261209-boss-clip` |
| TikTok bio | `utm_source=tiktok&utm_medium=bio&utm_campaign=evergreen` |
| Reddit link in a comment | `utm_source=reddit&utm_medium=comment&utm_campaign=202612_demo-launch&utm_content=20261210-devlog-gif&utm_term=r-roguelites` |
| YouTube trailer description | `utm_source=youtube&utm_medium=video-desc&utm_campaign=202702_nextfest&utm_content=20270120-fest-trailer` |
| Creator key email | `utm_source=creator-examplehandle&utm_medium=creator&utm_campaign=202702_nextfest` |
| Press kit page | `utm_source=presskit&utm_medium=post&utm_campaign=evergreen` |
| Reddit ad, capsule variant B | `utm_source=ads-reddit&utm_medium=paid&utm_campaign=202701_announce&utm_content=ad03-capsule-b&utm_term=r-roguelites` |
| Newsletter launch issue | `utm_source=newsletter&utm_medium=email&utm_campaign=202705_launch&utm_content=20270512-launch-issue` |

## Rules

- A bio link and a link inside a post are different links (`bio` vs `post`); never share one between them.
- Never reuse a `utm_content` value. If you repost the same clip, give it a new date.
- Every creator and outlet gets its own `utm_source`; put it in the key email so their audience lands on a counted link.
- Keep a link registry (a sheet tab) with `link_id`, full URL, short URL if any, created date, where it was posted.
  The event log refers to links by `link_id`. Shorteners are fine as long as the registry keeps the long URL.
- Do not over-split. Rows below Steam's unstated volume threshold disappear from the report; when counts are small,
  read results by `utm_campaign`.
- Do not tag Steam-internal links (events, announcements, other Steam pages); Steam attributes those itself.
- Click "Test a UTM Link" in Steamworks before publishing a new pattern.
- UTM counts are a floor for comparing links with each other, not a measure of total impact. Never pay creators per
  UTM conversion; Valve warns against it and has no affiliate program.
