# asuka4scape

Unified research app: **KAMUI sandbox escape → MobileGestalt → IOSurface F1 → AGX/Metal GPU OOB → AGX reconnect probe**.

## Chain

| Stage | Source | What it does |
|-------|--------|----------------|
| 0 Probe | — | iOS / machine |
| 1 KAMUI | kamui-escape | Container sandbox escape classes |
| 2 Gestalt | kamui-escape | Load MobileGestalt cache |
| 3 F1 wrap | F1OOB-PoC | IOSurface compressed-plane 32-bit wrap |
| 4 AGX/Metal | F1OOB-PoC | Same-context GPU write + AGX user client |
| 5 Reconnect | natsuk1 FastPoC | Short AGX open/close probe (stops before hang) |
| 6 Final | — | Score summary |

Not a kernel R/W jailbreak. Stages report real success/failure in the overlay log.

## UI

- **Exploit** button runs the full chain
- Overlay checklist + live log
- Settings / Gestalt / Credits from asuka4scape design

## Build

```sh
make ipa
# → asuka4scape-unsigned.ipa
```

Sign with your cert/profile before install.
