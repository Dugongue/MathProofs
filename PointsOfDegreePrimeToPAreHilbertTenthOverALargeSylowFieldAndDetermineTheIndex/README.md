# Points of degree prime to p are Hilbert's tenth problem over a large Sylow field, and these fields determine the index

**Status: written proof, not independently audited.** Corollary D.2 is a sketch.

## Summary

Let K be a number field, p a prime, and K_(p) the fixed field of a Sylow p-subgroup of G_K (the *Sylow p-field*). It is an infinite algebraic extension of K. Its finite subextensions are exactly the extensions of degree prime to p, and all of its own finite extensions have p-power degree.

- **Theorem A.** A K-variety X has a K_(p)-point iff it has a closed point of degree prime to p, iff p ∤ ind(X). More precisely, v_p(ind X) is log_p of the least degree of an extension of K_(p) over which X has a point. **Odd-degree points are exactly H10(K_(2)).**
- **Theorem B.** ind ≡_T ⊕_p H10(K_(p)). The index of a variety is computed from oracles for finitely many Sylow fields, and each Sylow field reduces many-one to "p ∤ ind". So whether the index (or "index one") is decidable is a question about Sylow fields only.
- **Theorem C.** K_(p) is large (Riemann–Roch with a pole order prime to p). By Fehm's theorem, no infinite subset of K is Diophantine in K_(p). In particular ℤ is not, and no forcing or ℤ-definition argument can prove hardness for odd-degree points or for the index.
- **Theorem D.** For a genus-one curve C with class α ∈ H¹(K, E): C has a K_(p)-point iff α has trivial p-primary part. Selmer's cubic (p = 3), the Lind–Reichardt curve (p = 2) and Clark's curves (every K, p) are everywhere locally soluble with no K_(p)-point. So **K_(p) has no local-global principle**, unlike the totally real and totally S-adic fields. The genus-one fragment is decidable if Ш(E/K)[p^∞] is finite, which is not among the confirmed statements.

The (★) programme (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971) makes every number field Σ⁰₁-complete. The Sylow fields are the natural infinite algebraic fields at the edge of it: they are exactly the degree-unbounded case of the closed-point problem. (★) cannot reach them, because ℤ is not Diophantine there.

## What changed versus earlier packages

- **PointsOfPrimeDegreeAreUndecidableAndDivisibilityCofinalDegreeSetsAreDecidable** (companion). Its open case (iii) for degrees prime to p is identified here with one field.
- **RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField** (index / zero-cycles row) and round-four reports ("index hardness not obtained"). The index is now Turing-equivalent to the Sylow-field H10s. Their largeness explains why curve gadgets and forcing fail.
- **UniformDiophantineIntegersAcrossNumberFields** (no formula along large fields). The Sylow fields are a new family of large algebraic fields to which it applies, and they are the ones relevant to odd-degree points.

## Open questions

1. Is H10(K_(p)) decidable, for any K and p? In particular: are odd-degree points decidable over ℚ?
2. Is the genus-one fragment decidable unconditionally?
3. Does H10(K_(p)) depend on p (Turing degree), and does ℚ_(p) ≡ K_(p) when p ∤ [K:ℚ] extend to other K?

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971). A. Fehm (subfields of ample fields). S. Lang, J. Tate; J. W. S. Cassels; E. Selmer; C.-E. Lind, H. Reichardt; P. L. Clark; J. Cremona, T. Fisher, C. O'Neil, D. Simon, M. Stoll. Profinite Sylow theory (J.-P. Serre; L. Ribes, P. Zalesskii).
