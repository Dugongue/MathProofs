# Topological immersion in even codimension: a smooth/topological split

**Theorem T1 (proved, modulo the cited theorems).** Fix an even c ≥ 6 and m ≤ 5c/2 − 5. Topological immersibility in R^{m+c} of closed oriented smooth m-manifolds, with any fundamental group, is decidable. The algorithm exists for each fixed (m, c) but is not constructed uniformly.

**Corollary (smooth/topological split).**
- **Simply connected sources.** For even c ≥ 14 and 2c+2 ≤ m ≤ 5c/2 − 5, smooth immersibility is c.e.-complete by the [base theorem](../SmoothImmersionCutoff/README.md), while topological immersibility is decidable. The first case is 30-manifolds in R⁴⁴.
- **Any fundamental group.** For even c ≥ 12 and 2c+1 ≤ m ≤ 5c/2 − 5, the same split holds, by [AnyFundamentalGroup.md](AnyFundamentalGroup.md).

So the Euler-square mechanism is a smooth phenomenon:
- PL immersion in codimension ≥ 3 is decidable (Manin–Weinberger);
- topological immersion is decidable in the window above;
- smooth immersion is c.e.-complete there.

## Sources
- Galatius–Randal-Williams, [arXiv:2208.11507](https://arxiv.org/abs/2208.11507), Thm 1.1: Q[e², p_1, p_2, …] → H*(BTop(2n); Q) is injective for 2n ≥ 6. In particular e² ≠ p_n. Cohomology alone does not give decidability.
- Krannich–Randal-Williams, [arXiv:2109.03500](https://arxiv.org/abs/2109.03500), Thm C: for n ≥ 3, (e, p): BSTop(2n) → K(Q, 2n) × BSTop is rationally (5n−5)-connected.
- Kupers: BTop(2n) has finite type for 2n ≥ 6.

## Proof sketch

1. **Immersion theory.** By the topological form of Hirsch–Smale (Lees; Kirby–Siebenmann), M immerses topologically in R^{m+c} iff its stable topological normal bundle reduces to BSTop(c).

2. **No quadratic constraint.** Put c = 2n. By Krannich–Randal-Williams, BSTop(c) → K(Q, c) × BSTop is rationally (5c/2 − 5)-connected.
   - With finite type, the homotopy fibre has finite homotopy groups through degree 5c/2 − 6.
   - For m ≤ 5c/2 − 5, every lifting obstruction is torsion.
   - Rationally, every Euler class is allowed: the smooth relation p_{c/2} = e² does not hold in this range.

3. **Periodicity.** Run the algorithm of the base theorem, §5, with the Euler coordinate as the only free variable. The periodicity lemma gives an effectively bounded union of cosets of L·H^c(M), each needing one finite lifting search. No Diophantine step is required.

4. **Non-uniformity.** The algorithm needs a finite Postnikov model of BSTop(c) → BSTop through degree m+1. This model exists by finite type, but no algorithm for it is known. For fixed (m, c) it is a finite constant. ∎

## Codimension two

Top(2) ≃ O(2), by Kneser, so BSTop(2) ≃ BSO(2) and p_1 = e² holds for topological plane bundles. Top/O is rationally trivial. So the test equations hold for any topological rank-2 reduction, and the codimension-two topological cutoffs equal the smooth ones:
- c.e.-complete for m ≥ 5 with any fundamental group;
- c.e.-complete for m ≥ 6 for simply connected sources.

## Open
- **c = 4.** Neither cited theorem covers BTop(4).
- **The window 2c+1 ≤ m < 5c/2 − 4 for 6 ≤ c ≤ 12.** Hardness would need a new rational relation of BSTop(c), quadratic in e and visible on Hurewicz images.
- **m ≥ 5c/2 − 4.** This needs the rational homotopy of BSTop(c) beyond the known range.

## For review
- Lees' theorem in this form for closed sources.
- The connectivity convention in Krannich–Randal-Williams, Thm C.
- Finiteness of the fibre groups through the range.
