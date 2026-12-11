---
slides:
  title: The finite element method — a first look
---

<!-- .slide: class="title-slide" -->

# The finite element method

<p class="subtitle">What happens to your equations inside the package</p>

Louis Moresi

<p class="aside">Computational Geodynamics Primer, Part V: Numerical Methods ·
press <b>S</b> for speaker notes, <b>O</b> for an overview, <b>↓</b> for optional detail</p>

Note:
This talk is for people who run models with a FEM code and want to know what
the package does with the equations they give it. The notes under each slide
(press S) are the commentary, so the deck can be read on its own or given by
someone else. The main line is about fourteen slides; slides with more detail
sit below some of them (press the down arrow) and can be skipped.

<--o-->

## What do we want to solve?

Equations for how things change: in time, in space, or both.

**Radioactive decay:** one number, changing in time

$$
\frac{dN}{dt} = -\lambda N
$$

**Heat conduction:** a temperature field, changing in space and time

$$
\frac{\partial T}{\partial t} = \kappa \frac{\partial^2 T}{\partial x^2}
$$

A modelling code takes equations like these, with a geometry, material properties and
boundary conditions, and returns numbers representing the physical evolution of the model in time and space.

Note:
The first is an ordinary differential equation (one variable, time); the
second a partial differential equation (derivatives in space and time). We
know the solutions of both in simple cases, which is why we use them here.
Everything in a geodynamics package (mantle convection, lithosphere
deformation, groundwater) is built from the same pieces.

<--o-->

## Flow runs down gradients

<div class="cols">
<div>

Heat energy flows from hot to cold, down the temperature gradient:

$$
q = -k \frac{\partial T}{\partial x}
$$

Where the flow converges, it heats; where it diverges, it cools. So the flow tends to
**erase the gradient** that drives it.

Most of the PDEs we solve are this balance: a flux, set by a gradient through
a material property, and conservation.



</div>
<div style="flex: 0 0 470px">

<img class="fig" src="figures/half-space-cooling.svg" style="width: 470px" alt="Temperature against depth below a cooled surface at four times; the cooled layer thickens and the temperature gradient at the surface weakens with time.">

</div>
</div>

<p class="moral"><b>Constitutive laws:</b> the relationship between the flux of a quantity and a gradient is the constitutive law. The simplest are linear, but very often they are not.</p>


Note:
Fourier's law plus conservation of energy gives the heat equation on the
previous slide. The figure is a half space whose surface is suddenly cooled:
the cold diffuses downward, the profiles spread out and the gradient at the
surface weakens, as the square root of time. Groundwater (Darcy's law: flow
down the pressure gradient) and viscous flow (stress proportional to
velocity gradients) have the same structure, with a different material
property: conductivity, permeability, viscosity. These are constitutive laws,
measured in the laboratory.

<--o-->

## Balances compete

<div class="cols">
<div style="flex: 0 0 690px">

<img class="fig" src="figures/earth-processes.svg" style="width: 690px" alt="A wedge of the Earth showing cold lithosphere and a subducting slab, a hot plume rising from the base of the mantle, and circulating mantle flow.">

</div>
<div>

Different quantities balance in different directions, at different rates:

- buoyancy drives flow, viscosity resists it
- flow carries heat, diffusion spreads it

The result can overshoot, oscillate, or organise itself into plates, slabs and
plumes that no single equation describes.

</div>
</div>

Note:
Mantle convection is several of these balances at once. Hot material rises,
cold sinks, viscosity slows both, and heat diffuses out of the plumes and into
the slabs while the flow carries it around. None of the equations mentions a
plume or a subducting plate: they emerge. This is why we compute: the
behaviour of the coupled equations is not obvious from the equations
themselves.

<--o-->

## Computers keep finite samples

<div class="cols">
<div>

The equations are written for a continuum: a value at every point.

A computer holds a finite list of numbers, so we

- choose a set of points (nodes)
- compute the answer at the nodes
- interpolate in between

</div>
<div style="flex: 0 0 520px">

<img class="fig" src="figures/fem-1d-basis.svg" style="width: 520px" alt="A smooth curve and its piecewise-linear interpolant through six nodes; the interpolant as a sum of scaled triangles; two neighbouring unit triangles.">

</div>
</div>

