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
