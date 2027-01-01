# Sparse factorization from affine dimension and local additive relations

These informal proofs study [Xuda Ye's individual-degree conjecture](https://github.com/xuda-ye-math/Polynomial-Sparse-Factor/tree/0aa8eaab2d8acda96fafc57511b7500fae45cd25/Paper). Write $s$ for the number of terms, $N$ for the affine dimension of their exponent vectors over the rationals, $d$ for the maximum individual degree and $\ell$ for the sparse bit length. Outputs use division-free circuits, multiplicities and scalar.

**A case requiring neither bounded total degree nor a tree decomposition.** Over the rationals, for each fixed $0<\delta<1/2$ there is a deterministic complete factorization algorithm in $g_\delta(d)\ell^C$ bit operations for

$$
 N>0,\qquad s/N\le 2^{(\log_2(2s))^{1/2-\delta}}.
$$

This includes every fixed linear bound $s\le cN$ apart from possibly finitely many support sizes, handled directly with dependence on $c$. The result also holds over fixed prime fields subject to the characteristic or residue conditions below.

* [Two large factors force many terms](Faces.md) proves that every split has a side of affine dimension at most $64s/N$ in characteristic zero or greater than $d$. The proof finds a triangular face on which both sides would have to contribute. A separate residue criterion covers some smaller characteristics.
* [One small slice](Slices.md) captures all the small factors simultaneously. An entropy argument locates it, and approximate convex combinations, interpolation and pseudo-division recover the exact factors. The proof uses [Bhargava, Saraf and Volkovich](https://arxiv.org/abs/1808.06655) and Ye.
* [Popular differences](Directions.md) treats **arbitrary inputs** over the rationals and every fixed prime field. It extracts all factors of dimension at most $r$ with exact multiplicities in $f_K(d,r)\ell^C$ time. The residual quotient is returned by a circuit. The input itself can have arbitrarily large dimension.
* [Learning additive relations locally](Collisions.md) gives an independent route to complete factorization in both field settings. The parameter controls how many other terms can interact with a term in primitive short equalities. The algorithm discovers the needed equalities and obtains a nonzero point by increasing an integer squared norm.
* [Combining coordinate structures](Mixed.md) allows one block of variables to have a bounded Hamming cover and the remaining block to admit a bounded-width or local-relation test. Neither condition has to hold on the full support.

The unrestricted conjecture remains open here. In particular the residual quotient in the extraction theorem may still have several large factors. The characteristic restriction in the geometric proof cannot simply be dropped, as $L^p-L$ shows for a long sum of variables $L$.
