---
authors: [lm]
---

(sec-solutions)=
# Solutions to Selected Problems

Worked solutions to the exercises marked {sup}`★` in each chapter, in the order
the chapters appear in the book. Try the exercise before reading the solution.

(sol-elasticity)=
## Stress, Strain and Elasticity

Exercises: [](#sec-elasticity-exercises).

### Exercise 1: Rotation without Strain

The only non-zero components of the displacement gradient are $\partial u_x / \partial y = -\theta$ and
$\partial u_y / \partial x = \theta$. The strain is the symmetric part,
$\varepsilon_{xy} = \tfrac{1}{2}(-\theta + \theta) = 0$, and the diagonal components are zero too, so
$\boldsymbol{\varepsilon} = 0$. The rotation tensor has $\omega_{yx} = \tfrac{1}{2}(\theta + \theta) = \theta$ and
$\omega_{xy} = -\theta$: the whole displacement gradient is rotation. This is why the stress, which must not change when
a solid is turned without being deformed, can depend only on the strain.

### Exercise 2: Moduli from the Uniaxial Test

By symmetry $\varepsilon_{xx} = \varepsilon_{yy}$, so $\varepsilon_{kk} = 2\varepsilon_{xx} + \varepsilon_{zz}$. The
sides are free, so

$$
\sigma_{xx} = \lambda (2\varepsilon_{xx} + \varepsilon_{zz}) + 2\mu \varepsilon_{xx} = 0
\quad \Rightarrow \quad
\varepsilon_{xx} = -\frac{\lambda}{2(\lambda + \mu)} \varepsilon_{zz}
$$

which gives $\nu = -\varepsilon_{xx}/\varepsilon_{zz} = \lambda / 2(\lambda + \mu)$. The axial stress is

$$
\sigma_{zz} = \lambda (2\varepsilon_{xx} + \varepsilon_{zz}) + 2\mu \varepsilon_{zz}
    = \left( \frac{\lambda \mu}{\lambda + \mu} + 2\mu \right) \varepsilon_{zz}
    = \frac{\mu (3\lambda + 2\mu)}{\lambda + \mu} \, \varepsilon_{zz}
$$

so $E = \mu (3\lambda + 2\mu)/(\lambda + \mu)$. With $\nu = \tfrac{1}{4}$, $4\lambda = 2(\lambda + \mu)$ and
$\lambda = \mu$.

### Exercise 3: Stress in a Sedimentary Basin

a) $\sigma_{zz} = -\rho g z = -2400 \times 9.81 \times 4000 = -94$ MPa. With $\nu = 0.2$,
$\nu / (1 - \nu) = 0.25$, so $\sigma_{xx} = \sigma_{yy} = -24$ MPa. The differential stress is 71 MPa.

b) Both stresses increase linearly with depth, the horizontal one at a quarter of the rate of the vertical one; in a
lithostatic state the two lines would coincide. With $\nu = 0.4$, $\nu / (1 - \nu) = 2/3$: the horizontal stress at
4 km rises to $-63$ MPa and the differential stress falls to 31 MPa. A rock with a Poisson's ratio closer to
$\tfrac{1}{2}$ resists changes of volume more strongly relative to changes of shape, and its stress state is closer to
lithostatic.

### Exercise 4: Columnar Joints

The flow cracks when $E \alpha \Delta T / (1 - \nu) = 10$ MPa, that is when

$$
\Delta T = \frac{(1 - \nu) \times 10^7}{E \alpha} = \frac{0.75 \times 10^7}{7 \times 10^{10} \times 3 \times 10^{-5}}
    \approx 4 \text{ K}
$$

A few degrees of cooling is enough. The thermal tension acts parallel to the cooling surface, and a crack opens
perpendicular to the greatest tension, so the cracks are perpendicular to the surface. As the cooling front moves into
the flow, the cracks grow with it, and the flow is divided into long columns perpendicular to its upper and lower
surfaces.

### Exercise 5: Moduli of the Upper Mantle

$$
\mu = \rho V_S^2 = 3380 \times (4450)^2 = 67 \text{ GPa}, \qquad
\lambda + 2\mu = \rho V_P^2 = 3380 \times (8000)^2 = 216 \text{ GPa}
$$

so $\lambda = 82$ GPa and $K = \lambda + \tfrac{2}{3}\mu = 127$ GPa. Then
$\nu = \lambda / 2(\lambda + \mu) = 0.28$ and $E = 2\mu (1 + \nu) = 171$ GPa, as in the table. These are dynamic
moduli at a pressure of about 3 GPa and a temperature above 1000 °C. Olivine at room temperature and pressure has
$\mu \approx 78$ GPa and $K \approx 129$ GPa: at 100 km the softening by temperature outweighs the stiffening by
pressure, most of all in shear.

(sol-navier-stokes)=
## Navier-Stokes Equation

