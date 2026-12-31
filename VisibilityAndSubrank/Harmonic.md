# The harmonic asymptote for incompatibility of arbitrary quantum measurements

Set $H_d=\sum_{j=1}^d 1/j$. All logarithms are natural. Denote by $h_d$ the infimum of generalized visibility over all finite families of finite-outcome POVMs on $\mathbb C^d$, with both counts unrestricted. Visibility is the largest $\eta$ for which one parent POVM on joint outcomes has every marginal effect at least $\eta$ times the specified effect in positive semidefinite order.

**Theorem 1.** As $d\to\infty$,
$$
 H_d-O\left(\frac{\log\log d}{\log d}\right)\le d h_d\le H_d .
$$
In particular $d h_d-\log d$ tends to Euler's constant. One common Haar parent works for the lower bound. Finite families of bases approach the upper bound. We make no assertion of exact equality in fixed dimension, or of this precision for depolarizing noise.

## 1. Positive-operator tests

For a finite list $B_i\ge0$ put
$$
 L=\max_{E_i\ge0,\ \sum E_i=I}\sum_i\operatorname{tr}(B_i E_i),
 \qquad F=\mathbb E\max_i g^* B_i g ,
$$
with independent standard circular complex Gaussian coordinates of mean squared modulus one.

**Theorem 2.** Uniformly for $L>0$,
$$
 d F/L\ge H_d-O((\log\log d)/\log d).
$$
For basis projections the left side is exactly $H_d$.

To deduce Theorem 1, use the Gaussian measurement $gg^*d\gamma(g)$ of total mass $I$. Its postprocessings on given labels are
$$
 M_i=\int f_i gg^*d\gamma,\qquad f_i\ge0,\qquad \sum_i f_i=1 .
$$
They form a compact convex set by weak-star compactness in $L^\infty$. Subtract the product positive cone to get a closed convex set. Its support function is finite only for positive tests, where it is $F$ by pointwise maximization. Thus separation and Theorem 2 place $(\eta E_i)$ in this downward closure for every POVM at the lower value of Theorem 1. Average each response over the independent radius with weight $\|g\|^2/d$ to use the Haar parent $d\,uu^*d\sigma(u)$ on unit vectors. Take products of responses conditional on $u$ for any finite family.

Conversely, for bases of ray projections $P_{xi}$ with probability weights $w_x$, any parent with marginals $M_{xi}$ gives
$$
 d\eta\le \sum_{xi}w_x\operatorname{tr}(P_{xi}M_{xi})
 \le d\max_{\|u\|=1}\sum_x w_x\max_i u^*P_{xi}u.
$$
Indeed each joint outcome selects one projection per setting, and the parent sums to $I$. A Haar basis gives expectation $H_d/d$ for each $u$: the maximum of $d$ independent mean-one exponentials has expectation $H_d$ by integrating $1-(1-e^{-z})^d$, and the independent squared radius has mean $d$. Uniform continuity on the compact product of unitary group and sphere permits finite quadrature uniformly in $u$. This proves the upper bound.

## 2. Two families of directions

Normalize $L=d$. Finite-dimensional semidefinite duality gives $Y\ge B_i$ with $\operatorname{tr}Y=d$ (both sides strictly feasible). Split an optimal measurement into rank-one effects $c_i v_i v_i^*$, repeating tests as needed and dropping unused ones, which can only decrease the maximum. Complementary slackness gives
$$
 \sum_i c_i v_i v_i^*=I,\quad c_i>0,\quad \|v_i\|=1,\quad Yv_i=B_i v_i.
$$
For $p_i=v_i^*Yv_i>0$, Cauchy–Schwarz gives $B_i\ge (Yv_i)(Yv_i)^*/p_i$. If $p_i=0$, then $Yv_i=0$. Set the rank-one lower test and the vector $y_i$ below to zero, without requiring $B_i=0$. Assume $F\le H_d$, since otherwise we are done. Then $\|Yv_i\|^2\le H_d p_i$ by taking expectations and $\operatorname{tr}Y^2\le d H_d$ by summation.

