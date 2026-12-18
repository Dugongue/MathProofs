# Border rank over ℚ is a rational-point problem on a proper model; an audit of the escape-locus law and the Holant quotient charts

Status: Informal, for review.

## Summary

We audit the package *InvariantAndWitnessPhaseChartsOnTensorSpace* line by line and extend it. The audit's findings are these. The witness-family results (escape localisation, the one-entry line T₀ + cE, the route obstruction) check out modulo their cited inputs. The invariant-family results are correct but largely **already known**: J.-Y. Cai and B. Young (arXiv 2509.10991) proved that Holant-indistinguishable signature sets have intersecting orbit closures and that a set is vanishing iff 0 lies in its orbit closure, on every domain and for asymmetric signatures. That settles the package's literature question 3. The escape locus is the classical set of non-properness of Z. Jelonek. Four statements are overstated, and one example lies off the locus it is meant to illustrate. The new results are the following.

- **Theorem A (proper model).** For each format and each r there is a smooth variety W̃ with a proper map φ̃: W̃ → σ_r, defined over ℚ, such that for **every** field K of characteristic 0 and every T ∈ V(K), B_K(T) ≤ r iff the projective variety φ̃⁻¹(T) has a K-point. So approximate witnessing is exact witnessing for a different, proper map.
- **Corollary A.2.** There is a uniform bound on the error degree of border-rank approximations, the same for all fields of characteristic 0.
- **Corollary A.3.** Border rank is decidable over ℝ and over every ℚ_p.
- **Theorem B.** For fixed polynomial maps over ℚ, approximate witnessing and the existence of rational points on fibres of fixed projective families are interreducible. So open question 1 of the audited package is a projective rational-point problem. Any proof that fixed-format border rank over ℚ is undecidable must prove a projective Hilbert-tenth-type undecidability.
- **Theorem C.** Exact rational rank sharpens the escape-locus law. In a fixed format over a number field, "R_K ≤ r" is decidable off the positive-dimensional-fibre locus F_r ⊊ Esc_r. This includes the whole complex-gap stratum and every finite-fibre point of the escape locus. The one-entry line shows that it is undecidable on F_r.
- **Theorem H (Holant quotient charts).** For one symmetric Boolean signature of any arity n ≥ 3, the polynomial-time locus of the Cai–Guo–Williams dichotomy is Zariski closed in Symⁿ(ℂ²), and its image in V//O₂ is closed. For n = 3 the chart is explicit: Holant([f₀,f₁,f₂,f₃]) is in FP iff f₀f₂ − f₁² + f₁f₃ − f₂² = 0, or f₀ + f₂ = f₁ + f₃ = 0, or f is one of four A₃-orbits. Otherwise it is #P-hard.
- **Proposition Q.** Approximate-counting complexity is constant on fibres of V → V//O_q, so open question 4 of the audited package is answered (yes, trivially).

## Accuracy audit of the audited package