Note:
(a) is the idea: a smooth field (dashed) is replaced by its values at the
nodes, joined by straight lines. (b) and (c) show the same broken line as a sum
of triangles, one per node, each scaled by the nodal value; we come back to
that in the finite element part. Every numerical method makes this choice of
samples; methods differ in what they do between the samples.

<--o-->

## Stopping before the limit

<div class="cols">
<div>

Calculus defines the derivative as a limit:

$$
\frac{dT}{dx} = \lim_{h \to 0} \frac{T(x + h) - T(x)}{h}
$$

A numerical method never takes the limit. It keeps $h$ finite, and the
error shrinks as $h$ does.

</div>
<div style="flex: 0 0 520px">

<img class="fig" src="figures/fd-secant.svg" style="width: 520px" alt="A curve with its tangent at x and the chord from x to x plus h; the chord's slope approximates the tangent's.">

</div>
</div>

Note:
The fundamental theorem of calculus and the definition of the derivative both
go from finite differences to infinitesimals. A finite-difference method
simply stops before that last step: the slope of the chord stands in for the
slope of the tangent. The error is of order h for this one-sided difference
and of order h squared for a centred one. Halve the spacing and the error
halves, or quarters.

<--o-->

## A finite-difference example: radioactive decay

Starting from $N = 1$, the decay equation $\; dN/dt = -\lambda N \;$ has the solution $N = e^{-\lambda t}$.
Replace $dN/dt$ by a difference over a time step $\Delta t$:

$$
\frac{N_{n+1} - N_n}{\Delta t} = -\lambda N_n
\qquad\Longrightarrow\qquad
N_{n+1} = (1 - \lambda \Delta t)\, N_n
$$

<div class="cols">
<div>

- small steps follow $e^{-\lambda t}$
- large steps overshoot and oscillate
- beyond $\lambda \Delta t = 2$ the answer grows without bound

</div>
<div style="flex: 0 0 420px">

<img class="fig" src="figures/fd-decay.svg" style="width: 420px" alt="Radioactive decay: the exact exponential (dashed), small time steps that follow it, and large time steps that jump below zero and oscillate.">

</div>
</div>

<p class="moral"><b>Numerical alchemy:</b> a method may work perfectly under one set of
conditions and blow up catastrophically under small changes to the settings.</p>

<p class="aside">Primer: Numerical Modeling in Solid Earth Dynamics (time integration)</p>

Note:
Each step multiplies N by the same factor, 1 − λΔt. For a small step the
factor is a little less than one and the steps follow the exponential. For
λΔt between 1 and 2 the factor is negative: the answer changes sign every
step, an overshoot the physics never does. Beyond 2 it grows. The equation is
fine; the method is not, for that step. This is the time-step limit every
package enforces, and an example of a numerical overshoot.

<--o-->

## Finite differences in space

**Steady heat in a bar:** heated uniformly, insulated at $x = 0$, held at zero at $x = 1$.

<img class="fig" src="figures/fd-bar-stencil.svg" style="width: 640px" alt="A bar heated from above, insulated at x equals 0 and held at u equals 0 at x equals 1. Nodes u0 to u3 are unknowns and u4 is fixed; a mirror node u minus 1 equals u1 sits outside the insulated end. Three neighbouring nodes are shaded as the stencil, with the difference formula below them.">

$$
\frac{d^2 u}{dx^2} + f = 0
\qquad\longrightarrow\qquad
\frac{u_{i+1} - 2u_i + u_{i-1}}{h^2} + f = 0
$$

<div class="smaller">

One equation per node, so for the four unknowns ($h = \tfrac14$, $f = 1$):

$$
4 \begin{bmatrix}
 2 & -2 &  0 &  0 \\
-1 &  2 & -1 &  0 \\
 0 & -1 &  2 & -1 \\
 0 &  0 & -1 &  2
\end{bmatrix}
\begin{bmatrix} u_0 \\ u_1 \\ u_2 \\ u_3 \end{bmatrix}
=
\begin{bmatrix} 1/4 \\ 1/4 \\ 1/4 \\ 1/4 \end{bmatrix}
$$

</div>

Note:
The second derivative is replaced by the centred difference of three
neighbouring values, and the equation is written at each node. I have
multiplied through by −h to tidy the numbers. The first row is the insulated
end: a mirror-image point outside the bar makes the slope zero there. The
last node's value is fixed at zero, so it is not an unknown. Each equation
involves only a node and its neighbours, so the matrix is mostly zeros.

<--o-->

## The weak form

