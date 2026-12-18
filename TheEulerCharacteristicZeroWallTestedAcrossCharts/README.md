# The χ = 0 wall, tested across charts: commensurability walls, hypothesis-relative colours, and frontiers off zero

**Status line.** Informal, for review.

## Summary

We test the third part of a proposed universality for problem families encoded into tensors: *arithmetically, the undecided boundary sits on the χ = 0 (genus-one, tame) wall, with χ < 0 wild or undecidable, χ > 0 finite or decidable, and χ = 0 open.* **Verdict: FALSE as a universal law, with a precise true residue.** (i) *Where walls sit.* For every chart indexed by closed 2-orbifolds whose problem is invariant under commensurability, quasi-isometry or étale covers, the walls are forced onto the sign changes of χ. The reason is that these orbifold groups fall into exactly three commensurability classes, one for each sign (Theorem 1, classical in substance). So a wall at χ = 0 in such a chart is automatic and carries no information. (ii) *Colours.* Across nine charts over the same orbifold family the colouring of the three strata varies: (dec, dec, undec), (dec, undec, undec), (fin, wild, wild), (dec, open, dec) and others. **No chart has the colouring (decidable, open, undecidable)** that the proposal asserts (Theorem 2). (iii) *The arithmetic zero law is hypothesis-relative.* For rational points on curves and for generalised Fermat equations the open set is χ ≤ 0 unconditionally, exactly χ = 0 under effective Mordell, and empty under effective Mordell together with finiteness of Tate–Shafarevich groups. For integral points it is χ < 0 unconditionally (Theorem 3). Over ℂ(t) the zero law holds without the arithmetic hypotheses. (iv) *Selection bias.* We find a tensor-native chart with no curve in its statement where the wall reappears: rank n + 1 of concise n×n×3 tensors over ℚ. Every such decomposition inscribes a complete (n+1)-lateral of rational lines in the determinantal curve, of genus (n−1)(n−2)/2. So the chart is decidable for n ≤ 2, at least as hard as Mordell–Weil rank positivity at n = 3, and for n ≥ 4 decidable relative to listing rational points of a curve of genus ≥ 3 (Theorem 4, the general-position stratum). But the curve is an invariant of the tensor, and the wall is inherited, not new. In charts with no curve at all the frontier is provably off χ = 0. For H10 by (unknowns, degree), undecidable cells occur at every sign of the log-canonical degree (Theorem 5). Subgroup membership in right-angled Artin groups takes both values at each χ ∈ {−1, 0, 1}, decidable F₂ at χ = −1 and undecidable F₂ × F₂ at χ = +1. In braid groups the wall sits at χ = −2 | −3 of the punctured disc. H-colouring has a wall at χ = 1 | 0 decided by parity. For C*(ℤ^r) the whole row has χ = 0 (Theorem 6). (v) *Tally.* Of about 95 open cells in a current top-50 list and in the decidability frontier of D. Ganz (Hexagon 2612.00860), 6 lie on χ = 0 or on log K = 0. All six reduce to one of two phenomena: the genus-one/Mordell–Weil layer, or integral points on log Calabi–Yau surfaces. 9 cells are on a χ-type axis but off zero, and the rest carry no χ-type parameter. The wall that recurs far more often is the **order-3 wall** (2 | 3 in left unknowns, products, point-degree, inner dimension, rational rank). That wall belongs to the definability part of the proposal, not to χ.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Closed 2-orbifold groups form exactly three commensurability (and quasi-isometry) classes, indexed by sign χ. So every commensurability- or QI-invariant chart is constant on {χ > 0}, {χ = 0}, {χ < 0} | PROVED (from classical uniformisation; ALREADY KNOWN in substance) |
| 2 | Colour table over one orbifold family: nine charts, all constant on the sign strata; none is coloured (dec, open, undec). The proposed trichotomy holds in no single chart | PROVED MODULO cited results per row |
| 3 | Hypothesis-relative zero law. Rational points on curves / generalised Fermat: open set = {χ ≤ 0} unconditionally (curves; Fermat χ > 0 decidable by Beukers), = {χ = 0} under EM, = ∅ under EM + SF. Integral points: open set = {g ≥ 2} (χ < 0) unconditionally, ∅ under effective Siegel. Over ℂ(t): open only at genus one | PROVED MODULO classical results (Hasse–Minkowski, Baker, Baker–Coates, Beukers, Cassels) and EM/SF as named hypotheses; ℂ(t) row PROVED MODULO effective Mordell over function fields (recall) |
| 4 | Determinantal wall transfer. If T ∈ K³⊗Kⁿ⊗Kⁿ is concise with det ≢ 0 and rank_K T ≤ n + 1, then C_T(K) ≠ ∅. A general-position decomposition inscribes a complete (n+1)-lateral of K-lines in C_T, and conversely the decomposition is recovered from that vertex set by linear algebra. Hence over a number field: GP-rank ≤ n+1 is decidable for n ≤ 2, ≥ MW-rank-positivity hard at n = 3 (earlier package), decidable for n ≥ 4 and smooth C_T relative to an oracle for C_T(K) (so under EM) | PROVED (n ≥ 4 decidability relative to the oracle; n = 3 hardness from an earlier package) |
| 5 | H10 by (unknowns n, degree d) over ℤ and over ℚ: there are n₀, n₁ such that every cell (n, d) with d ≥ 4 and n ≥ n₀ (ℤ) or n ≥ n₁ (ℚ) is undecidable. So undecidable cells exist with log-canonical degree d − n negative, zero and positive. The unconditionally open cells include (2, d ≥ 4) (integral points on plane curves of genus ≥ 3, χ < 0) and (3, 3) (log Calabi–Yau) | PROVED MODULO MRDP, Jones's universal pair (58, 4) (recall), Bhargava–Burungale |
| 6 | Curve-free charts off zero: (a) H-colouring for connected loopless H: χ = 1 ⇒ P; every χ ≤ 0 contains P and NP-complete H. (b) RAAG subgroup membership: each χ ∈ {−1, 0, 1} contains decidable and undecidable groups; F₂ (χ = −1) decidable, F₂×F₂ (χ = +1) undecidable. (c) Braid groups B_n: decidable n ≤ 3, undecidable n ≥ 4, wall at χ(D_n) = −2 | −3. (d) Domino problem on closed 2-orbifold groups: decidable ⇔ χ > 0, so χ = 0 is undecidable, not open. (e) H10 over C*(ℤ^r) = C(T^r): χ(T^r) = 0 on the whole row while the status runs decidable / open / undecidable | PROVED MODULO cited results (Hell–Nešetřil, Mikhailova, Kapovich–Weidmann–Miasnikov, Akimenkov, Berger, Aubrun–Barbieri–Moutot, Cohen, Ganz) |
| 7 | Tally: about 95 open cells; 6 on χ = 0 / log K = 0 (two phenomena); 9 on a χ-type axis but off zero; about 80 with no χ-type parameter. The order-3 wall recurs in at least 6 rows | PROVED (as a count; classifications listed in §7) |
| 8 | The proposed colouring (dec, open, undec) would need a problem undecidable on hyperbolic orbifolds, open on Euclidean ones, decidable on spherical ones. Every known mechanism is either commensurability-invariant (constant on χ ≤ 0 or on χ ≥ 0 jointly) or arithmetic (decidable on χ < 0 under EM) | OBSTRUCTION (heuristic; not a theorem) |

