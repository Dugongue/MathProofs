# Recovering a contradiction from directions alone

Suppose each world $e$ in a nonempty finite set $E$ asks for a common real vector $x$ satisfying $\|A_e x-t_e\|\le\epsilon l_e$. All spaces are finite-dimensional Euclidean, all $l_e$ and $\epsilon$ positive. Write
$$
 C=\ker[(s_e)_e\mapsto\sum_e A_e^*s_e],\qquad
 g=\dim C,\qquad p(B)=\dim\pi_B C,
$$
where $\pi_B$ retains the coordinates in $B\subseteq E$. Assume $p(\{e\})>0$ for all $e$. Otherwise that constraint cannot be indispensable by the dual formula below.

Recording just the direction of every nonzero $s_e$ loses the relative coefficients. We determine exactly how many dimensions remain unknown after this loss, and when the directions can certify a minimal conflict.

## One integer with three meanings

Set
$$
 h=\min_{\mathcal P}\sum_{B\in\mathcal P}(p(B)-1),
$$
over partitions of $E$ into nonempty parts. Full support means $s_e\ne0$ for every $e$. Generic means outside a proper algebraic subset.

**Theorem.**

1. The largest number of generic homogeneous scalar tests on individual coordinates compatible with some full-support $s\in C$ is $h$, when one can choose how many tests to place at each coordinate. Each test requires a linear functional on the indicated vector $s_e$ to vanish.
2. For a generic $s\in C$, the space of certificates with each coordinate in the recorded line $\mathbb R s_e$ has dimension $g-h$.
3. The face exposed by the labels $t_e=l_e s_e/\|s_e\|$ in the weighted dual ball has dimension $g-h-1$ for generic $s$. Thus $h=g-1$ precisely when some labels make the entire set of worlds a minimal conflict.

## A direct construction

Let $U_e\subseteq C^*$ consist of all functionals on the $e$th coordinate restricted to $C$. The sum over $B$ has dimension $p(B)$. A list of tests with span $L$ admits a full-support solution if and only if $U_e\not\subseteq L$ for every $e$. Indeed, otherwise a coordinate must vanish. In the other direction the coincidences $s_e=0$ are proper subspaces of the common kernel, and a real vector space cannot be a finite union of proper subspaces.

We claim that generic tests with counts $k_e$ work precisely when
$$
 k(B)=\sum_{e\in B}k_e\le p(B)-1\qquad(\varnothing\ne B\subseteq E).
$$
For the proof use the independent representative lemma. From a list of subspaces one can choose one independent vector per entry if every sublist spans at least its size. To prove this, induct on list length. For a proper nonempty tight sublist choose its representatives first and then work modulo their span. The inequalities in the quotient follow by adjoining the tight sublist. In the absence of such a sublist choose any nonzero vector in the first entry and pass to its quotient. Each remaining nonempty sublist had at least one spare dimension. The empty list starts the induction. Existence implies generic independence by a nonzero minor.

Under the displayed strict bounds append one more test in any chosen coordinate. The lemma permits independence, so the original tests generically miss some vector of that coordinate space. Intersect these finitely many open conditions. Conversely, on a minimal violating subset $B$ retain $p(B)$ test slots. All proper subfamilies satisfy the needed inequalities and the full list satisfies equality. Generically these slots therefore span all the coordinate functionals on $B$, precluding full support.

The maximum feasible total is at most $h$ by summing over partitions. At a maximizing vector every coordinate lies in a tight set, or its count could be increased. Two intersecting tight sets have tight union and intersection by submodularity of $p$ and additivity of counts under union and intersection. Here submodularity follows by the dimension formula for the sum of two spaces. Maximal tight sets thus partition $E$, giving equality.

Now take $h$ independent tests from such a profile and a full-support $s$ in their common kernel. The sum $\sum_e(U_e\cap\ker s)$ contains those tests, viewing $s$ as a functional on $C^*$. For **every** full-support $s$, this sum has dimension at most $h$ by grouping the terms along any partition. Each group fits in the kernel of a nonzero functional on a space of dimension $p(B)$. Thus the dimension equals $h$ at our chosen point. It does so generically since the intersections are spanned by the vectors $s(u)v-s(v)u$ for basis elements $u,v$ of each $U_e$, and a nonzero minor stays nonzero on an open set. Their common annihilator consists exactly of the vectors $w\in C$ with $w_e\in\mathbb R s_e$ for every $e$. This proves the second assertion without a differentiability assumption.

By quotient norm duality,
$$
 \min_x\max_e \frac{\|t_e-A_e x\|}{l_e}
 =\max_{w\in C,\ \sum_e l_e\|w_e\|\le1}
 \sum_e\langle w_e,t_e\rangle .
$$
Indeed the right side uses the annihilator of the joint image and the dual of the weighted maximum norm. For the specified labels the maximum is one. Its face consists of the coordinatewise nonnegative multiples of $s$ lying in $C$ with weighted norm one, by equality in Cauchy–Schwarz. This normalization cuts the space from part 2 by a single affine hyperplane on the nonnegative cone. A positive multiple of $s$ satisfies the normalization with all coefficients strictly positive. The face therefore has the asserted dimension.

If $h=g-1$, this face is a singleton of full support. Each proper subsystem has strictly smaller error by compactness and zero extension. Rescale all labels by a common factor just above $\epsilon$ to obtain a minimal conflict. Conversely a minimal conflict forces every dual maximizer to have full support. Take an extreme maximizer $s$. If the space of vectors along the recorded lines has dimension at least two, there is a nonzero perturbation in that space preserving the single normalization equation. Small steps of both signs preserve positivity, contradicting extremality. The universal dimension bound $g-h$ from part 2 and the one-part partition now imply $h=g-1$. $\square$

## The price of determining a generic direction

Give a scalar test on block $e$ cost $c_e\ge0$. Suppose $h=g-1$. A generic list yielding a one-dimensional kernel with full support must have $g-1$ entries. Indeed the count inequalities force independence. Every feasible profile of that total gives a line, and conversely a generic full-support line can be singled out by such a profile of independent tests through it. For the last claim use the independent representative lemma on $U_e\cap\ker s$. For any subset $B$ the dimension of their sum is generically
$$
 h(B)=\min_{\mathcal P\text{ partition of } B}\sum_{J\in\mathcal P}(p(J)-1)
$$
by the same argument restricted to $B$ with $s$ projected to $\pi_B C$. All these generic conditions hold simultaneously, and summing the count inequalities shows $k(B)\le h(B)$.

Order the blocks $e_1,\ldots,e_m$ by increasing cost. Put $B_i=\{e_1,\ldots,e_i\}$ and $h(\varnothing)=0$. The least total cost is
$$
 \sum_{i=1}^m c_{e_i}\big(h(B_i)-h(B_{i-1})\big).
$$
In fact, at a generic $s$ extend a basis successively using vectors from $U_{e_i}\cap\ker s$. The counts give exactly the displayed increments, and every subset obeys its bound by independence. No other feasible profile of total $h$ can put more tests in any prefix. Summation by parts proves optimality. Thus the same data decide existence of an indispensable family, quantify the residual ambiguity when uniqueness fails, and give the minimum price of recovering a generic certificate up to scale when uniqueness holds.
