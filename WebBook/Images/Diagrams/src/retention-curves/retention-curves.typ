// Retention curves (porous-flow, fig-retention-curves).
// Van Genuchten (1980) water content and Mualem conductivity against suction
// |psi| for three soils (Carsel & Parrish 1988 parameters): sand (solid),
// loam (dashed), clay (dotted). Left: effective saturation
// S_e = (theta - theta_r)/(theta_s - theta_r) = [1 + (alpha|psi|)^n]^(-m),
// m = 1 - 1/n. Right: K/K_s = S_e^(1/2) [1 - (1 - S_e^(1/m))^m]^2, log scale.
// Double column (183 mm).
//
// Build:  pixi run figures retention-curves

#import "../primerfig.typ": *
#show: fig-setup

#cetz.canvas(length: 1mm, {
  import cetz.draw: *

  let soils = (
    (name: "sand", alpha: 14.5, n: 2.68, dash: "solid"),
    (name: "loam", alpha: 3.6, n: 1.56, dash: "dashed"),
    (name: "clay", alpha: 0.8, n: 1.09, dash: "dotted"),
  )
  let Se(s, psi) = { let m = 1 - 1 / s.n; calc.pow(1 + calc.pow(s.alpha * psi, s.n), -m) }
  let Kr(s, psi) = {
    let m = 1 - 1 / s.n
    let e = Se(s, psi)
    let inner = 1 - calc.pow(1 - calc.pow(e, 1 / m), m)
    calc.sqrt(e) * inner * inner
  }
  let small(pos, body, anchor: "center") = content(pos, anchor: anchor, text(7pt, body))
  let (lmin, lmax) = (-2.0, 2.0)          // log10 |psi| in m
  let sx = 17.0                           // mm per decade
  let Hp = 52.0                           // panel height
  let lgs = range(0, 161).map(i => lmin + i * (lmax - lmin) / 160)

  let axes(ox, ylab, yticks) = {
    line((ox, 0), (ox, Hp + 4), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
    line((ox, 0), (ox + 4 * sx + 4, 0), stroke: s-construct, mark: (end: "stealth", fill: ink, scale: 0.4))
    for (j, lab) in ((-2, $10^(-2)$), (-1, $10^(-1)$), (0, $1$), (1, $10$), (2, $10^2$)) {
      let x = ox + (j - lmin) * sx
      line((x, 0), (x, -1), stroke: s-construct)
      small((x, -1.5), lab, anchor: "north")
    }
    content((ox + 4 * sx + 5, 0), anchor: "west", $|psi|$)
    small((ox + 4 * sx + 5, -4), [m], anchor: "west")
    content((ox, Hp + 5), anchor: "south", ylab)
    for (y, lab) in yticks {
      line((ox, y), (ox - 1, y), stroke: s-construct)
      small((ox - 1.5, y), lab, anchor: "east")
    }
  }

  // left: saturation
  let ox = 8.0
  axes(ox, $S_e$, ((0, $0$), (Hp / 2, $0.5$), (Hp, $1$)))
  let lpos = (-0.8, 0.0, 1.35)
  for (i, s) in soils.enumerate() {
    let pts = lgs.map(l => (ox + (l - lmin) * sx, Hp * Se(s, calc.pow(10, l))))
    line(..pts, stroke: (paint: ink, thickness: w-interface, dash: s.dash))
    let l = lpos.at(i)
    small((ox + (l - lmin) * sx + 1.2, Hp * Se(s, calc.pow(10, l)) + 0.6), s.name, anchor: "south-west")
  }

  // right: conductivity, log10 K/Ks from -12 to 0
  let ox2 = 100.0
  let sy = Hp / 12
  axes(ox2, $K slash K_s$, ((0, $10^(-12)$), (4 * sy, $10^(-8)$), (8 * sy, $10^(-4)$), (Hp, $1$)))
  let lab2 = ((0.25, "east"), (1.25, "north-east"), (1.55, "south-west"))
  for (i, s) in soils.enumerate() {
    let pts = ()
    for l in lgs {
      let k = Kr(s, calc.pow(10, l))
      let y = if k > 0 { calc.log(k, base: 10) } else { -13 }
      if y >= -12 { pts.push((ox2 + (l - lmin) * sx, Hp + y * sy)) }
    }
    line(..pts, stroke: (paint: ink, thickness: w-interface, dash: s.dash))
    let (l, a) = lab2.at(i)
    let y = calc.log(Kr(s, calc.pow(10, l)), base: 10)
    let d = if a == "south-west" { (1.0, 1.0) } else if a == "east" { (-1.6, 0) } else { (-1.0, -1.0) }
    small((ox2 + (l - lmin) * sx + d.at(0), Hp + y * sy + d.at(1)), s.name, anchor: a)
  }
})
