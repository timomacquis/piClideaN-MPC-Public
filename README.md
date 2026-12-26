# πClideaN

**Version 1.6.0 ·** Sixteen-lane Euclidean and step MIDI sequencer for Akai Force and MPC · [Release notes](docs/RELEASE-NOTES-1.6.0.md)

![PATTERN in TRIG: lane A01, its expression and Euclidean settings](docs/images/pattern.png)

## Features

- **“Façade” interface**: large knobs on raised plates, lane pads in their own colours, MOD graphs computed by the engine.
- Sixteen lanes with 1–32 steps each, independent length, division and groove: polymeters that drift and meet again.
- Euclidean LENGTH, HITS and ROTATE, with seven divisions including triplets (1/32 to 1/2).
- **Step tools TRIG, ACCENT, FILL and SELECT**: draw hits, accents (velocity 127) and FILL rolls by hand; they show on PATTERN and on the lane pages.
- SELECT edits one step: STEP, VELOCITY, PROBABILITY and GATE, an orange dot for its own settings, CLEAR STEP.
- **SWING and FILL RATE on two levels**: for the whole pattern on BANK (MIXED when lanes differ), or per lane in the GROOVE block of the lane pages.
- BANK: twelve patterns A–L with chaining, the next pattern blinking, COPY / PASTE / CLEAR, MASTER velocity.
- One factory preset, INIT: sixteen silent lanes, ready for your own rhythms.
- Per-lane velocity, probability, humanize and gate; GATE / HOLD per lane.
- Selective two-stage RAND, per-lane A/B versions with guided ALTER, and RDM 8 for lanes 01–08 together.
- Four modulation slots, each with two LFOs, eleven shapes, cross-LFO modulation, MIX, and destinations including FILL RATE and threshold-based Note On.
- Forward, reverse, two pendulum modes and shuffled playhead; automatic rotation that carries accents, rolls and step settings along.
- Scales and modes across the sixteen lanes, with a selectable root and register.
- Contextual Q-Links on every page, user presets and project state storage.

The plugin generates MIDI only. Use a separate target instrument or sample track to produce sound.

## Screens

Drawn on a PC by the plugin itself.

### BANK — twelve patterns, chains, pattern swing and fill rate

![BANK](docs/images/bank.png)

### PATTERN — SELECT, settings of one step

![PATTERN in SELECT](docs/images/select.png)

### 01–08 — eight lanes, playhead, rotation and lane groove

![01–08](docs/images/lanes.png)

### MOD — two LFOs per slot

![MOD](docs/images/mod.png)

### CONFIG — MIDI notes, GATE / HOLD and scales

![CONFIG](docs/images/config.png)

## Installation

One folder holds both builds: **ARM32** (Gen1 / Force) and **ARM64** (Gen2). Gen2 has not been tested on a device.

Unzip, copy the folder **`Timo - VST - πClideaN`** into **`VST2 Plugins`** at the root of a drive (User Memory: `/sdcard/VST2 Plugins`), then restart MPC. See the [installation guide](docs/INSTALLATION.md).

## Documentation

- [User manual](docs/USER-MANUAL.md)
- [Release notes 1.6.0](docs/RELEASE-NOTES-1.6.0.md)
- [Third-party notices](THIRD_PARTY.md)

## Requirements

Akai MPC OS 3.10.1 or later with **Preferences → Enhancements (Beta) → Enable Enhancements** and **External Plugin Support** switched on. Tested on an Akai Force (Gen1). The plugin folder must be on a drive that allows executable plugins; the internal User Memory always does.

## License

MIT. See [LICENSE](LICENSE) and [THIRD_PARTY.md](THIRD_PARTY.md).
