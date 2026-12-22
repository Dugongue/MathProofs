# What a random zero count remembers

For independent uniform labels, distinct sums can be pairwise independent and still leave a measurable signature in the probability of no hits. We give two ways to read that signature.

* In a sparse model we identify the first correction to the independent **joint law**. For triples it measures additive energy. For triangles it measures alternating sums on octahedra.
* In a finite inverse problem we retain only the **number** of hits. One sufficiently large finite abelian group distinguishes every histogram of integral relation types in a bounded family.

The proofs are informal and self-contained apart from standard linear algebra, finite Fourier inversion and Smith normal form. [Extremal sets and face sums](Extremes.md) gives the equality cases and the exact low moments.

## 1. Two sparse laws

Index the possible hits by a finite set $I$. Write $B$ for product Bernoulli measure of density $p$ on $\{0,1\}^I$. For $S\subseteq I$ let

$$
D_S=\bigotimes_{i\in S}(\delta_1-\delta_0)\ \otimes\ B_{I\setminus S}.
$$

Use the sum of absolute masses as norm. In particular $\|D_S\|=2^{|S|}$. A signed correction therefore controls every event, even one chosen after the index set is known. All constants below are uniform when $n^3p$ stays in a compact subinterval of $(0,\infty)$.

**Theorem 1 (vertex labels).** Give $n$ vertices independent uniform labels in a binary vector space of size $q$. Mark each unordered triple of distinct vertices whose label sum belongs to a fixed nonempty set $A$ of size $m$. Put $p=m/q$ and

$$
e(A)=m^{-3}\#\{(a,b,c,d)\in A^4:a+b+c+d=0\}.
$$

Let $\mathcal C$ consist of four distinct triples on six vertices, each vertex occurring twice. The joint law $P$ satisfies

$$
P=B+p^3(e(A)-p)\sum_{S\in\mathcal C}D_S+O_{\ell^1}(n^{-4}),
\qquad |\mathcal C|=75\binom n6 .
$$

**Theorem 2 (edge labels).** On a complete tripartite graph with $n$ vertices per part give each edge an independent uniform label in any finite abelian group of order $q$. A triangle $x$ is marked when its edge sum equals a prescribed $T(x)$. Put $p=1/q$. For each product $S$ of two vertices per part let $\partial_S T$ be the alternating sum on its eight cells. Then

$$
P=B+p^8\sum_S (q\,{\bf1}_{\partial_S T=0}-1)D_S
       +O_{\ell^1}(n^{-21}).
$$

**Consequences.** For the total count replace $D_S$ by the coefficient vector of $(z-1)^{|S|}(1-p+pz)^{|I|-|S|}$. This follows by summing masses over configurations of each size. At zero hits the correction for either theorem is the sum of the displayed scalar weights times $(1-p)^{|I|-|S|}$. For a singleton in Theorem 1 and zero targets in Theorem 2 the distances from independence have exact orders $n^{-3}$ and $n^{-15}$ respectively, by this lower bound and the norm upper bound. These comparisons keep the binomial baseline intact.

## 2. Proofs of the sparse laws

Write $X_i$ for each mark and $c_S=\mathbb E\prod_{i\in S}(X_i-p)$. The identity $\delta_{X_i}=B_i+(X_i-p)(\delta_1-\delta_0)$ gives the exact expansion $P=\sum_S c_SD_S$. We will use only a short initial segment. Bounding the full sum by absolute values could give a very large error from rare configurations.

### Vertex supports

Let $r$ be the binary rank of the incidence vectors in $S$, $s=|S|$, and $v$ the number of vertices used. Independent rows give independent uniform sums. A row outside the span of the others forces $c_S=0$. Expanding the product and using that deleting $j$ rows drops rank by at most $j$ gives $|c_S|\le 2^s p^r$.

For nonempty support with $c_S\ne0$, split the triples into components joined by shared vertices. In a component of rank $a$, expose triples in connected order. Only independent additions can introduce vertices. The first introduces three and each subsequent independent addition at most two. Equality at $2a+1$ would give a basis whose bipartite incidence graph is a tree, since each basis triple after the first attaches at just one old vertex. Any $h$ selected basis triples then span a forest with $2h+b$ vertex nodes for $b$ components. At most $h-b$ vertex nodes have degree at least two, by summing degrees. Their binary sum therefore has weight at least $h+2b$. No further distinct triple lies in the span, contradicting the absence of a row independent of the rest. Hence $v\le2r$.

