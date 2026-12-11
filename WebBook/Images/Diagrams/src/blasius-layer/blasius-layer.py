"""Blasius boundary-layer profile.

Solves f''' + f f'' = 0, f(0) = f'(0) = 0, f'(inf) = 1 by shooting on f''(0)
(RK4), with chi = y (U / 2 nu x)^(1/2) and u / U = f'(chi). Writes
blasius-layer.json: the profile [chi, f'] and chi99, where f' = 0.99.
"""
import json
import numpy as np


def rhs(s):
    f, fp, fpp = s
    return np.array([fp, fpp, -f * fpp])


def shoot(c, chimax=10.0, h=0.005):
    s = np.array([0.0, 0.0, c])
    out = [(0.0, 0.0)]
    for i in range(int(chimax / h)):
        k1 = rhs(s); k2 = rhs(s + h / 2 * k1); k3 = rhs(s + h / 2 * k2); k4 = rhs(s + h * k3)
        s = s + h / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        out.append(((i + 1) * h, s[1]))
    return s[1], out


lo, hi = 0.3, 0.6
for _ in range(60):
    mid = 0.5 * (lo + hi)
    if shoot(mid)[0] > 1:
        hi = mid
    else:
        lo = mid
c = 0.5 * (lo + hi)
_, prof = shoot(c)
chi99 = next(chi for chi, fp in prof if fp >= 0.99)
prof = [[round(chi, 3), round(fp, 4)] for chi, fp in prof[::20] if chi <= 4.5]
with open("blasius-layer.json", "w") as f:
    json.dump({"fpp0": c, "chi99": chi99, "profile": prof}, f)
print(f"f''(0) = {c:.5f}, chi99 = {chi99:.3f}, delta99 = {chi99 * 2**0.5:.3f} (nu x / U)^1/2")
