# Three rounds of frequent contraction values

Let $T:X\times Y\times Z\to k$ be a trilinear form over $k=\mathbb F_q$. Write $N$ for the dense input length. The slice rank is the least $s$ such that
$$
 T(X_0,Y_0,Z_0)=0,\qquad
 \operatorname{codim} X_0+\operatorname{codim}Y_0+\operatorname{codim}Z_0=s.
$$
Indeed intersect the kernels of the linear factors in a slice decomposition. Conversely expand in adapted bases, assigning each surviving monomial to its first complement coordinate.

**Theorem.** In deterministic time polynomial in $N$ and $q^s$, for $s\ge1$, one can construct three successive restrictions with these properties.

* Every comparison carries the restrictions to those of the target, using the same thresholds on both sides.
* At each stage the next subspace in each mode is the common kernel of an explicitly listed set of at most $8q^s$ covectors. Comparisons permute the corresponding lists contragrediently.
* The third restriction is zero whenever the slice rank is at most $s$. No slice decomposition is required as input.

In the same time with ordinary TI queries one can prescribe the entire maps on the quotients by the last subspaces, using a polynomial number of representative tasks for joint determinant recovery. The quotients need not have logarithmic dimension. Their successive spanning lists have polynomial size.

## 1. Values that cannot be rare

In the output $Z^*$ define
$$
 P_T(z)=\Pr_{x\in X,y\in Y}[T(x,y,-)=z]
$$
using independent uniform arguments. Take subspaces $U\subseteq X,V\subseteq Y$ of codimensions $a,b$ such that $T(U,V,-)$ lies in a subspace of dimension $t$ of $Z^*$. For each attained value on this rectangle,
$$
 P_T(z)\ge q^{-a-b-2t}.
$$
Indeed fix an attaining pair $u,v$. At least a fraction $q^{-t}$ of $x\in U$ give the correct output at $v$, by a consistent linear system of rank at most $t$. For each such $x$ at least a fraction $q^{-t}$ of $y\in V$ give that value. Finally pay $q^{-a-b}$ to enter the rectangle.

## 2. Exact transport of a list from approximate counts

For spanning there is a better estimate. The values attained on the rectangle with **global** probability at least $q^{-a-b-t}/4$ span all values on the rectangle. Otherwise choose a linear functional vanishing on their span but nonzero on one of the other values. On the rectangle this gives a nonzero scalar bilinear form. Such a form is nonzero with probability at least $(1-1/q)^2$, by first avoiding its left kernel and then a hyperplane. In the full space that accounts for mass at least $q^{-a-b}/4$ from the rectangle alone. There are at most $q^t$ possible values there, so some value outside the span has global probability at least $q^{-a-b-t}/4$, a contradiction.

Put $\tau=q^{-s}/4$ and $\epsilon=\tau^2/256$. We need an additive $\epsilon$ approximation to every individual probability, without enumerating the output space.

For a space of dimension $n$ take the following multiset of vectors with character bias at most $\delta=\epsilon/2$. For $n=0$ use just zero. Choose an extension $E/k$ of size at least $n/\delta$, of minimal positive degree subject to this bound. For each pair $a,b\in E$ output the vector
$$
 \big(\operatorname{Tr}_{E/k}(a b^i)\big)_{0\le i<n}.
$$
Every nontrivial additive character of $k^n$ is given by a nonzero coefficient vector over $k$ followed by absolute trace and a fixed nontrivial prime-field character. Averaging over $a$ kills that character unless $b$ is a root of the corresponding nonzero polynomial. There are at most $n-1$ such roots. The construction costs polynomial time in $n,q,1/\delta$. Even exhaustive search for an irreducible polynomial and trial division by potential monic factors suffice since $|E|\le q\max(1,n/\delta)$.

Use independent such multisets in the two arguments, evaluating the output at every pair. For any fixed output character, replacing uniform $x$ by the multiset changes the expectation by at most $\delta$ since for each $y$ the character in $x$ is trivial or nontrivial. Replacing $y$ costs at most another $\delta$, even after the first replacement. Fourier inversion of a point indicator is an average of characters times phases. Thus all empirical frequencies $\widehat P(z)$ are within $\epsilon$ of $P_T(z)$ simultaneously, including zero empirical frequencies.

Use a common threshold for the source and target in a given output mode. In $[\tau/2,\tau]$ take a grid of spacing $5\epsilon$ starting at the left endpoint. Delete every grid point within $2\epsilon$ of any empirical value on either side. A contributing value exceeds $\tau/3$, so there are at most $6/\tau$ deletions since each histogram has total mass one and each value deletes at most one point. The grid has more points than this. Take the first survivor $\theta$.

The empirical list above $\theta$ is now **exactly** the list with true probability above $\theta$. Every value with true probability at least $\tau$ is included, even if $\theta=\tau$, since equality to the survivor is impossible. The list has size at most $2/\tau$. All comparisons send the source list to the target list because genuine probabilities transport under changes of bases. The samples need not transport. Reuse these same source lists in the source automorphism calculations.

## 3. Why three rounds suffice

Start with the three full spaces. In each round form the three lists from the current restriction, and simultaneously replace each space by the common kernel of its list. Write $X_i',Y_i',Z_i'$ for the current spaces after round $i$, beginning with $i=0$. All restrictions and lists are transported by induction.

Take a vanishing triple $X_0,Y_0,Z_0$ as in the slice bound, with codimensions $a,b,c$ summing to at most $s$. Call a current argument small if it lies in the corresponding original subspace $X_0,Y_0,Z_0$. Intersecting those subspaces with the current spaces cannot increase their codimensions.