Finite elements ask that the equation hold **on average**, weighted by any
smooth function $w$ that is zero where $u$ is fixed. Multiply the heat equation
by $w$ and integrate over the bar:

$$
\int_0^1 w \left( \frac{d^2 u}{dx^2} + f \right) dx = 0
$$

Integrate by parts; the end terms vanish ($w = 0$ at $x = 1$, $du/dx = 0$ at $x = 0$):

$$
\int_0^1 \frac{dw}{dx}\,\frac{du}{dx}\, dx = \int_0^1 w\, f \, dx
$$

This **weak form** is equivalent to the heat equation, but it has only first
derivatives, so $u$ can be built from straight pieces, and the insulated end
is built in.

<p class="aside">Primer: Introduction to the Finite Element Method (the calculus of variations) · down arrow: where the idea comes from</p>

Note:
The idea comes from the calculus of variations: which curve between two
points is shortest? The straight line is the one whose length increases
whatever small change we make to it. That is a statement about an integral
over the whole curve, not about each point, and the conditions at the ends
come with it. The weak form is the same kind of statement: multiply the
equation by w, integrate, and integrate by parts. The boundary term is zero
at the insulated end, which is why that condition needs no special
treatment.

<--v-->

## Where the idea comes from

<div class="cols">
<div>

Which curve joining two points is shortest?

The straight line is the one curve whose length increases **whatever** small
change we make to it.

That is a statement about an integral over the whole curve, not about each
point, and the conditions at its ends come with it. The weak form is the same
kind of statement.

</div>
<div style="flex: 0 0 480px">

<img class="fig" src="figures/fem-shortest-path.svg" style="width: 480px" alt="Two points joined by a straight line and three dashed curved paths between the same points.">

</div>
</div>

<p class="aside">Primer: Introduction to the Finite Element Method (the calculus of variations)</p>

Note:
The calculus of variations compares whole curves by a single number, here the
length, and asks which curve is unchanged to first order by any small
variation. Applied to energy, the same idea gives the equations of
mechanics. The weak form is the statement that the equation, multiplied by
any admissible variation w and integrated, gives zero: the integral version
of "unchanged by any small variation".

<--o-->

## Finite elements

Build $u$ from the pieces, $u^h = \sum_A d_A N_A(x)$, and use the same pieces as
the weights, $w = N_A$, in the weak form. Each node gives one equation:

$$
\sum_B \left( \int_0^1 \frac{dN_A}{dx}\,\frac{dN_B}{dx}\, dx \right) d_B
= \int_0^1 N_A\, f \, dx
$$

For the bar, with the same four nodes:

$$
4 \begin{bmatrix}
 1 & -1 &  0 &  0 \\
-1 &  2 & -1 &  0 \\
 0 & -1 &  2 & -1 \\
 0 &  0 & -1 &  2
\end{bmatrix}
\mathbf d
=
\begin{bmatrix} 1/8 \\ 1/4 \\ 1/4 \\ 1/4 \end{bmatrix}
$$

<p class="moral"><b>The same equations as finite differences.</b> Rows 1–3 are
identical. The end node owns only half an element, so its row is the
finite-difference row halved on both sides, which leaves the solution
unchanged. This is special to 1D on a uniform grid.</p>

Note:
N_A are the triangles from the sampling slide: one at node A, zero at every
other node. The integral of the product of two of them is zero unless the two
nodes share an element, so again each equation involves only neighbours.
For a uniform 1D grid the finite element and finite difference equations are
the same; the first row is half of the finite-difference row, with half the
heating, because the end node owns only half an element. The methods part
company in two and three dimensions, on irregular meshes, and where material
properties jump. Below (down arrow): the element matrices add up like
springs.

<--v-->

## Elements add up like springs

<img class="fig" src="figures/fem-spring-carts.svg" style="width: 680px" alt="Three carts joined by springs to each other and to a wall; below, a single spring between two nodes with end forces.">

<div class="cols">
<div>

One spring, stiffness $k$:

$$
k \begin{bmatrix} 1 & -1 \\ -1 & 1 \end{bmatrix}
\begin{bmatrix} U_1 \\ U_2 \end{bmatrix} =
\begin{bmatrix} F_1 \\ F_2 \end{bmatrix}
$$

</div>
<div>

One linear element, length $h$:

$$
\frac{1}{h} \begin{bmatrix} 1 & -1 \\ -1 & 1 \end{bmatrix}
$$

