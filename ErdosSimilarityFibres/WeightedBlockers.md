# Finite open blockers with a sharp weight at infinity

The finite-blocker test in [Left to Solve, Erdős 120, R3.H2](https://lefttosolve.com/p/Erdos120.erdos_120.R3.H2) quantifies over an entire box of affine parameters. For unbounded patterns this is stronger than avoiding copies in a fixed interval. The counterexample using the nonnegative integers was recorded by theopavlove in the public review of that step, issue 236514 and notes 2102752 and 2103505 on that step. We give an exact repair that keeps the same parameter boxes and allows unbounded patterns. It includes weights of infinite total mass.

For a finite-valued nonincreasing $w:[0,\infty)\to(0,\infty)$ with $w=1$ on $[0,1]$, put
$$
 \nu_w(B)=\int_B w(|z|)\,dz.
$$
Say $A\subseteq\mathbb R$ passes the weighted test if for $m=1,2,\ldots$ there are open sets $U_m$ and finite sets $F_m\subseteq A$ with
$$
 \sum_m\nu_w(U_m)<1,\qquad
 (b+sF_m)\cap U_m\ne\varnothing
 \quad (1/m\le|s|\le m,\ |b|\le m).
$$
The index zero in the original formulation has an empty parameter range and can take the empty set.

**Theorem.**

1. Passing implies failure of measure universality. For every bounded $A$ the converse holds, independently of the weight.
2. All unbounded $A$ pass if and only if $R w(R)\to0$ as $R\to\infty$.
3. For each fixed $\gamma\ge1$, the pattern $\{n^\gamma:n=1,2,\ldots\}$ passes if and only if
$$
 \liminf_{R\to\infty} R^{1-1/\gamma}w(R)=0.
$$

In particular $w(R)=1/(R(1+\log R))$ for $R\ge1$, extended by one below 1, gives an exact test for nonuniversality for **every** pattern, despite $\nu_w(\mathbb R)=\infty$. Replacing this tail by $1/R$ does not work for all patterns. For power weights $w(R)=R^{-\beta}$ above one the exponent in part 3 is a strict threshold, $\beta>1-1/\gamma$.

## The parameter boxes

Passing with budget one implies passing with arbitrarily small budget. For any fixed box, the blockers for all larger boxes work, and their costs tend to zero. Select one for each box with any prescribed positive summable bounds. Conversely, arbitrarily cheap blocking in every box suffices.

A passing pattern is avoided by the compact positive-measure set $[0,1]\setminus\bigcup_m U_m$, since every nonconstant affine map belongs to some box and $w=1$ there on the unit interval. For contrast, in the original unweighted test take $A$ to be the nonnegative integers and $m=s=1$. As $b$ ranges over $[0,1)$, the preimages of $U_1$ under $b\mapsto b+x$ for $x\in F_1$ cover this interval. Their measures within it sum to at most $|U_1|$ because the intervals $[x,x+1)$ are disjoint. Thus $|U_1|\ge1$, although every unbounded pattern is avoided by any bounded set.

Now suppose $A$ is bounded and some measurable set of positive measure contains no nonconstant affine copy. By choosing intervals around a density point, taking compact subsets and normalizing affinely, we obtain compact avoiding subsets of arbitrarily high relative measure in any fixed nondegenerate bounded interval. For a given parameter box choose such an interval containing every $b+sA$ in its interior. Remove its compact avoiding subset from the interior to get an open set of arbitrarily small Lebesgue measure meeting every copy in the box. The open tests $b+sx\in U_m$, indexed by $x\in A$, cover the compact parameter box, so finitely many suffice. Since $w\le1$ this proves part 1.

## Uniformity over unbounded patterns

If $R w(R)\to0$, take any $x\in A$ with $R=|x|$ arbitrarily large. In a fixed box, all $b+sx$ have absolute value between $R/(2m)$ and $2mR$ for large $R$. Take as blocker the open shell $R/(3m)<|z|<3mR$. Its cost is at most $6mR w(R/(3m))\to0$, and one point suffices.

If the limit condition fails, choose $R_i\to\infty$ with $R_i w(R_i)\ge c>0$, $R_1>10$ and $R_{i+1}>4R_i$. Use $A=\{R_i/2:i\ge1\}$. A blocker $U$ for the second box must hit a point $sR_i/2$ for each $1\le s\le2$, by setting $b=0$. Integration in $s$ gives
$$
 1\le \sum_i \frac{2}{R_i}|U\cap[R_i/2,R_i]|
 \le \frac{2}{c}\nu_w(U)
$$
by monotonicity and disjointness. This precludes arbitrarily cheap blocking.

## A density and spacing estimate

Let $A$ be a locally finite subset of $[1,\infty)$. Two elementary estimates show why power sequences have a different threshold.

For any blocker $U$ for the second box, integration over $1\le s\le2$ at $b=0$ yields
$$
 1\le\int_{U\cap[1,\infty)}\sum_{x\in A\cap[z/2,z]}x^{-1}\,dz.
$$
Consequently if $\#(A\cap[z/2,z])\le C z w(z)$ for all $z\ge1$, blocking costs at least $1/(2C)$.

In the other direction fix $m$ and suppose that for arbitrarily large $R$ every point $y\in[R/(2m),2mR]$ has an element of $A$ strictly to its right at distance at most $D_m(R)$, with $D_m(R)w(R)\to0$ along those radii. Take the open blocker
$$
 R<|z|<R+2mD_m(R).
$$
For any $(b,s)$ in the box choose $y=(R-\operatorname{sgn}(s)b)/|s|$. This lies in the specified interval for large $R$. The next element $x$ gives $\operatorname{sgn}(s)(b+sx)=R+|s|(x-y)$ in the target range. Compactness of the box gives a finite subfamily of points, and the cost is at most $4mD_m(R)w(R)$.

For $A=\{n^\gamma\}$ the count is at most $z^{1/\gamma}$ and the forward distance can be bounded by $C_{m,\gamma}R^{1-1/\gamma}$ using the mean value theorem on successive powers. If the liminf in part 3 is positive, monotonicity and positivity imply $w(z)\ge c z^{1/\gamma-1}$ on $[1,\infty)$ for some $c>0$. The lower estimate applies. If it vanishes the upper estimate applies in every box, proving part 3.

This repair treats escape to infinity exactly while leaving the bounded infinite case of the Erdős similarity conjecture open.
