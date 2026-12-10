# Scale sets and the master flip law: proofs

Status: informal, not independently audited.

## 0. Conventions

pe = positive-existential (atoms, ∧, ∨, ∃). Th_∃+(M) is the pe theory of M. Interpretations are pe-interpretations as in the package ExistentialTransmissionTheorem (ETT). In particular, Th_∃+(N) ≤_m Th_∃+(M) when M pe-interprets N (ETT Lemma 0.1). R_U = ℤ[1/p : p ∈ U] for a set U of primes, and V = P ∖ U is the set of primes that are not inverted. A *flip* is a uniform problem family that is decidable over ℤ and undecidable over ℚ. A *reverse flip* is the opposite.

Inputs treated as proved: Bhargava–Burungale (BB: ℤ is Diophantine in ℚ, arXiv 2611.16130); Koymans–Pagano (2412.01768); MRDP. The companion package AdelicCompactnessLawForBoundedEquations (ACL) supplies Corollary 2.4: H10(ℚ) ≤_m H10(R_U) for every U. Garreta–Miasnikov–Ovchinnikov (GMO, arXiv 1805.02573) Theorem 1.1, opened, states: if A is a ring (possibly non-associative, non-commutative, non-unital) that is finitely generated as an abelian group and A² is infinite, then some ring of algebraic integers is e-interpretable in A; and if A² is finite, then D(A) is decidable.

## 1. Two keys over a scalar ring

**Theorem 1.1 (Λ-keys).** Let Λ be a commutative ring. Suppose M pe-interprets (with parameters) a Λ-module A through the graph of +, together with Λ-independent elements e₁, e₂ ∈ A and the read-out C_Λ(u, v) :⇔ v ∈ Λu. Then M pe-interprets (Λ, +, ×).

*Proof.* This is the proof of ETT Theorem 2 ((i) ⇒ (iii)) with ℤ replaced by Λ. Put Lᵢ = {x : C_Λ(eᵢ, x)} = Λeᵢ and d = e₁ + e₂. The map λ ↦ λe₁ is a bijection Λ → L₁, by independence. The transfer is τ(x) = y ⇔ C_Λ(e₂, y) ∧ ∃w (x + y = w ∧ C_Λ(d, w)). Here a e₁ + b e₂ ∈ Λd forces a = b. Multiplication is Mult(ae₁, be₁, ce₁) ⇔ ∃u, w (u = e₁ + τ(ae₁) ∧ C_Λ(u, w) ∧ w = be₁ + τ(ce₁)). The read-out gives w = k e₁ + k a e₂, and comparing coefficients gives k = b and c = ab. ∎

For Λ = ℤ this is ETT Theorem 2. For Λ = ℚ the read-out is collinearity, and Theorem 1.1 with BB gives Σ⁰₁-hardness. The rank-one form, in which a separate sort of dilations acts on A = Λe, is the abstract dilation lemma of the companion package UnitDilationLaw, which we do not repeat.

## 2. Scale sets

A *scale structure* over a domain R is a subset Σ ⊆ R containing 0 and 1, equipped with the restricted graphs

  S_Σ = {(x, y, z) ∈ Σ³ : x + y = z},  P_Σ = {(x, y, z) ∈ Σ³ : xy = z}.

The two mechanisms of the ℤ/ℚ flip each read one scale set from their constructions:
- **M1 (units):** Σ = R^× ∪ {0}. Dilations by units are the multiplicative graph. Partial addition is whatever the construction adds, for instance the unit gate problem UGATE(R) of RankTwoCompletionAndTheUnitsOfTheRing (systems x = 1, xy = z, x + y = z over R^×), which reduces to rank-2 completion over every commutative ring (that package, Theorem 1).
- **M2 (compactness):** Σ = R ∩ [−1, 1], the box.

The ℤ-instances are finite in both cases: Σ = {0, ±1}. A finite scale set has S_Σ and P_Σ pe-definable from equality and the constants alone. Any read-out it produces is a finite disjunction of identities, so it cannot be the key (K2) of Theorem 1.1. Over ℚ both scale sets generate the field in one step: by quotients in M2 (ACL Theorem 2.1), and trivially in M1 because Σ = ℚ. The question is what happens in between.

### 2.1 The additive scale set (M2): decidable iff finite

