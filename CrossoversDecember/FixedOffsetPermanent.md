# Two asymptotic terms beyond the mandatory splits of every fixed modular offset

Fix any integer $h\ge4$. Let $p$ tend to infinity through the primes, $d=p+h+1$, and $k$ be any field of characteristic $p$. For $m\ge d$ let $E_{d,m}$ have coefficient one on tuples of distinct indices in $[m]^d$ and zero on all others. Put

$$
M=2^{d-1}-\sum_{j=0}^{h}\binom dj,\qquad
N=\binom d{h-1},\qquad B=\binom d{h-2},\qquad
C=\sum_{j=1}^{h-1}\binom{d-1}j.
$$

Write $a$ for the residue of $-d$ modulo $h$ in $\{0,\ldots,h-1\}$.

**Theorem.** For all sufficiently large $p$ and sufficiently large width $m$ depending on $p,h$, the following conclusions hold for both ordinary partition rank over $k$ and geometric border partition rank.

* If $a=0$ or $a=1$, both ranks are exactly $M+C$.
* For every residue the two ranks each satisfy
$$
M+N-\max(0,a-2) B+o_h(B).
$$

Here the second display specifies an asymptotic value, without claiming equality between the two ranks beyond the indicated precision. The coefficient of the term of order $d^{h-2}$ can depend on the residue of the prime. All error estimates are independent of the field and of the width once the explicit width bound below holds.

The proof reduces the correction to $M$ to a covering problem involving bounded block sizes. A split may group several blocks on each side. This possibility is included throughout the lower bound.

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

Call a variable large if its block size is between $h+1$ and $p$ inclusive. There are

$$
M=2^{d-1}-\sum_{j=0}^{h}\binom dj
$$

unordered complementary pairs of large variables. Each corresponding split is mandatory because the coefficient of $X_A X_{A^c}$ in $P$ is one and only this split contributes. This holds in closure too.

More generally let $F$ be any polynomial in $V_{[d]}$ with all these quadratic coefficients nonzero. There is a unique triangular substitution of every large variable by a polynomial in blocks of sizes at most $h$ making all partial derivatives of $F$ with respect to large variables vanish. Indeed $\partial F/\partial X_{A^c}$ is the nonzero quadratic coefficient times $X_A$ plus terms supported on strict subblocks of $A$. Solve in increasing size. Write $R(F)$ for the polynomial obtained after substitution. The construction is regular on the stated open set.

The ordinary formal rank of $F$ equals $M$ plus the rank of $R(F)$ in the smaller variables, and the analogous equality holds for border rank. For the upper bound translate the large variables by their solved values. The constant part in the translated variables is $R(F)$, and the linear terms vanish. Every remaining monomial contains at least two translated variables, so some translated variable has size at most $d/2$. If all translated variables there have size exactly $d/2$, the monomial consists of a complementary pair. In that case choose the side containing row one, and otherwise choose a side strictly below half. Group by the chosen variable to get at most $M$ products. Undo the translation. Any degeneration of the remainder can be added to these fixed products.

For the lower bound orient every product $g_j h_j$ with $g_j$ on the smaller side $B_j$, calling the side containing row one smaller in an equal split. For each mandatory split with smaller side $A$ choose one product where the coefficient of $X_{A^c}$ in $h_j$ is nonzero. Such a product exists by the quadratic coefficient. In the solved variables the equation $\partial F/\partial X_{A^c}=0$ expresses this chosen $g_j$ as a combination of the other small factors on $A$ and small factors on strict subsets of $A$. Indeed only the larger factor under this orientation can contain $X_{A^c}$, and the coefficient of the chosen $g_j$ is a nonzero scalar. In order of increasing size eliminate the chosen factors. Thus $R(F)$ belongs to the ideal of the remaining small factors after substitution. Taking the component of full row multidegree gives at most one product per remaining factor, in the corresponding split. In closure, intersect with the open set of nonzero quadratic coefficients and use regularity of $R$. The remaining layout removes one occurrence of each mandatory split regardless of the choices. This proves both equalities.

