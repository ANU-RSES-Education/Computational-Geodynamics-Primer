// A fixed volume with flow through it (slides: fem-introduction, the
// conservation template). The volume Omega of volume-element, with surface
// Gamma and an outward surface element d Gamma, and streamlines of the
// velocity u passing through it: the quantity is carried across Gamma by the
// flow as well as by the flux F.
// Single column (90 mm).
//
// Build:  pixi run figures conservation-template

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let ring = ((0, 12), (7, 25), (20, 30), (34, 27), (47, 33), (59, 27), (57, 12), (44, 4), (26, 0), (10, 2))
  catmull(..ring, close: true, fill: fluid-tint, stroke: none)

  // streamlines of u, through the volume, under its boundary
  let sl = (paint: velocity, thickness: w-construct)
  for (k, y) in (5, 14, 23).enumerate() {
    bezier((-12, y - 3), (74, y + 5), (18, y - 9), (42, y + 10),
           stroke: sl, mark: (end: "stealth", fill: velocity, scale: 0.5))
  }
  content((75, 19), anchor: "west", text(fill: velocity, $bold(u)$))

  catmull(..ring, close: true, stroke: s-boundary)

  // surface element at (20, 30): tangent from the neighbouring points
  let p = (20, 30)
  let t = (34 - 7, 27 - 25)
  let tl = calc.sqrt(t.at(0) * t.at(0) + t.at(1) * t.at(1))
  let tu = (t.at(0) / tl, t.at(1) / tl)
  let nu = (-tu.at(1), tu.at(0))                // outward normal
  let a = (p.at(0) - 3.5 * tu.at(0), p.at(1) - 3.5 * tu.at(1))
  let b = (p.at(0) + 3.5 * tu.at(0), p.at(1) + 3.5 * tu.at(1))
  line(a, b, stroke: (paint: ink, thickness: 2pt))
  line(p, (p.at(0) + 11 * nu.at(0), p.at(1) + 11 * nu.at(1)), stroke: (paint: ink, thickness: w-interface),
       mark: (end: "stealth", fill: ink, scale: 0.6))
  content((p.at(0) + 11 * nu.at(0) + 1.5, p.at(1) + 11 * nu.at(1)), anchor: "west", $bold(d)bold(Gamma)$)

  flabel((30, 10), $Omega$)
  content((4, 25), anchor: "south-east", $Gamma$)
})
