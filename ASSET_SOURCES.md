# Shadow Signal asset sources

These are candidate model sources reviewed for this project. Download and import only the needed optimized models; keep each pack's license file with the project.

## Monster
- Quaternius Animated Monster Pack: https://quaternius.com/packs/animatedmonster.html
- License shown by the creator: CC0. Four animated monsters; FBX/OBJ/Blend formats. Prefer one low-poly monster and only the required animations.

## Player
- Quaternius Universal Base Characters: https://quaternius.com/packs/universalbasecharacters.html
- License shown by the creator: CC0. Six rigged humanoid base characters, glTF support, optimized topology; listed average about 13k triangles.
- Animation companion: https://quaternius.com/packs/universalanimationlibrary.html (120+ retargetable animations, CC0).

## Import rules
- Prefer GLB/glTF, one material where possible, 1K or smaller textures, LODs, and compressed textures.
- Keep the monster under a modest triangle budget and use baked/static lighting.
- Do not import the whole asset pack into the Android build; include only selected models and animations.
