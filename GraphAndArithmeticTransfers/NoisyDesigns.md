# Recovering a hidden design graph under three kinds of edge changes

This note extends the [bounded-variable design result](LatinSquares.md). Recovery of the underlying graph works for **every** design of the specified kind, including symmetric designs with nontrivial automorphisms. Only the final discreteness conclusion uses random designs. The estimates are mathematical probability bounds.

## Statement

Let $A$ be a Latin square graph or the block intersection graph of a Steiner triple system, of design order $n$. Write $N$ for its number of vertices and $L$ for the number of vertices on a line. Thus $(N,L)=(n^2,n)$ or $(n(n-1)/6,(n-1)/2)$. In either case $N\le L^2$ for all sufficiently large orders. Form an observed graph on the same vertices as follows.

1. Take an arbitrary symmetric zero-one template constant on the rectangles of an unknown vertex partition, including within each part. Toggle pairs according to this template. Diagonal entries are ignored.
2. Toggle each unordered pair independently with probability $p$.
3. An adversary seeing everything may toggle any further pairs with at most $L/64$ changes incident to each vertex.

The partition and template can depend on the entire design and are fixed before step 2. Let $a>0$ be fixed. There exist constants $C_a,c_a>0$ such that if

$$
0\le p\le c_a/\sqrt{\log N},
\qquad
\text{every part has size at least }\ 
C_a\left(L+\sqrt{Np\log N}\right),
$$

then with probability at least $1-N^{-a}$ the design graph $A$ is recovered exactly, simultaneously against every adversary in step 3. Its adjacency relation is definable on the observed graph in counting logic with **three variable names**. The defining formula may depend on $n$, the design family, $a$ and $p$, and is independent of the design, partition, template and realized errors. For $p=0$ the conclusion is deterministic. The number of parts need not be bounded.

Consequently on a uniform labelled design the observed graph has discrete 5-WL diagonal colors except with probability at most

$$
N^{-a}+\exp(-\Omega(n^2)).
$$

For Latin squares the analogous 4-WL bound has second term $\exp(-\Omega(n^{4/3}\log n))$. The first term can be omitted when $p=0$. These statements use the joint-replacement convention.

## Two distance scales

Every vertex of $A$ has degree $3(L-1)$. Adjacent vertices have at least $L-2$ common neighbors on their shared line. Nonadjacent vertices have at most nine common neighbors since each of three lines through the first intersects each of three through the second in at most one vertex.

We use the following elementary concentration estimate. For independent centered summands bounded in absolute value by two with sum of variances $V$, an absolute constant $b_a$ suffices for the sum to have absolute value at most

$$
b_a(\sqrt{V\log N}+\log N)
$$

except with probability $N^{-a-4}$. Indeed for $0\le t\le1/2$ use $e^u\le1+u+u^2$ on $|u|\le1$ and independence to bound the exponential moment by $e^{t^2 V}$. Apply Markov's inequality with $t$ the smaller of $1/2$ and the proposed deviation divided by $2V$, to either sign. The case $V=0$ is immediate.

For vertices $x\ne y$ compare the two adjacency rows on coordinates outside $\{x,y\}$. If the distance before step 2 was $h$, immediately afterwards its expectation is

$$
(N-2)2p(1-p)+(1-2p)^2h.
$$

The indicators for the coordinates are independent with variance at most $2p$ each. The final adversary changes the distance by at most $L/32$. Put $M=L+\sqrt{Np\log N}$. On a simultaneous concentration event the observed distance differs from that expectation by at most $B_a M$ for some constant $B_a$.

Two vertices with equal template rows (including the conceptual diagonal) had $h\le6L$. For different template rows, a whole part witnesses the difference, giving $h\ge C_a M-2-6L$. As $(1-2p)^2\ge1/2$ eventually, thresholding the observed distance at

$$
(N-2)2p(1-p)+(7+B_a)M
$$

separates the cases for large enough $C_a$. Including equality gives the equivalence classes of identical template rows. Each class is a union of parts, and by symmetry the template is constant on rectangles of these classes.


For any $x,y$ with $x\ne y$, take the majority adjacency of $x$ into the recovered class of $y$, omitting $x$. The true classes are fixed before the independent noise. For each vertex and true class of size $m$ the number of independent toggles into the class is at most $m/8$ simultaneously, except with the stated concentration error per test. Indeed its mean is at most $pm$, its variance at most $m$, and $\log N=o(m)$. At most $3L$ entries differ from the template because of the original graph and at most $L/64$ more because of the adversary. Thus for large enough $C_a$ the majority recovers the template bit. Undoing the template now leaves $A$ with just the last two changes.

## Centered common neighbors

Write $Y$ for $A$ after the independent toggles alone. For $x\ne y$ take

$$
Z_{xy}=\sum_{z\ne x,y}(Y_{xz}-p)(Y_{yz}-p).
$$

Its expectation is $(1-2p)^2$ times the original common-neighbor count. The summands are independent over $z$. For the at most $6L$ coordinates adjacent to either vertex the variance is at most one. Elsewhere it is $p^2(1-p)^2$. Thus the variance sum is at most $6L+Np^2$. Concentration bounds the error by $L/16$ for sufficiently small $c_a$ and large $N$, since $\sqrt{N}\le L$. All concentration events used here and above hold together by the union bound over at most $3N^2$ tests. When $p=0$ they hold identically.

Use the observed entries after removing the template in place of $Y$. This changes the statistic by at most $L/32$, since each changed entry costs at most one. For large orders $(1-2p)^2\ge3/4$, so threshold $L/2$ distinguishes adjacency from nonadjacency. The centering matters here. On coordinates missing both original edges the variance is quadratic in $p$, which is why this second test permits the stated noise scale.

## Variable count

The distance test uses two free variables and a count over a third. The majority test compares two counts over a third variable, using the distance test on two of the three names and locally rebinding the remaining one. A comparison of counts means a finite disjunction over acceptable integer counts between zero and $N$, so it requires no arithmetic predicates. If needed symmetrize the inferred template bit by requiring both directions to agree on value one. The last statistic depends only on the four counts of possible adjacency patterns of a third vertex to the pair in the corrected graph. Each corrected adjacency has only two free names, so its subformula may reuse the remaining name locally. This proves the three-variable assertion.

Substitute the recovered edge formula for adjacency in the counting formulas defining individual vertices in the design note. Atomic adjacency uses at most two names, so the extra locally bound name fits the existing budget. On the recovery event every vertex originally singled out is still singled out. This proves the two probability bounds without any independence assumption on the last changes.
