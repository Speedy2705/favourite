# Phase 3: The living portrait

## Paste this
> Do Phase 3 of the stardust page. Follow `docs/stardust/prompts/phase-3-portrait.md`.

## Read first
The whole spec and design, and plan sections 2.1 and 2.3 (scenes 4 and 5).

## Goal
A portrait that would already be a good present on its own.

## Steps
1. Route, lazy import, hero button, back button, switches (spec 1).
2. `engine/`: renderer and its disposal, atlas, row-packed portrait shape, shader with morph, depth, per-pixel colour and pointer trail.
3. Fly-in from a starfield, eyes last.
4. Tilt, scatter and return, gentle breathing.
5. Resting pointer or click lifts a phrase, with the phrase card from design section 6.
6. Face-region notes. Hide any region whose note is empty.
7. "They always come back. So will I." after the third big scatter, once.
8. Particle tiers and the automatic step-down.
9. The still version: poster, fades, clickable regions and a list of languages. Use it for reduced motion, no WebGL and lost context. It must not load Three.js.

## Check
- Screenshots: 1440×900, 1920×1080, a narrow window, reduced motion, WebGL blocked.
- Frame time at 4× CPU throttle. Note that a container has no real GPU, so this is not proof.
- The build output shows Three.js (about 132 KB gzipped) only in the lazy chunk, and the main bundle is about its old size.
- Enter and leave ten times. Memory should not keep growing.

## Needs from me
Face notes. A try on my laptop.

## Done when
All checks pass and I approve it on a real screen.