Set $t=\log d$, sufficiently large. Let $J$ equal $Y$ on eigenvalues at most $t^4$ and zero elsewhere. Thus $\operatorname{tr}(Y-J)\le d H_d/t^4$. Project $g$ onto this spectral subspace and apply conditional Jensen to the convex maximum of the rank-one forms. This yields
$$
 F\ge\mathbb E M,\qquad M=\max_i |y_i^*g|^2,\qquad y_i=Jv_i/\sqrt{p_i}.
$$
Put $\nu_i=\|y_i\|^2$, $q_i=|v_i^*y_i|^2$. Then
$$
 q_i\le\min(p_i,\nu_i),\quad \nu_i\le H_d,\qquad
 \sum c_i q_i\ge d(1-O(t^{-3})). \tag{1}
$$
Indeed $(v_i^*Jv_i)^2/p_i\ge2v_i^*Jv_i-p_i$. For $q_i\ge 1/2$ the directions $u_i=y_i/\sqrt{\nu_i}$ satisfy
$$
 \sum_{q_i\ge1/2}c_i u_i u_i^*\le4 J^2\le4t^8 I . \tag{2}
$$
This crude bound controls distant pairs. For nearly parallel pairs the sharp coefficient will come from the original frame.

## 3. Disk comparison

For unit vectors $u_i$ let $r_{ij}=|u_i^*u_j|<1$ for distinct indices. For thresholds $0<l\le l_i\le b$,
$$
 \left|\Pr\{\forall i,\ |u_i^*g|^2\le l_i\}
 -\prod_i(1-e^{-l_i})\right|
 \le C b\sum_{i<j}\frac{r_{ij}}{1-r_{ij}^2}
 \exp\left(-\frac{2l}{1+r_{ij}}\right). \tag{3}
$$
Here and below $C$ denotes absolute constants which may change. Interpolate the complex covariance from identity to the Gram matrix linearly with parameter $s$. In real coordinates the derivative of the Gaussian density is one half the contraction of the covariance derivative with the spatial Hessian, directly by Fourier transform. Only pairs of different disks occur and each coefficient is bounded by $r_{ij}$. Integrating over the disks, two integrations by parts give integrals over the two boundary circles with normal components of modulus at most one. Dropping the other disk constraints after taking absolute values leaves the bivariate complex density, bounded there by
$$
 \frac{\exp(-(l_i+l_j)/(1+s r_{ij}))}{\pi^2(1-s^2r_{ij}^2)}
$$
by its covariance eigenvalues. The product of circle lengths is at most $4\pi^2 b$. Integrate up to $s=1$ by continuity, since individual boundaries have probability zero. This also covers singular full Gram matrices.

## 4. Large variances have negligible weight

Write $\epsilon=80\log t/t$. The indices with $q_i\ge 1/2$ and $\nu_i>1+\epsilon$ have total $c$-weight at most $d/t^5$. Otherwise greedily select directions, deleting all remaining indices of absolute inner product greater than $t^{-6}$ with each selected one. By (2) each deletion including the chosen index costs at most $4t^{20}$. We can select $n=\lfloor d/t^{26}\rfloor$ directions. Use (3) at the common squared threshold $l=\log n-\log t$. The independent probability is at most $e^{-t}$ and the error is
$$
 O(t n^2 t^{-6} e^{-2l/(1+t^{-6})})=O(t^{-3}).
$$
Consequently $\mathbb E M\ge (1+\epsilon)l(1-O(t^{-3}))>H_d$, impossible.

Retain the indices
$$
 I_0=\{i:q_i\ge1-2/t,\ \nu_i\le1+\epsilon\}.
