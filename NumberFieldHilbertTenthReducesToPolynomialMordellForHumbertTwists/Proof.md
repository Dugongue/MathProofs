# Hilbert's tenth problem over a number field reduces to a polynomial Mordell bound for the twists of one Humbert curve

Status: written proof, not independently audited. Type: REDUCTION. It holds for every number field and rests on Theorem B of arXiv 2612.08971 and on the lemmas of its §2. We read those lemmas line by line but did not re-derive them. No new number field is proved to have undecidable H10 here.

## 0. Conventions

K is a number field and d = [K:ℚ]. h is the absolute logarithmic Weil height. A subset of Kʳ is *Diophantine over K* if it is the projection of the K-solutions of a finite system of polynomial equations with coefficients in K. For the set ℤ, coefficients may be taken in ℤ. Expand the defining system in a ℚ-basis of K, clear one common denominator and keep all variables in K, as in the proof of Proposition 4.3 of arXiv 2612.08971. That step does not use a real place. 𝒟 denotes the class of number fields in which ℤ is Diophantine.

**Contact primes (arXiv 2612.08971, Def. 1.2).** Fix a finite set Θ ⊂ K of *marks* with 0 ∈ Θ, and a finite set S₀ of finite places outside which the marks are integral and pairwise distinct modulo v. For T ∈ K∖Θ, a *contact prime* is a finite place v ∉ S₀ such that v(T − θ) is positive and odd for some θ ∈ Θ. Put D_Θ(T) = ∏ N v over the contact primes.

**Fact B (arXiv 2612.08971, Theorem B).** Let K be any number field. Suppose that for some data (Θ, a finite Galois H/K, S₀, pole bounds) there are C, κ > 0 with h(T) ≤ C·D_Θ(T)^κ for every *admissible* T. Here admissible means: positive at every real place, with the prescribed poles, and with every contact prime split in H. Then ℤ is Diophantine in K.

Every admissible T lies in K∖Θ, so the inequality for **all** T ∈ K∖Θ is a sufficient hypothesis. We use it in that form, with H = K and no pole conditions.

## 1. The Humbert curve of five marks and its twists

Fix five distinct marks θ₀ = 0, θ₁, …, θ₄ in K, and put

  f_i(T) = (T − θ_i)/(T − θ₀)  (i = 1, …, 4).

**Lemma 1.1.** Let 𝓗_Θ be the smooth projective curve over K with function field K(T)(√f₁, …, √f₄). It is geometrically integral of genus 5. The map T: 𝓗_Θ → ℙ¹ is Galois with group (ℤ/2)⁴ and is branched exactly over θ₀, …, θ₄, each with ramification index 2.

*Proof.* In K̄(T)^×/K̄(T)^{×2}, the class of a product ∏_{i∈I} f_i has divisor ≡ Σ_{i∈I}(θ_i) + |I|(θ₀) (mod 2). For I ≠ ∅ this is non-zero, since the θ_i are distinct. So the four classes are independent. By Kummer theory the extension has degree 16 over K̄(T) as well as over K(T), so K is algebraically closed in the function field and the curve is geometrically integral. Inertia at a point of ℙ¹ is non-trivial only where some f_i has odd order. That happens at θ_i for i ≥ 1, where only f_i has odd order, and at θ₀, where every f_i has a simple pole. In both cases the inertia group has order 2. At ∞ every f_i equals 1, and every other point is unramified. Riemann–Hurwitz then gives 2g − 2 = 16·(−2) + 5·8·1 = 8, so g = 5. ∎

These are the classical Humbert curves: genus 5, with a (ℤ/2)⁴-action whose quotient is ℙ¹ branched over five points. Over K̄ the Jacobian is isogenous to the product of the five elliptic curves y² = ∏_{j∈J}(T − θ_j) with |J| = 4. Those are the quotients by the characters of even support.

**Twists.** For u = (u₁, …, u₄) ∈ (K^×)⁴, the twist 𝓗_{Θ,u} is the curve with function field K(T)(√(u₁f₁), …, √(u₄f₄)). Its K-points away from the branch fibres and from T = ∞ have T-coordinates in

  𝒯_u(K) = { T ∈ K∖Θ : f_i(T) ∈ u_i·K^{×2} for i = 1, …, 4 }.

