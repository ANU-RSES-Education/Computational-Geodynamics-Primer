# ---
# jupyter:
#   jupytext:
#     formats: ipynb,py:percent
#     text_representation:
#       extension: .py
#       format_name: percent
#       format_version: '1.3'
#   kernelspec:
#     display_name: Python 3
#     language: python
#     name: python3
# ---

# %% [markdown]
# # Darcy's law from Stokes flow through a grain pack
#
# A companion to the chapter *Flow in Porous Media* of the Computational
# Geodynamics Primer. Adapted from the Underworld3 example
# `docs/examples/porous_flow/advanced/Ex_Explicit_Flow_Grains.py`.
#
# Darcy's law is a statement about averages. Here we solve the Stokes
# equations for flow through the pore space of a two-dimensional pack of
# circular grains, with no slip on every grain, and then average:
#
# 1. the pressure, across the channel at each position $x$, to show that the
#    mean pressure falls linearly through the pack while the pore-scale
#    pressure varies around each grain;
# 2. the flux, which is fixed by the inflow, to find the permeability
#    $k = \eta q / (-d\bar p / dx)$;
# 3. over packs of smaller grains, to see how the permeability depends on the
#    grain size and the porosity.
#
# Units: viscosity $\eta = 1$, channel height $H = 1$, inflow velocity
# $U_0 = 1$, so the Darcy flux is $q = 1$.

# %%
import json
import os
import sys

import numpy as np
import sympy
import underworld3 as uw

WIDTH, HEIGHT = 4.0, 1.0
ROWS = 5
RADIUS_0, VARIATION = 0.075, 0.075     # as in the Underworld3 example
RESOLUTION = int(os.environ.get("RESOLUTION", 14))   # elements across the channel
U0, ETA = 1.0, 1.0
SCALES = tuple(float(f) for f in os.environ.get("SCALES", "1.0,0.8,0.6").split(","))  # grain radius factors
FIGURE_JSON = None                     # path to write figure data (scale 1.0)
if len(sys.argv) > 1 and sys.argv[1].endswith(".json"):
    FIGURE_JSON = sys.argv[1]


# %% [markdown]
# ## The grain pack
#
# Five staggered rows of grains with radii drawn from a fixed random sequence,
# so every run uses the same arrangement. `scale` shrinks every grain about
# its centre, which opens the pores and raises the porosity.

# %%
def grain_pack(scale):
    rng = np.random.default_rng(66666)
    columns = int((WIDTH - 1) * ROWS)
    dy = 1.0 / (ROWS + 0.5)
    dx = dy * 1.2
    grains = []
    for row in range(ROWS):
        for col in range(columns):
            y = dy * (row + 0.75)
            x = 0.25 + dx * col + (row % 2) * 0.5 * dx
            r = RADIUS_0 + VARIATION * (rng.random() - 0.5)
            grains.append((x, y, scale * r))
    return np.array(grains)


def build_mesh(grains, name):
    """Channel minus the grains; boundaries found by position after the cut."""
    from enum import Enum

    class boundaries(Enum):
        Bottom = 1
        Right = 2
        Left = 3
        Top = 4
        Grains = 5

    csize = 1.0 / RESOLUTION
    path = f".meshes/{name}.msh"
    if uw.mpi.rank == 0:
        import gmsh

        os.makedirs(".meshes", exist_ok=True)
        gmsh.initialize()
        gmsh.option.setNumber("General.Verbosity", 1)
        gmsh.model.add(name)
        occ = gmsh.model.occ
        box = occ.add_rectangle(0, 0, 0, WIDTH, HEIGHT)
        disks = [(2, occ.add_disk(x, y, 0, r, r)) for x, y, r in grains]
        occ.cut([(2, box)], disks)
        occ.synchronize()
        surf = gmsh.model.get_entities(2)[0][1]
        groups = {b: [] for b in boundaries}
        tol = 1e-6
        for dim, tag in gmsh.model.get_boundary([(2, surf)], oriented=False):
            x0, y0, _, x1, y1, _ = gmsh.model.get_bounding_box(1, tag)
            if abs(x0) < tol and abs(x1) < tol:
                groups[boundaries.Left].append(tag)
            elif abs(x0 - WIDTH) < tol and abs(x1 - WIDTH) < tol:
                groups[boundaries.Right].append(tag)
            elif abs(y0) < tol and abs(y1) < tol:
                groups[boundaries.Bottom].append(tag)
            elif abs(y0 - HEIGHT) < tol and abs(y1 - HEIGHT) < tol:
                groups[boundaries.Top].append(tag)
            else:
                groups[boundaries.Grains].append(tag)
        for b, tags in groups.items():
            gmsh.model.add_physical_group(1, tags, b.value, name=b.name)
        gmsh.model.add_physical_group(2, [surf], 99, name="Elements")
        gmsh.option.setNumber("Mesh.CharacteristicLengthMax", csize)
        gmsh.option.setNumber("Mesh.CharacteristicLengthMin", 0.4 * csize)
        gmsh.option.setNumber("Mesh.CharacteristicLengthFromCurvature", 1)
        gmsh.option.setNumber("Mesh.MinimumElementsPerTwoPi", 16)
        gmsh.model.mesh.generate(2)
        gmsh.write(path)
        gmsh.finalize()

    return uw.discretisation.Mesh(path, boundaries=boundaries, useMultipleTags=True,
                                  useRegions=True, markVertices=True, qdegree=3)


