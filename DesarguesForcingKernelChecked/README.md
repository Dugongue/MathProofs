# Desargues forcing, kernel-checked

Status: **formal (Lean 4 + Mathlib), kernel-checked, no `sorry`, no new axioms.** Scope as stated below. The degree-four construction of the source package is **not** formalised; it enters only as an explicit hypothesis `DegreeFourInput`, never as an axiom.

Subject: the package DesarguesForcingAndTheConcurrenceWallAtThree (Desargues forcing; the concurrence wall at point-degree 3). This package machine-checks its Lemma 1.1, Lemma 1.2, Corollary 1.3, the soundness and completeness of the passage from S_F to T_F (Lemmas 2.1–2.2 in the form "modulo the input"), and the duality step of Theorem B.

## Model

Points and lines of P²(K) are nonzero vectors of K³ (homogeneous coordinates; lines as covectors). Point a lies on line ℓ iff `a ⬝ᵥ ℓ = 0`; two points (or two lines) coincide iff their cross product is 0. A line-scheme is `Scheme = (P, L, inc)`. A faithful realisation (`Faithful S pt ln`) has nonzero vectors, `pt p ⬝ᵥ ln l = 0 ↔ inc p l` for all p, l, and pairwise distinct points and pairwise distinct lines. Three points are collinear (`Coll a b c`) iff `a ⬝ᵥ (b ⨯₃ c) = 0`.

## Kernel-checked statements (Lean names)

| Lean | Statement | Field |
|---|---|---|
| `desargues_forcing` | **Lemma 1.1.** The 27 incidences of OPP′, OQQ′, ORR′, PQX, P′Q′X, QRY, Q′R′Y, RPZ, R′P′Z, with O ≠ P, Q, R; P, Q, R pairwise distinct; P′, Q′, R′ pairwise distinct; and the line pairs (PQX, P′Q′X), (QRY, Q′R′Y), (RPZ, R′P′Z) distinct, force X, Y, Z collinear. No non-incidence hypothesis is needed. | any field |
| `gadget_generic` | **Lemma 1.2 (internal part).** Any three distinct collinear points extend to a faithful realisation of the 10-point, 9-line gadget: the 27 declared incidences and no other incidence, all points and all lines distinct. | any infinite field, every characteristic |
| `withGadgets_sound` | Adding gadgets D(τ t) for all t: a faithful realisation of the extended scheme restricts to a faithful realisation of the old one, and every gadget's three old points are collinear. | any field |
| `withGadgets_complete` | **Lemma 1.2 (external part), for all gadgets simultaneously.** A faithful realisation of a finite scheme in which each gadget's three distinct old points are collinear extends to a faithful realisation with all gadgets added (old points and lines unchanged). | any infinite field |
| `chain_collinear` | **Corollary 1.3.** Pairwise distinct points whose consecutive triples are collinear all lie on one line. | any field |
| `virtualise_sound` | **Lemma 2.1, reduction part.** If T(S) (long lines undeclared, each replaced by a chain of gadgets on consecutive triples) is faithfully realisable, S is *weakly* realisable: faithful on the short lines, points distinct, the points of each long line collinear. | any field |
| `virtualise_complete` | **Lemma 2.2.** If S is faithfully realisable, so is T(S). | any infinite field |
| `degree_three_reduction` | Under `DegreeFourInput`, T(S_F) is faithfully realisable iff F is solvable. | any infinite field |
| `degree_three_reduction_dual`, `realisable_dual_iff` | Faithful realisability is self-dual; the same equivalence for the dual of T(S_F) (Theorem B form). | any (infinite) field |
| `gadget_point_degree`, `gadget_line_size` | Each gadget point lies on exactly 3 gadget lines; each gadget line carries exactly 3 points (gadget points plus its declared old point). | combinatorial |

## The hypothesis (not proved here)

```
def DegreeFourInput K Solv Sch D : Prop :=
  (∀ F, Solv F → Realisable (Sch F) K) ∧ (∀ F, WeakRealisable (Sch F) (D F) K → Solv F)
```

The first half is completeness of the degree-four construction (input package, Thm 1). The second half is *weak* soundness: from a realisation in which only the short (3-point) lines are faithful and the long lines are merely collinear sets, recover a solution. That is exactly what the source's Lemma 2.1 argues informally (relay perspectivities plus the value program of the input package). Neither half is checked here.

What remains outside the formal scope:
- the construction of S_F and both halves of `DegreeFourInput`;
- the encoding of Th_∃⁰(K) as a polynomial system and the polynomial-time bounds;
- the degree bookkeeping (point-degree ≤ 8, or ≤ 7 by a later improvement), which depends on how S_F is built. Only the gadget part is checked (`gadget_point_degree`, `gadget_line_size`).

## Axioms output

`#print axioms` (Lean v4.33.0, pinned Mathlib), for every main theorem:

```
'DesarguesWall.desargues_forcing' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.gadget_generic' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.withGadgets_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.withGadgets_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.chain_collinear' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.virtualise_sound' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.virtualise_complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.degree_three_reduction' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.degree_three_reduction_dual' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.realisable_dual_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.gadget_point_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.gadget_line_size' depends on axioms: [propext, Classical.choice, Quot.sound]
'DesarguesWall.gadget_old_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Only the three standard Lean axioms. `DegreeFourInput` is a hypothesis of `degree_three_reduction(_dual)`, not an axiom. The source is `DesarguesWall.lean`.

## How the formal proof goes

See Proof.md. Two features differ from the informal proof.
1. **Soundness uses fewer hypotheses.** No non-incidence and no "P, Q, R not collinear" is used. The proof writes p′ = αp + βo etc. and identifies x with a multiple of (p×q)×(p′×q′) = (o·(p×q))(αβ′p − βα′q). The determinant of the three such vectors vanishes identically.
2. **Genericity is uniform in the characteristic.** A completion is given by two free vectors u, v: P = u, Q = u − x, R = u − z, P′ = v, Q′ = v − x, R′ = v − z, O = v − u, with Y = z − x. Every required non-incidence is a polynomial in the parameters of all gadgets. Each such polynomial is shown nonzero at *some* point: in the frame (x, z, n) for the 42 internal ones, and by an explicit choice for the external ones. Their product is then a nonzero polynomial (`MvPolynomial` over a domain), so `MvPolynomial.funext` over an infinite field gives a common non-root. No PGL₃-transitivity argument and no case split on the characteristic is needed.

## Prior art and credits

Desargues' theorem (G. Desargues); the forcing gadget, the virtual-line reduction and the degree-four input are from the source packages DesarguesForcingAndTheConcurrenceWallAtThree and BoundedDegreeConcurrenceUniversality. Mathlib supplies cross products (`Mathlib.LinearAlgebra.CrossProduct`) and `MvPolynomial.funext`.

## Open

- Formalise the degree-four construction (wires, multiplication lines, relays) and both halves of `DegreeFourInput`; then Theorem A is fully formal.
- Formalise the smaller Pappus gadget (6 new points, 8 lines) reported in the companion analysis.
- The gadget completion fails over small finite fields; a formal count of the finite fields where it exists is open here.
