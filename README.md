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

This is an early playable foundation, not a finished game. Android export presets, audio, objectives, save system, and final art assets are still to be added.

## Engine

Godot 4.7.2 Stable — official release archive: https://godotengine.org/download/archive/


## Device target and quality

- Baseline target: Samsung Galaxy A05-class entry-level Android hardware.
- Compatibility renderer, 30 FPS cap, and no real-time scene/flashlight shadows in the low preset.
- The A05 target is a design goal; performance must still be measured on a physical device.

## Manual APK updates

There is no update checker or update prompt inside the game. Each new version is downloaded as an APK file and installed manually from the phone's Files app. To install over an existing copy without uninstalling, every build must keep the same Android package ID and use the same persistent signing key, while increasing the Android version code. The current CI workflow still exports a debug APK; a stable signing key must be configured before claiming that APKs can update in place.

## Horror creature asset candidate

The project is targeting a mature, unsettling creature design rather than cartoon characters. A suitable lightweight candidate is Forest Stalker, Jointed (12,016 triangles, three simple rigid-node animations, CC0). Its asset page and license are documented here:
https://3dassets.dev/assets/fps-survival-forest-outpost-creature-stalker-ec567238

The model file has not yet been imported into the repository. It must be bundled locally and tested in Godot before it is described as part of the game.