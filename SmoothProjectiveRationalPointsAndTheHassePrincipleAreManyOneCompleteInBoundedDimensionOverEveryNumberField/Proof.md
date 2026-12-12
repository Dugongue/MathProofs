# Rational points and the Hasse principle on smooth projective varieties are many-one complete in bounded dimension: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, Ω_K its places, A_K its adeles. A *variety* is a separated K-scheme of finite type, given to an algorithm by equations with coefficients in K. *SPGI* means smooth, projective and geometrically integral. For a projective X, X(A_K) = ∏_v X(K_v).

- **HP(X)**: X(A_K) = ∅ or X(K) ≠ ∅.
- **n_K**: the least n such that the set of f ∈ K[x_1, …, x_n] with a zero in K^n is Σ⁰₁-complete under many-one reductions.

Inputs.

- **(★)** For every number field K, ℤ is Diophantine in K, so H10(K) is Σ⁰₁-complete under many-one reductions (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4). Systems reduce to one equation in the same unknowns by an anisotropic norm form N_{L/K} (L/K of degree s; N(a_1, …, a_s) = 0 on K^s only at 0). Hence n_K < ∞ for every K. The ℚ entry n_ℚ ≤ 22 is recorded in the package ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain (Theorem 2.1, with the retained premises listed there).
- **(EM) Effective Mordell** (Alpöge et al., statements 14–16, confirmed): for a curve C of genus ≥ 2 over K, the finite set C(K) is computable from equations of C. Statement 16 covers hyperelliptic curves directly, which is all we use.
- **(Po) Poonen**, *Existence of rational points on smooth projective varieties*, JEMS 11 (2009), read at source: Proposition 4.1, Lemmas 5.1–5.2, Lemma 6.1, Proposition 6.2 and §8. There is a Châtelet surface bundle μ: W → ℙ^1 with all fibres projective and geometrically integral, μ smooth above every point of ℙ^1(K), and μ(W(K)) = 𝔸^1(K). For t ∈ 𝔸^1(K) the fibre W_t is a Châtelet surface y² − a z² = P_t(x) with P_t an irreducible quartic. The fibre W_∞ has K_v-points for every v and no K-point.
- **(CTSSD)** Colliot-Thélène–Sansuc–Swinnerton-Dyer (1987), Theorem B: a Châtelet surface given by an irreducible quartic satisfies the Hasse principle. Also: such a surface with a K-point is K-unirational.
- **(PDR)** The pencil construction of the package PoonenDimensionReduction: for m ≥ 1, an extension L/K of degree m with an anisotropic norm form N(t_1, …, t_m), the pencil ψ = [N(t_1, …, t_m) : t_0^m]: ℙ^m ⇢ ℙ^1, the closure B ⊆ ℙ^m × ℙ^1 of its graph, and Z := B ×_{ℙ^1} W with η: Z → ℙ^m.
- **(Res)** Constructive resolution of singularities in characteristic 0 (Villamayor; Bierstone–Milman), as Poonen uses it: for a projective integral variety V there is a computable projective resolution Ṽ → V that is an isomorphism above the regular locus of V.

## 1. One Châtelet bundle, computable

**Lemma 1.1.** Under (EM), a single bundle μ: W → ℙ^1 with the properties of (Po) is computable from K.

*Proof.* Poonen's construction is effective except for one choice (his §8). In the last step of Lemma 6.1 one needs c ∈ K^× whose square class avoids the square classes of T ∖ {0}. Here T is the finite set of rational points of P^1 that lie in the thin set of Lemma 5.1 after the earlier base changes. That thin set is the union of the images of K-points of finitely many explicit covers C_i → ℙ^1 (Serre, *Lectures on the Mordell–Weil theorem*, §9.2, Prop. 1). After the totally ramified base change of Lemma 6.1, each pulled-back curve C_i′ has normalisation of genus ≥ 2. Poonen then had only a bound on #T (Parshin–Szpiro), so he took a finite union over candidate c. By (EM) each C_i′(K) is computable, so T is computable, and so is a good c. ∎

