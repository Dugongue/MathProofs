# Field classification of the concurrence wall at three — proofs

Status: informal, not independently audited.

## 0. Setting and input

A *line-scheme* S = (𝒫, ℒ, I) and a *faithful realisation* over a field K are as in BoundedDegreeConcurrenceUniversality (BDCU) §0. Points and lines go to P²(K). A point lies on a declared line exactly when the incidence is declared. Declared points are pairwise distinct, and so are declared lines. Three points with no declared line through two of them are unconstrained: they may or may not be collinear.

Notation:
- Real₃(K) is the set of schemes with **every point on exactly 3 declared lines** that are faithfully realisable over K.
- Real_{≤d}(K) is the set of realisable schemes of point-degree ≤ d.
- Th_∃⁰(K) is the set of existential sentences of the ring language, without parameters, true in K.

**Input (Theorem W).** This is DesarguesForcingAndTheConcurrenceWallAtThree, Theorem B, with the repair of §1.1 below. There is a polynomial-time map F ↦ C_F from finite systems F ⊂ ℤ[x] to schemes. Every point of C_F lies on exactly 3 lines, and every line carries at most 7 points (§1.5). The map has two properties:
- (soundness, every field) if C_F is faithfully realisable over a field K, then F has a zero in K;
- (completeness, infinite fields) if K is infinite and F has a zero in K, then C_F is faithfully realisable over K.

Conversely, a faithful realisation is an existential sentence with integer coefficients (BDCU Cor 2, upper bound), for every field. Hence, for every infinite K, Real₃(K) ≡ Real_{≤3}(K) ≡ Th_∃⁰(K) by polynomial-time many-one reductions that do not depend on K.

Completeness rests on the completeness of the degree-4 construction in BDCU, which is not audited. Soundness is self-contained: it is Lemma 1.1 of the input together with relay soundness, and both hold over every field. We have rechecked both.

**Transfer (0.1).** For infinite K and L, Real₃(K) ⊆ Real₃(L) ⟺ Th_∃⁰(K) ⊆ Th_∃⁰(L).

*Proof.*
- (⇐) The realisation sentence φ_S of S lies in Th_∃⁰(K), hence in Th_∃⁰(L).
- (⇒) For ψ ∈ Th_∃⁰(K), let F_ψ be its system. Then C_{F_ψ} ∈ Real₃(K) ⊆ Real₃(L), so F_ψ has a zero in L by soundness. ∎

So every statement below about Th_∃⁰(K) is a statement about point-degree-3 configurations.

## 1. Corrections

### 1.1 Polynomial size, and characteristic 2 (input Theorem A, "On reduction size")

The input handles binary coefficients by doubling: τ′ + μ, then τ′ + 2μ, then (τ′ + 2μ) − τ′ = 2μ. The last step is Add(R, T) with R = τ′ + 2μ and T = −τ′. In characteristic 2 this gives T = R identically, so the variable q = T/R equals 1. That is a forbidden value, and the value 2μ = 0 cannot be carried by a port. **Completeness fails in characteristic 2 for the construction as written.** (Two independent checks in this run found this.)

Two further size problems are inherited:
- the normal form of BDCU Cor 2 ("products for disjunctions, sums of products for conjunctions of disjunctions") can be exponential;
- the program of BDCU §2 expands f_j(a − b) into monomials, which costs 2^k terms for a monomial of degree k.

**Repair (flattening).** Given an existential sentence:
1. Introduce one variable v_s for every subterm s, with equations v_s − v_{s₁} − v_{s₂}, v_s − v_{s₁}v_{s₂}, v_1 − 1 and v_0.
2. Replace u ≠ 0 by u·w − 1.
3. Replace a disjunction of two systems Σ₁ ∨ Σ₂ by λ·u_f (for f ∈ Σ₁) and u_g − λ·u_g (for g ∈ Σ₂). Here λ is fresh, and u_f, u_g are fresh variables with u_f − f and u_g − g. If λ ≠ 0, then Σ₁ holds. If λ = 0, then Σ₂ holds.

