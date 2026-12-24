# Two meanings of locality

Knowing the compatible chain maps of small intersections is stronger than knowing which of the small intersections are empty. For example take $N$ isolated vertices and let requirement $i$ delete vertex $i$. Every proper subfamily has a solution and the whole family has none. Yet the ordinary zero-dimensional chains of the individual constraints map into the ambient zero-dimensional chains with images the coordinate hyperplanes. Their intersection is zero, which detects the failure. The example already has dimension zero.

There is a different, sharp statement for equations where *emptiness of small subsystems* really does suffice.

**Theorem.** Fix a field of characteristic zero, $d$ variables, a common domain $\Omega$ in the affine space, and any family of polynomial equations of total degree at most $a$. Some subfamily of at most
$$
B=\binom{d+a}{a}
$$
has exactly the same solution set in $\Omega$. For any domain containing all nonnegative integer vectors of coordinate sum at most $a$, the bound is optimal even for preserving just emptiness.

**Proof.** Subtract the right side of each equation and choose a basis from the resulting polynomials for their linear span. There are $B$ monomials available. The zero set of a basis equals that of the full span.

For sharpness set $x_{d+1}=a-\sum_{i=1}^d x_i$. For each nonnegative integer vector $\alpha$ of length $d+1$ with sum $a$ take the equation
$$
\prod_{i=1}^{d+1}\binom{x_i}{\alpha_i}=0,
$$
using falling factorials divided by factorials. There are $B$ such equations. Their left sides sum identically to $\binom a a=1$ by the polynomial Vandermonde identity. This identity follows first for independent nonnegative integer arguments by counting subsets, hence as a polynomial identity on the infinite grid before the substitution. At the point with first $d$ coordinates those of $\alpha$, the left side indexed by $\alpha$ is one and every other left side vanishes. Deleting any one equation therefore restores feasibility. Denominators can be cleared. $\square$

The count concerns equations, not the length of witnesses. In particular a single equation already has subfamily size one at every degree. Compressing the number of equations gives no time bound for deciding that one equation over the chosen domain.