The rest of (Po) carries over unchanged. In particular every K_v-fibre has a K_v-point.

**Lemma 1.2.** For every place v and every s ∈ ℙ^1(K_v), W_s(K_v) ≠ ∅.

*Proof.* This is Lemma 5.2 of (Po) and the first step of Lemma 6.1 there. For v outside the finite set S of Lemma 5.2, Lang–Weil and Hensel give a K_v-point on every K_v-fibre (the proof of Lemma 5.2 is stated for every k_v-fibre). For v ∈ S the base change ρ in Lemma 6.1 satisfies ρ(ℙ^1(K_v)) ⊆ N_v, and every fibre above N_v has a K_v-point. Complex v are trivial. ∎

## 2. The curve gadget: an affine encoding whose rational points are smooth

Fix a rational prime p unramified in K and put h(u) := 1 + p u^5. Let C_aff ⊆ 𝔸^2 be y² = h(u), and C its smooth projective model (genus 2, one point at infinity).

- h is separable, so C_aff is smooth and geometrically integral.
- h has no root in K: a root would give −1/p = u^5, so p ∈ K^{×5}. But v_𝔭(p) = 1 at every prime 𝔭 | p. So every point of C_aff(K) has y ≠ 0.
- (0, ±1) ∈ C_aff(K).

By (EM), C_aff(K) = {(u_i, y_i)} is computable. Let u_1, …, u_r be its distinct u-coordinates and put

g(u) := ∏_{i=1}^r (u − u_i).

At each point of C_aff(K) we have y ≠ 0, so u is a local coordinate there and g has a simple zero. In particular g vanishes at every point of C_aff(K).

For a nonzero f ∈ K[x_1, …, x_n] define the affine variety U_f ⊆ 𝔸^{n+4}, with coordinates (x, u, y, w, w′), by

f(x) = g(u)·w,  y² = h(u),  w·w′ = 1.

**Proposition 2.1.**
(a) U_f(K) ≠ ∅ ⟺ f has a zero in K^n.
(b) U_f is geometrically integral of dimension n + 1.
(c) U_f is smooth at every K-point.
(d) For every place v, U_f has a smooth K_v-point, and the smooth K_v-points are Zariski dense in U_f.

*Proof.* (a) If (x, u, y, w, w′) ∈ U_f(K), then (u, y) ∈ C_aff(K), so g(u) = 0 and f(x) = 0. Conversely, if f(x_0) = 0, then (x_0, 0, 1, 1, 1) ∈ U_f(K).

(b) U_f is the hypersurface F := f(x) − g(u)w = 0 in the smooth irreducible variety M := 𝔸^n × C_aff × 𝔾_m, which has dimension n + 2. So every irreducible component of U_f has dimension n + 1. On the open set g ≠ 0, U_f is the graph w = f(x)/g(u) over the open subset {f ≠ 0} × {g ≠ 0} of 𝔸^n × C_aff. It is irreducible of dimension n + 1. Over g = 0, that is over the finitely many K̄-points of C_aff where g vanishes, U_f is {f = 0} × (finite set) × 𝔾_m, of dimension n. This is too small to be a component. So U_f is irreducible over K̄. It is generically reduced, since ∂F/∂w = −g ≠ 0 generically. A hypersurface in a smooth variety is Cohen–Macaulay, hence has no embedded points, so U_f is reduced. The same argument works after base change to K̄.

(c) Take the Jacobian of (F_1, F_2, F_3) = (f(x) − g(u)w, y² − h(u), ww′ − 1). At a K-point we have g(u) = 0, y ≠ 0, w ≠ 0 and g′(u) ≠ 0. The 3 × 3 minor on the columns (w′, u, y) is

det [[w, 0, 0], [0, −g′(u)w, 0], [0, −h′(u), 2y]] = −2 g′(u) w² y ≠ 0.