$$
For $z\in[t-3\log t,t+3\log t]$ put $a_i=\exp(-z/q_i)$ on $I_0$ and $W=\sum_{I_0}c_i a_i$. We have
$$
 W\ge d e^{-z}(1-O(t^{-2})),\qquad
 \max_{I_0} a_i\le t^{84}/d. \tag{4}
$$
Indeed $e^{-z/q}$ is convex for $0<q<z/2$, so the tangent $e^{-z}(1+z(q-1))$ is a lower bound throughout the retained range. It is negative below the lower cutoff. On the omitted high-variance set with $q_i\ge1/2$ its positive part contributes at most $O(d e^{-z}t^{-3})$ by Section 4's weight bound and $q_i\le H_d$. Sum the tangent using (1) and $\sum c_i=d$. The second estimate follows from $q_i\le1+\epsilon$.

## 5. Selecting columns without paying for near duplicates

Select a random $d$-subset $S$ of the full original index set with probabilities
$$
 |\det(\sqrt{c_i}v_i:i\in S)|^2 .
$$
Cauchy–Binet normalizes the law. Inclusion probabilities for singles and pairs are $c_i$ and $c_i c_j(1-|v_i^*v_j|^2)$ respectively: multiply each weight by $1+x_i$ and compare coefficients of $x_i,x_ix_j$ in $\det(I+\sum c_i x_i v_i v_i^*)$. This uses the distinct-column principle of alternating minor arguments [J,G].

Take $\delta=1000\log t/t$. In $S\cap I_0$ discard every index having another selected index there with $r_{ij}>1-\delta$. Call the survivors $R$. Each candidate in $I_0$ satisfies
$$
 1-|v_i^*u_i|^2=1-q_i/\nu_i=O(\delta).
$$
The distance $\sqrt{1-|v^*w|^2}$ on rays is the Hilbert–Schmidt distance of their projections divided by $\sqrt2$. Thus near neighbours have $1-|v_i^*v_j|^2=O(\delta)$ and their total $c_j$-weight for fixed $i$ is at most two by $\sum_j c_j |v_i^*v_j|^2=1$. The pair inclusion formula and union bound give
$$
 \mathbb E\sum_{i\in R}a_i\ge(1-O(\delta))W .
$$
Also $\mathbb E\sum_{i<j\in R}r_{ij}^2\le4dt^8$ by (2) and the pair formula. Outcomes with the latter sum above $dt^{120}$ have probability at most $4t^{-112}$. Always $\sum_R a_i\le t^{84}$ by (4), while $W\ge t^{-3}/2$. Thus some deterministic $R$ satisfies
$$
 \sum_R a_i\ge (1-O(\delta))d e^{-z},\quad
 \sum_{i<j\in R}r_{ij}^2\le dt^{120},\quad
 r_{ij}\le1-\delta\quad(i\ne j). \tag{5}
$$
The choice may depend on $z$, never on $g$.

## 6. The harmonic term

The event $M\le z$ forces $|u_i^*g|^2\le z/q_i$ for every $i\in R$. In (3) we can take $l=t-84\log t$ and $b=2t$. For $r_{ij}\le 1/10$ the sum of the correlations is at most $d^{3/2}t^{60}$ by (5) and Cauchy–Schwarz. Their error contribution is $O(t^{61}d^{3/2}e^{-2l/1.1})=O(t^{-6})$. There are at most $100dt^{120}$ other pairs, with denominators at least $\delta$ and
$$
 2l/(2-\delta)\ge t+350\log t
$$
for large $t$. Their error is also $O(t^{-6})$. Equations (3) and (5) now give throughout the window
$$
 \Pr(M\le z)\le \exp(-(1-C\delta)d e^{-z})+O(t^{-6}). \tag{6}
$$

