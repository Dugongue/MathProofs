# Edge reconstruction from a small family of completions

Atlas v36, release rank 401. This is a sufficient class for the [ordinary edge reconstruction conjecture](https://arxiv.org/abs/2402.14986). The general case remains open here. All proofs below are written proofs.

Let $G$ be a simple undirected graph on $n$ vertices with $m\ge4$ edges. Its deck lists the unlabeled graphs obtained by removing one edge, with multiplicities and all vertices retained. Fix a labeled spanning subgraph $A$ of a copy of $G$ and set $r=m-|E(A)|\ge3$. Write $P$ for the family of **distinct** sets $B$ of $r$ edges outside $A$ for which $A+B$ is isomorphic to $G$.

## A sufficient test

Suppose $|P|<5\cdot 2^{r-3}$. Then $G$ is reconstructible if any of the following checks fails.

1. There are exactly $2^{r-1}$ members of $P$, using exactly $2r$ different edges in total.
2. Among these edges, noncoexistence in $P$ pairs each edge with exactly one other edge. The members of $P$ are the choices of one edge per pair of one fixed parity, after ordering the two members of each pair.
3. For each pair subtract the endpoint indicator vectors of its two edges in $\mathbb R^n$. The resulting $r$ vectors are pairwise orthogonal. In particular $r\le n-1$.
4. Over **all** choices from the pairs, adjoining the chosen edges to $A$ gives a constant count of every graph pattern having fewer than $m$ edges. It suffices to exhibit variation of just one pattern, for example a triangle.

These tests use only $G$ and $A$. They do not require an embedding of $A$ to be unique. The threshold concerns one side of a weighted moment comparison, even if a possible rival has a different automorphism count.

## The deck supplies the moments

For any spanning test graph $Q$ with fewer than $m$ edges, sum its number of edge-preserving vertex bijections into each card, then divide by $m-|E(Q)|$. Each bijection into the original graph survives exactly that many deletions. This also counts smaller patterns by adding isolated vertices and dividing out the permutations of the added vertices.

If a nonisomorphic $H$ has the same deck, define $f(B)$ on all $r$-sets of edges outside $A$ as the number of isomorphisms from $A+B$ to $G$ minus the number to $H$. Its positive support is $P$ and the two supports are disjoint. For $|S|<r$ the deck calculation with $Q=A+S$ gives

$$
\sum_{B\supseteq S} f(B)=0.
$$

Equivalently, writing $x_B$ for the incidence vector of $B$, every tensor $\sum_B f(B)x_B^{\otimes j}$ vanishes for $0\le j<r$, including the scalar total mass. Repeating a coordinate does not change a binary product.

## A one-sided support lemma

For any nonzero real function on $r$-sets with the displayed vanishing moments and $r\ge3$, fewer than $5\cdot 2^{r-3}$ positive points force the function to be a constant times alternating parity on the choices from $r$ disjoint pairs, zero elsewhere.

First, a nonzero signed function on a Boolean cube annihilating all monomials of degree below $d\ge1$ has at least $2^{d-1}$ positive points. For $d=1$ use zero total mass. Otherwise split on a coordinate varying in the support. Both restrictions annihilate degrees below $d-1$ by multiplying by that bit or its complement. Apply induction to both.

For an $r$-set $E$ in the support, inclusion-exclusion gives
$$
\sum_{B\cap E=J} f(B)=(-1)^{r-|J|}f(E)\qquad(J\subseteq E).
$$
Indeed only the full-set moment remains in the expansion. Hence a disjoint set occurs, and the union of the support has at least $2r$ coordinates. For $r\ge2$ every used coordinate occurs on both sides by its first moment. Its link, obtained by requiring the coordinate and dropping it, is a nonzero function on $(r-1)$-sets annihilating degrees below $r-1$.

First consider exactly $2^{r-1}$ positive points. Each used coordinate belongs to at least $2^{r-2}$ of them by the link bound. Counting incidences forces exactly $2r$ coordinates and equality at each one. Each coordinate has at least $2(r-1)$ neighbors co-occurring with it by disjointness inside its link. Every such pair occurs in at least $2^{r-3}$ positive points by the double link. There are only $(r-1)2^{r-2}$ neighbor incidences through the coordinate, so it has precisely one nonneighbor among the other coordinates. The nonneighbors form pairs. Every supported set chooses once per pair. Its intersection with a fixed supported choice determines it uniquely, so the inclusion-exclusion identity forces all choices with alternating weights.

This settles $r=3$, since fewer than five positive points forces exactly four. Induct now for $r\ge4$. Put $b=2^{r-2}$ and let $t<5b/2$ be the positive count. Averaging over at least $2r$ coordinates gives a link at some $x$ with at most $t/2<5b/4$ positives. By induction it is a paired cube with $b$ positive and $b$ negative points. Thus $x$ has exactly $2(r-1)$ neighbors.

If more than $2r$ coordinates occur, take two nonneighbors $y,z$ of $x$. There are at least $b$ positives through $z$. There are also at least $b/2$ through $y$ avoiding $z$. Indeed the link at $y$ contains disjoint supported sets, hence survives setting $z=0$, and the restriction annihilates degrees below $r-2$. These groups and the $b$ positives through $x$ are disjoint, impossible. Thus there are exactly $2r$ coordinates. On this union the disjoint set is unique, so complementation multiplies weights by $(-1)^r$. No supported set can omit both $x$ and its unique nonneighbor, since its complement would contain both. Consequently the link at $x$ and its complements give the entire alternating cube. This proves the lemma.

## Returning to graphs

The lemma gives checks 1 and 2, since for $r\ge3$ choices from distinct pairs coexist in either parity. Each choice yields $G$ or $H$ up to isomorphism, giving check 4 by the deck calculation. In particular the squared norm of the degree vector is constant, since it equals $2m$ plus twice the number of unordered adjacent edge pairs. Switching pair $i$ changes the degree vector by its endpoint difference $v_i$. The mixed difference of the squared norm for two switches is $2\langle v_i,v_j\rangle$, which must vanish. All differences are nonzero and perpendicular to the all-ones vector. This proves check 3 and the test.

For example, take a four-leaf star $A$ and join three leaves in a triangle to make $G$. Its unique vertex of degree four forces the center. The four completions are precisely the four leaf triangles. Opposite edges on the leaves form the three pairs. Choosing a leaf star instead gives three triangles in the whole graph, whereas the original has four. Check 4 proves reconstruction at the minimum positive count. This small example also lies in the classical dense range.

## Context

The deck calculation and exact intersections belong to the classical line of [edge Kelly, Lovász, Nash-Williams and Müller arguments](https://kostochk.web.illinois.edu/math582/582Lec15-F24.pdf). In particular the empty anchor gives the familiar counting test when $n!<2^{m-1}$. For background on volume gaps and minimum trades see [Ghorbani et al., On the volumes and affine types of trades](https://arxiv.org/abs/1810.02296). Here the support lemma is proved directly for arbitrary real weights, counting only distinct positive points. No claim of priority or uniform improvement over known reconstruction criteria is intended.