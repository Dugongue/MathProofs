# Conditional cancellation for one probability on all observations

Let $A$ be a bounded infinite real set and $K$ compact. For an interval $I$ separated from zero let
$$
 P_I=\{(x,t):t\in I,\ x+tA\subset K\}.
$$
Use closed bounded $I$ of positive length. A family has positive cost if no open sets of arbitrarily small length hit every copy in the family. Let $B\subset\overline A$ be any countable nonempty set of anchors with weights $w_a>0$, $\sum_{a\in B}w_a=1$. Write $Y_a=x+at$, $L=\log|t|$, and $e(z)=\exp(2\pi i z)$.

**Theorem.** If $P_I$ has positive cost $c$, then for every compact interval $J$ containing $I$ in its interior and avoiding zero, there is a probability $\mu$ on $P_J$ such that
$$
   (Y_a)_*\mu\le \frac{4}{c w_a}\,dy\qquad (a\in B)
 \tag{1}
$$
and
$$
 \lim_{|v|\to\infty}
 \sup_{|F|\le1}
 \left|\int F(Y_a)e(vL)\,d\mu\right|=0
 \qquad(a\in B).
 \tag{2}
$$
The supremum allows all bounded Borel tests, depending arbitrarily on frequency. The same conclusions hold with $4$ replaced by any fixed constant greater than one, by reducing the slack in the proof.

Thus to disprove universality it is enough to construct one positive compact host for which such simultaneous laws are impossible on every compact band, for even one prescribed countable anchor list per band. Indeed then every rational band costs zero, and summably small open deletions hit all copies. The condition can be checked on tails or subsets of an infinite pattern if these already give nonuniversality.

Equivalently, (2) says that the Fourier transform in logarithmic scale conditional on an individual observation tends to zero **in mean absolute value**. This is stronger than testing individual linear characters of the observation. It does not assert almost sure pointwise decay for conditional measures. In particular every conditional scale law is atomless for almost every value of its observation, simultaneously in the sense of countably many separate disintegrations.

To see atomlessness, the mean square is bounded by the mean absolute value. Average it over $[-R,R]$ and pass to the limit on two conditionally independent samples of $L$. The normalized exponential integral tends to the indicator of equality. Its integral vanishes, ruling out atoms, and $L$ determines the slope on this band. Also the joint law of $(Y_a,L)$ is Rajchman. For bounded $v$ the densities of the weighted projections vary continuously in $L^1$, giving uniform Riemann–Lebesgue cancellation in the other variable by a finite net. For large $|v|$ use (2).

The weighted marginal method comes from lings520's [Left to Solve note 2892200](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2). Compare [conditional covers](../ErdosSimilarityFibres/ConditionalCover.md) and the finite affine configurations in [the logarithmic Fourier test](LogRajchman.md). The extra step here keeps stability under small deletions while improving a whole family of conditional Fourier estimates.

## 1. Probabilities stable under small deletions

For $D>0$ and a compact band $H$ let $\mathcal M(H,D)$ be the weakly compact convex set of probabilities on $P_H$ with marginal bounds $D/w_a$. Compactness follows since $P_H$ is closed and bounded and one tests the marginal bounds on nonnegative continuous functions. For an open real set $U$, write $\mathcal M_U$ for the part supported on copies missing $U$, again closed.

Call $\mu\in\mathcal M(H,D)$ stable if for each weak neighborhood $V$ of $\mu$ there is $d>0$ such that $\mathcal M_U$ meets $V$ whenever $|U|<d$. Stable probabilities form a closed convex set. For convexity approximate both probabilities with the same deletion, then take the mixture. For closedness use a smaller neighborhood around a nearby stable probability.

We will repeatedly use a compactness observation. If a compact set of candidates $C\subset\mathcal M(H,D)$ meets $\mathcal M_U$ for every sufficiently small deletion, it contains a stable probability. Otherwise cover $C$ by finitely many neighborhoods each of which can be excluded by arbitrarily small deletions. Take the union of one such deletion per neighborhood.