The output F has polynomials of degree ≤ 2, each with ≤ 3 monomials and coefficients ±1, and its size is linear. BDCU's unary loop then runs at most once per monomial, and the expansion of f(a − b) has at most 4 terms per monomial. Every value of the program is nonconstant in its own offset τ_j (BDCU Lemma 2.2), in every characteristic. So the reduction is polynomial-time and uniform in K, in every characteristic.

### 1.2 The least hard degree (input Theorem B, last sentence)

The input says d* = 3 "for every infinite K whose Th_∃⁰ is not decidable in linear time". The reductions are polynomial-time, so the correct condition is Th_∃⁰(K) ∉ P.

Th_∃⁰(K) is NP-hard for **every** field. Map a 3-CNF φ to the system x_i² − x_i = 0 together with ∏(1 − ℓ) = 0 for each clause, where a literal ℓ is x_i or 1 − x_i. Its zeros in any field are exactly the satisfying 0/1 assignments.

So d* = 3 for every infinite K if P ≠ NP. It holds unconditionally wherever Th_∃⁰(K) is provably outside P, for example where it is undecidable (ℚ, totally real fields).

### 1.3 Non-Pappus and anti-Fano (input package BDCU §6, README #5)

BDCU states that the non-Pappus configuration "is realisable over no commutative field". In faithful line-scheme semantics this is false. Omitting the ninth line imposes nothing, because its three points G, H, I share no other declared line. So every faithful realisation of the Pappus configuration realises non-Pappus.

The intended statement needs a *witness*: add a point W and a declared line {G, H, W}. Faithfulness then forces I ∉ GH, and the resulting scheme of point-degree ≤ 3 is realisable over no field. The same applies to the anti-Fano configuration (§5.2).

### 1.4 Number fields (RelativeConcurrenceWallEveryField, Lemma 5.1)

The proof extends σ : ℚ(α) → K to an automorphism of K. This can fail. Take K = ℚ(2^{1/4}) and α = √2 ↦ −√2 ∈ K. Both automorphisms of K fix √2.

*Repair.* Let θ be a primitive element of K and write the coefficients as polynomials in θ. If θ′ ∈ K is a root of the minimal polynomial of θ, then θ ↦ θ′ is an embedding K → K, and it is onto by dimension. The conclusion H10(K) ≡ Th_∃⁰(K) stands for number fields. The Galois-over-ℚ case was correct.

### 1.5 Line size 7 (sharpening of the input)

On a multiplication line A, B, U, P, Q, the input chains Desargues gadgets on consecutive triples, and P reaches degree 8. Use instead the triples {A, U, P}, {A, P, Q}, {B, U, Q}. Each new triple shares two distinct points with the points already known to be collinear, so all five points are forced onto one line, as in input Cor 1.3. Each gadget puts 2 lines at each of its three old points. Adding the rays (A, B: 3; U, P, Q: 2), the degrees become A 7, B 5, U 6, P 6, Q 6.

Wire points have 3 rays and gadget loads (4, 2, 4, 2), so they have degree ≤ 7. Relay points have degree ≤ 6. So every declared line has 3 points and every point lies on ≤ 7 lines. Dually: every point lies on exactly 3 lines, and every line carries ≤ 7 points. (The same improvement appears independently in a companion note.)

## 2. Decidable cells

**2.1 Algebraically closed fields, and fields containing one.** Let K contain an algebraically closed field k. An existential sentence true in K is true in K̄. By model completeness of ACF, k ≼ K̄, so the sentence is true in k ⊆ K. Hence Th_∃⁰(K) = Th_∃⁰(k) = Th_∃⁰(ACF_p) with p = char K. This is RelativeConcurrenceWallEveryField §4; the argument is standard.

Hence Real₃(ℂ) = Real₃(ℚ̄) = Real₃(ℂ(t)) = Real₃(ℂ((t))) = Real₃(ℂ(t₁, …, t_n)), and likewise over F̄_p.

Complexity: this is polynomial-time equivalent to Hilbert's Nullstellensatz problem HN_p (integer systems over F̄_p, or over ℚ̄ when p = 0). It is NP-hard (§1.2). It is in PSPACE by effective Nullstellensatz degree bounds (Brownawell, Kollár; not opened here). For p = 0 it is in AM under GRH (Koiran 1996; not opened here).

