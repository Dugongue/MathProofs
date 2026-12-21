# Which independent laws admit translation along a common orbit?

Let $X=\prod_{i\ge1}\mathbb R^{d_i}$, $d_i\ge1$ finite, with the product topology. Fix vectors $c_i\in\mathbb R^{d_i}$. Write $\tau_s x=(x_i+s c_i)_i$, $\mu_s=(\tau_s)_*\mu$ and
$$
 \bar\mu=\tfrac12\int_{-1}^1\mu_s\,ds.
$$
We determine when $\mu\ll\bar\mu$ for arbitrary laws with densities on finite prefixes, then give an exact geometric summability test on the **supports** when the blocks are independent. Dependence inside each block is unrestricted.

This issue arises in simultaneous recurrence for the Erdős similarity problem. If $A$ is measure universal and $0\in\overline A$ for a bounded real pattern $A$, then domination implies that for a closed $F\subset X$ almost every $x\in F$ under $\mu$ has arbitrarily small $t>0$ with
$$
         x+ta(c_i)_i\in F\qquad(a\in\overline A).
$$
Indeed on every orbit, visits to $F$ occur at a closed set of real times. Almost every visiting time admits such a recurrence by the oriented line argument in [Countably many independent bases](FoldedProducts.md). The failure set is Borel by projection on compact scale bands, hence $\bar\mu$-null by integration, and therefore $\mu$-null. Positive probability of failure under a dominated law is consequently sufficient for nonuniversality. Orbit domination itself is stronger than this recurrence property.

