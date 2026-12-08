# ChevalleyWeilDescentAndAnnouncedMordellHeights

**Status: written proof, not independently audited. The results depend on theorems announced without public proof.**

In December 2026, L. Alpöge and a collaborator announced an effective Mordell theorem (x.com/__alpoge__/status/2130080183470411888; full proof not yet public). In its all-degrees form (EffectiveMordellSharp.lean, `AllDegrees.Mordell`), a K-point P on a genus ≥ 2 plane curve of degree δ and coefficient height H satisfies

  h(P) ≤ δ^{2^{420}} (H + log rd_K + (1 + log [K:Q])^{2^{55}}),

where rd_K is the root discriminant. The bound holds over every number field, and the degree of the field enters only polylogarithmically. This package combines that bound with Chevalley–Weil descent. Following the convention adopted for this series, results using the announced theorems are labelled PROVED, and the clause used is named.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Mordell ⇒ Siegel by descent.** Every S-integral point on a plane curve of type (g, n) with 2g − 2 + n > 0 over any number field K has h ≤ A(δ)(H + 1 + Σ_{v∈S} log N v/[K:Q] + log rd_K + (1 + log [K:Q])^{2^{55}}). This is the shape of the announced Siegel clause, derived from the Mordell clause alone. No Chevalley–Weil twists need to be listed: the Mordell bound is applied over the unknown fibre field, whose root discriminant is controlled by Hensel's bound on the different. | PROVED (AllDegrees.Mordell; Chevalley–Weil and Hensel–Serre KNOWN). A(δ) is effective but not written out |
| 2 | **Mordell ⇒ weak abc over every number field.** Via the Fermat quartic: h(x) ≤ 4^{2^{420}+1}(log rd_K + rad_K(x) + 5 log 2 + (1 + log 16[K:Q])^{2^{55}}) for x ≠ 0, 1. Over Q: log c ≤ 4^{2^{420}+1}(log rad(abc) + 5 log 2 + (1 + log 16)^{2^{55}}) | PROVED (AllDegrees.Mordell), fully explicit; KNOWN-IMPLICATION in shape (Moret-Bailly; Elkies reversed) |
| 2′ | Consistency with the announced abc (AbcInequalityFields.lean): the derived inequality is weaker on the radical but has a much smaller degree term than the announced all-degrees abc form. No tension. Together with Elkies' converse, the two clauses are equivalent up to the radical coefficient. | PROVED (comparison) |
| 3 | **Points of large height generate large discriminants.** On a genus ≥ 2 curve, log rd_{K₀(P)} ≥ h(P)/δ^{2^{420}} − H − (1 + log [K₀(P):Q])^{2^{55}}. In a tower of bounded root discriminant (Golod–Shafarevich, Martinet), points of height on C(L_k) grow at most like (log [L_k:Q])^{2^{55}}. Finiteness of C(L_∞) remains OPEN | PROVED (AllDegrees.Mordell) |
| 4 | **Where descent stops** (curve case). The covers need a boundary point (n ≥ 1 if g = 1, n ≥ 3 if g = 0). For g ≤ 1 with 2g − 2 + n ≤ 0, no cover étale over the curve has genus ≥ 2. See the companion package for the general barrier | PROVED (Riemann–Hurwitz) |

## Known versus new

**Known:**
- the Chevalley–Weil theorem, with a quantitative version by Bilu–Strambi–Surroca (arXiv:0908.1233) and earlier work of Draziotis–Poulakis;
- Hensel's different bound (Serre 1981);
- "effective Mordell with field dependence ⇒ abc" (Moret-Bailly 1990) and "abc ⇒ effective Mordell" (Elkies 1991).

**New, as far as we found:**
- the observation that the announced degree-uniform root-discriminant form makes descent twist-free, so that the announced Siegel clause becomes a consequence of the Mordell clause with the identical S-term;
- the explicit weak abc constant 4^{2^{420}+1} with degree term (1 + log 16d)^{2^{55}};
- the tower corollary.

## Weakest step

Theorem 1 asserts polynomial bounds, from elimination theory, on the degree and height of the explicit covers (the Fermat quartic over P¹ minus three points; [2] followed by w² = y for genus one) and on the field of definition of the boundary points. These bounds are not written out. Theorem 2 has no such step.

## Open questions

1. Is C(L_∞) finite for a genus ≥ 2 curve over an infinite tower of bounded root discriminant?
2. Can the radical coefficient in Theorem 2 be brought down to O(1) using covers of higher genus (e.g. Fermat curves of degree n, whose genus grows) against the δ^{2^{420}} loss?

## Credits

- L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public; statements alpo.ge/statements_only.tar.gz): EffectiveMordellSharp.lean, EffectiveMordell.lean, AbcInequalityFields.lean.
- C. Chevalley and A. Weil; Y. Bilu, M. Strambi and A. Surroca; K. Draziotis and D. Poulakis; J.-P. Serre; L. Moret-Bailly; N. Elkies; G. Frey; M. van Frankenhuijsen; P. Vojta; J. Martinet; E. Golod and I. Shafarevich.
- Related packages: IntegralPointsThueMahlerAndTwoUnknownComplexity, TwoUnknownEquationsAndMordellWeilRanks, AnnouncedAbcCrossoverIndexAndDependencyWeb, EtaleDescentBarrierForGenusOneAndLogCalabiYauStrata.

See [Proof.md](Proof.md).
