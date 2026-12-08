# QS(4) and its three cores on the concurrence-degree map, and the QS(v) decidability dichotomy

Status: written proof, not independently audited. Informal mathematics. This package proves no new decidability of the three cores; it **locates** QS(4), QS(v) and the three cores Γ, Σ, Δ inside the concurrence-degree filtration of the master theorem (`ConcurrenceDegreeMasterTheorem`, aa09927/f85aaa9) and extracts a structural dichotomy for the QS(v) hierarchy. Every conditional hypothesis is named. Nothing here is Lean.

## 0. Inputs (used as cited)

- (QS4) `QuadraticSystemsInFourUnknownsThreeHardCores`, commit 3fac23e (repo Dugongue/MathProofs): QS(4) ≤_tt (Γ) ⊕ (Σ) ⊕ (Δ), with converses (Γ) ≤_tt QS(4), (Δ) ≤_m QS(4); and QS(4) decidable under (a) Sha(J/Q)[2^∞] finite for the occurring genus-one Jacobians, (b) effective Siegel in genus ≤ 5 (from effective Mordell / explicit abc), (c) integral points on affine quartic del Pezzo surfaces decidable. The three cores verbatim as in that package §4.
- (QS3) `QuadraticSystemsInThreeUnknownsAreDecidable`, Theorem A: QS(3) decidable; Theorem B: QS(4) ⊇ genus-one rational points.
- (MT) The master theorem, arXiv:2612.00484, in the form `ManinKP.Manin72Unconditional.manin72` (memory `manin72-full-formalization`): a Manin-type decision problem presented as solvability of a projective-scheme / bilinear incidence system is ≡_m HTP over the base ring O.
- (CDMT) `ConcurrenceDegreeMasterTheorem`, aa09927/f85aaa9: filter MT by **concurrence degree** d(Z) = point-degree = degree of the first incidence relation not removable by linear substitution. Then MT_{≤2} is decidable over number-field / p-adic bases (unconditionally) and over F_q((t)), F_q[[t]] under embedded resolution EmbRes_p; MT_{=3} ≡_m HTP(O), undecidable for O = Z unconditionally; the decidable tier is **exactly** d ≤ 2, resolution cannot pass degree 2. HTP-hardness enters at the first concurrence = the von Staudt threshold = point-degree 3.
- (vS) von Staudt's projective coordinatisation: in a projective plane with a chosen reference frame, coordinate `+` and `×` are each realised by a triple of auxiliary lines through a common point (a degree-3 concurrence); chaining them encodes an arbitrary Diophantine system (CDMT §2, after RealisabilityRecognitionDichotomy §3).
- (Mat) Matiyasevich–Robinson–Davis–Putnam: HTP(Z) is undecidable; an undecidable Diophantine family exists in 9 unknowns (unbounded degree).
- (Sk) Skolem's reduction: any polynomial system over Z is equisolvable with a system of degree ≤ 2 obtained by introducing one new unknown y = x_i·x_j per multiplication; the number of extra unknowns is bounded by the number of multiplications in a straight-line evaluation of the system.
- (d9e82e5) resolution-conditional decidability of the relevant function-field existential theories, as inherited by CDMT.

## 1. The concurrence degree of a quadratic system

A QS(v) instance q_1, …, q_m ∈ Z[x_1, …, x_v], deg ≤ 2, presents an affine scheme V = V(q_1, …, q_m) ⊂ A^v, projective closure B ⊂ P^v an intersection of quadrics. In the master-theorem incidence vocabulary each quadric Q_j is a **degree-2 incidence relation** among the homogeneous coordinates; after eliminating the linear incidences (the span reduction (QS4) §1 Step 2, a linear substitution), the residual relations are the genuine quadrics. Hence:

> **Observation 1.** As an incidence system, every QS(v) instance has concurrence degree ≤ 2: all of its irreducible incidence relations are quadrics (degree 2), and the linear ones are removable by substitution.

This is exactly the stratum MT_{≤2} of (CDMT) at the level of the *presented relations*. But "concurrence degree ≤ 2 of the presentation" is not the same as "lands in the decidable tier of (CDMT)", for two different reasons, which we now separate — and the separation is precisely the content of the three cores.

### 1.1 Why QS(4) is not simply inside the decidable MT_{≤2} tier

(CDMT) §1 proves MT_{≤2} decidable over number-field / p-adic bases by a **conic bundle + Hasse principle** argument: one forced quadric over a linear core is a conic bundle, and O-solvability reduces to local solvability plus an effective Hasse-type test. That argument decides *local-to-global* solvability when the Hasse principle (with at most a controlled, computable Brauer–Manin correction in the degree-2 range) holds. The residual cores of QS(4) are exactly the places where this fails to settle the problem:

