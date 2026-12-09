// Steady flow through a constriction (navier-stokes, fig-streamlines-constriction).
// Channel half-width W(x) = 1 - 0.45 exp(-x^2/1.4); the streamlines divide the
// flow into equal fractions of the width (y = c W(x)), which is exact for a
// flow whose speed is uniform across the channel. Speed ~ 1/W, so the arrows
// are longer in the narrows.
// Single column (90 mm).
//
// Build:  pixi run figures streamlines-constriction

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let s = 10                                       // mm per unit
  let W(x) = 1 - 0.45 * calc.exp(-x * x / 1.4)
  let xs = range(0, 81).map(i => -4 + i * 0.1)
  let curve(c) = xs.map(x => (x * s, c * W(x) * s))

  // walls, with the solid outside them
  let wall(sign) = {
    let pts = xs.map(x => (x * s, sign * W(x) * s))
    let outer = (pts.last().at(0), sign * 1.35 * s)
    let outer0 = (pts.first().at(0), sign * 1.35 * s)
    line(..pts, outer, outer0, close: true, fill: solid-tint, stroke: none)
    line(..pts, stroke: s-boundary)
  }
  wall(1); wall(-1)

  // streamlines
  for c in (-0.6, -0.2, 0.2, 0.6) { line(..curve(c), stroke: s-construct) }

  // velocity arrows, length proportional to the speed 1/W, between streamlines
  let base = 4.2
  for x in (-3.2, 0, 3.2) {
    let len = base / W(x)
    for c in (-0.4, 0, 0.4) {
      let y = c * W(x) * s
      line((x * s - len / 2, y), (x * s + len / 2, y), ..a-velocity)
    }
  }
})
