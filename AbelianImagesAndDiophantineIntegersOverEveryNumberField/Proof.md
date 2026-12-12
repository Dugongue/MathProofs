# Abelian images and Diophantine integers over every number field: proofs

Status: written proof, not independently audited.

## 0. Inputs

**(★)** For every number field K, ℤ is a Diophantine subset of K. Source: abc over every number field (Alpöge et al., Dec 2026, confirmed) and Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4.

**Faltings' integral-point theorem**, in the form used by Koenigsmann (arXiv 1011.3424, §4, citing G. Faltings, Diophantine approximation on abelian varieties, Ann. of Math. 133 (1991), Corollary 6.2, and the remarks after Theorem 1 of J. Silverman's paper on integral points on abelian varieties). Let A be an abelian variety over a number field K, and h ∈ K(A) a rational function whose polar divisor D is ample. Then only finitely many P ∈ A(K) ∖ D satisfy h(P) ∈ O_K. We use this statement as cited; it is the only external step not re-derived here.

Notation. For a variety V ⊆ 𝔸^{n+1}_K, π: 𝔸^{n+1} → 𝔸^1 is the first coordinate. A rational map φ: A ⇢ V is *abelian* if A is a positive-dimensional abelian variety over K and φ is a nonconstant K-rational map. For c ∈ K, V_c := V ∩ π^{-1}(c).

## 1. Abelian images of integer-valued varieties lie in finitely many fibres

**Lemma 1.1.** Let A be an abelian variety over K and h ∈ K(A) nonconstant. Then the set {h(P) : P ∈ A(K) ∖ D, h(P) ∈ O_K} is finite, where D is the polar divisor of h.

*Proof.* D is effective and nonzero, since a nonconstant rational function on a complete variety has poles. Let B be the identity component of the stabiliser {a ∈ A : t_a^*D = D}; it is an abelian subvariety defined over K.

Claim: h is constant on every coset x + B (x ∈ A(K̄)) that is not contained in D. Since D is B-invariant, (x + B) ∩ D is either empty or all of x + B. If it is empty, h restricts to a regular function on the complete connected variety x + B, hence a constant. So h is invariant under translation by B on a dense open set, and h = h′ ∘ q for the quotient q: A → A/B and some h′ ∈ K(A/B), because K(A)^B = K(A/B). The polar divisor D′ of h′ satisfies q^*D′ = D. The stabiliser of D′ is finite, since its preimage under q is the stabiliser of D, whose identity component is B. An effective divisor on an abelian variety with finite stabiliser is ample (Mumford, *Abelian Varieties*, §6, Application 1). Also A/B ≠ 0 because h is nonconstant.

If P ∈ A(K) ∖ D and h(P) ∈ O_K, then q(P) ∈ (A/B)(K) ∖ D′ and h′(q(P)) = h(P) ∈ O_K. By Faltings' theorem only finitely many points q(P) occur, so h(P) takes finitely many values. ∎

**Theorem 1.2.** Let V ⊆ 𝔸^{n+1}_K be a geometrically integral variety with π(V(K)) ⊆ O_K. For every abelian φ: A ⇢ V, the set π(φ(A(K) ∩ dom φ)) is finite. So φ(A(K) ∩ dom φ) lies in finitely many fibres V_c.

*Proof.* Put h = π ∘ φ ∈ K(A). If h is constant the claim is trivial. Otherwise, for P ∈ A(K) ∩ dom φ we have φ(P) ∈ V(K), so h(P) = π(φ(P)) ∈ O_K, and P is not a pole of h because h is regular wherever φ is. Lemma 1.1 applies. ∎

Over ℚ this is the "abelian morphisms go into finitely many fibres" clause of WhereMazurConjectureSurvives, Theorem 3.2. The proof above works over every number field.

## 2. Integer-valued varieties with dense points exist over every number field

**Proposition 2.1.** For every number field K there is a geometrically integral affine K-variety V ⊆ 𝔸^{n+1} with these properties: V(K) is Zariski dense in V; π(V(K)) is an infinite subset of ℤ; and dim V ≥ 2.

*Proof.* By (★) there is a system Φ(x, y) over K with ℤ = {x ∈ K : ∃y ∈ K^n Φ(x, y) = 0}. Let W be the affine variety Φ = 0, so π(W(K)) = ℤ. Let W̄ be the Zariski closure of W(K), with K-irreducible components V_1, …, V_s. Each V_i is the closure of W(K) ∩ V_i, so V_i(K) is dense in V_i. Moreover V_i(K) ⊆ W̄(K) ⊆ W(K), because W is closed, so π(V_i(K)) ⊆ ℤ. Some V := V_i has π(V(K)) infinite.

V is geometrically irreducible: otherwise its K-points lie in the intersection of the Galois-conjugate geometric components, a proper closed subset, against density. Replacing V by its reduced structure, it is geometrically integral.

dim V ≥ 2. Suppose V is a curve. π|_V is nonconstant and V(K) is infinite. The normalisation of V has infinitely many K-points with π-values in ℤ ⊆ O_K, so by Siegel's theorem it has genus 0. Since V(K) is infinite, V is birational over K to ℙ^1, and π|_V corresponds to a nonconstant p(t)/q(t) ∈ K(t), coprime. Then all but finitely many t ∈ K have p(t)/q(t) ∈ ℤ.

