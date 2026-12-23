# Phase 1: Prove the likeness

## Paste this
> Do Phase 1 of the stardust page. Follow `docs/stardust/prompts/phase-1-likeness.md`. Stop and show me stills before building anything else.

## Read first
Spec sections 3, 4.3 and 5, and design sections 1 and 5.

## Goal
Find out whether a face made of phrases still looks like her. Everything else depends on this.

## Steps
1. Draw an original placeholder face (head, shoulders, hair, eyes, glasses, mouth) in code under `scripts/stardust/placeholder/`, and put its processed assets in `public/stardust/placeholder/`. It must be detected by the face model. Use no photo from `public/`.
2. Write `scripts/stardust/portrait.py <photo> [--out public/stardust/portrait]`:
   1. Fix EXIF rotation, then crop 4:5 around the face landmarks, with room above the hair.
   2. Gently lift shadows, so black hair separates from the night sky.
   3. Subject mask from `selfie_multiclass.tflite` (0 background, 1 hair, 2 body skin, 3 face skin, 4 clothes, 5 other). Feather the edge. Keep glasses, which may be class 5.
   4. Importance and region maps from the 478 face landmarks: eyes and mouth highest, then nose and brows, face, hair, clothes.
   5. **Depth from the face landmarks**: interpolate their `z` over the face mesh, then round off hair and shoulders using distance from the mask edge. Blur and normalise. No depth model is needed.
   6. Write `color.webp`, `depth.webp`, `mask.png`, `meta.json`.
3. Make a throwaway test page, shown only in development, that fills the mask with row-packed phrases in six scripts and colours each pixel from the photo.
4. Capture screenshots at laptop sizes while trying: row heights, 2 or 3 layers, SemiBold against Regular, underlay 0 to 25%, shadow lift, halo and rim light.
5. Show me the three best side by side, with particle counts.
6. When the real photo arrives, put it in `private/`, run the script and repeat step 4. Do not commit the photo or its output. I will run the same script on my laptop.

## Watch out for
- Sparse thin lettering looks dim. Fix it with weight, layers and underlay before adding particles.
- Too many particles turn into a solid photo, and the words vanish.
- Glasses glare reads as white blobs. Say so if the photo has it.
- A depth error at the hair edge looks like a tear when tilted. Check at the full 8° both ways.

## Needs from me
The photo: front-facing, well lit, the original file.

## Done when
The drawn face only tunes the method. This phase passes only with the real photo.

I recognise her at a glance on my laptop screen, and can still tell it is made of words. If not after honest tuning, say so and propose another recipe (for example a stronger underlay, or larger phrases over a soft photo).
