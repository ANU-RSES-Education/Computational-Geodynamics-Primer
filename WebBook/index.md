---
title: "Computational Geodynamics Primer"
subtitle: "Understanding Earth's Dynamic Processes Through Mathematical Modeling and Computation"
---

## Overview

Our goal is to develop a quantitative understanding of the dynamic processes within the Earth and sister planets. These dynamic processes are largely driven by the internal heat of the planet escaping to the surface through whatever mechanisms are available. Some of the heat is left over from the original formation of the planet, and the rest originates in the decay of radioactive elements. In the Earth's early history and elsewhere in the solar system, tidal heating, chemical segregation, and impacts have all played a role in supplying the interior heat budget.

::::{figure}
:label: fig-mantle-slice
```{image} Images/Diagrams/earth-processes.svg
:alt: A wedge-shaped section of the Earth from the surface to the centre, shaded by temperature: inner core, outer core, a warm D double-prime layer above the core-mantle boundary, the mantle with a dashed 660 km phase boundary, and cold lithosphere at the surface, thickening toward the trench on the oceanic side. Oceanic lithosphere on the left bends down at a trench into a slab sinking beneath continental lithosphere on the right. A warm plume rises from D double-prime to a broad head beneath the oceanic plate. Two circular arrows show convection in the mantle. The radius is marked 6370 km and the depth of the core 2900 km.
:class: dark:hidden
```
```{image} Images/Diagrams/earth-processes-dark.svg
:alt: A wedge-shaped section of the Earth from the surface to the centre, shaded by temperature: inner core, outer core, a warm D double-prime layer above the core-mantle boundary, the mantle with a dashed 660 km phase boundary, and cold lithosphere at the surface, thickening toward the trench on the oceanic side. Oceanic lithosphere on the left bends down at a trench into a slab sinking beneath continental lithosphere on the right. A warm plume rises from D double-prime to a broad head beneath the oceanic plate. Two circular arrows show convection in the mantle. The radius is marked 6370 km and the depth of the core 2900 km.
:class: hidden dark:block
```
A schematic of the Earth's interior showing the key processes that drive planetary dynamics including mantle convection, plumes, and plate tectonics. The background is a temperature field: the plates and the slab cool as a half space, as in the starting state of our subduction models, and a hot layer above the core feeds a plume. The outlines are contours of that field. Radii are to scale; the lithosphere is about two and a half times too thick.
::::

This is because the Earth's dynamics is completely dominated by **Plate Tectonics** — a unique manifestation of interior heat loss as far as we are aware. Understanding why plate tectonics is a possible outcome of a hot planet, and also why it is not the only possible outcome, is one of our key tasks. If we can understand how different dynamic modes are selected for planets of different size, composition, and heat budget, then we have a powerful way to predict the geological behaviour of extrasolar planets. Plate tectonics creates efficient cycling mechanisms which link the interior of the Earth with the Atmosphere and Oceans; it may prove essential for sustaining life.

## What is a Model?

Global-scale geodynamics is a discipline where we cannot do controlled experiments on the basic processes we are studying. Instead, we rely on observing the Earth and other terrestrial planets and moons, and looking for multiple manifestations of the same processes under different conditions to give us control on certain parameters.

While it is not possible to do experiments at the planetary scale over geological time, it **is** possible to perform experiments at a physically manageable size and, by careful scaling, to generalise the results to geologically relevant space and time-scales. If these processes of interest can be understood through a mathematical description, then the equations are automatically applicable at geological time and space scales provided the assumptions which go into developing the mathematical model are still valid.

When we talk about "modeling" in geodynamics, we mean several related but distinct things:

- **Laboratory-based physical models** which can be scaled to give meaningful, quantitative insight into deformation at geological scales.
- **Mathematical descriptions** of the world and their use to approximate physical reality.
- **Computational solutions** of these descriptions (where needed) and the concept of a numerical model.
- How to construct a model
- How to use a model (these are quite different things!)
- Exploring parameter variation to understand dominant effects.

## Mathematical Background

These notes contain material at different levels. There is broadly descriptive content which introduces the subject and leads up to more advanced mathematical material. It should be possible to follow these notes without detailed knowledge of how the mathematical results are obtained, but it is expected that you can use the results to solve real problems in geophysics.

Familiarity with **vector & tensor notation** and **index notation** is required for understanding the kinds of equations we will be dealing with. We interchange these notations and tend to write everything out in full for the Cartesian case. In other geometries, vector notation generally still holds, but the definition of the operators can be very different, and it is always worth checking before using them.

## Programming in Python

All of the examples in this book are based around **Python code**, which is easy to pick up and very powerful. Many Python codes are actually **Fortran** or **C** codes in disguise, with Python providing a more convenient way to operate and coordinate programs than older approaches.

Python is a very flexible language which is constantly improving. The flexibility can make it hard to know where to start or how to find documentation. **Jupyter notebooks** add interactivity to Python and make it much more straightforward to dig into the details of the code you are running. We use Jupyter notebooks extensively for examples in this book, and these can be run live using browser-based Python (pyodide) or online Jupyter environments (Binder).

## Book Structure

This book is organized into six main parts:

### Part I: Mathematical Fundamentals
The mathematical tools you need to understand geodynamics, including vector and tensor notation, and the conservation laws.

### Part II: Solid Mechanics
Stress, strain and elasticity: how rock deforms over short times and at low temperatures.

### Part III: Fluid Dynamics
The foundations of fluid mechanics and flow dynamics that govern mantle and planetary fluid motion.

### Part IV: Geodynamics
Applications of fluid dynamics to planetary processes including mantle convection, plate tectonics, and lithospheric dynamics.

### Part V: Numerical Methods
The computational techniques needed to solve the mathematical equations describing geodynamic processes.

### Part VI: Computational Exercises
Practical examples and benchmarks demonstrating the concepts throughout the book.

## Contributors

- Louis Moresi, The Australian National University
  ([ORCID 0000-0003-3685-174X](https://orcid.org/0000-0003-3685-174X))
- Catherine M. Cooper, Washington State University
  ([ORCID 0000-0002-1846-0254](https://orcid.org/0000-0002-1846-0254))
