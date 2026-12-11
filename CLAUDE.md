# CLAUDE.md

Guidance for Claude Code in this repository.

## Project

The *Computational Geodynamics Primer* is an open textbook on the physics of
the Earth's interior and the numerical methods used to model it. It is written
in MyST markdown and built with mystmd, following the Underworld Technical
Notes (`underworld-technical-notes`, same toolchain and house styles).

The current iteration is a demonstration of the intended book: a few strong
chapters (numerics/finite elements first), placeholders elsewhere.

## Commands

Everything runs through pixi, so tool versions are pinned and nothing global is
needed. Never call a globally installed `myst`, `typst` or `python` instead.

```bash
pixi install          # once
pixi run start        # live preview at http://localhost:3000
pixi run build        # static site in WebBook/_build/html (book, then slides)
pixi run slides       # teaching decks only, into Slides/_build
pixi run figures      # rebuild every figure from Images/Diagrams/src/
```

New tools go into `pixi.toml` (with a version range) and `pixi.lock` is
committed with them.

mystmd (`pixi.toml`) and the book theme (`site.template` in `WebBook/myst.yml`)
are pinned together, as in UWTN: upgrade both at once.

## Layout

```
WebBook/
  myst.yml                  table of contents, maths macros, site options
  static/primer.css         site styling (adapted from UWTN's uwtn.css)
  index.md                  landing page
  Part1-Fundamentals/       Part I    conservation laws
  Part2-SolidMechanics/     Part II   (placeholder)
  Part3-FluidDynamics/      Part III
  Part4-Geodynamics/        Part IV   tectonics + convection
  Part5-NumericalMethods/   Part V    numerics and finite elements
  Part6-Computational/      Part VI   benchmarks
  DraftMaterial/            migrated drafts waiting to be placed
  Images/Diagrams/          figures; sources in Images/Diagrams/src/
  GoverningDocuments/       writing, markup and accessibility guides (not built)
Slides/                     teaching decks (MkSlides / reveal.js), published at book/slides/NAME/
EatYourWords/               legacy source material (read-only; see below)
jupyterlite/                JupyterLite site (separate workflow)
```

## URLs come from file names

MyST publishes `Part5-NumericalMethods/fem-introduction.md` at
`/fem-introduction`: the directory is ignored. Consequences:

- File names must be unique across the book.
- Part V pages (`numerical-methods`, `time-integration`, `survey-of-methods`,
  `fem-introduction`, `fem-practice`, `solvers`) are cited from outside the
  book. Do not rename them.
- A new page is invisible until it is added to `toc` in `WebBook/myst.yml`.
- Chapters (children of a Part in `toc`) are numbered in TOC order, and their
  figures, equations and tables read N.k. `scripts/number_chapters.py` writes
  the `numbering:` line in each chapter's frontmatter; `pixi run build`,
  `start` and `build-exam` run it first, so never edit that line by hand.

## Writing MyST

- Figures: `:::{figure} ../Images/Diagrams/name.svg` with `:label: fig-name`,
  `:alt:` text, and the caption as the body.
