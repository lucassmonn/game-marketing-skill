# Capsule art brief

Fill this in before contacting an artist, or before making the capsule yourself. Send it with the comp images and
3-5 gameplay screenshots attached. Principles behind each field: `references/store-art-direction.md`.

## Blank brief

```
GAME
Title (exact spelling, capitalisation):
Official subtitle (only if it is part of the name on Steam):
One-line hook (what the player does, in under 15 words):
Genre and top 5 Steam tags:
Platform / release window:
Audience in one sentence (who plays the comps):

WHAT THE CAPSULE MUST SAY AT 120 PX WIDE
Genre read (a stranger should say "it's a ___ game"):
The one focal point (character, creature, object):
Mood in three words or fewer:
What must NOT be shown (spoilers, things not in the game, content above PG-13):

COMPS (3-5 capsules from games in your top tags; attach images)
1. Game - what to take from it (composition / palette / logo treatment):
2.
3.
Capsules to avoid looking like, and why:

GAME LOOK TO MATCH
Art style of the game (attach screenshots):
Palette notes (hex codes if fixed):
Character model sheets / sprites attached: yes / no

LOGO
Existing logo: yes (attach) / no (design it, two versions: full lockup and compact for the small capsule)
Font or letterform direction:
Must read at 45 px tall on the small capsule.

DELIVERABLES (sizes as of 2026-12; check partner.steamgames.com/doc/store/assets before signing)
[ ] Small capsule 462x174, logo nearly filling the frame, own composition
[ ] Header capsule 920x430
[ ] Main capsule 1232x706
[ ] Vertical capsule 748x896
[ ] Library capsule 600x900
[ ] Library hero 3840x1240, no text, key content inside centred 860x380
[ ] Library logo, transparent PNG, 1280 px wide or 720 px tall
[ ] Layered source file (PSD/KRA): background, focal element, logo on separate layers
[ ] Transparent logo and transparent focal character for press kit and streamer thumbnails
[ ] Optional: 1920x1080 key art for press, trailer end card, social headers

RULES
No text on any capsule except the title and official subtitle.
No generative AI anywhere in the work. Keep sketches and WIP stages; send them with each milestone.
Artwork must match the game's characters and palette.

PROCESS AND MONEY
Budget:
Milestones and payment split: thumbnails (2-3 options) / colour rough / final
Deadline for final files:
Usage rights: Steam and other stores, press kit, ads, social, trailers, merchandise (y/n), creators' thumbnails
Credit: artist name in store page credits / press kit (y/n)
Contact and preferred feedback channel:
```

## Example (fictional game)

```
GAME
Title: Tidewright
Official subtitle: none
One-line hook: Build a floating town on the back of a sea turtle before the storm season hits.
Genre and top 5 Steam tags: City Builder, Survival, Colony Sim, Base Building, Cozy
Platform / release window: PC (Steam), Q4 2027
Audience: players of Timberborn and Frostpunk who want a calmer, smaller-scale builder

WHAT THE CAPSULE MUST SAY AT 120 PX WIDE
Genre read: "it's a town-building game on a giant turtle"
The one focal point: the turtle's shell with the town on top, seen from a three-quarter angle, filling the frame
Mood: warm, windy, hopeful
What must NOT be shown: the late-game storm boss; any building not in the current build

COMPS
1. Timberborn - the readable mini-town at small scale; buildings chunky enough to read as "builder"
2. Frostpunk - one dominant structure with the settlement around it; strong light against a cold background
3. The Wandering Village - creature-as-settlement; avoid copying its pose or palette, which is too close
Avoid looking like: generic survival capsules with a lone character facing the camera; we are a builder.

GAME LOOK TO MATCH
Art style: low-poly, soft lighting, teal sea, orange roofs (screenshots attached)
Palette: sea #1E6E78, roofs #E07A3F, shell #8C6A43
Character sheets attached: turtle model turnarounds, 6 building models

LOGO
Existing logo: no. Design both versions. Chunky rounded serif, slightly weathered, light cream with a dark teal edge.
Must read at 45 px tall.

DELIVERABLES
All boxes ticked except merchandise rights; key art for press included.

RULES
As above. No generative AI; WIP files with each milestone.

PROCESS AND MONEY
Budget: $650 for the full set
Milestones: 30% after thumbnails, 30% after colour rough, 40% on final
Deadline: final files 5 weeks from contract (Coming Soon page submission planned 3 weeks after that)
Usage rights: all listed except merchandise (negotiate later)
Credit: yes, in store page credits and press kit
```

After the thumbnails arrive, run each through `scripts/capsule-preview.sh` with the comp capsules and ask 5 strangers
"What do you do in this game?" before picking one.
