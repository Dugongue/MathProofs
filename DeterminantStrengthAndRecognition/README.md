# Determinant strength, proof degree, and recognition algorithms

## 17. Strength of composite-size determinants

For \(n\ge5\), the homogeneous strength of \(\det_n\) is at least four over every field. In size nine this gives \(4\le \operatorname{str}(\det_9)\le9\). The lower bound uses the normal quadratic form on the rank-seven stratum to force a common divisor of all the smaller factors. Separately, a \(K\)-theory calculation gives an exact minimum of nine when degree type \(3+6\) is excluded, and gives a weighted degree bound for all sizes. The unrestricted exact value in size nine remains open. [Proof](DeterminantStrength.md) · [Exact replay](check_determinant_strength.py) · [Lean polar form identities](DeterminantPolar.lean)

## 18. Linear degree for multiplication tensors

An ordinary polynomial calculus refutation has degree \(O(N)\) for geometrically nonisomorphic cube-zero local algebra multiplication tensors of dimension \(N\) when one tangent multiplication map splits into orthogonal nonsingular blocks with distinct output lines. The result applies in every characteristic, with arbitrary radical-square dimension and arbitrary same-Hilbert-function targets. For smoothable inputs \(N\) is their border rank. The unrestricted linear degree bound remains open. [Proof](RawPC.md) · [Exact replay](check_raw_pc.py)

## 19. Logspace membership in unbounded nuclear towers

Deterministic logspace recognition and membership hold for canonical nuclear towers ending in a group when the sum of logarithms of their quotient sizes is \(O(\log |Q|)\) with a fixed constant. A fixed power shrinkage of the quotient sizes suffices, and examples have unbounded height. Positive instances have polynomial-size expression trees for all such towers, including towers that do not satisfy the workspace bound. The unrestricted tower and quasigroup cases remain open. [Proof](Quasigroup.md) · [Exact replay](check_quasigroup.py)

## 20. One-sided recognition of affine nets

A local adjacency eigenspace recovers all selected affine lines when its dimension is \(t-1\), where \(t\) is the number of selected directions. Given such a graph and any other raw adjacency matrix, the algorithm decides isomorphism and produces a witness in deterministic polynomial time. The eigenspace condition is automatic for Desarguesian nets with \((t-1)^2<s\), where the order is \(s^2\). For ordinary Peisert graphs in the stated net regime it gives a computable sufficient condition on the order. The full Peisert family remains open. [Proof](Peisert.md) · [Exact replay](check_peisert.py)

The main results are written proofs. Lean verified two auxiliary determinant polar form identities. The exact replays check portions of the proofs.