Exercises: [](#sec-navier-stokes-exercises).

### Exercise 1: Material Derivative

The material derivative is:
$$
\frac{D\mathbf{f}}{Dt} = \frac{\partial \mathbf{f}}{\partial t} + (\uv \cdot \GRAD)\mathbf{f}
$$

For the advective term to equal the total derivative, we need:
$$
\frac{\partial \mathbf{f}}{\partial t} = 0
$$

**Physical meaning**: This occurs when the flow is **steady** (time-independent at fixed points in space). In steady flow, all changes experienced by a fluid parcel are due to its motion through spatially varying fields, not due to temporal changes at fixed locations.

### Exercise 2: Isothermal Atmosphere

In hydrostatic equilibrium: $\frac{dp}{dz} = -\rho g$

For an ideal gas: $p = \rho RT$ where $T$ is constant.

Therefore: $\rho = \frac{p}{RT}$

Substituting into the hydrostatic equation:
$$
\frac{dp}{dz} = -\frac{pg}{RT} = -\frac{p}{H_s}
$$

where $H_s = RT/g$ is the scale height.

Integrating:
$$
p(z) = p(0)\exp\left(-\frac{z}{H_s}\right)
$$

And from the equation of state:
$$
\rho(z) = \frac{p(z)}{RT} = \rho(0)\exp\left(-\frac{z}{H_s}\right)
$$

For the troposphere, take $T \approx 250$ K:
$$
H_s = \frac{287 \times 250}{9.81} \approx 7.3 \text{ km}
$$

This is indeed on the order of 8 km.

### Exercise 3: Vector Differential Operators

**Divergence** (scalar):
$$
\DIV \uv = \frac{\partial u}{\partial x} + \frac{\partial v}{\partial y} + \frac{\partial w}{\partial z}
$$
Index notation: $\nabla_k u_k$ or $\partial u_k/\partial x_k$

Physical meaning: Rate of volume expansion per unit volume.

**Curl** (vector):
$$
\CURL \uv = \left(\frac{\partial w}{\partial y} - \frac{\partial v}{\partial z}, \frac{\partial u}{\partial z} - \frac{\partial w}{\partial x}, \frac{\partial v}{\partial x} - \frac{\partial u}{\partial y}\right)
$$
Index notation: $\varepsilon_{ijk}\partial u_k/\partial x_j$

Physical meaning: Local rotation or vorticity of the fluid.

**Directional derivative** (scalar operator):
$$
\uv \cdot \GRAD = u\frac{\partial}{\partial x} + v\frac{\partial}{\partial y} + w\frac{\partial}{\partial z}
$$
Index notation: $u_k \partial/\partial x_k$

Physical meaning: Rate of change along the direction of velocity.

**Laplacian** (scalar):
$$
\nabla^2 = \frac{\partial^2}{\partial x^2} + \frac{\partial^2}{\partial y^2} + \frac{\partial^2}{\partial z^2}
$$
Index notation: $\partial^2/\partial x_k \partial x_k$

Physical meaning: Measure of how much a field differs from its average over neighboring points.

### Exercise 4: Pollutant Transport

Given: $\uv = (\alpha x, -\alpha y, 0)$ and $c = c_0 + \gamma t + \beta x^2 y e^{-\alpha t}$

**(a) Eulerian rate of change** (at fixed point):
$$
\frac{\partial c}{\partial t} = \gamma - \alpha\beta x^2 y e^{-\alpha t}
$$

**(b) Lagrangian rate of change** (following parcels):
$$
\frac{Dc}{Dt} = \frac{\partial c}{\partial t} + \uv \cdot \GRAD c
$$

First calculate $\GRAD c$:
$$
\GRAD c = \left(2\beta xy e^{-\alpha t}, \beta x^2 e^{-\alpha t}, 0\right)
$$

Then:
$$
\begin{aligned}
\uv \cdot \GRAD c &= \alpha x(2\beta xy e^{-\alpha t}) + (-\alpha y)(\beta x^2 e^{-\alpha t}) \\
&= 2\alpha\beta x^2y e^{-\alpha t} - \alpha\beta x^2 y e^{-\alpha t} \\
&= \alpha\beta x^2 y e^{-\alpha t}
\end{aligned}
$$

Therefore:
$$
\frac{Dc}{Dt} = \gamma - \alpha\beta x^2 y e^{-\alpha t} + \alpha\beta x^2 y e^{-\alpha t} = \gamma
$$

The concentration increases at constant rate $\gamma$ following fluid parcels!

**(c) Concentration at $t = 1$**:

First find the particle path. The trajectory satisfies:
$$
\frac{dx}{dt} = \alpha x, \quad \frac{dy}{dt} = -\alpha y
$$

Solutions: $x(t) = x_0 e^{\alpha t}$, $y(t) = y_0 e^{-\alpha t}$

Starting at $(x_0, y_0, 0) = (1, 1, 0)$ at $t = 0$:
- At $t = 1$: $x(1) = e^\alpha$, $y(1) = e^{-\alpha}$

Since $Dc/Dt = \gamma$:
$$
c(t) = c(0) + \int_0^t \gamma \, dt' = c(0) + \gamma t
$$

Initial concentration: $c(0) = c_0 + \beta(1)^2(1)e^0 = c_0 + \beta$

Final concentration: $c(1) = c_0 + \beta + \gamma$

### Exercise 7: Pressure in Inviscid Flow

Given: $\uv = (kx, -ky, 0)$ (steady, inviscid, incompressible)

Check incompressibility:
$$
\DIV \uv = k - k + 0 = 0 \quad \checkmark
$$

Calculate the advective acceleration:
$$
(\uv \cdot \GRAD)\uv = \left(kx\frac{\partial}{\partial x} - ky\frac{\partial}{\partial y}\right)(kx, -ky, 0)
= (k^2 x, k^2 y, 0) = \GRAD\left(\frac{k^2x^2}{2} + \frac{k^2y^2}{2}\right)
$$

Euler equation (inviscid Navier-Stokes):
$$
(\uv \cdot \GRAD)\uv = -\frac{1}{\rho}\GRAD p - g\hat{\mathbf{k}}
$$

Therefore:
$$
\GRAD\left(\frac{k^2x^2}{2} + \frac{k^2y^2}{2}\right) = -\frac{1}{\rho}\GRAD p - \GRAD(gz)
$$

Integrating:
$$
p = p_0 - \rho\left(\frac{k^2x^2}{2} + \frac{k^2y^2}{2} + gz\right)
$$

where $p_0$ is the pressure at the origin.

### Exercise 8: Cylindrical Continuity Equation

Transform from Cartesian $(x, y, z)$ to cylindrical $(r, \theta, z)$:
$$
x = r\cos\theta, \quad y = r\sin\theta, \quad z = z
$$

Velocity transformation:
$$
u_r = u\cos\theta + v\sin\theta, \quad u_\theta = -u\sin\theta + v\cos\theta, \quad u_z = w
$$

Using the chain rule:
$$
\frac{\partial}{\partial x} = \cos\theta\frac{\partial}{\partial r} - \frac{\sin\theta}{r}\frac{\partial}{\partial \theta}
\frac{\partial}{\partial y} = \sin\theta\frac{\partial}{\partial r} + \frac{\cos\theta}{r}\frac{\partial}{\partial \theta}
$$

Substitute into the Cartesian continuity equation $\partial u/\partial x + \partial v/\partial y + \partial w/\partial z = 0$ and use the velocity transformations. After simplification using trigonometric identities:
$$
\frac{1}{r}\frac{\partial(ru_r)}{\partial r} + \frac{1}{r}\frac{\partial u_\theta}{\partial \theta} + \frac{\partial u_z}{\partial z} = 0
$$

### Exercise 11: Stagnation-Point Streamlines

With $\uv = (\alpha x, -\alpha y, 0)$, the streamline equations $dx/u = dy/v = dz/w$ give

$$
\frac{dy}{dx} = -\frac{y}{x}, \qquad \frac{dz}{dx} = 0
$$

so $z$ is constant and $\ln|y| = -\ln|x| + \text{const}$, that is,

$$
x y = c
$$

The streamlines are rectangular hyperbolae with the axes as asymptotes. For $\alpha > 0$ fluid arrives along the $y$
axis, toward the origin, and leaves along the $x$ axis. The origin, where the velocity is zero, is a stagnation
point. In the mantle, a flow of this shape is found where a downwelling reaches the base of the mantle, or a plume
reaches the base of the lithosphere, and spreads sideways.

### Exercise 12: Particle Paths

Integrate $d\mathbf{x}/dt = \uv$ from $\mathbf{x}(0) = (x_0, y_0, z_0)$:

$$
\frac{dx}{dt} = e^{-t} z, \qquad \frac{dy}{dt} = 0, \qquad \frac{dz}{dt} = 0
$$

so $y = y_0$, $z = z_0$, and $dx/dt = z_0 e^{-t}$, which gives

$$
x = x_0 + z_0 \left( 1 - e^{-t} \right)
$$

Each element moves in a straight line parallel to the $x$ axis and comes to rest after travelling a distance $z_0$.

### Exercise 13: Unsteady Flow

a) At a fixed time $t$, $dy/dx = v/u = kt/u_0$, so the streamlines are the straight lines