- Equations to be referenced: a `` ```{math} `` block with `:label: eq-name`.
  Unlabelled display maths uses `$$ … $$`.
- Cross-references: `[](#fig-name)`, `[](#eq-name)`, `[](#tbl-name)`; section
  targets are `(sec-name)=` on the line above the heading. Equation references
  render with their own parentheses, so write `[](#eq-name)`, never
  `([](#eq-name))`.
- Citations: `@key` or `[@key]`, keys in `WebBook/references.bib` or
  `geodynamics-references.bib`.
- Admonitions: `:::{note} Title`; add `:class: dropdown` to collapse (used for
  worked solutions).
- Maths is rendered by KaTeX. Macros (`\uv`, `\DIV`, `\GRAD`, `\curly`, …) are
  defined once in `WebBook/myst.yml`; do not define them per page. KaTeX has no
  `eqnarray` or `\intertext`: use `aligned`/`array` and `\text{…}`.
- No coloured maths: it is unreadable in dark mode. Label a term with
  `\underbrace{…}_{\text{label}}`; highlight a key equation by putting its
  `{math}` block in a titled callout (`:::{important} Conservation of mass`).

## Slides

Teaching decks that go with the chapters, built with MkSlides (reveal.js), as
in EMSC3002. mystmd has no slide output.

- Every `Slides/NAME.md` is a deck, published at `book/slides/NAME/`; link to
  it from its chapter. Settings and separators (`<--o-->` next slide,
  `Note:` speaker notes) are in `Slides/mkslides.yml`.
- Figures are the book's, referenced as `figures/NAME.svg`;
  `scripts/build_slides.py` copies them in, so never copy figures into Slides/.
- Write maths as ordinary LaTeX: the build escapes it so that reveal's markdown
  pass leaves it intact. No MyST directives, roles or macros in decks.
- The speaker notes carry the explanation, so the deck works as a teaching aid
  on its own.

## Figures

Figures follow the Underworld line-diagram house style
([uw-line-diagrams.md](https://github.com/underworldcode/underworld3/blob/development/docs/developer/guides/uw-line-diagrams.md),
in underworld3), including its light/blueprint pair for dark mode. Tokens are in
`WebBook/Images/Diagrams/src/primerfig.typ`; use them rather than restyling.

- Line weight and dash carry the meaning, so every figure must read in
  grayscale; colour is secondary and each colour has a physical role.
- Draw the condition, no caption text inside the figure, direct labels rather
  than legends, design at final width (90 mm single, 183 mm double column).
- Schematics: Typst + CeTZ in `src/<name>/<name>.typ` →
  `pixi run figures` writes `<name>.svg` and a 300 dpi PNG.
- Sources are committed beside their outputs.

## Writing

Louis rewrites all prose; drafts should get the structure and the technical
content right so he can edit locally without restructuring. Structure and
placement follow `WebBook/GoverningDocuments/ChapterStructureGuide.md` (stand-alone
chapters, one home per derivation, observation first). Follow
`WebBook/GoverningDocuments/WritingStyleGuide.md` and the voice rules in UWTN's
`CONTRIBUTING.md` ("How the notes read"): start from the question, "we" for
shared reasoning, describe objects literally, no rhetorical contrasts or
announcing phrases, stop when the question is answered. The UWTN phrase
checker runs on any file, given a path relative to the current directory:

```bash
pixi run python -I ~/+Underworld/underworld-technical-notes/scripts/check_style.py WebBook/Part5-NumericalMethods/fem-introduction.md
```

## Source material and copyright

Use only material already in this repository unless Louis grants an exception
for a specific source. Documents elsewhere are often co-authored.

- `EatYourWords/Geophysics/` — Louis's single-author Jupyter Book; the origin of
  most drafts. Migration status in `EatYourWords/MIGRATION_STATUS.md`.
- `EatYourWords/latex_originals/ICFM/` — multi-author Monash fluid mechanics
  notes, substantially rewritten by Louis. Usable, but text must be redrafted
  and every figure redrawn. Overlap analysis in `ICFM-Review.md`.
- EMSC-3002 (github.com/ANU-RSES-Education/EMSC-3002, local clone
  `~/+Github/EMSC3002`) and PHYS-3070 course notes are public and usable;
  embedded third-party figures (Fossen, Billen, journal figures) are not, so
  redraw. `.svg` files in EMSC3002 are © Romain Beucher, CC BY 4.0, usable
  with credit.
- `EatYourWords/IanJackson/` — Ian Jackson's EMSC4019/8019 rock-physics
  slides (git-ignored: large, with third-party figures). Usable for chapters
  that Ian authors (`authors: [ij]`); redraw every figure.

Chapters carry their own authors in the frontmatter (`authors: [...]`, ids
in `myst.yml`). The Moresi/Cooper names on the front page are the editors; a
chapter drafted from a contributor's notes is authored by that contributor.

## Git and deployment

- Work on branches and open pull requests; ask before pushing to `main`.
- `.github/workflows/publish.yml` builds with pixi and deploys
  `WebBook/_build/html` to `gh-pages/book`, i.e.
  https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/
  (`keep_files` leaves the JupyterLite site on the same branch in place).
- The repository no longer syncs from the EMSC-QuartoBook-Course template.

## Planning

Planning notes for this project live in Louis's Box planning folder
(`Planning/textbook.md`). At the end of a working session, summarise what was
done, what is blocked, and suggested next steps.
