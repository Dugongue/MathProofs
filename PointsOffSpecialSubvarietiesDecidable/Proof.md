# Decidability off special subvarieties under the announced effective Bombieri–Lang and Lang–Vojta statements

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz).

## 0. The announced statements, read literally (BombieriLangHeights.lean)

**Notation from the file.**
- A polynomial P ∈ Z[…] is *g-bounded* if deg P ≤ g and the sum of the absolute values of its coefficients is ≤ 2^g.
- `Exceptional e t`: some nonzero e-bounded integer polynomial vanishes at the tuple t.
- `AlgOfSize g y x`: x satisfies a nonzero g-bounded polynomial relation together with the tuple y.
- A `Site M` is a field K of characteristic 0 with generators x = (x_0 = 1, x_1, …, x_M) over Q, a subset T of n indices with (x_j)_{j∈T} a transcendence basis, and the dual derivations. Geometrically it is the generic point of a Q-irreducible affine variety X ⊂ A^M of dimension n, with the chosen coordinates.
- `X.Size g`: every x_b is algebraic over (x_j)_{j∈T} via a nonzero g-bounded relation.
- `Specialises X.x y`: every integer polynomial relation among the x's holds at y, i.e. y ∈ X.
- `logHeight y` is the projective logarithmic height of y ∈ F^{M+1} with y_0 = 1, i.e. the affine height of (y_1, …, y_M).

**`ProjectiveHeights.Special` (with G(g) = ack(21, g + 5)).** For all g, M with M ≤ g, every number field F and every y ∈ F^{M+1} with y_0 = 1, at least one of the following holds:

- (H) logHeight y ≤ G(g + [F:Q]) · (1 + log|disc F|); or
- (E) there is a site X with n > 0 and `X.Size (G g)` such that y ∈ X, every g-bounded integer polynomial vanishing at y vanishes on X, and X is **not** of general type (`¬ IsGeneralType ℚ X.K X.n`).

**`LogarithmicHeights.Special` (G(g) = ack(21, g + 5)).** For all g, M, r, e and homogeneous integer forms B_1, …, B_r of degree e with M + r ≤ g and each B_j g-bounded (`Data`), every number field F and every y ∈ F^{M+1} with y_0 = 1 and some B_j(y) ≠ 0, at least one of the following holds:

- (H_log) logHeight y ≤ G(g) · count_B(y) + G(g + [F:Q]) · (1 + log|disc F|), where count_B(y) = Σ log N𝔭 over the primes 𝔭 of O_F at which y meets the boundary {B = 0}, i.e. for every j some y_b satisfies v_𝔭(B_j(y)) > e · v_𝔭(y_b) in additive notation; or
- (E_log) there is a site X with n > 0 and `X.Size (G g)` such that y ∈ X, X lies in every g-bounded hypersurface through y, and X is **not** of log general type with respect to the boundary {B = 0} (`¬ LogGeneral X B e`).

Both bounds are explicit and computable: Ackermann-type in g, explicit in [F:Q] and disc F. We do not use `Level`, `General`, `Hyperbolic`, `WithForms` or `HyperbolicAlgorithm` except in Remark 4.

## 1. Enumerating the exceptional curves (PROVED, given the definitions)

**Lemma 1.** For given s, M, n, the set of Q-irreducible affine varieties X ⊂ A^M that arise as sites of dimension n with `Size s` is finite and computable. Hence so is the set of those contained in a given closed W ⊂ A^M.

*Proof.*
- A site of size s is determined by T (finitely many choices) and, for each b ∉ T, a nonzero s-bounded relation H_b(x_b, x_T) = 0. There are finitely many such relations.
- H_b must involve x_b, because x_T is algebraically independent.
- X is then an irreducible component of V_{T,H} = {x_0 = 1, H_b(x_b, x_T) = 0 for all b}, of dimension |T|, on which x_T are independent.
- The components are computable (primary decomposition over Q), and so is containment in W (ideal membership). □

**Choice of g.** Given W ⊂ A^M_Q, scale its defining equations to integer coefficients and take g ≥ M and large enough that every defining equation is g-bounded. Then for y ∈ W(F), any site X in alternative (E) lies in every g-bounded hypersurface through y. In particular it lies in each defining hypersurface of W, so X ⊆ W.

## 2. Rational points (CONDITIONAL on `ProjectiveHeights.Special`)

**Class 𝒱.** W ⊂ A^M_Q closed such that every geometrically irreducible closed subvariety Z ⊆ W_Q̄ with dim Z ≥ 2 is of general type. (Dimension-one components and subvarieties are unrestricted.)

**Theorem 2.** CONDITIONAL on BombieriLangHeights.lean / `ProjectiveHeights.Special`. For W ∈ 𝒱 and every number field F:

W(F) = P ∪ ⋃_{i=1}^m Γ_i(F),

where P is the finite set of points of height ≤ G(g + [F:Q])(1 + log|disc F|), and Γ_1, …, Γ_m are the Q-irreducible curves in W that occur in Lemma 1 with s = G(g) and n = 1 and whose geometric components have genus ≤ 1. Both lists are computable. Consequently:

