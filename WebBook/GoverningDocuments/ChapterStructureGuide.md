# Chapter Structure Guide

How a chapter is built and where material goes. This guide sits between the
[WritingStyleGuide](WritingStyleGuide.md) (voice, sentences, pedagogy) and the
[MarkupStyleGuide](MarkupStyleGuide.md) (MyST syntax). Draft, December 2026:
the principles are agreed; the specific rules are proposals to be tested on the
chapters (see [StructuralReview-2026-12](StructuralReview-2026-12.md)).

The book is one document, not a collection of articles, but readers arrive at
any page from a search, a lecture or a link. Every chapter therefore has to do
two things at once: read on its own, and not repeat the rest of the book.

---

## 1. Each chapter reads on its own

A reader who opens a chapter cold, and follows none of its links, should be
able to follow the argument. The links supply the *why*; they are never needed
for the *what*.

- **Open with a question about the world**, in the first paragraph: what does
  the fluid, the rock, the plate, the code do, and what do we want to know
  about it? Not "In this chapter we…".
- **Restate, don't re-derive.** Display the equations the chapter starts from,
  with a reference to where they are derived. The Navier–Stokes chapter opens by
  restating the momentum and continuity equations; that is the pattern.
- **Define every symbol on first use in the chapter**, in a clause, even if an
  earlier chapter defined it: "the thermal diffusivity $\kappa$", "the
  Rayleigh number ${\rm Ra}$ ([](#sec-…))".
- **Name the assumptions** the chapter inherits (incompressible, Boussinesq,
  infinitesimal strain) where they first matter, with a reference.
- **The chapter carries its own end matter**: summary, exercises, reading.

## 2. Each derivation has one home

A derivation appears once, in full, in the earliest chapter that needs it in
full. Everywhere else the result is stated, referenced, and extended only by
what is new in that context.

- Keep a **registry of homes** (below) and check it before deriving anything.
- When a later chapter needs the result in a new setting, write one sentence
  of reminder and the new step: "The stream function ([](#sec-…)) turns the
  continuity equation into an identity, so the momentum equation becomes…".
- A second derivation is allowed only if it takes a different route that
  teaches something; put it in a dropdown and say what the route adds.
- Definitions follow the same rule: one place defines the Laplacian, the
  stress tensor, each dimensionless number.

### Registry of homes (current and proposed)

| Topic | Home | Notes |
|---|---|---|
| Conservation laws, vector and index notation, Laplacian | ch 1 Conservation laws | ch 5 repeats the Laplacian: remove |
| Traction and the stress tensor (definition) | ch 1 | |
| Stress analysis: principal stresses, invariants, Mohr circle | **decide**: Part II (with elasticity) or ch 12 | now split between ch 2 and ch 12 |
| Strain, Hooke's law, elastic waves | ch 2 Elasticity | |
| Pressure, hydrostatics, Euler, Navier–Stokes, strain rate | ch 5 Equations of motion | |
| Vorticity | ch 5 (definition), ch 6 (dynamics) | ch 7 re-defines it: remove |
| Stream function | **one** of ch 6 / ch 7 | defined in ch 6 and twice in ch 7 |
| Scaling; all dimensionless numbers (Re, Ra, Pr, Pe, Nu, …) | ch 7 Non-dimensional equations | Re and Pe are missing; ch 5 points there for Re |
| Momentum boundary layers | ch 6 | |
| Thermal boundary layers, half-space cooling | ch 13 Rayleigh–Bénard | cross-reference to ch 6 as the same idea |
| Darcy's law | ch 9 Porous flow | |
| Maxwell time, viscoelasticity | ch 10 Viscoelastic flow | ch 2 states it briefly, with a reference |
| Rheology of rocks, creep laws, strength envelopes | ch 11 Earth materials | |
| Weak forms, Galerkin, element matrices | ch 16–17 | |

## 3. Where things go

**Placement rule: an item goes in the chapter that supplies the last piece of
physics it needs.** If it needs only that chapter's own result, it sits next
to the result; if it needs several chapters, it goes after the last of them.

Examples come in three sizes, and the size decides the form.

| Kind | What it is | Form | Where |
|---|---|---|---|
| **Worked example** | A calculation that exercises one result | `:::{note} Worked example: …` with `:class: dropdown` | Immediately after the result |
| **In the Earth** | A discussion of the world that uses this chapter's physics (and earlier chapters) | A section, `## … in the Earth` or a titled section | After the theory it uses, before the computational section and exercises |
| **Synthesis** | A problem that combines several chapters into one Earth system | A chapter or a major section | Part IV, Geodynamics |

So the material now called "applications" is mostly of the second kind, and
should move into the chapters whose physics it uses: an "applications" chapter
is a sign that the placement rule has not been applied. Genuine syntheses
(post-glacial rebound needs Stokes flow, isostasy and viscoelasticity; the
strength of the lithosphere needs elasticity, faulting and creep) belong in
Part IV.

Exercises extend the worked examples; their solutions live in
`Solutions/solutions.md`, never in the chapter.

## 4. Observation first

Fluid dynamics, and geodynamics with it, advance from what the fluid does to
the mathematics that explains it, because the flows are usually unstable,
unsteady and non-unique: the equations alone do not tell us which of their
solutions we will see. A chapter about a flow therefore follows the sequence

1. **Phenomenon.** What does the fluid do? A laboratory experiment, an
   observation of the Earth, or a numerical experiment that we run ourselves.
   Show it in a figure before any equation.
2. **Regimes and scales.** What changes the behaviour? Name the controlling
   parameters and dimensionless numbers, and the regimes they separate.
3. **Model.** The simplest equations that capture it, and what they leave out.
4. **Analysis.** Solutions, stability, scaling arguments.
5. **Test.** Compare with the experiment or a numerical model (the
   Underworld3 section).
6. **Back to the world.** What it means for the Earth, and where the model
   fails.

Numerical experiments count as observations. The book's computational strand
makes this natural: observe with the model, explain with the mathematics, test
with the model. It also solves the copyright problem of laboratory photographs:
we draw our own figures from our own runs.

Chapters that build a tool (conservation laws, elasticity, the finite element
method) can stay derivation-first, but they still open with the question that
the tool answers.

## 5. The chapter skeleton

```
frontmatter (authors)
(sec-label)=
# Title                         sentence case; a noun phrase, not a claim
opening paragraph               the question (§1)
[phenomenon figure]             for flow chapters (§4)
## sections                     theory, with worked examples beside the results
## … in the Earth               applications of this chapter's physics (§3)
## Testing with Underworld3     the computational strand: a notebook or benchmark
## Summary                      bullet points, one per main result
## Exercises                    solutions-link note; ★ marks worked solutions
## Reading material             @citations with one line each
```

Proposed order of the end matter: Summary, Exercises, Reading material. (The
chapters currently use four different orders and three different headings.)

## 6. Conventions that span chapters

- **Notation.** One symbol for one quantity across the book: velocity
  $\mathbf{v}$, displacement $\mathbf{u}$, dynamic viscosity $\eta$, kinematic
  viscosity $\nu$ (beware: also Poisson's ratio, so give $\nu$ its meaning in
  each chapter), shear modulus $\mu$, stress $\boldsymbol{\sigma}$ positive in
  tension except in the faulting chapter, which says so. A notation page should
  list them.
- **Earth parameters.** Chapters quote different values for the same things
  (mantle viscosity, thermal expansivity, plate velocities). One table of
  representative values, cited by every chapter, keeps them consistent.
- **Length.** About 3000–6000 words. Above that, split at a natural seam.
- **Headings.** Sentence case. Heading names a topic; the text makes the claim.
- **No working notes in published chapters.** "Under review" boxes, change
  logs and migration notes belong in `EatYourWords/MIGRATION_STATUS.md` or the
  planning file. A chapter that is not ready is a placeholder with an outline.
- **Authors.** Each chapter lists its authors in the frontmatter; the names on
  the front page are the editors. A chapter drafted from a contributor's notes
  is authored by that contributor.
- **Chapter numbers** are never written by hand, in the book or the slides:
  refer to chapters by name or by cross-reference.
