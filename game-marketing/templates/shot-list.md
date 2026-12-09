# Shot list

One row per clip. Copy the blank table into a sheet or a markdown file and keep it as the clip library: rows that
performed well become the "proven moments" to reuse (see `references/wow-moments.md`, section 8).

## Fields

| Field | What to write |
|---|---|
| ID | Short code, e.g. `SL-014`. Reuse it in file names and in the results log. |
| Moment | One sentence, 12 words or fewer, no jargon. This is the one-sentence test. |
| Taxonomy type | From `references/wow-moments.md` section 2: reversal, escalation, near-miss, fail, absurd physics, reaction, big numbers... |
| First frame | Exactly what is on screen at 0.0 s. Action in progress, stakes visible. Never a logo or menu (unless the menu is the hook). |
| Hook text | 3-8 words burned in on frame 1. Write two or three variants to test. |
| Spoken hook | Only for on-camera or voice-over formats; otherwise "none". |
| Payoff time | Second at which the break lands. Should be well before the viewer's patience runs out. |
| Length | Target length per cut, e.g. "12 s loop / 45 s explainer". |
| Platform(s) | TikTok, Reels (normal or Trial), Shorts, X, Reddit... plus the day for each. |
| Format | From `references/short-video.md` section 4. |
| CTA | End card text and duration, pinned comment, where the link lives. |
| Search words | Words for caption, on-screen text and the Shorts title. |
| Capture method | How to get the footage: playtest recording timestamp, seed + inputs + frame range, capture mode settings, vertical camera, Movie Maker or OBS. |
| Rubric score | /20, with the weakest criteria named, from `references/wow-moments.md` section 6. Re-score after the muted test. |
| Fix before posting | What the edit must add to lift weak criteria: label, setup shot, captions, crop. |
| Provenance note | Honest caption needed? e.g. "rare seed: say it happened once in testing". |
| Results (48 h) | Views (engaged views on Shorts), 2-s retention or viewed vs. swiped, avg % watched, shares/sends, saves, wishlists that day, wishlists per 1K. |
| Decision | Re-cut opening / follow up / reuse on other channel / drop. |

## Blank row

```
ID:
Moment:
Taxonomy type:
First frame:
Hook text (A / B / C):
Spoken hook:
Payoff time:
Length:
Platform(s) and day:
Format:
CTA:
Search words:
Capture method:
Rubric score (/20, weakest criteria):
Fix before posting:
Provenance note:
Results (48 h):
Decision:
```

Compact table version for a weekly sheet:

| ID | Moment | First frame | Hook text | Length | Platform | CTA | Capture | Score | Results | Decision |
|---|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | | |

## Filled example (fictional game)

*Kettle Kingdom*: a fictional single-player physics roguelite where you defend a castle by catapulting kitchenware.
Steam page live, demo due in three weeks.

```
ID:                 SL-007
Moment:             A single teaspoon knocks over the whole siege tower.
Taxonomy type:      Escalation / chain reaction (plus absurd physics)
First frame:        Teaspoon already in flight, tower filling the upper two-thirds of a vertical frame,
                    castle health bar at 1 heart visible at top.
Hook text:          A: "Last heart. One teaspoon left."
                    B: "Can a teaspoon beat a siege tower?"
                    C: "This happened once in 4,000 runs."
Spoken hook:        none (faceless)
Payoff time:        2.8 s (tower starts falling), 5.5 s (chain reaches the trebuchet)
Length:             9 s loop for TikTok and Reels; 40 s version for Shorts showing the build that led to it
Platform(s) and day: TikTok Tue; Reels as two Trial Reels (hooks A and B) Wed; Shorts Thu with
                    "Related video" = demo announcement trailer
Format:             Raw moment (short cut); mechanic explainer (long cut)
CTA:                End card 3 s: capsule art + "Kettle Kingdom: wishlist on Steam, demo on the 24th".
                    Pinned comment with the exact Steam name.
Search words:       physics roguelite, castle defense, indie game demo
Capture method:     Seed 88213, replayed inputs from playtest #12, frames 4,410-4,980.
                    Re-rendered in capture mode: HUD off except health bar, vertical camera pulled back 20%,
                    fixed 60 fps.
Rubric score:       16/20. Weakest: human reaction (0, no voice), representative (1, rare chain).
Fix before posting: Add a soft "clink" crunch on each collision for sound-on viewers; zoom punch at 2.8 s;
                    hook C makes the rarity explicit, so test it against A.
Provenance note:    Rare seed. Use hook C or say "rare" in the caption; do not imply every run does this.
Results (48 h):     (fill in)
Decision:           (fill in)
```
