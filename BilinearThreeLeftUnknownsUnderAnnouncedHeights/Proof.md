# BLIN_3 and H_3 under the announced effective Mordell and Lang–Vojta statements

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, December 2026, alpo.ge/statements_only.tar.gz).

## 0. Inputs

**Announced (read literally; see the companion packages TwoUnknownEquationsAndMordellWeilRanks §0 and PointsOffSpecialSubvarietiesDecidable §0 for the full Lean reading).**

- EffectiveMordell.lean / `Plane`: an explicit height bound, uniform over number fields, for **every** K-point of an absolutely irreducible plane curve of geometric genus ≥ 2.
- BombieriLangHeights.lean / `LogarithmicHeights.Special`: let y ∈ F^{M+1} with y_0 = 1 and boundary forms B_j, with everything g-bounded. Then either
  - h(y) ≤ G(g) · count_B(y) + G(g + [F:Q])(1 + log|disc F|), where count_B sums log N𝔭 over the primes where y reduces into {B = 0}; or
  - y lies on a positive-dimensional site X of size ≤ G(g), contained in every g-bounded hypersurface through y, that is not of log general type with respect to {B = 0}.
  - Here G(g) = ack(21, g + 5).

**Project inputs (package BilinearThreeLeftUnknowns; quoted, not re-derived).**

- *CURVE.* Input: a Q-irreducible curve Γ ⊂ P² with normalisation Γ̃; a finite set F ⊂ Γ̃(Q); a finite set of primes S; for ℓ ∈ S a set U_ℓ ⊂ Γ̃(Q_ℓ) that is a finite union of balls minus a finite set; a reduced Galois-stable divisor E⁺ on Γ̃. Question: is there Q̃ ∈ Γ̃(Q) ∖ F with Q̃ ∈ U_ℓ for ℓ ∈ S, and Q̃ (S, E⁺)-integral, i.e. not meeting the closure of E⁺ modulo any ℓ ∉ S?
- Earlier status of CURVE:
  - genus 0: decidable;
  - genus 1 with E⁺ ≠ ∅: decidable;
  - genus 1 with E⁺ = ∅: conditional on Stoll's Main Conjecture;
  - genus ≥ 2: conditional on Stoll's Main Conjecture, with one residual case (a rank-drop point f ∈ F inside the compact set K) needing computable C(Q).
- *LOGRAT.* Input: an explicit iterated blow-up X → P² over Q, a reduced divisor 𝔅 ⊂ X, a finite S, definable clopen U_ℓ (ℓ ∈ S), and a curve Y ⊂ X. Question: is there P ∈ X(Q) ∖ Y with P ∈ Π U_ℓ that is S-integral with respect to 𝔅?
- *Theorem 9 of that package:* BLIN_3 ≤_T LOGRAT ⊕ CURVE, uniformly.

## 1. CURVE relative to ranks (CONDITIONAL on `Plane` for genus ≥ 2)

**Theorem 1.** CURVE ≤_T RANK(Q). The genus-0 and genus-1 parts hold unconditionally relative to RANK(Q); the genus ≥ 2 part is CONDITIONAL on EffectiveMordell.lean / `Plane`.

*Proof by genus of Γ̃.*

**Genus 0, and genus 1 with E⁺ ≠ ∅.** Decidable outright (earlier package, R2: Baker–Coates, Coates, Thue–Mahler, Bugeaud).

**Genus 1, E⁺ = ∅.** The question is whether some Q̃ ∈ Γ̃(Q) ∖ F lies in ∩_{ℓ∈S} U_ℓ.

1. Decide Γ̃(Q) ≠ ∅ by G1(Q) ≤_T RANK(Q) (companion package TwoUnknownEquationsAndMordellWeilRanks, Theorem 2; unconditional relative to RANK). If it is empty, answer no.
2. Otherwise find O ∈ Γ̃(Q) by search, identify (Γ̃, O) ≅ E, and compute generators of E(Q) (MW ≤_T RANK).
3. For each ℓ ∈ S: U_ℓ is a finite union of balls minus a finite set. A ball is compact open in E(Q_ℓ). The subgroups E_k(Q_ℓ) (k-th level of the formal-group filtration) form a basis of open neighbourhoods of O. So each ball is a finite union of cosets of E_k(Q_ℓ) for a computable k, read off from the radius in a local parameter.
4. The image of E(Q) in the finite group Π_{ℓ∈S} E(Q_ℓ)/E_{k_ℓ}(Q_ℓ) is computed from the generators. The preimage of the allowed residue set is a finite union of cosets c_i + Λ of a finite-index subgroup Λ ≤ E(Q).
5. Remove the finitely many excluded points (F and the points removed from the U_ℓ). If rank E(Q) > 0, each nonempty coset is infinite and survives. If the rank is 0, everything is a finite explicit list. So the question is decided.