</div>
</div>

The system matrix is the **sum** of the element matrices, each added into the
rows and columns of its own nodes.

Note:
For a network of springs, each spring relates the forces at its two ends to
the displacements of its two ends, and equilibrium of every cart is the sum
over the springs attached to it. The element matrix of a linear element has
exactly the same form, with 1/h in place of the spring constant. Building K by
adding up element matrices is called assembly. The chapter introducing the
finite element method does the spring network in full.

<--o-->

## A finite problem is linear algebra

<div class="cols">
<div>

Either way we arrive at

$$
\mathbf K \, \mathbf d = \mathbf F
$$

Solving it is factorising a matrix, or multiplying matrices and vectors many
times. This is where a model spends most of its time.

$\mathbf d = (0.5,\ 0.469,\ 0.375,\ 0.219)$: exact at the nodes, straight
in between.

</div>
<div style="flex: 0 0 470px">

<img class="fig" src="figures/fem-1d-example.svg" style="width: 470px" alt="The exact parabola, dashed, and the four-element solution, a broken line through five nodes that lie on the parabola.">

</div>
</div>

<p class="aside">Primer: Methods for Solving Numerical Problems</p>

Note:
For four unknowns we factorise the matrix directly, as in school algebra.
A 3D mantle model has millions of unknowns but only a few dozen non-zeros in
each row; factorising would fill in the zeros and run out of memory, so
large models are solved iteratively, by repeated matrix–vector products
(conjugate gradients, multigrid). When a package reports that a solve did not
converge, this is the step. The figure was computed by solving exactly this
system; in 1D, for this equation, the nodal values are exact.

<--o-->

## Finite elements and finite differences in practice

<div class="cols">
<div class="smaller">

| | Finite differences | Finite elements |
|---|---|---|
| Geometry | regular grids | any mesh, curved boundaries |
| Flux conditions | extra points outside | built into the weak form |
| Material jumps | careful averaging | element by element |
| Programming | simple | more book-keeping |
| Examples | LaMEM, StagYY | Underworld, ASPECT, CitcomS |

</div>
<div style="flex: 0 0 380px">

<img class="fig" src="figures/fem-domain-mapping.svg" style="width: 380px" alt="A smooth egg-shaped domain divided into twelve four-sided elements; a reference square maps onto one of them.">

</div>
</div>

<p class="aside">Primer: Survey of Numerical Methods · Practical Finite Elements</p>

Note:
Finite differences are quick to write and efficient on regular grids, and
several mantle convection codes use them (StagYY is strictly a finite volume
code, a close relative). Finite elements cost more book-keeping, but the mesh
can follow any shape (each element is a mapped copy of a reference square),
flux conditions come for free, and a jump in viscosity can sit on an element
boundary. The book-keeping is exactly what a package does for you. Both
methods improve as the mesh is refined; neither is exact.

<--o-->

## What you give a package

<div class="cols">
<div style="flex: 0 0 380px">

<img class="fig" src="figures/conservation-template.svg" style="width: 380px" alt="A closed volume Omega with surface Gamma and an outward surface element d Gamma; streamlines of the velocity u pass through it.">

</div>
<div>

Every conservation law has this form; only the coloured terms change.
The flux $\mathbf F$ comes from a **constitutive law**.

