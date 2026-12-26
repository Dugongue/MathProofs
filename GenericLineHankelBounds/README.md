# A rank-sensitive bound for sequences over the truncated polynomial plane

Let $R=k[x,y]/(x,y)^h$ over any field, $h\ge1$. Write $b$ for the Hankel inner rank of a sequence $(a_i)_{i\ge0}$ over $R$, the supremum of least free factorization sizes of finite submatrices of $H=(a_{i+j})_{i,j\ge0}$. Suppose $b$ is finite. Its free state cost $n$ is the least dimension of a realization $a_i=\lambda M^i v$ over $R$.

Take the generic line $x=t,\ y=zt$ with $z$ transcendental over $k$. Over $k(z)[t]/(t^h)$ let $\rho$ be the number of nonzero Smith entries of the specialized Hankel matrix, and $L$ the length of its row module. Equivalently the nonzero entries have orders $d_1,\ldots,d_\rho<h$ and $L=\sum_i(h-d_i)$.

**Theorem.** The following inequalities hold simultaneously.
$$
n\le L,\qquad n\le (h+1)\rho-L,\qquad
2n\le 2b+\rho h-L+2(h-1)(b-\rho). \tag{1}
$$
If the generic line retains the full inner rank $\rho=b$, then
$$
n\le\left\lfloor\frac{(h+2)b}{3}\right\rfloor .
$$
For every $b$ this last bound is sharp whenever $h\equiv1\pmod3$. Without any rank retention assumption one has
$$
n\le\left\lfloor\frac{2h(h+1)}{5h-1}\,b\right\rfloor .
$$

The third inequality of (1) uses both sides of an arbitrary minimum factorization. In particular a rank loss on the generic line enters only through the missing determinantal orders. The last universal bound has asymptotic coefficient $2/5$ in units of $hb$. Examples below give $1/3$ asymptotically. We do not assert sharpness of the universal bound.

## 1. Reduction to finite matrices

Finitely many rows generate the row module. Indeed a finite list of rows has its span faithfully detected on some finite set of columns by descending through intersections of coordinate kernels. The span therefore has $k$-dimension at most $b\dim_k R$ by factorization. This bounds every chain formed by adjoining rows strictly. Likewise for columns. Take a finite principal square block containing both generating lists. Expressing all rows and columns by the same combinations extends a factorization of the block to the whole Hankel matrix, so the block has inner rank $b$ and preserves all the stated invariants after specialization. We use this block below.

The minimum state cost equals the generator number of the full row module $B$. Indeed modulo $(x,y)B$ the rows are cyclic under shift, hence the first $\dim_k B/(x,y)B$ rows span. They generate $B$ by nilpotence of $(x,y)$. Expressing the next row gives a monic recurrence from the initial index, and a companion realization of that dimension. Conversely Cayley–Hamilton gives such a recurrence from every free realization. The column generator number is the same by symmetry. The finite block preserves both generator numbers.

The first two assertions of (1) are the unary case of the [two-variable lattice bound](../TwoVariableHankelLattices/README.md). The generic line used here gives exactly the same Smith entries as the substitution $x\mapsto xt$, $y\mapsto yt$ over $k(x,y)$. Indeed extend $k(z)$ by $z\mapsto y/x$ and rescale $t$ by $x$, a unit of the coefficient field. Neither step changes Smith orders. We now prove the third assertion.

## 2. Generator counts of a factor on a generic line

Let $U$ be a matrix over $R$ with $b$ columns, and $F$ its row module in $R^b$. Pad the list of generic Smith orders of $U$ with entries $h$ to length $b$ and denote the increasing list by $p_1,\ldots,p_b$. Then
$$
\mu(F)\le b+\sum_{i=1}^b\min\{p_i,h-1\}. \tag{2}
$$