**Theorem 2.1.** For every set U of primes, Th_∃+(R_U ∩ [−1, 1]; S_Σ, P_Σ, 0, 1) is decidable iff U = ∅. For U ≠ ∅ it is Σ⁰₁-hard.

*Proof.* For U = ∅ the structure is finite. For U ≠ ∅, fix p ∈ U. ACL Theorem 2.1 gives H10(ℚ) ≤_m Box₁(R_U): take B = 1 there, so that every variable lies in [−1, 1] and every equation has integer coefficients. It remains to express one integer polynomial equation F = 0 in boxed variables by restricted atoms. Products of elements of [−1, 1] stay in [−1, 1], so each monomial is computed by a chain of P_Σ-atoms. Move negative terms to the other side and expand integer coefficients (including the constant term, as copies of the monomial 1). The equation becomes m₁ + … + m_N = m′₁ + … + m′_{N′}, with every mᵢ, m′_j a computed monomial. Choose N₀ = p^f ≥ max(N, N′) and pad both sides with zero terms up to N₀. For each term introduce μ with N₀·μ = m. This is expressed by the S_Σ-chain μ, 2μ, …, N₀μ, whose members all lie in [−1, 1] because |kμ| ≤ |m| ≤ 1. Since N₀ is a power of p ∈ U, μ ∈ R_U. Now the two sums of the μ's have partial sums of absolute value ≤ 1, so they are computed by S_Σ-atoms, and we equate the results. Every step is a conjunction of restricted atoms. ∎

### 2.2 The multiplicative scale set (M1): the S-unit barrier

**Theorem 2.2 (cofinite side).** Let U be a set of primes whose complement V is finite and consists of primes ≥ 7 (U = P allowed). Then H10(R_U) ≤_m UGATE(R_U) ≤_m Th_∃+(R_U^× ∪ {0}; S_Σ, P_Σ, 1). Both are Σ⁰₁-hard.

*Proof.* R := R_U is semilocal. A rational x lies in R iff v_q(x) ≥ 0 for all q ∈ V, and x is a unit iff v_q(x) = 0 for all q ∈ V. Reduction modulo q is defined on R.

*Step 1 (differences).* Every x ∈ R is u − v with u, v ∈ R^×. By the Chinese remainder theorem choose an integer c with c ≢ 0 and c ≢ −x (mod q) for each q ∈ V (possible since q ≥ 3). Put u = x + c and v = c.

*Step 2 (sum gadget).* Let a₁, …, a_m, b₁, …, b_n ∈ R^× with m + n ≤ 6. Then

  a₁ + … + a_m = b₁ + … + b_n
  ⇔ ∃ c, s₁, …, s_m, t₁, …, t_n ∈ R^× : s₁ = c + a₁, s_{i+1} = s_i + a_{i+1}, t₁ = c + b₁, t_{j+1} = t_j + b_{j+1}, s_m = t_n.

(⇐) is clear. (⇒): we need c ∈ R^× such that every partial sum c + a₁ + … + a_i and c + b₁ + … + b_j is a unit. This excludes, modulo each q ∈ V, the residue 0 and at most m + n − 1 further residues (the last partial sums coincide). That is at most m + n ≤ 6 residues, and q ≥ 7 leaves a free residue. Choose c ∈ ℤ by the Chinese remainder theorem. Every atom used is a UGATE atom.

*Step 3 (interpretation).* Represent x ∈ R by pairs (u, v) of units with x = u − v. Then:
- equality: u + v′ = u′ + v (2 + 2 terms);
- addition (u − v) + (u′ − v′) = (u″ − v″): u + u′ + v″ = u″ + v + v′ (3 + 3 terms);
- multiplication (u − v)(u′ − v′) = u″ − v″: uu′ + vv′ + v″ = uv′ + vu′ + u″ (3 + 3 terms; the products are units, given by P_Σ);
- constants: 0 = (1, 1) and 1 = (2, 1) with 2 = 1 + 1, a unit because 2 ∉ V.

Each relation is a sum gadget (Step 2). So (R, +, ×) is pe-interpreted in UGATE(R) by conjunctions of atoms. Hence H10(R) ≤_m UGATE(R). By ACL Corollary 2.4, H10(ℚ) ≤_m H10(R), which is Σ⁰₁-hard by BB. ∎