**2.2 Real closed fields, and formally real fields containing one.** Let K be formally real and contain a real closed field k. Then K embeds in a real closure K^{rc}, and k ≼ K^{rc} by model completeness of RCF. So Th_∃⁰(K) = Th_∃⁰(ℝ). Since Th_∃⁰(ℝ) is the existential theory of the reals ETR, **Real₃(K) is ∃ℝ-complete** for K = ℝ, ℝ_alg, ℝ(t), ℝ((t)), ℝ(t₁, …, t_n).

**2.3 Proposition (rational function fields).** For every infinite field k and every n, Th_∃⁰(k(t₁, …, t_n)) = Th_∃⁰(k). Hence Real₃(k(t₁, …, t_n)) = Real₃(k).

*Proof.*
- (⊇) is immediate.
- (⊆) By Rabinowitsch, a sentence of Th_∃⁰ is equivalent, in every field, to solvability of a finite system of polynomial **equations** G(x) = 0 over ℤ. Let x(t) ∈ k(t)^m be a solution. Its coordinates have finitely many poles in k^n. Since k is infinite, there is t⁰ ∈ k^n avoiding them (a nonzero polynomial over an infinite field has a non-root). Then G(x(t⁰)) = 0 in k. ∎

This fails for finite k, which is why F_q(t) is the genuine open cell (§3.4). Consequences:
- Real₃(ℚ(t)) is Σ⁰₁-complete;
- Real₃(ℝ(t)) is ∃ℝ-complete;
- Real₃(ℚ_p(t)) = Real₃(ℚ_p) is decidable;
- Real₃(F(t)) = Real₃(F) for every number field F.

**2.4 Proposition (ample fields).** Let K be ample (large). Let F be the function field of an integral K-variety W with a smooth K-point, for example K(t₁, …, t_n), or F = K((t)). Then Th_∃⁰(F) = Th_∃⁰(K), with parameters from K allowed.

*Proof.*
- K is existentially closed in K((t)) (Bary-Soroker–Fehm, arXiv 1106.1310, Prop 2.1(3), opened; due to Pop).
- K((t₁)) is henselian, hence ample (same source, §2.2). So K ≼_∃ K((t₁)) ≼_∃ K((t₁))((t₂)) ≼_∃ ….
- A smooth K-point w of W gives Ô_{W,w} ≅ K[[t₁, …, t_n]], so F embeds over K into K((t₁))…((t_n)).
- Hence Th_∃(K) ⊆ Th_∃(F) ⊆ Th_∃(K((t₁))…((t_n))) = Th_∃(K). ∎

Examples: ℚ_p, its finite extensions, ℂ((t)) and F_q((t)) are ample. So Real₃ is the same over ℚ_p, ℚ_p(t), ℚ_p((t)), and over the function field of any ℚ_p-curve with a smooth ℚ_p-point.

**2.5 Henselian fields.**
- ℚ_p and its finite extensions: Th_∃⁰ is decidable (Ax–Kochen, Ershov). So Real₃(ℚ_p) is decidable, and the sets Real₃(ℚ_p) are pairwise different for different p (by 0.1; for example ∃x x² + 1 = 0 holds in ℚ_p iff p ≡ 1 mod 4).
- F_q((t)) and F_q[[t]]: decidable, unconditionally (Anscombe–Fehm, arXiv 1501.04522, Cor 7.5, opened).
- More generally, for an equicharacteristic henselian nontrivially valued (K, v), Th_∃(K, v) is decidable iff Th_∃(Kv) is (same paper, Cor 1.3/7.4, opened). Ring sentences are valued-field sentences, so Real₃(K) is decidable whenever Th_∃(Kv) is.

**2.6 ℚ^tr (totally real numbers).** Th(ℚ^tr) is decidable (Fried–Haran–Völklein 1994, cited via RelativeConcurrenceWallEveryField; not opened here). So Real₃(ℚ^tr) is decidable, and NP-hard by §1.2.

## 3. Undecidable and open cells

