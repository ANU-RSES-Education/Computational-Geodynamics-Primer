"""Gardner wetting front (wetting-front.typ).

With K = Ks e^(alpha psi) and theta = theta_r + (theta_s - theta_r) e^(alpha psi),
u = e^(alpha psi) obeys u_t = D u_zz - V u_z (z depth), D = Ks/(alpha dtheta),
V = Ks/dtheta. In Z = alpha z and T = alpha V t this is u_T = u_ZZ - u_Z, free
of parameters. Ogata-Banks solution for u = u_wet at Z = 0, u = u_dry at T = 0:
u = u_dry + (u_wet - u_dry) H, H = [erfc((Z-T)/2sqrt(T)) + e^Z erfc((Z+T)/2sqrt(T))]/2.
Here u_wet = 1 (saturated surface) and alpha psi_dry = -5. Writes
wetting-front.json: profiles of u against Z for several T.
"""
import json
import math

u_dry, u_wet = math.exp(-5.0), 1.0
out = {"u_dry": u_dry, "profiles": {}}
for T in (1.0, 4.0, 10.0):
    pts = []
    for i in range(0, 321):
        Z = i * 16.0 / 320
        s = 2 * math.sqrt(T)
        H = 0.5 * (math.erfc((Z - T) / s) + math.exp(Z) * math.erfc((Z + T) / s))
        pts.append([round(u_dry + (u_wet - u_dry) * H, 4), round(Z, 3)])
    out["profiles"][f"{T:g}"] = pts
with open("wetting-front.json", "w") as f:
    json.dump(out, f)
print("ok")
