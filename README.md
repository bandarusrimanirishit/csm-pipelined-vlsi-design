# Pipelined 8-bit Carry-Skip Multiplier — Electric VLSI, DRC/LVS-clean

A **pipelined** 8×8-bit unsigned **Carry-Skip Multiplier (CSM)**: a carry-skip array of 1-bit stages
(partial products from AND2 gates, summed row by row through full adders, NAND2 gates where the array
needs an inverted partial product) split across a clock boundary by a row of custom D flip-flops, in
**Electric VLSI 9.08.1**, MOSIS SUBM design rules (`mocmos` technology, λ = 11 nm). Every cell — inverter,
NAND2, AND2, carry adder, sum adder, full adder, the un-pipelined CSM array, the new D flip-flop, and the
pipelined top level — is **DRC-clean and LVS(NCC)-clean**.

This repository is also a worked example of using an LLM (Claude, via Claude Code) as the designer of a
real transistor-level layout — not as a code-writing assistant on the side, but driving the netlist,
schematic, and layout generation itself, with every claim checked by Electric's own verification engines
rather than taken on faith.

## Design overview

The array is 8 rows deep and 8 columns wide — 56 full adders, 64 NAND2 partial-product gates, and 44
inverters — producing the full 16-bit unsigned product. The pipelined version inserts a row of flip-flops
after row 4 of the 8 carry-save rows, splitting the combinational path into two roughly equal pipeline
stages. Rows 3, 4, and 5 were all evaluated by simulation as candidate cut points; row 4 gives the most
even split of the two stages while still landing among the fastest resulting clock rates (`docs/pipeline_choices.txt`
records the full comparison). The 62 flip-flops needed at the cut are each one placed instance of a
standalone `dff{lay}` cell, not inlined gates, so the flip-flop had to be verified as DRC/LVS-clean on its
own before being instanced 62 times.

Transistor sizing (channel length L = 2λ throughout):

| Cell | Wn (λ) | Wp (λ) |
|---|---|---|
| Inverter | 4 | 8 |
| NAND2 | 4 | 8 |
| Carry stage | 8 | 16 |
| Sum stage (main devices / internal devices) | 24 / 6 | 48 / 12 |

The flip-flop was characterized by simulation before being committed to the pipeline
(`sim/sim_dff_char.ctl`): setup time ≈ 20 ps, clock-to-Q ≈ 93 ps (rising) / 222 ps (falling), and
contamination clock-to-Q ≈ 92 ps.

## How this was designed: an LLM driving netlist, schematic, and layout generation

Instead of placing cells and routing wires by hand in Electric's editor, the entire flow — netlist
construction, schematic wiring, transistor sizing, and Manhattan-grid layout placement/routing — was
produced by Claude writing and iterating Python generators, with every result checked against Electric's
own verification engines run headlessly from the shell:

```
java -cp electric.jar:bsh.jar com.sun.electric.Main -batch -s drc_script.bsh
```

(`tools/run_electric_drc.sh` calls `Quick.checkDesignRules`; `tools/run_electric_ncc.sh` calls
`Ncc.compare`.) Nothing here is "DRC-clean" or "LVS-clean" by inspection — every number in the results
table below comes from an actual Electric DRC/NCC run against the committed library.

**The loop, concretely:**

1. **Start from the foundry rule deck, not a guess at it.** The MOSIS SUBM `mocmos` rules (minimum width,
   spacing, notch, enclosure, well rules) were treated as ground truth by pointing every layout decision at
   Electric's own checker rather than at a hand-written approximation of the rules.

2. **Generate a candidate layout programmatically.** Python generators (`tools/gen_csm_lay.py`,
   `tools/gen_csm_lay3.py` for the array; `tools/gen_dff_lay.py` for the flip-flop;
   `tools/gen_pipelined.py` for the pipelined top level) read the schematic netlist, place instances on a
   0.5λ grid, and route every net with Metal-1/2/3 contact stacks — scripted standard-cell placement and
   channel routing, with `tools/pipe_netlist.py` building the pipelined-schematic netlist itself.

3. **Run DRC, read the actual violated rule, fix the generator, re-run.** The first full-array layout
   attempts were far from clean — single runs logged **thousands of DRC violations** (one early attempt on
   the full-adder array alone reported **6,404 errors**; the cumulative count across early
   full-adder/NAND/inverter placement experiments, before the rules below were identified, ran well past
   that — on the order of the **9,000 errors** referenced in project notes). Each run's error log was fed
   back to Claude, which inspected the *specific rule* that was violated (not just the count), formed a
   hypothesis, changed the generator, and re-ran DRC. Almost all of those thousands of violations collapsed
   into a handful of root causes:

   - **Phantom notch errors from unrotated adjacency.** Electric flagged hundreds of spurious `Notch`
     errors whenever two `full_adder` (or `sum_adder`/`carry_adder`) instances overlapped in x while
     unrotated. Rotating every full adder **90° (`RRR`)** and placing them side by side, instead of end to
     end, made the identical geometry DRC-clean. This single rule removed the majority of the error count.
   - **Row-order sensitivity.** A NAND row placed *above* the full-adder row (or NAND+inverter on the same
     side) re-triggered phantom notches; NAND below the row and inverter above it did not. The floorplan
     order was learned from the DRC log, not assumed in advance.
   - **Contact-to-contact spacing on signal risers.** A Metal-1→Metal-2 contact and a Metal-2→Metal-3
     contact stacked 5–9λ apart produced `Notch` violations — stacked pads must either touch (gap 0) or
     clear by ≥10λ, nothing in between. Metal-4 lane arcs needed an explicit width field, or their contact
     pads left a 0.5λ notch.
   - **Never edit the library cells to "fix" a layout problem.** Re-sizing arc widths inside a primitive
     cell to normalize it did not resolve anything and silently broke the sum adder's internal wiring; the
     actual fix always lived in how cells were *placed and routed*, never inside an already-verified cell.
   - **JELIB text-format pitfalls** that made a library fail to load at all — and DRC a missing cell as a
     false "0 errors": arc names like `net@4b` are invalid (`net@<integer>` only), `Off-Page` nodes need
     exactly four empty fields after their y-coordinate, and a cell header line must not end in `||`.

