# Tropical shadows of Manin's bilinear systems

**Status:** informal, not independently audited. Written proofs. Theorem 3 uses the fixed-pair construction of [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §1–2 (a project result resting on Koymans–Pagano, arXiv 2412.01768, Theorem 1.2). We did not re-audit that construction here. Nothing here is Lean.

## Question

A ring carries idempotent shadows: the p-adic valuation v_p : Z → (Z ∪ {∞}, min, +) and the archimedean log|·| : Q → (R ∪ {−∞}, max, +). Neither is a semiring homomorphism. Each is a homomorphism to a tropical **hyperfield**, and it turns an equation Σ c_i m_i(x) = 0 into the condition "the extreme value is attained at least twice". Does tropicalising an undecidable Manin system give a decidable problem, and exactly what is lost?

## Answer

| Shadow | Shadow test | Relation to solvability | Reference |
|---|---|---|---|
| v_p, one prime | in NP (guess minimisers, then an integer linear system) | necessary, never sufficient on an undecidable fixed-shape family | Theorems 1–3 |
| (v_p)_{p∈Π}, any finite set Π of primes | in NP | the same: a single fixed shadow has a Σ⁰₁-complete fibre | Theorem 3 |
| log\|·\| of the data (archimedean) | — | fibres finite (data determined up to sign) | Remark 4 |

**Theorem 3 (exact tropical shadow).** Fix any nonzero integral B and any finite set Π of primes. There is one fixed Π-adic shadow τ such that the B-systems with shadow τ form a uniformly computable family Σ(n), n ∈ N, with Σ(n) solvable iff n lies in the halting set. Every non-archimedean shadow at finitely many places therefore forgets exactly the undecidable part: it is constant, and tropically solvable, on a Σ⁰₁-complete family. The archimedean size of a single right side is all that varies along the family.

---

## 1. The shadow of a system

Write a B-system Σ in coordinates. Each output coordinate q of each vector equation becomes a polynomial equation

  E_q :  Σ_μ c_μ x^μ = 0

in the integer coordinates of all left and right unknowns. Each x^μ is a product of one left and one right coordinate, and there is one constant monomial (minus the right side). Like monomials are combined, so each c_μ is a fixed integer combination of entries of B and of the coefficients a_{ij}.

The **p-shadow** of Σ is the list of tropical polynomials

  trop_p(E_q)(w) = min_μ ( v_p(c_μ) + ⟨μ, w⟩ ),   w ∈ (N ∪ {∞})^{unknowns}.

A **tropical solution** is a w such that, in every E_q, the minimum is attained by at least two monomials or is ∞. This is a solution of the shadow system over the tropical hyperfield, in the sense of Viro and of Baker–Bowler.

**Theorem 1 (necessity).** If Σ has an integer solution x, then w = v_p(x) (coordinatewise, with v_p(0) = ∞) is a tropical solution of its p-shadow.

*Proof.* v_p(c_μ x^μ) = v_p(c_μ) + ⟨μ, w⟩. If integers with zero sum have a unique term of minimal valuation, the valuation of the sum equals that minimum, which is finite. This is impossible since the sum is 0. □

**Theorem 2 (decidability).** Tropical solvability of a p-shadow, or of a joint Π-shadow (a separate w_p for each p ∈ Π, since valuations at different primes are independent), is in NP.

*Proof.* Guess which coordinates of w are ∞, and for each E_q two monomials attaining the minimum. What remains is a system of linear equalities and inequalities with integer data in the finite coordinates of w ≥ 0. Integer feasibility of such systems is in NP (Borosh–Treybig; Papadimitriou). □

## 2. The fixed shadow with an undecidable fibre

**Theorem 3.** Let B be a fixed nonzero integral bilinear map and Π a finite set of primes, N = ∏_{p∈Π} p. There are a fixed finite list of coefficient arrays, a fixed vector δ ∈ Z^p ∖ {0} and fixed right sides, such that the systems

  Σ(n): [fixed equations] together with the single equation B(P_W e_a, f_b) = (1 + N n) δ,

for n ∈ N, satisfy: Σ(n) is solvable iff n ∈ K (the halting set). All Σ(n) have the same Π-shadow.

*Proof.* Start from the fixed-pair construction (ManinExtensions §1–2). For the given B there are a centre element s ∈ C, frame indices a, b with δ := B(P_s e_a, f_b) ≠ 0, and a fixed existential conjunction over C forcing a centre input Z = n′ s with n′ ∈ W_e. Fix e to an index of a complete set, so W_e = K. In that construction the parameter n enters only through the right side of B(P_Z e_a, f_b) = n δ.

Replace that one equation by a fixed linear gate W = s + N·Z (N fixed additions; the gate equations have coefficients ±1 and no varying data) and the equation

  B(P_W e_a, f_b) = (1 + N n) δ.

Its left side equals δ + N n′ δ = (1 + N n′) δ. Since δ ≠ 0 and Z^p is torsion-free, it holds iff n′ = n. So Σ(n) is solvable iff n ∈ K. Every coefficient array and every other right side is independent of n.

Shadow: the only data depending on n are the coordinates (1 + N n) δ_q of one right side. For p ∈ Π, v_p(1 + N n) = 0, so v_p((1 + N n) δ_q) = v_p(δ_q) is independent of n. Every other c_μ is independent of n. Hence the Π-shadow of Σ(n) does not depend on n. Since K ≠ ∅, some Σ(n) is solvable, and by Theorem 1 the common shadow is tropically solvable. □

**Corollary.** No procedure that reads only Π-adic tropical data (for any finite Π) of a B-system decides solvability, even on one fixed shape. The shadow test of Theorems 1–2 returns "possibly solvable" on a Σ⁰₁-complete family.

## 3. What survives: the archimedean shadow and all places together

**Remark 4.** The archimedean shadow log|c| of an integer datum c determines c up to sign. So a family with constant archimedean shadow on all data is finite, and Theorem 3 has no archimedean analogue. By the product formula, the shadows at *all* places together determine every nonzero datum up to sign. The undecidability in Manin's problem thus lives in the interaction of infinitely many places, or equivalently in the archimedean size of a single right side, never in finitely many non-archimedean valuations.

On solutions, the archimedean shadow is only an approximate tropical condition: Σ c_μ x^μ = 0 implies that the maximum of log|c_μ x^μ| is at most log(#terms) plus the second largest (the amoeba condition). So it gives a necessary test with slack, not an exact hyperfield condition.

## 4. Relation to the idempotent-semiring results

- Over the tropical **semiring** (two-sided max-plus equations), fixed nonzero integral B-systems are NP-complete ([IdempotentSemiringBilinearSystems](../IdempotentSemiringBilinearSystems/), Theorem 5).
- Over the tropical **hyperfield** (the shadow), solvability is in NP (Theorem 2 here).
- Neither shadow sees the undecidable integer problem. The finite-place shadow is constant on it, and the semiring version is a different problem.
- An idempotent semiring that does carry undecidability is the Boolean group semiring 𝔹[Z²] ([BooleanGroupSemiringsAndTheIdempotenceWall](../BooleanGroupSemiringsAndTheIdempotenceWall/)). There the multiplicative group, not a valuation, carries the arithmetic.

## Open questions

1. **Local solvability on the fixed family.** Is every Σ(n) of Theorem 3 solvable over Z_p for all p and over R? If so, Theorem 3 upgrades to a fixed-shape family on which every local test passes while global solvability is Σ⁰₁-complete. The p-adic solvability locus {n ∈ Z_p : Σ(n) solvable over Z_p} is closed and contains K.
2. **Hardness of the shadow test for fixed B.** Is tropical solvability of p-shadows of fixed-B systems NP-hard (with B fixed)? Theobald (J. Symbolic Comput. 2006) proves NP-completeness for tropical prevarieties in general, without a fixed bilinear B.
3. **Shadows with a tropical basis.** The shadow uses only the given equations. The full tropicalisation of the solution variety over Q_p (all consequences, i.e. a tropical basis) is a finer invariant. Over Z_p-points it is computable, since p-adic solvability is decidable (Ax–Kochen–Ershov). How much of the global problem does it see on the family Σ(n)?

## Credits and prior art

Manin's conjecture: arXiv 2007.10632, §7. Fixed-pair construction: [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md), resting on Koymans–Pagano, arXiv 2412.01768. Tropical hyperfield: O. Viro, *Hyperfields for tropical geometry I* (arXiv 1006.3034); M. Baker and N. Bowler, *Matroids over partial hyperstructures* (arXiv 1709.09707). Tropical prevarieties: T. Theobald, J. Symbolic Comput. 41 (2006). Integer programming in NP: Borosh–Treybig 1976; Papadimitriou 1981. Kapranov's theorem and the fundamental theorem of tropical geometry concern algebraically closed valued fields and are not used here.