# %% [markdown]
# ## Stokes flow in the pores
#
# No slip on the grains. The top and bottom of the channel are free-slip
# walls, so that they add no drag of their own and the channel behaves like a
# strip cut from a wide pack. Fluid enters on the left at $U_0$ and leaves
# through the open right-hand boundary.

# %%
def solve(grains, name):
    mesh = build_mesh(grains, name)
    v = uw.discretisation.MeshVariable(f"V_{name}", mesh, mesh.dim, degree=2)
    p = uw.discretisation.MeshVariable(f"P_{name}", mesh, 1, degree=1, continuous=True)
    stokes = uw.systems.Stokes(mesh, velocityField=v, pressureField=p)
    stokes.constitutive_model = uw.constitutive_models.ViscousFlowModel
    stokes.constitutive_model.Parameters.shear_viscosity_0 = ETA
    stokes.bodyforce = sympy.Matrix([0, 0])
    stokes.add_dirichlet_bc((0.0, 0.0), "Grains")
    stokes.add_dirichlet_bc((None, 0.0), "Top")
    stokes.add_dirichlet_bc((None, 0.0), "Bottom")
    stokes.add_dirichlet_bc((U0, 0.0), "Left")
    stokes.tolerance = 1.0e-6
    stokes.solve()
    return mesh, v, p


# %% [markdown]
# ## Averaging
#
# We sample the pressure on a regular grid, discard the points inside grains,
# and average across the channel at each $x$. The pack starts at about
# $x = 0.15$ and ends at about $x = 3.5$; the straight-line fit uses the
# interior, away from the entry and exit.

# %%
def fluid_points(grains, xs, ys, margin=0.004):
    X, Y = np.meshgrid(xs, ys, indexing="ij")
    inside = np.zeros_like(X, dtype=bool)
    for gx, gy, r in grains:
        inside |= (X - gx) ** 2 + (Y - gy) ** 2 < (r + margin) ** 2
    return X, Y, ~inside


def evaluate(expr, X, Y, mask):
    out = np.full(X.shape, np.nan)
    pts = np.column_stack([X[mask], Y[mask]])
    out[mask] = np.asarray(uw.function.evaluate(expr, pts)).reshape(-1)
    return out


def measure(grains, p, fit=(0.6, 3.0)):
    xs = np.linspace(0.005, WIDTH - 0.005, 400)
    ys = np.linspace(0.0025, HEIGHT - 0.0025, 200)
    X, Y, fluid = fluid_points(grains, xs, ys)
    P = evaluate(p.sym[0], X, Y, fluid)
    P -= np.nanmean(P[-5:, :])                       # pressure zero at the outlet
    pbar = np.nanmean(P, axis=1)
    sel = (xs > fit[0]) & (xs < fit[1])
    slope, intercept = np.polyfit(xs[sel], pbar[sel], 1)
    phi = fluid[sel, :].mean()                       # porosity of the fitted region
    k = ETA * U0 / (-slope)
    return dict(xs=xs, ys=ys, P=P, fluid=fluid, pbar=pbar, slope=slope,
                intercept=intercept, phi=phi, k=k, fit=fit)