Hypotheses named in this note. **EM**: effective Mordell for curves over ℚ (for example via an effective abc inequality, which has been announced but not established). **SF**: for every elliptic curve E/ℚ, Ш(E)[p^∞] is finite for some prime p. **Effective Siegel**: computable height bounds for integral points on affine curves of genus ≥ 2.

---

## 0. Definitions of χ, family by family

1. **2-orbifolds and weighted projective lines** of genus g with cone points of orders p₁, …, p_t: χ = 2 − 2g − Σ(1 − 1/p_i).
2. **Generalised Fermat** Ax^p + By^q = Cz^r: the orbifold ℙ¹(p, q, r), so χ = 1/p + 1/q + 1/r − 1.
3. **Curves** of genus g: χ = 2 − 2g. **Affine curves** with s places at infinity: χ° = 2 − 2g − s.
4. **Quivers and tensor shapes.** The Euler polynomial q_H(n) = Σ n_v² − Σ_e Π_{v∈e} n_v, taken on balanced shapes (see the earlier package EulerFormLawAuditAndLinearSizeReductionsToThreeTensorSystems). Put χ_H = +, 0, − as q_H is positive, positive semidefinite with a zero, or somewhere negative on ℕ^V ∖ 0. For star quivers 2q(h) = χ of the matching orbifold (EulerFormPhaseLawSignAndZeroSet, Thm 6). For the m-Kronecker form a² + b² − mab: + for m = 1, 0 for m = 2, − for m ≥ 3.
5. **Determinantal curves.** For T ∈ K³⊗Kⁿ⊗Kⁿ write T(x) = x₁T₁ + x₂T₂ + x₃T₃ and C_T = {det T(x) = 0} ⊂ ℙ². When C_T is smooth its genus is (n−1)(n−2)/2, so χ(C_T) = 3n − n²: + for n ≤ 2, 0 for n = 3, − for n ≥ 4.
6. **Hypersurfaces.** For X ⊂ ℙ^N of degree d, ω_X = O_X(d − N − 1). Call X Fano, CY or general type as d < N + 1, d = N + 1 or d > N + 1. For an affine hypersurface in 𝔸ⁿ of degree d with boundary hyperplane D, K + D = (d − n)H, the log-canonical degree d − n.
7. **Graphs and groups.** χ(H) = V − E. For groups of finite homological type, Wall's Euler characteristic. For right-angled Artin groups, χ(A_Γ) = Σ_{cliques σ ⊆ Γ, σ = ∅ allowed} (−1)^{|σ|}.

