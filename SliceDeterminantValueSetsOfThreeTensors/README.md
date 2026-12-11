# Slice-determinant value sets of three-tensors

**Status:** informal, not independently audited. **Open Question 1.9 remains open.**

**Cost caveat.** Computing Val_i(T) directly takes up to q^n slice-determinant evaluations (one per line of slices), and whether membership c ∈ Val_i(T) is NP-hard is open. So the test "T ≅ T′ and the Val sets agree" is a polynomial-time reduction TI_SL ≤ TI only on classes where the Val_i are polynomial-time computable; elsewhere it is a correct but exponential procedure on Val-faithful orbits.

## Problem
Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) asks whether special-linear tensor isomorphism TI_SL reduces to TI. It is open in the literature. Over F_q, T ≅_SL T′ holds iff some (hence every) transporter g0 has determinant triple d(g0) ∈ det Aut T.

This package studies the most basic coordinate covariant that can read part of d(g0), namely the set of slice determinants

  Val_i(T) = { det M : M an invertible mode-i slice of T } ⊆ F_q^*.

It asks exactly how much of the charge this covariant reads, and on how many tensors.

## Results
Notation: γ = gcd(n, q−1), P = (F^*)^n, H_i = multiplicative stabiliser of Val_i(T), and D(T) = {d : d2d3 ∈ H1, d1d3 ∈ H2, d1d2 ∈ H3}.

| Statement | Status |
|---|---|
| Lemma 1: Val_1(gT) = d2d3·Val_1(T) (similarly for modes 2, 3). Each Val_i is a union of cosets of P, so it reads only the Kummer part, modulo n-th powers. For γ = 1 it is always F^* or ∅. Val is existential, not algebraic, so it lies outside the blindness theorem for algebraic covariants of degree < q. | proved |
| Lemma 2: the three readings determine d(g0) exactly modulo D(T), and det Aut T ⊆ D(T). | proved |
| Theorem A: if det Aut T = D(T) ("Val-faithful"), then T ≅_SL T′ ⟺ T ≅ T′ and Val_i(T′) = Val_i(T) for all i. If T is not Val-faithful, the test fails on some T′ in the orbit. | proved |
| Proposition 3: for unital associative R, det Aut(m_R) = {d2d3 ∈ N_L, d1d3 ∈ N_R, d1d2d3 ∈ det Aut_alg R}. So all isotopes of R with det Aut_alg R = F^* are Val-faithful. This recovers the known unit-norm calibration as an instance. | proved (re-derivation of known results) |
| Theorem B: for uniform T, Pr[some Val_i(T) ≠ F^*] ≤ 3γ²/(β_n q^{n−1}) ≤ 10.4γ²q^{1−n}. The proof uses pairwise independence of slices on distinct lines and the second moment. | proved |
| Corollary C: on all but that fraction of tensors, every reading is trivial. The Val test is correct on the orbit iff det Aut T = (F^*)^3, i.e. exactly where TI_SL = TI holds on the orbit with no test at all. | proved |
| Deciding c ∈ Val_1(T) for general T; pointed (covariantly selected) slice readings on the generic core. | open |

**What this does not do.** It does not solve OQ 1.9, on any class not already handled. It is a precise account of the slice-determinant reading:
- the reading is exact on Val-faithful classes, such as the associative isotopes with full algebra determinant image, where earlier work already gave reductions;
- it carries no information on almost every orbit.

Any coordinate-reading reduction for the generic rigid core must therefore use pointed or higher-order data.

## Prior art and credits
- The unital normal form of a bimap and Albert's isotopy theorem are classical (A. A. Albert, 1942, non-associative algebras and isotopy). Unit-aligned isotopy and its use for tensor problems appear in Grochow–Qiao (arXiv 1907.00309).
- The recognition and calibration of associative multiplication isotopes, with two unit-norm tests and one prescribed algebra determinant, is in the earlier package TISLAtlas200 (expansion/Algebra.md, entry 82). The unit images via composition multiplicities are its entry 83, and the cube-zero rescaling corrections are entries 84–86. Proposition 3 here re-derives the needed part as an instance of Theorem A and claims no novelty for it.
- Theorem M5 (blindness of algebraic covariants to the Kummer part) is in TensorStructureQueriesSeeOnlyDeterminants.
- Covariant mark queries (pointed readings) are treated in CovariantMarkQueriesForTensorSearch.

## Open questions
1. The complexity of Val membership: is deciding c ∈ Val_1(T) NP-hard for general T and γ > 1?
2. A natural class of Val-faithful tensors, beyond algebra isotopes, on which Val is computable.
3. Pointed slice readings: determinants at covariantly selected slices on a dense set of rigid tensors.

## Credits
Informal mathematics written with AI assistance. See Proof.md for full proofs.
