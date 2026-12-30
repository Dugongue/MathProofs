# Bounding subgroup generators by normal elementary abelian ranks

Let $d$ be a nonnegative integer. Suppose $A$ is a finite nilpotent group in which every normal elementary abelian $p$-subgroup has dimension at most $d$ over $\mathbb F_p$, for every prime $p$.

**Theorem.** Every subgroup of $A$ has a generating set of size at most

$$
                             r(d)=2d^2+d.
$$

If $A$ acts faithfully on a set of size at most $n$ with at most $k$ orbits, where $n\ge 1$, then

$$
                             |A|\le n^{k(d+d^2)}.
$$

For fixed $k,d$, on permutation groups with at most $k$ orbits one can test nilpotence and the normal elementary abelian rank hypothesis in deterministic polynomial time. On success one can list **all** subgroups in polynomial time. Applied to an action on a cell, the order bound concerns the induced permutation group on that cell.

## 1. Generators of matrix subgroups

We first show that every $p$-subgroup $U$ of $\mathrm{GL}_t(\mathbb Z/p^e\mathbb Z)$, for $e\ge1$, has at most $2t^2$ generators. The case $t=0$ is trivial. The image modulo $p$ needs at most $t(t-1)/2$ generators. Indeed the $p$-part of

$$
                     |\mathrm{GL}_t(\mathbb F_p)|
                     =\prod_{i=0}^{t-1}(p^t-p^i)
$$

is $p^{t(t-1)/2}$, and each strict enlargement in a $p$-group increases order by a factor of at least $p$.

For $1\le j\le e$ write $U_j$ for the elements of $U$ congruent to the identity modulo $p^j$. Then $U_e=1$. For $j<e$ let $V_j$ be the image of

$$
       U_j\longrightarrow M_t(\mathbb F_p),\qquad
       I+p^j X\longmapsto X\bmod p .
$$

This is a homomorphism to the additive matrix group with kernel $U_{j+1}$, so $V_j$ is a vector space. For $j+1<e$ the $p$th power of $I+p^jX$ belongs to $U_{j+1}$. Its image in $V_{j+1}$ is $X\bmod p$ except when $p=2$ and $j=1$. This follows by the binomial expansion modulo $p^{j+2}$. For odd $p$ the intermediate coefficients are divisible by $p$ and $jp\ge j+2$. For $p=2$ the last term has valuation at least $2j$.

Start with lifts of a basis of $V_1$ if $e>1$. At a later level $j+1$, the elements already generated realize the entire preceding layer by induction. Their $p$th powers therefore realize a spanning set for the image just described. Include additional lifts only for a basis of a complement of its span in $V_{j+1}$. Achieving every layer generates $U_1$, since one can cancel the image of an arbitrary member in successive quotients until reaching $U_e$. At ordinary steps the cost is $\dim V_{j+1}-\dim V_j$, so the total telescopes to at most $t^2$ in the absence of the exceptional step.

At the exceptional step the image of squaring on the layer is

$$
                             f(X)=X+X^2
                             \qquad(X\in V_1).
$$

Only its linear span is used. On the space of strictly upper triangular matrices, $f$ is injective. For $Y=X+X^2$ the finite sum $Y+Y^2+Y^4+\cdots$ recovers $X$, by cancellation in characteristic two and nilpotence. The strictly upper triangular space has codimension $t(t+1)/2$ in all matrices. Counting the distinct images on its intersection with $V_1$ gives

$$
              \dim\langle f(V_1)\rangle\ge \dim V_1-t(t+1)/2 .
$$

Thus at most $t(t+1)/2$ generators are added to the telescoping bound. Including the image modulo $p$ gives at most

$$
                t(t-1)/2+t^2+t(t+1)/2=2t^2
$$

generators, as claimed. When $e=1$ there is only the image modulo $p$, and when $e=2$ there is only one congruence layer.

## 2. Passing to abelian groups of different exponents

Let $B$ be a nontrivial finite abelian $p$-group of exponent $p^e$ with $t$ cyclic factors. Choose a surjection

$$
                \pi:(\mathbb Z/p^e\mathbb Z)^t\longrightarrow B
$$

taking the standard generators to cyclic factor generators. It induces an isomorphism modulo $p$, from the free module modulo $p$ onto $B/pB$.

