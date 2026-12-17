# KiCad PCB Pre-Order Checklist

Use this checklist for a full design review before fabrication. Skip sections that genuinely do not apply, but make that decision intentionally.

## 1. Schematic and startup

- [ ] Every IC power pin is connected correctly.
- [ ] Every required rail has the correct voltage and current budget.
- [ ] Decoupling and bulk capacitors meet datasheet requirements.
- [ ] Regulator input/output capacitors, enable states, and stability requirements are correct.
- [ ] Reset, boot, enable, chip-select, and similar control pins have defined startup states.
- [ ] Floating inputs have intentional biasing where required.
- [ ] Unused pins are handled according to the datasheet.
- [ ] Open-drain/open-collector signals have appropriate pull-ups.
- [ ] Voltage-domain crossings use appropriate level shifting.
- [ ] Check back-powering when one domain/device is off and another is powered.
- [ ] Check reverse-polarity and input protection where appropriate.
- [ ] Check dissipation/current limits for regulators, MOSFETs, drivers, connectors, fuses, and protection parts.

## 2. External interfaces

- [ ] Connector pinout is checked against the actual mating connector.
- [ ] Mating direction/top-vs-bottom drawing convention is understood.
- [ ] Polarity and pin 1 are unmistakable.
- [ ] External voltages cannot exceed receiving-device limits.
- [ ] ESD protection is present where appropriate.
- [ ] ESD parts are physically close to the connector with a short low-inductance return path.
- [ ] Connector shell/chassis/shield grounding is intentional.

## 3. Programming and recovery

- [ ] SWD/JTAG/ICSP/UART/other programming interface is accessible.
- [ ] GND is available with the programming connection.
- [ ] RESET is accessible.
- [ ] BOOT/config pins are accessible if needed for recovery.
- [ ] The board can be recovered when application firmware is broken.

## 4. Stackup and reference planes

- [ ] Decide deliberately whether 2 layers are sufficient.
- [ ] Prefer 4 layers for MCU/digital boards when practical.
- [ ] At least one layer is an essentially continuous GND reference.
- [ ] Ground plane is not split without a concrete reason.
- [ ] Power regions/planes are intentional.
- [ ] Controlled-impedance requirements are based on the actual stackup.

## 5. Placement

- [ ] Connectors, switches, LEDs, and controls are physically usable.
- [ ] Components fit the enclosure and height limits.
- [ ] Important parts remain accessible for assembly and rework.
- [ ] Decoupling capacitors are close to the pins they serve.
- [ ] Important decouplers have short ground returns/nearby vias.
- [ ] Crystal/oscillator circuitry is compact and away from noisy routing.
- [ ] Switching-regulator placement follows the reference layout and keeps hot loops small.
- [ ] Noisy/high-current circuitry is separated from sensitive analog/RF areas where practical.
- [ ] Hot parts are not unnecessarily close to temperature-sensitive devices.
- [ ] Antenna/RF keepouts and matching-network placement are respected.

## 6. Ground and return current

- [ ] Important/fast signals run over a continuous reference plane.
- [ ] Fast signals do not cross reference-plane gaps.
- [ ] Layer transitions have a practical return path where required.
- [ ] Outer-layer GND pours are stitched to the main ground plane.
- [ ] Isolated copper islands and narrow slivers are removed.
- [ ] Significant power/GND layer changes use enough vias for current and impedance needs.
- [ ] Board-edge stitching is used where it provides EMI/RF value.

## 7. Routing

- [ ] Routes are reasonably short and direct.
- [ ] Power traces/pours are sized for current and temperature rise.
- [ ] Current paths do not bottleneck through undersized vias/pads/neck-downs.
- [ ] Sensitive signals avoid switch nodes, inductors, and other noisy regions.
- [ ] Trace-to-edge spacing satisfies the fabricator and electrical requirements.

### I2C

- [ ] SDA/SCL are reasonably short and direct.
- [ ] SDA/SCL run over a continuous reference.
- [ ] Unnecessary stubs/branches are minimized.
- [ ] Pull-ups suit voltage, capacitance, and target speed.
- [ ] SDA/SCL are not treated as a differential pair.
- [ ] SDA/SCL are not length-matched unless system timing analysis actually requires it.

