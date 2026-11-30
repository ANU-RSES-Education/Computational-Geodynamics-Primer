// A derivative and its finite-difference estimate (slides: fem-introduction).
// The curve T(x) = 0.25 + 0.55 sin(1.3 x) on 0 < x < 2. At x0 the tangent
// (dashed) has the slope dT/dx; the chord to x0 + h (solid, accent) has the
// slope (T(x0 + h) - T(x0)) / h. The derivative is the limit h -> 0; a
// finite-difference method keeps h finite.
// Single column (90 mm).
//
// Build:  pixi run figures fd-secant

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let (W, H) = (34, 40)              // mm per unit in x and in T
  let T(x) = 0.25 + 0.55 * calc.sin(1.3 * x * 1rad)
  let dT(x) = 0.55 * 1.3 * calc.cos(1.3 * x * 1rad)
  let P(x, y) = (x * W, y * H)
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7.5pt, body))
  let (x0, h) = (0.35, 0.75)

  // axes
  line(P(0, 0), P(2.1, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  line(P(0, 0), P(0, 1.0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  small((2.1 * W + 1, 0), $x$, anchor: "west")
  small((0, 1.0 * H + 1), $T$, anchor: "south")

  // the curve
  line(..range(0, 101).map(j => { let x = 2 * j / 100; P(x, T(x)) }), stroke: s-interface)
  small(P(1.75, T(1.75) + 0.04), $T(x)$, anchor: "south-west")

  // tangent at x0 and chord to x0 + h
  let tan(x) = T(x0) + dT(x0) * (x - x0)
  line(P(0.05, tan(0.05)), P(1.0, tan(1.0)), stroke: s-hidden)
  let x1 = x0 + h
  let sec(x) = T(x0) + (T(x1) - T(x0)) / h * (x - x0)
  line(P(0.15, sec(0.15)), P(1.3, sec(1.3)), stroke: (paint: accent, thickness: w-interface))
  for x in (x0, x1) {
    circle(P(x, T(x)), radius: 0.8, fill: accent, stroke: none)
    line(P(x, 0), P(x, T(x)), stroke: (paint: mesh-grey, thickness: w-mesh, dash: "dotted"))
  }
  small(P(1.0, tan(1.0)), $d T \/ d x$, anchor: "south-west")
  small(P(1.3, sec(1.3)), text(fill: accent, $(T(x + h) - T(x)) \/ h$), anchor: "west")

  // the step h
  line(P(x0, -0.08), P(x1, -0.08), ..a-dimension)
  small(P(x0, -0.02), $x$, anchor: "south-east")
  small(P(x0 + h / 2, -0.11), $h$, anchor: "north")
})
