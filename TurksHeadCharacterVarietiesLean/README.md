# Character-variety dimension of odd Turk’s head knots

For odd coprime integers \(p,q\ge 3\), the complex \(\mathrm{SL}_2\) character variety of the Turk’s head knot \(Th(p,q)\) has dimension at least two. This is the nontrivial odd-knot case of Conjecture 3.6 in Philip Choi, Joan Porti, and Seokbeom Yoon’s *Knots with large character varieties*. Their paper supplies the conjecture, the braid decomposition, and a proof for \(Th(3,5)\). [Conjecture 3.6](https://arxiv.org/html/2602.00976v1#S3.SS2)

The proof conjugates the signed braid action to two parity blocks and transports its trace algebra by word substitutions in both directions. An odd-prime coloring gives a dihedral fixed point. A localized chart has \(3p+1\) coordinates and at most \(3p-1\) defining equations at that point. The resulting prime quotient has dimension at least two, and an algebraic fraction-field extension transfers the bound to the full trace algebra.

[TurksHeadCharacterVarieties.lean](TurksHeadCharacterVarieties.lean) proves `turks_head_characterAlgebra_two_le` in the trace-coordinate model of the signed closed-braid representation space. The standard Artin presentation identifies the determinant-one fixed tuples with knot-group representations. The standard trace-coordinate description identifies the resulting algebra with the coordinate ring of the reduced character variety. [Culler–Shalen, §1.4](https://annals.math.princeton.edu/1983/117-1/p05)

The file imports Mathlib and was checked with Lean 4.33.1 and Mathlib commit 0df444a360eaa60ab8c11dca51a86af692955474. The theorem’s axiom audit reports only `Classical.choice`, `propext`, `Quot.sound`.
