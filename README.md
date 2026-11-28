# Shadow Signal — Android

A first-person 3D horror exploration game for Android, built with Godot 4.7.2 Stable.

## Current prototype

- Godot 4.7.2 project structure.
- Lightweight 3D test environment.
- First-person player movement.
- Mobile touch movement and swipe-to-look controls.
- Toggleable flashlight.
- Compatibility renderer selected as a conservative baseline for Android devices.

## Performance approach

- GDScript (no .NET runtime requirement).
- Compatibility renderer for broad mobile GPU support.
- Realtime flashlight shadows disabled in the starter scene.
- Simple collision and low-cost geometry in the prototype.

## Open the project

1. Install Godot 4.7.2 Standard.
2. Import this repository folder using the Godot Project Manager.
3. Open the project.godot file and run the main scene.

## Controls

- Desktop: WASD to move, mouse to look, Esc to release the mouse.
- Android: drag on the left side to move, drag on the right side to look, tap LIGHT to toggle the flashlight.

## Status

This is an early playable foundation. It now includes an imported CC0 forest creature model with animation clips and a lightweight first-person arms model. Objectives, save system, and final environment art are still in development.

## Engine

Godot 4.7.2 Stable — official release archive: https://godotengine.org/download/archive/


## Device target and quality

- Baseline target: Samsung Galaxy A05-class entry-level Android hardware.
- Compatibility renderer, 30 FPS cap, and no real-time scene/flashlight shadows in the low preset.
- The A05 target is a design goal; performance must still be measured on a physical device.

## Manual APK updates

There is no update checker or update prompt inside the game. Each new version is downloaded as an APK file and installed manually from the phone's Files app. To install over an existing copy without uninstalling, every build must keep the same Android package ID and use the same persistent signing key, while increasing the Android version code. The current CI workflow still exports a debug APK; a stable signing key must be configured before claiming that APKs can update in place.

## Imported character models

- **Monster:** Forest Monster by Alopex via OpenGameArt. CC0. Imported as `assets/monsters/forest_monster.glb`; includes Idle, Walk, Attack, and Dying clips. Source: https://opengameart.org/content/forest-monster
- **Player view model:** WRAD ARMS by wriks. CC0. Imported as `assets/player/fps_arms.glb`; optimized first-person arms (about 1,200 triangles, 512×512 texture). Source: https://github.com/wwwriks/wrad-arms

Both model files are bundled locally, so the Android game does not need to download them at runtime.

## Manual APK updates

No update prompt is shown inside the game. Download each new APK and open it from the phone's Files app. Android can install it over the existing app only when the package ID and signing certificate stay identical and the version code increases. This project now increments the Android version to 1.0.1 (version code 2). The CI debug signing key is not persistent between hosted runners yet, so in-place APK updates are not guaranteed until a persistent private release key is configured in GitHub Actions secrets.