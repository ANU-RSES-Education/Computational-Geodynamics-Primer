---
authors: [lm]
numbering: {enumerator: "6.%s", title: {enabled: true, enumerator: "6"}}
---

# Inviscid Flows and Vorticity

:::{warning} Under Review
:class: dropdown

This chapter is new draft material. While inviscid flow theory is foundational to fluid mechanics, its direct relevance to highly viscous geodynamic flows needs further justification and integration with subsequent chapters on viscous flows.

**Changes made:**
- Added geodynamic applications throughout (magma ascent, dynamic pressure on lithosphere, core flow)
- Reformulated all equations using global math macros ($\DIV$, $\GRAD$, $\uv$)
- Added 10 exercises with 7 worked solutions
- Created connections to potential flow theory and complex analysis
- Included placeholder figure references (figures need to be created)

**Review needed:**
- Verify geodynamic applications are physically accurate
- Ensure smooth transition from this inviscid chapter to viscous flow chapters
- Add more Earth-specific examples (currently mix of classic fluid mechanics and geophysics)
- Check that mathematical level is appropriate for target audience
- Create actual figures to replace placeholders
:::

## Introduction

Inviscid flow theory provides fundamental insights into fluid motion by examining the limiting case where viscosity is negligible. While no real fluid is truly inviscid, many geophysical flows operate at very high Reynolds numbers where viscous effects are confined to thin boundary layers, and the bulk flow can be approximated as inviscid.

**Why study inviscid flows in geodynamics?**

1. **Flow Topology**: Inviscid solutions reveal the fundamental structure of flow patterns
2. **Analytical Tractability**: Many inviscid problems have exact solutions
3. **Limiting Cases**: Provide benchmarks for understanding viscous flows
4. **Large-Scale Circulation**: Core dynamics and atmospheric flows can be approximated as inviscid away from boundaries
5. **Mathematical Foundation**: Potential flow theory is a cornerstone of analytical fluid mechanics

## Bernoulli's Equation

### Derivation

For steady inviscid flow under external forces which have a potential $\Omega$ such that $\mathbf{F} = -\GRAD \Omega$, the Euler equation (Navier-Stokes without viscosity) reduces to:
$$
(\uv \cdot \GRAD)\uv = -\frac{1}{\rho}\GRAD p - \GRAD \Omega
$$

For incompressible fluids:
$$
(\uv \cdot \GRAD)\uv + \frac{1}{\rho}\GRAD(p + \rho\Omega) = \mathbf{0}
$$

We may regard $p + \rho\Omega$ as a more general **dynamic pressure**. For gravitational potential, $\Omega = gz$, and $\mathbf{F} = -\GRAD \Omega = -g\hat{\mathbf{k}}$.

To derive Bernoulli's equation, we note that:
$$
\begin{aligned}
\uv \cdot [(\uv \cdot \GRAD)\uv] &= u(\uv \cdot \GRAD)u + v(\uv \cdot \GRAD)v + w(\uv \cdot \GRAD)w \\
&= \uv \cdot \GRAD\left(\frac{1}{2}(u^2 + v^2 + w^2)\right) \\
&= (\uv \cdot \GRAD)\left(\frac{1}{2}|\uv|^2\right)
\end{aligned}
$$

using the fact that $\uv \cdot \GRAD$ is a scalar differential operator. Hence:
$$
\uv \cdot \left[(\uv \cdot \GRAD)\uv + \frac{1}{\rho}\GRAD(p + \rho\Omega)\right] = (\uv \cdot \GRAD)\left(\frac{1}{2}|\uv|^2 + \frac{p}{\rho} + \Omega\right) = 0
$$

Since $\uv \cdot \GRAD$ is the derivative in the direction $\uv$ (tangent to streamlines), it follows that:

**Bernoulli's Equation:**
```{math}
:label: eq-bernoulli
\frac{1}{2}|\uv|^2 + \frac{p}{\rho} + \Omega = \text{constant along each streamline}
```

although the constant will generally be different on different streamlines.

### Physical Interpretation

Bernoulli's equation [](#eq-bernoulli) represents energy conservation along a streamline:

- $\frac{1}{2}|\uv|^2$ = kinetic energy per unit mass
- $\frac{p}{\rho}$ = pressure work per unit mass
- $\Omega$ = potential energy per unit mass

The sum remains constant as a fluid parcel moves along its streamline.

### Common Forms of the Potential

**Gravitational potential:**
$$
\Omega = gz
$$

**Rotating reference frame:**
$$
\Omega = gz - \frac{\omega^2 r^2}{2}
$$

where $\omega$ is the rotation rate and $r$ is the distance from the rotation axis.

:::{tip} Example: Rotating Fluid Surface

In a 'static' fluid in a rotating reference frame, verify that $\Omega = gz - \omega^2 r^2/2$ predicts that the free surface takes the form of a parabola.

**Solution:** At the free surface, $p = p_0$ (atmospheric) and $\uv = \mathbf{0}$ (static). Bernoulli's equation gives:
$$
gz - \frac{\omega^2 r^2}{2} = \text{constant}
$$

Therefore:
$$
z = z_0 + \frac{\omega^2 r^2}{2g}
$$

This is indeed a parabola opening upward. This is observed in rotating buckets of water and explains the shape of liquid telescope mirrors.
:::

## Applications of Bernoulli's Equation

### Torricelli's Theorem: Draining a Reservoir

::::{figure}
:label: fig-torricelli
```{image} ../Images/Diagrams/draining-tank.svg
:alt: A tank of water with a small opening at the bottom of its right wall. A dashed streamline runs from point B on the free surface down to point A at the opening, a height h below; a curved jet leaves the opening with velocity u A. The surface is at atmospheric pressure p 0.
:class: dark:hidden
```
```{image} ../Images/Diagrams/draining-tank-dark.svg
:alt: A tank of water with a small opening at the bottom of its right wall. A dashed streamline runs from point B on the free surface down to point A at the opening, a height h below; a curved jet leaves the opening with velocity u A. The surface is at atmospheric pressure p 0.
:class: hidden dark:block
```
Flow from a draining tank through a small orifice Point $B$ on the free surface and the exit $A$ are both at atmospheric pressure $p_0$; Bernoulli's equation along the streamline from $B$ to $A$ (dashed) gives $u_A = \sqrt{2gh}$.
::::

Consider a large reservoir with a small drainage hole at the bottom. If the opening is much smaller than the reservoir cross-section, the water surface falls very slowly and the flow may be regarded as approximately steady.

At the exit (point A):
- Pressure: $p_A = p_0$ (atmospheric)
- Velocity: $u_A$ (to be determined)

At the surface (point B):
- Pressure: $p_B = p_0$ (atmospheric)
- Velocity: $u_B \approx 0$ (slow descent)
- Height above exit: $h$

Applying Bernoulli's equation along streamline AB:
$$
\frac{1}{2}u_A^2 + \frac{p_0}{\rho} = \frac{1}{2}u_B^2 + \frac{p_0}{\rho} + gh
$$

Since $u_B \ll u_A$:

**Torricelli's Theorem:**
```{math}
:label: eq-torricelli
u_A = \sqrt{2gh}
```