$$
y = \frac{k t}{u_0} x + c
$$

whose slope increases with time: horizontal at $t = 0$ and steeper later.

b) Integrating $d\mathbf{x}/dt = \uv$ from $(x_0, y_0)$ gives $x = x_0 + u_0 t$ and $y = y_0 + \tfrac{1}{2} k t^2$.
Eliminating $t$,

$$
y - y_0 = \frac{k}{2 u_0^2} (x - x_0)^2
$$

a parabola. The particle path is curved although every streamline is straight, because the flow is unsteady.

(sol-inviscid-flows)=
## Inviscid Flows and Vorticity

Exercises: [](#sec-inviscid-flows-exercises).

### Exercise 1: Vector Identity

Start with the term $\mathbf{b} \times (\CURL \mathbf{a})$ in index notation:
$$
\begin{aligned}
[\mathbf{b} \times (\CURL \mathbf{a})]_i &= \varepsilon_{ijk} b_j [\CURL \mathbf{a}]_k \\
&= \varepsilon_{ijk} b_j \varepsilon_{klm} \frac{\partial a_m}{\partial x_l} \\
&= \varepsilon_{kij} \varepsilon_{klm} b_j \frac{\partial a_m}{\partial x_l}
\end{aligned}
$$

Using the identity $\varepsilon_{kij}\varepsilon_{klm} = \delta_{il}\delta_{jm} - \delta_{im}\delta_{jl}$:
$$
= (\delta_{il}\delta_{jm} - \delta_{im}\delta_{jl}) b_j \frac{\partial a_m}{\partial x_l} = b_j \frac{\partial a_j}{\partial x_i} - b_j \frac{\partial a_i}{\partial x_j}
$$

Similarly:
$$
[\mathbf{a} \times (\CURL \mathbf{b})]_i = a_j \frac{\partial b_j}{\partial x_i} - a_j \frac{\partial b_i}{\partial x_j}
$$

Adding these:
$$
\mathbf{b} \times (\CURL \mathbf{a}) + \mathbf{a} \times (\CURL \mathbf{b}) = \GRAD(\mathbf{a} \cdot \mathbf{b}) - (\mathbf{b} \cdot \GRAD)\mathbf{a} - (\mathbf{a} \cdot \GRAD)\mathbf{b}
$$

Rearranging gives the vector identity.

**For the second part**, set $\mathbf{a} = \mathbf{b} = \uv$:
$$
2\uv \times \boldsymbol{\omega} = \GRAD|\uv|^2 - 2(\uv \cdot \GRAD)\uv
$$

Dividing by 2 and rearranging:
$$
(\uv \cdot \GRAD)\uv = \GRAD\left(\frac{1}{2}|\uv|^2\right) - \uv \times \boldsymbol{\omega}
$$

### Exercise 2: Channel Constriction

**Conservation of mass** (volume flux):

Outside constriction (point 1): width $w_1$, depth $h_1 = h$, velocity $u_1 = U$

Inside constriction (point 2): width $w_2 = w_1/2$, depth $h_2 = h/2$, velocity $u_2$

Volume flux: $u_1 h_1 w_1 = u_2 h_2 w_2$

Therefore:
$$
u_2 = u_1 \frac{h_1 w_1}{h_2 w_2} = U \frac{h \cdot w_1}{(h/2) \cdot (w_1/2)} = 4U
$$

**Bernoulli's equation** along surface streamline ($p = p_0$ everywhere):
$$
\frac{u_1^2}{2} + gh_1 = \frac{u_2^2}{2} + gh_2
\frac{U^2}{2} + gh = \frac{(4U)^2}{2} + g\frac{h}{2}
\frac{U^2}{2} + gh = 8U^2 + \frac{gh}{2}
\frac{gh}{2} = \frac{15U^2}{2}
$$

**Result:**
$$
U = \sqrt{\frac{gh}{15}}
$$

### Exercise 3: Building Pressure

There is a **stagnation point** on the upstream side of the building where the wind velocity goes to zero. From Bernoulli's equation:
$$
\frac{1}{2}\rho U_0^2 + p_0 = 0 + p_{\text{stag}}
$$

**Pressure increase:**
$$
\Delta p = p_{\text{stag}} - p_0 = \frac{1}{2}\rho U_0^2
$$

For wind at 100 km/hr = 27.8 m/s and air density $\rho = 1.2$ kg/m³:
$$
\Delta p = \frac{1}{2} \times 1.2 \times (27.8)^2 \approx 464 \text{ Pa}
$$

This is about 0.5% of atmospheric pressure (~ 100 kPa), but represents a significant force on large building faces. For a 10 m × 10 m wall:
$$
F = \Delta p \times A = 464 \times 100 = 46.4 \text{ kN}
$$

### Exercise 5: Bernoulli Paradox

When you blow air between the two sheets, the velocity of air increases in the gap (channeling effect).

According to Bernoulli's equation along a streamline:
$$
\frac{1}{2}\rho v^2 + p = \text{constant}
$$

**Outside the sheets**: $v \approx 0$ (still air), pressure = $p_0$ (atmospheric)

**Between the sheets**: $v > 0$ (moving air), pressure = $p_{\text{gap}}$

Therefore:
$$
\frac{1}{2}\rho v^2 + p_{\text{gap}} \approx p_0
p_{\text{gap}} < p_0
$$

The pressure **between** the sheets is **lower** than atmospheric pressure outside. This pressure difference pushes the sheets **together**.

This is the same principle behind:
- Airplane wings generating lift
- Shower curtains billowing inward
- Spinning balls curving (Magnus effect)

### Exercise 6: Balloon and Tank

**(a) Balloon deflation:**

Inside balloon: $p = p_0 + \Delta p$, $u \approx 0$ (large volume, slow movement)

Outside (at exit): $p = p_0$, $u = U$ (exit velocity)

Bernoulli's equation (ignoring gravity for a small balloon):
$$
\frac{0^2}{2} + \frac{p_0 + \Delta p}{\rho} = \frac{U^2}{2} + \frac{p_0}{\rho}
U = \sqrt{\frac{2\Delta p}{\rho}}
$$

**(b) Tank with waste pipe:**

At top surface: $u \approx 0$, $p = p_0$, elevation = $H$ (unknown)

At waste pipe exit: $u = U$, $p = p_0$, elevation = $-L = -0.01$ m

Bernoulli's equation:
$$
0 + \frac{p_0}{\rho} + gH = \frac{U^2}{2} + \frac{p_0}{\rho} + g(-L)
H = \frac{U^2}{2g} - L
$$

Volume conservation (steady state):
$$
U \cdot A_{\text{pipe}} = Q_{\text{in}}
U = \frac{3 \times 10^{-5}}{2 \times 10^{-5}} = 1.5 \text{ m/s}
$$

Therefore:
$$
H = \frac{(1.5)^2}{2 \times 10} - 0.01 = 0.1125 - 0.01 = 0.1025 \text{ m} \approx 10.3 \text{ cm}
$$

### Exercise 7: Post in River

**(a) Explanation:**

At the upstream face of the post, there is a **stagnation point** where the water velocity becomes zero as it diverts around the post. According to Bernoulli's equation, where velocity decreases, pressure (and hence water level) must increase.

**(b) Height increase:**

Far from post: velocity = $U$, pressure at surface = $p_0$, height = $h_0$

At stagnation point: velocity = 0, pressure at surface = $p_{\text{stag}}$, height = $h_0 + \Delta h$

Bernoulli's equation along surface:
$$
\frac{U^2}{2} + p_0 + \rho g h_0 = 0 + p_{\text{stag}} + \rho g(h_0 + \Delta h)
$$

Since pressure varies hydrostatically near the surface: $p_{\text{stag}} = p_0 + \rho g \Delta h$

Substituting:
$$
\frac{U^2}{2} + p_0 + \rho g h_0 = p_0 + \rho g \Delta h + \rho g h_0 + \rho g \Delta h
\frac{U^2}{2} = 2\rho g \Delta h
$$

Wait, let me reconsider. Actually, at the free surface, $p = p_0$ everywhere. The height change creates the pressure difference:

$$
\frac{U^2}{2} + gh_0 = 0 + g(h_0 + \Delta h)
$$

**Height increase:**
$$
\Delta h = \frac{U^2}{2g}
$$

**(c) Numerical estimate:**

For $U = 1$ m/s:
$$
\Delta h = \frac{1^2}{2 \times 10} = 0.05 \text{ m} = 5 \text{ cm}
$$

This is easily observable!

### Exercise 11: Circulation in a Shear Flow

An element starting at $(x_0, z_0)$ moves to $x = x_0 + \Lambda z_0 t$, $z = z_0$. Take the circle
$x_0 = R \cos\theta$, $z_0 = -R \sin\theta$, which is traversed clockwise in the $x$-$z$ plane drawn with $x$ to the right
and $z$ up; this is the positive sense about the $y$ axis. At time $t$ it is

$$
\mathbf{x}(\theta, t) = R \left( \cos\theta - \Lambda t \sin\theta, \; -\sin\theta \right)
$$

which is an ellipse, sheared more as time goes on. The circulation is

$$
\Gamma = \int_0^{2\pi} \uv \cdot \frac{\partial \mathbf{x}}{\partial \theta} \, d\theta
       = \int_0^{2\pi} \Lambda (-R \sin\theta) \, R \left( -\sin\theta - \Lambda t \cos\theta \right) d\theta
       = \Lambda R^2 \int_0^{2\pi} \left( \sin^2\theta + \Lambda t \sin\theta \cos\theta \right) d\theta
       = \pi \Lambda R^2
$$

since the integral of $\sin\theta\cos\theta$ over a period is zero. The circulation does not change. The flow is
two-dimensional and incompressible, so the area enclosed by the circuit stays $\pi R^2$, and the circulation per unit
area is $\Lambda$ at all times, which is the $y$ component of $\CURL \uv = (0, \Lambda, 0)$.

For the unit square $0 \le x_0, z_0 \le 1$, only the top edge (at $z = 1$, where the speed is $\Lambda$) contributes
at $t = 0$, giving $\Gamma = \Lambda$. Later the square becomes a parallelogram of the same area; the slanting sides
make equal and opposite contributions, and $\Gamma$ stays equal to $\Lambda$.

### Exercise 12: A Tornado

For a line vortex $v_\theta = \kappa / 2 \pi r$, so the circulation is

$$
\kappa = 2 \pi r v_\theta = 2 \pi \times 2000 \times 20 \approx 2.5 \times 10^5 \text{ m}^2 \text{ s}^{-1}
$$

At $r = 500$ m, one quarter of the radius, the speed is four times larger: 80 m s$^{-1}$.

### Exercise 14: An Advected Circuit

The flow is steady and horizontal, and each element keeps its value of $y$, so the element with label $s$ is at

$$
\mathbf{x}(s, t) = \left( a \cos s + \alpha t \, a \sin s, \; a \sin s, \; 0 \right)
$$

Then $\partial \mathbf{x} / \partial s = (-a \sin s + \alpha t a \cos s, \; a \cos s, \; 0)$, and with
$\uv = (\alpha a \sin s, 0, 0)$ on the circuit,

$$
\Gamma = \int_0^{2\pi} \alpha a^2 \left( -\sin^2 s + \alpha t \sin s \cos s \right) ds = -\pi \alpha a^2
$$

independent of $t$. This is the vorticity, $\partial v / \partial x - \partial u / \partial y = -\alpha$, times the
area of the circle, which the flow preserves.

### Exercise 15: Vorticity in Cylindrical Polar Coordinates

With $x = r \cos\theta$, $y = r \sin\theta$, the chain rule gives

$$
\frac{\partial}{\partial x} = \cos\theta \frac{\partial}{\partial r} - \frac{\sin\theta}{r} \frac{\partial}{\partial \theta},
\qquad
\frac{\partial}{\partial y} = \sin\theta \frac{\partial}{\partial r} + \frac{\cos\theta}{r} \frac{\partial}{\partial \theta}
$$

and the Cartesian components of velocity are $u = v_r \cos\theta - v_\theta \sin\theta$,
$v = v_r \sin\theta + v_\theta \cos\theta$. Substituting into $\omega_z = \partial v / \partial x - \partial u / \partial y$
and collecting terms (the derivatives of $\cos\theta$ and $\sin\theta$ supply the extra $v_\theta / r$),

$$
\omega_z = \frac{\partial v_\theta}{\partial r} + \frac{v_\theta}{r} - \frac{1}{r} \frac{\partial v_r}{\partial \theta}
         = \frac{1}{r} \frac{\partial (r v_\theta)}{\partial r} - \frac{1}{r} \frac{\partial v_r}{\partial \theta}
$$

For the line vortex, $v_r = 0$ and $r v_\theta = \kappa / 2\pi$ is constant, so $\omega_z = 0$ wherever $r \neq 0$.

### Exercise 17: Reynolds Number of a Ball

Taking the radius as the length scale, $Re = U L / \nu = 15 \times 0.1 / 1.5 \times 10^{-5} = 10^5$: inertia dominates,
and viscosity matters only in the boundary layer. Water has a kinematic viscosity 15 times smaller, so the same
Reynolds number is reached at $15 / 15 = 1$ m s$^{-1}$. A model tested in water at low speed behaves like the full-size
object in air at high speed; this is the basis of testing models in water tanks.

### Exercise 18: Properties of the Stream Function

a) $(\uv \cdot \GRAD) \psi = u \, \partial_x \psi + v \, \partial_y \psi = \partial_y \psi \, \partial_x \psi - \partial_x \psi \, \partial_y \psi = 0$.
The rate of change of $\psi$ along the velocity is zero, so $\psi$ is constant along a streamline.