The stabilizer of $\ker\pi$ in $\mathrm{GL}_t(\mathbb Z/p^e\mathbb Z)$ maps onto $\operatorname{Aut}(B)$. In fact for an automorphism of $B$ lift the images of the $t$ generators arbitrarily to columns in the free module. The resulting endomorphism intertwines the quotient map with the given automorphism. It is invertible modulo $p$, so its determinant is a unit and the matrix is invertible. It preserves the kernel setwise by finiteness.

If $P$ is a $p$-subgroup of $\operatorname{Aut}(B)$, a Sylow $p$-subgroup of its preimage maps onto $P$. Indeed its index in that preimage is prime to $p$, whereas the index of its image is a power of $p$ dividing that index. Section 1 therefore bounds the number of generators of $P$ by $2t^2$. This argument uses no assumption that the cyclic factors have equal orders.

## 3. The nilpotent group

Fix a nontrivial Sylow $p$-subgroup $P$ of $A$. Choose an abelian normal subgroup $B$ of $P$ maximal by inclusion. It is nontrivial by the center of $P$. We have $C_P(B)=B$. Otherwise $C_P(B)/B$ is a nontrivial normal subgroup of $P/B$, so by conjugacy orbit counting it meets the center nontrivially. A central subgroup of order $p$ in this intersection has preimage generated by $B$ and one element centralizing $B$. That preimage is abelian and normal in $P$, a contradiction.

The subgroup of elements of $B$ killed by $p$ is characteristic in $B$, normal in $P$ and centralized by the other Sylow factors of $A$. It is thus normal in $A$. Its dimension equals the number $t$ of cyclic factors of $B$, so $t\le d$.

For any $S\le P$ conjugation gives an embedding

$$
                         S/(S\cap B)\hookrightarrow\operatorname{Aut}(B).
$$

The quotient needs at most $2t^2$ generators. The subgroup $S\cap B$ needs at most $t$, since its elements killed by $p$ form a subspace of those of $B$. Lifting quotient generators and adding kernel generators gives the required bound $2d^2+d$.

Every subgroup of $A$ is the direct product of its intersections with the Sylow factors, since each prime component of any element is a power of it. Pad the respective lists of generators by identities to equal length and multiply entries in corresponding positions. Their prime components recover all the original generators. This proves the first assertion, also when $A=1$.

## 4. Faithful actions and the order bound

Let $m_1,\ldots,m_\ell$ be the orbit sizes, with $\ell\le k$, and put $M=\operatorname{lcm}(m_1,\ldots,m_\ell)$, using $M=1$ for an empty set. On an orbit of size $m_i$ the orbits of a Sylow $p$-subgroup have size exactly the $p$-part of $m_i$. Indeed a point stabilizer splits into its Sylow components, and its index factors accordingly. Every cycle of a $p$-element has length a power of $p$ bounded by that orbit size, hence dividing it. Taking the prime components of each permutation shows by faithfulness that

$$
                         \exp(A)\mid M,\qquad M\le n^k .
$$

In each Sylow factor choose the subgroup $B$ of Section 3, and let $B_*$ be their product. This is a self-centralizing abelian normal subgroup of $A$ generated by at most $d$ elements, by the same combination of generator lists. Consequently $|B_*|\le M^d$. Conjugation embeds $A/B_*$ into $\operatorname{Aut}(B_*)$, and the images of $d$ generators specify any automorphism. Therefore

$$
                  |A|\le |B_*|^{1+d}\le M^{d+d^2}\le n^{k(d+d^2)} .
$$

## 5. Checking the hypothesis

For fixed $k,d$ use permutation group order and nilpotence tests as in [the group table procedure](../NilpotentGroupRecognition/Recognition.md#the-table-and-its-cost). Check the orbit bound and reject orders exceeding the proved bound before enumerating elements. On the remaining inputs the group can be listed by generator traversal in polynomial time.

Enumerate every tuple of $r(d)$ elements, permitting identity padding, and list the subgroups they generate, discarding duplicates. This includes the trivial subgroup, also for $r(d)=0$. For each listed subgroup $S$ and every $g\in A$, require that $\langle S,g\rangle$ is on the list. If this fails the hypothesis cannot hold by the generator theorem. If it passes the list is complete, since any subgroup can be reached from the trivial subgroup by adjoining one element at a time.

Inspect all listed normal subgroups for the elementary abelian property and reject any of dimension greater than $d$. This uses normality under generators, commutativity, and the test that every element is killed by a common prime $p$ for a nontrivial candidate of order $p^j$. In that case the dimension is $j$. All enumerations have polynomial cost for fixed $k,d$. In particular the generator bound is used to justify rejection of incomplete lists, without assuming the hypothesis on inputs still under test.
