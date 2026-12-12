# The genus-one layer is decidable over a number field unless infinitely many curves have infinite Ш at every prime

**Status: written proof, not independently audited.** §§1–4 are unconditional, given the companion hub package. §5 quotes finiteness theorems for Ш from the literature.

## Summary

Over every number field K the genus-one hub g_K (ranks, genus-one points, curves, two-unknown equations, BLIN_3, surfaces of general type; see TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField) is a c.e. degree. Its decidability is open. This package determines exactly where a uniform algorithm fails, and what any undecidability proof would have to produce.

Let B_K be the set of elliptic curves E/K with Ш(E/K)[p^∞] infinite for **every** prime p.

**Theorem 1 (exact failure set).** One algorithm, uniform in K, computes rank E(K) for every E ∉ B_K and runs forever on E ∈ B_K. It dovetails p^k-descent upper bounds over all p and k against point search. Hence GO(K) is decided on every curve with a point and on every curve whose Jacobian lies outside B_K.

**Theorem 2 (undecidability needs infinitely many bad curves).** If GO(K) is undecidable, then B_K meets infinitely many K-isogeny classes. The same holds inside every c.e. family of curves on which GO is undecidable. The proof hard-wires finitely many ranks and uses the effective isogeny theorem to recognise isogeny classes.

**Theorem 3 (propagation).** If GO(K) is undecidable, then for every finite L ⊇ K, infinitely many isogeny classes of E/K have E_L ∈ B_L. If GO(ℚ) is undecidable, every number field has infinitely many base-changed curves from ℚ with infinite Ш at every prime.

**Corollary (barrier).** Any proof that BLIN_3(K), two-unknown H10 over K, points on curves, points on surfaces of general type, or GO(K) is undecidable, or that d(K) = 1, would exhibit, for every extension L ⊇ K and every prime p, infinitely many isogeny classes over L with infinite Ш[p^∞]. Hardness routes through genus-one fibres (dimension n_K + 1), BLIN_3 or general-type surfaces must therefore construct infinite Ш.

**Decided regions (quoted).**
- Over ℚ: analytic rank ≤ 1 (Gross–Zagier, Kolyvagin, modularity).
- Over abelian K: base changes from ℚ with all twisted L-values L(E, χ, 1) nonzero (Kato).
- Over totally real K: modular curves of analytic rank ≤ 1 under Zhang's hypotheses. Modularity is known over real quadratic and totally real cubic fields.

## What changed versus earlier packages

- **GenusOneLayerTuringEquivalencesAndHypothesisLadder** (over ℚ: "Sha[p^∞] finite for some p ⇒ decidable", and "Σ⁰₁-complete ⇒ some E has infinite Sha[p^∞] for every p"): extended to every number field. The failure set is shown to be exactly B_K. "Some E" becomes "infinitely many isogeny classes", the result holds inside every family, and it propagates to all extensions.
- **TateShafarevichFinitenessIsSigmaTwo** (barrier row 6): its barrier is sharpened from "Ш finite for all curves" to "for all but finitely many isogeny classes, one finite p-part each".
- Atlas rows V12, V13 and M6, and the round-5/6 general-type rows: each now has an explicit barrier.

## Open questions

1. Is B_K empty for one K? This is the finiteness of Ш, prime by prime.
2. Is there a number-field analogue of the Kato–Trihan one-prime theorem? It would make "Ш finite" Σ⁰₁ (TateShafarevichFinitenessIsSigmaTwo, row 8).
3. Can any unconditional family of infinitely many isogeny classes over a non-abelian, non-totally-real K be shown to avoid B_K?

## Credits

Alpöge et al. (Dec 2026, confirmed), used through the companion package; Bhargava–Burungale (2612.08971). J. W. S. Cassels; E. Schaefer and M. Stoll; D. Masser and G. Wüstholz; É. Gaudron and G. Rémond. Quoted in §5: A. Wiles, R. Taylor; C. Breuil, B. Conrad, F. Diamond, R. Taylor; B. Gross, D. Zagier; V. Kolyvagin; K. Kato; S.-W. Zhang; N. Freitas, B. Le Hung, S. Siksek; M. Derickx, F. Najman, S. Siksek.
