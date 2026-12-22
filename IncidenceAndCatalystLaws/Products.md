# The exact cost of returning an arbitrary integral tensor

Even when a catalyst is guaranteed to exist, it is NP-hard to approximate its minimum middle flattening rank within any fixed factor. A second construction gives the exact cost on every mixed product as the order of a subgroup of a finite abelian group. Separate tests costing two can jointly cost exponentially much.

The starting points are the arithmetic tensor products of [Tomov](https://hexagonmath.org/pdf/2612.06018v1), the integral restriction questions of [Ganz](https://hexagonmath.org/pdf/2612.03148v1), and the minimum-rank contraction argument in [Arbitrary auxiliary tensors, Theorems 1 and 3](../ArithmeticTensorProducts/Catalysts.md). We extend that argument to simultaneous sequences of different cuts and quantify the resulting memory requirement.

Use three ordered slots over free integral lattices of finite rank, with restriction by three integral linear maps and products grouping corresponding slots. Let $\Delta_r$ be the unit diagonal. For a tensor $X$ define $c(X,m,r)$ to be the least middle flattening rank over the rationals of a nonzero integral tensor $C$ satisfying

$$
 X\otimes C\succeq m\Delta_r\otimes C
$$

for a positive integer $m$, with value infinity if impossible. All lower bounds permit arbitrary auxiliary tensors. All finite optima proved below are achieved by weighted diagonals.

For a connected simple triangle-free graph use

$$
 W=\sum_e w_e a_e\otimes b_e\otimes a_e ,
$$

where $a_e$ is the difference of its endpoint vectors in the zero-sum lattice, $b_e$ a separate basis vector, and weights are positive integers. Its outer ranks equal the number of vertices minus one. In products of such graphs take $r$ to be the product of these outer ranks. A letter $I$ chooses one edge per factor. Write $h_I$ for the product of its weights and $d_I=v(h_I)-v(m)$ for the vector of valuation differences on all relevant primes. A cut in each factor gives a box of letters by taking the Cartesian product of the crossing edge sets.

## 1. Simultaneous cut tests

**Theorem 1.** Choose finitely many nonempty boxes, indexed by a nonempty alphabet $J$. Suppose a strictly positive price vector has zero pairing with $d_I$ for every letter in those boxes. If a catalyst of middle rank $s$ exists, there is a strongly connected directed graph on at most $s$ states with transitions marked by a box index $j$ and a letter $I$ of that box such that

* every finite word of box indices occurs along a path,
* there are integral vector potentials on states whose change along each transition is $d_I$.

In particular, if a homomorphism to an abelian group sends all increments in box $j$ to the same $g_j$, then $s\ge|\langle g_j:j\in J\rangle|$.

**Proof.** Here are the details of the contraction argument. Restrict the outer lattices of $C$ to their saturated rational supports using direct summands. The two outer maps are now rational isomorphisms by full equal ranks. Let $q$ be the least positive rank in the rational middle contraction space of $C$. Every rank-$q$ contraction of $X\otimes C$ has the form

$$
 M_I\otimes N,\qquad M_I=\bigotimes_{e\in I} a_e a_e^t,
$$

where $N$ is a rank-$q$ contraction of $C$, and there is no smaller positive rank. Indeed for one graph every nonzero vertex block is a contraction of $C$, hence has rank at least $q$. At equality factor the matrix as $UV^t$ with $q$ columns per factor. Every active block row of $U$ has full column rank by examining one nonzero block, and likewise for $V$. Thus every pair of active indices gives a nonzero block. Symmetry in the two vertex indices and vanishing block sums force identical active sets of at least two vertices forming a clique. This is one edge, giving the assertion. Iterate over factors. An off-diagonal entry at each chosen edge isolates its coefficient. Hence the $M_I$ are independent and in an integral contraction $N/h_I$ belongs to the lattice of integral contractions of $C$.

For each diagonal output position $a$, pull $m E_{aa}\otimes N$ back through the two outer isomorphisms, for $N$ a rational rank-$q$ contraction. This gives $h_I M_I\otimes N'$ for a unique letter. The update to $N'$ is linear and injective on the span of inputs giving that letter for that position. It preserves integral contractions. Classify inputs by the letters emitted on every finite sequence of output positions. There are at most $s$ types. Indeed representatives of different types are linearly independent. In a shortest dependence choose a sequence distinguishing two representatives, stopping at the first step when the emitted letters are not unanimous. Until then the updates preserve the dependence and independence of every proper sublist. At that step independence of the $M_I$ splits it into shorter dependences, impossible.

Each output position now gives a transition on types. Along any cycle the sum of increments is componentwise nonpositive. Start with an integral representative and repeat the indicated output positions. Since the integral outer maps send $h_I M_I\otimes N'$ to $m E_{aa}\otimes N$, the minimum valuation among nonzero entries of $N'$ is at most that of $N$ minus the corresponding increment. These minima remain nonnegative forever. On retaining only transitions in the chosen boxes, duplicating labels for overlaps, the price hypothesis makes all cycle sums zero.

Every finite box word is realized. Iterate the restriction for its length $t$, returning the same auxiliary tensor each time. Pull back output diagonal positions and a finite collection of rank-$q$ contractions spanning, by their column spaces, the sum $U_0$ of all such column spaces. In reverse order this applies the successive letter rules. The resulting column spaces lie in the first outer space of $X^{\otimes t}$ tensored with $U_0$ and span it by invertibility, since their collective dimension before pullback was $r^t\dim U_0$. Apply on the first factors the product of the functionals summing over one shore of every specified cut in pullback order. This nonzero functional would kill the entire span if no path met every specified box.

One strongly connected component already realizes all finite box words. Otherwise concatenate one missing word per component and repeat this concatenation more times than there are components. Some full repetition must lie inside one component, a contradiction. There define the potential by summing increments from a fixed state. Closing paths by a common return gives independence of the path. Finally, if the generated group is finite, some word has prefix sums visiting all its elements since positive sums suffice. If infinite, arbitrarily many distinct prefix sums are possible. The potentials along a realizing path prove the bound. $\square$

## 2. A denominator law

Given a nonempty list of positive weights $w_i$, make two disjoint unit-weight paths, each with as many vertices as there are entries. Join corresponding vertices by edges of weights $w_i$. This ladder is connected and triangle-free.

**Theorem 2.** The exact cost $c(W,m,r)$ of this ladder is the shortest positive length $l$ for which some list of $l$ weights, allowing repetitions, has product $m^l$, provided the increments $d_i$ all have zero price for one strictly positive price. Equivalently it is the least common denominator of a rational convex combination of increments equal to zero, minimized over all such combinations.

**Proof.** The cut between the paths gives one box. A simple cycle from Theorem 1 gives the required list of length at most the catalyst rank. Conversely take such a list. Choose nonnegative integral potentials along the cyclic list by translating the partial sums, and use their prime products as auxiliary diagonal entries $c_j$. At position $j$ use the two paths and the prescribed crossing edge as spanning tree. Tree differences are an integral basis, so maps on that block extract the tree diagonal by projecting the middle slot and mapping the two outer bases to coordinate vectors. Each unit edge stays at the same state after multiplication by $m$. The crossing edge moves to the next state since $c_j w_i=m c_{j+1}$. These assignments biject the diagonal slots, proving sufficiency. $\square$

**Theorem 3.** On these ladders it is NP-hard to distinguish $c=L$ from $c=2L$ for a supplied $L$, even when $m$ is squarefree and all edge weights are cube-free. Both cases have a finite diagonal catalyst. Thus a feasible cost estimate with one-sided factor strictly below two is NP-hard. Moreover a fixed ladder family with linearly many rungs in $k$ can require rank exponential in $k$ with cube-free weights.

**Proof.** We encode any matrix $A$ with entries $0,\pm1$. Give each row a pair of distinct primes, with all pairs disjoint, and take $m$ their total product. For column $i$ use a rung with exponent pair $(1+A_{ji},1-A_{ji})$ in row $j$. Total exponents are unchanged, so Theorem 2 makes the minimum rank the minimum sum of a nonzero nonnegative integral vector in $\ker A$. The first linearly many primes in the row count suffice and have polynomial construction cost by the prime number theorem and elementary sieving.

Use the classical NP-complete not-all-equal three-literal satisfiability problem with distinct variables in each clause. For clarity, from ordinary 3-SAT with three distinct variables per clause append one shared variable as a fourth literal to every clause and require not-all-equal. Global complementation allows the shared bit to be false. Split a four-literal condition on $a,b,c,d$ into the two conditions on $a,b,u$ and $\neg u,c,d$ with a fresh bit $u$. If the first two literals agree they force $u$ opposite, leaving exactly the required condition on the last two. If they differ either $u$ works for the first test and one works for the second.

Use two columns per variable for truth and falsity and one further pair per clause for a slack bit. Let $L$ count the pairs. Impose equality of all pair totals, calling the common total $t$. For each clause require the sum of its three literal columns to equal $t$ plus the true slack column. Express $t$ in that equation using the sum of a pair of a variable absent from that clause, adding a dummy variable beforehand. All coefficients belong to $0,\pm1$. Every nonzero nonnegative integral solution has length $Lt$, with $t\ge1$. At $t=1$ the equations are exactly the not-all-equal conditions. At $t=2$ taking every column count one always works.

For the growth assertion use the equations $x_1=x_2$ and $x_{i+2}=x_i+x_{i+1}$ on $k\ge3$ columns. The shortest vector is the positive Fibonacci list starting with two ones, of exponential sum. $\square$

## 3. The complete mixed product law

**Theorem 4.** Fix a finite abelian group $G$ and finitely many nonempty subsets $S_i\subseteq G$. There exist weighted triangle-free graphs with tensors $W_i$, target scalars $m_i$, and outer ranks $r_i$ such that for every nonempty word $i_1\cdots i_t$ the exact cost is

$$
 c\left(\bigotimes_{j=1}^t W_{i_j},\prod_{j=1}^t m_{i_j},\prod_{j=1}^t r_{i_j}\right)
 =\left|\left\langle S_{i_1}+\cdots+S_{i_t}\right\rangle\right|.
$$

The sum is the set of all possible sums of one element from each indicated subset. In particular for one graph with subset $S$, any $g\in S$, and $H=\langle S-S\rangle$, the cost at power $t$ equals

$$
 |H|\,\frac{o}{\gcd(o,t)},\qquad o=\operatorname{ord}_{G/H}(g+H).
$$

**Proof.** Write $G$ as a product of cyclic groups of orders $k_l\ge2$, using a trivial unit graph if $G$ is trivial. Choose a pair of primes per coordinate as above. Use $m_i$ with exponent pairs $(k_l,k_l)$. Encode each state $x$ by nonnegative exponent pairs $P_l(x)=(x_l,k_l-1-x_l)$ for the canonical representatives. For each $g\in S_i$ build a ladder containing one rung for every distinct vector

$$
 P(x+g)-P(x),\qquad x\in G,
$$

using this vector as the increment relative to $m_i$. Join the ladders by identifying one chosen vertex of each first path at one common vertex. Each second path gives a cut selecting exactly its own rungs. The graph is simple and triangle-free. The prices of all these rung increments are zero for the all-ones price. Taking the first component of each pair modulo $k_l$ maps each rung increment to $g$. Applying Theorem 1 to all products of these cuts gives the lower bound.

One qualification is needed for the upper bound. A word of tree edges may use unit path edges as well as rungs. Give each such unit edge an arbitrary fixed label $g\in S_i$ and scale its weight to $m_i$ times the prime product corresponding to $P(x+g)-P(x)$ at the current state. This is always an integer by the choice of $m_i$. Rungs have their own fixed labels. At state $x$, in every ladder take both paths and the rung matching its increment at $x$. Together these form a spanning tree. Its positions have labels independent of $x$ by indexing the rung position by its ladder. Each position therefore realizes a transition from $x$ to $x+g$ with exactly the required effective weight.

Let $B$ be the subgroup in the asserted formula. Use one auxiliary diagonal position for each $x\in B$ with prime exponents $P(x)$. Starting there, choose the first tree, then for each selected position choose the next tree at the updated state and continue, allowing intermediate states anywhere in $G$. The resulting tensor products of basis vectors form integral bases on both sides. Indeed split by the first basis and apply induction separately within each summand. The selected middle indices are distinct by the first differing choice, so one may project to them and scale the unit edges as prescribed. Effective weights telescope. For each tuple of positions the total state change lies in $B$ and is independent of $x$, so it permutes the auxiliary positions. This proves the matching restriction. Finally the subgroup generated by the $t$-fold sumset contains every difference by varying one term, and modulo $H$ is generated by $tg$. This gives the power formula. $\square$

For example take $G=(\mathbb Z/2)^s$ and $S$ the coordinate generators. Each ladder alone costs two. The graph combining them costs $2^s$ by the theorem, although it contains only $s$ two-rung ladders. Its even powers cost $2^{s-1}$.

## 4. Arbitrary finite tests inside a single divisor record

**Theorem 5.** Fix any finite collection of the graphs above, and a rational $0<\delta<1/6$. For every sufficiently large integer $X$, a single record through $X^\delta$ contains a baseline prime set and one prime set per graph whose three-way probe-table differences from the baseline have exactly the same catalyst costs as the graphs, simultaneously for every word, every positive target scalar and every target size. This includes the complete subgroup law and the exponential examples. The comparison holds separately for each specified auxiliary tensor.

**Proof.** For primes $p$ in $(X,2X]$ count those selected with $d\mid p+2$. The record is the list of counts for $d\le X^\delta$, and the probe table uses $d=uvw$ with one prime from each of three disjoint probe lists as in [the split-injection transfer theorem](../TomovTensorCrossings/Transfer.md). Apply its Theorem 1 with logarithmic exponent one. The fixed tensors in integral bases satisfy its size, incidence and coefficient bounds for all sufficiently large $X$. It supplies common probes and a single baseline such that every required difference is obtained from its tensor by three split integral injections. Their left inverses give the reverse restrictions. Tensoring either direction with the identity on any auxiliary tensor and composing proves the assertion. The statement concerns table differences and makes no claim of an efficient reduction producing primes. $\square$

## 5. Excluding every constant approximation factor

**Theorem 6.** For each fixed integer $K\ge 2$, distinguishing minimum catalyst cost $L$ from exactly $(K+1)L$ for supplied $L$ is NP-hard on the ladders of Theorem 2 with squarefree $m$ and cube-free weights. Feasibility is promised. The cost minimizes middle flattening rank over all nonzero integral catalysts.

**Proof.** Use the matrix construction of Section 2. Starting with a 3-CNF with three distinct variables per clause, build a homogeneous system in nonnegative integers. For every set $S$ of at most $K+3$ variables use a table indexed by all assignments on $S$. Require each one-variable deletion marginal to equal the table on the smaller set. Every table therefore has the same total $t$, the entry of the empty table.

Introduce $e,e',e_1,\ldots,e_{K+1},y_0$ with
$$
 e+e'=t,\qquad e_i=e,\qquad \sum_i e_i+y_0=t.
$$
For each clause $j$ let $b_j$ be the table entry on its triple that violates the clause. Introduce $y_j,y'_j$ with
$$
 b_j+y_j=\sum_i e_i,\qquad y_j+y'_j=t.
$$
The matrix has entries in $\{0,1,-1\}$ and polynomial size for fixed $K$. The sum of all variables is $Lt$, where $L$ is the number of tables plus the number of clauses plus two. Every nonzero solution has $t>0$. A satisfying assignment supplies consistent point masses with $t=1,e=0$. Any assignment repeated $K+1$ times supplies a solution with $t=K+1,e=1$, filling the slacks by the equations.

Suppose $1\le t\le K$. Then $e=0$ and every violating entry vanishes. Start at the empty table and adjoin one variable at a time whenever doing so increases the number of positive entries. This number starts at one and is bounded by $t$ by integrality. Thus the procedure stops at a set $S$ of size at most $K-1$. For each outside variable, every positive assignment on $S$ has at least one positive extension by marginal consistency, hence exactly one by the stopping rule. Fix one positive assignment on $S$. Its unique one-variable extensions prescribe a global assignment. For each clause, the table on the union of $S$ with its triple exists and has a positive extension of the chosen assignment. By taking marginals this extension agrees with each prescribed bit, and the clause must hold since its violating entry vanishes. Thus the global assignment satisfies the formula.

Section 2 identifies the least positive sum with the catalyst cost. This gives the two exact values. Taking $K+1$ larger than the square of any fixed approximation factor separates even the two-sided multiplicative error intervals. $\square$
