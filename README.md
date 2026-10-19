# Pipelined 8-bit Carry-Skip Multiplier — Electric VLSI, DRC/LVS-clean

A **pipelined** version of the 8×8-bit unsigned Carry-Skip Multiplier (CSM): the same carry-skip array as
the base design, split across a clock boundary by a row of custom D flip-flops, in **Electric VLSI 9.08.1**,
MOSIS SUBM design rules (`mocmos` technology, λ = 11 nm). Every cell — including the new D flip-flop and
the pipelined top level — is **DRC-clean and LVS(NCC)-clean**.

This repository builds on the non-pipelined base design, which is its own repository:
**[csm-vlsi-design](../csm-vlsi-design)**. That repo's README has the full writeup of the CSM array itself
(sizing, floorplan, DRC-rule derivation); this one covers what changes for pipelining.

## LLM-driven design automation (continued from the base project)

The base repository explains, in detail, how Claude was used to *learn* Electric's MOSIS SUBM design rules
by generating layout candidates, reading Electric's own `Quick.checkDesignRules` / `Ncc.compare` error
logs, and iterating — starting from single runs with thousands of DRC violations (a documented
`6,404`-error run on the full-adder array) down to a reusable "Manhattan ruleset": full adders rotated 90°
(`RRR`) and placed side by side (eliminates phantom x-overlap notch errors), NAND row below / inverter row
above the adder row, DRC-safe contact-stack escapes found by exhaustive search before routing, stacked
contacts either touching or ≥10λ apart, and library cells never edited directly.

That ruleset is what made this repository possible: **no DRC rule had to be re-derived for the pipeline.**
The new pieces — a custom `dff` cell and the `csm_pipelined` top level — were generated with the *same*
generator/checker loop (`tools/gen_dff_lay.py`, `tools/gen_pipelined.py`, both built on the same
`escape_search.py`/`check_cell_clearance.py` primitives as the base CSM generator), and came out DRC-clean
against the already-learned rules rather than requiring a fresh round of thousands of errors. The one new
rule learned here was specific to the flip-flop's internal gate stack (standard-cell-style abutment inside
`dff`), verified the same way: generate, run Electric's real DRC, read the specific violated rule, adjust,
re-run, until `ERRORS 0`.

### Where the pipeline cut is, and why

`docs/pipeline_choices.txt` records the actual design decision process: the carry-skip array is 8 rows of
carry-save addition; a pipeline register can be inserted after any of rows 1–7. Rows 3, 4, and 5 gave the
fastest resulting clock in characterization; **row 4** was chosen because it splits the combinational path
most evenly between the two pipeline stages. The flip-flops are instantiated hierarchically — each of the
62 registers needed at the cut is one placed instance of the `dff{lay}` cell, not inlined gates — which is
also why `dff` itself had to be a standalone, independently DRC/NCC-clean cell before it could be dropped
into the array 62 times.

The D flip-flop itself was characterized by simulation before being committed to the pipeline (`sim/sim_dff_char.ctl`):
setup time ≈ 20 ps, clock-to-Q ≈ 93 ps (rising) / 222 ps (falling), and Tccq (contamination clock-to-Q)
≈ 92 ps.

## Results

All numbers below are from Electric's own `Quick.checkDesignRules` (DRC) and `Ncc.compare` (LVS/NCC, flat
network comparison) run headlessly against `layout/DICD_full.jelib`, which contains the complete library:
every base-CSM cell plus `dff` and `csm_pipelined`.

| Cell | Layout bounding box (λ × λ) | DRC errors | NCC (schematic ↔ layout) |
|---|---|---|---|
| `inverter` | 39.5 × 65 | 0 | match |
| `nand` (NAND2) | 54 × 65 | 0 | match |
| `AND2` | 126.5 × 66 | 0 | match |
| `carry_adder` | 253 × 64.5 | 0 | match |
| `sum_adder` | 362 × 65.5 | 0 | match |
| `full_adder` | 762.5 × 66 | 0 | match |
| `CSM` (un-pipelined array, for reference) | 7081.5 × 1493.5 | 0 | match |
| `CSM_1layer` | 1464.5 × 1367.5 | 0 | match |
| **`dff`** (new: custom D flip-flop) | **811 × 527** | **0** | **match** |
| **`csm_pipelined`** (new: full pipelined CSM, 62 × `dff{lay}`) | **52740 × 2635.5** | **0** | **match** |