**Genus ≥ 2.** Take a plane model of Γ̃ over Q (for instance Γ itself). By `Plane`, every affine Q-point of the model has explicitly bounded height, so the affine Q-points are computable. The finitely many places over singular points and at infinity are computed with their fields of definition, which recovers Γ̃(Q) completely. Then check each point against F, the U_ℓ (membership in a finite union of balls) and (S, E⁺)-integrality (a finite resultant computation at the primes dividing the relevant resultants). This also settles the residual case of the earlier package: once Γ̃(Q) is known, nothing needs to be isolated. □

**Comparison with the earlier hypothesis.** Stoll's Main Conjecture in genus 1 is equivalent to the triviality of the divisible part of Sha(E/Q), which implies that ranks are computable. So Result 2 strictly weakens the hypothesis needed in genus 1. In genus ≥ 2 the earlier route needed Stoll's Main Conjecture and computable C(Q); the announcement supplies the second, and that alone suffices.

## 2. LOGRAT in log general type (CONDITIONAL on `LogarithmicHeights.Special`)

**Theorem 2.** Restricted to instances in which U := X ∖ 𝔅 has log Kodaira dimension 2, LOGRAT ≤_T CURVE. In the exceptional curves only the case "complete genus-one curve inside U" needs RANK(Q).

*Proof.*

