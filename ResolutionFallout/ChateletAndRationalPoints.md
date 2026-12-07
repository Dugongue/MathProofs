# Chatelet surfaces over global function fields and undecidability of rational points

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.



| file | source | size |
|---|---|---|
| 1505.06548.pdf | https://arxiv.org/pdf/1505.06548 — Z. Tian, *Hasse principle for three classes of varieties over global function fields*, Duke Math. J. 166 (2017) | 523,652 B |
| 0902.3644.pdf | https://arxiv.org/pdf/0902.3644 — B. Viray, *Failure of the Hasse principle for Châtelet surfaces in characteristic 2* | 115,540 B |
| 2203.09156.pdf | https://arxiv.org/pdf/2203.09156 — Châtelet surfaces under extensions of base fields (number fields; background only) | 250,189 B |


CTSSD87a/b (Crelle 373, 374) are not on arXiv; I did not obtain them. That does not matter for Theorem A, whose proof does not follow theirs.

---

## Results, ranked by value

### A. The Hasse principle for Châtelet surfaces with an irreducible quartic over global function fields of characteristic > 2 — PROVED (uses Tian 2017 as a published black box; no resolution)

This is exactly the input Poonen needs. [CTSSD87a, Thm B(i)(b)] is used at JEMS 2009, text-extraction line 444 and nowhere else. Reducible fibres enter only through the inclusion "⊆" at lines 590–607, which needs no Hasse principle.

**Theorem A.** Let k be a global function field of characteristic p > 2. Let a ∈ k^*, and let P ∈ k[x] be irreducible of degree 4. Let X be the Châtelet surface y² − a z² = P(x), meaning the smooth projective model of Poonen §5. If X(A_k) ≠ ∅, then X(k) ≠ ∅.

Literature status. Tian (1505.06548, intro, about line 111) writes that CTSSD "hold over global function fields of odd characteristic, although no one volunteered to write down the details". Three web searches found no later proof. Prior art was not located.

Why the function-field case is easier. Tian proves the Hasse principle for smooth complete intersections of two quadrics in P^n with n ≥ 5 (Tian Thm 1.1(3)). Over number fields this is known only for n ≥ 7 or 8. The descent variety of X is a singular intersection of two quadrics in P^7. Its codimension-2 linear sections are smooth intersections of two quadrics in P^5, so Tian applies to them.

#### A.0 Notation and trivial cases

P is separable: an irreducible quartic is inseparable only if it lies in k[x^p], and that is impossible for p ≥ 3.

If a ∈ k^{*2}, the left side factors and X(k) ≠ ∅. Take y − √a z = 1 and y + √a z = P(x).

Assume a ∉ k^{*2}. Put K = k(√a). Write P(x) = c·N_{L/k}(x − θ), where L = k(θ) is a quartic field and c ∈ k^* is the leading coefficient.

*Case √a ∈ L.* Then K ⊆ L and N_{L/k}(x − θ) = N_{K/k}(N_{L/K}(x − θ)). At each place v, take a local point with P(x_v) ≠ 0. Then P(x_v) is a norm from K_v, so c is a local norm everywhere. By the Hasse norm theorem for the cyclic extension K/k, c = N_{K/k}(η₀) for some η₀ ∈ K^*. For any x ∈ k with P(x) ≠ 0, the element y + √a z := η₀·N_{L/K}(x − θ) gives a k-point. ∎

*Main case √a ∉ L.* Then M := L(√a) = L ⊗_k K is a field of degree 8 over k. Write (α, β)_w for the quadratic Hilbert symbol at a place w of L. Every place is non-dyadic because p > 2.

#### A.1 Descent varieties

