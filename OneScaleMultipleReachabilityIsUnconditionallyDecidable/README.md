# Multiple reachability with one scale and torsion arguments is unconditionally decidable

**Status:** informal, not independently audited. The proofs rest on published theorems (van den Dries; Hieronymi; Gallego-Hernández–Mansutti). They do not use the announced effective Subspace theorem.

## Summary

Let M ∈ Q^{d×d} and let P_M = {M^n : n ∈ N} ⊂ R^{d×d} be its orbit of powers. Every multiple reachability question about M is a sentence in the real field expanded by the predicate P_M. This covers ordered visits, at least m visits, infinitely many visits, exactly m visits, and the versions quantified over all points of the source.

We determine exactly when the first-order theory of (R, +, ·, <, P_M) is decidable. Suppose some nonzero eigenvalue of M has modulus different from 1. Then the theory is decidable if and only if three conditions hold:
- M is semisimple on its invertible part;
- every nonzero eigenvalue λ has λ/|λ| a root of unity;
- the eigenvalue moduli generate a group of rank one.

In every other case the structure defines Z, so its theory is undecidable and it defines every projective set.

The decidable class contains every diagonalizable matrix with real spectrum and modulus rank one, for example diag(2, −4, 1/2). It also contains rotations by rational multiples of π composed with a common scaling, for example [[0, −2], [2, 0]].

For this class we obtain decidability of OMR_m, MR_m, MR_∞ and every other first-order orbit question, in every dimension. Ordered multiple reachability is moreover decidable in exponential space in the size of an explicit existential sentence. Goel (Hexagon 2612.00955, Theorem 1.1) proved OMR_m for this class only under the announced effective Subspace theorem. Our proof removes that input and gives the first elementary complexity bound for any part of Theorem 1.1.

The other side of the dichotomy explains why Goel's harder cases need Diophantine input. Two examples are scaled irrational rotations such as the map of his Figure 2, and diag(2, 3). For these, the real field with the orbit predicate defines Z. Goel's theorems therefore decide a positive existential fragment of a structure that is as wild as second-order arithmetic. No method that decides the full theory can reach them.

## Results

Write 𝒯 for the class of M ∈ Q^{d×d} such that (i) every Jordan block for a nonzero eigenvalue has size 1, (ii) λ/|λ| is a root of unity for every nonzero eigenvalue λ, and (iii) the moduli of the nonzero eigenvalues generate a subgroup of R_{>0} of rank at most 1.

| # | Statement | Status |
|---|---|---|
| 1 | For M ∈ 𝒯, the theory of (R̄, P_M) is decidable, uniformly in M. Here R̄ = (R, +, ·, <) | PROVED modulo the decidability of (R̄, α^Z) for real algebraic α > 1, uniformly in a presentation of α: van den Dries 1985 (not opened), in the effective form of Avigad–Yin, arXiv:cs/0610117, end of Section 4 (opened), which states that their quantifier elimination goes through unchanged for every real algebraic α > 1 given by a polynomial and an isolating interval |
| 2 | For M ∈ 𝒯 of modulus rank 1, the two-sorted structure (R̄; N, +, <; (n, x) ↦ M^n x) has a decidable theory. Hence the following are decidable unconditionally, in every dimension and for all semialgebraic S, T_j: OMR_m, MR_m, MR_∞, "exactly m visits for some x ∈ S", "every x ∈ S visits T at least m times", "every x ∈ S visits T at most k times" (for each k), and visits at times constrained by Presburger conditions such as "only even times" | PROVED from 1 |
| 3 | For M ∈ 𝒯, OMR_m reduces in time polynomial in the input size and in L to the satisfiability of an existential sentence of (R̄, α^Z). Here L is the lcm of the orders of the roots of unity λ/|λ|. It is therefore decidable in space 2^{poly(input size · L)}, which is exponential space for every fixed dimension | PROVED modulo Gallego-Hernández–Mansutti, Theorem 1(1) |
| 4 | Suppose some nonzero eigenvalue of M has modulus ≠ 1 and M ∉ 𝒯. Then (R̄, P_M) defines Z | PROVED modulo Hieronymi, arXiv:0906.4972, Theorems 1.1, 1.3 and 1.6. The non-semisimple case has a direct two-line proof, which is Hieronymi–Walsberg–Xu, arXiv:1809.02273, Corollary 4.3 |
| 5 | Theorems 1 and 4 together: if some nonzero eigenvalue of M has modulus ≠ 1, then Th(R̄, P_M) is decidable iff M ∈ 𝒯. Otherwise (R̄, P_M) defines Z | PROVED (assembly of 1 and 4) |
| 6 | When all nonzero eigenvalue moduli are 1: if the arguments are torsion, P_M is finite and everything is decidable by Tarski. If some argument is not torsion, the closure of P_M is a compact torus coset and the full theory is not classified here | Torsion case PROVED; non-torsion case OPEN in this package |

