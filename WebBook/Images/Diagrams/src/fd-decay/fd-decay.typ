// Radioactive decay stepped through time (slides: fem-introduction).
// dN/dt = -lambda N with N(0) = 1. The exact solution exp(-lambda t) is
// dashed. The finite-difference (forward Euler) steps
//     N_(n+1) = (1 - lambda Delta t) N_n
// are computed here for lambda Delta t = 0.25, which follows the curve, and
// lambda Delta t = 1.5, which overshoots zero and oscillates as it decays.
// (Beyond lambda Delta t = 2 the oscillation grows without bound.)
// Single column (90 mm).
//
// Build:  pixi run figures fd-decay

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let (W, H) = (12, 42)              // mm per unit of lambda t and of N
  let tmax = 6
  let P(t, n) = (t * W, n * H)
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7.5pt, body))
  let euler(r) = range(0, int(tmax / r) + 1).map(k => (k * r, calc.pow(1 - r, k)))

  // axes
  line(P(0, 0), P(tmax + 0.4, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  line(P(0, -0.6), P(0, 1.15), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  small(P(tmax + 0.4, 0) , $lambda t$, anchor: "west")
  small(P(0, 1.15), $N$, anchor: "south")
  for n in (-0.5, 0.5, 1) {
    line(P(0, n), (-1, n * H), stroke: s-construct)
    small((-1.5, n * H), str(n), anchor: "east")
  }
  for t in (2, 4, 6) {
    line(P(t, 0), (t * W, -1), stroke: s-construct)
    small((t * W, -1.5), str(t), anchor: "north")
  }

  // exact solution
  line(..range(0, 121).map(j => { let t = tmax * j / 120; P(t, calc.exp(-t)) }), stroke: s-hidden)
  small(P(0.9, calc.exp(-0.9) + 0.05), $e^(-lambda t)$, anchor: "south-west")

  // small steps: close to the curve. Blue against the accent of the large
  // steps (neither colour is physical here); the weights and dot sizes differ
  // too, so the two read apart in grayscale.
  let a = euler(0.25)
  line(..a.map(p => P(..p)), stroke: (paint: material-a, thickness: w-construct))
  for p in a { circle(P(..p), radius: 0.5, fill: material-a, stroke: none) }
  small(P(4.9, 0.1), text(fill: material-a, $lambda Delta t = 0.25$), anchor: "south")

  // large steps: overshoot and oscillate
  let b = euler(1.5)
  line(..b.map(p => P(..p)), stroke: (paint: accent, thickness: w-interface))
  for p in b { circle(P(..p), radius: 0.8, fill: accent, stroke: none) }
  small(P(1.65, -0.5), text(fill: accent, $lambda Delta t = 1.5$), anchor: "west")
})