The sets 𝒯_u(K) depend only on the class of u in (K^×/K^{×2})⁴, and they partition K∖Θ. Each one is finite by Faltings, since the genus is 5. The *twist conductor* is

  N_{S₀}(u) = ∏ N v, over finite v ∉ S₀ at which v(u_i) is odd for some i.

**Definition (PTM).** PTM(K, Θ, S₀) is the following statement. There are C, κ > 0 such that h(T) ≤ C·N_{S₀}(u)^κ for every u ∈ (K^×)⁴ and every T ∈ 𝒯_u(K).

In words: the rational points on the quadratic twists of one fixed genus-5 curve have height bounded polynomially in the conductor of the twist. This is a uniform, polynomially effective Mordell statement for one twist family.

**Lemma 1.2.** If S₀ is as in §0, then N_{S₀}(u) = D_Θ(T) for every T ∈ 𝒯_u(K).

*Proof.* Let v ∉ S₀. If v(T − θ_k) > 0 for some k, then for j ≠ k we have v(T − θ_j) = v((T − θ_k) + (θ_k − θ_j)) = 0, because θ_k − θ_j is a v-unit. If v(T) < 0, then v(T − θ_j) = v(T) for every j, because the marks are v-integral. Otherwise every v(T − θ_j) is 0. Hence:

- contact with θ_k, k ≥ 1: v(f_k(T)) = v(T − θ_k) and v(f_i(T)) = 0 for i ≠ k;
- contact with θ₀: v(f_i(T)) = −v(T) for every i;
- a pole, or no contact: v(f_i(T)) = 0 for every i.

So some v(f_i(T)) is odd exactly when v(T − θ) is positive and odd for some mark θ, that is, when v is a contact prime. Since v(u_i) ≡ v(f_i(T)) (mod 2), the two products agree. ∎

**Theorem 1 (reduction).** Let K be a number field. If PTM(K, Θ, S₀) holds for some five distinct marks in K containing 0, then ℤ is Diophantine in K, and H10(K) is undecidable.

*Proof.* For T ∈ K∖Θ, put u_i = f_i(T). Then T ∈ 𝒯_u(K), and Lemma 1.2 gives h(T) ≤ C·D_Θ(T)^κ. This holds for all T ∈ K∖Θ, hence for all admissible T. Fact B applies. ∎

**Proposition 1.3 (equivalence with the unrestricted hypothesis).** For fixed Θ and S₀, PTM(K, Θ, S₀) holds if and only if there are C, κ with h(T) ≤ C·D_Θ(T)^κ for all T ∈ K∖Θ.

*Proof.* Every T ∈ K∖Θ lies in exactly one 𝒯_u(K), and Lemma 1.2 identifies the two right-hand sides. ∎

So the hypothesis of the method of arXiv 2612.08971, in its unrestricted form, is exactly a polynomial Mordell bound for the twists of one Humbert curve. The admissibility restrictions (positivity, prescribed poles, splitting in H) only weaken what has to be proved.

