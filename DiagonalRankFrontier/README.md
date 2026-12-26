# Sharp rank versus deletion for equivariant diagonal completion

Let $A$ be a symmetric bilinear form on a direct sum of finite-dimensional site spaces over any field. Off the diagonal blocks it agrees with a symmetric rank-at-most-$r$ ideal $L$ after ignoring at most $p$ whole sites. All diagonal blocks are untrusted. Take $r\ge1$ and allow an integer slack $k\ge0$ in the output rank.

**Theorem.** The optimal worst-case number of sites to lose for equivariant recovery at rank at most $r+k$ is, up to absolute constants,
$$
 r+p+\frac{rp}{k+1}.
$$
Here the worst case ranges over finite input sizes. The deterministic upper bound takes $f(r,p)N^{O(1)}$ field operations, equality tests and discrete bit operations. The algorithm commutes with site permutations and independent basis changes, and one output works for **every** explanation, with potentially different exceptional sets. The lower bound already holds for scalar sites and permits arbitrary computation and editing.

In particular exact rank can cost order $rp$ even though order-dependent estimates cost only $O(r+p)$. A constant relative rank allowance recovers the latter order equivariantly. The main construction is an intrinsic diagonal rule based on a small off-diagonal pivot. Its correctness uses simultaneous allocation of spanning sets to two different completions.

## 1. Disjoint rank and dense rows

Write $q$ for the largest rank of an observed rectangle whose row and column **sites** are disjoint. We first work with $q\le r$, without assuming a low-rank completion exists.

One can test this bound and find a maximal-rank rectangle if it holds in $f(r)N^{O(1)}$ time. Any minor of order at most $r+1$ uses at most $2r+2$ sites. Number the sites in binary. For any such subset some at most $2r+1$ bit positions distinguish all its members, by successively splitting a nonsingleton class. Try all such position sets and all binary colorings of their bit patterns, testing the rank between the two colors. This costs a parameter factor times a polynomial since $(1+\log n)^a\le f(a)n$ for $n\ge1$. Empty instances are immediate.

Consider completing the diagonal blocks on a set $S$ only, treating the completed rows there as vectors on **all** column sites. Call the completed family dense if every block has principal weight at most $1/3$ in this row system. For the principal weights see [Section 1 of polynomial-loss recovery](../PolynomialLossEquivariantRecovery/README.md). We use the rank function $\rho(X)$ of all scalar rows at sites of $X$. The weights sum to the rank and have sum at most $\rho(X)$ on $X$. They are the entry times of sites in the largest minimizer of $\rho(X)-\lambda|X|$. Thus denseness is equivalent to the whole set being a minimizer at $1/3$. Taking the largest minimizer at that value gives a dense subset missing at most three times the rank. Expanding the ground set can only decrease the weights on old sites.

**Allocation lemma.** Given two dense families on possibly different sets and a single forbidden site, there are disjoint sets of sites spanning their respective families, both avoiding the forbidden site.

Extend the two systems by zero to their union. For a subset $X$ of the available sites the sum of the two rank deficits there is at most $2(|J\setminus X|+1)/3$, where $J$ denotes the available sites. This follows from the weight inequalities. By integrality the sum is at most $|J\setminus X|$. Indeed this is immediate for complements of size zero or one and follows directly for larger sizes.

Let the two dimensions be $s,t$. In the direct sum of the two spans and a common auxiliary space of dimension $|J|-s-t\ge0$, give each site its two row spaces in their own summands and the whole auxiliary summand. Every subset spans at least its size by the deficit bound. There are independent representatives, each selected from the union of the three individual lists of basis vectors at its site. To recall the elementary linear transversal argument, if a nonempty proper subset is tight, choose representatives there by induction, quotient by its span and apply induction to the rest. Otherwise choose any nonzero representative at one site and quotient by it, using strict slack on the remaining nonempty subsets. The empty and singleton cases are immediate. The representatives form a basis of the direct sum, so sites used in the first two summands give the required allocation. The same proof works without a forbidden site.

