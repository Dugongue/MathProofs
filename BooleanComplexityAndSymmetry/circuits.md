# Large spans of gate functions on a single negative orbit of CLIQUE

## 1. Statements

A graph has $n$ labelled vertices. Put $r=\min(k,n-k)$. A gate $v$ of a circuit computes a function $f_v$ of the labelled graph. Given a permutation group $G$ on the vertices and a graph $Y$, define the matrix

$$
 M_v(a,b)=f_v(abY),\qquad a,b\in G .
$$

Multiplication of permutations means composition from right to left. This matrix measures what happens to a gate under relabelling the input. Its rank over a field $F$ is the dimension of the linear span of translates of the gate function restricted to the orbit of $Y$. Repeating columns for elements giving the same labelled graph leaves rank unchanged. A Boolean gate takes values in $\{0,1\}\subset F$.

**Theorem 1.** There are absolute constants $c>0$ and $r_0$ such that for $r\ge r_0$, over every field $F$, there are a graph $Y$ without a $k$-clique, a graph $X$ with a $k$-clique and a product $G$ of alternating groups on disjoint blocks of sizes $\Theta(n/r)$, with the following property. Every circuit separating $GX$ from $GY$ has an internal gate with

$$
 \operatorname{rank}_F M_v\ \ge\
 \exp\big(c r\log(n/r)\big).
$$

Here separation means output one throughout $GX$ and zero throughout $GY$. Circuits may use arbitrary fan-in-two Boolean gates, or field arithmetic with constants, unrestricted linear combinations and binary products. There is no assumption of symmetric wiring, limited depth or uniformity. The construction uses one pair of graphs for all fields of characteristic different from two and a second pair for characteristic two. The same bound holds with $A_n$ or $S_n$ in place of $G$ by taking submatrices.

**Corollary 2.** Suppose that, on $GY$ alone, the linear span of all gate functions including inputs and constants is closed under the indicated relabellings. Then the number of gates including inputs and constants is at least the displayed bound. This allows a relabelled gate to be a linear combination of gates even when it is not another gate. Over the reals the exponent is sharp up to constants for arithmetic circuits, even if the upper bound is required to have a span closed under $S_n$ on all graphs.

**Proof of the upper bound.** Write $N=\binom nk$. For each $k$-subset take the sum of its edge bits. By interpolation on $\{0,\dots,\binom k2\}$ test whether this sum is $\binom k2$. Sum the $N$ indicators and apply an interpolated polynomial on $\{0,\dots,N\}$ to test positivity. Use powers and linear combinations, including partial sums if desired. The gate span is invariant since the power lists are permuted, each partial sum belongs to the span of its constituent terms and the last sum is invariant. The size is polynomial in $N,n$, with $\log N=\Theta(r\log(n/r))$. The lower bound follows immediately from Theorem 1.

**Theorem 3.** With the real version of these graphs, let $C$ be any fan-in-two Boolean circuit. Put $\mu_X,\mu_Y$ for the uniform measures on $GX,GY$. Replace each internal gate function on $GY$ by an arbitrary real function $h_v$ whose relabelling matrix has rank below the displayed threshold. Then

$$
 \left|\Pr_{\mu_X}[C=1]-\Pr_{\mu_Y}[C=1]\right|
 \le C_0 \sum_{v\ {\rm internal}}(1+\operatorname{fanout}(v))\|h_v-f_v\|_{L^4(\mu_Y)}^2
$$

for an absolute constant $C_0$ when the output is internal. Fan-out counts wire occurrences. The weights have total at most three times the number of internal gates.

The exact theorem gives a gate lower bound. Turning this into a size bound for unrestricted circuits faces a concrete obstruction. Section 6 gives an isomorphism-invariant graph property in deterministic polynomial time separating these same two orbits in the real case. Section 11 gives a single polynomial-time property covering both field cases and the interpolation obstruction as well. It is even a sufficient condition for a $k$-clique.

## 2. Graphs with a movable defect

Use $q=2$ if $\operatorname{char} F\ne2$, and $q=3$ otherwise. We need a connected simple bipartite cubic graph $B$ with $m=\Theta(r)$ vertices such that $m\le r/100$ and deleting any set of at most $\delta m$ vertices leaves a component with more than $m/2$ vertices, for an absolute $\delta>0$. For example start at $K_{3,3}$ and use the iterated bipartite Ramanujan two-lifts of [Marcus, Spielman and Srivastava](https://arxiv.org/abs/1304.4132), taking the last available order below the cutoff. The order doubles at each step. For a subset $U$ of size at most $m/2$, the Laplacian bound on its centered indicator gives at least $(3-2\sqrt 2)|U|/2$ outgoing edges. If no component larger than half survived, summing over components would give $(3-2\sqrt2)(1-\delta)m/2\le 3\delta m$, impossible for small fixed $\delta$. Denote the unique large component after deleting $S$ by $L(S)$. These components are nested under increasing deletions.

Partition the $n$ labels into $m$ blocks of sizes differing by at most one, indexed by $u\in V(B)$. In each block single out $q^2$ active points. For a charge vector $z\in\mathbb F_q^m$, the points at $u$ encode assignments of values to its three incident half-edges with sum $z_u$. Identify the point labels with the zero-sum plane $P_u\cong\mathbb F_q^2$, adding a fixed linear section $\theta_u(z_u)$ of the coordinate sum. Two points from one active block are nonadjacent. Active points in distinct blocks are adjacent if their assignments agree in the sense that the two half-edge values sum to zero across any shared edge. If there is no shared edge they are always adjacent.

Add a clique of $k-m$ further points joined to all active points and leave the remaining $n-k-(q^2-1)m$ points isolated. Distribute these padding roles arbitrarily among the unused labels. The resulting graph $X(z)$ has a $k$-clique exactly when the system admits one consistent assignment per block. Necessity follows since at most one point per active block can be used. The system is consistent exactly when $\sum_u z_u=0$, by summation and, for sufficiency, solving from leaves of a spanning tree with all off-tree values zero.

Take $X=X(0)$ and $Y=X(e_o)$ for a fixed root $o$ of $B$, where $e_w$ is the charge one at $w$ and zero elsewhere. Let $A=\prod_u P_u$ act by translations on the active labels only. Let $H\le A$ consist of translations whose entries on the two ends of every edge sum to zero. These preserve each $X(z)$.

For each $w$ choose $\tau_w\in A$ with $\tau_w Y=X(e_w)$. Indeed, take a path from $o$ to $w$ and assign opposite half-edge values along it with vertex sums $e_w-e_o$. Subtract the change of the sections $\theta$ to obtain zero-sum translations. The path choice is unique modulo $H$. This also shows that when $w,w'\in L(S)$, the difference $\tau_{w'}-\tau_w$ lies in $H+\prod_{u\notin S}P_u$, by taking a path from $w$ to $w'$ avoiding $S$. The graphs $X(e_w)$ and $X$ differ only on pairs meeting the active block at $w$.

