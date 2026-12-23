# Phase 2: Words

## Paste this
> Do Phase 2 of the stardust page. Follow `docs/stardust/prompts/phase-2-words.md` and the `stardust-phrases` skill.

## Read first
`docs/stardust/phrases-draft.md`, spec sections 4.2 and 5.1, design section 2.

## Goal
Correct phrases that render correctly on any device.

## Steps
1. Take the 90 drafted phrases. Find two independent sources for each, starting with the Indian languages. Record the sources. Many reference sites are blocked from a cloud session, so expect to rely on web search and on people.
2. Make me a short list, grouped by friend or family member who could check them, ready to send.
3. Put verified rows in `src/stardust/data/phrases.json`. Leave the rest out.
4. Write `scripts/stardust/build-fonts.py`:
   - Sources are the complete `.ttf` files in `scripts/stardust/node_modules/@expo-google-fonts/`. **Do not use split web-font packages**: accents then fail to position (seen with Yoruba and Dhivehi).
   - Subset each font to the characters of its phrases and language names **plus their Unicode NFD parts**. Without the parts, Kannada and Tulu vowel signs overlap even though no glyph is missing.
   - Keep all layout features. Write `woff2` into `public/stardust/fonts/` with the OFL licence.
   - Subset Playpen Sans Deva (500 only) to the **whole Latin and Devanagari ranges** and punctuation, so later edits never show boxes.
   - Give every phrase a `lang` code.
5. Write `scripts/stardust/check-fonts.py` (every character has a glyph) and `check-render.cjs` (draw each phrase with the full font and the subset in Chromium, compare the pixels, fail above 20 differing pixels). Run both at the weight the atlas uses.
6. Render a contact sheet and show it to me.

## Known from a trial run
90 phrases, 29 fonts, about 163 KB of subsets at Regular weight, and no pixel differences. SemiBold exists for all of them but has not been tested. Playpen Sans Deva 500 is about 215 KB, so keep to one weight to stay under the 1 MB page budget.

## Watch out for
- A contact sheet cannot prove spelling, and a glyph check cannot prove shaping. Run all the checks.
- If a font lacks SemiBold, use Regular for that script.

## Needs from me
Passing the list to friends and family.

## Done when
Every shipped phrase is verified, both checks pass, and I have seen the sheet.
