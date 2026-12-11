# Structural Review, December 2026

A first pass over the book against the [ChapterStructureGuide](ChapterStructureGuide.md).
Chapter numbers are those of 10 December 2026 (19 chapters in six parts) and
will change as chapters move.

## Summary

The physics is mostly in the right parts; the problems are at the seams. Three
derivations live in two or three places, two promised definitions are missing,
the "applications" are gathered into a chapter of their own instead of sitting
with the physics they use, and the convection chapter runs from theory to
observation, the opposite of how the subject is understood.

## A. Broken promises and gaps (fix first)

| Where | Problem | Fix |
|---|---|---|
| ch 5 → ch 7 | ch 5 sends the reader to ch 7 for the Reynolds number; ch 7 never mentions it | Add Re to ch 7 as the number that separates the inviscid and Stokes regimes |
| whole book | The Péclet number appears nowhere, though advection–diffusion runs through ch 1, 13, 15 | Add Pe to ch 7; use it in ch 13 (boundary layers) and ch 15 (the problem with advection) |
| ch 5, 6, 7, 13, 19 | "Under review" boxes and migration change logs in the published text | Move the notes to `MIGRATION_STATUS.md`; delete the boxes |
| ch 14 | Title "Numerical Modeling in Solid Earth Dynamics" on the page `time-integration` | Retitle to match its content |
| all chapters | End matter in four orders under five headings (Reading material / Reading Material / References / Summary / Exercises) | Adopt the skeleton of the guide, §5 |
| ch 7, 13 | No opening question: ch 7 opens "Before too long…", ch 13 with a definition | Rewrite the first paragraph (guide §1) |

## B. Derivations and definitions in more than one place

| Topic | Places | Proposed home |
|---|---|---|
| Laplacian | ch 1 (§ energy) and ch 5 (after Navier–Stokes) | ch 1; ch 5 keeps one sentence for the vector Laplacian |
| Stream function | ch 6 (§ stream function), ch 7 (twice: § stream function and again near the end) | Once, in whichever chapter comes first after the reordering in D |
| Vorticity | ch 5 (definition), ch 6 (dynamics), ch 7 (again) | ch 5 defines, ch 6 develops; ch 7 refers |
| Stress analysis | ch 1 (traction), ch 2 (deviatoric, principal directions), ch 12 (principal stresses, invariants, Mohr) | Decide: Part II as a stress chapter with Mohr, and ch 12 becomes faulting (Coulomb, Anderson) as an application; or leave in ch 12 and make ch 2 refer forward |
| Boundary layers | ch 6 (momentum) and ch 13 (thermal) | Both stay: they are different physics, but ch 13 should name the analogy and refer to ch 6 |

## C. Applications

`stokes-flow-applications` (ch 8) is the clearest case of applications kept
apart from their physics. Sorted by the placement rule:

| Section | Kind | Goes to |
|---|---|---|
| Rayleigh–Taylor instability and diapirism | In the Earth (Stokes + buoyancy) | the Stokes-flow chapter |
| Folding of a layered viscous medium | In the Earth | the Stokes-flow chapter |
| Gravity currents | In the Earth | the Stokes-flow chapter |
| Post-glacial rebound | Synthesis (Stokes, isostasy, viscoelasticity) | Part IV, or the viscoelastic chapter once written |
| Phase changes in the mantle | Synthesis (convection, thermodynamics) | Part IV, with mantle convection |
| Kernels for surface observables | Synthesis (Stokes, gravity, topography) | Part IV |

The "Applications and Discussion" section at the end of ch 13 (mantle
rheology, temperature-dependent and non-linear viscosity, thermochemical
convection) is also synthesis: the rheology goes to ch 11 (Earth materials),
the rest to a Part IV mantle-convection chapter.

The inviscid chapter's "Applications of Bernoulli's equation" is the right
kind of section in the right place.

## D. Order of Part III

Scaling comes after the inviscid chapter, so the Reynolds number, which is
what makes the inviscid limit and the Stokes limit two ends of one range,
arrives after one of them has been treated. A proposed order:

1. Equations of motion (ch 5, as now)
2. **Scaling and dimensionless numbers**: the first half of ch 7, with Re and
   Pe added and the regimes they separate
3. **Flows at high Reynolds number**: ch 6 (Bernoulli, vorticity, potential
   flow, boundary layers). At 7400 words it could split into potential flow
   and vorticity/boundary layers.
4. **Flows at low Reynolds number (Stokes flow)**: the second half of ch 7
   (stream function, biharmonic equation, poloidal–toroidal) with the
   In-the-Earth sections from ch 8
5. Flow in porous media (ch 9)
6. Viscoelastic flow (ch 10)
7. Earth materials (ch 11)

The page names `nondimensional-equations` and `stokes-flow-applications` can be
kept or retired; only Part V pages are cited from outside.

## E. Rayleigh–Bénard convection, observation first

Now: critical Rayleigh number (linear stability) → boundary-layer theory →
Underworld3 test → internal heating → variable viscosity → applications. A
reader meets the onset of convection as an eigenvalue problem before seeing a
convecting layer.

Proposed:

1. **What a heated layer does.** Bénard's cells; then, as the heating
   increases, conduction, steady rolls, time-dependent flow and plumes. A
   figure from our own Underworld3 runs at ${\rm Ra} = 10^3$ to $10^7$, and a
   plot of heat flow against ${\rm Ra}$.
2. **What controls it.** The Rayleigh and Nusselt numbers (and the infinite
   Prandtl number of the mantle), referring to the scaling chapter.
3. **When does it start?** Linear stability and the critical Rayleigh number
   (the existing derivation).
4. **How much heat does it carry?** Boundary-layer theory, ${\rm Nu} \propto
   {\rm Ra}^{1/3}$ (existing).
5. **Testing with Underworld3** (existing), now closing the loop with item 1.
6. **Internal heating and variable viscosity** (existing, shortened).
7. **In the Earth**, briefly; the long discussion moves (C).

The numerical runs for item 1 are the same models as item 5 at more values of
${\rm Ra}$, so the work is mostly figures.

## F. Notation

| Quantity | Now | Proposed |
|---|---|---|
| Velocity | $\mathbf{v}$ in ch 1, 5; $\mathbf{u}$ in ch 6, 19; both in ch 7 | $\mathbf{v}$ throughout (Underworld3 also uses `v`) |
| Displacement | $\mathbf{u}$ in ch 2 | $\mathbf{u}$ (no conflict once velocity is $\mathbf{v}$) |
| Stress sign | tension positive except ch 12 | keep, with the convention stated in ch 12 (it is) |
| $\nu$ | kinematic viscosity (ch 5, 6) and Poisson's ratio (ch 2) | keep both, defined in each chapter; never in the same chapter |

## G. Smaller items

- Part V chapters have no exercises; Part VI has one chapter. Each physics
  chapter's "Testing with Underworld3" section could point to Part VI, which
  would become the index of computational exercises.
- A single table of representative Earth parameters, cited everywhere, would
  stop chapters quoting different mantle viscosities and expansivities.
- A notation page (Part I or an appendix).

## Suggested sequence

1. A (gaps and clean-up), which needs no decisions.
2. Decide B (stress home) and D (Part III order); then C follows.
3. E (convection), which needs new figures from Underworld3 runs.
4. F and G alongside, chapter by chapter.
