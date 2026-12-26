# A curved boundary for maximum sections on pairs and triples

Two natural actions of the same symmetric group can have a strictly convex tradeoff between their optimal section sizes. For the action of $S_7$ on pairs and on triples, we determine the entire region, including exact finite attainability and an irrational sharp constant in an inequality with rational slope. This gives an extremal result for the change of action proposed by [Grochow and Tucker-Foltz, p. 18](https://arxiv.org/pdf/1803.06800#page=18).

## 1. The exact region

Take a finite simple graph with at least one edge. Give each edge an orientation and a permutation of seven letters. Reversing an edge inverts its permutation. For $k=2,3$, assign to each vertex a $k$-element subset of the letters and maximize the fraction of edges whose permutation takes the tail subset to the head subset. Equivalently this is the largest fraction of edges on which the corresponding cover admits a section. Denote the optima for pairs and triples respectively by $x$ and $y$, using the same permutations and optimizing the two assignments separately.

Put
$$
 A=\frac{10-2\sqrt6}{19},\qquad
 L_a(x)=\frac{20x+(12-52x)a+(41x-11)a^2}{100},
 \qquad F(x)=\max_{0\le a\le A} L_a(x).
$$

**Theorem.** The closure of all score pairs is
$$
 1/21\le x\le 1,\qquad F(x)\le y\le\min(3x,1).
 \tag{1}
$$
Exactly the rational pairs with
$$
 1/21<x\le1,\qquad F(x)<y\le1,\qquad y<3x
 \tag{2}
$$
occur on finite graphs. Both statements still hold for connected graphs of girth at least any prescribed integer $b\ge3$.

More explicitly, set $s=(6-11A)/(26-41A)$. Then
$$
 F(x)=
 \begin{cases}
 L_A(x) & 1/21\le x\le s,\\[2pt]
 \dfrac{20x+(6-26x)^2/(11-41x)}{100}
    &s\le x\le 3/13,\\[5pt]
 x/5 &3/13\le x\le1 .
 \end{cases}
 \tag{3}
$$
The middle interval is nondegenerate since $0<A<2/7$ and $1/5<s<3/13$. The formula follows by maximizing the quadratic in $a$. On the middle interval the maximizing $a=(6-26x)/(11-41x)$ decreases strictly from $A$ to zero. For $x\ge3/13$, $L_a(x)-L_0(x)$ is nonpositive at $3/13$ and nonincreasing thereafter for every allowed $a$.

On the open middle interval $F$ is strictly convex. Its slope is $(20-52a+41a^2)/100$ at the maximizing $a$, so the slope increases strictly with $x$ there. Every point of this open arc is exposed by its tangent. For example, taking $a_0=(26-\sqrt{430})/41$ in $(0,A)$ gives
$$
 y-\frac{7}{50}x>\frac{66-80a_0}{4100}.
$$
The right side is irrational and is the infimum even at arbitrarily large prescribed girth. In particular no finite family of linear inequalities describes the closed region.

## 2. Moving between assignments

Independent uniform pairs give expected score $1/21$. From an optimal triple assignment choose at each vertex an independently uniform pair inside the assigned triple. The expected pair score is at least $y/3$. Both bounds on $x$ are strict. Indeed for either assignment law, pick an edge with positive chance of satisfaction. If its permutation is $g$ and $i,j=g i$ are labels with positive probabilities at its endpoints, pick other supported labels $i'\ne i$ and $j'\ne j$. Starting from the independent joint distribution, move equal small masses from $(i,j')$ and $(i',j)$ to $(i,j)$ and $(i',j')$. Both old pairs fail and at least one new pair succeeds. The two marginals are unchanged. Leave every other vertex independent of this pair and of the others. Since the graph is simple no other edge expectation changes. There is always a positive edge expectation in the second construction since $y>0$, as seen by satisfying a single edge.

Now fix an optimal pair assignment. At every vertex independently choose a triple containing its pair with probability $1-a$, and a triple disjoint from its pair with probability $a$, uniform within either choice. Here $0\le a\le A$. On a given edge compare the image of the tail pair with the head pair, and let $h$ be their intersection size. The success probabilities for triples, multiplied by 100, are
$$
 \begin{array}{c|l}
 h &100\Pr(\text{success})\\ \hline
 2&10a^2+20(1-a)^2\\
 1&4a^2+4(1-a)^2\\
 0&a^2+12a(1-a).
 \end{array}
 \tag{4}
$$
Indeed the disjoint and containing classes for one pair have sizes ten and five. For two pairs meeting in one letter, four triples avoid both and one contains both, with no mixed choices. For disjoint pairs one triple avoids both, three contain the first and avoid the second, and three do the reverse.

The row for $h=1$ exceeds or equals the row for $h=0$ because $4-20a+19a^2\ge0$. The fraction with $h=2$ is exactly $x$, so the expected score is at least $L_a(x)$. A satisfied pair edge has positive probability of triple success, and both endpoint distributions have at least two supported labels. The same two-endpoint change strictly improves the expectation. Taking a maximizing $a$ gives $y>F(x)$, as required in (2).

## 3. Building limit points

For a probability law $\mu$ on $S_7$ let $Q_k(\mu)$ be the maximum over distributions $p$ on the $k$-subsets of
$$
 q_k(\mu,p)=\sum_g\mu(g)\sum_i p_i p_{g i}.
$$
The point $(Q_2(\mu),Q_3(\mu))$ is in the closure even for connected graphs with the girth requirement.

To see this, on $N$ vertices sample $M=\lceil N^{1+1/(4b)}\rceil$ oriented edges independently with both endpoints independent uniform vertices, and permutations independently from $\mu$. For any deterministic assignment with empirical frequencies $p$ the expected score is $q_k(\mu,p)$. By Hoeffding's inequality and a union bound over at most $21^N+35^N$ assignments, the maximum absolute deviation tends to zero in probability. Approximating maximizing distributions by empirical ones gives convergence of both optimal scores. For $\ell<b$ the expected number of cycles of length $\ell$ is $O_b((M/N)^\ell)$ by counting vertex choices, edge choices and endpoint probabilities, including loops and parallel pairs as lengths one and two. This totals $o(M)$. With probability tending to one we can therefore delete a vanishing fraction of edges to obtain simplicity and the girth bound. Join components by at most $N-1$ bridges with identity permutations. Both scores still converge.

For the following mixtures choose a fixed subset $D$ of size two or three and let $H$ be its stabilizer. For an allowed integer $h$ let $\mu_h$ be uniform on the permutations with $|gD\cap D|=h$. Under left or right multiplication by $H$ this law is unchanged. For any mixture of these laws, averaging $p$ over $H$ leaves $q_k$ unchanged, since we may average independently on both sides. Thus it suffices to optimize over the probability masses on the orbits
$$
 O_i=\{B:|B|=k,\ |B\cap D|=i\}.
$$
For $\mu_h$ the quadratic form on these masses has matrix
$$
 M_h(i,j)=
 \frac{\#\{B:|B|=k,\ |B\cap D|=i,\ |B\cap D'|=j\}}
 {|O_i||O_j|},
 \qquad |D'|=|D|,\quad |D\cap D'|=h .
 \tag{5}
$$
Indeed take $D'=g^{-1}D$ in the sum defining $q_k$. The counts do not depend on the particular choice of $D'$. In particular the matrix is symmetric, and every entry is at most $1/\max(|O_i|,|O_j|)$.

## 4. Realizing the curve and the corners

**Lower arc.** Fix $D$ of size two and take the law
$$
 \mu=x\mu_2+(1-x)\mu_0,\qquad s\le x\le3/13.
$$
For pairs the orbit sizes are $10,10,1$. The entry on the last orbit against itself is $x$ and every other entry is at most $1/10<x$. Thus $Q_2(\mu)=x$.

For triples the orbit sizes are $10,20,5$. By (5), the matrix for the law $\mu$ multiplied by 100 is
$$
 x\begin{pmatrix}
 10&0&0\\0&5&0\\0&0&20
 \end{pmatrix}
 +(1-x)\begin{pmatrix}
 1&3&6\\3&3&2\\6&2&0
 \end{pmatrix}.
 \tag{6}
$$
For example for disjoint $D,D'$ the counts in the middle row are $6,12,2$, obtained by choosing one letter of $D$ and the other two outside $D$ according to membership in $D'$.

The middle row has every entry at most $3+2x\le20x$. The maximum on the two outside indices is at least $20x$ and equals $100 F(x)$ by (4) and (3), since the maximizing first mass on the full interval $[0,1]$ is in $[0,A]$. Allowing mass on the middle index cannot increase this maximum. Indeed condition on whether either of the two independent orbit choices is the middle one, bounding each such entry by $20x$ and using the outside maximum otherwise. This proves $Q_3(\mu)=F(x)$.

**Left edge.** The uniform group law gives $(1/21,1/35)$, with $F(1/21)=1/35$. For the latter identity one can substitute $19A^2-20A+4=0$ in (3). For the other endpoint take $|D|=3$ and $\mu=(\mu_3+6\mu_1)/7$. On pairs the orbits have sizes $6,12,3$, and (5) gives
$$
 144 M_3=\operatorname{diag}(24,12,48),\qquad
 144 M_1=\begin{pmatrix}4&8&8\\8&6&8\\8&8&0\end{pmatrix}.
$$
Thus the mixture matrix is constant with entry $1/21$. On triples the mass at $D$ tests at $1/7$, and $Q_3(\mu)\le3Q_2(\mu)$ by Sections 2 and 3. This yields $(1/21,1/7)$.

**Remaining corners.** The uniform law on the stabilizer of a triple gives $(1/3,1)$, and on the stabilizer of a pair it gives $(1,1/5)$. Indeed for a uniform subgroup law the orbit matrix is diagonal with entries reciprocal to orbit sizes. The identity permutation yields $(1,1)$.

## 5. Finite attainability

To combine the constructions while preserving connectivity, add a fresh root to each large connected graph and join it to one old vertex by $7!$ internally disjoint paths of length $b$, one with each possible product of permutations. This preserves the girth bound and changes the score by a vanishing amount as the edge count grows. For either action and any two prescribed endpoint labels, the number of paths permitting full satisfaction is independent of the labels by transitivity. Each remaining path permits satisfaction of all but one edge. Hence optimal assignments of this augmented graph can be chosen with any specified root value.

Finite rational convex combinations of the resulting pairs can now be attained by taking suitable numbers of copies and identifying the roots. The average is weighted by edge counts, so take copy counts proportional to the desired rational weights divided by the corresponding edge counts. The graphs remain simple and retain the girth bound. This proves that the closure contains the convex hull of the displayed arc and corners, which is the entire region (1) by the linear pieces in (3) and the upper boundary. The rooted pairs are dense there. To realize a rational interior point, surround it strictly by a triangle inside the region. Approximate the vertices by attainable rooted pairs, retaining strict containment. The new barycentric coordinates are rational by the nonsingular linear system defining them, proving exact realization.

Finally the two stabilizer laws used for $(1/3,1)$ and $(1,1/5)$ give connected approximants with the coordinate one unchanged, using the sampling of Section 3 without root augmentation. Indeed all labels fix the designated subset, including those on the bridges. For any such witness one can interpolate its score pair rationally towards $(1,1)$ by taking identical copies joined at corresponding vertices and attaching pendant edges. The identical optima agree at the joined vertex, and pendant edges can always be satisfied. This gives every point of (2) with a coordinate equal to one and completes the proof.
