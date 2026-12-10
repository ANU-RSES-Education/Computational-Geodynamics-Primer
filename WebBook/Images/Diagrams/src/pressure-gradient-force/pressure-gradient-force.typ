// Pressure force on a thin cylinder of fluid (navier-stokes, fig-pressure-gradient).
// A cylinder of length delta s and cross-section A along the direction s.
// Pressure p pushes on the left end, p + delta p on the right end; the curved
// wall contributes nothing along s. Net force -(dp/ds) A delta s.
// The near (left) end face is unshaded; the side wall is shaded, and the far
// (right) end is behind it, its hidden half dashed.
// Single column (90 mm).
//
// Build:  pixi run figures pressure-gradient-force

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let L = 44.0
  let r = 6.0
  let a = 2.2                                    // half-width of the end ellipses
  // side wall, shaded, including the part that wraps round the far end
  rect((0, -r), (L, r), fill: fluid-tint, stroke: none)
  circle((L, 0), radius: (a, r), fill: fluid-tint, stroke: none)
  line((0, r), (L, r), stroke: s-boundary)
  line((0, -r), (L, -r), stroke: s-boundary)
  // left end: the face we look at, unshaded
  circle((0, 0), radius: (a, r), fill: paper, stroke: s-boundary)
  // right end: front half solid, back half dashed
  arc((L, 0), start: -90deg, stop: 90deg, radius: (a, r), anchor: "origin", stroke: s-boundary)
  arc((L, 0), start: 90deg, stop: 270deg, radius: (a, r), anchor: "origin", stroke: s-hidden)

  // the direction s, along the axis
  line((L + a + 13, 0), (L + a + 20, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.5))
  content((L + a + 21, 0), anchor: "west", $s$)

  // pressure forces on the ends, pushing inward
  line((-13, 0), (-a - 0.6, 0), ..a-force)
  line((L + a + 11, 0), (L + a + 0.6, 0), ..a-force)
  content((-8, 1.6), anchor: "south", $p A$)
  content((L + a + 3, 2.4), anchor: "south-west", $(p + delta p) A$)

  content((L / 2, 0), $A$)
  // length
  line((0, -r - 4), (L, -r - 4), ..a-dimension)
  content((L / 2, -r - 5), anchor: "north", $delta s$)
})
