# Rank-gap crossovers: two deductions and their limits

Let L be a matrix space over a field F, with commutative rank crk(L) and noncommutative rank ncrk(L). The statements below use Tomar's results as inputs; they are deductions from the cited preprints, not independent verification of those preprints.

## Poonen's algebraic bound

In the setting of Ganz, *Computing bounds for p-adic closures of rational points*, Theorem 1.1, let A be the rational matrix space constructed from the given commutative group and rational points. Write rho = crk(A) and b for Poonen's algebraic bound. Ganz proves b = ncrk(A). Therefore Tomar's Theorem 1.2 gives, for rho >= 7,

    b <= 2 rho - floor((log_2 rho)/3) - 2.

For rho = 0,...,8, the respective upper bounds on b are 0, 1, 3, 4, 6, 7, 10, 11, 13. These are universal upper bounds at fixed rho, not assertions that every such A attains them. More generally b <= M(rho), where M is Tomar's maximum over all matrix spaces of commutative rank rho.

At primes satisfying the compactness hypothesis of Ganz's Theorem 1.1, the analytic closure dimension a_p obeys a_p <= rho <= b. The identity

    b - a_p = (b - rho) + (rho - a_p)

shows why the bound on b at fixed rho does not determine the analytic gap. No equality a_p = rho is assumed here.

## An integral blow-up consequence

Tomar proves that his integer Toeplitz blow-up B_p has determinant +1 or -1. For every unital commutative ring R, its image in Mat_N(R) is invertible: the adjugate identity B_p adj(B_p) = det(B_p) I gives an inverse after applying Z -> R. This statement concerns this matrix, not every matrix attached to an integral tensor construction. For example, 2 B_p has full rank over Q but reduces to zero over F_2. Unimodularity of B_p alone cannot rule out coefficient-induced rank drops in another construction.

## Parameter distinction

Tomar follows Moshkovitz and Zhu in defining partition rank for a matrix of multilinear forms by outer products with the row and column factors separated. Ordinary tensor partition rank permits any nontrivial bipartition. The sharp 2^d examples for the matrix parameter do not by themselves prove sharp ordinary tensor partition rank.

These deductions establish no canonization algorithm, partition-rank undecidability, PIT derandomization, group or graph isomorphism algorithm, BSD result, percolation inequality, or quantum-code parameters. Each would require a separate reduction or proof.

References:

- Tejasvi Singh Tomar, *Super-Logarithmic Gaps for Non-Commutative Rank, Dimension-Dependent Bounds, and Tightness of the Multilinear Partition-Rank Constant 2^d*, Hexagon 2612.04951v1, Theorems 1.1 and 1.2. https://hexagonmath.org/2612.04951v1
- David Ganz, *Computing bounds for p-adic closures of rational points*, Hexagon 2612.01545v1, Theorem 1.1. https://hexagonmath.org/2612.01545v1
- Guy Moshkovitz and Daniel G. Zhu, *Schur complements for tensors and multilinear commutative rank*, arXiv:2603.11038. https://arxiv.org/abs/2603.11038
