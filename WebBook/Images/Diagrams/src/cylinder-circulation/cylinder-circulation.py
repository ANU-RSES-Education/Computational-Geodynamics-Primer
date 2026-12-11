"""Streamlines of uniform flow past a cylinder with clockwise circulation kappa.

Stream function psi = U (r - a^2/r) sin(theta) + (kappa / 2 pi) ln(r / a),
with U = a = 1 and B = kappa / (4 pi U a), so kappa / 2 pi = 2 B. On the
surface v_theta = -2 sin(theta) - 2B: stagnation points where sin(theta) = -B
(B < 1), one point at the bottom (B = 1), and a free stagnation point at
r = B + sqrt(B^2 - 1), theta = -pi/2 (B > 1). Writes cylinder-circulation.json
with, for each B, the ordinary streamlines and the dividing streamlines.
"""
import json
import warnings
warnings.filterwarnings("ignore")
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

XL, XR, YB, YT = -3.0, 3.0, -3.0, 2.6


def psi(x, y, B):
    r2 = x**2 + y**2
    return y * (1 - 1 / r2) + B * np.log(r2)        # 2B ln r = B ln r^2


def vel(p, B):
    x, y = p
    r2 = x * x + y * y
    u = 1 - (x * x - y * y) / r2**2 + 2 * B * y / r2   # d psi / dy
    v = -2 * x * y / r2**2 - 2 * B * x / r2            # -d psi / dx
    return np.array([u, v])


def trace(p, B, sign, h=0.01, n=2000):
    pts = [p.copy()]
    for _ in range(n):
        k1 = vel(p, B); k2 = vel(p + 0.5 * h * sign * k1, B)
        k3 = vel(p + 0.5 * h * sign * k2, B); k4 = vel(p + h * sign * k3, B)
        p = p + h * sign * (k1 + 2 * k2 + 2 * k3 + k4) / 6
        if not (XL <= p[0] <= XR and YB <= p[1] <= YT) or p @ p < 0.999:
            break
        pts.append(p.copy())
    return pts


def thin(pts):
    last = pts[-1]
    pts = list(pts[:: max(1, len(pts) // 150)]) + [last]
    return [[round(float(a), 3), round(float(b), 3)] for a, b in pts]


out = {}
x = np.linspace(XL, XR, 601)
y = np.linspace(YB, YT, 561)
X, Y = np.meshgrid(x, y)
for B in (0.5, 1.0, 1.5):
    P = psi(X, Y, B)
    P[X**2 + Y**2 < 1.0] = np.nan
    divide = []
    if B <= 1:
        ts = -np.arcsin(B)
        for th, sign in ((ts, 1), (np.pi - ts, -1)):
            start = 1.004 * np.array([np.cos(th), np.sin(th)])
            divide.append(thin(trace(start, B, sign)))
        level0 = 0.0
    else:
        rs = B + np.sqrt(B * B - 1)
        level0 = float(psi(0.0, -rs, B))
        cs = plt.contour(X, Y, P, levels=[level0])
        for seg in cs.allsegs[0]:
            if len(seg) > 10:
                divide.append(thin(seg))
        plt.clf()
    levels = [level0 + d for d in (-4.0, -3.2, -2.4, -1.7, -1.1, -0.6, -0.25, 0.25, 0.6, 1.1, 1.7, 2.4)]
    cs = plt.contour(X, Y, P, levels=sorted(levels))
    lines = [thin(seg) for segs in cs.allsegs for seg in segs if len(seg) > 10]
    plt.clf()
    stag = ([[float(np.cos(t)), float(np.sin(t))] for t in (-np.arcsin(B), np.pi + np.arcsin(B))]
            if B < 1 else [[0.0, -1.0]] if B == 1 else [[0.0, float(-(B + np.sqrt(B * B - 1)))]])
    out[f"{B:.1f}"] = {"lines": lines, "divide": divide, "stag": stag}

with open("cylinder-circulation.json", "w") as f:
    json.dump(out, f)
print({k: (len(v["lines"]), len(v["divide"])) for k, v in out.items()})
