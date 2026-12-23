---
name: stardust-verify
description: Use before reporting any stardust phase or fix as done.
---

Run what applies to the work so far, and report anything skipped.

- `npm run lint` and `npm run build`.
- Build output: Three.js only in the lazy chunk, main bundle close to its old size (about 129 KB gzipped before this work), ready within 2 s on a laptop.
- Playwright is installed globally (`require('playwright')` in a `.cjs` script). Do not install it again. Screenshot 1440×900, 1920×1080 and one narrow window.
- Reduced motion, WebGL blocked, microphone refused, network off.
- No console errors. Keyboard reaches every action.
- Main page unchanged apart from the hero button, and its love-note form still works.
- Fonts changed: `check-fonts.py` and `check-render.cjs` pass.

Look at the screenshots yourself before showing them. A passing script does not mean it looks right.
A container has no GPU or microphone: say which things only the laptop can prove.
