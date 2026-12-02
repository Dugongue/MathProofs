# Determinant recovery, code lattices, and tensor flattenings

## 9. Affine determinant recovery in fixed characteristic

A deterministic polynomial-time reduction to formal black-box PIT recovers a surjective affine determinant presentation from extension evaluations. It works in every fixed characteristic, including when the characteristic divides the determinant size. At a nonsingular basepoint, the terms through degree two in the expansion of the complementary minors span every minor quadric. With a supplied nonsingular basepoint, the algorithm needs just one final PIT call. [Proof](AffineDeterminant.md) · [Exact replay](check_determinant.py) · [Lean coefficient identities](DeterminantJets.lean)

## 10. Uniform code-to-lattice reductions

Permutation equivalence over every presented finite field reduces to one Euclidean lattice isomorphism instance of polynomial size in the code parameters and field bit length. The result also handles monomial equivalence with scalars in a polynomially enumerable subgroup, and unrestricted scalars under the stated marked-basis cycle conditions. For general monomial equivalence the alphabet-size-dependent lattice rank improves to \(O(n^2q)\). A uniform polynomial bound in \(\log q\) for unrestricted monomial equivalence remains open. [Proof](Lattice.md) · [Exact replay](check_lattice.py)

## 11. The even-dimensional Koszul ceiling

On even \(n\times n\times n\) tensors, the maximum rank ratio for projected Koszul flattenings is exactly \(2n-2\). The ceiling also holds for tensor products of exterior wedges across the modes and for block-diagonal sums of those maps. An explicit evaluation-and-derivative construction attains the projected ceiling over fields with at least \(n-1\) elements. Lovitz's question about arbitrary linear flattenings remains open. [Proof](Koszul.md) · [Exact replay](check_koszul.py)

## 12. Modular semisimple Lie graph encodings

The earlier portfolio already contains the isolate-free characteristic-three result in the coefficient-first layout. The new theorem handles all six cyclic FGS layouts for the original isolate-free representation. Adding one singleton adjoint block per vertex gives a constant-degree two-way ordinary polynomial calculus simulation that retains isolated vertices. Both results hold in every characteristic other than two and use two-sided inverse equations. [Proof](LiePC.md) · [Exact replay](check_lie_pc.py)

The main arguments are written proofs. Lean checked two auxiliary determinant coefficient identities. Exact finite replays check individual formulas, ranks and transports.
