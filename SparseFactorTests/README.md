# Determinant tests and sparse factorization in every characteristic

These informal proofs study [Ye's individual-degree conjecture](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper) over the rationals and each fixed prime field. The output consists of division-free arithmetic circuits for the irreducible factors, multiplicities and scalar. Let $\ell$ be sparse input length and $d$ the largest exponent of any variable.

**Main result.** For total degree at most $D$ complete deterministic factorization takes $g_K(D)\ell^C$ bit operations with an absolute exponent $C$. More generally the bound is $f_K(d,b,t)\ell^C$ when every exponent vector differs from one of $b$ centers in at most $t$ coordinates. Thus the result allows dense monomials and arbitrarily many short additive relations. The centers need not be given.

1. [Faithful coordinate restrictions](Compression.md) preserve all relations among a bounded tuple of sparse polynomials. A greedy algebraic matroid test and ordering by incidence keep the polynomial exponent independent of the recursion depth.
2. [Recombination by squares](Squares.md) reduces the general problem to bounded-degree polynomial identities in one- and two-axis coefficient lists. Full line multiplicities and rational linear spans of passing selections work even when the characteristic divides a multiplicity. This proves the main result using the first argument.
3. [Determinants on a tree](Determinants.md) extends the [earlier rank-dependent test](../SparseFactorProfiles/Sections.md). Only the dimension of overlap across a cut is charged. The proof includes actual point recovery and a version learning relations as needed. This gives another sufficient condition in both field settings.
4. [A sharp threshold](Threshold.md) shows that fewer than $2N$ terms in affine support dimension $N\ge2$ force a single absolute prime up to monomial and Frobenius powers, over any field.

For instance, all squarefree quadratics on $n$ variables have total degree two, while the complete set of pair exponents supports arbitrarily many independent parallelogram relations. For an unbounded-total-degree example, use arbitrary subsets of the Boolean cube within a fixed distance of either the all-zero or all-one vector, and append a fixed number of columns with arbitrary exponents through $d$. The centers extend by zeros with a corresponding fixed increase in radius.

The unrestricted conjecture remains open in these proofs. Bounded individual degree alone gives no fixed total degree or Hamming cover of bounded size and radius. The algorithmic arguments use Ye's line specialization, reconstruction and descent results. They give no lower bound on the possible efficiency of a different method.
