# Recovering the socle and its orbits without advice

Let $G=\operatorname{Aut}X$ have trivial solvable radical. Its socle $N$ is a product of nonabelian simple groups and $C_G(N)=1$. Indeed distinct minimal normal subgroups commute, each is a product of isomorphic simple groups, and a nontrivial centralizer would contain a minimal normal subgroup, contradicting the trivial center of $N$.

Fix a polynomial-time invariant rule for permitted simple types, possibly depending on $X$. Assume that every factor of $N$ is permitted and **no permitted simple group embeds in $G/N$**. In particular a solvable quotient suffices. A word proposes just the [canonical tables](README.md#word-convention) of the individual simple factors of a product $H\le G$. Check the type rule on every proposed factor. Each lies in $N$ since its map to the quotient must be trivial.

For a product $D$ let $r_D(x)$ count the factors active at $x$, those moving it by some element. Put $m_D(x)$ equal to the product of their orders. Activity is constant on $Dx$ by normality. The number $m_D(x)$ is the order of the image of $D$ there, since the inactive factors form the kernel. Indeed every normal subgroup is a subproduct, as seen by taking commutators with each factor onto which it projects nontrivially. A private orbit of a factor is a product orbit on which precisely this factor is active.

## 1. Three sufficient conditions

**Theorem 2.** Under the preceding hypotheses any one of the following conditions suffices for a unique polynomial-time recovery word for $N$ and its orbit partition. All numerical rules below are fixed polynomial-time invariant functions of the input graph. Neither the partition nor statistics of the hidden group are provided.

1. The permitted types form an antichain under embeddings, meaning every embedding between permitted groups is an isomorphism. For a specified rule $s$,
   $$\sum_x r_N(x)=s(X).$$
   For example, every vertex may have exactly two active factors. The common number can also grow. Allowing all simple groups of one specified order already gives an antichain.
2. Without an antichain hypothesis, for a positive integer rule $b$ one has
   $$b(X,x)\le m_N(x)<2b(X,x)$$
   for every vertex. A single interval of ratio two for $\prod_x m_N(x)$ also suffices.
3. The permitted types form an antichain, $N$ has no fixed vertices, and each factor has at least $b(X)$ and fewer than $2b(X)$ private orbits, where $b(X)\ge1$. In particular each factor may have exactly one private orbit. The other orbits may involve arbitrary sets of factors.

In 1 and 2 apply the additional connectivity test in Section 2. A variant of 1 only requires $r_N(x)=s(X,x)$ on a polynomial-time invariant subset of vertices meeting the support of every factor and the common support of every two factors with intersecting supports.

**Proof.** For $B=Nx$ let $I$ index the active true factors. The action of $N$ on $B$ is the faithful action of $N_I=\prod_{i\in I}T_i$ after projection. Every proposed factor active at $x$ projects nontrivially to $N_I$. Their product projects injectively by the normal subgroup property. Thus $m_H(x)\mid m_N(x)$ even when $Hx$ is smaller than $B$. In 2 test the lower bound on $H$. The ratio is an integer below two, so the injection is onto. The single product interval works since it bounds the product of all these integer ratios, with polynomial bit length by the bound $m_N(x)\le n!$.

Under the antichain hypothesis each true coordinate receives a nontrivial projection from at most one proposed factor. Such a projection is onto, and all other images commute with it. One proposed factor may project onto several coordinates with different twists. Each active proposed factor at $x$ needs at least one of the $r_N(x)$ active coordinates, so $r_H(x)\le r_N(x)$. Testing the sum in 1 forces equality everywhere. All active coordinates are covered and no proposed factor covers two simultaneously active true coordinates. This does not presume that a diagonal moves every vertex moved by one of its coordinates. Cancellation could only decrease the count. In the subset variant the two incidence hypotheses give the same coverage and separation.

In both 1 and 2 we therefore have surjectivity onto the full active product at every true orbit, giving $Hx=Nx$ for every vertex. In 2 the images of the active proposed factors are precisely the individual simple factors there, since their product maps isomorphically onto $N_I$. Any other proposed factor has trivial image there by commutation. Thus globally in both cases each proposed factor is diagonal on a nonempty set of true coordinates. These sets partition the true coordinates. Within each set the true factors have disjoint vertex supports. Section 2 excludes every nonsingleton set.

In 3 check the absence of fixed points and the private orbit bounds on the proposal. Each true factor must be hit or its private orbits would be fixed pointwise. A true private orbit remains a single private orbit of the proposed factor projecting onto the corresponding true factor. These orbits cannot merge since $H\le N$. A diagonal covering two true factors would thus have at least $2b(X)$ private orbits. Again $H=N$, and all tests accept the truth. $\square$

## 2. Detecting a diagonal across disjoint supports

For each proposed factor $U$ put a graph on the $H$-orbits where it is active. Join two different ones $B,C$ when the adjacency rectangle fails to be invariant under applying $U$ on $B$ alone. Test this on generators. The rule is symmetric by simultaneous invariance. Require each such graph to be connected, allowing one vertex.

For the truth, if this graph for $T_i$ were disconnected, restrict $T_i$ to the union of orbits in one component, extending by the identity elsewhere. This gives a nontrivial copy of $T_i$ in $G$. Internal edges and colors are respected. Rectangles leaving the component are invariant on that side, including those to orbits fixed pointwise by $T_i$. The copy lies in $N$ by the quotient hypothesis. It commutes with every other true factor since these preserve the orbit unions and commute with $T_i$. Hence it is contained in $T_i$. Equality by orders is impossible since the copy fixes another active orbit pointwise.

Conversely, in the diagonal description obtained in 1 and 2, the orbits active for a proposed factor split into nonempty classes according to the unique true coordinate of that diagonal active there. Between different classes the rectangle is invariant on the first side alone since that side's true coordinate acts independently and fixes the other side. Connectivity forces just one class. This excludes a false diagonal even when its orbit partition and every local image are correct.

## 3. A case with automatic quotient control

If $G$ and $N$ have the same orbits and every factor has a private orbit, $G$ fixes all the individual factors under conjugation. Each private orbit is preserved and determines its active factor. The kernel of $G\to\prod_i\operatorname{Out}(T_i)$ is $N$, by cancelling all inner actions and using $C_G(N)=1$. The quotient is solvable by the Schreier theorem. Thus case 3 with equal orbit partitions needs no further quotient condition.

For example, replace each vertex of a rigid graph on at least two vertices with distinct open neighborhoods by an independent set of size $a\ge5$, using complete joins along edges. Equality of open neighborhoods recovers the sets and the quotient graph. The group is a product of symmetric groups $S_a$ with socle a product of alternating groups. Every factor has one private orbit. One may take $a$ from the size of an open-neighborhood class. This illustrates the hypotheses without requiring a rigidity test in the verifier.
