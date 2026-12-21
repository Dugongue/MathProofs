# Crossovers among refreshed HypoWorlds axes

The six source-listed open axes in this release are the general Hadamard conjecture, `BQP = PP`, four MUBs in `ℂ¹⁰`, the maximum MUB count in `ℂ¹⁴`, the odd-extension idempotent conjecture for perfect evolution algebras, and the PORC conjecture for their finite-field class counts. Their dated sources and status are in the [audit](StatusAudit.md). The following statements come from crossing these worlds with older propositions or each other.

| Crossing | Sufficient conclusion with precise scope |
| --- | --- |
| `P = PP` and `BQP ≠ PP` | Impossible: `P⊆BQP⊆PP` makes `P = PP` imply `BQP = PP`. |
| One-way puzzles and `BQP = PP` | Impossible by the cited implication from one-way puzzles to `BQP ≠ PP`; the converse from separation to puzzles remains open. |
| Hadamard world and `ℂ¹⁰` MUB world | The Hadamard equivalence proved here does not decide a complex quartet in dimension ten. Under either sign, a quartet cannot contain an `8+3` common-antiunitary fixed-ray pair, by the three-column unitary theorem. |
| MUB counts in dimensions ten and fourteen | For every `k`, `μ(10)≥k` and `μ(14)≥k` together imply `μ(140)≥k` by tensoring corresponding bases. In particular `μ(140)<4` is incompatible with four MUBs in each smaller dimension; no converse is asserted. |
| Odd-extension and PORC conjectures | For weighted cycles over `𝔽_q`, the class count is periodic and exactly one class has a nonzero idempotent. Thus any failure of full PORC counting occurs outside this stratum; if `q−1` has an odd divisor, an idempotent-free cycle exists. |
| Power classes and field-extension worlds | A nontrivial `(2ⁿ−1)`st-power class, in characteristic prime to `2ⁿ−1`, explicitly gives both a separable odd-degree extension and an idempotent-free perfect cycle. Rotation-defect orders give a sufficient degree condition preserving nonisomorphism. |

The [Hadamard note](HadamardWorlds.md), [quantum-output worlds](OpenBQPvsPPWorlds.md), [fixed-ray theorem](NearFullQuantitative.md), [dimension-fourteen count world](MUB14Axis.md), [tensor error transfer](TensorErrorTransfer.md), [PORC slice](CyclePORCSlice.md), [power-class theorem](PowerClassOddExtension.md), and [rotation profile](RotationDefectProfile.md) supply proofs and boundaries. These are informal mathematical arguments; the finite atlas's unit-propagation counts are separate syntactic calculations.
