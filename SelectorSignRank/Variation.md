# Bounded sign changes on a swap cube

Use the [selector convention](README.md). At index two fix a root-exchanging involution $\sigma$ consisting of $r$ disjoint swaps. The subproducts form a group $J$ identified with $\{0,1\}^r$. Write

$$
f(x)=\sum_{S\subseteq[r]}\widehat f(S)(-1)^{\sum_{i\in S}x_i},
\qquad A_j=\sum_{|S|=j}\widehat f(S).
$$

Here $f$ denotes the restriction to $J$ and the coefficients use uniform averages. Complementation by $\sigma$ gives $A_0=1/2$.

## A radius bound

Suppose the nonzero terms of $A_1,\ldots,A_r$ in order have at most $c$ sign changes. We claim that some product of at most $c+1$ swaps on this cube has value zero. For $r\le c+1$ this follows from complementation. Otherwise suppose all such products have value one.

The average on vectors of weight $i$ is $\sum_j A_j P_i(j)$ where

$$
P_i(j)=\binom ri^{-1}\sum_{h=0}^i(-1)^h\binom jh\binom{r-j}{i-h}.
$$

This counts overlap with a specified $j$-set. As a polynomial in $j$ it has degree $i$ with leading coefficient $(-2)^i/(i!\binom ri)$ and satisfies $P_i(0)=1$. Thus for every polynomial $Q$ of degree at most $c+1$,

$$
\sum_j A_j Q(j)=Q(0),
$$

by expanding in $P_0,\ldots,P_{c+1}$. Between the consecutive nonzero terms at every change of sign choose one half-integer $t$. Take $Q(j)=\pm j\prod_t(j-t)$ with overall sign giving $A_jQ(j)>0$ for all nonzero terms at positive weights. Such terms exist since $f(0)=1$ and $A_0=1/2$. This contradicts the identity at $Q(0)=0$.

The verifier enumerates all products of at most $c+1$ disjoint transpositions on the vertex set, including the identity. For each it requires a proof for the known normalized candidate. At index one there is a unique proof list. At index two one of these polynomially many tests fails by the radius bound on the promised cube. Neither $\sigma$ nor the signs need be found. This proves sufficiency of item 4.

## A sufficient condition using eigenvalue counts

On the full symmetric group form the real symmetric matrix

$$
K_{g,h}=\tfrac12\big(f(g^{-1}h)+f(h^{-1}g)\big).
$$

At index two suppose the smaller of its positive and negative eigenvalue counts, with multiplicity, is polynomially bounded. Then the sign change bound holds. This allows arbitrary rank on the other side of zero.

Indeed the sum $E$ of eigenspaces of the less frequent sign is invariant under all left translations, since $K$ commutes with them. Restrict the action on $E$ to the commuting swaps of a maximal matching of $u=\lfloor m/2\rfloor$ pairs extending those of $\sigma$. Simultaneously diagonalize these orthogonal involutions. If a sign pattern of weight $j$ occurs, the subgroup permuting the pairs forces all $\binom uj$ patterns of that weight. A polynomial dimension bound therefore confines the weights to $j\le b$ or $u-j\le b$ for a constant $b$, enlarged for finitely many small sizes. Restriction to $J$ preserves this bound on the number of minus signs or the number of plus signs.

For $b<|S|<r-b$ extend the character of $S$ on $J$ by zero outside $J$, giving a vector $v$ on $S_m$. It is a left $J$ eigenvector of an absent pattern and is orthogonal to $E$. But

$$
v^\top K v=|J|^2\widehat f(S),
$$

by grouping pairs in $J$ by their difference. Thus all middle coefficients have the same weak sign. Only the constantly many boundary weights can add further sign changes. The converse existence implication follows from the root-priority selector, for which the rank of $K$ is polynomial.

This argument strengthens the [bounded number of levels criterion](../IndexTwoIsolation/Matchings.md). The number of nonzero middle levels is unrestricted when they have a common sign.
