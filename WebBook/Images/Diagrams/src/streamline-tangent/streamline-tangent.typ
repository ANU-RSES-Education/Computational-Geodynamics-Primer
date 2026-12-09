// A streamline is tangent to the velocity (navier-stokes, fig-streamline-tangent).
// A curved streamline through P and a nearby point Q; the velocity v at P is
// tangent to the curve, and the step dx from P to Q lies along it.
// Single column (90 mm).
//
// Build:  pixi run figures streamline-tangent

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  // the streamline y = f(x)
  let f(x) = 9 * calc.sin((x - 4) / 38 * calc.pi * 0.9) + 0.004 * x * x
  let df(x) = (f(x + 0.01) - f(x - 0.01)) / 0.02
  let xs = range(0, 61).map(i => i * 1.0)
  line(..xs.map(x => (x, f(x))), stroke: s-interface)
  // direction of flow on the curve
  line((36, f(36)), (39, f(39)), stroke: s-interface, mark: (end: "stealth", fill: ink, scale: 0.55))

  let xp = 14.0
  let xq = 24.0
  let P = (xp, f(xp))
  let Q = (xq, f(xq))
  // velocity at P, tangent to the curve
  let t = (1, df(xp))
  let tl = calc.sqrt(1 + df(xp) * df(xp))
  let vl = 20.0
  line(P, (xp + vl / tl, f(xp) + vl * df(xp) / tl), ..a-velocity)
  content((xp + vl / tl + 1, f(xp) + vl * df(xp) / tl), anchor: "west", $bold(v)$)

  circle(P, radius: 0.9, fill: ink, stroke: none)
  circle(Q, radius: 0.9, fill: ink, stroke: none)
  content((xp - 1.5, f(xp) + 0.5), anchor: "south-east", $P$)
  content((xq + 1.2, f(xq) - 1.2), anchor: "north-west", $Q$)
  content(((xp + xq) / 2 + 1, (f(xp) + f(xq)) / 2 - 2.0), anchor: "north", $d bold(x)$)
  content((60, f(60) - 2), anchor: "north-east", [streamline])
})
