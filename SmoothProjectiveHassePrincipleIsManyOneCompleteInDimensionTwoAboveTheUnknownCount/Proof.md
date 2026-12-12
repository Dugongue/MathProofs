# The smooth projective Hasse principle is many-one complete in dimension two above the unknown count: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field. SPGI = smooth, projective, geometrically integral. n_K is the least n such that {f ∈ K[x_1, …, x_n] : f has a zero in K^n} is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector (package ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain).

Inputs:
- (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- (EM): effective Mordell, Alpöge statements 14–16, confirmed.
- The computable Châtelet bundle μ: W → ℙ^1, the pencil construction and (Res), all as in the package SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (cited as 4a24: Lemmas 1.1–1.2, §3).

The earlier package used the affine encoding f(x) = g(u)w, y² = h(u), ww′ = 1, which has dimension n + 1. Here the auxiliary w, w′ are removed, and the curve function is chosen so that the encoding stays geometrically integral and everywhere locally soluble. This saves one dimension.

## 1. The curve function

Fix a rational prime p unramified in K, h(u) := 1 + p u^5, and the genus-2 curve C: y² = h(u) with its unique point P_∞ at infinity. P_∞ is a K-point. The function u has a pole of order 2 at P_∞ and y a pole of order 5. h has no root in K, so y ≠ 0 at every point of C_aff(K), and (0, ±1) ∈ C_aff(K).

Given f ∈ K[x_1, …, x_n] nonconstant of degree D, compute C_aff(K) by (EM). Let U_* be its set of u-coordinates, r := #U_* ≥ 1, and g(u) := ∏_{c ∈ U_*} (u − c). Choose u* ∈ K ∖ U_*, and j ≥ 0 such that ℓ := 2r + 2j + 5 is a prime > D. Put

  G := g(u)·(u − u*)^j·y ∈ K[u, y].

**Lemma 1.1.**
(a) G is regular on C_aff, and its only pole on C is at P_∞, of order ℓ.
(b) G vanishes at every point of C_aff(K), and the zero is simple there.

*Proof.* (a) Pole order 2r + 2j + 5. (b) At (u_i, y_i) ∈ C_aff(K): y_i ≠ 0, so u − u_i is a local parameter, g has a simple zero, and the other two factors are nonzero (u_i ≠ u*). ∎

## 2. The affine encoding

Let U_f ⊆ 𝔸^{n+2} (coordinates x, u, y) be

  f(x) = G(u, y),  y² = h(u).

**Proposition 2.1.**
(a) U_f(K) ≠ ∅ ⇔ f has a zero in K^n.
(b) U_f is smooth at every K-point.
(c) U_f is geometrically integral of dimension n.
(d) For every place v, U_f has smooth K_v-points, and the smooth K_v-points are Zariski dense in U_f.

*Proof.* (a) A K-point has (u, y) ∈ C_aff(K), so G = 0 and f(x) = 0. Conversely, if f(a) = 0, then (a, 0, 1) ∈ U_f(K).

(b) U_f is the hypersurface f(x) − G = 0 in the smooth variety 𝔸^n × C_aff. At a K-point, G|_C has a simple zero (Lemma 1.1(b)), so d(f − G) is nonzero on the tangent space of 𝔸^n × C_aff.

(c) Work over K̄. By Lüroth's theorem in the form of Gordan–Igusa, the algebraic closure of K̄(f) in K̄(x_1, …, x_n) is K̄(f_0) for a polynomial f_0, with f = h_0(f_0) and h_0 ∈ K̄[s] of degree e ≤ D < ℓ. Then K̄(f_0) is algebraically closed in K̄(x), so the generic fibre of f_0: 𝔸^n → 𝔸^1_s is geometrically integral.

Consider the curve Δ := 𝔸^1_s ×_{𝔸^1_t} C_aff, with the maps h_0 and G. Above t = ∞:
- 𝔸^1_s has one place, of ramification index e, since h_0 is a polynomial;
- C_aff has one place, P_∞, of index ℓ.

Since gcd(e, ℓ) = 1, the completions K̄((t^{-1/e})) and K̄((t^{-1/ℓ})) have a tensor product over K̄((t^{-1})) that is a field, of degree eℓ. A nontrivial product decomposition of K̄(s) ⊗_{K̄(t)} K̄(C) would give at least two places above ∞. So this tensor product is a field. It is flat over K̄[t], so K̄[s] ⊗_{K̄[t]} K̄[C_aff] is a domain and Δ is integral.

Now U_f = 𝔸^n ×_{𝔸^1_s} Δ. The map f_0 is flat with geometrically integral generic fibre, so U_f → Δ is flat with integral generic fibre, and every component of U_f dominates Δ. Since U_f is a hypersurface in 𝔸^n × C_aff, all its components have dimension n, while each fibre of f_0 has dimension n − 1. So U_f is irreducible. It is generically reduced and Cohen–Macaulay, hence reduced.

(d) Fix a K-line s ↦ x_1 + s x_2 on which p(s) := f(x_1 + s x_2) is nonconstant, of degree e′ ≤ D < ℓ. The curve Δ′ := {(s, P) : p(s) = G(P)} ⊂ 𝔸^1 × C_aff has, by the same ramification computation (gcd(e′, ℓ) = 1), exactly one place Q_∞ above t = ∞. Being unique, Q_∞ is Galois-invariant, so it is a K-point of the normalisation Δ′^ν.

For every place v, the K_v-points of Δ′^ν near Q_∞ form a one-dimensional K_v-analytic manifold. They give points (s, P) ∈ Δ′(K_v) with P near P_∞. There dG ≠ 0, since G has a pole of order ℓ at P_∞. So (x_1 + s x_2, P) is a smooth K_v-point of U_f, and the smooth locus near it is an n-dimensional K_v-analytic manifold. Its K_v-points are Zariski dense in the irreducible U_f. ∎

## 3. The smooth projective variety

Apply the construction of (4a24, §3) to U_f ⊂ 𝔸^{n+2} ⊂ ℙ^{n+2}:
- the anisotropic norm pencil ψ = [N(t_1, …, t_{n+2}) : t_0^{n+2}];
- Z = B ×_{ℙ^1} W;
- Y^0_f := Z ×_{ℙ^{n+2}} Ū_f;
- V_f := the closure of the part over U_f, and Y_f := a resolution (Res) of V_f.

U_f does not contain the origin of 𝔸^{n+2}, since y² = h(0) = 1.

**Theorem 3.1.** Y_f is SPGI of dimension n + 2, computable from f, and:
(i) Y_f(K) ≠ ∅ ⇔ f has a zero in K^n;
(ii) Y_f(K_v) ≠ ∅ for every place v.

*Proof.* Geometric integrality and the dimension are (4a24, Lemma 3.1), with Proposition 2.1(c) as input.

(i) is the proof of (4a24, Thm 3.2(i)), using Proposition 2.1(a), (b).
- A K-point over the hyperplane t_0 = 0 maps to ∞ (anisotropy), and W_∞(K) = ∅.
- A K-point of U_f has a K-point in its W-fibre, and V_f is regular there.

(ii) is the proof of (4a24, Thm 3.2(ii)), using Proposition 2.1(d) in place of 4a24's Prop. 2.1(d). Pick a smooth K_v-point t of U_f with N(t) outside the finite non-smooth locus Δ_μ of μ. This is possible because smooth K_v-points are Zariski dense, and N is either a non-Δ_μ constant (U_f geometrically integral) or nonconstant. Then W_{N(t)} has a K_v-point (4a24, Lemma 1.2), and that point lifts to Y_f. ∎

**Corollary 3.2.** For every number field K and every d ≥ n_K + 2, each of the following sets of SPGI K-varieties of dimension d is many-one Σ⁰₁-complete:
- those with a K-point;
- those satisfying the Hasse principle;
- those containing a K-rational curve.

The everywhere locally soluble pointless SPGI d-folds form a Π⁰₁-complete set.

For ℚ: d ≥ 29 unconditionally, and d ≥ 24 under the premises of the 3k+8 selector.

*Proof.* As in (4a24, Cor. 3.3–3.5), with Theorem 3.1 in place of 4a24's Thm 3.2, and products with ℙ^{d − n_K − 2}. The rational-curve statement uses the conic through a K-point on the Châtelet fibre above a smooth K-point of U_f, as in 4a24's Cor. 3.5. ∎

**Remark 3.3 (comparison).**
- Poonen's Theorem 1.1 is a Turing reduction.
- PoonenDimensionReduction reaches n + 2 with a disjoint union.
- 4a24 reaches n + 3 with a single variety.
- Here a single SPGI variety, everywhere locally soluble, is reached in dimension n + 2.

The new points are the choice of a curve function G whose pole order is a prime ℓ > deg f, and the one-place-at-infinity argument. Together they give both geometric integrality, for every f (whatever its Stein factorisation), and local solubility, at every place.

## 4. Open questions

1. Dimension n_K + 1. The base has dimension n: the n unknowns, plus the curve, minus one equation. A further saving needs a Poonen-type family with one-dimensional fibres. Conic bundles satisfy the Hasse principle fibrewise, and genus-one fibres would need control of Ш.
2. Brauer–Manin sufficiency in dimension n_K + 2 (see BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField, open question 1).
3. Smooth hypersurfaces and complete intersections.

## References

L. Alpöge et al. (Dec 2026, confirmed), statements 14–16. M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (1987). J. Igusa, On a theorem of Lueroth, Mem. Coll. Sci. Kyoto 26 (1951); A. Schinzel, *Polynomials with special regard to reducibility*, Cambridge (2000). Companion packages: SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField, PoonenDimensionReduction, BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField.
