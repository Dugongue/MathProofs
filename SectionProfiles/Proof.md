# Joint maximum-section scores for finite group actions

## 1. The two results

[Grochow and Tucker-Foltz, p. 18](https://arxiv.org/pdf/1803.06800#page=18) propose varying the action of a fixed group on the labels in a graph covering problem. Their examples include replacing points by unordered subsets. We determine exactly how the optimal scores can vary together. Our results concern the attainable optima, independently of the complexity of finding a section.

Fix a finite group $G$. On a finite simple graph with at least one edge choose an orientation of each edge and a label $g\in G$ on it. Reversing orientation uses $g^{-1}$. For a nonempty finite $G$-set $T$ the **score** $v_T$ is the maximum fraction of edges $u\to v$ satisfying
$$
 a_v=g a_u
$$
over vertex labels $a$ in $T$. Equivalently it is the largest relative number of edges over which the associated graph cover admits a section. All scores are computed on the same graph with the same group elements, optimizing the assignments separately.

**Theorem 1.** For any finite list of finite actions the closure of the joint score vectors is a compact convex semialgebraic set described by a finite formula in the actions alone. The closure is unchanged on connected graphs of any prescribed minimum girth, even requiring that closed walks based at one vertex realize every element of $G$. If all actions are transitive, every rational vector in the relative interior is attained exactly under these same restrictions.

The formula in Section 2 uses a finite space of edge distributions. It does not require taking a limit over auxiliary graph sizes to test a proposed universal continuous inequality. For background on optimization by vertex partitions and related graph limit methods see [Borgs, Chayes, Lovász, Sós and Vesztergombi](https://annals.math.princeton.edu/wp-content/uploads/annals-v176-n1-p02-p.pdf).

For the second result take $G=S_n$, $n\ge2$. Let $x$ denote the point score, and $y$ the score on **any** transitive $S_n$-set $Y$ of size $M$. Choose $z\in Y$ and put
$$
 m=\min_{i\in[n]}|\operatorname{Stab}(z)i|,\qquad
 c=\frac{Mm}{n},\qquad
 L(x)=\frac{1}{c}\left(x+(1-x)\frac{m-1}{n-1}\right).
$$

**Theorem 2.** The closed joint region is the polygon, possibly degenerate,
$$
 \frac1n\le x\le1,\qquad L(x)\le y\le1,\qquad y\le mx .
 \tag{1}
$$
The exact finite scores are the rational points of (1) subject to
$$
 x>1/n,\qquad
 y>L(x)\ \text{if }c>1,\qquad
 y<mx\ \text{if }m>1.
 \tag{2}
$$
Every such point is attained by a connected simple graph of arbitrarily large prescribed minimum girth.

For unordered $k$-subsets with $1\le k\le n/2$, the parameters are $m=k$, $M=\binom nk$, $c=\binom{n-1}{k-1}$. Larger proper subsets give the same scores as their complements. For the orbit of a labelled graph on $n$ vertices, $m$ is the smallest vertex-orbit size of its automorphism group and $M$ is its number of labelled copies. For the action on all graphs at once the score is identically one because the empty graph is fixed.

## 2. A finite formula for all actions

For actions $T_1,\ldots,T_s$ let $A=\prod_i T_i$. Take an arbitrary probability distribution $w$ on $A\times G\times A$. For another action $T$ write
$$
 Q_T(w)=\max_{p_a\in\Delta(T),\,a\in A}
 \sum_{a,g,b} w(a,g,b)\sum_{u\in T}p_a(u)p_b(gu),
 \tag{3}
$$
where $\Delta(T)$ is the probability simplex. Then the closed region in Theorem 1 is exactly
$$
 \{(Q_{T_i}(w))_{i=1}^s:w\in \Delta(A\times G\times A)\}.
 \tag{4}
$$

Indeed, on a given graph choose optimal assignments for all actions and mark each vertex by the tuple of its assigned values. Use the distribution of endpoint marks and group label on a uniform oriented edge, using the chosen orientation once. In (3) the deterministic projection to coordinate $i$ achieves $v_{T_i}$. Conversely any choice of probabilities independently labels each vertex according to its mark. Distinct endpoints make (3) the expected satisfied fraction, so the maximum cannot exceed the optimum.

For the reverse inclusion, fix $w$ and an integer minimum girth $b\ge3$. Use $N$ vertices of each mark and sample $D=\lceil N^{1+1/(2b)}\rceil$ independent edges. For each edge sample $(a,g,a')$ by $w$ and then sample its two endpoints independently and uniformly in their corresponding classes. For any fixed assignment its expected satisfied fraction is the expression in (3) at its empirical marking-class frequencies. This also holds for equal endpoint marks because the sampling uses replacement. Maximizing the expectation over assignments tends to (3), by rounding the probabilities.

For any fixed tolerance $\epsilon>0$ the probability of a larger deviation for a fixed assignment is at most $2\exp(-2D\epsilon^2)$ by Hoeffding's inequality. The sum over all actions and assignments tends to zero, since there are at most $s(\max_i |T_i|)^{N|A|}$ of them. Thus the optima converge in probability to the desired values.

The expected number of cycles of length $\ell<b$, including loops and parallel pairs at lengths one and two, is $O_\ell((D/N)^\ell)$. For an ordered list of distinct sampled edges and traversal directions, condition on their marks. The $\ell$ required endpoint identifications involve disjoint pairs of independent draws, each equality of probability at most $1/N$. The total expected number of short cycles is $o(D)$. Delete one edge per such cycle as necessary, losing $o(D)$ edges with probability tending to one, by Markov's inequality. Join components by bridges, adding $O(N)$ edges. At a single vertex attach a separate cycle of length $b$ for each $g\in G$, with otherwise fresh vertices and label product $g$. This gives the closed-walk assertion, called full monodromy, which also makes every associated transitive cover connected. Changing $o(D)$ edges changes each score by $o(1)$. These graphs prove the claimed approximation.

The functions in (3) are continuous by compactness, and semialgebraic by quantifier elimination over real closed fields, writing out attainment and maximality. This proves compactness and semialgebraicity of (4). Disjoint unions give edge-count-weighted averages. Repeating copies in arbitrary proportions proves convexity of the closure.

## 3. Exact rational realization

Suppose the actions are transitive. A rooted graph will be useful if for each action its optimum is attainable at every prescribed root label. Such graphs can be joined by identifying roots, giving an exact edge-count-weighted average of the separate optima. This operation preserves girth bounds.

To produce a useful graph, take any connected example from Section 2, add a fresh root and join it to one old vertex by internally disjoint paths of length $b$, one for each group element as its label product, with no other new edges. For prescribed endpoint values in a transitive $T$, exactly $|G|/|T|$ paths have compatible endpoint values. All edges on those paths can be satisfied. On each other path exactly one violation suffices and is necessary, by propagating the initial value until the last edge. The added optimum is therefore independent of both endpoint values. This proves the desired root property and retains full monodromy and the girth bound. The added cost is constant, so the resulting rational vectors are still dense in (4).

Every rational point of the relative interior is a rational convex combination of these vectors. Indeed surround the point by a small simplex in the affine span lying inside the region, with the point strictly inside. Perturb its vertices to nearby vectors from the dense set, keeping the containment strict. The unique barycentric coefficients are rational by linear algebra. In dimension zero simply use any of the dense set. For a combination with coefficients $q_i$ and graph edge counts $e_i$, take numbers of copies proportional to $q_i/e_i$, clearing denominators. Identifying roots gives the exact scores and proves Theorem 1.

## 4. Two actions of a symmetric group

Write $H=\operatorname{Stab}(z)$ and choose an $H$-orbit $D$ of size $m$ on the points. Assign $D(gz)=gD$. This is well-defined and equivariant. Each point belongs to exactly $c=Mm/n$ of these sets, counting their labels in $Y$. Two distinct points are together in exactly $c(m-1)/(n-1)$ sets by double counting and double transitivity.

To pass from an optimal point assignment to $Y$, independently at each vertex choose uniformly a label whose set contains the given point. On a satisfied edge the success probability is $1/c$. On a failed edge the common choices after transport give probability $(m-1)/(c(n-1))$. Thus $y\ge L(x)$. In the other direction choose a uniform point in the set of each optimal $Y$-label. On a satisfied edge the probability of agreement is $1/m$, so $x\ge y/m$. Uniform independent points also give $x\ge1/n$.

These expectations yield (2). In the last argument couple the two choices on one edge by exact transport, preserving both marginals. Keep this pair independent of all other vertices. Since the graph is simple this improves the expectation strictly. For each of the first two arguments do the same on an edge satisfied by the starting assignment, which exists because independent uniform labels have positive expected score. At this edge transport matches the two uniform distributions exactly. There is a strict improvement whenever the number of choices at the edge exceeds one.

To prove sharpness, a probability law $\mu$ on $S_n$ may be used in (3) with just one endpoint mark throughout. For an action $T$ its score there is the maximum over probability vectors $p$ of
$$
 p^{\mathsf T}\big(\mathbb E_{\mu}P_g\big)p,
$$
where $P_g$ is the permutation matrix on $T$. A uniform subgroup gives averaging on each of its orbits. The maximum is the reciprocal of its smallest orbit size, since an orbit of size $d$ carrying mass $a$ contributes $a^2/d$.

The full group, the identity subgroup, $H$, and a point stabilizer give respectively
$$
 (1/n,1/M),\qquad (1,1),\qquad (1/m,1),\qquad (1,1/c).
$$
For the point stabilizer assertion, fix $i$. Its orbits on $gH\in Y$ are indexed by the $H$-orbit of $g^{-1}i$. Indeed two cosets with the same index differ by left multiplication by a permutation fixing $i$. An $H$-orbit of size $d$ yields an orbit of size $Md/n$ by counting a uniform permutation, so the minimum is $c$.

One further corner is $(1/n,m/n)$. Let $P$ be the averaging matrix of $H$ on points and $J$ the all-ones matrix of order $n$. If $m<n$, then
$$
 \frac{J/n-(m/n)P}{1-m/n}
$$
is doubly stochastic and nonnegative, since every entry of $P$ is at most $1/m$. By the Birkhoff–von Neumann theorem it is a mixture of permutation matrices. Mix the corresponding law with the uniform law on $H$, giving the latter weight $m/n$. The point matrix becomes $J/n$, giving score $1/n$. The $Y$-score is at least $m/n$ by the constant choice $z$, so (1) forces equality. When $m=n$ the uniform law on $H$ already gives the corner. As $L(1/n)=1/M$ and $L(1)=1/c$, the five displayed or specified points span exactly (1), allowing coincidences. This proves the closure assertion.

## 5. The finite boundary

Every rational point in the relative interior is covered by Theorem 1. For the remaining points we use the following elementary construction.

Suppose a connected graph realizes a score pair $v$. Take identical copies and identify one chosen vertex in each to a single vertex. For each action simply repeat an optimal assignment, so the pair remains $v$. Any number of new pendant edges can be satisfied independently. Thus every rational interpolation between $v$ and $(1,1)$ is attained, by clearing denominators against the original edge count. These operations preserve any specified lower girth bound. The endpoint $(1,1)$ is always available on a single edge.

For $x=1$, graphs using only point stabilizer labels have $x=1$ exactly and can approach $y=1/c$ by the one-mark sampling construction in Section 2. Use identity labels for bridges and omit the extra monodromy cycles. Interpolation gives every rational $y>1/c$ up to one. With labels in $H$, the same reasoning gives $y=1$ and all rational $x>1/m$ up to one.

The boundary $y=mx$ is excluded when $m>1$. For $m=1$ use only labels in a cyclic subgroup generated by an $n$-cycle. This group acts regularly on points and also freely on $Y$, since any element fixing a label fixes its designated point. Every point assignment can be transported to a copy of the regular orbit in $Y$, and the designated point map gives the converse. The two scores therefore coincide. Uniform sampling in this subgroup approaches $(1/n,1/n)$, so interpolation gives all rational diagonal scores strictly above $1/n$.

The only issue left is the lower boundary when $c=1$. Then $Mm=n$ and the sets $D(y)$ partition the points. By invariance under the full symmetric group, either they are singletons or there is just one part, since any two distinct points can be carried to any other two. The singleton case is the diagonal already handled. In the one-part case $Y$ is a singleton and the case $y=1$ applies. This proves Theorem 2, including the degenerate regions.