- (a) W(F) ≠ ∅ is decidable relative to an oracle for RANK(F) (equivalently MW(F), G1(F); see the companion package TwoUnknownEquationsAndMordellWeilRanks, Theorem 2).
- (b) If W_Q̄ contains no curve of geometric genus ≤ 1, then W(F) = P is finite and computable, with no oracle.

*Proof.*
- Let y ∈ W(F) not in P. Then alternative (E) gives a positive-dimensional site X ∋ y, X ⊆ W, of size G(g), not of general type.
- The geometric components of the Q-irreducible X have the same dimension and are Galois-conjugate, so they are all non-general-type. By the class hypothesis dim X = 1. So the components are curves of geometric genus ≤ 1, and X is one of the Γ_i.
- Conversely every point of every Γ_i(F) lies in W(F).

Deciding Γ(F) ≠ ∅ for one Q-irreducible affine curve Γ ⊂ A^M:
- If Γ_F splits into several F-components, or is not geometrically irreducible over F, its F-points lie in pairwise intersections of conjugate components: a finite, computable set.
- Otherwise compute the normalisation C, the finite set Z of places over singular points and at infinity, and the F-rational singular points.
- Genus 0: decide whether the conic C has an F-point (Hasse–Minkowski). If it does, Γ(F) is infinite.
- Genus 1: decide C(F) ≠ ∅ and compute C(F) with the MW oracle, exactly as in Theorem 2(d) of the companion package.

For (b): with no genus ≤ 1 curves, the list of Γ_i is empty. □

**Remark 2′ (no Kodaira dimension test is needed).** The algorithm never decides whether a variety is of general type. It enumerates the bounded-size curves in W and computes their genera, which is decidable. Membership W ∈ 𝒱 is a promise used only for correctness.

