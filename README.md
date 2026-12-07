# Supplementary code

**Paper:** S. Moghayer, *When the lake changes the game: farmer behaviour, environmental concern and regime shifts in a shallow lake*.

This folder contains MATLAB code that reproduces every figure and every number reported in the paper.

## How to run

1. Open MATLAB (R2016b or later, no toolboxes needed) or GNU Octave in this folder.
2. Run `run_all`.

The figures are written to `figures/`, and all numbers printed by the scripts are written to `results.txt`. Each script can also be run on its own.

## What reproduces what

| Paper | Script | Output |
|---|---|---|
| Section 2.1, fold loads and thresholds for hysteresis and irreversibility; Figure 1 | `fig1_lake_response.m` | `figures/fig1_lake_response.png` |
| Section 3, Result 1, Table 2, the paths for c = 0.3 and c = 0.8, the weight c = 0.814 at which permanent cooperation becomes an equilibrium path; Figure 2 (class map, equilibrium map, stock over time) | `fig2_two_level.m` | `figures/fig2_two_level.png` |
| Appendix A, Figure A.1: stage games in the normalised (P, R) plane | `figA1_payoff_plane.m` | `figures/figA1_payoff_plane.png` |
| Section 3.4 (a_L = 0.04, cooperation keeps the lake clear), Result 4 (n farmers) | `robustness_checks.m` | printed |
| Section 4, Results 2 and 3, cusps, regions I to III, steady states at c̄ = 0.1; Figure 3 | `fig3_continuous.m` | `figures/fig3_continuous.png` |
| Payoffs R, S, T, P along the equilibrium path (not in the paper; it helps to read Figure 2) | `fig_payoff_paths.m` | `figures/fig_payoff_paths.png` |

## Parameter values

| Symbol | Meaning | Value |
|---|---|---|
| b | rate at which phosphorus leaves the water | 0.6 |
| q | steepness of recycling | 2 (Section 3), 4 (Section 4) |
| r | scale of the recycling term | 1 |
| s(0) | initial stock | 0.1 |
| a_L, a_H | low and high application rate (Section 3) | 0.1, 0.8 |
| c | weight of the lake damage relative to the benefit of fertiliser | 0.3 and 0.8 (Section 3) |
| c̄ = 1/c | weight of farm income relative to the lake | 0.03, 0.10, 0.25 (Figure 3) |

## Functions (`functions/`)

| Function | Purpose | Paper |
|---|---|---|
| `lake_g.m` | g(s) = (1 − b)s + s^q/(1 + s^q) | eq. (1) |
| `stage_game.m` | payoffs R, S, T, P of the two-level stage game, normalisation, class and equilibrium profile | Table 1, eq. (8), Appendix A |
| `simulate_two_level.m` | myopic Nash play over n seasons | Section 3 |
| `switch_points.m` | values of g(s) where the stage game changes class | eq. (9), Table 2 |
| `nash_map.m` | equilibrium application rate and stock map φ, non-cooperative or cooperative | eq. (5), Result 3 |
| `steady_states.m` | steady states of φ and their stability | eq. (6) |
| `fold_curves.m` | fold curves and cusp in the (b, c̄) plane | eq. (10) |
| `region_bounds.m` | bounds of region II for a given b | Section 4.2 |

## Original scripts (`original_scripts/`)

These are the scripts behind the January 2025 presentation, written by the author in 2010 to 2013. The functions above re-implement their logic in the notation of the paper. The original scripts write the stock as x where the paper writes s, and the application rates as l(1) and l(2) where the paper writes a_L and a_H.

| Script | Content | Changes in 2026 |
|---|---|---|
| `dyn_nash1.m` | two-level game: equilibrium play, payoff paths, stock and load | plt = 4 now draws the total loads 2a_L, a_L + a_H and 2a_H instead of a_L and a_H |
| `dyn_nash2.m` | return maps of R, S, T, P and the stock; animated classification | header note only |
| `bif.m` | normalised stage game (P, R) as the stock varies | the names R and P now match `dyn_nash*.m`; the original figure was already correct because the plot axes were swapped too |
| `lake.m` | steady states of the lake for q = 2 | header note only |

`dyn_nash1.m` gives exactly the same paths as `simulate_two_level.m`. `dyn_nash2.m`, case 7, uses `mpgwrite` and `mpeg_play`, which recent MATLAB versions no longer provide; the rest of the script runs.

## Licence and citation

The code is released under the MIT licence (see `LICENSE`). If you use it, please cite the paper; `CITATION.cff` gives the details. Repository: https://github.com/Moghayer/lake-game-supplement

## Contact

Saeed Moghayer, Wageningen Social and Economic Research, Wageningen University & Research.
