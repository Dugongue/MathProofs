# Ordered induced universality at the counting threshold in rigid strongly regular graphs

A linearly ordered graph contains an ordered graph if there is an order-preserving induced embedding. For every $N$-vertex ordered graph containing all ordered graphs on $k$ vertices,
$$
\binom Nk\ge 2^{\binom k2},
$$
since each subset gives only one ordered graph. We approach this bound while requiring strong regularity and pointwise definability in the unordered graph.

Throughout, $\log$ denotes logarithm to base two. Put $q=2^D$, $N=q^2-1$ and
$$
b_D=4D-2\log(4D)+1+2\log e .
$$
The counting bound implies $k\le b_D+o(1)$ by Stirling's formula. Indeed $k\le 2\log N-2\log k+1+2\log e$, and in testing $k\ge b_D$ one may use $\log k\ge\log b_D$.

**Theorem.** For every sufficiently large $D$ there is a strongly regular graph with parameters
$$
(N,q^2/2,q^2/4,q^2/4)
$$
and a linear order on its vertices with all the following properties.

1. It contains every ordered graph on
$$
k_*=\left\lfloor b_D-8\log(4D)/D\right\rfloor
$$
vertices.
2. For $k_0=\lfloor b_D-1\rfloor$, every ordered graph on $k_0$ vertices occurs on at least $cN/k_0^4$ subsets with pairwise intersections of size at most one, for an absolute $c>0$. In particular the graph remains ordered induced universal at $k_0$ after arbitrary changes to fewer than $cN/k_0^4$ adjacencies.
3. Each vertex is individually definable in the unordered graph by a first-order formula with at most five variable names, without parameters. Thus the graph is rigid and the order itself can be defined with five names. The formulas may depend on the graph.

The first conclusion gives the counting threshold up to a vanishing error inside the floor. In particular, disregarding order, this supplies rigid strongly regular hosts for all $k$-vertex graphs of order $O(k2^{k/2})$, by taking $D=\lceil k/4+(\log k)/2+2\rceil$. We do not assert that the polynomial factor is needed without the order.