4. **Turn the surviving rules into a reusable floorplan policy.** Once understood, the generator encoded
   this directly: full adders always `RRR`-rotated in one row; NAND row below, inverter row above; every
   port escapes to a DRC-safe contact stack found by exhaustive local search (`tools/escape_search.py`)
   before being routed on Metal-3/Metal-4 lanes; power rails chained port-to-port per row and strapped
   vertically. That policy is why the 56-full-adder, 64-NAND2, 44-inverter array comes out DRC-clean on the
   *final* generator's first run, with no geometry placed by hand.

5. **Reuse the learned ruleset for new cells instead of re-deriving it.** The flip-flop (`dff`) and the
   pipelined top level (`csm_pipelined`) were generated by the same loop, built on the same
   `escape_search.py`/`check_cell_clearance.py` primitives — and came out DRC-clean against the
   *already-learned* rules, rather than needing a fresh round of thousands of errors. The one genuinely new
   rule discovered here was specific to the flip-flop's internal gate-stack abutment, found and fixed the
   same way: generate, run Electric's real DRC, read the specific violated rule, adjust, re-run, until
   `ERRORS 0`.

6. **Verify with two independent methods, not just "DRC passed".** Every cell is checked against its
   schematic with Electric's own NCC (`Ncc.compare`, flat network comparison), so a 0-error DRC run cannot
   hide a wiring mistake that happens to be geometrically legal. `tools/verify_csm_lay.py` is a second,
   independently written LVS-lite + spacing checker (no Electric dependency) used as a cross-check on the
   array layout.

An incomplete further experiment along these lines — a from-scratch grid-based auto-router aimed at a
smaller-area CSM using only Metal-1 through Metal-3 — is kept in `tools/csm_new/` for the record. It
reached 180 of 229 nets auto-routed before the effort stopped; it is not a finished or verified deliverable
and is not reflected in the results table below.

## Results

All numbers below are from Electric's own `Quick.checkDesignRules` (DRC) and `Ncc.compare` (LVS/NCC, flat
network comparison) run headlessly against `layout/DICD_full.jelib`.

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
| **`dff`** (custom D flip-flop) | **811 × 527** | **0** | **match** |
| **`csm_pipelined`** (full pipelined CSM, 62 × `dff{lay}`) | **52740 × 2635.5** | **0** | **match** |

λ = 11 nm, so the pipelined top level is about 580 µm × 29 µm. It is larger in area than the un-pipelined
array primarily because of the 62 flip-flop instances and the extra routing channel at the cut; the
area-vs-speed trade-off reasoning is in `docs/pipeline_choices.txt`.

Functional simulation (`sim/sim_csm_pipelined.ctl`, SPICE export from Electric, verified with ngspice)
exercises the pipelined array across a clocked sequence of input vectors. The un-pipelined array's full
256-row truth table and corner-case decks are also included for regression comparison.

## Repository layout

```
layout/DICD_full.jelib     Electric library: every cell above (icon/schematic/layout views), including
                            the pipelined-specific dff and csm_pipelined cells
docs/csm_layout.png         Rendered (un-pipelined) CSM layout, for visual reference
docs/pipeline_choices.txt   The pipeline-cut-row decision and flip-flop-placement options actually used
docs/verify_csm_lay.txt     Independent LVS-lite + spacing verification report (CSM array)
sim/*.ctl                   LTspice-format simulation decks, including:
  sim_dff.ctl / sim_dff_char.ctl    D flip-flop functional + timing characterization
  sim_csm_pipelined.ctl             Full pipelined-array functional simulation
  sim_csm_truth_*.ctl, sim_csm_table.ctl, sim_csm_worst.ctl, sim_critical_path.ctl, sim_fa*.ctl,
  fa_toggle_*.ctl                   Un-pipelined-array regression decks
sim/csm_table*.{txt,csv}    Extracted truth-table results
tools/                      Netlist/layout generators and verification scripts
  gen_dff_lay.py              D flip-flop layout generator
  gen_pipelined.py            Pipelined CSM top-level generator (cut-row insertion, dff instancing)
  pipe_netlist.py             Pipelined-schematic netlist construction
  gen_csm_lay.py / gen_csm_lay3.py   Un-pipelined CSM array layout generators
  escape_search.py            DRC-safe port-escape search (contact stack placement)
  check_cell_clearance.py     Pre-DRC clearance estimate between added routing and cell geometry
  verify_csm_lay.py           Independent LVS-lite + Manhattan/spacing checker
  make_layout.py              Driver: regenerate -> self-check -> Electric DRC -> Electric NCC
  run_electric_drc.sh / run_electric_ncc.sh   Headless Electric DRC/NCC runners
  signed_netlist.py / gen_signed_csm.py       Exploratory signed-multiplier netlist/layout work
  csm_new/                    Experimental compact auto-router (see above); 180/229 nets, unfinished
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

# Same, for the D flip-flop cell on its own
tools/run_electric_drc.sh layout/DICD_full.jelib 'dff{lay}' /tmp/drc_dff.txt
tools/run_electric_ncc.sh layout/DICD_full.jelib dff /tmp/ncc_dff.txt
```

Simulation decks under `sim/` are LTspice-format `.ctl`; they were also verified with `ngspice` during
development since LTspice's CLI does not run headlessly on this machine.
