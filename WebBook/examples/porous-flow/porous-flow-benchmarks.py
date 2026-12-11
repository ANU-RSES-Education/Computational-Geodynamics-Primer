# ---
# jupyter:
#   jupytext:
#     formats: ipynb,py:percent
#     text_representation:
#       extension: .py
#       format_name: percent
#       format_version: '1.3'
#       jupytext_version: 1.19.7
#   kernelspec:
#     display_name: Python 3
#     language: python
#     name: python3
# ---

# %% [markdown]
# # Flow in porous media: three benchmarks with exact solutions
#
# The chapter *Flow in porous media* of the Computational Geodynamics Primer
# derives three one-dimensional solutions for flow in a vertical column of
# height $L$, with $y$ measured upward from the base. This notebook solves
# each problem with Underworld3 and compares the numerical result with the
# exact one.
#
# 1. **Saturated flow through two layers.** Darcy's law with a conductivity
#    that jumps at an interface. The head is linear in each layer and the
#    flux is the same in both.
# 2. **Steady unsaturated flow.** The Richards equation with Gardner's
#    exponential conductivity, $K = K_s e^{\alpha\psi}$, which has an exact
#    steady solution.
# 3. **A wetting front.** Water enters the top of a dry column. With Gardner's
#    model the Richards equation becomes a linear advection–diffusion
#    equation, and the Ogata–Banks solution gives the profile at any time
#    before the front reaches the base.
#
# All quantities are dimensionless. The whole notebook takes about a minute
# on a laptop at the default resolution (a few minutes on a busy Binder
# server).

# %%
import nest_asyncio
nest_asyncio.apply()

import time
import numpy as np
import sympy
import matplotlib.pyplot as plt
from scipy.special import erfc
import underworld3 as uw

from underworld3.utilities.retention_curves import gardner_K, gardner_theta

# %% [markdown]
# ## Parameters
#
# Change these and re-run. The column is narrow (a few elements wide) so
# that each problem is one-dimensional; `ny_*` is the number of elements up
# the column.

# %%
# A. two-layer saturated column
L_A = 1.0               # column height
K1 = 1.0                # conductivity of the upper layer
K2 = 1.0e-2             # conductivity of the lower layer
y_interface = 0.4       # height of the interface (keep it on an element boundary)
h_base, h_top = 0.0, 1.0  # hydraulic head at the base and the top
ny_A = 20

# B. steady unsaturated (Gardner) column
L_B = 1.0
Ks = 1.0                # saturated conductivity
alpha_B = 3.5           # Gardner exponent, 1/length
theta_r, theta_s = 0.05, 0.40   # residual and saturated water content
psi_base_B, psi_top_B = -1.0, -0.5  # pressure head at the base and the top
ny_B = 32

# C. wetting front
L_C = 3.0               # tall enough that the front stays well above the base
alpha_C = 4.0
psi_dry, psi_wet = -1.0, -0.1   # initial head, and head imposed at the top
ny_C = 64
dt_C = 0.0025
snapshot_times = [0.05, 0.15, 0.30]

width = 0.1             # column width
summary = []            # one row per benchmark, printed at the end

# %% [markdown]
# ## A. Saturated flow through two layers
#
# In terms of the hydraulic head $h$, steady saturated flow obeys
#
# $$
# \nabla\cdot(K\nabla h) = 0, \qquad \mathbf{q} = -K\nabla h .
# $$
#
# Working in $h$ means gravity is already included, so there is no body-force
# term. In a column, $q_y$ is the same at every height, so $dh/dy = -q_y/K$
# is constant in each layer. The upper layer has conductivity $K_1$ and
# thickness $L_1 = L - y_i$, the lower layer $K_2$ and $L_2 = y_i$, and the
# head is held at $h_1$ at the top and $h_0$ at the base. Adding the two head
# drops gives
#
# $$
# q_y = -\frac{h_1 - h_0}{L_1/K_1 + L_2/K_2},
# \qquad
# h(y_i) = h_0 - q_y\,\frac{L_2}{K_2} .
# $$
#
# The head drop in each layer is proportional to $L_i/K_i$, so almost all of it
# happens in the less conductive layer.
#
# The interface lies on a row of element edges, and the exact head is
# piecewise linear, so the finite-element solution should reproduce it to
# within the solver tolerance.

# %%
t0 = time.perf_counter()