We use square-root affinities as in [Kakutani's product theorem](https://doi.org/10.2307/1969123) and [Shepp's analysis of translates](https://faculty.wharton.upenn.edu/wp-content/uploads/2012/04/Distinguishing-a-sequence-of-rvs-from-a-translate-of-itself.pdf). The comparison here is with an average over the orbit. Individual translates need not be equivalent to the original measure.

## 1. Arbitrarily correlated coordinates

Suppose the first $n$ coordinates of $\mu$ have density $p_n$. Put $v_n=(c_1,\dots,c_n)$ and use the unitary Fourier transform with phase $e^{-ix\cdot\xi}$. Then
$$
 \mu\ll\bar\mu
 \quad\Longleftrightarrow\quad
 \lim_{R\to\infty}\sup_n
 \int_{|\xi\cdot v_n|>R}|\widehat{\sqrt{p_n}}(\xi)|^2\,d\xi=0. \tag{1}
$$
Thus only the frequencies in the direction of motion need be tight.

**Proof.** For any Borel probability $\nu$ on $X$, $\nu\ll\bar\nu$ is equivalent to continuity in total variation of $\nu_s$ at zero. One implication follows by averaging over shrinking intervals, since each average is dominated by $\bar\nu$. For the other, $\bar\nu_s$ varies continuously in total variation by the length of the symmetric difference of translated averaging intervals. Any finite measure absolutely continuous with respect to $\bar\nu$ inherits this continuity. Approximate its density in $L^1(\bar\nu)$ by bounded continuous functions. For a bounded continuous $h$, compare $\tau_{s*}(h\bar\nu)$ with $h\bar\nu_s$ by integrating $|h(x)-h(\tau_s x)|$ against $\bar\nu$ and use dominated convergence. The remaining difference is bounded by the continuity already proved for $\bar\nu$.

Total variation distance of two probabilities is the supremum of the finite-prefix distances, by approximating Borel sets in the sum of the two measures by the algebra of cylinder sets. For probability densities $p,q$ and affinity $\rho=\int\sqrt{pq}$, the distance lies between $1-\rho$ and $\sqrt{2(1-\rho)}$, by integrating the absolute difference and using Cauchy–Schwarz. For the first $n$ coordinates and their translate, Plancherel gives
$$
 1-\rho_n(s)=\int(1-\cos(s\xi\cdot v_n))|\widehat{\sqrt{p_n}}(\xi)|^2\,d\xi .
$$
Uniform tail control in (1) gives convergence to zero uniformly in $n$ by splitting the integral at $R$. Conversely average over $0<s<2/R$. For $|u|>R$ the average of $1-\cos(su)$ is at least $1/2$, which proves (1). $\square$

## 2. Independent blocks

For $\mu=\bigotimes_i f_i(x_i)\,dx_i$ define
$$
 E_i=\int \min(1,|c_i\cdot\xi|^2)|\widehat{\sqrt{f_i}}(\xi)|^2\,d\xi .
$$
There is a dichotomy.
$$
 \sum_i E_i<\infty\ \Longrightarrow\ \mu\ll\bar\mu,\qquad
 \sum_i E_i=\infty\ \Longrightarrow\ \mu\perp\bar\mu. \tag{2}
$$
In the convergent case, the sum of the individual affinity deficits tends to zero as $s\to0$ by dominated convergence, using $1-\cos(su)\le2\min(1,u^2)$ for $|s|\le1$. The affinity on a prefix is the product of the individual affinities, so its deficit is at most this sum. Apply the total variation argument above.

Conversely if $\mu$ and $\bar\mu$ are not mutually singular, take a measure $\lambda\le\mu,\bar\mu$ of mass $b>0$, by taking the minimum of their densities with respect to their sum. By the continuity argument of Section 1, $\lambda$ and $\lambda_s$ have common mass at least $b/2$ for every sufficiently small $|s|$. Every prefix of $\mu$ and $\mu_s$ therefore has affinity at least $b/2$. By the product formula the sum of the individual deficits is bounded by $\log(2/b)$ there. Averaging on a fixed sufficiently small interval $(0,h)$ proves summability of the $E_i$, since
$$
 1-\frac{\sin(hu)}{hu}\ \ge\ C_h\min(1,u^2)
$$
for some $C_h>0$ by continuity, its expansion at zero and its limit at infinity. This proves (2). No conclusion about the orbit average follows merely from singularity to almost every individual translate without an argument such as this one.

## 3. An interval test determined by the supports alone

For a compact $K\subset\mathbb R^d$ of positive volume and $c\ne0$, use coordinates $(z,r)$ with $r$ distance along $c/|c|$ and $z$ transverse. Write $K_z$ for the section of $K$. Define
$$
 D(K,c)=\operatorname*{ess\,inf}_{z}\ 
    \inf_{J}\left[\frac{|c|^2}{|J|^2}
               +\frac{|J\setminus K_z|}{|J|}\right], \tag{3}
$$
where $J$ ranges over bounded nondegenerate intervals. Use the sole section for $d=1$ and set $D(K,0)=0$. Rational endpoints suffice by continuity in the endpoints. The number is at most one by taking long intervals.

**Support theorem.** For compact sets $K_i\subset\mathbb R^{d_i}$ of positive volume there exist independent densities supported in the $K_i$ with $\mu\ll\bar\mu$ if and only if
$$
                     \sum_i D(K_i,c_i)<\infty. \tag{4}
$$
Moreover the infimum of the individual energy over probability densities supported in $K$ is comparable to $D(K,c)$ with absolute constants independent of $d$.

**Proof in one dimension.** Put $a=|c|>0$ and let $v=\sqrt f$, of unit $L^2$ norm and vanishing off $K$. Write $E(v)$ for the energy in Section 2. For a given interval $J$ of length $L$, take a nonnegative unit $L^2$ bump $\phi$ supported on $J$ by rescaling a fixed smooth bump. Then $\|\phi'\|_2\le C/L$ and $\|\phi\|_\infty\le C/\sqrt L$. Hence
$$
 E(\phi 1_K)\le 2a^2\|\phi'\|_2^2+2\|\phi 1_{J\setminus K}\|_2^2
 \le C'\left[(a/L)^2+|J\setminus K|/L\right].
$$
Here the energy denotes the same quadratic form even on unnormalized functions. For small enough defect fraction the restricted bump has squared norm at least $1/2$ and can be normalized. For larger defect fractions use the trivial bound one from any probability density supported in $K$. This gives the upper estimate.

For the other direction write $E=E(v)$, positive since the multiplier vanishes only on a null set. Assume $E$ smaller than a fixed absolute constant, since otherwise $D\le1$ suffices. Let $w$ be the projection of $v$ to frequencies $|\xi|\le1/a$. Then
$$
 \|v-w\|_2^2\le E,\qquad a^2\|w'\|_2^2\le E,\qquad
 \int_{K^c}|w|^2\le E,\qquad \|w\|_2^2\ge1-E.
$$
Partition the line into intervals of length $L=a/(10\sqrt E)$. Some interval $J$ of positive $w$-mass satisfies
$$
 a^2\int_J|w'|^2+\int_{J\setminus K}|w|^2
      \le 4E\int_J|w|^2
$$
by summation. The oscillation of $w$ there is at most $\sqrt L\|w'\|_{L^2(J)}$, at most one fifth of its root mean square on $J$. Thus everywhere on $J$ its absolute value is at least four fifths of that root mean square. Consequently $|J\setminus K|/L\le 7E$ and $(a/L)^2=100E$. This proves the lower estimate.

**Sections.** In higher dimension Plancherel in the transverse variables writes the energy as the integral of the one-dimensional energies of the slices $v(z,\cdot)$. Applying the lower estimate to each normalized nonzero slice and integrating gives the required lower bound. For the upper estimate take any $\eta>D(K,c)$ small enough. There is a single rational interval $J$ on which the expression in (3) is below $\eta$ for a positive-measure set of transverse coordinates. Restrict to a bounded positive-measure subset of those coordinates. Use the same bump on $J$ for each of these slices, cut down by $1_K$ and put zero elsewhere. The one-dimensional estimates give energy at most $C\eta$ times the squared norm. Normalize and let $\eta$ decrease to $D(K,c)$. When $D(K,c)$ exceeds a fixed positive threshold use the trivial bound one. This proves the comparison and hence (4) by (2), allowing summably small errors in choosing the individual densities. $\square$

## 4. Uses and limits

For intervals of lengths $L_i$ in dimension one, (4) becomes $\sum_i\min(1,|c_i|^2/L_i^2)<\infty$. Indeed if $J$ is longer than $2L_i$ the defect term is at least one half, and for shorter $J$ the first term suffices. Taking $J=K_i$ gives the upper comparison. For inhomogeneous or disconnected hosts the test may select different local intervals in different coordinates, and pays only for the missing fraction **there**. In a finite-dimensional block a narrow region of good parallel sections suffices regardless of its transverse volume.

For example, suppose $\sum_i D(K_i,c_i)<\infty$ and there is no tuple $x_i\in K_i$ with a common positive scale $t$ satisfying $x_i+t c_i\overline A\subset K_i$ for every $i$. Then $A$ is not universal by the support theorem and the initial recurrence argument. The same conclusion holds if the tuple condition fails with positive probability for one of the constructed laws. These are sufficient tests requiring a genuine failure of recurrence. Divergence in (4) alone has no such implication. The middle-interval example in [the folded product test](FoldedProducts.md) gives simultaneous recurrence under universality even when no independent law with densities on the stated hosts can be dominated by its orbit average.
