# Points of bounded degree on curves relative to Mordell–Weil groups: proofs

Status: written proof, not independently audited.

## 0. Notation and inputs

- K is a number field and C a nice curve over K of genus g ≥ 1. (Genus 0 is classical: C ≅ conic, and points of every degree are infinite once C^{(e)}(K) ≠ ∅.)
- J = Pic⁰_C, and Pic^e_C is the degree-e component of the Picard scheme.
- C^{(e)} = Sym^e C. Its K-points are the effective K-rational divisors of degree e.
- α_e: C^{(e)} → Pic^e_C is the Abel–Jacobi map, and W_e is its image.
- W^1_e ⊆ W_e is the closed Brill–Noether locus where h⁰ ≥ 2.
- A closed point of C of degree e is a K-irreducible effective divisor of degree e.

The oracles MW_C and EFF_C are as in the README.

**Confirmed inputs** (Alpöge et al., Dec 2026, confirmed).
- (EF) Statements 20/21, EffectiveFaltings and EffectiveFaltingsCosets: for a closed subvariety V of an abelian variety A over a number field, every K-point of V that lies in no positive-dimensional coset contained in V has height below an explicit bound.
- (LS) Statement 31: a uniform positive lower bound for canonical heights of non-torsion points.
- (UT) Statement 32: uniform torsion. Torsion of A(K) is computable by reduction anyway.

**Classical inputs.**
- The Ueno–Kawamata structure theorem: the union of positive-dimensional cosets contained in V is a finite union of maximal translates x_j + B_j.
- Lichtenbaum's obstruction map.
- Hilbert irreducibility.
- Presburger arithmetic.

## 1. Lemmas

**Lemma 1.1 (fibres of Abel–Jacobi).** Let x ∈ Pic^e_C(K). The fibre α_e^{-1}(x) is empty if h⁰(x) = 0. Otherwise it is a Severi–Brauer variety P_x of dimension r(x) = h⁰(x) − 1, with class δ(x) ∈ Br(K).

P_x(K) ≠ ∅ ⇔ δ(x) = 0, and then P_x ≅ ℙ^{r(x)}_K is the complete linear system of a K-rational divisor.

If D_e ∈ C^{(e)}(K), then Pic^e_C(K) = [D_e] + J(K), and δ([D_e] + γ) = δ₀(γ). Here δ₀: J(K) → Br(K) is a homomorphism, with kernel the classes of K-rational divisors of degree 0, and its image is finite. ker δ₀ is computable from generators of J(K).

*Proof.* The first part is the standard descent of the linear system over K̄ (Lichtenbaum; see also Poonen–Schaefer for the obstruction map Pic_C(K) → Br(K)). Additivity of δ on Pic_C(K), together with δ([D_e]) = 0, gives the second part. The image is a finitely generated subgroup of the torsion group Br(K), so it is finite.

To compute δ₀(γ): for m with me ≥ 2g − 1, the fibre over γ + m[D_e] is a Severi–Brauer variety of dimension me − g ≥ 0 with class δ₀(γ). It can be written down by Riemann–Roch over K̄ with Galois descent. It has good reduction, hence local points, outside an explicit finite set T of places, and its local invariants at T are computable. So δ₀ is an explicit homomorphism J(K) → ⊕_{v∈T} ℚ/ℤ on generators, and its kernel is computable. ∎

**Lemma 1.2 (finitely generated groups).** Given generators of J(K), a morphism q: J → A' of abelian varieties over K, and z ∈ A'(K):
- ker(q|_{J(K)}) is computable;
- whether z ∈ q(J(K)) is decidable, and a preimage can be found.

*Proof.* The Néron–Tate pairing on A'(K) is computable to any precision, and torsion is computable. The free part of q(J(K)) is a lattice for this pairing. Integer relations among the q(g_i) are found by lattice reduction with the approximate pairing and then verified exactly by the group law. A representation z = Σ n_i q(g_i) has coefficients bounded in terms of ĥ(z), the lattice's minimum and the torsion order, so a finite search decides membership. ∎

**Lemma 1.3 (coset structure).** Let V ⊆ J be a closed subvariety over K, and let generators of J(K) be given. Then

