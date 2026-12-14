# Optimal separating tables for every tensor order

This note concerns the weight optimization for generic border subrank. Fix $d\ge3$. A table of width $r$ has $d$ rows, integral entries, and zero column sums. Its cost is

$$
 L=\max_{S_i\ne\varnothing}
 \frac{\#\{(j_1,\dots,j_d)\in\prod_i S_i\mid \sum_i w_{i j_i}\le0\}}
 {r^{d-1}\sum_i |S_i|}.
$$

Let $\lambda=\inf L$ over all widths and tables. The construction below restricts attention to ordered tables with one negative and $d-1$ positive entries per column. For each tuple taking distinct columns assume the sign of its sum is that of the entry from the latest column. This holds for weights $-(d-1)B^h,B^h,\dots,B^h$ at column $h$ in any chosen row order, with $B>(d-1)^2$. The special row can depend on $h$ in any manner, including constant or highly biased assignments.

**Theorem.** Every such table satisfies

$$
 L\ge A_d-O_d(1/r),\qquad
 A_d=\max_{1/d\le x\le1}
 \frac{x^d-\frac{d-1}{d}\left(\frac{dx-1}{d-1}\right)^d}{dx}.
$$

The bound is attained up to $O_d(1/r)$ by cycling the special row through the $d$ choices. Hence no choice of the special row, asymmetry of magnitudes or rearrangement of scales improves the leading constant within this class. This theorem alone does not exclude improvements using tables outside the class.

## Lower bound

Replace each ordered column by an interval of length $1/r$ in $[0,1]$. Draw one independent uniform level per row and use the sign of the latest level. This rule differs from the table sign test only when two levels lie in the same column, an event of probability at most $\binom d2/r$. Fractional retention of a column is allowed, since after multiplying through by the denominator the cost inequality is multiaffine in the retained fractions. It suffices to check its vertices, including empty rows for which the inequality is immediate.

The argument even allows an arbitrary measurable probability $p_i(u)$ of row $i$ being special at level $u$, with $\sum_i p_i=1$ and independent draws across rows. Write $q_i=1-p_i$. Fix $2/3\le x\le1$. In each row retain mass $x$ by taking negative entries from the highest levels first and then positive entries from the lowest levels. Let $b_i(u)$ be the retained mass at levels below $u$, and put

$$
 V(u)=\sum_i b_i(u)-u .
$$

At most one row has total negative mass greater than $x$. If there is such a row, its retained entries start at a level $u_0\le1-x$, since the interval above it must contain mass $x$. All other rows have total negative mass at most $1-x$ and retain at least $2x-1\ge1-x$ positive mass from the lowest levels. Thus $V(u_0)\ge0$, and the retained product box has no mass with all levels below $u_0$. If no row has excess negative mass take $u_0=0$.

Above $u_0$, all negatives are retained. Write $a_i(u)$ for the density of retained positive entries there. Almost everywhere

$$
 b_i'=p_i+a_i,\qquad V'=\sum_i a_i\ge0.
$$

Whenever $a_i(u)>0$, that row has retained everything up through $u$. Thus $b_i(u)=u$ and $\sum_{j\ne i} b_j(u)=V(u)$. The mass of tuples with positive latest entry is at most

$$
 \int_{u_0}^1\sum_i a_i(u)\prod_{j\ne i}b_j(u)\,du
 \ \le\int_{u_0}^1 V'(u)\left(\frac{V(u)}{d-1}\right)^{d-1}du
 \ \le\frac{(dx-1)^d}{d(d-1)^{d-1}} .
$$

The middle step is the arithmetic-geometric mean inequality. Subtract this mass from $x^d$, divide by $dx$ and restore the collision error.

For completeness the displayed maximum defining $A_d$ occurs above $2/3$. Put $a=(dx-1)/(d-1)$ and $z=a/x$. The sign of the derivative in $x$ is that of

$$
 1-\frac{d}{d-1}z^{d-1}+\frac{z^d}{d}.
$$

This expression is strictly decreasing on $(0,1)$, positive at zero and negative at one. At $x=2/3$ we have $z=1-1/(2(d-1))$, so $z^{d-1}\le e^{-1/2}<2/3\le(d-1)/d$. This proves the assertion and uniqueness of the maximizer.

## Matching construction

In the continuous model with $p_i=1/d$, each row has the same distribution of signed levels. For any given retained mass the best choice retains negative entries in descending level order then positive entries in ascending order, since moving earlier among these ordered entries cannot change a negative outcome to positive. For these prefix selections the numerator is supermodular as a function of the retained masses. Indeed the indicator that a fixed tuple belongs to the product of prefixes is supermodular, which persists after integration. Subtracting the optimal ratio times the sum of masses preserves supermodularity. The maximum is zero, attained at some nonempty choice by continuity since the ratio tends to zero at the origin. The coordinatewise maximum of any two maximizers also maximizes, by the supermodular inequality. Taking all permutations gives a maximizing choice with equal masses $x$ in every row.

For $x\le1/d$ the numerator is $x^d$. For $x\ge1/d$ the positive entries are retained up to level $a=(dx-1)/(d-1)$. The only positive outcomes retained have latest level at most $a$ and positive latest sign. Their mass is $(d-1)a^d/d$. Thus the optimum is $A_d$.

For width $r$ divisible by $d$, partition the columns into consecutive blocks of $d$, cycling through all special rows within each block. Couple each continuous level to its block and each sign to an appropriate column therein, sampled uniformly conditional on that sign. Each row then selects a uniform column, independently across rows. A discrete retention rule becomes a fractional rule on signed continuous levels. Only collisions of blocks can change the selected sign, with probability at most $d\binom d2/r$. For summed retained mass at least one this bounds the error in the ratio. For smaller summed mass $s$, the ratio is at most $s^{d-1}/d^d\le1/d^d\le A_d$ by the product bound. An incomplete final block for other widths changes the collision estimate by at most $O_d(1/r)$, by including the event any draw lands in it and comparing the remaining complete blocks. In detail, conditional on all draws avoiding the final block the numerator is bounded by the complete-block cost times the sum of conditional retained masses. Multiplication by the probability of avoiding the final block cancels the conditional normalization factor or improves it.

In order three the stationary equation is $2z^3-9z^2+6=0$ with $0<z<1$. Substitution of $x=(3-2z)^{-1}$ gives $A_3^{-1/2}=2.897090124173\ldots$. This value is the optimum in the separated model, with the scope stated in the theorem.