b) $\CURL (\psi \hat{\mathbf{k}}) = (\partial_y \psi, \; -\partial_x \psi, \; 0) = (u, v, 0)$.

c) The chain rule gives

$$
\frac{\partial \psi}{\partial x} = \cos\theta \frac{\partial \psi}{\partial r} - \frac{\sin\theta}{r} \frac{\partial \psi}{\partial \theta},
\qquad
\frac{\partial \psi}{\partial y} = \sin\theta \frac{\partial \psi}{\partial r} + \frac{\cos\theta}{r} \frac{\partial \psi}{\partial \theta}
$$

and the polar components of velocity are $v_r = u \cos\theta + v \sin\theta$ and $v_\theta = -u \sin\theta + v \cos\theta$.
Substituting $u = \partial_y \psi$, $v = -\partial_x \psi$, the terms in $\partial_r \psi$ cancel in $v_r$ and those in
$\partial_\theta \psi$ cancel in $v_\theta$, leaving

$$
v_r = \frac{1}{r} \frac{\partial \psi}{\partial \theta}, \qquad v_\theta = -\frac{\partial \psi}{\partial r}
$$

### Exercise 20: Drag and Lift on a Cylinder

On $r = a$, $v_r = 0$ and $v_\theta = -2U \sin\theta - \kappa / 2\pi a$. The flow is irrotational, so
$p + \frac{1}{2} \rho |\uv|^2$ is the same everywhere, and on the surface

