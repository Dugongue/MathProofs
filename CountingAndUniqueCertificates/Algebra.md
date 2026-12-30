# Counting in algebraic comparisons

Use the [decision and counting equivalences](Counting.md). Each optimization here admits NP threshold tests. Each count has the counting upper bound by guessing its indices and summing polynomial-bit weights. We give matching lower bounds.

## Multiplicative maps over five elements

Over $\mathbb F_5$ consider linear intertwiners of $x\mapsto x\circ x+Ax$ and $x\mapsto x\circ x+Cx$ for symmetric matrices, with coordinatewise product. Comparing the maps at $x,-x$ separates the quadratic and linear parts. Polarization forces multiplicativity, so every row is zero or a standard unit by the orthogonal idempotent equations. The remaining condition is $TA=CT$.

Counting all intertwiners already has counting equivalence, hence so does evaluating the moments $\sum_T|\ker T|^k$ including $k=0$. Given a graph use a matrix $B$ of equations

$$
x_i+x'_i=b,\qquad x_i+x_j+s_{ij}=b\quad(ij\text{ an edge}).
$$

Private variables give full row rank. Take $A=0$ and $C$ with off-diagonal blocks $B,B^\top$ and zero diagonal blocks, of total size $n$. Binary kernel vectors have zero auxiliary block by full row rank. With $b=0$ only zero is possible, while $b=1$ gives one vector per independent set because the sums are below five. The columns of $T$ have disjoint supports. Nonzero columns would all contain the $b$ position. The count is therefore $1+n\,\#\mathrm{IS}$, allowing the zero matrix or a choice of one column and one independent set.

## Directed masks over two elements

For binary square zero-diagonal masks $M,N$ with equal numbers of ones require $U_{ai}U_{bj}=0$ whenever $M_{ij}=1,N_{ab}=0$. These are exactly the support conditions for congruence into the target coordinate matrix space, by testing matrix units.

The maximum attainable rank is the largest size of a partial injective map preserving every directed source edge on its domain. Use a nonzero minor and a nonzero permutation term for one direction and a partial permutation matrix for the other. For a clique test in a graph with $m$ edges take $a=\binom k2\le m$. In $N$ put two disjoint copies of the graph. In $M$ put two disjoint $k$-cliques and a disjoint star with $2(m-a)$ leaves. Double each edge into opposite arcs and pad by isolates to common order $d$. A clique permits rank at least $d-1$ by omitting the star center. Conversely deleting at most one vertex leaves one clique intact. This proves decision equivalence.

For the count, set $M$ to the adjacency of a graph on $v$ vertices padded to $d>v+1$, and $N$ to an oriented graph with no opposite arcs and exactly twice the original edge count in arcs. Choose $d$ sufficiently large. The nonempty columns must have independent indices, since opposite arcs cannot map anywhere. Every nonempty column at such an index is arbitrary. The count is

$$
(2^d)^{d-v} I_G(2^d-1)
$$

for the independence polynomial $I_G$. All digits are smaller than the radix. This gives counting equivalence already at moment zero of $2^{\operatorname{nullity}U}$.

## Determinants and frames

For symmetric positive definite integer matrices with entries from zero to $2n$, minimize $\det(A+C^\pi)$ over simultaneous row-column permutations of $C$, or count the permutations at or below a threshold. For a graph on $v$ vertices with $m$ edges and $2\le k\le v$ take $s=2v,n=64s^3$. Use $A=nI+\operatorname{adj}(K_k)$ and $C=nI+\operatorname{adj}(G)$ with isolated padding. Diagonal dominance gives positivity. Write $a=\binom k2$ and $w$ for edge overlap. Then

$$
\det(A+C^\pi)/(2n)^n=1-(a+m+2w)/(2n)^2+R,\qquad |R|\le\sum_{j\ge3}(s/n)^j<1/(2n)^2.
$$

Indeed the perturbation is supported on at most $s$ indices with entries at most two. The two-row principal minors give the stated term and each size $j$ contributes at most $\binom sj j!2^j/(2n)^j$. The threshold $(2n)^n-(a+m+2a-1)(2n)^{n-2}$ isolates exactly $w=a$ and lies between zero and $n!(4n)^n$. This gives decision equivalence and, after division by $k!(n-k)!$, counting equivalence respectively.

For binary symmetric matrices with diagonal one put $E_i=e_i A_{i,\cdot}$ and use the analogous family for $C$. Since $\operatorname{tr}(E_iE_j)=A_{ij}$, the trace of the square of $\sum_i E_i(A)\otimes E_{\pi(i)}(C)$ is the entrywise inner product. The padded clique construction with diagonal ones gives $v+2w$ on $v$ vertices. This proves decision equivalence for the maximum and counting equivalence for the moments through $v^2$.

## Intersection tests

For two families of $v$ coordinate spaces in a common ambient dimension, each axis in at most three spaces, test equality of intersection dimensions for a nonempty subset of at most three spaces against its permuted image. Count ordered lists of $k$ successful tests with repetition together with the permutation. Use $k$ from zero through the number of tests. These are moments of the number passed. For the clique and graph above use one axis shared by the endpoints of each edge and private axes making each space dimension $v$. Add unused axes to equalize ambient dimensions. Triples always pass, all singletons pass, and $\binom v2-a-m+2w$ pairs pass. Recovering the histogram counts cliques, proving counting equivalence.

## Meet tables

For meet semilattices of the same size $d$, the sums of $\binom{d-|\operatorname{im}f|}{h}$ over homomorphisms for $0\le h\le d$ have counting equivalence. They recover image-size frequencies by triangular inversion.

For a graph on $v$ vertices form a poset with bottom, vertices, one maximal element over the endpoints of each edge and $v-\deg(i)$ private maximal elements above each $i$. Distinct maximal elements share at most one vertex below them, giving all meets. Each vertex has $v$ maximal elements above it. Write $M$ for the number of maximal elements and $d=1+v+M$. The target consists of bottom and $d-1$ incomparable atoms.

Maps sending bottom to an atom are exactly $d-1$ constants. Subtract them. Each nonempty atom fiber of a bottom-preserving map is upward closed and meet closed, hence a principal filter on a nonbottom generator. Conversely a family of disjoint such filters assigned distinct atoms gives a homomorphism by mapping everything else to bottom. The image-size $j+1$ count divided by the falling factorial $(d-1)_j$ counts $j$ generators no two of which share an upper bound. Their generating polynomial is

$$
\sum_{U\ \mathrm{independent}} z^{|U|}(1+z)^{M-v|U|}.
$$

Indeed the selected vertices exclude disjoint sets of $v$ maxima each. The coefficient of the lowest power in each size term is one, so triangular subtraction recovers the independence polynomial.