---

## 1. Why walls fall on the sign changes of χ

**Theorem 1.** Let 𝒪 be a closed (compact, boundaryless) 2-orbifold and Γ = π₁^orb(𝒪).
(a) χ > 0 ⇔ Γ is finite. χ = 0 ⇔ Γ is virtually ℤ². χ < 0 ⇔ Γ contains π₁(Σ₂) with finite index (up to commensurability).
(b) Any two groups in the same stratum are commensurable, and groups in different strata are not even quasi-isometric.
(c) Hence every property of finitely generated groups that is invariant under commensurability, or under quasi-isometry among finitely presented groups, is constant on each of the three strata.

*Proof.* (a) Bad orbifolds (teardrop, spindle with unequal weights) have χ > 0 and finite π₁^orb. Good orbifolds are quotients of S², 𝔼² or ℍ² by a discrete cocompact group acting with quotient 𝒪, according to the sign of χ (Thurston; Scott, *The geometries of 3-manifolds*, recall). Cocompact discrete groups of isometries of S² are finite. Those of 𝔼² are crystallographic, hence virtually ℤ² (Bieberbach). Those of ℍ² are Fuchsian and contain a torsion-free subgroup of finite index (Selberg), which is a closed surface group π₁(Σ_h) with h ≥ 2.
(b) A degree-k cover of Σ₂ has genus k + 1, so π₁(Σ_h) is an index-(h − 1) subgroup of π₁(Σ₂). All finite groups are commensurable with the trivial group, and all virtually-ℤ² groups with ℤ². The three classes are distinct up to quasi-isometry: they are bounded, of quadratic growth, and of exponential growth respectively.
(c) is immediate from (a) and (b). ∎

**Consequence.** In any chart indexed by orbifolds whose problem is a commensurability or QI invariant of π₁^orb, walls can sit only at the sign changes of χ. Such a chart realises at most three colours, one for each sign. That a wall "appears at χ = 0" in such a chart is a fact about the index set, not about the problem. Of the proposal's assertion, only the colouring can carry content. This is the selection-bias mechanism, made precise.

---

## 2. Nine charts over one orbifold family: the colours

| Chart | χ > 0 | χ = 0 | χ < 0 | Source |
|---|---|---|---|---|
| C1. Representation type of coh 𝕏 | tame domestic | tame tubular | wild | Geigle–Lenzing; Lenzing arXiv 1612.02960 |
| C2. Th(Λ-Mod), Λ concealed canonical | decidable | decidable | undecidable | Gregory arXiv 1603.03284, Cor. 9.3 |
| C3. Th of modules over star quiver S_{g;p} | decidable | decidable | undecidable | Prest, Geisler; Prest 1996; Baur |
| C4. ℂ[Γ]-modules | finite | not tame | not tame | EulerFormPhaseLawSignAndZeroSet, Prop. 7.1 |
| C5. Domino problem on Γ | decidable | undecidable | undecidable | finite groups; Berger (ℤ²); Aubrun–Barbieri–Moutot arXiv 1811.08420; QI-invariance (Cohen) |
| C6. Growth / amenability of Γ | finite | polynomial, amenable | exponential, non-amenable | Theorem 1 |
| C7. Rational points: finiteness | none or ∞ | Mordell–Weil | finite | Faltings; Darmon–Granville; Beukers |
| C8. Rational points: decidability, unconditional | decidable | open | open | Theorem 3 |
| C9. Rational points: decidability under EM | decidable | open | decidable | Theorem 3; Darmon–Granville + abc |

For C8 and C9 the rows are the generalised Fermat family over the orbifold ℙ¹(p,q,r), and the curve family via χ = 2 − 2g.