## Corollaries

- **Goel's Figure 2 map is on the wild side.** The planar map M = [[0.72, −0.87], [0.87, 0.72]] has modulus rank 1, and its rotation part is not torsion. So (R̄, P_M) defines Z (case (b) of Theorem 4). Goel's Theorem 1.1 decides its OMR_m, which is a positive existential fragment (see the companion package MultipleReachabilityIsTheExistentialTheoryOfAnOrbit). Any decision method for that map must therefore be specific to a fragment. Questions such as MR_∞ for 2R_θ ⊕ (2), Goel's Question 8.1(3), are ∃∀∃ sentences in a structure that defines Z.
- **Real spectrum, rank 2** (diag(2, 3)): the structure defines Z (Hieronymi, Theorem 1.3). Goel's Theorem 1.2(1) and Theorem 1.3(2) decide two specific fragments of it.
- **Non-diagonalizable M** (the setting of the Karimov–Kelmendi–Ouaknine–Worrell undecidability): a single nontrivial Jordan block at a nonzero eigenvalue makes N definable by a quotient of two matrix entries. The companion package shows that this already makes the positive existential fragment Σ⁰₁-complete.
- **Why no Diophantine input is needed.** With one scale α and torsion arguments, every exponential sum that occurs is a value of a one-variable Laurent polynomial at a power of α. Liouville's inequality then bounds the exponent spread of every non-degenerate vanishing or near-vanishing sum. Such sums arise as soon as two moduli are independent, or a rotation part is not torsion. There they involve a group of rank ≥ 2, and a lower bound needs Baker or Subspace-type input. This is exactly the boundary of Theorem 5.

## Prior art and what is new

- Known: decidability of (R̄, α^Z) (van den Dries 1985, extended to all algebraic α and made effective by Avigad–Yin). Hieronymi's theorems on defining Z. Hieronymi–Walsberg–Xu's dichotomy for discrete subgroups of GL_n(C), which we specialise and complete for cyclic semigroups of rational matrices in a self-contained way. The ExpSpace bound for the existential theory of (R̄, ξ^Z) (Gallego-Hernández–Mansutti). Goel's Theorems 1.1–1.3, which are conditional on the announced input except Theorem 1.3. Karimov–Kelmendi–Ouaknine–Worrell, who decided the plane for rotations and halfplane targets.
- New here: the observation that every multiple reachability problem is a sentence of (R̄, P_M). The resulting unconditional decision procedure, in every dimension, for the class 𝒯, for OMR_m and every other first-order orbit property. The elementary complexity bound. The exact classification of the matrices whose orbit structure is tame, which places each of Goel's theorems on the tame or wild side.

## Open questions

1. Modulus rank 0 with a non-torsion rotation part (all of Goel's rotation cases): is Th(R̄, P_M) decidable? For b = 1 the structure is an expansion by a dense cyclic subgroup of the circle (Belegradek–Zilber, Günaydın; cited by name, not opened). Decidability would need the Mann data of the cyclic group, which is a rank-one unit equation.
2. In the wild cases, where does Z first become definable? For 2R_θ, is there an ∀∃-definition of Z, or does every definition need more alternations? A positive answer at the ∃∀∃ level would make MR_∞-type questions the first candidates for undecidability with diagonalizable maps.
3. Is the ExpSpace bound for OMR in 𝒯 optimal, or is OMR in 𝒯 in the existential theory of the reals (PSPACE) for fixed m?

## Credits

- D. Goel, Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension, Hexagon 2612.00955 (Theorems 1.1–1.3, Question 8.1, Figure 2).
- T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell, Multiple reachability in linear dynamical systems, arXiv:2403.06515.
- P. Hieronymi, Defining the set of integers in expansions of the real field by a closed discrete set, PAMS 138 (2010), arXiv:0906.4972 (Theorems 1.1, 1.3, 1.6; statement of van den Dries's theorem on p. 1).
- P. Hieronymi, E. Walsberg, S. Xu, Expansions of the real field by discrete subgroups of GL_n(C), arXiv:1809.02273 (Theorem A, Corollary 4.3).
- L. van den Dries, The field of reals with a predicate for the powers of two, Manuscripta Math. 54 (1985) (cited by name, not opened). J. Avigad, Y. Yin, Quantifier elimination for the reals with a predicate for the powers of two, arXiv:cs/0610117.
- J. Gallego-Hernández, A. Mansutti, On the existential theory of the reals enriched with integer powers of a computable number, STACS 2025, LIPIcs 327, paper 37, arXiv:2502.02220 (Theorem 1).
- Related packages: IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable; SingleOccurrenceExistentialPresburgerWithPowersIsDecidable; companion MultipleReachabilityIsTheExistentialTheoryOfAnOrbit.

Proofs: [Proof.md](Proof.md).