V(K) = F ∪ ⋃_{i=1}^{m} (y_i + Γ_i),

where F is finite, y_i ∈ J(K), and Γ_i = B_i(K) ∩ J(K) for abelian subvarieties B_i of positive dimension. All of these data are computable.

*Proof.* Write Sp(V) = ⋃_j (x_j + B_j) for the union of the maximal positive-dimensional cosets contained in V (Ueno–Kawamata). Each B_j has degree bounded by deg V with respect to a fixed polarisation (Bézout). Abelian subvarieties of bounded degree are finitely many and can be enumerated and verified (as subvarieties closed under the group law). For each B_j the set V_j' = {x : x + B_j ⊆ V} is an intersection of translates of V, so it is computable. Its image in J/B_j is finite by maximality.

For each point x̄ of that image, decide x̄ ∈ (J/B_j)(K) (Galois stability) and x̄ ∈ q_j(J(K)) by Lemma 1.2. If both hold, choose a preimage y; then V(K) ∩ q_j^{-1}(x̄) = y + ker(q_j|_{J(K)}). The K-points of V off Sp(V) have height below the explicit bound of (EF), so they form a finite, enumerable set F. ∎

**Lemma 1.4 (coset sets).** Fix an isomorphism J(K) ≅ ℤ^ρ ⊕ T computed from generators. A *coset set* is a finite Boolean combination of finite sets and cosets y + Γ of subgroups Γ ⊆ J(K).
- Coset sets are closed under Boolean operations, translation and Minkowski sum.
- Emptiness and finiteness of coset sets are decidable.

*Proof.* Each coset set is definable in Presburger arithmetic on ℤ^ρ: T is finite and handled by cases; subgroups of ℤ^ρ are given by linear congruences and equations. The Minkowski sum is an existential projection. Finiteness is expressed as "∀N ∃x ∈ S with ‖x‖_∞ > N". Presburger arithmetic is decidable. ∎

Coset sets in different degrees are compared through the fixed divisors D_e: a class x ∈ Pic^e_C(K) corresponds to x − [D_e] ∈ J(K). The sum of classes of degrees a and b corresponds to translation by [D_a + D_b − D_{a+b}] ∈ J(K), which is explicit.

## 2. Theorem 1

Fix e ≥ 1. If EFF_C reports no K-rational effective divisor of degree e, then C^{(e)}(K) = ∅. Otherwise take D_e and define

- A_e := {γ ∈ J(K) : [D_e] + γ ∈ W_e and δ₀(γ) = 0},
- A_e^{≥1} := {γ ∈ A_e : [D_e] + γ ∈ W^1_e},
- A_e^0 := A_e ∖ A_e^{≥1}.

These are coset sets. Apply Lemma 1.3 to V_e = W_e − [D_e] and V_e^1 = W^1_e − [D_e], and intersect with the finite-index subgroup ker δ₀ (Lemma 1.1). By Lemma 1.1,

C^{(e)}(K) = ⨆_{γ ∈ A_e} P_γ(K), with P_γ ≅ ℙ^{r(γ)}_K. (2.1)

**Proposition 2.1.** C^{(e)}(K) is infinite ⇔ A_e is infinite or A_e^{≥1} ≠ ∅. This is decidable.

*Proof.* Immediate from (2.1) and Lemma 1.4. ∎

**Proposition 2.2.** INF_{≤d}(C) ⇔ ∃ e ≤ d with C^{(e)}(K) infinite.

*Proof.* (⇒) Infinitely many closed points of degree ≤ d include infinitely many of some degree e ≤ d, and each is an element of C^{(e)}(K). (⇐) Each element of C^{(e)}(K) is a sum of at most e closed points of degree ≤ e. Finitely many closed points give finitely many such sums. ∎

**Proposition 2.3 (points of exact degree e).** Let:
- Irr^0_e := A_e^0 ∖ ⋃_{1≤a<e} (A_a ⊕ A_{e−a}), where ⊕ is the shifted Minkowski sum of §1;
- G_e := {γ ∈ A_e^{≥1} : the linear system |D_e + γ| has no fixed part}.

