# Finite auxiliaries for algebraic optima and simultaneous channel responses

For a finite simple graph $G$ let $\Theta(G)$ be its Shannon capacity. Write $+$ for disjoint union, juxtaposition for strong product, $\vee$ for complete join, $E_j$ for an edgeless graph of order $j$, and $K_j$ for a clique. An auxiliary is an ordinary finite graph.

Let $F=(F_1,\ldots,F_m)$ map $[0,1]^d$ into $[0,1]^m$. Each coordinate is an expression built from the inputs and rational constants by addition, subtraction, multiplication, minimum and maximum. Fix any $s\ge1$.

**Theorem.** There is a graph $Y$ with $m$ distinguished disjoint edges. Let $Y_S$ delete exactly those with indices in $S$, and define

$$
 d_S(W)=\Theta(W+Y_S)-\Theta(W+Y).
$$

The same graph and edge list work for all of the following.

* For each finite $W$ there is a **single** $t\in[0,1]^d$ with $0\le d_S(W)\le\sum_{i\in S} F_i(t)$ for every $S$.
* For each real algebraic tuple $t$ in the cube there is a **single finite** $W_t$ attaining all these bounds simultaneously. Both individual capacities in each difference are given by algebraic expressions in the proof.
* For each nonempty graph $A$ on at most $s$ vertices and every $j\ge1$, the graphs $A Y_S^j$ have the same collections of maximum independent sets for all $S$. The capacities of $A Y_S^j$ and of $A+Y_S^j$ are likewise independent of $S$.

In particular, in the scalar case

$$
 \max_{W\ {\rm finite}}d_{\{1\}}(W)=\max_{[0,1]^d} F_1
$$

with attainment even when every maximizing input is irrational. The construction below can choose different channel graphs from those in [Exact polynomial optimization by one channel edge](polynomial-edge.md). A limiting supremum for a given pair alone would not imply finite attainment for that pair.

## An exact box of reciprocal evaluations