**Corollary 2.3 (rank-2 completion over ℤ_(7)).** For every semilocal subring R of ℚ whose non-inverted primes are all ≥ 7, rank-2 matrix completion over R is undecidable. This holds in particular for ℤ_(7), the localisation at the prime 7, by Theorem 2.2 and Theorem 1 of RankTwoCompletionAndTheUnitsOfTheRing (UGATE(R) ≤_m COMPL₂(R) for every commutative ring R). The earlier ample-units theorem there needed residue fields with at least 8 elements and listed ℤ_(7) as open.

**Theorem 2.4 (finite side, modulo the effective S-unit theorem).** Let U be a finite set of primes. Then Th_∃+(R_U^× ∪ {0}; S_Σ, P_Σ, 0, 1, constants ±p for p ∈ U) is decidable. In particular UGATE(ℤ[1/S]) is decidable for every finite S.

*Proof (modulo the named input).* Input: for finite S, the equation a + b = 1 has finitely many solutions in S-units of ℚ, and they can be listed effectively. Finiteness is Mahler's theorem. Effectivity comes from Baker's method; see Evertse–Győry, *Unit Equations in Diophantine Number Theory* (2015). We did not open it and cite no theorem number. Call the solution set E_S.

Write a pe sentence as a disjunction of conjunctions of atoms, and treat each conjunction separately. Guess which variables are 0. This is finitely many cases, and each atom involving 0 becomes an equality or is trivially true or false. The remaining variables are S-units x = ε ∏_{p∈S} p^{a_p}, with ε = ±1 and exponent vector a ∈ ℤ^S. A multiplicative atom xy = z is a linear equation on exponent vectors plus a sign equation. An additive atom x + y = z with x, y, z nonzero says (x/z, y/z) ∈ E_S. That is a finite disjunction of conditions x = αz, y = βz with (α, β) ∈ E_S, each linear in exponents and signs. What remains is a system of linear equations over ℤ with sign variables in ℤ/2, which is decidable (Presburger arithmetic). ∎

**Summary of M1 on the subring axis.** The multiplicative scale set R_U^× is infinite as soon as U ≠ ∅. But it generates R_U additively in one step only when U is cofinite. For finite U the S-unit theorem makes it additively sparse, and its scale structure stays decidable. So the M1 boundary on 2^P is not at ∅ ↦ {p}, where the M2 boundary sits. It lies somewhere between finite and cofinite sets. For the infinite co-infinite sets, and for complements containing 2, 3 or 5, it is open. For the richer structure Aff(R_U) = R_U ⋊ R_U^×, which carries the full additive group, the finite nonempty band contains DP(BS(1, p)), a well-known open problem. The published claim that it is decidable was withdrawn by its authors: arXiv 1903.10068 v3 proves decidability only for quadratic equations.

## 3. No forward flip for rings

**Theorem 3.1.** Let A be a ring (possibly non-associative, non-commutative, non-unital) that is finitely generated as an abelian group, and let A_ℚ = A ⊗_ℤ ℚ. If D(A) is decidable, then D(A_ℚ) is decidable. The same holds for Th_∃+.

*Proof.* If D(A) is decidable, then A² is finite by GMO Theorem 1.1 (otherwise D(A) interprets a ring of algebraic integers, whose Diophantine problem is undecidable by Koymans–Pagano). Products in A_ℚ are ℚ-combinations of products of elements of A: (a/m)(b/n) = ab/(mn). A finite subgroup becomes 0 after tensoring with ℚ, so A_ℚ² = A²⊗ℚ = 0. Every product of two terms in A_ℚ then vanishes. An equation over A_ℚ with constants is affine-linear in the coordinates over ℚ. So a pe sentence is a finite disjunction of systems of linear equations over ℚ, which is decidable by Gaussian elimination. ∎

**Corollary 3.2.** No ring, algebra or bilinear structure of this kind exhibits a forward flip. If such a structure is decidable over ℤ, it is linear and decidable over ℚ. If its ℚ-form has nonzero products, its ℤ-form is already undecidable. Forward flips therefore need either a non-ring structure with a torus (groups such as Aff, B₂, SL₂: UnitDilationLaw) or a non-total structure (boxes, one-term interfaces such as rank-2 completion, whose single bilinear term cannot be copied).

Theorem 3.1 does not settle the reverse direction. ℤ[i] has undecidable H10 (Koymans–Pagano), while H10(ℚ(i)) is not covered by BB, which treats ℚ and totally real fields. Whether ℤ[i] ⊂ ℚ(i) is a reverse flip is open.

## 4. Necessity fails without a class restriction