(d) C_aff(K_v) is a one-dimensional K_v-analytic manifold near (0, 1), and g is nonconstant on it. Choose (u, y) ∈ C_aff(K_v) with g(u) ≠ 0, and x ∈ K_v^n with f(x) ≠ 0 (f ≠ 0). Put w = f(x)/g(u) and w′ = 1/w. At this point the minor on the columns (w′, w, y) is w·g(u)·2y if y ≠ 0. If y = 0, the minor on (w′, w, u) is w·g(u)·h′(u), and h′(u) ≠ 0 because h is separable. Either way the point is smooth. The smooth locus of the irreducible U_f is a smooth K_v-analytic manifold of dimension n + 1 near such a point. A nonempty open subset of its K_v-points is Zariski dense, because a proper Zariski-closed subset meets it in an analytic set of smaller dimension. ∎

## 3. From U_f to a smooth projective variety

Let m := n + 4 and regard U_f ⊆ 𝔸^m ⊆ ℙ^m with t_0 = 1. Let Ū_f be its closure, so U_f = Ū_f ∩ 𝔸^m. Take the norm form N of an extension of degree m and form Z → ℙ^m as in (PDR), using the single W of Lemma 1.1. Put

Y_f^0 := Z ×_{ℙ^m} Ū_f.

Over 𝔸^m the pencil is the regular map t ↦ N(t_1, …, t_m) ∈ 𝔸^1, and B ≅ 𝔸^m there. So

Y_f^0 |_{U_f} = U_f ×_{𝔸^1} W,

a flat projective family over U_f whose fibres are the geometrically integral surfaces W_{N(t)}. Let V_f be the closure of Y_f^0|_{U_f} in Y_f^0, and let Y_f → V_f be a resolution as in (Res).

**Lemma 3.1.** V_f is projective and geometrically integral of dimension n + 3. Hence Y_f is SPGI of dimension n + 3.

*Proof.* Y_f^0|_{U_f} → U_f is flat (a base change of the flat μ) and of finite presentation, so it is an open map. Its fibres are geometrically irreducible and reduced, and the base U_f is geometrically integral (Proposition 2.1(b)). An open map with irreducible fibres onto an irreducible base has irreducible source. A flat map with reduced fibres over a reduced base has reduced source (EGA IV 3.3.5). The same holds after base change to K̄. So Y_f^0|_{U_f} is geometrically integral of dimension (n + 1) + 2, and so is its closure V_f. A resolution of a geometrically integral projective variety in characteristic 0 is SPGI. ∎

**Theorem 3.2.** For every nonzero f ∈ K[x_1, …, x_n], the SPGI variety Y_f of dimension n + 3 is computable from f and satisfies:
(i) Y_f(K) ≠ ∅ ⟺ f has a zero in K^n;
(ii) Y_f(K_v) ≠ ∅ for every place v of K.

*Proof.* (i) ⇒. A K-point of Y_f maps to a K-point of V_f ⊆ Y_f^0, hence to z ∈ Z(K) above some t ∈ Ū_f(K). Suppose t_0 = 0, that is t ∈ H. Since N is anisotropic and (t_1, …, t_m) ≠ 0, ψ(t) = [N : 0] = ∞, and W_∞(K) = ∅, which is impossible. So t ∈ Ū_f ∩ 𝔸^m = U_f, and f has a zero by Proposition 2.1(a).

(i) ⇐. Let t ∈ U_f(K). Then W_{N(t)} has a K-point z, since μ(W(K)) = 𝔸^1(K), and z ∈ Y_f^0|_{U_f} ⊆ V_f. The map μ is smooth above N(t) ∈ 𝔸^1(K), so Y_f^0|_{U_f} → U_f is smooth above t. U_f is smooth at t by Proposition 2.1(c). Hence V_f is regular at z, the resolution is an isomorphism there, and z lifts to Y_f(K).