## 3. A rank test using more than one copy of each block action

Let $G$ be the product of alternating groups on the $m$ blocks. In each block of size $b_u$ take $\ell_u=\lfloor(b_u-2)/q^2\rfloor$ disjoint copies of the affine plane of size $q^2$, including the active copy. The translations on all copies form an abelian subgroup $E$ of $G$. For $q=2$ a nonidentity translation is a double transposition, and for $q=3$ it has odd order. Two unused points in each block permit a parity correction for any permutation of copies and any linear changes of coordinates inside them. Thus the normalizer of $E$ realizes all these operations independently by conjugation.

Extend scalars to an algebraic closure for Fourier analysis, which leaves matrix ranks unchanged. Since $q$ is invertible, functions on a product of these planes have a basis of multiplicative characters with values among the $q$th roots of unity. This follows directly by summing a nontrivial character over the group. The support of a character of $A$ is the set of its nontrivial blocks. Put

$$
 D=(q^2-1)\min_u\ell_u,\qquad t=\lfloor\delta m/4\rfloor .
$$

For $r_0$ large we have $t\ge2$ and $D^t\ge\exp(c r\log(n/r))$ with a suitable absolute $c>0$.

**Lemma 4.** If a function $f$ on $GY$ has relabelling rank less than $D^t$, then for every $\sigma\in G$ the function on $A$ given by
$$
 a\longmapsto f(\sigma aY)
$$
uses only characters supported on fewer than $t$ blocks.

**Proof.** Let $V$ be the row space of the matrix viewed as functions of its second argument on $G$. It is stable under left translation. A character appearing upon restriction to $A$ must extend to one appearing upon restriction to $E$. A nonzero such coefficient on $E$ gives a nonzero character projection of the original function in $V$, by averaging its translates over $E$ with the corresponding character weights. Conjugating by the normalizer gives nonzero projections for every character in its orbit. Distinct eigenspaces are linearly independent. The possible convention of inverting all characters under left translation does not affect the orbit sizes.

In one block with $h\ge1$ nontrivial copies there are $\binom{\ell_u}h(q^2-1)^h$ conjugate choices, since invertible linear maps act transitively on nonzero linear functionals. This is at least $(q^2-1)\ell_u$ by $\binom{\ell_u}h\ge\ell_u/h$ and $(q^2-1)^{h-1}\ge h$. The choices multiply across blocks. Hence a character nontrivial on at least $t$ active blocks forces $\dim V\ge D^t$.

The auxiliary copies used here need not preserve the roles of the padding vertices. Only the active translations participate in moving the defect.

## 4. Partial multiplicativity

For $s\le\delta m$ let $U_s$ be the span of characters of $A$ trivial on $H$ and supported on at most $s$ blocks. On these basis elements define
$$
 T\chi=\chi(\tau_w)\chi,\qquad w\in L(\operatorname{supp}\chi).
$$
This is independent of $w$ by the path property. The maps on the nested spaces agree. In characteristic zero with complex characters they preserve the uniform $L^2$ norm and commute with complex conjugation, hence preserve real-valuedness. They preserve the mean since the trivial character is fixed.

