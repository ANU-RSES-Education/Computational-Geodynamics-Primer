// Uniaxial stress and uniaxial strain (elasticity, fig-uniaxial-stress-strain).
// (a) A block loaded on its top and base with its sides free: it shortens and
// bulges sideways (sigma_xx = 0). (b) The same block between rigid walls that
// stop it bulging (eps_xx = 0): the walls push back with a horizontal stress
// sigma_xx, smaller than the vertical load. Deformation exaggerated.
// Single column (90 mm).
//
// Build:  pixi run figures uniaxial-stress-strain

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let W = 18.0
  let H = 26.0
  let s = 0.12                    // exaggerated shortening
  let panel(x0, lab) = content((x0 - 8, H + 13), anchor: "west", text(9pt, weight: "bold", lab))

  // (a) uniaxial stress: sides free, block shortens and widens
  let x0 = 0.0
  let dw = 0.5 * s * W
  rect((x0 - dw, 0), (x0 + W + dw, H * (1 - s)), fill: solid-tint, stroke: s-boundary)
  rect((x0, 0), (x0 + W, H), stroke: s-hidden)
  line((x0 - 10, -0.2), (x0 + W + 10, -0.2), stroke: s-boundary)
  for xx in (0.25, 0.5, 0.75) {
    line((x0 + xx * W, H * (1 - s) + 9), (x0 + xx * W, H * (1 - s) + 0.8), ..a-force)
  }
  content((x0 + W + 2, H * (1 - s) + 6), anchor: "west", $sigma_(z z)$)
  content((x0 + W + dw + 1.5, H / 3), anchor: "west", $sigma_(x x) = 0$)
  panel(x0, [(a)])

  // (b) uniaxial strain: rigid side walls
  let x0 = 52.0
  rect((x0, 0), (x0 + W, H * (1 - s)), fill: solid-tint, stroke: s-boundary)
  rect((x0, 0), (x0 + W, H), stroke: s-hidden)
  line((x0 - 10, -0.2), (x0 + W + 10, -0.2), stroke: s-boundary)
  for xw in (x0 - 0.6, x0 + W + 0.6) {
    line((xw, -0.2), (xw, H + 4), stroke: (paint: ink, thickness: 2.2pt))
  }
  for xx in (0.25, 0.5, 0.75) {
    line((x0 + xx * W, H * (1 - s) + 9), (x0 + xx * W, H * (1 - s) + 0.8), ..a-force)
  }
  content((x0 + W + 2, H * (1 - s) + 6), anchor: "west", $sigma_(z z)$)
  for yy in (0.3, 0.6) {
    line((x0 + W + 7, yy * H), (x0 + W + 1.6, yy * H), ..a-force)
    line((x0 - 7, yy * H), (x0 - 1.6, yy * H), ..a-force)
  }
  content((x0 + W + 7.5, 0.45 * H), anchor: "west", $sigma_(x x)$)
  content((x0 + W / 2, -2), anchor: "north", $epsilon_(x x) = 0$)
  panel(x0, [(b)])
})