# %%
results = []
fields = None
for s in SCALES:
    grains = grain_pack(s)
    mesh, v, p = solve(grains, f"grains_{int(100 * s)}")
    m = measure(grains, p)
    d = 2 * grains[:, 2].mean()
    results.append(dict(scale=s, phi=m["phi"], k=m["k"], d=d, slope=m["slope"]))
    uw.pprint(f"scale {s:4.2f}: porosity {m['phi']:.3f}, mean grain diameter {d:.3f}, "
              f"-dp/dx {-m['slope']:.2f}, k {m['k']:.3e}, k/d^2 {m['k'] / d**2:.3e}")
    if fields is None:
        fields = (grains, mesh, v, p, m)

# %% [markdown]
# ## Results
#
# The mean pressure is a straight line through the pack, and the permeability
# is the ratio of the flux to that gradient. Shrinking the grains opens the
# pores, and the permeability rises faster than the porosity. The
# Kozeny–Carman form $k \propto d^2 \phi^3 / (1 - \phi)^2$ is a common
# empirical description of that dependence; the last column shows how far
# the constant in it varies between these packs.

# %%
for r in results:
    kc = r["k"] * (1 - r["phi"]) ** 2 / (r["phi"] ** 3 * r["d"] ** 2)
    uw.pprint(f"phi = {r['phi']:.3f}   k = {r['k']:.3e}   k/d^2 = {r['k'] / r['d']**2:.3e}   "
              f"k (1-phi)^2 / (phi^3 d^2) = {kc:.4f}")


# %% [markdown]
# ## Figure data
#
# For the book figure: the grains, streamlines, the averaged pressure, and the
# pressure along one streamline (what a fluid parcel feels), for the original
# pack.

# %%
def streamlines(grains, v, seeds, ds=0.004, nmax=3000):
    from scipy.interpolate import RegularGridInterpolator
    xs = np.linspace(0.0, WIDTH, 801)
    ys = np.linspace(0.0, HEIGHT, 201)
    X, Y, fluid = fluid_points(grains, xs, ys, margin=0.0)
    U = np.nan_to_num(evaluate(v.sym[0], X, Y, fluid))
    V = np.nan_to_num(evaluate(v.sym[1], X, Y, fluid))
    fu = RegularGridInterpolator((xs, ys), U, bounds_error=False, fill_value=0.0)
    fv = RegularGridInterpolator((xs, ys), V, bounds_error=False, fill_value=0.0)

    def vel(pt):
        u, w = fu(pt)[0], fv(pt)[0]
        s = np.hypot(u, w)
        return np.array([u, w]) / s if s > 1e-8 else None

    lines = []
    for y0 in seeds:
        pt = np.array([0.0, y0])
        line = [pt.copy()]
        for _ in range(nmax):
            k1 = vel(pt)
            if k1 is None:
                break
            k2 = vel(pt + 0.5 * ds * k1)
            if k2 is None:
                break
            pt = pt + ds * k2
            if not (0 <= pt[0] <= WIDTH and 0 <= pt[1] <= HEIGHT):
                break
            line.append(pt.copy())
        lines.append(np.round(np.array(line[::3]), 4).tolist())
    return lines


if FIGURE_JSON:
    grains, mesh, v, p, m = fields
    lines = streamlines(grains, v, np.linspace(0.04, 0.96, 14))
    # the pressure felt by a parcel on the longest streamline through the middle of the pack
    mid = [i for i in range(4, 10)]
    ib = max(mid, key=lambda i: lines[i][-1][0] if lines[i] else 0)
    pts = np.array(lines[ib])
    clear = np.ones(len(pts), dtype=bool)
    for gx, gy, r in grains:
        clear &= (pts[:, 0] - gx) ** 2 + (pts[:, 1] - gy) ** 2 > (r + 0.004) ** 2
    pts = pts[clear]
    pp = np.asarray(uw.function.evaluate(p.sym[0], pts)).reshape(-1) - np.nanmean(m["P"][-5:, :])
    data = dict(
        width=WIDTH, height=HEIGHT,
        grains=np.round(grains, 4).tolist(),
        streamlines=lines,
        highlight=int(ib),
        along=dict(x=np.round(pts[:, 0], 4).tolist(), p=np.round(pp, 3).tolist()),
        profile=dict(x=np.round(m["xs"][::4], 4).tolist(), p=np.round(m["pbar"][::4], 4).tolist()),
        fit=dict(x0=m["fit"][0], x1=m["fit"][1], slope=float(m["slope"]), intercept=float(m["intercept"])),
        runs=[{k: float(val) for k, val in r.items()} for r in results],
    )
    with open(FIGURE_JSON, "w") as fh:
        json.dump(data, fh)
    uw.pprint(f"wrote {FIGURE_JSON}")
