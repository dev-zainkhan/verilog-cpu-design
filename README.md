\# Simple CPU Design in Verilog (ModelSim)



A basic CPU implementation in Verilog HDL, simulated using ModelSim. The CPU supports a small instruction set and is built using modular components including a counter, decoder, RAM, and control signal unit.



\---



\## 📁 Project Files



| File | Description |

|------|-------------|

| `counter.v` | 4-bit synchronous counter (Program Counter driver) |

| `decoder4x16.v` | 4-to-16 line decoder (instruction timing decoder) |

| `control\_signal.v` | Control signal generator (T0–T15 timing pulses) |

| `ram.v` | 16×8-bit RAM with preloaded program |

| `cpu.v` | Main CPU — fetch, decode \& execute unit |

| `tb\_cpu.v` | Testbench for simulation |



\---



\## 🧠 Instruction Set \& Program Memory



!\[Instruction Set and Memory Contents](images/instruction\_set.png)

\---



\## 🗂️ Preloaded Program (RAM Contents)



| Address | Content | Instruction |

|---------|---------|-------------|

| 0 | `0010\_1110` | LOAD 14 → AC ← M\[14] (AC = 6) |

| 1 | `0011\_1100` | NOT → AC ← \~AC |

| 2 | `0101\_0110` | BSA 6 → M\[6] ← PC, PC ← 7 |

| 3 | `0110\_1101` | STORE 13 → M\[13] ← AC |

| 4–6 | `0` | Empty |

| 7 | `0100\_0001` | BUN 1 → PC ← 1 |

| 8 | `0` | Empty |

| 9 | `2` | Data: 2 |

| 12 | `13` | Data: 13 |

| 13 | `24` | Data: 24 |

| 14 | `6` | Data: 6 |



\---



\## 🏗️ Architecture Overview



clk ──► counter\_4bit ──► dec4x16 ──► control\_signal (T0–T15)

│

▼

cpu ◄──── ram (16×8)

(fetch → decode → execute)





\### CPU Timing Cycles



| Timing | Phase | Operation |

|--------|-------|-----------|

| \*\*T0\*\* | Fetch | AR ← PC |

| \*\*T1\*\* | Fetch | IR ← M\[AR], PC ← PC+1 |

| \*\*T2\*\* | Decode | Opcode ← IR\[7:4], AR ← IR\[3:0] |

| \*\*T3\*\* | Execute | Instruction-specific (e.g. NOT executes here) |

| \*\*T4–T5\*\* | Execute | Multi-cycle instructions (LOAD, BSA, BUN) |



\---



\## 🛠️ Tools Used



\- \*\*HDL:\*\* Verilog

\- \*\*Simulator:\*\* ModelSim (Intel/Altera)



\---



\## 🚀 How to Simulate



1\. Open \*\*ModelSim\*\*

2\. Create a new project and add all `.v` files

3\. Compile in this order:

&#x20;  - `counter.v`

&#x20;  - `decoder4x16.v`

&#x20;  - `control\_signal.v`

&#x20;  - `ram.v`

&#x20;  - `cpu.v`

&#x20;  - `tb\_cpu.v`

4\. Run simulation:

```tcl

vsim work.\_cpu\_t\_b

add wave \*

run 300ns

```



\---



\## 👤 Author



\*\*Zain Ul Abideen\*\*  

\[GitHub](https://github.com/dev-zainkhan)