All rows have odd weight, so at most $2^{r-1}$ distinct triples occur. A dependence requires $r\ge3$. At rank three there are exactly four rows, whose sum is zero. The first three sums are independent and the fourth is their sum. Thus $c_S=p^3 e(A)-p^4$. For $v=6$ all degrees are two. Regard the four triples as nodes and the six vertices as edges between their two occurrences. This loopless cubic multigraph has equal multiplicities on opposite pairs by the degree equations. Up to permutation these multiplicities are $(1,1,1)$ or $(2,1,0)$, since $(3,0,0)$ repeats triples. The simple case gives $6!/4!=30$ choices. In the other case choose two unordered disjoint pairs of repeated vertices in $\binom62\binom42/2=45$ ways. Each pair combines with each of the remaining two vertices. This proves the coefficient and count. Smaller unions contribute $O(n^5p^3)$.

### Edge supports

Expand each centered indicator as $p$ times the sum of the nontrivial characters evaluated at edge sum minus target. Averaging leaves precisely assignments of nonzero characters to the support whose sums on each axis line vanish, writing the dual group additively. Every used line thus contains at least two cells. Let $t$ be the largest number of active coordinates on one axis. For $t=2$ the support must be a full binary box and the characters alternate between a value and its negative. Orthogonality gives the stated coefficient.

For $t\ge3$ slice on that axis. Each nonempty slice is a bipartite graph of minimum active degree two, hence contains a cycle. Three consecutive edges of such a cycle form a forest of size three. Fix characters on the remaining edges. The row and column equations determine those three by leaf removal. Thus a slice of size $u$ has at most $q^{u-3}$ choices. In one chosen slice we can fix one fewer edge, leaving a fourth edge from the cycle. Its value is prescribed by the line perpendicular to the slice once the other slices are chosen. Consequently $|c_S|\le p^{3t+1}$. At most $3t$ vertices are used. The cost for fixed $t$ is $O_t(n^{3t}p^{3t+1})=O_t(n^{-6t-3})$.

### Uniform summation and truncation

Take $K=\lceil40\log n/\log\log n\rceil$ for sufficiently large $n$. Up to size $K$ the sum of $2^s|c_S|$ outside the empty and displayed supports is $O(n^{-4})$ or $O(n^{-21})$, respectively. Here are details to make the uniformity explicit.

For a given vertex rank $r$ there are at most $2r$ vertices and at most $(2r)^3$ possible triples on them. For edge supports use at most $3t$ vertices drawn from $3n$ and at most $(3t)^3$ cells. With $u=r$ or $t$, choosing vertex sets and then up to $K$ cells, including the factors $4^s$ and the constants in $p$, costs at most

$$
n^{2r}\exp(O(K\log(2r)))\quad\text{or}\quad
n^{3t}\exp(O(K\log(2t)))
$$

before the powers of $n$ from $p$. For bounded $u$ the exponential factor can be replaced by a constant because $s\le(3u)^3$. For $u\le K$ it is at most $n^C$ for an absolute constant (for sufficiently large $n$). Summing beyond any fixed cutoff larger than $C+30$ by geometric decay gives the claimed estimates. We used $t\le s$ and $r\le s$.

Let $Q$ be the stated approximation without the remainder and $H=\sum X_i$. For each $J$ of size $j$ the discrepancy of inclusion probabilities is the sum over omitted $S\subseteq J$ of $c_S p^{j-|S|}$. Summing absolute discrepancies with weights $2^j$ through $K$ costs at most the preceding error times $\exp(2|I|p)$, by summing over supersets.

