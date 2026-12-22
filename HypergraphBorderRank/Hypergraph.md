# Robust border Waring hardness for simple 3-uniform hypergraphs

For a simple 3-uniform hypergraph write $H=\sum_{\{i,j,k\}}x_i x_j x_k$. Its adjacency array has diagonal polynomial $6H$. Thus ordinary unit coefficients and binary symmetric entries now differ only by global scale. We use weighted powers for Waring decompositions and Euclidean limits over the indicated field.

**Theorem.** For some constants $\eta>1,\epsilon>0$ it is NP-hard, given such an adjacency array $T$ and integer $r$, to distinguish

* real symmetric border rank at most $r$,
* ordinary complex border rank greater than $\eta r$ for **every** array within Frobenius distance $\epsilon\|T\|_F$ of $T$.

In particular this gives a constant gap for complex border Waring rank of squarefree cubics. There are linearly many triples. Deleting a distinguished vertex leaves disjoint complete 3-uniform hypergraphs of bounded size. Its link graph has bounded degree. The cubic is absolutely irreducible.

We use the [bounded-degree graph gap](../CubicBorderGap/CubicGap.md) and [its perturbation version](../CubicBorderGap/CubicRobust.md). For the earlier smooth binary array result see [Ganz, Theorem 10.1](https://hexagonmath.org/pdf/2612.05202v1). Here every repeated-index entry must vanish. Smoothness would be impossible since every coordinate point is singular.

## Removing all diagonal cubes at bounded cost

Write $E(x)=x^\top Mx/2$ for the edge sum of a simple graph on $n$ vertices with adjacency matrix $M$. Partition the vertices into $b$ blocks $C$ of sizes at least four. Form
$$
 H=\sum_C e_3(x_C)+z E(x),\qquad P=\sum_i x_i^3+6z E(x),
$$
where $e_3$ is elementary symmetric. Write $p_C=\sum_{i\in C}x_i$ and $(Ax)_i=x_i-p_C/2$ on that block. Expansion gives
$$
 3e_3(x_C)=\sum_{i\in C}(Ax)_i^3+(|C|-2)p_C^3/8.
$$
Consequently $3H=P(Ax,z/2)+D$ with
$$
 D=\sum_C (|C|-2)p_C^3/8+3z(x-Ax)^\top M(x+Ax)/2.
$$
The second term is a sum of $b$ products of three linear forms by grouping the rows by block. Each product $uvw$ costs at most four real cubes by summing $(\pm u\pm v\pm w)^3$ over the four sign patterns of positive product and dividing by 24. Thus $D$ costs at most $5b$ cubes. The block eigenvalues are $1,1-|C|/2$, so the substitution is invertible and its inverse has operator norm at most two including the $z$ coordinate. By adding and subtracting $D$, either ordinary or symmetric border rank changes by at most $5b$ over either field.

## Preserving the gap

Use the cited graph promise for $P$ with threshold $R\ge n$, gap $\gamma>1$ and relative radius $\theta>0$. Choose a fixed integer $L\ge4$ so large that
$$
 1<\eta<(\gamma-5/L)/(1+5/L)
$$
for some rational $\eta$. Use $\lfloor n/L\rfloor$ blocks of sizes between $L$ and $2L-1$, absorbing the remainder in one block. The source instances can be taken sufficiently large by the replication in the graph reduction. Put $r=R+5b$. This proves the affirmative bound.

Identify cubics with symmetric arrays. From bounded block size and bounded graph degree, $\|T\|_F\le c\sqrt n$ for a fixed $c$, whereas $\|P\|_F\ge\sqrt n$ by the diagonal. Given a possibly nonsymmetric perturbation $U$ of $T$, apply the inverse substitution in all three slots to $U/2-D$. The result differs from $P$ by at most $4\|U-T\|_F$ since the three inverse norms multiply. Take $\epsilon=\theta/(4c)$. The negative promise forces the ordinary complex border rank of $U$ to exceed $\gamma R-5b\ge\eta r$ by subadditivity.

Finally in a factorization of a multilinear form the variables partition between factors by additivity of individual degrees. The factors are homogeneous, so a proper cubic factorization would give a subset meeting every triple exactly once from the linear factor. On a complete block of size at least four, comparing triples with two common vertices forces all membership indicators equal, which is impossible.

## Recovering an exact diagonal minimum with one query

For $K=\mathbb R,\mathbb C$ define
$$
 b_K(M)=\min_{S,D}\{n-|S|+\operatorname{rank}_K(M_{SS}-D)\}
$$
where $S$ ranges over vertex subsets and $D$ over diagonal matrices over $K$ of matching size. Use 13 disjoint graph copies with one shared $z$ and a **single** complete block on all $13n$ vertices. This version may be dense. Let $a$ be either ordinary or symmetric border rank over $K$ of the resulting adjacency array. Then
$$
 b_K(M)=\left\lfloor\frac{a+5}{13}\right\rfloor-n.
$$
Indeed the diagonal minimum adds across blocks by independent optimization. The [complex formula](../CubicBorderGap/CubicExact.md) and [real formula](../CubicBorderGap/Results.md) give rank $13(n+b_K(M))+2$ for the copied $P$ with $3z^2w$ added. Projecting away $w$ can only decrease the rank, by at most two since $3z^2w$ is the limit of $((z+tw)^3-z^3)/t$. Extension by unused coordinates preserves rank by projection. Combining with the five-cube estimate gives
$$
 -5\le a-13(n+b_K(M))\le7.
$$
This proves the floor identity. In particular $b_K(M)\le h$ iff $a\le13(n+h)+7$. Thus the [real feasibility hardness](../CubicBorderGap/Results.md) transfers by a single threshold reduction to squarefree cubics. No general membership assertion for real border rank is required.
