# Degrees of algebraic points on diagonal hypersurfaces as the exponent grows

Fix $n\ge3$ and let $c=[c_1:\cdots:c_n]$ be rational with nonzero entries. Consider

$$
\sum_{i=1}^n c_i y_i^m=0,\qquad y\in\mathbb P^{n-1}(\overline{\mathbb Q}).
$$

Call a point admissible if no nonempty proper subsum vanishes and at least one ratio $y_i/y_n$ is not a root of unity. Write $d(y)=[\mathbb Q(y):\mathbb Q]$ for the degree of the projective point and $h$ for absolute logarithmic height.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).

1. Given $n,c,d$, one can list all pairs $(m,y)$ with $y$ admissible, $d(y)\le d$ and

$$
m>(n-2)((n-1)d+1). \tag{1}
$$

   This is one finite list across **all fields and all exponents** in the indicated range. Uniformly in $c$,

$$
m\,h(y)+m\ \ll_{n,d}\ 1+h(c).
$$

2. For fixed $n,d$ and binary input $c,m$ in (1), existence of an admissible point of degree at most $d$ belongs to NP. Over $\mathbb Q$ the threshold is $m>n(n-2)$.

Assume additionally the [relative truncated inequality with varying base field in OpenAI's release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/ComparatorChallenges/UnboundedVojta.lean#L284-L298). Then for every $\varepsilon>0$ and **every** admissible point,

$$
m\ll_{n,\varepsilon} d(y)^{1+\varepsilon}(1+h(c)). \tag{2}
$$

In particular for $c=(1,\ldots,1,-1)$ the minimum degree of an admissible point is $m^{1+o(1)}$. The upper example is $[1:\cdots:1:(n-1)^{1/m}]$, of degree at most $m$. The relative link specifies the assumed target. These are written implications, without an independent replay of the formal proofs.

## Field discriminant and point height

Put $F=\mathbb Q(y)$, $f=[F : \mathbb Q]$ and $D_F=\log|\operatorname{Disc}F|/f$. We use

$$
D_F\le 2(f-1)h(y)+\log f. \tag{3}
$$

Here are details of the discriminant estimate. For a simple extension $L=K(z)$ of relative degree $e$ the relative inequality is

$$
D_L-D_K\le 2(e-1)h(z)+\log e.
$$

For $e>1$ let $P(X,Y)$ be the monic homogeneous minimal form with roots $z_i$ in an algebraic closure, and $b$ its discriminant. At a finite place of $K$ multiply $P$ by a scalar to make it primitive integral. The local relative discriminant ideal divides the discriminant of this primitive form. Indeed after an unramified extension with residue field size greater than $e$, a unimodular linear substitution makes its leading coefficient a unit by choosing a nonzero evaluation in reduction. The associated monic polynomial then generates an order in the local étale algebra, and the discriminant of that order is divisible by the maximal-order discriminant. Unramified base change preserves the maximal order and discriminant ideal, and the substitution changes the primitive discriminant by a unit.

The local Gauss norm of the original form is $\prod_i\max(1,|z_i|_v)$. Thus the finite-place contribution to the log norm of the relative discriminant is bounded by the sum of the local terms

$$
-\log |b|_v+2(e-1)\sum_i\log\max(1,|z_i|_v),
$$

with the usual local degree weights. By the product formula the first terms sum to the archimedean log discriminant terms. At infinity Hadamard's inequality on the Vandermonde determinant gives

$$
\log |b|_v\le e\log e+2(e-1)\sum_i\log\max(1,|z_i|_v).
$$

Divide by $[L : \mathbb Q]$ and use transitivity of discriminants for the claimed relative inequality. The case $e=1$ is trivial. Adjoin the ratios $y_i/y_n$ successively. Each has height at most $h(y)$, and the successive relative degrees satisfy $\sum (e_i-1)\le \prod e_i-1=f-1$. This proves (3) with a logarithmic additive cost even when the ratios generate $F$ only collectively.

## Uniformity across all exponents

Set

$$
q=\binom{n-1}{2},\qquad k=n(n-2),\qquad m_0=k+2q(d-1)+1.
$$

Thus (1) means $m\ge m_0$. Write $x=[c_i y_i^m]$, a point of the zero-sum hyperplane over $F$. Choose primitive integral coordinates for $c$. Outside the primes dividing their product, the normalized coordinate orders of $x$ are nonnegative multiples of $m$. The excluded rational primes have total log cost at most $n h(c)$.

We apply the [orbifold tensor estimate for powerful zero sums, equation (3)](../QuadraticThresholdForPowerfulZeroSums/), with the **fixed** weights $t_i=1/m_0$. On every resolved positive-dimensional projective stratum meeting the open set of nonvanishing subsums, write $A$ for the hyperplane pullback and $E$ for the reduced coordinate boundary. If a component $P$ has coordinate orders $d_{iP}$ and $k_P$ of them are positive, put

$$
J=\sum_P \min\left(1,\frac{\sum_i d_{iP}}{m_0 w_{k_P}}\right)P,\qquad
w_j=j-\frac{j(j-1)}{2(n-2)}.
$$

The estimate gives pseudo-effectivity of $q(K_X+E-J)-(1-k/m_0)A$. Hence $K_X+E-J-\alpha A$ is big for every positive rational $\alpha<(1-k/m_0)/q$. Take such $\alpha$ and a positive rational $\eta$ with

$$
\beta=\alpha-\eta>\frac{2(d-1)}{m_0}.
$$

The strict inequality is possible by the definition of $m_0$.

At a good finite place outside the coefficient support any contact with $E$ contributes at least one to the local intersection with $J$. Indeed, if a component with coefficient one is met this holds directly. Otherwise at a contact hitting $j$ coordinates, each positive order is at least $m_0$. Each met component has $k_P\le j$, so adding its contributions gives at least $j/w_j\ge1$. This uses the local monomial factorizations of the coordinate sections on a normal crossings model after unramified splitting.

Consequently effective truncated Vojta and the effective section-height comparison give, on a computable open of each stratum,

$$
\beta h(x)\le D_F+n h(c)+C_{n,d}. \tag{4}
$$

We spell out the uniformity and the handling of extensions. Resolve geometric strata over fixed number fields $K$ of definition, using $FK$ for the lifted point on a birational chart. The relative degree over $K$ is at most $d$. Truncated count plus normalized discriminant can only increase when extended from the field of the lift to $FK$, by the different bound $d_{w/v}\ge e_{w/v}-1$. Also $D_{FK}\le D_F+D_K$ by the compositum discriminant inequality. The normalized cost of places above the bad coefficient primes is at most the sum of their logarithms. The other model exclusions are fixed by the stratum.

To implement the lower height comparison search for a nonzero section of an integral multiple of $K_X+E-J-\alpha A$. Bigness proves termination. Use the [section comparison in equation (5) of the effective finiteness proof](../Powerful/), taking absolute heights. Over $K$ the same polynomial section identity is evaluated at each place of $FK$ with locally primitive coordinates. The local coefficient bounds sum to a computable constant by the local degree formula. At good places the common section of the multiple of $J$ contributes at least the corresponding order times log norm, normalized by $[FK : \mathbb Q]$. The scalar factors from primitive normalizations cancel in the difference of the two projective heights. Thus the intersection sum cancels all good truncated contacts outside the coefficient support. The upper height comparison uses Theorem A with tolerance $\eta$ and big bundle $A$.

Recurse on all proper exceptional subsets and chart complements, ignoring forbidden subsums. Dimension strictly drops. The geometric strata and their fields and models depend only on $n,d$ and the fixed tolerances. At isolated points we increase the constant by their computable heights. This proves (4) globally with a computable constant independent of $c,m,F$.

The projective height inequality $h(x)\ge m h(y)-h(c)$ and (3) now give

$$
(\beta m-2(d-1))h(y)\le C_{n,d}+\log d+(n+\beta)h(c).
$$

The coefficient on the left is at least $(\beta-2(d-1)/m_0)m$, a fixed positive multiple of $m$. An admissible ratio has positive height bounded away from zero effectively in bounded degree by Northcott, or by [Voutier's explicit bound](https://arxiv.org/abs/1211.3110) together with the small-degree cases. This proves the first height assertion and bounds $m$ itself.

To enumerate the list use the coefficient bound $2^d\exp(dh)$ for primitive minimal polynomials of degree at most $d$ and logarithmic height at most $h$. Test tuples of ratios, their joint degree, torsion, all proper subsums and the equation by algebraic arithmetic. For fixed $n,d$ the bounds show that $m$ has polynomial **value** in the input length on a yes instance and the ratios have polynomial-bit defining polynomials. They can be certified by such polynomials and isolating data. Root isolation and field arithmetic in the bounded compositum degree take polynomial time. A bit and exponent cutoff with sufficiently large hardwired constants therefore gives the NP verifier.

## Removing the degree bound

For the second conclusion we need only the unweighted determinant estimate and the relative inequality. The [field-uniform descent](../RadicalExponentFieldSpectrum/) gives, for every $u>0$,

$$
h(x)\ll_{n,u} r_F(x)+f^u(1+D_F),
$$

where $r_F$ counts finite primes of unequal coordinate valuations with weight $\log N\mathfrak p/f$. Indeed on every positive-dimensional stratum its determinant gives a section of $q(K_X+E)-A$ after multiplying by further logarithmic volume forms if necessary. Use relative tolerance $1/(2q)$ and recurse through every exception including the curves. Base changes to fixed fields have bounded relative ramification charge. The same calculation works for $n=3$ directly on the three-marked line.

The radical of $x$ is bounded by $n h(c)+n h(y)$ since powering preserves the radical of the underlying point and the sum of positive locally normalized coordinate valuations is bounded by the sum of the coordinate divisor heights. Explicitly, for any projective tuple $y$ the sum over finite places of $v(y_i)-\min_j v(y_j)$ with normalized log norm weights is at most $h(y)$ by the product formula applied to $y_i$. By (3),

$$
m h(y)\ll_{n,u} h(c)+h(y)+f^u(1+\log f+2f h(y)).
$$

For any $\theta>0$, Voutier's bound on a nontorsion ratio gives $1/h(y)\ll_\theta f^{1+\theta}$. Divide the last display by $h(y)$ and take $u,\theta$ sufficiently small compared with $\varepsilon$, absorbing the logarithm as well. This proves (2). For the stated diagonal family the explicit point and (2) now squeeze the logarithm of the minimum degree divided by $\log m$ to one.