### High-speed interfaces

- [ ] Differential pairs are routed as required by the interface.
- [ ] Impedance target is based on the chosen stackup/fabricator.
- [ ] Pair spacing and pair skew satisfy interface requirements.
- [ ] Parallel-bus length/skew matching is applied only where specified.
- [ ] Reference-plane continuity is preserved.

## 8. Vias

- [ ] Ordinary vias are tented by default where appropriate.
- [ ] Intended probe/test vias remain exposed.
- [ ] Open vias are kept away from SMD pads when solder wicking is a risk.
- [ ] Via-in-pad uses the appropriate filled/capped fabrication process.
- [ ] Via drill/diameter and annular rings meet fabrication capability with margin.
- [ ] Power/ground transitions use enough vias.
- [ ] Thermal vias follow device/package guidance.

## 9. Through-hole parts and holes

- [ ] Every soldered THT lead uses a proper PTH component pad, not a via.
- [ ] Mechanically useful NC leads may use isolated PTH pads and be soldered.
- [ ] Finished hole size fits maximum real lead dimensions plus tolerance.
- [ ] PTH pads have comfortable annular rings.
- [ ] Plane-connected PTH pads use thermal relief where needed for solderability.
- [ ] High-current PTH connections use solid connections where electrically justified.
- [ ] Structural connector tabs/stakes intended for soldering are present and solderable.
- [ ] Purely mechanical mounting holes are NPTH when no electrical bond is intended.
- [ ] Mounting holes are plated only when an electrical/chassis/ground connection is intentional.

## 10. Teardrops

- [ ] Consider teardrops on narrow trace-to-via connections.
- [ ] Consider teardrops on narrow trace-to-PTH connections.
- [ ] Use them more aggressively for small annular rings, flex, tight fabrication, or mechanical stress.
- [ ] Confirm teardrops do not create clearance violations.

## 11. Test and debug

- [ ] Accessible labeled GND test point exists.
- [ ] At least one GND point is convenient for oscilloscope probing.
- [ ] Input power has a test point.
- [ ] Every important power rail has a test point.
- [ ] RESET/BOOT/programming signals are accessible.
- [ ] Important buses/signals/analog nodes have test access where useful.
- [ ] Test points remain accessible after assembly.
- [ ] Consider 0-ohm links or removable links for subsystem isolation/current measurement.
- [ ] Consider power/status LEDs where they materially improve bring-up.

## 12. Thermal

- [ ] Estimate dissipation of regulators, MOSFETs, drivers, LEDs, and other hot parts.
- [ ] Exposed thermal pads follow the manufacturer's recommended copper/via layout.
- [ ] Heat-spreading copper is sufficient.
- [ ] Thermal vias are compatible with the soldering/assembly process.
- [ ] Heat-sensitive components are not placed next to major heat sources without reason.

## 13. Footprints

For every unfamiliar or high-consequence footprint:

- [ ] Pin numbers and pin 1 match the datasheet.
- [ ] Pad pitch and dimensions match the recommended land pattern or justified alternative.
- [ ] Package body and courtyard dimensions are correct.
- [ ] Exposed pads are correct.
- [ ] Through-hole drill sizes are correct.
- [ ] Mechanical tabs/stakes are present.
- [ ] Connector orientation and mating direction are verified.
- [ ] 3D model orientation is checked but not treated as proof of correctness.

## 14. Mechanical

- [ ] Board outline/dimensions are correct.
- [ ] Mounting-hole positions and sizes match actual hardware.
- [ ] Screw heads, washers, nuts, and standoffs have clearance.
- [ ] Copper clearance around mounting hardware is intentional.
- [ ] Connector overhang and enclosure openings align.
- [ ] Component heights fit.
- [ ] Enclosure walls, screws, and keepout regions are represented.
- [ ] Buttons, LEDs, connectors, and test points remain usable after enclosure assembly.

## 15. Silkscreen and human factors

- [ ] Board name and hardware revision are printed.
- [ ] Pin 1 and polarity marks are obvious.
- [ ] Power connector polarity is unmistakable.
- [ ] Connector functions/pins are labeled where useful.
- [ ] Test points are labeled.
- [ ] Important text remains visible after assembly.
- [ ] Silkscreen does not overlap exposed pads or violate fabrication rules.

