# A suffix-closed path model for Kazhdan–Lusztig polynomials

We select ordinary directed paths in a Bruhat interval, including paths with jumps. Every suffix of a selected path is selected. At every vertex the selected paths divide the possible one-edge extensions of selected suffixes into consecutive blocks. The statistic of a path is read from the size of its block. Only odd sizes of auxiliary subsets are used to check the division. The rule has no rank tests, signed objects, polynomials as input, or recursion on passing sets.

This is a global combinatorial rule for [Brenti's Problem 1.10](https://www.samuelfhopkins.com/OPAC/files/proceedings/brenti.pdf). Earlier approaches include Shunia's [*Nested masks for Kazhdan–Lusztig polynomials*](https://hexagonmath.org/pdf/2612.01387v1), *Packing subexpressions for Kazhdan–Lusztig polynomials* and *A trace projector and layers of Kazhdan–Lusztig masks*. Here no reduced word is needed once the reflection-labelled interval is given. The proof uses established positivity for existence. Uniqueness and the reduction to short odd tests will be elementary.

## 1. The rule

Let $[u,v]$ be a Bruhat interval of any Coxeter system. Put $h_x=\ell(v)-\ell(x)$. Use every directed edge $x\to y$ within the interval for which $x^{-1}y$ is a reflection and $\ell(x)<\ell(y)$. The edge label is that reflection. Fix one total order of vertices, used to order vertex lists lexicographically. Independently choose a reflection order for the edge labels. A rising path has strictly increasing labels. For an explicit reflection order one may use the positive roots of the geometric representation normalized to have coordinate sum one, ordered lexicographically in a fixed ordering of the simple roots. A root strictly between two rays in their positive cone normalizes to a strict convex combination, giving the reflection-order condition. The support of $v$ suffices by the standard parabolic subword property.

List **all** paths ending at $v$ in the interval. A marking gives each path either a blank or a nonnegative integer. Mark the empty path at $v$ by zero. Test all other vertices simultaneously as follows.

**Blocks.** At $x<v$, write $h=h_x$ and $D=\lfloor(h-1)/2\rfloor$. Make the ordered list of paths starting at $x$ whose suffix after one edge is marked, meaning nonblank. Require this list to be partitioned into consecutive nonempty blocks of weakly decreasing lengths. Exactly the first path in each block is marked, and all paths outside the list are blank. The possible block lengths are

$$
h-2d,\qquad 0\le d\le D.
$$

Give the first path in such a block the mark $d$. Exactly one block has length $h$.

**Subset tests.** For each odd integer $r$ with $3\le r\le 2D-1$, require the following two finite collections to admit a bijection. Write $[b]=\{1,\ldots,b\}$, with $[0]$ empty.

* On the left take a marked path from $x$ of mark $d$ and an $r$-subset of $[h-d]$ meeting its last $h-2d$ positions.
* On the right take a rising path of $k$ edges from $x$ to some $y>x$ with $1\le k\le r$, a marked path from $y$ of mark $d$, and an $(r-k)$-subset of

$$
\left[d+\frac{\ell(y)-\ell(x)-k}{2}\right].
$$

Every jump increases length by a positive odd number, so the indicated size is a nonnegative integer. The two paths on the right are separate choices. No rise condition is imposed where they meet. A bijection is only a test of equal sizes and is not part of a marking.

**Theorem.** There is exactly one legal marking. The set $M(u,v)$ consists of those paths from $u$ that are nonblank in some legal marking. For their marks $s$,

$$
P_{u,v}(q)=\sum_{\gamma\in M(u,v)}q^{s(\gamma)}.
$$

The marking is independent of the reflection order when the vertex order is fixed. Restricting it to any upper subinterval with the inherited orders gives that subinterval's marking. In particular the selected paths form a suffix-closed family. No rising paths longer than $2\lfloor(h_x-1)/2\rfloor-1$ are needed for the subset tests at $x$. For $h_x\le4$ there are no subset tests.

## 2. Proof

We use the ordinary normalization $P_{v,v}=1$, $P_{x,v}(0)=1$ and $\deg P_{x,v}\le D$ for $x<v$. The defining relation is

$$
q^{h_x}P_{x,v}(q^{-1})=\sum_{x\le y\le v}R_{x,y}(q)P_{y,v}(q).
$$

By [Dyer's rising path formula, as recalled in equations (2.1)–(2.2) and the preceding change of variable](https://cfc.nankai.edu.cn/_upload/article/files/a2/6c/13dd3d364f9ebbcd4a9072ff7912/553d8622-3508-4d62-87f2-1291592e9ef3.pdf#page=3),

$$
R_{x,y}(1+z)=
\sum_{\gamma:x\nearrow y}
z^{k(\gamma)}(1+z)^{(\ell(y)-\ell(x)-k(\gamma))/2},
$$

where $k$ is edge count and the sum is over rising paths. The empty path contributes one on the diagonal.

Let $a_{x,d}=[q^d]P_{x,v}(q)$. By [Elias and Williamson](https://annals.math.princeton.edu/2014/180-3/p06) these are nonnegative integers. Put $q=1+z$ in the defining relation and move the diagonal term to the left. The contribution of each copy of degree $d$ at $x$ becomes

$$
(1+z)^{h-d}-(1+z)^d.
$$

Its coefficient of $z^r$ counts exactly the left subsets. On the right the rising path formula gives the right subsets. In particular at $r=1$ the left count is $\sum_d(h-2d)a_{x,d}$ and the right count is the number of one-edge extensions of marked suffixes if their multiplicities are the $a_{y,d}$. This is precisely the block-length constraint. For existence, process vertices from the top down, splitting that ordered list into $a_{x,d}$ blocks of each prescribed length. There is one block of maximum length. The remaining subset tests hold by the same identity. This construction using the coefficients proves existence only. The finite test in Section 1 does not use the coefficients.

For uniqueness suppose all higher rows agree in two legal markings. If $D=0$ the single length is forced. Otherwise the multiplicity of mark zero is fixed, and the remaining unknown multiplicities have the same $D$ weighted sums in both markings, one for each $r=1,3,\ldots,2D-1$. For the first sum use the block list itself. At $r=2j+1$ the weight of a mark $d$ is

$$
\binom{h-d}{2j+1}-\binom{d}{2j+1}
=w\, F_j(w^2),\qquad w=h-2d.
$$

Indeed the left side is the difference of the binomial polynomials at $(h+w)/2$ and $(h-w)/2$. It is odd in $w$, and $F_j$ has degree $j$ with leading coefficient $1/(2^{2j}(2j+1)!)$. Thus these sums determine the weighted multiplicities at the distinct positive squares $(h-2d)^2$, $1\le d\le D$, by polynomial interpolation. The multiplicities coincide. The ordering fixes every block and every marked path. Descending induction proves uniqueness. This proof also explains the omission of the largest odd tests.

The construction in the existence proof depended on the vertex order and the ordinary coefficients alone. Hence the marking is independent of the reflection order. Every test at $x$ uses only paths within $[x,v]$ and the inherited orders, which proves restriction compatibility.

## 3. A one-sided test for low degree in arbitrarily long intervals

**Theorem.** Fix $b\ge0$. Forbid every mark above $b$ and impose only the original tests with $r\le2b+1$, retaining the block condition throughout. This shorter test has a solution if and only if $\deg P_{u,v}\le b$. When it succeeds, it has exactly the original marking. Neither the candidate nor the verifier needs to know any coefficient.

In particular, suppose a directed graph isomorphism of two Bruhat intervals preserves the numbers of rising paths between each pair of vertices for every **odd** edge count at most $2b+1$. If the bottom-to-top polynomial of just one interval has degree at most $b$, then the two intervals have identical polynomials to the top at every corresponding vertex. With transported vertex orders the entire marked path sets agree. The other interval needs no degree hypothesis.

**Proof.** By [coefficientwise monotonicity for arbitrary Coxeter systems](https://arxiv.org/abs/1410.2136), a bound at $u$ bounds all the rows. This proves existence in the low-degree case.

For the converse compare a short marking with the true coefficients from the top down. When $D\le b$ the preceding uniqueness proof applies. When $D>b$, the sums at $r=1,3,\ldots,2b+1$ agree because all higher rows agree. Remove the common mark-zero term. Writing $w_i=h-2i$, this gives equality of the sums

$$
\sum_{i=1}^{D} m_i w_i F(w_i^2)
$$

for the two multiplicity lists $m_i$ and every polynomial $F$ of degree at most $b$. Now take

$$
F(X)=\prod_{j=1}^b (w_j^2-X).
$$

The candidate sum vanishes. Every term of the actual sum is nonnegative and the weight is strictly positive at every $i>b$. Thus the true tail vanishes. Interpolation on the first $b$ nodes finishes the comparison, including the empty list when $b=0$. The extra odd equation permits the degree bound to be tested.

It remains to justify why only odd rising-path counts need be compared. Write $c_j(x,y)$ for the number of rising paths of length $j$. The [inversion identity for the normalized $R$-polynomials, equation (2.1)](https://cfc.nankai.edu.cn/_upload/article/files/a2/6c/13dd3d364f9ebbcd4a9072ff7912/553d8622-3508-4d62-87f2-1291592e9ef3.pdf#page=3) gives for positive even $k$ and $x<y$

$$
2c_k(x,y)+
\sum_{x<z<y}\ \sum_{\substack{0<i<k\\i\ \mathrm{even}}} c_i(x,z)c_{k-i}(z,y)
=
\sum_{x<z<y}\ \sum_{\substack{0<i<k\\i\ \mathrm{odd}}} c_i(x,z)c_{k-i}(z,y).
$$

Indeed take degree $k$ and use that every path has parity equal to the rank difference. Thus all needed even counts agree by induction. Directed graph isomorphisms preserve rank differences by longest directed path length. Transport the short marking from the bounded interval. Every extension list agrees, and the subset tests see the rising paths only through their counts. The converse just proved applies to the second interval.

This comparison also gives a finite rule when only the odd counts are supplied. Choose all missing even counts simultaneously between zero and the number of directed paths of the indicated length and impose the displayed equalities as matching tests. The unique such family consists of the actual even counts. Use that many copies in the right collections.

## 4. Consequences and limitations

The same proof without the positivity theorem shows that existence of a legal marking is equivalent to coefficient nonnegativity throughout the upper intervals $[x,v]$ for $x\in[u,v]$. Indeed the genuine coefficients, even viewed as signed integers, satisfy the same equations. Descending uniqueness compares any legal multiplicities with those coefficients. An elementary construction of the markings independent of positivity would therefore give a stronger result.

The short tests have a useful local variant. Suppose a degree bound $b_x\le D$ is independently known at each proper vertex. Forbid marks above $b_x$ and keep only the tests through $2b_x-1$. The interpolation argument is unchanged with $b_x$ unknowns. In particular when all degrees are at most one, the directed graph and vertex order suffice with no reflection order or subset matching. At a vertex of height $h\ge3$ the single long block uses $h$ entries and all others have width $h-2$.

For example, in the symmetric group on four letters take $v=3412$ and $u=1234$. The height at $u$ is four. The three simple transpositions and the two transpositions exchanging positions at distance two give its five outgoing edges in this interval. One of their targets, $1324$, has two marked paths, and the other four have one each. The six extensions split into widths four and two, giving $1+q$. Only vertices of height at most four occur here.

The rule is global. Existence of a successful marking is a single finite choice of labels on the whole path set. Efficient evaluation may instead use the integer multiplicities and binomial counts as a compressed certificate. The use of labelled rising paths in general does not establish invariance under arbitrary unlabelled interval isomorphisms.

## 5. Finite checks

The companion script compares the right-descent recursion for $R$ with rising paths in both orders of the transpositions. It uses the usual reversed polynomial identity as a separate reference for the marks. For every interval in the indicated groups it checks the selected suffixes and all required balances. It also tests the short criterion for each degree cap from zero to the general bound, recovering the candidate counts by exact rational interpolation and checking the extra equation whenever available.

| Group | Intervals | Balances | Even identities | Degree caps |
|---|---:|---:|---:|---:|
| $S_3$ | 19 | 13 | 5 | 14 |
| $S_4$ | 213 | 196 | 158 | 264 |
| $S_5$ | 3781 | 4663 | 5212 | 7102 |

The script also enumerates all admissible multiplicity candidates under the block-list size bound for the 3718 proper rows with $D\le2$. The standard-library checks need Python 3.11 or later and enabled assertions. With the Universal Engine modules available on the module search path, passing the optional flag `--engine` additionally verifies feasibility and exclusion of alternative multiplicities for the seven rows in $S_4$ with $D=2$. These fourteen arithmetic certificate replays concern finite instances only.

[Overview and companion proofs](README.md)
