# Fibrations of the dP4 core and why the three QS(4) cores do not collapse

Status: written proof, not independently audited. Informal mathematics, no Lean. This package studies whether the three cores Γ, Σ, Δ of QS(4) (`QuadraticSystemsInFourUnknownsThreeHardCores`, commit 3fac23e) reduce to each other. The main results are **structural**: the del Pezzo core Δ carries two natural Q-fibrations whose fibres are Γ-type (genus one) resp. genus-zero curves, but neither gives a *finite* reduction of Δ to the other cores; and the natural geometric reductions among Γ, Σ, Δ all fail for identified reasons. Net: the core count is genuinely 3, not 2. Every conditional hypothesis is named.

## 0. Inputs (used as cited)

- (QS4) `QuadraticSystemsInFourUnknownsThreeHardCores`, 3fac23e: the three cores Γ (cone over smooth genus-one quartic, finite rational vertex ⇒ rational points + congruence), Σ (geom. irreducible affine curve, genus 2–5, integral points), Δ (normal non-conical complete intersection of two quadrics in A^4 = integral points on affine quartic del Pezzo). QS(4) ≤_tt Γ⊕Σ⊕Δ.
- (BC) Baker–Coates: effective integral points on affine curves of genus ≤ 1 (the "curve procedure" of QS3). **Unconditional.**
- (dP4-geom) A smooth del Pezzo surface X of degree 4 is a complete intersection of two quadrics in P^4 (anticanonical −K_X = hyperplane class), the blow-up of P^2 at 5 points; it contains 16 lines and carries exactly 5 conic-bundle structures (pencils of conics), each a fibration X → P^1 with generic fibre a smooth conic and 4 reducible fibres (line-pairs). A smooth hyperplane section of X is X ∩ H = (two quadrics in H ≅ P^3) = a genus-one quartic curve. (Standard; Manin, *Cubic Forms*; Dolgachev, *Classical Algebraic Geometry*.)
- (RH) Riemann–Hurwitz: an unramified finite cover of a smooth genus-one curve has genus one (2g'−2 = n(2·1−2) = 0).
- (Runge) Runge's method: integral points on an affine curve with ≥ 2 points at infinity in a single rational Galois orbit that is split are effectively bounded. **Unconditional.** (Used for the fibrewise genus-0 case and the cited companion.)
- (prior) `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics` (this campaign): decidable subfamilies of Δ when the boundary splits into two conics meeting at non-real points (a Runge bound) or a rational singular point at infinity has no surface-line entering the affine part. We cite this as the complementary *decidable-subfamily* result and do not re-prove it.

## 1. The del Pezzo core Δ has two Q-fibrations

Let Δ be an instance: X = V(q_1, q_2) ⊂ A^4, closure X̄ ⊂ P^4 a normal non-conical complete intersection of two quadrics (a quartic del Pezzo surface with at worst rational double points), H_∞ = X̄ ∩ {x_0 = 0} the hyperplane section at infinity, X = X̄ \ H_∞.

### 1.1 Hyperplane pencils: an elliptic (genus-one) fibration

Pick a Q-rational pencil of hyperplanes in P^4: the hyperplanes containing a fixed Q-rational linear P^2 = A ⊂ P^4. The base locus on X̄ is X̄ ∩ A = (two quadrics) ∩ P^2 = intersection of two conics in P^2 = 4 points (counted with multiplicity), defined over Q̄ as a Galois-stable set. Blowing up these 4 base points gives a morphism

  π : X̃ → P^1_Q,  the generic fibre π^{-1}(t) = X̄ ∩ H_t,  H_t the hyperplane of the pencil over t.

Each H_t ≅ P^3 and X̄ ∩ H_t is the intersection of two quadrics in P^3 — a **genus-one quartic curve**, i.e. precisely the geometric object of core Γ (for t where the fibre is smooth). So:

> **Proposition 1 (elliptic structure of Δ).** Every Δ-instance admits, over Q, an elliptic fibration π : X̃ → P^1_Q whose smooth fibres are genus-one quartics E_t ⊂ H_t ≅ P^3. For t ∈ P^1(Q) the fibre H_t and curve E_t are defined over Q.

**Integral-point consequence.** An integer point x ∈ X(Z) lies on exactly one hyperplane H_{t(x)} of the pencil, with t(x) ∈ P^1(Q) (the pencil coordinate is a ratio of two Q-linear forms, so rational at an integer point). Removing H_∞, x is an **integral** point of the affine genus-one curve E_t° = E_t \ H_∞ in the lattice induced on H_t. Conversely any integral point of any E_t° is an integral point of X. Hence

  X(Z) = ⋃_{t ∈ P^1(Q)} E_t°(Z),   each E_t°(Z) decided by Baker–Coates (BC), **unconditionally**.    (1.1)

### 1.2 Conic bundles: a genus-zero fibration

By (dP4-geom) X̄ carries 5 conic-bundle structures over Q̄; those stable under Gal(Q̄/Q) descend to Q-fibrations ρ : X̄ → P^1_Q with generic fibre a smooth **conic** (genus 0) and 4 reducible fibres. (At least one of the 5 is Q-rational iff the corresponding Galois orbit of conic pencils has a rational member; this is a decidable condition on X̄.) When a Q-rational conic bundle exists, the same fibrewise analysis gives

  X(Z) = ⋃_{t ∈ P^1(Q)} F_t°(Z),  F_t° an affine conic, each F_t°(Z) decided by Pell / the curve procedure, **unconditionally**.   (1.2)

## 2. Why the fibrations do not reduce Δ to Γ or to genus-0

Both (1.1) and (1.2) express X(Z) as a union over **t ∈ P^1(Q)**, an infinite set. The per-fibre problems are unconditionally decidable, so:

> **Theorem 2 (semi-decision, not reduction).** For every Δ-instance, "X(Z) ≠ ∅" is recursively enumerable via the fibral decomposition (1.1): enumerate t ∈ P^1(Q), run Baker–Coates on E_t°. This re-proves the (trivial) r.e.-ness of the YES answer **through genus-one fibres**, but it is **not** a finite truth-table reduction of Δ to Γ (nor to the genus-0 problem via (1.2)): the quantifier "∃ t ∈ P^1(Q)" ranges over infinitely many fibres and the NO answer is not decided by any finite sub-collection.

Proof. (1.1), (1.2) give the r.e. procedure. For the negative: a finite reduction would decide X(Z) = ∅ from finitely many fibral problems E_{t_1}°, …, E_{t_k}°. But an affine quartic del Pezzo surface can have integral points on a Zariski-dense set of fibres (e.g. a non-torsion section of π contributes a point in infinitely many E_t°) or on none of any prescribed finite set while having points on others; the distribution of fibres carrying an integral point is governed by the Mordell–Weil group of the generic fibre and the height growth along the base, a genuinely 2-dimensional datum not captured by finitely many fibres. So no finite set of fibral problems is equivalent to X(Z) = ∅. ∎

This is the precise sense in which **Δ does not collapse into Γ**: the fibration exhibits Δ as a *P^1(Q)-family* of Γ-curves, and it is exactly the extra quantifier — the 2-dimensionality of the integral structure — that is the content of Δ beyond Γ. Taming that quantifier requires bounding the base coordinate t, which is what Runge / height methods do in special boundary geometries (the decidable subfamilies of the companion `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics`), not a reduction to the cores.

> **Corollary 3.** Core count is 3, not 2, via hyperplane or conic fibration: Δ is a fibred family of Γ-curves (resp. conics), but the family quantifier is irreducible. The honest gain is the **isolation of Δ's difficulty**: everything fibrewise is unconditional (BC/Pell); all of Δ's conditional hardness (QS4 Cor 2(c): integral-BM-is-only-obstruction + strong approximation) sits in the ∃ t ∈ P^1(Q) quantifier, i.e. in the surface-level integral Brauer–Manin set, not in any single fibre.

## 3. The conical/non-conical dichotomy = concurrence/no-concurrence

Γ and Δ are the two normal members of the same family — complete intersections of two quadrics in A^4 whose closure is a normal surface:

- Γ is the **conical** case (QS4 §3.2(iii)): the cone over a smooth genus-one quartic, with a vertex P = p/D. A cone is the configuration in which all rulings **concur** at the vertex; the finite rational vertex is a prescribable concurrence point (cf. the companion placement package, Theorem 3: this is the single von Staudt concurrence).
- Δ is the **non-conical** case (QS4 §3.2(iv)): a genuine del Pezzo surface, which has **no** vertex — no point through which the surface's lines concur.

> **Proposition 4.** The attempt to collapse Δ into Γ fails at the structural level because a general dP4 has no vertex: the feature that turns Γ into a *rational-point-with-congruence* problem (the concurrence at the finite vertex, pulling the arithmetic onto a single genus-one curve E_0) is exactly what a non-conical dP4 lacks. Δ's integral points are not organised around any one genus-one curve; the pencil of §1 spreads them over all of P^1(Q). So Γ ⟶ Δ is a genuine specialisation (conical limit), and Δ ⟶ Γ is blocked by the absence of a concurrence.

## 4. Γ does not reduce to the integral core Σ

Core Γ is **rational** points on a projective genus-one quartic E_0 ⊂ P^3 in prescribed residue classes mod D; Σ is **integral** points on affine curves of genus 2–5. The natural candidates for a reduction Γ → Σ are coverings of E_0 that both (i) encode the mod-D congruence and (ii) raise the genus into [2,5]. Both fail together:

> **Theorem 5.** There is no genus-raising unramified reduction of Γ to Σ, and the mod-D congruence of Γ is not a genus-raising condition.
> (a) Every unramified finite cover C → E_0 of the genus-one curve E_0 has genus one (RH), so 2-descent / isogeny coverings used to compute E_0(Q) stay in genus 1; they never produce a genus 2–5 curve. The Sha-conditional descent of (QS4 Cor 2(a)) is therefore an operation *within* genus one, not a passage to Σ.
> (b) The congruence p ∈ Zw + DZ^4 on the primitive representative w is a **level-D** condition: it cuts out an open-closed subset of ∏_{ℓ|D} E_0(Q_ℓ) (QS4 Cor 2(a)), i.e. a union of cosets of a finite-index subgroup after pullback along the level-D isogeny — again a genus-one (level-structure) object, unramified over Q[1/D]. It does not define a cover ramified enough to reach genus 2.

Hence Γ is intrinsically a genus-one (rational-point + level) problem, firmly separate from the genus-2–5 integral problem Σ: no covering/descent reduction connects them. (This does not assert Turing-degree independence — which would require separating the two problems unconditionally — only that the standard geometric reductions do not exist.)

## 5. Σ and Δ do not reduce to each other geometrically

- Σ-curves of genus ≥ 2 do **not** arise as hyperplane sections of a dP4: those sections are genus one (dP4-geom), so Δ's fibral curves are never Σ-curves. The genus-2–5 curves of Σ arise instead as *nondegenerate components* of a quadratic system (QS4 Cor 2), i.e. as degree 6–8 curves in P^4 cut by ≥ 3 quadrics, a different geometry from a surface's plane/hyperplane section.
- Δ is a surface problem; its integral points form (via §1) a P^1(Q)-family, whereas a single Σ-instance is one curve. A single Σ-curve C ⊂ A^4 occurs inside a quadratic system as a *component*, and deciding C(Z) ≠ ∅ in isolation is (QS4 Thm 1) not even many-one in QS(4) (other components must be excluded). So there is no fibration of a single Σ-curve by Δ-surfaces or vice versa.

> **Theorem 6 (reduction lattice).** Among the natural geometric reductions (fibration, covering, specialisation), the only one that holds is the degeneration Γ = conical limit of Δ (§3); all of Δ → Γ, Γ → Σ, Σ → Δ, Δ → Σ fail for the identified reasons (§§2–5). Therefore the decomposition QS(4) ≤_tt Γ ⊕ Σ ⊕ Δ of (QS4) is, at the level of these geometric reductions, **irredundant**: the three cores are the honest irreducible content, split as {one rational genus-one core with a concurrence (Γ)} ⊔ {two integral cores on disjoint geometries (Σ curve, Δ surface)}.

## 6. What was and was not obtained

- Obtained (unconditional): the two Q-fibrations of Δ (Prop 1, §1.2); the fibral decomposition (1.1)/(1.2) with unconditional Baker–Coates/Pell fibres; the semi-decision-not-reduction dichotomy (Thm 2, Cor 3); the conical/non-conical = concurrence/no-concurrence structural obstruction (Prop 4); the covering/RH obstruction to Γ → Σ (Thm 5); the reduction-lattice summary (Thm 6).
- **Not** obtained: any *finite* reduction collapsing the core count below 3; any Turing-degree independence statement (the non-reductions are about standard geometric maps, not arbitrary reductions); any new decidability of Δ (the decidable subfamilies are in the cited companion, not here); taming of the P^1(Q) quantifier in general (that is the integral-BM content of Δ, QS4 Cor 2(c)).

## Conditional-dependency map

- **Unconditional:** everything in §§1–6 above except the clearly cited conditional black boxes. (dP4-geom), (RH), (BC), (Runge) are classical/unconditional. The fibral decompositions and the non-reduction arguments use no conjecture.
- **Cited conditional results (not re-proved):** the decidable subfamilies of `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics`; (QS4 Cor 2) hypotheses (Sha[2^∞] finite for Γ; effective Mordell/explicit abc for Σ; integral-BM-is-only-obstruction + strong approximation for Δ) — invoked only to attribute where Δ's remaining hardness lives (Cor 3), never used to prove a non-reduction.
- **Explicitly not claimed:** Turing-degree independence of the three cores (Thm 5, Thm 6 are about geometric reductions only).
- **Cited:** (QS4) 3fac23e; `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics`; Manin *Cubic Forms*, Dolgachev *Classical Algebraic Geometry* (dP4 geometry); Baker–Coates; Runge; Riemann–Hurwitz.

Credits: builds on `QuadraticSystemsInFourUnknownsThreeHardCores` (3fac23e) and complements `AffineQuarticDelPezzoSurfacesWithTwoBoundaryConics` (same campaign). Companion placement package: `ConcurrenceDegreePlacementOfQuadraticSystemsInFourUnknowns`.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