- (Γ) is **rational points on a genus-one curve with a congruence condition**. Genus-one curves are the classical home of Hasse-principle failure measured by Sha; local solvability at every place does **not** decide E_0(Q) ≠ ∅. The gap between "MT_{≤2} as presentation" and "decidable" is here filled only by the conditional hypothesis Sha(J/Q)[2^∞] finite (QS4 Cor 2(a)). So Γ is a degree-2 incidence problem whose *global* arithmetic escapes the local MT_{≤2} test.
- (Σ), (Δ) are **integral-point** problems (effective Siegel genus 2–5; integral points on log dP4). The MT filtration is about *solvability over O-points of the scheme* — i.e. rational/scheme points — not about integrality of affine coordinates. Σ and Δ are not instances of the MT solvability predicate at all (see §3): they live on the affine chart and their difficulty is the ineffectivity of the boundary-at-infinity analysis, not an incidence degree.

So QS(4) straddles the MT_{≤2} boundary: its *presentation* is degree 2, but the arithmetic needed to decide it is not supplied by the MT_{≤2} decision procedure. This is the first half of the placement.

### 1.2 Why QS(4) does not reach the HTP-complete MT_{=3} stratum

The undecidable stratum MT_{=3} is produced (CDMT §2, (vS)) by **chaining** von Staudt concurrences to lay out a coordinatised projective plane and run an unbounded arithmetic straight-line program `f`. Each `+`/`×` is a degree-3 concurrence; the *chain* is what encodes an arbitrary Diophantine `f`. The obstruction to QS(4) reaching this stratum is not the per-relation degree (Skolemisation (Sk) keeps every relation degree 2 at the cost of new unknowns) but the **ambient dimension**: a von Staudt arithmetic net is a two-dimensional configuration whose points carry freely varying, independently coordinatised entries, and laying out a chain of length n consumes a number of independent projective coordinates that grows with n. Four affine unknowns (A^4, P^4) have room for a **single** concurrence point with prescribable coordinates — the cone vertex of Γ (QS4 §3.2(iii)) — but not for a chained arithmetic net of unbounded length.

> **Proposition 2 (sub-threshold).** Under hypotheses (a),(b),(c) of (QS4 Cor 2), QS(4) is decidable; in particular QS(4) is **not** unconditionally HTP-complete. Equivalently, QS(4) does not contain a von Staudt arithmetic chain of unbounded length: it realises at most the chain-length-1 fragment of MT_{=3}.

Proof. Decidability under (a),(b),(c) is (QS4 Cor 2). An unconditionally HTP-complete problem cannot be decidable under hypotheses consistent with the standard conjectures, so QS(4) is not unconditionally HTP-complete; the chaining statement is the structural reading of this via (CDMT): a length-n von Staudt chain reduces HTP, which is undecidable, so if QS(4) hosted chains of every length it would be unconditionally undecidable, contradicting the conditional decidability. ∎

(The structural "ambient dimension" account of *why* the chain does not fit is a reasoned explanation of Proposition 2, not an independent proof; Proposition 2 itself rests only on (QS4 Cor 2).)

## 2. Placement of the three cores

Combining §1.1–1.2 with the geometry of (QS4) §3:

| core | geometry | MT reading | hardness source | status |
|---|---|---|---|---|
| **Γ** | cone over smooth genus-one quartic, finite rational vertex p/D | **one** von Staudt concurrence (the vertex), chain-length 1; a degree-3 concurrence point carrying a *linear* congruence condition p ∈ Zw + DZ^4 | Hasse failure for genus-one (Sha), not iterable to HTP | decidable / Sha[2^∞] finite |
| **Σ** | geom. irreducible affine curve, genus 2 ≤ g ≤ 5 | **off** the MT solvability map: integral (not rational/scheme) points | ineffectivity of Siegel/Faltings on the affine chart | decidable / effective Mordell (explicit abc) |
| **Δ** | normal non-conical dP4, integral points | **off** the MT solvability map: integral points on a surface | integral Brauer–Manin + strong approximation gap | decidable / integral-BM-is-only-obstruction + str. approx. |

### 2.1 Γ is the von Staudt vertex, singly

(QS4 Remark 3) says the genus-one difficulty "enters QS(4) only through cones with a finite rational vertex, i.e. through rational, not integral, points." This **is** the point-degree-3 / von Staudt phenomenon of (CDMT), read correctly:

