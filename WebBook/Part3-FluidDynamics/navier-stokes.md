---
authors: [lm]
numbering: {enumerator: "3.%s", title: {enabled: true, enumerator: "3"}}
---

# Equations of Motion: Euler and Navier–Stokes

In the previous section ([](../Part1-Fundamentals/conservation-laws.md)), we looked a very general way use conservation principles to construct equations describing how sources, fluxes and material transport of varous quantities balance one another through time. This approach can also be used to generate conservation equations for additional physical variables
(for example, angular momentum, electric current). 

One thing is still missing, though, and that is how we express the flux term for a quantity in terms of gradients in the quantity itself. We did this without any comment in the conservation of heat energy because we used Fourier's law  $\mathbf{F} = -k \nabla T$ to express the heat flux as a linear function of the temperature gradient. This is an empirical relationship that contains a physical constant that we are not able to derive from first principles.
This missing relationship is known as a **constitutive law**.

Conservation of momentum ([](#eq-momcons3)) gives the acceleration of an element of material in terms of the forces
on it,

$$
\rho \left( \frac{\partial \mathbf{v}}{\partial t} + (\mathbf{v} \cdot \nabla) \mathbf{v} \right) =
    \nabla \cdot \boldsymbol{\sigma} - \rho g \hat{\mathbf{z}}
$$

and conservation of mass, for an incompressible fluid ([](#eq-incompressible)), constrains the velocity,

$$
\nabla \cdot \mathbf{v} = 0
$$

These hold for any material. What makes them equations for a fluid is the constitutive law that gives the stress
$\boldsymbol{\sigma}$ in terms of the motion. This chapter builds it up in three steps: a fluid at rest, which carries
only a pressure; a moving fluid with no viscosity, which gives Euler's equation; and a viscous fluid, which gives
the Navier–Stokes equation.

(sec-pressure)=
## A fluid at rest: pressure

What distinguishes a fluid from a solid? A solid at rest can carry a shear stress: a drawn bow holds its shape. A
fluid at rest cannot. However small a shear stress is applied, the fluid flows, and it flows until the stress is
removed. Once it is moving, the fluid resists the motion: layers sliding past one another exert shear stresses on
each other, and these stresses depend on how fast the fluid is deforming. The property of the fluid that sets them is
its **viscosity**, made precise in [](#sec-viscosity). A fluid at rest is not deforming and carries no viscous stress,
so the traction on every surface is normal to it, and the same in every direction about a point (as we find by
balancing the forces on a small tetrahedron with three faces normal to the axes and one slanting face). The stress is
isotropic,

$$
\sigma_{ij} = -p \, \delta_{ij}
$$

where $p$ is the **pressure**. The minus sign makes the pressure positive when the fluid is in compression: the
pressure pushes inward on any surface, while a positive (tensile) stress pulls outward.

::::{figure}
:label: fig-pressure-gradient
```{image} ../Images/Diagrams/pressure-gradient-force.svg
:alt: A thin cylinder of fluid lying along a direction s, of length delta s and cross-sectional area A. A force arrow pA pushes on the left end, and a force arrow (p plus delta p) A pushes back on the right end.
:class: dark:hidden
```
```{image} ../Images/Diagrams/pressure-gradient-force-dark.svg
:alt: A thin cylinder of fluid lying along a direction s, of length delta s and cross-sectional area A. A force arrow pA pushes on the left end, and a force arrow (p plus delta p) A pushes back on the right end.
:class: hidden dark:block
```
The force on a thin cylinder of fluid lying along $s$. Pressure acts normal to every surface, so the curved wall
contributes nothing along $s$, and the net force is the difference between the pressures on the two ends.
::::

A uniform pressure exerts no net force on an element of fluid: it pushes equally on every side. Only a change in
pressure from place to place does. Take a thin cylinder of fluid of length $\delta s$ and cross-section $A$
([](#fig-pressure-gradient)). The pressure on the curved wall has no component along $s$, and the net force along $s$
from the two ends is

$$
p A - (p + \delta p) A = -\frac{\partial p}{\partial s} \, A \, \delta s = -\frac{\partial p}{\partial s} \, \delta V
$$

The pressure therefore exerts a force $-\nabla p$ per unit volume, directed from high pressure to low pressure; this
is what $\nabla \cdot \boldsymbol{\sigma}$ becomes when $\sigma_{ij} = -p \delta_{ij}$.

In a fluid at rest this force must balance the weight of the fluid, $-\rho g \hat{\mathbf{z}}$ per unit volume, with
$z$ pointing upward. The horizontal components give $\partial p / \partial x = \partial p / \partial y = 0$, so the
surfaces of equal pressure are horizontal, and the vertical component is the **hydrostatic equation**,

```{math}
:label: eq-hydrostatic
\frac{d p}{d z} = -\rho g
```

For a fluid of constant density, the pressure increases linearly with depth $d$ below a surface where $p = p_0$,

$$
p = p_0 + \rho g d
$$

In the Earth the same balance gives the **lithostatic pressure**: about 3 GPa at a depth of 100 km in rock with a
density of 3300 kg m$^{-3}$.

Summing the pressure over the surface of a body immersed in a fluid at rest gives **Archimedes' principle**: the net
force is upward and equal to the weight of the fluid the body displaces. A body lighter than the fluid it displaces
rises, and one that is heavier sinks. Buoyancy drives both thermal convection and the rise of diapirs (see
[](./stokes-flow-applications.md)), and the same balance, applied to blocks of lithosphere
floating on the mantle, is isostasy.

(sec-euler-equation)=
## An inviscid fluid: Euler's equation

The simplest model of a moving fluid ignores viscosity altogether: an **inviscid** fluid keeps only the
pressure, $\sigma_{ij} = -p \delta_{ij}$, even when the fluid moves. Then
$\nabla \cdot \boldsymbol{\sigma} = -\nabla p$, and [](#eq-momcons3) becomes **Euler's equation**,

```{math}
:label: eq-euler
\rho \left( \frac{\partial \mathbf{v}}{\partial t} + (\mathbf{v} \cdot \nabla) \mathbf{v} \right) =
    -\nabla p - \rho g \hat{\mathbf{z}}
```

These are three equations for four unknowns, the three components of velocity and the pressure. The fourth equation
is conservation of mass, which for an incompressible fluid is [](#eq-incompressible). Euler's equation is the starting
point for flows in which viscosity does not matter, such as the inviscid flows of
[](./inviscid-flows.md). It is difficult to solve because of the term
$(\mathbf{v} \cdot \nabla) \mathbf{v}$, which is non-linear in the velocity: if $\mathbf{v}_1$ and $\mathbf{v}_2$ are
two solutions, $\mathbf{v}_1 + \mathbf{v}_2$ is in general not a solution, and the methods that build solutions by
adding simple ones together do not apply.

:::{note} Worked example: a rotating tank of water
:class: dropdown

A tank of water turns at a constant rate $\Omega$ about a vertical axis, and the water turns with it, so that
$\mathbf{v} = (-\Omega y, \Omega x, 0)$. What is the pressure in the water, and what shape is its surface?

The flow is kinematically possible, because
$\nabla \cdot \mathbf{v} = \partial(-\Omega y)/\partial x + \partial(\Omega x)/\partial y = 0$. It is steady, so
Euler's equation is $\rho (\mathbf{v} \cdot \nabla) \mathbf{v} = -\nabla p - \rho g \hat{\mathbf{z}}$. Here
$(\mathbf{v} \cdot \nabla) \mathbf{v} = (-\Omega^2 x, -\Omega^2 y, 0)$, the centripetal acceleration, and the three
components are

$$
\frac{\partial p}{\partial x} = \rho \Omega^2 x, \qquad
\frac{\partial p}{\partial y} = \rho \Omega^2 y, \qquad
\frac{\partial p}{\partial z} = -\rho g
$$

Integrating the first gives $p = \tfrac{1}{2} \rho \Omega^2 x^2$ plus an arbitrary function of $y$ and $z$, and
likewise for the others. The only function consistent with all three is

$$
p = p_0 + \tfrac{1}{2} \rho \Omega^2 (x^2 + y^2) - \rho g z
$$

where $p_0$ is the pressure at the origin. If the origin is on the free surface at the axis, the surface is where
$p = p_0$, which is the paraboloid

$$
z = \frac{\Omega^2}{2 g} r^2, \qquad r^2 = x^2 + y^2
$$

The pressure gradient pushes each element of water toward the axis and supplies the centripetal force that keeps it
turning in a circle.
:::

(sec-dynamic-pressure)=
### Dynamic pressure

When the fluid is at rest, Euler's equation reduces to the hydrostatic balance $0 = -\nabla p_0 - \rho g \hat{\mathbf{z}}$,
which defines the hydrostatic pressure $p_0$. If the density is uniform, we can subtract this balance from
[](#eq-euler):

$$
\rho \left( \frac{\partial \mathbf{v}}{\partial t} + (\mathbf{v} \cdot \nabla) \mathbf{v} \right) = -\nabla (p - p_0) = -\nabla p_d
$$

The **dynamic pressure** $p_d = p - p_0$ is the part of the pressure associated with the motion; gravity has
disappeared from the equation along with the hydrostatic part. In the mantle the hydrostatic (lithostatic) part is
gigapascals and the dynamic part is far smaller, but only the dynamic part drives the flow. Where the density varies,
as it does in thermal convection, gravity cannot be removed completely: what remains is the buoyancy of the density
differences ([](#sec-boussinesq)).

(sec-viscosity)=
## A viscous fluid: the Navier–Stokes equation

Viscous resistance and friction both oppose sliding, but they behave differently. When one block slides over another,
**friction** resists the motion with a stress proportional to the normal stress pressing the blocks together. Below
that limit the block does not move at all, and once it slides the resisting stress hardly depends on how fast it
goes. Layers of fluid sliding over one another have no such threshold. A fluid cannot carry a shear stress at rest
([](#sec-pressure)), and the viscous stress depends on how fast the fluid is deforming, not on how far it has
deformed or on how hard it is pressed.

Friction in this strict sense governs granular materials, and rock near the Earth's surface, which fails and slips on
faults ([](../Part4-Geodynamics/stress-and-faulting.md)); with plasticity, it belongs to solid mechanics
([](#sec-solid-mechanics)). Some materials combine the two behaviours: paint, wet concrete and the cold lithosphere
have a yield stress below which they do not flow, and flow above it.

(sec-strain-rate)=
### Strain rate and vorticity

The rate of deformation is measured by the gradients of velocity. The velocity gradient tensor,
$L_{ij} = \partial v_i / \partial x_j$, splits into a symmetric and an antisymmetric part,

$$
L_{ij} = D_{ij} + W_{ij} =
    \frac{1}{2} \left( \frac{\partial v_i}{\partial x_j} + \frac{\partial v_j}{\partial x_i} \right) +
    \frac{1}{2} \left( \frac{\partial v_i}{\partial x_j} - \frac{\partial v_j}{\partial x_i} \right)
$$

The symmetric part, $\mathbf{D}$, is the **strain rate** tensor. The antisymmetric part, $\mathbf{W}$, is a rate of
rotation: its three independent components are those of half the **vorticity**, $\boldsymbol{\omega} = \nabla \times
\mathbf{v}$, which reappears in [](./inviscid-flows.md) and [](./nondimensional-equations.md). An element of fluid
turning as a rigid body has a velocity gradient but no strain rate, and it should carry no viscous stress, so the
viscous stress can depend only on $\mathbf{D}$.

The trace of the strain rate, $D_{kk} = \nabla \cdot \mathbf{v}$, is the rate at which an element changes its volume.
What is left, the **deviatoric** strain rate,

$$
D'_{ij} = D_{ij} - \frac{1}{3} D_{kk} \delta_{ij}
$$

has zero trace and describes shearing at constant volume. In an incompressible fluid
([](#sec-incompressible-flow)) $D_{kk} = 0$, so the strain rate is entirely deviatoric.

### The constitutive law

For a fluid, the constitutive relationship relating momentum flux to momentum gradients introduces a new physical
parameter, **viscosity**, which relates the stress to the strain rate, and a second viscosity relating to rates of
volume change. If the fluid is incompressible, we only have to worry about the viscosity that relates stress to
shearing, and the stress is the pressure of [](#sec-pressure) plus a viscous part proportional to the strain rate:

$$
\sigma_{ij} = 2 \eta D_{ij} - p \delta_{ij} =
    \eta \left( \frac{\partial v_i}{\partial x_j} + \frac{\partial v_j}{\partial x_i}\right) - p\delta_{ij}
$$

Landau and Lifshitz derive this law in more detail [@landau1987, §15], starting from the requirement that a fluid
turning as a rigid body carries no viscous stress. They also treat the second (bulk) viscosity, which resists changes of
volume and which we have dropped by assuming the fluid is incompressible.

If the viscosity is constant, then we can substitute the constitutive
law into the stress-divergence term of the momentum conservation
equation. In index notation once again, 

$$
\begin{split}
                \nabla \cdot \boldsymbol{\sigma} & =
                    \frac{\partial}{\partial x_j} \eta 
                        \left( \frac{\partial v_i}{\partial x_j} +  \frac{\partial v_j}{\partial x_i} \right)
                        - \frac{\partial p}{\partial x_j} \delta_{ij} \\
                & = \eta \frac{\partial^2 v_i}{\partial x_j \partial x_j} +
                            \eta \frac{\partial^2 v_j}{\partial x_i \partial x_j} -
                                \frac{\partial p}{\partial x_i}\\
                & = \eta \nabla^2 \mathbf{v} +
                             \eta \underbrace{\nabla (\nabla \cdot \mathbf{v})}_{=\,0} - \nabla p
\end{split}
$$

the second term in this final form vanishes in an incompressible fluid, where $\nabla \cdot \mathbf{v} = 0$, so the
momentum conservation equation becomes

:::{important} The Navier–Stokes equation
```{math}
:label: eq-navstokes
\rho \left( \frac{\partial \mathbf{v}}{\partial t} + (\mathbf{v} \cdot \nabla) \mathbf{v} \right) =
    \eta \nabla^2 \mathbf{v} - \nabla p - g \rho \hat{\mathbf{z}}
```
:::

This is the Navier-Stokes equation. Once again some new notation has
shown up uninvited. The Laplacian operator $\nabla^2$ is defined (in a
scalar context) as 

$$
\begin{split}
\nabla^2 \phi & = \nabla \cdot \nabla \phi \\
              & = \frac{\partial^2 \phi}{\partial x^2} +
                  \frac{\partial^2 \phi}{\partial y^2} +
                  \frac{\partial^2 \phi}{\partial z^2}
                  \mathrm{\hspace{1cm} (Cartesian)}
\end{split}
$$

and in a vector context as

$$
\begin{split}
\nabla^2 \mathbf{u} & = \nabla \nabla \cdot \mathbf{u} - \nabla \times (\nabla \times \mathbf{u}) \\
                    & = \mathbf{i} \nabla \cdot \nabla u_x +
                        \mathbf{j} \nabla \cdot \nabla u_y +
                        \mathbf{k} \nabla \cdot \nabla u_z
                        \mathrm{\hspace{1cm} (Cartesian)}
\end{split}
$$

In Cartesian coordinates, the Laplacian operator has a simple form, and
the vector Laplacian is simply the scalar operator applied in each
direction. In other coordinate systems this operator becomes
substantially more complicated but this notation is handy because the
equations always look the same no matter the coordinate system.

Dividing by the density, the viscous force per unit mass is $\nu \nabla^2 \mathbf{v}$, where $\nu = \eta / \rho$ is
the **kinematic viscosity**. The two forms of viscosity measure different things: $\eta$ sets the stress needed to
shear the fluid at a given rate, and $\nu$ sets how quickly velocity differences diffuse through it (it has the units
of a diffusivity, m$^2$ s$^{-1}$, like $\kappa$ in the heat equation).

With $\eta = 0$, [](#eq-navstokes) is Euler's equation ([](#sec-euler-equation)). The viscous term is the only term
with second derivatives of the velocity, so it decides how many boundary conditions a solution needs, and removing it
changes the problem more than its size might suggest: in an inviscid fluid we can no longer require the fluid to stick
to a wall ([](#sec-boundary-conditions)). How large the viscous term is compared with the acceleration is measured by
the Reynolds number ([](./nondimensional-equations.md)). In water and air the viscous term is small except close to
walls ([](#sec-boundary-layers)); in the mantle it is everything, and the acceleration can be dropped instead.

Exact solutions of [](#eq-navstokes) are rare. The simplest are flows in which the velocity has one component and
varies in one direction, such as shear between moving plates and pressure-driven flow in a channel. The non-linear
term vanishes in these flows, and the solutions are collected in [](../Part6-Computational/Benchmarks/analytical-solutions.md),
where they serve as tests for numerical codes.

(sec-boundary-conditions)=
## Boundary conditions

A solution of the equations of motion must also satisfy conditions at the edges of the fluid.

At a **solid wall**, fluid cannot flow through the wall, so the normal component of the velocity is that of the wall,
$\mathbf{n} \cdot (\mathbf{v} - \mathbf{v}_{\text{wall}}) = 0$. A viscous fluid also sticks to the wall, so the
tangential component matches as well, and the full condition is the **no-slip** condition
$\mathbf{v} = \mathbf{v}_{\text{wall}}$. An inviscid fluid can satisfy only the normal condition and slips freely
along the wall. In fluids of low viscosity the change from the free stream to the wall's velocity happens in a thin
boundary layer next to the wall, and outside it the flow can be close to inviscid. In models of the mantle, the
**free-slip** condition (no normal flow, no tangential stress) is common at the base of the mantle and at the walls of
a model domain; a prescribed velocity at the surface imposes the motion of a plate.

At an **interface** between two fluids, both the normal velocity and the traction $\boldsymbol{\sigma} \cdot \mathbf{n}$
are continuous: a jump in traction would put a finite force on an element of zero mass. For inviscid fluids, the
traction is the pressure, so the pressure is continuous across the interface (surface tension can add a jump across a
curved interface, but it is negligible at geological scales). At a **free surface**, such as the top of an ocean or of
the solid Earth beneath the atmosphere, the traction is zero, or equal to a fixed atmospheric pressure.

A surface that moves with the fluid also gives a **kinematic condition**. If the surface is $F(x, y, z, t) = 0$, a
fluid element on it stays on it, so $F$ is constant following the fluid,

$$
\frac{D F}{D t} = \frac{\partial F}{\partial t} + (\mathbf{v} \cdot \nabla) F = 0
$$

(the derivative following the fluid is introduced in [](#sec-eulerian-lagrangian)). For a free surface at height
$z = h(x, y, t)$, $F = z - h$, and the condition says how the topography changes as the fluid moves.

(sec-boussinesq)=
## Boussinesq Approximation, Equation of State, Density Variations

The equation which relates pressure, temperature and density is known as
the equation of state. For the equations derived so far, we have
specified an incompressible fluid and that means the density 
can't change at all. 

Can you see the problem ?  We have also included a source term for momentum
which relies on gravity acting on *density variations*. 
This conflict is typical in fluid mechanics: 
simplifying assumptions if taken to their logical limit imply
only trivial solutions (no motions are possible, that sort of thing)

We have to do something to get around this problem and the simplest thing
to do is assume density *changes* are typically
small relative to the magnitude of the density.
Any terms in the equations 
which are multiplied by density can therefore assume that density is a large,
constant value. Terms which contain gradients of density or density
variations (where the constant terms cancel out) need to consider 
the equation of state. 

We call this the *Boussinesq
approximation* and it is only good for nearly-
incompressible fluids. In the Navier-Stokes equation, the hydrostatic
pressure does not influence the velocity field at all. Only
*differences* in density drive fluid flow, and so the only term
where we need to worry about density not being constant is 
in the gravitational body forces.

In the case of density variations due to temperature, the equation of
state is this:

```{math}
:label: eq-boussinesq-state
\rho = \rho_0 \left(1 - \alpha ( T-T_0 )\right)
```
where $\rho_0$ is the density at a reference temperature $T_0$. $\alpha$
is the coefficient of thermal expansion. $\alpha$ is generally *much* smaller
than one which justifies making the approximation in the first place.

The energy and momentum conservation equations are now coupled
through the buoyancy forces,

$$
g\rho\hat{\mathbf{z}} = g \rho_0 \left(1 - \alpha(T-T_0)\right)
$$

Density variations due to pressure produce a perfectly vertical,
isotropic forcing term on the momentum conservation equation. In the
steady state case, this is balanced by the hydrostatic pressure
gradient. (The isotropic term does not contribute at all the the
deviatoric part of the stress equation and thus cannot induce steady
flow). This is the reason we can ignore the vertical density gradient due to the
weight of the fluid.

Another density variation is the one that results from variation in
chemical composition from one fluid element to another. An example
would be 
where two immiscible fluids live in the same region. Now density
variations might be large -- the fluid domains must be considered
separately if we still want to assume small density changes due to 
temperature.

(sec-eulerian-lagrangian)=
## Fluid Motion: Eulerian v. Lagrangian

We have seen the $\mathbf{v} \cdot \nabla$ operator a number of times
now. The presence of this term causes major complications when we
want to find solutions to the equations of continuum
mechanics since it introduces a strong non-linearity.
It is this term which is behind turbulence in high speed flows.

This term describes the **advection** of a quantity which accounts for the passive
transport of something (temperature, momentum), by the motion of the
fluid. Advection also presents some serious headaches in numerical
methods and has spawned a vast  literature devoted to efficient and
accurate solution methods.

One way to side-step  
the complexity of advection is to consider an
elemental volume of space which *moves with the fluid*. The surface flux
term from equation [](#eq-cons1)  vanishes at once if there is no
motion of material in or out of the boundary. In reality, we 
are just sweeping the problem under the rug -- it doesn't actually
go away altogether -- but it can be useful to do this
because every once in a while that term will cancel out before we need to 
actually do anything with it ! And, sometimes, when it comes to numerical methods,
different views of the equations can lead to better approximations.

Mathematically, we introduce a new notation:

$$
\frac{D \phi}{D t} = \frac{d}{dt} \phi\left[ x_1(t),x_2(t),x_3(t),t \right]
$$

where the change in the reference position $(x_1(t),x_2(t),x_3(t))$ is
governed by the local flow velocity:

$$
\frac{d x_1}{d t} = v_1 \;\;\;\;
                    \frac{d x_2}{d t} = v_2  \;\;\;\;
                    \frac{d x_3}{d t} = v_3
$$

and this keeps the reference point moving with the fluid. 
Differentiating gives 

$$
\frac{D \phi}{D t} =    \frac{\partial \phi}{\partial t} +
                                \frac{\partial \phi}{\partial x_1}\frac{d x_1}{d t} + 
                                \frac{\partial \phi}{\partial x_2}\frac{d x_2}{d t} +
                                \frac{\partial \phi}{\partial x_3}\frac{d x_3}{d t}
$$

which leads to 

$$
\frac{D \phi}{D t} =   \frac{\partial \phi}{\partial t} +
                                    v_1 \frac{\partial \phi}{\partial x_1} + 
                                    v_2 \frac{\partial \phi}{\partial x_2} +
                                    v_3 \frac{\partial \phi}{\partial x_3}
$$

which is equivalent to

$$
\frac{D \phi}{D t} = \frac{\partial \phi}{\partial t} + 
                (\mathbf{v} \cdot \nabla) \phi
$$

If we think of $\phi$ as the concentration of a dye in the fluid, then
the above is a conservation equation assuming the dye does not diffuse
and has no sources or sinks.

Viewed from a reference frame locked to *a particular fluid element*,
the energy conservation equation becomes 

$$
\frac{D T}{Dt} =
        \kappa \nabla^2 T + \frac{H}{C_p}
$$

and the momentum conservation equation now becomes 

$$
\frac{D \mathbf{v} }{D t} =
                \eta \nabla^2 \mathbf{v} - \nabla P     
                - g\rho\hat{\mathbf{z}}
$$

This is a considerably more compact way of writing the equations, but
it is now necessary to use a coordinate system which is locked into the
fluid and rapidly deforms as the fluid flows. Before long, the
coordinate system is unimaginably complex -- the advection problem
returns in another guise. This formulation is known as the Lagrangian
formulation and contrasts with the Eulerian viewpoint which is fixed in
space.

From the numerical point of view, however, this approach can have some
distinct advantages. The computer can often track the distorted
coordinate system far better than it can handle successive applications
of the $\mathbf{v} \cdot \nabla$ operator at a fixed point in space. We
will return to this point later.

(sec-streamlines)=
### Streamlines, particle paths and streaklines

How do we draw a velocity field? There are three kinds of line, and they answer different questions.

A **streamline** is a curve that is everywhere parallel to the velocity at one instant. It is a picture of the
velocity field at that instant, like the field lines of a magnetic field. A **particle path** (or trajectory) is the
curve traced out over time by one element of fluid, which a small neutrally buoyant float would follow. A
**streakline** is the line formed at one instant by all the elements that have passed through a given point, the line
of dye released from a fixed nozzle. In steady flow the three are the same. In unsteady flow they differ, and they
can differ a great deal.

::::{figure}
:label: fig-streamline-tangent
```{image} ../Images/Diagrams/streamline-tangent.svg
:alt: A curved streamline with two nearby points P and Q on it. At P, a velocity arrow v is drawn tangent to the curve, and the short step from P to Q, labelled d x, lies along the same direction.
:class: dark:hidden
```
```{image} ../Images/Diagrams/streamline-tangent-dark.svg
:alt: A curved streamline with two nearby points P and Q on it. At P, a velocity arrow v is drawn tangent to the curve, and the short step from P to Q, labelled d x, lies along the same direction.
:class: hidden dark:block
```
A streamline is tangent to the velocity at every point, so a short step $d\mathbf{x}$ along it is parallel to
$\mathbf{v}$.
::::

A short step $d\mathbf{x} = (dx, dy, dz)$ along a streamline is parallel to the velocity $\mathbf{v} = (u, v, w)$
([](#fig-streamline-tangent)), so $d\mathbf{x} \times \mathbf{v} = 0$, or

```{math}
:label: eq-streamlines
\frac{dx}{u} = \frac{dy}{v} = \frac{dz}{w}
```

with the velocity evaluated at one instant. These are two differential equations (the two independent equalities),
and their solutions are the streamlines. A particle path is the solution of

$$
\frac{d \mathbf{x}}{d t} = \mathbf{v}(\mathbf{x}, t)
$$

from a given starting point, which needs the velocity field at all times along the way. In a calculation this is
usually the hard part: the velocity field is the main unknown. The particle methods of [](../Part5-NumericalMethods/survey-of-methods.md)
integrate exactly these equations for many points at once.

::::{figure}
:label: fig-streamlines-constriction
```{image} ../Images/Diagrams/streamlines-constriction.svg
:alt: Steady flow from left to right through a channel whose walls narrow in the middle. Five streamlines crowd together through the narrows and spread apart again beyond them. Velocity arrows are short where the channel is wide and long in the narrows.
:class: dark:hidden
```
```{image} ../Images/Diagrams/streamlines-constriction-dark.svg
:alt: Steady flow from left to right through a channel whose walls narrow in the middle. Five streamlines crowd together through the narrows and spread apart again beyond them. Velocity arrows are short where the channel is wide and long in the narrows.
:class: hidden dark:block
```
Steady flow through a constriction. The streamlines crowd together where the channel narrows, and the fluid is
fastest there.
::::

In steady flow through a constriction ([](#fig-streamlines-constriction)), the streamlines are fixed, the particle
paths follow them, and each element speeds up into the narrows and slows down beyond, as the stream tube argument of
[](#sec-incompressible-flow) requires.

:::{note} Worked example: streamlines of a rotating fluid
:class: dropdown

Find the streamlines of $\mathbf{v} = (-\Omega y, \Omega x, 0)$, where $\Omega$ is a constant.

[](#eq-streamlines) gives

$$
\frac{dx}{-\Omega y} = \frac{dy}{\Omega x} = \frac{dz}{0}
$$

The first pair gives $x \, dx + y \, dy = 0$, so $x^2 + y^2 = c^2$, and the last term says that $dz = 0$ along a
streamline, so $z$ is constant. The streamlines are circles about the $z$ axis. The flow is steady, so these circles
are also the particle paths. The velocity can be written $\mathbf{v} = \Omega \hat{\mathbf{z}} \times \mathbf{x}$, the
velocity of a body rotating rigidly about the $z$ axis at the rate $\Omega$ (see the rotating tank in
[](#sec-euler-equation)).
:::

(sec-cylindrical-polars)=
## Equations of motion in cylindrical polar coordinates

Models of the mantle are often drawn in an annulus, and pipes and conduits are round, so we often need the equations
in cylindrical polar coordinates $(r, \theta, z)$, with velocity components $(v_r, v_\theta, v_z)$. The extra work
comes from the unit vectors: $\hat{\mathbf{z}}$ is fixed, but $\hat{\mathbf{r}}$ and $\hat{\boldsymbol{\theta}}$ turn
as a fluid element moves around the axis, at the rate $\dot\theta = v_\theta / r$,

$$
\frac{d \hat{\mathbf{r}}}{d t} = \dot\theta \, \hat{\boldsymbol{\theta}}, \qquad
\frac{d \hat{\boldsymbol{\theta}}}{d t} = -\dot\theta \, \hat{\mathbf{r}}
$$

Differentiating $\mathbf{v} = v_r \hat{\mathbf{r}} + v_\theta \hat{\boldsymbol{\theta}} + v_z \hat{\mathbf{z}}$
following the fluid gives the acceleration

$$
\frac{D \mathbf{v}}{D t} =
    \left( \frac{D v_r}{D t} - \frac{v_\theta^2}{r} \right) \hat{\mathbf{r}} +
    \left( \frac{D v_\theta}{D t} + \frac{v_r v_\theta}{r} \right) \hat{\boldsymbol{\theta}} +
    \frac{D v_z}{D t} \hat{\mathbf{z}}
$$

where, acting on a scalar,

$$
\frac{D}{D t} = \frac{\partial}{\partial t} + v_r \frac{\partial}{\partial r} +
    \frac{v_\theta}{r} \frac{\partial}{\partial \theta} + v_z \frac{\partial}{\partial z}
$$

The term $-v_\theta^2 / r$ is the centripetal acceleration of an element moving in a circle, and $v_r v_\theta / r$ is
the change in azimuthal velocity of an element that moves outward while turning. Euler's equation in cylindrical
polars is then

$$
\begin{aligned}
\frac{D v_r}{D t} - \frac{v_\theta^2}{r} &= -\frac{1}{\rho} \frac{\partial p}{\partial r} + F_r \\
\frac{D v_\theta}{D t} + \frac{v_r v_\theta}{r} &= -\frac{1}{\rho r} \frac{\partial p}{\partial \theta} + F_\theta \\
\frac{D v_z}{D t} &= -\frac{1}{\rho} \frac{\partial p}{\partial z} + F_z
\end{aligned}
$$

with body force per unit mass $(F_r, F_\theta, F_z)$, and the incompressibility condition is

$$
\frac{1}{r} \frac{\partial (r v_r)}{\partial r} + \frac{1}{r} \frac{\partial v_\theta}{\partial \theta} +
    \frac{\partial v_z}{\partial z} = 0
$$

(see [Exercise 8](#sec-navier-stokes-exercises)). The viscous terms add further curvature terms, which are listed in
the standard texts, for example @batchelor1967.

## Reading Material

G. F. Davies. *Dynamic Earth*. Cambridge University Press, New York,
1999.

J. Grotzinger, T. H. Jordan, F. Press, and R. Siever. *Understanding
Earth*. W. H. Freeman & Co, 5 edition, 2006. URL
<http://bcs.whfreeman.com/understandingearth5e/>.

L. D. Landau and E. M. Lifshitz. *Fluid Mechanics*, volume 6 of *Course
of Theoretical Physics*, 2nd edition. Pergamon Press, 1987.

G. Schubert, D. L. Turcotte, and P. Olson. *Mantle Convection in Earth
and Planets*. Cambridge University Press, UK, 2001.

D.L. Turcotte and G. Schubert. *Geodynamics*. John Wiley and Sons, New
York, 1982.

(sec-navier-stokes-exercises)=
## Exercises

:::{warning} Under Review
:class: dropdown

This exercises section is new draft material. The exercises include geodynamic applications and use the book's notation conventions, but may need further refinement for pedagogical flow and difficulty progression.

**Changes made:**
- 8 exercises on the equations of motion
- Added 2 new exercises on Boussinesq approximation and Reynolds number for geodynamic scenarios
- Converted LaTeX notation to Quarto format with global math macros
- Added detailed solutions to 5 exercises in collapsible callout blocks
- Modified examples to use geodynamic contexts where appropriate
:::

:::{note} Solutions
:class: solutions-link
Exercises marked {sup}`★` have worked solutions in [](#sol-navier-stokes).
:::

### Exercise 1: Material Derivative {sup}`★`

Under what condition is the advective rate-of-change equal to the total rate-of-change? In other words, when does:
$$
\frac{D\mathbf{f}}{Dt} = (\uv \cdot \GRAD) \mathbf{f}
$$

Explain the physical meaning of this condition.

### Exercise 2: Isothermal Atmosphere {sup}`★`

Show that, in hydrostatic equilibrium, the pressure and density in an isothermal (constant temperature) atmosphere vary with height according to:
$$
p(z) = p(0)\exp(-z/H_s) \quad \text{and} \quad \rho(z) = \rho(0)\exp(-z/H_s)
$$

where $H_s = RT/g$, $R = 287$ J K$^{-1}$ kg$^{-1}$ is the specific gas constant, and $z$ points vertically upwards.

Show that for realistic values of $T$ in the troposphere, the e-folding height scale $H_s$ is on the order of 8 km.

### Exercise 3: Vector Differential Operators {sup}`★`

The vector differential operator del (nabla) is defined as:
$$
\GRAD = \left(\frac{\partial}{\partial x}, \frac{\partial}{\partial y}, \frac{\partial}{\partial z}\right)
$$

Express in full Cartesian form the quantities:
- $\DIV \uv$ (divergence)
- $\CURL \uv$ (curl)
- $\uv \cdot \GRAD$ (directional derivative)
- $\GRAD \cdot \GRAD \equiv \nabla^2$ (Laplacian)

Identify and explain the physical meaning of each operator.

### Exercise 4: Material Derivative and Pollutant Transport {sup}`★`

Consider a homogeneous, incompressible fluid with velocity $\uv = (\alpha x, -\alpha y, 0)$ where $\alpha$ is constant. The concentration of a pollutant in the fluid is:
$$
c(x,y,z,t) = c_0 + \gamma t + \beta x^2 y e^{-\alpha t}
$$

where $c_0$, $\gamma$, and $\beta$ are constants.

a) What is the (time) rate of change of concentration at a particular point (Eulerian perspective)?

b) How does the concentration change following fluid parcels (Lagrangian perspective)?

c) Consider a parcel at point $(1, 1, 0)$ at $t = 0$. What is its concentration at $t = 1$?

### Exercise 5: Commutation of Derivatives

Show that:
$$
\frac{\partial}{\partial x}\left(\frac{Df}{Dt}\right) = \frac{D}{Dt}\left(\frac{\partial f}{\partial x}\right) + \frac{\partial \uv}{\partial x} \cdot \GRAD f
$$

Clarify the meaning of the final term using index notation.

**Hint**: Expand $D/Dt$ and use the product rule carefully.

### Exercise 6: Incompressibility Condition

Is the velocity field $\uv = (\cos x, xz^2, z\sin x)$ kinematically admissible for an incompressible fluid? Justify your answer.

### Exercise 7: Pressure Field in Inviscid Flow {sup}`★`

Find the pressure field in the inviscid, incompressible flow with velocity field $\uv = (kx, -ky, 0)$, where $k$ is a constant. Assume the flow is steady and the only body force is gravity.

**Hint**: Use the Euler equation (Navier-Stokes without viscosity).

### Exercise 8: Cylindrical Polar Coordinates {sup}`★`

Show that the continuity equation in cylindrical polar coordinates $(r, \theta, z)$ is:
$$
\frac{1}{r}\frac{\partial(ru_r)}{\partial r} + \frac{1}{r}\frac{\partial u_\theta}{\partial \theta} + \frac{\partial u_z}{\partial z} = 0
$$

where $\mathbf{U} = (u_r, u_\theta, u_z)$ is the velocity in cylindrical coordinates.

**Hint**: Transform from Cartesian coordinates using the chain rule.

### Exercise 9: Boussinesq Approximation Application

Consider mantle convection where the temperature difference between the surface and CMB is $\Delta T = 3000$ K, thermal expansivity $\alpha = 3 \times 10^{-5}$ K$^{-1}$, and reference density $\rho_0 = 4000$ kg m$^{-3}$.

a) Calculate the density variation $\Delta \rho = \rho_0 \alpha \Delta T$

b) What percentage of the reference density is this?

c) Is the Boussinesq approximation valid for mantle convection?

d) Under what conditions might the Boussinesq approximation break down in planetary interiors?

### Exercise 10: Reynolds Number Estimation

Calculate the Reynolds number for the following geodynamic scenarios:

a) Mantle convection: $U = 50$ mm/yr, $L = 2900$ km, $\nu = 10^{17}$ m$^2$/s

b) Magma flow in a dike: $U = 1$ m/s, $L = 1$ m, $\nu = 10^3$ m$^2$/s

c) Core convection: $U = 0.1$ mm/s, $L = 3000$ km, $\nu = 10^{-6}$ m$^2$/s

Comment on whether inertial effects are important in each case.

### Exercise 11: Streamlines of a stagnation-point flow {sup}`★`

Find the streamlines of the velocity field $\uv = (\alpha x, -\alpha y, 0)$, where $\alpha$ is a constant, and
sketch them for $\alpha > 0$. Where in a convecting mantle might a flow like this be found?

### Exercise 12: Particle paths {sup}`★`

Find the particle paths for the velocity field $\uv = (e^{-t} z, 0, 0)$, for an element of fluid that starts at
$(x_0, y_0, z_0)$ at $t = 0$. How far does it travel altogether?

### Exercise 13: Streamlines and particle paths in unsteady flow {sup}`★`

Consider the unsteady flow $\uv = (u_0, kt, 0)$, where $u_0$ and $k$ are positive constants.

a) Show that the streamlines are straight lines, and sketch them at two different times.

b) Show that an element of fluid follows a parabolic path.

### Exercise 14: Rigid rotation

Show that $\uv = \Omega \, \hat{\mathbf{z}} \times \mathbf{x}$ describes rotation about the $z$ axis at the rate
$\Omega$, and that it does not change the shape of any element of fluid.

**Hint**: a flow that does not change shape has zero strain rate ([](#sec-strain-rate)).

### Exercise 15: Volume flux in a stream

A broad, shallow stream is 8 m wide and 0.5 m deep, with a mean speed of 1 m s$^{-1}$.

a) What is its volume flux, in m$^3$ s$^{-1}$?

b) It enters a pool 3 m deep and 6 m wide. What is its mean speed there?

c) It leaves the pool over a waterfall as a single column of water, falling at 10 m s$^{-1}$ at the base. What is the
diameter of the column at the base?

d) Is the column wider or narrower at the top of the fall than at the base? Why?