## 16. Assembly / DFA

- [ ] Exact manufacturer part numbers are captured in the BOM.
- [ ] Parts are purchasable or have approved alternates.
- [ ] Courtyards do not overlap unintentionally.
- [ ] Rework access is reasonable.
- [ ] Polarized parts are difficult to misassemble.
- [ ] Fiducials/tooling/panel rails meet assembler requirements when applicable.
- [ ] Stencil/paste requirements are reviewed.
- [ ] QFN/DFN/exposed-pad paste apertures and thermal-via strategy are deliberate.

## 17. Copper pours and zones

- [ ] Refill zones before final checks.
- [ ] Outer-layer GND pours are used where appropriate.
- [ ] Pours are stitched sufficiently.
- [ ] Islands/slivers are removed.
- [ ] Copper respects antenna and high-voltage keepouts.
- [ ] Copper-to-edge clearance meets fabrication and safety requirements.

## 18. Manufacturing / DFM

- [ ] Trace width/spacing use comfortable margins above minimums where possible.
- [ ] Via/drill/annular-ring sizes meet current fabricator capabilities.
- [ ] Solder-mask web/sliver dimensions are manufacturable.
- [ ] Slots/cutouts meet minimum geometry and are represented on the correct fabrication layer/output.
- [ ] Plated vs non-plated slots/holes are correct.
- [ ] Castellations/edge plating are specified correctly when used.
- [ ] Controlled impedance is specified where required.
- [ ] Board thickness, copper weight, and surface finish are intentional.

## 19. High voltage, if applicable

- [ ] Creepage and clearance are calculated for the actual working voltage/environment/standard.
- [ ] Slots are used where needed to increase creepage.
- [ ] High-voltage copper has appropriate board-edge clearance.
- [ ] Hazardous and low-voltage areas are physically separated.
- [ ] Component voltage ratings include appropriate margin.

## 20. ERC / DRC

- [ ] Run schematic ERC and investigate findings.
- [ ] Run PCB DRC and investigate findings.
- [ ] Do not hide warnings merely to obtain a clean report.
- [ ] Refill zones and run DRC again.
- [ ] Confirm zero unintended unrouted/unconnected nets.
- [ ] Confirm schematic-to-PCB connectivity.
- [ ] Check net classes, differential-pair rules, custom clearances, and courtyard collisions.

## 21. Physical sanity check

- [ ] Inspect the board from top and bottom in 3D.
- [ ] Recheck every connector orientation.
- [ ] Recheck every polarized component.
- [ ] Recheck pin 1 on major ICs.
- [ ] Print 1:1 or compare against mechanical drawings when physical fit matters.
- [ ] Fit representative real components/connectors against the print/mechanical model where useful.

## 22. Fabrication-output review

Do not order immediately after export.

- [ ] Generate Gerbers.
- [ ] Generate drill files.
- [ ] Inspect outputs in a Gerber/drill viewer.
- [ ] Inspect top/bottom and all inner copper layers.
- [ ] Inspect solder mask, paste, and silkscreen.
- [ ] Inspect board outline, slots, and cutouts.
- [ ] Inspect PTH and NPTH drill outputs.
- [ ] Confirm mounting holes have intended plating.
- [ ] Confirm all PTH component holes exist.
- [ ] Confirm antenna keepouts remain copper-free where required.
- [ ] Confirm intended via tenting/exposure.
- [ ] Confirm test/programming points remain accessible.
- [ ] Confirm board name/revision appears correctly.

## Final 60-second release review

- [ ] Connector orientation and pinout
- [ ] Power polarity
- [ ] IC pin 1
- [ ] LED/diode/electrolytic/battery polarity
- [ ] High-consequence footprints
- [ ] PTH hole sizes
- [ ] Mounting-hole locations/plating
- [ ] Programming/recovery access
- [ ] GND and rail test points
- [ ] Board revision
- [ ] Gerbers and drill files
- [ ] ERC/DRC findings resolved
- [ ] Zero unintended unrouted nets
