# Sparse factors, determinant tests and products of irreducibles

These are informal mathematical proofs. They build on [Xuda Ye, Deterministic Factorization of Sparse Polynomials](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25) and [Bhargava, Hu and Shaaban, On Sparsity Gaps in Symmetric Polynomial Factors](https://arxiv.org/abs/2612.07697v1). The algorithmic results use Ye's section, residue and circuit reconstruction theorems. The two expansion results give direct proofs.

* [The determinant proof](Sections.md) gives deterministic rational factorization in $(d+1)^{O(d)}(h+1)^{O(d)}\operatorname{poly}(n,s,H)$ bit operations. Here $d$ is individual degree and $h$ measures the rank of short equal-sum relations in the support. Maximizing a determinant term either detects a new independent relation or certifies a surviving term. The proof recovers a small nonzero evaluation.
* [Additive structure](Sumsets.md) gives a second parameter, the doubling constant $K$. Over a fixed prime field the time is $K^{O_p(\log(d+1))}\operatorname{poly}(n,s,d)$, polynomial for bounded $K$.
* [Geometric factors](Arithmetic.md) gives minimal coefficient fields and a simultaneous description of good reductions by a finite étale algebra over the rationals. A separate finite-field argument recovers all Frobenius orbits from marked line roots.
* [Every proper divisor](Divisors.md) gives homogeneous rational examples with exactly $k$ absolute factors for any fixed $k\ge2$. Every nonconstant proper divisor has at least $s^{\Omega_k(d^{1/3}/\log d)}$ terms, where $s$ is the input term count.
* [Which products stay sparse?](Powers.md) classifies all exponent vectors for which some fixed positive power of the corresponding product has polynomially many terms along a sequence. Every saturated additive submonoid of the nonnegative orthant containing the all-ones vector occurs over every prescribed field.

The numerical degree matters throughout. The expansion lower bounds concern term tables. Whether deterministic circuit-output factorization is fixed-parameter tractable in the individual degree alone remains open in these arguments.