* Initially the form vanishes with three small arguments. On $X_0\times Y_0$ the output annihilates $Z_0$, so its image is contained in a space of dimension $c$. Outputs of frequency at least $q^{-a-b-c}/4\ge\tau$ span the rectangle outputs. Hence after the first restriction the form vanishes with any two small arguments, using all three cyclic choices.
* For round two take $X_1'\cap X_0$ and **all** of $Y_1'$. The output annihilates $Z_1'\cap Z_0$ by the two-small property. The frequency bound for a spanning set is at least $q^{-a-c}/4\ge\tau$. The new restriction vanishes with any one small argument.
* All outputs on $X_2'\times Y_2'$ now annihilate $Z_2'\cap Z_0$. A spanning set has frequencies at least $q^{-c}/4\ge\tau$. The last restriction is zero.

The proof uses the hidden subspaces only for counting. The computer checks the final vanishing directly. An arbitrary input passing that check can use the same subsequent algorithm even without a slice-rank promise.

## 4. Recovering the joint determinants

**Corollary.** Over each fixed finite field the set of simultaneous determinant triples of all comparisons can be computed deterministically with ordinary TI decision queries in $q^{O(s)}\operatorname{poly}(N)$ time, where $s$ is the slice rank of the source. This includes the empty set. In particular the reverse direction of [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) holds as a polynomial-time Turing reduction on inputs of slice rank $O(\log_q N)$.

Use the comparison convention $T'(f_X x,f_Y y,f_Z z)=T(x,y,z)$. One can reject ordinary nonisomorphism at the start. Try bounds $1,2,\ldots$ until the final restriction is zero, using fresh lists at each attempt. The geometric cost is covered by the stated bound. In what follows work only at the successful bound.

In each mode write the flag as $V=V_0\supseteq V_1\supseteq V_2\supseteq V_3$. Include the flag and graded quotients in TI queries via inclusion and quotient arrows. In each graded dual $(V_{i-1}/V_i)^*$ choose a basis from the corresponding source list. This is possible by the common-kernel definition. Prescribe the forward images under the inverse transpose of the graded comparison one basis element at a time. The candidate set for each is the corresponding target list. Only the selected images need to be imposed. Every comparison already respects the full lists by the threshold argument. At the end all graded comparisons are prescribed.

To finish fixing the map on $V/V_3$, take adapted bases with the innermost block $V_2/V_3$ first, then $V_1/V_2$, then $V/V_1$. Choose the target bases to match the now prescribed graded maps, so the quotient comparison is upper unitriangular. Each initial coordinate subspace is therefore carried to its counterpart. Prescribe columns one at a time. For column $j$, prescribe its image modulo the first $j-2$ basis vectors, then modulo the first $j-3$, continuing to the whole image. This starts from the known image modulo the first $j-1$ vectors. Each step has at most $q$ possibilities. A prefix of completed columns and one extra vector in a quotient suffice to impose every condition so far. In source self-comparisons along the identity path use the same adapted bases on both sides.

These are constant-size systems of tensors of order at most three with polynomial dimensions. For instance, an ordered list of covectors is a map to a pinned coordinate space. Pin a space by its first vector and a forward shift. An ordered list of vectors uses a map from a pinned space. The intermediate quotient by an initial subspace uses one more projection. Zero spaces can be omitted. Apply [Chen et al., Theorem 4.1](https://arxiv.org/html/2306.03135v2#S4). All extra data encode maps or marks on the final quotients and their subquotients. They impose no further conditions once the full three quotient comparisons are prescribed.

For clarity, use the following source stabilizer chain. Fix the graded dual basis marks in order along the identity path. At a given step try all candidates for the next image subject to the preceding identity pins. For every feasible candidate complete the graded maps and the quotient maps greedily by the feasibility tests just described. Apply [the pinned quotient lemma](Pinned.md) to each resulting full prescription, retaining one attained determinant triple per candidate. This is the determinant of some actual element sending the next mark to that candidate. Such representatives and the next stabilizer generate the previous stabilizer by coset decomposition.

At the end of the graded chain the residual action on the three quotients is unitriangular. Its image is a group of order a power of the characteristic $p$. Hence fixing those quotients pointwise does not shrink the determinant image. Indeed a sufficiently large power of $p$ kills the quotient action while acting invertibly on the determinant group, or one may use an exponent divisible by that power and congruent to one modulo $q-1$. Apply the pinned quotient lemma with identity quotient maps to get the terminal determinant subgroup. Together with the retained triples it generates the exact source determinant subgroup. One greedy source-to-target completion followed by the same lemma gives a single cross triple translating that subgroup. All operations on determinant triples take place in $(k^\times)^3$. In particular, testing membership of $(1,1,1)$ uses a single common comparison for all modes.

There are at most the sum of the graded basis sizes times $8q^s$ feasible candidates to complete, plus the terminal and cross tasks, using $s\ge1$ as a bound. Each completion uses polynomially many tests in $N$ and $q^s$. This proves the corollary.

## 5. Analytic rank

For a trilinear form the analytic rank is $r=-\log_q P_T(0)$ by character orthogonality. [Moshkovitz and Zhu, Corollary 1.5](https://arxiv.org/pdf/2603.11038#page=3) give
$$
 s\le (3+2/(q-1))r.
$$
Thus the same algorithm takes $q^{O(r)}\operatorname{poly}(N)$ time. In particular it is polynomial when the probability of a zero contraction is inverse polynomial or larger. Neither the analytic rank nor a witness to the slice bound need be computed. See also [Chen and Ye](https://arxiv.org/abs/2611.30721) on partition rank in all orders. For order three every nontrivial bipartition has a singleton side.

The result is a written proof for a restricted family. Large analytic rank is not covered by the polynomial-time conclusion. The counting method alone gives no small spanning lists in that regime.