## 3. Identifying the remainder

For $P$ the derivatives in the previous step are precisely the complementary $Y_A$. Thus the solved coordinates have $Y_A=0$ for $h+1\le |A|\le p$. The $Y_A$ for $|A|\le h$ are themselves triangular coordinates in the smaller variables.

We can eliminate singleton dependence from the remainder by an invertible change of these smaller coordinates. The following row translation identity explains why. Put $w=d-1$ as an element of $k$, so $w=h$ there. Translate each matrix row by the same scalar in all its columns, taking the scalar for row $a$ to be $c_a=-Y_{\{a\}}/w$. Formally, write $c_A=\prod_{a\in A}c_a$. The translated coefficients satisfy

$$
Y'_A=\sum_{B\subseteq A}(w-|B|)_{|A|-|B|}\,c_{A\setminus B}Y_B
$$

where $(u)_j$ is the falling factorial. To justify this as a formal identity, use an auxiliary width at least $d$ congruent to $w$ modulo $p$. The translation of each power sum is the sum over its subsets of the corresponding smaller power sum times the complementary constants, with the empty power sum equal to $w$. This defines the substitution on the scaled $X$ variables by unit rescaling. Expanding the rectangular permanent after translation gives the displayed formula by counting completions. Substitution of the power sums is injective on each row multidegree used here, since evaluation of coefficients at index tuples gives the triangular refinement matrix on equality partitions, with unit diagonal before the unit rescalings.

Now $Y'_{\{a\}}=0$. The transformation replacing variables $Y_A$ of sizes two through $h$ by their primed versions while keeping the original singleton coordinates is triangular and invertible. The solved conditions on sizes $h+1$ through $p$ persist, since every coefficient coming from a set of size at most $h$ has the factor $w-h=0$. The full $Y_{[d]}$ is unchanged since each proper contribution has a factor $w-(d-1)=0$. Thus in the new coordinates the remainder is obtained simply by setting singleton variables and the solved $Y$ variables to zero. Unused singleton variables cannot lower either rank, by specializing them to zero.

In these coordinates every partition $\pi$ into $b$ blocks of sizes from two through $h$ has nonzero coefficient in the remainder. Indeed inversion on the partition lattice expresses $X_A$ for $|A|\le p$ as the sum of products of $Y$ variables over partitions into $j$ blocks, weighted by $(-1)^{j-1}(j-1)!$. This inversion follows by summing signs of permutations as in Section 1. Thus the coefficient in question is the sum of the signs of permutations of the $b$ blocks in which every cycle has total block size at most $p$. The unrestricted sum is zero. Since $2(p+1)>d$ for large $p$, only one cycle can exceed $p$. Its complement has size below $h+1$. Whenever that complement contains at least two blocks, the sign sum of all permutations on the complementary blocks vanishes. Thus only an empty complement or one block contributes. The required sum is therefore

$$
-\left((-1)^{b-1}(b-1)!+b(-1)^{b-2}(b-2)!\right)
=(-1)^{b-1}(b-2)! .
$$

This is nonzero since $b\le d/2<p+2$. No other monomials survive.

## 4. Covering partitions with bounded block sizes

It remains to estimate the rank of the smaller-coordinate polynomial. Consider all partitions of $[d]$ into blocks of sizes $2,\ldots,h$. A split covers such a partition when its sides are unions of blocks. A layout for the remainder must cover every such partition, even for border rank, since an uncovered coordinate is identically zero on the image and hence on its closure.

Grouping by the block containing one specified vertex gives $C$ products. Notice that $C=N+O_h(d^{h-3})$ by Pascal's rule. When $a\ge1$ another upper bound comes from choosing all blocks of sizes $2,\ldots,h-2$, and all blocks of size $h-1$ avoiding a fixed set of $a-1$ vertices. Every partition has a chosen block. Indeed if it consists only of blocks of size $h-1$ and $h$, the number of the former is congruent to $a$ modulo $h$, hence at least $a$. At most $a-1$ disjoint blocks can meet the fixed set. Group by any one chosen block per partition to get at most

