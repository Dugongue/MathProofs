# DAG-like equational consistency and the S¹₂-derivation of NP = D

> **Status.** Written proof, not independently audited. The external input (Yamagata, *Consistency of DAG-like equational derivations and of propositional logic with recursive definitions in bounded arithmetic*, arXiv:2612.09010) is used as a cited theorem; its proof is not reverified here. The companion facts about the S¹₂-provability of NP = D are from prior work in this repository ([`BoundedArithmeticNPEqualsD`](../BoundedArithmeticNPEqualsD/README.md), itself informal and self-checked). All proofs below are our own.

## Setting

`S¹₂` is Buss's theory of polynomial-time reasoning. `PV` is Cook's equational theory of the polynomial-time functions, given by a set `Ax` of recursive defining equations. For a set `Ax` of recursive definitions that depend on one another in a **well-founded** way (this includes the defining equations of `PV`), Yamagata writes `PET(Ax)` for the equational theory of closed terms, and proves:

> **(Y) [Yamagata 2612.09010].** For distinct binary strings `c ≠ c'`, S¹₂ proves that no **DAG-like** derivation in `PET(Ax)` derives `c = c'`. (A DAG-like derivation may reuse a derived equation as a premise any number of times; a tree-like derivation uses each derived equation once.) The same holds for the translations `TRD(Ax)`, propositional logic over these equations, and tree-like `TRDS(Ax)`.

Beckmann had earlier proved the **tree-like** case of (Y) and left the DAG-like case open; (Y) settles it for well-founded `Ax`.

Prior work in this repository shows:

> **(D) [this repo].** S¹₂ ⊢ NP = D: for every Σᵇ₁ formula φ there are polynomials p, q with
> S¹₂ ⊢ φ(x) ↔ ∃y (p(x,y) = q(x,y)), solutions y unbounded. Moreover, for bounded T ⊇ S¹₂,
> T ⊢ MRDP ⟺ T ⊢ NP = coNP, and S¹₂ ⊢ MRDP ⟺ S¹₂ ⊢ P = NP.

This note asks the question posed to us directly: **does the DAG-like consistency result strengthen or constrain the bounded-arithmetic derivation of NP = D?** The answer has three parts: it strengthens the *formalizability* of the easy half (D ⊆ NP) at feasible proof size; it is *necessary* at the DAG level (tree-like is not enough); and because it is a **theorem** of S¹₂ it cannot move S¹₂ across the MRDP / NP = coNP threshold — so it also pins the exact logical place of (D).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Subterm sharing is necessary: iterated squaring has `O(k)`-size DAG-like `PET`-derivations but every tree-like one has size `≥ 2ᵏ`. Hence the tree-like consistency of Beckmann certifies encoding-soundness only at **exponential** proof size, while (Y) certifies it at **polynomial** (S¹₂-feasible) size. | proved |
| 2 | For an NP language L with PV-verifier V, the straight-line polynomial encoding P_L satisfies S¹₂ ⊢ ∀x,w (P_L(x,w)=0 ↔ V accepts (x,w)); the load-bearing step is exactly the DAG-like acyclic-congruence construction of (Y). Consistency (Y) is **necessary** for this faithfulness, and is the method that proves it. | proved |
| 3 | **No-go / placement.** Since S¹₂ ⊢ (Y), the theory `S¹₂ + (Y)` equals `S¹₂`; (Y) proves no new separation. In particular (Y) does not upgrade S¹₂ ⊢ NP = D to S¹₂ ⊢ NP = coNP, and by (D) brings S¹₂ no closer to MRDP or P = NP. | proved (elementary) |
| 4 | **Corollary.** The S¹₂-formalization of the direction D ⊆ NP — "the shared-subterm polynomial encoding of a verifier evaluates faithfully" — is now **unconditionally available inside S¹₂**, closing a potential feasibility gap that any full formalization reasoning over circuit/straight-line evaluation would otherwise have to fill. | corollary |

See [Proof.md](Proof.md) for all four.

## Why DAG-like, and not tree-like, is the relevant regime

The Diophantine encodings behind (D) are intrinsically **shared-subterm**: repeated squaring to describe powers through Pell equations, the window system on `t² = s⁴ − 2d⁴`, the `n⁸`-bit witnesses, and the `t ↦ t¹⁶` blow-up of the one-tape simulation all reuse intermediate values. Evaluating such an object is running a straight-line program — a DAG, not a tree. Result 1 makes this precise: the tree-like consistency theorem is simply the wrong tool for certifying these encodings inside a feasible theory, because unfolding the sharing is exponential. Yamagata's DAG-like extension is the matching tool.

## Open questions

- Is faithfulness of P_L (Result 2) **equivalent** in strength to DAG-like `PET(Ax)`-consistency over equational `PV`, or strictly weaker? We show necessity and a shared proof; a reversal is not established.
- Does (Y) help formalize any part of the hard half, NP ⊆ D? We expect **not** (the hard half is the completeness of the Diophantine model, which is not an equational-evaluation statement), but have no proof that it cannot.
- Over `VTC⁰` (below S¹₂, see the companion package Theorem 9), is a DAG-like consistency statement available, and does it suffice for the bounded-solution version of D ⊆ NP there?

## Credits

- Y. Yamagata, *Consistency of DAG-like equational derivations and of propositional logic with recursive definitions in bounded arithmetic*, arXiv:2612.09010 — Theorem (Y), used as cited input.
- S. R. Buss, *Bounded Arithmetic* (S¹₂); S. A. Cook (the equational theory PV); A. Beckmann (tree-like consistency of recursive equational theories in S¹₂).
- J. Yu, hexagon 2612.00279 (NP = D is true), the base theorem behind (D).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
