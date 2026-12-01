# Verification

All algorithm theorems here are written proofs. The first-Koszul witness and its degree and sign exponents received an independent mathematical review. Every first-Koszul control used exact modular elimination. The independent checker in [check_witness.py](Koszul/check_witness.py) verifies 72 explicit witnesses over the prime fields of orders 3, 5 and 7. The largest Koszul matrix tested had side 952.

The Lean 4.33.0 kernel and independent transitive axiom audit verified the following statements in [KoszulCore.lean](KoszulCore.lean).

| Theorem in SmallKoszul | Transitive axioms |
| --- | --- |
| antiDiagonal_outer | propext, Classical.choice, Quot.sound |
| symmetric_interval_zero | propext, Classical.choice, Quot.sound |
| shift_zero | propext, Quot.sound |

The audited source SHA-256 is 4ffbabc048dc2cc339df9184f3efc97db8ca5a7d377233d54d559a4cf27e6db4. These lemmas check the interval elimination and the homogeneous shift argument. The witness tensor construction, the compiler and the algorithm's correctness are written mathematics.

The [étale control](Arithmetic/check_etale_minima.py) checks the sharp principal threshold formula by comparing 10,027 distinct equal-sign cycle-list pairs through side 14. The [modular assembly controls](Encoding/controls.py) test the explicit finite constructions and norm schedule. The proofs give the stated unbounded results.
