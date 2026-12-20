# Exact eventual partition rank at order $p+5$ in characteristic $p$

Let $p\ge7$ be prime with $p\equiv3\pmod4$, $d=p+5$, and $k$ any field of characteristic $p$. For $m\ge d$ let $E_{d,m}$ have coefficient one on tuples of distinct indices in $[m]^d$ and zero on the other tuples.

**Theorem.** For all sufficiently large $m$, the ordinary partition rank over $k$ and geometric border partition rank of $E_{d,m}$ are both

$$
2^{d-1}-\sum_{j=0}^4\binom dj+\sum_{j=1}^3\binom{d-1}j.
$$

For example the eventual value at order twelve in characteristic seven is $1485$. The proof gives an explicit sufficient width below. The bound on width is large. The theorem determines the eventual value and does not assert the earliest width where it occurs.

The argument transfers a layout of partition products to a finite polynomial space, eliminates a forced family of quadratic terms, and solves a covering problem on partitions into pairs, triples and quadruples. The lower bound works in the Zariski closure of each layout separately.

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

Call a variable large if its block size is between $5$ and $p$ inclusive. There are

$$
M=2^{d-1}-\sum_{j=0}^4\binom dj
$$

unordered complementary pairs of large variables. Each corresponding split is mandatory because the coefficient of $X_A X_{A^c}$ in $P$ is one and only this split contributes. This holds in closure too.

More generally let $F$ be any polynomial in $V_{[d]}$ with all these quadratic coefficients nonzero. There is a unique triangular substitution of every large variable by a polynomial in blocks of sizes at most four making all partial derivatives of $F$ with respect to large variables vanish. Indeed $\partial F/\partial X_{A^c}$ is the nonzero quadratic coefficient times $X_A$ plus terms supported on strict subblocks of $A$. Solve in increasing size. Write $R(F)$ for the polynomial obtained after substitution. The construction is regular on the stated open set.

The ordinary formal rank of $F$ equals $M$ plus the rank of $R(F)$ in the smaller variables, and the analogous equality holds for border rank. For the upper bound translate the large variables by their solved values. The constant part in the translated variables is $R(F)$, and the linear terms vanish. Every remaining monomial contains at least two translated variables, so some translated variable has size at most $d/2$. If all translated variables there have size exactly $d/2$, the monomial consists of a complementary pair. In that case choose the side containing row one, and otherwise choose a side strictly below half. Group by the chosen variable to get at most $M$ products. Undo the translation. Any degeneration of the remainder can be added to these fixed products.

For the lower bound orient every product $g_j h_j$ with $g_j$ on the smaller side $B_j$, calling the side containing row one smaller in an equal split. For each mandatory split with smaller side $A$ choose one product where the coefficient of $X_{A^c}$ in $h_j$ is nonzero. Such a product exists by the quadratic coefficient. In the solved variables the equation $\partial F/\partial X_{A^c}=0$ expresses this chosen $g_j$ as a combination of the other small factors on $A$ and small factors on strict subsets of $A$. Indeed only the larger factor under this orientation can contain $X_{A^c}$, and the coefficient of the chosen $g_j$ is a nonzero scalar. In order of increasing size eliminate the chosen factors. Thus $R(F)$ belongs to the ideal of the remaining small factors after substitution. Taking the component of full row multidegree gives at most one product per remaining factor, in the corresponding split. In closure, intersect with the open set of nonzero quadratic coefficients and use regularity of $R$. The remaining layout removes one occurrence of each mandatory split regardless of the choices. This proves both equalities.

## 3. Identifying the remainder

For $P$ the derivatives in the previous step are precisely the complementary $Y_A$. Thus the solved coordinates have $Y_A=0$ for $5\le |A|\le p$. The $Y_A$ for $|A|\le4$ are themselves triangular coordinates in the smaller variables.

We can eliminate singleton dependence from the remainder by an invertible change of these smaller coordinates. The following row translation identity explains why. Put $w=d-1$ as an element of $k$, so $w=4$ there. Translate each matrix row by the same scalar in all its columns, taking the scalar for row $a$ to be $c_a=-Y_{\{a\}}/w$. Formally, write $c_A=\prod_{a\in A}c_a$. The translated coefficients satisfy

$$
Y'_A=\sum_{B\subseteq A}(w-|B|)_{|A|-|B|}\,c_{A\setminus B}Y_B
$$

where $(u)_j$ is the falling factorial. To justify this as a formal identity, use an auxiliary width at least $d$ congruent to $w$ modulo $p$. The translation of each power sum is the sum over its subsets of the corresponding smaller power sum times the complementary constants, with the empty power sum equal to $w$. This defines the substitution on the scaled $X$ variables by unit rescaling. Expanding the rectangular permanent after translation gives the displayed formula by counting completions. Substitution of the power sums is injective on each row multidegree used here, since evaluation of coefficients at index tuples gives the triangular refinement matrix on equality partitions, with unit diagonal before the unit rescalings.

Now $Y'_{\{a\}}=0$. The transformation replacing pair, triple and quadruple $Y$ variables by their primed versions while keeping the original singleton coordinates is triangular and invertible. The solved conditions on sizes $5$ through $p$ persist, since every coefficient coming from a set of size at most four has the factor $w-4=0$. The full $Y_{[d]}$ is unchanged since each proper contribution has a factor $w-(d-1)=0$. Thus in the new coordinates the remainder is obtained simply by setting singleton variables and the solved $Y$ variables to zero. Unused singleton variables cannot lower either rank, by specializing them to zero.

