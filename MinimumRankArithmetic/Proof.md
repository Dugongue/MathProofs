# Arithmetic of minimum rank in universal symmetric completion schemes

Fix $m\ge4$ and $2\le k\le m/2$. Put $d=m-k+1$. We work with arrays over arbitrary fields and count scalar multiples of powers for symmetric rank. Let $D_{m,k}$ be the symmetric binary array with entry one precisely on words with $k$ letters $f$ and $m-k$ letters $e$, for the basis $e,f$.

## The rank test

The ordinary rank of $D_{m,k}$ over a field $K$ is at least $d$. It equals $d$ if and only if some polynomial
$$
Q(z)=z^d+\sum_{i=0}^{m-2k} q_i z^i
$$
has $d$ distinct roots in $K$. Every ordinary decomposition of length $d$ consists of symmetric summands. Up to permutation, these decompositions as lists of simple tensors are in bijection with the indicated polynomials. For the roots $t_i$ the summands are
$$
\frac{(f+t_i e)^{\otimes m}}{Q'(t_i)}.
$$

In particular, for $m=2k$ the minimum is attained exactly when $K$ has $k+1$ distinct $(k+1)$st roots of unity. Over $\mathbb F_q$ this means $k+1$ divides $q-1$. Over an algebraic closure both ordinary and symmetric rank equal $d$, except when $m=2k$ and the characteristic divides $d$, in which case both equal $d+1$. Geometric border rank is always $k+1$.

This is an explicit test for the indicated arrays. The general equality of ordinary and symmetric ranks for symmetric tensors of rank below their order was proved by Zheng, Huang, Song and Xu, *On Comon's conjecture over arbitrary fields*, Linear Algebra Appl. 587 (2020), 228–242, doi:10.1016/j.laa.2019.11.010. We give the argument for the individual summands here.

## Proof

First $D_{n,1}+a e^{\otimes n}$ has rank at least $n$ for all $a$. Induct from $n=1$. In any decomposition choose a term with nonzero $f$ component in its first factor. Contract that position with a functional taking value one on $e$ and killing that factor. The result has the same displayed form in order $n-1$ with a possibly changed scalar, proving the bound.

Contract $k-1$ modes of $D_{m,k}$ with the coordinate functional $f^*$ to obtain $D_{d,1}$. This proves the lower bound. In a decomposition of length $d$, **every factor of every term has nonzero $f$ component**, since otherwise such a contraction including that mode would kill a term.

Fix one term and any two positions. Retain $2k$ positions including those two. In the $m-2k$ remaining positions kill distinct terms other than the fixed one, using one functional per position taking value one on $e$. This is possible by the preceding observation. The resulting symmetric tensor is $D_{2k,k}$ plus a linear combination of $D_{2k,j}$ for $j<k$. In any split into two groups of size $k$, its flattening has rank $k+1$. Indeed rows and columns depend only on the number of occurrences of $f$, and the count matrix has ones on the antidiagonal and zeros beyond it.

There are at most $k+1$ surviving terms, so all $k+1$ survive and their left factors span the column space. Every column is symmetric in the left positions. Place the two distinguished positions on the left. Their factors in the fixed term must be proportional, since a nonzero simple tensor invariant under their interchange has this property. Varying the pair proves symmetry of every summand.

Write the terms as $w_i(f+t_i e)^{\otimes m}$. Equal nodes could be merged, contradicting the lower bound. The required moments $s_j=\sum_i w_i t_i^j$ for $0\le j\le m$ are zero except $s_{d-1}=1$. The first $d$ moments give the unique weights $1/Q'(t_i)$ by comparing leading coefficients in Lagrange interpolation for the monic node polynomial $Q$. The remaining moments are equivalent to the recurrence
$$
\sum_{i=0}^d q_i s_{i+h}=0\qquad(0\le h\le m-d),\qquad q_d=1.
$$
Inserting the required moments forces exactly $q_{d-1}=\cdots=q_{d-k}=0$. Conversely these vanishings make the required moments satisfy the monic recurrence, proving the test.

In the balanced case dividing all roots by one of them proves the roots-of-unity criterion. Over an algebraic closure use $z^d-1$ when the characteristic does not divide $d$. Otherwise in the unbalanced case use $z^d-z$, whose derivative is $-1$. In the remaining balanced exception use the $d+1$ roots of unity of order dividing $d+1$ with weights $t_i^{-(d-1)}/(d+1)$. Their moments have exactly the desired values through $m=2d-2$.

The flattening on $k$ versus $m-k$ modes gives the border rank lower bound by the count matrix. For the upper bound over the algebraic closure choose $k+1$ distinct scalars $a_i$ and weights $b_i$ with $\sum b_i a_i^j=\delta_{jk}$ for $0\le j\le k$, using Vandermonde inversion. The family
$$
t^{-k}\sum_i b_i(e+t a_i f)^{\otimes m}
$$
extends to $D_{m,k}$ at zero, as required.

## Realizing the rank test on arbitrary solution schemes

For every affine scheme $X$ of finite type over $\mathbb Z$ one can prescribe zeros and ones on distinct-index entries of a symmetric order-$m$ array so that the scheme of mode-rank-at-most-two completions is $X$. Every field-valued completion has all the ranks above. Thus asking for ordinary rank at most $d$ **in addition to** the mode constraints gives precisely $X(K)$ when the split polynomial exists, and the empty set otherwise.

Here are the construction details. Use $m+1$ disjoint pairs of indices labeled $e,f$. Prescribe $D_{m,k}$ across every choice of $m$ distinct pairs. In the single-mode flattening, the rows of any one pair restrict to the identity on two columns taken from $m-1$ other pairs with respectively $k,k-1$ occurrences of $f$. Expanding the order-three minors expresses every row in this basis with its two entries as coordinates. Any two pairs represent the same rows by testing on the remaining $m-1$ pairs. Applying this substitution in each position using distinct pairs gives exactly $D_{m,k}$ evaluated on the coordinate pairs of the indices. Conversely arbitrary coordinates extend in this way and satisfy all minors over any commutative ring. The coordinate matrix has a left inverse by the frame, so applying it in all modes preserves ordinary, symmetric and border ranks in both directions.

Fix $k-2$ frame positions to $f$ and $m-k-2$ to $e$ in each arithmetic test, on distinct pairs avoiding the other test indices. The four remaining positions see $D_{4,2}$. Pin an additional index to $(1,x)$ by setting its first coordinate to one via a pivot column. The other coordinate pins constants as needed. On three such indices and $f$ the value is $x+y+z$, so zero observations implement negation, copies by double negation, and addition. For multiplication set $s=x+y$ and $c=1-s$. On four wires $x,y,c,u$ the value is $xy+sc+u$, and on $s,0,c,v$ it is $sc+v$. Setting both to zero gives $xy=v-u$ with unique auxiliaries. Use fresh copies to avoid repeated indices, with distinct frame indices for zero and $f$ in negation tests. Evaluating any circuit presentation of $X$ and pinning copies of its outputs to zero now gives the asserted isomorphism by integral polynomial maps in both directions.