mesh_A = uw.meshing.StructuredQuadBox(
    elementRes=(2, ny_A), minCoords=(0.0, 0.0), maxCoords=(width, L_A), qdegree=3,
)
y = mesh_A.X[1]
h_A = uw.discretisation.MeshVariable("h", mesh_A, 1, degree=2)
q_A = uw.discretisation.MeshVariable("q", mesh_A, mesh_A.dim, degree=1)

darcy = uw.systems.SteadyStateDarcy(mesh_A, h_Field=h_A, v_Field=q_A)
darcy.petsc_options["snes_rtol"] = 1.0e-8
darcy.constitutive_model = uw.constitutive_models.DarcyFlowModel
K_A = sympy.Piecewise((K1, y >= y_interface), (K2, True))
darcy.constitutive_model.Parameters.permeability = K_A
darcy.constitutive_model.Parameters.s = sympy.Matrix([0, 0]).T   # no gravity term in h
darcy.f = 0.0
darcy.add_dirichlet_bc(h_base, "Bottom")
darcy.add_dirichlet_bc(h_top, "Top")
darcy.solve()

# exact solution
L1, L2 = L_A - y_interface, y_interface   # layer thicknesses
qy_exact_A = -(h_top - h_base) / (L1 / K1 + L2 / K2)
h_i = h_base - qy_exact_A * L2 / K2


def h_exact(yy):
    return np.where(yy < y_interface,
                    h_base + (h_i - h_base) * yy / L2,
                    h_i + (h_top - h_i) * (yy - y_interface) / L1)


ys_A = np.linspace(0.0, L_A, 81)
pts_A = np.column_stack([np.full_like(ys_A, 0.5 * width), ys_A])
h_num = np.asarray(uw.function.evaluate(h_A.sym[0], pts_A)).reshape(-1)
qy_num = np.asarray(uw.function.evaluate(q_A.sym[1], pts_A)).reshape(-1)
err_A = np.max(np.abs(h_num - h_exact(ys_A)))
upper, lower = ys_A > y_interface, ys_A < y_interface
time_A = time.perf_counter() - t0

print(f"interface head: exact {h_i:.6f}")
print(f"max |h_num - h_exact| = {err_A:.2e}")
print(f"flux q_y, exact:       {qy_exact_A:.6f}")
print(f"flux q_y, upper layer: {qy_num[upper].mean():.6f}  (range {qy_num[upper].min():.6f} to {qy_num[upper].max():.6f})")
print(f"flux q_y, lower layer: {qy_num[lower].mean():.6f}  (range {qy_num[lower].min():.6f} to {qy_num[lower].max():.6f})")
print(f"time: {time_A:.1f} s")
summary.append(("A  two-layer Darcy", "max |h error|", err_A, time_A))

# %%
yy = np.linspace(0.0, L_A, 401)
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7, 4), sharey=True)
ax1.plot(h_exact(yy), yy, "-", color="#9aa3aa", lw=2, label="exact")
ax1.plot(h_num, ys_A, "o", ms=3, color="#1f2a33", label="Underworld3")
ax2.axvline(qy_exact_A, color="#9aa3aa", lw=2, label="exact")
ax2.plot(qy_num, ys_A, "o", ms=3, color="#1f2a33", label="Underworld3")
for ax in (ax1, ax2):
    ax.axhline(y_interface, color="#1b6f6a", lw=0.8, ls="--")
ax1.text(0.02, y_interface + 0.02, f"$K_1 = {K1:g}$", fontsize=8)
ax1.text(0.02, y_interface - 0.06, f"$K_2 = {K2:g}$", fontsize=8)
ax1.set_xlabel("hydraulic head, $h$")
ax1.set_ylabel("height, $y$")
ax2.set_xlabel("vertical flux, $q_y$")
ax2.set_xlim(2 * qy_exact_A, 0)
ax1.legend(frameon=False, fontsize=8, loc="lower right")
plt.tight_layout()
plt.show()

