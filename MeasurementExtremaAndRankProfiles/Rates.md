# The dimension needed for near-optimal quantum colouring

A single finite graph can force **every** computable dimension budget to fall short at **all sufficiently large** block lengths, even when the permitted multiplicative loss tends to infinity almost exponentially. The graph and its complement can do this simultaneously. The distinction between infinitely many and all sufficiently large lengths uses more than noncomputability of the value.

## 1. Precise statement

Write $X^{\vee l}$ for the OR power, in which one adjacent coordinate suffices. Allow any graph $Y_l$ on the same words with
$$
 X^{\circ l}\subseteq Y_l\subseteq X^{\vee l},
$$
where the lexicographic power requires adjacency at the first differing coordinate. Write $\rho=\xi_f(X)$ for complex projective rank. Consider these costs.

* The least number of colours in a projective quantum colouring, a maximally entangled colouring with general measurements, or an entanglement-assisted colouring. We use the zero-error conventions of [Ganz, Definition 3.1](https://hexagonmath.org/2612.13569v1). The resource bounded is local matrix dimension.
* The minimum dimension divided by common rank of a projective representation. Here the resource is the common rank, and the unrestricted cost means the infimum.

**Theorem.** For every finite nonempty $X$ the unrestricted costs have exponential rate $\rho$. For a computable sequence $Y_l$ and any one of these models, the oracles that can give dimension or rank budgets allowing cost at most
$$
 (l+1)^3\rho^l \tag{1}
$$
for all sufficiently large $l$ are exactly those computing $\rho$.

Using [Ganz, Theorem 12.1](https://hexagonmath.org/2612.11018v1), every computably enumerable Turing degree occurs as this least oracle degree. Moreover there is **one** graph for which the following stronger conclusion holds in every model, both for $X$ equal to that graph and for $X$ equal to its complement. For every total computable positive integer budget $b(l)$ and every positive computable rational sequence $\epsilon_l$ tending to zero with a computable modulus, all sufficiently large lengths have bounded-resource cost
$$
 >(\rho+\epsilon_l)^l. \tag{2}
$$
This bound is uniform over every intermediate graph at that length, with no computability restriction on its choice. In particular even the least resource meeting (1) eventually exceeds every total computable function. One may also allow, for example, a factor $\exp(l/\log(l+2))$ above $\rho^l$ by choosing a suitably large effectively vanishing rational $\epsilon_l$.

**Additional model.** With the further preprint input [Grenfell, Theorem 1](https://hexagonmath.org/2701.00550v1), the same graph can be chosen so that (2) holds simultaneously for fitting matrices of $\overline{Y_l}$ over **every** characteristic-zero field, with cost rank divided by block size, budget on block size, and base $\rho=H_f(\overline X;\mathbb C)$. The first paragraph about rates and oracles holds for this model over $\mathbb C$ for every graph. The quantum conclusions alone require no Haemers noncomputability input.

## 2. Exact composition and effective upper estimates

In either the orthogonal or the algebraic model write $d_X(r)$ for the least ambient dimension of rank-$r$ idempotents annihilating each other in both orders on edges of $X$, requiring orthogonal projections in the first model. In the second this is the least fitting rank of $\overline X$ by block rank factorization as in [the finite-rank construction](rank.md). One has
$$
 d_{X\circ Z}(r)=d_X(d_Z(r)). \tag{3}
$$
For orthogonal projections take the span of each fibre and restrict it to dimension $d_Z(r)$. For general idempotents let $S_x$ be the span of the images in the fibre and $N_x$ the sum of neighbouring fibre spans. The fibre maps preserve $S_x$ and kill $S_x\cap N_x$, inducing idempotents on its quotient with unchanged ranks since their images intersect their kernels trivially. Thus $\dim S_x/(S_x\cap N_x)\ge d_Z(r)$. Choose lifts spanning a subspace of that dimension disjoint from $N_x$. It admits a projection killing every neighbouring lift. For the reverse inequality insert a representation of $Z$ in each outer image and compose its maps with the outer projection. This proves (3).

Consequently $d_{Y_l}(r)\ge \rho^l r$, since $d_X(s)\ge\rho s$ for every $s$. Tensoring on the OR power gives equality of the infimum with $\rho^l$. Over characteristic zero the complex infimum applies to every field. Any finite rank factorization satisfies polynomial equations over the rationals and hence has a solution over the algebraic numbers whenever it has one in any characteristic-zero field, by the weak Nullstellensatz. Restricting scalars from a finite number field multiplies rank and block size together, and rational matrices extend to every such field. At a fixed block size the complex minimum is thus a lower bound simultaneously for all fields.

A colouring with $c$ colours in support dimension $d$ gives a projective representation of rank $d$ in dimension $cd$. In the most general model the positive matrices in each row sum to a common full-support state. Take the direct sum of their ranges across colours and restrict to dimension $d$, possible since the ranks sum to at least $d$. Equal-colour ranges at adjacent vertices are orthogonal. Thus $c\ge\rho^l$. Conversely [Ganz, Theorem 1.1](https://hexagonmath.org/2612.13569v1) on the OR power gives a projective quantum colouring with at most
$$
 1+2\lceil l\log_2 |V(X)|\rceil
 \left\lceil \rho^l \log(2|V(X)|^l)\right\rceil
$$
colours, also usable in the other finite-dimensional models. This proves the rate claim.

At fixed matrix sizes all the predicates over the complex numbers reduce to real closed field formulas, including positivity by principal minors. The bounded costs are computable rationals. For the colouring search the classical singleton colouring gives a finite upper bound, and for rank models use distinct coordinate spaces. Therefore a budget as in (1) gives upper bounds converging to $\rho$ with effective error by taking $l$th roots and using $\rho\le |V(X)|$. The finite exceptional cutoff can be hardwired for a Turing reduction. Conversely a $\rho$ oracle can select rational thresholds strictly between $(l+1)^3\rho^l/2$ and $(l+1)^3\rho^l$ and find a sufficient resource by finite-size searches for large $l$. For small lengths output one. The cutoff exists by the explicit colouring estimate and the rank infimum. All these real degrees are c.e. degrees since the strict upper cut is enumerable and for irrational values is equivalent to the real, while rational values are computable.

## 3. Why there can be no exceptional subsequence

Use a standard effective enumeration of machine and input pairs by Cantor pairing on nonnegative indices. Let $K$ denote its halting set. For **every** computable time bound $T(m)$, at every sufficiently large $m$ there is a halting pair of index at most $m$ that runs longer than $T(m)$. Indeed use the fixed machine which on input $j$ waits more than $\max_{a\le(j+1)^2}T(a)$ steps and then halts. For $j=\lfloor\sqrt m\rfloor$ the pair index is $j^2/2+O(j)\le m$ eventually. Other standard effective indexings work by translating finite prefixes with a computable bound.

Suppose a positive upper semicomputable real has the form
$$
 x=A-\sum_{i\in K} a_i
$$
with computable rational $A$ and computable strictly positive rational weights of finite sum. Let $x_s$ subtract the terms with $i\le s$ seen to halt within $s$ steps. For every computable rational upper bound sequence $u_l\ge x$ and every effective null sequence $\epsilon_l$ as above, eventually $u_l>x+\epsilon_l$.

To prove this put $\eta_m=\min_{i\le m} a_i$. Choose computable strictly increasing $N(m)$ with $\epsilon_l<\eta_m/3$ for $l\ge N(m)$. For each $l$ in $[N(m),N(m+1))$ find a stage $s_l$ with $x_{s_l}<u_l+\eta_m/3$. These searches terminate even for equality $u_l=x$. Put $T(m)$ equal to the maximum of these stages. If some $u_l\le x+\epsilon_l$ in this block, then $x_{s_l}-x<\eta_m$. Thus all halting pairs through $m$ have halted within $T(m)$ steps. The preceding paragraph excludes this for all large $m$.

This eventual property persists on adding any upper semicomputable real $y$. Given rational upper bounds $u_l$ for $x+y$, search simultaneous rational upper approximations $x_s,y_s$ until $x_s+y_s<u_l+\epsilon_l$. Apply the property of $x$ to this computable sequence of first summands with tolerance $2\epsilon_l$. The assertion follows. In particular such a sum has degree $\mathbf 0'$ if the weights have an effective tail bound and $x$ computes $K$. Indeed an oracle for the sum computes each summand by the same simultaneous approximation, and any upper semicomputable real is computable from the halting set.

## 4. One graph and both directions

Apply [the calibrated series construction, Eq. (27)](https://hexagonmath.org/pdf/2612.11018v1#page=24) with one set, shifting the indices of $K$ by one. The resulting graph $U$ has projective rank of exactly the form in §3, with $a_i=(1-1/c)c^{-t_{i+1}}$, $c\ge3$ and the $t_j$ computable and strictly increasing. In particular its value computes $K$ by the tail gap. The same formula with an arbitrary c.e. set proves the degree realization claimed in §1. For the additional model take the graph $J$ of [Grenfell, Eq. (1)](https://hexagonmath.org/pdf/2701.00550v1#page=1). Its characteristic-zero fractional Haemers value has that form with $a_i=(1024R)^{-1}(16R)^{-h_i}$, using the specified halting enumeration. This application takes Grenfell's theorem as a preprint input, including the fixed repetition threshold in its proof.

Write $F$ for either projective rank or fractional Haemers on the complement. Both add on complete joins and take maxima on disjoint unions. For the join lower bound take the span of one part and quotient the other by that span as in (3), or use orthogonality. For upper bounds take direct sums on joins and common ambient spaces on unions after equalizing ranks by repetitions. Each $F$ is upper semicomputable by the finite-size tests.

Take $A=U$ in the quantum application alone, or $A=U$ completely joined to $\overline J$ in the simultaneous application. Let $B$ be $A$ joined to a clique of size greater than $|V(A)|$. Let $G$ be $A$ joined to $\overline B$. Then
$$
 F(G)=F(A)+F(\overline B),\qquad
 F(\overline G)=\max(F(\overline A),F(B))=F(B).
$$
Each relevant value has the eventual property of §3.

Finally, under any computable budget take the bounded cost on the **lexicographic** power. This gives a lower bound for every intermediate graph by edge monotonicity, and in the fitting case use complex matrices to bound all characteristic-zero fields. Approximate its $l$th root from above by a rational with error at most $\epsilon_l$. This is a computable upper bound sequence for the base. Section 3 with tolerance $2\epsilon_l$ proves (2). Choosing $\epsilon_l$ of order $1/\sqrt l$ absorbs the polynomial factor in (1).

## 5. Fixed measurement lists

There is also a version with no growing graph. Take the network encoding of [pair-event frequencies](bridge.md) for $U$, with four outcomes. The unrestricted supremum of the minimum vertex frequency is $1/\xi_f(U)$. In dimension at most $D\ge8$, the optimum $p(D)$ is computable by the finite-size tests. If zero, use $|V(U)|+1$ as an upper bound for $\xi_f(U)$, otherwise take $1/p(D)$. Section 3 implies that for every computable budget $D(l)\ge8$, eventually
$$
 p(D(l))<1/(\xi_f(U)+\epsilon_l).
$$
Thus even one fixed finite list of overlap constraints on extremal triples can require dimension eventually exceeding every computable budget for effective precision schedules. This uses exact forbidden pairs. No uniform lower bound for approximate constraint satisfaction is inferred.