λ = 11 nm, so the pipelined top level is about 580 µm × 29 µm. It is larger in area than the un-pipelined
CSM primarily because of the 62 flip-flop instances and the extra routing channel at the cut; area-vs-speed
trade-off notes are in `docs/pipeline_choices.txt`.

Functional simulation (`sim/sim_csm_pipelined.ctl`, SPICE export from Electric, verified with ngspice)
exercises the pipelined array across a clocked sequence of input vectors. The un-pipelined array's full
256-row truth table and corner-case decks are also included for regression comparison against the base
design.

## Repository layout

```
layout/DICD_full.jelib     Electric library: full project — all base-CSM cells plus dff and csm_pipelined
                            (icon/schematic/layout views for every cell)
docs/csm_layout.png         Rendered (un-pipelined) CSM layout, for visual reference
docs/pipeline_choices.txt   The pipeline-cut-row decision and flip-flop-placement options actually used
docs/verify_csm_lay.txt     Independent LVS-lite + spacing verification report (base CSM array)
sim/*.ctl                   LTspice-format simulation decks, including:
  sim_dff.ctl / sim_dff_char.ctl    D flip-flop functional + timing characterization
  sim_csm_pipelined.ctl             Full pipelined-array functional simulation
  sim_csm_truth_*.ctl, sim_csm_table.ctl, sim_csm_worst.ctl, sim_critical_path.ctl, sim_fa*.ctl,
  fa_toggle_*.ctl                   Base-CSM regression decks (same as the base repo, for comparison)
sim/csm_table*.{txt,csv}    Extracted truth-table results
tools/                      Generators and checkers (superset of the base repo's tools)
  gen_dff_lay.py              D flip-flop layout generator
  gen_pipelined.py            Pipelined CSM top-level generator (cut-row insertion, dff instancing)
  pipe_netlist.py             Pipelined-schematic netlist construction
  gen_csm_lay.py / gen_csm_lay3.py   Base CSM array layout generators (see base repo for detail)
  escape_search.py            Exhaustive DRC-safe port-escape search (shared primitive)
  check_cell_clearance.py     Pre-DRC clearance estimate (shared primitive)
  verify_csm_lay.py           Independent LVS-lite + Manhattan/spacing checker
  make_layout.py              Driver: regenerate -> self-check -> Electric DRC -> Electric NCC
  run_electric_drc.sh / run_electric_ncc.sh   Headless Electric DRC/NCC runners
  signed_netlist.py / gen_signed_csm.py       Exploratory signed-multiplier netlist/layout work
  csm_new/                    Experimental from-scratch compact router (grid-based auto-router,
                               aimed at a smaller-area CSM/pipeline using Metal-1..3 only); documents a
                               partial result (180/229 nets auto-routed) — kept for the design-automation
                               record, not a finished deliverable
```

## Reproducing the results

Requires Electric VLSI 9.08.1 (`electric-9.08.1.jar`) and a BeanShell 2.0b6 jar (`tools/bsh-2.0b6.jar`,
fetched automatically by the scripts below if missing). Set `J=/path/to/electric-9.08.1.jar` or edit the
path at the top of the two shell scripts.

```bash
# Design-rule check on the pipelined top level
tools/run_electric_drc.sh layout/DICD_full.jelib 'csm_pipelined{lay}' /tmp/drc.txt

# Layout-vs-schematic on the pipelined top level
tools/run_electric_ncc.sh layout/DICD_full.jelib csm_pipelined /tmp/ncc.txt

# Same, for the new D flip-flop cell on its own
tools/run_electric_drc.sh layout/DICD_full.jelib 'dff{lay}' /tmp/drc_dff.txt
tools/run_electric_ncc.sh layout/DICD_full.jelib dff /tmp/ncc_dff.txt
```

Simulation decks under `sim/` are LTspice-format `.ctl`; they were also verified with `ngspice` during
development since LTspice's CLI does not run headlessly on this machine.
