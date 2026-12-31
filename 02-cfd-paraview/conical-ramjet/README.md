# 2D Supersonic Conical Ramjet CFD Simulation (OpenFOAM + Gmsh)

This is my first try at supersonic CFD in **OpenFOAM**. It’s a 2D simulation of a conical-spike ramjet running at **Mach 2.5** (~850 m/s), meshed in **Gmsh** and solved with rhoCentralFoam.

![Mach 2.5 Conical Ramjet Shockwaves](ramjet_mach2.5.png)

## Features of the flow
* **Conical Bow Shock:** Oblique shockwaves form off the front tip of the spike and angle back past the outer cowl lip
* **Diffuser Compression:** The shockwaves bounce inside the intake duct, slowing the air down and compressing it
* **Centerbody Wake & Combustor Duct:** Behind the back of the centerbody there's a slower, subsonic recirculation zone right before the nozzle
* **Converging-Diverging Nozzle:** The flow chokes at the throat (Ma = 1) and then accelerates back out into supersonic exhaust shock diamonds downstream

## How I Set It Up
* **Mesh:** Built in **Gmsh** (ramjet.geo extruded into a 1-cell thick 2D planar slice, around **19.7k prism elements**)
* **Solver:** rhoCentralFoam (used because it handles high-speed compressible flows and shocks well)
* **Schemes:** Tadmor flux scheme with Minmod / MinmodV TVD limiters to stop the shockwaves from blowing up on unstructured triangles
* **Air Model:** Ideal gas air (molWeight = 28.96, Cp = 1004.5 J/(kg·K), T_inf = 288.15 K, P_inf = 101,325 Pa)

## How to Run It Yourself

``` bash
gmsh ramjet.geo -3 -format msh2 -o ramjet.msh
cp ramjet.msh ramjet_case/
cd ramjet_case
gmshToFoam ramjet.msh
rhoCentralFoam
rhoCentralFoam -postProcess -func MachNo
```
