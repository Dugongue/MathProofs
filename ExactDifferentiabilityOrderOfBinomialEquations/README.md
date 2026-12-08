# ExactDifferentiabilityOrderOfBinomialEquations

**Status: written proof, not independently audited.** Elementary: Taylor expansion, unique factorisation in C[z, z̄], a winding-number count, explicit homogeneous solutions.

## Question

Over the ring C^k(C) of k times continuously differentiable complex functions on the plane, the equation a^m b^n = z^j (m, n ≥ 2 coprime) has a polynomial solution when j ∈ mN + nN, and otherwise has solutions only up to some finite differentiability order. The package [DifferentiableSolutionsOneComplexVariable](../DifferentiableSolutionsOneComplexVariable/) bounded this order between ⌈j/(m+n)⌉ − 1 and j − 1 and asked for its exact value.

## Result

For a gap j of ⟨m, n⟩ let s_a be the least s ≥ 1 with j + ms ≡ 0 (mod n), s_b the least s ≥ 1 with j + ns ≡ 0 (mod m), and

 κ_0 = ⌈j/(m+n)⌉ − 1, κ_a = ⌈(j − m s_a)/n⌉ − 1, κ_b = ⌈(j − n s_b)/m⌉ − 1.

| Claim | Status |
|---|---|
| **Theorem.** The largest k for which a^m b^n = z^j has a C^k solution on C (equivalently, a C^k solution germ at 0) is max(κ_0, κ_a, κ_b) | PROVED |
| Lemma W. A C^k function, non-vanishing off 0, whose order-k Taylor polynomial has lowest non-zero degree d ≤ k, winds at most d times around 0 | PROVED |
| Optimal solutions: both factors homogeneous of degree j/(m+n), or one factor z̄^s (s = s_a or s_b) and the other homogeneous | PROVED |
| Example: a^{2k+2} b^{2k+3} = z^{4k²+6k+1} (Frobenius exponent) has exact order 2k − 1 for k ≥ 1 (previous lower bound k); a^m b^n = z has exact order 0 | PROVED |
| Decidability of Hilbert's tenth problem over C^k(C) for fixed finite k ≥ 1; computability of C^k branch classes at an atypical point in general; a C^k stratified smoothing lemma | OPEN |

## Method

If both factors had non-zero Taylor jets of order k, the leading homogeneous parts would satisfy F_a^m F_b^n = z^j in the polynomial ring C[z, z̄], forcing j ∈ mN + nN. If both jets vanish, size alone gives (m+n)k < j. If only b has a jet, of lowest degree d, size gives mk + nd < j, and the winding lemma |wind b| ≤ d together with the winding equation m·wind(a) + n·wind(b) = j forces wind(b) to be negative with |wind b| ≥ s_b. The bound is attained by explicit homogeneous solutions such as a = z̄^{s_a}, b = ρ^{(j − m s_a)/n} e^{i(j + m s_a)θ/n}.

## Open questions

1. For fixed finite k ≥ 1, is Hilbert's tenth problem over C^k(C) (with z) decidable? The theorem settles the binomial equations; general systems need the C^k branch classes at atypical points.
2. Extend the exact order to a^m b^n = z^j u with u a non-vanishing germ, and to systems with several binomials.
3. A computable bound K_P for the order beyond which C^k-solvability equals C^∞-solvability, for general systems.

## Credits

- J. J. Sylvester (gaps of two-generator semigroups).
- Builds on the repository package [DifferentiableSolutionsOneComplexVariable](../DifferentiableSolutionsOneComplexVariable/).

See [Proof.md](Proof.md).