- A cone is the configuration in which all ruling lines **concur** at the vertex; a vertex with prescribable rational coordinates p/D is exactly the von Staudt concurrence point with freely set coordinates. So Γ sits on the MT_{=3} stratum: it *is* a degree-3 concurrence, not a degree-2 one.
- But it is a **single** concurrence, not a chain. A single von Staudt point produces a single arithmetic constraint — here the *linear* congruence p ∈ Zw + DZ^4 on the primitive representative w (QS4 (3.1)) — not an iterated `+`/`×` program. The MT_{=3} ≡_m HTP(Z) undecidability (CDMT §2) is a property of the chain of unbounded length; chain-length 1 collapses to a linear/level condition on a genus-one curve, which is decidable modulo Sha (QS4 Cor 2(a) reproves this as an open-closed subset of ∏_{ℓ|D} E_0(Q_ℓ)).

> **Theorem 3 (Γ = the first concurrence, un-iterated).** Γ realises the point-degree-3 (von Staudt) stratum of the master theorem at chain length 1: it is a single concurrence point whose arithmetic payload is a linear congruence. Hence Γ carries the *geometry* of the HTP-complete stratum MT_{=3} but, lacking chaining, carries none of its *undecidability*; it degenerates to a genus-one rational-point problem with a level-D condition, decidable under Sha(J/Q)[2^∞] finite.

This resolves the question in the brief: Remark 3's "finite rational vertex" is the von Staudt concurrence; QS(4) touches MT_{=3} only through this one un-chained point, which is why Γ is conditionally decidable rather than undecidable.

### 2.2 Σ and Δ are off the concurrence map

The master-theorem solvability predicate (MT) is solvability of an incidence scheme over O-points (rational/scheme points); the concurrence filtration grades *that* predicate. Σ and Δ ask for **integral** points on an affine variety — a condition on the affine coordinates, i.e. on the complement of the hyperplane at infinity, not an incidence relation. Formally: multiplying a solution of Σ or Δ by a scalar leaves the projective incidence data invariant but destroys integrality, so integrality is not an MT incidence relation of any degree. Therefore:

> **Theorem 4.** Σ and Δ are not instances of the master-theorem solvability predicate and do not lie on the concurrence-degree map. Their difficulty is orthogonal to the von Staudt/HTP axis: it is the ineffectivity of Siegel's theorem (Σ) and the integral Brauer–Manin obstruction with the strong-approximation defect (Δ). Consequently the conditional hypotheses that decide them — effective Mordell / explicit abc for Σ, integral-BM-is-the-only-obstruction + strong approximation off ∞ for Δ — are of a different nature from the Sha hypothesis for Γ, and none of the three is an HTP/undecidability hypothesis.

This explains structurally why (QS4) needed **three** separate conditional inputs: Γ is a (single, tame) point on the HTP axis, while Σ and Δ are on a disjoint integrality axis. There is no single conjecture of concurrence-degree type covering all three.

## 3. The QS(v) dichotomy

### 3.1 The two ends are forced

- **Low end (unconditional decidability).** QS(1), QS(2) are classical; QS(3) is decidable (QS3, Theorem A). In the concurrence vocabulary these have too few unknowns for even a single prescribable-vertex cone to carry undecidable arithmetic: QS(3) curves are genus ≤ 1 and its surfaces degenerate, all handled unconditionally.
- **High end (unconditional undecidability).** HTP(Z) is undecidable (Mat); by Skolemisation (Sk) any universal Diophantine family of 9 unknowns and degree d becomes a quadratic **system** in 9 + N unknowns, N = number of multiplications in a straight-line evaluation (a finite, explicit bound). Hence there is a finite v* with QS(v) undecidable for all v ≥ v*. In the concurrence vocabulary (CDMT §2 + (vS)): at v ≥ v* the ambient A^v has room for a von Staudt arithmetic **chain** of unbounded length, so QS(v) contains MT_{=3} ≡_m HTP(Z) and is unconditionally undecidable.

> **Theorem 5 (QS(v) dichotomy).** There is a finite threshold v* such that:
> - QS(v) is decidable for v ≤ 3 (unconditionally; QS3);
> - QS(v) is decidable modulo standard conjectures (no HTP hypothesis) for 3 < v < v*;
> - QS(v) is undecidable unconditionally for v ≥ v*.
> The transition from "conditional" to "unconditional undecidable" is exactly the appearance of an **unbounded von Staudt concurrence chain** (the MT_{=3} stratum) inside A^v; below v* only bounded-length fragments occur.

