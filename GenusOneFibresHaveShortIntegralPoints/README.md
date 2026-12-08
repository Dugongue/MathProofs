# Genus-one fibres have short integral points

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Question: for fixed-shape families whose fibres are affine genus-one curves y² = f_a(x), is "is there an integral point?" in NP? Integral points are finite and effectively bounded (Baker–Coates), but Baker-type bounds are exponential in the input length, so they give only decidability.

| # | Statement | Status |
|---|---|---|
| 1 | Every integral point of y² = f_a(x) (f_a cubic, nonzero discriminant) has log max(\|x\|, \|y\|) ≤ C(1 + H), H the log size of the coefficients, C absolute | PROVED from the announced EffectiveMordell (statement CurveHeights.Plane) |
| 1' | Hence genus-one Weierstrass families are in NP, and bounded = unbounded | PROVED from the same |
| R | Same for quartic f_a | PROVED from the same (remark) |
| – | NP-hardness of a genus-one family; membership in coNP | OPEN |

Idea: lift an integral point to the 2-covering ξ_i² = x − e_i, observe that ξ_1 + ξ_2 is a unit away from the discriminant because (ξ_1 + ξ_2)(ξ_1 − ξ_2) = e_2 − e_1, and pass to the genus-3 cover w² = ξ_1 + ξ_2, which has the plane model 4W⁴Z² = (W⁴ + c)² + 4(e_1 − e_3)W⁴. All fields involved are unramified outside 2·disc(f), so their discriminants are O(H), and the announced bound is linear in the coefficient height and in log|d_K|.

Known versus new: the covering method is classical (Siegel), and Baker–Coates give exponential bounds. Deducing a linear witness size, and with it membership in NP, from the announced effective Mordell statement was not found in the literature (the statement was announced in December 2026).

Weakest step: matching the hypotheses of the announced statement (geometric irreducibility and geometric genus ≥ 2 of the plane model, rationality of the point over the field used) with Lemma 2.2; done once.

Open questions:
1. Is some fixed-shape genus-one family NP-hard? The known hardness mechanisms need a group acting on the integral points, which affine genus-one curves lack.
2. Membership in coNP.
3. General affine genus-one fibres (plane cubics with several points at infinity), where the same method needs the 2-covering of a genus-one curve without a chosen Weierstrass model.

Credits: C. L. Siegel; A. Baker and J. Coates; K. Hensel. The announced EffectiveMordell statement is due to L. Alpöge (announced December 2026, full proof not yet public).
