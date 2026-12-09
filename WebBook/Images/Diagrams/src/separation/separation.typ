// Boundary-layer separation (inviscid-flows, fig-separation).
// Flow along a wall into a rising pressure (adverse pressure gradient: the
// force -dp/dx points upstream). Profiles (Pohlhausen polynomials,
// u/U = 2e - 2e^3 + e^4 + (Lambda/6) e (1-e)^3, e = y/delta) at three
// stations: attached (Lambda = 0), zero shear at the wall at the separation
// point S (Lambda = -12), reversed flow near the wall (Lambda = -28, beyond the range of the polynomials, drawn for its shape). The
// dividing streamline leaves the wall at S; beneath it the fluid recirculates.
// Single column (90 mm).
//
// Build:  pixi run figures separation

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let L = 13.0                       // mm for speed U
  let prof(e, lam) = 2 * e - 2 * calc.pow(e, 3) + calc.pow(e, 4) + lam / 6 * e * calc.pow(1 - e, 3)

  // wall
  rect((0, -1.6), (88, 0), fill: solid-tint, stroke: none)
  line((0, 0), (88, 0), stroke: s-boundary)

  // stations: x, delta, Lambda
  let st = ((8.0, 8.0, 0), (38.0, 11.0, -12), (66.0, 15.0, -28))
  for (xp, d, lam) in st {
    line((xp, 0), (xp, d + 4), stroke: s-construct)
    let es = range(0, 41).map(i => i / 40)
    line(..es.map(e => (xp + L * prof(e, lam), e * d)), (xp + L, d + 4), stroke: s-interface)
    for e in (0.1, 0.3, 0.55, 0.85) {
      let u = prof(e, lam) * L
      if calc.abs(u) > 1.0 { line((xp, e * d), (xp + u, e * d), ..a-velocity) }
    }
  }

  // dividing streamline from S and the recirculating region beneath it
  let S = (38.0, 0)
  bezier(S, (88, 9.5), (46, 2.0), (66, 7.5), stroke: s-interface)
  bezier((83, 2.2), (55, 1.6), (72, 4.8), (62, 3.4), stroke: s-construct,
    mark: (end: "stealth", fill: ink, scale: 0.4))
  circle(S, radius: 0.9, fill: ink, stroke: none)
  content((S.at(0) - 1, -1.2), anchor: "north-east", $S$)

  // adverse pressure gradient: the pressure force points upstream
  line((60, 25), (44, 25), ..a-force)
  content((52, 26.5), anchor: "south", $-partial p slash partial x$)
})