For $D_0>1/c$ there is a stable probability in $\mathcal M(I,D_0)$. Indeed the cost of the family remaining after deleting $U$ is at least $c-|U|>1/D_0$ for sufficiently small $U$. On this family seek the marginal inequalities. If they are impossible, finitely many inequalities using continuous nonnegative test functions on $K$ already fail jointly, by compactness. Convex separation from the lower orthant gives, after incorporating nonnegative multipliers and collecting terms by anchor, functions $f_a\ge0$ at finitely many anchors such that throughout the remaining family
$$
 \sum_a f_a(Y_a)>D_0\sum_a w_a^{-1}\int_K f_a(y)\,dy.
$$
Write $R$ for the right side. Some $f_a(Y_a)>w_a R$. If $R>0$ the union of these superlevel sets in $K$ has length at most $1/D_0$. If $R=0$ the union of the positive sets has length zero. Enlarge to an open set of cost still strictly below the remaining cost. This hits every copy since $a\in\overline A$. The contradiction gives feasibility, then use the compactness observation.

## 2. Improving cancellation while retaining prior estimates

Let $\mu$ be stable in $\mathcal M(H,D)$, $H$ inside the interior of $H'$ and $D'>D$. Take a finite list of anchors, a cutoff $R>0$ and $0<\delta<1$. We can find a stable $\nu\in\mathcal M(H',D')$ such that for every listed anchor and $|F|\le1$,
$$
 \left|(\nu-\mu)(F(Y_a)e(vL))\right|\le\delta
 \quad (|v|\le R),
 \qquad
 \left|\nu(F(Y_a)e(vL))\right|\le\delta
 \quad (|v|\ge S)
 \tag{3}
$$
for some finite $S>R$. It suffices throughout to test continuous $F$ of modulus at most one since they approximate bounded Borel tests in the relevant finite measures.

Take affine maps $h(y)=b+e^d y$, where in this formula $e^d=\exp(d)$ is the positive real exponential. They act by left composition on copy parameters, sending $Y_a$ to $h(Y_a)$ and $L$ to $L+d$. Use small widths $|b|\le r$, $|d|\le w$.

Choose $m$ large, as specified shortly. Choose $r,w>0$ so small that
* the new slopes belong to $H'$ and $e^wD\le D'$,
* each transformed $\mu$ differs from $\mu$ on all the low tests by less than $\delta/2$,
* $m|K\setminus h^{-1}K|$ is less than a prescribed tolerance.

The second assertion follows since the measures $(Y_a)_*(e(vL)\mu)$ have integrable densities by (1) with constant $D$, and the densities range over a compact set in $L^1$ as $v$ ranges over $[-R,R]$. Affine pushforwards act continuously there, uniformly on compact sets, and $e(vd)$ tends uniformly to one. The last assertion follows by $L^1$ continuity applied to $1_K$.

**Uniform tolerance lemma.** For a stable probability the approximation after a small deletion can be made uniformly on this whole family of low tests, including their translates by all these affine maps. To prove it, suppose some positive accuracy fails for arbitrarily small deletions $U_j$, chosen with $|U_j|<2^{-j}$. By stability there are probabilities $\mu_k$ converging weakly to $\mu$ with the same marginal bounds and avoiding $\bigcup_{j\ge n_k}U_j$, where $n_k$ can increase arbitrarily fast. For each of the finitely many anchors use a finite net of $v$ in $[-R,R]$. For these tests the weighted marginal densities of $\mu_k$ converge weakly in $L^2(K)$ to those of $\mu$, since they are uniformly bounded and continuous tests are dense. Take a finite convex combination approximating all these densities in $L^2$ norm, by convex separation in the finite direct sum of Hilbert spaces. The combination still avoids $U_j$ for $j$ beyond all the finitely many $n_k$. The approximation in $L^1$ follows by Cauchy–Schwarz and extends to the full frequency interval by boundedness of $L$. Pushing forward the difference of the densities and multiplying by the constant phase preserves total variation, giving the assertion with the affine maps included. This contradicts the failure for $U_j$.

Use this lemma with accuracy $\delta/2$, and take the prescribed tolerance above to be less than one third of the resulting deletion budget. Thus the choice of widths does not depend on how many individual tests are later imposed.