| Item | Verdict | Correction |
|---|---|---|
| Thm 1 (quotient factorisation) | CORRECT; ALREADY KNOWN in substance | Cai–Young, arXiv 2509.10991, Thm 3.5 (indistinguishable ⇔ orbit closures meet, via the tensor first fundamental theorem and GIT) and Prop. 2.1–2.2 (non-bipartite Holant, the orthogonal group). New here only as the remark that complexity phases are π-saturated. The complexity-preserving group is the conformal group ℂ^×·O_q (CGW §2.2), so phases are also cones |
| Cor 1.2 (vanishing = nullcone, any q, asymmetric) | CORRECT; ALREADY KNOWN | Cai–Young 2509.10991, Cor. 3.2 ("greatly generalizes the symmetric Boolean characterization" of CGW). The explicit q = 2 torus-weight form (positions with #u > #v) is a direct specialisation. Hilbert–Mumford needs a weight basis of the torus: use {u, v}, not the standard basis |
| Prop 1.3 (weight-zero reduction) | CORRECT | — |
| Prop 1.4 (one GL₂-orbit, two phases; degeneration) | CORRECT | The #P-hardness of Exact-One on 3-regular graphs is CGW §3 (#λ-WeightedMatching at λ = 0, derived from Thm 64), classically Dagum–Luby. That GL-holographic transformations do not preserve Holant complexity is standard in holographic theory; the explicit vanishing example is a fine illustration. "Continuous group orbits are not phases" must read "GL-orbits": O₂-orbits are continuous and do preserve phases |
| Prop 1.5 (stabiliser of =₂, =₃ is S_q) | CORRECT; ALREADY KNOWN | Cai–Young 2509.10991, Prop. 6.1 |
| Thm 2 (escape localisation) | CORRECT | Esc(μ) is Jelonek's set of non-properness (Z. Jelonek, Ann. Polon. Math. 58 (1993)); credit it. Scope caveat: if μ is not generically finite, every fibre over μ(X) is positive-dimensional and affine, so Esc(μ) = Y and items 1–4 are vacuous. For rank this happens as soon as r·(n₁+n₂+n₃−2) > dim σ_r, for example in every format where σ_r fills the space with positive-dimensional generic fibres |
| Cor 2.3 (a)–(d) | CORRECT | In (b), "Theorem 2.4" means item 4 of Theorem 2, not Corollary 2.4 |
| 2×2×2 sanity check | CORRECT | — |
| Cor 2.4 | CORRECT | — |
| Pin gate | CORRECT (checked against the source) | The pin pair (A₀+A_u, c·A₀+U_u) differs from Ganz's unit test (2612.03193, table in §"A line which survives…") only in the scalar on A₀. Every support-based check carries over. The scalar check gives proportionality iff u = c, including c = 0. Over rings the multiplier is the constant c, so Thm "retract" applies |
| Thm 3 (one-entry line) | CORRECT modulo Ganz (Thm "Four entries per slice", Thm "retract"), Bhargava–Burungale, and the or-gadget lemmas of the earlier repository note on the Hasse defect | Inputs checked: the retraction theorem states exactly "over every nonzero commutative unital ring the minimum number of pure tensors is r or r+1"; the or-gadget lemma gives local points over ℝ, ℤ_p, ℚ(√2) and a ℚ((ε))-point (congruent-number curve minus 2-torsion) |
| Cor 3.2, 3.3 | CORRECT | — |
| Thm 3.4 (1)–(2) | CORRECT modulo Ganz | — |
| Thm 3.4 (3) | CORRECT logic; example OVERSTATED | The cited "algebraic border gap" (nonsplit 2×2×2, R̲ = 2, B_ℚ = 3) lies **off** Esc₂, since Det ≠ 0. It shows that algebraic border gaps exist, not that any exist on the escape locus. Whether Esc_r(ℚ) ∩ σ_r contains points with B_ℚ > r ≥ R̲ is open |
| Thm 4, closed/semialgebraic cases | CORRECT | — |
| Thm 4, asymptotic rank | CORRECT WITH GAP, repaired | The cited BCS Prop. 15.17 concerns ω. Field independence of asymptotic rank for arbitrary tensors is proved below (Lemma 4′) by restriction of scalars from a fixed number field |
| "Neither does the asymptotic spectrum" (Thm 4 reading, §4 table) | OVERSTATED | Proved for asymptotic rank, and by the same argument for quantum functionals, whose moment polytopes take finitely many values along an algebraic family. For an arbitrary spectral point over ℚ it is open |
| Open question 3 (asymmetric vanishing in the literature) | ANSWERED | Yes: Cai–Young 2509.10991 |
| Open question 4 (approximate counting on orbit closures) | ANSWERED, trivially | Proposition Q |

### Verdicts on the published summary of these results (claims that concern this package)

| Claim | Verdict | Correct version |
|---|---|---|
| "All undecidability and rank gaps live exclusively on the escape locus" | ACCURATE for witness families over number fields | Gap ⊆ Esc and undecidable instances ⊆ Esc (Theorem 2). For exact rank, sharper: ⊆ F_r (Theorem C) |
| "Away from infinity, tensor rank behaves as cleanly and decidably as matrix rank" | OVERSTATED | Off Esc it is decidable and rank = border rank, but it still carries Galois arithmetic: 2×2×2 rank over K depends on the square class of Det, whereas matrix rank is field-independent. Esc_r = σ_r whenever the decomposition map is not generically finite, so "away from infinity" is often empty |
| "Over ℂ geometry dictates; over ℚ arithmetic completely overrides geometry; identical asymptotic spectral data at opposite extremes" | OVERSTATED | On one line the ℂ-invariants and the asymptotic rank are constant (up to finitely many c) while ℚ-rank encodes a Σ⁰₁-complete set. Off Esc, geometry still governs ℚ (finite fibres). "Identical spectral data" is proved only for asymptotic rank and quantum functionals |
| "Two GL₂-isomorphic signatures in P and #P-hard, so continuous group orbits are not phases" | ACCURATE for GL₂ | O₂ (and ℂ^×·O₂) orbits are phase-preserving, and orbit closures under O₂ are too (Theorem 1, known: Cai–Young) |
| "Hilbert's Tenth Problem over ℚ (one of the biggest open problems in logic) placed on one line" | WRONG framing | H10(ℚ) is undecidable by Bhargava–Burungale (ℤ Diophantine in ℚ, arXiv 2611.16130), which the line construction uses. What the line carries is a fixed Σ⁰₁-complete set. The integral version needs only Matiyasevich |
| "The fixed-format border-rank negative result saves researchers from a dead end" | ACCURATE, needs sharpening | The domain-change route provably cannot separate border-rank values (Thm 3.4). Theorem B here shows that any route must prove undecidability of rational points on fibres of a fixed projective family |
| "Periodic table … foundational program-level contribution" | OVERSTATED for this package | Its invariant half is known (Cai–Young). Its witness half rests on elementary properness arguments (Jelonek's set) plus Ganz's encoding and Bhargava–Burungale |

## New results

| # | Statement | Status |
|---|---|---|
| A | Proper model: B_K(T) ≤ r ⟺ φ̃⁻¹(T)(K) ≠ ∅ for every field K ⊇ ℚ, with W̃ smooth and φ̃ projective, both fixed by the format and r | PROVED modulo resolution of singularities (Hironaka) |
| A.2 | Uniform error degree: there is H = H(n₁,n₂,n₃,r) such that for every field K of characteristic 0, B_K(T) ≤ r iff there is an approximation Σ_{j≤r} a_j⊗b_j⊗c_j = ε^h T + O(ε^{h+1}) with h ≤ H and factor degrees ≤ H | PROVED (as A) |
| A.3 | B_ℝ ≤ r and B_{ℚ_p} ≤ r are decidable in every fixed format. Over a number field, B_K ≤ r is a rational-point problem on projective fibres | PROVED modulo Tarski and Ax–Kochen–Ershov (decidability of ℝ, ℚ_p) |
| B | Over ℚ: approximate witnessing for fixed polynomial maps ⟺ rational points on fibres of fixed projective families (both directions, with a fixed number of variables) | PROVED (as A) |
| C | Exact rank: in a fixed format over a number field, "R_K(T) ≤ r" is decidable on the complement of F_r = {T : dim μ⁻¹(T) ≥ 1}. F_r ⊆ Esc_r and contains σ_{r−1}. The complex gap and the finite-fibre points of Esc_r lie outside F_r. Undecidable on F_r (the line T₀ + cE) | PROVED (the last clause modulo the inputs of the one-entry line) |
| H | Single symmetric Boolean signature, arity n ≥ 3: the FP-locus of CGW Thm 64 is Zariski closed and π-saturated, with closed image in V//O₂. For n = 3: V//O₂ = 𝔸³, and the FP-locus is {I = 0} ∪ {J = 0} ∪ (four A₃-orbit cones), with I = f₀f₂ − f₁² + f₁f₃ − f₂² and J = (f₀+f₂, f₁+f₃) | PROVED modulo CGW Thms 8, 64 and Kempf–Ness |
| Q | Any complexity notion defined from the value map Ω ↦ Holant_Ω (exact, approximate, sign, decision) is constant on fibres of V → V//O_q | PROVED (trivial) |
| 4′ | Asymptotic rank over ℚ equals asymptotic rank over ℂ, for every tensor | PROVED |

---

## Proofs

Notation follows the audited package. V = K^{n₁}⊗K^{n₂}⊗K^{n₃}, N = dim V, D = r(n₁+n₂+n₃). φ: 𝔸^D → V is (a_j, b_j, c_j)_{j≤r} ↦ Σ a_j⊗b_j⊗c_j, and Y = σ_r is the closure of its image. B_K is algebraic border rank over K, with factors in K[ε].

### Lemma 0 (border rank as approximate witnessing)
B_K(T) ≤ r iff there is θ ∈ 𝔸^D(K((t))) with φ(θ) ∈ T + tK[[t]]^N.

*Proof.* (⇒) Given Σ a_j⊗b_j⊗c_j = ε^h T + ε^{h+1}T′(ε), replace a_j by ε^{−h}a_j and put t = ε. (⇐) Write each coordinate of θ with pole order at most m and multiply a_j, b_j, c_j by t^m. Then Σ = t^{3m}T + O(t^{3m+1}). Truncate every factor modulo t^{3m+1}; this changes the sum only in degrees ≥ 3m+1. ∎

### Theorem A (proper model). PROVED modulo resolution of singularities.
Let Γ̄ ⊂ ℙ^D × Y be the closure of the graph Γ of φ. Γ ≅ 𝔸^D is smooth and is the complement in Γ̄ of the Cartier divisor cut out by the hyperplane at infinity X₀ = 0. Take a resolution ψ: W̃ → Γ̄ over ℚ that is an isomorphism over Γ, with W̃ smooth and ψ⁻¹(Γ̄ ∖ Γ) a simple normal crossings divisor E (Hironaka; constructively Bierstone–Milman, Villamayor). Put φ̃ = pr₂∘ψ: W̃ → Y. It is projective, since pr₂ on Γ̄ and the blow-ups ψ are projective. Then for every field K ⊇ ℚ and T ∈ V(K):

  B_K(T) ≤ r  ⟺  φ̃⁻¹(T)(K) ≠ ∅.

*Proof.*
- (⇒) Take θ as in Lemma 0. θ is a K((t))-point of 𝔸^D ≅ ψ⁻¹(Γ) ⊂ W̃. Its image φ̃(θ) = φ(θ) extends to a K[[t]]-point of Y with closed point T. By the valuative criterion for the proper map φ̃, θ extends to a K[[t]]-point of W̃. Its closed point w ∈ W̃(K) satisfies φ̃(w) = T.
- (⇐) Let w ∈ W̃(K) with φ̃(w) = T.
  - W̃ ⊗ K is smooth at the K-rational point w, so its completed local ring is K[[x₁,…,x_D]].
  - Let e ∈ K[[x]] be a local equation of the pull-back of the divisor {X₀ = 0}, and let in(e) be its initial form.
  - Choose a ∈ K^D with in(e)(a) ≠ 0; K is infinite. The arc γ(t) = (a₁t, …, a_Dt) is a K[[t]]-point of W̃ with γ(0) = w and e(γ) ≠ 0, so its generic point lies in ψ⁻¹(Γ) ≅ 𝔸^D.
  - Thus θ := γ|_{Spec K((t))} ∈ 𝔸^D(K((t))), and φ(θ) = φ̃(γ) is a K[[t]]-point of Y with closed point T. Lemma 0 finishes. ∎

### Corollary A.2 (uniform error degree). PROVED.
- The coordinates θ_i of 𝔸^D are X_i/X₀. On W̃ they are g_i/e with g_i regular, locally at every point.
- In the arc above, ord_t e(γ) = mult_w(e). By the choice of a, this equals the degree of in(e).
- mult_w(e) is upper semicontinuous on the noetherian scheme W̃, hence bounded by some M. This M is independent of K and T, because W̃ is defined over ℚ and multiplicity is unchanged by the base change ℚ → K.
- So the pole order is m ≤ M, and Lemma 0 gives h = 3m ≤ 3M with factor degrees ≤ 3M. Put H = 3M. ∎

Remarks.
- Over algebraically closed fields, bounds on the order of approximation go back to Lehmkuhl–Lickteig (Theor. Comput. Sci. 66, 1989; recalled, not rechecked).
- The point here is uniformity over all fields of characteristic 0, including ℚ and ℚ_p. This answers the need, noted in the earlier repository note on the Hasse defect, for "a bound on the degeneration order over ℚ in fixed format". Such a bound does **not** by itself give decidability: it makes "B_ℚ ≤ r" a fixed Diophantine problem over ℚ, which is the content of Theorem A.

### Corollary A.3. PROVED modulo Tarski and Ax–Kochen–Ershov.
- By A.2, "B_K(T) ≤ r" is one fixed existential formula in the entries of T. For K = ℝ (Tarski) and K = ℚ_p (Ax–Kochen, Ershov), existential sentences are decidable.
- The local–global question for border rank is the Hasse principle for the projective varieties φ̃⁻¹(T): B_ℚ(T) ≤ r ⟹ B_{ℚ_v}(T) ≤ r for all v, and the converse holds exactly when φ̃⁻¹(T) satisfies the Hasse principle (or has a ℚ-point). ∎

### Theorem B (approximate witnessing = projective rational points over ℚ). PROVED.
Let μ: X → 𝔸^N be a morphism of affine ℚ-varieties, and let W̄(T) mean that there is x ∈ X(ℚ((t))) with μ(x) ∈ T + tℚ[[t]]^N.

**(i) W̄ reduces to projective rational points.** Stratify X into finitely many smooth locally closed pieces X_i. Apply the construction of Theorem A to each μ|X_i: closure of the graph in ℙ^{M} × 𝔸^N, then a resolution that is an isomorphism over the graph. This gives projective maps φ̃_i: W̃_i → 𝔸^N with W̃_i smooth. Then

  W̄(T) ⟺ ∃i: φ̃_i⁻¹(T)(ℚ) ≠ ∅.

The ℚ((t))-point x lies in exactly one stratum. Run both directions of the proof of Theorem A in that stratum.

**(ii) Projective rational points reduce to W̄.** Let Z ⊂ ℙⁿ × 𝔸^N be defined by forms F_k(x, s), homogeneous in x and polynomial in s. Put

  μ(s, x, a, b) = (s, Σx_i² + Σ_{j≤4}a_j², Σx_i² − Σ_{j≤4}b_j², F_1(x, s), …, F_K(x, s)),  T′ = (T, 1, 1/4, 0, …, 0).

Then Z_T(ℚ) ≠ ∅ ⟺ W̄(T′).
- (⇐) The valuation of a sum of squares in ℚ((t)) is twice the least valuation of its terms, because the leading coefficients are rational squares with positive sum. So Σx_i² + Σa_j² ≡ 1 forces x, a ∈ ℚ[[t]]. Then Σb_j² = Σx_i² − 1/4 + O(t) forces b ∈ ℚ[[t]].
  - Reduce modulo t. The F_k have coefficients in ℚ, so F_k(x(0), T) = 0.
  - Also Σx_i(0)² ≥ 1/4, so x(0) ≠ 0 and it is a rational point of Z_T.
- (⇒) Scale a rational point so that 1/4 ≤ Σx_i² ≤ 1; the interval of admissible rational scalars has positive length. Write 1 − Σx_i² and Σx_i² − 1/4 as sums of four rational squares (Lagrange). This is an exact witness, hence an approximate one.

Consequences.
- Exact witnessing over ℚ is H10(ℚ) and is undecidable (Bhargava–Burungale). Approximate witnessing over ℚ is, by (i)–(ii), Turing-equivalent to rational points on projective families.
- For border rank, (i) is Theorem A. So **open question 1 of the audited package is a question about ℚ-points on the projective fibres φ̃⁻¹(T)**. Any proof of undecidability of fixed-format B_ℚ ≤ r yields undecidability of rational points on fibres of a fixed projective family in a fixed ambient space. Any decision procedure for such families decides fixed-format border rank over ℚ.
- We do not settle the projective problem.
  - Homogenising an affine undecidable family fails because of rational points at infinity.
  - The easy observation that bounded variables are existentially definable in ℚ((t)) with the constant t (Lemma B.1) shows that the existential theory of (ℚ((t)), t) is undecidable. Border rank uses only special existential formulas, though.

**Lemma B.1.** For f ∈ ℚ[x₁,…,x_n]: f has a zero in ℚⁿ iff ∃ x ∈ ℚ[[t]]ⁿ with f(x) ∈ tℚ[[t]]. The valuation ring ℚ[[t]] = {x : ∃y, 1 + t x² = y²} is existentially definable with t (Hensel, char 0). *Proof.* Reduce modulo t. For the definability: if v(x) < 0, then v(t x²) is odd and negative, so 1 + t x² is not a square. ∎

### Theorem C (exact rank lives on positive-dimensional fibres). PROVED.
Let μ: Ĉ^r → σ_r be the sum map, over a number field K, and let F_r = {T ∈ σ_r : dim μ⁻¹(T) ≥ 1}, computed over K̄.
1. F_r is constructible and computable. Membership of T ∈ V(K) in F_r is decidable.
2. On V(K) ∖ F_r, "R_K(T) ≤ r" is decidable: either the fibre is empty (R_{K̄} > r, so the answer is no), or it is a finite zero-dimensional scheme whose K-points can be listed. No properness is needed.
3. σ_{r−1} ∩ {R_ℂ ≤ r−1} ⊆ F_r: the family (a + s a′)⊗b⊗c, −s a′⊗b⊗c, … of the audited package is a line in the fibre. F_r ⊆ Esc_r: Cor. 2.3(c). The complex gap σ_r ∖ {R_ℂ ≤ r} is disjoint from F_r, since its fibres are empty. So the complex-gap stratum and the finite-fibre points of Esc_r are decidable strata.
4. The one-entry line lies in F_r (Thm 3.4(2)), and R_ℚ ≤ r is undecidable there. So F_r is exactly where undecidability can, and does, occur.

This answers open question 5 of the audited package, except on σ_{r−1}. There, "R_ℚ ≤ r" at points with R_ℂ ≤ r−1 would need ℚ-rank minus ℂ-rank ≥ 2 on a Diophantine family. Ganz-type encodings have gap exactly one, so the question stays open.

### Lemma 4′ (field independence of asymptotic rank). PROVED.
For T over ℚ, R̃_ℚ(T) = R̃_ℂ(T).
- "≥" is trivial.
- Border rank over ℂ is attained over ℚ̄ (Nullstellensatz), so for fixed n₀ some number field L of degree e carries a degeneration of T^{⊗n₀} of length β = R̲_ℂ(T^{⊗n₀}). Its k-th power is a degeneration of T^{⊗kn₀} over the same L.
- Restriction of scalars: apply a ℚ-linear form λ: L → ℚ with λ(1) = 1 to an L-decomposition of a ℚ-tensor. Each L-rank-one term becomes a ℚ-tensor of ℚ-rank ≤ e², the rank of the trilinear form λ(xyz) on L³.
- Interpolation over the infinite field ℚ costs a polynomial factor. So R_ℚ(T^{⊗kn₀}) ≤ e²·poly(k)·β^k. Take k-th roots and let k → ∞, then n₀ → ∞. ∎

Hence the asymptotic-rank clause of Theorem 4 of the audited package holds with this lemma in place of the citation.

### Theorem H (single-signature Holant charts are closed on V//O₂). PROVED modulo CGW.
Setting: f ∈ Symⁿ(ℂ²) is a symmetric Boolean signature, and FP(n) is the set of f for which CGW Thm 64 (Thm 8 for n = 3) gives polynomial time. That set is: degenerate, or vanishing, or P₁, P₂ = A₂, or A₃ (CGW Defs. 52–58).

**(i) n = 3, explicit.**
- Write f in the isotropic basis u = (1, i), v = (1, −i): f = a·u³ + b·Σ(uuv) + c·Σ(uvv) + d·v³, where Σ sums the three positions. SO₂ acts with weights 3, 1, −1, −3, and the reflection swaps u and v.
- ℂ[V]^{O₂} = ℂ[p, q, s] with p = ad, q = bc, s = ac³ + db³, so V//O₂ = 𝔸³. (The torus invariants are ad, bc, ac³, db³. The anti-invariant ac³ − db³ squares to s² − 4pq³.)
- Contracting with δ (δ(u,u) = δ(v,v) = 0, δ(u,v) = 2) gives, in the standard basis, Σ_x f(x)² = 16ad + 48bc and |trace|² = 64bc, where trace_j = Σ_i f(i,i,j) = (f₀+f₂, f₁+f₃). Hence

   ad − bc = −I/8,  I = f₀f₂ − f₁² + f₁f₃ − f₂²,  and b = c = 0 ⟺ J := (f₀+f₂, f₁+f₃) = 0.

- P₁ ∪ {degenerate}: f = A(xu+yv)³ + B(xu−yv)³ (orthogonal pair; after rescaling b by i the norms agree). Its coordinates are ((A+B)x³, (A−B)x²y, (A+B)xy², (A−B)y³), so p = q = (A²−B²)x³y³ and s = ((A+B)⁴ + (A−B)⁴)x⁶y⁶.
  - Every (p, p, s) ≠ 0 is attained. If p ≠ 0, take xy = 1 and let (A+B)⁴, (A−B)⁴ be the roots of Z² − sZ + p⁴, which are nonzero. If p = 0, take A = B.
  - Odd arity has no weight 0, so every non-closed orbit lies in the nullcone. Each nonzero fibre of π is one closed orbit.
  - Hence π⁻¹{q = p} = {I = 0} is exactly P₁ ∪ degenerate ∪ nullcone, all in FP. The nullcone is {c = d = 0} ∪ {a = b = 0} ⊂ {I = 0}.
- P₂ = A₂ = {b = c = 0, ad ≠ 0} = {J = 0} minus nullcone.
- A₃: the canonical forms ([1,α]^{⊗3} + i^r[1,−α]^{⊗3}) with α² = i have I = 4(1+i)i^r ≠ 0 and J ≠ 0. They are four ℂ^×·O₂-orbits outside the quadric and the plane, and their closures add only nullcone points.
- So FP(3) = {I = 0} ∪ {J = 0} ∪ ⋃_{r=0}^{3} ℂ^×·O₂·f_r. This is Zariski closed. Off it Holant(f) is #P-hard, and the hard locus is open and dense. Checks: =₃ = [1,0,0,1] gives I = 0; Exact-One [0,1,0,0] gives I = −1 and J ≠ 0 (#P-hard); [1,0,−1,0] gives J = 0.

**(ii) all n ≥ 3.**
- By Theorem 1 (Cai–Young), E = FP(n) is π-saturated. So it is closed iff π(E) is closed.
- Let Σ = {A a^{⊗n} + B b^{⊗n} : a·b = 0}. Σ is O₂-stable, and Σ ⊇ P₁ ∪ degenerate. Its closure adds only tangential limits Sym(a^{n−1}w) with a·a = 0, because coinciding orthogonal limits are isotropic. Those limits have all weights ≥ n−2 > 0 (or all ≤ −(n−2)), so they are vanishing.
- P₂'s closure is the span of uⁿ and vⁿ, which lies in FP.
- π(A₃) is a union of four ℂ^×-orbits, whose closures add only π(0).
- Take π(f_j) → y with f_j in one of these O₂-stable classes, the f_j polystable. Choose Kempf–Ness representatives (minimal norm in the O₂(ℂ)-orbit). They stay in the class, and π restricted to the Kempf–Ness set is proper. A subsequence converges to a polystable f* in the closure of the class, with π(f*) = y. By the closure computations above, f* ∈ FP(n) or f* = 0.
- So π(E) is Euclidean closed and constructible, hence Zariski closed. ∎

For sets F (CGW Thm 31) the closedness of the tractable union remains open.

### Proposition Q. PROVED.
- If π(F) = π(F′), the two parameters give the identical function Ω ↦ Holant_Ω (Theorem 1).
- So any computational problem defined from that function is literally the same problem: exact or approximate counting, sign, or deciding non-zeroness.
- So approximate-counting complexity is constant on π-fibres, in particular on O_q-orbit closures. Open question 4 of the audited package is answered by this observation. The Galois non-invariance of approximate counting concerns field automorphisms, which change values, and is unrelated. ∎

---

## Open questions

1. Is the existence of rational points on the fibres φ̃⁻¹(T) of the proper border-rank model decidable in a fixed format? By Theorems A and B this is exactly open question 1 of the audited package. More generally: is "projective H10" over ℚ, in a fixed family, undecidable?
2. Find T ∈ Esc_r(ℚ) ∩ σ_r with B_ℚ(T) > r, that is, an algebraic border gap on the escape locus. Candidates: W ⊕ N in 4×4×4 with r = 4, where W is the W-state and N the nonsplit 2×2×2 tensor.
3. Decidability of R_ℚ ≤ r at points with R_ℂ ≤ r−1. This needs Diophantine families with ℚ-rank − ℂ-rank ≥ 2.
4. Is the CGW tractable union for *sets* of signatures (Thm 31) closed in the quotient?
5. Is every spectral point over ℚ blind to the one-entry line?

## Credits

- Holant indistinguishability and orbit closures, vanishing sets as nullcones on any domain, the stabiliser of =₂, =₃: J.-Y. Cai, B. Young, arXiv 2509.10991.
- Holant dichotomy (Thms 8, 26, 64; Defs. 52–58): J.-Y. Cai, H. Guo, T. Williams, arXiv 1204.6445. Holographic transformations: L. Valiant.
- Set of non-properness: Z. Jelonek (1993).
- Domain-change encoding and polynomial retraction: D. Ganz, Hexagon 2612.03193.
- ℤ Diophantine in ℚ: Bhargava–Burungale, arXiv 2611.16130.
- Resolution of singularities: Hironaka; Bierstone–Milman; Villamayor.
- Kempf–Ness. Tarski. Ax–Kochen, Ershov. Lagrange's four squares. Order of approximation over algebraically closed fields: Lehmkuhl–Lickteig.
- New here: the audit; Theorem A and Corollaries A.2–A.3 (as far as we know); Theorem B; Theorem C; Theorem H; Lemma 4′; Proposition Q.
