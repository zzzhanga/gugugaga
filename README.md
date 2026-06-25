# Gugu Gaga

Gugu Gaga is a Codex desktop pet: a cheerful chibi penguin companion with a blue hair clip, a penguin hood, and a tiny paperclip charm.

![contact sheet](assets/contact-sheet.png)

## Preview

Cookie idle:

![idle preview](previews/idle.gif)

Personality-enhanced waiting:

![waiting preview](previews/waiting.gif)

Tiny collapse on failure:

![failed preview](previews/failed.gif)

Cookie idle strip:

![cookie idle strip](assets/cookie-idle-strip-preview.png)

## Install

Copy `pet.json` and `spritesheet.webp` into your Codex pet directory:

Windows PowerShell:

```powershell
.\scripts\install.ps1
```

macOS / Linux:

```bash
./scripts/install.sh
```

Manual layout:

```text
~/.codex/pets/gugu-gaga/
  pet.json
  spritesheet.webp
```

Restart or refresh Codex after installing.

## Current States

Gugu Gaga uses the standard Codex pet atlas contract:

- `idle`: real cookie-eating loop with a held cookie, bite pose, visible bite mark, chewing, and a bitten cookie held at the end.
- `running-right`: rightward drag movement.
- `running-left`: leftward drag movement.
- `waving`: greeting.
- `jumping`: bouncy hop with hood and paperclip charm motion.
- `failed`: blocked reaction that droops into a tiny face-down collapse.
- `waiting`: expectant asking pose with hopeful eyes and charm swing.
- `running`: focused task processing loop with determined expression.
- `review`: careful review loop with head tilt and paperclip-pointer attitude.

Specs:

- Atlas: `1536x1872`
- Cell: `192x208`
- Format: lossless WebP with RGBA transparency
- Validation: no atlas errors, no warnings, transparent RGB residue `0`

## Files

```text
.
|-- pet.json
|-- spritesheet.webp
|-- assets/
|   |-- contact-sheet.png
|   |-- cookie-idle-strip-preview.png
|   |-- identity-reference.png
|   |-- idle-refresh-strip-preview.png
|   |-- review.json
|   `-- validation.json
|-- previews/
|   `-- *.gif
|-- scripts/
|   |-- install.ps1
|   `-- install.sh
`-- docs/
    |-- ACTION_PACKS.md
    `-- PLAYBOOK.md
```

## Extra Actions

Surfing, sleeping, and bunny-chase ideas are documented as optional action packs in [docs/ACTION_PACKS.md](docs/ACTION_PACKS.md). They are not forced into the default `spritesheet.webp` because Codex currently plays a fixed 9-row state contract rather than arbitrary custom action rows.

## Asset Notes

This repository contains the final generated pet package, previews, and install scripts. It does not include the original visual reference images.

`pet.json` stores the Chinese display name as Unicode escapes so it survives different terminal encodings and operating systems.

## License

Released under the MIT License. See [LICENSE](LICENSE).