Here $\mu$ denotes minimum number of generators. For the proof first suppose $h\ge2$. Replace the ground field by $k(z)$, which preserves this number by reduction modulo $(x,y)$. Work in the regular local ring $P=k(z)[x,y]_{(x,y)}$ with maximal ideal $\mathfrak n$. Let $F'$ be the full preimage of $F$ in $P^b$, and $Q=P^b/F'$. Put $l=y-zx$. Reduction modulo $l$ gives an exact sequence
$$
0\longrightarrow Q[l]\longrightarrow F'/lF'
\longrightarrow (P/l)^b\longrightarrow Q/lQ\longrightarrow0 .
$$
The left map sends the class of $w$ to $lw$ modulo $lF'$, well defined and injective since $P^b$ has no $l$-torsion. The middle image is free of rank $b$ over the discrete valuation ring $P/l$, since it contains $x^h(P/l)^b$. Hence
$$
\mu(F')=b+\dim_{k(z)} Q[l]/xQ[l].
$$

The length of $Q[l]$ equals the length of $Q/lQ$ by the kernel and cokernel formula for multiplication by $l$. The latter is $\sum_i p_i$ by the generic line Smith form. To obtain the truncation at $h-1$ we must account for the preimage generators in $\mathfrak n^h P^b$ which disappear upon passage to $F$.


Indeed reduction on the line maps $F'/\mathfrak n F'$ onto the line image modulo $x$ times that image. In Smith coordinates this image before reduction is $\bigoplus_i x^{p_i}(P/l)$, and $x^h(P/l)^b$ contributes exactly one independent class for every $p_i=h$. All of $x^h(P/l)^b$ lifts from $\mathfrak n^h P^b$. Therefore at least that many independent classes in $F'/\mathfrak n F'$ vanish in $F/(x,y)F$. Subtracting their number proves (2). For $h=1$ it is ordinary vector-space dimension.

## 3. Both sides of one factorization

Write the finite Hankel block as $UV$ through $R^b$. Let $p_i$ be as above, and let $q_i$ denote the corresponding orders for the transpose of $V$. The rows of the block are an image of the row module of $U$, and likewise on the column side. Consequently
$$
2n\le 2b+\sum_i\min\{p_i,h-1\}+\sum_i\min\{q_i,h-1\}. \tag{3}
$$

To exploit the product, lift the generic line matrices to the discrete valuation ring $k(z)[[t]]$ and take their actual product there. Reduction modulo $t^h$ is the specialized block. Since this has $\rho$ nonzero Smith entries, the first $\rho$ orders of the lifted product are exactly $d_1,\ldots,d_\rho$ in increasing order. This follows simply by reducing an invertible Smith decomposition of the lift. In particular some $\rho$-minor has order exactly $\sum_i d_i$ and none has smaller order. Indeed the ideal of these minors is invariant under invertible row and column operations.

By Cauchy–Binet every such minor has order at least the sum of the first $\rho$ Smith orders of each lifted factor. Each of those orders is at least the corresponding value in the list truncated at $h$. Thus
$$
\sum_{i\le\rho}(p_i+q_i)\le\sum_{i\le\rho}d_i=\rho h-L.
$$
Working before reduction is important here, since this determinantal order need not be less than $h$. Substitute into (3) and charge at most $h-1$ for each remaining entry on either side. This proves (1).

If $\rho=b$ we get $2n+L\le(h+2)b$ and use $n\le L$. In general
$$
3n\le2hb-(h-2)\rho,\qquad 2n\le(h+1)\rho.
$$
For $h\ge2$ elimination of $\rho$ gives the claimed universal bound. For $h=1$ ordinary field rank gives $n=b$.

## 4. Sharp examples at every full generic rank

Let $m=\lfloor(h+2)/3\rfloor$, $r=m-1$, $s=h-m-r\ge m-1$. Start with
$$
c_j=x^{r+s-j}y^{2j}\quad(0\le j<m),\qquad c_j=0\quad(j\ge m).
$$
Its Hankel matrix factors through one coordinate using the lists $x^{r-i}y^{2i}$ and $x^{s-i}y^{2i}$ for $i<m$, extended by zeros. Larger index sums vanish by total degree. The specialized matrix is nonzero of inner rank one.

For $b\ge1$ take the sequence supported on positions $bj+b-1$, with $a_{bj+b-1}=c_j$. Group row and column indices by residues modulo $b$. Each residue pairs only with the complementary residue summing to $b-1$, so the Hankel matrix is a direct sum of $b$ copies of the preceding matrix up to independent permutations. Thus it factors through $b$ free coordinates and its generic line has $\rho=b$, giving inner rank exactly $b$.

The last nonzero answer occurs at $bm-1$ and is outside the ideal generated by all preceding terms, by its strictly smaller $x$ exponent than the preceding nonzero terms. No recurrence of order below $bm$ can hold, since then every later term would belong to the ideal of the initial segment of that order. A shift register of length $bm$ suffices. Hence $n=b\lfloor(h+2)/3\rfloor$, proving the sharpness assertion. $\square$