**3.1 ℚ and totally real number fields.** ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130) and in every totally real number field (arXiv 2612.08971). So Th_∃⁰ is Σ⁰₁-complete there. For number fields, H10 with coefficients is equivalent to Th_∃⁰ by §1.4. Hence **Real₃(K) is Σ⁰₁-complete** for K = ℚ, every totally real number field, and every rational function field over one (§2.3).

**3.2 Other number fields.** Real₃(K) ≡ H10(K) by §1.4 and Theorem W. It is c.e., so it lies in Σ⁰₁, because K is a computable field. Hardness is open as far as we know beyond the totally real case. The same holds for ℚ^ab and ℚ^{ab,+}, where Th_∃⁰ ≡ H10 by normality (RelativeConcurrenceWallEveryField Lemma 5.1, Galois case) and H10 is open (Shlapentokh's question).

**3.3 Theorem (point-degree-3 configurations classify algebraic fields).** Let K and L be infinite algebraic extensions of the same prime field P.
- Real₃(K) ⊆ Real₃(L) ⟺ K embeds in L.
- Real₃(K) = Real₃(L) ⟺ K ≅ L.

For arbitrary infinite L of the same characteristic, Real₃(K) ⊆ Real₃(L) iff every finite subextension of K embeds in L.

*Proof.*
- (⇐) A realisation over K uses finitely many elements. These lie in a finite subextension E ⊆ K, and E embeds in L.
- (⇒) Let E = P(θ) ⊆ K be finite, and let m ∈ ℤ[y] be a lift of the minimal polynomial of θ (in characteristic p, coefficients in [0, p)). Then ∃y m(y) = 0 lies in Th_∃⁰(K), hence in Th_∃⁰(L) by 0.1, so E embeds in L.
- Embedding the whole of K: write K as a union of finite subextensions E₁ ⊆ E₂ ⊆ …. For L algebraic, each Hom(E_i, L) is finite and nonempty, and restriction maps make these sets an inverse system. By König's lemma there is a compatible family, that is, an embedding K → L.
- Isomorphism: an endomorphism of an algebraic extension of P is onto, since it permutes the finitely many roots in K of each polynomial. So K ↪ L ↪ K gives K ≅ L. ∎

**Corollary 3.3′ (MacLane-type configurations at exact degree 3).** Let f ∈ ℤ[x] be nonconstant. Then C_f (§0) has every point on exactly 3 lines and lines of ≤ 7 points, and:
- over every infinite field, C_f is realisable iff f has a root;
- over every field, realisable ⇒ f has a root.

MacLane's 8₃ is the special case f = z² − z + 1, up to the scheme used. Two number fields realise the same exact-degree-3 configurations iff they are isomorphic.

**3.4 F_q(t).** Real₃(F_q(t)) ≡ Th_∃⁰(F_q(t)). This set is c.e., and its decidability is open as far as we know. It is genuinely different from Th_∃⁰(F_q). For example, y(x^q − x) = 1 has the F_q(t)-point (t, 1/(t^q − t)) and no F_q-point. Specialising t to F_{q^n} shows that every sentence of Th_∃⁰(F_q(t)) holds in F_{q^n} for all large n. The converse fails: a geometrically irreducible projective curve of genus ≥ 1 with no F_q-point has F_{q^n}-points for large n, but no F_q(t)-point. With t as a parameter, H10(F_q(t)) is undecidable (Pheidas; Videla; recorded in Koenigsmann, arXiv 1309.0441, §5.2, opened). The two problems differ only by the constant t (§6.2).

**3.5 Theorem P (PAC fields).** Let K be PAC, with prime field P, and let Root(K) = {f ∈ ℤ[y] : f has a root in K}. Then Th_∃⁰(K) ≡_T Root(K) (one oracle algorithm for all PAC K), and Root(K) ≤_m Th_∃⁰(K). Hence Real₃(K) ≡_T Root(K).

*Proof.* Root(K) ≤_m Th_∃⁰(K) is trivial. For the converse, decide V(K) ≠ ∅ for an affine P-variety V given over ℤ, by induction on dim V. Pass to reduced structure and compute the P-irreducible components V_i. Let E_i be the algebraic closure of P in P(V_i). Since P is perfect, P(V_i) is regular over E_i, and the geometric components of V_i are the conjugates W_σ, one for each σ ∈ Hom_P(E_i, P̄). Two cases:
- *E_i embeds in K* (one query to Root(K), with the minimal polynomial of a primitive element). Then W_σ is defined over σ(E_i) ⊆ K and is geometrically integral, so W_σ(K) ≠ ∅ because K is PAC. Hence V(K) ≠ ∅.
- *E_i does not embed in K.* Let a ∈ V_i(K). Suppose a lies on exactly one component W_σ. Every τ ∈ Gal(K^{sep}/K) fixes a, so τW_σ = W_{τσ} also contains a, hence τσ = σ. So σ(E_i) is fixed by Gal(K^{sep}/K) and is separable, and therefore lies in K, a contradiction. So V_i(K) ⊆ Z_i := ⋃_{σ≠σ′}(W_σ ∩ W_{σ′}). This set is Galois-stable, hence defined over P, and has smaller dimension. Recurse on Z_i.

Every step is effective algebra over P. ∎

The method is classical in spirit (Fried–Jarden's embedding lemma for PAC fields; not opened); the proof above is self-contained.

**Corollary 3.5′.** For every Turing degree d there is a PAC field K of characteristic 0 with Real₃(K) of degree d. There are also PAC fields with Real₃(K) Σ⁰₁-complete.

*Proof.* Let X be a set of primes of degree d, and E = ℚ(√p : p ∈ X). By Kummer theory, ℚ(α) ⊆ E iff ℚ(α) is multiquadratic, generated by √d_j with each d_j > 0 a squarefree product of primes in X. This is decidable from X, so Root(E) ≤_T X. Also X ≤_m Root(E) via y² − p.

Let K be a PAC field that is regular over E. Such a K exists: iterate free composita of the function fields of all geometrically integral varieties, and take the union. Each step is regular (standard; Lang, Fried–Jarden), so E stays algebraically closed in K. Then Root(K) = Root(E).

If X is c.e., then V(K) ≠ ∅ iff some P-irreducible closed W ⊆ V has E_W ↪ K, which is a Σ⁰₁(Root) condition. So Th_∃⁰(K) is c.e., and Σ⁰₁-complete when X is the halting set. ∎

So ampleness alone says nothing about the degree-3 wall. Among PAC fields the wall is exactly the algebraic part.

## 4. Finite fields

**4.1 Fixed q: no wall at any degree.** P²(F_q) has q² + q + 1 points and as many lines. A scheme with more points or more lines than that is not realisable. So Real_{≤d}(F_q) is a finite set of isomorphism types for every d, and it is decided in linear time: count, then look up a table. By contrast, Th_∃⁰(F_q) is NP-complete for each fixed q (§1.2 for hardness; guess-and-evaluate for membership). So the equivalence of Theorem W fails over every finite field, and no polynomial-time reduction Th_∃⁰(F_q) → Real(F_q) exists unless P = NP. Soundness (§0) still holds: C_F ∈ Real(F_q) ⇒ F(F_q) ≠ ∅.

**4.2 Lemma E (effective completeness; degree count sketched).** There is a constant c such that, for every flattened F (§1.1) and every field K with |K| > c·|C_F|², if F has a zero in K, then C_F is faithfully realisable over K.

*Sketch.*
- Fix the zero ξ. Parametrise the construction of BDCU §4 and of input Lemma 1.2 by affine parameters: a point on a line through given points is p + s·x; a meet of two lines is a double cross product; a perspectivity centre is (R₁ × G₁) × (R₂ × G₂).
- After flattening, every program value is a rational function of (a, τ) of degree ≤ 4 (running sums are τ_j plus polynomials of degree ≤ 2). Every node, relay and gadget is built in one step from earlier objects. So every coordinate is a polynomial of degree O(1) in the parameters.
- Every faithfulness condition, and every condition "value ∉ {0, 1}, denominator ≠ 0", is a polynomial of degree O(1). It is nonzero over every field: BDCU's genericity argument and Lemma 1.2 are characteristic-free, as rechecked in §5.1.
- The product of the O(|C_F|²) conditions is a nonzero polynomial of degree ≤ c·|C_F|². It has a non-root in K^N once |K| exceeds its degree. ∎

**4.3 Corollary (uniform finite fields; modulo Lemma E).** {(S, 1^q) : S ∈ Real₃(F_q)} is NP-complete. With q in binary it is still in NP: certify the prime p by AKS and an irreducible polynomial of degree k by a polynomial-time irreducibility test, then give the coordinates.

*Hardness.* Map φ ↦ (C_{F_φ}, 1^q), where F_φ is the flattened SAT system of §1.2 (zeros = satisfying 0/1 assignments in every field) and q is the least prime > c·|C_{F_φ}|². ∎

**4.4 Corollary (least field size; modulo Lemma E).** This answers BDCU open question 3 for C_F. Let q_min(S) be the least q with S ∈ Real(F_q). Then q_min(C_F) ≤ max(c·|C_F|², least q with F(F_q) ≠ ∅). If F has a rational zero whose denominators have lcm D, take the least prime p > c·|C_F|² with p ∤ D. Fewer than log₂ D primes divide D, so by Chebyshev's bound p = O((|C_F|² + log D) · log(|C_F| + log D)). The same bound with the same proof applies to S_F of BDCU.

## 5. Characteristics 2 and 3

**5.1 The Desargues gadget does not degenerate in any characteristic.** In the model o = (0,0,1), p = (1,0,0), q = (0,1,0), r = (1,1,1), p′ = p + a·o, q′ = q + b·o, r′ = r + c·o, recomputing every (point, line) pair and every pair of points gives exactly these conditions:

  a, b, c ≠ 0; a ≠ 1; b ≠ 1; c ≠ −1; a ≠ c; b ≠ c; a + b ≠ 0; a + b ≠ 1; a + b − c ≠ 1; a − c ≠ 1; b − c ≠ 1.

In the input's table, the long conditions for Q′R′Y and R′P′Z factor as c·(1 + c − a − b). All conditions are linear with unit coefficients. Every faithful realisation of the bare gadget normalises to this model, because O, P, Q, R form a quadrangle by faithfulness. Hence the gadget is realisable over an infinite field of every characteristic. Over finite fields it needs q ≥ 5:
- F_2 and F_3 force a = b = 1 or a + b = 1;
- in F_4, a ≠ b in {ω, ω²} forces a + b = 1;
- over F_5, a = b = 4, c = 1 works.

Soundness (input Lemma 1.1) uses only linear algebra and is characteristic-free. Relays and anharmonic twists are characteristic-free. In characteristic 3, the value −1 is fixed by all six twists, but program values are nonconstant, so no twist is ever forced onto a fixed point. In characteristic 2, Neg is the identity on values, and its triple stays nondegenerate (BDCU §2). **The only characteristic-specific failure found is §1.1, and it is repaired.**

(In characteristic 2 alone, a cheaper forcing gadget exists: the complete quadrangle, whose diagonal points are collinear exactly in characteristic 2. See the companion note on minimal forcing gadgets. It does not change the classification.)

**5.2 Characteristic sets at exact degree 3.** For every set C of characteristics of Kahn's form, that is, a finite set of primes, or a cofinite set of primes together with 0, there is a scheme with every point on exactly 3 lines that is realisable over an infinite field K iff char K ∈ C:
- use C_F with F = {N} (constant N = ∏_{p∈C} p), or F = {N·x − 1};
- Lefschetz shows that no other sets occur (RelativeConcurrenceWallEveryField §6).

Explicit small examples:
- **Fano** (7₃, all 7 lines declared): realisable iff char 2.
- **Anti-Fano with witness**: quadrangle A, B, C, D; diagonal points D₁, D₂, D₃; the six quadrangle lines; plus a point W and a declared line {D₁, D₂, W}. Faithfulness forces A, B, C, D to be a quadrangle. In the frame A = (1,0,0), B = (0,1,0), C = (0,0,1), D = (1,1,1), we get D₁ = (1,1,0), D₂ = (1,0,1), D₃ = (0,1,1), with det = −2. So D₃ ∉ D₁D₂ iff char ≠ 2. Without the witness line the scheme is realisable in every characteristic (§1.3).
- **Möbius–Kantor 8₃** (all lines declared, = AG(2,3) minus a point): realisable iff z² − z + 1 has a root. In characteristic 3 it always has one (z = −1), and the configuration is realised in AG(2,3) ⊂ PG(2,3). In characteristic 2 a root means F_4 ⊆ K.

## 6. Shifts

**6.1 Degree 3 versus degree 4.** No shift over infinite fields: Real₃(K), Real_{≤4}(K) and Real(K) are pairwise polynomial-time equivalent, uniformly, and induce the same preorder on fields (0.1). Over finite fields both are trivial (4.1). A shift may still hide in the line size: at exact degree 3 with lines of exactly 3 points, i.e. geometric (n₃) configurations, nothing is known (§7).

**6.2 Degree 3 versus H10 with parameters.** Line-schemes carry no constants, so Real₃(K) sees Th_∃⁰(K), not H10(K) with coefficients in K.

| field | Real₃ (this note) | H10 with parameters |
|---|---|---|
| ℝ(t) | ∃ℝ-complete (2.2, 2.3) | undecidable (Denef 1978) |
| ℂ(t₁, t₂) | ≡ HN₀, decidable (2.1) | undecidable (Kim–Roush 1992) |
| ℂ(t) | ≡ HN₀, decidable | open |
| F_q(t) | open, c.e. | undecidable (Pheidas, Videla) |
| finite extensions of F_q(t) | open | undecidable (Shlapentokh, Eisenträger) |
| ℚ_p(t) | decidable (2.3, 2.4) | undecidable (Kim–Roush, Degroote–Demeyer; not opened) |
| F_q((t)) | decidable (Anscombe–Fehm) | decidable under resolution (Denef–Schoutens); open otherwise |
| number fields, ℚ^ab | ≡ H10 (no shift) | same |

The ℝ(t), ℂ(t₁, t₂), F_q(t), function-field and ℂ(t), F_p((t)) entries are as recorded in Koenigsmann, arXiv 1309.0441, §§5.2–5.3 (opened).

*One pinned cross-ratio is the whole difference.* Allow the input to designate one port (four points forced collinear by gadgets) whose frame value must equal a given t ∈ K ∖ {0, 1}. Pinned degree-3 realisability is then equivalent to H10(K) with coefficients in ℤ[t]. Feed the program a primitive frame variable y, pinned to t, and use F(y, x). Values built from y alone are nonzero constants such as t^k, which avoid {0, 1} for t transcendental. Every other value is nonconstant in an offset, so BDCU's genericity applies. So with one pin, degree-3 realisability is undecidable over ℝ(t) and F_q(t), and with two pins over ℂ(t₁, t₂). Without pins it is decidable over ℝ(t) and ℂ(t₁, t₂).

**6.3 Degree 3 versus the full theory.** Real₃(K) only ever reaches Σ⁰₁. Th(ℚ) defines ℤ and has degree 0^{(ω)}, while Real₃(ℚ) is Σ⁰₁-complete. Over ℂ(t), Real₃ is decidable, while the full theory is open (Koenigsmann §5.3).

**6.4 Degree 3 versus Th_∃⁰ over finite fields.** This is the only place where the equivalence itself breaks: NP-complete versus finite (4.1).

## 7. Open cells

- Th_∃⁰(F_q(t)) and its finite extensions: is Real₃(F_q(t)) decidable?
- H10 for number fields that are not totally real, for ℚ^ab and for ℚ^{ab,+}, which equals the degree-3 wall there.
- ℚ((t)) in the ring language without t: Th_∃⁰(ℚ((t))) strictly contains Th_∃⁰(ℚ) (an affine curve C ∖ C(ℚ) with C(ℚ) finite and nonempty), and its decidability is not settled here.
- The exact complexity of Real₃(ℚ_p) and Real₃(ℚ^tr) beyond "decidable, NP-hard".
- Lemma E in full detail (4.2–4.4 depend on it).
- Exact degree 3 with lines of 3 points, i.e. (n₃) configurations: does any of the field-dependent behaviour survive? Fano (char 2) and Möbius–Kantor (cube roots of unity) show that some does.