1. **Embedding.** Compute a very ample line bundle on X and a projective embedding X ⊂ P^M. Compute forms B_1, …, B_r of one degree e with X ∩ {B = 0} = 𝔅 set-theoretically. By spreading out (as in the earlier package, R1 Step 3), there is a finite computable set S' ⊇ S of primes outside which the closure of X in P^M_Z, the closure of 𝔅, and the model used to define S-integrality agree.
2. **Bounded points.** For P ∈ X(Q) S-integral with respect to 𝔅, write P with some coordinate P_b ≠ 0, reorder so that b = 0, and set y = P/P_0. P ∉ 𝔅, so some B_j(y) ≠ 0. At ℓ ∉ S', y does not reduce into {B = 0}, so count_B(y) ≤ Σ_{ℓ∈S'} log ℓ. Choose g bounding M, r, e and all equations of X and the B_j.
   - Either h(y) ≤ G(g) Σ_{ℓ∈S'} log ℓ + G(g + 1): finitely many points, each tested directly (membership in U_ℓ is definable, hence decidable; S-integrality and P ∉ Y are finite checks).
3. **Exceptional sites.** Otherwise y lies on a site X' ⊆ X of size ≤ G(g), positive-dimensional, not of log general type with respect to {B = 0}.
   - Since κ̄(U) = 2, X' ≠ X, so X' is a curve. Its geometric components have normalisation C with n points over 𝔅 and 2g(C) − 2 + n ≤ 0. That is, (g, n) ∈ {(0, 0), (0, 1), (0, 2), (1, 0)}.
   - By Lemma 1 of the companion package PointsOffSpecialSubvarietiesDecidable, the candidate curves X' ⊆ X are finitely many and computable.
4. **Reduction to CURVE.** On each candidate curve the original question restricted to X' is a CURVE instance:
   - the normalisation C of X';
   - E⁺ := the preimage of 𝔅;
   - local conditions pulled back from the U_ℓ (definable compact open subsets of C(Q_ℓ), hence finite unions of balls);
   - F := the finitely many points of C over Y ∩ X' and over the singularities of X' (if X' ⊆ Y, drop X').
5. **Which CURVE cases occur.** Genus 0 is decidable. Genus 1 with n = 0 is the E⁺ = ∅ case, which is ≤_T RANK(Q) by Theorem 1. Genus ≥ 2 never occurs here. □

**Corollary 3.** CONDITIONAL on EffectiveMordell.lean / `Plane` and BombieriLangHeights.lean / `LogarithmicHeights.Special`:

BLIN_3 ≤_T LOGRAT_{κ̄ ≤ 1} ⊕ RANK(Q).

Precisely: in Theorem 9(a) of BilinearThreeLeftUnknowns, the CURVE queries go to Theorem 1, the κ̄ = 2 LOGRAT queries go to Theorem 2, and only κ̄ ≤ 1 LOGRAT queries remain. Splitting the queries requires computing κ̄(U) of the explicit log surface. This is a finite computation for each log plurigenus, but we did not check that an explicit bound on the m needed is available for log surfaces. Without it the corollary is a promise statement on κ̄.

**The core that remains.** κ̄ ∈ {0, 1}:
- x³ + y³ + z³ = k: an affine cubic surface whose boundary is a smooth plane cubic, so K + D ∼ 0 and κ̄ = 0;
- Markoff-type surfaces (log Calabi–Yau, decidable by Vieta descent);
- blow-up strata with W_full ≠ ∅;
- κ̄ = −∞ as handled in the earlier package.

The announced statements are vacuous on all of these: through every integral point passes the whole surface, which is itself a non-log-general-type site of bounded size.

## 3. H_3 and the product thresholds (comparison; KILLED as a target)

In packages ThreeProductSystemsStrata and ThreeProductGenusOneCurves, every possible source of hardness in H_3 is an exact-rank-2 instance: two quadratic equations whose quadratic parts lie in the span of three products, in at most 6 unknowns. Classify the affine solution varieties V by dimension. Write V̄ for the closure in P^n and D for the hyperplane at infinity; for a complete intersection of two quadrics of dimension n − 2, adjunction gives K_V̄ = O(−n − 1 + 4) = O(3 − n).

- **dim V = 1 (n = 3).** A genus-one quartic space curve, or a degeneration of genus 0, with points at infinity. Integral points are decidable unconditionally (Baker–Coates). The announcement adds nothing.
- **dim V = 2 (n = 4).** V̄ is a quartic del Pezzo surface, D a hyperplane section, so K_V̄ + D = O(−1) + O(1) = 0 and κ̄(V) = 0 when V̄ is normal with D reduced. Degenerate members are cones or reducible, hence ruled (κ̄ = −∞).
- **dim V ≥ 3 (n = 5, 6).** K_V̄ + D = O(4 − n) < 0: log Fano, κ̄ = −∞.
- **Product × Pell** (pq = L(r, t), r² − d t² = u p + v q + w). The fibration q = κ has conic fibres with two points at infinity, i.e. G_m-twists. Every integral point lies on such a fibre, and κ̄ ≤ 1. The integral points are Zariski dense (ThreeProductSystemsStrata, Prop. 7), which, by the announced Lang–Vojta statement itself, is only possible because V is not of log general type. This is a consistency check.
- **Split rank-4 quadric strata** (pq = ψ_1, rt − uv = ψ_2). Again intersections of two quadrics: κ̄ ≤ 0.

So no stratum of H_3 contains a positive-dimensional log-general-type piece. The announced statements give no new decidable stratum, and m* ≥ 4 is not reached. H_3 is unchanged.

**Thresholds.** The bounds 3 ≤ m* ≤ 99 (upper bound conditional on Sun's preprint), the counts 107 and 214, and the 11-unknown bound (Sun 2021) all rest on universal constructions through Pell tori and products of quadrics. By Corollary 3″ of the companion package PointsOffSpecialSubvarietiesDecidable, any undecidable family must have infinitely many fibres with log-special subvarieties of dimension ≥ 2. Those constructions have them in every fibre, so there is no conflict. Conversely, a hypothetical announced bound that decided H_n for some n ≥ 99 would contradict the (conditional) undecidability. No announced statement has that shape, because each excuses exactly the log-special subvarieties.

## 4. Self-check (adversarial)

- *Effectivity.* `Plane` and `LogarithmicHeights.Special` give closed-form bounds. Lemma 1 enumeration is finite. All checks at bounded height are finite.
- *Integral versus rational.* CURVE mixes the two: rational points of Γ̃ with integrality along E⁺. For E⁺ = ∅ it is pure rational points, which is why RANK appears; for E⁺ ≠ ∅ Baker's method applies.
- *Projective versus affine.* LOGRAT points are projective. The Lean statement fixes y_0 = 1; we cover X by the M + 1 coordinate charts, reordering coordinates, which the statement allows since it quantifies over all coordinate tuples.
- *Boundary agreement.* The Lean count uses the projective model given by the forms B. The project's S-integrality uses the blow-up model. They agree outside the computable S', and S' is absorbed into the count bound.
- *Weakest steps.* The computability of κ̄ for the split in Corollary 3, and the degenerate members in §3.

## References

Alpöge and coauthor, announced statements, December 2026. A. Baker, J. Coates (1970). Y. Bugeaud, K. Győry (1996). M. Stoll, *Finite descent obstructions and rational points on curves*, Algebra Number Theory 2007. S. Siksek (1995). A. Ghosh, P. Sarnak, *Integral points on Markoff type cubic surfaces*, Invent. Math. 2022. D. Loughran, V. Mitankin (2021). J.-L. Colliot-Thélène, O. Wittenberg, Amer. J. Math. 2012. A. Booker, A. Sutherland (2021). Z.-W. Sun, Sci. China Math. 2021.