**Consistency.** Any two dense completions agree at every common site, and the specified diagonal blocks are symmetric even if symmetry was not required. For a common $i$ allocate disjoint spanning sets $U,V$ avoiding $i$. Express its completed block row in the first system as a linear combination with coefficient matrix $B$ on $U$ and in the second with coefficient matrix $C$ on $V$. The first proposed diagonal is
$$ B A_{Ui}=B A_{UV} C^{\mathsf T}; $$
the second is the transpose of this expression. Comparing each system to itself first proves symmetry, then comparison proves equality. Consequently all dense completions have a common union completion which is dense by restriction monotonicity in reverse. There are only finitely many possible sets and the completion on each is unique.

The principal form on this largest set has rank at most $q$. Allocate two disjoint spanning sets for two copies of the family. Spanning on all columns implies spanning after restriction, and symmetry gives spanning on the column side as well. Thus the rank is attained on the disjoint rectangle between the sets.

## 2. Computing the largest completion

Choose a nonsingular $q$-minor $A_{UV}$ using scalar coordinates on disjoint lists of sites. Let $W$ exclude the sites of these pivots, at most $2q$ sites. On $W$ use the array
$$ A_{WV} A_{UV}^{-1} A_{UW}. $$
It gives every off-diagonal block correctly by bordering the minor with one row and one column at distinct new sites. Use its diagonal blocks to complete the rows on $W$, retaining all observed columns outside $W$. The resulting row family has rank at most $2q$, since the restriction to the outside columns also has rank at most $q$ by disjointness. For $q=0$ use zero. Trim to the largest minimizer at $1/3$. The resulting dense family $H$ misses at most $8q$ sites in total.

