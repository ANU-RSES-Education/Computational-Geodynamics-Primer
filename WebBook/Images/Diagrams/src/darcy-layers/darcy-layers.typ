// Steady flow through two layers in series (porous-flow, fig-darcy-layers).
// Left: a column of height L with a permeable upper layer (K_1) over a less
// permeable lower layer (K_2 = K_1 / 4, thickness 0.4 L). Fixed head h_1 at
// the top and h_0 at the base drives a downward flux q, the same in both
// layers. Right: the head h(y) is linear in each layer; its gradient is
// inversely proportional to K, so most of the head is lost in the tight layer.
// Single column (90 mm).
//
// Build:  pixi run figures darcy-layers

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let H = 50.0                 // column height, mm
  let yi = 20.0                // interface
  let (K1, K2) = (1.0, 0.25)
  let r1 = (H - yi) / H / K1
  let r2 = yi / H / K2
  let hi = r2 / (r1 + r2)      // head at the interface (h_0 = 0, h_1 = 1)

  // column
  rect((0, yi), (14, H), fill: fluid-tint, stroke: none)
  rect((0, 0), (14, yi), fill: solid-tint, stroke: none)
  line((0, 0), (0, H), stroke: s-boundary)
  line((14, 0), (14, H), stroke: s-boundary)
  line((0, yi), (14, yi), stroke: s-interface)
  content((7, H + 1.5), anchor: "south", $h = h_1$)
  content((7, -1.5), anchor: "north", $h = h_0$)
  content((2, H - 4), anchor: "west", $K_1$)
  content((2, yi - 4), anchor: "west", $K_2$)
  for yy in (38.0, 12.0) {
    line((9, yy + 5), (9, yy - 5), ..a-velocity)
  }
  content((10.5, 38), anchor: "west", $q$)
  content((10.5, 12), anchor: "west", $q$)

  // head profile
  let x0 = 28.0
  let W = 42.0
  let P(h, y) = (x0 + h * W, y)
  line(P(0, 0), P(0, H + 4), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  line(P(0, 0), P(1.12, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
  content(P(0, H + 5), anchor: "south", $y$)
  content(P(1.14, 0), anchor: "west", $h$)
  line((14, yi), P(1.05, yi), stroke: (paint: mesh-grey, thickness: w-mesh, dash: "dotted"))
  line((14, H), P(1.05, H), stroke: (paint: mesh-grey, thickness: w-mesh, dash: "dotted"))
  line(P(0, 0), P(hi, yi), P(1, H), stroke: s-boundary)
  for (h, lab) in ((0, $h_0$), (1, $h_1$)) {
    line(P(h, 0), (x0 + h * W, -1), stroke: s-construct)
    content((x0 + h * W, -1.5), anchor: "north", lab)
  }
  content(P(hi / 2 + 0.04, yi / 2), anchor: "west", text(7pt, $(d h)/(d y) prop 1 / K_2$))
  content(P((1 + hi) / 2 + 0.03, (H + yi) / 2), anchor: "west", text(7pt, $prop 1 / K_1$))
})