**Theorem 2.** (a) Every row is constant on each sign stratum. (b) No row has the colouring (decidable or finite, open, undecidable or wild). (c) The colourings that occur are (dec, dec, undec), (dec, undec, undec), (fin, ¬tame, ¬tame), (dec, open, open), (dec, open, dec), and the three-phase geometric rows C1, C6, C7.

*Proof.* Each entry is the cited theorem. For C5: the domino problem is decidable on finite groups (finite search) and undecidable on ℤ² (Berger). Among finitely presented groups its decidability is a quasi-isometry invariant (D. B. Cohen, *The large scale geometry of strongly aperiodic subshifts of finite type*, Adv. Math. 2017, recall), so it is undecidable on every virtually-ℤ² group. For χ < 0 use Aubrun–Barbieri–Moutot (surface groups of genus ≥ 2) and QI invariance. (b) and (c) are read off the table. ∎

**Reading.** Rows C2 and C3 match the proposal's outer colours (χ < 0 undecidable, χ > 0 decidable), but their χ = 0 column is *decidable*, not open. Row C9 has χ = 0 open, but its χ < 0 column is *decidable*. Row C5 puts χ = 0 with χ < 0. The proposed trichotomy therefore glues the outer columns of C2 onto the middle column of C9. As one statement about one chart it is false in every family examined.

---

## 3. The arithmetic zero law is relative to the hypotheses assumed

**Theorem 3.** Over ℚ:
(a) *Rational points on curves.* Genus 0 is decidable (Hasse–Minkowski for conics). Genus 1 is decidable under SF and is Turing-equivalent to computing Mordell–Weil ranks unconditionally (D. Ganz, Hexagon 2612.00860, Thm 3.3). Genus ≥ 2 is decidable under EM. So the open set is {χ ≤ 0} with no hypothesis, {χ = 0} under EM alone, {χ < 0} under SF alone, and ∅ under EM + SF.
(b) *Generalised Fermat* (primitive solutions, input A, B, C). χ > 0: decidable (Beukers 1998: finitely many parametrisations, recall). χ = 0: the instances are rational-point problems on genus-one curves, decidable under SF. χ < 0: decidable under effective abc (EulerFormPhaseLawSignAndZeroSet, Thm 8(a)), and unconditionally open.
(c) *Integral points on affine curves* (g, s). Decidable unconditionally for g = 0 (Baker; Pell-type for s ≤ 2) and g = 1 (Baker–Coates). Decidable for g ≥ 2 under effective Siegel. So the unconditional open set is {g ≥ 2} = {χ(compact) < 0}, which is off zero.
(d) *Over ℂ(t).* Genus 0 always has points (Tsen). For non-isotrivial curves of genus ≥ 2, heights of ℂ(t)-points are effectively bounded (Szpiro, Kim, recall). Isotrivial ones are handled by de Franchis finiteness, recall. Either way a bounded search over ℚ̄-algebraic parameter spaces decides. Genus one is decidable on the loci listed in the repository package UnconditionalGenusOneDecidabilityOverCt and in general is Turing-equivalent to a c.e. set of Picard-number bounds. So over ℂ(t) the open set is contained in genus one with no arithmetic hypothesis.

*Proof of the SF clause in (a).* Let C be a locally soluble genus-one curve and E its Jacobian. If C(ℚ) = ∅ then its class ξ ∈ Ш(E) is nonzero, of order dividing the period n of C. Run in parallel a search for points of C and p^k-descents on E for the primes p | n. If Ш(E)[p^∞] is finite for each p | n, the Cassels–Tate pairing is nondegenerate on the p-primary parts. So a nonzero ξ is detected by a finite descent (the classical argument, recall), and one of the two searches halts. Theorem 3.5 of 2612.00860 gives the same conclusion with a single prime for the rank computation. ∎

**What survives of "χ = 0 open".** The statement *"under EM and nothing more, the undecided set of the curve and Fermat charts over ℚ is exactly χ = 0"* is true (the "exactly" is about the present state of knowledge, as with any open-set statement). It describes which two conjectural tools are available, height bounds on χ < 0 and descent on χ = 0. It is not a decidability wall: undecidability on χ = 0 would refute SF (2612.00860, Thm 3.5(c)), so no proof of undecidability there is in prospect.

---

## 4. A tensor-native chart where the wall reappears: rank n + 1 of n×n×3 tensors

Let K be a field and T ∈ K³⊗Kⁿ⊗Kⁿ concise with det T(x) ≢ 0. A decomposition T = Σ_{i=1}^{n+1} c_i ⊗ a_i ⊗ b_i gives T(x) = A·diag(c_i(x))·Bᵀ with A = [a_i], B = [b_i] ∈ K^{n×(n+1)}. Call it **general position (GP)** if every n of the a_i, and every n of the b_i, are linearly independent, and the lines ℓ_i = {c_i = 0} ⊂ ℙ² are distinct with no three concurrent. Write p_ij = ℓ_i ∩ ℓ_j.

