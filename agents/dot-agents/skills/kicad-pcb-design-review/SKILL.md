---
name: kicad-pcb-design-review
description: Design, review, and prepare KiCad PCB projects for fabrication and assembly. Use when an agent is creating or modifying a KiCad schematic/PCB, reviewing a board before order, checking stackup, placement, routing, grounding, testability, through-hole design, DFM/DFA, Gerbers/drill files, or applying practical PCB best practices without turning rules of thumb into universal requirements.
---

# KiCad PCB Design & Review

Design boards that are electrically correct, easy to manufacture and assemble, mechanically robust, and practical to bring up and debug.

Treat PCB work as five coupled problems:

1. electrical correctness;
2. signal/power integrity;
3. mechanical reliability;
4. manufacturability and assembly;
5. testability and recovery.

A board that passes ERC/DRC can still fail any of the other four.

## Use evidence in the right order

When a decision depends on a specific component, interface, stackup, or fabrication process, prefer sources in this order:

1. the component manufacturer's datasheet, hardware design guide, reference layout, or application note;
2. the PCB fabricator/assembler's current capabilities and DFM/DFA rules;
3. the relevant interface or safety specification;
4. the general guidance in this skill.

Do not override device-specific layout guidance with a generic PCB rule.

## Working method

When KiCad project files are available, inspect the schematic and PCB rather than reviewing screenshots alone. Check the board in context: intended voltage/current, interfaces, enclosure, assembly method, fabricator, and whether the design is a prototype or production board.

For meaningful reviews, cover these views:

- schematic and startup states;
- stackup and reference planes;
- component placement;
- power distribution and return paths;
- routing and interface-specific constraints;
- vias, PTH pads, holes, and mechanical retention;
- debug/programming/test access;
- ESD and external connectors;
- thermal design;
- footprints and physical fit;
- DFM/DFA;
- final fabrication outputs.

Read `references/preorder-checklist.md` for the detailed review checklist.

## Core decision rules

### Stackup and ground

Prefer a 4-layer board for MCU/digital designs when cost permits because a nearby continuous ground reference makes routing and return paths easier to control. Do not treat 4 layers as mandatory for simple boards.

On a typical 4-layer board, a useful starting stackup is:

- L1: components and signals;
- L2: continuous GND;
- L3: power regions and/or slower signals;
- L4: signals and components.

The uninterrupted ground reference is usually more important than dedicating an entire layer to one power rail.

Ground pours are useful only when they are meaningfully connected. Stitch outer-layer GND pours to the main ground plane, remove isolated islands and narrow slivers, and preserve return-current paths.

For every important or fast signal, consider the return path as part of the route. Avoid reference-plane gaps underneath fast signals. When a fast signal changes layer and its reference changes, provide a nearby return-path connection when appropriate.

### I2C

Treat SDA and SCL as separate single-ended open-drain signals, not as a differential pair.

Keep them reasonably short and direct, over a continuous reference plane, with minimal unnecessary stubs and capacitance. Choose pull-ups for the bus voltage, capacitance, and target speed.

Do not length-match SDA and SCL by default. Ordinary PCB trace-length differences create far less skew than normal I2C timing margins. Only introduce explicit length matching if a system-level timing analysis demonstrates a requirement.

### Decoupling and power

Place decoupling capacitors close to the pins they serve and keep the power-pin/capacitor/ground loop compact. Give important decouplers short ground connections and nearby vias where needed.

Check startup behavior, enable/reset/boot states, back-powering paths, regulator stability requirements, and current bottlenecks. A wide trace feeding through one undersized via is still a bottleneck.

### Through-hole parts and holes

Do not confuse a via, a plated through-hole component pad, and a non-plated mechanical hole.

Use a proper PTH pad for every through-hole component lead that is intended to be soldered. If an electrically NC lead provides useful mechanical retention, it may still use an isolated PTH pad and be soldered.

Size the finished hole for the real maximum lead dimensions plus fabrication/insertion tolerance. Give PTH pads adequate annular rings. Use thermal reliefs on ordinary plane-connected PTH pads when needed for solderability; use solid connections when electrical/current requirements justify them.

Use NPTH for purely mechanical holes when no electrical connection is intended. Do not plate unrelated mounting holes merely for strength.

### Vias and teardrops

Tent ordinary vias by default unless they are intentionally exposed for test or another process reason.

Do not place ordinary open vias in SMD pads when solder wicking would be a problem. If via-in-pad is required, use the fabricator's appropriate filled/capped process.

Use teardrops when they improve tolerance or mechanical robustness, especially where narrow traces enter small vias or PTH pads, on flex boards, or on mechanically stressed connections. They are a robustness measure, not a universal requirement.

### Testability and recovery

Design for the first hour after an assembled board fails to boot.

Provide accessible, labeled test points for:

- GND;
- input power and important rails;
- reset/boot signals;
- programming/debug interfaces;
- important buses or analog nodes when useful.

A test point must be physically probeable after assembly. At least one convenient GND point should support practical oscilloscope probing.

Keep programming/recovery paths usable even when application firmware is broken. For experimental designs, consider 0-ohm links or current-measurement breaks that let sections be isolated without cutting traces.

### External connectors and ESD

Check connector orientation against the actual mating part, not intuition or a 3D model. Verify pin numbering, mating direction, polarity, and enclosure alignment.

Place ESD protection close to exposed connectors and keep the protection current path short and low-inductance. Treat connector shells, chassis/shield ground, and signal ground intentionally.

### Footprints and mechanics

For unfamiliar footprints, compare pin numbering, pitch, pad size, body dimensions, exposed pads, holes, and mechanical tabs against the datasheet. A matching 3D model is not proof that the footprint is correct.

Review the complete mechanical system: board outline, mounting hardware, screw heads, washers, standoffs, connector overhang, component heights, enclosure walls, and rework access.

### Assembly and DFM

Use comfortable manufacturing margins instead of designing to the fabricator's absolute minimums without need.

When machine assembly applies, check fiducials, tooling/panel requirements, courtyards, stencil/paste design, polarity markings, and rework access. For QFN/DFN/exposed-pad packages, review paste aperture and thermal-via strategy rather than blindly using a full 1:1 paste opening.

### Final outputs

Run ERC and DRC, but do not treat a clean result as proof that the board is ready.

Before release:

1. refill copper zones;
2. investigate rather than blindly suppress ERC/DRC findings;
3. confirm schematic-to-PCB connectivity and zero unintended unrouted nets;
4. generate Gerbers and drill files;
5. inspect the generated outputs in a viewer, including inner copper, mask, paste, silkscreen, board outline, PTH/NPTH drills, slots, and cutouts;
6. perform a final polarity, connector, footprint, programming-access, and test-point review.

## Review output

When reviewing a board, distinguish findings by consequence instead of producing an undifferentiated list:

- **Must fix** — likely electrical failure, unsafe condition, unmanufacturable feature, wrong footprint/pinout, or loss of required function;
- **Should fix** — substantial reliability, signal/power-integrity, assembly, debug, or mechanical risk;
- **Consider** — useful robustness or usability improvement whose value depends on cost, board purpose, or process.

Explain the physical reason behind each non-obvious finding. Do not present a rule of thumb as a requirement unless the component, interface, safety standard, or manufacturer actually requires it.
