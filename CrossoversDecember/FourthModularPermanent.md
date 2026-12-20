# Exact eventual partition rank at order $p+4$ in characteristic $p$

Let $p\ge5$ be prime, $d=p+4$, and $k$ any field of characteristic $p$. For $m\ge d$ let $E_{d,m}$ have coefficient one on tuples of distinct indices in $[m]^d$ and zero on the other tuples.

**Theorem.** For all sufficiently large $m$, the ordinary partition rank over $k$ and geometric border partition rank of $E_{d,m}$ are both

$$
2^{d-1}-1-d-\binom d3.
$$

For example the eventual value at order nine in characteristic five is $162$. The proof gives an explicit sufficient width below. The bound on width is large. The theorem determines the eventual value and does not assert the earliest width where it occurs.

The argument transfers a layout of partition products to a finite polynomial space, eliminates a forced family of quadratic terms, and solves a covering problem on partitions into pairs and triples. The lower bound works in the Zariski closure of each layout separately.

## 1. Formal partition products

Introduce independent variables $X_A$ for all nonempty row sets $A\subseteq[d]$ of size at most $p$, of multidegree one on $A$ and zero elsewhere. Write $V_I$ for the space of polynomials of multidegree one on $I$ and zero elsewhere. Its monomials correspond to partitions of $I$ into allowed blocks. A formal partition term is a product from $V_I V_{I^c}$ with both sides nonempty. A layout is a fixed list of these bipartitions, allowing repetition. The geometric border convention takes the Zariski closure of the sums for a layout over the algebraic closure. There are finitely many layouts at a fixed length.

For any row set $B$ let

$$
Y_B=\sum_{\pi\ \mathrm{partition\ of}\ B}\prod_{A\in\pi}X_A,
$$

omitting partitions with a block larger than $p$, and $Y_\varnothing=1$. Put $P=Y_{[d]}$. Under

$$
X_A\mapsto(-1)^{|A|-1}(|A|-1)!\sum_{i=1}^m\prod_{a\in A}x_{ai}
$$