**Theorem 4.**
(a) If rank_K T ≤ n + 1 then C_T(K) ≠ ∅.
(b) For a GP decomposition, every vertex p_ij is a K-point of C_T, and C_T ∩ ℓ_i = {p_ij : j ≠ i} as a divisor. So C_T is inscribed in a complete (n+1)-lateral of K-lines, and its hyperplane class satisfies H|_{C_T} ~ Σ_{j≠i} p_ij for every i.
(c) Conversely, given T and the vertex set {p_ij} of a complete (n+1)-lateral with K-rational vertices, whether T has a GP decomposition with these lines is decidable by linear algebra over K.
(d) Over a number field K, write GP-rank ≤ n+1 for "T has a GP decomposition of length n + 1". It is decidable for n ≤ 2. For n = 3 with C_T smooth, rank ≤ 4 is at least as hard as Mordell–Weil rank positivity (earlier package RankFourCubicTensorsAndMordellWeilGroups). For n ≥ 4 with C_T smooth, it is decidable relative to an oracle listing the finite set C_T(K), hence decidable under EM.

*Proof.* (a) With fewer than n terms, T(x) has rank < n and det ≡ 0, which is excluded. With exactly n terms, det T(x) = det A·det B·Π c_i(x), so C_T is a union of K-lines and has K-points. So assume exactly n + 1 terms. Conciseness in the first factor gives three independent c_i, say c_i and c_j non-proportional. By Cauchy–Binet, det T(x) = Σ_{|S|=n} det A_S det B_S Π_{k∈S} c_k(x), and each n-subset S of {1, …, n+1} omits only one index, so it contains i or j. Hence det T(p_ij) = 0, and p_ij is K-rational.
(b) On ℓ_i only S = [n+1]∖{i} survives: det T|_{ℓ_i} = det A_S det B_S Π_{j≠i} c_j. The coefficient is nonzero by GP. The c_j (j ≠ i) restrict to ℓ_i with distinct zeros p_ij, because no three lines are concurrent. So C_T·ℓ_i = Σ_{j≠i} p_ij, of degree n, as Bézout requires.
(c) T(p_ij) = Σ_{k≠i,j} c_k(p_ij) a_k b_kᵀ with all c_k(p_ij) ≠ 0 (no three concurrent). By GP its column space is V_ij = span{a_k : k ≠ i, j}. Claim: for n ≥ 2, ∩_{{i,j} ∌ k} V_ij = K·a_k. Indeed, take the other n vectors a_m (m ≠ k) as a basis, so a_k = Σ λ_m a_m with every λ_m ≠ 0 by GP. Then v = Σ v_m a_m lies in V_ij iff (v_i, v_j) is proportional to (λ_i, λ_j), and imposing this for every pair forces v ∈ K·a_k. Likewise row spaces give K·b_k, and the lines give c_k up to scalars. So T = Σ μ_k c_k ⊗ a_k ⊗ b_k with unknown μ_k ∈ K, a linear system. Hence, given the vertex set (and T), the a_k, b_k, c_k are computed up to scalars and existence is a linear-algebra test.
(d) n ≤ 2: rank ≤ 3 is decidable over number fields, and this is already in the repository (TensorRankOverFunctionFieldsOfPositiveCharacteristic, Thm 4(a)). n ≥ 4: C_T has genus ≥ 3, so C_T(K) is finite (Faltings). Given the list, there are finitely many candidate (n+1)-laterals, each tested by (c). ∎

**What this shows.** In a chart whose statement mentions no curve, the decidability colouring is (dec, ≥ MW-hard, dec under EM) on n ≤ 2, n = 3, n ≥ 4. This is exactly the curve chart C9 pulled back along T ↦ C_T, with χ(C_T) = 3n − n². So the zero law does surface in a tensor-native question, but only because the tensor carries a curve as an invariant (the determinantal representation, Beauville–Vinnikov). This is a genuine positive instance; it is also the clearest evidence that the wall is inherited from curves, not intrinsic to tensors. Note also that the 3-slice Kronecker form puts the whole chart in its wild phase (χ_Kron < 0): the tensor's own Euler form and the curve's χ disagree on where the n = 3 cell sits.

Prior art. For n = 3 this is the earlier package (and in substance Bhargava–Ho, Ishitsuka). For general n we did not find the inscribed-(n+1)-lateral statement in a limited literature search. It is elementary and may well be known.

