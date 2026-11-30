// Finite differences for steady heat in a bar (slides: fem-introduction).
// The bar 0 < x < 1, heated uniformly at rate f (arrows), insulated at x = 0
// and held at u = 0 at x = 1 (hatched contact). Nodes every h = 1/4: the
// unknowns u_0 .. u_3 (filled) and the fixed value u_4 = 0 (open). The
// three-point stencil for d2u/dx2 at node i is shaded over nodes i-1, i, i+1,
// with its weights 1, -2, 1 (divided by h^2). The insulated end is imposed by
// a mirror node u_(-1) = u_1 outside the bar (thin outline, dashed link).
// Single column (90 mm).
//
// Build:  pixi run figures fd-bar-stencil

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let (L, h) = (60, 15)               // bar length and node spacing (mm)
  let (y0, y1) = (14, 22)             // bar faces
  let yc = (y0 + y1) / 2
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7.5pt, body))

  // the stencil around node i = 2, behind everything
  rect((h - 9, y0 - 15), (3 * h + 9, y1 + 0.8), fill: emphasis-tint, stroke: none, radius: 1.5)

  // the bar
  rect((0, y0), (L, y1), fill: solid-tint, stroke: none)
  line((0, y0), (L, y0), stroke: s-interface)
  line((0, y1), (L, y1), stroke: s-interface)
  line((0, y0), (0, y1), stroke: s-boundary)
  line((L, y0), (L, y1), stroke: s-boundary)
  for k in range(4) {                 // held at u = 0: hatched contact outside x = 1
    let y = y0 + 0.6 + k * 2.1
    line((L, y), (L + 2, y + 2), stroke: s-construct)
  }
  small((L + 3, y1 + 1), $u = 0$, anchor: "south-west")
  small((-1, y1 + 1), [insulated], anchor: "south-east")

  // uniform heating
  for x in (8, 19, 30, 41, 52) { line((x, y1 + 8), (x, y1 + 1), ..a-energy) }
  small((56, y1 + 6), $f$, anchor: "west")

  // nodes
  let xs = range(5).map(i => i * h)
  for i in range(4) { circle((xs.at(i), yc), radius: 1.1, fill: ink, stroke: none) }
  circle((L, yc), radius: 1.1, fill: paper, stroke: s-interface)
  circle((-h, yc), radius: 1.1, fill: paper, stroke: s-construct)
  line((-h + 1.5, yc), (-1.5, yc), stroke: (paint: ink, thickness: w-construct, dash: "dashed"))
  for i in range(4) { small((xs.at(i), y0 - 1.5), $u_#i$, anchor: "north") }
  small((L, y0 - 1.5), $u_4$, anchor: "north")
  small((-h, y0 - 1.5), $u_(-1) = u_1$, anchor: "north")

  // stencil labels and weights
  for (k, lab, w) in ((1, $i - 1$, $1$), (2, $i$, $-2$), (3, $i + 1$, $1$)) {
    small((xs.at(k), y0 - 5.5), text(fill: accent, lab), anchor: "north")
  }
  small((2 * h, y0 - 9.8), text(fill: accent, $(u_(i+1) - 2 u_i + u_(i-1)) \/ h^2$), anchor: "north")

  // spacing
  line((0, y0 - 18), (h, y0 - 18), ..a-dimension)
  small((h / 2, y0 - 19), $h$, anchor: "north")
  small((0, y1 + 1), $x = 0$, anchor: "south-west")
  small((L, y1 + 1), $x = 1$, anchor: "south-east")
})