# %% [markdown]
# ## B. Steady unsaturated flow (Gardner)
#
# Above the water table the pores are partly filled with air and the pressure
# head $\psi$ is negative. The Richards equation is
#
# $$
# \frac{\partial\theta}{\partial t} = \nabla\cdot\bigl[K(\psi)\,(\nabla\psi + \mathbf{e}_y)\bigr],
# \qquad
# \mathbf{q} = -K(\psi)\,(\nabla\psi + \mathbf{e}_y),
# $$
#
# with Gardner's model $K = K_s e^{\alpha\psi}$ and
# $\theta = \theta_r + (\theta_s - \theta_r)e^{\alpha\psi}$. In steady state
# $q_y$ is constant. Writing $u = e^{\alpha\psi}$ turns
# $-K_s e^{\alpha\psi}(\psi' + 1) = q_y$ into the linear equation
# $u'/\alpha + u = -q_y/K_s$, whose solution with $\psi(0) = \psi_0$ and
# $\psi(L) = \psi_L$ is
#
# $$
# \psi(y) = \frac{1}{\alpha}\ln\bigl[(u_0 - q^*)\,e^{-\alpha y} + q^*\bigr],
# \qquad
# q^* = \frac{u_L - u_0 e^{-\alpha L}}{1 - e^{-\alpha L}},
# \qquad
# q_y = -K_s q^*,
# $$
#
# where $u_0 = e^{\alpha\psi_0}$ and $u_L = e^{\alpha\psi_L}$. More than a
# few times $1/\alpha$ above the base, $\psi$ is close to $\ln q^*/\alpha$,
# the head at which $K(\psi) = |q_y|$: there the head gradient is zero and
# gravity alone drives the flow.
#
# Underworld's Richards solver is time-dependent, so we start from a linear
# profile and take implicit time steps until $\psi$ stops changing.

# %%
t0 = time.perf_counter()

mesh_B = uw.meshing.StructuredQuadBox(
    elementRes=(4, ny_B), minCoords=(0.0, 0.0), maxCoords=(width, L_B), qdegree=3,
)
psi_B = uw.discretisation.MeshVariable(r"\psi", mesh_B, 1, degree=2)
q_B = uw.discretisation.MeshVariable("q", mesh_B, mesh_B.dim, degree=1)

richards_B = uw.systems.Richards(mesh_B, psi_B, q_B, order=1, theta=1.0, degree=2)
richards_B.petsc_options["snes_rtol"] = 1.0e-6
richards_B.petsc_options["snes_max_it"] = 100
richards_B.constitutive_model = uw.constitutive_models.DarcyFlowModel
richards_B.constitutive_model.Parameters.permeability = gardner_K(psi_B.sym[0], Ks=Ks, alpha=alpha_B)
richards_B.constitutive_model.Parameters.s = sympy.Matrix([0, -1]).T   # gravity
richards_B.water_content = gardner_theta(psi_B.sym[0], theta_r=theta_r, theta_s=theta_s, alpha=alpha_B)
richards_B.f = 0.0
# Full Newton tangent: the default in releases after 3.2.0, where the
# frozen (Picard) tangent converges only linearly (underworld3 #1386).
richards_B.consistent_jacobian = True
richards_B.add_dirichlet_bc([psi_base_B], "Bottom")
richards_B.add_dirichlet_bc([psi_top_B], "Top")
richards_B._v_projector.petsc_options["snes_rtol"] = 1.0e-8
richards_B._v_projector.smoothing = 0.0

y = mesh_B.X[1]
psi_B.array = uw.function.evaluate(psi_base_B + (psi_top_B - psi_base_B) * y / L_B, psi_B.coords)
richards_B.DuDt.initialise_history()

dt_B = 1.0          # about the diffusion time, alpha (theta_s - theta_r) L^2 / Ks = 1.2
for step in range(50):
    previous = np.array(psi_B.array).copy()
    richards_B.solve(timestep=dt_B)
    change = np.max(np.abs(np.array(psi_B.array) - previous))
    if change < 1.0e-7:
        break
print(f"steady after {step + 1} steps (last change in psi {change:.1e})")

u0, uL = np.exp(alpha_B * psi_base_B), np.exp(alpha_B * psi_top_B)
q_star = (uL - u0 * np.exp(-alpha_B * L_B)) / (1.0 - np.exp(-alpha_B * L_B))
qy_exact_B = -Ks * q_star


def psi_exact_B(yy):
    return np.log((u0 - q_star) * np.exp(-alpha_B * yy) + q_star) / alpha_B


ys_B = np.linspace(0.0, L_B, 81)
pts_B = np.column_stack([np.full_like(ys_B, 0.5 * width), ys_B])
psi_num_B = np.asarray(uw.function.evaluate(psi_B.sym[0], pts_B)).reshape(-1)
qy_num_B = np.asarray(uw.function.evaluate(q_B.sym[1], pts_B)).reshape(-1)
err_B = np.max(np.abs(psi_num_B - psi_exact_B(ys_B)))
time_B = time.perf_counter() - t0

