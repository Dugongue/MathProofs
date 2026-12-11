# The complexity of Manin's Theorem A: NP for fixed dimension, and no polynomial-time computation of [X,Y]^f

**Status.** Informal, not independently audited. Theorems 1 and 4 are proved modulo the polynomial-time hypothesis (PT) stated below. Theorems 2 and 3 are unconditional, apart from the standard P ≠ NP and FP ≠ #P conditions where these are named.

**Problem addressed.** F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), arXiv:2007.10632, §1.3 (computational complexity). Unlike the polynomial algorithms of Čadek et al. for fixed dimension, Theorem A comes with no complexity bound. The question here is the true complexity of the two halves of Theorem A, for fixed Y and for Y given as input with d fixed:

- (i) deciding extension when cd(X,A) ≤ d+1;
- (ii) computing [X,Y]^f, as a set with a virtually free and faithful action, when cd(X,A) ≤ d.

In particular: is (ii) polynomial for fixed Y and d, as in the stable range?

## Setting

EXT_d is the problem whose inputs are a finite simply connected simplicial complex Y that is rationally an H-space through dimension d (condition (∗)), a finite simplicial pair (X,A) with cd(X,A) ≤ d+1, and a simplicial map f: A → Y. The question is whether f extends to X. EXT(Y) is the same problem with Y fixed. Sizes are numbers of simplices, and integers are written in binary.

**(PT).** For fixed d, the constructions used by Manin's algorithm are polynomial-time on inputs with polynomial-time homology. These are: the Postnikov stages of Y; products, mapping cylinders and maps between such simplicial sets; the d-truncated Moore–Postnikov tower of a map between them and its diagonals; and, for Theorem 4 only, the relative homotopy test. The status of each part is as follows.
- The Postnikov part is proved in Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv:1211.3093, Theorems 1.1, 1.2 and 4.1, with closure under products, algebraic mapping cones and twisted products in §3 (opened).
- The Moore–Postnikov part is Čadek–Krčál–Vokřínek, arXiv:1307.6444, Theorem 3.3 and Proposition 3.7. Its polynomial-time version is proved in §8, Theorem 8.3, for finite simply connected Y and B (opened).
- The homotopy test is Filakovský–Vokřínek, arXiv:1312.2337, Theorem C (C.1). It is polynomial when dim A and dim X are fixed, and is stated there for finite simplicial sets (opened).

(PT) assumes these bounds persist when the finite inputs are replaced by simplicial sets with polynomial-time homology. Manin's algorithm already uses the same constructions on these inputs, but only for computability.

## Results

**Theorem 1 (uniform NP membership; modulo (PT)).** For every fixed d ≥ 2, EXT_d ∈ NP. The certificate has two parts. The first is a coset representative a ∈ G = ⊕_{n≤d} H^n(X,A; π_n(Y)) with coordinates in [0, r_d). The second is a lift of ψ₀ + a through the Moore–Postnikov tower of v_d: Y_d → H_d, whose fibres have finite homotopy groups. Here ψ₀, u_d, v_d and r_d are the data of Manin's §4 with the explicit multipliers of [ManinTheoremAEffectiveBounds](../ManinTheoremAEffectiveBounds/README.md). Their bit lengths are polynomial in |Y| for fixed d.

**Theorem 2 (3-colouring is extension into a Moore space).** Let M = M(Z/3, 2) = S² ∪₃ e³. It is a 3-cell complex with finite homotopy groups, so it is rationally contractible and satisfies (∗) for every d. For every finite graph Γ = (V,E) one can build in linear time a 4-dimensional simplicial pair (X_Γ, S²) and a fixed map f: S² → M with the following properties.
- (a) f extends to X_Γ iff Γ is 3-colourable.
- (b) The set of classes in H²(X_Γ; F₃) realized by extensions of f, ρ([X_Γ, M]^f), is in canonical bijection with the proper 3-colourings V → F₃ of Γ.

The same holds with M replaced by S² ∪_{3η} e⁴, which satisfies (∗) through d = 4.

