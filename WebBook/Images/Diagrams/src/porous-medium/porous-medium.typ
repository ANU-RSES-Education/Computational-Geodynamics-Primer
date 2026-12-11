// From grains to a continuum (porous-flow, fig-porous-medium).
// Left: a pack of grains (porous-medium.py) with fluid in the pore space;
// the dashed square is an averaging volume, large compared with a grain and
// small compared with the flow. Right: the same material as a continuum with
// porosity phi and permeability k, through which the Darcy flux q passes.
// Single column (90 mm).
//
// Build:  pixi run figures porous-medium   (runs porous-medium.py first)

#import "../primerfig.typ": *
#show: fig-setup
#let grains = json("porous-medium.json")

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  // pore scale
  rect((0, 0), (40, 40), fill: fluid-tint, stroke: s-construct)
  for g in grains {
    circle((g.at(0), g.at(1)), radius: g.at(2), fill: solid-tint, stroke: s-construct)
  }
  rect((11, 11), (29, 29), stroke: s-hidden, fill: none)
  content((20, 41.5), anchor: "south", [pore scale])
  flabel((29.3, 29.3), $delta V$, anchor: "south-west")

  // averaging
  line((42, 20), (52, 20), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.5))
  content((47, 21.5), anchor: "south", [average])

  // continuum
  rect((54, 6), (82, 34), fill: fluid-tint.mix(solid-tint), stroke: s-construct)
  for yy in (12.0, 20.0, 28.0) {
    line((57, yy), (72, yy), ..a-velocity)
  }
  content((73, 20), anchor: "west", $bold(q)$)
  content((68, 41.5), anchor: "south", [continuum])
  content((56, 32.5), anchor: "north-west", $phi, k$)
})