$$
\textcolor{#1b6f6a}{\dot{\mathbf u}} - \nabla \cdot \textcolor{#3a6ea5}{\mathbf F} - \textcolor{#b23a6e}{\mathbf h} = 0
$$

</div>
</div>

<div class="template">

$$
\def\arraystretch{2.25} \begin{array}{rl}
\textcolor{#1b6f6a}{\underbrace{\left[ \frac{\partial T}{\partial t} + \mathbf v \cdot \nabla T \right]}_{\dot{\mathbf u}}}
- \nabla \cdot \textcolor{#3a6ea5}{\underbrace{\left[ \kappa \nabla T \right]}_{\mathbf F}}
- \textcolor{#b23a6e}{\underbrace{\left[ H \right]}_{\mathbf h}} = 0
& \quad \text{heat} \\
\textcolor{#1b6f6a}{\underbrace{\left[ S_s \frac{\partial h}{\partial t} \right]}_{\dot{\mathbf u}}}
- \nabla \cdot \textcolor{#3a6ea5}{\underbrace{\left[ \kappa \left( \nabla h - \mathbf s \right) \right]}_{\mathbf F}}
- \textcolor{#b23a6e}{\underbrace{\left[ W \right]}_{\mathbf h}} = 0
& \quad \text{Darcy flow} \\
- \nabla \cdot \textcolor{#3a6ea5}{\underbrace{\left[ \eta \left( \nabla \mathbf u + \nabla \mathbf u^{\mathsf T} \right) - p \mathbf I \right]}_{\mathbf F}}
- \textcolor{#b23a6e}{\underbrace{\left[ \rho \mathbf g \right]}_{\mathbf h}} = 0
& \quad \text{Stokes flow} \\
\textcolor{#1b6f6a}{\underbrace{\rho \left[ \frac{\partial \mathbf u}{\partial t} + \left( \mathbf u \cdot \nabla \right) \mathbf u \right]}_{\dot{\mathbf u}}}
- \nabla \cdot \textcolor{#3a6ea5}{\underbrace{\left[ \eta \left( \nabla \mathbf u + \nabla \mathbf u^{\mathsf T} \right) - p \mathbf I \right]}_{\mathbf F}}
- \textcolor{#b23a6e}{\underbrace{\left[ \rho \mathbf g \right]}_{\mathbf h}} = 0
& \quad \text{Navier–Stokes}
\end{array}
$$

</div>

Note:
This is the conservation law of chapter 1, written so that every equation in
the book fits it: a rate of change (including advection), the divergence of a
flux, and a source. Heat, groundwater, slow viscous flow and inertial flow
differ only in what goes in the three brackets, and the flux is always a
constitutive law: conductivity, permeability, viscosity, measured for the
material. A sign to watch: here F points down the gradient (the heat flow is
−F), while chapter 1 writes the outward flux, with the opposite sign.
Underworld describes every one of its solvers this way.

<--v-->

## Where the template comes from

$$
\textcolor{#1b6f6a}{\underbrace{\frac{d}{dt} \int_\Omega \rho \phi \, d\Omega}_{\text{rate of change}}}
= - \textcolor{#3a6ea5}{\underbrace{\int_\Gamma \mathbf q \cdot \mathbf{d\Gamma}}_{\text{diffusion out}}}
+ \textcolor{#b23a6e}{\underbrace{\int_\Omega \rho H \, d\Omega}_{\text{sources}}}
- \textcolor{#1b6f6a}{\underbrace{\int_\Gamma \rho \phi \, \mathbf v \cdot \mathbf{d\Gamma}}_{\text{carried out by the flow}}}
$$

<div class="cols">
<div class="symbols">

- $\phi$: the quantity, per unit mass; $\rho$: density
- $\mathbf v$: velocity of the material
- $\mathbf q$: diffusive flux, e.g. heat flow $-k \nabla T$
- $H$: sources, per unit mass
- $\Omega$: any volume; $\Gamma$: its surface; $\mathbf{d\Gamma}$: outward element

</div>
<div style="flex: 0 0 360px">

<img class="fig" src="figures/conservation-template.svg" style="width: 360px" alt="A closed volume Omega with surface Gamma and an outward surface element d Gamma; streamlines of the velocity v pass through it.">

</div>
</div>

The divergence theorem turns the surface integrals into volume integrals; the
volume is arbitrary, so the integrand vanishes everywhere:

$$
\textcolor{#1b6f6a}{\underbrace{\frac{d \rho \phi}{dt} + \nabla \cdot \rho \phi \mathbf v}_{\dot{\mathbf u}}}
- \nabla \cdot \textcolor{#3a6ea5}{\underbrace{\left( -\mathbf q \right)}_{\mathbf F}}
- \textcolor{#b23a6e}{\underbrace{\rho H}_{\mathbf h}} = 0
$$

Note:
This is the general conservation law of chapter 1, term by term: the change
of the amount of φ inside Ω is what diffuses out through Γ, what the flow
carries out through Γ, and what the sources make inside. The divergence
theorem turns both surface integrals into integrals over Ω; because Ω is
arbitrary, the integrand itself must be zero everywhere, and that is the
template. The rate of change and the advection together make u̇, the source
is h, and the template flux F is minus the outward diffusive flux q: for heat
q = −k∇T, so F = k∇T, which is the form on the template slide. (Chapter 1
writes the outward flux as F; here it is q to keep the two apart.) The weak
form keeps the integral over Ω and moves one derivative onto the weight
function, instead of letting the volume shrink to a point.

<--v-->

## The weak form of the template

Multiply by $w$, integrate over $\Omega$, and integrate the flux term by parts:

$$
\int_\Omega w \, \textcolor{#1b6f6a}{\dot{\mathbf u}} \, d\Omega
+ \int_\Omega \nabla w \cdot \textcolor{#3a6ea5}{\mathbf F} \, d\Omega
- \int_\Omega w \, \textcolor{#b23a6e}{\mathbf h} \, d\Omega
- \int_\Gamma w \, \textcolor{#3a6ea5}{\mathbf F} \cdot \mathbf n \, d\Gamma = 0
$$

- The integrals and the assembly are the same for every equation: a code
  needs only the three terms
- Flux conditions on the boundary enter through the last integral
- Our bar: $\textcolor{#1b6f6a}{\dot{\mathbf u}} = 0$, $\textcolor{#3a6ea5}{\mathbf F} = du/dx$, $\textcolor{#b23a6e}{\mathbf h} = f$

Note:
Check it against the bar: with no time dependence, F = du/dx and h = f, this
is the weak form we wrote down earlier, and the boundary integral is the
w du/dx term that vanished at both ends. The integration by parts is done
once, for the template, not again for each equation. In Underworld, and in
PETSc underneath it, the terms that multiply w and the terms that multiply
its gradient are the two functions a solver is given.

<--v-->

## Gradients and material: $\mathbf B^{\mathsf T} \mathbf D \mathbf B$

The flux is a material matrix $\mathbf D$ times gradients of the unknowns, and
on the mesh those gradients are a matrix $\mathbf B$ times the nodal values:

<div class="smaller">

$$
\textcolor{#3a6ea5}{\mathbf F} = \mathbf D \, \nabla u^h, \quad
\nabla u^h = \sum_B \mathbf B_B \, d_B
\quad \Longrightarrow \quad
K_{AB} = \int_\Omega \mathbf B_A^{\mathsf T} \, \mathbf D \, \mathbf B_B \, d\Omega
$$

</div>

<div class="cols smaller">
<div style="flex: 0 0 38%">

Heat in 2D

$$
\mathbf B_A = \begin{bmatrix} N_{A,x} \\ N_{A,y} \end{bmatrix}, \quad
\mathbf D = \begin{bmatrix} \kappa & 0 \\ 0 & \kappa \end{bmatrix}
$$

</div>
<div>

Stokes in 2D

$$
\mathbf B_A = \begin{bmatrix} N_{A,x} & 0 \\ 0 & N_{A,y} \\ N_{A,y} & N_{A,x} \end{bmatrix}, \quad
\mathbf D = \eta \begin{bmatrix} 2 & 0 & 0 \\ 0 & 2 & 0 \\ 0 & 0 & 1 \end{bmatrix}
$$

</div>
</div>

<div class="aside">

$N_{A,x} = \partial N_A / \partial x$. In 1D, $\mathbf B_A = dN_A/dx$ and $\mathbf D = k$: the element matrix on the springs slide.

</div>

Note:
B is the gradient operator applied to one shape function; D holds the
material properties. For heat, B is the gradient of N_A and D the
conductivity tensor; an anisotropic conductivity fills in the off-diagonal
terms. For Stokes, B turns the nodal velocities (u_B, v_B) into the strain
rate written as a vector (ε̇xx, ε̇yy, 2ε̇xy), and D turns that into the
deviatoric stress, τ = 2ηε̇. The pressure is a second unknown with its own
matrices; the solvers chapter has the mixed formulation. Every element matrix in the
course has this shape, and only B and D change.

<--o-->

## To take away

- PDEs balance fluxes against gradients; the material properties set the balance
- Computers keep samples: values at nodes, interpolated in between
- Finite differences replace derivatives by differences; finite elements ask
  the equation to hold on average (the weak form)
- Both end as $\mathbf K\,\mathbf d = \mathbf F$, and solving that is most of the work

Read on in the Primer:

- [10 Time integration](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/time-integration)
- [12 Introduction to the finite element method](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/fem-introduction)
- [13 Practical finite elements](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/fem-practice)
- [14 Solvers](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/solvers)

Note:
A good exercise: redo the four-node example with two nodes, by finite
differences and by finite elements, and compare with the exact parabola.
Another: find the largest time step for the decay equation that does not
oscillate.