$$
\binom{d-a+1}{h-1}+\sum_{j=2}^{h-2}\binom dj
=N+(2-a)B+O_h(d^{h-3})
$$

products. This proves the upper bounds.

For the lower bound consider a covering family of at most $C$ splits, identifying each with its smaller side, breaking ties arbitrarily. Ignore repetitions. Let $b$ count the missing sets of size $h-1$. All estimates below are along sequences with fixed $h$ and residue $a$, and $d$ tending to infinity. We will show the following dichotomy along subsequences.

* Either the family has at least $C$ members, forced by a star of blocks through one vertex.
* Or $a\ge1$, $b\le(a-1+o(1))B$, and the family also contains $(1-o(1))B$ sets of size $h-2$.

We use the elementary probability that a fixed set of size $hj$ is a union of blocks in a uniform partition of $n$ points into blocks of size $h$. It equals

$$
\binom{n/h}{j}\Big/\binom n{hj}.
$$

For $j=1$ this is $1/\binom{n-1}{h-1}$. For $2\le j\le n/h-2$ it is $O_h(n^{-2(h-1)})$ by symmetry and the ratio of consecutive terms $\binom{hj+h-1}{h-1}/\binom{n-hj-1}{h-1}$, which is at most one up to the middle. Thus for $n=d-O_h(1)$ any prescribed nonempty union of size at most $d/2$ has probability at most $(1+o(1))/N$.

### Many missing sets

Suppose $a=0$ or $b/B\to\infty$. Use a random test partition with $a$ disjoint missing $(h-1)$-sets chosen successively uniformly from those available, then a uniform completion by $h$-sets. When $a>0$ this is possible because avoiding a bounded number of vertices excludes only $O_h(B)$ sets. For any fixed side the probability of being exactly a union of at least two of the initial sets is $O_h(b^{-2})=o(1/N)$, since there are only boundedly many ways to split a set of bounded size. This event is absent for $a=0$. A selected side cannot be a single initial set.

For sides of sizes other than $h$, a union containing at least two completion blocks has probability $O_h(N^{-2})$ by conditioning on the initial choices. A union containing just one completion block must include some initial set as well. The side then has bounded size and the probability of including that initial set is $O_h(1/b)$, followed by a conditional probability $O_h(1/N)$ for the completion. Again this event is absent for $a=0$. Thus all selected sides of size different from $h$ together cover probability $o(1)$.

Let $\mathcal F$ consist of the selected $h$-sets, and $X$ count members occurring as blocks in the completion. Then $\Pr(X\ge1)=1-o(1)$ and $\mathbb EX\le|\mathcal F|(1+o(1))/N\le1+o(1)$. In particular $|\mathcal F|\sim N$. Also $\mathbb EX^3=O_h(1)$, since $j\le3$ prescribed distinct $h$-sets occur together with probability $O_h(N^{-j})$ by successive exposure. Thus $\mathbb E(X-1)_+=o(1)$ and $\mathbb E[X(X-1)]=o(1)$ by Cauchy–Schwarz using $X^2(X-1)_+\le X^3$.

A prescribed disjoint pair in $\mathcal F$ occurs with probability bounded below by a constant times $N^{-2}$. Indeed the initial choices avoid its vertices with probability $1-o(1)$, and the remaining assertion follows by exposure. Hence there are $o(N^2)$ disjoint pairs in $\mathcal F$. Some member meets all but $o(N)$ others, so some vertex $v$ of that member belongs to at least a constant times $N$ members. Every $h$-set avoiding $v$ meets only $O_h(B)$ of the $h$-sets through $v$. The disjoint-pair bound therefore implies that all but $o(N)$ selected sides are $h$-sets through $v$.

