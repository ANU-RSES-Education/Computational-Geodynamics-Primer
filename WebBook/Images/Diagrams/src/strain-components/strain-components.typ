// The parts of a displacement gradient (elasticity, fig-strain-components).
// A square of side L (dashed) deforms three ways: (a) a normal strain
// stretches it along x; (b) a shear strain turns each edge towards the other
// by the angle eps_xy, so the right angle closes by 2 eps_xy; (c) a rigid
// rotation turns it without changing any length or angle. Deformations are
// exaggerated. Double column (183 mm).
//
// Build:  pixi run figures strain-components

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let L = 30.0
  let e = 0.22                  // exaggerated strain / angle
  let gap = 62.0
  let undeformed(x0) = rect((x0, 0), (x0 + L, L), stroke: s-hidden)
  let panel(x0, lab) = content((x0 - 2, L + 10), anchor: "west", text(9pt, weight: "bold", lab))

  // (a) normal strain
  let x0 = 0.0
  line((x0, 0), (x0 + L * (1 + e), 0), (x0 + L * (1 + e), L), (x0, L), close: true,
    fill: solid-tint, stroke: s-boundary)
  undeformed(x0)
  line((x0 + L, L / 2), (x0 + L * (1 + e), L / 2), ..a-dimension)
  content((x0 + L * (1 + e) + 1.5, L / 2), anchor: "west", $epsilon_(x x) L$)
  line((x0, -4), (x0 + L, -4), ..a-dimension)
  content((x0 + L / 2, -5), anchor: "north", $L$)
  panel(x0, [(a)])

  // (b) shear strain
  let x0 = gap
  let p0 = (x0, 0)
  let p1 = (x0 + L, e * L)
  let p3 = (x0 + e * L, L)
  let p2 = (x0 + L + e * L, L + e * L)
  line(p0, p1, p2, p3, close: true, fill: solid-tint, stroke: s-boundary)
  undeformed(x0)
  arc((x0, 0), start: 0deg, stop: e * 1rad, radius: 14, anchor: "origin", stroke: s-construct)
  content((x0 + 15, -1.5), anchor: "north", $epsilon_(x y)$)
  arc((x0, 0), start: 90deg - e * 1rad, stop: 90deg, radius: 14, anchor: "origin", stroke: s-construct)
  content((x0 - 1.5, 13), anchor: "east", $epsilon_(x y)$)
  panel(x0, [(b)])

  // (c) rigid rotation
  let x0 = 2 * gap + 6
  let th = e
  let R(x, y) = (x0 + x * calc.cos(th * 1rad) - y * calc.sin(th * 1rad), x * calc.sin(th * 1rad) + y * calc.cos(th * 1rad))
  line(R(0, 0), R(L, 0), R(L, L), R(0, L), close: true, fill: solid-tint, stroke: s-boundary)
  undeformed(x0)
  arc((x0, 0), start: 0deg, stop: th * 1rad, radius: 14, anchor: "origin", stroke: s-construct)
  content((x0 + 15, -1.5), anchor: "north", $theta$)
  panel(x0, [(c)])
})