Choose t that violates this. If deg q ≥ 1, pick a monic irreducible factor q_1 of q. By Chebotarev, for infinitely many primes 𝔭 of K, q_1 has a simple root modulo 𝔭 and p, q have unit leading coefficients, and p has no common root with q_1 mod 𝔭 (the resultant is a 𝔭-unit). Choose t ∈ O_K with v_𝔭(q_1(t)) ≥ 1. Then v_𝔭(p(t)) = 0, so p(t)/q(t) has negative 𝔭-valuation and is not integral. Infinitely many such t exist, modulo 𝔭. If q is constant, p has degree ≥ 1. Take t = 1/a with a ∈ O_K divisible by a prime 𝔭 not dividing the coefficients: then v_𝔭(p(t)) = −deg p · v_𝔭(a) < 0, again with infinitely many choices. Either way infinitely many t ∈ K give non-integral values, a contradiction. ∎

## 3. The arithmetic Bombieri–Lang forms

For a geometrically integral K-variety V with V(K) Zariski dense, consider:

- **(BL-one)** There is one abelian φ: A ⇢ V with φ(A(K)) Zariski dense in V.
- **(BL-fin)** There are finitely many abelian φ_1, …, φ_r with ⋃_i φ_i(A_i(K)) Zariski dense in V.
- **(BL-union)** ⋃_φ φ(A(K)), over all abelian φ: A ⇢ V, is Zariski dense in V. This is the form Koenigsmann takes from Hindry–Silverman §F.5.2.

**Theorem 3.1.** For every number field K, (BL-one) and (BL-fin) fail over K.

*Proof.* Take V from Proposition 2.1. By Theorem 1.2, each φ_i(A_i(K)) lies in finitely many fibres V_c. So the finite union lies in finitely many fibres. Each V_c is a proper closed subset of V, because π is nonconstant on the irreducible V (π(V(K)) is infinite). A finite union of proper closed subsets of an irreducible variety is not dense. ∎

**Theorem 3.2 (what (★) says about BL-union).** Let K be a number field and V as in Proposition 2.1. Every set φ(A(K) ∩ dom φ), for φ an abelian map, is a finite union of subsets each contained in a single fibre V_c with c ∈ ℤ. Hence (BL-union) for V says that a family of sets is Zariski dense in V even though each member lies in a single fibre of the nonconstant function π. The fibres are indexed by the integers c ∈ π(V(K)), and each fibre V_c is the variety of Diophantine witnesses for the one integer c. Such a family is dense only if it meets infinitely many fibres.

*Proof.* Theorem 1.2 gives finitely many values c_1, …, c_r of π on φ(A(K) ∩ dom φ). Split the set according to these values. Since V is irreducible and π|_V is nonconstant, any subset of finitely many fibres lies in a proper closed subset of V. ∎

Theorem 3.2 explains why (★) does not refute (BL-union): density can be achieved by infinitely many abelian images in infinitely many fibres. It also shows what a refutation would need, namely a variety with dense integer-valued points on which the abelian images in fibres are sparse.

**Remark 3.3 (on Koenigsmann's deduction).** Koenigsmann (arXiv 1011.3424, Lemma "Bombieri-Lang" and Corollary "notex") deduces from (BL-union) that no infinite subset of ℤ is Diophantine in ℚ. With (★) and Bhargava–Burungale's theorem over ℚ, the conclusion is false. His proof takes an abelian φ avoiding a given hypersurface and then says "we may assume" that π(φ(A(ℚ)) ∖ V(g)) is infinite. Theorem 1.2 shows that for the varieties in question this set is always finite. So the step cannot be carried out, and the argument does not refute (BL-union). The earlier rows that mark (BL-union) "FALSE" (WhereMazurConjectureSurvives §4.4; PriorArtAndSynthesisMazurTopologyOfRationalPoints, row 23) should read: **(BL-union) OPEN; its single-map and finite-union strengthenings FALSE over every number field (Theorem 3.1).** The same correction applies to the special-set form of Koenigsmann's survey, which those packages already flagged as unchecked.

**What remains.** Geometric Bombieri–Lang (general type ⇒ K-points not dense), Lang's exceptional-set conjecture and Vojta's conjectures are among the statements of Alpöge et al. (Dec 2026, confirmed). They are compatible with Theorem 3.1: the variety V of Proposition 2.1 has dense points and so is not of general type. Our results give no information on κ(V). (BL-union) over any number field is open. By Theorem 3.2, on V it requires abelian images spread over infinitely many fibres V_c, each the set of Diophantine witnesses for one integer c.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130 and 2612.08971. G. Faltings, Diophantine approximation on abelian varieties, Ann. of Math. 133 (1991); The general case of S. Lang's conjecture (1994). J. Silverman, integral points on abelian varieties (as cited by Koenigsmann). J. Koenigsmann, Defining ℤ in ℚ, Ann. of Math. 183 (2016), arXiv 1011.3424, §4. M. Hindry, J. Silverman, Diophantine Geometry, §F.5.2. D. Mumford, Abelian Varieties, §6. C. L. Siegel (integral points on curves). Companion packages: WhereMazurConjectureSurvives, PriorArtAndSynthesisMazurTopologyOfRationalPoints.
