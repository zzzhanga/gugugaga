# Gugu Gaga Playbook

This document tracks practical ways to extend Gugu Gaga while keeping the default package lightweight and stable.

## Implemented

- Standard 9-row Codex pet atlas.
- Real cookie-eating 6-frame idle loop.
- Directional drag and waving states.
- Personality-enhanced `jumping`, `failed`, `waiting`, `running`, and `review` states with stronger expressions, paperclip charm motion, and hood movement.
- QA assets: contact sheet and per-row GIF previews.
- QA JSON assets: atlas validation and frame inspection reports.
- Windows and macOS/Linux install scripts.

## Constraints

Codex desktop pets currently use a fixed state contract:

- `idle`
- `running-right`
- `running-left`
- `waving`
- `jumping`
- `failed`
- `waiting`
- `running`
- `review`

Extra actions such as surfing, sleeping, and chasing a bunny should be shipped as optional theme packs or preview assets unless the Codex app adds support for custom action rows.

## Quality Checklist

- Atlas must be `1536x1872`.
- Each cell must be `192x208`.
- Unused cells must be fully transparent.
- Transparent pixels should not retain RGB residue.
- Contact sheet should preserve the same pet identity in every state.
- The first idle frame should also work as a reduced-motion static pet.
- Props should remain physically held, worn, or attached to the pet.
- Avoid detached particles, text, scenery, shadows, speed lines, and guide marks in the default pack.
- Check generated rows for chroma-key fringe; use soft matte/despill cleanup when green edge pixels remain.

## Future Ideas

- Snack variants: cookie, cracker, tea cup, tiny rice ball.
- Sleep pack: curled-up breathing, sleepy waiting, quiet failed nap.
- Surf pack: tiny surfboard glide and board hop.
- Bunny chase pack: optional non-strict preview first, then a separate spritesheet if it remains readable.
- Seasonal variants: scarf, winter hood, festival accessory.
- Style variants: plush, flatter sticker, cleaner vector-like mascot.

## Release Suggestions

Publish GitHub release assets like:

- `gugu-gaga.zip`
- `pet.json`
- `spritesheet.webp`
- `contact-sheet.png`
- `CHANGELOG.md`

Optional future variants can use names like:

- `gugu-gaga-snack.webp`
- `gugu-gaga-sleep.webp`
- `gugu-gaga-surf.webp`
- `gugu-gaga-bunny-chase.webp`

The root `spritesheet.webp` should stay the stable default.
