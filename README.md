# Sequential tail lights

**[Run the simulation](https://hrr-lab.github.io/taillight-fsm.html)** · [Portfolio](https://hrr-lab.github.io/#work) · [GitHub profile](https://github.com/HRR-Lab)

Set a request and advance the clock. The controller samples new requests only while idle.

This seven-state Moore machine follows the project described by Hasan Rayhan Rabbe and Sabbir Ahmed. The RTL and tests are new implementations written for this portfolio.

| Idle request | Lamp sequence after each rising edge |
| --- | --- |
| Neither | `000000` |
| Left or both | `100000 → 110000 → 111000 → 000000` |
| Right | `000100 → 000110 → 000111 → 000000` |

Change the request halfway through a turn. The current sequence completes before another can begin. An active-low asynchronous reset takes priority over the clock.

## RTL simulation

With Icarus Verilog installed, run these commands from the repository root.

```sh
iverilog -g2012 -s tb -o sim controller.v tb.sv
vvp sim
```

The self-checking testbench expects 12 checks and writes `lamps.vcd` for GTKWave. The JavaScript tests cover 28 input/state pairs with reset asserted and released, two traces and the RTL state constants. They do not execute the HDL. The RTL testbench has not been run in the publishing environment.

## Run and test locally

Download the repository and open `index.html` beside `model.js` in a browser. Change the controls and use Reset to restore the example. No package installation is needed.

Run `node test.cjs` from this directory with Node.js 18 or newer. A failed assertion exits with a nonzero status.

## Files and provenance

- `model.js` contains the calculation logic shared by the browser and tests.
- `index.html` renders the interactive diagram.
- `test.cjs` checks the model using Node’s built-in assertions.

This is an AI-assisted educational reconstruction based on the published project description. The hosted copy embeds the same JavaScript so it can run as a single page.

## Inspect the data

Use **Download CSV** to export the state and six lamp bits at every clock edge since reset. The browser generates the file locally.
