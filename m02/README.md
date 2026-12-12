### 1. What does `always @(*)` do, and why not list the signals by hand?

* **What it does:** `always @(*)` (or `always @*`) creates an **implicit sensitivity list**. It automatically includes every signal read (evaluated on the right-hand side of assignments or inside `if`/`case` conditions) within that procedural block.
* **Why not list signals by hand:**
  * **Simulation vs. Synthesis Mismatch:** If you manually write a sensitivity list (e.g., `always @(a or b)`) and forget an input signal `c`, the simulator will not re-evaluate the block when `c` changes. However, the synthesis tool ignores the sensitivity list for combinational blocks and connects `c` to the physical gates anyway—causing your pre-synthesis simulation to disagree with your synthesized hardware.
  * **Maintainability:** As logic evolves and new signals are added inside the block, `@(*)` automatically updates without risking human error. *(Note: In SystemVerilog, `always_comb` is preferred as it also triggers at `t = 0` and checks against unintended latches).*

---

### 2. How do you accidentally create a latch? How do you prevent it?

* **How it happens:** A latch is inferred in a combinational `always @(*)` block whenever an output signal is **not assigned a value on every possible execution path**. Because Verilog `reg` variables retain their previous value until overwritten, the synthesis tool builds a level-sensitive latch to hold the old state during the unassigned branches. Common causes:
  * An `if` statement without a matching `else`.
  * A `case` statement missing a `default` branch or leaving some cases uncovered.
* **How to prevent it:**
  1. **Assign default values at the top of the block:** Set every output to a known default (e.g., `out = 1'b0;`) at the very beginning of `always @(*)` before any `if` or `case` statements.
  2. **Cover all branches:** Always include a final `else` clause in `if-else` chains and a `default` case in `case` statements.
  3. **Use SystemVerilog `always_comb`:** Synthesis and lint tools will flag an error or warning if a latch is inferred inside an `always_comb` block.

---

### 3. What's the difference between `casex` and `casez`?

Both are variations of the `case` statement used for priority encoders and don't-care bit matching, differing in which bit values they treat as wildcards ("don't care"):

| Statement | Ignored / Wildcard Bits | Risk & Best Practice |
| :--- | :--- | :--- |
| **`casez`** | Treats **`z`** and **`?`** as don't-care bits. | **Preferred for synthesis.** Safely matches high-impedance or explicit `?` wildcards without masking unknown (`x`) bugs. |
| **`casex`** | Treats **`x`**, **`z`**, and **`?`** as don't-care bits. | **Avoid in RTL design.** Because it treats `x` as a wildcard, an uninitialized or corrupted (`x`) signal during simulation will falsely match the first branch instead of propagating `x`, hiding real hardware bugs until gate-level simulation or silicon. |

---

### 4. Write a 4:1 mux two different ways

#### Way 1: Continuous Assignment (Ternary Operator)
```verilog
module mux4to1_assign (
    input  wire [3:0] d,
    input  wire [1:0] sel,
    output wire       y
);
    assign y = (sel == 2'b00) ? d[0] :
               (sel == 2'b01) ? d[1] :
               (sel == 2'b10) ? d[2] : d[3];
endmodule


#### Way 2: Procedural Block (always@(*) with case )
module mux4to1_case (
    input  wire [3:0] d,
    input  wire [1:0] sel,
    output reg        y
);
    always @(*) begin
        case (sel)
            2'b00:   y = d[0];
            2'b01:   y = d[1];
            2'b10:   y = d[2];
            2'b11:   y = d[3];
            default: y = 1'b0;
        endcase
    end
endmodule
