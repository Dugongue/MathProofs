# A shift estimate for reducible modules in ordered bases

Fix any decomposition into irreducible summands, list their bases consecutively, and in each summand take the product Gelfand–Tsetlin order in [the question](README.md). Different copies are listed separately. The order among the summands can be arbitrary. As in [Theorem 1](Size.md), let $M$ be the common positive dimension.

**Theorem 3.** For this ordering, every admissible pencil, with arbitrary multiplicities, satisfies
$$
 \max_T\operatorname{rank}\big(F(T)-Z_M F(T)Z_M^{\mathsf t}\big)
 \ \ge\ \frac{M^{1-1/(n-1)}}{6n^4}\qquad(n\ge3).
$$
Here $Z_M$ is the one-step nilpotent downward shift. The estimate uses the order inside the bottom $\mathrm{SL}_2$ strings. It is unchanged by rescaling individual basis vectors.

## Proof

Restrict the third factor to the $\mathrm{SL}_2$ acting on its first two coordinates. With all but the bottom pattern entry fixed, the Gelfand–Tsetlin basis gives a contiguous string of $\mathrm{SL}_2$ type $\operatorname{Sym}^j\mathbb C^2$. Indeed the last two rows of the pattern have entries $(a,b)$ and $m$ with $b\le m\le a$. The string has $j=a-b$ and weights $2m-a-b$. Thus in increasing order the positions $u=0,\ldots,j$ in each string have weights $-j+2u$. In particular the last vector of every string has nonnegative weight. This holds in both spaces, including for strings of length one.

Fix first-coordinate vectors $e_1$ in the first two defining factors and set
$$
 L_+=F(e_1\otimes e_1\otimes e_1),\qquad
 L_-=F(e_1\otimes e_1\otimes e_2).
$$
Both have rank at least $M/n^3$. The $n^3$ standard tensor slices are in a single group orbit and some linear combination has rank $M$. The maps $L_+,L_-$ shift weights by $+1,-1$ respectively.

By the $\mathrm{SL}_2$ Clebsch–Gordan rule the only possible pairs of string types are $j\to j+1$ and $j\to j-1$, the latter for $j\ge1$. On each such pair the intertwiner has a matrix $C_{j,+}$ or $C_{j,-}$ between multiplicity spaces, tensored with the unique elementary intertwiner up to scale. More explicitly identify each source string with homogeneous polynomials of degree $j$ in variables $x,y$, its position $u$ corresponding up to a nonzero factor to $x^u y^{j-u}$. The plus map for input $e_1$ is multiplication by $x$. The minus map for input $e_2$ is, up to sign, differentiation by $x$. The nonzero factors absorbed into these identifications only rescale the selected rows and columns.

Put $d=\max j$ among the source strings. Summing the ranks of the blocks of $L_+$ gives
$$
 M/n^3\le \operatorname{rank}L_+
 \le(d+1)\sum_{j,\pm}\operatorname{rank}C_{j,\pm}.
$$
Choose a sign and a residue class of $j$ modulo three carrying at least one sixth of the sum. We exhibit the indicated ranks in one submatrix of the displacement. For a matrix $L$, the subtracted entry at a row and column is its entry at the two immediate predecessors, interpreted as zero when a predecessor is absent.

* For sign $+$, use $L_+$. Take columns at $u=0$ in the selected source strings and rows at position $1$ of the corresponding target strings of type $j+1$. The column predecessor, when present, ends a string and has nonnegative weight. The row predecessor has weight $-(j+1)$. The subtracted entry is zero by the weight shift $+1$.
* For sign $-$, use $L_-$. Take columns at $u=1$ and rows at position $0$ in target strings of type $j-1$. Now the column predecessor has weight $-j$, and the row predecessor, if present, has nonnegative weight. The weight shift $-1$ again forces the subtracted entry to vanish.

These arguments apply across all selected strings, including between unequal types. In the original matrix the selected block for each $j$ is $C_{j,\pm}$ up to invertible diagonal rescalings, by the displayed polynomial model. Blocks between distinct selected $j$ vanish since two source types with a common target differ by at most two. Hence the displacement rank is at least $M/(6n^3(d+1))$.

By interlacing, $d$ is at most the highest-weight width $w$ of the third factor in some summand of $U$. The Weyl dimension estimate in [Section 4 of the irreducible proof](Irreducible.md) gives
$$
 M\ge\prod_{j=1}^{n-1}(1+w/j)\ge(1+w/(n-1))^{n-1}.
$$
In particular $d+1\le n M^{1/(n-1)}$, proving the assertion. Together with Theorem 1 this gives exponential growth of the lower bound even with arbitrary multiplicities in these ordered bases.