print(f"max |psi_num - psi_exact| = {err_B:.2e}")
print(f"flux q_y, exact: {qy_exact_B:.6f}")
print(f"flux q_y, numerical: min {qy_num_B.min():.6f}, max {qy_num_B.max():.6f}")
print(f"time: {time_B:.1f} s")
summary.append(("B  Gardner steady", "max |psi error|", err_B, time_B))

# %%
yy = np.linspace(0.0, L_B, 401)
fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(7, 4), sharey=True)
ax1.plot(psi_exact_B(yy), yy, "-", color="#9aa3aa", lw=2, label="exact")
ax1.plot(psi_num_B, ys_B, "o", ms=3, color="#1f2a33", label="Underworld3")
ax2.axvline(qy_exact_B, color="#9aa3aa", lw=2, label="exact")
ax2.plot(qy_num_B, ys_B, "o", ms=3, color="#1f2a33", label="Underworld3")
ax1.set_xlabel(r"pressure head, $\psi$")
ax1.set_ylabel("height, $y$")
ax2.set_xlabel("vertical flux, $q_y$")
ax2.set_xlim(2 * qy_exact_B, 0)
ax1.legend(frameon=False, fontsize=8)
plt.tight_layout()
plt.show()

# %% [markdown]
# ## C. A wetting front
#
# The column starts dry, at $\psi = \psi_\text{dry}$, and at $t = 0$ the top
# is held at $\psi_\text{wet}$. With Gardner's model and $u = e^{\alpha\psi}$,
# the Richards equation becomes linear. In terms of depth $z = L - y$,
#
# $$
# \frac{\partial u}{\partial t} = D\,\frac{\partial^2 u}{\partial z^2} - V\,\frac{\partial u}{\partial z},
# \qquad
# D = \frac{K_s}{\alpha\,\Delta\theta}, \quad V = \frac{K_s}{\Delta\theta}, \quad \Delta\theta = \theta_s - \theta_r ,
# $$
#
# so $u$ diffuses with diffusivity $D$ and is carried downward at speed $V$.
# While the front is far from the base the column behaves as if it were
# infinitely deep, and the solution of Ogata and Banks (1961) applies:
#
# $$
# u = u_\text{dry} + (u_\text{wet} - u_\text{dry})\left[
# \tfrac12\operatorname{erfc}\frac{z - Vt}{2\sqrt{Dt}}
# + \tfrac12 e^{Vz/D}\operatorname{erfc}\frac{z + Vt}{2\sqrt{Dt}}\right],
# \qquad \psi = \frac{\ln u}{\alpha}.
# $$
#
# The numerical model starts from $\psi_\text{dry}$ everywhere except the top
# boundary, so the step is smeared over the top element at $t = 0$. The
# storage term is discretised as $(\theta^{n+1} - \theta^n)/\Delta t$, which
# conserves water exactly but is first-order accurate in time, so the error
# here comes mostly from the time step rather than from the mesh.

# %%
t0 = time.perf_counter()

mesh_C = uw.meshing.StructuredQuadBox(
    elementRes=(4, ny_C), minCoords=(0.0, 0.0), maxCoords=(width, L_C), qdegree=3,
)
psi_C = uw.discretisation.MeshVariable(r"\psi", mesh_C, 1, degree=2)
q_C = uw.discretisation.MeshVariable("q", mesh_C, mesh_C.dim, degree=1)

richards_C = uw.systems.Richards(mesh_C, psi_C, q_C, order=1, theta=0.5, degree=2)
richards_C.petsc_options["snes_rtol"] = 1.0e-6
richards_C.petsc_options["snes_max_it"] = 50
richards_C.petsc_options["snes_type"] = "newtontr"   # trust region: robust in the dry region
richards_C.constitutive_model = uw.constitutive_models.DarcyFlowModel
richards_C.constitutive_model.Parameters.permeability = gardner_K(psi_C.sym[0], Ks=Ks, alpha=alpha_C)
richards_C.constitutive_model.Parameters.s = sympy.Matrix([0, -1]).T
richards_C.water_content = gardner_theta(psi_C.sym[0], theta_r=theta_r, theta_s=theta_s, alpha=alpha_C)
richards_C.f = 0.0
# Full Newton tangent: the default in releases after 3.2.0, where the
# frozen (Picard) tangent converges only linearly (underworld3 #1386).
richards_C.consistent_jacobian = True
richards_C.add_dirichlet_bc([psi_wet], "Top")
richards_C.add_dirichlet_bc([psi_dry], "Bottom")
richards_C._v_projector.smoothing = 1.0e-3