(ii) Let Δ ⊆ ℙ^1(K̄) be the finite set above which μ is not smooth (generic smoothness in characteristic 0). By (Po), Δ ∩ ℙ^1(K) = ∅. The function N(t) on U_f is either constant, with value in K (U_f is geometrically integral), hence not in Δ, or nonconstant. In the second case N^{−1}(Δ) ∩ U_f is a proper Zariski-closed subset. By Proposition 2.1(d) choose a smooth point t ∈ U_f(K_v) with N(t) ∉ Δ. By Lemma 1.2, W_{N(t)} has a K_v-point z. As in (i), V_f is regular at z, so z lifts to Y_f(K_v). ∎

**Corollary 3.3 (rational points).** For every number field K, the set of SPGI K-varieties with a K-point is Σ⁰₁-complete under many-one reductions. This already holds for SPGI varieties of each fixed dimension d ≥ n_K + 3, and for varieties that are everywhere locally soluble.

*Proof.* Membership: search for a point. Hardness: f ↦ Y_f, with f ranging over polynomials in n_K unknowns. For d > n_K + 3 use Y_f × ℙ^{d − n_K − 3}, which has a K-point exactly when Y_f does. The zero polynomial is sent to a fixed SPGI variety with a K-point. ∎

**Corollary 3.4 (Hasse principle).** For every number field K, the set of SPGI K-varieties satisfying the Hasse principle is Σ⁰₁-complete under many-one reductions, already in every fixed dimension d ≥ n_K + 3. The pointless everywhere-locally-soluble SPGI varieties of dimension d form a Π⁰₁-complete set, so this set is not computably enumerable.

*Proof.* Hardness: by Theorem 3.2(ii), HP(Y_f) ⟺ Y_f(K) ≠ ∅ ⟺ f has a zero. Membership: HP(X) ⟺ X(A_K) = ∅ ∨ X(K) ≠ ∅. Local solubility of a projective variety is decidable (Lang–Weil and Hensel outside a computable finite set of places, and quantifier elimination for ℝ, ℂ and finite extensions of ℚ_p at the rest), so HP is Σ⁰₁. The set {f : Y_f(K) = ∅} is Π⁰₁-complete, and f ↦ Y_f lands in the everywhere-locally-soluble SPGI varieties of dimension d. Its image is therefore a Π⁰₁-hard subset of a Π⁰₁ set. ∎

**Corollary 3.5 (rational curves).** For every K and every d ≥ n_K + 3, the set of SPGI K-varieties of dimension d that contain a K-rational curve (the image of a nonconstant K-morphism ℙ^1_K → X) is Σ⁰₁-complete.

*Proof.* Membership: search for a morphism. If X contains a K-rational curve, it has a K-point. Conversely, let z ∈ Y_f(K) lie above t ∈ U_f(K), on the fibre W_{N(t)}. This fibre is a Châtelet surface y² − a z² = P(x) with P an irreducible quartic. It is a conic bundle over ℙ^1_x whose degenerate fibres lie above the roots of P̃, and these are not K-points. So the fibre through z, above a K-point of ℙ^1_x, is a smooth conic with a K-point, that is, a copy of ℙ^1_K. As in Theorem 3.2(i), V_f is regular along the whole fibre above t, so this conic lifts to Y_f. For the products in Corollary 3.3, use the conic times a point. ∎

**Remark 3.6 (what is new).** Poonen's Theorem 1.1 is a Turing reduction (a disjunction over the components of a disjoint union), and its effective form uses a finite union over the candidates c. The PoonenDimensionReduction package keeps both disjunctions and obtains dimension n + 2. Here both disjunctions are removed:
- the choice of c by effective Mordell (Lemma 1.1);
- the stratification by singular loci by the curve gadget, which makes the affine encoding geometrically integral and smooth at all of its K-points.

The price is one extra dimension (n + 3 instead of n + 2). The gain is a single SPGI variety, a many-one reduction, and everywhere local solubility. Local solubility is what makes the Hasse-principle statement possible. It answers question 1 of the package HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField for the Hasse principle, and question 3 there in dimension n_K + 3.