Compare to the maximum of $d$ independent exponentials. On this window its distribution $(1-e^{-z})^d$ differs from $\exp(-d e^{-z})$ by $O(t^6/d)$, by expanding the logarithm. The integral of the difference between the two exponential envelopes on the whole real line is $-\log(1-C\delta)=O(\delta)$, by translation or substitution. Below the window down to zero use monotonicity and (6) at the lower endpoint, costing $O(t^{-5})$. Above it the independent maximum has integrated tail at most $t^{-3}$ by the union bound. Integrating the survival functions proves $\mathbb E M\ge H_d-O(\delta)$. This proves Theorem 2 and hence Theorem 1.

## 7. How many settings are needed?

The same asymptote holds already with $O(d(\log d)^2/\log\log d)$ settings. More generally, for $0<r<1$ and sufficiently large $d$ there are
$$
 k\le C d\,r^{-2}\log(t/r)
$$
bases with generalized visibility at most $(H_d+r)/d$.

For a unit vector $u$ and a Haar basis $P$ let $X=d\max_i u^*P_i u$. Its mean is $H_d$ and $X-t$ has uniformly bounded exponential tails. Indeed the one-coordinate squared modulus on the complex sphere has tail $(1-s)^{d-1}$ for $0\le s\le1$, by normalizing independent exponentials. A union bound gives $\Pr(X>t+z)\le e^{1-z}$ for $z\ge0$, using $t+z\le d$ or the trivial zero bound. For $0\le z\le t$ use independent mean-one exponentials with sum $S$ and maximum $A$. Since $X$ has the law of $dA/S$,
$$
 \Pr(X<t-z)\le \exp(-e^{z/2})+\Pr(S/d>1+z/(2t)).
$$
Indeed $(t-z)(1+z/(2t))\le t-z/2$. The second term is at most $\exp(-d z^2/(16t^2))$ by the exponential moment bound, using $v-\log(1+v)\ge v^2/4$ on $[0,1]$. This proves the asserted tails, treating $z\le1$ trivially. Consequently $\mathbb E e^{s(X-H_d)}\le e^{C s^2}$ for small absolute $|s|$, by Taylor expansion with the uniform exponential moment. For $k$ independent bases the probability that their average exceeds $H_d+r/2$ at one vector is at most $e^{-c k r^2}$.

Use a Euclidean net of mesh $\alpha=r/(16H_d)$ and size at most $(1+2/\alpha)^{2d}$ by packing balls. With the stated number of bases some realization satisfies the bound on the net. The square root of the average as a function of $u$ is a norm, by the triangle inequality for the Euclidean sum of the coordinate maximum norms. Its supremum on unit vectors is therefore at most its net maximum divided by $1-\alpha$. Thus the average is at most $(H_d+r/2)/(1-\alpha)^2\le H_d+r$ everywhere. Apply the basis test in Section 1 and take $r=(\log t)/t$ for the first assertion.

## Context and inputs

The constant is for generalized robustness in the visibility convention of [S. Designolle](https://arxiv.org/abs/2509.10381), allowing arbitrary additional noise. The benchmark comes from the harmonic value for orthonormal bases, familiar from [Wiseman, Jones and Doherty](https://arxiv.org/abs/quant-ph/0612147). For the distinct task of adding white noise see [Pretty-good simulation of all quantum measurements by projective measurements](https://arxiv.org/abs/2501.09339). The fixed four-setting qutrit problem of [Y. Sultan Abylkairov](https://github.com/OpenRSI-Foundation/physics-commons/issues/11558) motivated the question of one parent construction independent of outcome counts. No certificate is assumed here.

The sampling law in Section 5 is a projection determinantal process, see [Kulesza and Taskar](https://arxiv.org/abs/1207.6083). The use of simultaneous column independence was suggested by [J] An Ju, [Symmetry, ordered words and arithmetic at scalar saturation of multiplication tensors](https://hexagonmath.org/2612.13386v1), Section 2, and [G] D. Ganz, [The complexity of tensor subrank and border subrank](https://hexagonmath.org/2612.02495v1), Section 10.1. The two frames play different roles. Sampling the original columns suppresses close pairs even when truncation only gives a weak bound for the transformed frame.