Both are coset sets, and:
- PT_e(C) ⇔ Irr^0_e ≠ ∅ or G_e ≠ ∅;
- INF_e(C) ⇔ Irr^0_e is infinite or G_e ≠ ∅.

*Proof.* Classes with r = 0. For γ ∈ A_e^0 the fibre is a single divisor D_γ. If D_γ = D' + D'' with D' ∈ C^{(a)}(K) and D'' ∈ C^{(e−a)}(K), then γ ∈ A_a ⊕ A_{e−a}. Conversely, if γ = γ' ⊕ γ'' with γ' ∈ A_a and γ'' ∈ A_{e−a}, choose K-rational effective D' and D'' in those classes. Then D' + D'' ∈ |D_γ| = {D_γ}, so D_γ is reducible. Hence the closed points of degree e with r = 0 correspond bijectively to Irr^0_e.

Classes with r ≥ 1. Let γ ∈ A_e^{≥1}, so |D_e + γ| ≅ ℙ^r_K with r ≥ 1, and let F_γ be its fixed part. F_γ is Galois-stable, hence K-rational.
- If F_γ ≠ 0, every member is F_γ + M with M effective of positive degree, so it is reducible.
- If F_γ = 0, the system is base-point free. A general K-rational pencil in it gives a finite morphism φ: C → ℙ¹_K of degree e. Its generic fibre is the single closed point Spec K(C) of C_{K(t)}, which has degree e. By Hilbert irreducibility, the fibre over t is a closed point of degree e for every t outside a thin set. There are infinitely many such t, and distinct t give distinct points.

So classes in A_e^{≥1} ∖ G_e contribute no points of degree e, and each class in G_e contributes infinitely many.

*G_e is a coset set.* |x| has a fixed part iff some geometric point P satisfies h⁰(x − P) = h⁰(x). On each stratum W^r_e ∖ W^{r+1}_e, this is the constructible set (W^r_{e−1} + W_1) ∩ (W^r_e ∖ W^{r+1}_e). The K-points of a constructible subset of Pic^e_C form a coset set: apply Lemma 1.3 to the closed pieces and take Boolean combinations. ∎

*Proof of Theorem 1.* Propositions 2.1–2.3, by recursion on e ≤ d. All sets involved are coset sets built from finitely many applications of Lemmas 1.1–1.3, and Lemma 1.4 decides them. The procedure is uniform in C, d and the oracle answers. ∎

## 3. Theorems 2 and 3, Corollary 4

*Theorem 2.* If P₀ ∈ C(K), then D_e := eP₀ ∈ C^{(e)}(K) for every e, and δ₀ ≡ 0 because Pic_C(K) = Pic(C) when C(K) ≠ ∅. So EFF_C is not needed. ∎

*Theorem 3.* For an elliptic curve E, closed points of degree 1 are the elements of E(K). E(K) is infinite ⇔ rank > 0. Points of degree ≤ 1 are exactly the K-points. ∎

*Corollary 4.*
- If J(K) is finite and this is certified (for example by a Selmer group of rank 0), MW_C is computed by listing torsion through reduction modulo good primes.
- If rank J(K) = 1 and a point of infinite order is known, saturation is effective by (LS): the index of ⟨P⟩ in J(K)/tors is bounded by (ĥ(P) / ĥ_min)^{1/2}.
- Frey (Israel J. Math. 1994): if C has infinitely many points of degree ≤ d, then gon_K(C) ≤ 2d. So for gon_K(C) > 2d, INF_{≤d} is false. The finite set of such points is produced by Theorem 1 once MW_C is available. ∎

## 4. Remarks

- **Accumulation.** On a curve, Zariski density of points of degree ≤ d is the same as INF_{≤d}. So, unlike density on varieties of dimension ≥ 2, density in bounded degree on curves is no harder than Mordell–Weil computation. Any Σ⁰₁-hardness for bounded-degree points (AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound) must use varieties of dimension ≥ 2, or else make Mordell–Weil computation for Jacobians undecidable.
- **What is not claimed.** Theorem 1 does not decide anything without the Mordell–Weil group. Theorem 3 gives the lower bound only through elliptic curves. Whether bounded-degree questions compute ranks of higher-dimensional Jacobians is open.
