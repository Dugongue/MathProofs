# Non-properness loci of witness and counting charts: one framework, two behaviours

Status: Informal, for review.

## Summary

We test the following claim. For a polynomial problem family, the undetermined or hard part of its chart lies on a non-properness locus. For counting problems that locus is the Hilbert–Mumford nullcone. For witness problems it is Jelonek's set of non-properness. Compactifying should turn border questions into rational-point questions.

**Verdict: partly proved.**

- **What holds.** Both cases are instances of one object: *approximate witnessing* AW_K(Φ, y) for a morphism Φ: X → Y. This asks for a K((t))-point x of X with Φ(x) → y. Its discrepancy with exact witnessing lives on Jelonek's non-properness set S_Φ.
  - Witness problems (rank, border rank, Waring rank, Diophantine families) are general Φ.
  - Orbit-closure and nullcone problems are orbit immersions Φ = ā_v: G/G_v → V. For these, S_Φ is exactly the orbit boundary. The nullcone is the set of v for which 0 ∈ S(ā_v).
- **Unified theorem (Theorem 1), with exact hypotheses:**
  - (i) Off S_Φ, exact and approximate witnessing coincide over every field and are decidable over every computable field with a factorisation algorithm.
  - (ii) Every exact/border gap lies on S_Φ. Every undecidable instance of exact witnessing lies on the smaller positive-dimensional-fibre locus F_Φ ⊆ S_Φ.
  - (iii) After a proper compactification, approximate witnessing is a rational-point problem on fibres. This needs no hypothesis.
  - S_Φ is a proper subset of the target **iff Φ is generically finite**. This is always true for orbit immersions, and true for the rank or Waring sum maps exactly in the non-defective, generically finite range.
- **Converse obstruction (Theorem 4, proved).** Two statements.
  - The *undecidability support* Z_A of a chart A (the least Zariski-closed set off which A is decidable) is well defined. It lies in the closure of F_μ for **every** polynomial presentation μ of A.
  - Off that closure, every chart is "constructible plus thin" (Theorem 3).
- **Where it fails.**
  1. For counting problems the nullcone carries the *trivial* part of the chart, not the hard part. Vanishing equals the nullcone, which is inside FP, while the #P-hard locus of Boolean arity-3 Holant is open and dense. For #CSP the symmetry group is finite and there is no non-properness at all.
  2. Non-properness does not characterise undecidability. ℤ ⊂ ℚ is decidable, yet every Diophantine presentation of it has non-properness locus equal to the whole line (Theorem 5).
  3. Rationality separates the two sides. Invariant-side escapes to a closed target can be taken K-rational and one-parameter (Kempf). Witness-side escapes cannot: Proposition 6 gives a K-rational point of S_Φ that is approached over ℂ but not over ℚ. For border rank, the target orbits are not closed, and the 2×2×2 tensors already show field dependence.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Esc(μ) of the earlier tensor packages equals Jelonek's non-properness set S_μ, for every affine embedding | PROVED (elementary); the set is Jelonek's (1993) |