For clarity, approximate a test function $|f|\le1$ on subsets by its multilinear expansion truncated to degrees below $K$. Its coefficient at $J$ is $\sum_{L\subseteq J}(-1)^{|J|-|L|}f(L)$, bounded by $2^j$. On configurations with $H<K$ this is exact. Otherwise the error is at most $2\cdot3^K\binom HK$ since $\binom Hj\le\binom HK\binom Kj$. To avoid multiplying the discrepancy bound by an exponential, use the sharper remainder $2^K\binom HK$. Indeed for a configuration $U$ of size $H\ge K$, the coefficient of $f(L)$ for $L\subseteq U$ of size $l<K$ in the truncation has absolute value $\binom{H-l-1}{K-l-1}$ by alternating summation. After summing over $L$ this is bounded by $\binom HK\sum_{l<K}\binom Kl$ using $\binom{H-l-1}{K-l-1}\le\binom{H-l}{K-l}$. The missing $f(U)$ costs at most one.

Under $|Q|$ the expectation of $2^K\binom HK$ is $n^{-40+o(1)}$, by domination by a bounded mass of product measures with at most eight forced bits, and $\mathbb E_B\binom Hj\le (|I|p)^j/j!$. Under $P$ the same estimate holds up to the already bounded weighted inclusion discrepancy at $K$. This proves both norm estimates by duality.

## 3. An inverse theorem from one unlabelled count

Let $M$ be an integral matrix with $N$ columns. Give the rows independent uniform labels in a finite abelian group $G$. Let $H_G$ count columns whose indicated linear combination is zero. To a set $S$ of $k$ columns attach

$$
L_S=\mathbb Z^k/M_S^{\mathsf T}\mathbb Z^{\#\mathrm{rows}}.
$$

**Theorem 3.** For fixed $N$, two matrices have identical count laws over all finite abelian groups precisely when their multisets of isomorphism types of $L_S$ agree separately at every size $k$. For any finite candidate family a single finite abelian group suffices simultaneously. In particular this holds under bounds on dimensions and absolute entry sizes.

**Proof.** Smith reduction with nonzero diagonal entries $d_1,\ldots,d_r$ gives

$$
|G|^k\mathbb E\binom{H_G}k
=\sum_{|S|=k} |\operatorname{Hom}(L_S,G)|,
\qquad
|\operatorname{Hom}(L_S,G)|=|G|^{k-r}\prod_j|G[d_j]|.
$$

Indeed invertible integral operations preserve uniformity and the simultaneous zero condition in the respective coordinates. A diagonal equation has $|G[d_j]|$ solutions. The binomial moments determine the count law by expanding $\mathbb E(1+z)^{H_G}$.

Pool the $h$ distinct candidate types over all sizes. For each pair choose a cyclic prime power test distinguishing them. Such a test exists because for $G=\mathbb Z/p^a$ the base-$p$ logarithm of the Hom count has successive differences, starting from level zero,

$$
\operatorname{rank}_{\mathbb Z}L+\#\{j:p^a\mid d_j\}.
$$

The eventual value recovers the free rank and the excesses recover every primary torsion partition. This also explains the connection to column ranks. The free rank is exactly the nullity of $M_S$ over the rationals, while torsion records dependencies invisible to that rank.

List the chosen tests as $G_1,\ldots,G_b$ with $b\le\binom h2$. Form $G_*=\bigoplus_i G_i^{\oplus u^{i-1}}$. For any pair the difference of logarithms of Hom counts is a nonzero polynomial in $u$ of degree at most $b-1$. Some integer $1\le u\le1+(b-1)\binom h2$ avoids all roots. The case $h=1$ needs no test. Order the resulting distinct positive integer counts $a_1<\cdots<a_h$. Choose $D$ so each consecutive ratio to power $D$ exceeds $2^N$. For example $D=1+\lceil N a_h\log 2\rceil$ works by $\log(x/(x-1))\ge1/x$ for $x>1$.

Use the single group $G=G_*^{\oplus D}$ of order $\prod_i |G_i|^{Du^{i-1}}$. At each size the moment now gives a sum of powers $a_i^D$ with total multiplicity at most $2^N$. The largest differing coefficient between two histograms cannot be cancelled by the lower terms on the opposite side. This proves the assertion. The histogram does not specify which subsets carry each type.

## Context

Claude, *A worst-case to average-case reduction for 3SUM*, Anthropic research note 000187, motivates the two incidence models and the affine sections in the companion proofs. We study random labels directly. We make no algorithmic claim. For the broader Hom-count framework see Liu, Tran and Yoshinaga, [$G$-Tutte polynomials and abelian Lie group arrangements](https://arxiv.org/abs/1707.04551).
