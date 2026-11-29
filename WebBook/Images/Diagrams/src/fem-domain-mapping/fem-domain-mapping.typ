// Discretising a domain and the element mapping (fem-practice, fig-domain-decomp).
// The domain Omega comes first: its boundary Gamma is a smooth closed curve,
//   x = c_x + a cos t,  y = c_y + b sin t + e cos 2t,
// drawn exactly. Mesh nodes are then placed on Gamma at chosen parameter values
// t, and the interior nodes are blended from the boundary ones (transfinite
// interpolation), as a structured mesher would. The 4 x 3 elements have straight
// edges, so the slivers between each boundary edge and Gamma are the
// discretisation error of the boundary. One element is shaded as the image of
// the reference square in (xi, eta) under the change of variables x(xi, eta).
// Single column (90 mm).
//
// Build:  pixi run figures fem-domain-mapping

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  // the domain boundary Gamma(t), t in degrees
  let (cx, cy, a, b, e) = (32, 24, 31, 21, 2.5)
  let G(t) = (cx + a * calc.cos(t * 1deg), cy + b * calc.sin(t * 1deg) + e * calc.cos(2 * t * 1deg))

  // the domain, drawn first and exactly
  let ring = range(0, 361, step: 3).map(G)
  line(..ring, close: true, fill: solid-tint, stroke: none)

  // nodes v(i, j), i = 0..4 across, j = 0..3 up; boundary nodes sit on Gamma
  let (ni, nj) = (4, 3)
  let top = (146, 118, 90, 62, 34).map(G)
  let bottom = (-146, -118, -90, -62, -34).map(G)
  let left = (G(-146), G(-168), G(168), G(146))
  let right = (G(-34), G(-12), G(12), G(34))
  let lerp(p, q, s) = (p.at(0) * (1 - s) + q.at(0) * s, p.at(1) * (1 - s) + q.at(1) * s)
  let v(i, j) = {
    if j == 0 { return bottom.at(i) }
    if j == nj { return top.at(i) }
    if i == 0 { return left.at(j) }
    if i == ni { return right.at(j) }
    // transfinite (Coons) blend of the four boundary sides
    let (u, w) = (i / ni, j / nj)
    let p = lerp(bottom.at(i), top.at(i), w)
    let q = lerp(left.at(j), right.at(j), u)
    let c = lerp(lerp(bottom.at(0), bottom.at(ni), u), lerp(top.at(0), top.at(ni), u), w)
    (p.at(0) + q.at(0) - c.at(0), p.at(1) + q.at(1) - c.at(1))
  }

  // elements, numbered row by row from the top left
  let quads = ()
  for j in range(nj - 1, -1, step: -1) {
    for i in range(ni) { quads.push((v(i, j), v(i + 1, j), v(i + 1, j + 1), v(i, j + 1))) }
  }
  let mapped = 5                        // the element shaded as the image of the reference square
  line(..quads.at(mapped), close: true, fill: emphasis-tint, stroke: none)
  for q in quads { line(..q, close: true, stroke: s-interface) }
  line(..ring, close: true, stroke: s-boundary)
  for (k, q) in quads.enumerate() {
    let cx = q.map(p => p.at(0)).sum() / 4
    let cy = q.map(p => p.at(1)).sum() / 4
    content((cx, cy), text(7pt, $Omega^#(k + 1)$))
  }
  for i in range(ni + 1) { for j in range(nj + 1) { circle(v(i, j), radius: 0.55, fill: ink, stroke: none) } }
  content((G(-20).at(0) + 1.5, G(-20).at(1) - 1), anchor: "north-west", $Gamma$)
  content((G(205).at(0) - 1.5, G(205).at(1)), anchor: "east", $Omega$)

  // reference element and the mapping
  let r0 = (74, 48)
  let s = 13
  rect(r0, (r0.at(0) + s, r0.at(1) + s), fill: emphasis-tint, stroke: s-interface)
  let o = (r0.at(0) + s / 2, r0.at(1) + s / 2)
  line(o, (o.at(0) + s / 2 + 4, o.at(1)), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  line(o, (o.at(0), o.at(1) + s / 2 + 4), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  content((o.at(0) + s / 2 + 4.5, o.at(1)), anchor: "west", $xi$)
  content((o.at(0), o.at(1) + s / 2 + 4.5), anchor: "south", $eta$)
  let qc = quads.at(mapped)
  let target = (qc.map(p => p.at(0)).sum() / 4 + 1.5, qc.map(p => p.at(1)).sum() / 4 + 3)
  bezier((r0.at(0) - 1, r0.at(1) + 4), target, (56, 62), (target.at(0) + 2, target.at(1) + 16),
         stroke: (paint: ink, thickness: w-construct), mark: (end: "stealth", fill: ink, scale: 0.5))
  content((58, 60), anchor: "south", $bold(x)(xi, eta)$)
})
