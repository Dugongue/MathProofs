# Recovering an incidence relation through a vertex-minor

This gives a common criterion for the parity and trace arguments. One can combine tests which individually return too little information. The target can be sparse and need not carry a complete collection of pair probes.

Use the notation of [the coordinate calculation](Logic.md). An induced subgraph $G$ has adjacency $A$. Local complementations give adjacency $B$ on the same vertex set $V$, with the corresponding coordinate map $M$. Vertices to be deleted may just be ignored at the output. Fix disjoint sets $W,E\subseteq V$.

A certificate consists of two MSO sets $u,w$. Use any fixed MSO formula with a bounded list of unary parameters picking a family $\mathcal D$ of such pairs. On the intended choices require that $w=Au$ for every accepted pair. Require also a fixed ordinary MSO test of $u^\top y=w^\top x$ for each accepted certificate and arbitrary $x,y$. This holds, for example, if the supports of both members are locally orderable in the sense of [the ordered-boundary theorem](Boundaries.md). No closure under addition need be definable. Put
$$
 U=\langle u:(u,w)\in\mathcal D\rangle,\qquad
 M(u,Au)=(v(u),Bv(u)).
$$
For $I\subseteq W$ define
$$
 \lambda(I)=\dim\{v(u):u\in U,\ \operatorname{supp}v(u)\subseteq I\}.
$$

**Theorem.** Suppose in members of a graph class there are data as above with $\lambda(I)=|I|$ and a set $J\subseteq E$ such that the graphs on $I$ formed by the two-element neighborhoods of members of $J$ **within $I$** have unbounded treewidth. Then ordinary MSO satisfiability on the original class is undecidable. The same conclusion holds if there are arbitrary sets $J$ whose neighborhoods on $I$ satisfy either superlinear trace criterion of [the counting theorem](Structure.md).

More generally, one can use any $J\subseteq E$ with all its neighborhoods in $W$ contained in $I$ if the displayed condition $\lambda(I)=|I|$ is weakened to surjectivity onto $I$ of the projection of
$$
                  \{v(u):u\in U,\ \operatorname{supp}v(u)\subseteq W\}.
$$

**Proof.** Impose on two MSO variables $(x,y)$ all the equations
$$
                 u^\top y=w^\top x,\qquad (u,w)\in\mathcal D .
$$

The test in the hypotheses makes these equations ordinary MSO by universal quantification over certificate pairs. They hold on $L_A$ by symmetry of $A$. They also hold for all linear combinations of certificates, regardless of the length of the combination. Let $K$ be the vertical kernel after applying $M$ to this enclosure. Preservation of the alternating form gives
$$
 K=\{z:v(u)^\top z=0\text{ for every }u\in U\}.
$$
In particular if $\lambda(I)=|I|$ then every $z\in K$ vanishes on $I$. For a queried $j$ guess any transformed output with first coordinate $e_j$ and read the second coordinate on $I$. All answers there agree with the true $B e_j$. This is an ordinary MSO incidence formula on $I\times J$.

For the weaker projection hypothesis require in addition that the second coordinate vanish on $W\setminus I$. The true output qualifies on every queried column by the support condition on $J$. The difference $z$ between it and a qualifying output therefore vanishes on $W\setminus I$. Testing against the vectors supported on $W$ in the projection hypothesis forces $z|_I=0$.

The intended parameters now supply the stated incidences. On all parameters the formula still defines a binary relation. Unbounded treewidth of the resulting pair graphs implies undecidability by the subgraph selection and wall argument of [the trace theorem](Structure.md), which takes place on the original class. Its counting bounds apply in exactly the same way. $\square$

For instance take the union of any fixed finite list of certificate families meeting the hypotheses. To get the family from local neighborhood differences choose tuples of bounded length for $u$ and require local orderability of their neighborhood symmetric difference $w$. Both sides then have parity tests. With this choice one can have arbitrarily long cancellations of terms outside $W$.

There is also a separate variant that **does not need the dot-product test**, at the cost of restricting which cancellations are used. Suppose every certificate already has $v(u)$ supported on $W$, and their projections onto $I$ span $\mathbb F_2^I$. Suppose every $j\in J$ is known to have exactly two neighbors in $W$, both in $I$. To recognize the pair $a,b$ of a given $j$, require
$$
 (M(u,w))_{2,j}=v(u)_a+v(u)_b
$$
for every accepted certificate, where the left side is the second output bit at $j$. This is ordinary MSO since all displayed bits use pointwise coordinate changes. Two different pairs cannot agree on a spanning family. Thus the same pair graph argument applies. This includes the [short response theorem](Rank.md) where bounded input support permits a first-order formula. It also works for unbounded input support if each row neighborhood intersected with that input admits a locally definable order. Indeed one can define the family of all such inputs by testing for an order separately at each row and computing each product bit on that ordered intersection.

## A sparse application with no degree bound on the opposite side

Let the original class have induced subgraphs locally equivalent to graphs $B$ with a marked subset $L$ of vertices of degree at most a fixed $d$. Delete from $B$ all edges with both ends outside $L$. If these resulting graphs have unbounded treewidth, the original class has undecidable ordinary MSO theory.

To see this, the pair $(e_i,Be_i)$ for $i\in L$ is supported on at most $d+1$ positions. Its preimage under $M$ has the same support as a pair. Thus we can use the bounded tuple search in [the sparse application](Rank.md) to recover all columns indexed by $L$. Keep an edge when witnessed from either endpoint in $L$. Guard the output so that $L$ has degrees at most $d$ and its complement is independent. Every subgraph then has at most $d$ times as many edges as vertices, by charging edges to their endpoints in $L$. This is uniform sparsity. The incidence transduction for uniformly sparse graphs of Courcelle (see [Siebertz, Section 10 and reference 12](https://arxiv.org/abs/2611.36387)) converts incidence MSO to ordinary MSO on the entire guarded output class. Seese's [treewidth theorem](https://doi.org/10.1016/0168-0072%2891%2990054-P) gives undecidability there, since the class contains the intended outputs of unbounded treewidth. Pulling back proves the assertion.

For example, the opposite side may contain an arbitrary graph on the original vertices of a once-subdivided clique. The subdivision vertices have degree two. Their columns alone still exhibit the whole subdivision regardless of those extra edges.
