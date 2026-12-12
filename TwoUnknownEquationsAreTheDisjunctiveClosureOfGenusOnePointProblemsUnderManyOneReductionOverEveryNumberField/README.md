# Two-unknown equations are the disjunctive closure of genus-one point problems under many-one reduction, over every number field

**Status: written proof, not independently audited.** Unconditional apart from the confirmed effective Mordell theorem, which is used only to decide components of genus ≥ 2.

## Summary

Over every number field K the following problems are Turing-equivalent, a single c.e. degree g_K (TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField):
- genus-one points GO(K), and the same with a finite exclusion GO^Z(K);
- points on curves CUR(K);
- one two-unknown equation D_2(K), and systems in two unknowns HTP_2(K);
- ranks.

The finer many-one structure inside this degree was open. This package settles part of it.

**Theorem 1 (many-one top).** GO^Z(K) ≤_m D_2(K), uniformly in K. Given a genus-one curve and a finite exclusion set, one computes a single polynomial F(x, y) that has a K-zero iff the curve has a K-point outside the set. The algorithm:
- passes to a finite birational plane model in which the excluded points go to infinity;
- removes the singular K-points whose preimages are all non-rational, one blow-up chart at a time;
- terminates because the total δ-invariant of the affine singularities drops at each step.

**Theorem 2.** CUR(K) ≡_m D_2(K) ≡_m HTP_2(K). Moreover D_2(K) ≤_dtt GO^Z(K): decompose the plane curve, decide genus 0 by Hasse–Minkowski and genus ≥ 2 by effective Mordell, and send each genus-one component to GO^Z. D_2 is closed under disjunction (F·G). So D_2(K) is, up to many-one equivalence, exactly the closure of GO^Z(K) under finite disjunction. Every c.e. member of the hub listed here many-one reduces to it, and BLIN_3(K) is at least as hard.

**Theorem 3 (conjunction inside one Jacobian).** Two genus-one curves with the same Jacobian and coprime periods have points simultaneously iff their contracted product (Baer sum) has a point, and the contracted product is computable. With the primary decomposition of the companion package, GO on a fixed Jacobian is many-one closed under coprime-period conjunction and splits into prime-power periods.

## What changed versus earlier packages

- **TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField**, open item "many-one degrees inside the hub": the many-one top among the c.e. members is identified as D_2(K) ≡_m HTP_2(K) ≡_m CUR(K), the disjunctive closure of GO^Z(K). Its Turing reductions CUR ≤_T GO^Z and HTP_2 ≤_T CUR become many-one.
- **GenusOneLayerTuringEquivalencesAndHypothesisLadder** (over ℚ, Turing and truth-table equivalences): many-one and disjunctive refinements, over every number field.
- **GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields**: the companion; its primary decomposition is combined here with Baer sums.

## Open questions

1. Is D_2(K) ≤_m GO(K)? Equivalently, up to the exclusion sets, is GO(K) many-one closed under disjunction? No gadget is known that builds a genus-one curve with a point iff one of two given genus-one curves has one.
2. Does {(E, k) : rank E(K) ≥ k} reduce many-one to D_2(K)? It needs conjunctions of independent point conditions.
3. Is BLIN_3(K) ≡_m D_2(K)? The known reduction BLIN_3 ≤ GO^Z is Turing.

## Credits

Alpöge et al. (Dec 2026, confirmed), statements 14–16; Bhargava–Burungale (2612.08971), through the hub package. D. Mumford (projective normality). E. Brieskorn and H. Knörrer (δ-invariants under blow-up). J. W. S. Cassels; S. Lichtenbaum.

Files: [Proof.md](Proof.md).
