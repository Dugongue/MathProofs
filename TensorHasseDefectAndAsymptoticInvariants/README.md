# Undecidable Hasse defect for tensor rank, asymptotic graph-tensor invariants, Mycielski capacity gain, and noncommutative rank

Four notes, a second set after the package TensorLocalGlobalAndPadicClosures. They combine results in this repository with the textbook *Arithmetic Tensor Geometry Done Right*, building on recent additions: FixedFormatRationalTensorRankIsUndecidable, GeometricRankIsNPHard and AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard.

**Status:** informal, for review. Not independently audited. The C++ programs beside the notes are sanity checks only, and no proof depends on them.

## Results

| Note | Main result | Status |
| :--- | :--- | :--- |
| [HasseDefectOfRationalTensorRankIsUndecidable](HasseDefectOfRationalTensorRankIsUndecidable.md) | One fixed format, integer tensors T(c) with entries polynomial in c. Their rank is r over R, every Q_p, Z_p, the adeles, Q(√2) and Q((ε)), and their border rank over Q is ≤ r. Rank over Q is r exactly on a fixed Σ⁰₁-complete set of c. So whether the Hasse principle holds is Σ⁰₁-complete. Same for integral rank (unconditional) and for Waring rank of cubic forms. Asymptotic rank always satisfies the local–global principle. A 3×3×6 dictionary with plane cubics; explicit cube with det = 15(3x³+5y³+22z³). | Proved. The rational case uses Bhargava–Burungale (Z Diophantine in Q). Shitov's construction (arXiv 1611.01559) is the base. The 3×3×6 example is conditional on 3x³+5y³+22z³ = 0 having no rational point. Fixed-format border rank over Q is open. |
| [AsymptoticInvariantsOfGraphTensors](AsymptoticInvariantsOfGraphTensors.md) | On the graph tensors where geometric, slice and partition rank equal the vertex cover number (NP-hard), the asymptotic subrank, slice rank, geometric rank and border subrank all equal 2^σ(G), an entropy program computable in polynomial time. All support and quantum functionals are evaluated exactly. Border subrank = matching number < vertex cover number on C₅ ⊔ jK₂ and C₃ ⊔ jK₂. | Proved. The general tight-support formula is already in ComplexityBridges and StrengthRankFallout; new here are its evaluation on this family and the consequences. NP-hardness of order-3 border subrank over C is open. |
| [MycielskiGainForShannonCapacity](MycielskiGainForShannonCapacity.md) | For F = P₁ ⊔ … ⊔ P_m, Θ(K(F))^N ≥ (Σ α(P_j^k)^{1/k})^N + 1 with explicit N. The Mycielski-type graph gains capacity whenever the parts attain their capacities finitely and capacity is additive, even when Θ(F) is not attained. This settles Lavi–Sason §8 item 2 for every family they propose, and extends Csonka–Simonyi (arXiv 2312.09224) Thm 1. | Proved. Csonka–Simonyi open problem 4 for arbitrary graphs is open. |
| [NoncommutativeRankAndPadicClosuresBeyondTori](NoncommutativeRankAndPadicClosuresBeyondTori.md) | ncr ≤ cr + f(⌊cr/2⌋) ≤ 2cr − s₂(cr) for matrix spaces, with exact f(1..4), f(6), f(7). The bound ⌈d/2⌉ ≤ dim Γ̄ holds for every commutative linear group over Q. For non-CM elliptic curves of rank ≥ 3, Poonen's Question 3.3 fails unconditionally (5077a1: 3 vs 2). Under [LG], the largest d for a closure of dimension δ is exactly f(δ), so ratio 2 is never attained. | Proved except where marked conditional on [LG] or on p-adic transcendence statements for elliptic logarithms. ncr < 2cr is due to Derksen–Makam (arXiv 1606.06701). |

## Open questions

- Is fixed-format border rank over Q decidable?
- Does 3x³ + 5y³ + 22z³ = 0 have a rational point? If it does not, the cube above is an explicit 3×3×6 Hasse failure.
- Is border subrank of 3-tensors over C NP-hard? Is the border subrank of T_G equal to the matching number for every G? The first open cases are W ⊕ W and C₇.
- Mycielski gain for arbitrary graphs. Is Θ of the Kneser-graph complement equal to n/k for all n ≥ 2k?
- Poonen's question for abelian varieties: it needs a p-adic Waldschmidt–Masser bound for elliptic logarithms with constant 1/2.

## Credits

Textbook: *Arithmetic Tensor Geometry Done Right*. [LG] and the other bracketed labels are OpenAI's announced 2026 preprints; statements using them are marked conditional. Other inputs: Shitov; Bhargava–Burungale; Lind and Reichardt; Bhargava–Ho; Strassen; Christandl–Vrana–Zuiddam; Csonka–Simonyi; Lavi–Sason; Derksen–Makam; Poonen; Dasgupta.
