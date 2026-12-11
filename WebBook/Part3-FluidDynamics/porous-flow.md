---
authors: [lm]
numbering: {enumerator: "9.%s", title: {enabled: true, enumerator: "9"}}
---

(sec-porous-flow)=
# Flow in Porous Media

Water moves through soil and aquifers, hot water circulates through the oceanic crust, fluids under pressure weaken
faults, and melt seeps out of the partially molten mantle. In each case the fluid moves through the connected pore
space of a solid matrix. How do we describe a flow whose paths wind between grains we cannot hope to map one by one?

## From pores to a continuum

The flow in a single pore is a viscous flow at very small Reynolds number, governed by the Stokes equations, with
no-slip conditions on the grain surfaces. We cannot solve it for every pore, and we do not need to. What we want is
the flow averaged over a volume $\delta V$ that contains many grains but is small compared with the region the flow
crosses ([](#fig-porous-medium)). Averaged in this way, the porous rock becomes a continuum with two properties: the
**porosity** $\phi$, the fraction of the volume occupied by pores, and the **permeability** $k$, which measures how
easily fluid passes through it.

::::{figure}
:label: fig-porous-medium
```{image} ../Images/Diagrams/porous-medium.svg
:alt: Left, labelled pore scale, a square packed with circular grains with fluid between them and a dashed averaging square delta V that encloses several grains. An arrow labelled average leads to the right, labelled continuum, a uniform square with properties phi and k and three parallel arrows q.
:class: dark:hidden
```
```{image} ../Images/Diagrams/porous-medium-dark.svg
:alt: Left, labelled pore scale, a square packed with circular grains with fluid between them and a dashed averaging square delta V that encloses several grains. An arrow labelled average leads to the right, labelled continuum, a uniform square with properties phi and k and three parallel arrows q.
:class: hidden dark:block
```
A porous medium at two scales. Averaged over a volume $\delta V$ that contains many grains, the pore space becomes a
continuum with porosity $\phi$ and permeability $k$, through which the fluid passes with a flux $\mathbf{q}$.
::::

The averaged flow is described by the **Darcy flux** $\mathbf{q}$, the volume of fluid crossing unit area of the whole
medium (grains and pores together) per unit time. It has the units of a velocity and is often called the Darcy
velocity, but the fluid itself moves faster: only a fraction $\phi$ of any cross-section is open, so the average
velocity of the fluid in the pores is $\mathbf{v} = \mathbf{q} / \phi$.

(sec-darcy-law)=
## Darcy's law

In 1856 Henry Darcy measured the flow of water through columns of sand for the public fountains of Dijon
[@darcy1856]. He found that the discharge was proportional to the cross-sectional area of the column and to the
difference in water level between its ends, and inversely proportional to its length. In the form we use now, the
flux is driven by the part of the pressure gradient that is not balanced by the weight of the fluid,

```{math}
:label: eq-darcy
\mathbf{q} = -\frac{k}{\eta_f} \left( \GRAD p - \rho_f \mathbf{g} \right)
```

where $\eta_f$ and $\rho_f$ are the viscosity and density of the fluid. The permeability $k$ has the units of area,
m$^2$, and belongs to the matrix alone; the fluid enters only through $\eta_f$. In a fluid at rest,
$\GRAD p = \rho_f \mathbf{g}$ [](#eq-hydrostatic) and there is no flux.

[](#eq-darcy) is the Stokes equation averaged over the pores ([](#sec-pore-scale-darcy)). Inertia is negligible, so the pressure gradient that
drives the fluid is balanced by viscous resistance, which is proportional to the velocity and to the viscosity. The
geometry of the pores fixes the constant of proportionality, $k$. For a bundle of parallel tubes of radius $a$, the
Poiseuille solution [](#eq-pipe-flow-solution) gives $k = \phi a^2 / 8$ (Exercise 2): permeability scales as the
square of the pore size. Real pore space is tortuous and its throats are narrower than its pores, and the
**Kozeny–Carman** relation for a pack of grains of diameter $d$,

$$
k = \frac{d^2 \phi^3}{180 (1 - \phi)^2}
$$

is a widely used estimate. Darcy's law holds while the Reynolds number based on the grain size,
$\rho_f q d / \eta_f$, is less than about one; in coarse gravels and open fractures at high flow rates, inertia adds
a resistance that grows with the square of the flux.

Hydrologists usually write Darcy's law in terms of the **hydraulic head**

$$
h = \frac{p}{\rho_f g} + z
$$

the height to which water would rise in a well tapping the aquifer at height $z$. For a fluid of uniform density, with
$\mathbf{g} = -g \hat{\mathbf{z}}$,

```{math}
:label: eq-darcy-head
\mathbf{q} = -K \GRAD h, \qquad K = \frac{k \rho_f g}{\eta_f}
```

and the **hydraulic conductivity** $K$, in m s$^{-1}$, combines the matrix and the fluid. For water at room temperature,
$k = 10^{-12}$ m$^2$ corresponds to $K \approx 10^{-5}$ m s$^{-1}$. Permeability varies by more than any other common
physical property of rocks ([](#tbl-permeability)).

:::{table} Approximate permeabilities of common earth materials, in orders of magnitude.
:label: tbl-permeability
| Material | $k$ (m$^2$) |
| --- | --- |
| Gravel | $10^{-10}$ to $10^{-8}$ |
| Clean sand | $10^{-13}$ to $10^{-10}$ |
| Silt, loess | $10^{-16}$ to $10^{-13}$ |
| Clay | $10^{-20}$ to $10^{-16}$ |
| Sandstone | $10^{-17}$ to $10^{-12}$ |
| Fractured crystalline rock | $10^{-16}$ to $10^{-11}$ |
| Unfractured granite, shale | $10^{-21}$ to $10^{-17}$ |
:::

(sec-pore-scale-darcy)=
### Darcy's law from the pore scale

Is Darcy's law really the Stokes equation averaged over the pores? We can check by solving the Stokes equations in the
pore space of a pack of grains and averaging the solution ([](#fig-pore-scale-darcy)). The pack fills a channel four
times as long as it is high, with 75 circular grains of different sizes in five staggered rows. The fluid sticks to
every grain, enters on the left with a uniform velocity $U_0$, and leaves on the right; the top and bottom of the
channel are free-slip, so that the channel behaves like a strip cut from a wider pack.

::::{figure}
:label: fig-pore-scale-darcy
```{image} ../Images/Diagrams/pore-scale-darcy.svg
:alt: (a) A long channel packed with circular grains of different sizes, with streamlines entering uniformly on the left, winding between the grains and leaving on the right; one streamline is drawn bold. (b) Pressure against distance along the channel. The pressure averaged across the channel falls along a straight line through the grain pack; the pressure along the bold streamline stays close to that line, with a sharp drop where the streamline passes through a narrow gap between grains.
:class: dark:hidden
```
```{image} ../Images/Diagrams/pore-scale-darcy-dark.svg
:alt: (a) A long channel packed with circular grains of different sizes, with streamlines entering uniformly on the left, winding between the grains and leaving on the right; one streamline is drawn bold. (b) Pressure against distance along the channel. The pressure averaged across the channel falls along a straight line through the grain pack; the pressure along the bold streamline stays close to that line, with a sharp drop where the streamline passes through a narrow gap between grains.
:class: hidden dark:block
```
Stokes flow through a pack of grains, computed with Underworld3. (a) Streamlines. (b) The pressure averaged across
the channel (thick line) is a straight line through the pack; its slope gives the permeability. The pressure along
the bold streamline in (a) (thin line) stays near the mean, lagging in open pore space and dropping quickly through
narrow throats.
::::

The streamlines wind between the grains. Following one of them, the pressure stays close to the mean, but not on it:
it lags behind where the streamline runs through open pore space, and drops quickly where it squeezes through a narrow
throat between grains, where the fluid moves fastest and the velocity gradients are steepest (near $x = 0.9$ for the
bold streamline). The streamlines also crowd together along the top and bottom of the channel, where the grains cannot
pack as closely against the wall. Laboratory columns show the same wall effect, which makes the permeability measured
in a narrow column larger than that of the material itself. Averaged across the channel, the steps blur into a straight line. The mean pressure gradient is
uniform through the pack, as it must be if the flux is the same everywhere, and its slope gives the permeability,
$k = \eta_f q / (-d\bar{p}/dx)$, with $q = U_0$. For this pack, with porosity 0.59 and a mean grain diameter $d$ of
0.14 times the channel height, $k \approx d^2 / 53$.

The Stokes equations are linear, so doubling the inflow doubles every pressure difference in the pores. The
proportionality between flux and pressure gradient in Darcy's law is this linearity, carried through the average,
and it fails for the same reason the Stokes equations fail: when the Reynolds number of the pore flow is no longer
small.

Shrinking every grain about its centre opens the pores ([](#tbl-pore-scale-k)). The permeability rises much faster
than the porosity: from the first pack to the third, $k / d^2$ increases twelvefold while the porosity rises from
0.59 to 0.84. The Kozeny–Carman form accounts for most of this, and the constant that multiplies
$d^2 \phi^3 / (1 - \phi)^2$ changes by a factor of only 1.6. It is not $1/180$: that value was fitted to
three-dimensional packs of sand, and the drift of the constant with porosity shows that Kozeny–Carman is a description
and not a law. Calculations of this kind, on pore geometries measured by X-ray tomography of real rocks, are how such
relations are tested.

:::{table} Permeability of three grain packs computed from Stokes flow in the pores, in units of the channel height $H$. Doubling and tripling the mesh resolution changes these values by less than 3%.
:label: tbl-pore-scale-k
| Grain radii | Porosity $\phi$ | Mean diameter $d / H$ | $k / H^2$ | $k / d^2$ | $k (1 - \phi)^2 / \phi^3 d^2$ |
| --- | --- | --- | --- | --- | --- |
| as drawn | 0.59 | 0.142 | $3.8 \times 10^{-4}$ | 0.019 | 0.016 |
| $\times 0.8$ | 0.73 | 0.113 | $8.7 \times 10^{-4}$ | 0.068 | 0.013 |
| $\times 0.6$ | 0.84 | 0.085 | $1.7 \times 10^{-3}$ | 0.23 | 0.010 |
:::

The model is adapted from an example in the Underworld3 documentation (*Stokes flow through explicit grain pack*).
The notebook runs the three packs in a few minutes:

[![Launch the notebook on Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/underworldcode/uw3-binder-launcher/v3.2.0?urlpath=git-pull%3Frepo%3Dhttps%25253A%25252F%25252Fgithub.com%25252FANU-RSES-Education%25252FComputational-Geodynamics-Primer%26branch%3Dmain%26urlpath%3Dlab%25252Ftree%25252FComputational-Geodynamics-Primer%25252FWebBook%25252Fexamples%25252Fporous-flow%25252Fpore-scale-darcy.ipynb)

## Steady flow in a saturated medium

If the fluid and the matrix are incompressible and every pore is full, the volume of fluid entering any region must
leave it, $\DIV \mathbf{q} = 0$, and with [](#eq-darcy-head)

```{math}
:label: eq-groundwater-steady
\DIV \left( K \GRAD h \right) = 0
```

Where $K$ is uniform this is Laplace's equation, $\nabla^2 h = 0$, the equation of potential flow
[](#eq-laplace) with the head as the potential. Steady groundwater flow in a uniform aquifer has the same
streamlines as an irrotational flow. Darcy's law has no inertia, only the viscous drag of the pore walls balancing
the pressure gradient, so there is no boundary layer and no separation.

Where $K$ varies, the flux is continuous and the head gradient is not. Consider a column of height $L$ with a layer of
conductivity $K_1$ and thickness $L_1$ above a layer of $K_2$ and thickness $L_2$, with the head fixed at $h_1$ at the top
and $h_0$ at the base ([](#fig-darcy-layers)). The same downward flux $q$ passes through both layers, so within each layer the
head is linear and its gradient is $q / K$. Adding the head drops,

$$
h_1 - h_0 = q \left( \frac{L_1}{K_1} + \frac{L_2}{K_2} \right)
$$

Each layer acts as a resistance $L_i / K_i$ in series, and most of the head is lost across the least permeable layer.
The column behaves as a uniform one with the conductivity $L / \sum (L_i / K_i)$, the harmonic mean, which is
controlled by the tightest layer. For flow along the layers, the layers act in parallel and the effective conductivity
is the arithmetic mean, controlled by the most permeable layer (Exercise 3). A layered sedimentary sequence is
therefore far more permeable along its bedding than across it.

::::{figure}
:label: fig-darcy-layers
```{image} ../Images/Diagrams/darcy-layers.svg
:alt: Left, a vertical column with a pale upper layer K 1 over a darker lower layer K 2, head h 1 at the top and h 0 at the base, and equal downward arrows q in both layers. Right, a graph of height y against head h; the head falls linearly from h 1 at the top to the interface, then much more steeply through the lower layer to h 0. Dotted lines carry the top and the interface across to the graph.
:class: dark:hidden
```
```{image} ../Images/Diagrams/darcy-layers-dark.svg
:alt: Left, a vertical column with a pale upper layer K 1 over a darker lower layer K 2, head h 1 at the top and h 0 at the base, and equal downward arrows q in both layers. Right, a graph of height y against head h; the head falls linearly from h 1 at the top to the interface, then much more steeply through the lower layer to h 0. Dotted lines carry the top and the interface across to the graph.
:class: hidden dark:block
```
Steady flow through two layers, with $K_2 = K_1 / 4$. The flux $q$ is the same in both layers; the head is linear in
each, with a gradient inversely proportional to the conductivity, so most of the head is lost across the lower layer.
This is the first of the benchmarks in [](#sec-porous-flow-numerical).
::::

## Storage and transient flow

If the fluid or the matrix is compressible, a rise in pressure packs more fluid into the pores: the matrix expands a
little and the fluid is compressed a little. The volume of water released from unit volume of the medium per unit fall
in head is the **specific storage** $S_s$, with units of m$^{-1}$,

$$
S_s = \rho_f g \left( \beta_m + \phi \beta_f \right)
$$

where $\beta_m$ and $\beta_f$ are the compressibilities of the matrix and the fluid. Conservation of fluid mass then
gives

```{math}
:label: eq-groundwater-transient
S_s \frac{\partial h}{\partial t} = \DIV \left( K \GRAD h \right)
```

which for uniform $K$ is a diffusion equation for the head, with the **hydraulic diffusivity** $D_h = K / S_s$. Changes
of pore pressure spread through rock in the same way that heat spreads by conduction, and over a distance $\ell$ they
take a time of order $\ell^2 / D_h$. Values of $D_h$ between about $0.01$ and $10$ m$^2$ s$^{-1}$ are typical of crustal
rocks, so a change in pressure made at a well reaches a fault a kilometre away within days to years (Exercise 4). Since
pore pressure reduces the effective normal stress on a fault [](#eq-effective-stress), this is the time scale on which
fluid injection can trigger earthquakes away from the well.

(sec-richards)=
## The Richards equation for unsaturated flow

Above the water table, the pores of a soil hold both water and air. The water is held in the pores by surface tension,
at a pressure below atmospheric. We measure it by the **pressure head** $\psi = p / \rho_f g$, relative to atmospheric
pressure, which is negative (a suction) where the medium is unsaturated and zero at the water table. A meniscus of
radius $r$ supports a suction of $2\sigma / r$, where $\sigma$ is the surface tension, so a fine pore holds its water
against a larger suction than a coarse one. As the soil dries, the largest pores empty first, and the volumetric **water
content** $\theta$, the volume of water per unit volume of soil, falls from its saturated value $\theta_s$ (close to the
porosity) towards a residual value $\theta_r$ held in the finest pores and as films on the grains.

The flux of water is still given by Darcy's law, with the total head $h = \psi + z$, but the water now flows only
through the pores that are full, and the conductivity depends on how wet the soil is,

$$
\mathbf{q} = -K(\psi) \GRAD (\psi + z)
$$

Conservation of water, $\partial \theta / \partial t + \DIV \mathbf{q} = 0$, gives the **Richards equation**
[@richards1931],

```{math}
:label: eq-richards
\frac{\partial \theta(\psi)}{\partial t} = \DIV \left[ K(\psi) \left( \GRAD \psi + \hat{\mathbf{z}} \right) \right]
```

The term in $\hat{\mathbf{z}}$ is gravity, which drains water downwards; the term in $\GRAD \psi$ is capillary suction,
which draws water from wet soil into dry. With $C(\psi) = d\theta / d\psi$, the **specific moisture capacity**, the left
side can be written $C(\psi) \, \partial \psi / \partial t$, and [](#eq-richards) becomes a non-linear diffusion
equation for $\psi$. Numerical methods are usually built on the form written in [](#eq-richards), with
$\partial \theta / \partial t$ on the left, because only that form conserves the mass of water exactly once it is
discretised in time. In the saturated part of the domain, $\theta = \theta_s$, $C = 0$ and $K = K_s$, and the equation
reduces to the steady equation [](#eq-groundwater-steady): a single equation describes both the unsaturated zone and the
aquifer beneath it.

### Retention curves

To use the Richards equation we need the **retention curve** $\theta(\psi)$ and the conductivity $K(\psi)$. Both are
measured in the laboratory and fitted with empirical forms. The most widely used is that of @vangenuchten1980, for the
effective saturation $S_e = (\theta - \theta_r) / (\theta_s - \theta_r)$,

```{math}
:label: eq-van-genuchten
S_e = \left[ 1 + (\alpha |\psi|)^n \right]^{-m}, \qquad m = 1 - \frac{1}{n}
```

with the conductivity from the pore-size model of @mualem1976,

$$
K = K_s \, S_e^{1/2} \left[ 1 - \left( 1 - S_e^{1/m} \right)^m \right]^2
$$

The parameter $\alpha$ is roughly the inverse of the suction at which the largest pores begin to drain, and $n$ measures
the spread of pore sizes. [](#fig-retention-curves) shows the curves for typical sand, loam and clay
[@carsel1988]. A sand drains over a narrow range of suction near $0.1$ m, and its conductivity then falls by many
orders of magnitude; a clay holds most of its water at a suction of 100 m but conducts it slowly even when saturated.

::::{figure}
:label: fig-retention-curves
```{image} ../Images/Diagrams/retention-curves.svg
:alt: Two graphs against suction from 0.01 to 100 metres on a logarithmic axis. Left, effective saturation from 0 to 1: the sand curve, solid, drops steeply near 0.1 metres; the loam curve, dashed, drops near 1 metre; the clay curve, dotted, is still above 0.6 at 100 metres. Right, relative conductivity on a logarithmic axis from 10 to the minus 12 to 1: sand falls fastest, below 10 to the minus 12 by 5 metres, loam more slowly, and clay starts near 0.1 and falls least.
:class: dark:hidden
```
```{image} ../Images/Diagrams/retention-curves-dark.svg
:alt: Two graphs against suction from 0.01 to 100 metres on a logarithmic axis. Left, effective saturation from 0 to 1: the sand curve, solid, drops steeply near 0.1 metres; the loam curve, dashed, drops near 1 metre; the clay curve, dotted, is still above 0.6 at 100 metres. Right, relative conductivity on a logarithmic axis from 10 to the minus 12 to 1: sand falls fastest, below 10 to the minus 12 by 5 metres, loam more slowly, and clay starts near 0.1 and falls least.
:class: hidden dark:block
```
Van Genuchten–Mualem retention curves for sand ($\alpha = 14.5$ m$^{-1}$, $n = 2.68$), loam ($3.6$ m$^{-1}$, $1.56$) and
clay ($0.8$ m$^{-1}$, $1.09$). Left, effective saturation; right, conductivity relative to its saturated value. For $n$
close to one, as for the clay, the Mualem conductivity falls steeply just below saturation.
::::

The conductivity changes by many orders of magnitude over the range of $\psi$ that a single infiltration event spans,
which makes the Richards equation stiff and strongly non-linear, and in a dry soil water advances as a steep front.
These are the properties that make the equation a demanding test of a numerical solver.

### Exact solutions for Gardner soils

The exponential model of @gardner1958,

```{math}
:label: eq-gardner
K = K_s \, e^{\alpha \psi}, \qquad \theta = \theta_r + (\theta_s - \theta_r) \, e^{\alpha \psi}, \qquad \psi \le 0
```

is less faithful to real soils, but it gives the Richards equation exact solutions. The variable $u = e^{\alpha\psi}$,
which is both $K / K_s$ and the effective saturation, makes the flux linear: $K \GRAD \psi = (K_s / \alpha) \GRAD u$.
In a vertical column with $y$ measured upwards, [](#eq-richards) becomes

$$
(\theta_s - \theta_r) \frac{\partial u}{\partial t} = \frac{\partial}{\partial y} \left( \frac{K_s}{\alpha} \frac{\partial u}{\partial y} + K_s u \right)
$$

which is linear in $u$. The non-linearity has not been approximated away: it has been absorbed into the change of
variable.

In a **steady** column, the bracket is the upward flux with its sign changed, so it is constant, $-q$. With $u = u_0$ at
the base and $u = u_L$ at the top of a column of height $L$, the solution (Exercise 6) is

```{math}
:label: eq-gardner-steady
\psi(y) = \frac{1}{\alpha} \ln \left[ \left( u_0 - q^* \right) e^{-\alpha y} + q^* \right], \qquad
q^* = -\frac{q}{K_s} = \frac{u_L - u_0 \, e^{-\alpha L}}{1 - e^{-\alpha L}}
```

The head varies non-linearly down the column, but the flux is the same at every height. In a numerical solution the
constant flux is a sharper test than the head: a solver that evaluates the conductivity in the wrong place can still
produce a plausible head profile, but not a constant flux.

For a **wetting front**, measure depth $z = L - y$ downwards from the surface. The equation for $u$ is then an
advection–diffusion equation (Exercise 7),

```{math}
:label: eq-gardner-transient
\frac{\partial u}{\partial t} = D \frac{\partial^2 u}{\partial z^2} - V \frac{\partial u}{\partial z}, \qquad
D = \frac{K_s}{\alpha (\theta_s - \theta_r)}, \quad V = \frac{K_s}{\theta_s - \theta_r}
```

Gravity carries water down at the speed $V$, and suction spreads it with the diffusivity $D$. If a dry column, at
$u = u_{\text{dry}}$, has its surface held at $u = u_{\text{wet}}$ from $t = 0$, the solution is that of @ogata1961 for
the same problem in solute transport,

$$
u = u_{\text{dry}} + \frac{u_{\text{wet}} - u_{\text{dry}}}{2} \left[
  \operatorname{erfc} \frac{z - Vt}{2\sqrt{Dt}} + e^{Vz/D} \operatorname{erfc} \frac{z + Vt}{2\sqrt{Dt}} \right]
$$

In the scaled depth $Z = \alpha z$ and time $T = \alpha V t$ the problem has no parameters left except the initial and
surface values of $u$ ([](#fig-wetting-front)). Early on ($T \lesssim 1$) the front advances as $t^{1/2}$, drawn in by
suction; later it moves at the constant speed $V$, driven by gravity, and spreads as $t^{1/2}$ about its moving centre.
The speed $V$ follows from mass balance alone: behind the front the soil is saturated and conducts $K_s$, and that flux
fills the pores at the rate needed to wet a layer of thickness $V \, dt$ from $\theta_r$ to $\theta_s$. @tracy2006 gives
two- and three-dimensional solutions of the same kind, which test a solver in more than one dimension.

::::{figure}
:label: fig-wetting-front
```{image} ../Images/Diagrams/wetting-front.svg
:alt: Effective saturation u from 0 to 1 across the top against scaled depth alpha z from 0 to 16 downwards. Three curves start at u equal to 1 at the surface and fall to nearly 0 at depth; the curve for T equal to 1 reaches dryness by depth 5, T equal to 4 by depth 10, and T equal to 10 has not yet reached it at depth 16. An arrow V points down.
:class: dark:hidden
```
```{image} ../Images/Diagrams/wetting-front-dark.svg
:alt: Effective saturation u from 0 to 1 across the top against scaled depth alpha z from 0 to 16 downwards. Three curves start at u equal to 1 at the surface and fall to nearly 0 at depth; the curve for T equal to 1 reaches dryness by depth 5, T equal to 4 by depth 10, and T equal to 10 has not yet reached it at depth 16. An arrow V points down.
:class: hidden dark:block
```
A wetting front in a Gardner soil: effective saturation $u = e^{\alpha\psi}$ against scaled depth $\alpha z$ at scaled
times $T = \alpha V t$, after the surface of a dry column ($\alpha \psi = -5$) is saturated at $T = 0$. The front moves
down at the speed $V$ and widens as $T^{1/2}$.
::::

(sec-porous-flow-numerical)=
## Testing a solver with Underworld3

The exact solutions above are benchmarks for a numerical solver. Underworld3 has solvers for the steady Darcy
equation [](#eq-groundwater-steady), the transient equation [](#eq-groundwater-transient) and the Richards equation
[](#eq-richards), all built on the same finite-element machinery as its Stokes solver ([](../Part5-NumericalMethods/fem-practice.md)).
The notebook below runs three of the problems of this chapter:

1. the two-layer saturated column of [](#fig-darcy-layers);
2. the steady Gardner column [](#eq-gardner-steady), checking both the head and the constancy of the flux;
3. the Gardner wetting front [](#eq-gardner-transient), compared with the exact solution at three times before the
   front reaches the base of the column.

[![Launch the notebook on Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/underworldcode/uw3-binder-launcher/v3.2.0?urlpath=git-pull%3Frepo%3Dhttps%25253A%25252F%25252Fgithub.com%25252FANU-RSES-Education%25252FComputational-Geodynamics-Primer%26branch%3Dmain%26urlpath%3Dlab%25252Ftree%25252FComputational-Geodynamics-Primer%25252FWebBook%25252Fexamples%25252Fporous-flow%25252Fporous-flow-benchmarks.ipynb)

The link opens the notebook with Underworld3 (release 3.2.0) already installed. All quantities are dimensionless, and
the notebook takes about a minute on a laptop. With its default settings it gives:

:::{table} Porous-flow benchmarks: the largest difference between the Underworld3 solution and the exact solution.
:label: tbl-porous-flow-benchmarks
| Benchmark | Set-up | Mesh | Largest error |
| --- | --- | --- | --- |
| Two-layer column | $K_2 = K_1 / 100$, interface at $0.4 L$ | $2 \times 20$ | $2 \times 10^{-11}$ in $h$; flux exact to 6 digits in both layers |
| Steady Gardner column | $\alpha L = 3.5$, $\psi = -1$ at the base, $-0.5$ at the top | $4 \times 32$ | $4 \times 10^{-4}$ in $\psi$; flux constant and exact to 6 digits |
| Wetting front | $\alpha = 4$, $\psi$ from $-1$ to $-0.1$, $\Delta t = 0.0025$ | $4 \times 64$ | $1.4 \times 10^{-2}$, $9 \times 10^{-3}$, $7 \times 10^{-3}$ in $\psi$ at $t = 0.05, 0.15, 0.30$ |
:::

The two-layer column is solved exactly, to round-off, because the head is piecewise linear and the interface lies on
element boundaries; moving the interface inside an element is one of the things the notebook suggests trying. The
steady Gardner column shows the point made above: the flux is constant down the column to six digits. In the wetting
front, the error comes from the time step and not the mesh: halving $\Delta t$ halves it, while doubling the number of
elements leaves it unchanged. The storage term $(\theta^{n+1} - \theta^n) / \Delta t$ is first-order accurate in time.

The benchmarks also show where the Richards equation is hard. If the base of the steady column is made drier,
$\psi = -3$, the head rises by more than one unit within the lowest 1% of the column, and the error in $\psi$ there
stays near $0.2$ even on a mesh four times finer, although the flux is still correct to $10^{-4}$. Ahead of a wetting
front in a dry soil, $u = e^{\alpha\psi}$ is tiny, and a small error in $u$ is a large error in $\psi$. Steep fronts in
dry soils call for meshes and time steps adapted to the front.

The Underworld3 documentation has a guide to its porous-flow solvers, including the choice of retention model and
advice on convergence for strongly non-linear soils, and tutorials on which the notebook is based
([underworld3.readthedocs.io](https://underworld3.readthedocs.io/en/latest/)).

## Porous flow in the Earth

**Hydrothermal circulation.** Where the permeable crust is heated from below, as near mid-ocean ridges and in geothermal
fields, the fluid convects. Combining Darcy's law with the Boussinesq approximation ([](#sec-boussinesq)) and the heat
equation gives a convection problem governed by the **Rayleigh–Darcy number**

$$
Ra_D = \frac{\rho_f \alpha_f \Delta T g k H}{\eta_f \kappa_m}
$$

where $\alpha_f$ is the thermal expansivity of the fluid, $\Delta T$ the temperature difference across a layer of
thickness $H$ and $\kappa_m$ a thermal diffusivity of the fluid-saturated medium. Darcy's law replaces the viscous
stresses of [](#sec-rayleigh-benard), and a layer heated from below with impermeable, isothermal boundaries convects when
$Ra_D > 4\pi^2$ [@horton1945; @lapwood1948] (Exercise 8). Crust with $k \gtrsim 10^{-15}$ m$^2$ over a kilometre or more
of depth is above this threshold, and in the oceanic crust such circulation carries about a third of the heat lost
through the sea floor.

**Pore pressure and faulting.** Fluid pressure reduces the effective normal stress on faults [](#eq-effective-stress),
and its diffusion, governed by [](#eq-groundwater-transient), sets the time scale of aftershock sequences driven by
fluids, of earthquakes induced by injection, and of the valve-like behaviour of faults that seal and then rupture as
pressure builds beneath them.

**Melt migration.** Melt in the partially molten mantle beneath ridges and arcs separates from its matrix by
porous flow, at porosities of a few per cent or less. Here the matrix cannot be treated as rigid: it compacts as melt
leaves it and dilates where melt arrives, over time scales set by its viscosity. Darcy's law coupled to the
deformation of a viscous matrix is the theory of compaction [@mckenzie1984].

(sec-porous-flow-exercises)=
## Exercises

:::{note} Solutions
:class: solutions-link
Exercises marked {sup}`★` have worked solutions in [](#sol-porous-flow).
:::

### Exercise 1: From permeability to flux {sup}`★`

A sandstone aquifer has permeability $k = 10^{-12}$ m$^2$ and porosity $0.2$, and the hydraulic head falls by 1 m for
every 100 m along it. Taking water to have $\rho_f = 1000$ kg m$^{-3}$ and $\eta_f = 10^{-3}$ Pa s, find the hydraulic
conductivity, the Darcy flux and the average velocity of the water in the pores. How long does water take to travel
10 km along the aquifer?

### Exercise 2: A bundle of tubes {sup}`★`

Model a porous medium as $N$ parallel cylindrical tubes of radius $a$ per unit cross-sectional area. Use the Poiseuille
solution for flow in a pipe [](#eq-pipe-flow-solution) to find the Darcy flux driven by a pressure gradient along
the tubes, and show that the permeability is $k = \phi a^2 / 8$. Would you expect a real rock of the same porosity and
pore size to be more or less permeable, and why?

### Exercise 3: Layered aquifers {sup}`★`

A sequence consists of alternating layers of sand ($K = 10^{-4}$ m s$^{-1}$) and clay ($K = 10^{-8}$ m s$^{-1}$) of
equal thickness. Find the effective conductivity for flow perpendicular to the layers and for flow parallel to them,
and the ratio between the two.

### Exercise 4: Pore-pressure diffusion {sup}`★`

Fluid is injected into a fault zone with hydraulic conductivity $K = 10^{-7}$ m s$^{-1}$ and specific storage
$S_s = 10^{-6}$ m$^{-1}$. Estimate how long the pressure increase takes to reach a point on the fault 1 km and 5 km from
the well.

### Exercise 5: Capillary rise

Water rises in a capillary tube of radius $r$ until the weight of the column balances the suction $2\sigma / r$ across
the meniscus. With $\sigma = 0.072$ N m$^{-1}$, find the height of capillary rise for $r = 10$ µm and $r = 1$ µm.
Compare these heights with $1 / \alpha$ for the soils of [](#fig-retention-curves), and explain why a clay can hold
water far above the water table.

### Exercise 6: The steady Gardner column {sup}`★`

Show that with the Gardner model [](#eq-gardner) the vertical upward flux in a steady column is
$q = -(K_s / \alpha) \, du/dy - K_s u$, with $u = e^{\alpha \psi}$. Solve for $u(y)$ with $u = u_0$ at $y = 0$ and
$u = u_L$ at $y = L$, and hence derive [](#eq-gardner-steady). Which way does the water flow when $u_0 = u_L$?

### Exercise 7: The wetting front {sup}`★`

Show that in a Gardner soil the Richards equation, written in terms of $u = e^{\alpha\psi}$ and the depth $z$, becomes
the advection–diffusion equation [](#eq-gardner-transient). Explain why the speed $V$ is independent of $\alpha$, while
the width of the front is not.

### Exercise 8: Hydrothermal convection {sup}`★`

Estimate the Rayleigh–Darcy number of a 1 km thick layer of fractured crust with $k = 10^{-14}$ m$^2$, heated by
$\Delta T = 100$ K across it. Take $\rho_f = 1000$ kg m$^{-3}$, $\alpha_f = 10^{-3}$ K$^{-1}$,
$\eta_f = 10^{-4}$ Pa s (hot water) and $\kappa_m = 10^{-6}$ m$^2$ s$^{-1}$. Does the layer convect? What permeability
is needed for convection to start?

### Exercise 9: Permeability of a grain pack

Run the pore-scale notebook of [](#sec-pore-scale-darcy). (a) Double the inflow velocity and confirm that the
permeability does not change. (b) Change the random seed that sets the grain sizes, keeping the mean radius, and see
how much the permeability varies between packs of the same porosity. (c) Make the grains all the same size. Is the
pack more or less permeable than one with the same porosity and a range of sizes, and why?

## Summary

1. Averaged over many pores, a porous medium is a continuum with porosity $\phi$ and permeability $k$; the Darcy flux
   $\mathbf{q}$ is the volume flux per unit area of the medium, and the fluid moves at $\mathbf{q} / \phi$.
2. **Darcy's law** is the averaged Stokes equation: flux proportional to the excess pressure gradient and to $k / \eta_f$.
3. Steady saturated flow satisfies $\DIV (K \GRAD h) = 0$; layers act as resistances in series or in parallel.
4. With storage, the head obeys a diffusion equation with diffusivity $K / S_s$, which sets the time scale of pore
   pressure changes.
5. In unsaturated soils, the **Richards equation** describes flow driven by gravity and capillary suction, with
   conductivity and water content strongly dependent on the pressure head.
6. For Gardner soils the change of variable $u = e^{\alpha\psi}$ makes the Richards equation linear, which gives exact
   solutions for testing numerical solvers.

## References

Further reading:

- @bear1972: *Dynamics of Fluids in Porous Media*, the standard reference on the physics of porous flow
- @turcotte2014: *Geodynamics*, the chapter on flows in porous media, with geological applications
