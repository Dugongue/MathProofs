# An asymptotically rigid covering theorem and the modular permanent at order $p+5$

Let $p$ be a sufficiently large prime with $p\equiv1\pmod4$, $d=p+5$, and $k$ any field of characteristic $p$. For $m\ge d$ let $E_{d,m}$ have coefficient one on tuples of distinct indices in $[m]^d$ and zero on the other tuples.

**Theorem.** For all sufficiently large $m$, the ordinary partition rank over $k$ and geometric border partition rank of $E_{d,m}$ are both

$$
2^{d-1}-\sum_{j=0}^4\binom dj+\sum_{j=1}^3\binom{d-1}j.
$$

The bound below on width for each admissible prime is explicit. The argument is asymptotic in the prime and makes no assertion about the least prime from which the conclusion holds.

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

## 4. A rigid cover by bipartitions

Consider $d\equiv2\pmod4$ tending to infinity. A split of $[d]$ covers a partition if neither side of the split cuts any block of the partition. Write

$$
C=\binom{d-1}1+\binom{d-1}2+\binom{d-1}3 .
$$

**Covering theorem.** For all sufficiently large such $d$, a family of at most $C$ splits covering every partition into pairs, triples and quadruples has size exactly $C$ and is one of two types. It either isolates all sets of sizes two through four containing one fixed vertex, or isolates all pairs together with all triples avoiding one fixed vertex.

The fixed-vertex family works by isolating the block of that vertex. We prove necessity along any hypothetical sequence of counterexamples with $d$ tending to infinity. Identify splits with their smaller sides, breaking ties arbitrarily. Ignore singletons and repetitions. Put $a,b$ equal to the numbers of missing pairs and missing triples among these smaller sides, respectively. Let $\ell$ be the number of remaining sides of size at least four. Since $C=\binom d2+\binom{d-1}3$,

$$
\ell\le a+b-\alpha,\qquad \alpha=\binom{d-1}2 .
\tag{2}
$$

We use the following elementary probability. In a uniform partition of $n$ points into quadruples, the probability that a fixed set of size $4j$ is a union of blocks is

$$
P(n,j)=\binom{n/4}{j}\Big/\binom n{4j}.
$$

Other sizes have probability zero. For $j=1$ this is $1/\binom{n-1}3$. For $2\le j\le n/4-2$ it is $O(n^{-6})$ by symmetry and the consecutive ratio
$\binom{4j+3}3/\binom{n-4j-1}3$, which is at most one up to the middle. In particular if $n=d-O(1)$, nonempty prescribed unions of size at most $d/2$ have probability $O(d^{-3})$.

For any missing pair, take that pair and partition the remaining vertices uniformly into quadruples. No selected pair or triple can cover this partition. A larger side can cover only if it either contains the pair or avoids it. In either case its residual set must be a nonempty union of quadruples, with probability $O(d^{-3})$ uniformly. Thus if $a>0$ we have $\ell=\Omega(d^3)$, so in all cases $a=O(\ell/d)$.

If $\ell=0$, then $a=0$, $b\ge\alpha$, and the missing triples are intersecting. Otherwise two disjoint ones followed by quadruples are uncovered. An intersecting family of at least $\alpha$ triples is a full star for large $d$. Indeed some vertex of one member is in at least a third of the family, and a triple avoiding that vertex intersects only $O(d)$ triples through it. Thus $b=\alpha$ and the split family consists of all pairs and all triples avoiding that vertex, giving the second family.

Suppose now $\ell>0$. By (2), $b>\alpha$ and $\ell\le(1+o(1))(b-\alpha)$. Write $D$ for the number of unordered disjoint pairs of missing triples. We have $D\ge c b(b-\alpha)$ for an absolute $c>0$. Indeed if no vertex occurs more than $b/4$ times, every missing triple is disjoint from at least $b/4$ others. Otherwise take a vertex of degree greater than $b/4$. Each of the at least $b-\alpha$ triples avoiding it is disjoint from at least $b/4-3(d-2)$ triples through it.

