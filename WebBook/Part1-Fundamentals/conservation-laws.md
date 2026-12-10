---
authors: [lm]
numbering: {enumerator: "1.%s", title: {enabled: true, enumerator: "1"}}
---

# Conservation Laws


We start by deriving the equations of motion, energy balance and so on
through a conservation principle. This will give a useful insight into
the different forms of the equations which we will later encounter.

::::{figure}
:label: fig-volume-element
```{image} ../Images/Diagrams/volume-element.svg
:alt: An irregular closed region labelled Omega with boundary Gamma; a short thick segment on the boundary has an arrow pointing outward, labelled d Gamma.
:class: dark:hidden
```
```{image} ../Images/Diagrams/volume-element-dark.svg
:alt: An irregular closed region labelled Omega with boundary Gamma; a short thick segment on the boundary has an arrow pointing outward, labelled d Gamma.
:class: hidden dark:block
```
An arbitrary volume, $\Omega$ of material has a surface $\Gamma$ An element of the surface is represented by the outward vector $\dGamma$, whose magnitude is its area.
::::

A general conservation law does not distinguish the quantity which is
being conserved -- it is a mathematical identity. Consider a quantity
$\phi$ / unit mass which is carried around by a fluid. We can draw an
arbitrary volume, $\Omega$ to contain some amount of this fluid at a
given time. We label the surface of the volume $\Omega$ as $\Gamma$, and
define an outward vector $\mathbf{d}\boldsymbol{\Gamma}$
which is normal to the surface and represents an infinitesimally small
element on the
surface. $\dGamma$ has a magnitude equal to the area of this element.

In general, we also need to define a source/sink term, $H$ / unit mass which
generates/consumes the quantity $\phi$, and a flux term, $\mathbf{F}$
which is the "leakage" occurs across the surface when the fluid is stationary (e.g. this
might represent diffusion of $\phi$). The rate of change of $\phi$ is
given by combining the contribution due to the source term, the
stationary flux term, and the effect of motion of the fluid.

```{math}
:label: eq-cons1
\frac{d}{dt} \int_{\Omega} \rho \phi d\Omega =
            - \int_{\Gamma} \mathbf{F} \cdot \mathbf{d}\boldsymbol{\Gamma}
            + \int_{\Omega} \rho H d\Omega
            - \int _{\Gamma} \rho \phi \mathbf{v} \cdot \mathbf{d}\boldsymbol{\Gamma}
```

where the final term is the change due to the fluid carrying $\phi$
through the volume. Fluxes are positive outward (by our definition of
$\mathbf{d}\boldsymbol{\Gamma}$), so a positive flux reduces $\phi$
within $d\Omega$ and negative signs are needed for these terms.

We can use Gauss' theorem to write surface integrals as volume integrals:

$$\int_{\Gamma} \phi \mathbf{u} \cdot \mathbf{d}\boldsymbol{\Gamma}= \int_{\Omega}  \nabla \cdot (\phi \mathbf{u}) d\Omega$$

One more thing: the test surface, $\Gamma$, and volume, $\Omega$ are assumed to be
*fixed in the lab reference frame* which means that the order of integration and
differentiation can be interchanged

$$\frac{d}{dt} \int_\Omega \rho \phi d\Omega =
                \int_\Omega \frac{\partial \rho \phi}{\partial t} d\Omega$$

That means we can write
$$
\int_{\Gamma} \mathbf{F} \cdot \mathbf{d}\boldsymbol{\Gamma}+ 
        \int _{\Gamma} \rho \phi \mathbf{v} \cdot \mathbf{d}\boldsymbol{\Gamma}=
        \int_{\Omega} \nabla \cdot (\mathbf{F} + 
        \rho \phi \mathbf{v}) d\Omega
$$

