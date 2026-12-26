# Separated Hadamard graphs and two graph forms of nonuniform separation

Write $d(G,H)$ for the minimum number of edge insertions and deletions taking $G$ to a relabeling of $H$ on the same $N$ vertices. We first construct $2^{\Omega(N\log N)}$ mutually $\Omega(N^2)$-distant graphs with the same intersection array and spectrum. We then compare two statements about exact nonuniform computation. A monotone graph property can retain worst-case hardness on entire edit balls while agreeing with edge majority almost everywhere on **each** uniform edge-count slice. A subgraph-closed property can retain hardness among unions of long cycles that agree on all small induced-subgraph counts.

The graph construction and the logical equivalences below are unconditional. We use the two separations stated in [Shiva Kintali, 25 December 2026](https://shivakintali.github.io/papers/NEXP.pdf) only as possible hypotheses. We do not establish either separation.

## 1. A separated family of distance-regular graphs

**Theorem 1.** For every sufficiently large power of two $q$, put $n=q^2$ and $N=4n$. There are absolute constants $c,\delta>0$ and a map from $\lfloor cN\rfloor$ bits to labeled graphs of order $N$ with the following properties.

* Each adjacency bit is an affine function over $\mathbb F_2$ of the message. The coefficients can be specified deterministically in time $2^{(\log N)^{O(1)}}$.
* Each image is bipartite and distance-regular of diameter four, with array $\{n,n-1,n/2,1\,;\,1,n/2,n-1,n\}$. All have the same spectrum.
* Distinct messages give graphs at distance at least $\delta N^2$, allowing arbitrary permutations of all vertices.

The use of signed rows and columns to form a graph is classical. See [Crampé, Guo and Vinet on Hadamard graphs](https://arxiv.org/abs/2008.04925) for background. For comparison with codes in which a vertex set covers the changed edges on fixed labels, see [Error-Correcting Graph Codes](https://arxiv.org/abs/2406.13867). Here we will need separation after minimizing over labelings.

### A family of matrices

Set $V=\mathbb F_2^d$ with $q=2^d$. For any bit matrix $M$ indexed by $V\times V$ put

$$
H(M)_{(a,i),(j,b)}
=(-1)^{i\cdot j+a\cdot b+M(a,j)}.
$$

This is a signed [Diţă deformation](https://arxiv.org/pdf/0901.2331#page=25) of two Walsh matrices. Rows with different $a$ are orthogonal by summing over $b$, and distinct rows with the same $a$ are orthogonal by summing over $j$. Thus $H$ is a real Hadamard matrix. The graph has one vertex for each signed row and each signed column. Vertices of signs $s,t\in\{1,-1\}$ on opposite sides are adjacent when the corresponding entry is $st$.

Every vertex has degree $n$. Two vertices on one side belonging to different indices have $n/2$ common neighbors, while opposite signs at one index have none. From a fixed vertex the successive layers are itself, its neighbors, the other indices on its side with both signs, its nonneighbors across the partition, and its opposite sign. Indeed a neighbor has one edge back to the root and $n-1$ forward, and a vertex of the second layer has $n/2$ edges in each direction. Each remaining vertex across the partition has one neighbor at the opposite sign and all other neighbors in the second layer. This proves the array. The bipartite incidence matrix on sign-symmetric vectors acts by the all-ones matrix, and on sign-antisymmetric vectors by $H$. Its singular values therefore depend only on $n$, which proves cospectrality.

### An auxiliary bit matrix

A random rectangle will mean $R=A\times J$ where $A$ and $J$ are independent uniform affine planes of dimension two in $V$. Write $\partial_R M$ for the sum modulo two of its sixteen entries. Let $\Gamma$ contain the permutations of $V^2$ obtained by separate affine bijections on the two factors and an optional swap. Write $M^\gamma(a,j)=M(\gamma(a,j))$.

We choose a matrix $K$ with the following properties.

1. For four distinct row labels $a_1,\ldots,a_4$ and any $u\in V$,

$$
\left|q^{-1}\sum_{j\in V}(-1)^{u\cdot j+\sum_{\nu=1}^4 K(a_\nu,j)}\right|\le 1/4.
$$

   The same holds for the transpose.
2. For every nonidentity $\gamma\in\Gamma$,

$$
\Pr_R[\partial_R(K+K^\gamma)=1]\ge 1/10.
$$

Here are existence and uniformity details. For independent fair entries the first averages have mean zero. For the second test choose a uniform point of $R$ after choosing $R$. The point is uniform in $V^2$. A nonidentity element fixes at most half the points, since it is affine on $V^2$. Given that the point moves, its image is also in $R$ with probability at most $3/(q-1)$ by conditioning on the point and using a coordinate that changed. Thus $R\ne\gamma R$ with probability at least $(1-3/(q-1))/2$. In this case the parity is unbiased. The mean of the second test is consequently at least $1/5$ for large $q$.

For either test average the centered summands, each bounded in modulus by two. Two summands whose entry sets are disjoint are independent. Given any summand, the fraction of summands whose entry sets touch it is at most $C/q$ for an absolute $C$. For the first test different columns are disjoint. For the second, a given cell belongs to $R\cup\gamma R$ with probability at most $32/q^2$, and a summand uses at most 32 cells.

In the $2s$-th moment expansion only tuples with no isolated position in the intersection graph contribute. Each such graph contains a spanning forest of at least $s$ edges, one tree in each component. For independent uniform choices of the $2s$ positions, any fixed such forest occurs with probability at most $(C/q)^s$ by revealing parents before children. There are at most $(2s+1)^{2s}$ rooted forests, by recording one parent or a root symbol for each position. The moment is at most

$$
2^{2s}(2s+1)^{2s}(C/q)^s.
$$

All calculations use at most $64s$-wise independence. Take $s=d^2$. By Markov's inequality the probability of deviation at least $1/10$ is $2^{-\Omega(d^3)}$ for each test. There are at most $2^{O(d^2)}$ tests. For a deterministic choice enumerate degree less than $64s$ polynomials on the field of $q^2$ elements in a fixed order, evaluating at distinct cell labels and taking a fixed nonzero binary linear functional of each result. Interpolation gives the required independence under uniform choice of coefficients. All tests can be checked by enumeration in quasipolynomial time. One may construct any finite fields here by trying monic binary polynomials of the required degree and testing for smaller factors. Use the first successful matrix.

### Inserting the message

Fix a set $S\subset V$ of size $t=q/128$ and put $M_x=K+D_x$, where $D_x$ is supported on $S\times S$. We require $D_x$ linear in the message and every nonzero difference to have at least $t^2/64$ ones.

For completeness let $\ell$ be maximal with $8\ell Q\le t^2$ where $Q=2^\ell$. Then $t^2<32\ell Q$. Use up to $\ell Q/2$ message bits as binary coordinates of the coefficients of a polynomial of degree less than $Q/2$ over $\mathbb F_Q$, padding with zeros. Evaluate at every field element. A nonzero polynomial gives at least $Q/2$ nonzero symbols. Encode each symbol with a binary linear map to $8\ell$ bits of minimum nonzero weight at least $\ell$. Such a map exists since a random binary matrix fails with probability at most

$$
2^\ell 2^{-8\ell}\sum_{j<\ell}\binom{8\ell}j
\le 2^\ell 2^{-8\ell}(8e)^\ell<1.
$$

The sum bound follows by weighting with $(1/8)^j$ and the binomial theorem. Exhaustive choice takes $2^{O(\ell^2)}$ time. Fill the square in a fixed order, leaving unused positions zero. This gives the required distance, and $\ell Q/2$ is at least a fixed positive multiple of $N$.

Two consequences will be used. First, the bound in test 1 for any $M_x$ or its transpose remains below $1/2$ since only columns in $S$ can change the average. Second, for distinct $x,y$ and every $\gamma\in\Gamma$,

$$
\Pr_R[\partial_R(M_x+M_y^\gamma)=1]\ge c_0
\tag{1}
$$

for an absolute $c_0>0$. For nonidentity $\gamma$, subtract at most $32(t/q)^2$ from test 2 by the union bound. For identity, choose a uniform point in the random rectangle. With probability at least $t^2/(64q^2)$ it lies in the difference support. Conditional on that point, the probability any of the three other row labels or three other column labels is in $S$ is at most $6(t-1)/(q-1)$. Outside this event the parity is one.

### Recovering the affine coordinates from an approximate match

Suppose toward a contradiction that along a sequence $q\to\infty$, distinct $x,y$ give graphs matching under permutations with $o(N^2)$ edge errors. Discard the $o(n)$ vertices incident with more than $o(n)$ errors, using for example a threshold equal to $n$ times the square root of the error fraction plus one. All uses of $o(1)$ below are uniform on the retained indices.

The common-neighbor counts for two retained vertices change by $o(n)$. Thus vertices from distinct indices on the same side map to one side, since they have $n/2$ common neighbors. The retained portions of the two sides map to different sides by cardinality. Retained opposite signs of one index must then map to opposite signs of one index. Swapping target sides if necessary replaces $H(M_y)$ by its transpose, which after reordering labels is $H(M_y^T)$. Write the resulting bit matrix as $M'$.

Keep row and column indices with both signs retained. Their images give permutations on indices, after arbitrary completion, with independent sign changes. In comparing $H(M_x)$ to this signed and permuted $H(M')$, each kept row and each kept column has $o(n)$ mismatches. Indeed the entries record adjacency to one sign per index, and omitted indices contribute only $o(n)$ more errors.

Call the $q$ rows with a common first label $a$ a fiber. On four rows the average of their pointwise product has absolute value either one or less than $1/2$. To see this, summing over $b$ requires the four first labels to sum to zero for a nonzero average. If all are distinct, apply test 1 with the message inserted. Otherwise they occur in pairs, and the average has modulus one precisely when the four second labels also sum to zero. Repetitions of rows are allowed. The transpose has the same property with column fibers indexed by $j$. For kept rows the modulus changes by $o(1)$ under the comparison, since column signs cancel and only $o(n)$ entries are in error. Hence the modulus-one test is preserved.

Given two distinct kept rows in the same fiber, all but $o(n)$ choices of a third row admit a kept fourth row giving modulus one. Use the third row's first label and add the difference of the original second labels to its second label. This is a permutation of the choices. In contrast, for two first labels that differ there are at most $2q$ choices of a third row that permit even one completion, since its first label must match one of those two. Consequently every kept part of a fiber maps into a single fiber. The same argument applies to columns.

All but $o(q)$ fibers on either side contain $(1-o(1))q$ kept indices, by averaging. Call them large fibers. Their images determine injections of their labels, since two large fibers cannot fit inside one. Complete these injections to permutations $\alpha,\beta$ of $V$ on the row and column sides respectively.

We claim that $\beta$ agrees almost everywhere with an affine bijection. Fix one large row fiber. For each $u\in V$ choose two kept rows of this fiber whose second labels differ by $u$, possible since more than half remain. Their product is the character $(-1)^{u\cdot j}$. Their images are in a common fiber. Comparing the products gives some $v(u)\in V$ and $e(u)\in\mathbb F_2$ such that

$$
u\cdot j=v(u)\cdot\beta(j)+e(u)
$$

for a $1-o(1)$ fraction of $j$, uniformly in $u$. Indeed the identity holds outside $o(n)$ column indices and both sides are constant on kept parts of large column fibers. Comparing the three identities at $u,w,u+w$ shows that $v,e$ are additive, since a nonzero affine form cannot vanish on more than half the points and $\beta$ is a permutation. Also $v$ has trivial kernel. Thus $v(u)=Tu$ for an invertible $T$, and $e(u)=u\cdot z$. Averaging over $u$ shows $j=T^{\mathsf T}\beta(j)+z$ for all but $o(q)$ labels, since a wrong vector fails half the character tests. The analogous argument using column products proves the assertion for $\alpha$.

Replace $\alpha,\beta$ by these affine bijections. For each large fiber on which the label still agrees, choose one kept index. The representatives can be chosen so that only $o(q^2)$ of their mutual entries mismatch. This follows by choosing uniformly and independently in each such fiber, since each has size at least $q/2$ and there are $o(n^2)$ mismatches in all. Call the chosen indices $(a,i_a),(j,b_j)$ and their images $(\alpha(a),i'_a),(\beta(j),b'_j)$. Comparing entries gives, outside $o(q^2)$ cells,

$$
M_x(a,j)+M'(\alpha(a),\beta(j))=L_a(j)+P_j(a)
$$

where each $L_a,P_j$ is affine. Indeed the first collects $i_a\cdot j+i'_a\cdot\beta(j)$ and the row sign, and the second collects $a\cdot b_j+\alpha(a)\cdot b'_j$ and the column sign. Define missing forms arbitrarily. Every rectangle sum on the right vanishes, since affine forms sum to zero on binary planes. A random rectangle avoids the exceptions with probability $1-o(1)$. This contradicts (1), including the possible transpose. Thus the uniform positive distance constant exists. Adjacency bits are affine by construction. $\square$


**A consequence for graph measurements.** For fixed $q$ all the centers have identical homomorphism counts from every graph of treewidth at most two, with no limit on its size. This uses the usual bounded-treewidth principle, for which see [Dell, Grohe and Rattan](https://arxiv.org/abs/1802.08876). Here it follows directly. Let $A_r$ be the zero-one matrix of distance $r$. By the intersection array, $A_1A_r$ is a linear combination of the distance matrices determined by the array, with a positive coefficient on $A_{r+1}$ for $r<4$. Beginning with $A_0=I$, each $A_r$ is thus a polynomial in $A_1$ prescribed by the array. Their span is closed under matrix products and entrywise products with the same structure constants for all centers. All row sums are constant and common as well.

Use the elimination characterization of treewidth two or less. Successively remove a vertex with at most two remaining neighbors, joining these neighbors if necessary. In the homomorphism sum each initial edge has weight $A_1$. Combining factors on one pair uses entrywise product. Summing out a vertex with two neighbors uses matrix product, with one neighbor it uses a row sum, and with none it multiplies by the order. Constant scalar factors can always be taken outside the sum. Thus the full count is common to the family.


### A larger family with controlled adjacency functions

**Theorem 1A.** In Theorem 1 the number of message bits can be raised to $\lfloor c' N\log_2 N\rfloor$ for an absolute $c'>0$ if each adjacency bit may be computed by a polynomial-size OR of ANDs of affine bits. The same distance, uniformity and graph conclusions hold, with possibly different constants.

**Proof.** Keep $K$ and $S$, and put $r=\log_2 t$. For each $j\in S$ use a permutation $\sigma_j$ of $S$, extended by the identity on $V\setminus S$. Put $\sigma_j=\mathrm{id}$ for $j\notin S$. Take the matrix

$$
H_\sigma((a,i),(j,b))=(-1)^{i\cdot j+\sigma_j(a)\cdot b+K(a,j)}.
$$

It is Hadamard by the same two orthogonality sums, since $a\ne a'$ implies $\sigma_j(a)\ne\sigma_j(a')$ for every $j$. Thus the associated graphs have all the stated common invariants.

Identify $S$ with $r$-bit strings. For each $j\in S$, use $r$ stages. Stage $k$ independently interchanges or preserves the two strings of each pair differing only in coordinate $k$. There are $B=t^2r/2$ switches overall. Put a binary linear code of dimension $\Omega(B)$ and distance $\Omega(B)$ on these switches, using the construction in Theorem 1 with $B$ in place of $t^2$. If an input has the same output in two networks for $j$, its whole path is the same, since after stage $k$ it has the first $k$ output bits followed by the remaining input bits. Each switch that differs therefore lies on paths of inputs whose outputs differ, counting paths in the first network. Each input visits $r$ switches. Hence two different encoded messages have

$$
|\{(a,j):\sigma_j(a)\ne\tau_j(a)\}|=\Omega(B/r)=\Omega(q^2).
$$

For given input and candidate output, the prescribed path is tested by a conjunction of $r$ affine bits. Disjoining over the outputs giving the requested adjacency bit proves the description bound.

Suppose two such graphs from distinct messages agree after relabeling except for $o(N^2)$ edge errors along a sequence of orders. We explain the changes to the preceding recovery proof.

Each row and column differs from the corresponding one of $H(K)$ in at most a $t/q$ fraction of entries. Consequently each four-row or four-column product average changes by at most $8t/q=1/16$. The test of modulus greater than $1/2$ therefore identifies exactly the original modulus-one patterns of $H(K)$, with a uniform gap on both sides of the threshold. Comparing kept indices preserves this test, so the same argument with third and fourth rows gives fiber permutations $\alpha,\beta$. To recover $\beta$ choose a large row fiber whose label and image label are both outside $S$. Every index on each side of this comparison then has its unmodified row, even if the target matrix was transposed. Such a fiber exists since at most $2t$ labels are excluded besides the $o(q)$ small fibers. The character argument applies unchanged, and choosing a column fiber the same way recovers $\alpha$.

With one representative per fiber as before, the equation for affine forms now holds for $K+K^\gamma$ off $o(q^2)$ exceptional cells and the sets $S\times S$ and $\gamma^{-1}(S\times S)$. Here $\gamma$ combines the two recovered affine maps with the possible swap. A random rectangle hits these sets or exceptional cells with probability at most $32(t/q)^2+o(1)<1/10$. Test 2 forces $\gamma$ to be the identity. In particular there was no swap. Thus all but $o(n)$ row and column indices map within their own fibers.

Choose one kept row per available correctly matched large fiber. There are $o(qn)$ mismatches between these rows and all columns in total, from the kept-row bound. In all but $o(q)$ column fibers $j$, all but $o(q)$ of these selected rows have $o(q)$ mismatches in that fiber, by averaging twice. Restrict also to large correctly matched column fibers, and write the column permutation there as $b\mapsto\theta_j(b)$ on kept indices, completing it arbitrarily. For each such $j$ and each of these good row labels $a$ we have, for all but $o(q)$ choices of $b$,

$$
\sigma_j(a)\cdot b=\tau_j(a)\cdot\theta_j(b)+c_{aj}+e_j(b),
$$

where $c_{aj}$ absorbs the row sign and the two terms involving $j$ and the row indices, and $e_j(b)$ is the column sign. The exceptions can be bounded uniformly by taking successive square roots of the average error fractions.

For each $u\in V$ choose two good labels outside $S$ differing by $u$, possible since they number more than $q/2$. Adding their equations shows that $u\cdot(b+\theta_j(b))$ is constant for all but $o(q)$ values of $b$, uniformly in $u$. These constants are additive by comparing triples of characters as before. Averaging over $u$ therefore gives $\theta_j(b)=b+z_j$ for almost every $b$. Now compare any good $a$ to one good label outside $S$. Substitution and cancellation show that $(\sigma_j(a)+\tau_j(a))\cdot b$ is constant for almost every $b$. Hence $\sigma_j(a)=\tau_j(a)$. This holds for all but $o(q^2)$ pairs, contradicting the switch distance. $\square$

## 2. Hardness on edit balls with negligible disagreement on every slice

Use either pair of classes

$$
(\mathcal T,\mathcal C)
=(\mathrm{NEXP},\mathrm{TC}^0_{\rm nu})
\quad\text{or}\quad
(\mathrm{NSUBEXP},\mathrm{NC}^1_{\rm nu}).
$$

Here $\mathrm{NEXP}$ is the union of nondeterministic time $2^{m^a}$ over positive integers $a$ and $\mathrm{NSUBEXP}$ is the intersection of nondeterministic time $2^{m^\varepsilon}$ over $\varepsilon>0$, allowing different machines. The input length is $m$. The nonuniform classes use polynomial size and respectively constant depth with majority gates or logarithmic depth with bounded fan-in Boolean gates. Both contain polynomially many affine output bits and polynomial fan-in majority. For the bounded fan-in case, parity uses a balanced tree, and majority uses carry-save addition of the bits. In each constant-depth round replace triples of binary numbers by two numbers with the same total, using the sum bit and shifted carry bit independently at each position. After logarithmically many rounds, add the last two numbers and compare in logarithmic depth by ripple carry on logarithmically many bits. Both classes allow composition a fixed number of times at polynomially related lengths.

Graphs are encoded by the upper triangle of the adjacency matrix, with a fixed convention on nontriangular lengths. Graph properties are invariant under vertex permutations. Monotonicity here means closure under adding edges at fixed order.

**Theorem 2.** The separation $\mathcal T\not\subseteq\mathcal C$ is equivalent to the existence of a monotone graph property $P$ in $\mathcal T$ with all of the following features.

1. On graphs of each fixed order $N$ and each fixed edge count, the fraction on which $P$ differs from strict edge majority is at most $2^{-\Omega(N^2)}$, uniformly over the edge count.
2. At the orders of Theorem 1, $P$ is constant on every ball $d(G,H)\le\rho N^2$ around a graph $H$ of that family, for one $\rho>0$. No family in $\mathcal C$ computes the prescribed values even on the centers alone.
3. Fix any distribution at each such order on permutations and sets of at most $\rho N^2$ edge flips. Apply the sampled permutation and flips to the labeled centers. For every fixed $a>0$, no family in $\mathcal C$ succeeds with probability at least $1/2+N^{-a}$ on **each** center at every sufficiently large such order. The distribution is common to the centers of a given order.

**Proof.** Take $L\in\mathcal T\setminus\mathcal C$. For each order of Theorem 1 regard a nonzero message as a word followed by a one and zero padding, with the last one marking the end. Mark its graph positive precisely if the word belongs to $L$. Leave the zero message negative. Every input length admits a fixed such padding at order $N=O(m+1)$ by the geometric spacing of the orders.

Choose a rational $0<\rho<\min(\delta/4,1/1000)$. Accept strict edge majorities at all orders. Also accept if some positive center, after relabeling, has at most $\rho N^2$ of its edges missing from the input. This is monotone. It belongs to $\mathcal T$ by guessing the message and labeling, using Theorem 1 and testing the word in $L$. Quasipolynomial overhead and polynomial changes of length preserve both time conventions. The centers have $h=2n^2=N^2/8$ edges each. Thus all balls lie below strict majority at large orders. A negative center lacks at least $\delta N^2/2$ edges of each relabeling of each positive center because the edge counts coincide. This proves constancy. A circuit correct on every center would compose with affine encoding and padding to decide $L$.

On a uniform slice of at most half the possible edges, a prescribed set of $r$ edges is present with probability at most $2^{-r}$ by sampling without replacement. For a fixed relabeled center the chance of missing at most $k=\lfloor\rho N^2\rfloor$ of its edges is at most $\binom hk 2^{-(h-k)}$, by choosing $k$ edges to ignore. Since $k/h\le 0.008$, the bound $\binom hk\le(eh/k)^k$ gives $2^{-\Omega(N^2)}$ even after a union bound over $2^{O(N)}N!$ choices. The case $k=0$ is immediate. Above half the two predicates coincide.

Finally, independent repetition and majority with $O(N^{2a+1})$ samples and a sufficiently large constant make the failure probability for each center less than the reciprocal of the number of centers by the elementary Chernoff bound. Fix samples that succeed on all centers simultaneously. Permuting and flipping prescribed positions costs just wiring and negation. This would give an exact nonuniform family on the centers. The converse follows because exact computation of $P$ would include all centers. $\square$

The slice estimate implies the same error bound under every mixture of uniform slices, including every independent equal-edge-probability model. The noise lower bound has a different quantifier. It concerns success on every center under a common perturbation distribution.

## 3. A subgraph-closed class with almost full agreement on induced profiles

For context, the labeled speed of a hereditary property counts the graphs on a fixed labeled vertex set belonging to the property. See [Balogh, Bollobás and Weinreich](https://www.sciencedirect.com/science/article/pii/S009589560091952X). Here we compare two classes both by this count and by the number of isomorphism types.

**Theorem 3.** Fix $0<\varepsilon<1$ and either pair of classes above. There is a fixed polynomial-time class $B$ of graphs of maximum degree at most two, closed under arbitrary subgraphs. The separation $\mathcal T\not\subseteq\mathcal C$ is equivalent to the existence of a subgraph-closed class $P\supseteq B$ in $\mathcal T$ with the following properties.

* The added graphs are unions of cycles. Among the members of $P$ of order $N$, their fraction is at most $2^{-\Omega(N^\alpha\log N)}$ on labeled graphs and $2^{-\Omega(\sqrt N)}$ on isomorphism types, for a fixed $\alpha>0$.
* There are specified families of 2-regular graphs at a sequence of orders $N$ on which no family in $\mathcal C$ recognizes $P$. At any one of these orders, all graphs in the specified family agree on the number of induced copies of **every** graph on at most $\lfloor N^{1-\varepsilon}\rfloor$ vertices.

**Proof.** Fix an integer $d\ge 2$ with $\alpha=1/(d+1)<\varepsilon$. For each $m\ge1$ put $L_m=8m^d$. Assign to bit $i$ for $0\le i<m$ the four lengths beginning at $u=L_m+4i$. These intervals are disjoint, including across different values of $m$. For bit zero include cycles of lengths $u,u+3$, and for bit one include cycles of lengths $u+1,u+2$. Every resulting graph has $2m$ cycles of distinct lengths and order

$$
N_m=\sum_{i=0}^{m-1}(2L_m+8i+3)=m(2L_m+4m-1).
$$

These form the specified family at $N_m$. Each adjacency bit can be taken to be a constant, an input bit or its negation, by assigning a fixed block of $2u+3$ vertices to each bit and using two fixed layouts within that block.

Take $B$ to contain all disjoint unions of paths, allowing isolated vertices. Also allow any such union together with a nonempty proper subcollection of the cycles of some specified graph. This is subgraph-closed since breaking a cycle produces paths. Membership takes polynomial time by inspecting the components. From the length of one cycle find its interval and thus $m$, check that each bit's observed lengths fit a common choice, and check that fewer than $2m$ cycles occur. No cycle is allowed twice.

For a language $L$ add to $B$ exactly the full specified graphs of words in $L$, up to isomorphism, without additional path components. Each proper subgraph of an added graph belongs to $B$. Different words give different cycle multisets. Hence if $L\in\mathcal T\setminus\mathcal C$, the resulting class belongs to $\mathcal T$ by direct reading of the word and is hard on the specified families by the literal substitution above. Conversely hardness even on this promise rules out computing membership everywhere.

Each added type has at most $N_m!/(2L_m)^{2m}$ labelings, by independent rotations and reflections. There are at most $2^m$ types. A single path on $N_m$ vertices has $N_m!/2$ labelings, giving the labeled estimate since $m=\Theta(N_m^\alpha)$. For the unlabeled estimate there are already $2^{\Omega(\sqrt N)}$ types of path forests. Choose any subset of the path orders from 2 through $\lfloor\sqrt N\rfloor$ and add isolated vertices to reach $N$. Since $m=o(\sqrt{N_m})$ this gives the second estimate.

Finally let $s=\lfloor N_m^{1-\varepsilon}\rfloor$. For large $m$ every cycle has length greater than $2s+1$. Balls of radius $s$ about every vertex are the same rooted path. For a connected graph on at most $s$ vertices every homomorphism with prescribed root image is contained in that ball. Hence the homomorphism counts agree, also for disconnected graphs by multiplication. To pass to injective counts subtract the contributions for each nontrivial partition of the vertices into equal-image classes, using the injective counts of the smaller quotients by induction. Loops contribute zero. Inclusion-exclusion over missing edges then gives equal induced counts, dividing by the automorphism group order for unlabeled copies. Omit finitely many initial orders without affecting nonuniform hardness. $\square$

The construction also works for every subset of the set of words without a time restriction. More precisely the interval of subgraph-closed classes between $B$ and $B$ together with all full specified graphs is a Boolean lattice indexed by the words. Every class in the interval has the same two asymptotic speed ratios to $B$, both equal to one.
