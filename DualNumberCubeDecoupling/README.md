# Dual-number cube: decoupling theorems

> **Update, 6 December 2026.** Statements below that decidability of the dual-number cube is open are superseded. [`DualNumberBinaryFeasibility`](../DualNumberBinaryFeasibility/DualCube.md) reduces rational polynomial feasibility to it. With the Bhargava–Burungale theorem the problem is computably enumerable complete. That reduction encodes rationals as ratios of reciprocals with a common scale and needs no visibility gadget, so the gadgets sought here are not necessary for undecidability. The structure and non-definability theorems here are unaffected.

**Status: informal written proofs, self-checked, for review. Decidability of the dual-number cube remains open.** Nothing here is machine-checked.

Problem. T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x on Z² × Z² × Z², vectors (n, b) = n + bε with ε² = 0. An instance is a tripartite hypergraph with one prescribed integer value of T per hyperedge. The problem is NP-hard and computably enumerable. Earlier packages (`NonsplitCubePairings`, `DualNumberCubeHiddenLayer`, `DualNumberCubeCrux`) showed that a decision procedure would compute ranks of elliptic curves with full 2-torsion, and reduced undecidability to one gadget, *visibility*: copy the scalar part n of a free vertex (n, b) to a register with no condition on b mod n.

This package does not settle visibility. It proves structure theorems that remove whole families of candidate gadgets and identify where a gadget, if one exists, must live.

## Files

| File | Referred to inside the files as | Content |
|---|---|---|
| `TwistKernelAndDecoupling.md` | "the twist note" | Slope system, integer twists, bounded rigid slopes, decoupling of slope registers, dual criterion, gauge, reduction of frame visibility to factor extraction |
| `DecouplingAudit.md` | — | Independent check of the twist note; removal of slope registers; scalar-only normal form; fibre-finiteness; limit slopes |
| `FrameReadersAndInfinity.md` | — | Frames deform additively; frame visibility ⇔ coprime multiplication ⇔ addition (strong form); decoupling at infinity and the non-definability results |
| `CircuitClassification.md` | — | Minimal dependent sets of at most four hyperedges; register-cut theorem; classification of single-circuit components |

Other references: "the slope note" is `DualNumberCubeCrux/SlopeCoordinates.md`; "the multiplier note" is `DualNumberCubeCrux/MultiplierSystemsAndImpossibility.md`; "the visible-theory note" is `DualNumberCubeCrux/UnitFractionTheory.md`; "the earlier product note" is `DualNumberCubeHiddenLayer/ProductGadgetAndVisibility.md`.

`DecouplingAudit.md` and the correction paragraph in `CircuitClassification.md` were written against a draft of the twist note. The defects they list (E1–E5, and the wrong statement about the gauge of a Farey triangle) are corrected in the version of `TwistKernelAndDecoupling.md` included here.

## Results