**Remark 1.4 (polynomial is the threshold for this method).** Lemma 3.2 of arXiv 2612.08971 lowers any exponent κ to any η > 0 by taking r ≥ κ/η integer translates of the marks. Then D_{Θ'}(T) = ∏_{i<r} D_Θ(T + i t₀), and the translate with the smallest factor gives D_Θ^κ ≤ D_{Θ'}^{κ/r}. A bound of the form h ≤ C·exp(c (log D)^{1+ε}) does not survive this step. The smallest factor is at most D_{Θ'}^{1/r}, and exp(c((log D_{Θ'})/r)^{1+ε}) is not O(D_{Θ'}^η) for any fixed r. The Diophantine construction needs κ < 1/(2d): see the inequalities ending the proofs of Propositions 4.1 and 4.2 there. So a polynomial bound is exactly what the method can use. This is a statement about the method only.

## 2. Ladder of hypotheses and inheritance

**Proposition 2.1.** Let ≥ 5 rational marks containing 0 be fixed. Then abc over K implies PTM(K, Θ, S₀) for a suitable S₀, with h(T) ≪ 1 + log N_{S₀}(u).

*Proof.* arXiv 2612.08971, Lemma 5.1, gives h(T) ≪ 1 + log D_Θ(T) under abc_K for at least five distinct rational marks including 0. The Belyi map is taken over ℚ, so abc over K suffices. Lemma 1.2 converts D_Θ into N_{S₀}. Finally 1 + log N ≪ N^κ for any κ > 0. ∎

**Proposition 2.2 (inheritance by subfields).** Let K ⊆ L, let Θ ⊂ K, and let S₀^L be the places of L above S₀. If the unrestricted inequality holds over L with exponent κ, then it holds over K with exponent [L:K]·κ. Hence PTM(L, Θ, S₀^L) implies PTM(K, Θ, S₀).

*Proof.* Let T ∈ K∖Θ and let w ∉ S₀^L be a contact prime of T in L, lying over v. Then w(T − θ) = e(w|v)·v(T − θ) is odd and positive, so v(T − θ) is odd and positive and v is a contact prime of T in K. Hence D^L_Θ(T) ≤ ∏_{v contact} ∏_{w|v} N w ≤ D^K_Θ(T)^{[L:K]}. Heights do not change. Then apply Proposition 1.3 on both sides. ∎

This matches the closure of 𝒟 under subfields. It also shows that PTM can only be easier for smaller fields.

## 3. The QM-surface form: polynomial effective Shafarevich for fake elliptic curves

Let B = (2, −3)_ℚ be the quaternion algebra of discriminant 6, and let 𝒪 be the maximal order of arXiv 2612.08971 §2.1.

**Definition (PS).** PS(K) is the following statement. There are a finite set S of finite places of K and constants C, κ > 0 with the following property. Let F/K be a finite extension with [F:K] ≤ 144. Let A/F be a principally polarized abelian surface with an action of 𝒪 such that End⁰(A_{K̄}) = B (no CM), and such that A has good reduction at every place of F not above S ∪ {3}. Then

  h_F(A) ≤ C·( ∏ N v )^κ,

where the product runs over the places v ∉ S of K that ramify in F, and h_F is the stable Faltings height.

**Theorem 2.** For every number field K, PS(K) implies that ℤ is Diophantine in K.

*Proof.* We use only those parts of arXiv 2612.08971 §2 whose proofs make no use of total reality. We checked each against the text.

Put z_* = 3 and z = 3 + 1/T. The marks Θ = {0, −1/2, −1/4, −1, −1/5} are sent to 𝒞 = {∞, ±1, ±2}. We have z − a = (3 − a)(T − θ_a)/T with θ_a = 1/(a − 3), and z has a pole exactly where T has a zero. So away from a fixed finite set the substitution preserves contact orders. Hence D_Θ(T) = D_z and h(T) = h(z) + O(1). This is the first assertion of the five-marks lemma of §2.1 there, and it needs no positivity. Let S₀ contain: S, the places above 2, 3 and 5, the bad and exceptional places of the two fixed covers, and the places where the marks are not integral or collide.

Finitely many T give z ∈ {0, ±1, ±2} or z² = −8, or give a CM fibre. The CM case is finite by the paragraph on CM points in §2.2 there, which uses only Shimura reciprocity and [K:ℚ] = d. These T go into the constant. For every other T, take a point x of the full-level-3 marked cover above j(z), with j = 16X²/(X − 4)³ and X = z², and put A = A_x. Then the following hold.

- (i) A is a principally polarized abelian surface with an 𝒪-action and End⁰(A_{K̄}) = B. It is defined over the splitting field L₀ of the fibre, and [L₀ : K] divides 144. This is the marked-datum lemma of §2.1 and is general in K.
- (ii) L₀/K is unramified outside S₀ and the odd contacts of z. This is the tame-specialization paragraph at the start of §2.2, which is general in K.
- (iii) A has good reduction over L₀ at every place not above 3. A has potentially good reduction everywhere (the potential good reduction lemma of §2.2, which uses only that B is a division algebra), and A[3] is L₀-rational. Hence inertia acts trivially, by the Serre–Tate criterion. This is the paragraph after that lemma, and it is general in K.

PS(K) with F = L₀ now gives h_F(A) ≤ C·(c₀·D_z)^κ, where c₀ = ∏_{v ∈ S₀} N v bounds the ramified places of S₀∖S. The quotient-height lemma of §2.4 compares theta height and Faltings height on the fixed quaternionic family, and is general in K. It gives h(j(z)) ≪ 1 + max{0, h_F(A)}. Since j is a rational function of z of degree 6, h(j(z)) = 6h(z) + O(1). Therefore h(T) ≪ D_Θ(T)^κ for all T ∈ K∖Θ, and Fact B applies. ∎

**Remark 3.1.** For totally real K of degree > 1, arXiv 2612.08971 (Proposition 2.1) proves the conclusion of PS for the surfaces that arise from *admissible* T only. Admissible T are totally positive and have poles of depth ≥ 1 and ≥ 2 at two auxiliary places v₀ and v₁. That paper does not prove PS(K) as stated here, and we do not claim it.

## 4. Exactly where total reality enters arXiv 2612.08971

All uses are inside §2, the proof of the height bound. §1.2 (Theorem B), §3, §4, §5 and the appendix work over an arbitrary number field. Their only use of real places is "positive at every real place", expressed by Siegel's four squares, and the paper omits it when there are no real places.

| # | Step in §2 | What needs K totally real |
|---|---|---|
| 1 | Choice of q₀ ≡ 3 (mod 4) split completely in K (§2.1) | Chebotarev with complex conjugation trivial on the totally real normal closure and non-trivial on ℚ(√−1) |
| 2 | Positivity of P(z) = (z² − 1)(z² − 4) at every real place (five-marks lemma) | Makes K_z = K(√−P(z)) a CM field (residual-representation lemma (1)) |
| 3 | Oddness of r₃ | Complex conjugation at every real place exchanges the axes |
| 4 | Theta lift and modularity (§2.3) | Automorphic induction from the CM field K_z to a Hilbert modular form over K; Gee's modularity lifting theorem over totally real fields |
| 5 | Shimura-curve Jacobian (§2.4) | Jacquet–Langlands to the quaternion algebra over K ramified at d − 1 real places (and at v₀ if d is even); compact Shimura curve since d > 1; Saito's Galois representations; Javanpeykar's Belyi-degree bound |

For comparison, the paper over ℚ (arXiv 2611.16130) uses ℚ in four steps: real intervals with a denominator bound, the Tian–Yuan–Zhang square-denominator criterion, the von Känel–Kret height theorem over ℚ (with G_ℚ-conjugates), and Green–Tao. arXiv 2612.08971 replaces each by a tool valid over any K: approximation in the formal group at one finite place together with the product formula; the cubic-twist identity (1 − ξ)(1 − π) + (1 − ξ⁻¹)(1 − ξπ) = 3; the constellation theorem of Kai–Mimura–Munemasa–Seki–Yoshino; and the five-mark height bound. **The single remaining obstruction for an arbitrary K is the height bound**, which by §1 is PTM(K).

## 5. Why descent does not supply the height bound (method obstructions)

The following are explanations, not theorems. They record why the routes tried here fail. Write L ⊇ K₀ with K₀ totally real.

1. **Rank-stable curves.** For every quadratic L/K₀ there is E/K₀ with rank E(K₀) = rank E(L) = 1 (Zywina, arXiv 2505.16960). Hence x(mE(L)) is a Diophantine subset of L contained in K₀. It has only ≍ (log H)^{1/2} elements of height ≤ H. Running Fact B over L with parameters restricted to K₀ would require a shift s inside such a set for which every numerator of s + u − θ is a prime element (the constellation-parameters lemma of §3.3). No result gives primes along such sparse sequences. Restricting parameters to K₀ by other means presupposes that K₀ is Diophantine in L, which is equivalent to L ∈ 𝒟 (by the equivalence lattice of the earlier package DiophantineIntegersInNumberFieldsLatticeAndMazurIncompatibility).
2. **The Pasten–Vidaux route (arXiv 2611.24748) with base K₀.** Rank stability over K₀ is now unconditional (Zywina), and ℤ is Diophantine in K₀. But their contradiction needs a *linear* lower bound N_odd(G(b)) ≥ (2 + ε)h(b), while the upper bound is N_odd(G(b)) ≤ 2h(b) + O(1). A PTM-type bound gives only N_odd ≥ κ⁻¹ log h − O(1), which is consistent with N_odd = 2h for every large h. So the step fails without abc over L.
3. **Norms and Weil restriction.** A parameter T ∈ L∖K₀ is a K₀-point of the surface Res_{L/K₀} ℙ¹. The norms N(T − θ) = (u − θ)² + αv², where T = u + v√−α, are binary quadratic forms, not values of a single parameter on a curve. The Shimura-curve attachment needs a parameter on ℙ¹, so the totally real bound does not transfer.
4. **Baker's method instead of modularity.** Effective Shafarevich for elliptic curves over any K is available by Baker's method, but elliptic families must meet the cusps of the modular curve. At an *even* contact with a cusp the reduction stays multiplicative, while the Diophantine predicate (the odd-valuation lemma of §3.4, from the authors' Pheidas predicate) only sees *odd* contacts. Hyperelliptic families have the same defect, since the hyperelliptic locus is affine and has no complete curves. Compact Shimura curves, whose surfaces have potentially good reduction everywhere, are what make even contacts harmless. That is why PS is phrased for fake elliptic curves.

## 6. Unknowns

Over ℚ: 26 unknowns (Sun, arXiv 2611.14605), and 27 with a uniform degree in our earlier package. Over ℚ(√2), ℚ(√3), ℚ(√6): ℤ is defined with 19 unknowns and H10 is undecidable with 38 (Sun, arXiv 2611.25002). For a general totally real K, Corollary 1.1(2) of arXiv 2612.08971 gives a finite N_K without a value.

The construction there needs κ ≤ 1/(4d) from the base exponent 24. That takes r ≥ 96d translates and |Θ'| = 5r ≥ 480d marks, and each mark contributes one row of witnesses to the global condition. So *that construction's* count grows at least linearly in d. This is an observation about the construction, not a lower bound. Under abc over K, six marks suffice for every K (Proposition 2.1 with κ = 1/(4d)), so the mark count no longer depends on d. We did not check whether the remaining predicates (the odd-valuation lemma and the valuation rings) have d-independent sizes.

## 7. Open questions

1. Does PTM(K) hold for one imaginary quadratic field? Even in the restricted (admissible) form it would put the field in 𝒟.
2. Is PTM(K) or PS(K) implied by modularity statements over CM fields, such as potential modularity together with a geometric realization giving Faltings-height bounds? No such realization is known for Bianchi forms.
3. Is the converse of Theorem 1 true in any sense? Does K ∈ 𝒟 force any height bound on Humbert twists?
4. Is there a d-independent bound on the number of unknowns for H10 over all totally real fields? The companion package NoUniformDiophantineDefinitionOfIntegersAcrossCMOrTotallyRealFields shows that the *size* of a definition (counting coefficients) must be unbounded.

## References

- M. Bhargava, A. Burungale, *A Diophantine definition of ℤ in ℚ*, arXiv 2611.16130.
- M. Bhargava, A. Burungale, *Hilbert's tenth problem over totally real number fields*, arXiv 2612.08971 (Theorem B; §2 lemmas; Lemma 5.1).
- H. Pasten, X. Vidaux, *On Hilbert's tenth problem for number fields*, arXiv 2611.24748.
- D. Zywina, *Rank one elliptic curves and rank stability*, arXiv 2505.16960.
- Z.-W. Sun, arXiv 2611.14605 and arXiv 2611.25002.
- G. Faltings (finiteness for curves of genus ≥ 2); J.-P. Serre, J. Tate (good reduction criterion).