**Corollary 2″ (surfaces).** If every component of the surface W is of general type, then W ∈ 𝒱. So rational points on surfaces of general type are decidable modulo RANK(F), and computable outright when W_Q̄ contains no rational or elliptic curve (for example, by Bogomolov's theorem, such curves of bounded degree are finite in number when c_1² > c_2; we do not need this).

**Where the recursion stops.**
- If W ∉ 𝒱, the exceptional sites of dimension ≥ 2 are non-general-type varieties of any kind (rational, abelian, K3, elliptic, …). For those the announcement gives nothing: W itself may be such a site, and alternative (E) is then vacuous.
- The exact stopping set is therefore: curves of genus 0 (decidable), curves of genus 1 (equivalent to RANK), and non-general-type varieties of dimension ≥ 2 (no information).

## 3. Integral points (CONDITIONAL on `LogarithmicHeights.Special`)

**Class 𝒜.** W ⊂ A^M_Q closed such that every geometrically irreducible closed subvariety Z ⊆ W_Q̄ with dim Z ≥ 2 has log general type (κ̄(Z) = dim Z, Z viewed as an affine variety).

**Theorem 3.** CONDITIONAL on BombieriLangHeights.lean / `LogarithmicHeights.Special`. For W ∈ 𝒜, every number field F and every finite set S of primes of O_F, W(O_{F,S}) ≠ ∅ is decidable, uniformly in (W, F, S), with no oracle. More precisely W(O_{F,S}) = P ∪ ⋃ Γ_i(O_{F,S}), where:
- P is finite and computable;
- each Γ_i is a Q-irreducible affine curve in W whose geometric components have genus 0 and at most two places at infinity.

*Proof.*
- Take B = (X_0), e = 1, r = 1, and g ≥ M + 1 bounding W's equations.
- For y ∈ O_{F,S}^M, written (1, y), the boundary condition at 𝔭 says that some y_b has a pole at 𝔭. So count_B(y) ≤ Σ_{𝔭∈S} log N𝔭.
- So either h(y) ≤ G(g) Σ_{𝔭∈S} log N𝔭 + G(g + [F:Q])(1 + log|disc F|), giving a finite computable set; or y lies on a site X ⊆ W of size G(g), positive-dimensional, not of log general type with respect to the hyperplane at infinity. That is, its affine part X ∩ A^M is not of log general type.
- By the class hypothesis X is a curve, and its geometric components Γ̄ satisfy 2g(Γ̄) − 2 + n(Γ̄) ≤ 0, where n is the number of places at infinity.
- Since X is affine, n ≥ 1, so (genus, n) ∈ {(0, 1), (0, 2)}. Genus 1 with n = 0 is impossible for an affine curve. This is why no rank oracle appears.
- S-integral points on such curves are decidable by the classical argument (Poulakis–Voskos; Alvanos–Bilu–Poulakis), written out in Theorem 4 of the companion package, cases (0, 1) and (0, 2).
- Non-geometrically-irreducible curves contribute finitely many points. □

**Corollary 3′ (surfaces over Z).** Integral points on every affine surface over Q of log general type are decidable, uniformly. The undecided affine surfaces over Z are exactly those with κ̄ ∈ {−∞, 0, 1}, and among these κ̄ = −∞ is partly classical (strong approximation for quadrics and other homogeneous spaces).

**Corollary 3″ (universal families). CONDITIONAL, as Theorem 3.** Let f(a; x) ∈ Z[a_1..a_k; x_1..x_m] and A = {a ∈ Z^k : ∃ x ∈ Z^m, f(a; x) = 0}, assumed undecidable (e.g. Matiyasevich's or Sun's universal equations). Let N = {a : the fibre W_a = {f(a; ·) = 0} ∉ 𝒜}. Then:
- For every decidable D ⊆ Z^k with D ∩ N = ∅, A ∩ D is decidable. The procedure of Theorem 3 is uniform in the fibre, and on D the promise holds.
- Hence N meets every decidable D for which A ∩ D is undecidable, and N is infinite (take D cofinite).

In words: the undecidability of H10 over Z, given the announcement, is carried by fibres containing subvarieties of dimension ≥ 2 that are not of log general type (log Fano, log Calabi–Yau, or log-special fibrations, such as the Pell tori and their products used in all known universal constructions).

## 4. Other announced statements in the same files

**Remark 4.1 (`HyperbolicAlgorithm`).** The file also announces a partial recursive f which, for a projective cone that is Kobayashi hyperbolic modulo a closed subset H (complex-analytic chain definition), returns an explicit C such that all points over degree-d fields outside H have log height ≤ C(1 + log|disc F|). As a promise problem this makes points outside H on hyperbolic varieties computable, uniformly in degree. It adds nothing to Theorem 2(b) for varieties all of whose subvarieties are of general type. It is an effective form of the Lang conjecture "hyperbolic ⇒ Mordellic". Hyperbolicity is not known to be decidable, so it stays a promise. Status: CONDITIONAL on BombieriLangHeights.lean / `ExplicitlyComputed`.

**Remark 4.2 (UniformBombieriLang.lean: KILLED as a decidability source).**
- `Count` bounds #X(K) by ack(23, σ + 1) when every subvariety of X is of general type, uniformly over all fields of degree ≤ σ over a purely transcendental extension of Q. `Lang` covers X(K) by at most that many exceptional subvarieties of bounded degree that dominate no general-type variety.
- Neither gives heights or names the exceptional subvarieties. A search can never certify that the last point has been found, so no decision procedure follows.
- Over finitely generated fields of positive transcendence degree (allowed in the statement), even the bounded-height route is unavailable from this file.

## 5. Reverse direction and consistency

1. **No conflict with undecidability over Z.**
   - Every known undecidability construction (Matiyasevich; Jones; Sun; the project's product-system thresholds 3 ≤ m* ≤ 99, the counts 107 and 214, and the 11-unknown bound) works through Pell-type tori, products of conics, or linear algebra over Z. These are log-special of dimension ≥ 2 in the fibres.
   - Corollary 3″ says this is forced. It also shows that no announced statement can contradict those theorems: the announced bounds excuse exactly the log-special subvarieties.
2. **Consistency with known theorems.**
   - For curves, alternative (H) reduces to an effective Mordell bound with log|disc F|-dependence for points over varying fields. That is of Vojta-for-algebraic-points shape.
   - It is consistent with quadratic points on hyperelliptic curves: there h(y) grows like a fixed multiple of log|disc F|, which (H) allows.
   - On a general-type surface, Zariski-dense rational points would contradict alternative (H) together with Lemma 1. None are known (Bombieri–Lang).
3. **Strength.** Alternative (E) asks for exceptional sites of size bounded by a function of g alone, independent of the variety beyond the size of its equations. That is a uniform form of Lang's exceptional-set conjecture, stronger than the qualitative conjecture but consistent with it, because for each g there are only finitely many W.

## 6. Self-check (adversarial)

- *Quantifier order.* `Special` is ∀ g M F y. The site X depends on y, but its size bound G(g) does not, which is what makes Lemma 1 a finite enumeration.
- *X ⊆ W.* This needs W's equations to be g-bounded, guaranteed by the choice of g.
- *y ∈ X.* Given by `Specialises`.
- *Over F versus over Q.* Sites are Q-varieties, and W is assumed defined over Q. For W over a number field K, adjoin a coordinate θ with its minimal polynomial. The class conditions are geometric, so they transfer.
- *Integral points.* The boundary term counts only primes where a coordinate has a pole. That matches S-integrality exactly for the affine embedding used.
- *Weakest step.* Matching the Lean `IsGeneralType` and `LogGeneral` with classical (log) general type of the geometric components. We read "n + 1 pluriforms with algebraically independent ratios, regular (resp. with log poles along the boundary) at every divisorial valuation" as bigness of the (log) pluricanonical bundle, which is standard. Every clause was not traced.

## References

Alpöge and coauthor, announced statements, December 2026. S. Lang, *Hyperbolic and Diophantine analysis*, Bull. AMS 1986. P. Vojta, *Diophantine Approximations and Value Distribution Theory*, LNM 1239. F. Bogomolov (1977). D. Poulakis, E. Voskos (2000). P. Alvanos, Yu. Bilu, D. Poulakis (2009). Yu. Matiyasevich (1970). Z.-W. Sun (2021).
