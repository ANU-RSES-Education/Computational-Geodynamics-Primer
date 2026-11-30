// A first finite element solution (slides: fem-introduction).
// Steady conduction with uniform heating, u'' + f = 0 on 0 < x < 1, with
// f = 1, an insulated end u'(0) = 0 and a fixed end u(1) = 0. The exact
// solution is u = (1 - x^2) / 2 (dashed). The finite element solution u^h with
// n linear elements (solid) is computed here: the element matrices are
// assembled into K d = F, which is tridiagonal, and solved by elimination.
// In 1D the nodal values are exact; between nodes u^h is the chord.
// Single column (90 mm).
//
// Build:  pixi run figures fem-1d-example

#import "../primerfig.typ": *
#show: fig-setup

// --- the finite element problem ------------------------------------------
#let n = 4                        // elements
#let h = 1 / n
#let f = 1
// unknowns d_0 .. d_(n-1) at x = 0, h, ..; u(1) = 0 is imposed, not solved for
#let diag = range(n).map(A => if A == 0 { 1 / h } else { 2 / h })
#let off = -1 / h                 // K_(A, A+1) = K_(A+1, A)
#let F = range(n).map(A => if A == 0 { f * h / 2 } else { f * h })
// forward elimination and back substitution (Thomas algorithm)
#let (b, r) = (diag, F)
#for A in range(1, n) {
  let m = off / b.at(A - 1)
  b.at(A) = b.at(A) - m * off
  r.at(A) = r.at(A) - m * r.at(A - 1)
}
#let d = range(n).map(_ => 0.0)
#for A in range(n - 1, -1, step: -1) {
  let above = if A == n - 1 { 0 } else { off * d.at(A + 1) }
  d.at(A) = (r.at(A) - above) / b.at(A)
}
#let nodal = d + (0.0,)           // append the fixed value at x = 1

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let (W, H) = (70, 64)           // x axis 0..1, u axis 0..0.5
  let P(x, u) = (x * W, u * 2 * H)
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7.5pt, body))

  // axes
  line(P(0, 0), P(1.08, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  line(P(0, 0), P(0, 0.58), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  small((1.08 * W + 1, 0), $x$, anchor: "west")
  small((0, 0.58 * 2 * H + 1), $u$, anchor: "south")
  for x in (0, 1) { small((x * W, -1.5), str(x), anchor: "north") }
  for u in (0.25, 0.5) {
    line(P(0, u), (-1, u * 2 * H), stroke: s-construct)
    small((-1.5, u * 2 * H), str(u), anchor: "east")
  }

  // elements along the axis
  for A in range(n + 1) { line(P(A * h, 0), (A * h * W, 1.2), stroke: s-construct) }
  for e in range(n) { small(((e + 0.5) * h * W, 1.5), $e_#(e + 1)$, anchor: "south") }

  // exact solution and the finite element solution
  let exact = range(0, 101).map(j => { let x = j / 100; P(x, (1 - x * x) / 2) })
  line(..exact, stroke: s-hidden)
  line(..range(n + 1).map(A => P(A * h, nodal.at(A))), stroke: (paint: accent, thickness: w-interface))
  for A in range(n + 1) { circle(P(A * h, nodal.at(A)), radius: 0.8, fill: accent, stroke: none) }

  // direct labels
  small(P(0.65, 0.31), $u = (1 - x^2) \/ 2$, anchor: "west")
  small(P(0.36, 0.41), text(fill: accent, $u^h$), anchor: "north-east")
})