| # | Statement | Where | Check |
|---|---|---|---|
| 1 | **Integer twists.** For κ in the integer kernel of the incidence matrix of nonzero free vertices, b_w ↦ b_w + κ_w n_w maps solutions to solutions with the same scalar parts. | Twist note, Lemma 1 | derived by hand, independently audited |
| 2 | **Rigid slopes are bounded.** Every vertex has \|b\| ≤ C\|n\| with C computable from the instance, or its ε-part can be shifted freely with all scalar parts fixed. | Twist note, Thm 2 | same |
| 3 | **Slope registers decouple.** Any relation between slope-register values t and scalar parts s defined by a gadget is a finite union of (lattice coset) × (set of scalar tuples). | Twist note, Thm 3 | same |
| 4 | **Consequences.** Not definable on any infinite set: t = s; t = hidden scalar part; θ ↦ 1/θ from integer slopes to unit fractions; t = k·s; s \| t; t = s². | Twist note Cor 4; Audit Thm 3′ | same |
| 5 | **Slope registers are removable** by a computable finite disjunction. | Audit, Thm 4 | single author |
| 6 | **Scalar-only normal form.** Solvability = zero-vertex conditions + (\|E′\| − ρ) exact equations among 1/N_e and register reciprocals + ρ congruences (Smith normal form). | Twist note Prop 5; Audit Thm 5 | Prop 5 audited; Thm 5 single author |
| 7 | **Gauge.** Exact relations are invariant under rescalings with product 1 on every nonzero hyperedge; a frame has a one-parameter gauge; exact relations never determine a hidden scalar part of a frame. | Twist note Rem 6; Audit Prop 8; Circuits Prop 3.1 | audited |
| 8 | **Limit slopes.** A rigid slope lies within C(max 1/\|N_e\| + max 1/\|n_r\|) of one rational per zero pattern. A visibility gadget must have v non-rigid for almost all residues. | Audit, Thm 7, Cor 7.2 | single author |
| 9 | **Frames deform additively.** Reader ratio R_uv R_vw / R_uw = ±n_v²; multipliers on frame vertices satisfy m_w n_w = ±m_u n_u ± m_v n_v. | Frames, Thm A | single author |
| 10 | **Strong frame visibility ⇔ coprime multiplication ⇔ addition** of register values. | Frames, Thm E | single author |
| 11 | **Decoupling at infinity.** In the fragment generated by unit-fraction equations, binary affine links, Selling relations, squares and isolated frames, every definable relation has the forgetting property. Hence factor extraction from readers, gcd, coprime multiplication, addition, x \| y, xy = z², coprimality and the divisibility relation are not definable there. | Frames, Thm C, Cor 3.5 | proof re-read once |
| 12 | **Location of a gadget.** Any gadget for the strong form needs a coprimality or divisibility atom, a frame with a register vertex, frames sharing a hidden vertex, or the product gadget, joining a register on the scale of p to one on the scale of q. | Frames, Thm D, §4 | single author |
| 13 | **Circuits.** Complete list of minimal dependent sets of ≤ 4 hyperedges; a pure determinant triangle has bounded scalar parts; register-cut theorem; no visibility, equal-denominator or coprime-multiplication gadget whose free component is a single circuit. | Circuits, Thm 2.1, 4.3, 5.1 | single author |

## Corrections to earlier packages

- `NonsplitCubePairings`: the criterion "equate a register (s, 1) with a register (1, t) ⇒ c.e.-complete" is true but vacuous. By result 4 no gadget defines t = s on an infinite set.
- `DualNumberCubeCrux`: "visibility into an integer slope" is listed as sufficient for undecidability. It is, vacuously: by result 4 it cannot be realised. The coordinate swap J and the lower unipotent map are not excluded, but by result 2 they can only hold on a cone of bounded slopes, and their sufficiency proofs went through the vacuous criterion. Whether the cone versions suffice is open.
- `DualNumberCubeCrux`, multiplier systems: "a multiplier never moves a frame vertex" holds for one vertex or a common multiplier, not for multipliers on several vertices (result 9).

## What is not proved

- Decidability or undecidability of the dual-number cube.
- Existence or non-existence of a visibility gadget in general.
- The weak form of the frame question: soundness for all partners q, completeness for one q in each unit class mod p. Not decided even in the fragment of result 11; only the bounded-partner principle (Frames, Cor 5.2) is proved.
- Whether frames sharing a hidden vertex, added to the fragment of result 11, define factor extraction.
- Circuits of five or more hyperedges and components with two or more exact relations that are not frames.

## Weakest steps

- Result 11 depends on the list of atoms being complete for the fragment as stated; atoms outside the list (coprimality, divisibility, register frames) are exactly where the proof stops, and that is stated, not hidden.
- Result 13: Theorem 5.1 has cases marked as sketches inside the file.
- Results 5, 6 (Thm 5), 8, 9, 10, 12, 13 have had one author and no second reading.
