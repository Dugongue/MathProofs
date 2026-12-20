# How many points can one formula cover?

Use the [exchange construction](Exchange.md) with $e\notin S$. Fix an integer polynomial path of private inputs in finitely many slots, at least one nonconstant. Write $b$ for the largest degree of a private input and $k$ for the number of slots. At width $r^k$ even a **centralized** rational-function formula for the first two factors works integrally at only finitely many integers on this path. A formula with polynomial factor coordinates of degree at most $d$ covers at most

$$
 \max(4d,2d+b)
$$

distinct integer samples. The third-mode factors can be completely different at every sample. A finite collection of $L$ formulas covers at most $L$ times this many samples.

## Why the quadratic storage matters

If $z$ is a nonconstant rational-coefficient polynomial, then
$$
 B^2+C^2+D^2=8+28z^2
$$
has no solution in rational-coefficient polynomials. The leading coefficient comparison would express 28 as a sum of three rational squares. Dividing the roots by two would represent 7, impossible by the modulo-eight argument in [the construction](Construction.md). Cancellation at highest degree cannot occur for sums of rational squares.

At a successful integer sample the pivot products $p_j=a_j(0)b_j(0)$ are all zero except one sign. In its slot restriction the tied left coordinates recover the stored $U=2x$ and $V=2y$ and their three companion coordinates. For any such coordinate indexed by $i$ in the left vector, set
$$
 q_{ji}=a_j(i)b_j(0).
$$
At the active pivot these are the normalized coordinates times the pivot sign. At an inactive pivot they vanish **for tied coordinates**. Indeed the slice-span tie says $a_j(i)b_j(0)=a_j(0)b_j(i)$, including when all other slots are frozen at zero. One of the two zeroth factors is zero. Consequently for a nonconstant private coordinate $z$ and the three positions $i_1,i_2,i_3$ storing its companions,
$$
 \sum_{\ell=1}^3 q_{j i_\ell}^2 = 8p_j^2 + 28z^2 p_j^2
$$
at every successful sample, for every $j$.

For the quantitative bound, $p_j^2$ has degree at most $4d$ and at each success exactly one equals 1. If more than $4d$ successes occur then $\sum_j p_j^2=1$ identically. Over the rationals this forces all the $p_j$ constant by leading terms. The successful samples therefore have the **same** active pivot. For its stored $U$ or $V$ one has $q_{ji}=2p_j z$ at success. Choose $z$ of degree $b$. More than $\max(4d,2d+b)$ successes imply the stored-coordinate identity by interpolation. If $b>2d$ this already contradicts degrees. Otherwise the companion equation with constant $p_j$ has degree at most $4d$, so it too holds identically. This contradicts the three-square observation.

A rational function taking integer values at infinitely many distinct integers is a polynomial over $\mathbb Q$. Divide into a polynomial and a proper remainder. The polynomial has a fixed common denominator on integer arguments, whereas the remainder tends to zero at infinity. The remainder must vanish at infinitely many arguments, hence identically. Apply this to each factor entry to get the qualitative assertion.

## A polynomial rank consequence without a fast-growing output

The [one-extra-term upper bound](Powers.md) persists after every polynomial substitution. For a nonconstant path the lower bound just proved implies rank $r^k+1$ over $\mathbb Z[t]$ on the negative branch. On the positive branch the rank is $r^k$. For a nonconstant multivariate input map restrict to an integer line preserving some positive degree by avoiding its highest homogeneous zero set. Thus on the negative branch the polynomial rank detects precisely whether the parameter map is constant. On constant inputs the rank is always $r^k$.

In particular the gap needs no exponentially growing Diophantine output. It is already forced by the leading coefficient of a single storage equation. Along the elementary path $x=t,y=0$, choosing $s=0$ and all optional witnesses zero gives pointwise minimum decompositions of polynomially bounded height. Indeed the three-square roots are bounded by a constant times $1+|t|$, the fixed circuit grows polynomially, and the triangular replacement and its inverse use polynomial operations. Hence the absence of a polynomial minimum family persists even with polynomially small individual witnesses.