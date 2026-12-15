# Counting rooted graphs of three-way tables for Kronecker coefficients

Consider a collection of $n$ triples with prescribed multiplicities in each coordinate. A move exchanges one coordinate between two triples. We use these moves twice. In one direction a chip distribution must vanish after one round, and in reverse a different distribution must return to its starting configuration. Pairing the distributions gives a finite positive counting rule and a statistic for growth under first-row extension.

**Scope.** Each object has weight one. The rule uses modular addition and can test a proposed object without computing any multiplicity, comparing it with other objects, or testing a matrix rank. The proof uses linear algebra and symmetric group representations. The modular tests can encode cancellation, and the objects can be very large. This is a proposed answer in the finite-count sense of [ProofAtlas 273, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The stronger question of a $\#\mathrm P$ rule with polynomial-size witnesses remains open here. See [Campbell](https://arxiv.org/abs/2604.23286) for the general question and [Plethysm is in #BQP](https://doi.org/10.4230/LIPIcs.CCC.2026.28) for the complexity interpretation. This is a written proof for review. No priority claim is intended.

## 1. Objects

Take partitions $\lambda,\mu,\nu$ of $n\ge 1$. A **table** $T$ is a multiset of $n$ triples of positive integers. In the first coordinate, letter $i$ occurs $\lambda_i$ times, and similarly the other two coordinates use $\mu,\nu$. Write $T_{ijk}$ for its cell counts. Order the tables lexicographically by their vectors of cell counts, listing cells in increasing lexicographic order and taking smaller counts first. Thus $T_{111}$ is compared first.

Put $L=3n(n-1)$ and choose the least prime $p>\max(n,L)$. Any prime beyond this threshold works. Keep chip counts in $\{0,\ldots,p-1\}$, discarding complete groups of $p$ at each site.

Draw a directed multigraph on the tables.

* For each unordered pair of occurrences and each coordinate on which they differ, exchange the two entries in that coordinate. Draw one arrow from the old table to the new one. Count coincident outcomes with multiplicity, including loops.
* At each table add $\sum_i(i-1)(\lambda_i+\mu_i+\nu_i)$ loops, padding the parts by zeros.

In a round, each chip sends one copy along every outgoing arrow. These copies alone form the next distribution after discarding groups of $p$. In a reverse round reverse every arrow first, retaining its multiplicity.

Now form a second graph, the **object being counted**. It is a connected simple bipartite graph on a subset of distinct tables, with specified black and white classes and one distinguished black root. A single black vertex is allowed. Every edge joins an earlier black table to a later white one and has a label from $1$ to $p-1$. An edge here may join any such pair, independently of the move arrows.

Apply the following tests to every vertex separately. Each test starts on the full move graph with all unspecified chip counts zero.

1. For a black table put one chip there and the edge label at each neighbor. After one forward round there must be no chips anywhere.
2. For a white table put $p-1$ chips there and the edge label at each neighbor. After $p-1$ reverse rounds the initial distribution must be restored.

Graphs are identified by their tables, classes, labeled edges and root. There is no choice of names for vertices or ordering of chips. For $n=0$ take one empty object.

**Theorem 1.** The number of these objects is $g_{\lambda,\mu,\nu}$. A given table is the root of at most one object.

For example, with margins $(1,1),(1,1),(2)$ the tables are the off-diagonal and diagonal permutation matrices in that order. Each sends two arrows to each, counting loops. Here $p=7$. The edge of label $6$ from the first to the second works. The forward distribution $(1,6)$ vanishes and the reverse distribution $(6,6)$ is multiplied by $4$ per round, returning in six rounds. No isolated black vertex works, and vanishing forces the displayed edge label.

## 2. Why the walk detects the multiplicity

Let $A_{ST}$ count arrows from $T$ to $S$. First work over $\mathbb C$. The space with basis the tables is the space of coinvariants under simultaneous permutation of positions in three words of contents $\lambda,\mu,\nu$. Indeed, the orbits are exactly the tables. On one word let $Z$ sum the actions of all transpositions, and set
$$
 c(\rho)=\sum_i \binom{\rho_i}{2}-\sum_i(i-1)\rho_i.
$$
On words of content $\rho$, the equal-letter transpositions already supply $\sum_i\binom{\rho_i}{2}$ loops. Thus $A$ is induced by the sum over the three axes of $Z-c(\rho)I$. Each such operator commutes with simultaneous permutation.

We use two classical facts. By Young's rule the permutation module on words of content $\rho$ has constituents $[\sigma]$ only for $\sigma$ dominating $\rho$, with $[\rho]$ appearing once. See B. E. Sagan, *The Symmetric Group*, second edition, §2.11. The class sum $Z$ acts on $[\sigma]$ by the sum of its box contents, namely $c(\sigma)$, by the [Jucys–Murphy formula](https://arxiv.org/pdf/1211.2789#page=10).

Strict dominance implies $c(\sigma)>c(\rho)$. Indeed, write $d_i=\sigma_i-\rho_i$. The partial sums of $d_i$ are nonnegative, some positive, and their final sum zero. The difference of contents is the dot product of $d_i$ with the strictly decreasing weights $(\sigma_i+\rho_i-1)/2-(i-1)$, so summation by parts gives strict positivity. Every content sum lies between $-\binom n2$ and $\binom n2$ by comparison with the column and row.

Consequently $A$ is diagonalizable with integer eigenvalues in $[0,L]$. Only the triple $[\lambda],[\mu],[\nu]$ contributes to eigenvalue zero. Its simultaneous coinvariants have dimension $g_{\lambda,\mu,\nu}$ by self-duality of the symmetric group irreducibles and averaging.

Reduce the integer matrix modulo $p$. The identity
$$
 \prod_{r=0}^{L}(A-rI)=0
$$
persists with distinct roots. The characteristic polynomial also reduces, and zero stays distinct from all the positive eigenvalues. Thus $K=\ker A$ over $\mathbb F_p$ still has dimension $g_{\lambda,\mu,\nu}$. Fermat's theorem and diagonalizability give
$$
 \{y:(A^{\mathsf T})^{p-1}y=y\}
 =\operatorname{im} A^{\mathsf T}=K^\perp.
$$
Here orthogonality uses the ordinary coordinate pairing. This is why the return test reverses the arrows.

## 3. Why a root has a unique extension

Call a position a leader if it is the first nonzero position of some vector of $K$. Write $I$ for the leaders and $J$ for all other positions. Row reduction gives $|I|=\dim K$ and unique vectors
$$
 x_i=e_i+\sum_{j\in J,\ j>i} b_{ij}e_j\in K
 \qquad(i\in I).
$$
They form the reduced echelon basis. For $j\in J$ put
$$
 y_j=-e_j+\sum_{i\in I,\ i<j} b_{ij}e_i.
$$
These vectors pair to zero with each $x_i$, and their distinct final positions and their number make them a basis of $K^\perp$. Its possible final nonzero positions are exactly $J$.

Draw black vertices $I$, white vertices $J$, and precisely the edges with $b_{ij}\ne0$, labeled by their representatives. The tests hold by Section 2. For any black root take its connected component. All incident labels are retained at every vertex of the component.

Conversely, in any valid object the first test forces every black vertex into $I$ by its first nonzero position. The second forces every white vertex into $J$ by its last nonzero position. The distribution at a black vertex $i$ is therefore exactly $x_i$, since it has the prescribed coordinates on all of $I$. Likewise the white distributions are exactly $y_j$. Every incident edge at every included vertex is forced. Connectedness selects precisely the component of the root, proving Theorem 1.

In particular one may count on the full vertex set by omitting connectedness and marking one black vertex. The same argument gives a unique unmarked filling. Taking the marked component is a bijection to the original objects.

## 4. The corner records first-row growth

Let $\alpha,\beta,\gamma$ be fixed tails of sizes $a,b,c$. Write $\alpha[n]=(n-a,\alpha_1,\ldots)$ whenever this is a partition, and similarly for the other tails. Put $g_n=g_{\alpha[n],\beta[n],\gamma[n]}$.

**Theorem 2.** If the triples at $n-1$ and $n$ are defined and $n\ge2$, then
$$
 g_n=g_{n-1}+\#\{\text{objects at }n\text{ whose root has }T_{111}=0\}.
$$
In fact, using a common allowed prime for both sizes, adding one occurrence of $(1,1,1)$ to the root gives a bijection from the smaller objects onto those with positive root corner. The new object is determined by the new root.

To see this, identify tables with monomials $X^T$ in variables $X_{ijk}$. On any axis let $E_{uv}$ replace one occurrence of the letter $v$ by $u$, summing over occurrences. This is a derivation. On the appropriate weight space,
$$
 A=\sum_{\text{axes}}\sum_{u<v} E_{vu}E_{uv}.
$$
Indeed, reversing a replacement on the same occurrence contributes the extra loops, while reversing on a different occurrence exchanges two unequal entries. Over $\mathbb C$ give monomials squared norms $\prod_{ijk}T_{ijk}!$ and make them orthogonal. Then $E_{vu}$ is adjoint to $E_{uv}$, so each raising operator $E_{uv}$ with $u<v$ kills $\ker A$.

This implication holds modulo $p$ as well. The image of $\prod_{r=1}^L(A-rI)$ over $\mathbb C$ lies in $\ker A$, so applying any raising operator to this product gives an integer matrix identically zero. Reduce modulo $p$ and use that the product acts on the modular kernel by the nonzero scalar $(-1)^L L!$. The converse follows from the displayed sum. Thus the chip distributions vanishing in one round are precisely the polynomials killed by all raising operators.

Every raising operator kills $X_{111}$. Multiplication by this variable identifies the smaller kernel with the part of the larger kernel divisible by $X_{111}$, by the product rule and cancellation in a polynomial ring. A vector whose first nonzero table has positive corner is divisible by this variable because of the chosen order. Increasing the corner by one preserves the order. This proves the bijection on leaders and hence on objects.

More generally, fix one prime allowed through size $n$ and let $d$ be any earlier size from which all the triples are defined, with $1\le d\le n$. Iteration gives
$$
 g_d=\#\{\text{objects at }n\text{ whose root has }T_{111}\ge n-d\}.
$$
Thus a single set of objects records the whole sequence up to $n$ in the distribution of one cell.

For example, the triple $(3,2),(3,1,1),(3,1,1)$ has two roots for $p=61$. Writing $ijk$ for one occurrence, they are
$$
 \{113,122,131,211,211\},\qquad
 \{111,123,132,211,211\}.
$$
Only the second descends to the triple $(2,2),(2,1,1),(2,1,1)$. These lists can be reproduced by building the 46 tables and reducing a kernel basis as in Section 3.

If $n>a+b+c$ every table has positive corner, since at most $a+b+c$ occurrences differ from $(1,1,1)$. This recovers a sufficient range for Murnaghan stability. For earlier work and sharper stability bounds see [Briand, Orellana and Rosas](https://arxiv.org/abs/0907.4652). The statistic here distinguishes the additional roots even before stability.

## 5. Counting excess under addition

The same objects give a second growth statistic. For the classical semigroup property see [Pak and Panova, Theorem 4](https://arxiv.org/pdf/1306.5085). Write $a,b$ for triples of partitions of positive sizes, with $g(a),g(b)>0$. Add them componentwise after padding by zeros. Use the same prime, chosen for the combined size, throughout. Use common cell coordinates by padding the tables with zero cells too.

**Theorem 3.** The excess
$$
 g(a+b)-g(a)-g(b)+1
$$
counts the following objects. Use the original rule without symmetry reduction. Take the unique full unmarked fillings at $a$ and $b$ described in Section 3. Let $x$ be the **last** black table in the first filling and $y$ the **first** black table in the second. Count rooted objects at $a+b$ with root $z$ passing both tests.

* $z-y$ has a negative cell or is white in the first filling.
* $z-x$ has a negative cell or is white in the second filling.

If a difference is nonnegative, its margins already ensure it belongs to the indicated filling. Both fillings may be included as part of the object, since their tests force them uniquely.

**Proof.** Write $X,Y$ for the sets of black tables in the two fillings. Each sum of a table of $X$ with a table of $Y$ is black at $a+b$. Indeed multiply the two polynomials with the given leading tables from Section 4. The raising operators kill the product by the product rule. The first table of the product is the sum of the first tables, with coefficient one, since lexicographic order is preserved under translation. Thus $X+y$ and $x+Y$ are both subsets of the black tables of the sum. The former ends at $x+y$ and the latter starts there. Their intersection is exactly that table. The tests count the remaining black roots once each. $\square$

In particular there is a positive count for the excess even when both input multiplicities are greater than one. All orders and colors in this argument refer to the chosen common prime. Only the counts need be independent of that choice.

For a strict example take each input triple to be $((6,3),(6,3),(6,3))$. Each has multiplicity two. The sum has multiplicity four, leaving one excess object. The finite calculations in Section 7 can be used with $p=919$ for this example.

## 6. Size and a symmetry reduction

For the original rule, one may include the nonzero chip lists after each round in the object, sorted by table and without repetitions. These lists are unique. Each occupied site has $O(n^2)$ moves. For a reverse step the distinct predecessor tables can be found by the same swaps because each swap is reversible, then their forward multiplicities can be counted directly. Verification takes polynomial time in $n$ and the total displayed size. This observation gives no polynomial bound on that size.

Indeed, for $(1^n),(1^n),(n)$ the tables are permutations. The kernel is the line with coefficients the permutation signs. Each transposition changes sign and the added loops balance the swaps, while the sign representation squared is trivial. The single black vertex must connect to all other $n!-1$ tables.

Here is an optional smaller rule. On each axis allow permutations of letters within blocks of equal part size $d$. For the product group $H$ of all these permutations put $\chi(h)$ equal to the product of their signs raised to the corresponding powers $d$. Discard an orbit if any stabilizer element has $\chi=-1$. In each remaining orbit take its earliest representative $T$ and use the vector
$$
 f_T=\sum_{S=hT\text{ distinct}}\chi(h)e_S.
$$
Compute the chip matrix on the remaining representatives by taking the coefficient at $S$ of $A f_T$ as the entry from $T$ to $S$, using the least nonnegative residue modulo $p$ as the arrow multiplicity. Use the same two tests and the same connected graphs on this smaller ordered set.

For justification, $A$ commutes with $H$. Over $\mathbb C$ its kernel transforms by $\chi$. To check this last assertion for adjacent letters $u,v=u+1$ of equal multiplicity $d$, the raising operator kills the kernel, and so does the lowering operator. In fact the commutator $[E_{uv},E_{vu}]$ is the difference of the two letter counts on this weight space and is zero. Adjointness thus gives equal squared norms for the two images. Exponentiating these operators fixes each kernel vector under the elementary shears on these two letters. The product of the upper shear of parameter $1$, lower shear of parameter $-1$ and upper shear of parameter $1$ is the signed exchange
$\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$.
Removing its sign contributes $(-1)^d$. Adjacent exchanges generate each block.

The vectors $f_T$ form a basis of this character subspace by the orbit condition. Hence the restricted integer matrix has exactly the same zero multiplicity and obeys the same annihilating polynomial. Sections 2 and 3 now apply. In the permutation example the reduction leaves one site. The reduction is optional and Theorem 2 uses the original order and tables.

Even after this reduction, some connected objects exceed every polynomial size bound. Take even $m$, $\lambda=\mu=(m,m-1,\dots,1)$, $n=m(m+1)/2$, $\nu=(n)$. There are no repeated parts to permute, and the multiplicity is one. Write $X=(X_{ij1})$. The product of the leading principal minors of $X$ of sizes $1$ through $m$ is a kernel vector. It has the required margins, and replacing a later row by an earlier one inside any affected determinant gives zero, as does the column operation. This is exactly annihilation by the raising derivations of Section 4.

Set to zero all entries outside the consecutive diagonal blocks of size two. For block $r$, on rows $2r-1,2r$, the specialized product contains its determinant raised to $m-2r+1$, together with one factor of its upper left entry. This follows by considering each even and odd prefix. The blocks use disjoint variables, and all binomial coefficients in the expansion are nonzero modulo $p$ since the exponents are smaller than $p$. Hence the original support has size at least
$$
 \prod_{r=1}^{m/2}(m-2r+2)=2^{m/2}(m/2)!.
$$
The one black vertex and its neighbors have to contain this support. This rules out a polynomial bound for these explicit objects, while leaving other encodings possible.

## 7. Finite checks

For one choice up to permuting the axes, all 102 triples with $1\le n\le5$ and at most 120 tables were checked. The full-graph counts agreed with the independent character formula
$$
 \sum_{\rho\vdash n}
 \frac{\chi^\lambda(\rho)\chi^\mu(\rho)\chi^\nu(\rho)}
 {\prod_i i^{m_i(\rho)}m_i(\rho)!},
$$
where $m_i$ counts parts equal to $i$ and $\chi^\lambda$ denotes the irreducible character. The symmetry reduction gave the same counts, with 72 nonempty reduced graphs and 30 empty ones. These checks illustrate the proof.

To reproduce the full-graph calculation, list for each table $i$ all forward distributions with initial entry $1$ at $i$, earlier entries zero and output zero. For larger instances these lists can be generated by linear equations over the prime field. For a reverse distribution at $j$, use $p-1$ at $j$ and allow at each earlier $i$ zero or a label offered at $j$ by a forward distribution at $i$. Keep only distributions passing the return test. Choose one distribution per table, require the two ends of each possible edge to agree on its label including absence, and choose one forward vertex to mark. This is a finite constraint count. For the independent character calculation one may use the Frobenius formula, extracting the coefficient of $x^{\lambda+(r-1,\ldots,0)}$ in
$\prod_{i<j}(x_i-x_j)\prod_{d\in\rho}(\sum_{i=1}^r x_i^d)$
for $r=\ell(\lambda)$, and analogously for the other two partitions.