For ρ ∈ L^*, let Y_ρ ⊂ P(M) ≅ P^7_k be the closed subscheme {ξ : ρ·N_{M/L}(ξ) ∈ k·1 + k·θ}. In the basis 1, θ, θ², θ³ of L, it is cut out by two quadratic forms over k, namely the θ²- and θ³-coefficients of ρN_{M/L}(ξ). On Y_ρ write ρN_{M/L}(ξ) = λ(ξ) − μ(ξ)θ, where λ and μ are quadratic forms.

**Lemma A.1 (geometry of Y_ρ).** Y_ρ is a geometrically integral, normal complete intersection of dimension 5. Its singular locus consists of 8 geometric points, all with N_{M/L}(ξ) non-invertible. In particular, every ξ ∈ Y_ρ(F) with N_{M/L}(ξ) invertible, for any field F ⊇ k, is a smooth point.

*Proof.* Work over k̄. Then M ⊗ k̄ = k̄^8 with coordinates ξ_{i,±}, where i = 1..4 runs over the embeddings σ_i of L and ± over the two extensions to M. In these coordinates N_{M/L}(ξ) = (ξ_{i+}ξ_{i−})_i ∈ L ⊗ k̄ = k̄^4, and ρ = (ρ_i) with every ρ_i ≠ 0. The span of 1 and θ becomes the plane Π = span{(1,1,1,1), (θ_1,…,θ_4)} with distinct θ_i. Any two coordinates are independent on Π, because the 2 × 2 minors are θ_j − θ_i ≠ 0.
Choose a basis α, β of Π^⊥. Then Y = V(Q_α, Q_β) with Q_γ := Σ_i γ_i ρ_i ξ_{i+}ξ_{i−}.
No pair (α_i, β_i) is zero. If it were, e_i would lie in Π, and the two coordinates j, l ≠ i would be dependent on Π.
No two pairs are proportional. If (α_i, β_i) and (α_j, β_j) were, some nonzero γ ∈ Π^⊥ would be supported on the two remaining coordinates, making those coordinates dependent on Π.
So each member Q_γ of the pencil has at most one vanishing coefficient γ_i.
Q_α and Q_β have rank ≥ 6 and are not proportional, so they have no common factor and Y has dimension 5.
Singular points are the points of Y where dQ_γ = 0 for some γ ≠ 0. Now dQ_γ = Σ γ_iρ_i(ξ_{i−}dξ_{i+} + ξ_{i+}dξ_{i−}). If all γ_i ≠ 0, this vanishes only at ξ = 0. If exactly γ_{i₀} = 0, it forces ξ_{j±} = 0 for all j ≠ i₀. Such a ξ lies on Y iff ξ_{i₀+}ξ_{i₀−}e_{i₀} ∈ Π, iff ξ_{i₀+}ξ_{i₀−} = 0, because e_{i₀} ∉ Π. So Sing Y = {e_{i,±}}: 8 points, each with N(ξ) non-invertible.
A complete intersection is Cohen–Macaulay. The singular locus has codimension 5 ≥ 2, so Y is R1 and therefore normal (Serre's criterion). A positive-dimensional complete intersection is connected. A connected normal scheme is integral. All of this was computed over k̄. ∎

**Lemma A.2 (the descent map).** Suppose c·N_{L/k}(ρ) = N_{K/k}(η₀) with η₀ ∈ K^*. Then
  ξ ↦ ( x = λ(ξ)/μ(ξ),  y + √a z = η₀ N_{M/K}(ξ)/μ(ξ)² )
is a k-rational map Y_ρ ⇢ X, defined on the dense open set {μ ≠ 0}. Hence if Y_ρ has a smooth k-point, then X(k) ≠ ∅.

*Proof.* y² − a z² = N_{K/k}(η₀)·N_{M/k}(ξ)/μ⁴ = c·N_{L/k}(ρ N_{M/L}ξ)/μ⁴ = c·N_{L/k}(λ − μθ)/μ⁴ = c·N_{L/k}(x − θ) = P(x).
The set {μ ≠ 0} is nonempty on Y_ρ: over k̄ the norm map is onto the invertible elements, so ρN(ξ) = −θ is attained.
Lang–Nishimura (valid over any field): a rational map from an integral variety with a smooth k-point to a proper variety forces a k-point on the target. ∎

**Lemma A.3 (choice of ρ).** If X(A_k) ≠ ∅, there is ρ ∈ L^* with c·N_{L/k}(ρ) ∈ N_{K/k}(K^*) such that Y_ρ(k_v) contains a point with N_{M/L}(ξ) invertible, for every place v.

*Proof.*
Let S₀ be a finite set of places outside which: a and c are units; θ is integral; disc P is a unit; L/k and M/L are unramified.
For v ∈ S₀, pick a local point with x_v ∈ k_v and P(x_v) ≠ 0. This is possible because X is smooth, so X(k_v) is a 2-dimensional v-adic manifold and is not contained in the curve wP(x) = 0.
For v ∉ S₀, put x_v := π_v^{−2}. Then x_v − θ = x_v(1 − θ/x_v), and 1 − θ/x_v ≡ 1 mod π_v² is a square in every L_w by Hensel. So (a, x_v − θ)_w = (a, π_v^{−2})_w = 1 for all w | v: a is a w-unit and w is unramified.
Define g_w := (a, x_v − θ)_w for each place w | v of L. Then g_w = 1 for w ∤ S₀. By norm compatibility of the Hilbert symbol,
  Π_{w|v} g_w = (a, N_{L_v/k_v}(x_v − θ))_v = (a, P(x_v))_v·(a, c)_v.
For v ∈ S₀, (a, P(x_v))_v = 1, since P(x_v) = y² − a z² is a norm. For v ∉ S₀, all factors equal 1, and (a, c)_v = 1 because both are units. So in all cases Π_{w|v} g_w = (a, c)_v, and Π_w g_w = Π_v (a, c)_v = 1 by Hilbert reciprocity over k.
Global class field theory for the quadratic extension M/L gives an exact sequence
  L^* → ⊕_w L_w^*/N(M_w^*) → Z/2 → 0.
Here the sum is restricted, because units are norms at unramified w. The summands are Z/2 via (a, ·)_w at non-split w and 0 at split w. The second map is the product, by Artin reciprocity: I_L/(L^* N I_M) ≅ Gal(M/L).
So there is ρ ∈ L^* with (a, ρ)_w = g_w for every w. Then ρ^{−1}(x_v − θ) ∈ N(M_v^*) for every v. Choose ξ_v with N_{M_v/L_v}(ξ_v) = ρ^{−1}(x_v − θ). This ξ_v is invertible and ρN(ξ_v) = x_v − θ ∈ k_v + k_vθ, so [ξ_v] ∈ Y_ρ(k_v).
Finally, (a, c N_{L/k}ρ)_v = (a, c)_v Π_{w|v}(a, ρ)_w = (a, c)_v² = 1 for all v. The Hasse norm theorem for K/k gives c N_{L/k}(ρ) ∈ N_{K/k}(K^*). ∎

#### A.4 Fibration lemma (projective-geometric, any characteristic)

**Lemma A.4.** Let Y ⊂ P^7_k be as in Lemma A.1, with Y^sm(k_v) ≠ ∅ for every v. Then there is a k-rational Λ ≅ P^5 ⊂ P^7 such that Z := Λ ∩ Y is a smooth complete intersection of two quadrics in Λ and Z(k_v) ≠ ∅ for every v.

*Proof.* G := G(5,8) is the Grassmannian of projective 4-planes Γ ⊂ P^7; dim G = 15.

(1) *Choice of Γ.* A general Γ avoids the 8 singular points (codimension-3 condition) and meets Y^sm transversally in a smooth surface. This follows by iterating hyperplane Bertini (Hartshorne II.8.18 and III.10.9's hyperplane case, valid in every characteristic) on the smooth quasi-projective Y^sm.
For Γ ∌ P with P ∈ Y^sm, put Λ = span(Γ, P). Let J ⊂ G × Y^sm be the set of pairs (Γ, P) with P ∉ Γ and Λ not transverse to T_PY. Not transverse means dim(Λ ∩ T_PY) ≥ 4 instead of 3.
Fix P. The Λ ∋ P that are not transverse form a set of dimension ≤ 6: in G(5,7) for Λ/P (dimension 10), the condition dim(Λ/P ∩ T_PY/P) ≥ 4 is a choice of a 4-space inside a 5-space (4 parameters) plus a line in a 3-dimensional quotient (2 parameters). The Γ ⊂ Λ with Γ ∌ P form a 5-dimensional set. So the fibre of J over P has dimension ≤ 11, and dim J ≤ 5 + 11 = 16.
By the fibre-dimension theorem, a general Γ has B_Γ := J_Γ of dimension ≤ 1.
All three conditions contain a dense open subset of G_k. G is rational and k is infinite, so G(k) is Zariski dense. Fix a k-rational Γ satisfying all three.

(2) *The family.* Linear projection from Γ gives π: Y ∖ Γ → P²_k, with π(P) the point s such that Λ_s := span(Γ, P). Let 𝒵 := {(P, s) ∈ Y × P² : P ∈ Λ_s}. Its fibre over s is Z_s := Λ_s ∩ Y, and its fibre over any P ∉ Γ is the single point π(P).
(a) dim Z_s = 3 for every s ∈ P²(k̄). If some Z_s had a 4-dimensional component, intersecting with the hyperplane Γ ⊂ Λ_s would give dim(Γ ∩ Y) ≥ 3, contradicting dim(Γ ∩ Y) = 2. So every Z_s is a complete intersection of two quadrics in Λ_s ≅ P^5.
(b) At P ∈ Γ ∩ Y, every Z_s is smooth. Γ ∩ Y is a smooth surface at P, so Γ is transverse to T_PY, and span(Γ, T_PY) = P^7. Then dim(Λ_s ∩ T_PY) = 5 + 5 − 7 = 3.
(c) At P ∈ Y^sm ∖ (Γ ∪ B_Γ), Z_{π(P)} is smooth at P, and π is smooth at P (Jacobian criterion: ker dπ_P = T_PZ has dimension 3 = 5 − 2).
(d) Hence Sing Z_s ⊆ (closure of B_Γ) ∪ {e_{i,±}}, which has dimension ≤ 1. So Z_s is a complete intersection (CM) and R1, hence normal; it is connected, hence integral. This holds for every s ∈ P²(k̄): **all geometric fibres are geometrically integral 3-folds**. Z_s is smooth for s outside C := closure of π(B_Γ) ∪ π({e_{i,±}}), which is a proper closed subset of P².

(3) *Almost all places.* Spread 𝒵 → P² out over O_{S₁}. The locus of the base over which fibres are geometrically integral of dimension 3 is constructible (EGA IV 9.7.7) and contains all of P²_k. So its complement maps to a constructible subset of Spec O_{S₁} that misses the generic point, hence to a finite set. Enlarge S₁ to include it.
For v ∉ S₁, every fibre Z̄_{s̄} with s̄ ∈ P²(F_v) is a geometrically integral 3-fold of degree 4 in P^5. By Lang–Weil, #Z̄_{s̄}(F_v) ≥ q³ − C₁q^{5/2}. Its singular locus, cut out by bounded-degree minors, has dimension ≤ 2 and at most C₂q² points. The constants depend only on (5, 4, 3). So for q_v > q₀ there is a smooth F_v-point.
For any s ∈ P²(k_v) = P²(O_v), the scheme Λ_s ∩ 𝒴 over O_v is cut out by two equations, with fibres of codimension 2, so it is flat. It is smooth at the lifted F_v-point, and Hensel (EGA IV 18.5.17) gives Z_s(k_v) ≠ ∅. Let S₂ := S₁ ∪ {v : q_v ≤ q₀}. Then **Z_s(k_v) ≠ ∅ for all v ∉ S₂ and all s ∈ P²(k_v)**.

(4) *Places in S₂.* Y^sm(k_v) ≠ ∅ and Y is geometrically integral, so Y^sm(k_v) is Zariski dense. Pick P_v ∈ Y^sm(k_v) ∖ (Γ ∪ closure of B_Γ). By (c), π is smooth at P_v. The v-adic implicit function theorem (valid for any complete non-archimedean field) gives an open N_v ∋ π(P_v) with Z_s(k_v) ≠ ∅ for all s ∈ N_v.

(5) *Choice of s.* By weak approximation on P² (P²(k) is dense in Π_{v∈S₂} P²(k_v), and its intersection with a product of open sets is Zariski dense), choose s ∈ P²(k) ∩ Π_{v∈S₂} N_v with s ∉ C. Put Λ := Λ_s, which is k-rational because Γ and s are. ∎

#### A.5 Proof of Theorem A

By Lemma A.3, choose ρ. By Lemma A.1, the local points of Y_ρ produced there are smooth. Lemma A.4 gives a smooth Z = Λ ∩ Y_ρ ⊂ Λ ≅ P^5_k, an intersection of two quadrics, everywhere locally soluble.
Tian, Thm 1.1(3) (1505.06548, lines 95–106): smooth complete intersections of two quadrics in P^n, n ≥ 5, over global function fields of odd characteristic satisfy the Hasse principle. So there is Q ∈ Z(k).
Q is a smooth point of Y_ρ. If Y_ρ were singular at Q, then dim T_QY ≥ 6 and dim T_QZ ≥ dim(Λ ∩ T_QY) ≥ 6 + 5 − 7 = 4 > 3, which is impossible since Z is smooth of dimension 3.
Lemma A.2 then gives X(k) ≠ ∅. ∎

*What characteristic is used where.*
- p ≠ 2: Hilbert symbols, the double cover M/L, quadratic forms, and Tian's hypothesis.
- Global class field theory, Hasse norm theorem, Hilbert reciprocity, Lang–Weil, Hensel, Bertini for hyperplane sections, dimension counts, Lang–Nishimura: all characteristic-free.
- Nothing uses resolution of singularities. CTSSD's own proof works over number fields and uses n ≥ 8, the archimedean places and heavier fibration arguments. Here Tian's n ≥ 5 replaces all of that.
- So the honest answer to "which steps of CTSSD use characteristic 0" is that we do not need to know. This proof does not follow theirs. Their papers were not obtained.

*Exchange rate.* This is the missing hypothesis of ArithmeticGeometry.md Theorem R2; see Corollary B. The template (elementary descent, then codimension-2 linear sections, then Tian) applies to any descent variety that is an intersection of two quadrics in P^n, n ≥ 7, with finite singular locus over a global function field of odd characteristic. A candidate next target is CTSSD's general theorem for Châtelet surfaces with P = (product of two quadratics) or deg P = 3; there the descent varieties are again intersections of two quadrics, but a Brauer-group bookkeeping step is needed, which was not done here. Decidability.md and ModelTheoryRound2.md get unconditional function-field inputs.

### B. Poonen JEMS 2009 over global function fields of characteristic > 2 — "projective geometrically integral" version PROVED; "regular" version PROVED-MOD-RES

**Corollary B.** Let k be a global function field of characteristic p > 2.
(i) For every projective k-variety X and open U ⊆ X there is a projective k-variety Y₀, computable from (X, U), with a morphism Y₀ → X whose image on k-points is U(k), and such that **every k-point of Y₀ is a smooth point**.
(ii) No algorithm decides whether a projective geometrically integral k-variety, all of whose k-points are smooth, has a k-point. No resolution is used.
(iii) ArithmeticGeometry.md Theorem R2(i)–(ii) hold with the CTSSD hypothesis removed: there is no algorithm deciding k-points on regular projective geometrically integral k-varieties. This is PROVED-MOD-RES, via ArithmeticGeometry.md Lemmas R2.1–R2.2 (Thm C row "field of char p, [k:k^p] < ∞", PDF lines 997–1027; Thm B(i), PDF lines 969–971).

*Proof.*
(i) This is Poonen's proof of Theorem 1.3 (lines 523–564) up to the line before the resolution step. The only arithmetic input is Prop. 7.2, which uses [CTSSD87a, Thm B(i)(b)] at line 444, now Theorem A. Prop. 5.1 holds over k (Poonen, lines 665–668). The separability and non-isotriviality issues in Lemma 7.1, and effectivity via Samuel and Szpiro's height bound in place of Faltings and Parshin, are handled by Poonen §11 (lines 669–681). We take those from his text and did not re-verify Szpiro's bound.
Y₀ = X ×_{P^n} Z. Over U(k), Y₀ is smooth (lines 555–558). There are no k-points over X(k) ∖ U(k) (lines 560–562). So all k-points of Y₀ are smooth points.
(ii) Given an affine U, H10 for k is undecidable (Pheidas, Shlapentokh, Videla, Eisenträger; Poonen line 684). Compute Y₀ and its irreducible components C, and keep those that are geometrically integral (decidable).
A k-point y of Y₀ is a smooth point, so it lies on exactly one component C, and C is smooth at y. Then the smooth locus of C is connected (C is irreducible), regular, and has a k-point, so it is geometrically integral by Poonen's Lemma 10.1, which holds over any field. Since it is dense in C, C is geometrically integral.
So Y₀(k) ≠ ∅ iff some geometrically integral component C has a k-point. Every k-point of such a C is a k-point of Y₀ and hence smooth on Y₀, and smooth on C.
(iii) Apply ArithmeticGeometry.md Lemma R2.3 to the components from (ii). Each is a projective variety with no singular k-points, so its computable resolution has the same k-point existence. Then use Lemma 10.1 on connected components as in ArithmeticGeometry.md R2(ii). ∎

*Exchange rate.* This answers question (b) in substance: Lemma R2.3's family exists (the components of Poonen's Y₀), and the only ingredient left that is not fully proved is the Bhatt–Kollár resolution, used in Lemmas R2.1–R2.2. To record: over F_q(t), q odd, there is no algorithm for "projective, geometrically integral, all rational points smooth" (PROVED), nor for "regular projective geometrically integral" (PROVED-MOD-RES).

### C. A no-go for Châtelet-free devices — PROVED

**Lemma C.1.** Let W → P¹ be proper over a global field k with π(W(k)) = A¹(k). Then the fibre W_∞ is everywhere locally soluble, and W_∞(k) = ∅.
*Proof.* π(W(k_v)) is compact, hence closed in P¹(k_v). It contains A¹(k), which is dense in P¹(k_v). So it is all of P¹(k_v), and ∞ ∈ π(W(k_v)). ∎

So any device in Poonen's style needs a class of varieties with (1) one everywhere locally soluble member without k-points, and (2) the Hasse principle off a thin set, through which Lemma 7.1 can pass.
**Kill C.2.** Over F_q(t), q odd: smooth quadrics, smooth intersections of two quadrics in P^n with n ≥ 5, and (for p ≥ 7) smooth cubics in P^n with n ≥ 5 satisfy the Hasse principle with no exceptions (Tian Thm 1.1). So they cannot supply (1), and none of them can replace Châtelet surfaces. Remaining Châtelet-free candidates: degree-4 del Pezzo surfaces, where the Hasse principle for Br = 0 is open over function fields and Viray's thesis has a function-field failure, and conic bundles with ≥ 5 degenerate fibres, which need Schinzel-type input that fails over F_q[t] in general. Each reduces to "the Hasse principle off a thin set" for that class, which is OPEN.

**Kill C.3 (p-basis hypersurfaces).** Over k = F_q(t), {t^i : i < p^r} is a basis of k over k^{p^r}. So F := Σ_{i<p^r} t^i f_i^{p^r} has the same k-zeros as the system f_0 = … = f_{p^r−1} = 0. Hence point existence on (singular, geometrically non-reduced) hypersurfaces over k is undecidable, which is trivial. But ∂F/∂x_j ≡ 0, so every point is non-smooth. The trick gives nothing for Lemma R2.3 or for Q12(iii).

### D. The F_q(t) analogue of Poonen Q12(iii): where an undecidable smooth-hypersurface family could live — PROVED (decidable region); the question itself OPEN

**Theorem D.** Let k be a global function field of characteristic p. Point existence is decidable for the following classes of smooth projective hypersurfaces X_F ⊂ P^n_k of degree d:
(1) d = 1, 2, all n ≥ 1 (p odd for d = 2);
(2) n + 1 > d² (all such X have a k-point);
(3) d = 3, n ≥ 5, p ≥ 7.
The same holds for smooth complete intersections of two quadrics in P^n, n ≥ 5, p odd.
Consequently, an undecidable family of smooth hypersurfaces over k must have d ≥ 3 and n ≤ d² − 1, with n ≤ 4 or p ≤ 5 when d = 3. At d = 3 that leaves cubic surfaces and threefolds; d ≥ 4 is unrestricted below n = d².

*Proof.*
(2) k is C₂ (Tsen–Lang: a function field in one variable over the C₁ field F_q). So a form of degree d in n + 1 > d² variables has a nontrivial zero.
(1) and (3): by Hasse–Minkowski (d = 2; Tian Thm 1.1(1) for p odd) and Tian Thm 1.1(2), (3), these classes satisfy the Hasse principle. So X(k) ≠ ∅ iff X(A_k) ≠ ∅, which is decidable by ArithmeticGeometry.md R7: smoothness certificate, then Deligne at large places, then Hensel–Newton search at the remaining ones. R7's proof is written for hypersurfaces; for complete intersections the same argument works with the Jacobian minors and Deligne's bound for smooth complete intersections. Run the two semi-decisions in parallel: search for a k-point, and compute local solubility. ∎

*Reduction (combining R7 and our 12-06 ArithmeticGeometry.md Theorem 2).* If smooth hypersurfaces over k are undecidable, then within the region of Theorem D there are infinitely many everywhere locally soluble smooth hypersurfaces without k-points, and no computable bound on minimal section degree. Equivalently, viewing X as 𝒳 → P¹_{F_q}, the degree of a minimal section is not computably bounded in (d, n, height of F). The sharply stated missing statement is:

> (H-sm) There is a computable map sending a smooth projective geometrically integral k-variety Y to a smooth hypersurface X_Y with X_Y(k) ≠ ∅ ⟺ Y(k) ≠ ∅.

By Corollary B(iii), (H-sm) restricted to Poonen's regular Y would answer Q12(iii) over k affirmatively, modulo resolution. No route to (H-sm) is known. Resolution destroys the hypersurface shape (ArithmeticGeometry.md K1), and over imperfect k "regular" is not "smooth" anyway.

### E. Rational points (not only index) on rationally connected varieties over Q_p^nr — reduction PROVED-MOD-RES; the question OPEN in dimension ≥ 3

Let R be a complete DVR of characteristic 0 with algebraically closed residue field κ of characteristic p, for example W(F̄_p), and K = Frac R. The same holds for Q_p^nr after passing to the completion: smooth K-varieties have a K-point iff they have a K̂-point, because Q_p^nr is henselian and the implicit function theorem applies.

**Proposition E.1.** Let X be smooth proper over K, and let 𝒲 be any regular proper flat R-model with snc reduced special fibre Σ m_i D_i. Such a model exists by ArithmeticGeometry.md R3.1 (PROVED-MOD-RES, ThmB-ii, PDF lines 973–974). Then:
(a) X(K) ≠ ∅ ⟺ some m_i = 1;
(b) ind(X) = gcd_i m_i.
*Proof.*
(a) This is ArithmeticGeometry.md R3.2. If m_i = 1, D_i has a κ-point off the other components, since κ is algebraically closed and D_i ∖ ∪_{j≠i}D_j is a nonempty variety. Conversely a K-point specializes to a κ-point on a unique component, of multiplicity 1.
(b) Gabber–Liu–Lorenzini (1209.2828, lines 40–47; their result (b)): for O_K henselian and 𝒲 regular, ind(X_K) = gcd_i r_i δ(Γ_i^reg/κ), and δ = 1 since κ is algebraically closed. ∎

So for X rationally connected, ArithmeticGeometry.md Corollary R1.1 (index 1 for all p, PROVED-MOD-RES) says gcd m_i = 1, and a K-point is equivalent to the missing statement:

> (RC-red) Every regular snc model over W(F̄_p) of a smooth proper rationally connected K-variety has a reduced special-fibre component.

Known cases (literature, not re-read here): dim ≤ 2, since Q_p^nr is perfect of cohomological dimension 1 and geometrically rational surfaces over such fields have points (Colliot-Thélène); Fano complete intersections with Σ d_i ≤ n (Lang: Q_p^nr is C₁; Lang–Nagata). OPEN in general in dimension ≥ 3.
*Kills.*
- E.2: semistable reduction (Thm D, PDF 1035–1050) gives reduced special fibres only after a ramified base change E/K of degree e, so only degree-e zero-cycles. Varying E gives the index again, not a point.
- E.3: the BER congruence (ArithmeticGeometry.md R6) gives κ-points, but those always exist here since κ is algebraically closed. It carries no information about the multiplicities.
- E.4: the route "index 1 ⇒ point" is not a valid proof scheme. Proposition E.1 shows the two conditions differ: gcd m_i = 1 versus some m_i = 1. Index 1 uses rational connectedness only through χ(O) = 1. No counterexample was checked here, and none is claimed. Any proof of (RC-red) needs more of rational connectedness than χ(O) = 1.
*Exchange rate.* Hogadi–Xu's characteristic-0 argument over C((t)) is the template, but it uses MMP. MotivicFallout.md/GrothendieckRingNilpotents.md: (RC-red) is the precise point where mixed-characteristic MMP (not supplied by the Resolution project) would be needed.

---

## Kills (deliverables), summary

1. **C.2** No smooth quadric, smooth (2,2) in P^{≥5}, or cubic in P^{≥5} (p ≥ 7) can be the device class over F_q(t): they have no Hasse failures.
2. **C.3** p-basis hypersurfaces: undecidable but nowhere smooth; useless for R2.3 and Q12(iii).
3. **C.1** (no-go) The fibre at infinity of any Poonen device is everywhere locally soluble, so devices need a genuine Hasse-principle-failure class.
4. **E.2–E.4** Semistable reduction, the BER congruence, and index 1 give no K-points over Q_p^nr.
5. First guess "Sing Y_ρ = 4 lines" was wrong: it is 8 points. That is what makes Bertini plus Tian work.

## Open, stated exactly

1. (H-sm) above: Q12(iii) over F_q(t) for smooth hypersurfaces. The decidable region is in Theorem D.
2. (RC-red) above: points on RC varieties over Q_p^nr in dimension ≥ 3.
3. CTSSD's full theorem (Brauer–Manin is the only obstruction, for all Châtelet surfaces) over global function fields. Not needed by Poonen. Theorem A's method plus Brauer bookkeeping is the natural route.
4. Re-verify Poonen §11's effectivity (Szpiro bound) if Corollary B is to be pushed.

