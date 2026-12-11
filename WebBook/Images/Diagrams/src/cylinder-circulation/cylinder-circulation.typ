// Uniform flow past a cylinder with clockwise circulation
// (inviscid-flows, fig-cylinder-circulation).
// Three panels, B = kappa / (4 pi U a) = 0.5, 1, 1.5 (cylinder-circulation.py).
// Streamlines thin; dividing streamlines (through the stagnation points)
// heavier; stagnation points as dots. The stream comes from the left at
// speed U; the circulation is clockwise.
// Double column (183 mm).
//
// Build:  pixi run figures cylinder-circulation   (runs the .py first)

#import "../primerfig.typ": *
#show: fig-setup
#let data = json("cylinder-circulation.json")

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let s = 9.5                        // mm per cylinder radius
  let gap = 62                       // panel spacing, mm
  let panels = (("0.5", $B = 1 slash 2$), ("1.0", $B = 1$), ("1.5", $B = 3 slash 2$))
  for (i, (key, lab)) in panels.enumerate() {
    let ox = i * gap
    let P(p) = (ox + p.at(0) * s, p.at(1) * s)
    let d = data.at(key)
    for l in d.lines { line(..l.map(P), stroke: s-construct) }
    for l in d.divide { line(..l.map(P), stroke: s-interface) }
    circle((ox, 0), radius: s, fill: solid-tint, stroke: s-boundary)
    // clockwise circulation
    arc((ox, 0), start: 140deg, stop: 40deg, radius: 0.55 * s, anchor: "origin",
      stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.45))
    content((ox, -0.2 * s), $kappa$)
    for p in d.stag { circle(P(p), radius: 0.9, fill: ink, stroke: none) }
    content((ox, 2.6 * s + 3), anchor: "south", box(height: 3.5mm, align(bottom, lab)))
  }
  // free stream, first panel only
  for yy in (-1.9, -0.5, 0.9, 2.1) {
    line((-4.0 * s, yy * s), (-3.2 * s, yy * s), ..a-velocity)
  }
  content((-3.6 * s, 2.0 * s + 1.5), anchor: "south", $U$)
})