For each fixed $S$ of size two through $h$ containing $v$, take $S$ as a block. Complete the remainder uniformly with a bounded number of $(h-1)$-sets and otherwise $h$-sets, choosing the number of smaller blocks from $0,\ldots,h-1$ to match the residue. No $h$-set through $v$ other than $S$ can be a union of blocks, since $h-|S|<h-1$. Every other side distinct from $S$ has covering probability $O_h(1/N)$. Indeed after accounting for $S$ it needs a nonempty prescribed union of the remaining blocks. A union made solely of the boundedly many smaller blocks has the asserted bound by symmetry, and a union containing $h$-blocks has it by conditioning and the preceding probability estimate. The union bound on the exceptional $o(N)$ sides forces $S$ itself to be selected. This gives all $C$ splits through $v$.

### Few missing sets

It remains to consider $a\ge1$ and $b=O_h(B)$ along a subsequence. Only $O_h(B)$ sides of sizes other than $h-1$ can have been selected. If $a=1$, a single missing $(h-1)$-set followed by a random completion by $h$-sets would be covered with probability at most $O_h(B/N)=o(1)$. Thus $b=0$ in this case.

For $a\ge2$ suppose $b\ge(a-1+\epsilon)B$ for some fixed $\epsilon>0$. There are at least a constant times $B^a$ ordered disjoint $a$-tuples from the missing family. To see this, call a vertex popular if it occurs in at least $\eta B$ missing sets, with $\eta>0$ sufficiently small in terms of $h,\epsilon$. There are boundedly many popular vertices. If there are at least $a$, fix $a$ of them and choose one missing set through each successively, avoiding the other designated vertices and all previously used vertices. Each avoidance at a fixed popular vertex excludes only $O_h(d^{h-3})$ choices per forbidden vertex. If there are fewer than $a$, discard all sets through the popular vertices, losing at most $(a-1)\binom{d-1}{h-2}\le(a-1)B$. The remaining family has at least $\epsilon B$ members and maximum degree less than $\eta B$, allowing at least $\epsilon B/2$ choices at each greedy step. This proves the count.

Choose uniformly one such tuple and complete by $h$-sets. A prescribed union of at least two tuple members occurs with probability $O_{h,\epsilon}(B^{-2})$ by the count and the bounded number of possible groupings. A union involving completion blocks costs probability $O_h(1/N)$. A selected side of size $h-1$ cannot occur. The $O_h(B)$ other sides therefore fail to cover, a contradiction. This gives $b\le(a-1+o(1))B$.

Finally suppose that a fixed positive fraction of the $(h-2)$-sets is missing. Choose a bounded positive number $j$ with $2j\equiv-d\pmod h$. This is possible because for even $h$ the order $d=p+h+1$ is even. Choose $j$ disjoint missing $(h-2)$-sets successively uniformly, which is possible with order $B$ choices per step, then complete by $h$-sets. No $(h-1)$-set can be a union of these blocks because $h-2<h-1<2(h-2)$. A selected side that is entirely a union of initial blocks requires at least two, with probability $O(B^{-2})$ by the bounded number of groupings. Otherwise its probability is $O_h(1/N)$ as before. The $O_h(B)$ remaining sides cannot cover. Hence the number of selected $(h-2)$-sets is $(1-o(1))B$, proving the second alternative.

## 5. Conclusion

Any sequence has a subsequence satisfying one of the two size regimes. In the second regime the total number of sides is at least $N+(2-a-o(1))B$, which exceeds $C$ eventually for $a=1$. In the first regime the entire star is forced. Thus at residues zero and one the minimum is exactly $C$ for all sufficiently large primes. In all residues the bounds match to the stated precision. Adding the mandatory $M$ splits and transferring to the rectangular permanent proves the theorem. The chosen transfer budget exceeds $M+C$, so it covers every relevant layout. $\square$