To find the largest dense family it suffices to try supersets $H\cup X$ by enumeration. For each $i\in X$ generate a bounded list of diagonal proposals. Partition $X\setminus\{i\}$ into two parts and adjoin $H$ to each part to obtain $U',V'$. The rectangle between them is known since their only overlap is in $H$. Solve
$$ B A_{U'V'}=A_{iV'},\qquad
 A_{U'V'} C^{\mathsf T}=A_{U'i} $$
using the known completions, skipping inconsistent systems. Propose $B A_{U'V'} C^{\mathsf T}$, independent of the solutions by the two equations. If a dense completion exists, disjoint allocation avoiding $i$ supplies a partition for which the two sets span, and the true diagonal is proposed. Try the products of these lists, verifying denseness, and keep the largest successful set with its completion. This includes the unique union by consistency. The trial count depends only on $q$. The resulting rule is intrinsic even though none of the pivot choices needs to be invariant.

## 3. Corruptions and a second trimming

Return to the original promise. Enumerate all inclusion-minimal site deletions of size at most $p$ leaving disjoint rank at most $r$. Branch on the at most $2r+2$ sites of any offending disjoint minor, stop at success, and check minimality. Every such deletion occurs and at least one exists by the promise. For each deletion apply Section 2 on what remains. Use the uniform distribution on the distinct minimal deletions and their canonical answers.

Drop sites absent from the answers with probability at least $1/8$, at cost at most $8(p+8r)$. On the rest keep all observed off-diagonal blocks and give each diagonal the value supported by strictly more than half the entire mass, using zero in its absence. Call this matrix $B$.

Fix any explanation. In each answer, among present uncorrupted sites at most $2r$ diagonal blocks are incorrect. Indeed the difference there is block diagonal of rank at most $2r$. Thus, outside at most $8r$ sites, the probability of being present, uncorrupted and wrong is below $1/4$. Apart from these and the corrupted sites every retained diagonal has the correct majority. Hence $B$ agrees with $L$ after a further $p+8r$ deletions.

Even one erroneous block can have very large rank. To control it, minimize on the current ground set $I$
$$
 \operatorname{rank} B[X,Y]+|I\setminus X|+|I\setminus Y|.
$$
This is submodular in $X$ and the **complement** of $Y$. Indeed in the row-coordinate ambient space take the span of columns indexed by $Y$ and the coordinate units outside $X$. Its dimension minus the number of such units equals the indicated rank. This is submodular in $Y$ and the complement of $X$, hence also upon complementing both variables. Choose the largest minimizer in the stated order by [submodular minimization](https://arxiv.org/abs/math/0004089) with a cardinality tie break. The optimum is at most $r+2(p+8r)$ by the agreement just proved. Keep $X\cap Y$, losing $O(r+p)$ sites and leaving rank $O(r+p)$.

Trim these principal rows to the largest minimizer of their row rank minus one quarter the site count. This costs $O(r+p)$ further sites and gives a system of maximum weight at most $1/4$ on a set $D$. On restricting columns to $D$ denseness persists because linear images can only decrease weights. Indeed a whole-set minimizer stays one since every rank deficit relative to the whole can only decrease.

**Crucial improvement.** On $D$ a further deletion of at most $2p$ suffices for rank at most $r$, independently of the number of uncertain diagonals. Delete the actual corrupted sites in $D$, costing $p'\le p$. Trim the remaining rows, still viewed on columns $D$, to the largest minimizer at $1/2$. If $l$ additional sites are lost, the rank deficit from the full system on $D$ is at least $l/2$ by comparing with the untrimmed survivors. It is at most $(p'+l)/4$ by the initial weight bound. Thus $l\le p'$.

At maximum weight $1/2$, the allocation argument without a forbidden site still gives two disjoint spanning sets since the sum of the two deficits is at most the size of the complement. Thus the surviving principal rank is attained on a disjoint rectangle of uncorrupted sites, where the entries are correct and the rank is at most $r$. The proof uses the true corrupted set only to show existence.

Invoke [the rank-loss frequency argument](../RobustTensorWidth/README.md) or proceed directly. List all minimal deletions of at most $2p$ sites restoring rank at most $r$ by branching at minors, now with no disjointness requirement. Discard sites in a fraction at least
$$ (k+1)/(2(r+k+1)) $$
of this nonempty family. This costs at most $4p(r+k+1)/(k+1)$. A surviving nonsingular minor of order $r+k+1$ would lose in expectation fewer than $k+1$ scalar rows and columns combined under a random listed deletion, counting repeated labels with multiplicity. Every deletion must lose at least that many since each row or column removal lowers rank by at most one. This contradiction proves the rank bound. Zero all touching blocks at discarded sites. Combining the loss estimates proves the upper bound. All comparisons use invariant sets, ranks or equality of blocks, including majority comparisons under a change of basis. No parameter dependence on $k$ is needed beyond reading it and elementary arithmetic.

## 4. Sharpness even with arbitrary editing

On the zero observation compare the zero ideal with an identity supported on $r$ sites, or with an all-ones square supported on $p$ corrupted sites. In either comparison the union of the two loss sets must cover the entire indicated support by the diagonals. This gives $\Omega(r+p)$.

It remains to treat $p\ge 2(k+1)$, since otherwise the extra term is at most $2r$. Take $m=r+k+1$ classes each of size $t=\lfloor p/(k+1)\rfloor\ge2$. Observe ones within each class and zeros across classes. The ideal retains just $r$ classes, with all other sites corrupted and zeroed. Its rank is $r$ over every field. The observed symmetry forces the predicted scalar array to be constant on the diagonal, on distinct pairs in one class and on pairs across classes, separately.

For $r\ge2$, retaining more than $rt/2$ of the ideal's active sites retains a pair in one class and a pair across classes, as $rt/2\ge\max(r,t)$. Agreement then forces the entire prediction to equal the observation, of rank $m>r+k$. Consequently the loss is at least $rt/2=\Omega(rp/(k+1))$. For $r=1$ the term is covered by the previous bound. These examples require neither a prescribed repair set nor any restriction to predictions copied from the data. $\square$
