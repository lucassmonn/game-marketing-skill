# Comp sheet

Companion to `comp-sheet.csv`. One row per comparable game; method and sources are in `references/comps.md`.
The example row is fictional and only shows the format. Last reviewed: 2026-12

## Rules for filling it

- Dates in ISO format (YYYY-MM-DD). Every number read from a live page gets a "date read" column or note, because
  follower and review counts change daily.
- Every estimate is a low-high pair with its multiplier in the next column. Never a single number.
- Multiple values in one cell are separated by `;`. Spike and change entries use `date -> cause (H/M/L)`.
- Leave a cell empty rather than guessing. An empty cell is information; a guess looks like data.

## Columns

| Column | What goes in it | Where to get it |
|---|---|---|
| game, app_id, steam_url | Identity | Store page |
| role | `core comp`, `underperformer`, `ceiling`, or `influence` (influences are not counted in the summary) | Your judgment, see comps.md section 2 |
| developer, team_size, publisher | `none` if self-published | Store page, press kit |
| top_tags | First 5 tags in store order | Store page |
| shared_tags_count | How many of those 5 your game also uses | Compare |
| art_style | pixel 2D, low-poly 3D, hand-drawn, realistic 3D... | Store page |
| hook | Their pitch in one line, condensed from the short description | Store page |
| quality_vs_ours | `better`, `equal`, `worse` | Play it or watch long-form footage |
| coming_soon_date | First day the page was public | SteamDB app history, first Wayback capture |
| announce_date, announce_trailer_views | Views per channel with the date read | YouTube |
| demo_date, next_fest_edition, other_festivals | Edition as `YYYY-MM` | Steam news, SteamDB linked demo app |
| kickstarter | `N`, or backers and amount | Kickstarter, Kicktraq |
| months_coming_soon | coming_soon_date to first release | Computed |
| followers, followers_date | At launch for released games, today for unreleased | SteamDB follower chart |
| est_wishlists_low/high, wishlist_multiplier | followers × genre-adjusted ratio (default 7-12x) | comps.md 3.3 |
| release_date_ea, release_date_1_0 | Leave EA empty if it launched straight to 1.0 | Store, SteamDB |
| launch_price_usd, current_price_usd | US price | SteamDB price history |
| launch_discount_pct, first_discount_date, lowest_price_usd, months_to_lowest_price | Discount behaviour | SteamDB price history |
| reviews_total, reviews_positive_pct, reviews_date | All languages | Store page review filter set to all languages |
| est_units_low/high, review_multiplier | reviews × 20-40x by default, adjusted | comps.md 3.1 |
| vendor_units, vendor_gross_usd, vendor_source_date | Name the vendor in the date cell | Gamalytic, VG Insights |
| peak_ccu, peak_ccu_date, ccu_implied_week1_units | Launch-window peak only, × ~11 | SteamDB, comps.md 3.4 |
| est_net_revenue_low/high_usd | low units × price × 0.3 to high units × price × 0.5 | comps.md 3.2 |
| follower_spikes | `date -> cause (confidence)` | comps.md 4.1 |
| top_creators | Name, platform, views or peak viewers | YouTube, SullyGnome, TwitchTracker |
| socials | Platform and follower count, with date | Platforms |
| press | Notable outlets and dates | Google News, OpenCritic |
| page_changes | `date -> what changed (effect, confidence)` | Wayback CDX, SteamDB |
| player_praise, player_complaints | Top 3 themes each, in players' words | Reviews |
| why_over_under | One line | Synthesis |
| lesson_for_us | One concrete move for our plan | Synthesis |
| confidence | H/M/L for the row as a whole | Your judgment |
| sources | Where the row's facts came from | |

## Summary block

Put this under the sheet (or in a second tab), computed from **core comps and underperformers only**:

```
Comps used: N core + N underperformer (ceiling and influences listed separately)
Units (est.):     min ___ | 25th ___ | median ___ | 75th ___ | max ___   (method: reviews × __-__x)
Base case:        ___ units = weakest recent core comp (name)
Upside:           ___ units = median
Ceiling:          ___ (name, shown for context only)
Timeline:         median months Coming Soon ___ | with demo __/N | in Next Fest __/N | median followers at launch ___
Price:            median launch price ___ | median months to first discount ___
Biggest spike cause, most common: ___
Three moves for our plan:
  1. ___ (from comp ___)
  2. ___ (from comp ___)
  3. ___ (from comp ___)
Confidence overall: H/M/L, because ___
```

Revisit the sheet monthly while the game is in Coming Soon, and before any pitch or pricing decision.
