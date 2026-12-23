# Stardust design: fonts, formatting and layout

How the page looks and reads. The [spec](spec.md) covers how it works.

## 1. One memorable thing

**The writing itself is the decoration.** Her face, the gift box, the cake and the sky are all made of "I love you" in many scripts. So everything else stays quiet: no cards around things, no borders, no ornaments, no icons where words will do.

## 2. Fonts

| Voice | Font | Used for |
|---|---|---|
| The sky | **Playpen Sans Deva**, Medium 500 only (chosen by me) | Narration, titles, buttons, phrase cards, countdown |
| Me | **My captured handwriting** | Gift tag, "I made a wish too", face notes, birthday message |
| Her face | **Noto** families, SemiBold | The phrases, each in its own script |

Playpen is rounded and hand-drawn, stays readable in both Latin and Devanagari, and rendered the same after subsetting in a trial. A Latin plus Devanagari subset is about 215 KB, so only one weight is used and size alone makes the hierarchy. If a handwritten line is missing, it shows in Playpen.

**Keeping my handwriting distinct.** Playpen also looks hand-drawn, so my own lines are always star gold, a size larger, left-aligned where there is more than one row, and drawn on stroke by stroke.

Also compared: Baloo 2, Gotu, Tiro Devanagari Hindi, Tillana, Amita, Laila, Modak with Poppins, and Poppins alone. Fredoka, the main site's font, has no Devanagari.

### Rules for fonts

- Playpen keeps the **whole Latin and Devanagari ranges**, so a line I add later never shows a box.
- Phrase fonts are subset to the phrases used.
- Set `lang` on every phrase (`hi`, `ur`, `zh-Hans`, `ja`), so shared characters get the right shape.
- Load with `document.fonts.load()` before the first scene, with a soft star shimmer while waiting.

## 3. Type scale

Sizes are for a 390 px phone. On a laptop, multiply by about 1.25 with `clamp()`.

| Role | Size | Line height | Weight |
|---|---|---|---|
| Countdown digits, birthday title | 48 px | 1.3 | 500 |
| Phrase in a card, first phrase alone | 36 px | 1.6 | 600 |
| Narration | 24 px | 1.5 | 500 |
| Handwritten lines | 28 px | 1.4 | handwriting |
| Romanisation, buttons | 16 px | 1.4 | 500 |
| Language and place, counters | 14 px | 1.4 | 500 |

- Urdu needs a line height of at least 2.2, and Indian scripts at least 1.6.
- Nothing readable is smaller than 14 px. The phrases in her face are texture until touched.

## 4. Formatting rules

- One line of thought on screen at a time, at most two rows of about 28 characters. Use `text-wrap: balance`, so a single word is never left alone on the second row.
- Sentence case. No all capitals.
- No small label above a heading, no "A · B · C" strings, no arrows on buttons.
- Never colour or bold one word to stress it. The pause does that.
- **Never add letter spacing to Indian or Arabic scripts.** It breaks joined letters and the Devanagari headline. A little is fine on small Latin text.
- Right-to-left phrases get `dir="rtl"`.
- Dates read "23 April 2005". Numbers use digits: "253 days of us".
- The countdown uses equal-width digits, so it does not jiggle.
- Use "…" and curly apostrophes.
- Hinglish is spelled the way I type it. Emoji appear only where I write them.
- Her name is always "Manduuu".

## 5. Colour

This replaces the earlier near-black. A clearly indigo night keeps her black hair visible, and marigold and rani pink belong to us more than the usual midnight and gold.

| Name | Value | Used for | Contrast on indigo |
|---|---|---|---|
| Indigo sky | `#1b1a4e` | Main background, bottom of the sky | |
| Deep sky | `#100f33` | Top of the gradient | |
| Moonlight | `#f6f1ff` | Text | 14.5 : 1 |
| Star gold | `#e5c77e` | Her star, constellation lines | 9.8 : 1 |
| Marigold | `#ffab3d` | Candles, warm glows | 8.5 : 1 |
| Rani | `#e0527f` | Ribbon and heart, **never small text** | 4.4 : 1 |
| Rani light | `#ff8fb1` | Pink text, if any | 7.5 : 1 |

Dawn, at the end only: `#2e2a6b` → `#e0527f` → `#ffd3a1`. Text over the bright part turns deep sky.

## 6. Layout

The picture takes the top two thirds while a line is showing. Words sit in the lower third, always in the same seat, centred, over a soft dark fade when particles are behind them. Corners hold the only controls: Back top left, Sound top right, Skip bottom right. Her own actions are done on objects (the star, the ribbon, the candles), not on buttons.

```
 cities               play                     sky
+----------------+   +----------------+       +----------------+
| Back     Sound |   | Back     Sound |       | ·  · ✦ ·    ·  |
|          ✦ hers|   |                |       |   ·  face  ·   |
|       __/      |   |   her face,    |       | ✦ ·  as    · ✦ |
|    ✈_/         |   |   made of      |       |   · stars  ·   |
|  ✦ mine        |   |   words        |       |      .  .   .  |
|                |   |                |       | Happy birthday,|
| On 23 April    |   | Touch it. Hold |       |    Manduuu.    |
| 2005, …   Skip |   | still to read. |       | 253 days of us.|
+----------------+   +----------------+       +----------------+
```

**Phrase card**, floating beside the lifted phrase and never covering her eyes:

```
   मैं तुमसे प्यार करता हूँ          36 px, its own script
   main tumse pyaar karta hoon     16 px
   Hindi, India                    14 px
```

**Face note:** a thin gold thread runs from the eye, smile, glasses or hair to my handwritten line in the lower third, so the note visibly belongs to that spot.

**Birthday message:** the one left-aligned block, like a letter, at most 32 characters a row on a phone, with my name at the bottom right.

**Postmark:** a round stamp with "Prayagraj" above, "Gorakhpur" below and the date across the middle.

## 7. How words move

- Narration fades in over 600 ms, stays at least 2 s plus 60 ms per character, and fades out over 400 ms. She can tap to move on sooner.
- Handwriting is drawn at the speed I wrote it.
- Whole lines and whole phrases move. Letters never fly separately.
- With reduced motion, lines simply fade.

## 8. Inspiration

| Seen | Take | Leave |
|---|---|---|
| [Written in the Stars](https://www.awwwards.com/sites/written-in-the-stars): a love story in chapters, tracing how two people met | The path between two places, a sky with meaning | Its midnight blue and gold leaf, which is the usual answer |
| [Sternenhimmel der Menschheit](https://www.informationisbeautifulawards.com/showcase/5688-sternenhimmel-der-menschheit): what different cultures see in the sky | Many cultures under one sky, like the many languages | The reference-book layout |
| Devanagari [pairing notes](https://madegooddesigns.com/?p=192324) | Scripts designed together | Decorative display faces |
| [Legibility over dark backgrounds](https://creativemarket.com/blog/typography-tricks-readability) | Off-white text, a soft shadow or fade behind it | Pure white on pure black |

These are from search summaries, not a visit to each site.