Use [Zuiddam's graph spectrum duality](https://arxiv.org/abs/1807.00169). Each spectral point $\phi$ is normalized, additive and multiplicative in the indicated operations, and monotone under maps preserving distinct nonadjacent pairs. The minimum evaluation is capacity. We can always minimize at a point minimal in the coordinate order by minimizing a positive summable combination of normalized evaluations on the compact lower set of a minimizer. On these minimal points joins evaluate as maxima, by the packing argument in [MinimalJoin.md](MinimalJoin.md).

Take $k=d+1$. Apply [Ganz, Universal inequalities for zero-error codes, Shannon capacity and field bounds, Theorem 10.3](https://hexagonmath.org/pdf/2612.03090v1) to the rational polytope

$$
 \{(u,-u):u\in[-1,1]^k\}.
$$

This gives graph pairs $G_i,H_i$ and an integer $R>1$ such that every tuple

$$
 \big(b_i,R^2/b_i\big)_{i=1}^k,\qquad R/2\le b_i\le2R,                \tag{1}
$$

occurs as their simultaneous evaluations. We use also the upper-set inclusion (8.6) in the proof there. It says that **every** evaluation tuple dominates some tuple in (1). Indeed in the construction the vertex rows of the polytope have an extra coordinate equal to minus the row sum, here zero. The product capacity formula in Theorem 8.1 bounds every nonnegative integral linear combination of the base-two logarithms of the normalized evaluations below by its minimum on the polytope of rows. By scaling and continuity this holds for nonnegative real coefficients. Separation gives membership in the convex hull plus the positive orthant, since a lower separating functional must be nonnegative on that orthant. Drop the extra coordinate. Each tuple in (1) occurs even at a minimal point, by passing to a lower minimal point and using the fixed pair products. This also shows why simply prescribing evaluation ranges separately would be inadequate.

Consequently the capacity of any expression in these graphs using sums, products, joins and nonempty edgeless or complete graphs is the minimum of its ordinary positive expression on (1), interpreting joins as maxima. Indeed this expression is coordinatewise nondecreasing and all tuples (1) occur at minimal points.

## Forcing algebraic tuples by a finite graph

Fix $z_i\in[R/2,2R]$ real algebraic. For one coordinate $z$ choose an integer polynomial with simple root $z$, and split it as $P-Q$ with both polynomials having nonnegative integral coefficients. Both are nonzero because $z>0$. For $x=\log b$ the two convex functions

$$
 \log P(e^x),\qquad \log Q(e^x)
$$

coincide at $\xi=\log z$ and have distinct derivatives there. Convexity follows since the second derivative is the variance of the exponent under the normalized monomial weights. The derivative difference is $z(P'-Q')(z)/P(z)\ne0$. Let $l<r$ denote the two derivatives in increasing order, both nonnegative. Choose positive integers $a,h$ with $l<h/a<r$. The function

$$
 a\max\big(\log P(e^x),\log Q(e^x)\big)-hx
$$

exceeds its value at $\xi$ by at least $\eta|x-\xi|$ with $\eta=\min(h-al,ar-h)>0$. Use the lower-slope tangent to the left and the higher-slope tangent to the right. Other positive roots of the original polynomial do not affect this bound.

For coordinate $i$ form the graph

$$
 T_i=(P_i(G_i)\vee Q_i(G_i))^{a_i}H_i^{h_i}.
$$

An integer polynomial with nonnegative coefficients here denotes the corresponding disjoint sum of powers with singleton for the zeroth power. Put $T=\prod_iT_i$. On (1) the logarithm of its expression differs from the sum of the preceding functions only by a constant. Denote the expression by $T(b)$ as well. With $\eta_*=\min_i\eta_i$ we obtain

$$
 T(b)-T(z)\ \ge\ \eta_*\,\|\log b-\log z\|_\infty,
$$

using $T(z)\ge1$ and $e^w\ge1+w$. The logarithms here are natural.

Given any fixed finite list of graph expressions $L_j$ of the preceding kind, write $L_j(b)$ for their evaluations on (1). They are Lipschitz in the log coordinates on this compact box. An explicit common bound $B$ follows by starting with value and derivative bounds $2R$ for each input, then using sums, the product rule and the maximum of bounds for maxima. Choose an integer $M>B/\eta_*$. With $W_z$ the sum of $M$ copies of $T$ we have simultaneously

$$
 \Theta(W_z+L_j)=M T(z)+L_j(z).                                      \tag{2}
$$

This uses only the box formula, and every quantity on the right is algebraic. In particular the choice of auxiliary needs no prior capacity evaluations. The strict derivative inequalities and a sufficiently large $M$ can be certified using algebraic numbers alone.

## One common base graph

On minimal spectral points set $b_i=\phi(G_i)$, let $t_i$ for $i\le d$ be $b_i-R$ clipped to $[0,1]$, and let $v$ be $b_k-R$ clipped in the same way. Choose a common positive integer $D$ such that all $D F_i$ have expressions with integer constants, by clearing positive denominators successively through the expression trees. Put

$$
 p_i=\max(0,\ v D F_i(t)-|Dv-1|).
$$

Then $0\le p_i\le F_i(t)$, with equality to $F_i(t)$ at $v=1/D$. For $Dv\le1$ the upper bound follows from the first term alone, and for $Dv\ge1$ it uses $F_i\le1$. The $p_i$ vanish when $b_k\le R$.

All $p_i$ are differences of two graph evaluations $U_i,V_i$ on minimal points. Constants and inputs admit such representations by adding a singleton to both sides as needed. Sums, negatives and products follow by expansion, and for maximum use

$$
 \max(A-B,C-E)=\max(A+E,C+B)-(B+E).
$$

The inner maximum is realized by a join. Negation gives minimum. Thus no negative coefficient is required in the final graph expressions.

Use disjoint copies of the graphs

$$
 J_i=(U_i+K_2)\vee(V_i+E_2)
$$

and distinguish the edge of the displayed $K_2$. Its deletion increases the minimal spectral evaluation by exactly $p_i$, because $0\le p_i\le1$. Write $J=\sum_i J_i$ and let

$$
 Y=E_N\vee (G_k^l+J).
$$

Choose $l,N$ positive integers with

$$
 s\left\lceil(R/2)^l+|V(J)|\right\rceil<N,\qquad R^l>(s+1)N .
$$

These inequalities are possible by exponential separation. Wherever any $p_i>0$ we have $b_k>R$, so the outer join always selects its second side. Elsewhere the loss is zero. Consequently $\phi(Y_S)-\phi(Y)=\sum_{i\in S}p_i$ at every minimal point. A single minimal point attaining $\Theta(W+Y)$ proves all the upper bounds simultaneously for any auxiliary, and monotonicity gives the lower bounds.

For an algebraic tuple $t$, set $z_i=R+t_i$ for $i\le d$ and $z_k=R+1/D$. Apply (2) to all the $Y_S$, including $Y$. The desired equalities follow by subtraction.

## Bounded observations and exact feasibility

At a minimal point realizing $b_k=R/2$ the inner graph after any deletions evaluates to at most $\lceil(R/2)^l+|V(J)|\rceil<N/s$. Wherever two responses differ, the values of all the $Y_S$ exceed $(s+1)N$. Thus no such point can minimize either capacity involving the bounded $A$ in the theorem. The exact code conclusion follows by the blank-position argument in the final section of [the one-edge proof](polynomial-edge.md), which uses only the common outer $E_N$ and the uniform inner bound. Every maximum code uses solely the outer edgeless part in every channel position.

Finally the maximum of a continuous rational expression of the stated kind on the cube occurs at a real algebraic tuple. Existence of an input dominating every input is a first-order sentence over the rationals in the language of ordered fields, true over the reals by compactness and hence over the real algebraic numbers by real closed field transfer. A witness there also dominates every real input by the same transfer with parameters. See [Basu's survey on real algebraic geometry](https://www.math.purdue.edu/~sbasu/raag_survey2011.pdf) for quantifier elimination background.

More generally, let $f_1,\ldots,f_m$ be rational polynomials and use $F_i=\max(0,1-|f_i|)$. The equations $f_i=0$ have a common real solution in the cube exactly when **one finite auxiliary** gives gain one for every single-edge deletion. In one direction use real closed field transfer and the simultaneous construction. In the other direction all gains share the same upper-bounding input, forcing every equation there. By replacing the list with the single function $\max(0,1-\sum f_i^2)$ even one edge suffices. The theorem places no polynomial bound on the graph orders.
