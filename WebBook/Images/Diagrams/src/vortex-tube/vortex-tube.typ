// A vortex tube (inviscid-flows, fig-vortex-tube).
// A tube of vortex lines, narrow on the left and wide on the right (omega S is
// constant along it, so the vorticity is larger where the tube is narrow).
// Circuit C goes once around the tube (circulation = strength of the tube);
// circuit C' lies on the wall without going around it (circulation zero).
// Hidden parts are dashed.
// Single column (90 mm).
//
// Build:  pixi run figures vortex-tube

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let r1 = 4.5
  let r2 = 8.5
  let R(x) = {
    let t = calc.clamp((x - 6) / 52, 0, 1)
    r1 + (r2 - r1) * t * t * (3 - 2 * t)
  }
  let C(x) = 2.0 * calc.sin(x / 70 * calc.pi)
  let xs = range(0, 71).map(i => i * 1.0)

  // fill and walls
  let top = xs.map(x => (x, C(x) + R(x)))
  let bot = xs.rev().map(x => (x, C(x) - R(x)))
  line(..top, ..bot, close: true, fill: fluid-tint, stroke: none)
  line(..top, stroke: s-boundary)
  line(..xs.map(x => (x, C(x) - R(x))), stroke: s-boundary)
  // open ends: the near (left) rim is seen whole; the far (right) rim's inner
  // half is behind the wall of the tube
  let xe = 70.0
  circle((xe, C(xe)), radius: (0.35 * R(xe), R(xe)), stroke: none, fill: fluid-tint)
  circle((0, C(0)), radius: (0.35 * R(0), R(0)), stroke: s-boundary, fill: paper)
  arc((xe, C(xe)), start: 90deg, stop: 270deg, radius: (0.35 * R(xe), R(xe)), anchor: "origin", stroke: s-hidden)
  arc((xe, C(xe)), start: -90deg, stop: 90deg, radius: (0.35 * R(xe), R(xe)), anchor: "origin", stroke: s-boundary)

  // vortex lines inside the tube, with the direction of the vorticity
  for f in (-0.5, 0.0, 0.5) {
    line(..xs.map(x => (x, C(x) + f * R(x))), stroke: s-construct)
  }
  let xa = 10.0
  line((xa, C(xa)), (xa + 3, C(xa + 3)), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.5))
  content((xa + 1.5, C(xa) + 1.2), anchor: "south", $bold(omega)$)

  // circuit C: once around the tube
  let xc = 44.0
  let rc = R(xc) + 1.6
  arc((xc, C(xc)), start: 90deg, stop: 270deg, radius: (0.35 * rc, rc), anchor: "origin", stroke: s-interface)
  arc((xc, C(xc)), start: -90deg, stop: 90deg, radius: (0.35 * rc, rc), anchor: "origin", stroke: s-hidden)
  // sense of the circuit
  let ang = 210deg
  let p0 = (xc + 0.35 * rc * calc.cos(ang), C(xc) + rc * calc.sin(ang))
  let ang2 = 185deg
  let p1 = (xc + 0.35 * rc * calc.cos(ang2), C(xc) + rc * calc.sin(ang2))
  line(p0, p1, stroke: s-interface, mark: (end: "stealth", fill: ink, scale: 0.5))
  content((xc + 1.5, C(xc) - rc - 0.5), anchor: "north-west", $C$)

  // circuit C': a small loop on the visible wall, not going around the tube
  let xq = 26.0
  let yq = C(xq) + 0.75 * R(xq)
  circle((xq, yq), radius: (3.6, 1.0), stroke: s-interface, fill: none)
  content((xq - 4.8, yq + 1.5), anchor: "south-east", $C'$)
})