---

## 5. Charts with no curve: undecidable cells on every side of K = 0

**Theorem 5.** Let H10_ℤ(n, d) be the problem of deciding integer solvability of one polynomial in n unknowns of total degree ≤ d. Define H10_ℚ(n, d) likewise.
(a) There is n₀ (one may take n₀ = 58, recall) such that H10_ℤ(n, d) is undecidable for all n ≥ n₀ and d ≥ 4.
(b) There is n₁ such that H10_ℚ(n, d) is undecidable for all n ≥ n₁ and d ≥ 4.
(c) Hence undecidable cells occur with log-canonical degree d − n < 0 (log Fano), = 0 (log CY) and > 0 (log general type).

*Proof.* (a) Jones's universal pair (58, 4) gives one undecidable cell (recall). Dummy unknowns give n ≥ 58. To raise the degree, replace P by P·(2x₁ + 1)^j, which has the same integer zeros because 2x₁ + 1 ≠ 0 on ℤ; this gives every degree 4 + j. Every d ≥ 4 is reached.
(b) Let φ(t, u₁, …, u_m) be a Bhargava–Burungale existential definition of ℤ in ℚ, with m fixed. Substitute it for each of the 58 unknowns of the universal equation and combine the system into one equation as a sum of squares. Skolem's reduction (new unknowns for products) brings the degree to ≤ 4 at the cost of a fixed number of extra unknowns. This gives one undecidable cell (n₁, 4) over ℚ. Pad unknowns as before. For the degree, multiply by (x₁² + 1)^a (x₁³ − 2)^b, which has no rational zeros; 2a + 3b covers every integer ≥ 2.
(c) Take d = 4 < n, d = n, and d > n. ∎

Monotonicity of universal pairs is folklore (Jones). The point here is only the reading against χ: undecidability in the (n, d) chart is upward-closed and crosses every sign of the canonical class. The *open* cells of this chart include (n, d) = (2, d ≥ 4): integral points on plane curves of genus up to (d−1)(d−2)/2 ≥ 3, open without effective Siegel. These are off zero, at χ < 0. They also include (3, 3), one cubic in three unknowns (sums of three cubes, Ganz 2612.00860 BLIN₃), whose generic member is an affine cubic surface with a plane cubic at infinity, so K + D = 0: on the log-CY wall.

**Smooth projective hypersurfaces.** Under the same hypotheses the decidable region is d ≤ 2, plus forms with many variables relative to the degree (Birch; Heath-Brown for cubics in ≥ 10 variables). The open region contains Fano cases (cubic surfaces and cubic forms in 4 to 9 variables; decidable under Colliot-Thélène's conjecture with Kresch–Tschinkel), CY cases (plane cubics, quartic K3 surfaces) and general type cases (plane curves of degree ≥ 4, surfaces). So the open/decidable boundary is not K = 0 (as noted in EulerFormPhaseLawSignAndZeroSet §9 F5).

---

## 6. Curve-free charts: the frontier is off χ = 0

**Theorem 6.**
(a) *H-colouring* (connected, loopless H). χ(H) = V − E = 1 − b₁. If χ = 1, H is a tree, so bipartite and in P. For every c ≤ 0 there are H in P and NP-complete H with χ(H) = c: K_{2,m} (bipartite, χ = 2 − m) and K_{2,m} plus the edge joining its two left vertices (contains a triangle, χ = 1 − m). The dichotomy is bipartiteness (Hell–Nešetřil), which is not a function of χ.
(b) *Subgroup membership in RAAGs.* F₂ (χ = −1), ℤ × F₂ (χ = 0) and the trivial group (χ = 1) are decidable. F₂³ (χ = −1), ℤ × F₂² (χ = 0) and F₂ × F₂ (χ = 1) are undecidable. So decidability is not a function of χ; in fact F₂ and F₂ × F₂ take opposite colours from the proposal.
(c) *Braid groups.* B_n has decidable subgroup membership for n ≤ 3 and undecidable for n ≥ 4. With B_n the mapping class group of the n-punctured disc D_n, χ(D_n) = 1 − n, the wall is χ = −2 | −3.
(d) *Domino problem on closed 2-orbifold groups*: decidable ⇔ χ > 0 (row C5).
(e) *H10 over C*(ℤ^r) = C(T^r, ℂ)* (named constants as in 2612.00860 §7): decidable for r = 1, undecidable for r ≥ 4, open for r ∈ {2, 3}, while χ(T^r) = 0 for every r.

*Proof.* (a) Euler characteristics are counted directly. Hell–Nešetřil: H-colouring is in P if H is bipartite and NP-complete otherwise (loopless). (b) Wall's χ is multiplicative, χ(ℤ) = 0, χ(F₂) = −1. F₂ × F₂ has undecidable membership (Mikhailova 1958), which passes to every group containing it, so the same holds for F₂³ and ℤ × F₂². Free groups are decidable (Stallings folding), and so is ℤ × F₂ (a RAAG on a chordal graph, Kapovich–Weidmann–Miasnikov, recall). (c) B₃ = A(A₂) is a coherent Artin group, with decidable membership. B₄ = A(A₃) contains F₂ × F₂ (Akimenkov, recall; also the repository's Artin membership packages), and B_n ⊇ B₄ for n ≥ 4. (d) Theorem 2. (e) The threshold table of 2612.00860 §13.1. ∎

