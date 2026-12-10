# Decidability tables for ring and field operations

**Status: informal, not independently audited.** Theorems A, C(1), C(3) and D are proved in full in `Proof.md` using elementary arguments plus results cited by name. Theorem B(1) quotes `QuadraticExtensionsCanEraseUndecidability` (same collection). Cells marked *open* are open.

## Setting

For a commutative ring R, H10(R) is the set of finite systems of polynomial equations **with integer coefficients** that have a solution in R. Write I_R for this set viewed as an ideal of the lattice 𝔇 of finitely presented ℤ-algebras (A ≼ B iff there is a ring map A → B). From `DiophantineLatticeTransferLaws`: I_{R×S} = I_R ∩ I_S and I_{R⊗S} = I_R ∨ I_S (ideal join).

For a binary operation C there are six **cells**: UU→D, UU→U, DU→D, DU→U, DD→D, DD→U (D = decidable, U = undecidable). The **table** T(C) is the set of cells that occur. A cell is *forbidden* if it never occurs, and *forced* if it is the only cell of its row that occurs. A row is *free* if both of its cells occur.

## Main results

**Theorem A (product rings).**
1. With integer coefficients, DD→D is forced and DD→U is forbidden. Both U-rows are free.
2. *Connected factors.* If R and S are connected (no idempotents other than 0 and 1: domains, local rings, fields), there are two cases. If I_R ⊆ I_S, then H10(R×S) = H10(R). If I_R and I_S are incomparable, then H10(R) ≤_m H10(R×S), H10(S) ≤_m H10(R×S), and H10(R×S) ≡_T H10(R) ⊕ H10(S). Hence **UU→D is forbidden for connected factors**, and DU→D happens exactly when the decidable factor lies below the undecidable one (I_D ⊆ I_U).
3. *Finite products of connected rings.* H10(R) ≡_T the join of H10 over the ≼-minimal connected components of R. So R×S is decidable iff every minimal element of Comp(R) ∪ Comp(S) is decidable. **UU→D occurs exactly by cross-domination**: each undecidable minimal component of one factor lies strictly above a decidable component of the other factor.
4. *Explicit UU→D.* Let p ≠ ℓ be primes, let X and Y be noncomputable sets of primes, and let F_p^{(X)} = ⋃_{n | ∏X} F_{p^n}. Then R = F_ℓ × F_p^{(X)} and S = F_p × F_ℓ^{(Y)} both have undecidable H10, while H10(R×S) = H10(F_ℓ) ∩ H10(F_p) is decidable.
5. *With named constants* (in particular the idempotent (1,0)), H10(R×S; consts) ≡_m H10(R; consts) ⊕ H10(S; consts). The table is then fully forced: {UU→U, DU→U, DD→D}.

**Theorem B (tensor products over ℤ).**
1. UU→D occurs, and the result can be a field: K ⊗ ℤ[i] = K(i) for the PAC fields K of `QuadraticExtensionsCanEraseUndecidability` (H10(K) of arbitrary degree, H10(K(i)) decidable; ℤ[i] is undecidable by Koymans–Pagano). Elementary nonzero witness: ℚ ⊗ (F_p^{(X)} × ℂ) = ℂ.
2. DU→D: ℝ ⊗ ℤ[i] = ℂ, ℤ_p ⊗ ℚ = ℚ_p. DU→U: F_p ⊗ F_p^{(X)} = F_p^{(X)}. UU→U: ℚ ⊗ ℚ = ℚ. DD→D: ℂ ⊗ ℂ.
3. If one factor P is free of finite rank as a ℤ-module, then H10(R⊗P) ≤_m H10(R) (Weil restriction). In that class DD→U is forbidden, and so is DU→U when R is the decidable factor.
4. DD→U for general ⊗ is **open**.