and then rewrite the general conservation equation
[](#eq-cons1) as 

$$
\int_{\Omega} \left[ \frac{d \rho \phi}{dt} + 
            \nabla \cdot (\mathbf{F} + \rho \phi \mathbf{v}) 
            -\rho H \right] d\Omega =0
$$

Now this conservation law has to work 
no matter what shape we draw for the volume $\Omega$ and so
the integral can only be zero for arbitrary $\Omega$ if the
enclosed term is zero everywhere, i.e. 

```{math}
:label: eq-cons2
\frac{d \rho \phi}{dt} + 
            \nabla \cdot (\mathbf{F} + \rho \phi \mathbf{v}) 
            -\rho H =0
```

This is the general conservation rule for any property $\phi$ of a
moving fluid. We now consider several quantities and develop specific
conservation laws.

## Conservation of mass

In this case $\phi=1$ because

$$\int_\Omega \rho d\Omega \rightarrow \mbox{mass}$$

Of course, we also know that we cant diffuse or create mass which means $\mathbf{F} = H = 0$ and
equation [](#eq-cons2) simplifies to give

:::{important} Conservation of mass
```{math}
:label: eq-maxxcons
\frac{\partial \rho}{\partial t} + \nabla \cdot \rho \mathbf{v} = 0
```
:::

(sec-incompressible-flow)=
### Incompressible flow

If we expand the divergence, $\nabla \cdot \rho \mathbf{v} = \rho \nabla \cdot \mathbf{v} + \mathbf{v} \cdot \nabla \rho$, the
mass equation splits into a part that follows the density of a moving element of fluid and a part that measures how
fast the element changes its volume:

$$
\left( \frac{\partial \rho}{\partial t} + \mathbf{v} \cdot \nabla \rho \right) + \rho \nabla \cdot \mathbf{v} = 0
$$

A fluid is **incompressible** if the density of each element does not change as it moves, so that the term in brackets
is zero (the operator $\mathbf{v} \cdot \nabla$ is described below). The mass equation then becomes a condition on the
velocity alone,

```{math}
:label: eq-incompressible
\nabla \cdot \mathbf{v} = 0
```

The density may still differ from one element to another, as it does when fluids of different composition share a
region. In integral form, [](#eq-incompressible) says that the net volume flux through any closed surface is zero:
fluid can neither accumulate inside the surface nor drain out of it,

$$
\int_\Gamma \mathbf{v} \cdot \dGamma = \int_\Omega \nabla \cdot \mathbf{v} \, d\Omega = 0
$$

A velocity field that satisfies [](#eq-incompressible) is called **kinematically possible** for an incompressible
fluid, and a vector field with zero divergence is called **solenoidal**. There is nothing like it in the mechanics of
particles or rigid bodies, where mass stays attached to each body. In a fluid, [](#eq-incompressible) is the constraint
that stops holes opening in the flow or fluid piling up on itself.

::::{figure}
:label: fig-stream-tube
```{image} ../Images/Diagrams/stream-tube.svg
:alt: A tube bounded by streamlines, narrow at the left and wide at the right. A cross-section S1 at the narrow end carries a long velocity arrow v1; a cross-section S2 at the wide end carries a shorter arrow v2. Arrows along the walls show the flow direction.
:class: dark:hidden
```
```{image} ../Images/Diagrams/stream-tube-dark.svg
:alt: A tube bounded by streamlines, narrow at the left and wide at the right. A cross-section S1 at the narrow end carries a long velocity arrow v1; a cross-section S2 at the wide end carries a shorter arrow v2. Arrows along the walls show the flow direction.
:class: hidden dark:block
```
A stream tube. No fluid crosses the walls, which are made of streamlines, so in an incompressible fluid the volume
flux $v S$ is the same through every cross-section.
::::

A useful choice of surface is a **stream tube** ([](#fig-stream-tube)), a tube whose walls are made of streamlines,
the curves that are everywhere parallel to the velocity ([](#sec-streamlines)). No fluid crosses the walls, so
everything that enters through the cross-section $S_1$ leaves through $S_2$. For a thin tube in which the speed is
nearly uniform over each cross-section,

$$
v_1 S_1 = v_2 S_2
$$

This holds whether or not the flow is steady. Where streamlines crowd together the fluid speeds up, and where they
spread apart it slows down, so a drawing of the streamlines also shows where the flow is fast and where it is slow.

How good is the assumption of incompressibility? The compressibility of a fluid,
$\beta = \rho^{-1} \, d\rho / dp$, is the fractional change in density per unit change in pressure, and the pressure
changes produced by the motion itself compress the fluid only slightly if the flow speed is well below the speed of
sound. The speed of sound is about 340 m/s in air, 1500 m/s in water and up to about 10 km/s in the deep Earth, while
the mantle moves at a few centimetres per year. The mantle is compressed substantially by the weight of the rock above
it, though, which is a pressure that does not depend on the motion. We return to this in [](#sec-boussinesq).

## Conservation of (heat) energy

The thermal energy / unit mass is $C_p T$ and the conductive heat flux
$\mathbf{F}$ is given by $\mathbf{F} = -k \nabla T$, ($k$ is the
thermal conductivity). 

Then the general conservation equation [](#eq-cons2) reduces to this

$$\frac{\partial (\rho C_p T)}{\partial t} +
             \nabla \cdot \left(-k \nabla T + 
             \rho C_p T \mathbf{v}\right) - \rho H = 0$$

and if we rearrange these terms in the right way we find 

$$\frac{C_p T}{\rho} \left[ \frac{\partial \rho}{\partial t} + 
            \nabla \cdot \rho \mathbf{v} \right] + 
            \frac{\partial C_p T}{\partial t} + 
            \mathbf{v} \cdot \nabla C_p T = 
            \frac{1}{\rho} \nabla \cdot k \nabla T + H$$

The term in square brackets is simply the statement of mass
conservation and we know immediately that this is zero. 

If the heat capacity, $C_p$ and thermal conductivity, $k$ are constants,
then the conservation equation becomes

:::{important} Conservation of heat energy
```{math}
:label: eq-energycons
\frac{\partial T}{\partial t} + \mathbf{v} \cdot \nabla T = \kappa \nabla^2 T + \frac{H}{C_p}
```
:::
where $\kappa$ is the thermal diffusivity, $\kappa = k/\rho C_p$.

It probably did not go unnoticed that we assumed $\rho$ to be constant to get to 
this point. It is quite common to assume a material is near-enough incompressible 
that density changes can be ignored. In fact, this is a reasonable assumption even
for air if the velocity is well below the speed of sound. It is also possible
to keep assuming incompressibility even when accounting for density variations
whose buoyancy effects drive deformation. There is a lot more detail
on this in Ricard, 2015[^ricard-treatise] and we will come back to it soon.

[^ricard-treatise]: Ricard, Y. “Physics of Mantle Convection.” In Treatise on Geophysics, 23–71. Elsevier, 2015. https://doi.org/10.1016/B978-0-444-53802-4.00127-5.

<!-- This equation is only linear if the velocity field is specified in advance
and is independent of $T$ (which is not a very interesting case). -->

A new bit
of notation has appeared in the process of this derivation. The
the $\mathbf{v} \cdot \nabla$ operator is a derivative that lies 
along the direction of motion $\mathbf{v}$:

$$\mathbf{v} \cdot \nabla \equiv v_j \frac{\partial}{\partial x_j}$$

For later reference, this is how it looks:
$$(\mathbf{v} \cdot \nabla) T = v_1 \frac{\partial T}{\partial x_1} + 
                v_2 \frac{\partial T}{\partial x_2} + v_3 \frac{\partial T}{\partial x_3}$$

The Laplacian, $\nabla^2$, is this expression (for scalar $T$)

$$\nabla^2 T \equiv \frac{\partial^2 T}{\partial x_1^2} + \frac{\partial^2 T}{\partial x_2^2} + \frac{\partial^2 T}{\partial x_3^2}$$

Conservation of momentum
------------------------

Momentum is a vector quantity, so the form of
[](#eq-cons1) is different. The source term in the momentum equation represents
a body force, and the surface flux term represents a stress.

```{math}
:label: eq-momcons1
\frac{d}{dt}\int_{\Omega} \rho \mathbf{v} d\Omega = 
            -   \int_{\Omega} \rho g \hat{\mathbf{z}} d\Omega  
            +   \int_{\Gamma} \boldsymbol{\sigma} \cdot \mathbf{d}\boldsymbol{\Gamma}-
                \int_{\Gamma} \rho \mathbf{v} (\mathbf{v} \cdot \mathbf{d}\boldsymbol{\Gamma})
```
Gravity provides a body force acting in the vertical direction,
$\hat{\mathbf{z}}$. We have introduced the stress tensor,
$\boldsymbol{\sigma}$; the force / unit area exerted on an arbitrarily
oriented surface with normal $\hat{\mathbf {n}}$ is

$$f_i = \sigma_{ij} n_j$$

Two kinds of force act on the material in $\Omega$. **Body forces** act on every element of the volume, in proportion
to its mass, because of an external field; gravity is the one we need. **Contact forces** act across the surface
$\Gamma$ and are exerted by the material outside on the material inside. The force per unit area on a surface element,
$\mathbf{f}$, is the **traction**. It is not, in general, normal to the surface: it has a component along the normal
and a shearing component along the surface, and both change as the surface is turned about a point. The stress tensor
collects this dependence on orientation into one object, and the stress on a plane is worked out in detail in
[](#fig-traction-on-a-plane). In this chapter a stress is positive in tension, the usual convention in fluid
mechanics; the chapter on faulting uses the geological convention, positive in compression.

The application of Gauss' theorem, and the equality holds for any
choice of the volume gives this result:

```{math}
:label: eq-momcons2
\frac{\partial}{\partial t}(\rho \mathbf{v}) 
            +\rho g \hat{\mathbf{z}} - \nabla \cdot \sigma + \nabla \cdot (\rho \mathbf{v} \mathbf{v}) = 0
```

Vector notation allows us to keep a number of equations written as one
single equation. However, at this point, keeping the equations in vector
notation makes the situation more confusing. What does that last term on the 
left hand side of [](#eq-momcons2) mean ? It is clearer if we use the 
index notation instead

Equation [](#eq-momcons2) is equivalent to this:

```{math}
:label: eq-momindx
\underbrace{\frac{\partial (\rho v_i)}{\partial t}}_{\text{rate of change}} + \rho g \delta_{i3} -
    \frac{\partial \sigma_{ij}}{\partial x_j} +
    \underbrace{\frac{\partial (\rho v_i v_j)}{\partial x_j}}_{\text{momentum carried by the flow}} = 0
```

where that peculiar final term on the left hand side is unambiguous. Repeated indeces in
each term are implicitly summed. $\delta_{ij}$ is the kronecker
delta which obeys: 

$$\delta_{ij} = \begin{cases}
                0 & \text{if $i \neq j$}, \\
                1 & \text{if $i = j$}.
            \end{cases}$$

Expanding the derivatives of the two products,

$$
\frac{\partial (\rho v_i)}{\partial t} = v_i \frac{\partial \rho}{\partial t} + \rho \frac{\partial v_i}{\partial t},
\qquad
\frac{\partial (\rho v_i v_j)}{\partial x_j} = v_i \frac{\partial (\rho v_j)}{\partial x_j} + \rho v_j \frac{\partial v_i}{\partial x_j}
$$

and collecting the two terms multiplied by $v_i$ gives

$$
\underbrace{v_i \left[ \frac{\partial \rho}{\partial t} + \frac{\partial (\rho v_j)}{\partial x_j} \right]}_{\text{conservation of mass}}
+ \underbrace{\rho \frac{\partial v_i}{\partial t} + \rho v_j \frac{\partial v_i}{\partial x_j}}_{\text{density} \times \text{acceleration}}
= \frac{\partial \sigma_{ij}}{\partial x_j} - \rho g \delta_{i3}
$$

The term in square brackets is, in fact, a restatement of the
conservation of mass derived above and must vanish. The remaining terms
can now be written out in vector notation as

:::{important} Conservation of momentum
```{math}
:label: eq-momcons3
\rho \left( \frac{\partial \mathbf{v}}{\partial t} + (\mathbf{v} \cdot \nabla) \mathbf{v} \right) =
    \nabla \cdot \boldsymbol{\sigma} - g \rho \hat{\mathbf{z}}
```
:::

Note: The $\mathbf{v} \cdot \nabla$ notation we introduced earlier is
now an operator on a vector.  Written out it looks like this: 

$$\begin{split}
                    (\mathbf{v} \cdot \nabla) \mathbf{u} = 
                        & \hat{\boldsymbol{\imath}} \left( v_1 \frac{\partial u_1}{\partial x_1} + 
                        v_2 \frac{\partial u_1}{\partial x_2} + v_3 \frac{\partial u_1}{\partial x_3} \right) \\
                            & \hat{\boldsymbol{\jmath}} \left( v_1 \frac{\partial u_2}{\partial x_1} + 
                        v_2 \frac{\partial u_2}{\partial x_2} + v_3 \frac{\partial u_2}{\partial x_3} \right) \\
                            & \hat{\boldsymbol{k}} \left( v_1 \frac{\partial u_3}{\partial x_1} + 
                        v_2 \frac{\partial u_3}{\partial x_2} + v_3 \frac{\partial u_3}{\partial x_3} \right) \\                
                \end{split}$$

The left-hand side of [](#eq-momcons3) is the mass per unit volume times the acceleration of an element of fluid, and
the right-hand side is the force per unit volume on it: this is Newton's second law, applied to a fluid. The
acceleration has two parts. $\partial \mathbf{v} / \partial t$ is the rate of change of velocity at a fixed point, and
$(\mathbf{v} \cdot \nabla) \mathbf{v}$ is the change the element sees because it moves to a place where the velocity
is different. In steady flow through a narrowing channel the first is zero, but each element still speeds up as it
enters the narrows and slows down beyond them. The combination of the two is the rate of change following the fluid,
which is the subject of [](#sec-eulerian-lagrangian).

[](#eq-momcons3) holds for any material, solid or fluid. To use it we need the stress in terms of the deformation or
the motion: the constitutive law of the material. The chapter on the equations of fluid motion
([](../Part3-FluidDynamics/navier-stokes.md)) supplies it for fluids, beginning with a fluid at rest, and the chapter
on solid mechanics ([](#sec-solid-mechanics)) for elastic solids.
