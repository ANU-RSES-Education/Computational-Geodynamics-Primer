// Particle motion in elastic waves (elasticity, fig-elastic-waves).
// A grid of material lines disturbed by a plane wave travelling in +x.
// (a) P wave: displacement along x, so the vertical lines bunch together
// (compression) and spread apart (dilatation). (b) S wave: displacement
// along y, so the vertical lines shift up and down and the horizontal lines
// take the shape of the wave; no volume change. Double column (183 mm).
//
// Build:  pixi run figures elastic-waves

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let Wd = 76.0
  let Hd = 24.0
  let nx = 30
  let ny = 6
  let k = 2 * calc.pi / 38.0
  let A = 2.6
  let panel(x0, lab) = content((x0 - 2, Hd + 10), anchor: "west", text(9pt, weight: "bold", lab))

  // (a) P wave
  let x0 = 0.0
  for i in range(nx + 1) {
    let x = Wd * i / nx
    let u = A * calc.sin(k * x * 1rad)
    line((x0 + x + u, 0), (x0 + x + u, Hd), stroke: s-construct)
  }
  for j in range(ny + 1) {
    let y = Hd * j / ny
    line((x0 + A * calc.sin(0rad), y), (x0 + Wd + A * calc.sin(k * Wd * 1rad), y), stroke: s-construct)
  }
  line((x0 + Wd / 2 - 8, Hd + 4), (x0 + Wd / 2 + 8, Hd + 4), ..a-velocity)
  content((x0 + Wd / 2 + 9, Hd + 4), anchor: "west", $V_P$)
  // u = A sin(kx): lines bunch where du/dx < 0, at x = lambda/2
  content((x0 + 19, -1.5), anchor: "north", [compression])
  content((x0 + 38, -1.5), anchor: "north", [dilatation])
  content((x0 + 57, -1.5), anchor: "north", [compression])
  line((x0 + 9, Hd + 4), (x0 + 17, Hd + 4), ..a-dimension)
  content((x0 + 13, Hd + 5.5), anchor: "south", [particle motion])
  panel(x0, [(a)])

  // (b) S wave
  let x0 = 98.0
  let v(x) = A * calc.sin(k * x * 1rad)
  for i in range(nx + 1) {
    let x = Wd * i / nx
    line((x0 + x, v(x)), (x0 + x, Hd + v(x)), stroke: s-construct)
  }
  for j in range(ny + 1) {
    let y = Hd * j / ny
    let pts = range(0, 121).map(m => {
      let x = Wd * m / 120
      (x0 + x, y + v(x))
    })
    line(..pts, stroke: s-construct)
  }
  line((x0 + Wd / 2 - 8, Hd + 6), (x0 + Wd / 2 + 8, Hd + 6), ..a-velocity)
  content((x0 + Wd / 2 + 9, Hd + 6), anchor: "west", $V_S$)
  line((x0 - 5, Hd / 2 - 4), (x0 - 5, Hd / 2 + 4), ..a-dimension)
  content((x0 - 6, Hd / 2), anchor: "east", box(width: 14mm, align(right, [particle motion])))
  panel(x0, [(b)])
})
