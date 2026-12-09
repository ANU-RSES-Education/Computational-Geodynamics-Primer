// A stream tube (conservation-laws, fig-stream-tube).
// Walls made of streamlines, narrow cross-section S1 on the left and wide S2 on
// the right; v1 S1 = v2 S2, so the arrow at S1 is longer, in the ratio of the
// areas (r2/r1)^2. Hidden halves of the cross-sections are dashed.
// Single column (90 mm).
//
// Build:  pixi run figures stream-tube

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let r1 = 5.0
  let r2 = 8.0
  // radius along the tube: smooth step from r1 to r2 between x = 14 and x = 50
  let R(x) = {
    let t = calc.clamp((x - 14) / 36, 0, 1)
    r1 + (r2 - r1) * t * t * (3 - 2 * t)
  }
  // a gentle bend in the centreline
  let C(x) = 3 * calc.sin(x / 64 * calc.pi * 1.0)
  let xs = range(0, 71).map(i => i * 1.0)
  line(..xs.map(x => (x, C(x) + R(x))), stroke: s-boundary)
  line(..xs.map(x => (x, C(x) - R(x))), stroke: s-boundary)

  // cross-sections: ellipses seen obliquely, back half dashed
  let section(x) = {
    let r = R(x)
    let a = 0.35 * r
    let c = (x, C(x))
    arc(c, start: 90deg, stop: 270deg, radius: (a, r), anchor: "origin", stroke: s-interface, fill: none)
    arc(c, start: -90deg, stop: 90deg, radius: (a, r), anchor: "origin", stroke: s-hidden, fill: none)
  }
  let x1 = 7.0
  let x2 = 62.0
  section(x1); section(x2)

  // flow direction on the walls
  for (x, sgn) in ((30, 1), (30, -1)) {
    let y = C(x) + sgn * R(x)
    let y2 = C(x + 4) + sgn * R(x + 4)
    line((x, y), (x + 4, y2), stroke: s-boundary, mark: (end: "stealth", fill: ink, scale: 0.5))
  }

  // velocities through the sections: v1 S1 = v2 S2
  let v1 = 13.0
  let v2 = v1 * (r1 / r2) * (r1 / r2)
  line((x1, C(x1)), (x1 + v1, C(x1)), ..a-velocity)
  line((x2, C(x2)), (x2 + v2, C(x2)), ..a-velocity)
  content((x1 + v1 + 1, C(x1)), anchor: "west", $bold(v)_1$)
  content((x2 + v2 + 1, C(x2)), anchor: "west", $bold(v)_2$)
  content((x1, C(x1) - R(x1) - 2), anchor: "north", $S_1$)
  content((x2, C(x2) - R(x2) - 2), anchor: "north", $S_2$)
})
