# Two copies of a single spectrum

Take the motion model and the one linear fluid preparation in [the relaxation theorem](Motion.md). Use one fixed unit direction for every mode. There is a fixed computably compact perfect set $K$ of rates such that each of $K$ and $\lambda K$ separately permits recovery of the entire trajectory law for every positive scale $\lambda$. But whether **their union** does so has the following sharp complexity.

* As a condition on a real scale in $(2,3)$ it is a complete $G_\delta$ condition under continuous reductions from Cantor space.
* For a uniformly computable sequence of scales, it can be $\Pi^0_2$-complete. One choice uses the primitive pairing question for a single smooth rational affine cubic.
* Given a finite graph $G$, put $\lambda=\xi_f(G)-\Theta(\overline G)$. For this scale the question is $\Pi^0_3$-complete, even with the complementary capacity supplied as a known integer equal to the clique number. The same holds with each of the three sparse restrictions of [the rank theorem](Ranks.md).

In the last claim the hardness examples have $2<\lambda<3$. For a total decision problem require also that the scale belong to that interval. Neither the spectrum nor the preparation changes with the graph.

For any prescribed $m\ge3$ one can build the example so that throughout the reductions **every set of fewer than $m$ distinct rates works**. Whenever recovery fails in the reductions, exactly $m$ rates already suffice to exhibit different laws with identical distributions of position at every time, at one nonzero input and one clock, with nonnegative amplitude measures. Recovery here has the bounds and precise meaning of Theorem 1 of the relaxation theorem, including identification off zero input from any sequence of positive sample times tending to zero.

## 1. Construction

Write $C=\{0,1\}^{\mathbb N}$. Use a strictly increasing continuous embedding $u\mapsto\lambda(u)$ of lexicographically ordered $C$ into $(2,3)$. Also use continuous injections

$$
u\mapsto R_{n,j}(u),\qquad n\ge0,\quad 0\le j\le m-1,
$$

into $(1,1+2^{-n-4})$. Choose these maps with disjoint images so that **all** their values together are algebraically independent over the rationals.

Here are effective details. Start the scale construction with a rational compact interval in $(2,3)$. Introduce the finitely many new rate intervals at each stage $n$ disjointly near one and below all previous intervals. At each stage split every current interval into two disjoint rational compact subintervals with nonempty interiors in increasing order, with diameters at most $2^{-n}$. Require the first $n$ members of an enumeration of nonzero integral polynomials in all finite arities to stay nonzero for every placement of their variables in distinct child intervals. This is possible since each excluded condition on the centers is a proper algebraic set. Rational centers and sufficiently small rational boxes with the exclusions certified by interval bounds can be selected effectively by exhaustion. Following binary paths gives the maps, with uniform effective bounds on oscillation on sufficiently long cylinders. Distinct values in any finite list eventually occupy distinct intervals. This proves the asserted independence.

For $u\in C$ put

$$
d_n(u)=
\begin{cases}
2^{-k-1} & k\text{ least with }u(n+k)=1,\\
0 & \text{no such }k .
\end{cases}
$$

This is a computable continuous function with rational values. With $c_n=2^{-n-6}/m$ set

$$
S_n(u)=R_{n,0}(u)
+c_n\lambda(u)\sum_{j=1}^{m-2}R_{n,j}(u)
+c_n d_n(u) R_{n,m-1}(u).
$$

Use the spectrum

$$
K=\{1\}\cup
\bigcup_{n\ge0}\left(S_n(C)\cup\bigcup_{j=0}^{m-2} R_{n,j}(C)\right).
$$

The last variable $R_{n,m-1}$ is deliberately reserved and never included individually. Each $S_n$ is injective by the distinct $R_{n,0}$ terms. The images are compact perfect sets converging uniformly to the singleton at one, with distance to one bounded by $2^{-n-2}$. Thus $K$ is compact and perfect. It is computably compact, meaning that finite rational approximations in Hausdorff distance to any prescribed accuracy are uniformly available. Indeed the tail is controlled by the stated bound, and on each of the finitely many remaining Cantor images one can use sufficiently long binary cylinders.

## 2. Where the first dependence occurs

Fix $v\in C$ and write $L=\lambda(v)$. Treat a finite rational relation among elements of $K$ and $LK$ as a polynomial identity in the independent numbers above. All coefficients $c_n,d_n(u)$ used in it are rational. Work with separate formal entries before identifying any repeated values.

First every coefficient of $LS_n(u)$ vanishes by the monomial $L\lambda(u)R_{n,1}(u)$, including the square when $u=v$. Then every coefficient of $S_n(u)$ for $u\ne v$ vanishes by $\lambda(u)R_{n,1}(u)$. At $u=v$ a nonzero $d_n(v)$ forces the coefficient of $S_n(v)$ to vanish by the reserved variable. The remaining ordinary entries and their multiples by $L$ have distinct monomials, including $1,L$. Thus a basis of the relations consists exactly of

