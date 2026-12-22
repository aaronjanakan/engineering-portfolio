# 2D Supersonic Conical Ramjet CFD Simulation (OpenFOAM + Gmsh)

A 2D compressible computational fluid dynamics (CFD) simulation of a conical-spike ramjet operating at **Mach 2.5** (`850 m/s` freestream), meshed in **Gmsh** and solved in **OpenFOAM** (`rhoCentralFoam`).

![Mach 2.5 Conical Ramjet Shockwaves](ramjet_mach2.5.png)

## Key Aerodynamic Features Captured
* **Conical Bow Shock:** Oblique shockwaves form off the centerbody spike tip and impinge near the outer cowl lip.
* **Supersonic Diffuser Compression:** Reflected shockwaves decelerate and compress the incoming flow inside the annular intake duct.
* **Centerbody Wake & Combustor Duct:** Subsonic recirculation zone behind the centerbody base prior to nozzle entry.
* **Converging-Diverging Nozzle:** Flow chokes at the throat (`Ma = 1`) and expands into supersonic exhaust shock diamonds downstream.

## Solver & Mesh Setup
* **Mesh Generator:** Gmsh (`ramjet.geo` -> extruded 1-cell 2D planar slice, ~19.7k prism elements).
* **Solver:** `rhoCentralFoam` (density-based compressible central-upwind solver).
* **Flux & Interpolation Schemes:** `Tadmor` flux scheme with `Minmod` / `MinmodV` TVD limiters for shock stability on unstructured triangles.
* **Thermophysical Model:** Ideal gas air (`molWeight = 28.96`, `Cp = 1004.5 J/(kg·K)`, `T_inf = 288.15 K`, `P_inf = 101,325 Pa`).

## How to Reproduce
```bash
gmsh ramjet.geo -3 -format msh2 -o ramjet.msh
cp ramjet.msh ramjet_case/
cd ramjet_case
gmshToFoam ramjet.msh
rhoCentralFoam
rhoCentralFoam -postProcess -func MachNo
```
