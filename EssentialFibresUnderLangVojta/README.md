# Essential fibres of Diophantine representations under Lang–Vojta

Status: **written proof, not independently audited.**

Question: does the Zariski closure of the integral solutions of a Diophantine representation (the "essential fibre") carry complexity information about the set it represents? Uses the Lang–Vojta and Bombieri–Lang statements announced in December 2026 (full proofs not yet public). The statements used are named in Proof.md.

| # | Statement | Status |
|---|---|---|
| 1 | The Zariski closure of the polynomial-height witnesses of a fibre is a finite set of points | PROVED (elementary) |
| 3 | Every positive-dimensional component of the closure of the integral points of a fibre, or of the total space, is not of log general type | PROVED from announced LangVojtaGenerated |
| 4 | Each such component is weakly special: no dominant morphism to a log-general-type variety, even after a finite étale cover; no dominant rational map to a general-type variety | PROVED from announced LangVojtaGenerated, BombieriLang + Chevalley–Weil (KNOWN) |
| 5 | No such component is proper (no abelian, K3 or Calabi–Yau components) | PROVED (elementary) |
| 6 | Curve components are A¹ over Q, or norm-one tori of real quadratic fields | KNOWN (Siegel; Poulakis 2003; Alvanos 2009) |
| 7 | **No-go:** 1–6 hold for every Diophantine set, including undecidable ones, so "the essential fibre is special" carries no complexity information | PROVED from announced statements |
| – | Every component is special in Campana's sense | CONDITIONAL on orbifold Lang–Vojta (not announced) |
| – | Starting conjecture that the list includes "genus 1 with no point at infinity" | KILLED (affine curves are never proper) |

Known versus new: Siegel's theorem and its precise form over Z (items 6) and Chevalley–Weil are classical. The deduction "dense integral points ⟹ not log general type" is the standard contrapositive of Lang–Vojta. Its application to essential fibres of Diophantine representations, and the resulting no-go, were not found in the literature.

Weakest step: matching the formal definition of log general type in the announced statement (log forms at every valuation) with Iitaka's notion for the possibly singular components.

Open questions:
1. Which weakly special affine varieties actually occur as essential components of representations of NP-complete sets, and does the position of the x-coordinate on them carry information?
2. Is Campana speciality of the components provable from the announced statements alone?

Credits: C. L. Siegel; D. Poulakis; P. Alvanos; J.-P. Serre (Chevalley–Weil exposition); P. Vojta, S. Lang, E. Bombieri; F. Campana. The announced statements are due to L. Alpöge (December 2026). NP = D is due to Yu.
