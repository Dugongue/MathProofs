# Tangency schemes and the derivation up to scale — proofs

Status: informal, not independently audited. (K, ∂) is a differential field of characteristic 0 with ∂ ≠ 0. C = ker ∂ is its constant field, which contains ℚ, so it is infinite, and K ≠ C. Write x′ for ∂x, applied coordinatewise to vectors.

## 0. Definitions and inputs

**Tangency.** For p = [x̂] ∈ P²(K) and ℓ = [ŷ] with ŷ·x̂ = 0, put T(p, ℓ) :⟺ ŷ·x̂′ = 0.
- *Well defined:* (λx̂)′ = λ′x̂ + λx̂′ and ŷ·x̂ = 0 give ŷ·(λx̂)′ = λ ŷ·x̂′.
- *Self-dual:* 0 = (ŷ·x̂)′ = ŷ′·x̂ + ŷ·x̂′.
- *Equivariance:* T is preserved by PGL₃(C), since (gx̂)′ = gx̂′ for constant g.
- *Scale invariance:* T is unchanged if ∂ is replaced by c∂ with c ∈ K^×.

**Tangency schemes.** A tangency scheme is a line-scheme (𝒫, ℒ, I) with sets T⁺, T⁻ ⊆ I. A faithful realisation is a faithful realisation of the line-scheme in P²(K) with T(p, ℓ) for (p, ℓ) ∈ T⁺ and ¬T(p, ℓ) for (p, ℓ) ∈ T⁻. Point-degree counts lines only.

**Th_∃⁰(K, [∂])** is the parameter-free existential theory of (K, +, ·, 0, 1, Rat), where Rat(s, z, σ) :⟺ s′ = σz′. Negated atoms are allowed.

**Inputs and re-check.** These are as in OrientedConcurrenceWallsAtZeroAndThree §0. We use:
- the value program and Lemmas 2.1 and 2.2 of BoundedDegreeConcurrenceUniversality ("BDCU");
- its relay Lemma 1.1;
- the Desargues gadget, virtual lines and T_F of DesarguesForcingAndTheConcurrenceWallAtThree ("DF").

Their completeness proofs are sequential and generic, so each new element may be restricted to a Zariski-dense subset of its parameter space. Here we use:
- PGL₃(C), which is Zariski dense in PGL₃(K) because C is infinite;
- C^N, which is Zariski dense in K^N.

## 1. Constant points

**Lemma 1.**
- (a) If p lies on two distinct lines ℓ₁, ℓ₂ with T(p, ℓ₁) and T(p, ℓ₂), then p ∈ P²(C).
- (b) If p ∈ P²(C), then T(p, ℓ) for every ℓ ∋ p.
- (c) Let o, e ∈ C³ be independent and V = [o + f·e] with f ∈ K. Every line m ∋ V other than the line [o, e] satisfies T(V, m) ⟺ f′ = 0.

*Proof.*
- (a) x̂′ lies in the two 2-dimensional subspaces ℓ̂₁ ∩ ℓ̂₂ = Kx̂, so x̂′ = μx̂. Then (x_i/x_j)′ = (μx_i x_j − x_i μx_j)/x_j² = 0, so p has constant ratios.
- (b) Take a constant representative, so x̂′ = 0.
- (c) The derivative of the representative is f′e. If f′ ≠ 0 and T(V, m), then e ∈ m̂, so m ∋ [e], [o + fe], and m = [o, e]. ∎

## 2. The tangent-slope gadget

**Gadget R(e, u, r).** All declared lines have exactly 3 points (fillers are fresh points lying on that line only), except the virtual lines (DF Cor. 1.3).

- **Constant points:** O, E_x, E_y, X₁, Y₁. Each gets two declared lines {q, F, F′}, both in T⁺.
- **Virtual lines:**
  - the x-axis, through O, X₁, Z, E_x (in this order);
  - the y-axis, through O, Y₁, S, E_y;
  - the line at infinity L, through E_x, E₋, D, E_y.
- **Declared 3-point lines:** {X₁, Y₁, E₋}, the vertical {Z, E_y, P}, the horizontal {S, E_x, P}, and the tangent line ℓ = {P, D, F_ℓ}, with (P, ℓ) ∈ T⁺ (or T⁻ for the negated gadget R⁻).
- **Ports:** x-port (O, E_x, X₁, Z) of value e; y-port (O, E_y, Y₁, S) of value u; L-port (E_x, E_y, E₋, D) of value r. Each port is relayed to its copy path as in BDCU.

**Lemma 2 (soundness).** In every faithful realisation, u′ = −r·e′ if (P, ℓ) ∈ T⁺, and u′ ≠ −r·e′ if (P, ℓ) ∈ T⁻.

