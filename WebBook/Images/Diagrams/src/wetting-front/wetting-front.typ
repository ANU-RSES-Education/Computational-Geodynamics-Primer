// A wetting front in Gardner soil (porous-flow, fig-wetting-front).
// Effective saturation u = (theta - theta_r)/(theta_s - theta_r) = e^(alpha psi)
// against scaled depth Z = alpha z, at scaled times T = alpha V t = 1, 4, 10,
// after the surface of a dry column (alpha psi = -5) is saturated at T = 0
// (wetting-front.py). The front moves down at speed V and spreads as T^(1/2).
// The initial state, u = e^(-5) = 0.007, lies on the axis and is not drawn.
// Single column (90 mm).
//
// Build:  pixi run figures wetting-front   (runs wetting-front.py first)

#import "../primerfig.typ": *
#show: fig-setup
#let data = json("wetting-front.json")

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let sx = 48.0                // mm for u = 1
  let sz = 3.4                 // mm per unit Z (downward)
  let Zmax = 16.0
  let P(u, Z) = (u * sx, -Z * sz)
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7pt, body))

  // ground surface and axes
  line(P(0, 0), P(1.15, 0), stroke: s-boundary)
  line(P(0, 0), P(0, Zmax + 0.8), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  for (u, lab) in ((0, $0$), (0.5, $0.5$), (1, $1$)) {
    line(P(u, 0), (u * sx, 1), stroke: s-construct)
    small((u * sx, 1.5), lab, anchor: "south")
  }
  content(P(1.17, 0), anchor: "west", $u$)
  for Z in (0, 5, 10, 15) {
    line(P(0, Z), (-1, -Z * sz), stroke: s-construct)
    small((-1.5, -Z * sz), str(Z), anchor: "east")
  }
  content(P(0, Zmax + 1.2), anchor: "north", $alpha z$)

  // profiles
  for (T, Zl) in (("1", 3.3), ("4", 7.6), ("10", 13.6)) {
    let pts = data.profiles.at(T)
    line(..pts.map(p => P(p.at(0), p.at(1))), stroke: s-interface)
    let p = pts.find(q => q.at(1) >= Zl)
    small((p.at(0) * sx + 2.5, -Zl * sz), $T = #T$, anchor: "west")
  }
  // direction of travel
  line(P(0.85, 11.5), P(0.85, 14.5), ..a-velocity)
  small(P(0.88, 13), $V$, anchor: "west")
})