**Theorem 4.1.** There is a uniform pe construction Φ (pe formulas in the ring language with integer constants, applied to any commutative ring R) such that Th_∃+(Φ(ℤ)) is decidable, Th_∃+(Φ(ℚ)) is Σ⁰₁-complete, and Φ(ℚ) does not have the two keys. In fact Φ(ℚ) interprets no structure with a non-arithmetical first-order theory.

*Proof.* Let A_H = (ℕ, 0, S, f) be the computable unary algebra of ETT Theorem 4.2. Its pe theory is Σ⁰₁-complete, and it interprets no structure with a non-arithmetical theory, so it has neither key. The set ℕ ⊆ ℤ and the graphs of S and f are computable, hence Diophantine over ℤ (MRDP). Since ℤ is Diophantine in ℚ (BB), they are Diophantine over ℚ. So there are pe ring formulas δ(x), σ(x, y), φ(x, y) defining ℕ and the two graphs in ℚ. Let Φ(R) have domain {x : δ(x) ∧ ∃u (2u = 1)} and relations σ and φ (and the constant 0 replaced by its pe definition). Then Φ(ℚ) ≅ A_H, while the domain of Φ(ℤ) is empty, so its pe theory is trivial. ∎

The guard ∃u (2u = 1) is a cheap form of M3 ("divide by 2"). Any law of the form "a flip occurs iff the ℚ-side has both keys and the ℤ-side lacks one" must therefore be restricted to a class of constructions in which undecidability cannot be imported. ETT §6 calls this the import channel. Algebraic-group constructions, rings and algebras, and box versions of these are the natural classes.

## 5. The master flip law

**Theorem 5.1 (proved part).**
(a) *Creation over ℚ.* If a construction Φ(ℚ) carries a rank-2 additive module with collinearity read-out (Theorem 1.1, Λ = ℚ), or reads a scale set that generates ℚ in one step (by quotients of boxed elements with the nonzero gadget, or by differences of units), then Φ(ℚ) is Σ⁰₁-hard.
(b) *Degeneration over ℤ.* For both scale sets the ℤ-instance is {0, ±1}. A finite scale set yields only finitely many identities, so it supplies neither key. In M2, every structure pe-interpreted in the boxed ℤ-structure is finite, so (K1) fails. In M1 the dilation read-out over ℤ is "v = ±u", so (K2) fails. The lattice argument of UnitDilationLaw shows that this is forced for every arithmetic group acting on a commutative unipotent group.
(c) *Different boundaries.* On the subring axis 2^P, the M2 key appears exactly at U ≠ ∅ (Theorem 2.1). The M1 key, for unit scale structures, is absent for every finite U (Theorem 2.4) and present for every cofinite U with V ⊆ {q ≥ 7} (Theorem 2.2). The invariant for M2 is infiniteness of the box. For M1 it is additive generation by units, and the S-unit theorem is the obstruction in between.
(d) *Classes.* For rings finitely generated as abelian groups there is no forward flip (Theorem 3.1). For arbitrary uniform constructions the "iff" fails (Theorem 4.1).

**Conjecture 5.2 (master flip law).** Let Φ be a construction from the following class: Φ(R) = G(R) for a linear algebraic ℤ-group G, or a box-bounded or one-term interface of such data. Then Φ is a forward flip iff Φ(ℚ) reads a scale set that generates ℚ in boundedly many pe steps while Φ(ℤ) is decidable. Equivalently, either
- the ℚ-structure has a ℚ-split torus acting through a nontrivial character on a commutative unipotent subgroup, and the ℤ-structure is decidable (M1; the hypothesis (SD) of UnitDilationLaw); or
- the problem is bounded and the bound is not adelic (M2; Theorem 3.1 of ACL).

Evidence: rank-2 completion (M1, via UGATE); Aff, B₂, SL₂, GL₂ (M1, UnitDilationLaw); bounded H10 and bounded piecewise-affine dynamics (M2, ACL); no forward flip for rings (Theorem 3.1); the full Diophantine problem of the Heisenberg group is flip-neutral (bilinear commutator over both ℤ and ℚ), while its one-commutator fragment flips (catalogue row F2, a one-term interface). The test cases are anisotropic groups such as SL₁(D) for a quaternion division algebra D over ℚ, or SO₃ of an anisotropic form. There the ℚ-rank is 0, M1 is unavailable, and the conjecture predicts no forward flip.
