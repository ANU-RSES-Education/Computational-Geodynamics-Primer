"""Grain pack for the porous-medium schematic (porous-medium.typ).

Random non-overlapping grains (seeded, so the figure is reproducible) inside a
40 mm square. Writes porous-medium.json: a list of [x, y, r] in mm.
"""
import json
import random

random.seed(7)
W, gap = 40.0, 0.7
grains = []
for _ in range(20000):
    r = random.uniform(2.0, 4.2)
    x = random.uniform(r + 0.4, W - r - 0.4)
    y = random.uniform(r + 0.4, W - r - 0.4)
    if all((x - a) ** 2 + (y - b) ** 2 > (r + c + gap) ** 2 for a, b, c in grains):
        grains.append((x, y, r))
with open("porous-medium.json", "w") as f:
    json.dump([[round(a, 2), round(b, 2), round(c, 2)] for a, b, c in grains], f)
print(len(grains), "grains")
