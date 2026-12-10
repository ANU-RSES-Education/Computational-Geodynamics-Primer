---
authors: [lm, cc]
numbering: {enumerator: "10.%s", title: {enabled: true, enumerator: "10"}}
---

(sec-rayleigh-benard)=
# Rayleigh–Bénard Convection

Thermal convection describes the a process in which a fluid organizes
itself into a structured flow pattern on a macroscopic scale to
transport energy. Convection may be mechanically driven by stirring, but
more commonly we refer to *natural convection* in which buoyancy due to
a source of heat (and/or compositional variation) induces flow which
transports and dissipates this anomalous buoyancy.

The Earth's interior, on a geological timescale, is a highly viscous
fluid which is heated from below by heat escaping from the core, and
internally by the decay of radioactive elements. The simplest model that
captures this is **Rayleigh–Bénard convection**: a layer of fluid between
two horizontal boundaries, heated from below and cooled from above. It
asks two questions that carry over directly to the mantle. When does the
layer start to convect, and once it does, how much heat does it carry?
The first is answered by the critical Rayleigh number, the second by
boundary-layer theory, which predicts that the heat flow rises as the
cube root of the Rayleigh number. We test that prediction with a
numerical model in [](#sec-rb-numerical).

## Critical Rayleigh Number for a layer

Does convection always occur in a layer heated from below ? In principle
this would always provide a way to transport additional heat, but how
much work would convection have to do in order to transport this extra
heat ? One way to determine the answer is to consider small disturbances
to a layer with otherwise uniform temperature and see under what
conditions the perturbations grow (presumably into fully developed
convection). This approach allows us to make *linear* approximations to
the otherwise non-linear equations by dropping the small, high order
non-linear terms.

We solve the incompressible flow equations (stream function form,
[](#eq-biharm))
and energy conservation equation in stream function form:

$$
\frac{\partial T}{\partial t} +
                 \left[     -\frac{\partial \psi}{\partial x_2}\frac{\partial T}{\partial x_1}
                            +\frac  {\partial \psi}{\partial x_1}\frac{\partial T}{\partial x_2} \right]
                        = \nabla^2 T
$$ 
                        
By substituting throughout for a
temperature which is a conductive profile with a small amplitude
disturbance, $\theta \ll 1$ 

$$
T = 1- x_2 + \theta
$$ 

Remember that the
equations are non-dimensional so that the layer depth is one, and the
temperature drop is one.

The advection term

$$
-\frac{\partial \psi}{\partial x_2}\frac{\partial T}{\partial x_1}
                            +\frac  {\partial \psi}{\partial x_1}\frac{\partial T}{\partial x_2} \rightarrow
                    -\frac{\partial \psi}{\partial x_2}\frac{\partial \theta}{\partial x_1} -\frac{\partial \psi}{\partial x_1}
                    +\frac  {\partial \theta}{\partial x_2}\frac{\partial \psi}{\partial x_1}
$$

is dominated by the $\partial \psi / \partial x_1$ since all others are
the product of small terms. (Since we also know that $\psi \sim \theta$
from equation ([](#eq-biharm))). Therefore the energy conservation equation
becomes

$$
\frac{\partial \theta}{\partial t} - \frac{\partial \psi}{\partial x_1} = \nabla^2 \theta
$$

which is linear.

Boundary conditions for this problem are zero normal velocity on
$x_2 = 0,1$ which implies $\psi=0$ at these boundaries. The form of the
perturbation is such that $\theta =0$ on $x_2 = 0,1$, and we allow free
slip along these boundaries such that

$$
\sigma_{12} = \frac{\partial v_1}{\partial x_2} + \frac{\partial v_2}{\partial x_1} =0
$$

when $x_2 = 0,1$ which implies $\nabla^2 \psi =0$ there.

Now introduce small harmonic perturbations to the driving terms and
assuming a similar (i.e. harmonic) response in the flow. This takes the
form 

$$
\begin{split}
                    \theta &= \Theta(x_2) \exp(\sigma t) \sin kx_1 \\
                    \psi &= \Psi(x_2) \exp(\sigma t) \cos kx_1
                \end{split}
$$ 
                
So that we can now separate variables.
$\sigma$ is unknown, however, if $\sigma < 0$ then the perturbations
will decay, whereas if $\sigma > 0$ they will grow.

::::{figure}
:label: fig-critical-ra
```{image} ../Images/Diagrams/rb-growth-rate.svg
:alt: Growth rate sigma against wavenumber k for Rayleigh numbers 100, 300, 1000 and 1400, each an arch that rises from minus pi squared at small k, peaks near k = 2.2 and falls at large k. A highlighted curve for Ra c = 657.5 just touches sigma = 0 at k c = pi over root 2.
:class: dark:hidden
```
```{image} ../Images/Diagrams/rb-growth-rate-dark.svg
:alt: Growth rate sigma against wavenumber k for Rayleigh numbers 100, 300, 1000 and 1400, each an arch that rises from minus pi squared at small k, peaks near k = 2.2 and falls at large k. A highlighted curve for Ra c = 657.5 just touches sigma = 0 at k c = pi over root 2.
:class: hidden dark:block
```
Critical Rayleigh Number determination. A plot of growth rates for harmonic perturbations as a function of wavenumber for different ${\rm Ra}$. The critical value occurs when the maximum of the curve just touches the horizontal axis at zero. Curves are $\sigma = k^2\mathrm{Ra}/(\pi^2+k^2)^2 - (\pi^2+k^2)$ for free-slip boundaries; the highlighted curve, $\mathrm{Ra}_c = 27\pi^4/4$, touches zero at $k_c = \pi/\sqrt{2}$.
::::

Substituting for the perturbations into the biharmonic equation and the
linearized energy conservation equation gives

```{math}
:label: eq-psitheta1
\left(\frac{d^2}{d{x_2}^2} -k^2 \right)^2 \Psi = -{\rm Ra} k \Theta
```
                
and

$$
\sigma \Theta + k \Psi =    \left(\frac{d^2}{d{x_2}^2} -k^2 \right) \Theta
$$

Here we have shown and used the fact that

```{math}
:label: eq-psitheta2
\nabla^2 \equiv \left(\frac{\partial^2}{\partial {x_2}^2} -k^2 \right)
```
                
when a function is expanded in
the form $\phi(x,z) = \Phi(z).\sin kx$ -- more generally, this is the
fourier transform of the Laplacian operator.

Eliminating $\Psi$ between
([](#eq-psitheta1)) and
([](#eq-psitheta2)) gives

$$
\sigma \left(\frac{d^2}{d {x_2}^2 } - k^2 \right)^2 -{\rm Ra} k^2 \Theta = 
                \left(\frac{d^2}{d {x_2}^2} -k^2 \right)^3 \Theta
$$ 
                
This
has a solution 

$$
\Theta = \Theta_0 \sin \pi z
$$ 

which satisfies all the
stated boundary conditions and implies

$$
\sigma =  \frac{k^2 {\rm Ra}}{(\pi^2 + k^2)^2} -(\pi^2 + k^2)
$$ 

a real function of $k$ and $\rm Ra$.

For a given wavenumber, what is the lowest value of $\rm Ra$ for which
perturbations at that wavenumber will grow ?

$$
{\rm Ra_0} = \frac{(\pi^2 + k^2)^3}{k^2}
$$ 

The absolute minimum value of
${\rm Ra}$ which produces growing perturbations is found by
differentiating ${\rm Ra_0}$ with respect to $k$ and setting equal to
zero to find the extremum. 

$$
{\rm Ra_c} = \frac{27}{4} \pi^4 = 657.51
$$

for a wavenumber of 

$$
k = \frac{\pi}{2^{1/2}} = 2.22
$$

corresponding to
a wavelength of 2.828 times the depth of the layer.

Different boundary conditions produce different values of the critical
Rayleigh number. If no-slip conditions are used, for example, then the
$\Theta$ solution applied above does not satisfy the boundary
conditions. In general, the critical Rayleigh number lies between about
100 and 3000.

(sec-rb-boundary-layers)=
## Boundary layer theory, Boundary Rayleigh Number

Having determined the conditions under which convection will develop, we
next consider what can be calculated about fully developed convection --
i.e. when perturbations grow well beyond the linearization used to study
the onset of instability.

Let's consider fully developed convection with high Rayleigh number.
From observations of real fluids in laboratory situations, it is well
known how this looks. High Rayleigh number convection is dominated by
the advection of heat. Diffusion is too slow to carry heat far into the
fluid before the buoyancy anomaly becomes unstable. This leads to thin,
horizontal "boundary layers" where diffusive heat transfer into and out
of the fluid occurs. These are separated by approximately isothermal
regions in the fluid interior. The horizontal boundary layers are
connected by vertical boundary layers which take the form of sheets or
cylindrical plumes depending on a number of things including the
Rayleigh number. For the time being we consider only the sheet like
downwellings since that allows us to continue working in 2D.

::::{figure}
:label: fig-boundary-layer-theory-1
```{image} ../Images/Diagrams/rb-boundary-layers.svg
:alt: A square cell of depth d with an isothermal interior at Delta T over 2 rotating with vorticity omega i, surrounded by a band of thickness delta. Arrows in the band circulate clockwise: up the left side, right along the top at temperature 0, down the right side and left along the base at temperature Delta T.
:class: dark:hidden
```
```{image} ../Images/Diagrams/rb-boundary-layers-dark.svg
:alt: A square cell of depth d with an isothermal interior at Delta T over 2 rotating with vorticity omega i, surrounded by a band of thickness delta. Arrows in the band circulate clockwise: up the left side, right along the top at temperature 0, down the right side and left along the base at temperature Delta T.
:class: hidden dark:block
```
Boundary Layer Theory in its simplest form The interior is isothermal at $\Delta T/2$ and rotates with vorticity $\omega_i$; heat enters and leaves through boundary layers of thickness $\delta$ in which the fluid moves at speed $v$.
::::

Boundary layer analysis is a highly sophisticated field, and is used in
a broad range of situations where differences in scales between
different physical effects produce narrow accommodation zones where the
'weaker' term dominates (e.g viscosity in 'invicid' flow around an
obstacle).

Here we first make a wild stab at an approximate theory describing the
heat flow from a layer with a given Rayleigh number. The convective flow
is shown in Figure [1](#fig-boundary-layer-theory-1){reference-type="ref"
reference="fig:blt1"} together with our rough sketch of what actually
happens.

Assuming the simplified flow pattern of the sketch, steady state, and
replacing all derivatives by crude differences we obtain (using a
vorticity form) 

$$
\kappa \nabla^2 T = (\mathbf{v} \cdot \nabla) T
                    \mbox{\hspace{1cm}} \longrightarrow \mbox{\hspace{1cm}} 
                \frac{v \Delta T}{d} \sim \frac{\Delta T \kappa}{\delta^2}
$$
and

$$
\nabla^2 \omega = \frac{g \rho \alpha}{\eta} \frac{\partial T}{\partial x}
                    \mbox{\hspace{1cm}} \longrightarrow \mbox{\hspace{1cm}} 
                \frac{\omega}{\delta ^2}    \sim  \frac{g \rho \alpha \Delta T}{\eta \delta}
$$

where $\omega\sim v / d$ from the local rotation interpretation of
vorticity and the approximate rigid-body rotation of the core of the
convection cell, and $v/d \sim \kappa / \delta^2$.

This gives 

$$
\begin{aligned}
            \frac{\delta}{d} & \sim {\rm Ra}^{-1/3} \\
            v & \sim \frac{\kappa}{d} {\rm Ra}^{2/3} 
        \end{aligned}
$$

This theory balances diffusion of vorticity and temperature across and
out of the boundary layer with advection of each quantity along the
boundary layer to maintain a steady state.

The Nusselt number is the ratio of advected heat transport to that
purely conducted in the absence of fluid motion, or, using the above
approximations, 

$$
\begin{split}   
                {\rm Nu}    & \sim \frac{\rho C_p v \Delta T \delta}{(k \Delta T/d)d} \\
                                & \sim {\rm Ra}^{1/3}
            \end{split}
$$

This latter result being observed in experiments to be in reasonably
good agreement with observation.

If we define a boundary Rayleigh number

$$
{\rm Ra_b} = \frac{g \rho \alpha \Delta T \delta^3}{\kappa \eta}
$$

then the expression for $\delta$ gives 

$$
{\rm Ra_b} \sim 1
$$ 

so the
boundary layer does not become more or less stable with increasing
Rayleigh number (this is not universal -- for internal heating the
boundary layer becomes less stable at higher Rayleigh number).

::::{figure}
:label: fig-boundary-layer-theory-2
```{image} ../Images/Diagrams/rb-thickening-layer.svg
:alt: The top of a convection cell of width d. Fluid rises on the left, moves right along the cold top surface at speed v and sinks on the right. A shaded cold layer beneath the surface, bounded by four isotherms, thickens from zero at the left in proportion to the square root of x.
:class: dark:hidden
```
```{image} ../Images/Diagrams/rb-thickening-layer-dark.svg
:alt: The top of a convection cell of width d. Fluid rises on the left, moves right along the cold top surface at speed v and sinks on the right. A shaded cold layer beneath the surface, bounded by four isotherms, thickens from zero at the left in proportion to the square root of x.
:class: hidden dark:block
```
Boundary Layer Theory which accounts for the thickness variations along the boundary layer as it matures. Fluid leaves the upwelling at $\Delta T/2$ and cools from the surface as it travels; in a frame moving at $v$ the layer is a cooling half-space of age $x/v$, so its isotherms deepen as $\sqrt{x}$.
::::

Another wrinkle can be added to the boundary layer theory by trying to
account for the variation in the boundary layer thickness as it moves
along the horizontal boundary. This refinement in the theory can account
for the form of this thickness, the potential energy change in rising or
sinking plumes, and the aspect ratio of the convection (width to height
of convection roll) by maximizing Nusselt number as a function of aspect
ratio.

Consider the boundary layer to be very thin above the upwelling plume
(left side). As it moves to the right, it cools and the depth to any
particular isotherm increases (this is clearly seen in the simulation).
This can be treated exactly like a one dimensional problem if we work in
the Lagrangian frame of reference attached to the boundary layer. That
is, take the 1D half-space cooling model and replace the time with
$x_1/v$ (cf. the advection equation in which time and velocity / lengths
are mixed).

The standard solution is as follows. Assume a half-space at an intial
temperature everywhere of $T_0$ to which a boundary condition, $T=T_s$
is applied at $t=0,x_2=0$.

We solve for $T(x_2,t)$ by first making a substitution,

$$
\theta = \frac{T-T_0}{T_s-T_0}
$$ 

which is a dimensionless temperature,
into the standard diffusion equation to obtain

```{math}
:label: eq-difftheta
\frac{\partial \theta(x_2,t)}{\partial t} = \kappa \frac{\partial ^2 \theta(x_2,t)}{\partial {x_2}^2}
```

The boundary conditions on $\theta$ are simple: 

$$
\begin{aligned}
                & \theta(x_2,0) = 0 \\
                & \theta(0,t) = 1   \\
                & \theta(\infty,0) = 0      
            \end{aligned}
$$

::::{figure}
:label: fig-cooling-half-space
```{image} ../Images/Diagrams/half-space-cooling.svg
:alt: Temperature against depth for a half space cooled from its surface, at kappa t = 0.001, 0.01, 0.1 and 1. Each profile is zero at the surface and rises to one at depth; the cooled layer thickens with time.
:class: dark:hidden
```
```{image} ../Images/Diagrams/half-space-cooling-dark.svg
:alt: Temperature against depth for a half space cooled from its surface, at kappa t = 0.001, 0.01, 0.1 and 1. Each profile is zero at the surface and rises to one at depth; the cooled layer thickens with time.
:class: hidden dark:block
```
Cooling half-space calculation Profiles of $(T-T_s)/(T_0-T_s) = \mathrm{erf}\left(z/2\sqrt{\kappa t}\right)$ at four times; the depth of any isotherm grows as $\sqrt{\kappa t}$.
::::

In place of $t,x_2$, we use the similarity transformation,

$$
\eta = \frac{x_2}{2\sqrt{\kappa t}}
$$ 

which is found (more or less)
intuitively. Now we need to substitute 

$$
\begin{aligned}
            \frac{\partial \theta}{\partial t} & = -\frac{d \theta}{d\eta}(\eta/2t) \\
            \frac{\partial^2 \theta}{\partial {x_2}^2} & = \frac{1}{4\kappa t}\frac{d^2 \theta}{d \eta^2}
        \end{aligned}
$$ 
        
to transform
([](#eq-difftheta)) into

```{math}
:label: eq-diffode
-\eta \frac{d \theta}{d\eta} = \frac{1}{2} \frac{d^2 \theta}{d \eta^2}
```

Boundary conditions transform to give 

$$
\begin{aligned}
                & \theta(\eta=\infty) = 0   \\
                & \theta(\eta=0) = 1    
            \end{aligned}
$$

Write $\phi = d\theta / d\eta$ (for convenience only) to rewrite
([](#eq-diffode)) as 

$$
\begin{aligned}
                -\eta \phi &= \frac{1}{2} \frac{d \phi}{d \eta}     \\
            & \text{or} \\
                -\eta d\eta &= \frac{1}{2} \frac{d\phi}{\phi}   
            \end{aligned}
$$

This is a standard integral with solution 

$$
\begin{aligned}
                & -\eta^2 = \log_e \phi -\log_e c_1 \\
            & \text{such that} \\
                & \phi = c_1 \exp(-\eta^2) = \frac{d\theta}{d\eta}
            \end{aligned}
$$

This latter form is then integrated to give the solution:

$$
\theta = c_1 \int_0^\eta    \exp(-{\eta'}^2) d\eta' +1
$$ 

Boundary
conditions give

$$
\theta = 1- \frac{2}{\sqrt{\pi}} \int_0^\eta\exp(-{\eta'}^2) d\eta'
$$

Which is the definition of the complementary error function
($\mbox{\rm erfc}(\eta)$).

Undoing the remaining substitutions gives

$$
\frac{T-T_0}{T_s-T_0}   = \mbox{\rm erfc}\left(   \frac{x_2}{2\sqrt{\kappa t}} \right)
$$

In our original context of the cooling boundary layer, then, the
$T_    s$ is the surface temperature, $T_0$ is the interior temperature
of the convection cell ($\Delta T /2$) and $t \leftarrow x_1/v$. The
thickness of the boundary layer is found by assuming it is defined by a
characteristic isotherm (doesn't much matter which). The progression of
this isotherm is

 $$
\delta \propto \sqrt{\kappa t}
$$
 
  or, in the Eulerian
frame 

$$
\delta \propto \sqrt{\kappa x_1 / v}
$$

(sec-rb-numerical)=
## Testing the scaling with Underworld3

Boundary-layer theory made several crude approximations, so how well does
$\mathrm{Nu} \sim \mathrm{Ra}^{1/3}$ actually hold? We can find out by
solving the full equations numerically and measuring the heat flow.

The notebook below runs a square cell of fluid, heated from below and
cooled from above, with free-slip walls and constant viscosity, using
Underworld3. It is the steady convection benchmark of
@blankenbach1989, so its numbers can be checked against theirs. For each Rayleigh
number it steps the coupled Stokes and advection–diffusion equations
forward in time until the flow is steady, then measures the Nusselt number
(the mean heat flux through the top surface divided by the conductive heat
flux) and the root-mean-square velocity. Each run starts from the steady
state of the previous, lower Rayleigh number.

[![Launch the notebook on Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/underworldcode/uw3-binder-launcher/v3.2.0?urlpath=git-pull%3Frepo%3Dhttps%25253A%25252F%25252Fgithub.com%25252FANU-RSES-Education%25252FComputational-Geodynamics-Primer%26branch%3Dmain%26urlpath%3Dlab%25252Ftree%25252FComputational-Geodynamics-Primer%25252FWebBook%25252Fexamples%25252Frayleigh-benard%25252Frayleigh-benard-nusselt.ipynb)

The link opens the notebook in a browser with Underworld3 (release 3.2.0)
already installed; nothing needs to be installed locally. The first launch
can take a few minutes while Binder starts the container, and the notebook
itself takes about a quarter of an hour to run all three Rayleigh numbers.

With its default settings (mesh cells $1/16$ of the layer depth) the notebook
gives:

:::{table} Steady Rayleigh–Bénard convection in a unit cell: Nusselt number and root-mean-square velocity from the notebook, with the benchmark values of @blankenbach1989.
:label: tbl-rb-nusselt
| $\mathrm{Ra}$ | $\mathrm{Nu}$ (notebook) | $\mathrm{Nu}$ (benchmark) | $v_{\mathrm{rms}}$ (notebook) | $v_{\mathrm{rms}}$ (benchmark) |
|---|---|---|---|---|
| $10^4$ | 4.88 | 4.884 | 42.7 | 42.87 |
| $3 \times 10^4$ | 7.30 | | 89.1 | |
| $10^5$ | 11.46 | 10.534 | 194.1 | 193.21 |
:::

At $\mathrm{Ra} = 10^4$ the notebook agrees with the benchmark to 0.1%. At
$\mathrm{Ra} = 10^5$ the boundary layers are only a few cells thick and the
Nusselt number comes out about 9% too high, which steepens the fitted
exponent to 0.37. On a mesh with cells of $1/24$ the same run gives
$\mathrm{Nu} = 10.38$, within 1.5% of the benchmark. The benchmark values
themselves give an exponent of $\log(10.534/4.884)/\log 10 = 0.33$, as
boundary-layer theory predicts.


Two things are worth looking for in the output. The fitted exponent of
$\mathrm{Nu}$ against $\mathrm{Ra}$ is close to the $1/3$ of the boundary-layer
argument. And the temperature fields show why: as the Rayleigh number rises
the interior of the cell becomes more nearly isothermal and the temperature
change is confined to thinner boundary layers along the top and bottom and
to the plumes at the sides.

## Internal Heating

The definition of the Rayleigh number when the layer is significantly
internally heated is

$$
{\rm Ra} = \frac{g \rho^2 \alpha H d^5}{\eta \kappa k}
$$ where $H$ is
the rate of internal heat generation per unit mass.

The rigorous definition of the Nusselt number is the heat flow through
the upper surface divided by the average basal temperature. This allows
a Nusselt number to be calculated for internally heated convection where
the basal temperature is not known *a priori*

Internally heated convection is a problem to simulate in the lab,
directly, but the same effect is achieved by reducing the temperature of
the upper surface as a function of time.

## When Viscosity is Not Constant

When viscosity is not constant, the equations are considerably
complicated. It is no longer possible to form a pure biharmonic equation
since $\eta(x,z)$ cannot be taken outside the differential operators.
Nor can stream-function / vorticity formulations be used directly for
the same reasons. Spectral methods --- the decomposition of the problem
into a sum of independent problems in the wavenumber domain --- is no
longer simple since the individual problems are coupled, not
independent.

The Rayleigh number is no longer uniquely defined for the system since
the viscosity to which it refers must take some suitable average over
the layer --- the nature of this average depends on the circumstances.

The form of convection changes since boundary layers at the top and
bottom of the system (cold v hot) are no longer symmetric with each
other.

The convecting system gains another control parameter which is a measure
of the viscosity contrast as a function of temperature.

## Applications and Discussion

The application of realistic convection models to the Earth and other
planets --- particularly Venus.

The simplest computational and boundary layer solutions to the Stokes'
convection equations made the simplifying assumption that the viscosity
was constant. Despite the experimental evidence which suggests viscosity
variations should dominate in the Earth, agreement with some important
observations was remarkably good.

The simulations were not able to produce plate-like motions at the
surface (instead producing smoothly distributed deformation) but the
average velocity, the heat flow and the observed pattern of subsidence
of the ocean floor were well matched.

### Mantle Rheology

Experimental determination of the rheology of mantle materials gives

$$
\dot{\epsilon} \propto \sigma^n d^{-m} \exp\left( -\frac{E+PV}{RT} \right)
$$

where $\sigma$ is a stress, $d$ is grain size, $E$ is an activation
energy, $V$ is an activation volume, and $T$ is absolute temperature.
($R$ is the universal gas constant).

This translates to a viscosity

$$
\eta \propto \sigma^{1-n} d^m exp\left( \frac{E+PV}{RT} \right)
$$

In the mantle two forms of creep are possible, dislocation creep with
$n ~ 3.0$, $m~0$, $E ~ 430-540 KJ/mol$, $V ~ 10 - 20 cm^3/mol$; and
diffusion creep with $n ~ 1.0$, $m~2.5$, $E ~ 240-300 KJ/mol$,
$V ~ 5-6 cm^3/mol$. This is for olivine --- other minerals will produce
different results, of course.

### Convection with Temperature Dependent Viscosity

More sophisticated models included the effect of temperature dependent
viscosity as a step towards more realistic simulations. In fact, the
opposite was observed: convection with temperature dependent viscosity
is a much worse description of the oceanic lithosphere than constant
viscosity convection. It may, however, describe Venus rather well.

Theoretical studies of the asymptotic limit of convection in which the
viscosity variation becomes very large (comparable to values determined
for mantle rocks in laboratory experiments) find that the upper surface
becomes entirely stagnant with little or no observable motion. Vigorous
convection continues underneath the stagnant layer with very little
surface manifestation.

This theoretical work demonstrates that the numerical simulations are
producing correct results, and suggests that we should look for physics
beyond pure viscous flow in explaining plate motions.

### Non-linear Viscosity and localisation

Realistic rheological laws show the viscosity may depend upon stress.
This makes the problem non-linear since the stress clearly depends upon
viscosity. In order to obtain a solution it is necessary to iterate
velocity and viscosity until they no longer change.

The obvious association of plate boundaries with earthquake activity
suggests that relevant effects are to be found in the brittle nature of
the cold plates. Brittle materials have a finite strength and if they
are stressed beyond that point they break. This is a familiar enough
property of everyday materials, but rocks in the lithosphere are
non-uniform, subject to great confining pressures and high temperatures,
and they deform over extremely long periods of time. This makes it
difficult to know how to apply laboratory results for rock breakage
experiments to simulations of the plates.

An ideal, very general rheological model for the brittle lithosphere
would incorporate the effects due to small-scale cracks, faults, ductile
shear localization due to dynamic recrystalization, anisotropy (\...
kitchen sink). Needless to say, most attempts to date to account for the
brittle nature of the plates have greatly simplified the picture. Some
models have imposed weak zones which represent plate boundaries, others
have included sharp discontinuities which represent the plate-bounding
faults, still others have used continuum methods in which the yield
properties of the lithosphere are known but not the geometry of any
breaks. Of these approaches, the continuum approach is best able to
demonstrate the spectrum of behaviours as convection in the mantle
interacts with brittle lithospheric plates. For studying the evolution
of individual plate boundaries methods which explicitly include
discontinuities work best.

The simplest possible continuum formulation includes a yield stress
expressed as an non-linear effective viscosity.

$$
\eta_{\rm eff} = \frac{\tau_{\rm yield}}{\dot{\varepsilon}}
$$ 

This
formulation can be incorporated very easily into the mantle dynamics
modeling approach that we have outlined above as it involves making
modifications only to the viscosity law. There may be some numerical
difficulties, however, as the strongly non-linear rheology can lead to
dramatic variations in the viscosity across relatively narrow zones.

### Thermochemical Convection

The Rayleigh number is defined in terms of thermal buoyancy but other
sources of buoyancy are possible in fluids.

For example, in the oceans, dissolved salt makes water heavy. When hot
salty water (e.g. the outflows of shallow seas such as the
Mediterranean) mixes with cold less salty water, there is a complicated
interaction.

This is double diffusive convection and produces remarkable layerings
etc since the diffusion coefficients of salt and heat are different by a
factor of 100.

In the mantle, bulk chemical differences due to subduction of crustal
material can be treated in a similar manner. From the point of view of
the diffusion equations, the diffusivity of bulk chemistry in the mantle
is tiny (pure advection).

Fluid flows with chemical v. thermal bouyancy are termed thermochemical
convection problems.

(sec-rayleigh-benard-convection-exercises)=
## Exercises

:::{warning} Under Review
:class: dropdown

This exercises section is newly added and tailored to thermal convection theory. The exercises focus on key concepts from the chapter but need expansion with additional problems on linear stability analysis and numerical methods.

**Changes made:**
- Created 6 exercises aligned with thermal convection concepts
- Added 2 worked solutions with detailed explanations
- Exercises cover: critical Rayleigh number, Nusselt number, boundary layers, time-dependence, internal heating, and compressibility
- Need to add: exercises on linear stability theory, perturbation analysis, experimental validation
:::

:::{note} Solutions
:class: solutions-link
Exercises marked {sup}`★` have worked solutions in [](#sol-rayleigh-benard-convection).
:::

### Exercise 1: Critical Rayleigh Number {sup}`★`

For thermal convection in a layer heated from below:

a) Explain physically why there is a critical Rayleigh number below which convection cannot occur

b) How does the critical Rayleigh number depend on the boundary conditions (free-slip vs. no-slip)?

c) Why is the critical Rayleigh number different for different wavelengths of perturbations?

### Exercise 2: Nusselt Number Scaling

a) Derive the definition of the Nusselt number as the ratio of total heat flux to conductive heat flux

b) Explain why $Nu = 1$ for pure conduction

c) For mantle convection with $Ra \sim 10^7$, estimate the Nusselt number using the scaling $Nu \sim Ra^\beta$. What value of $\beta$ is appropriate?

### Exercise 3: Thermal Boundary Layer Thickness {sup}`★`

Using boundary layer theory:

a) Estimate the thermal boundary layer thickness $\delta$ as a function of Rayleigh number

b) For Earth's mantle with $Ra \sim 10^7$ and layer depth $h = 2900$ km, calculate $\delta$

c) Compare this to estimates from seismic observations of the D" layer

### Exercise 4: Steady vs. Time-Dependent Convection

a) At what Rayleigh number does the transition from steady to time-dependent convection typically occur?

b) Describe the physical mechanism that causes time-dependence at high $Ra$

c) How does this relate to plate tectonics on Earth?

### Exercise 5: Internal Heating

Modify the governing equations to include internal heating rate $H$ (W/kg):

a) Add the internal heating term to the energy equation

b) Define an appropriate internal heating Rayleigh number

c) Discuss how internal heating changes the convection pattern compared to bottom heating only

### Exercise 6: Compressibility Effects

a) Under what conditions can the Boussinesq approximation be used for planetary mantles?

b) Derive the anelastic approximation starting from the full compressible equations

c) Calculate the adiabatic temperature gradient for Earth's mantle and compare to the actual geotherm