the polynomial $P$ becomes $E_{d,m}$. Indeed at a fixed index tuple the sum ranges over refinements of its equality partition. On each equality block the coefficient is the sum of the signs of all permutations, grouped by cycle partition. This equals one on a singleton and zero otherwise. Blocks larger than $p$ have zero coefficient already. See also [Omar, Partition Rank and Partition Lattices](https://arxiv.org/abs/2208.06932).

### Transfer lemma and a sufficient width

For this substitution, membership in a layout image, or its closure, is equivalent before and after substitution when $m$ is sufficiently large. Here are the details, including a bound. Let $b_d$ count the set partitions of $[d]$, put $r=2^{d-1}$, and order the allowed blocks $A_1,\ldots,A_s$ arbitrarily. Define integers backwards by

$$
N_i=
\begin{cases}
1 & |A_i|=1,\\
1+b_d+r b_d\prod_{j>i}N_j^{|A_j|} & |A_i|>1.
\end{cases}
$$

It suffices to take $m\ge\sum_i N_i$ for all layouts of length at most $r$. The scalar factors in the substitution are units, so for the lemma we may absorb them into a diagonal change of formal coordinates and use just the unsigned sums.

The diagonal of side length $N$ and order at least two has geometric border partition rank $N$. Its contraction zero locus in all but the last mode has codimension $N$ by the equations on disjoint coordinate groups. For $u$ partition products the factors missing the last mode give common zeros of codimension at most $u$ by the height theorem, contained in that locus. This dimension bound persists in the border by projectivizing the homogeneous equations and applying upper semicontinuity of projective fibre dimension. Only $u<N$ is needed, so the required affine dimension is positive. The diagonal expansion proves the other inequality.

Take disjoint sets of columns of sizes $N_i$. On forms on rows $A_i$ using its assigned columns choose a linear functional $\ell_i$ normalized to one on the diagonal and killing the products of diagonals for all nontrivial partitions of $A_i$ on that same column set. For a tensor on any row set, read off a formal coefficient at a partition by restricting each block to its assigned columns and applying the product of its $\ell_i$. This recovers the original formal polynomial from its substitution. Indeed only refinements survive the disjoint restrictions and strict refinements are killed by the functional conditions.

For a given representation by products choose the functionals in increasing order. For each product and each full partition whose first block split by the product is $A_i$, perform the restrictions and apply all earlier functionals in the partition. The earlier blocks lie wholly on one side, so the result remains a product. Fix all later rows to basis vectors in their assigned sets in every possible way. Require $\ell_i$ to kill the resulting partition products on $A_i$. Together with the original conditions there are at most $N_i-1$ products for nonsingletons. Their span misses the diagonal by the diagonal bound. Singletons are never split. Thus the choices exist over the original field. On partitions with a split block the extracted coefficient of the product is now zero. On all others extraction multiplies the coefficients on the two sides. This gives a formal decomposition in the same layout.

For closure, start with the points represented by the layout, retaining their representations as witnesses. Adjoin the functionals successively while keeping a point over the target in the closure. At each stage fix a dimension for the required span such that the current target point stays in the closure, possible since there are finitely many dimensions. Adjoin the span in its Grassmannian. Projectivity gives a limiting span over the current target. It still misses the diagonal since all its vectors belong to the border rank locus of rank at most $N_i-1$, by extending vectors to regular sections on a chart. Near this span a regular choice of normalized annihilating functional exists. Complete a basis of the limiting space and the diagonal to an ambient basis, vary the span basis on a chart, and take the dual coordinate for the diagonal while the determinant remains nonzero. Adjoining that functional and forgetting the span preserves closure membership. After all stages, coefficient extraction is regular in the tensor and the chosen functionals. It maps the represented points to the formal image and the limiting point to the desired formal polynomial. This proves the reverse implication in closure as well. The forward implications follow immediately by substitution.

## 2. Eliminating the mandatory splits

Call a variable large if its block size is between $4$ and $p$ inclusive. There are

$$
M=2^{d-1}-\sum_{j=0}^3\binom dj
$$

unordered complementary pairs of large variables. Each corresponding split is mandatory because the coefficient of $X_A X_{A^c}$ in $P$ is one and only this split contributes. This holds in closure too.

More generally let $F$ be any polynomial in $V_{[d]}$ with all these quadratic coefficients nonzero. There is a unique triangular substitution of every large variable by a polynomial in blocks of sizes at most three making all partial derivatives of $F$ with respect to large variables vanish. Indeed $\partial F/\partial X_{A^c}$ is the nonzero quadratic coefficient times $X_A$ plus terms supported on strict subblocks of $A$. Solve in increasing size. Write $R(F)$ for the polynomial obtained after substitution. The construction is regular on the stated open set.

The ordinary formal rank of $F$ equals $M$ plus the rank of $R(F)$ in the smaller variables, and the analogous equality holds for border rank. For the upper bound translate the large variables by their solved values. The constant part in the translated variables is $R(F)$, and the linear terms vanish. Every remaining monomial contains at least two translated variables, so some translated variable has size below $d/2$ since $d$ is odd. Group by one such variable to get at most $M$ products. Undo the translation. Any degeneration of the remainder can be added to these fixed products.

For the lower bound orient every product $g_j h_j$ with $g_j$ on the smaller side $B_j$. For each mandatory split with smaller side $A$ choose one product where the coefficient of $X_{A^c}$ in $h_j$ is nonzero. Such a product exists by the quadratic coefficient. In the solved variables the equation $\partial F/\partial X_{A^c}=0$ expresses this chosen $g_j$ as a combination of the other small factors on $A$ and small factors on strict subsets of $A$. Indeed only the larger factor can contain $X_{A^c}$, and the coefficient of the chosen $g_j$ is a nonzero scalar. In order of increasing size eliminate the chosen factors. Thus $R(F)$ belongs to the ideal of the remaining small factors after substitution. Taking the component of full row multidegree gives at most one product per remaining factor, in the corresponding split. In closure, intersect with the open set of nonzero quadratic coefficients and use regularity of $R$. The remaining layout removes one occurrence of each mandatory split regardless of the choices. This proves both equalities.

## 3. Identifying the remainder

For $P$ the derivatives in the previous step are precisely the complementary $Y_A$. Thus the solved coordinates have $Y_A=0$ for $4\le |A|\le p$. The $Y_A$ for $|A|\le3$ are themselves triangular coordinates in the smaller variables.

We can eliminate singleton dependence from the remainder by an invertible change of these smaller coordinates. The following row translation identity explains why. Put $w=d-1$ as an element of $k$, so $w=3$ there. Translate each matrix row by the same scalar in all its columns, taking the scalar for row $a$ to be $c_a=-Y_{\{a\}}/w$. Formally, write $c_A=\prod_{a\in A}c_a$. The translated coefficients satisfy

$$
Y'_A=\sum_{B\subseteq A}(w-|B|)_{|A|-|B|}\,c_{A\setminus B}Y_B
$$

where $(u)_j$ is the falling factorial. To justify this as a formal identity, use an auxiliary width at least $d$ congruent to $w$ modulo $p$. The translation of each power sum is the sum over its subsets of the corresponding smaller power sum times the complementary constants, with the empty power sum equal to $w$. This defines the substitution on the scaled $X$ variables by unit rescaling. Expanding the rectangular permanent after translation gives the displayed formula by counting completions. Substitution of the power sums is injective on each row multidegree used here, since evaluation of coefficients at index tuples gives the triangular refinement matrix on equality partitions, with unit diagonal before the unit rescalings.

Now $Y'_{\{a\}}=0$. The transformation replacing pair and triple $Y$ variables by their primed versions while keeping the original singleton coordinates is triangular and invertible. The solved conditions on sizes $4$ through $p$ persist, since every coefficient coming from a set of size at most three has the factor $w-3=0$. The full $Y_{[d]}$ is unchanged since each proper contribution has a factor $w-(d-1)=0$. Thus in the new coordinates the remainder is obtained simply by setting singleton variables and the solved $Y$ variables to zero. Unused singleton variables cannot lower either rank, by specializing them to zero.

In these coordinates every partition $\pi$ into $b$ pairs and triples has nonzero coefficient in the remainder. Indeed inversion on the partition lattice expresses $X_A$ for $|A|\le p$ as the sum of products of $Y$ variables over partitions into $j$ blocks, weighted by $(-1)^{j-1}(j-1)!$. This inversion follows by summing signs of permutations as in Section 1. Thus the coefficient in question is the sum of the signs of permutations of the $b$ blocks in which every cycle has total block size at most $p$. The unrestricted sum is zero. Since $2(p+1)>d$, only one cycle can exceed $p$. Its complement has size below four and hence contains zero or one of the given blocks. The required sum is therefore

$$
-\left((-1)^{b-1}(b-1)!+b(-1)^{b-2}(b-2)!\right)
=(-1)^{b-1}(b-2)! .
$$

This is nonzero since $b\le d/2<p+2$. No other monomials survive.

## 4. The cost of pairs and triples

Any polynomial supported on **all** partitions of these $d$ rows into pairs and triples, with every coefficient nonzero, has ordinary and border formal partition rank

$$
C=(d-1)+\binom{d-1}{2}=\binom d2 .
$$

Grouping by the block of a fixed vertex gives the upper bound. For the lower bound every such partition must refine some split of the layout, since otherwise its coordinate vanishes on the whole image and on its closure.

Here $d$ is odd and congruent to zero or two modulo three since $p\ge5$ is prime. For $d\equiv2$ take a uniform partition with one pair and the rest triples. For $d\equiv0$ take a uniform all-triple partition with probability $2/3$, and a uniform partition with three pairs and the rest triples with probability $1/3$. The expected number of pairs is one and that of triples is $(d-2)/3$. A fixed smaller side of size two or three is a union of blocks with probability exactly $1/C$ by symmetry. A singleton is impossible.

For a smaller side of size four the probability is at most $1/\binom d4$, since the expected number of unions of two pairs is at most one. For size $a\ge5$ with $a<d/2$, the number of unions of size $a$ in any partition is at most

$$
\binom{\lfloor d/2\rfloor}{\lfloor a/2\rfloor}.
$$

Indeed the corresponding block subsets form an antichain of sizes at most $\lfloor a/2\rfloor$ in a ground set padded to size $\lfloor d/2\rfloor$. A uniformly random maximal chain meets at most one, proving the bound since binomial coefficients increase up to the middle. Divide by $\binom da$ for the probability. The ratios at consecutive even sizes $2j,2j+2$ have multiplier $(2j+1)/(d-2j)$, and an odd size has smaller ratio than the preceding even one in the range in question. Hence for $a\ge5$ the ratio is at most the common bound at five and six,

$$
\frac{15}{d(d-2)(d-4)}\le\frac1C
\quad(d\ge13).
$$

For $d=9$ there is no such side. For $d=11$ only size five occurs and the partition has one pair and three triples, giving probability $3/\binom{11}{5}<1/C$. Thus any split covers probability at most $1/C$. The union bound forces at least $C$ splits, as claimed.

## 5. Result

The formal rank in either sense is $M+C$. In the count of mandatory splits, each unordered split with smaller side of size zero through three was omitted once. Therefore

$$
M+C=2^{d-1}-1-d-\binom d3 .
$$

This is the resulting rank after transfer. $\square$