*Proof.*
1. By DF Cor. 1.3 the virtual lines are genuine lines. By Lemma 1(a), O, E_x, E_y, X₁, Y₁ are constant.
2. **The frame is a triangle.** Suppose O, E_x, E_y lie on one line m₀. Then both axes equal m₀. So the declared vertical line contains Z and E_y, which are distinct points of m₀, and hence equals m₀ and contains O, which is not declared on it. Contradiction.
3. **Constant normalisation.** Choose constant representatives o, e_x, e_y. X₁ is a constant point of the line through O and E_x, different from both. A linear dependence among vectors of C³ holds over C, so X₁ = [αo + βe_x] with α, β ∈ C^×. Rescale e_x by constants so that X₁ = [o + e_x], and likewise Y₁ = [o + e_y].
4. **E₋.** E₋ lies on L = [e_x, e_y] and on the line X₁Y₁, which differs from L (otherwise X₁ ∈ L ∩ OE_x = {E_x}). So E₋ = [e_x − e_y].
5. **Z, S, P.** Z = [o + e·e_x] with e = fv(O, E_x, X₁; Z), and S = [o + u·e_y]. P lies on the distinct declared lines ZE_y and SE_x, so P = [o + e·e_x + u·e_y].
6. **D.** D ∈ L ∖ {E_x, E_y}, so D = [e_x + δe_y]. In the frame E_x ↦ 0, E_y ↦ ∞, E₋ ↦ 1, with representative −e_y for E_y, we get D = e_x + (−δ)(−e_y), so r = −δ.
7. **ℓ.** ℓ = PD. The derivative of P's representative is e′e_x + u′e_y. It lies in span(o + ee_x + ue_y, e_x + δe_y) iff its o-coefficient vanishes and it is a multiple of e_x + δe_y, that is, iff u′ = δe′. ∎

**Lemma 3 (completion).** Let e, u ∈ K ∖ {0, 1} and r ∈ K ∖ {0, 1} with u′ = −re′. Suppose the finitely many inequations listed below hold. Then for generic g ∈ PGL₃(C), generic fillers and generic relays, the gadget is faithfully realised and satisfies its T⁺ decorations. For R⁻, the same holds with u′ ≠ −re′.

*Proof.*
1. Put O, E_x, E_y, X₁, Y₁ = g·((0,0,1), (1,0,0), (0,1,0), (1,0,1), (0,1,1)). The points Z, S, P, E₋, D, the lines and ℓ are then determined.
2. The constancy lines are generic lines through constant points, so they are tangent by Lemma 1(b). T(P, ℓ) holds by step 7 of Lemma 2, read backwards.
3. Internal faithfulness amounts to the following, in affine coordinates (with ρ = −r):
   - ℓ (Y − u = ρ(X − e)) avoids O, X₁, Y₁, Z, S, E_x, E_y, E₋: u ≠ ρe, u ≠ ρ(e − 1), 1 − u ≠ −ρe, u ≠ 0, ρe ≠ 0, ρ ≠ 0, ρ ≠ ∞, ρ ≠ −1;
   - the vertical X = e avoids O, X₁, Y₁, S: e ≠ 0, 1;
   - the horizontal Y = u avoids O, X₁, Y₁, Z: u ≠ 0, 1;
   - the line X + Y = 1 avoids P, Z, S, D: e + u ≠ 1, e ≠ 1, u ≠ 1, ρ ≠ −1;
   - the points are pairwise distinct, which follows from the same list.
4. Faithfulness against earlier elements, and of the fillers, constancy lines and Desargues gadgets, follows from genericity of g ∈ PGL₃(C) (a Zariski-dense set) and of the other choices. This is §0. ∎

## 3. Normal form and the reference trick

**Lemma 4.** From an existential sentence θ of (K, Rat) one computes in polynomial time a finite G ⊂ ℤ[x̄, δ̄] with the following property, uniformly for all (K, ∂) as above: K ⊨ θ iff there exist e ∈ K ∖ C and x̄ ∈ K^n with G(x̄, x̄′/e′) = 0. Here G is a system of equations (inequations are already removed).

*Proof.*
1. **Flatten and use selectors.** Flatten so that Rat-atoms have variable arguments. Use 0/1 selectors as in the oriented package, Lemma 3:
   - b = 1 → Rat(s, z, σ) becomes Rat(bs, bz, σ), since b is constant and Rat(0, 0, σ) holds;
   - b = 1 → ¬Rat(s, z, σ) becomes ¬Rat(bs + (1 − b)e, bz, σ). This uses e′ ≠ 0, because ¬Rat(e, 0, σ) ⟺ e′ ≠ 0.