$$
S_n(v)-R_{n,0}(v)-c_n\sum_{j=1}^{m-2} L R_{n,j}(v)=0
\quad\text{for }d_n(v)=0 .
$$

These relations have disjoint supports of size $m$, so no two formal entries coincide. In particular $K$ alone is rationally independent. Every nonzero scaling preserves that property.

By the relaxation theorem, recovery for $K\cup\lambda(v)K$ is equivalent to infinitely many ones in $v$. In the contrary case use the displayed relation and the smooth density construction of §6 of that theorem on just those $m$ modes. This proves the exact size assertion.

## 3. Upper bounds and continuous hardness

For each finite length, each assignment of the entries to the two copies, each nonzero integral coefficient vector and each positive integer $q$, test for a relation whose distinct entries are separated by at least $1/q$. To do this, minimize on the appropriate power of $K$ the sum of the absolute linear form and all penalties

$$
\max(0,1/q-|a_i-a_j|),\qquad i<j ,
$$

where each $a_i$ is its chosen base rate or its scaled value. The minimum is continuous and computable in the scale on $[2,3]$ with an explicit Lipschitz bound, by finite Hausdorff approximation. Failure is the countable union of the zero sets. Thus success is effectively $G_\delta$ on $(2,3)$.

Infinitely many ones is a complete $G_\delta$ condition. For any countable intersection of open sets in Cantor space, output a one at stage $s$ if the length of the initial segment of the first $s$ requirements certified by the length-$s$ cylinder has increased. Here certification means containment of that cylinder in the relevant open set. This map is continuous and gives infinitely many ones exactly on the intersection. Composing with $\lambda$ proves the continuous assertion.

On a uniformly computable sequence of scales, positivity of each minimum is enumerable, so the test is $\Pi^0_2$. For a uniformly right-c.e. scale in $[2,3]$, positivity can be tested by requiring a positive rational margin eventually at all stages of the decreasing approximation, with the minimum evaluated to error tending effectively to zero. This gives a $\Sigma^0_2$ condition per minimum and hence $\Pi^0_3$ for all of them. More generally a convergent computable rational sequence suffices by the same argument. Requiring the limit to belong to $(2,3)$ also costs at most $\Sigma^0_2$. One may clip the sequence to $[2,3]$ when evaluating the minima. The graph gap has just such a decreasing approximation by [Every upper semicomputable nonnegative real is an exact gap, §1](Gaps.md).

## 4. A fixed cubic and computable scales

Take the fixed smooth rational affine cubic of [One cubic, one unipotent orbit and an undecidable primitive pairing](../EverywhereLocal/OneCubic.md) for the enumerable set of pairs $(e,j)$ such that machine $e$ halts on input $j$, using a fixed effective pairing of the indices. At the paired parameter ask for a rational Hodge subobject with pairing ideal the full integer ring. By §§1–3 of that theorem this is equivalent to the indicated halt. Its witnesses can be enumerated by rational points in the specified projective coordinates, testing the primitive integral vector as there. A witness after inverting two and another after inverting three are always available.

For each $e$ define $v_e$ by successive finite height bounds in this fixed projective presentation. At stage $s$ let $l_s$ be the largest $l\le s$ for which each $j<l$ has a primitive witness of height at most $s$ at the paired parameter, using maximum absolute primitive projective coordinate as height. Output one when $l_s$ increases, starting from zero. The scale $\lambda(v_e)$ is uniformly computable because each bounded test is finite and the embedding is effective. There are infinitely many ones exactly when all the integral pairing tests succeed. This is totality of the machine, a $\Pi^0_2$-complete condition since any predicate $\forall j\,\exists k\,P(e,j,k)$ with decidable $P$ asks for totality of the search for $k$. Thus one scale per machine suffices, although the two localized pairing tests would always predict success.

## 5. A finite graph as scale parameter

Take a uniformly enumerable family $W_i$ for which cofiniteness is $\Sigma^0_3$-complete, as constructed in [the rank theorem, §6](Ranks.md). Set

$$
v_i(n)=\mathbf 1_{\{n\notin W_i\}}.
$$

The scale $\lambda(v_i)$ is uniformly right-c.e. Indeed use the sequence of complements of the finite enumeration stages. They decrease lexicographically, the embedding is increasing, and the values converge by continuity. Take successive minima of rational upper approximations with errors tending to zero.

By [the gap realization, §2](Gaps.md) a computable family of finite graphs has precisely these gaps, with all four rank models agreeing and with the indicated integer complementary capacity. By §2 here recovery holds exactly when $W_i$ has infinite complement. This proves the $\Pi^0_3$ lower bound. Together with §3 it gives completeness, although both individual spectra always suffice and every collection of fewer than $m$ distinct modes in the reduction still suffices.