---

## 7. Tally of open cells against χ = 0

**Sources.** (i) The ten open problems and the open-gap column of the threshold table in D. Ganz, Hexagon 2612.00860, §13. (ii) The open questions stated in the 50 packages of a current top-50 list of this repository (each package fetched and read for its open-question sections).

Classification: **ON** means the open cell's known residual is genus one (χ = 0) or integral points on a log Calabi–Yau variety (K + D = 0). **OFF** means the cell lies on an axis carrying a χ-type invariant, but the open part is at χ ≠ 0. **N/A** means no χ-type parameter is in play (complexity exponents, dimensions, characteristics, combinatorial thresholds).

**Decidability frontier (2612.00860).**

| Cell | Class | Reason |
|---|---|---|
| QS(4), core (α) | ON | cones over genus-one quartics; ≡ RANK |
| QS(4), core (γ) (Problem 1) | ON | integral points off a hyperplane on quartic del Pezzo surfaces: K + D = 0 |
| QS(4), core (β) | OFF | effective Siegel, genus 2–5 (χ < 0) |
| H₃ / R₃ (Problem 2) | ON | rank positivity of y² = x(x−A)(x−B) |
| BLIN₃ (Problem 2) | ON | sums of three cubes: log CY cubic surfaces |
| QS(v) 5 ≤ v ≤ v_und; H_n 4 ≤ n ≤ 108; BLIN_r 4 ≤ r ≤ 11 | N/A | threshold not located; no known residual |
| H10(O(ℂ); z) (Problem 3) | N/A | complex dimension 1 | 2 wall |
| H10(ℂ(t); t) (Problem 4) | partial ON | the genus-one layer is equivalent to Picard bounds; the general case is not localised |
| d_fib(ℂ[z]) ∈ [2, 11] (Problem 4) | N/A | fibre-dimension wall |
| incidence (κ, λ) = (3, 3) (Problem 5) | N/A | order-3 (concurrence) wall |
| projective isomorphism (Problem 6) | N/A | dimension (curves decidable in every genus) |
| non-simply-connected immersions (Problem 7) | N/A | topological threshold |
| H10(𝔽_p[[t]]; t), plain H10(𝔽_p(t)) (Problem 8) | N/A | characteristic / language |
| matrix completion, inner dimension 2 (Problem 9) | N/A | order-3 wall (2 | 3) |
| tropical / Boolean semirings (Problem 10) | N/A | — |
| C*(ℤ^r), r ∈ {2, 3} | OFF (degenerate) | χ(T^r) = 0 on the whole row; the wall is dimension |

**Top-50 open cells** (about 80 questions over 50 packages; 18 packages state none):
- ON (2): integer QS(4)/QS(5) (genus-one core, del Pezzo core); one cubic in three unknowns (log CY).
- Closed via genus one (1): the smallest format with a rational tensor-rank Hasse failure, which the earlier package settled at 3×3×3 by a genus-one determinantal cubic.
- OFF (7): Fano-range hypersurfaces 4 ≤ d < N for non-reducedness in K₀(Var) (K < 0); the reducedness range Σd_j ≤ N − 1 for schemes of lines (Fano index); the surface case of universal isomorphism of smooth projective varieties (all Kodaira dimensions); effective-Siegel core of QS(4) (χ < 0); the dimension window 8–17, 19 for strongly inflexible manifolds; tilings in d ≥ 3; heap number in invariant games.
- N/A (about 70): tensor complexity exponents and hardness (border subrank, analytic rank, partition rank, average-case TI, generic border subrank), coding rates, Shannon capacities, inequality constants, group rigidity thresholds, Beatty fragments, Witt vectors, entire functions, Frankl heights, formalisation items.

