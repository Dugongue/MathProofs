# Weak width three Boolean promise CSPs: degree, complexity classes and symmetric computation

Status: **written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

This package crosses the weak 3-CNF promise-CSP dichotomy of Peng–Wu (Hexagon 2612.00857) and their degree-four/five layered-hardness theorem (Hexagon 2612.01069) with F₂-degree, fine-grained complexity classes (using NL = UL), symmetric computation (counting width, sum-of-squares, Sherali–Adams, symmetric circuits), the graph PCSP theorem of Brakensiek–Guruswami–Kozik–Ren, and the box complexity of Manin bilinear systems.

**Theorem 1.** For Boolean templates of weak width three whose polymorphisms have bounded F₂-degree, there are exactly three outcomes:
- a constant homomorphism, in which case the problem is in AC⁰;
- the exact minion of odd F₂-affine combinations, in which case the problem is ⊕L-complete and lies in rank logic but not in FPC;
- NP-completeness.

This settles every fixed degree inside the class. 2612.01069 does degree ≤ 4 for all templates and leaves degree 5 open.

**The affine row.** The affine row is where symmetric methods fail. Gaussian elimination solves it in ⊕L, yet it needs sum-of-squares degree and Sherali–Adams level Ω(n). It has counting width Θ(n) and needs symmetric threshold circuits of size 2^{n^{1−o(1)}}. Within the class, four properties single out the same templates:
- tractable but not in FPC;
- tractable but needing linear SoS degree;
- ⊕L-complete;
- exactly the affine minion.

**Other results.**
- The tractable rows sit in AC⁰, NL = UL ⊆ ⊕L, ⊕L, NC² and P.
- The cubic polar lemma of 2612.01069 is sharpened from sr ≤ 21·epr to sr ≤ 12·epr.
- For Manin bilinear systems, every relaxation between the box and Z is NP-complete, uniformly in B.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Bounded-degree trichotomy.** Let T have weak width three, with deg_{F₂} of every polymorphism ≤ d. Then T falls in exactly one case: (i) a constant homomorphism (AC⁰, Datalog); (ii) Pol(T) = {h ∘ odd sums} exactly, with h unique, ⊕L-complete, in FPR({2}) but not FPC; (iii) NP-complete. Hence every tractable, non-constant, non-affine weak-width-three template has polymorphisms of unbounded degree. | PROVED (from 2612.00857) |
| 2a | **Complexity map of the positive rows.** Constant: AC⁰. M₃: NL = UL ⊆ ⊕L. P₃: ⊕L. T₅: NC². A₃, O₃, L, H: P. | PROVED (NL = UL proved in Hoza, ECCC TR26-323) |
| 2b | The affine row (P₃ passes; constant, A₃, O₃, M₃ and {P₃, T₅} all fail) is **⊕L-complete** under logspace reductions. | PROVED |
| 2c | Every template in the constant, M₃ or P₃ case is in ⊕L. | PROVED |
| 3a | **The affine row needs SoS degree Ω(n) and Sherali–Adams level Ω(n).** Proof: a polynomial lift of the Grigoriev–Schoenebeck 3-XOR pseudo-expectations through the gadget reduction of 2612.00857. | PROVED |
| 3b | The affine row has counting width Θ(n). | PROVED modulo Dawar–Wang (linear counting width of 3-XOR) |
| 3c | Symmetric threshold circuits for the affine row have size 2^{n^{1−o(1)}}, although the row is in ⊕L. | PROVED modulo Dawar–Wang and the Anderson–Dawar support theorem |
| 4 | The meta-problem (branch and logic level of a given weak-width-three template) is decidable in polynomial time. | PROVED |
| 5 | **sr(T) ≤ 12·epr(T)** for symmetric alternating trilinear forms over F₂. This improves 21 in 2612.01069, Lemma 2.1. | PROVED |
| 6.1 | For every nonzero bilinear B and every K with box ⊆ K ⊆ Z^N, "B-system box-solvable vs no solution in K" is NP-complete. No relaxation inside Z helps, uniformly in B. | PROVED (from FeasibleManinBilinearSystems Thm 2.1(a)) |
| 6.2 | Boolean weak width ≤ 2 is always in NL = UL. On domains of size ≥ 3, binary weak relations are NP-hard for every non-bipartite H → G with G loopless (graph PCSP theorem, proved in Brakensiek–Guruswami–Kozik–Ren, Hexagon 2611.01095). | PROVED |
| Q1 | Dichotomy for weak width four with arbitrary strong relations | OPEN |
| Q3 | Promise Manin systems: box-solvable vs not Q-solvable | OPEN |

## Idea

- **Theorem 1.** Each non-affine test of 2612.00857 passes only by producing a family of polymorphisms:
  - AND_n and OR_n;
  - odd majorities;
  - thresholds at 1/3 and 2/3;
  - alternating thresholds.

  By Lucas' theorem, a symmetric Boolean function of F₂-degree ≤ d is periodic in the Hamming weight with period 2^{⌈log₂(d+1)⌉}. Thresholds are not periodic, so all these families have unbounded degree. Under a degree bound only parity can pass, and the parity-isolation argument of 2612.00857 then pins the minion down exactly.
- **Theorem 3(a).** The 16-element gadget A^{E_b} of 2612.00857 admits a canonical strong extension of each satisfying terminal assignment: evaluation at the matching row. This extension is given by polynomials of degree ≤ 3 in the terminals, so degree-D pseudo-expectations pull back with degree loss of a constant factor.
- **Theorem 5.** Write xᵀMz = S(x, x, z) for the symmetrized completion S. Two thirds of the slice covectors of S see only x, and one third see only z. This gives rk M ≤ 3a instead of 6a.

## Open questions

1. A dichotomy for weak width four, with arbitrary strong relations.
2. Lower bounds for the other rows: P-completeness of some Horn or LP row, hardness of the T₅ row above L, NL-hardness of the M₃ row.
3. Promise Manin systems over Q: box-solvable versus not Q-solvable, for fixed B.
4. The optimal constant in sr ≤ c·epr (for example, is c = 3 achievable?).
5. A bounded-degree trichotomy beyond weak width three. Degree 5 in general is open in 2612.01069.

## Credits

Hexagon works:
- Q. Peng and P. Wu, *A dichotomy for Boolean promise constraints with weak 3-CNF relations*, Hexagon 2612.00857.
- Q. Peng and P. Wu, *Boolean promise CSPs in degrees four and five: tensor lifting and layered hardness*, Hexagon 2612.01069.
- J. Brakensiek, V. Guruswami, M. Kozik and A. Ren, *Approximate coloring is a promise CSP*, Hexagon 2611.01095.

Cited authors:
- Brakensiek, Guruswami, Wrochna and Živný (BLP+AIP).
- Banakh and Kozik (injective layered hardness).
- Buntrock, Damm, Hertrampf and Meinel (⊕L-completeness of F₂-linear systems).
- Hoza (NL = UL), with Reinhardt and Allender.
- Grigoriev, and Schoenebeck (SoS lower bounds for 3-XOR).
- Dawar and Wang (counting width).
- Anderson and Dawar (symmetric circuits).
- Atserias, Bulatov and Dawar.
- Mulmuley, and Ibarra, Moran and Rosier (rank in NC²).
- F. Manin (Conjecture 7.2).
