# Hack ALU with Overflow Detection

A modified 16-bit Hack ALU based on the Nand2Tetris ALU. The main addition is a dedicated `ov` flag for detecting signed arithmetic overflow.

# Features

* Standard Hack ALU operations
* `zr` and `ng` status flags
* Signed overflow detection using `ov`
* Tested using the Nand2Tetris Hardware Simulator


# How to Run

1. Open the Nand2Tetris Hardware Simulator.
2. Load `ALU.hdl`.
3. Load `ALU.tst`.
4. Run the test script.
5. Check the output/diff table.
6. The standard tests should show:

```text
Simulation successful: The output file is identical to the compare file
```

### Testing Overflow

The overflow logic was also tested manually:

```text
20,000 + 20,000    -> ov = 1
10,000 + 20,000    -> ov = 0
-20,000 + -20,000  -> ov = 1
-20,000 + 20,000   -> ov = 0
```

The project is currently the baseline version, with further ALU enhancements planned for the next stage.