In these coordinates every partition $\pi$ into $b$ pairs, triples and quadruples has nonzero coefficient in the remainder. Indeed inversion on the partition lattice expresses $X_A$ for $|A|\le p$ as the sum of products of $Y$ variables over partitions into $j$ blocks, weighted by $(-1)^{j-1}(j-1)!$. This inversion follows by summing signs of permutations as in Section 1. Thus the coefficient in question is the sum of the signs of permutations of the $b$ blocks in which every cycle has total block size at most $p$. The unrestricted sum is zero. Since $2(p+1)>d$, only one cycle can exceed $p$. Its complement has size below five. Whenever that complement contains at least two blocks, the sign sum of all permutations on the complementary blocks vanishes. Thus only an empty complement or one block contributes. The required sum is therefore

$$
-\left((-1)^{b-1}(b-1)!+b(-1)^{b-2}(b-2)!\right)
=(-1)^{b-1}(b-2)! .
$$

This is nonzero since $b\le d/2<p+2$. No other monomials survive.

## 4. Covering partitions into pairs, triples and quadruples

For every multiple of four $d\ge12$, any polynomial supported on all partitions of $d$ rows into pairs, triples and quadruples with nonzero coefficient at each has formal partition rank and border formal partition rank

$$
C=\binom{d-1}1+\binom{d-1}2+\binom{d-1}3.
$$

Grouping monomials by the block containing one fixed vertex gives the upper bound. Each split in a layout can contribute only to coordinates of partitions refining it. This condition persists under closure. Thus the splits must cover all these partitions.

Use a random partition, chosen uniformly conditional on one of the following three profiles. All unspecified blocks have size four. Put $a=\binom d2/C$ and $b=(\binom d3-2\binom d2)/(4C)$.

* With probability $a$, use one pair and two triples.
* With probability $b$, use four triples.
* With the remaining probability, use only quadruples.

These are valid probabilities since $d\ge12$ and $4C>2\binom d2+\binom d3$ by expansion. The expected counts of pairs and triples are $\binom d2/C$ and $\binom d3/C$, respectively. Since block sizes sum to $d$, the expected quadruple count is $\binom d4/C$ by $dC=\sum_{j=2}^4 j\binom dj$. Thus a fixed set of size two, three or four is a union of blocks with probability $1/C$, since there are never two pairs. A singleton is impossible.

We verify that every larger side size $5\le u\le d/2$ also gives probability at most $1/C$. By symmetry this probability is the expected number of unions of size $u$ divided by $\binom du$.

* For size five the numerator is $2a$, and $2\binom d2\le\binom d5$.
* For size six the numerator is $a(1+(d-8)/4)+6b$. At $d=12$ this equals $8/7<\binom{12}6/231$. For $d\ge16$ it is at most $6+d/4\le\binom d6/C$. The last inequality holds at $16$ and persists since $\binom d6$ grows from $d$ to $d+1$ by the factor $(d+1)/(d-5)$, while $C(6+d/4)$ grows by a factor at most $d/(d-3)$ times $(d+25)/(d+24)$.
* For larger sizes, the block subsets yielding a union of size $u$ form an antichain. They have at most $\lfloor u/2\rfloor$ members on a ground set padded to $d/2$ blocks. Hence their number is at most $\binom{d/2}{\lfloor u/2\rfloor}$, by sampling a uniform maximal chain and using monotonicity of binomial coefficients up to the middle. For $d\ge32$ the resulting ratio to $\binom du$ is bounded by $105/((d-1)(d-3)(d-5)(d-7))$, the value at size eight. Indeed the ratio at seven equals that at eight, the multiplier between consecutive even sizes $2j$ and $2j+2$ is $(2j+1)/(d-2j-1)$, and odd sizes never exceed the preceding even ratio in this range. The bound is at most $1/C$ at $d=32$ and remains so, since the denominator grows by a factor at least $(d/(d-1))^4\ge d/(d-3)$ for $d\ge32$, while $C$ grows by a factor at most $d/(d-3)$.

For completeness at $d=16,20,24,28$ the ground set can instead be padded to $\lfloor(d+1)/3\rfloor$ blocks since at most one pair occurs. A subset of blocks of total size $u$ then has at most $\lfloor(u+1)/3\rfloor$ members. For the relevant $u$ the same chain bound applies with these new parameters, and the elementary check below gives $C$ times the ratio at most one. If the subset size exceeds the middle, use the middle binomial coefficient.

~~~python
from math import comb
for d in (16, 20, 24, 28):
    C = sum(comb(d-1, j) for j in (1, 2, 3))
    n = (d+1)//3
    for u in range(7, d//2+1):
        j = min((u+1)//3, n//2)
        assert C * comb(n, j) <= comb(d, u)
~~~

For $d=12$ no such larger size occurs. This proves that each split covers probability at most $1/C$. The union bound forces $C$ splits, proving the formal rank assertion.

## 5. Conclusion

Our order $d=p+5$ is divisible by four and at least twelve. The quadratic elimination and the covering estimate give rank $M+C$ in both formal senses. This value is below $2^{d-1}$, so the transfer lemma applies with the indicated width and proves both assertions for the rectangular permanent. $\square$