**Theorem C (subfields: compositum and intersection).** These operations depend on the embedding, so they are not functions of the input problems.
1. *Compositum.* UU→D: F_p^{(X^∞)} · F_p^{(X^c ∞)} = F̄_p, where F_p^{(X^∞)} is the union of the F_{p^n} with every prime factor of n in X, and X, X^c are noncomputable. DU→D: ℝ_alg · ℚ(i, √q : q ∈ X) = ℚ̄. DU→U: F_p · F_p^{(X)}. UU→U: ℚ·ℚ. DD→D: ℚ̄·ℚ̄. DD→U: **open** (conjecture, with a PAC multiquadratic candidate in Proof §5).
2. *Characteristic 0 UU→D (proved modulo Jarden's freeness theorem).* For Haar-almost all (σ, τ) ∈ G_ℚ², the fields ℚ̄(σ) and ℚ̄(τ) have undecidable H10, and their compositum is ℚ̄.
3. *Intersection.* DD→U: for Haar-almost every g ∈ G_ℚ, the field ℝ_alg ∩ g(ℝ_alg) has undecidable H10 (it computes a random set of primes), although both fields are real closed and hence decidable. UU→D: F_p^{(X^∞)} ∩ F_p^{(X^c ∞)} = F_p. All other cells occur.

**Theorem D (conservative operations: the two-out-of-three pattern).** Suppose A ≤_T A C B, B ≤_T A C B and A C B ≤_T A ⊕ B. Then the number of undecidable members of {A, B, A C B} is 0, 2 or 3, never 1, and T(C) = {UU→U, DU→U, DD→D}. In this ring world the instances are × with named idempotents, conjunction of systems in disjoint variables (nonempty pieces), and Weil restriction equivalences. The ideal join ⊗ and the ideal meet × without constants are **not** conservative. So "tensor = exact join" holds in the lattice 𝔇 and fails in the Turing degrees (Theorem B(1)).

**Law E (minimal DD→U pairs for conjunction: the two-key split).** Let M_1 and M_2 be structures on one domain, each with decidable positive-existential theory. If their union pe-defines a cancellative rank-≥2 addition (key 1) and the cyclic-membership read-out on it (key 2), then the union is Σ⁰₁-hard (`ExistentialTransmissionTheorem`, Theorem 2). Every known minimal DD→U pair in this collection splits the two keys between the pieces (table below). *Status:* sufficiency is proved. Necessity is proved for rings that are finitely generated as abelian groups (Garreta–Miasnikov–Ovchinnikov plus Koymans–Pagano). Necessity is false in general, because the import channel of the same package (a unary algebra) gives undecidability without the keys.

## Tables

### Binary operations (integer coefficients unless stated)

| Operation | UU→D | UU→U | DU→D | DU→U | DD→D | DD→U |
|---|---|---|---|---|---|---|
| R × S | yes (A4), forbidden for connected | ℚ×ℚ | F_p × F_p^{(X)} | F_p × ℚ | forced | forbidden |
| R × S with constants | forbidden | forced | forbidden | forced | forced | forbidden |
| R ⊗ S | K⊗ℤ[i]=K(i); ℚ⊗(F_p^{(X)}×ℂ)=ℂ | ℚ⊗ℚ | ℝ⊗ℤ[i]=ℂ | F_p⊗F_p^{(X)} | ℂ⊗ℂ | **open** |
| R ⊗ P, P finite free | via K(i) | ℚ⊗ℤ = ℚ (ℚ⊗ℤ[i]: see note) | ℝ⊗ℤ[i] | forbidden if R is the D factor | forced | forbidden |
| compositum | F̄_p; ℚ̄ (a.e. pairs) | ℚ·ℚ | ℝ_alg·K = ℚ̄ | F_p·F_p^{(X)} | ℚ̄·ℚ̄ | **open** |
| intersection of subfields | F_p | ℚ∩ℚ | F_p ∩ F_p^{(X)} | F̄_p ∩ F_p^{(X)} | ℚ̄∩ℚ̄ | ℝ_alg ∩ g ℝ_alg |
| conjunction of fragments (shared variables) | — | — | — | — | Presburger ∧ Presburger | (ℤ,+) ∧ (ℤ,·) = H10(ℤ) |

Note on ℚ ⊗ ℤ[i] = ℚ(i): H10(ℚ(i)) ≤_m H10(ℚ) by Weil restriction. Undecidability of H10(ℚ(i)) is not covered by the results we use, so this entry is **open**. The UU→U cell of that row is witnessed instead by ℚ ⊗ ℤ = ℚ.

### Minimal DD→U pairs (Law E)

| Piece 1 (decidable) | Piece 2 (decidable) | Combination | Key split |
|---|---|---|---|
| (ℤ, +) Presburger | (ℤ, ·) multiplicative | H10(ℤ), Σ⁰₁-complete (MRDP) | K1 / K2 (via ×) |
| (ℤ, +) | (ℤ, x ↦ x²) | defines 2xy, Σ⁰₁-complete | K1 / K2 |
| (ℚ, +) | (ℚ, ·) | H10(ℚ), Σ⁰₁-complete (Bhargava–Burungale) | K1 / K2 |
| ℤ² ⊕ ℤ abelian | commutator cocycle (Heisenberg) | equations Σ⁰₁-hard | biadditive interface of degree 2 |
| (ℤ^ρ, +, C): any two of {+, C, ρ ≥ 2} | the third | Σ⁰₁-complete | ignition number 3 (`BilinearReadOutIgnitionLaw`) |
| (ℕ, +) | 2^x (Semenov) | decidable | no polynomial interface: the law does not apply |

### Unary operations on rings (D→D, D→U, U→D, U→U)

| Operation | D→U | U→D | Source |
|---|---|---|---|
| completion at a point | no example (preserves H10 of residue field) | ℤ→ℤ_p; k[x]→k[[x]] for decidable k | `CompletionCollapseAndWeilRestriction` |
| quadratic extension | open | K → K(i) | `QuadraticExtensionsCanEraseUndecidability` |
| base change ℤ → ℚ (rank-2 completion) | yes | — | `RankTwoRationalMatrixCompletionIsUndecidable` |
| adding a named generator t | R → (R[t]; t) for decidable domains R (Denef, as quoted in the completion package) | — | — |
| bounded height on ℚ | — | H10 → NP-complete | `AdelicCompactnessLawForBoundedEquations` |
| archimedean box on ℤ[1/U] | — | none (≡_m unbounded) | same |

## New results
- Theorem A(2)–(4): an exact law for when product rings erase undecidability. Erasure needs a disconnected factor and cross-domination, with an elementary finite-field witness.
- Theorem C(3): two real closed (decidable) subfields of ℚ̄ whose intersection is undecidable, for almost every relative position.
- Theorem C(1): compositum and intersection UU→D witnesses using algebraic extensions of F_p.
- The degree-level failure of "tensor = exact join ⇒ two-out-of-three".

## Open questions
1. DD→U for ⊗ over ℤ: two rings with decidable H10 whose tensor product is undecidable. Every ideal of 𝔇 is realised by a ring, so this is the question whether two decidable ideals can have an undecidable join.
2. DD→U for the compositum of two fields with decidable H10.
3. A characteristic-0 version of C(1) UU→D with no measure-theoretic input.
4. Necessity in Law E for finitely generated commutative rings of positive characteristic.

## Credits
Łoś, Chang–Keisler (reduced products); Weil; Koymans–Pagano (arXiv 2412.01768); Bhargava–Burungale (arXiv 2611.16130); Matiyasevich, Robinson, Davis, Putnam; Presburger; Tarski; Garreta–Miasnikov–Ovchinnikov (arXiv 1805.02573); Jarden; Fried–Jarden; Denef; Semenov. Collection packages: `DiophantineLatticeTransferLaws`, `QuadraticExtensionsCanEraseUndecidability`, `CompletionCollapseAndWeilRestriction`, `ExistentialTransmissionTheorem`, `BilinearReadOutIgnitionLaw`, `InterfaceDegreeLawForCombinedOperationTheories`, `AdelicCompactnessLawForBoundedEquations`.