| 1 | **Unified localisation** (i)–(iii) for any morphism Φ of finite-type K-schemes, K a field of characteristic 0; decidability parts over Fröhlich–Shepherdson factorial computable fields | PROVED; (iii) is the earlier proper-model theorem, here with no generic-finiteness hypothesis |
| 1.4 | F_Φ ⊆ S_Φ; S_Φ ≠ Y (Y irreducible) ⟺ Φ generically finite on every dominant component | PROVED |
| 2 | **Orbit immersions.** For G reductive acting on affine V, char 0: (a) a_v: G → V is proper ⟺ v is stable; (b) S(ā_v) = cl(Gv) ∖ Gv; (c) v ∈ N(V) ∖ {0} ⟺ 0 ∈ S(ā_v); (d) border rank ≤ r ⟺ AW for the orbit map of the unit tensor ⟨r⟩ | (a) ALREADY KNOWN (Mumford, GIT); (b)–(c) PROVED (elementary reformulation); (d) ALREADY KNOWN (Strassen degeneration), proved here over every infinite field |
| 2.5 | **Rationality on the invariant side.** For K perfect and v ∈ V(K): v in the nullcone over K̄ ⟹ a K-rational 1-PS drives v to 0. Hence AW_K(ā_v, 0) is field-independent and decidable | PROVED MODULO Kempf 1978, Thm 4.2 (ALREADY KNOWN in substance) |
| 3 | **Thin-chart theorem.** For any Φ over any field K, Φ(X(K)) ∖ F̄_Φ(K) is a finite union of sets V_i(K) (V_i locally closed) and images of K-points under quasi-finite maps of degree ≥ 2, which are thin | PROVED; known in substance (Serre's thin sets) |
| 4 | **Obstruction theorem.** Z_A exists, and Z_A ⊆ F̄_μ ⊆ S_μ for every presentation μ of A. If A is Σ⁰₁-complete along a curve, the whole curve lies in F̄_μ | PROVED |
| 5 | **Non-properness is not tight.** If A ⊆ Y(K) (K Hilbertian, Y irreducible) is not thin and contains V(K) for no dense open V, every presentation has F̄_μ = S_μ = Y. Examples: ℤ ⊂ ℚ (Bhargava–Burungale), ℚ_{>0} ⊂ ℚ | PROVED (modulo Hilbert irreducibility for ℤ) |
| 6 | Witness escapes are not rational: there is a generically finite Φ over ℚ and y ∈ S_Φ(ℚ) with AW_ℂ(y) true and AW_ℚ(y) false | PROVED |
| 7 | Tests: tensor rank, border rank, Waring rank, Holant, #CSP, orbit closures (GCT), Diophantine families | see §7 |
| 8 | Part 2 of the conjecture, "hard part of a *counting* chart lies on the nullcone" | FALSE (Boolean arity-3 Holant) |

---

## Conventions

- K is a field of characteristic 0 unless stated otherwise.
- Φ: X → Y is a morphism of separated K-schemes of finite type, Y is the closure of the image, and Y is affine where needed.
- For y ∈ Y(L), L ⊇ K:
  - Exact witnessing: W_L(Φ, y) means Φ⁻¹(y)(L) ≠ ∅.
  - Approximate witnessing: AW_L(Φ, y) means that there is x ∈ X(L((t))) such that Φ(x) ∈ Y(L[[t]]) has closed point y.
- Non-properness set: S_Φ = {y ∈ Y : no open U ∋ y makes Φ⁻¹(U) → U proper}. This set is closed.
- Positive-dimensional-fibre locus: F_Φ = {y : dim Φ⁻¹(y) ≥ 1}, constructible, with closure F̄_Φ.
- A *presentation* of a set A ⊆ Y(K) is a morphism μ: X → Y with μ(X(K)) = A. A is then Diophantine, or existentially definable.
- A *factorial computable field* (Fröhlich–Shepherdson) is a computable field with an algorithm that factors polynomials in K[x]. Number fields, finite fields and finitely generated fields are examples. Over such K the K-points of a zero-dimensional K-scheme given by equations can be listed.

## 0. Escape locus = Jelonek set

The earlier tensor packages define Esc(μ) = pr₂(X̄ ∖ Γ) for X ⊆ 𝔸^M closed, Γ the graph and X̄ its closure in ℙ^M × Y.

**Lemma 0.** Esc(μ) = S_μ. PROVED.
- Over U = Y ∖ Esc, X̄ ∩ pr₂⁻¹(U) = Γ_U, which is closed in ℙ^M × U. So μ_U is proper.
- Conversely, if μ_U is proper, the graph embedding X_U → ℙ^M × U is proper. Its image Γ_U is therefore closed, so X̄ ∖ Γ does not meet pr₂⁻¹(U).

In particular, Esc does not depend on the embedding. Jelonek (Ann. Polon. Math. 58 (1993)) proved that for generically finite dominant maps between affine spaces S_μ is a uniruled hypersurface or empty. Jelonek–Lasoń (2018) bound the degrees of the curves that cover it. ∎

## 1. The unified localisation theorem

**Theorem 1.** Let Φ: X → Y be as above.

1. (Off S) For every field L ⊇ K and y ∈ (Y ∖ S_Φ)(L): AW_L(Φ, y) ⟺ W_L(Φ, y). Moreover Y ∖ S_Φ ⊆ Φ(X), and the fibres over Y ∖ S_Φ are finite.
2. (Gaps) {y : AW ≠ W} ⊆ S_Φ over every L. Over K̄ this set is exactly Y(K̄) ∖ Φ(X(K̄)), the geometric gap.
3. (Decidability) Let K be factorial computable, with Φ given by equations over K.
   - W_K(Φ, y) is decidable on Y(K) ∖ F_Φ(K).
   - AW_K(Φ, y) is decidable on Y(K) ∖ S_Φ(K), and it is false off Y.
   - Membership in F_Φ and in S_Φ is decidable.
   - Hence every undecidable instance of W lies in F_Φ, and every undecidable instance of AW lies in S_Φ.
4. (Compactification) There is a smooth K-variety W̃, or a finite disjoint union of them, with a proper map Φ̃: W̃ → Y such that for every field L ⊇ K and y ∈ Y(L): AW_L(Φ, y) ⟺ Φ̃⁻¹(y)(L) ≠ ∅.

*Proof.*
1. Off S_Φ the map is proper. A fibre over y is proper, and it is a closed subscheme of a finite-type scheme that is affine over Y, hence affine, so it is finite.
   - (Requires X → Y affine, as in all our cases, where X is affine. For orbit immersions see §2.)
   - The image is closed in Y ∖ S_Φ and dense there, so it is all of Y ∖ S_Φ.
   - Given an arc x as in AW, the arc Spec L[[t]] → Y lands in the open set Y ∖ S_Φ. By the valuative criterion, x extends to an L[[t]]-point, and reducing mod t gives an exact witness. The converse uses the constant arc.
2. The inclusion is item 1. Over K̄, a point of Y(K̄) ∖ Φ(X(K̄)) lies in the closure of the image. A curve-selection argument (normalise a curve in the closure of the graph through a boundary point) gives a K̄((t))-arc, so AW holds and W fails.
3. Both loci are computed by elimination, and fibre dimension by Gröbner bases. Off F_Φ the fibre is a zero-dimensional K-scheme whose K-points can be listed by factorisation. Off S_Φ, AW = W by item 1, and S_Φ ⊇ F_Φ (Prop. 1.4). Off Y, an approximate witness would reduce to a point of the closed set Y, so AW is false.
4. This is the proper-model theorem of the earlier package *BorderRankOverQIsARationalPointProblemOnAProperModel* (Theorems A and B(i)).
   - Stratify X into smooth locally closed pieces.
   - For each piece, close up the graph and resolve the closure (Hironaka) by blow-ups that are isomorphisms over the graph.
   - (⇒) is the valuative criterion.
   - (⇐) uses the linear arc through a smooth L-point, chosen off the boundary divisor.
   - No generic-finiteness hypothesis is used. ∎

**Remarks on the hypotheses.**
- Item 3 needs only factorisation in K. It holds over ℤ and O_K too: off F_Φ, compute the finite fibre over Q̄ and test integrality.
- Item 1 needs nothing about K.
- Item 4 uses characteristic 0 (resolution).

**Proposition 1.4.** PROVED.
- (a) F_Φ ⊆ S_Φ.
- (b) If X is irreducible and Y = cl(Φ(X)), then S_Φ = Y iff Φ is not generically finite.

*Proof.*
- (a) If y ∈ F_Φ and Φ were proper over some U ∋ y, then the fibre over y would be proper and affine, hence finite. That contradicts dim ≥ 1.
- (b) If the generic fibre has dimension d ≥ 1, upper semicontinuity of fibre dimension gives dim Φ⁻¹(y) ≥ d for every y ∈ Φ(X). So F_Φ ⊇ Φ(X), and S_Φ is closed and contains the dense set Φ(X), so S_Φ = Y. If Φ is generically finite, it is finite over a dense open set (Hartshorne II Ex. 3.7), which misses S_Φ. ∎

So the case "Esc = whole target" is exactly the non-generically-finite case. In that case Theorem 1 says nothing beyond item 4, and Theorem 5 shows that the case cannot be avoided by reparametrising.

## 2. Orbit immersions: the nullcone as a non-properness set

Let G be reductive over K and acting linearly on V. For v ∈ V, let a_v: G → V be g ↦ gv, and let ā_v: G/G_v → V be the induced map. In characteristic 0 the map ā_v is an isomorphism onto the orbit Gv, which is locally closed.

**Theorem 2.**
- (a) a_v is proper ⟺ Gv is closed and G_v is finite (v stable). ALREADY KNOWN (Mumford, GIT, Ch. 1, §4, recalled).
  - *Proof.* (⇒) The image is closed and the fibres gG_v are proper and affine, hence finite. (⇐) G → G/G_v ≅ Gv is finite.
- (b) S(ā_v) = cl(Gv) ∖ Gv. PROVED.
  - Gv is open in its closure, and over U = Gv the map ā_v is an isomorphism, hence proper.
  - At y ∈ cl(Gv) ∖ Gv, every neighbourhood U meets Gv in a set that is not closed in U, since y lies in its closure but not in it. The image of a proper map would be closed.
- (c) v ∈ N(V) ∖ {0} ⟺ 0 ∈ S(ā_v). PROVED. The nullcone is {v : 0 ∈ cl(Gv)}, and 0 ∉ Gv for v ≠ 0. Hilbert–Mumford says that the escaping arc can be taken to be a one-parameter subgroup λ, with λ(t)v → 0.
- (d) Border rank as orbit-closure AW. For T ∈ K^r⊗K^r⊗K^r, K infinite: B_K(T) ≤ r ⟺ AW_K(a_{⟨r⟩}, T) for G = GL_r³. ALREADY KNOWN over ℂ (Strassen; Bürgisser–Clausen–Shokrollahi, Ch. 20).
  - *Proof over any infinite K.* A degeneration (A(ε)⊗B(ε)⊗C(ε))⟨r⟩ = ε^h T + O(ε^{h+1}) with matrices over K[ε] can be made invertible. Replace A(ε) by A(ε) + ε^{h+1}I: det(A + sI) is monic of degree r in s, so for this choice it is a nonzero element of K[ε]. This changes the sum only in orders ≥ h+1. Then ε^{−h} times the new triple lies in G(K((ε))) and sends ⟨r⟩ to T + O(ε).
  - Conversely, clear the pole orders of a G(K((t)))-arc as in Lemma 0 of the proper-model package.
  - Smaller formats embed by zero padding.

**Corollary 2.5 (rationality on the invariant side).** PROVED MODULO Kempf.
- Let K be perfect, v ∈ V(K), and suppose v lies in the nullcone over K̄.
- By Kempf (Ann. of Math. 108 (1978), Thm 4.2) there is a K-rational optimal one-parameter subgroup λ with λ(t)v → 0. The optimal class is Gal-stable; see also Bate–Herpel–Martin–Röhrle, Math. Z. 2017.
- So AW_K(ā_v, 0) ⟺ AW_{K̄}(ā_v, 0), and the escape is a group homomorphism, not just an arc.
- Nullcone membership is decidable over any computable K: all generators of K[V]^G vanish at v, and the generators are computable (Derksen).
- More generally, if the closed orbit in cl(Gv) is the target set S (unique, hence defined over K), Kempf gives a K-rational λ with lim λ(t)v ∈ S(K).

**Reading.**
- On the invariant side the escapes are *structured* (one-parameter subgroups), *rational* (Kempf) and *decidable* (invariants).
- On the witness side they are arbitrary arcs (Theorem 1.4), possibly irrational (Proposition 6), and undecidable on F_Φ (one-entry line).
- Border rank sits between the two. It is orbit-closure AW (2(d)), but with a *non-closed* target orbit, so Kempf does not apply. The nonsplit 2×2×2 tensor T_d (Det = d a non-square) has B_ℂ = 2 < B_ℚ = 3. So the closed-target hypothesis in 2.5 cannot be dropped.

## 3. Off F̄: charts are constructible plus thin

Recall (Serre, *Topics in Galois Theory*, §3.1) that a subset of Y(K), Y irreducible, is *thin* if it lies in a finite union of
- type 1: Z(K) with Z ⊊ Y closed, and
- type 2: π(X′(K)) with π: X′ → Y dominant and generically finite of degree ≥ 2, X′ irreducible.

**Theorem 3 (thin-chart theorem).** For any morphism Φ over any field K, the set A° = Φ(X(K)) ∩ (Y ∖ F̄_Φ)(K) is a finite union of sets V_i(K), with V_i ⊆ Y locally closed, and sets π_j(X_j(K)) that are thin in the closure of their image. Over a factorial computable K each piece is decidable. PROVED; known in substance.

*Proof.* Use Noetherian induction on closed Z ⊆ Y ∖ F̄_Φ, applied to Φ_Z: Φ⁻¹(Z) → Z, which is quasi-finite. Take an irreducible component C of Φ⁻¹(Z) dominating an irreducible component Z₀ of Z.
- If C is not geometrically irreducible, C(K) lies in the proper closed subset where C meets its Galois conjugates. Recurse.
- If C has degree 1 over Z₀, it is an isomorphism over a dense open V ⊆ Z₀ and contributes V(K). Recurse on Z₀ ∖ V.
- If the degree is ≥ 2, the contribution over a dense open is type 2 thin in Z₀. Recurse on the complement.
- Non-dominant components map into proper closed subsets. Recurse. ∎

## 4. The obstruction theorem (the converse direction)

Let K be factorial computable and A ⊆ Y(K) any set.

**Definition.** A Zariski-closed Z ⊆ Y *carries the undecidability of A* if A ∖ Z(K) is decidable relative to Y(K) ∖ Z(K).

**Theorem 4.** PROVED.
1. There is a least such set, Z_A (the undecidability support).
2. If A has a presentation μ, then Z_A ⊆ F̄_μ ⊆ S_μ for **every** presentation μ.
3. If c ↦ T_c is a polynomial map from 𝔸¹ to Y and {c ∈ K : T_c ∈ A} is undecidable, then the whole curve {T_c} lies in F̄_μ for every presentation μ.

*Proof.*
1. If Z₁ and Z₂ carry the undecidability, then so does Z₁ ∩ Z₂: given y ∉ Z₁ ∩ Z₂, decide whether y ∈ Z₁, then use the procedure for the complement of Z₂ or of Z₁. By Noetherianity the family has a least element.
2. Z_A ⊆ F̄_μ follows from Theorem 1.3, and F̄_μ ⊆ S_μ because S_μ is closed and contains F_μ.
3. The preimage of F̄_μ in 𝔸¹ is closed. If it were finite, the predicate would be decidable on its complement (Theorem 1.3) and on the finite set itself. So the preimage is all of 𝔸¹. ∎

**Application (tensor rank).** The one-entry line T₀ + cE of the earlier package carries a Σ⁰₁-complete set of c for "R_ℚ ≤ r" (modulo Ganz, Hexagon 2612.03193, and Bhargava–Burungale). By Theorem 4.3 it lies wholly in F̄_r **for every polynomial presentation of the rank-≤ r set**, not only for the sum map. This matches Theorem C of the proper-model package, which treats the sum map.

So the converse holds in this form: every Σ⁰₁-complete chart of a polynomial family is forced, Zariski-closedly, onto the positive-dimensional-fibre part of the non-properness locus of every presentation.

## 5. Non-properness is not tight

**Theorem 5.** PROVED.
- *Setting.* K is Hilbertian, Y is irreducible, and A ⊆ Y(K) satisfies
  - (N) A is not thin, and
  - (H) A ⊉ V(K) for every dense open V ⊆ Y.
- *Claim.* Every presentation μ of A has F̄_μ = S_μ = Y.

*Proof.*
- Components of X that are not geometrically irreducible, or not dominant, contribute subsets of proper closed sets.
- Dominant generically finite components of degree ≥ 2 contribute type-2 thin sets. Degree-1 components contain V(K) for a dense open V, which (H) excludes.
- If no component had positive-dimensional generic fibre, A would be thin, against (N).
- So some dominant component has every fibre over its image of positive dimension (Prop. 1.4(b)). Hence F̄_μ = Y. ∎

**Examples.**
- A = ℤ ⊂ ℚ.
  - ℤ is Diophantine in ℚ (Bhargava–Burungale, arXiv 2611.16130), so it has presentations.
  - It is not thin: a thin subset of ℚ contains O(N^{1/2}) integers of height ≤ N (Serre, *Topics*, §3.4; Hilbert irreducibility).
  - It contains no cofinite subset of ℚ.
  - So every Diophantine definition of ℤ in ℚ has non-properness locus the whole line, yet ℤ is decidable: Z_ℤ = ∅.
- A = ℚ_{>0}, presented by sums of four squares. It satisfies (N) because positive integers have density 1/2, and (H) holds.

So undecidability lies inside non-properness, but non-properness does not detect it. The locus depends on the presentation, and some decidable charts force the largest possible locus. The intrinsic object is Z_A, not S_μ.

## 6. Witness escapes are not rational

**Proposition 6.** PROVED.
- *The map.* Let X = 𝔸¹_ℚ ∖ {x² + 1 = 0} = Spec ℚ[x, 1/(x²+1)] and Φ(x) = (x² + 1, x(x² + 1)).
  - Φ is injective onto C ∖ {(0,0)}, where C: v² = u²(u − 1) is the nodal cubic. It is the normalisation of C with the two preimages ±i of the node removed.
  - It is generically finite, and S_Φ = {(0,0)}, a ℚ-point.
- AW_ℂ((0,0)) holds: take x = i + t.
- AW_ℚ((0,0)) fails.
  - For x ∈ ℚ((t)) with v(x) < 0, the coordinate u = x² + 1 has a pole.
  - For x ∈ ℚ[[t]], u(0) = x(0)² + 1 ≠ 0. ∎

Contrast Corollary 2.5: an orbit immersion's escape to 0 at a ℚ-point is always realised over ℚ. Whether such an irrational escape occurs at points of the rank escape locus Esc_r(ℚ) ∩ σ_r is open. That is the "algebraic border gap on the escape locus" question of the proper-model package.

## 7. Tests

| Family | Map Φ | Generically finite? | What Theorem 1 gives | Verdict on part 2 |
|---|---|---|---|---|
| Tensor rank, fixed format | sum map Ĉ^r → σ_r | iff dim σ_r = r(n₁+n₂+n₃−2) (non-defective, below filling) | R_K ≤ r decidable off F_r; undecidable on the one-entry line ⊆ F_r (Thm 4.3, for every presentation) | HOLDS (witness form) |
| Border rank | same Φ, or the orbit map of ⟨r⟩ (2(d)) | as above | proper model: B_K ≤ r ⟺ K-point on a projective fibre; decidable over ℝ, ℚ_p (earlier package); over ℚ open | HOLDS as reduction; decidability over ℚ open |
| Waring rank | (ℓ_j) ↦ Σℓ_j^d | iff (n,d,r) is non-defective (Alexander–Hirschowitz) and rn ≤ binom(n+d−1, d) | same as rank, with the finite symmetry μ_d^r ⋊ S_r | HOLDS formally; whether fixed-format Waring rank over ℚ is undecidable is open |
| Holant (O_q-symmetric) | quotient π: V → V//O_q; orbit immersions | π no; ā_f yes | chart is π-saturated (Cai–Young); indistinguishability ≠ orbit exactly on the saturation of the non-polystable locus = ⋃ S(ā_f); vanishing = nullcone ⊆ FP; #P-hard locus open dense (Boolean arity 3) | FALSE for "hard"; TRUE for "invisible to the chart" |
| #CSP | quotient by S_q (finite) | yes, finite | all orbits closed, nullcone {0}, no non-properness; dichotomy carried by a finite quotient | VACUOUS |
| Orbit closures (GCT: padded permanent in the closure of the GL-orbit of det) | ā_det | yes | the question is AW at a point of S(ā_det) by definition; Kempf rationality needs a closed target; over ℂ the decision is by elimination, so the content is complexity, not decidability | TAUTOLOGICAL |
| Diophantine families {F(a,x) = 0} → a | projection | rarely | Z_A ⊆ F̄; ℤ ⊂ ℚ and ℚ_{>0} force F̄ = everything (Thm 5) | HOLDS as inclusion; not tight |

Justification of the Holant row.
- f and f′ are indistinguishable iff their orbit closures meet (Cai–Young, arXiv 2509.10991, Thm 3.5). So the class of f is π⁻¹(π(f)).
- That class is one orbit iff no orbit degenerates into or out of Gf, that is, iff f is polystable and no other orbit closure contains Gf. By Theorem 2(b) the failure set is exactly the π-saturation of {f : S(ā_f) ≠ ∅}.
- Vanishing = nullcone is Cai–Young Cor. 3.2, and vanishing problems are trivially in FP.
- For n = 3 the FP-locus is the closed set {I = 0} ∪ {J = 0} ∪ (four cones) of the proper-model package (Theorem H, modulo Cai–Guo–Williams). Its complement, the #P-hard locus, is open and dense and meets the nullcone nowhere.

## 8. What is false, overstated or already known

- FALSE: "the hard part of a counting chart lies on the nullcone" (§7, Holant). The nullcone is the vanishing part, which is trivially tractable.
- FALSE as a characterisation: "undecidable ⟺ on the non-properness locus" (Theorem 5).
- FALSE without the closed-target hypothesis: "escapes are rational" (Proposition 6; border rank of T_d).
- ALREADY KNOWN:
  - The non-properness set (Jelonek 1993).
  - Properness of orbit maps ⟺ stability (Mumford).
  - Hilbert–Mumford, and Kempf rationality (1978); its rational generalisation (Bate–Herpel–Martin–Röhrle 2017).
  - Border rank as degeneration of ⟨r⟩ (Strassen).
  - Holant indistinguishability and vanishing (Cai–Young).
  - Thin sets and Hilbert irreducibility (Serre).
  - The proper model and Theorem 1.4 are from the earlier proper-model package.
- New here, as far as we found: the single framework (AW for Φ, with S_Φ and F_Φ) covering both sides, with exact hypotheses (Prop. 1.4); the orbit-boundary identity S(ā_v) = cl(Gv) ∖ Gv as the bridge to the nullcone; the undecidability support Z_A and the obstruction Theorem 4; Theorem 5 and its ℤ ⊂ ℚ consequence; and the rationality dichotomy (2.5 versus 6).
  - Theorems 3 and 5 are elementary consequences of Serre's theory and may be folklore.
  - A literature search found no statement linking Jelonek's set to the nullcone.

## 9. Open questions

1. Compute Z_A for fixed-format rank-≤ r charts over ℚ. Is Z_A = F̄_r ∩ σ_r, or strictly smaller?
2. Is there T ∈ Esc_r(ℚ) ∩ σ_r with B_ℂ(T) ≤ r < B_ℚ(T)? That is, is there an irrational escape (Proposition 6) on a rank escape locus?
3. A rational Hilbert–Mumford theorem for non-closed targets: for which (G, V, v, w) with Gw not closed is AW_K(ā_v, w) ⟺ AW_{K̄}(ā_v, w)? Border rank shows that it can fail.
4. Is fixed-format border rank over ℚ decidable? Equivalently (by Theorem 1.4), are rational points decidable on the fibres of one fixed projective family?
5. A presentation-independent non-properness locus: is Z_A equal to the intersection of F̄_μ over all presentations μ, for Σ⁰₁-complete A? Theorem 5 shows that this fails for decidable A.

## Credits

- Set of non-properness: Z. Jelonek (Ann. Polon. Math. 58 (1993)); Z. Jelonek, M. Lasoń (2018).
- Hilbert–Mumford criterion: D. Hilbert; D. Mumford, *Geometric Invariant Theory*.
- Rational optimal one-parameter subgroups: G. Kempf, Ann. of Math. 108 (1978), Thm 4.2; M. Bate, S. Herpel, B. Martin, G. Röhrle, Math. Z. (2017). Kempf–Ness.
- Holant indistinguishability and vanishing: J.-Y. Cai, B. Young, arXiv 2509.10991. Holant dichotomy: J.-Y. Cai, H. Guo, T. Williams, arXiv 1204.6445.
- Degeneration and border rank: V. Strassen; P. Bürgisser, M. Clausen, A. Shokrollahi. Alexander–Hirschowitz.
- Thin sets and Hilbert irreducibility: J.-P. Serre, *Topics in Galois Theory*. Factorial fields: Fröhlich–Shepherdson. Invariant generators: H. Derksen. Resolution: H. Hironaka.
- ℤ Diophantine in ℚ: M. Bhargava, A. Burungale, arXiv 2611.16130. Domain-change encoding: D. Ganz, Hexagon 2612.03193.
- Proper model, escape-locus law, one-entry line: the earlier packages *BorderRankOverQIsARationalPointProblemOnAProperModel* and *InvariantAndWitnessPhaseChartsOnTensorSpace*.