For each of these $D$ pairs of triples complete the partition uniformly by quadruples. Again only the $\ell$ larger sides can cover. For a fixed side, summed over the $D$ choices, the covering probabilities total at most

$$
10+D/\binom{d-7}3 .
$$

Indeed if the side is exactly the union of the chosen triples there are at most ten such choices. In every other possible covering it has a nonempty residual union of quadruples, with probability at most $1/\binom{d-7}3$ for large $d$. Thus $D\le \ell(10+D/\binom{d-7}3)$. Since $\ell/D=O(1/b)=o(1)$, we get $\ell\ge (1-o(1))\binom d3$. By (2) and $a=O(d^2)$, both $\ell$ and $b$ are asymptotic to $\binom d3$.

In fact all but $o(d^3)$ of the larger sides must have size four. For a side of larger size, the total bound above improves to

$$
10+O(bd^{-3})+O(Dd^{-6}).
$$

The first term has the same meaning. A residual union of exactly one quadruple now requires at least one of the selected triples inside the side, and its size must be seven or ten. Only $O(b)$ choices are possible. Larger residual unions use the second probability estimate. As $D$ is now of order $d^6$, all larger-than-four sides together contribute $o(D)$. The claimed count of four-sides follows by summing the preceding estimates.

Let $\mathcal F$ be these four-sides. Choose a uniform disjoint pair of missing triples and then a uniform completion into quadruples. Let $X$ count the members of $\mathcal F$ occurring as quadruples. We have $\Pr(X\ge1)=1-o(1)$ and $\mathbb EX\le|\mathcal F|/\binom{d-7}3=1+o(1)$. Also $\mathbb EX^3=O(1)$ since any $j\le3$ distinct specified quadruples occur together with probability $O(d^{-3j})$ by successive exposure, and there are $O(d^{3j})$ ordered choices. Therefore $\mathbb E(X-1)_+=o(1)$ and $\mathbb E[X(X-1)]=o(1)$ by Cauchy–Schwarz, using $X^2(X-1)_+\le X^3$.

Every disjoint pair of members of $\mathcal F$ occurs with probability at least a constant times $d^{-6}$. Indeed the missing triples form a $1-o(1)$ fraction of all triples, so the random pair avoids those eight vertices with probability $1-o(1)$, uniformly. The remaining claim follows by exposure. Thus $\mathcal F$ has $o(d^6)$ disjoint pairs. There is a member meeting all but $o(d^3)$ others. One of its four vertices, say $v$, belongs to $\Omega(d^3)$ members. Every member avoiding $v$ meets just $O(d^2)$ four-sets through $v$, hence there are only $o(d^3)$ members avoiding $v$.

The entire layout therefore has only $o(d^3)$ splits other than four-sides through $v$. Fix a set $S$ of size two, three or four containing $v$. Use $S$ as a block and complete the rest with zero, one or two triples respectively, and otherwise quadruples, uniformly. No four-side through $v$ other than $S$ itself can cover, since the other blocks have size at least three. Any other split distinct from $S$ has probability $O(d^{-3})$ of covering. Indeed after accounting for $S$, its smaller side must still contain a nonempty union of the remaining blocks. A union consisting only of triples has probability $O(d^{-3})$ by symmetry with at most two triples. For a union containing a quadruple, condition on the chosen triples and use the quadruple estimate. The union bound over the exceptional $o(d^3)$ splits implies that $S$ itself must occur. This holds for every such $S$, giving all $C$ splits through $v$.

This proves the covering lower bound in both cases. The alternative family when $\ell=0$ really covers every allowed partition, since a partition without pairs must contain at least two triples by the congruence of $d$. The classification is complete.

## 5. Applying the covering theorem

The smaller-coordinate remainder has every partition into pairs, triples and quadruples in its support. A formal product can contribute to that coordinate only when its split covers the partition, and a missing coordinate stays zero under limits of a fixed layout. Thus both formal ranks of the remainder are at least $C$. Grouping by the block of a fixed vertex gives $C$ products, proving equality over the original field. Adding the $M$ mandatory splits gives the asserted rank, and transfer proves the result at all sufficiently large widths. $\square$
