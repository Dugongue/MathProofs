# Infinite compatibility as allocation by rank and deadline

In [Different observation depths](MixedDepths.md) and [Fourier dimension from rank surplus](RankFourier.md), the dimension formulas minimize over a vector of depths. We show what the minima measure. They give exactly the amount of additional information that can be allocated to specified directions while meeting every earlier and later deadline.

This also gives a simultaneous optimization theorem. The available amounts can be attained together along any increasing sequence of observed subspaces and deadlines. The result holds for arbitrary nondecreasing loads, including those outside the probability models of the companion notes. We use the classical greedy theory of polymatroids, as in [Schrijver, Chapter 44](https://page.math.tu-berlin.de/~felsner/Lehre/SemMatS/Literatur/Schrijver-44%3ASubmod%2BPolymat.pdf), giving the argument below.

## 1. A common schedule

Take a finite or countable list of directions $v_i\ne0$ in a finite-dimensional vector space $V$ and nondecreasing real loads $L_i(n)\ge0$ at integer depths $n\ge0$, with $L_i(0)=0$. At step $l=1,2,\ldots$ an independent set of directions can each receive one unit. Fractional time sharing is allowed, meaning a convex combination of the indicator vectors of independent sets. Work on direction $i$ by step $n$ must total at least $L_i(n)$. Work may be advanced before it is needed.

For a finitely supported vector $\mathbf n$ of nonnegative integer depths put
$$
 V_l(\mathbf n)=\operatorname{span}\{v_i:n_i\ge l\},
 \quad H(\mathbf n)=\sum_{l\ge1}\dim V_l(\mathbf n)-\sum_i L_i(n_i).
$$
**Theorem 1.** A common schedule exists exactly when $H(\mathbf n)\ge0$ for every such vector.

Now prescribe finitely or countably many extra jobs $j$. Each has a subspace $P_j\subset V$, a deadline $D_j\ge1$, and a required amount $z_j\ge0$. It may use any directions from a fixed basis of $P_j$, counting the total units over its basis, subject to joint independence with every other allocation in that step. For finite sets $J$ of jobs define
$$
 P_l(J)=\sum_{j\in J: \,D_j\ge l} P_j,\qquad
 h(J)=\inf_{\mathbf n}
 \left\{\sum_l\dim(V_l(\mathbf n)+P_l(J))-\sum_i L_i(n_i)\right\}.
$$
Assume the base loads are feasible. Then **one** schedule meets all demands exactly when
$$
                       \sum_{j\in J}z_j\le h(J)
                 \qquad\text{for all finite }J.
 \tag{1}
$$
In particular the attainable region does not depend on the choice of bases within the extra jobs. Throughout, time sharing for a countable list can use a probability on independent sets.

### Proof

Truncate first to finitely many directions, jobs and steps, with all deadlines in this horizon. Replace each load by increments $L_i(n)-L_i(n-1)$, each a separate job due at $n$ on the line of $v_i$. Meeting deadlines for increments is equivalent to meeting the cumulative loads, by assigning service in order of deadline and discarding excess.

For a set of jobs $T$ define $r_l(T)$ as the dimension of the sum of their subspaces for those due at or after $l$. The attainable service at step $l$ is precisely the nonnegative vectors with sums on $T$ at most $r_l(T)$ for all $T$. Indeed for any linear objective discard nonpositive coefficients, order the rest decreasingly, and accept a maximal independent extension from each successive basis still eligible. After each prefix this realizes exactly its rank. Summation by parts shows that the objective attains the upper bound given by those prefix inequalities. By convex separation this proves the assertion. The same greedy order works simultaneously for every step. Summing the maxima shows that the attainable total service has precisely the inequalities for the rank function $\sum_l r_l$.

For any subset of increment jobs on the same original direction include all earlier increments up to its last deadline. This does not increase the right side of any resulting total service inequality because the direction was already available through that deadline. It can only increase the required amount. The strongest tests thus have exactly the form (1) before taking the infimum, with one cutoff per original direction. Taking no extra jobs gives the first assertion.

For the infinite statement use a binary indicator for each offered basis vector at each step, with distinct labels even for equal directions. Independence at a step is closed in the product topology since violations have finite witnesses. Hence the probability laws on valid schedules form a compact space. All individual deadline tests are closed conditions on expected service in finitely many coordinates. Each finite list of tests is feasible by the finite argument, setting unused indicators to zero. Compactness supplies the common law. This proves the theorem.

## 2. Exact simultaneous optimization

The function $h$ is nonnegative, increasing and submodular, with $h(\varnothing)=0$. For submodularity take near minimizers for two job lists. Use the coordinatewise maximum of their cutoffs for the union and the minimum for the intersection. At every level the union span is the sum of the two original spans, and the intersection span is contained in their intersection. Apply the dimension identity. The total load terms add without change. Let the approximation errors tend to zero.

Thus for any enumeration of the jobs, setting
$$
 z_j=h(\{1,\ldots,j\})-h(\{1,\ldots,j-1\})
$$
meets (1). Indeed the marginal increase can only grow on replacing the preceding prefix by a subset, so summation over any selected indices gives (1). One common schedule attains every prefix optimum. For finite lists this maximizes every objective with nonincreasing nonnegative weights in the given order.

Write $h_P(D)$ for the one-job value with subspace $P$ and deadline $D$. If $P_j\subseteq P_{j+1}$ and $D_j\le D_{j+1}$, the last job subsumes the entire prefix in each rank test. Consequently the same allocation serves cumulative totals $h_{P_j}(D_j)$ along the whole chain. Conversely no allocation of extra work within these successive subspaces by those deadlines can exceed the corresponding totals. One may use a single basis adapted to the flag.

At a fixed deadline the function $P\mapsto h_P(D)$ satisfies
$$
 h_{P+Q}(D)+h_{P\cap Q}(D)\le h_P(D)+h_Q(D)
$$
by exactly the same maximum and minimum argument. Two different projections need not contribute independent capacity.

## 3. Reading off the geometric formulas

For the finite nonempty list in the companion notes, put $d=\dim V$, $r=\dim\operatorname{span}\{v_i\}$. The full-space allowance is
$$
 h_V(D)=(d-r)D+\inf_{n_i\ge D\ \forall i} H(\mathbf n).
$$
Indeed adding all directions through $D$ makes raising each smaller cutoff to $D$ free. For a single listed line, adding it through $D$ makes it free to raise just that cutoff. Therefore
$$
 \min_i h_{\langle v_i\rangle}(D)
 =\inf_{\max_i n_i\ge D} H(\mathbf n)
 =\inf_{P\ne0} h_P(D).
$$
For the last equality, if some cutoff reaches $D$ the desired lower bound is immediate. Otherwise choose a listed index $i$ of **maximal** cutoff $m<D$. On levels through $m$ raising it costs no rank, and on the next $D-m$ levels the added rank one is at most the rank of any nonzero extra job. Loads only increase. This proves the lower bound and equality follows using the listed lines.

In particular, in the random interval model with
$$
 L_i(n)=(\log 2)^{-1}\sum_{\ell_j\ge2^{-n}}|K_i+[0,\ell_j]|,
$$
the projection profile in [Mixed depths, Section 6](MixedDepths.md) is exactly $h_P(D)$ and the Fourier envelope exponent in [Rank Fourier](RankFourier.md) uses the least one-line allowance. These interpretations apply when the base loads are feasible. Under the asymptotic surplus hypothesis in those notes, finitely many small depths can still create negative constraints. For the interpretation one may start charging after a fixed large cutoff, subtracting $L_i(\min(n,n_0))$ from each load. This ensures feasibility and changes all profile values by at most $\sum_i L_i(n_0)$, leaving the limiting slopes unchanged.

The rank identities are deterministic. Passing from a feasible schedule to geometric copies in those applications uses the separate probabilistic estimates and their hypotheses. Feasibility alone is not asserted to guarantee copies in arbitrary measurable hosts.