$$
p = C - \frac{1}{2} \rho v_\theta^2 = C' - \rho \left( 2 U^2 \sin^2\theta + \frac{U \kappa}{\pi a} \sin\theta \right)
$$

where $C$ and $C'$ are constants. The pressure acts along the inward normal, so the force per unit length is
$\mathbf{F} = -\int_0^{2\pi} p \, (\cos\theta, \sin\theta) \, a \, d\theta$. The constant contributes nothing, since
$\cos\theta$ and $\sin\theta$ integrate to zero over a period. The drag is

$$
F_x = \rho a \int_0^{2\pi} \left( 2 U^2 \sin^2\theta \cos\theta + \frac{U \kappa}{\pi a} \sin\theta \cos\theta \right) d\theta = 0
$$

because both integrands change sign between $\theta$ and $\pi - \theta$: the pressure on the front of the cylinder
balances the pressure on the back. The lift is

$$
F_y = \rho a \int_0^{2\pi} \left( 2 U^2 \sin^3\theta + \frac{U \kappa}{\pi a} \sin^2\theta \right) d\theta
    = \rho a \, \frac{U \kappa}{\pi a} \, \pi = \rho U \kappa
$$

since $\sin^3\theta$ integrates to zero and $\sin^2\theta$ to $\pi$. With the stream from left to right and the
circulation clockwise, the lift is upward, toward the side where the fluid moves faster.

