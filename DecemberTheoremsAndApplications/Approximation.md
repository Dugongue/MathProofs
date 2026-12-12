# Approximation to pi and a strict inequality for integral witnesses

**Input.** In addition to the papers, [the family 382 scope note](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/docs/382.md) describes sharp Diophantine approximation results. We use the [polynomial approximation statement](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/PiPolynomialApproximation.lean) identified in the [comparison specification](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/PiPolynomialApproximation.json). The [solution module](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Transcendence/CurvePeriods/PiApproximation.lean) is separate. The following deductions are informal and take the statement as given.

For fixed $d\ge1$ and $\epsilon>0$, for every sufficiently large $H$ and every nonzero integer polynomial of degree at most $d$ with coefficient magnitudes at most $H$,
$$
 |P(\pi)|\ge H^{-d-\epsilon}.
$$
For $P(X)=qX-p$ with $p$ nearest to $q\pi$ this gives irrationality exponent two for $\pi$, using Dirichlet for the lower bound on that exponent. Applying it to $n-q\pi$ with $q$ nearest to $n/\pi$ gives $\|n/\pi\|_{\mathbb R/\mathbb Z}\gg_\epsilon n^{-1-\epsilon}$ for every positive $n$, absorbing any finite initial set.

## Two trigonometric thresholds

1. **Flint Hills.** By [Meiburg](https://arxiv.org/abs/2208.13356), $\mu(\pi)<5/2$ suffices for convergence of $\sum_{n\ge1}n^{-3}\sin^{-2}n$. [Alekseyev](https://arxiv.org/abs/1104.5100) had given the obstruction in the other direction.
2. **Powers of cosine.** [Chen and Pearse, Theorem 1.3 and (5)](https://arxiv.org/pdf/1807.02955) give $\limsup_{n\to\infty}|\cos n|^{n^\gamma}=1$ for $0\le\gamma<2$ and zero for $\gamma>2$. Indeed, continued fractions give infinitely many $n$ at distance $O(1/n)$ from $\pi\mathbb Z$, and the preceding lower bound rules out distances smaller than $c_\epsilon n^{-1-\epsilon}$. Apply $\log|\cos u|\sim-u^2/2$ near zero. This does not settle the endpoint.

For $b>0$ and real $a$, the series $\sum_{n\ge1} n^{-a}|\sin n|^{-b}$ converges exactly when $a>\max(1,b)$. If $a\le1$, compare with $\sum n^{-a}$. If $a\le b$, the continued fraction subsequence prevents the terms tending to zero. Conversely, on $N\le n<2N$, the points $n/\pi$ modulo one together with zero are separated by $\gg_\epsilon N^{-1-\epsilon}$ by applying the bound to differences. The $j$-th closest nonzero point has distance $\gg_\epsilon j N^{-1-\epsilon}$. Thus the block is $O_{\epsilon,b,a}(N^{-a+b(1+\epsilon)}\sum_{j=1}^N j^{-b})$. Choose $\epsilon$ small and sum over dyadic blocks, allowing a logarithm when $b=1$. For Flint Hills the tail from $N$ is $O_\delta(N^{-1+\delta})$ for every $\delta>0$.

## A single strict test on a fixed diagonal form

Use the integral [fixed family with two sections](Sections.md), which uses the effective Vojta result. Denote its $m$ residuals by $f_0(t,y),\ldots,f_{m-1}(t,y)$ and pad with a zero if necessary so $m\ge2$. Put
$$
 H=1+t^2+\sum_i y_i^2,\qquad D=\sum_{j=0}^{m-1} f_j(t,y)\pi^j.
$$
The set of natural numbers $t$ for which some integer vector $y$ satisfies
$$
 H^{2m}D^2<1
$$
is computably enumerable complete. The test uses only one strict polynomial inequality with fixed coefficients in $\mathbb Z[\pi]$.

Indeed all exact witnesses pass. With a fixed constant $C$, coefficient magnitudes are at most $CH$. For a nonzero residual vector the approximation bound with degree $m-1$ and tolerance $1/2$ yields $|D|\ge(CH)^{-m+1/2}$ for all sufficiently large $H$. This eventually exceeds $H^{-m}$. Therefore there are only finitely many spurious **pairs** $(t,y)$. The parameter set differs by a finite set from the original complete set and remains complete. To see the reduction, modify the identity on the exceptional finite set by sending each such input to a fixed negative instance. These constants exist without a computed cutoff. The strict inequality is semidecidable by rational approximations to $\pi$ and a search over $y$.

This transfers a rate of approximation into a statement about the accuracy needed when compressing many equations into one real expression. Transcendence alone gives the exact test $D=0$. The bound controls the strict test even as the witness size grows.