For characters with union of supports of size at most $\delta m$, take a single $w$ in the large component after deleting the union. This choice works simultaneously for both characters and their product. It follows by bilinearity that
$$
 T(fg)=(Tf)(Tg),\qquad f\in U_s,\quad g\in U_{s'},\quad s+s'\le\delta m .
$$

For a fixed $\sigma\in G$ the pullback of a gate to $a\mapsto \sigma aY$ is invariant under translation by $H$. An input edge bit uses at most two active blocks. If these blocks are deleted and $w$ is chosen in the large component, the map $T$ on this input is translation by $\tau_w$ since the same choice works for each Fourier component. Its value after translation is the edge bit of $\sigma aX$, because the two graphs agree away from $w$. This proves the input correspondence for every $\sigma$, including when an endpoint is a padding label.

**Proof of Theorem 1.** If all internal gate ranks were below $D^t$, all their pullbacks would belong to $U_t$. The inputs also lie there. Every binary Boolean operation is a multilinear polynomial in its two inputs on $\{0,1\}^2$ over every field. Induction using partial multiplicativity on $U_{2t}$ and linearity therefore shows that $T$ carries each gate on $\sigma aY$ to the same gate on $\sigma aX$. It cannot carry the constant zero to the constant one. The claimed rank lower bound follows.

## 5. Robustness

**Proof of Theorem 3.** Work on the product of uniform $\sigma\in G$ and uniform $a\in A$. Put $g_v=h_v(\sigma aY)$, using the true inputs at the leaves, and let $b_v=f_v(\sigma aY)$. Write $\epsilon_v=\|g_v-b_v\|_4^2$ and let $E_0$ denote the weighted sum of errors in the theorem. We may assume $E_0\le1$. In particular $\|g_v\|_4\le2$. Write $z_v=Tg_v$, applying $T$ in $a$ at each fixed $\sigma$. All these values are real.

For a binary gate with operation $p$ and children $i,j$ we have
$$
 \|g_v^2-g_v\|_2^2\le C\epsilon_v,\qquad
 \|g_v-p(g_i,g_j)\|_2^2\le C(\epsilon_v+\epsilon_i+\epsilon_j).
$$
The first follows by factoring the difference from $b_v^2-b_v=0$. For the second, use $g_i g_j-b_i b_j=(g_i-b_i)g_j+b_i(g_j-b_j)$ and Hölder's inequality. The coefficients of the multilinear extensions of binary Boolean gates are absolutely bounded. Unary gates obey the same estimates. Both inequalities hold unchanged with $z$ in place of $g$ by the isometry and product rule of Section 4.

Let $R(x)$ denote a nearest Boolean value. For every real $x$,
$$
 |x-R(x)|\le2|x^2-x|.
$$
Outside a set of probability $O(E_0)$ all the residuals on the $z$ side have magnitude at most $1/100$, by the sum of the squared bounds. There every $z_v$ is within $1/50$ of its rounded value. Since $p$ has linear coefficients of magnitude at most one and mixed coefficient at most two, $p(z_i,z_j)$ differs from $p(R(z_i),R(z_j))$ by less than $1/5$. Thus the rounded values satisfy every gate equation. The leaves are exactly the bits of $\sigma aX$. Consequently $R(z_{\rm out})$ agrees with $C(\sigma aX)$ except with probability $O(E_0)$.

To compare acceptance probabilities without a square-root loss, take $P(x)=3x^2-2x^3$. One has
$$
 |P(x)-R(x)|\le C'|x^2-x|^2
$$
for all real $x$. Indeed on $x\le1/2$ divide $|x^2(3-2x)|$ by $x^2(x-1)^2$ away from zero and observe that the quotient is bounded. Use $P(1-x)=1-P(x)$ on the other half. Thus the expectation of $P(z_{\rm out})$ differs from the acceptance probability on $GX$ by $O(E_0)$. It equals the expectation of $P(g_{\rm out})$, since $3t\le\delta m$ and $T$ preserves the mean. The latter differs from acceptance on $GY$ by $O(E_0)$ by the same estimate and $\Pr[R(g_{\rm out})\ne b_{\rm out}]\le16\epsilon_{\rm out}^2$. This proves the assertion.

For example, on a circuit of $s$ internal gates that separates the orbits exactly, even Boolean approximations of all internal gates of smaller rank on $GY$ must have error probability $\Omega(s^{-2})$ on at least one gate. More generally, averaging Theorem 3 over circuit choices gives the same weighted-error obstruction for a distribution of circuits with a constant gap in acceptance probabilities. No common gate labelling across the choices is required.

**A finite-field error estimate.** Over any field in Theorem 1, restrict to an exact separating circuit with binary operations as there. Approximate its internal gates on $GY$ by field-valued functions of relabelling rank less than $D^t$. The sum of their disagreement probabilities is at least $q^{-4t}$. Indeed a smaller sum would give some $\sigma$ for which the union of the disagreement sets over $a$ has measure below $q^{-4t}$. Each gate-equation residual on the approximants and the output approximant itself have block degree at most $2t$, meaning that each is a sum of terms depending on at most $2t$ coordinates of $A$. Each vanishes off the disagreement union. Any nonzero function of block degree at most $d$ has nonzero fraction at least $(q^2)^{-d}$. To see this, take a coordinate witnessing variation and difference two slices. The difference is nonzero of block degree at most $d-1$. Wherever the difference is nonzero at least one slice is nonzero. Induct from constants. All residuals and the output must therefore vanish identically. Apply $T$ as in Theorem 1 for a contradiction. One may replace $t$ in this estimate by any integer from $2$ through $t$, using the correspondingly smaller rank threshold.

## 6. Why a large internal rank does not separate complexity classes

We exhibit a total graph property $P_*(Z,k)$ in deterministic polynomial time with the following three features in the real case. Section 11 gives a single polynomial-time property covering both field cases and the interpolation obstruction as well.

1. It is invariant under all vertex permutations and implies a $k$-clique.
2. It accepts all relabellings of $X$ and rejects all relabellings of $Y$.
3. Consequently Theorems 1 and 3 impose the same obstruction on its unrestricted fan-in-two circuits as on CLIQUE.

Use the following test for $k\ge2$, rejecting outside this range. Remove isolated vertices. Then remove the vertices universal in the remaining graph and record their number $u$. Call the residual graph $Z_0$. In its complement define two vertices to be related if they coincide or their closed neighborhoods have at least five common members. Require an equivalence relation with classes of size four, independent in $Z_0$. Require $u$ plus the number of classes to be at least $k$.

Assign the four elements of each class bijectively to $\mathbb F_2^2$. For each pair of classes use the adjacent pairs in $Z_0$ as an allowed relation on the two labels. Require each relation to be a nonempty affine subspace and the joint affine system to be soluble. This test is independent of the labellings because every permutation of four points is affine on $\mathbb F_2^2$ (there are $4\cdot 6=24$ invertible affine maps). Testing the relations is constant work per class pair, and Gaussian elimination decides consistency. A solution gives a clique transversal, to which all the removed universal vertices can be added.

In our construction with $q=2$, the active graph survives the first two removal steps exactly. In its complement the closed neighborhood of an active point consists of its whole four-point class and two inconsistent assignments in each of the three neighboring classes. Two distinct assignments at the same vertex differ in exactly two coordinates of their triple. Their closed neighborhoods thus intersect in six points. For neighboring base vertices the intersection has four points from their two classes and no others by bipartiteness. For distinct nonneighbors each common neighbor contributes one assignment, as two specified coordinates uniquely determine the third. The intersection has at most three points. The classes are therefore recovered. Each cross relation is affine and the test on these graphs agrees with the charge criterion.

The restricted size theorem consequently yields an explicit separation between polynomial time and polynomial size under the gate-span closure requirement, even when imposed on only one negative orbit per length. In particular a general conversion from polynomial-time invariant graph algorithms to polynomial-size arithmetic circuits with such span closure would contradict this example. The same example rules out a general low-rank approximation principle below the error threshold in Theorem 3 for polynomial-size Boolean circuits. These hard inputs do not imply a superpolynomial size lower bound for unrestricted circuits or decide P versus NP.

## 7. Related work and scope

The defect mechanism comes from [Cai, Fürer and Immerman](https://doi.org/10.1007/BF01305232). Compare [Anderson and Dawar](https://arxiv.org/abs/1401.1125) on symmetric circuits, [Dawar and Wilsenach](https://arxiv.org/abs/2107.10986) on restricted group actions and [Dawar, Pago and Seppelt](https://arxiv.org/abs/2502.06740) on symmetric algebraic circuits. A related use of two input orbits for clique lower bounds occurs in [Ganz, The Monotone Span Complexity of CLIQUE at Every Threshold](https://hexagonmath.org/2612.06968). A monotone span program is a different representation from the space of gate functions used here. The local alternating actions in the companion draft *Alternating symmetry, oriented circuits and exponential lower bounds* motivate the block groups above. The present argument uses character projections and a partially multiplicative transfer on the values of a gate, with no invocation of that manuscript as a theorem. No priority assertion is made.

## 8. Multiplicative gaps via many orbits

The preceding pair gives an additive gap of one. By changing the graph distribution we can handle every fixed multiplicative gap. Here the hard negative orbit may depend on the circuit. The argument uses the expansion behind lower bounds for linear systems in counting logic, compare [Atserias and Dawar, Definable Inapproximability](https://arxiv.org/abs/1806.11307). The extra ingredients are tracking two distinct notions of Fourier support and using sparsity to pass back to individual negative orbits.

**Theorem 5.** Fix $0<\alpha<1$. For some constants $c,C>0$ depending only on $\alpha$, for all sufficiently large $k$ and $n\ge Ck$ the following holds over every field $F$. There is a product $G$ of alternating groups on $k$ disjoint blocks of size $\Theta(n/k)$ and a distribution of graphs $Y$ with clique number at most $\alpha k$. For each fan-in-two Boolean circuit or arithmetic circuit as in Theorem 1 separating graphs containing a $k$-clique from those with clique number at most $\alpha k$, there is a single internal gate $v$ for which

$$
 \Pr_Y\left[\operatorname{rank}_F\big(f_v(abY)\big)_{a,b\in G}
                \ge \exp(c k\log(n/k))\right]\ \ge\ \exp(-Ck).
$$

In particular the same lower bound on size holds under closure of the gate span on each negative orbit, even if the linear combinations witnessing closure depend on the orbit. Over the reals this size consequence also holds for distributions of circuits with bounded error on every promised graph, when the closure requirement holds for each circuit and size means worst-case size.

### A family of graphs

Choose a prime $q$ different from the characteristic of $F$ with $1/q<\alpha$. Taking the first two primes above $1/\alpha$ and using one of them keeps constants uniform in $F$. Take $k$ rows each meeting three distinct variables among $l=\lfloor\beta k\rfloor$ variables. Here $\beta>0$ is a sufficiently small fixed constant. We require that each nonempty set of $s\le\gamma k$ rows have at least $s/2$ variables occurring exactly once among the selected rows, for a sufficiently small constant $\gamma>0$.

For existence, sample the triples independently and uniformly. It suffices to have at least $7s/4$ neighbors since the number occurring once is at least twice the number of neighbors minus $3s$. For $d=\lfloor7s/4\rfloor$, the probability of some $s$-row set using at most $d$ variables is at most
$$
 \binom ks\binom ld(d/l)^{3s}\le [C_\beta(s/k)^{1/4}]^s .
$$
Here $\gamma$ is small enough that $d\le l$ and we used $\binom uv\le(eu/v)^v$. For sufficiently small $\gamma$ the sum over $s\le\gamma k$ tends to zero, by splitting at $\sqrt{k}$. Fix a system with the required property.

Let $\theta$ assign an independent element of $\mathbb F_q$ to each incidence, and $z_u$ be the sum of the three values at row $u$. In block $u$ use $q^2$ active points indexed by zero-sum triples. Point $x$ represents the assignment $x+\theta_u$ to the three variables. Put no edges within blocks and connect two active points of different blocks when their values agree on all common variables. Pad to $n$ with isolated points distributed among the blocks to equalize their sizes up to one. Call the result $Z(\theta)$. Its maximum clique size is the largest number of row equations with right sides $z_u$ satisfied by a single assignment, since pairwise consistent triples extend to one global assignment.

For uniform $\theta$, every fixed assignment satisfies a binomial number of rows with parameters $k,1/q$. By the elementary exponential moment bound this number exceeds $\alpha k$ with probability at most $\exp(-c_1 k)$ for some $c_1>0$. Indeed $(1+(e^s-1)/q)e^{-\alpha s}$ is below one for small positive $s$. Choose $\beta$ so $\beta\log q<c_1/2$ and union bound over the assignments. Then
$$
 \Pr[\omega(Z(\theta))>\alpha k]\le e^{-\eta k},\qquad \eta=c_1/2 .
$$
Use the distribution of $Z(\theta)$ conditioned on the complementary event for $Y$ in the theorem.

### Two supports and the first gate with large active support

Pull back every gate to the entire space of $\theta$. Use the character basis over an algebraic closure of $F$. Write a character by its frequency array $\lambda$, with one element of $\mathbb F_q$ per incidence, using a fixed primitive $q$th root. Call a row active in $\lambda$ if the three frequencies on it are not all equal. A row is in its total support if its triple is nonzero. Thus the difference between total and active support consists of the full rows $(c,c,c)$ with $c\ne0$.

Adding a fixed common shift to all incidences of any one variable leaves the graph unchanged. Each frequency appearing with nonzero coefficient in any gate must therefore have column sum zero at every variable. Suppose there are $h$ active rows and $s\le\gamma k$ full rows. Each variable occurring just once among the full rows requires a contribution from an active row to cancel its nonzero column sum. Consequently $s/2\le3h$, even when the full rows have different values of $c$. The total support then has size at most $7h$.

Choose $t=\lfloor\rho k\rfloor$ for a sufficiently small fixed $\rho>0$ so that $14t\le\gamma k$ and $42\rho\log q<\eta/2$. If each gate only has frequencies with fewer than $t$ active rows, every gate has total support at most $7t$ per frequency. This follows by induction. Inputs have total support at most two, additions take unions of lists of frequencies, and a binary product adds two frequency arrays with total supports each of size at most $7t$. Any resulting frequency thus uses at most $14t$ rows, so the preceding unique-neighbor argument applies and brings the total back to at most $7t$. A Boolean gate uses a linear combination of such operations.

This low-support conclusion is impossible. For exact separation the output vanishes except on an $e^{-\eta k}$ fraction of $\theta$ and is one at $\theta=0$. The slice-differencing bound in Section 5 gives nonzero fraction at least $(q^3)^{-7t}$ for a nonzero function of total block degree at most $7t$, a contradiction.

Choose the first gate $v$ in topological order having a frequency $\lambda$ with at least $t$ active rows. All frequencies there still have total support at most $14t$ by the product argument. Write $A$ for the product of the zero-sum planes at the active points, acting by label translations, and $\chi$ for the restriction of $\lambda$ to the corresponding subgroup of the incidence space. Its support consists exactly of the active rows. The function
$$
 P(\theta)=|A|^{-1}\sum_{a\in A}\chi(a)^{-1} f_v(Z(\theta+a))
$$
retains the chosen Fourier coefficient by character orthogonality and thus is nonzero. Its total block degree is at most $14t$. It is nonzero on at least $q^{-42t}$ of all $\theta$. Removing the exceptional graphs of probability at most $e^{-\eta k}$ leaves at least half this fraction for large $k$.

Translation by $a$ on the labels acts by replacing $\theta$ with $\theta-a$. Thus for every surviving $\theta$, the pullback to $a Z(\theta)$ has the inverse character $\chi^{-1}$ with nonzero coefficient. Lemma 4 applied on this single orbit forces rank at least $D^t$ for the same gate $v$. With $n/k$ sufficiently large, $D=(q^2-1)\min_u\lfloor(b_u-2)/q^2\rfloor$ is at least a fixed positive multiple of $n/k$, giving the theorem.

### Real randomized circuits

Use the uniform distribution on incidence arrays and, for positive inputs, the uniform distribution on the subspace where every row sums to zero. On this subspace the assignment zero satisfies all equations. Any gate with frequencies of total support at most $7t$ has the same mean under these two distributions. Indeed the only characters trivial on the subspace are constant triples on each row. The column-sum and unique-neighbor conditions exclude any such nonzero frequency of this size. Conditioning the first distribution on negative graphs changes the mean of a Boolean output by at most $e^{-\eta k}$. For randomized circuits require each deterministic outcome to be Boolean-valued on graphs, or to take values in $[0,1]$ for acceptance probabilities.

A bounded-error distribution of circuits must contain a circuit with acceptance gap bounded below by a positive constant between the positive and conditioned negative distributions, by averaging. Thus it must have a first gate with large active support. The rest of the proof applies without change.

## 9. Nilpotent symmetry suffices

All the rank and size lower bounds above still hold, after changing the absolute or gap-dependent constants, with a subgroup of nilpotency class two of prime power order in place of the product of alternating groups. Even the individual factors can have order polynomial in the block size. The statement with one negative orbit uses the same graph construction with a particular distribution of the padding roles among the unused labels.

For either construction let $b$ be the minimum block size. Within each block place a set of labels
$$
 P\times W,\qquad P=\mathbb F_q^2,\qquad W=\mathbb F_q^d,
$$
where $d$ is the largest integer with $q^{d+2}\le b/2$. In Section 2, $b\ge 100$ and in Section 8 we can require $b\ge 100q^3$. In particular $d\ge1$. Use $P\times\{0\}$ for the active points. Make every other point of this set a padding point of one common role (universal within the nonisolated part, or isolated). This is possible by taking the more numerous padding role, since the required number of such points over all blocks is at most half the total padding. Assign leftover padding roles arbitrarily outside these sets.

Act by
$$
 (x,y)\longmapsto (x+c+Ly,\ y+h),
 \quad c\in P,\quad h\in W,\quad L\in\operatorname{Hom}(W,P)
$$
independently in each block, fixing all other points. Composition introduces just the extra constant $Lh'$ in the first component. The commutators are central constant translations and generate all of them. Each factor has order $q^{2+3d}$. Each permutation is even, as seen by factoring into translations in the fibres and permutations of the fibres (for odd $q$ these permutations have odd order, and for $q=2$ the fibre size is four). Let $G'$ be this product. The central subgroup of constant translations acts on the constructed inputs exactly as the active translation group $A$, since it preserves each inactive fibre and those labels have identical padding roles. This also holds on the whole incidence family in Section 8.

For the rank estimate replace $E$ by the product of the abelian subgroups $h=0$. Characters there have the form $(\lambda,\nu)$ on $(c,L)$ in each block. A nonzero frequency $\lambda$ on the constant translations gives at least $q^d$ distinct conjugate characters. Indeed conjugating by $h$ changes the frequency on $L$ by the functional $L\mapsto\pm\lambda(Lh)$. Distinct $h$ give distinct functionals since $L$ is arbitrary. These orbit sizes multiply across blocks. Thus Lemma 4 holds with $D=q^d$, whose logarithm is still of order $\log b$. Sections 4 and 5 need only the central translations followed by any fixed $\sigma\in G'$. Section 8 uses them directly on $Z(\theta)$. This proves the assertion.

## 10. Equivariant transfer to sparse three-tensor rank tests

We use the construction of [Boolean decisions on diagonal sections of sparse tensor rank loci, Section 1](algebra.md), changing its Boolean verifier, variable gadgets and tripartite subdivision so that the relabellings in Section 9 lift to permutations of the three tensor bases. We explain the details since the existence of an ordinary decision reduction alone would give no transfer of the rank lower bound.

**Theorem 6.** For $\operatorname{char} F\ne2$ and the parameters of Theorem 1, there is a polynomial-size family of sparse three-tensors over $F$ with fixed entries zero or one and optional binary entries on a partial superdiagonal, encoding $n$-vertex graphs. Every tensor is concise and each index occurs at most three times in the potential support. Every pair of indices determines at most one potential entry. The geometric, slice and partition ranks all equal one common integer $B$ on positive instances of CLIQUE and $B+1$ on negative instances. The class-two group $G'$ of Section 9 acts on the family by permutations of the three bases. Any circuit as in Theorem 1 deciding between the two ranks has an internal gate with relabelling rank $\exp(\Omega(r\log(n/r)))$ or larger on one negative orbit under this action. In particular this many gates are required under closure of their span on that orbit. Boolean circuits here are tested on the binary tensor entries.

### A verifier with an action

Use $q=2$, so $G'$ is a 2-group. For the graph let $z_e=1$ if pair $e$ is absent. A verifier guesses a superset $a$ of the forbidden pairs and a list of $k$ vertices specified by selector bits $x_{i,u}$ for slots $i=1,\ldots,k$. Test that each slot selects exactly one vertex, that the selected vertices are distinct and that no selected pair is forbidden by $a$. The existence of such a guess with $a\ge z$ is exactly the clique condition. The tests use AND, OR and NOT with polynomially many wires and disjointly indexed occurrences, permitting unbounded fan-in AND and OR initially. Specifically use slot ORs for existence and all pairwise exclusions for uniqueness and distinctness. For each two slots and two distinct assigned vertices exclude their simultaneous selection with the corresponding bit of $a$. Take the conjunction of all tests. Relabelling vertices and pairs preserves this circuit.

We use an elementary tree fact twice. A 2-group acting on a finite nonempty set of $l$ items can act on a rooted binary tree with $O(l)$ leaves containing these items as leaves. Pad to the next power of two with fixed items and conjugate the group image into the Sylow 2-subgroup of permutations given by the complete binary tree. This subgroup has the requisite order since it allows independent swaps at the internal vertices, giving order $2^{2^j-1}$ on $2^j$ leaves, the full 2-part of $(2^j)!$. For a whole orbit of local sets apply the construction to the stabilizer of one representative and transport to the others. Explicitly choose transporters $g_i$ from the representative to each object $i$. An element $g$ acts between trees $i$ and $gi$ by the stabilizer element $g_{gi}^{-1}gg_i$. These actions compose.

Apply this fact to the incoming wires at each unbounded gate and use neutral constant values for the extra leaves. Obtain a fan-in-two verifier with a $G'$-action. Use truth-table clauses for each gate, of size at most three, taking one clause excluding each invalid local pattern. These clauses respect every swap of symmetric inputs. Use unit clauses for constant bits and a final unit clause for the output. Before imposing the last clause the formula is satisfiable for every input and witness choice. Even in case of repeated variables the occurrences have their own labels.

### Variable copies of degree three

For each variable take a binary tree on its literal occurrences with one extra marked occurrence for each $a_e$ enforcing its optional constraint. Use the preceding tree fact with the variable stabilizers, inserting a dummy leaf for an empty list. Replace each node by a six-cycle. Its two parity classes represent truth values. On the cycle use paired ports for parent, first child and second child, one vertex of each parity per port. They can be chosen so that interchanging the two children acts by a reflection fixing the parent port pointwise and preserving both parity classes. In fact the axis through two opposite vertices gives the two parent vertices, while the remaining two vertices of each parity are exchanged. Across a tree edge insert both edges linking opposite truth values at the relevant two ports. At a leaf reserve a free port for its literal or marker. The action on a leaf cycle can always use the identity in the fixed cycle coordinates.

Make a clique for each clause, with one vertex per occurrence linked to the port vertex corresponding to falsity of that occurrence. For each pair $e$ take a marker $q_e$ and an optional edge to the false vertex $p_e$ at the marked leaf of $a_e$. Keep that edge precisely when $z_e=1$. All degrees are at most three. A maximal-size independent set achieving three per cycle, one per clause and all markers must select whole parity classes consistently along each tree. Thus achieving the sum $H$ of these bounds is equivalent to satisfiability with $a\ge z$. Size $H-1$ is always possible by setting every $a_e=1$, evaluating the circuit and dropping just the output clause. This gives the unit gap in the minimum cover size. The construction transports with the group, including on the potential edges.

### Tripartite replacement with endpoint symmetry

Attach a fresh path of length two to each marker to prevent isolated markers when optional edges are absent. This adds one to the minimum cover size per marker. Color markers $Y$ and all other vertices so far $X$. Keep the optional edges. For each fixed edge $\{u,v\}$ remove it and introduce two vertices $x_u,x_v$ of color $Z$ specific to this edge and link $u$ to $x_u$ and $v$ to $x_v$. Join $x_u,x_v$ by two internally disjoint paths of length three, one for each orientation, colored $Z,X,Y,Z$ in that orientation. This replacement is tripartite and equivariant even when the endpoints are interchanged.

Given the selected original vertices, the minimum number of new cover vertices in the gadget is three if either original endpoint was selected and four otherwise. Indeed if neither new end is taken the two internal pairs cost four. Taking one end costs three in total, while taking both costs four. Both ends are forced if neither original endpoint was taken. Consequently the global cover number goes up by exactly three per replaced edge, since paying a unit penalty on any uncovered original edge is equivalent at optimum to adding an endpoint. Degrees remain at most three.

Finally use the edge tensor and two-term concision attachment of [the companion construction](algebra.md). Each potential edge acquires its private basis element in the missing class, each optional edge is weighted by its bit, and the concision attachments use separate new labels for each marker. All labels thus carry the group action, as do the three tensor bases. The rank and concision argument of that construction applies verbatim, with its hypotheses on degree, fixed incidences, colors and disjoint optional edges now verified. This proves the asserted rank gap.

Substitute the fixed entries and $1-\mathrm{edge}_e$ in the circuit. The added input operations have translates in the span of a constant and the edge bits, of dimension at most $1+\binom n2$. Enlarging $r_0$ if needed, this is below the rank threshold of Section 9. Thus a large-rank internal gate occurs already in the original tensor circuit. Equivariance identifies its matrix entries on the two orbits exactly. This concludes the proof.

**Overhead and scope.** The verifier uses $O(k^2 n^2)$ gates and wire occurrences before conversion, by counting ordered choices of two slots and two vertices. The next-power-of-two padding at any fan-in or occurrence list increases its positive length by less than a factor of two. The binary trees add only linearly many nodes in the total list length. Transport along an orbit uses one tree at each actual gate or variable, with no replication by the order of the group. The truth-table clauses per binary gate, cycle and port gadgets per tree node, marker attachments, edge replacements, private edge coordinates and final attachments all have bounded size per item. Thus each basis size and the potential support size are $O(k^2 n^2)$, and even the full ambient array has polynomial length. No assertion about computing group transporters is needed for this nonuniform lower bound.

The large-rank gate is not by itself a large circuit. The upper bound on rank by the number of gates uses the span hypothesis. In particular Theorem 6 is not an unconditional superpolynomial lower bound on the size of arbitrary tensor rank testers.

## 11. Both circuit obstructions occur for a single property in P

**Theorem 7.** There is a total, isomorphism-invariant graph predicate $J(Z,k)$ in deterministic polynomial time which implies a $k$-clique. For every field and all sufficiently large $r=\min(k,n-k)$, the following apply both to $J$ and to CLIQUE.

1. Every circuit as in Theorem 1 has a gate with relabelling rank $\exp(\Omega(r\log(n/r)))$ or larger on a single common negative orbit, even for the class-two groups in Section 9. In particular the two problems have the same exponential lower bound under the gate-span closure assumption.
2. For every division-free arithmetic circuit of size $s$ agreeing on Boolean graphs, its formal output $C$ satisfies
$$
 (s+1)\max(1,R(C))^{\log_2 3}\ \ge\
 \exp\!\left(c'\frac{(\log r)^2}{(\log\log r)^2}\right)
$$
for a field-dependent positive constant $c'$ and sufficiently large $r$, using the external Hamiltonian-cycle bound stated in [the algebraic note, Section 4](algebra.md). Here $R$ is the partial interpolation dimension in the edge variables. In particular this applies to the usual arithmetic translation of a fan-in-two Boolean circuit.

The first assertion is independent of the external bound. The second uses a different restriction of the **same decision function**. The argument does not assert that a gate of high relabelling rank has high interpolation dimension.

### Recognizing both charge families

Include in $J$ the test from Section 6. To cover characteristic two, add the following version for $q=3$. After the same removals use closed neighborhoods in the complement of the residual graph, requiring coincidence or at least thirteen common members to define an equivalence relation with classes of size nine. Require independent classes and the same lower bound on the number of classes plus removed universal vertices. On the examples from Section 2 a pair in one block has intersection size at least $9+3\cdot3=18$, since each adjacent block leaves at least three common inconsistent assignments. A pair in adjacent blocks has at most twelve common members by bipartiteness, six in each block. In different nonadjacent blocks there are at most three common neighboring blocks and at most four assignments per common neighbor inconsistent with both specified coordinates.

Between two classes declare interaction when adjacency is not complete. Require each class to interact with exactly three others. Each interaction must split each of its two classes into three triples according to identical neighbor sets on the other side, with adjacency matching the triples bijectively. Within each class require the three resulting partitions to meet pairwise in singletons between any two parts of distinct partitions. Require that there be a bijection to $\mathbb F_3^2$ in which the parts in each partition are the level sets of a nonzero linear functional. This is a constant-size check. Any two such coordinate choices differ by an affine automorphism. Indeed label two fixed partitions by their functional values. They give independent coordinates and any renumbering of three values is affine. Thus every matching between triples imposes an affine equation on the two classes in any allowed coordinates. Accept when the resulting system has a solution. All conditions are invariant and testable in polynomial time. A solution again gives a clique. On the intended examples the three half-edge coordinates supply the required partitions, so the criterion agrees with consistency of the charges. Taking the union of these two tests preserves the clique implication and covers both positive orbits.

### A restriction using each free edge just once

We build a further polynomial-time sufficient condition for a clique. On $h^2$ directed arc bits $X$, take a fixed polynomial-size existential Boolean verifier for a directed Hamiltonian cycle, with the following input convention. It guesses availability bits $a$ and a cycle using only arcs with $a_e=1$. Its only interaction with $X$ is through the additional requirements $a_e\le X_e$. For example the cycle witness is an ordering of all vertices, checked against $a$ at every successor step including the last. Use a fixed polynomial-time constructible width-three CNF for the verifier on its guesses alone, with output required true.

Form a graph with a two-element part for each variable, a part of literal occurrences per clause and a singleton marker part for each arc. Let $H$ be the number of parts and $M$ the number of vertices. Parts are independent. Across parts put all edges except those from a clause occurrence to the value falsifying it. Also make the edge between marker $e$ and the value $a_e=1$ equal to $X_e$. Thus **each bit varies at exactly one edge**. A clique of size $H$ exists exactly when the original arc set contains a directed Hamiltonian cycle. One must choose every marker, one value per variable and a true literal at every clause.

Use a fixed numbering of these $M$ vertices. Add a clique of $k-H$ vertices joined to the whole graph. At vertex $i$ of the original graph attach a private pendant path of $i$ new vertices. Pad to $n$ by isolates. Use only parameters with $k-H\ge3$ and enough vertices. For some fixed integer $D\ge1$, $M=O(h^D)$. Taking $h=\lfloor r^{1/(3D)}\rfloor$ ensures both size conditions for large $r$, since $M^2=o(r)$. The extra paths cannot occur in a $k$-clique, so the equivalence is preserved.

Include the following third test in $J$. Require the graph to have exactly this form with the specified $h$ and the encoded arc set to **be** a single spanning directed cycle. This is polynomial-time and invariant. The core obtained by repeatedly removing vertices of degree below two is precisely the original graph joined to the padding clique. Check that the remainder consists of the prescribed attached paths and isolates with no other edges. Their distinct lengths identify all numbered vertices. The remaining core vertices must form the joined clique. Check all fixed pairs, then read the free edges and test the directed cycle condition. Reject this branch outside the parameter range. This test implies a $k$-clique and so cannot spoil the negative orbits above. It accepts every graph of the prescribed form with a cycle as its entire arc set.

On the layer with exactly $h$ available arcs, both $J$ and CLIQUE therefore agree with the single-cycle bit. Specialize the fixed graph edges in $C$. This cannot increase $R$, since the free variables occupy distinct positions and specialization commutes with interpolation on those positions. Theorem 2 and the layer identity of [the algebraic note](algebra.md) give a formal circuit for $\operatorname{HC}_h$ of size at most
$$
 \operatorname{poly}(h)(s+1)\max(1,R(C))^{\log_2 3}.
$$
This implication holds without an external lower bound. Substituting the indicated bound and $\log h=\Theta(\log r)$ gives assertion 2. This proves Theorem 7.

In particular at $k=\lfloor n/2\rfloor$ the same polynomial-time property forces an exponential internal rank and, under the cited arithmetic bound, superpolynomial output interpolation dimension in every polynomial-size arithmetic realization on Boolean inputs. Thus a proof that these two demands together force large unrestricted circuit size would already fail on $J$.

### Transfer to the tensor test

For the particular equivariant tensor family of Section 10 and $\operatorname{char}F\ne2$, assertion 2 holds for the circuit deciding the lower of the two ranks on that family as well. Each graph bit occupies a single complemented parameter position. Complementing a variable conjugates its Boolean interpolation operator to itself, and setting other tensor entries to constants cannot increase the span dimension on the surviving variables. Thus **the same rank-test circuit** is subject both to Theorem 6 and to the interpolation tradeoff. This last use of a one-position substitution is why a general many-one reduction to rank tests would not suffice.
