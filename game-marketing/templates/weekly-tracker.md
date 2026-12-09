# Weekly tracker: how to fill `weekly-tracker.csv`

One row per week, starting Monday. Budget about 20 minutes each Monday, pulling last week's numbers from Steamworks
and each platform's analytics. The two example rows are fake; delete them before use. Method and benchmarks live in
`references/metrics.md`; log individual actions in `event-log.csv`.

## Columns

| Column | Where it comes from | Formula or rule |
|---|---|---|
| week_start | | Monday of the week, YYYY-MM-DD |
| phase | | `pre-page`, `coming-soon`, `demo`, `launch`, `post-launch` |
| calendar_flags | Event log, Steam calendar | `none`, or what distorts the week: `next-fest`, `themed-fest`, `seasonal-sale`, `own-discount`, `creator-video`, `showcase`. Separate several with `;` |
| wl_adds | Steamworks > Wishlists | Sum for the week |
| wl_deletes | Steamworks > Wishlists | Sum for the week |
| wl_purchases_act | Steamworks > Wishlists | 0 before launch unless keys went to wishlisters |
| wl_balance_end | Steamworks > Wishlists | Outstanding wishlists on Sunday |
| net_wl | | `wl_adds - wl_deletes - wl_purchases_act` |
| delete_ratio | | `wl_deletes / wl_adds`. Flag above 0.20 |
| baseline_wl_day | | Median daily adds of the last 4 weeks with `calendar_flags = none` |
| excess_wl | | `wl_adds - 7 * baseline_wl_day`. What the week's actions added beyond normal |
| followers_end | Store page or SteamDB | Public; use it to sanity-check the ratio, not as a goal |
| impressions | Traffic Breakdown | All sources |
| visits | Traffic Breakdown | All sources |
| ctr | | `visits / impressions`. Compare with your own past weeks only |
| visit_to_wl | | `wl_adds / visits`. Under 0.03 on a quiet week means the page is not selling |
| visits_external | Traffic Breakdown | External websites total |
| visits_search | Traffic Breakdown | Search plus search suggestions. Rises when people see a clip and search |
| visits_home | Traffic Breakdown | Home page incl. Discovery Queue and Calendar. Rises when Steam amplifies |
| utm_visits | UTM Analytics | Total visits on tagged links |
| utm_tracked_wl | UTM Analytics | Tracked wishlists on all tagged links. A floor: logged-in, same browser, 72 h |
| paid_tracked_wl | UTM Analytics | Tracked wishlists on paid links only (`utm_medium=paid`) |
| spend_usd | Ad dashboards | Paid spend in the week |
| cost_per_tracked_wl | | `spend_usd / paid_tracked_wl`. Real cost is lower because UTM undercounts; stop a campaign that stays above ~$3 |
| demo_players | Steamworks, demo app | Leave blank with no demo |
| demo_to_wl | Steamworks demo / Next Fest report | Share of demo players who wishlisted |
| posts_published | Event log | Count of posts and videos that week |
| best_post_id | Event log | `event_id` of the post with the largest Steam effect, not the most views |
| short_views_total | TikTok + Reels + Shorts | Sum, but definitions differ per platform; trend only |
| avg_completion | Platform analytics | View-weighted average completion of the week's shorts |
| notes | | One line: what changed, what you learned |

## After launch

Add: `units_gross`, `units_net`, `refunds`, `refund_rate` (`refunds / units_gross`), `revenue_net_usd`,
`reviews_total`, `reviews_pos_pct`, `reviews_new`, `median_playtime_min`, `peak_ccu`, `top_3_countries`,
`discount_pct`.

## Charts worth keeping

Daily wishlist adds as bars with event-log markers; weekly `net_wl` and `delete_ratio`; visits by source, stacked;
`visit_to_wl` as a line. When a number jumps, check `calendar_flags` before celebrating.
