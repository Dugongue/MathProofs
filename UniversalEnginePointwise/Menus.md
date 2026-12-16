# How sparse can a fixed linear selection rule be?

The integer arithmetic engine can describe very large search spaces compactly. Can a fixed formula tell us which few possible first summands to try for every target?

**Theorem.** Fix any Boolean combination of linear integer comparisons and congruences with fixed moduli in $n,p$. For even $n$ take all $2\le p\le n-2$ satisfying that rule. If this menu contains a Goldbach representation for every sufficiently large even $n$, then its size is at least $c n$ on **every** sufficiently large even $n$, for some $c>0$ depending on the rule. More precisely, if this lower bound fails then there is an explicit infinite arithmetic progression of even targets where the menu has no successful pair.

The conclusion concerns only the selected candidates. It leaves the unrestricted prime-pair count open. It also leaves open rules with primality tests, growing moduli, nonlinear constraints, or a description changing with scale.

## Dichotomy on a ray

Let $M$ be the least common multiple of all moduli, taking one if absent. Let $L$ be twice $M$ times the least common multiple of the nonzero absolute coefficients of $p$, again using one for an empty list. Write $n=Lt+r$ with $r$ fixed and even. An atom with boundary $a n+b p=c$ and $b\ne0$ can change its comparison truth only at cuts
$$
p=(-aL/b)t+\lfloor(c-ar)/b\rfloor,\qquad
p=(-aL/b)t+\lfloor(c-ar)/b\rfloor+1 .
$$
Using both cuts accommodates equality, either sign of $b$, and strict endpoints. The slopes are multiples of $M$. Add the cuts $2$ and $Lt+r-1$. All atoms independent of $p$ stabilize or are constant on this ray. Once $t$ exceeds twice the largest absolute cut intercept plus $M$, the order is lexicographic on slope and intercept. Distinct slopes then have gaps exceeding $M$. One can discard cuts outside the two endpoints after using them in the threshold calculation.

On any resulting half-open cell $[at+b,ct+d)$ the rule depends only on $p$ modulo $M$, independently of $t$. Testing at most $M$ initial positions at the threshold captures every residue that can occur. A nonempty accepted residue in a widening cell yields at least $(c-a)t/M-O(1)$ accepted positions. Otherwise the menu consists for all large $t$ of a fixed finite list $p=a_i t+b_i$ on this ray. Performing the test on the finitely many even residues gives the claimed uniform linear lower bound if every ray widens.

## Constructing misses

On a bounded ray choose the first summand if its slope is positive, and the complementary summand otherwise. Each chosen affine function $f_i$ has positive integer slope. At the certified threshold $T$, set $d_i=f_i(T)\ge2$ and $P=\operatorname{lcm}_i d_i$. On $t=T+Pk$ for $k\ge1$, each $f_i(t)$ is strictly larger than $d_i$ and divisible by it. Thus all listed pairs fail simultaneously. An empty menu uses $P=1$.

For the rule $p=3$ or $2p=n$ the implementation on residue zero returns $n=3000+2960k$ for $k\ge0$. In fact $n-3=37(81+80k)$ and $n/2=20(75+74k)$. This certificate requires no assumption about prime distribution.

The code tests one specified even offset at a time. A negative answer is already a progression of misses. A positive answer means linear growth on that ray alone. Even linear growth on every ray would still leave the primality question. Computing all rays can be expensive when the least common multiple is large.

The proof also applies to the quantifier-free output of integer quantifier elimination whenever the resulting two-variable formula is supplied. The menu interface itself accepts only the indicated quantifier-free fragment. In a different direction, any fixed finite collection of rational polynomial candidate functions can be defeated on a progression. On a ray clearing coefficient denominators, nonintegral candidates stay nonintegral. For each integral pair choose a nonconstant member, possible since the sum is nonconstant. Eventually this member is either negative or strictly increasing above one. In the latter case use its value at a common large threshold as divisor and repeat the same construction, using preservation of congruences by integer polynomials.
