# Prescribing the singleton classes of optimal colourings

A graph is double-critical if it is connected and deleting the ends of any edge lowers its chromatic number by two. We assume [Okechukwu, Theorem 1.2](https://hexagonmath.org/pdf/2612.10134v1). For a marked induced graph $H$ and any downward closed family $\mathcal K$ of cliques containing the singletons, that result realizes simultaneously
$$
 d(X)=\chi(G)-\chi(G-X)=\min(\chi(H[X]),1+r(X)),\qquad
 r(X)=\max_{C\in\mathcal K,\ C\subseteq X}|C|
$$
in a noncomplete double-critical graph $G$ of any sufficiently large chromatic number. Throughout we may take $G$ without a universal vertex.

## One distinguished vertex

Let $\mathcal L$ be an arbitrary finite simplicial complex on its actual vertex set $V$. There is a marked clique $V\cup\{a\}$ such that deleting $a$ first gives
$$
 \chi(G-a)-\chi(G-a-X)=\max_{C\in\mathcal L,\ C\subseteq X}|C|
 \quad(X\subseteq V).
$$
In fact take $\mathcal K=\mathcal L\cup\{\{a\}\}$. For nonempty $X$ the maximum is at least one, and the formula follows by subtracting $d(\{a\})=1$. The empty case is immediate. Each vertex of $V$ is critical in $G-a$. In general there is no such assertion about vertices outside the marks.

Equivalently, given that $a$ is a singleton colour class, a set of marks can simultaneously be singleton classes in an optimal colouring exactly when it is a face of $\mathcal L$. Indeed a prescribed set $S$ consists of singleton classes in some optimum exactly when $d(S)=|S|$, by deleting or restoring those classes. In particular every loopless matroid rank is a deletion profile after one distinguished deletion. Every facet occurs as the exact set of other marked singletons.

## Arbitrary tables inside a graph with small homogeneous sets

Take $t\ge2$ disjoint blocks of $m$ vertices, with an arbitrary graph in each block. Join all blocks and add a marked vertex $a$ complete to them. Fix any nonempty relation $\mathcal R\subseteq[m]^t$. Take for $\mathcal K$ all subsets of transversals specified by $\mathcal R$, together with all singletons and the empty set. Every chosen transversal is a clique.

Among optimal colourings making $a$ a singleton, the **maximum** number of other marked singletons is $t$. Their sets at this maximum are exactly the transversals in $\mathcal R$. Indeed for any nonempty marked set $S$ outside $a$, attaining $d(S\cup\{a\})=|S|+1$ requires $r(S\cup\{a\})=|S|$, hence $S\in\mathcal K$ when $|S|\ge2$. Conversely each face outside $a$ is a clique and attains equality. The maximum thus enforces the entire relation, without any prescribed colours on the individual blocks.

In particular every nonempty finite zero-one polytope occurs as a projection of a face of the convex hull of singleton indicators of optimal colourings. Use binary blocks with relation its vertex set, padding by fixed bits if needed. First take the face at $a=1$, then maximize the sum on the blocks and project to the second vertex of each binary block. Equivalently, multiplicative weights on the marks recover any prescribed multiaffine zero-one support at the maximum, counting each distinct pattern once.

For the stronger size conclusion use [Jooken, Theorem 1.2](https://hexagonmath.org/pdf/2612.11529v1), refining [Dai, Ma, Wang and Zhao](https://hexagonmath.org/pdf/2612.09547v1). Write $L=\log m$ and take
$$
 t=\lceil\exp(L^{2/3}(\log L)^{1/3})\rceil.
$$
Choose the same graph in each block with no induced cycle of length at least seven and with both homogeneous set sizes at most $\exp(O(L^{2/3}(\log L)^{1/3}))$. The join introduces no induced cycle of length at least five since the complement of such a cycle is connected. In the entire marked graph of order $n=tm+1$, the stability number is the maximum of the block values and one, and the clique number is the sum of the block values plus one. Both are $n^{o(1)}$.

Thus **one fixed marked graph** of this kind supports all $2^{m^t}-1$ nonempty tables as the ambient double-critical graph varies. Every set $X$ of marks satisfies
$$
 \chi(H[X])\ge |X|/\alpha(H),\qquad d(X)\le t+1 .
$$
In particular deleting all marks costs at most $n^{o(1)}$ colours although their induced graph needs $n^{1-o(1)}$. The marked graph alone has the hole and homogeneous set bounds. There is no such bound asserted for the ambient graph or on its size.