**Totals.** Of about 95 open cells: **6 ON** (plus one partial and one already closed through genus one), **9 OFF**, **about 80 N/A**. The six ON cells are two phenomena: the genus-one layer, which 2612.00860 Thm 3.3 makes Turing-equivalent to computing Mordell–Weil ranks, and integral points on log-CY surfaces. Counted by phenomenon, the χ = 0 wall accounts for 2 of the open mechanisms.

**The wall that does recur: order 3.** Decidable | open-or-undecidable at 2 | 3 occurs in: left unknowns BLIN (2 | 3); product equations H (2 | 3); incidence point-degree (2 | 3); inner dimension of integer matrix completion (2 | 3); rational rank of pairing values (≤ 1 in P, 2 NP-complete, ≥ 3 c.e.-complete); tensor order for isomorphism complexity (matrices | 3-tensors). This is the "one existential block per tensor leg beyond two" wall of the definability part of the proposal. It is supported far more often than χ = 0. Where both occur (BLIN₃, H₃), the χ = 0 core sits *inside* the order-3 cell, at Kronecker χ < 0.

---

## 8. What is false, what is known, what is new

**False.**
- "χ < 0 wild or undecidable, χ > 0 finite or decidable, χ = 0 open" as a statement about one chart: no chart in §2 has this colouring.
- "The undecided arithmetic boundary is χ = 0", unconditionally: the open set is χ ≤ 0 for rational points and χ < 0 for integral points.
- Any zero law for H10 by (unknowns, degree) or for smooth hypersurfaces (Theorem 5).
- The H-colouring, RAAG and braid charts (Theorem 6).

**Already known.** Theorem 1 (uniformisation and commensurability, classical); the χ ≥ 0 / χ < 0 module-theory chart (Gregory, Prest, Geisler); the domino row (Berger; Aubrun–Barbieri–Moutot; Cohen); the curve rows (classical, and Ganz 2612.00860 for the unconditional genus-one equivalence and the SF ladder); monotonicity of universal pairs (Jones); Theorem 4 for n = 3 (earlier package; Bhargava–Ho, Ishitsuka).

**Plausibly new, modest.** Theorem 4 for general n (inscribed laterals; decidability relative to a point oracle for n ≥ 4). The colour table with the impossibility of the proposed colouring. The hypothesis-relative formulation (Theorem 3). The explicit inversions of Theorem 6(b),(c). The tally.

## 9. Open questions

1. Is there any natural problem on closed 2-orbifold groups or curves with colouring (decidable, open, undecidable)? Theorem 1 forces such a problem to be non-invariant under commensurability.
2. Non-GP decompositions in Theorem 4: is rank_ℚ ≤ n + 1 decidable for n ≥ 4 and smooth C_T under EM without general position? Is rank_ℚ ≤ n + 1 at n = 3 Turing-equivalent to RANK?
3. Is H10_ℤ undecidable when restricted to polynomials whose zero loci are smooth with log-Fano compactification? (Theorem 5 uses singular members.)
4. Over ℂ(t), is the genus-one layer decidable outright (equivalently, are the relevant Picard-number bounds computable), which would make ℂ(t) a field with no open cells on curves?
5. Prest's conjecture (tame ⇔ decidable theory of modules) for non-hereditary algebras.

## Credits

W. Thurston; P. Scott; L. Bieberbach; A. Selberg. W. Geigle and H. Lenzing; H. Lenzing (arXiv 1612.02960); L. Gregory (arXiv 1603.03284); M. Prest; G. Geisler; W. Baur. R. Berger; N. Aubrun, S. Barbieri and E. Moutot (arXiv 1811.08420); D. B. Cohen; A. Ballier and M. Stein. P. Hell and J. Nešetřil. K. A. Mikhailova; J. Stallings; I. Kapovich, R. Weidmann and A. Miasnikov; I. Akimenkov. G. Faltings; H. Darmon and A. Granville; F. Beukers; N. Elkies; A. Baker; A. Baker and J. Coates; J. W. S. Cassels; L. Szpiro; M. Kim; C. Tsen. J. P. Jones; Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam; T. Skolem; M. Bhargava and A. Burungale (arXiv 2611.16130). B. J. Birch; D. R. Heath-Brown; J.-L. Colliot-Thélène; A. Kresch and Yu. Tschinkel. A. Beauville and V. Vinnikov (determinantal representations); M. Bhargava and W. Ho (arXiv 1306.4424); Y. Ishitsuka (arXiv 1512.05167). D. Ganz, Hexagon 2612.00860 and 2612.03193. Effective abc and effective Mordell are announced or conjectural inputs, named wherever used.