### 3.2 Locating v* is the central open problem; what is known

- v* ≥ 5: QS(4) is not known to be undecidable; (QS4 Cor 2) makes it decidable under (a),(b),(c), so QS(4) carries only the chain-length-1 fragment (Theorem 3), well short of the unbounded chain. Hence v* ≥ 5.
- The upper bound v* ≤ 9 + N from (Sk) is far from sharp: it Skolemises a universal 9-unknown equation without using the geometry, and almost certainly overcounts. The honest statement is v* ∈ [5, 9+N] with both ends loose.
- QS(5) (QS4 §5): components become quadric threefolds and cubic scrolls in A^5, curves reach genus up to 17 (Castelnuovo π(16,5)). The package expects the same *conditional* method to extend "in principle". Under the concurrence lens this is predicted: genus-17 curves and the new threefold cores are still **integral/rational-point** problems on bounded-genus loci (the Σ/Δ axis, now with g ≤ 17), not von Staudt chains; so QS(5) should remain **conditionally** decidable, giving the refined conjecture v* ≥ 6. We do **not** prove this; it is the natural extrapolation and the first concrete target.

> **Conjecture 6 (extrapolated).** v* ≥ 6, and the conditional band 4 ≤ v < v* is characterised by "all cores are bounded-genus integral/rational-point problems (Σ/Δ-type with g ≤ π(2^{v-1}, v)) together with chain-length-1 von Staudt vertices (Γ-type)", with the first *unbounded* chain — hence the first unconditional HTP-undecidability — appearing only at v*.

Pinning v* exactly, i.e. finding the least v at which a quadratic system in A^v realises an unbounded von Staudt arithmetic net, is the sharp open problem of the QS(v) hierarchy and the natural continuation of (QS4 §5).

## 4. Summary of placement

- QS(4) is a **degree-2 presentation** (MT_{≤2} at the level of relations) whose decidability is *not* delivered by the MT_{≤2} local procedure, because its residual arithmetic lives on the genus-one Hasse axis (Γ) and the integrality axis (Σ, Δ).
- QS(4) does **not** reach the HTP-complete MT_{=3} stratum: it realises von Staudt only at chain length 1 (the single cone vertex Γ), consistent with (QS4 Remark 3).
- The three cores split as: Γ = one von Staudt concurrence point (on the HTP axis, un-iterated, Sha-conditional); Σ, Δ = off the concurrence map, on the integrality axis (effective-Mordell / integral-BM conditional).
- The QS(v) hierarchy has a finite dichotomy threshold v* ≥ 5 (conjecturally ≥ 6), where decidability-modulo-conjectures turns into unconditional HTP-undecidability exactly when the ambient dimension first admits an unbounded von Staudt chain.

## Conditional-dependency map

- **Unconditional:** Observation 1; §1.1 description; Proposition 2's non-HTP-completeness rests on (QS4 Cor 2) (which is conditional on (a),(b),(c), standard conjectures, not HTP hypotheses); Theorem 4 (Σ, Δ off the MT map); Theorem 5's existence of a finite v* (via (Sk)+(Mat)); v* ≥ 5.
- **Conditional / cited black boxes:** (CDMT) MT_{=3} ≡_m HTP and the von Staudt encoding (cited, with its own EmbRes_p dependence only on the function-field face, not used here); (MT) master theorem as formalized; Theorem 3's "decidable under Sha[2^∞]" (QS4 Cor 2(a)).
- **Conjectural / extrapolated (clearly marked):** Conjecture 6 (v* ≥ 6 and the characterisation of the band); the structural "ambient dimension" account of Proposition 2.
- **Cited:** (QS3), (QS4) 3fac23e, (CDMT) aa09927/f85aaa9, (MT) 2612.00484, von Staudt, Matiyasevich–Robinson–Davis–Putnam, Skolem, Boege–Yashfe (2607.14907, char-p face of CDMT, not invoked here), d9e82e5 (inherited by CDMT).

Credits: builds entirely on `QuadraticSystemsInFourUnknownsThreeHardCores` (3fac23e), `QuadraticSystemsInThreeUnknownsAreDecidable`, and `ConcurrenceDegreeMasterTheorem` (aa09927/f85aaa9); master theorem arXiv:2612.00484 (`ManinKP.Manin72Unconditional`). Classical: von Staudt, Matiyasevich–Robinson–Davis–Putnam, Skolem, Siegel, Faltings.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
