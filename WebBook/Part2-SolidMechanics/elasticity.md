---
authors: [lm]
numbering: {enumerator: "2.%s", title: {enabled: true, enumerator: "2"}}
---

(sec-solid-mechanics)=
# Stress, Strain and Elasticity

A seismic wave passing through the Earth, the tides raised in the solid Earth by the Moon, the bending of a plate
under a volcano and the stress that builds up on a locked fault all involve rock that deforms by a small amount and
recovers its shape when the load is removed. How does the deformation of a solid depend on the forces acting on it?
To answer this we need a measure of deformation, the strain, and a law that relates it to the stress. For small
deformations the law is linear: this is **elasticity**.

The momentum balance [](#eq-momcons3) holds for a solid as well as a fluid. What changes is the constitutive law. A
fluid carries a stress that depends on how fast it is deforming ([](#sec-viscosity)); an elastic solid carries a
stress that depends on how far it has deformed from a reference state, and it returns to that state when the stress is
removed.

(sec-strain)=
## Displacement and strain

We label each particle of the solid by its position $\mathbf{x}$ before the deformation. After the deformation it
has moved to $\mathbf{x} + \mathbf{u}(\mathbf{x})$, where $\mathbf{u}$ is the **displacement**. A displacement that is
the same everywhere moves the solid without deforming it; deformation comes from differences in displacement between
neighbouring particles. Two particles a small distance $d\mathbf{x}$ apart are displaced by amounts that differ by

$$
du_i = \frac{\partial u_i}{\partial x_j} \, dx_j
$$

so the deformation near a point is described by the **displacement gradient** $\partial u_i / \partial x_j$. Like the
velocity gradient in a fluid ([](#sec-strain-rate)), it splits into a symmetric and an antisymmetric part,

```{math}
:label: eq-displacement-gradient
\frac{\partial u_i}{\partial x_j} = \varepsilon_{ij} + \omega_{ij}, \qquad
\varepsilon_{ij} = \frac{1}{2} \left( \frac{\partial u_i}{\partial x_j} + \frac{\partial u_j}{\partial x_i} \right),
\qquad
\omega_{ij} = \frac{1}{2} \left( \frac{\partial u_i}{\partial x_j} - \frac{\partial u_j}{\partial x_i} \right)
```

The symmetric part, $\boldsymbol{\varepsilon}$, is the **strain** tensor. The antisymmetric part, $\boldsymbol{\omega}$,
is a rigid rotation. These definitions assume that the displacement gradients are small, $|\partial u_i / \partial x_j|
\ll 1$, so that products of gradients can be neglected and it does not matter whether we take derivatives with respect
to the positions before or after the deformation. Elastic strains in rock are rarely larger than $10^{-3}$, and this
**infinitesimal strain** is all we need in this part of the book.

::::{figure}
:label: fig-strain-components
```{image} ../Images/Diagrams/strain-components.svg
:alt: Three panels, each showing a dashed square and a shaded deformed shape. (a) The square is stretched along x into a rectangle, longer by epsilon_xx times L. (b) The bottom edge turns anticlockwise and the left edge turns clockwise, each by the angle epsilon_xy, so the square becomes a rhombus. (c) The square is turned through the angle theta without changing shape.
:class: dark:hidden
```
```{image} ../Images/Diagrams/strain-components-dark.svg
:alt: Three panels, each showing a dashed square and a shaded deformed shape. (a) The square is stretched along x into a rectangle, longer by epsilon_xx times L. (b) The bottom edge turns anticlockwise and the left edge turns clockwise, each by the angle epsilon_xy, so the square becomes a rhombus. (c) The square is turned through the angle theta without changing shape.
:class: hidden dark:block
```
The parts of a displacement gradient, acting on a square of side $L$ (dashed), with the deformation exaggerated.
(a) A normal strain $\varepsilon_{xx}$ changes the length of lines along $x$. (b) A shear strain $\varepsilon_{xy}$
turns lines along $x$ and $y$ towards each other, each by the angle $\varepsilon_{xy}$, and closes the right angle
between them by $2\varepsilon_{xy}$. (c) A rigid rotation through $\theta = \omega_{yx}$ changes no length or angle
and produces no strain.
::::

The components of the strain have a direct geometrical meaning ([](#fig-strain-components)). A diagonal component,
such as $\varepsilon_{xx} = \partial u_x / \partial x$, is the change in length per unit length of a line that was
along $x$: a **normal strain**, positive when the line is stretched. An off-diagonal component, $\varepsilon_{xy}$, is
half the decrease in the angle between two lines that were along $x$ and $y$: a **shear strain**. Geologists and
engineers often quote the full change in angle, $\gamma_{xy} = 2\varepsilon_{xy}$, and we will keep the factor of two
explicit whenever it appears.

The trace of the strain is the change in volume per unit volume, the **volumetric strain** or dilatation,

$$
\Theta = \varepsilon_{kk} = \nabla \cdot \mathbf{u} = \frac{\Delta V}{V}
$$

and the strain with this part removed, $\varepsilon'_{ij} = \varepsilon_{ij} - \tfrac{1}{3} \varepsilon_{kk}
\delta_{ij}$, is the **deviatoric** strain, a change of shape at constant volume. Because $\boldsymbol{\varepsilon}$ is
symmetric, it has three mutually perpendicular **principal directions**, along which lines are stretched or shortened
but not turned, and the three principal strains are the eigenvalues of $\boldsymbol{\varepsilon}$. The same algebra
gives the principal stresses ([](#sec-stress-and-faulting)).

(sec-stress-equilibrium)=
## Stress and equilibrium

The stress tensor was introduced with the conservation of momentum: $\sigma_{ij}$ is the $i$ component of the force
per unit area on a surface whose normal is in the $j$ direction, and the traction on a surface with normal
$\hat{\mathbf{n}}$ is $f_i = \sigma_{ij} n_j$ ([](#fig-traction-on-a-plane)). As in the fluid chapters, a stress is
positive in tension. The stress on planes of different orientation through a point, the principal stresses and the
Mohr circle are worked out in [](#sec-stress-and-faulting), which uses the geological convention of compression
positive.

The mean of the normal stresses, $\tfrac{1}{3} \sigma_{kk}$, is minus the pressure, and what is left,

$$
\tau_{ij} = \sigma_{ij} - \tfrac{1}{3} \sigma_{kk} \delta_{ij}
$$

is the **deviatoric stress**. In a fluid at rest the deviatoric stress is zero ([](#sec-pressure)). A solid at rest can
carry a deviatoric stress indefinitely, which is what makes it a solid.

The momentum balance [](#eq-momcons3), written in terms of the displacement, is

```{math}
:label: eq-elastic-motion
\rho \frac{\partial^2 u_i}{\partial t^2} = \frac{\partial \sigma_{ij}}{\partial x_j} + \rho g_i
```

where the acceleration is the second time derivative of the displacement. (The advective part of the acceleration,
$(\mathbf{v} \cdot \nabla) \mathbf{v}$, is a product of two small quantities and is dropped.) When the solid is at rest,
or changes so slowly that the acceleration is negligible, this is the **equation of equilibrium**,

```{math}
:label: eq-equilibrium
\frac{\partial \sigma_{ij}}{\partial x_j} + \rho g_i = 0
```

which is three equations for the six independent components of the stress. To close them we need the constitutive
law.

(sec-hookes-law)=
## Hooke's law

For small strains the stress in an elastic solid is a linear function of the strain. The most general linear relation
between two symmetric second-rank tensors is

```{math}
:label: eq-hooke-general
\sigma_{ij} = C_{ijkl} \, \varepsilon_{kl}
```

where $C_{ijkl}$ is the fourth-rank **elastic stiffness tensor**. Its $3^4 = 81$ components are not independent. The
symmetry of $\sigma_{ij}$ and $\varepsilon_{kl}$ reduces them to 36, and the existence of a strain energy, from which
the stress can be derived, reduces them to 21. A crystal of the lowest (triclinic) symmetry needs all 21; olivine,
which is orthorhombic, needs nine; a cubic crystal needs three.

A rock is an aggregate of many crystals. If their orientations are random, the rock has the same properties in every
direction, it is **isotropic**, and only two constants remain. In terms of the **Lamé parameters** $\lambda$ and $\mu$,

```{math}
:label: eq-hooke
\sigma_{ij} = \lambda \, \varepsilon_{kk} \, \delta_{ij} + 2\mu \, \varepsilon_{ij}
```

This is **Hooke's law** for an isotropic solid. Its deviatoric part, $\tau_{ij} = 2\mu \varepsilon'_{ij}$, has the
same form as the constitutive law of a viscous fluid, $\tau_{ij} = 2\eta D_{ij}$, with the strain in place of the
strain rate and the **shear modulus** $\mu$ in place of the viscosity. Its isotropic part relates the mean stress to
the change of volume,

```{math}
:label: eq-bulk-modulus
-p = \tfrac{1}{3} \sigma_{kk} = K \varepsilon_{kk}, \qquad K = \lambda + \tfrac{2}{3} \mu
```

where $K$ is the **bulk modulus**, the resistance to compression. A rock that is deformed in a crystal-preferred
orientation, such as an olivine-rich mantle rock sheared by flow, is anisotropic, and seismic waves travel through it
at speeds that depend on direction. This is taken up in [](../Part3-FluidDynamics/earth-materials.md).

### Young's modulus and Poisson's ratio

The moduli are measured in the laboratory by squeezing a cylinder of rock along its axis, with its sides free
([](#fig-uniaxial-stress-strain)a). The only non-zero stress is $\sigma_{zz}$, and the cylinder shortens and
widens. The ratio of the axial stress to the axial strain is **Young's modulus**, and minus the ratio of the lateral
strain to the axial strain is **Poisson's ratio**,

$$
E = \frac{\sigma_{zz}}{\varepsilon_{zz}}, \qquad \nu = -\frac{\varepsilon_{xx}}{\varepsilon_{zz}}
$$

Inverting [](#eq-hooke) gives the strain in terms of the stress, which is the form these definitions suggest,

```{math}
:label: eq-hooke-inverse
\varepsilon_{ij} = \frac{1}{E} \left[ (1 + \nu) \sigma_{ij} - \nu \, \sigma_{kk} \, \delta_{ij} \right]
```

The normal strain along $x$, for example, is $\varepsilon_{xx} = [\sigma_{xx} - \nu(\sigma_{yy} + \sigma_{zz})] / E$:
a stress along $x$ stretches the solid along $x$, and stresses along $y$ and $z$ shorten it along $x$ by the Poisson
effect.

Any two of the moduli determine the others ([](#tbl-elastic-moduli)). The bulk modulus must be positive, and this
limits Poisson's ratio to $\nu < \tfrac{1}{2}$. As $\nu \to \tfrac{1}{2}$ the bulk modulus becomes infinite: the solid
is **incompressible**, and any change of shape takes place at constant volume. Rocks have Poisson's ratios between
about 0.1 and 0.35, and a value of $\tfrac{1}{4}$, for which $\lambda = \mu$, is a common approximation.

```{list-table} Relations between the isotropic elastic moduli.
:label: tbl-elastic-moduli
:header-rows: 1

* -
  - from $\lambda$, $\mu$
  - from $E$, $\nu$
* - Shear modulus $\mu$
  - $\mu$
  - $\dfrac{E}{2(1 + \nu)}$
* - Bulk modulus $K$
  - $\lambda + \tfrac{2}{3} \mu$
  - $\dfrac{E}{3(1 - 2\nu)}$
* - Young's modulus $E$
  - $\dfrac{\mu (3\lambda + 2\mu)}{\lambda + \mu}$
  - $E$
* - Poisson's ratio $\nu$
  - $\dfrac{\lambda}{2(\lambda + \mu)}$
  - $\nu$
* - Lamé parameter $\lambda$
  - $\lambda$
  - $\dfrac{E \nu}{(1 + \nu)(1 - 2\nu)}$
```

Typical values are in [](#tbl-rock-moduli). Moduli measured by loading a sample slowly in the laboratory (static
moduli) are often smaller than those calculated from the speeds of seismic waves (dynamic moduli), especially in
crustal rocks at low pressure, because the open cracks in a rock close and open under a slow load. At depth the
pressure closes the cracks and the difference disappears.

```{list-table} Approximate elastic moduli. The upper-mantle values are calculated from seismic wave speeds at about 100 km depth (Exercise 5); the others are representative of laboratory measurements and vary widely with porosity and cracking.
:label: tbl-rock-moduli
:header-rows: 1

* - Material
  - $E$ (GPa)
  - $\nu$
  - $\mu$ (GPa)
  - $K$ (GPa)
* - Sandstone
  - 10–40
  - 0.1–0.3
  - 5–15
  - 5–25
* - Granite
  - 40–70
  - 0.2–0.3
  - 15–30
  - 25–55
* - Basalt
  - 60–80
  - 0.25
  - 25–30
  - 40–55
* - Upper mantle
  - 170
  - 0.28
  - 67
  - 127
* - Ice
  - 9
  - 0.33
  - 3.4
  - 9
```

(sec-navier-equation)=
## The equations of motion of an elastic solid

If the moduli are uniform, Hooke's law [](#eq-hooke) can be substituted into the momentum balance
[](#eq-elastic-motion). The divergence of the stress is

$$
\frac{\partial \sigma_{ij}}{\partial x_j} = \lambda \frac{\partial \varepsilon_{kk}}{\partial x_i} +
    \mu \left( \frac{\partial^2 u_i}{\partial x_j \partial x_j} + \frac{\partial^2 u_j}{\partial x_i \partial x_j} \right)
    = (\lambda + \mu) \frac{\partial}{\partial x_i} (\nabla \cdot \mathbf{u}) + \mu \nabla^2 u_i
$$

so that

```{math}
:label: eq-navier-cauchy
\rho \frac{\partial^2 \mathbf{u}}{\partial t^2} =
    (\lambda + \mu) \nabla (\nabla \cdot \mathbf{u}) + \mu \nabla^2 \mathbf{u} + \rho \mathbf{g}
```

This is the **Navier–Cauchy equation**, three equations for the three components of the displacement. It plays the
role for an elastic solid that the Navier–Stokes equation [](#eq-navstokes) plays for a viscous fluid. The boundary
conditions are of the same two kinds: a prescribed displacement on part of the boundary, or a prescribed traction
$\sigma_{ij} n_j$, which is zero on a free surface such as the surface of the Earth.

(sec-elastic-viscous-correspondence)=
### Incompressible solids and Stokes flow

As $\nu \to \tfrac{1}{2}$, $\lambda$ becomes infinite and $\nabla \cdot \mathbf{u}$ goes to zero, but their product
stays finite. From [](#eq-bulk-modulus) it is minus the pressure, $p = -K \nabla \cdot \mathbf{u}$, and in this limit
the static form of [](#eq-navier-cauchy) becomes

```{math}
:label: eq-incompressible-elastic
\mu \nabla^2 \mathbf{u} - \nabla p + \rho \mathbf{g} = 0, \qquad \nabla \cdot \mathbf{u} = 0
```

These are the equations of Stokes flow ([](#eq-cvstokes)), with the displacement in place of the velocity and the
shear modulus in place of the viscosity. Every solution for slow viscous flow is therefore also a solution for an
incompressible elastic solid under the same loads, and the reverse. We will use this correspondence twice: to compare
elastic solutions for faults and cracks with viscous models of faults ([](#sec-faults-and-cracks)), and to treat the
lithosphere as a material that is elastic over short times and viscous over long ones
([](../Part3-FluidDynamics/viscoelastic-flow.md)). It is also why a code written to solve the Stokes equations, such
as Underworld3, can solve problems in elasticity.

(sec-elastic-waves)=
## Elastic waves

Without gravity, [](#eq-navier-cauchy) has wave solutions. Using the identity
$\nabla^2 \mathbf{u} = \nabla(\nabla \cdot \mathbf{u}) - \nabla \times (\nabla \times \mathbf{u})$, it becomes

$$
\rho \frac{\partial^2 \mathbf{u}}{\partial t^2} = (\lambda + 2\mu) \nabla (\nabla \cdot \mathbf{u}) -
    \mu \nabla \times (\nabla \times \mathbf{u})
$$

Taking the divergence removes the second term on the right and gives a wave equation for the dilatation
$\Theta = \nabla \cdot \mathbf{u}$; taking the curl removes the first and gives a wave equation for the rotation
$\boldsymbol{\psi} = \nabla \times \mathbf{u}$,

```{math}
:label: eq-elastic-waves
\frac{\partial^2 \Theta}{\partial t^2} = V_P^2 \nabla^2 \Theta, \qquad
\frac{\partial^2 \boldsymbol{\psi}}{\partial t^2} = V_S^2 \nabla^2 \boldsymbol{\psi}, \qquad
V_P^2 = \frac{K + \tfrac{4}{3} \mu}{\rho}, \qquad V_S^2 = \frac{\mu}{\rho}
```

::::{figure}
:label: fig-elastic-waves
```{image} ../Images/Diagrams/elastic-waves.svg
:alt: Two grids of material lines disturbed by a wave travelling to the right. (a) In the P wave the vertical lines bunch together in regions of compression and spread apart in regions of dilatation, and the particle motion is along the direction of travel. (b) In the S wave the vertical lines move up and down and the horizontal lines follow a sine curve; the particle motion is across the direction of travel.
:class: dark:hidden
```
```{image} ../Images/Diagrams/elastic-waves-dark.svg
:alt: Two grids of material lines disturbed by a wave travelling to the right. (a) In the P wave the vertical lines bunch together in regions of compression and spread apart in regions of dilatation, and the particle motion is along the direction of travel. (b) In the S wave the vertical lines move up and down and the horizontal lines follow a sine curve; the particle motion is across the direction of travel.
:class: hidden dark:block
```
Plane elastic waves travelling in $+x$, shown by their effect on a grid of material lines. (a) A P wave changes the
volume of the material, and the particles move along the direction of travel. (b) An S wave changes its shape at
constant volume, and the particles move across the direction of travel.
::::

The **P wave** (primary, or compressional) carries changes of volume, with the particles moving along the direction of
travel; the **S wave** (secondary, or shear) carries rotation and shear at constant volume, with the particles moving
across it ([](#fig-elastic-waves)). The P wave is always the faster. For a solid with $\nu = \tfrac{1}{4}$,
$V_P / V_S = \sqrt{3}$. In a fluid, $\mu = 0$: there is no S wave, and the P wave is a sound wave with speed
$\sqrt{K / \rho}$. The outer core transmits no S waves, which is how we know it is liquid.

Seismology measures $V_P$ and $V_S$ throughout the Earth, and the density follows from the Earth's mass and moment of
inertia together with the frequencies of its free oscillations. Inverting [](#eq-elastic-waves) then gives the elastic
moduli of the interior, $\mu = \rho V_S^2$ and $K = \rho (V_P^2 - \tfrac{4}{3} V_S^2)$ [@dziewonski1981]. These are
the dynamic moduli of [](#tbl-rock-moduli), and they are the main evidence about the composition and temperature of
the mantle ([](../Part3-FluidDynamics/earth-materials.md)).

(sec-elastic-stress-states)=
## Stress in a buried layer

What is the state of stress in a layer of rock buried beneath a thickness $z$ of sediment? The vertical stress must
support the weight of the overburden, $\sigma_{zz} = -\rho g z$. If we suppose, as is often done, that the stress is
lithostatic, the horizontal stresses are the same, and the deviatoric stress is zero. An elastic layer does not
behave this way.

A layer buried slowly in a wide basin is squeezed vertically, but the rock around it stops it from expanding sideways:
$\varepsilon_{xx} = \varepsilon_{yy} = 0$. This is a state of **uniaxial strain**
([](#fig-uniaxial-stress-strain)b), the opposite of the uniaxial stress of the laboratory test. With
$\sigma_{xx} = \sigma_{yy}$ by symmetry, [](#eq-hooke-inverse) gives
$\varepsilon_{xx} = [(1 - \nu) \sigma_{xx} - \nu \sigma_{zz}] / E = 0$, so

```{math}
:label: eq-uniaxial-strain
\sigma_{xx} = \sigma_{yy} = \frac{\nu}{1 - \nu} \, \sigma_{zz}
```

::::{figure}
:label: fig-uniaxial-stress-strain
```{image} ../Images/Diagrams/uniaxial-stress-strain.svg
:alt: Two blocks loaded from above. (a) The block's sides are free; it shortens and bulges sideways, and the horizontal stress is zero. (b) The block sits between rigid walls that stop it bulging; the walls push back on it with a horizontal stress sigma_xx, and the horizontal strain is zero.
:class: dark:hidden
```
```{image} ../Images/Diagrams/uniaxial-stress-strain-dark.svg
:alt: Two blocks loaded from above. (a) The block's sides are free; it shortens and bulges sideways, and the horizontal stress is zero. (b) The block sits between rigid walls that stop it bulging; the walls push back on it with a horizontal stress sigma_xx, and the horizontal strain is zero.
:class: hidden dark:block
```
Two ways of loading an elastic block, with the deformation exaggerated. (a) **Uniaxial stress**: the sides are free,
so the block shortens and widens; this defines Young's modulus and Poisson's ratio. (b) **Uniaxial strain**: the sides
cannot move, and a horizontal stress builds up to stop them. A layer buried in a wide basin is in this state.
::::

For $\nu = \tfrac{1}{4}$ the horizontal stress is a third of the vertical stress, and the difference between them,
$\rho g z (1 - 2\nu)/(1 - \nu)$, grows with depth. At a depth of 3 km in rock of density 2500 kg m$^{-3}$ the vertical
stress is 74 MPa, the horizontal stress 25 MPa, and the differential stress about 50 MPa: enough to bring weak rocks
close to failure ([](#sec-stress-and-faulting)). Only for $\nu = \tfrac{1}{2}$ does the elastic state become
lithostatic. Stresses measured in boreholes in the upper crust do not follow [](#eq-uniaxial-strain) closely, because
tectonic forces, erosion and changes of temperature add to the stress that burial produces, but the calculation shows
that a solid does not relax to a lithostatic state on its own. Over long times, creep removes the deviatoric stress
and the state approaches the lithostatic one; this is the subject of
[](../Part3-FluidDynamics/viscoelastic-flow.md).

### Thermal stress

A change in temperature $\Delta T$ makes a free solid expand by the same strain $\alpha \Delta T$ in every direction,
where $\alpha$ is the coefficient of thermal expansion. Adding this to [](#eq-hooke-inverse) gives

$$
\varepsilon_{ij} = \frac{1}{E} \left[ (1 + \nu) \sigma_{ij} - \nu \, \sigma_{kk} \, \delta_{ij} \right] +
    \alpha \, \Delta T \, \delta_{ij}
$$

A solid that is free to expand feels no stress when it is heated; a solid that is constrained does. A thin layer
near the surface, free to move vertically ($\sigma_{zz} = 0$) but held at its edges ($\varepsilon_{xx} =
\varepsilon_{yy} = 0$), develops a horizontal stress

```{math}
:label: eq-thermal-stress
\sigma_{xx} = \sigma_{yy} = -\frac{E \, \alpha \, \Delta T}{1 - \nu}
```

which is compressive when the layer is heated and tensile when it cools. For a lava flow cooling by 100 K, with
$E = 70$ GPa, $\nu = 0.25$ and $\alpha = 3 \times 10^{-5}$ K$^{-1}$, the tension is about 300 MPa, far more than
the tensile strength of rock (around 10 MPa). The flow cracks, and the cracks that form as it cools are the columnar
joints seen in basalt flows (Exercise 4).

### Two-dimensional problems

Many problems in geodynamics are posed in two dimensions, in a cross-section through a structure that is long in the
third direction $y$: a mountain belt, a rift, a subduction zone. Displacements along $y$ are then zero, and so are
the strains $\varepsilon_{yy}$, $\varepsilon_{xy}$ and $\varepsilon_{yz}$. This is **plane strain**. The stress along
the long direction is not zero: from [](#eq-hooke-inverse) with $\varepsilon_{yy} = 0$,
$\sigma_{yy} = \nu (\sigma_{xx} + \sigma_{zz})$. Eliminating it, the in-plane strains are

$$
\varepsilon_{xx} = \frac{1 - \nu^2}{E} \left[ \sigma_{xx} - \frac{\nu}{1 - \nu} \sigma_{zz} \right], \qquad
\varepsilon_{zz} = \frac{1 - \nu^2}{E} \left[ \sigma_{zz} - \frac{\nu}{1 - \nu} \sigma_{xx} \right]
$$

which have the form of the uniaxial-stress law with $E$ replaced by $E / (1 - \nu^2)$ and $\nu$ by $\nu / (1 - \nu)$.
The combination $E / (1 - \nu^2)$, the **plane-strain modulus**, appears in the stiffness of a bending plate
([](#sec-lithospheric-flexure)) and in the slip on a crack ([](#sec-faults-and-cracks)).

## The limits of elasticity

Elasticity describes a solid that deforms by small amounts, recovers completely, and responds instantly. Rocks meet
these conditions only over a limited range.

- **Time.** Over long times, hot rock creeps. A material that is elastic over short times and viscous over long ones
  is viscoelastic, and the time scale that separates the two behaviours is the **Maxwell time**,
  $t_M = \eta / \mu$. For the mantle, with $\eta \approx 10^{21}$ Pa s and $\mu \approx 7 \times 10^{10}$ Pa,
  $t_M$ is about 500 years: the mantle transmits seismic waves as an elastic solid and convects as a viscous fluid
  ([](../Part3-FluidDynamics/viscoelastic-flow.md)).
- **Anelasticity.** Even over the periods of seismic waves, a small part of the strain in hot rock is delayed. The
  wave loses energy on each cycle, and its amplitude decays; this attenuation is measured by the quality factor $Q$
  ([](../Part3-FluidDynamics/earth-materials.md)).
- **Strength.** A large enough stress breaks the rock or makes it slip on a fault ([](#sec-stress-and-faulting)),
  or, at higher temperature and pressure, makes it yield and flow plastically.

The elastic solutions of the following chapters are useful because these limits are well separated from the problems
they describe: the bending of the lithosphere under a load, and the deformation of the crust around a fault between
earthquakes.

## Reading material

- @turcotte2014: *Geodynamics*, chapters 2 and 3, on stress, strain and elasticity, with many geological problems
- @jaeger2007: *Fundamentals of Rock Mechanics*, the elasticity of rocks and how it is measured
- @landau1986: *Theory of Elasticity*, a compact and complete treatment of the theory

(sec-elasticity-exercises)=
## Exercises

:::{note} Solutions
:class: solutions-link
Exercises marked {sup}`★` have worked solutions in [](#sol-elasticity).
:::

### Exercise 1: Rotation without strain {sup}`★`

A solid is turned through a small angle $\theta$ about the $z$ axis, so that $\mathbf{u} = (-\theta y, \theta x, 0)$.
Calculate the displacement gradient, the strain and the rotation tensor, and show that the strain is zero.

### Exercise 2: Moduli from the uniaxial test {sup}`★`

In a uniaxial-stress test, $\sigma_{zz}$ is the only non-zero stress. Use [](#eq-hooke) to find $\varepsilon_{zz}$ and
$\varepsilon_{xx}$ in terms of $\sigma_{zz}$, and hence show that $E = \mu (3\lambda + 2\mu)/(\lambda + \mu)$ and
$\nu = \lambda / 2(\lambda + \mu)$. What is $\lambda / \mu$ when $\nu = \tfrac{1}{4}$?

### Exercise 3: Stress in a sedimentary basin {sup}`★`

Sandstone with density 2400 kg m$^{-3}$ and Poisson's ratio 0.2 is buried to 4 km in a wide basin.

a) Find the vertical and horizontal stresses, assuming uniaxial strain, and the differential stress.

b) Sketch $\sigma_{zz}$ and $\sigma_{xx}$ against depth down to 4 km, and compare them with a lithostatic state. How
would the horizontal stress change if the rock had $\nu = 0.4$?

### Exercise 4: Columnar joints {sup}`★`

A basalt flow ($E = 70$ GPa, $\nu = 0.25$, $\alpha = 3 \times 10^{-5}$ K$^{-1}$) cools from the temperature at which
it becomes rigid. By how much must it cool before the thermal tension [](#eq-thermal-stress) exceeds a tensile
strength of 10 MPa? Why do the joints run perpendicular to the cooling surfaces?

### Exercise 5: Moduli of the upper mantle {sup}`★`

At a depth of about 100 km, seismological models give $V_P = 8.0$ km s$^{-1}$, $V_S = 4.45$ km s$^{-1}$ and
$\rho = 3380$ kg m$^{-3}$. Calculate $\mu$, $K$, $E$ and $\nu$, and check the upper-mantle row of
[](#tbl-rock-moduli).

### Exercise 6: Elastic shortening of a cliff

A vertical cliff of height $h = 300$ m stands on firm ground. Treat a thin column at its face as a rod in uniaxial
stress, loaded by its own weight, with $\rho = 2600$ kg m$^{-3}$ and $E = 40$ GPa. Show that the column is shortened
by $\rho g h^2 / 2E$, and evaluate it.

### Exercise 7: Wave equations

Derive the two wave equations [](#eq-elastic-waves) from [](#eq-navier-cauchy) with $\mathbf{g} = 0$. Show that
$V_P / V_S = \sqrt{2(1 - \nu)/(1 - 2\nu)}$, and find the Poisson's ratio of a material with $V_P / V_S = 1.8$.

### Exercise 8: The incompressible limit

Write $p = -K \nabla \cdot \mathbf{u}$, and show that the static Navier–Cauchy equation can be written
$\mu \nabla^2 \mathbf{u} + \tfrac{1}{3}\mu \nabla(\nabla \cdot \mathbf{u}) - \nabla p + \rho \mathbf{g} = 0$. What
happens to the second term as $\nu \to \tfrac{1}{2}$ with $p$ fixed, and why is $p$, rather than $\nabla \cdot
\mathbf{u}$, the useful variable in this limit?

## Summary

- The deformation near a point is described by the displacement gradient. Its symmetric part is the strain, whose
  diagonal components are changes of length and whose off-diagonal components are halved changes of angle; its
  antisymmetric part is a rigid rotation.
- In an isotropic elastic solid the stress is a linear function of the strain with two constants: $\lambda$ and $\mu$,
  or $E$ and $\nu$, or $K$ and $\mu$.
- With uniform moduli, the momentum balance becomes the Navier–Cauchy equation [](#eq-navier-cauchy). In the
  incompressible limit it has the same form as the Stokes equation, with displacement for velocity and shear modulus
  for viscosity.
- Elastic solids carry two kinds of wave: P waves, which change volume, and slower S waves, which change shape.
  Seismic wave speeds give the elastic moduli of the Earth's interior.
- An elastic solid does not relax to a lithostatic state: a buried layer carries a horizontal stress
  $\nu/(1 - \nu)$ times the vertical stress, and constrained heating or cooling produces large thermal stresses.