2. Add the conjunct ¬Rat(e, e, 0), that is e′ ≠ 0. This is harmless, since ∂ ≠ 0.
3. **Divide by e′.** With δ_i := x_i′/e′, an atom Rat(x_i, x_j, x_k) becomes δ_i − x_kδ_j = 0, and an atom ¬Rat(x_i, x_j, x_k) becomes δ_i − x_kδ_j ≠ 0. Remove the inequations by Rabinowitsch. ∎

**Program Ψ_θ.** Use BDCU's program in which:
- each x_i is encoded as a_i − b_i;
- each δ_i is encoded as r_{b_i} − r_{a_i};
- e is a further primitive.

G is expanded in monomials of {a_i, b_i, r_{a_i}, r_{b_i}}. For every primitive u ∈ {a_i, b_i}, add one gadget R(e, u, r_u). Add one non-constancy pin: in one gadget, a declared line m = {Z, F, F′} through the x-port point Z, with (Z, m) ∈ T⁻.

*Soundness.*
1. By Lemma 2, a_i′ = −r_{a_i}e′ and b_i′ = −r_{b_i}e′. So x_i′ = (r_{b_i} − r_{a_i})e′ = δ_i e′.
2. By Lemma 1(c), the pin gives e′ ≠ 0.
3. BDCU Lemma 2.1 gives G(x̄, δ̄) = 0 with δ_i = x_i′/e′. Lemma 4 gives θ.

*Completeness.*
1. Fix e ∈ K ∖ C with e ∉ {0, 1}. Since e + C ⊂ K ∖ C is infinite, such an e exists.
2. Given a solution ξ, take (c, d, τ) ∈ C^{2n+r} and put
   - a_i = c_i e + d_i and b_i = a_i − ξ_i;
   - r_{a_i} = −c_i and r_{b_i} = −c_i + ξ_i′/e′.
3. Then a_i′ = c_i e′ = −r_{a_i}e′, b_i′ = −r_{b_i}e′, and r_{b_i} − r_{a_i} = ξ_i′/e′ = δ_i. So G holds identically in (c, d, τ).
4. Every primitive is a nonconstant polynomial in (c, d): a_i, b_i in d_i, and r_{a_i}, r_{b_i} in c_i. So BDCU's check (monomials nonconstant, twists not identically 0 or 1, running sums nonconstant in τ) goes through.
5. Lemma 3's inequations are nonzero polynomials in (c_i, d_i). Each has one of the forms (u − h) with h free of d_i, (ρ − const) with ρ = c_i or c_i − ξ_i′/e′, or e − const with e ∉ {0, 1}. For example, u − ρe = d_i for u = a_i, and d_i − ξ_i + ξ_i′e/e′ for u = b_i.
6. C^N is Zariski dense, so a generic (c, d, τ) avoids all of them. The pin holds by Lemma 1(c), since e′ ≠ 0 and m is generic.

**Degrees (primal).**
- E_x, E_y: 2 + 2 (virtual-line ends) + 1 + 2 (constancy) + 2 (rays) = 9.
- O: 2 + 2 + 2 + 2 = 8. X₁: 4 + 1 + 2 + 1 = 8. Z: 4 + 1 + 1 + 1 = 7.
- E₋, D: ≤ 6. P: 3. Fillers: 1.
- T_F points: ≤ 8.

Every declared line has exactly 3 points.

**Theorem 1.** Tangency-scheme realisability over (K, ∂) is polynomial-time many-one equivalent to Th_∃⁰(K, [∂]), uniformly, in both the primal class (lines of exactly 3 points, points on ≤ 9 lines) and the dual class (every point on exactly 3 lines, lines ≤ 9 points).

*Proof.*
- *Lower bound:* the construction above for the primal class. Dualise for the other class; tangency, constancy and frame values are self-dual.
- *Upper bound:* incidences, distinctness and T^± are existential in (K, Rat). For T^±, use ∃z (¬Rat(z, z, 0) ∧ ⋀_i Rat(x_i, z, σ_i) ∧ Σ y_iσ_i = 0, respectively ≠ 0). Since z′ ≠ 0, Σ y_i x_i′ = z′ Σ y_iσ_i. ∎

## 4. The naive analogue fails

**Theorem 2.** Let ∂₁ = d/dt and ∂₂ = t·d/dt on K = ℂ(t).
- (i) Rat, T and every relation defined from the subspaces span(x̂, ∂x̂, …, ∂^k x̂) coincide for ∂₁ and ∂₂.
- (ii) (K, ∂₁) ⊨ ∃u ∂u = 1, and (K, ∂₂) ⊭ ∃u ∂u = 1.
- (iii) Hence no map θ ↦ S_θ from existential sentences of differential fields to tangency schemes (or to schemes decorated by osculating-flag conditions) satisfies (K, ∂) ⊨ θ ⟺ S_θ realisable over (K, ∂), for all (K, ∂).