## 4. Closure under disjunction (used elsewhere)

**Proposition 4.1.** Given f_1, …, f_s (in disjoint variable sets), there is a computable SPGI Y with Y(K) ≠ ∅ ⟺ some f_j has a K-zero, and Y(K_v) ≠ ∅ for all v.

*Proof.* Take h(u) := 1 + p·u^e·∏_{j=0}^{s−1}(u − j), with e ≥ 0 chosen so that D := s + e is odd and ≥ 5. The reversed polynomial u^D h(1/u) = u^D + p·(lower terms, constant term 1·p) is Eisenstein at any prime 𝔭 | p of K, because p is unramified. So h is irreducible of degree D ≥ 5: it is separable, has no root in K, and y² = h(u) has genus (D − 1)/2 ≥ 2. Moreover h(j) = 1, so (j, ±1) ∈ C_aff(K) for j = 0, …, s − 1. Put u_j := j − 1 for j = 1, …, s.

(EM) computes C_aff(K). Let U_* be the set of its distinct u-coordinates, and partition U_* into classes Π_1, …, Π_s with u_j ∈ Π_j (put every other value into Π_1). Define g_j(u) := ∏_{c ∈ Π_j} (u − c). At every point of C_aff(K) exactly one g_j vanishes, and it has a simple zero there (y ≠ 0, so u is a local coordinate). Let U be

f_j(x^{(j)}) = g_j(u)·w_j (j = 1, …, s),  y² = h(u),  w_j w_j′ = 1.

A K-point has (u, y) ∈ C_aff(K) with u ∈ Π_j for exactly one j. Then g_j(u) = 0, so f_j(x^{(j)}) = 0. Conversely, if f_j(a) = 0, put u = u_j, y = 1, x^{(j)} = a, w_j = 1, and for k ≠ j choose x^{(k)} with f_k(x^{(k)}) ≠ 0 and w_k = f_k(x^{(k)})/g_k(u_j). Smoothness at K-points and the other properties follow as in Proposition 2.1: at a K-point with u ∈ Π_j, equation j has the entry −g_j′(u) w_j ≠ 0 in the u column, and each equation k ≠ j has the entry −g_k(u) ≠ 0 in its own w_k column. Together with 2y ≠ 0 in the y column and w_k ≠ 0 in the w_k′ columns, this gives a nonzero maximal minor. Geometric integrality is proved as in Proposition 2.1(b): on the open set where every g_k ≠ 0, U is a graph over an open subset of 𝔸^{Σ n_k} × C_aff, and the closed part where some g_k = 0 has smaller dimension than U. Now apply §3. ∎

Product gives conjunction. So the K-point problem for SPGI varieties is closed under finite ∧ and ∨ by many-one gadgets that preserve SPGI and local solubility.

## 5. Open questions

1. Smooth complete intersections, and hypersurfaces in particular (Poonen's question (iii)). The varieties Y_f are Châtelet-surface bundles over a resolved curve-gadget base, not complete intersections.
2. Brauer–Manin sufficiency for SPGI varieties. An OR with Poonen's insufficiency threefold would need a morphism from that threefold into Y, and the Châtelet bundle over its image need not have a section.
3. Lowering n_K + 3 to n_K + 2 while keeping a single geometrically integral output.

## References

L. Alpöge et al. (Dec 2026, confirmed), statements 4–6 (abc), 14–16 (effective Mordell). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, Existence of rational points on smooth projective varieties, JEMS 11 (2009). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, Intersections of two quadrics and Châtelet surfaces I, II, J. reine angew. Math. 373, 374 (1987). J.-P. Serre, Lectures on the Mordell–Weil theorem, §9. A. Grothendieck, EGA IV. O. Villamayor; E. Bierstone, P. Milman (constructive resolution). Companion packages: PoonenDimensionReduction, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, HypersurfaceHassePrinciple, ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain.
