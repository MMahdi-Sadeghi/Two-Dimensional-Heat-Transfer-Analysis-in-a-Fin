# 2D Axisymmetric Heat Conduction in a Three-Section Aluminum Part (MATLAB)

## Overview
This repository contains a MATLAB finite-difference solver for transient and steady-state heat conduction in an axisymmetric, three-section aluminum part (lower disk, narrow central shaft, and upper disk; total height `0.35 m`, mass `~39.7 kg`). A uniform heat flux (`5000 W/m²`) is applied to the base while all six external surfaces exchange heat with `40 °C` ambient air via forced convection.

The governing 2D cylindrical heat equation is discretized on a uniform `(r, z)` grid (`dr = dz = 0.005 m`) using an explicit forward-time central-space (FTCS) scheme, with control-volume energy balances written explicitly for all external walls, steps, outer corners, and re-entrant inner corners.

## Objectives
- Formulate and solve the 2D axisymmetric heat conduction problem in cylindrical coordinates `(r, z)` using MATLAB.
- Track transient temperature contours (`t = 30, 60, 120, 300, 600 s`) and centerline heating curves at the center of each section.
- Evaluate the effect of air velocity (`1` to `20 m/s`) on the upper-disk center temperature at `t = 600 s`.
- Compute the steady-state temperature distribution and the radial convective heat flux profile along the lateral walls.

## Key Implementation Details & Results
- **Geometry & Boundary Modeling:** Separate energy-balance equations are implemented for interior nodes, symmetry axis (`r = 0`), constant-flux base, 6 convective surfaces, outer corners, and `3/4`-volume re-entrant corners at `z = 0.10 m` and `z = 0.30 m`.
- **Surface-Specific Convection Coefficients:** Local heat transfer coefficients (`h1`–`h6`) are calculated dynamically from air velocity using the Churchill–Bernstein correlation for cylindrical cross-flow walls and laminar flat-plate correlations for horizontal steps and the top face.
- **Transient Behavior (`V = 1 m/s`, `t = 0–600 s`):**
  - At `t = 600 s`, temperatures reach `22.54 °C` (lower disk center), `18.05 °C` (shaft center), and `14.98 °C` (upper disk center), with `T_max = 23.73 °C` at the outer base rim and `T_min = 14.82 °C` inside the upper disk.
  - Because the solid remains below the `40 °C` ambient air throughout the first `600 s`, increasing air velocity from `1` to `20 m/s` raises the upper-disk center temperature from `14.98 °C` to `26.46 °C`.
- **Steady State (`V = 1 m/s`):**
  - Converges around `t = 190,000 s` (criterion: `max |ΔT| < 1e-4 °C` per `10,000 s` interval) with `T_max = 278.49 °C` at `(r = 0.14 m, z = 0)` and `T_min = 201.46 °C` at `(r = 0.10 m, z = 0.30 m)`.
  - At steady state, air acts as a coolant rather than a heat source, shifting `T_max` inward from the outer base corner. Lateral convective heat flux peaks at the bottom of the narrow central shaft (`~3170 W/m²`) due to its smaller diameter and higher local `h`.

## Model Assumptions
- Constant aluminum properties (`k = 205 W/m·K`, `ρ = 2700 kg/m³`, `Cp = 900 J/kg·K`) and zero internal heat generation.
- Negligible radiation and ideal thermal contact between the three sections.
- Air properties evaluated at a fixed film temperature of `25 °C` (`Pr = 0.708`, `k_f = 0.02624 W/m·K`, `ν = 1.569e-5 m²/s`) across both transient and steady-state runs.

## Usage
Open `src/heat_conduction_2d_fdm.m` in MATLAB and uncomment the section you want to run (transient contours, centerline time history, air-velocity sweep, or steady-state solution).

## Repository Structure
- `src/heat_conduction_2d_fdm.m` — Main MATLAB solver and plotting script
- `docs/project_report_fa.pdf` — Full technical report in Persian (derivation, plots, and discussion)
- `docs/project_presentation_fa.pptx` — Summary slide deck in Persian