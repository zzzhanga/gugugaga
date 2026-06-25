# Action Packs

Codex desktop pets currently use a fixed 9-row atlas contract. The app does not play arbitrary extra rows by name, so bigger actions work best as optional theme packs or preview assets instead of being forced into the default package.

## Default Pack

The default `spritesheet.webp` now uses:

- `idle`: real cookie-eating loop.
- `running-right` / `running-left`: directional drag.
- `waving`: greeting.
- `jumping`: bouncy hop with hood and paperclip charm motion.
- `failed`: blocked reaction that droops into a tiny face-down collapse.
- `waiting`: expectant asking pose with hopeful eyes.
- `running`: focused task processing.
- `review`: careful review with head tilt and paperclip-pointer attitude.

## Planned Optional Packs

### Surf Pack

Goal: a beachy action pack without breaking transparency.

Suggested mapping:

- `idle`: holding a tiny surfboard or balancing calmly.
- `running-right` / `running-left`: gliding on a tiny surfboard.
- `jumping`: surfboard hop.
- `waving`: beach wave gesture.

Notes:

- Keep any surfboard physically under the pet or held by the pet.
- Avoid large waves, water splashes, foam, shadows, or separate scenery.

### Sleep Pack

Goal: a cozy low-motion pack.

Suggested mapping:

- `idle`: curled up, slow breathing, closed eyes.
- `waiting`: sleepy nodding while waiting for input.
- `failed`: curled nap after a blocked task.
- `review`: calm half-awake blink.

Notes:

- Avoid floating `Zzz`, moons, stars, pillows, or detached symbols in the default Codex atlas.
- A pillow can be used only if it is physically under or held by the pet and still fits inside a cell.

### Bunny Chase Pack

Goal: a playful chase preview or optional non-strict variant.

Suggested mapping:

- `running-right` / `running-left`: Gugu Gaga chasing a tiny bunny companion.
- `jumping`: small hop after the bunny.
- `failed`: tired sit after missing the bunny.

Notes:

- A bunny is a second character, so this is riskier for strict Codex pet validation.
- Best release format: optional `extras/bunny-chase/` preview GIFs first, then a separate spritesheet if it remains readable.
- Keep the bunny small, close to the pet, and inside the same cell.

## Release Naming

Use separate release assets so users can choose a personality:

- `gugu-gaga-snack.webp`
- `gugu-gaga-surf.webp`
- `gugu-gaga-sleep.webp`
- `gugu-gaga-bunny-chase.webp`

The root `spritesheet.webp` should stay the stable default.
