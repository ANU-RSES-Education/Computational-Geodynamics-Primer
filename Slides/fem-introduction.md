---
slides:
  title: The finite element method — a first look
---

<!-- .slide: class="title-slide" -->

# The finite element method

<p class="subtitle">A first look, in fifteen minutes</p>

Louis Moresi

<p class="aside">Computational Geodynamics Primer, chapters 12–14 ·
press <b>S</b> for speaker notes, <b>O</b> for an overview</p>

Note:
This talk is the short version of chapters 12 to 14 of the Primer. The notes
under each slide (press S) are the commentary that goes with it, so the deck
can be read on its own or used by someone else to give the same talk.
Fifteen minutes is about one minute a slide.

<--o-->

## What are we trying to compute?

A field — temperature, displacement, velocity — that satisfies a differential
equation inside a body, with conditions on its boundary.

- The body has an awkward shape
- The material properties change from place to place
- So there is no formula for the answer: we want numbers we can trust

Our test problem: steady conduction in a bar, heated uniformly at rate $f$,
insulated at one end and held at zero at the other.

$$
\frac{d^2 u}{dx^2} + f = 0, \qquad 0 < x < 1, \qquad
\frac{du}{dx}(0) = 0, \qquad u(1) = 0
$$

Note:
Everything we do today works on this one-dimensional problem, which we can also
solve exactly: u = (1 − x²)/2 when f = 1. Having the exact answer lets us see
how good the approximation is. The point of the method, though, is the
problems we cannot solve exactly, such as conduction or flow in a subducting
slab, where the geometry and the material properties are complicated.

<--o-->

## Three ideas

1. Ask the equation an **integral** question instead of a pointwise one
2. Build the answer from **simple local pieces**
3. Each piece talks only to its **neighbours**, so the equations form a
   sparse matrix problem

$$
\mathbf{K}\,\mathbf{d} = \mathbf{F}
$$

Note:
These three ideas are the whole method. The rest is book-keeping: which piece
belongs where, and how to do the integrals. We take them in order.

<--o-->

## Idea 1: an integral question

<div class="cols">
<div>

Which curve joining two points is shortest?

The straight line is the one curve whose length increases **whatever** small
change we make to it.

That statement is an integral over the curve, and the conditions at its
ends come with it.

</div>
<div style="flex: 0 0 540px">

<img class="fig" src="figures/fem-shortest-path.svg" style="width: 540px" alt="Two points joined by a straight line and three dashed curved paths between the same points.">

</div>
</div>

<p class="aside">Chapter 12: the variational calculus</p>

Note:
This is the variational idea. Rather than asking what the curve does at each
point, we compare whole curves using a single number, the length, and ask which
one is unchanged to first order by any small variation. The same idea, applied
to energy, gives the equations of mechanics. We use the idea, not the
derivation: chapter 12 works through it.

<--o-->

## The weak form

Multiply the equation by any function $w$ that is zero where $u$ is fixed
($x = 1$), integrate over the bar, and integrate by parts:

$$
\int_0^1 w \left( \frac{d^2 u}{dx^2} + f \right) dx = 0
\quad\Longrightarrow\quad
\int_0^1 \frac{dw}{dx}\,\frac{du}{dx}\, dx = \int_0^1 w\, f \, dx
$$

- Only **first** derivatives remain, so $u$ can have kinks
- The insulated end, $du/dx = 0$ at $x = 0$, is built into the equation
- The fixed end, $u(1) = 0$, goes into the choice of functions

Note:
The boundary term from integrating by parts is w du/dx evaluated at the two
ends. It vanishes at x = 1 because w does, and at x = 0 because the end is
insulated. With a heat flux h through that end it would leave a term w(0)h on
the right: flux conditions appear in the weak form by themselves, which is why
they are called natural. The fixed value is called an essential condition.
Lowering the derivatives from two to one is what lets us build u from
straight-line pieces.

<--o-->

## Idea 2: simple local pieces

<div class="cols">
<div>

Divide the bar into elements and write

$$
u^h(x) = \sum_A d_A \, N_A(x)
$$

$N_A$ is one at node $A$, zero at every other node, and linear in between.

The unknowns $d_A$ are the values of $u^h$ at the nodes.

</div>
<div style="flex: 0 0 640px">

<img class="fig" src="figures/fem-1d-basis.svg" style="width: 640px" alt="A smooth curve and its piecewise-linear interpolant; the interpolant as a sum of scaled triangles; two neighbouring unit triangles N_A and N_B.">

</div>
</div>

Note:
The figure shows the same piecewise-linear function three ways: (a) as a
broken line through the nodal values, (b) as a sum of triangles, one per node,
each scaled by its nodal value, and (c) two of the triangles, the shape
functions N_A and N_B, which overlap only over the element they share. That
overlap is the third idea.

<--o-->

## From the weak form to a matrix