*Proof.*
- (i) For c ∈ K^×, (c∂)^k x̂ ∈ c^k ∂^k x̂ + span(x̂, …, ∂^{k−1}x̂), by induction (Leibniz). So the flags agree. Rat is scale invariant by definition.
- (ii) u = t works for ∂₁. For ∂₂, t·du/dt = 1 would make 1/t the derivative of a rational function. But derivatives of rational functions have zero residue at 0: by partial fractions, (c/(t − a)^k)′ has no (t − a)^{−1} term, and the derivative of a polynomial is a polynomial.
- (iii) S_θ for θ = ∃u ∂u = 1 would be realisable over both fields or over neither. ∎

## 5. The repair

**Derivative relay.** A *derivative relay* is a declared 5-tuple (O, E, X, Z, W) of collinear points with O, E, X constant (each with two T⁺ lines). Its requirement is fv(O,E,X;W) = ∂ fv(O,E,X;Z). With constant representatives as in Lemma 2, step 3: Z = [o + fe_x] and W = [o + f′e_x].

**Theorem 3.** With T^± and derivative relays, point-degree-3 realisability (primal: lines of 3 points) is uniformly equivalent to Th_∃⁰(K, ∂) for differential fields of characteristic 0 with ∂ ≠ 0.

*Proof.*
1. **Normal form.** Flatten θ to polynomial equations and atoms x_j = x_i′, using selectors: b = 1 → x_j = x_i′ becomes b·x_j = (b x_i)′, a flattened atom. Encode every atom as x_j − δ_i ε = 0, where ε := e′ is a new primitive port and δ_i is as in §3.
2. **Construction.** Extend one gadget's x-axis to a virtual line through O, X₁, Z, W, E_x, with a derivative relay (O, E_x, X₁, Z, W). Then W's port carries ε = e′, and ε ∉ {0, 1} forces e′ ≠ 0, so the T⁻ pin is not needed.
3. **Completeness.** Take e = κe₀ with e₀ ∉ C fixed and κ ∈ C generic. Then ε = κe₀′. All pure-ε monomials κ^m e₀′^m are nonconstant in κ, and the rest of §3 is unchanged.
4. **Degrees.** On a 5-point virtual line the loads are 2, 4, 6, 4, 2. So Z has degree 6 + 1 + 1 = 8 and W has degree 4 + 1 = 5, and every bound stays ≤ 9.
5. **Upper bound.** Clear: a realisation is an existential sentence of (K, ∂). ∎

## 6. Low degree and exp

**Proposition 4.** For tangency schemes with T⁻ = ∅ and point-degree ≤ 2: realisable over (K, ∂) ⟺ the underlying line-scheme is realisable over an infinite field. This is decided in linear time (LineSchemeRecognitionDichotomy).

*Proof.*
- (⇐) Realise over C, which is infinite. All points are constant, so every T⁺ holds by Lemma 1(b).
- (⇒) Forget the decorations. ∎

**Proposition 5 ((ℂ, exp)).** Let an *exp relay* be a declared collinear 5-tuple with fv(O,E,X;W) = exp fv(O,E,X;Z). Then point-degree-3 realisability with exp relays is equivalent to Th_∃⁰(ℂ, exp), and is Σ⁰₁-hard.

*Proof sketch.*
1. **Hardness of the theory.** q ∈ ℚ ⟺ ∃x, y (e^x = 1 ∧ e^y = 1 ∧ y ≠ 0 ∧ qy = x), since ker exp = 2πiℤ. So H10(ℚ) reduces to Th_∃⁰(ℂ, exp), and is Σ⁰₁-complete by Bhargava–Burungale.
2. **Normal form.** Use atoms y = e^x with x = a − b, and the ports A = e^a, B = e^b given by exp relays. Then y·B − A = 0 is polynomial.
3. **Genericity.** Take a_i generic in ℂ. The set {(a, e^a)} is Zariski dense in ℂ², since P(z, e^z) ≡ 0 forces P = 0. So {(a_i, e^{a_i})}_i is Zariski dense in ℂ^{2n}, and the program variables, as polynomials in independent (a, A), are not identically 0 or 1.
4. The geometric part is unchanged; exp relays need no constant frame.

We label this a sketch: the verification that relays placed on given (non-generic) values remain faithful is the same as in §3 but not written out. ∎
