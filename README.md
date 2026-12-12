### 1. What's the difference between `wire` and `reg`?

* **`wire` (Net Type):** Represents a physical electrical connection between hardware elements. It does not store a value and must be continuously driven—either by a module output port or an `assign` statement (continuous assignment).
* **`reg` (Variable Type):** Represents a data storage element in Verilog simulation that retains its value until another value is assigned to it. It is driven inside procedural blocks (`always` or `initial`).
* **Crucial Hardware Caveat:** A `reg` does **not** automatically synthesize into a physical flip-flop or latch. If a `reg` is assigned inside a purely combinational `always @(*)` block with no inferred memory, the synthesis tool maps it to combinational logic (wires and gates). It only synthesizes into a flip-flop when driven inside a clock-edge-sensitive block (e.g., `always @(posedge clk)`).

---

### 2. What's the difference between an `initial` block and an `always` block?

| Feature | `initial` Block | `always` Block |
| :--- | :--- | :--- |
| **Execution** | Executes **once** starting at simulation time `t = 0` and terminates when its statements finish. | Executes **repeatedly** in an infinite loop throughout the entire simulation, triggered by its sensitivity list (e.g., `@(posedge clk)` or `@(*)`). |
| **Synthesizability** | **Not synthesizable** for ASICs (used strictly in testbenches for stimulus generation, waveform dumping, and simulation control). *Note: Some FPGA tools allow `initial` blocks to set power-on BRAM/register defaults.* | **Synthesizable** (when written using standard RTL coding styles) into combinational logic or sequential flip-flops/latches. |

---

### 3. Name 2 things you can write in Verilog that won't synthesize.

1. **Time Delays (`#`):** Statements like `#10 a = b;` instruct the simulator to wait 10 time units before executing. Physical logic gates have propagation delays dictated by silicon physics and routing, so synthesis tools either ignore `#` delays or throw an error.
2. **System Tasks (`$display`, `$monitor`, `$finish`, `$readmemh`):** Simulation-only commands used for printing debug messages to the console, halting simulation, or reading test vectors from host files have no physical hardware equivalent.
3. *(Bonus)* **`initial` blocks & `fork...join`:** Procedural blocks that run once at `t = 0` or spawn parallel simulation threads cannot be mapped to physical hardware gates in standard ASIC flows.