# Dry column. The solver's history of psi was recorded when it was built, so
# it has to be reset after the initial condition is set.
psi_C.array[...] = psi_dry
richards_C.DuDt.initialise_history()

D = Ks / (alpha_C * (theta_s - theta_r))
V = Ks / (theta_s - theta_r)
u_dry, u_wet = np.exp(alpha_C * psi_dry), np.exp(alpha_C * psi_wet)


def psi_exact_C(yy, t):
    z = L_C - yy
    s = 2.0 * np.sqrt(D * t)
    H = 0.5 * erfc((z - V * t) / s) + 0.5 * np.exp(V * z / D) * erfc((z + V * t) / s)
    return np.log(u_dry + (u_wet - u_dry) * H) / alpha_C


ys_C = np.linspace(0.0, L_C, 241)
pts_C = np.column_stack([np.full_like(ys_C, 0.5 * width), ys_C])
profiles = {}
step, t_now = 0, 0.0
for t_snap in snapshot_times:
    while t_now < t_snap - 1.0e-9:
        richards_C.solve(timestep=dt_C)
        step += 1
        t_now = step * dt_C
    profiles[t_snap] = np.asarray(uw.function.evaluate(psi_C.sym[0], pts_C)).reshape(-1)

time_C = time.perf_counter() - t0
errors_C = {t: np.max(np.abs(profiles[t] - psi_exact_C(ys_C, t))) for t in snapshot_times}
print(f"{step} steps of dt = {dt_C}")
for t in snapshot_times:
    print(f"t = {t:.2f}: max |psi_num - psi_exact| = {errors_C[t]:.2e}")
print(f"time: {time_C:.1f} s")
summary.append(("C  wetting front", f"max |psi error|, t={snapshot_times[-1]}", errors_C[snapshot_times[-1]], time_C))

# %%
yy = np.linspace(0.0, L_C, 601)
greys = ["#c3c9ce", "#9aa3aa", "#5f6b73"]
fig, ax = plt.subplots(figsize=(4.5, 5))
for t, grey in zip(snapshot_times, greys):
    ax.plot(psi_exact_C(yy, t), yy, "-", color=grey, lw=2)
    ax.plot(profiles[t][::3], ys_C[::3], "o", ms=3, color="#1f2a33")
    psi_exact_t = psi_exact_C(yy, t)
    y_mid = yy[np.argmin(np.abs(psi_exact_t - 0.5 * (psi_dry + psi_wet)))]
    ax.text(0.5 * (psi_dry + psi_wet) - 0.03, y_mid + 0.03, f"$t = {t}$", fontsize=8, ha="right", va="bottom")
ax.plot([], [], "-", color="#9aa3aa", lw=2, label="exact (Ogata–Banks)")
ax.plot([], [], "o", ms=3, color="#1f2a33", label="Underworld3")
ax.set_xlabel(r"pressure head, $\psi$")
ax.set_ylabel("height, $y$")
ax.set_ylim(0.0, L_C)
ax.legend(frameon=False, fontsize=8, loc="lower right")
plt.tight_layout()
plt.show()

# %% [markdown]
# ## Summary

# %%
total = sum(row[3] for row in summary)
print(f"{'benchmark':<20} {'measure':<26} {'value':>9} {'time (s)':>9}")
for name, measure, value, seconds in summary:
    print(f"{name:<20} {measure:<26} {value:9.2e} {seconds:9.1f}")
print(f"{'total':<20} {'':<26} {'':>9} {total:9.1f}")

# %% [markdown]
# ## Things to try
#
# 1. In benchmark A, move the interface off an element boundary
#    (`y_interface = 0.43`). How large does the error become, and where is it?
# 2. In benchmark B, make the base drier (`psi_base_B = -3.0`). The head now
#    rises by more than one unit within the lowest 1% of the column. What
#    happens to the error in $\psi$ near the base, and to the flux?
# 3. In benchmark C, halve `dt_C`, then halve `ny_C` instead. Which one
#    changes the error? Then make the column drier (`psi_dry = -2.0`) and
#    look at where the largest differences in $\psi$ are: ahead of the front
#    $u = e^{\alpha\psi}$ is tiny, and a small difference in $u$ is a large
#    one in $\psi$.