**Theorem 3 (complexity of (i) and (ii)).**
- (i) EXT_2 is in P. For every fixed d ≥ 3, EXT_d is NP-complete. Hardness holds already for the single fixed target M and pairs of dimension 4; membership is Theorem 1. For fixed Y, EXT(Y) is in NP unconditionally (prior result, see Prior art).
- (ii) For every fixed d ≥ 4 and the fixed target Y = M, deciding [X,Y]^f ≠ ∅ on pairs with cd(X,A) ≤ 4 ≤ d is NP-complete. Counting the realized classes ρ([X,Y]^f) ⊆ H²(X; F₃) is #P-hard under parsimonious reductions.
- Hence the answer to Manin's question is no. Unless P = NP, there is no algorithm that, for fixed Y and fixed d, computes a description of [X,Y]^f for cd(X,A) ≤ d in time polynomial in the size of (X,A,f), in any output format from which emptiness can be read off in polynomial time. Unless FP = #P, the same holds for formats from which the realized degree-2 classes can be counted. In Manin's own format (orbit representatives and stabilizers) the answer is no unconditionally, because the output can have 2^{Ω(|X|)} orbits for a fixed Y (Proposition EXP, prior art).

**Theorem 4 (matching upper bound for (ii); modulo (PT)).** Use Manin's algorithm with the explicit multipliers and the corrected coset set S = {ψ₀ + φ_N} of the companion package, on pairs with dim X ≤ D for a fixed D ≥ d. For fixed Y it runs in time 2^{O(|X|)}, which matches the 2^{Ω(|X|)} output lower bound up to the constant in the exponent. For Y given as input with d fixed, it runs in time 2^{poly(|X|+|Y|)}.

So the stable-range polynomiality of Čadek et al. does not extend to Manin's range in general. Extension (i) moves from P (stable range) to NP-complete, and the classification (ii) moves from polynomial to exponential output, already for a 3-cell rationally contractible target. That target lies in Brown's 1957 case (a) of Manin §1.1, so Brown's computability theorem cannot be made polynomial either, unless P = NP.

## Prior art

- **Fixed-target NP membership.** [FiniteCongruenceModel.md](../ManinExtensionProgram/FiniteCongruenceModel.md) and [EffectiveCongruenceTables.md](../ManinExtensionComplexity/EffectiveCongruenceTables.md) prove EXT(Y) ∈ NP, with unrestricted preprocessing in Y. Theorem 1 is the uniform version for fixed d.
- **NP-completeness in dimension 4.** [ManinExtensionComplexity](../ManinExtensionComplexity/README.md) (first unstable trichotomy) and [FourDimensionalTrichotomy.md](../ManinExtensionComplexityAndFibrewise/FourDimensionalTrichotomy.md) (Theorem C) prove NP-completeness for S² ∪_{mη} e⁴ with m ≥ 3, using CSP and Siggers arguments. [TwoDimensionThresholds.md](../ManinExtensionComplexity/TwoDimensionThresholds.md) gives a rationally contractible NP-hard target. Theorem 2 is a shorter, parsimonious reduction with an explicit 3-cell target, which also gives #P-hardness.
- **Finite Postnikov pieces and counting.** [GeneralPostnikovComplexity](../GeneralPostnikovComplexity/README.md) (finite Postnikov pieces: P if H-space, NP-complete otherwise) and [LiftingCountingCutoff](../LiftingCountingCutoff/LiftingCountingCutoff.lean) (FP versus #P for counting lifts with finite fibres) contain more general dichotomies. Applied to the 3-type of M, they also give hardness. Theorem 2 is an explicit instance with a direct proof.
- **Output size.** Proposition EXP in [RingCoefficientsAndOutputSize.md](../ManinExtensionComplexityAndFibrewise/RingCoefficientsAndOutputSize.md) gives at least 3^{n−2} orbits for #ⁿCP² → S² ∪_{3η} e⁴.
- **Polynomiality in the stable range.** Čadek et al., arXiv:1211.3093, Corollary 1.3 and Theorem 1.4.

## Open questions

- For a fixed Y with (∗), classify EXT(Y) into P versus NP-complete. The repository's trichotomy settles the first unstable dimension, and finite Postnikov pieces are settled. The general rationally split case with free homotopy is open. A natural conjecture is that EXT(Y) is in P iff the finite congruence template of Y has a Mal'cev polymorphism compatible with its integral part.
- Whether (ii) is polynomial at d = 3, that is for cd(X,A) ≤ 3 and dim 3 just above the stable range of a simply connected target.
- Remove (PT): prove the polynomial bounds of arXiv:1307.6444 §8 and arXiv:1312.2337 Theorem C for inputs with polynomial-time homology.
- Complexity when d is part of the input; computing π_d(Y) is already #P-hard (Anick, cited by name, not opened).

## Credits

F. Manin (Theorem A and its algorithm). M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek, U. Wagner; M. Filakovský, L. Vokřínek (polynomial-time effective homotopy). Earlier packages of this repository for fixed-target NP membership, the dimension-4 trichotomy and Proposition EXP.