Use the shape functions as the test functions too: $w = N_A$, one node at a
time (Galerkin's method). Each node gives one equation,

$$
\sum_B \underbrace{\left( \int_0^1 \frac{dN_A}{dx}\,\frac{dN_B}{dx}\, dx \right)}_{K_{AB}} d_B
= \underbrace{\int_0^1 N_A\, f \, dx}_{F_A}
$$

so all of them together are

$$
\mathbf{K}\,\mathbf{d} = \mathbf{F}
$$

Note:
The weak form had to hold for every w. With a finite set of shape functions we
can only ask it to hold for each of them, and that gives exactly as many
equations as unknown nodal values. K is called the stiffness matrix, for a
reason we see on the next slide. K_AB is zero unless nodes A and B share an
element, because otherwise N_A and N_B never overlap.

<--o-->

## Idea 3: elements are like springs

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
adding up element matrices is called assembly. Chapter 12 does the spring
network in full.

<--o-->

## Assembling four elements

Nodes at $x = 0, \tfrac14, \tfrac12, \tfrac34$ (the value at $x = 1$ is fixed),
$h = \tfrac14$, $f = 1$:

$$
4 \begin{bmatrix}
 1 & -1 &  0 &  0 \\
-1 &  2 & -1 &  0 \\
 0 & -1 &  2 & -1 \\
 0 &  0 & -1 &  2
\end{bmatrix}
\begin{bmatrix} d_0 \\ d_1 \\ d_2 \\ d_3 \end{bmatrix}
=
\begin{bmatrix} 1/8 \\ 1/4 \\ 1/4 \\ 1/4 \end{bmatrix}
$$

Most entries are zero: each node is coupled only to its neighbours.

Note:
Each interior node belongs to two elements, so it collects 1/h from each: the
2 on the diagonal. Node 0 belongs to one element only. The right-hand side is
the heating shared out over each node's shape function: f h for an interior
node, half that at the end. The node at x = 1 is not an unknown, and because
its value is zero it adds nothing to F. In 2D and 3D the matrix has millions of
rows but still only a handful of non-zeros in each, and that sparsity is what
makes large models affordable.

<--o-->

## The answer

<div class="cols">
<div style="flex: 0 0 600px">

<img class="fig" src="figures/fem-1d-example.svg" style="width: 600px" alt="The exact parabola u equals one minus x squared over two, dashed, and the four-element finite element solution, a broken line through five nodes that lie on the parabola.">

</div>
<div>

$\mathbf{d} = (0.5,\ 0.469,\ 0.375,\ 0.219)$

- The nodal values are exact (special to 1D)
- Between nodes, $u^h$ is the chord
- Halve $h$ and the error falls by four

</div>
</div>

Note:
The figure was computed by assembling and solving exactly the system on the
previous slide. For this equation in one dimension the nodal values happen to
be exact; in general they are not, but the error still shrinks as h². The
largest gap between the chord and the parabola is h²/8 here, so 1/128 with
four elements.

<--o-->

## Real domains

<div class="cols">
<div style="flex: 0 0 660px">

<img class="fig" src="figures/fem-domain-mapping.svg" style="width: 660px" alt="A smooth egg-shaped domain divided into twelve four-sided elements; a reference square maps onto one of them.">

</div>
<div>

- Mesh the domain into elements of any shape
- Each element is the image of a reference square
- Integrals over the square are done with a few well-placed points (Gauss
  quadrature)
- Shape functions in 2D are products of the 1D ones

</div>
</div>

<p class="aside">Chapter 13: shape functions, element matrices, numerical integration</p>

Note:
Because the weak form is an integral, splitting the domain into elements just
splits the integral into a sum. The elements can be distorted, as long as each
one is a smooth mapping of a reference square; the change of variables brings
in the Jacobian of the mapping, and the integrals on the square are done
exactly with Gauss quadrature. The mesh follows the boundary only at the
nodes: the thin slivers between the straight element edges and the curved
boundary are the error in the geometry.

<--o-->

## One recipe for many equations

$$
K_{AB} = \int_\Omega \mathbf{B}_A^{\mathsf T}\, \mathbf{D}\, \mathbf{B}_B \, d\Omega
$$

- $\mathbf{B}_A$: derivatives of the shape function of node $A$
- $\mathbf{D}$: the material — conductivity for heat, elastic moduli for a
  solid, viscosity for slow (Stokes) flow

The same machinery solves heat flow, elasticity and mantle flow.

Note:
In 1D, B is just dN/dx and D is the conductivity, which recovers our
stiffness matrix. For a vector unknown such as velocity, B holds the
strain-rate operator and D the viscosity. This is why one finite element code
can serve all of these problems, and why codes such as Underworld are built
around assembling these integrals element by element.

<--o-->

## The recipe

1. Write the weak form of the equations
2. Mesh the domain into elements
3. Compute each element matrix, by quadrature on the reference element
4. Assemble $\mathbf{K}$ and $\mathbf{F}$
5. Impose the fixed values
6. Solve $\mathbf{K}\,\mathbf{d} = \mathbf{F}$ (chapter 14)
7. Compute fluxes and stresses inside the elements

Note:
Step 7: derivatives of the shape functions jump across element boundaries, so
fluxes and stresses are defined inside the elements, not at the nodes.
Recovering smooth nodal fields from them is a further step, described in
chapter 13. Step 6 is its own subject: for large problems the matrix is solved
iteratively, which is chapter 14.

<--o-->

## To take away

- The weak form: an integral statement, with the flux conditions built in
- Shape functions: the answer is a sum of local pieces
- Assembly: elements add up, like springs, into a sparse $\mathbf{K}\,\mathbf{d} = \mathbf{F}$

Read on in the Primer:
[12 Introduction to the finite element method](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/fem-introduction) ·
[13 Practical finite elements](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/fem-practice) ·
[14 Solvers](https://anu-rses-education.github.io/Computational-Geodynamics-Primer/book/solvers)

Note:
A good exercise: redo the assembly with two elements instead of four, check
that the nodal values are still exact, and compare the largest error between
the nodes with the four-element result.