The outflow speed is that of free fall from height $h$ under gravity. This neglects viscous dissipation of energy.

### Geodynamic Application: Magma Ascent

Torricelli's theorem can be adapted to estimate magma ascent velocities. For a magma chamber at depth $h$ beneath a volcanic vent:
$$
u_{\text{exit}} \approx \sqrt{2g'h}
$$

where $g' = g\Delta\rho/\rho$ is the reduced gravity accounting for buoyancy. For $\Delta\rho/\rho \sim 0.1$ and $h \sim 5$ km:
$$
u_{\text{exit}} \sim \sqrt{2 \times 10 \times 0.1 \times 5000} \sim 30 \text{ m/s}
$$

This provides a rough estimate for effusive eruption velocities (actual values are reduced by viscous drag on the conduit walls and modified by gas content).

### Stagnation Pressure and the Pitot Tube

::::{figure}
:label: fig-stagnation
```{image} ../Images/Diagrams/stagnation-point.svg
:alt: Streamlines of a uniform stream curving around a circular body. The central streamline runs along the axis and ends at a dot S on the front of the body, labelled p stag. Arrows on the left mark the oncoming stream U 0 at pressure p 0.
:class: dark:hidden
```
```{image} ../Images/Diagrams/stagnation-point-dark.svg
:alt: Streamlines of a uniform stream curving around a circular body. The central streamline runs along the axis and ends at a dot S on the front of the body, labelled p stag. Arrows on the left mark the oncoming stream U 0 at pressure p 0.
:class: hidden dark:block
```
Flow around a bluff body showing the stagnation point. The dividing streamline ends at the stagnation point $S$, where the flow is brought to rest and the pressure rises to $p_{\text{stag}}$.
::::

Suppose a stream has uniform speed $U_0$ and pressure $p_0$ far from an obstacle. As it flows around a bluff body, the flow must slow down in front, creating a **dividing streamline** that separates fluid passing on either side. This streamline ends at a **stagnation point** where the velocity is zero.

Applying Bernoulli's equation from the free stream to the stagnation point:
$$
\frac{1}{2}\rho U_0^2 + p_0 = 0 + p_{\text{stag}}
$$

**Stagnation Pressure:**
```{math}
:label: eq-stagnation-pressure
p_{\text{stag}} = p_0 + \frac{1}{2}\rho U_0^2
```

The pressure $p_{\text{stag}}$ is the **total** or **Pitot pressure** (also called the **total head**), differing from the static pressure $p_0$ by the **dynamic pressure** $\frac{1}{2}\rho U_0^2$.

### The Pitot Tube

::::{figure}
:label: fig-pitot
```{image} ../Images/Diagrams/pitot-tube.svg
:alt: A channel with flow U 0 from the left. An L-shaped tube faces upstream at mid-depth and rises to a vertical column; a second column rises from a tap in the channel wall. The liquid in the first column stands higher than in the second by Delta h.
:class: dark:hidden
```
```{image} ../Images/Diagrams/pitot-tube-dark.svg
:alt: A channel with flow U 0 from the left. An L-shaped tube faces upstream at mid-depth and rises to a vertical column; a second column rises from a tap in the channel wall. The liquid in the first column stands higher than in the second by Delta h.
:class: hidden dark:block
```
Pitot tube for measuring flow velocity via pressure measurement The tube facing upstream senses the stagnation pressure $p_{\text{stag}}$; the tap in the wall, normal to the flow, senses the static pressure $p_0$. The difference in level $\Delta h$ measures $p_{\text{stag}} - p_0 = \tfrac{1}{2}\rho U_0^2$.
::::

A Pitot tube consists of a tube directed into the stream with a small central hole connected to a manometer. At equilibrium, there is no flow through the tube, so the measured pressure is the total pressure:
$$
U_0 = \sqrt{\frac{2(p_{\text{stag}} - p_0)}{\rho}}
$$

The static pressure $p_0$ can be obtained from a **static tube** oriented normal to the flow.

### Geodynamic Application: Dynamic Pressure on Lithosphere

The concept of dynamic pressure is relevant to understanding forces on the lithosphere. For mantle flow with velocity $U$ impinging on the base of the lithosphere, the dynamic pressure is:
$$
p_{\text{dyn}} = \frac{1}{2}\rho U^2
$$

For typical mantle flow $U \sim 50$ mm/yr $= 1.6 \times 10^{-9}$ m/s and $\rho = 3300$ kg/m³:
$$
p_{\text{dyn}} \sim \frac{1}{2} \times 3300 \times (1.6 \times 10^{-9})^2 \sim 4 \times 10^{-15} \text{ Pa}
$$

This is negligible compared to lithostatic pressure (~GPa), confirming that dynamic pressure effects are unimportant in mantle convection—viscous stresses dominate.

(sec-vorticity)=
## Vorticity and circulation

The **vorticity** of a flow is the curl of its velocity,

$$
\boldsymbol{\omega} = \CURL \uv
$$

It measures the local rotation of the fluid: an element of fluid that is small enough to turn as a rigid body turns
at an angular velocity of $\boldsymbol{\omega} / 2$ (the rotation rate $\mathbf{W}$ of [](#sec-strain-rate)).
Vorticity is a property of each point in the flow, not of the flow as a whole, and a fluid can have vorticity even when
its streamlines are straight. In the shear flow $\uv = (\Lambda z, 0, 0)$, every streamline is parallel to the $x$
axis, but $\CURL \uv = (0, \Lambda, 0)$: an element of fluid carried along by this flow turns as well, because its top
moves faster than its bottom.

A useful vector identity relates the advective acceleration to vorticity:

```{math}
:label: eq-vorticity-identity
(\uv \cdot \GRAD)\uv = \GRAD\left(\frac{1}{2}|\uv|^2\right) - \uv \times \boldsymbol{\omega}
```

(Exercise 1), so that the Euler equation can be written as

$$
\frac{\partial \uv}{\partial t} + \GRAD\left(\frac{1}{2}|\uv|^2\right) - \uv \times \boldsymbol{\omega} = -\frac{1}{\rho}\GRAD p - \GRAD \Omega
$$

For a steady flow, $\uv \times \boldsymbol{\omega} = \GRAD \left( \tfrac{1}{2} |\uv|^2 + p / \rho + \Omega \right)$. The
left-hand side is perpendicular to both $\uv$ and $\boldsymbol{\omega}$, so the Bernoulli quantity
$\tfrac{1}{2} |\uv|^2 + p / \rho + \Omega$ is constant along streamlines, as we found in [](#eq-bernoulli), and also
along the lines that follow the vorticity. Where there is no vorticity at all, it is constant everywhere
([](#sec-irrotational)).

### Vortex lines and vortex tubes

**Vortex lines** are everywhere parallel to the vorticity, as streamlines are parallel to the velocity, and a bundle of
vortex lines forms a **vortex tube** ([](#fig-vortex-tube)). The vorticity, like the velocity of an incompressible
fluid, has no divergence,

$$
\DIV \boldsymbol{\omega} = \DIV (\CURL \uv) = 0
$$

for any velocity field. The argument we used for a stream tube ([](#sec-incompressible-flow)) then applies to a vortex
tube: no vorticity crosses its wall, so the flux of vorticity through every cross-section is the same,
$\int_S \boldsymbol{\omega} \cdot \mathbf{n} \, dS = \text{constant}$ along the tube. This flux is the **strength** of
the tube. For a thin tube, $\omega S$ is constant: where the tube is narrow, the vorticity is large. Vortex tubes
cannot begin or end inside the fluid; they close on themselves (a smoke ring) or end on a boundary (a whirlpool,
which ends on the bottom of the bath and at the free surface).

::::{figure}
:label: fig-vortex-tube
```{image} ../Images/Diagrams/vortex-tube.svg
:alt: A tube made of vortex lines, narrower at one end. A closed circuit C wraps once around the tube. A second closed circuit C prime lies on the wall of the tube without going around it.
:class: dark:hidden
```
```{image} ../Images/Diagrams/vortex-tube-dark.svg
:alt: A tube made of vortex lines, narrower at one end. A closed circuit C wraps once around the tube. A second closed circuit C prime lies on the wall of the tube without going around it.
:class: hidden dark:block
```
A vortex tube. The circulation around a circuit $C$ that goes once around the tube is the strength of the tube; the
circulation around a circuit $C'$ that lies on the wall without going around the tube is zero.
::::

### Circulation

The **circulation** around a closed circuit $C$ is

$$
\Gamma = \oint_C \uv \cdot d\mathbf{x}
$$

and by Stokes' theorem it is equal to the flux of vorticity through any surface $S$ bounded by $C$,

$$
\oint_C \uv \cdot d\mathbf{x} = \int_S (\CURL \uv) \cdot \mathbf{n} \, dS
$$

The circulation around a circuit that goes once around a vortex tube is therefore the strength of the tube, whatever
the shape of the circuit ([](#fig-vortex-tube)). Turning this around, the component of vorticity in any direction is the
circulation per unit area around a small loop normal to that direction. For example, a fluid turning as a rigid body
at a rate $\Omega_r$ has speed $\Omega_r r$ at radius $r$; the circulation around a circle of radius $r$ is
$2 \pi r \cdot \Omega_r r = 2 \pi \Omega_r r^2$, and dividing by the area $\pi r^2$ gives a vorticity of
$2 \Omega_r$, twice the angular velocity.

(sec-vorticity-dynamics)=
### The Helmholtz vorticity equation

Taking the curl of the Euler equation, in the form above, removes the gradients (the curl of a gradient is zero) and
leaves an equation for the vorticity alone. With the identity
$\CURL (\uv \times \boldsymbol{\omega}) = (\boldsymbol{\omega} \cdot \GRAD) \uv - (\uv \cdot \GRAD) \boldsymbol{\omega}$,
which holds when both $\uv$ and $\boldsymbol{\omega}$ have zero divergence, the result for an incompressible,
inviscid fluid of uniform density is the **Helmholtz vorticity equation**,

```{math}
:label: eq-helmholtz-vorticity
\frac{D \boldsymbol{\omega}}{D t} = \frac{\partial \boldsymbol{\omega}}{\partial t} + (\uv \cdot \GRAD) \boldsymbol{\omega} = (\boldsymbol{\omega} \cdot \GRAD) \uv
```

The pressure has gone, and so has gravity. The right-hand side is $\omega \, \partial \uv / \partial s$, where $s$ is
the distance along a vortex line, so it measures how the velocity changes along the line. The part of that change
along the line **stretches** the vortex line, and stretching increases the vorticity in proportion; this is why a
whirlpool spins faster as it is drawn down the drain. The part across the line **turns** the vortex line, carrying
vorticity from one direction into another. There is no term that creates vorticity where there is none:
[](#eq-helmholtz-vorticity) only moves, stretches and turns the vorticity already present.

With viscosity, taking the curl of the Navier-Stokes equation adds a diffusion term,

$$
\frac{D \boldsymbol{\omega}}{D t} = (\boldsymbol{\omega} \cdot \GRAD) \uv + \nu \nabla^2 \boldsymbol{\omega}
$$

and in two dimensions, where the vorticity is normal to the plane of the flow and cannot be stretched or turned, this
is a diffusion equation for the single component of vorticity, $D\omega / Dt = \nu \nabla^2 \omega$. Vorticity
diffuses through a fluid at a rate set by the kinematic viscosity, in the same way that heat diffuses at a rate set by
the thermal diffusivity. If the density varies, buoyancy is a source of vorticity: this is what drives convection,
and the corresponding equation is in [](./nondimensional-equations.md).

### Kelvin's circulation theorem

Consider a closed circuit made of fluid elements, which moves and deforms with the flow. For an incompressible,
inviscid fluid in which the body force has a potential, the circulation around this circuit does not change:

$$
\frac{D \Gamma}{D t} = \frac{D}{D t} \oint_C \uv \cdot d\mathbf{x} = 0
$$

To see this, differentiate under the integral sign,

$$
\frac{D \Gamma}{D t} = \oint_C \frac{D \uv}{D t} \cdot d\mathbf{x} + \oint_C \uv \cdot \frac{D (d\mathbf{x})}{D t}
$$

By the Euler equation, $D\uv/Dt = -\GRAD (p / \rho + \Omega)$. The line element $d\mathbf{x}$ joins two neighbouring
fluid elements whose velocities differ by $d\uv$, so $D(d\mathbf{x})/Dt = d\uv$ and
$\uv \cdot d\uv = d(\tfrac{1}{2}|\uv|^2)$. Both integrands are then exact differentials,

$$
\frac{D \Gamma}{D t} = \oint_C d\left( -\frac{p}{\rho} - \Omega + \frac{1}{2} |\uv|^2 \right) = 0
$$

because the quantity in brackets has a single value at each point and returns to it after one circuit.

Kelvin's theorem has two consequences.

- **Vortex lines move with the fluid** (Helmholtz). A circuit $C'$ on the wall of a vortex tube that does not go
  around the tube has zero circulation ([](#fig-vortex-tube)), and it keeps zero circulation as it moves, so the
  fluid that forms a vortex tube at one time forms a vortex tube at all later times, with the same strength. In an
  inviscid fluid, vortex lines are frozen into the fluid. As a tube is stretched, its cross-section shrinks and its
  vorticity, the circulation per unit area, grows.
- **A flow that starts without vorticity stays without vorticity.** If every circuit has zero circulation at one time,
  every circuit has zero circulation at all later times. A flow started from rest is irrotational, so an inviscid
  flow started from rest remains irrotational.

### Where vorticity comes from

If neither the Helmholtz equation nor Kelvin's theorem can create vorticity in a fluid of uniform density, where does
it come from? From the boundaries. A fluid set in motion suddenly from rest, by an impulse, has no time for viscosity
to act: integrating the Euler equation over a short interval $\delta t$ gives $\uv = -\GRAD P / \rho$, where
$P = \int_0^{\delta t} p \, dt$ is the impulsive pressure, and this velocity has no curl. Vorticity appears first at
the walls, where a viscous fluid must match the wall's velocity and an inviscid one slips past it.

Inviscid theory represents that slip as a **vortex sheet**: a layer of thickness $\delta$ across which the tangential
velocity changes by $\Delta u$, with vorticity $\Delta u / \delta$, in the limit $\delta \to 0$ with $\Delta u$ fixed.
In a real fluid, viscosity spreads the sheet into a boundary layer of finite thickness, and the vorticity in it
diffuses and is carried out into the flow. Following the circulation around a small circuit straddling a wall shows
that vorticity is generated there only by a pressure gradient along the wall and by the acceleration of the wall;
viscosity then redistributes it. The failures of inviscid theory near walls, such as the separation of the flow from
a body and the wake behind it, come from vorticity that inviscid theory cannot release from the wall
([](#sec-boundary-layers)).

### Line vortices

A thin, strong vortex tube with irrotational flow around it, such as a tornado, a whirlpool or the vortex over a
drain, can be represented by a **line vortex** of zero thickness. Every circuit around the line has the same
circulation $\kappa$, and every circuit that does not go around it has none. For a straight line vortex along the $z$
axis, symmetry gives a velocity that is purely azimuthal, $v_\theta(r)$, and the circulation around a circle of
radius $r$ is $2 \pi r v_\theta = \kappa$, so

```{math}
:label: eq-line-vortex
v_r = 0, \qquad v_\theta = \frac{\kappa}{2 \pi r}
```

Each element of fluid travels in a circle around the vortex, but none of them rotates: the vorticity is zero
everywhere except on the line itself, where the speed becomes infinite. A real vortex has a core of finite size,
rotating nearly as a rigid body, inside which viscosity keeps the velocity finite. The line vortex is the vortex of
the complex potential in [](#sec-complex-potential). A line vortex moves with the fluid around it (Helmholtz), and
since its own velocity field has no net effect on it, it moves with the velocity induced by other vortices and by
boundaries (Exercise 16).

(sec-irrotational)=
## Irrotational Flow and Velocity Potential

### Definition

A flow is **irrotational** if the vorticity vanishes everywhere:
$$
\CURL \uv = \mathbf{0}
$$

From vector calculus, any irrotational vector field can be expressed as the gradient of a scalar **velocity potential** $\phi$:
```{math}
:label: eq-velocity-potential
\uv = \GRAD \phi
```

### Incompressible Irrotational Flow

For incompressible flow, $\DIV \uv = 0$. Substituting [](#eq-velocity-potential):
$$
\DIV (\GRAD \phi) = \nabla^2 \phi = 0
$$

**Laplace's Equation:**
```{math}
:label: eq-laplace
\nabla^2 \phi = 0
```

This is the governing equation for incompressible, irrotational (potential) flow. Laplace's equation is linear and has extensive mathematical theory, making potential flows analytically tractable.

### Bernoulli's Equation for Irrotational Flow

For irrotational flow, [](#eq-vorticity-identity) gives:
$$
(\uv \cdot \GRAD)\uv = \GRAD\left(\frac{1}{2}|\uv|^2\right)
$$

The unsteady Euler equation becomes:
$$
\frac{\partial \uv}{\partial t} + \GRAD\left(\frac{1}{2}|\uv|^2\right) = -\frac{1}{\rho}\GRAD p - \GRAD \Omega
$$

Since $\uv = \GRAD \phi$:
$$
\GRAD\left(\frac{\partial \phi}{\partial t}\right) + \GRAD\left(\frac{1}{2}|\GRAD \phi|^2\right) = -\frac{1}{\rho}\GRAD p - \GRAD \Omega
$$

Integrating:

**Unsteady Bernoulli's Equation (irrotational):**
```{math}
:label: eq-unsteady-bernoulli
\frac{\partial \phi}{\partial t} + \frac{1}{2}|\GRAD \phi|^2 + \frac{p}{\rho} + \Omega = f(t)
```

where $f(t)$ is an arbitrary function of time (can be absorbed into $\phi$ by redefining the potential).

For **steady** irrotational flow:
```{math}
:label: eq-steady-irrotational-bernoulli
\frac{1}{2}|\uv|^2 + \frac{p}{\rho} + \Omega = \text{constant everywhere}
```

Unlike the general case [](#eq-bernoulli), Bernoulli's constant is the **same on all streamlines** for irrotational flow.

### Geodynamic Relevance of Potential Flow

While the mantle is highly viscous and far from inviscid, potential flow concepts remain relevant:

1. **Core Dynamics**: The liquid outer core has low viscosity; large-scale flow may approximate potential flow away from boundaries
2. **Atmospheric/Ocean Circulation**: Geostrophic flows in rotating systems often have irrotational components
3. **Crustal Fluids**: Groundwater flow in porous media often satisfies Laplace's equation
4. **Mathematical Methods**: Analytical techniques from potential flow transfer to other Laplacian fields (temperature, pressure in porous media)

## Stream Function (2D Flows)

For two-dimensional incompressible flow in the $x$-$y$ plane, we can define a **stream function** $\psi(x,y)$ such that:
```{math}
:label: eq-stream-function
u = \frac{\partial \psi}{\partial y}, \quad v = -\frac{\partial \psi}{\partial x}
```

This automatically satisfies incompressibility:
$$
\DIV \uv = \frac{\partial u}{\partial x} + \frac{\partial v}{\partial y} = \frac{\partial^2 \psi}{\partial x \partial y} - \frac{\partial^2 \psi}{\partial y \partial x} = 0
$$

### Properties of Stream Function

1. **Streamlines** are curves of constant $\psi$
2. **Volume flux** between two streamlines equals $\Delta \psi$
3. For **irrotational** 2D flow: $\nabla^2 \psi = 0$ (Laplace's equation)

### Relationship to Velocity Potential (2D)

For 2D irrotational flow, both $\phi$ and $\psi$ exist:
$$
u = \frac{\partial \phi}{\partial x} = \frac{\partial \psi}{\partial y}, \quad v = \frac{\partial \phi}{\partial y} = -\frac{\partial \psi}{\partial x}
$$

These are the **Cauchy-Riemann equations**, indicating that $\phi$ and $\psi$ are harmonic conjugates. This connects potential flow to complex analysis.

(sec-complex-potential)=
## Complex Potential (2D Flows)

For 2D incompressible, irrotational flow, we can define a **complex potential**:
$$
F(z) = \phi(x,y) + i\psi(x,y)
$$

where $z = x + iy$ is the complex coordinate.

The **complex velocity** is:
$$
w(z) = \frac{dF}{dz} = u - iv
$$

This powerful formulation allows us to use complex analysis to solve flow problems. Standard complex functions generate useful flow patterns:

- **Uniform flow**: $F = U_0 z$
- **Source/Sink**: $F = \frac{Q}{2\pi}\ln z$
- **Vortex**: $F = -i\frac{\Gamma}{2\pi}\ln z$
- **Doublet**: $F = \frac{\mu}{z}$

Superposition of these elementary solutions can model complex flows around obstacles.

(sec-cylinder-flow)=
## Flow past a cylinder

What is the flow of a uniform stream $U$ past a circular cylinder of radius $a$, and what force does the stream exert
on the cylinder? Every element of fluid arrives from far upstream, where the stream is uniform and has no vorticity. In
two dimensions the vorticity of each element is conserved (the Helmholtz equation [](#eq-helmholtz-vorticity) has no stretching or turning
term when $\boldsymbol{\omega}$ is normal to the plane of the flow), so the flow is irrotational everywhere and the
stream function satisfies Laplace's equation outside the cylinder. In polar coordinates $(r, \theta)$ centred on the
cylinder, with $v_r = r^{-1} \partial \psi / \partial \theta$ and $v_\theta = -\partial \psi / \partial r$ (Exercise 18),

$$
\frac{1}{r} \frac{\partial}{\partial r} \left( r \frac{\partial \psi}{\partial r} \right) + \frac{1}{r^2} \frac{\partial^2 \psi}{\partial \theta^2} = 0, \qquad r > a
$$

No fluid crosses the surface, so $v_r = 0$ at $r = a$ for every $\theta$, which makes the surface a streamline: $\psi$ is
constant on $r = a$. Far away the stream is uniform, so $\psi \to U y = U r \sin\theta$ as $r \to \infty$. The far-field
condition suggests $\psi = f(r) \sin\theta$, and substituting gives

$$
r^2 f'' + r f' - f = 0
$$

whose solutions are $f = r$ and $f = 1/r$. The combination that is uniform far away and zero on the cylinder is

```{math}
:label: eq-cylinder-psi
\psi = U \left( r - \frac{a^2}{r} \right) \sin\theta
```

with velocity

$$
v_r = U \left( 1 - \frac{a^2}{r^2} \right) \cos\theta, \qquad v_\theta = -U \left( 1 + \frac{a^2}{r^2} \right) \sin\theta
$$

On the surface, $v_\theta = -2U \sin\theta$: the fluid comes to rest at the front and back ($\theta = \pi$ and $0$) and
moves at twice the stream speed over the top and bottom. These are the streamlines of [](#fig-stagnation).

We found the velocity without the pressure, and without the non-linear momentum equation. The vorticity equation does
not contain the pressure (the curl of a gradient is zero), and it told us the flow was irrotational; continuity, built
into $\psi$, did the rest. The pressure follows afterwards from Bernoulli's equation, which holds everywhere in an
irrotational flow [](#eq-steady-irrotational-bernoulli). On the surface,

$$
p = p_0 + \frac{1}{2} \rho U^2 \left( 1 - 4 \sin^2\theta \right)
$$

where $p_0$ is the pressure far upstream. This distribution is the same on the front of the cylinder as on the back,
so the pressure pushes the cylinder upstream exactly as hard as it pushes it downstream, and there is no force on it.
The same is true of steady irrotational flow past a body of any shape. This is **d'Alembert's paradox**, and anyone
who has cycled into a headwind knows it is wrong. The reason is in the thin layer next to the surface where the
inviscid solution, which slips past the wall at speed $2U \sin\theta$, cannot be correct
([](#sec-boundary-layers)).

### Circulation and lift

The stream function [](#eq-cylinder-psi) is not the only irrotational flow that satisfies both boundary conditions.
The line vortex [](#eq-line-vortex) is irrotational, its streamlines are circles, and it can be added to any solution
without disturbing either condition. With a vortex of clockwise circulation $\kappa$ at the centre,

```{math}
:label: eq-cylinder-circulation
\psi = U \left( r - \frac{a^2}{r} \right) \sin\theta + \frac{\kappa}{2 \pi} \ln \frac{r}{a}
```

Irrotationality alone cannot fix $\kappa$: a circuit around the cylinder cannot be shrunk to a point without leaving
the fluid, so its circulation need not be zero. On the surface,

$$
v_\theta = -2U \sin\theta - \frac{\kappa}{2 \pi a}
$$

The swirl adds to the stream over the top of the cylinder and opposes it underneath. The stagnation points are where
$\sin\theta = -B$, with $B = \kappa / 4 \pi U a$; they move down the cylinder as $B$ increases, merge at the bottom when
$B = 1$, and for $B > 1$ a single stagnation point lies in the fluid below the cylinder ([](#fig-cylinder-circulation)).

::::{figure}
:label: fig-cylinder-circulation
```{image} ../Images/Diagrams/cylinder-circulation.svg
:alt: Three panels of streamlines past a circular cylinder, for B equal to one half, one and three halves, with a clockwise arrow kappa inside each cylinder. For B one half, two stagnation points sit on the lower half of the cylinder. For B equal to one they merge at the bottom. For B three halves, closed streamlines circle the cylinder and a single stagnation point, where two heavier streamlines cross, lies below it.
:class: dark:hidden
```
```{image} ../Images/Diagrams/cylinder-circulation-dark.svg
:alt: Three panels of streamlines past a circular cylinder, for B equal to one half, one and three halves, with a clockwise arrow kappa inside each cylinder. For B one half, two stagnation points sit on the lower half of the cylinder. For B equal to one they merge at the bottom. For B three halves, closed streamlines circle the cylinder and a single stagnation point, where two heavier streamlines cross, lies below it.
:class: hidden dark:block
```
Uniform flow from the left past a cylinder with clockwise circulation $\kappa$, for three values of
$B = \kappa / 4 \pi U a$. The streamlines are equally spaced in $\psi$, so they are closer together where the flow is
faster. Dots mark the stagnation points; the heavier lines are the dividing streamlines through them.
::::

Bernoulli's equation now gives a surface pressure

$$
p = \text{constant} - \rho \left( 2 U^2 \sin^2\theta + \frac{U \kappa}{\pi a} \sin\theta \right)
$$

which is lower on top, where the fluid is faster, than underneath. The force per unit length on the cylinder is
$-\oint p \, \mathbf{n} \, a \, d\theta$, with $\mathbf{n} = (\cos\theta, \sin\theta)$. The drag, along the stream, is
still zero, but there is a force across the stream (Exercise 20),

```{math}
:label: eq-kutta-joukowski
L = \rho U \kappa
```

per unit length. This is the **Kutta–Joukowski theorem**, and like d'Alembert's result it holds for a body of any
shape: the lift depends on the shape only through the circulation. Circulation is how a wing lifts an aircraft, and
how a spinning ball swerves.

Where does the circulation around a wing come from? An aircraft at rest has none. As it accelerates, the boundary
layer at the sharp trailing edge of the wing is shed and rolls up into a **starting vortex** that is left behind on the
runway. By Kelvin's theorem, the circulation around a circuit large enough to enclose both the wing and the starting
vortex remains zero, so the wing carries a circulation equal and opposite to that of the starting vortex. A spoon
drawn through a cup of coffee leaves a similar pair of vortices, one from each edge.

(sec-boundary-layers)=
## Boundary layers

How can a very small viscosity matter? The Reynolds number $Re = U L / \nu$ compares the advective acceleration in the
Navier-Stokes equation with the viscous term. A cricket ball 75 mm across bowled at 28 m s$^{-1}$ in air
($\nu = 1.5 \times 10^{-5}$ m$^2$ s$^{-1}$) has $Re \approx 1.4 \times 10^5$, and the viscous term is negligible over
most of the flow. It cannot be negligible everywhere, because the fluid touching the ball moves with the ball and the
inviscid solution slips past it. The adjustment from one to the other happens in a thin **boundary layer**, thin
enough that the viscous term there is as large as the advection.

Take $x$ along the wall, over a distance $L$, and $y$ across the layer, whose thickness is $\delta \ll L$. In steady
two-dimensional flow, continuity ($\partial u / \partial x + \partial v / \partial y = 0$) makes the velocity across the
layer $v \sim U \delta / L$, and both advective terms in the $x$ momentum equation are then of size $U^2 / L$. Of the two
viscous terms, $\nu \partial^2 u / \partial y^2 \sim \nu U / \delta^2$ is larger than $\nu \partial^2 u / \partial x^2$
by $(L / \delta)^2$. Balancing advection against it gives the thickness,

```{math}
:label: eq-boundary-layer-thickness
\delta \sim \left( \frac{\nu L}{U} \right)^{1/2} = L \, Re^{-1/2}
```

In the $y$ momentum equation, every term except the pressure gradient is smaller by a factor $\delta / L$ than its
counterpart in the $x$ equation, so $\partial p / \partial y \approx 0$: the pressure is the same through the layer as
in the flow just outside it. If that outer flow has speed $U_e(x)$ along the wall, Bernoulli's equation gives
$-\rho^{-1} dp/dx = U_e \, dU_e / dx$, and the **boundary-layer equations** are

```{math}
:label: eq-boundary-layer
u \frac{\partial u}{\partial x} + v \frac{\partial u}{\partial y} = U_e \frac{d U_e}{d x} + \nu \frac{\partial^2 u}{\partial y^2},
\qquad
\frac{\partial u}{\partial x} + \frac{\partial v}{\partial y} = 0
```

with $u = v = 0$ on the wall and $u \to U_e$ outside the layer. The outer, inviscid flow sets the pressure; the layer
adjusts to it. The equations have the form of a diffusion equation in which the distance downstream plays the part of
time, and momentum (or vorticity) diffuses away from the wall while it is carried along. A thermal boundary layer has
the same form, with heat diffusing from a cold surface into fluid carried along it; this is the structure of the
lithosphere and of the boundary layers of mantle convection, whose thickness grows as $(\kappa x / U)^{1/2}$
([](#sec-rb-boundary-layers)).

### The boundary layer on a flat plate

For a thin flat plate edge-on to a uniform stream, $U_e = U$ and there is no pressure gradient. With a stream function
($u = \partial \psi / \partial y$, $v = -\partial \psi / \partial x$), the boundary-layer equations have a similarity
solution (Exercise 21)

$$
\psi = (2 \nu U x)^{1/2} f(\chi), \qquad \chi = y \left( \frac{U}{2 \nu x} \right)^{1/2}
$$

in which the velocity $u = U f'(\chi)$ depends on $y$ and $x$ only through the combination $\chi$, and $f$ satisfies
the **Blasius equation**

```{math}
:label: eq-blasius
f''' + f f'' = 0, \qquad f(0) = f'(0) = 0, \quad f'(\infty) = 1
```

It has no solution in closed form, but it is easily integrated numerically: guess $f''(0)$, integrate outwards, and
adjust the guess until $f' \to 1$. The result is $f''(0) = 0.4696$, and $u$ reaches $0.99 U$ at $\chi \approx 3.5$, so
the boundary layer grows as the square root of the distance from the leading edge,

$$
\delta_{99} \approx 4.9 \left( \frac{\nu x}{U} \right)^{1/2}
$$

([](#fig-blasius-layer)). The layer thickens because the wall has been slowing the fluid for longer, and the slowing
has diffused further out. The stress on the plate is

$$
\tau = \rho \nu \left. \frac{\partial u}{\partial y} \right|_{y = 0} = 0.332 \, \rho U^2 \left( \frac{\nu}{U x} \right)^{1/2}
$$

and it decreases downstream as the layer thickens.

::::{figure}
:label: fig-blasius-layer
```{image} ../Images/Diagrams/blasius-layer.svg
:alt: A uniform stream U from the left meets the leading edge of a flat plate. At two stations along the plate, velocity arrows grow from zero at the plate to the stream speed. A dashed curve delta of x rises from the leading edge as a square root, marking the edge of the layer; the second profile is thicker than the first.
:class: dark:hidden
```
```{image} ../Images/Diagrams/blasius-layer-dark.svg
:alt: A uniform stream U from the left meets the leading edge of a flat plate. At two stations along the plate, velocity arrows grow from zero at the plate to the stream speed. A dashed curve delta of x rises from the leading edge as a square root, marking the edge of the layer; the second profile is thicker than the first.
:class: hidden dark:block
```
The boundary layer on a flat plate. The profiles are the Blasius solution $u = U f'(\chi)$; the dashed curve is
$\delta_{99}(x)$, where $u = 0.99 U$. The thickness of the layer is exaggerated.
::::

The boundary layer is thin. On a wing of chord 3 m moving at 200 m s$^{-1}$, $\delta_{99}$ at the trailing edge is
$4.9 \, (1.5 \times 10^{-5} \times 3 / 200)^{1/2} \approx 2.3$ mm. This assumes the layer stays laminar. In a
turbulent layer, eddies carry momentum across the layer far more effectively than molecular viscosity does, as if
$\nu$ were larger by an order of magnitude or more, and the layer is correspondingly thicker.

Across the layer the velocity changes from $0$ to $U$, so the layer is where the flow's vorticity is,
$\omega \approx -\partial u / \partial y$, with a total $\int \omega \, dy = -U$ that does not depend on the thickness.
Seen from outside, the boundary layer is the vortex sheet of inviscid theory ([](#sec-vorticity)), spread out by
viscosity.

### Separation

Over the front of a cylinder the outer flow speeds up, from rest at the stagnation point to $2U$ at the top, and the
pressure falls along the wall. Over the rear it slows down again and the pressure rises. A rising pressure (an
**adverse pressure gradient**) pushes back on the fluid in the boundary layer, and the fluid nearest the wall, which
has been slowed most, has the least momentum to resist it. At the wall, where $u = v = 0$, the boundary-layer equation
[](#eq-boundary-layer) reduces to

$$
\nu \left. \frac{\partial^2 u}{\partial y^2} \right|_{y = 0} = \frac{1}{\rho} \frac{d p}{d x}
$$

so an adverse gradient bends the profile back near the wall. If the pressure rises far enough, the shear at the wall
falls to zero, and beyond that point the fluid next to the wall flows backwards. The boundary layer **separates**: the
streamline that divides the forward flow from the reversed flow leaves the wall at the separation point $S$, and the
layer, with its vorticity, is carried out into the stream ([](#fig-separation)). In terms of vorticity, the adverse
pressure gradient generates vorticity at the wall of the opposite sign to that in the layer
([](#sec-vorticity)), faster than diffusion can carry the layer's own vorticity down to the wall.

::::{figure}
:label: fig-separation
```{image} ../Images/Diagrams/separation.svg
:alt: Flow from left to right along a wall, with an arrow labelled minus dp by dx pointing upstream above the flow. Three velocity profiles: the first is an ordinary boundary-layer profile; the second, at point S on the wall, leaves the wall vertically with zero slope; the third has flow reversed close to the wall. A heavier line leaves the wall at S and rises downstream, with a leftward arrow of reversed flow beneath it.
:class: dark:hidden
```
```{image} ../Images/Diagrams/separation-dark.svg
:alt: Flow from left to right along a wall, with an arrow labelled minus dp by dx pointing upstream above the flow. Three velocity profiles: the first is an ordinary boundary-layer profile; the second, at point S on the wall, leaves the wall vertically with zero slope; the third has flow reversed close to the wall. A heavier line leaves the wall at S and rises downstream, with a leftward arrow of reversed flow beneath it.
:class: hidden dark:block
```
Separation of a boundary layer in a rising pressure. The pressure force, $-\partial p / \partial x$, points upstream. At
the separation point $S$ the shear at the wall is zero; downstream of it the flow next to the wall is reversed and the
dividing streamline (heavier line) leaves the wall. The profiles are schematic.
::::

Once the flow separates from a cylinder, the pressure behind it never recovers to the value on the front, and the
difference is a **form drag**, in addition to the viscous stress on the surface. This resolves d'Alembert's paradox:
the inviscid solution is a good description of the flow ahead of the cylinder and outside the boundary layer, and a
poor one behind it. Separation is what streamlining avoids. A body that tapers gently at the rear keeps the adverse
pressure gradient weak, and the layer stays attached.

The flow past a cylinder changes with the Reynolds number $Re = U d / \nu$, based on the diameter $d$:

| $Re$ | Flow past a cylinder |
| --- | --- |
| $< 1$ | Attached and nearly symmetric fore and aft; viscosity acts everywhere ([](./stokes-flow-applications.md)) |
| $\sim 5$ to $40$ | Separated, with a pair of steady eddies attached behind the cylinder |
| $\sim 40$ to a few thousand | The eddies are shed alternately from each side, forming a regular **von Kármán vortex street** |
| $10^3$ to $10^5$ | The laminar layer separates near the widest point and the wake is turbulent |
| $\gtrsim 3 \times 10^5$ | The layer becomes turbulent before it separates, separation moves rearward, the wake narrows and the drag falls sharply |

Vortex streets can be seen in satellite images of clouds downwind of mountainous islands, at a scale of tens of
kilometres. The fall in drag at the highest Reynolds numbers is why golf balls are dimpled: the dimples make the
boundary layer turbulent, which delays separation.

None of this applies directly to the mantle, where $Re$ is about $10^{-20}$ and viscosity acts everywhere. The
boundary layers of mantle convection are thermal, and they obey the same scaling as [](#eq-boundary-layer-thickness)
with the thermal diffusivity in place of $\nu$.

(sec-inviscid-flows-exercises)=
## Exercises

:::{note} Solutions
:class: solutions-link
Exercises marked {sup}`★` have worked solutions in [](#sol-inviscid-flows).
:::

### Exercise 1: Vector Identity {sup}`★`

Prove the vector identity:
$$
\GRAD(\mathbf{a} \cdot \mathbf{b}) = (\mathbf{b} \cdot \GRAD)\mathbf{a} + (\mathbf{a} \cdot \GRAD)\mathbf{b} + \mathbf{b} \times (\CURL \mathbf{a}) + \mathbf{a} \times (\CURL \mathbf{b})
$$

Hence show that:
$$
(\uv \cdot \GRAD)\uv = \GRAD\left(\frac{1}{2}|\uv|^2\right) - \uv \times \boldsymbol{\omega}
$$

where $\boldsymbol{\omega} = \CURL \uv$ is the vorticity.

### Exercise 2: Channel Flow with Constriction {sup}`★`

A uniform straight open rectangular channel carries water flow of mean speed $U$ and depth $h$. The channel has a constriction that reduces its width by half, and it is observed that the depth of water in the constriction is only $h/2$.

By applying Bernoulli's theorem to a surface streamline, find $U$ in terms of $g$ and $h$.

### Exercise 3: Pressure on Buildings {sup}`★`

Explain why there is an increase in pressure on the side of a building facing the wind. Estimate the force per unit area on a building face when the wind speed is 100 km/hr.

**Hint**: Consider the stagnation point concept.

### Exercise 4: Curl and Divergence

Calculate the curl and divergence of the Cartesian velocity field:
$$
\uv = \left[z - \frac{2x}{r}, 2y - 3z - \frac{2y}{r}, x - 3y - \frac{2z}{r}\right]
$$

where $r = \sqrt{x^2 + y^2 + z^2}$. Is this flow incompressible or irrotational? What is the circulation around the
circle $x^2 + y^2 = 9$, $z = 0$?

### Exercise 5: Bernoulli Paradox {sup}`★`

Hold two sheets of paper parallel to each other with a small gap between them. Blow air between the sheets. Contrary to intuition, the sheets move **together** rather than apart.

Explain this phenomenon using Bernoulli's equation, assuming steady flow.

### Exercise 6: Balloon Deflation {sup}`★`

Using Bernoulli's equation:

a) Show that air from a balloon at excess pressure $p_1$ above atmospheric will emerge with approximate speed $\sqrt{2p_1/\rho}$

b) Find the depth of water in steady state in a vessel that is filled at constant rate $3 \times 10^{-5}$ m³/s and has a waste pipe of length 0.01 m and cross-sectional area $2 \times 10^{-5}$ m² protruding vertically below its base

### Exercise 7: Post in River {sup}`★`

A vertical round post stands in a river, and it is observed that the water level at the upstream face of the post is slightly higher than the level at some distance to either side.

a) Explain why this occurs

b) Find the increase in height in terms of surface stream speed $U$ and acceleration of gravity $g$

c) Estimate the increase in height for a stream with undisturbed surface speed 1 m/s

### Exercise 8: Velocity Potential for Simple Flows

For each of the following velocity fields, determine if the flow is irrotational. If so, find the velocity potential $\phi$:

a) $\uv = (y, -x, 0)$ (rigid body rotation)

b) $\uv = (x, y, 0)$ (radial flow from origin)

c) $\uv = (kx, -ky, 0)$ (hyperbolic flow)

### Exercise 9: Geostrophic Flow in Core

The flow in Earth's liquid outer core is influenced by both buoyancy and rotation. Consider a simplified model where large-scale flow is approximately geostrophic (balanced by Coriolis and pressure gradient forces).

a) Estimate the typical velocity in the core using the geostrophic balance

b) Calculate the Reynolds number for core flow

c) Discuss whether inviscid flow approximations are appropriate

### Exercise 10: Magma Chamber Dynamics

A magma chamber at depth $h = 5$ km beneath a volcano has excess pressure $\Delta p = 50$ MPa relative to the surrounding rock. A conduit of diameter $d = 10$ m opens to the surface.

a) Estimate the exit velocity using Bernoulli's equation (assume inviscid flow)

b) Calculate the volume flux

c) Discuss limitations of the inviscid approximation for magma (typical viscosity $\eta \sim 10^3$ Pa·s)

### Exercise 11: Circulation in a shear flow {sup}`★`

Consider the shear flow $\uv = (\Lambda z, 0, 0)$. Take a circuit of fluid elements that is a circle (or a square) in
the $x$-$z$ plane at $t = 0$, and find its position at a later time $t$. Calculate the circulation around it at $t = 0$
and at later times, and show that the circulation per unit area is $\Lambda$ and does not change as the circuit
deforms.

### Exercise 12: A tornado {sup}`★`

A tornado can be approximated as a line vortex, in which the speed decreases as the inverse of the distance from the
axis. The wind speed is 20 m s$^{-1}$ at a radius of 2 km. What is the circulation? What is the wind speed at a radius
of 500 m?

### Exercise 13: Vorticity without rotation of the streamlines

For the velocity field $\uv = (xy, 0, 0)$, calculate the vorticity, and the circulation around the square with
corners $(1, 1, 0)$, $(-1, 1, 0)$, $(-1, -1, 0)$ and $(1, -1, 0)$. Is the flow irrotational?

### Exercise 14: An advected circuit {sup}`★`

At $t = 0$ a closed circuit of fluid elements is the circle $\mathbf{x} = (a \cos s, a \sin s, 0)$,
$0 \le s \le 2\pi$, and it is carried by the flow $\uv = (\alpha y, 0, 0)$. Find the position of each element of the
circuit at time $t$, in terms of its label $s$, and show that the circulation

$$
\Gamma = \oint_{C(t)} \uv \cdot d\mathbf{x} = \int_0^{2\pi} \uv \cdot \frac{\partial \mathbf{x}}{\partial s} \, ds
$$

does not change with time.

### Exercise 15: Vorticity in cylindrical polar coordinates {sup}`★`

Show that for a two-dimensional flow with velocity $(v_r, v_\theta, 0)$ in cylindrical polar coordinates, the vorticity
is

$$
\boldsymbol{\omega} = \left( 0, 0, \frac{1}{r} \frac{\partial (r v_\theta)}{\partial r} - \frac{1}{r} \frac{\partial v_r}{\partial \theta} \right)
$$

and use the result to show that the line vortex [](#eq-line-vortex) has no vorticity away from its axis.

### Exercise 16: A vortex in a corner

Inviscid fluid fills the corner $x \ge 0$, $y \ge 0$ between two rigid walls, and its motion is caused entirely by a
line vortex of strength $\kappa$ at $(x, y)$, which moves with the fluid around it. Show that the condition of no flow
through the walls is satisfied by adding image vortices of strength $-\kappa$ at $(-x, y)$ and $(x, -y)$ and of
strength $\kappa$ at $(-x, -y)$. Find the velocity the images induce at the vortex, and show that the vortex moves
along the path

$$
\frac{1}{x^2} + \frac{1}{y^2} = \text{constant}
$$

### Exercise 17: Reynolds number of a ball {sup}`★`

Estimate the Reynolds number of a ball of radius 10 cm thrown through air at 15 m s$^{-1}$. At what speed would the
same ball have the same Reynolds number in water? Take $\nu = 1.5 \times 10^{-5}$ m$^2$ s$^{-1}$ for air and
$10^{-6}$ m$^2$ s$^{-1}$ for water.

### Exercise 18: Properties of the stream function {sup}`★`

For a two-dimensional flow with stream function $\psi(x, y)$, $u = \partial \psi / \partial y$,
$v = -\partial \psi / \partial x$, show that

a) $(\uv \cdot \GRAD) \psi = 0$, so $\psi$ is constant along a streamline

b) $\uv = \CURL (\psi \hat{\mathbf{k}})$

c) in polar coordinates, $v_r = r^{-1} \partial \psi / \partial \theta$ and $v_\theta = -\partial \psi / \partial r$

### Exercise 19: Laplace's equation in polar coordinates

Show that in plane polar coordinates Laplace's equation $\partial^2 \psi / \partial x^2 + \partial^2 \psi / \partial y^2 = 0$
becomes

$$
\frac{1}{r} \frac{\partial}{\partial r} \left( r \frac{\partial \psi}{\partial r} \right) + \frac{1}{r^2} \frac{\partial^2 \psi}{\partial \theta^2} = 0
$$

and check that [](#eq-cylinder-psi) satisfies it.

### Exercise 20: Drag and lift on a cylinder {sup}`★`

For the flow [](#eq-cylinder-circulation) past a cylinder with clockwise circulation $\kappa$, use Bernoulli's equation
to find the pressure on the surface, and show that the force per unit length on the cylinder has no component along the
stream and a component $\rho U \kappa$ across it.

### Exercise 21: The Blasius similarity solution {sup}`★`

Show that the boundary-layer equations [](#eq-boundary-layer) with $U_e = U$ are satisfied by

$$
\psi = (2 \nu U x)^{1/2} f(\chi), \qquad \chi = y \left( \frac{U}{2 \nu x} \right)^{1/2}
$$

provided $f$ satisfies the Blasius equation [](#eq-blasius), and that the conditions on the wall and far from it become
$f(0) = f'(0) = 0$ and $f'(\infty) = 1$. What becomes of the condition $u = U$ at the leading edge, $x = 0$?

### Exercise 22: Viscous drag on a plate

Use the stress on a flat plate in a laminar boundary layer to show that the drag on one side of a plate of length $L$,
per unit width, is

$$
D = 0.664 \, \rho U^2 L \, Re_L^{-1/2}, \qquad Re_L = \frac{U L}{\nu}
$$

How does the drag change if the plate is made twice as long? Why is it less than twice as large?

## Summary

This chapter introduced inviscid flow theory and Bernoulli's equation, fundamental tools for understanding fluid motion:

1. **Bernoulli's equation** expresses energy conservation along streamlines in inviscid flow
2. **Stagnation pressure** occurs where flow velocity reaches zero
3. **Torricelli's theorem** describes drainage from reservoirs
4. **Irrotational flows** can be described by a velocity potential satisfying Laplace's equation
5. **Stream functions** provide an alternative description for 2D incompressible flow
6. **Complex potentials** enable powerful analytical solutions using complex analysis
7. **Vorticity** is carried, stretched and turned by an inviscid flow but not created in it (Helmholtz); the
   **circulation** around a circuit moving with the fluid is constant (Kelvin)
8. **Vorticity is generated at boundaries** and spread by viscosity, which is where inviscid theory fails
9. **Flow past a cylinder**: the irrotational solution exerts no drag (d'Alembert's paradox); with circulation
   $\kappa$ it exerts a lift $\rho U \kappa$ (Kutta–Joukowski)
10. **Boundary layers** have thickness $\sim L \, Re^{-1/2}$; in a rising pressure they **separate**, and the wake
    behind the body causes form drag

While geodynamic flows are generally viscous, inviscid theory provides:
- Fundamental insights into flow topology
- Limiting case benchmarks
- Mathematical techniques applicable to related fields
- Understanding of large-scale circulation patterns

The next chapter returns to viscous flow, in the limit that matters for the mantle, where viscosity dominates and
the vorticity equation becomes a balance between viscous diffusion and buoyancy.

## References

Further reading:

- @batchelor1967: *An Introduction to Fluid Dynamics* - comprehensive treatment of potential flow
- @acheson1990: *Elementary Fluid Dynamics* - accessible introduction with applications