### Exercise 21: The Blasius Similarity Solution

With $\partial \chi / \partial x = -\chi / 2x$ and $\partial \chi / \partial y = (U / 2 \nu x)^{1/2}$,

$$
u = \frac{\partial \psi}{\partial y} = U f', \qquad
v = -\frac{\partial \psi}{\partial x} = \left( \frac{\nu U}{2 x} \right)^{1/2} \left( \chi f' - f \right)
$$

and

$$
\frac{\partial u}{\partial x} = -\frac{U \chi}{2 x} f'', \qquad
\frac{\partial u}{\partial y} = U \left( \frac{U}{2 \nu x} \right)^{1/2} f'', \qquad
\frac{\partial^2 u}{\partial y^2} = \frac{U^2}{2 \nu x} f'''
$$

Then

$$
u \frac{\partial u}{\partial x} + v \frac{\partial u}{\partial y}
= -\frac{U^2}{2x} \chi f' f'' + \frac{U^2}{2x} (\chi f' - f) f''
= -\frac{U^2}{2x} f f''
$$

and $\nu \, \partial^2 u / \partial y^2 = (U^2 / 2x) f'''$, so the momentum equation becomes $f''' + f f'' = 0$.
Continuity is satisfied by the stream function. On the wall, $u = 0$ requires $f'(0) = 0$, and then $v = 0$ requires
$f(0) = 0$. Far from the wall, $u \to U$ requires $f'(\infty) = 1$.

At the leading edge, $x \to 0$ with $y > 0$ fixed, $\chi \to \infty$ and $u \to U$: the condition at $x = 0$ is the same
as the condition far from the wall. This is why a similarity solution exists. Three conditions on $u(x, y)$ reduce to
the three conditions on $f$, and the solution at one distance from the leading edge is the solution at any other,
stretched across the layer by $x^{1/2}$.

(sol-nondimensional-equations)=
## Non-dimensional equations & dimensionless numbers

Exercises: [](#sec-nondimensional-equations-exercises).

### Exercise 4: Stream Function Properties

**(a) Incompressibility:**

The divergence of the velocity field is:
$$
\DIV \uv = \frac{\partial u}{\partial x} + \frac{\partial v}{\partial y} = \frac{\partial^2 \psi}{\partial x \partial y} - \frac{\partial^2 \psi}{\partial y \partial x} = 0
$$

The mixed partial derivatives are equal (Schwarz's theorem), so incompressibility is automatically satisfied.

**(b) Streamlines:**

A streamline is tangent to the velocity vector at every point:
$$
\frac{dy}{dx} = \frac{v}{u}
$$

Along a curve of constant $\psi$:
$$
d\psi = \frac{\partial \psi}{\partial x}dx + \frac{\partial \psi}{\partial y}dy = -v\,dx + u\,dy = 0
$$

Therefore: $\frac{dy}{dx} = \frac{v}{u}$, confirming that lines of constant $\psi$ are streamlines.

**(c) Volume flux:**

The volume flux through a curve from point A to point B is:
$$
Q = \int_A^B \uv \cdot \hat{\mathbf{n}} \, ds
$$

where $\hat{\mathbf{n}}$ is the normal to the curve. Using the stream function definition and Stokes' theorem, this equals:
$$
Q = \psi_B - \psi_A
$$

The volume flux between streamlines is simply the difference in their $\psi$ values.

(sol-porous-flow)=
## Flow in Porous Media

### Exercise 1: From Permeability to Flux

$$
K = \frac{k \rho_f g}{\eta_f} = \frac{10^{-12} \times 1000 \times 9.81}{10^{-3}} \approx 10^{-5} \text{ m s}^{-1}
$$

With a head gradient of $10^{-2}$, the Darcy flux is $q = K \times 10^{-2} = 10^{-7}$ m s$^{-1}$, about 3 m per year.
The water moves through the pores faster, at $q / \phi = 5 \times 10^{-7}$ m s$^{-1}$, about 15 m per year, and takes
about 650 years to travel 10 km.

### Exercise 2: A Bundle of Tubes

In a pipe of radius $a$, the Poiseuille solution gives a mean velocity $a^2 (-dp/dx) / 8\eta_f$, so each tube carries a
volume flux $\pi a^4 (-dp/dx) / 8 \eta_f$. With $N$ tubes per unit area, the porosity is $\phi = N \pi a^2$ and the Darcy
flux is

$$
q = N \frac{\pi a^4}{8 \eta_f} \left( -\frac{dp}{dx} \right) = \frac{\phi a^2}{8 \eta_f} \left( -\frac{dp}{dx} \right)
$$

Comparing with Darcy's law, $q = (k / \eta_f)(-dp/dx)$, gives $k = \phi a^2 / 8$. A real rock of the same porosity is
less permeable: its pore channels are not aligned with the gradient (in an isotropic medium only about a third of them
would be), they wind through the rock so that the path is longer than the sample, they narrow at the throats between
pores, and some pores are dead ends that hold fluid without passing it on.

### Exercise 3: Layered Aquifers

For flow across layers of equal thickness, the resistances add,

$$
K_\perp = \frac{2}{1/K_1 + 1/K_2} \approx 2 K_2 = 2 \times 10^{-8} \text{ m s}^{-1}
$$

and for flow along them the layers carry flux side by side,

$$
K_\parallel = \frac{K_1 + K_2}{2} \approx \frac{K_1}{2} = 5 \times 10^{-5} \text{ m s}^{-1}
$$

The ratio is about 2500. Flow across the sequence is controlled by the clay and flow along it by the sand.

### Exercise 4: Pore-Pressure Diffusion

The hydraulic diffusivity is $D_h = K / S_s = 10^{-7} / 10^{-6} = 0.1$ m$^2$ s$^{-1}$. A pressure change spreads over a
distance $\ell$ in a time of order $\ell^2 / D_h$: $10^7$ s, about four months, for 1 km, and $2.5 \times 10^8$ s, about
eight years, for 5 km. The time grows as the square of the distance, so earthquakes triggered by the injection should
migrate away from the well along a front that slows down with time.

### Exercise 6: The Steady Gardner Column

With $K = K_s u$ and $d\psi/dy = u' / \alpha u$, the upward flux is

$$
q = -K \left( \frac{d\psi}{dy} + 1 \right) = -\frac{K_s}{\alpha} \frac{du}{dy} - K_s u
$$

In steady flow $q$ is constant, so with $q^* = -q / K_s$, $u' + \alpha u = \alpha q^*$. The general solution is
$u = A e^{-\alpha y} + q^*$; $u(0) = u_0$ gives $A = u_0 - q^*$, and $u(L) = u_L$ gives

$$
q^* = \frac{u_L - u_0 e^{-\alpha L}}{1 - e^{-\alpha L}}
$$

Then $\psi = \ln u / \alpha$ is [](#eq-gardner-steady). If $u_0 = u_L$, then $q^* = u_0$ and $u$ is uniform: the pressure
head is the same at every height, there is no suction gradient, and water drains downwards under gravity alone with
flux $K$, a unit hydraulic gradient.

### Exercise 7: The Wetting Front

With $\theta = \theta_r + (\theta_s - \theta_r) u$, the storage term is $(\theta_s - \theta_r) \, \partial u / \partial t$.
The flux term is $\partial_y [ (K_s / \alpha) \partial_y u + K_s u ]$, and with $z = L - y$, $\partial_y = -\partial_z$,
it becomes $(K_s / \alpha) \, \partial_z^2 u - K_s \, \partial_z u$. Dividing by $\theta_s - \theta_r$ gives
[](#eq-gardner-transient).

The speed $V = K_s / (\theta_s - \theta_r)$ is a mass balance: behind the front the soil is saturated and gravity drives
a flux $K_s$ through it, which must fill the pore space $\theta_s - \theta_r$ of each new layer the front reaches. Nothing
in this depends on how the conductivity falls off with suction. The width of the front, of order $(Dt)^{1/2}$ with
$D \propto 1/\alpha$, depends on the capillary length $1/\alpha$: a soil that dries gradually ($\alpha$ small) draws water
ahead of the front over a greater distance than one that drains abruptly.

### Exercise 8: Hydrothermal Convection

$$
Ra_D = \frac{1000 \times 10^{-3} \times 100 \times 9.81 \times 10^{-14} \times 1000}{10^{-4} \times 10^{-6}} \approx 98
$$

This exceeds the critical value $4\pi^2 \approx 39.5$, so the layer convects. $Ra_D$ is proportional to $k$, so the
threshold is reached at $k \approx 10^{-14} \times 39.5 / 98 \approx 4 \times 10^{-15}$ m$^2$.

(sol-stress-and-faulting)=
## Stress, Faults and the Mohr Circle

Exercises: [](#sec-stress-and-faulting-exercises).

### Exercise 1: Stress on a fault

Slip requires $\tau \geq C + \mu\sigma_n = C + 0.6 \times 300 = 180 + C$ MPa. The cohesion is never negative, so the shear stress needed for slip is at least $180$ MPa. The fault carries $120$ MPa and should not slip.

### Exercise 3: Anderson's angles

$\phi = \arctan\mu$: $21.8°$ for $\mu = 0.4$ and $40.4°$ for $\mu = 0.85$. Faults form at $45° - \phi/2$ to $\sigma_1$, that is at $34.1°$ and $24.8°$. A normal fault ($\sigma_1$ vertical) therefore dips $90°$ minus these, $55.9°$ and $65.2°$; a thrust ($\sigma_1$ horizontal) dips $34.1°$ and $24.8°$.

(sol-rayleigh-benard-convection)=
## Rayleigh–Bénard Convection

Exercises: [](#sec-rayleigh-benard-convection-exercises).

### Exercise 1: Critical Rayleigh Number

**(a) Physical explanation:**

Convection requires that buoyancy forces overcome viscous resistance. At low Rayleigh numbers, viscous forces are too strong and any perturbation is damped. The critical $Ra_c$ represents the threshold where buoyancy and viscous forces balance.

Below $Ra_c$: Conduction is stable (viscous damping dominates)
Above $Ra_c$: Convection occurs (buoyancy dominates)

**(b) Boundary condition dependence:**

- **Free-slip boundaries**: $Ra_c \approx 657$ (easier to convect)
- **No-slip boundaries**: $Ra_c \approx 1708$ (harder to convect)
- **One free, one no-slip**: $Ra_c \approx 1101$ (intermediate)

No-slip boundaries require higher $Ra$ because they impose additional constraints on the flow, increasing viscous dissipation.

**(c) Wavelength dependence:**

The Rayleigh number in linear stability analysis is wavelength-dependent:
$$
Ra(\lambda) = \frac{g\alpha \Delta T h^3}{\kappa \nu} \cdot f(\lambda/h)
$$

Each wavelength has its own critical value. The global $Ra_c$ is the minimum over all wavelengths. Typically, the most unstable mode has wavelength $\lambda \sim 2h$ (aspect ratio ~ 1), which physical intuition: cells that are too wide or too narrow are less efficient at heat transport.

### Exercise 3: Thermal Boundary Layer

**(a) Boundary layer scaling:**

From boundary layer theory, heat balance gives:
$$
\delta \sim h \cdot Ra^{-1/3}
$$

This comes from balancing vertical advection with vertical diffusion in the thermal boundary layer.

**(b) Mantle calculation:**

With $Ra = 10^7$ and $h = 2900$ km:
$$
\delta \sim 2900 \text{ km} \times (10^7)^{-1/3} \sim 2900/215 \sim 13.5 \text{ km}
$$

**(c) Comparison with D" layer:**

Seismic observations suggest the D" layer (thermal boundary layer at CMB) is $\sim$100-300 km thick. Our estimate is much thinner, suggesting:

1. The D" layer may not be purely thermal (could include chemical layering)
2. Local Rayleigh number near CMB might be lower than whole-mantle value
3. Time-dependent effects and plumes complicate the simple boundary layer picture
4. The scaling assumes steady state, but Earth's convection is time-dependent

This discrepancy is an active research topic!

(sol-analytical-solutions)=
## Benchmark Problems: Analytical Solutions for Viscous Flows

Exercises: [](#sec-analytical-solutions-exercises).

### Exercise 1: Mixed Couette-Poiseuille Flow

**(a) Velocity profile:**

The governing equation is:
$$
\frac{d^2 u}{dz^2} = -\frac{\gamma}{\mu}
$$

Integrating twice:
$$
u = -\frac{\gamma}{2\mu}z^2 + Az + B
$$

Boundary conditions:
- At $z = 0$: $u = 0 \Rightarrow B = 0$
- At $z = h$: $u = U \Rightarrow A = U/h + \gamma h/(2\mu)$

Therefore:
$$
u(z) = \frac{z}{h}\left(U + \frac{\gamma h^2}{2\mu}\right) - \frac{\gamma z^2}{2\mu}
$$

Since the pressure gradient **opposes** the plate motion ($\gamma > 0$), the term $-\gamma z^2/(2\mu)$ reduces the velocity.

**(b) Volume flux:**

$$
Q = \int_0^h u \, dz = \frac{Uh}{2} + \frac{\gamma h^3}{12\mu} - \frac{\gamma h^3}{6\mu} = \frac{Uh}{2} - \frac{\gamma h^3}{12\mu}
$$

**(c) Zero flux condition:**

Setting $Q = 0$:
$$
\frac{Uh}{2} = \frac{\gamma h^3}{12\mu}
\gamma = \frac{6\mu U}{h^2}
$$

This is the pressure gradient magnitude required to exactly oppose the plate-driven flow.

### Exercise 3: Cylindrical Pipe Flow

**(a) Continuity:**

In cylindrical coordinates:
$$
\frac{1}{r}\frac{\partial}{\partial r}(ru_r) + \frac{\partial u_z}{\partial z} = 0
$$

Since we assume $u_z = u_z(r)$ only (axisymmetric, fully-developed flow), $\partial u_z/\partial z = 0$, which gives:
$$
\frac{1}{r}\frac{d}{dr}(ru_r) = 0
$$

Integrating: $ru_r = \text{constant}$. Since $u_r$ must be finite at $r = 0$, the constant must be zero, so $u_r = 0$.

**(b) Governing equation:**

The $z$-component of the Navier-Stokes equation (steady, axisymmetric) is:
$$
-\frac{1}{\rho}\frac{\partial p}{\partial z} + \frac{\nu}{r}\frac{d}{dr}\left(r\frac{du_z}{dr}\right) = 0
$$

Since $p = p(z)$ and $u_z = u_z(r)$:
$$
\frac{dp}{dz} = -\gamma \quad \text{(constant)}
\frac{1}{r}\frac{d}{dr}\left(r\frac{du_z}{dr}\right) = -\frac{\gamma}{\mu}
$$

**(c) Solution:**

Integrating once:
$$
r\frac{du_z}{dr} = -\frac{\gamma r^2}{2\mu} + C_1
$$

For finite velocity at $r = 0$: $C_1 = 0$. Integrating again:
$$
u_z = -\frac{\gamma r^2}{4\mu} + C_2
$$

Boundary condition $u_z(a) = 0$ gives $C_2 = \gamma a^2/(4\mu)$:
$$
u_z(r) = \frac{\gamma a^2}{4\mu}\left(1 - \frac{r^2}{a^2}\right)
$$

**(d) Volume flux:**

$$
Q = \int_0^a u_z \cdot 2\pi r \, dr = 2\pi\frac{\gamma a^2}{4\mu}\int_0^a \left(1 - \frac{r^2}{a^2}\right)r \, dr
Q = \frac{\pi\gamma a^2}{2\mu}\left[\frac{r^2}{2} - \frac{r^4}{4a^2}\right]_0^a = \frac{\pi\gamma a^4}{8\mu}
$$

**(e) Velocity comparison:**

- Maximum velocity: $u_{max} = \gamma a^2/(4\mu)$ at $r = 0$
- Average velocity: $\bar{u} = Q/(\pi a^2) = \gamma a^2/(8\mu)$
- Ratio: $\bar{u}/u_{max} = 1/2$

The average velocity is exactly half the maximum velocity for parabolic pipe flow.

### Exercise 4: Vorticity in Poiseuille Flow

**(a) Vorticity distribution:**

For plane Poiseuille flow [](#eq-poiseuille-solution):
$$
u = \frac{\gamma z}{2\mu}(h - z)
$$

The vorticity (for 2D flow in the $x$-$z$ plane) is:
$$
\omega = \frac{du}{dz} = \frac{\gamma}{2\mu}(h - 2z)
$$

At the boundaries:
- At $z = 0$: $\omega = \gamma h/(2\mu) > 0$ (positive vorticity)
- At $z = h$: $\omega = -\gamma h/(2\mu) < 0$ (negative vorticity)
- At $z = h/2$: $\omega = 0$ (vorticity cancels)

**(b) Mechanism:**

Vorticity is generated at solid boundaries through the no-slip condition. The boundary continuously generates vorticity that diffuses into the interior. The rate of vorticity generation is proportional to the velocity gradient at the wall.

**(c-d) Time-dependent problem:**

For the impulsive start problem, let $\uv = (u(z,t), 0, 0)$. From continuity: $w = 0$.

The $x$-momentum equation is:
$$
\frac{\partial u}{\partial t} = -\frac{1}{\rho}\frac{dp_0}{dx} + \nu\frac{\partial^2 u}{\partial z^2}
$$

Since $dp_0/dx = -\gamma$ (constant), this is:
$$
\frac{\partial u}{\partial t} = \frac{\gamma}{\rho} + \nu\frac{\partial^2 u}{\partial z^2}
$$

**(e) Initial condition:**

At $t = 0$, the fluid is at rest: $u(z, 0) = 0$. The boundary conditions are $u(0,t) = u(h,t) = 0$ for all $t > 0$.

The steady-state solution is the Poiseuille profile. The unsteady solution approaches this as $t \to \infty$.