Take $m$ independent maps with $b,d$ uniform and independent on these intervals. For one high test form
$$
 G(y)=\frac1m\sum_{i=1}^m e(vd_i) F(b_i+\exp(d_i)y).
$$
On $K$ we have
$$
 \mathbb E\int_K|G(y)|\,dy
 \le |K|\left(m^{-1/2}+
 \frac{1}{2\pi w|v|}+\frac{(e^w-1)\sup_K|y|}{r}\right).
$$
Indeed the fluctuation at fixed $y$ is bounded in mean absolute value by $m^{-1/2}$ by variance. In the expectation over a single map first average over $b$. The interval average changes by at most $|(e^d-1)y|/r$ if its center is replaced by $y$, and the constant average then multiplies the interval Fourier transform in $d$. Take $m$ large first, then $r$ small, then $w$ sufficiently small relative to $r$, and finally $S$ large, so the right hand side times $D/w_a$ is below $\delta/2$ for all the listed anchors and $|v|\ge S$. Here $w_a$ always denotes the anchor weight.

Given any finite collection of high tests with nonnegative weights of sum one, choose the maps so that the weighted average of the bounds $(D/w_a)\int_K|G|$ is below $\delta$. Now prescribe a further small open deletion $U$ in the target, with $m e^w |U|$ less than a third of the uniform budget. In the source delete all $K\setminus h_i^{-1}K$ and $h_i^{-1}U$, enlarging slightly to an open deletion within budget. Use the uniform tolerance lemma to obtain an approximating probability $\mu'$ after this deletion.

Average the $m$ pushforwards of $\mu'$. The result belongs to $\mathcal M_U(H',D')$ by the Jacobian bound, and passes all the low tests in (3). Its absolute integral for each high test is at most $(D/w_a)\int_K|G|$, since the common factor $e(vL)$ has modulus one and the source has the marginal bound. It is crucial that this bound holds for a source selected **after** the maps. Thus every convex combination of finitely many high test errors can be made less than $\delta$. Finite minimax on the compact convex set satisfying the low tests (or separation of the convex upper image of the absolute errors) and then compactness give one probability satisfying all tests for this $U$. The compactness observation in Section 1 gives a stable one in the full set satisfying (3).

## 3. Closing all frequency gaps

Take increasing finite anchor lists exhausting $B$, increasing compact bands from $I$ towards $J$ with each in the interior of the next, and increasing bounds from $D_0$ towards a finite $D_* > D_0$. Insert as many intermediate strictly increasing bands and bounds as needed inside each step. A stable probability remains stable on enlargement.

Starting with the probability in Section 1, apply (3) to get a stable probability $\mu_1$ with error at most $\delta_1=1/2$ on list one above some $R_1$. Suppose $\mu_n$ has the high bound $\delta_n=2^{-n}$ above $R_n$ on list $n$. Use (3) repeatedly with the **same** input $\mu_n$, the next larger band and bound, list $n+1$, and error $\delta_{n+1}$. Take $m\ge1/\delta_n$ outputs. The first low cutoff is $R_n$, and each next low cutoff is the previous high cutoff, increasing the latter by at least one beyond the preceding low cutoff. Let $R_{n+1}$ be the last high cutoff and $\mu_{n+1}$ the average of the outputs. This average is stable by convexity.

The new high bound holds above $R_{n+1}$. Below $R_n$ the difference from $\mu_n$ on list $n$ is at most $\delta_{n+1}$. At each intermediate frequency at most one output is in its uncontrolled transition. Earlier outputs satisfy the new high bound, and later ones are within $\delta_{n+1}$ of the old bound on list $n$. Hence the average has error at most $3\delta_n$ on list $n$ there.

Take any weak limit point on $P_J$. The marginal bounds hold with $D_*$. Every transition band $[R_n,R_{n+1}]$ in absolute frequency has error at most $3\delta_n+\sum_{k>n}\delta_k$ for the corresponding anchor list, first for continuous tests and then for bounded Borel tests. This proves (2). Choose $D_*$ arbitrarily above $1/c$ to finish.

The argument supplies one joint law with cancellation against adaptive tests at any single anchor. It does not permit the test to see two distinct exact observations, which together determine the scale.
