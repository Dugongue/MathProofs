# How simple can the Witsenhausen constant be?

Let $X$ and $Z$ be independent centered Gaussians of variances $25$ and $1$. Write $J_*$ for the infimum over measurable finite-cost policies of

$$
\mathbb E\left[(f(X)-X)^2/25+(f(X)-g(f(X)+Z))^2\right].
$$

The smallest denominator of a rational in the refined comparison interval is **3,928,208,723,859**. Even allowing ratios of linear expressions in $\pi$, some integer coefficient must have magnitude at least **1,412,723**. Both cutoffs are sharp for the interval. They give necessary conditions for equality with the optimum, without identifying it.

## What the bounds establish

Quartz, Shevchenko, De Sterck and Liu, [Optimal Transport, Signaling Structure and Global Bounds for Witsenhausen's Counterexample](https://arxiv.org/pdf/2612.29310), Theorem A, give the lower bound $0.1669091$ and a feasible cost below $0.166922310095540648$. The upper endpoint rounded to thirteen decimal places loses its direction as a bound.

We use the following **additional hypothesis** from the authors' [refined comparison and assumption map](https://github.com/UnicornMayo/witsenhausen-counterexample#refined-optimality-gap), also flagged on page 2 of the preprint.

$$
L=0.166922310095540647682618176 < J_* < 0.166922310095540647682618268095951=U.
$$

This comparison relies on additional analytic estimates and numerical enclosures outside the main Lean result. We take the endpoints as inputs. The [exact checker](Check.md) proves the interval statements below independently of how those endpoints were obtained. Their application to $J_*$ is conditional on this refined comparison.

The width is $9.2095951\times10^{-26}$. Every number in the interval rounds to **0.166922310095540647682618** at 24 decimal places. At 25 places the endpoints round differently.

| Proposed value | Approximation | What excludes it |
|---|---:|---|
| $1/6+e^{-25/3}$ | 0.1669070361431 | Theorem A |
| $1/6+1/(1250\pi)$ | 0.1669213145756 | Refined lower bound |
| $109/653$ | 0.1669218989280 | Refined lower bound |
| $653/3912$ | 0.1669222903885 | Refined lower bound |

The last fraction falls short of $L$ by more than $1.969\times10^{-8}$. For the exponential comparison, bound $e^{25/3}$ below by its Taylor sum through degree 31. For $\pi$, use $16\arctan(1/5)-4\arctan(1/239)$ and consecutive alternating sums of 32 and 33 terms.

## Two exact denominator thresholds

For each variable below the entire open range lies between the two outer fractions and contains the middle one.

| Variable for $L<x<U$ | Left | Interior | Right |
|---|---:|---:|---:|
| $x$ | 565336309005/3386822939854 | 655705674724/3928208723859 | 90369365719/541385784005 |
| $\pi(x-1/6)$ | 156500971/194864411286 | 1829603910/2278098893129 | 1673102939/2083234481843 |

In either row write the outer fractions as $a/b<c/d$. Direct multiplication gives $bc-ad=1$. For any intervening $p/q$ with positive denominator,

$$
q=d(bp-aq)+b(cq-dp)\ge d+b.
$$

Equality forces both integers in parentheses to be one, giving precisely the displayed mediant. Thus even a correction $p/(q\pi)$ to $1/6$ requires $q\ge 2278098893129$.

## Sharp coefficient thresholds

For each degree cap $n$, minimize the maximum absolute coefficient of a nonzero integer polynomial of degree at most $n$ having a real root in $(L,U)$. The last column lists coefficients starting with the constant term. Each polynomial has opposite signs at the endpoints.

| Cap | Minimum | Witness |
|---:|---:|---|
| 2 | 228833933 | 41034124, −228833933, −101806317 |
| 3 | 826843 | 116678, −587180, −531849, −826843 |
| 4 | 67780 | −9695, 51484, 30040, 45484, 67780 |
| 5 | 11106 | 2000, −10301, −8867, −8471, 9488, −11106 |
| 6 | 1996 | 191, −1411, 1617, −499, 1996, 1600, 1697 |

For the family $a+bx+c\pi+dx\pi=0$ the analogous minimum is 1412723. An interior witness is

$$
x=\frac{436485\pi-407807}{1333653+1412723\pi}.
$$

These examples show why a match to 24 places alone gives little evidence for an identity.

### Proof of exhaustiveness

Use the row of functions $v=(1,x,\ldots,x^n)$ or $(1,x,\pi,x\pi)$. Let $p$ be the integer coefficient row with height at most the proposed threshold $H$. Each case in the checker supplies an integer matrix $B$ and verifies that $C=B^{-1}$ has integral entries. Lattice reduction helped find the matrices. Their verified inverses suffice for the proof.

Write $z=pC$, so $p=zB$. For each column $c$ of $C$, a relation at $x$ implies

$$
|p c|=\left|\sum_{i>0}p_i(c_i-c_0v_i)\right|
\le H\sum_{i>0}\max_{t\in I_i}|c_i-c_0t|,
$$

where $I_i$ encloses $v_i$ over the interval. The maximum occurs at an endpoint. Taking floors bounds every integer coordinate of $z$. For example the quadratic case gives radii $(1,1,1)$, leaving only 13 nonzero vectors up to sign.

The checker enumerates the resulting boxes up to overall sign. Horner interval evaluation encloses every polynomial value since $L>0$. For the bilinear expression the extrema over the rectangle in $x$ and $\pi$ occur at corners by successive linear interpolation. Every vector of height below the threshold excludes zero over the whole interval, including possible roots of even multiplicity. At the threshold a sign change proves existence by continuity.

## Why the baseline cannot be an asymptotic law

This argument needs no numerical hypothesis. Replace $1/25$ by $k^2$ and set $\sigma=1/k$. Round the source to the nearest multiple of $2r$ and decode by rounding to the same lattice. The first cost is at most $k^2r^2$. A decoding error requires $|Z|\ge r$ and its magnitude is at most $|Z|+r\le2|Z|$. Thus

$$
0\le J^*(k,1/k)\le k^2r^2+4\mathbb E[Z^2\mathbf1_{|Z|\ge r}]
\le k^2r^2+12/r^2.
$$

Taking $r=k^{-1/2}$ gives an upper bound of $13k$, tending to zero. Consequently $1/6$ cannot be the leading constant along this parameter curve. This limit alone says nothing about equality at a single positive $k$.
