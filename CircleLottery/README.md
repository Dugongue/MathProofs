# Exact randomized identification on a circle

A hidden unit vector $x$ in the plane is selected before the observer draws a private random seed. At most $b$ binary affine half-plane tests are available. Return a unit vector $y$ with $x\cdot y\ge c$, where $-1\le c\le1$ is rational. The guarantee is the smallest success probability over all $x$. Compare tests chosen adaptively with a fixed list of tests chosen after the seed and before seeing their outcomes.

Put
$$
\alpha=\frac{\arccos(c)}{\pi},\qquad
L_{\rm adaptive}=2^b,\qquad L_{\rm fixed}=\max(1,2b).
$$

**Theorem.** For $n$ equally likely seeds the optimal guarantee in either model is
$$
\min\left(1,\frac{\lfloor nL\alpha\rfloor}{n}\right).
$$
The supremum over finite lotteries with arbitrary weights is $\min(1,L\alpha)$. It is attained by a finite lottery precisely when $L\alpha\ge1$ or $\alpha$ is rational. For a rational target probability $t$, using its reduced denominator as the number of seeds attains the least price possible among all finite lotteries that meet the target.

This gives a semialgebraic decision game with rational input in which there can be no optimal finite lottery. For example at $c=3/5$ with one measurement the supremum is $2\arccos(3/5)/\pi$, strictly below one and irrational. Nevertheless two equally likely seeds already guarantee $1/2$. At $c=99/100$, sure success requires five adaptive or twelve fixed tests.

## Upper bounds

Use turns as angular units. A single answer succeeds on a closed arc of length $\alpha$. A deterministic adaptive tree has at most $2^b$ answers. For a fixed list of $b>0$ tests, each nonconstant line meets the circle in at most two points. Away from the finitely many boundary points there are at most $2b$ sectors with constant transcript, or just one when no cuts occur. Degenerate constant tests can be discarded. Thus in either model a deterministic procedure succeeds on a set of normalized length at most $L\alpha$. Averaging over seeds proves the bound for the worst point. With $n$ equally likely seeds that point's probability is an integer multiple of $1/n$, yielding the floor.

## Matching construction

For each seed use $L$ equal sectors with the reply at the sector center. In the adaptive case bisect the circle by a diameter, then halve the current angular interval at each step. A line through the origin bisecting an interval of length at most half a turn has only the desired interior cut there. In the fixed case use $b$ equally spaced diameters. The signs identify each sector, since consecutive half-circles encounter the lines in a fixed order and the open sign regions are connected arcs. At a boundary the signs select one of its two neighboring sectors. With no tests there is one center.

Rotate the centers for seed $i$, with $0\le i<n$, by $i/(nL)$ turns. When $L\alpha\ge1$ every point succeeds. Otherwise the $L$ success arcs per seed are disjoint and contained inside the corresponding sectors, with the one-sector case interpreted cyclically. Across all seeds the centers are the entire grid of $nL$ equally spaced points. A closed arc of length $\alpha$ contains at least $\lfloor nL\alpha\rfloor$ grid points, which gives the claim.

## The obstruction to attaining the supremum

The equal-seed guarantees converge to the stated upper bound. Rational $\alpha$ permits an exact choice of denominator. Suppose instead $0<L\alpha<1$ and equality holds for some finite lottery with positive weights. Every deterministic member must attain the length bound. Thus, up to sets of measure zero, each success set is a union of $L$ arcs of length $\alpha$ with pairwise disjoint interiors. Their weighted coverage is constant almost everywhere, because its average equals its minimum. At each endpoint the entering and leaving total weights must agree by comparing the two adjacent open intervals. Hence the finite weighted multiset of starting points, counted with arc multiplicity, equals its rotation by $\alpha$. A finite nonempty set invariant under rotation forces $\alpha$ rational.

For rational $c$, rationality of $\alpha$ is decidable without trigonometric approximation. If $\alpha$ is rational, $z=\exp(i\pi\alpha)$ is a root of unity. The recurrence $P_0=2$, $P_1=X$, $P_{k+1}=XP_k-P_{k-1}$ gives $P_k(2c)=z^k+z^{-k}$. For some positive $k$ this equals two. The polynomial $P_k-2$ is monic integral, so its rational root $2c$ is integral. The five possibilities $c=-1,-1/2,0,1/2,1$ all give rational angles.

## Computing prices exactly

For $t=k/n$ the condition $L\alpha\ge t$ implies $\lfloor nL\alpha\rfloor\ge k$. Therefore the denominator of a rational target suffices even if the supremum itself is unattainable. For a prescribed different number of seeds use the ceiling of $nt$ instead. Search for the least positive number of sectors satisfying the resulting inequality, then round up to the next available sector count for each model. The zero-length case is handled directly.

Write $c=a/d$ and $D=d^2-a^2$. The complex direction $(a+i\sqrt D)^2$ has argument $2\pi\alpha$ modulo a turn. Represent a nonzero direction by the integer pair $(x,y)$ for $x+i\sqrt D\,y$. Multiplication uses integer arithmetic. For arguments in $[0,2\pi)$ a full turn is added precisely when the product argument is smaller than the first argument. Compare half-planes first and then the oriented determinant. Binary powering with accumulated turns yields $\lfloor m\alpha\rfloor$ exactly, with endpoints $c=\pm1$ handled separately. The number of multiplications is logarithmic in $m$, but coefficient bit lengths can grow linearly in $m$.

The [implementation](Source.md) returns exact prices, the supremum as a rational number or angle expression, and a finite-attainment flag. Tests include direct coverage at every boundary and between adjacent boundaries for rational angles. The numerical comparisons serve only as additional checks.
