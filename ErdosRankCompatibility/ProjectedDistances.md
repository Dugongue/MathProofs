# The distance problem on every linear image of a random configuration space

Use the hypotheses and notation of [One measure and all line projections](TransverseFourier.md), including its strict sublist inequalities, and its single measure $\mu$ on $Y\subset\mathbb R^d$. For any surjection $A: \mathbb R^d\to\mathbb R^p$, $1\le p\le d$, set
$$
 W=\operatorname{im} A^*,\qquad h(J)=\dim(W\cap V_J),\qquad
 b_A=\min_{h(J)>0}\big(p-h(J)+s(J)\big),\qquad
 D_A=\min(p,b_A).
$$
Here $V_J$ is the span of the observation vectors indexed by $J$, and $s(J)$ is its dimension minus the sum of the corresponding upper rates. Each $b_A>0$. For the identity, $b_A=s([k])$.

**Theorem.** Almost surely, simultaneously for all maps and data as in the companion theorem, the following hold for all sufficiently small contractions as there.

1. $\dim_H AY\ge D_A$. Equality holds under the companion hypotheses of limits for the rates and disjointness on $Y$.
2. The Euclidean distances determined by $AY$ have positive length if $b_A>p/2$, and contain an interval if $b_A>(p+1)/2$.
3. More generally let $Z_1,Z_2$ be any two such images in the same target dimension $p$, with exponents $b_1,b_2$. Distances between them have positive length for $b_1+b_2>p$ and contain an interval for $b_1+b_2>p+1$. No independence of the images is needed.

Thus for these images with dimensions given by the formula, the strict half-dimensional implication in the Falconer distance problem holds even if some directions have much smaller Fourier exponents. We use spherical averaging as in [Liu, Group actions, the Mattila integral and applications](https://arxiv.org/abs/1705.00560). The interval conclusion follows the Mattila–Sjölin method. We derive both conclusions directly for the measures at hand.

## On each sphere

For $\nu=A_*\mu$ and normalized surface measure $\sigma$ on the unit sphere in $\mathbb R^p$ we claim, for each $\epsilon>0$,
$$
    \int |\widehat\nu(R\omega)|^2\,d\sigma(\omega)
         \le C_{A,\epsilon} R^{-b_A+\epsilon},\qquad R\ge2 .       \tag{1}
$$
Constants may also depend on the original data and realization. Use the finite chains in Sections 5 and 6 of the companion note. It suffices to integrate the products
$$
 \prod_{a=1}^l (1+\operatorname{dist}(A^*R\omega,V_{J_{a-1}}))^{-(s'(J_a)-s'(J_{a-1}))}
$$
up to arbitrarily small power losses, where $\varnothing=J_0\subsetneq\cdots\subsetneq J_l=[k]$ and $s'$ approximates $s$ arbitrarily closely from below. Each distance is comparable to $R\operatorname{dist}(\omega,H_a)$ for the corresponding index, where $H_a=(A^*)^{-1}V_{J_a}$. This follows by working on $H_a^\perp$, where the induced map to the quotient by $V_{J_a}$ is injective. Write $h_a=\dim H_a=h(J_a)$.

Set $b_a=\lfloor\log_2(1+R\operatorname{dist}(\omega,H_a))\rfloor$ for this paragraph. They decrease weakly from $D=\lfloor\log_2(1+R)\rfloor$ to zero. The fraction of directions with a fixed list is bounded by
$$
 C R^{-p}2^{\sum_a b_{a-1}(h_a-h_{a-1})}.
$$
Indeed thicken each direction radially from $R$ to $2R$. In an orthonormal basis adapted to the flag, each of the $h_a-h_{a-1}$ coordinates added at step $a$ has size at most $2^{b_{a-1}+2}$. Compare the volume of this box with the volume of the annulus. This works in dimension one as well. Multiplying the fraction by the product bound and summing by parts yields
$$
 C2^{-\sum_{a=1}^l (b_{a-1}-b_a)(p-h_a+s'(J_a))}.
$$
If $h_a=0$ the corresponding difference vanishes. The differences sum to $D$, and there are only polynomially many lists in $D$. This proves (1).

For any $0<u<D_A$ the integral of $|\widehat\nu(\xi)|^2|\xi|^{u-p}$ is finite by (1). The Fourier energy identity gives the dimension lower bound and in particular $\nu$ has no atoms. For the upper bound under limits and disjointness, the projected covering estimate (11) in Section 6 of [Mixed depths](MixedDepths.md), with projection onto $V_J$ and cutoffs $D$ on $J$ and zero elsewhere as in the companion argument, gives upper box dimension at most $s(J)$ on projection to $V_J$. The $h(J)$ coordinates of $AY$ along a basis of $(A^*)^{-1}V_J$ therefore have upper box dimension at most $s(J)$. The other coordinates add at most $p-h(J)$ by boundedness. Minimize and include the ambient bound.

## The radial law

Let $\nu_1,\nu_2$ be the two image probabilities. Average the law of $x-y$ under $\nu_1\times\nu_2$ over all orthogonal transformations of the target with Haar probability, obtaining $\rho$. Its Fourier transform at radius $R$ is
$$
    \int\widehat\nu_1(R\omega)\overline{\widehat\nu_2(R\omega)}\,d\sigma(\omega)
           =O_\epsilon(R^{-(b_1+b_2)/2+\epsilon})
$$
by Cauchy–Schwarz. For $b_1+b_2>p$ this is in $L^2(\mathbb R^p)$, so $\rho$ has an $L^2$ density. Polar coordinates give absolute continuity of the distance distribution, proving positive length.

If $b_1+b_2>p+1$, invert on the ball of frequency radius $T$. Up to a dimensional constant the value at $z$ is
$$
 \int_0^T \widehat\rho(R e_1)\widehat\sigma(-R z)R^{p-1}\,dR .
$$
The standard sphere estimate $|\widehat\sigma(w)|\le C(1+|w|)^{-(p-1)/2}$ follows by stationary phase at the two poles and integration by parts elsewhere, with the trivial bound in dimension one. Hence the integrals converge locally uniformly off zero by choosing $\epsilon$ small. By distributional inversion the limit there is a continuous density. There is no atom at zero, so this density is positive on some open ball away from zero. Its radii belong to the compact distance set, proving the interval assertion.
