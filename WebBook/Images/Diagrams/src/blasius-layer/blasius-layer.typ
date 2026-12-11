// Boundary layer on a flat plate (inviscid-flows, fig-blasius-layer).
// A uniform stream U meets a thin plate edge-on at the leading edge. The
// velocity profile u(y) = U f'(chi) (Blasius, blasius-layer.py) is drawn at
// two stations; the edge of the layer delta(x), where u = 0.99 U, grows as
// x^(1/2) (dashed). Thickness exaggerated.
// Single column (90 mm).
//
// Build:  pixi run figures blasius-layer   (runs blasius-layer.py first)

#import "../primerfig.typ": *
#show: fig-setup
#let data = json("blasius-layer.json")

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let x0 = 12.0                     // leading edge
  let xe = 86.0                     // end of drawing
  let L = 14.0                      // mm for speed U
  let D(x) = 17.0 * calc.sqrt(calc.max(x - x0, 0) / 66)   // delta(x), mm
  let chi99 = data.chi99

  // plate
  rect((x0, -1.6), (xe, 0), fill: solid-tint, stroke: none)
  line((x0, 0), (xe, 0), stroke: s-boundary)
  line((x0, -1.6), (xe, -1.6), stroke: s-construct)
  line((x0, -1.6), (x0, 0), stroke: s-boundary)

  // free stream
  for yy in (4.0, 11.0, 18.0, 25.0) {
    line((0, yy), (8, yy), ..a-velocity)
  }
  content((4, 25.5), anchor: "south", $U$)

  // edge of the boundary layer
  let xs = range(0, 75).map(i => x0 + i * (xe - x0) / 74)
  line(..xs.map(x => (x, D(x))), stroke: s-hidden)
  content((xe - 1, D(xe) + 1), anchor: "south-east", $delta(x)$)

  // profiles at two stations
  for xp in (32.0, 64.0) {
    let d = D(xp)
    let Y(chi) = chi / chi99 * d
    line((xp, 0), (xp, 25), stroke: s-construct)
    let pts = data.profile.map(p => (xp + L * p.at(1), Y(p.at(0))))
    line(..pts, (xp + L, 25), stroke: s-interface)
    for f in (0.15, 0.35, 0.6, 0.9) {
      let chi = f * chi99
      let up = data.profile.find(p => p.at(0) >= chi).at(1)
      if up * L > 1.5 { line((xp, Y(chi)), (xp + L * up, Y(chi)), ..a-velocity) }
    }
    line((xp, 20), (xp + L, 20), ..a-velocity)
  }
  content((64 + L + 1, 4), anchor: "west", $u(y)$)

  // axes labels
  line((x0, -5), (x0 + 10, -5), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  content((x0 + 11, -5), anchor: "west", $x$)
  content((x0 - 1, -1), anchor: "east", [leading edge])
})