Compare [Cameron's embedding theorem](https://www.sciencedirect.com/science/article/pii/S0012365X03002310) for strongly regular hosts and [Alon's theorem](https://web.math.princeton.edu/~nalon/PDFS/induniv5.pdf) giving the asymptotically optimal order for general unordered hosts. Our matrix uses the parallel classes of the Wallis and Fon-Der-Flaass construction described by Cameron, here in a normalized binary form. We follow the strategy of packing copies before proving concentration as in Alon's argument. In our model the different choices in one row of blocks are highly dependent. A bound on the kernel of an overlap system works simultaneously for all targets.

## 1. The matrix

Let $V=\mathbb F_2^D$. For each $i\in V$ choose a permutation $d_i$ of $V$ fixing zero. Let $b_{ij}=b_{ji}$ be bits with $b_{ii}=b_{i0}=0$. Use a point $(i,x)$ for each $i,x\in V$ and binary adjacency
$$
A((i,x),(j,y))=x\cdot d_i(j)+y\cdot d_j(i)+b_{ij}.
\tag{1}
$$
The block $i$ consists of points with first coordinate $i$. The matrix is symmetric, the diagonal zero, and $(0,0)$ has zero row. The sign matrix $(-1)^A$ is Hadamard. For rows in distinct blocks, the sum of the row products over column block $j$ vanishes by the distinctness of the two vectors supplied by $d_j$. For two distinct rows in block $i$ the sum over the entire matrix vanishes since $d_i$ runs through all vectors. Deleting $(0,0)$ gives the required graph by the row weights and distances. We order blocks consecutively in any fixed order and use any order within each.

We reserve a set of $O(D)$ blocks, including zero, for the logical argument. On the remaining $M=q-O(D)$ ordinary indices the row permutations are independent uniform permutations fixing zero. The bits between distinct ordinary indices are independent fair bits, independent of the permutations.

## 2. Packing ordered copies

Fix $k=k_*$ or $k_0$, and put $h=\binom k2$. For a given target $F$ on $k$ ordered vertices consider only candidates using one point from each of $k$ distinct ordinary blocks, in their prescribed order. Condition on the row permutations. Each candidate prescribes $h$ independent bits, so the number $Z$ of successful candidates has conditional mean
$$
\mu=\binom Mk q^k 2^{-h}.
$$
Stirling's formula gives
$$
\log\mu=k\big(2D-\log k+\log e-(k-1)/2\big)-\tfrac12\log k+O(1).
$$
Consequently $\mu\ge k^{12}$ at $k_*$ and $\mu\ge c_1 q^2/k^{3/2}$ at $k_0$ for some absolute $c_1>0$. For the first estimate use $k/(4D)\to1$ and $\log k\le\log(4D)$. For the second the parenthesized expression is at least $1/2$ and $2^{k/2}$ is of order $q^2/k$.

Count ordered pairs of successful candidates sharing at least two blocks, including identical pairs. Call this count $Y$. We will bound its conditional expectation uniformly over all $F$.

Let $S,T$ be independent uniform $k$-subsets of the ordinary indices, $U=S\cap T$ and $s=|U|$. Define $L_U$ to be the fraction of choices $z_i\in V$ for $i\in U$ satisfying
$$
z_i\cdot d_i(j)+z_j\cdot d_j(i)=0,\qquad i,j\in U,\quad i\ne j.
\tag{2}
$$
For two candidates on these sets to be compatible, the equations on shared bits have this form with $z_i$ the sum of the two point coordinates and possibly nonzero right sides depending on $F$ and the positions in the two lists. A compatible affine system has the same number of solutions as its homogeneous system. Conditional on compatibility the success probability is $2^{-2h+\binom s2}$. Thus
$$
\mathbb E_b Y\le\mu^2 R_k,\qquad
R_k=\mathbb E_{S,T}\left[{\bf1}_{s\ge2}\ 2^{\binom s2}L_U\right].
\tag{3}
$$
Importantly, $R_k$ is independent of the target.

For the expectation over permutations, first give the $d_i(j)$ in (2) independent uniform values in $V$. Conditioning on nonzero distinct values within each row gives exactly the required law. The conditioning event has probability at least $1-O(k^3/q)>1/2$. In the independent model, if $a$ of the $z_i$ are zero, each equation costs one independent fair bit except for the $\binom a2$ automatic equations. Averaging over independent uniform $z_i$ gives
$$
\mathbb E_d\left[2^{\binom s2}L_U\right]
\le 2\sum_{a=0}^s\binom sa q^{-a}2^{\binom a2}.
$$
The terms $a=0,1$ in (3) thus contribute $O(k^4/q^2)$ by bounding $\Pr(s\ge2)$ by $\mathbb E\binom s2$. For $a\ge2$ the sum is bounded by twice
$$
\sum_{a=2}^k T_a,\qquad
T_a=\binom ka^2\binom Ma^{-1}q^{-a}2^{\binom a2},
$$
since $\mathbb E\binom sa=\binom ka^2/\binom Ma$ by counting shared subsets.

For $2\le a\le k/2$, $2^{(a-1)/2}\le q$, so $T_a\le(2k^2/q)^a$ for large $D$, using $\binom Ma\ge (M-a+1)^a/a!$ and $\binom ka\le k^a/a!$. At the other end $T_k=1/\mu$, and for $0\le j\le k/2$,
$$
\frac{T_{k-j}}{T_k}\le
\left(k^2q^2 2^{-3k/4+1/2}\right)^j .
$$
Indeed $\binom Mk/\binom M{k-j}\le q^j$ and the drop in the triangular exponent is $j(2k-j-1)/2$. The base tends to zero. Thus with probability at least $9/10$ over permutations, simultaneously for the two sizes,
$$
R_k\le C(k^4/q^2+1/\mu)
\tag{4}
$$
for an absolute constant $C$, by Markov's inequality.

Fix such permutations. Let $H$ be the largest number of successful candidates sharing no pair of blocks. Then $Z^2\le H Y$. Indeed in the conflict graph of the successes, keeping the vertices preceding all neighbors in a random order gives expected independent set size $\sum_v 1/(1+\deg v)\ge Z^2/Y$ when $Z>0$. Cauchy–Schwarz and (3) imply
$$
\mathbb E_b H\ge1/R_k\ge c_2\min(q^2/k^4,\mu).
\tag{5}
$$

### Concentration for the packing

We include the lower-tail argument. Index the independent bits by $j$, and let $H_j$ be the largest packing avoiding bit $j$, hence a function of all the other bits. Then $0\le H-H_j\le1$ and $\sum_j(H-H_j)\le hH$, by looking at a single maximizing packing.

Write $\operatorname{Ent} W=\mathbb E[W\ln W]-(\mathbb E W)\ln(\mathbb E W)$, using natural logarithms in this paragraph. For $W=e^{-\lambda H}$ with $0<\lambda\le1$, tensorization gives
$$
\operatorname{Ent} W\le\sum_j\mathbb E\operatorname{Ent}_j W
\le h\lambda^2 \mathbb E[WH].
$$
Here $\operatorname{Ent}_j$ varies only bit $j$. The first inequality follows by applying the relative entropy chain rule to the law tilted by $W/\mathbb E W$, using convexity to bound conditioning on the preceding bits by conditioning on all other bits. For the second, bound the one-bit entropy from above by the conditional mean of $W\ln(W/a)-W+a$ with $a=e^{-\lambda H_j}$, since this is minimized at the conditional mean of $W$. The integrand equals $W(e^\lambda-1-\lambda)(H-H_j)$, at most $W\lambda^2(H-H_j)$.

For $f(\lambda)=\ln\mathbb E e^{-\lambda H}$ this gives $(f/\lambda)'\le-h f'$. Integrating from zero yields $f(\lambda)\le-\lambda\mathbb E H/(1+h\lambda)$. With $\lambda=1/h$ we get
$$
\Pr(H\le\mathbb E H/4)\le\exp(-\mathbb E H/(4h)).
$$
By (5) this is summable over all $2^h$ ordered graphs of either size, with sum tending to zero. Thus, conditional on (4), both packing assertions hold with probability tending to one. A pair of vertices belongs to at most one member of each packing, proving the edit assertion.

## 3. Arranging names for every block

We specify the reserved indices, keeping the distribution in Section 2. All vector coordinates below are in $V$, with standard basis $e_1,\ldots,e_D$.

Take a graph $J$ on $D$ points by subdividing the six edges of a complete graph on four vertices to distinct path lengths $2,3,4,5,6,D-18$. The sum of the lengths is $D+2$, giving the required number of points. Take the set
$$
A_0=\{e_i\mid 1\le i\le D\}\ \cup\
\{e_i+e_j\mid ij\in E(J)\}.
$$
Also choose a basis $B_0$ disjoint from $A_0$ and its pair sums. This is possible by successively avoiding a proper subspace and polynomially many points. Reserve the indices in $\{0\}\cup A_0\cup B_0$.

Choose an injection $g\colon A_0\to V\setminus\{0\}$ such that the vectors
$$
g(e_i)+g(e_j)+g(e_i+e_j)\qquad (ij\in E(J))
\tag{6}
$$
span $V$. Indeed choose the values on units first, then on the first $D$ edge labels avoid the translate of the span already obtained and all used values and zero. Finish injectively.

Set all bits between reserved indices to zero. Keep $b_{ii}=b_{i0}=0$ as required, and take the remaining bits independent fair. Set $d_0$ to the identity.

* For $i\in A_0$ choose any three-dimensional subspace containing $i$. Require $d_i$ to fix it pointwise and also to fix $A_0\cup B_0$ pointwise.
* For $i\in B_0$ require $d_i$ on $A_0$ to equal $g$.

Choose all remaining permutation entries by independent uniform completions of the rows, always fixing zero.

### Blocks are intrinsic

Temporarily use the deleted point as a formal zero with zero row, by case splits in all formulas. With probability tending to one, four distinct rows sum to zero over the binary field only if they are all in one block. To see this, fix four points. If a block occurs with odd multiplicity, some nonzero block does. On every ordinary column block outside the at most four indices, the sum tested at its point of second coordinate zero involves an independent fair bit from that nonzero block. The probability of success on all tests is exponentially small in $q$.

The other mixed case consists of two pairs from different blocks $i,j$, with nonzero differences $u,v$ in their second coordinates. The equations require
$$
u\cdot d_i(t)=v\cdot d_j(t)\qquad(t\in V).
$$
At least one row permutation, say $d_i$, is random apart from $O(D)$ fixed entries. Condition on $d_j$ and expose $\lfloor q/8\rfloor$ unprescribed entries in $d_i$. At every step at most half of all vectors give the required bit and at least $q-O(D)-q/8$ vectors remain available. Thus each conditional probability is at most $2/3$ for large $D$. Both bounds survive a union over at most $q^8$ choices of four points.

Conversely any two distinct points of a block extend to such a zero sum by taking a second pair with the same difference. This defines the block equivalence with five variable names, four points and a test column. The zero block is the one containing the formal zero.

### Finding the reserved labels

On the block set define
$$
j+_i k=l\quad\Longleftrightarrow\quad d_i(j)+d_i(k)=d_i(l).
$$
This is expressible with five names. Given representatives for $i,j,k,l$, vary a fifth point over the block of the first and ask for equality of the sums of the three adjacency bits of the first and fifth points against the representatives of $j,k,l$. By (1) this is precisely the indicated relation. In particular $+_0$ is the original addition.

Say a nonzero index $i$ passes if $+_i$ agrees with $+_0$ on some three-dimensional subspace for $+_0$ containing $i$. For this test choose $j,k$ independent together with $i$ in the original space. Test that the two additions agree on the pairs
$$
(i,j),\quad(i,k),\quad(j,k),\quad(i,j+_0 k).
$$
This checks all seven nonzero values of the linearity condition. Each comparison needs only one result besides the two inputs and index. Independence just requires $j$ outside $\{0,i\}$ and $k$ outside $\{0,i,j,i+_0 j\}$.

All $i\in A_0$ pass. With probability tending to one these are the only passing indices. For an ordinary $i$ there are at most $q^2$ possible subspaces. In any one of them, after exposing images of a basis, the four other nonzero images are prescribed if the test is to pass. This costs $O(q^{-4})$. For $i\in B_0$ the same bound holds for subspaces containing at most one element of $A_0$, by including that element if present in the basis. A subspace containing two such elements is spanned by $i$ and those two, by the choice of $B_0$. There are $O(D^2)$ possibilities. In each, expose all nonzero images there except the image of $i$. Linearity determines that remaining value, giving probability $O(q^{-1})$. The union bounds over the ordinary and reserved indices both tend to zero.

On the identified $A_0$ the triples of distinct labels summing to zero are exactly the two units and the corresponding edge label for each edge of $J$. The only other potential case, three edge labels, would require a triangle. Thus the units are precisely those with at least three distinct partners in such triples, since $J$ has minimum degree two. This test uses four names for the unit and partners, with the individual partner test using a local witness. On units, adjacency in $J$ is now recognized by their sum belonging to $A_0$.

Each point of $J$ can be named. The four vertices of degree three are distinguished by their incident triples of path lengths, since every path has its own length. These lengths are tested by nonbacktracking walks to another degree-three vertex with all internal vertices of degree two. The recursion keeps the previous, current and next vertex. Once both endpoints are named, positions on their path are recognized by prescribing a given point at one step, using one further name. Hence each unit and then each block is named. Indeed every block is a sum in $+_0$ of a specified list of units, expressed by recursively splitting off one summand.

## 4. Naming points inside the blocks

For $i\in B_0$ the point $(i,0)$ is characterized in its block as follows. For each zero-sum triple $j,k,l$ of $A_0$ require three nonneighbors in those respective blocks, one in each, whose sum of adjacency bits to **every** point in all $A_0$ blocks is zero. This takes five names, the candidate, three nonneighbors and a test point. The triples are a fixed finite conjunction using the individual block names.

Indeed if the three nonneighbors have second coordinates $u_j,u_k,u_l$, the final requirement says
$$
(u_j+u_k+u_l)\cdot t=0\qquad(t\in A_0)
$$
by the fixed permutations and zero bits on the reserved part. Thus $u_j+u_k+u_l=0$. For candidate $(i,x)$ the three nonadjacencies now give
$$
x\cdot(g(j)+g(k)+g(l))=0.
$$
The spanning condition (6) forces $x=0$. Conversely the zero point in that block works using three zero second coordinates.

For any $i\in A_0$ we can now name $(i,0)$ by nonadjacency to all the named $(j,0)$ for $j\in B_0$ since $d_i$ fixes the basis $B_0$ pointwise. Thus every reserved $(j,0)$ is named.

For every block $i$ the set of directions $d_i(j)$ with $j\in A_0\cup B_0$ spans $V$ with probability tending to one simultaneously. For $i\in A_0$ or $i=0$ this is automatic. For $i\in B_0$ it follows from (6). For ordinary $i$, the probability that all these directions lie in a given linear hyperplane is at most $2^{-|A_0|-|B_0|}$ by sampling without replacement from nonzero vectors. There are fewer than $q$ hyperplanes and at most $q$ rows, and $|A_0|+|B_0|=3D+2$. Consequently the adjacency pattern to the named reserved points with second coordinate zero determines every point in each block by (1), even though bits between ordinary and reserved indices may be nonzero.

All formula descriptions use local rebinding. For example a call testing whether a point belongs to a named block reuses all variables other than that argument. The block labels used as arguments of the addition relations are represented by arbitrary points in those blocks. No order was assumed in the formulas.

The probability of all structural events of Sections 3 and 4 tends to one. Condition (4) holds with probability at least $9/10$, and the packing properties then fail with conditional probability tending uniformly to zero. Hence for every sufficiently large $D$ there is a choice giving all the assertions at once. $\square$
