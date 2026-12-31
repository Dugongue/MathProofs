# Sharp white-noise asymptotics for measurements of prescribed effective rank

## 1. Statement

Fix an integer $r\ge1$. In dimension $d\ge r$ over $\mathbb R$ or $\mathbb C$, consider all finite measurements (POVMs) with
$$
 E_i\ge0,\qquad \sum E_i=I,\qquad r\|E_i\|_{\rm op}\le\operatorname{tr} E_i.
$$
This last condition allows every multiple of a projection of rank at least $r$. Define $s_{d,r}$ as the largest visibility $\eta$ for which every finite family of these measurements is jointly measurable after replacing every effect by
$$
 D_\eta(E)=\eta E+(1-\eta)\operatorname{tr}(E)I/d .
$$
Joint measurability means that all the noisy measurements are marginals of one POVM on the joint outcomes.

**Theorem.** Write $\beta=1/2$ in the real case and $\beta=1$ in the complex case, $n=d/r$, and
$$
 b=\log n+(\beta r-1)\log\log n-\log\Gamma(\beta r).
$$
For fixed $r$, as $d\to\infty$,
$$
 (d-r)s_{d,r}=\frac{b+\gamma}{\beta}-r+o(1), \tag{1}
$$
where $\gamma$ is Euler's constant. A common Haar parent attains the lower estimate. Finite families of orthogonal decompositions into blocks of dimension $r$, with at most one enlarged block per setting, give the upper estimate.

For complex rank two the answer is $\log(d/2)+\log\log(d/2)+\gamma-2+o(1)$ after scaling by $d-2$. The $\log\log d$ improvement over rank one is unbounded. Merely refining each effect into rays before adding noise loses this term.

For complex isotropic states $\eta|\Phi_d\rangle\langle\Phi_d|+(1-\eta)I/d^2$, with $\Phi_d=d^{-1/2}\sum_j e_j\otimes e_j$, this is the steering threshold under the stated restriction on Alice. Indeed an effect gives the unnormalized conditional state $D_\eta(E)^{\mathsf T}/d$. A parent gives a hidden-state model by transpose and division by $d$. Conversely integrate the products of the setting response probabilities against the hidden-state measure and transpose and multiply by $d$.

**Prior results and method.** In the unrestricted complex case $r=1$, Huang [H] proves the stronger exact projective threshold $(H_d-1)/(d-1)$ in sufficiently large dimension, with $H_d$ the harmonic number. His Gaussian comparison and the idea of switching the winning outcome are important here. In particular the complex rank-one asymptote, even for generalized visibility [G], is already implied by his result. We treat higher-dimensional blocks, where distinct subspaces can have a large intersection and a pair of Gaussian projections can have canonical correlation one. We separate blocks in projection distance, keep the weighted probability of each label under control and compare the two leading scores to absorb signed errors. We claim asymptotic precision through the constant term, not exact equality at finite $d$.

## 2. Reduction and upper bound

A nonzero effect in our class, scaled to trace $r$, has eigenvalues in $[0,1]$ summing to $r$. It is a convex combination of rank-$r$ projections since any vertex of this sliced cube has integral entries (two fractional coordinates permit opposite variations). Thus it suffices to work with tight families
$$
 \sum_i c_i P_i=I,\quad c_i>0,\quad P_i^2=P_i=P_i^*,\quad
 \operatorname{tr}P_i=r,\quad p_i=c_i/n,\quad \sum_i p_i=1.
$$
Group the refined labels afterwards.

For the upper bound choose $\lfloor n\rfloor$ orthogonal blocks as above, and average their rotations under the orthogonal or unitary group. Testing each noisy effect against its original projection, summing and averaging over settings, gives at least $r+(d-r)\eta$ since $\sum_j(\operatorname{tr}P_j)^2\ge rd$. Any parent bounds this by $d$ times the largest, over unit vectors, average of the largest squared projection length. This follows by testing each joint outcome against the average of the projections it selects, then using total trace $d$. Finite quadratures approach the group average uniformly in the unit vector by compactness and continuity.


Writing a standard Gaussian of covariance $I$ as radius times uniform direction shows that this bound in the limit equals $1/\beta$ times the expected maximum of independent gamma variables of unit rate and shapes $\beta\operatorname{tr}P_j$. For shape $\alpha=\beta r$ the density and tail are asymptotic to $x^{\alpha-1}e^{-x}/\Gamma(\alpha)$. The maximum of $n+O(1)$ such variables minus $b$ therefore tends to the Gumbel law with distribution $\exp(-e^{-s})$. The upper tail for $s\ge0$ is bounded by $C e^{-s/2}$ by a union bound. The lower tail at $-s$ is bounded by $\exp(-c e^{s/2})$ for $0\le s\le b/2$ by independence, and by its value at $b/2$ until it vanishes at $b$. One extra variable of bounded shape does not change convergence or these bounds. Thus the centered mean tends to the Gumbel mean $\gamma$, proving the upper estimate.

It suffices to prove the lower estimate over the reals. Realification of complex matrices doubles $d,r$, preserving $n,\beta r$ and the noise convention. A real parent for the realifications can be averaged with its conjugate by the complex structure to obtain a complex parent. For a Haar parent on real unit vectors, applying this operation to each parent density gives exactly the realification of the complex Haar density (real dimension $2d$ and the averaged ray is half the projection onto the complex line).

## 3. Gaussian support and normalization

Henceforth $d,r$ are real dimensions, $g$ is a standard real Gaussian and
$$
 Z_i=\|P_i g\|^2/2,\quad Q_i=I-P_i,\quad
 t=\log n,\quad \alpha=r/2,\quad b=t+(\alpha-1)\log t-\log\Gamma(\alpha).
$$
Constants may depend on fixed $r$ only. Write $f,\bar F$ for the gamma density and survival function of $Z_i$.

Take arbitrary real symmetric tests $T_i$, subtracting their average $\sum p_iT_i$ from each so this average vanishes. Put
$$
 X_i=g^{\mathsf T}T_i g,\quad B=\mathbb E\max_i X_i,\quad
 a_i=\operatorname{tr}(P_i T_i)/r,\quad a=\sum_i p_i a_i .
$$
It suffices to prove $B\ge d\eta a$. Indeed the classical postprocessings of the Gaussian parent $gg^{\mathsf T}d\Gamma_d(g)$ with standard Gaussian law $\Gamma_d$ form a compact convex set (the response functions lie in a weak-star compact set in $L^\infty$). Its support value is $B$ by pointwise maximization. Testing the desired tuple gives $d\eta a$. Common test shifts affect both sides equally before centering. Separation gives exact membership. Averaging each response over the radius with weight $\|g\|^2/d$ then gives the Haar parent. Take products of responses conditional on the same unit vector to cover arbitrary finite families. Since $\max X_i\ge0$, assume $a>0$ and scale to $a=1$.


We may further subtract a common traceless symmetric matrix so that $\sum p_i Q_iT_iQ_i$ is scalar. Indeed on the traceless space the map $H\mapsto\sum p_i Q_i H Q_i$ preserves trace zero and differs from the identity by at most $3/n$ in Hilbert–Schmidt operator norm: expand and use $\sum p_iP_i=I/n$ and $\sum p_i\|P_iHP_i\|_{\rm HS}^2\le\|H\|_{\rm HS}^2/n$. Invert to remove the traceless part. The shift preserves $B$, $a=1$, and $\sum p_i\operatorname{tr}T_i=0$, so now
$$
 \sum_i p_i Q_i T_i Q_i=-I/n . \tag{2}
$$
The pointwise maximum need no longer be positive. On any branch we can still use a convex combination of the tests.

Set $L(x)=2x-r$. Conditional on $Z_i=x$, replace $g$ by
$$
 g_i(x)=\sqrt{2x}\,u_i+Q_i g,
$$
where $u_i$ is a uniform unit vector in the range of $P_i$ independent of $g$. Use independent $u_i$ across labels. Put
$$
 Y_i(x)=X_i(g_i(x))-L(x),\qquad
 m_i(x)=\mathbb E Y_i(x)=\operatorname{tr}T_i+L(x)(a_i-1).
$$
Thus $\sum p_i m_i(x)=0$ for every $x$. Define
$$
 D_i=|m_i(b)|+|a_i-1|+t\|P_iT_iP_i-a_iP_i\|_{\rm HS}
 +\sqrt t\|Q_i T_i P_i\|_{\rm HS}+\|Q_i T_i Q_i\|_{\rm HS},\qquad D=\sum_i p_iD_i .
$$

The following elementary estimates will be used repeatedly. For $x$ within $O(\log t)$ of $b$,
$$
 \|Y_i(x)\|_4\le C(1+|x-b|)D_i. \tag{3}
$$
For any fixed $A>0$ and $I=[b+A,b+A+1]$,
$$
 \int_I\mathbb E|Y_i(x)|\,dx\ge c_A D_i. \tag{4}
$$
Indeed the centered terms of $Y_i$ are the traceless spherical quadratic, the mixed spherical-Gaussian term, and the centered transverse Gaussian quadratic. They are pairwise orthogonal by independence and parity. Their $L^2$ norms are comparable to the last three terms in $D_i$ respectively, by rotational invariance (the spherical traceless form has second moment $2\operatorname{tr}H^2/(r(r+2))$ for matrix $H$). Each fourth norm is bounded by a constant times its second norm, by fixed dimension on the sphere, conditioning for the mixed term and expansion in independent centered Gaussian squares for the last term. Interpolation gives the corresponding first-norm lower bound. The absolute mean integrates to a norm of the two affine coefficients. This proves (3) and (4). For $x,y\in I$ the same expansion gives $\|Y_i(x)-Y_i(y)\|_1\le C_A|x-y|D_i$.


## 4. A random separated family

Let $\delta=t^{-1/4}$ and put
$$
 h_{ij}=r^{-1}\operatorname{tr}(P_iP_j),\qquad
 \rho_{ij}=\|P_iP_j\|_{\rm op}.
$$
Then $\sum_j c_j h_{ij}=1$ and $\rho_{ij}^2\le r h_{ij}$. Declare $N_i=\{j:h_{ij}>1-\delta\}$, including $i$, and put $L_i=\sum_{N_i}c_j\le L_*=(1-\delta)^{-1}$. Give each index an independent exponential clock of rate $c_i$. Select it into $S$ if first in $N_i$ and accepted by an independent coin of probability $L_i/L_*$. This gives
$$
 \Pr(i\in S)=c_i/L_*,\qquad
 \Pr(i_1,\ldots,i_k\in S)\le k!\prod_{j=1}^k(c_{i_j}/L_*) \tag{5}
$$
for distinct indices, with probability zero for any neighbouring pair. For the bound, order the specified arrivals. For each time gap up to the next specified arrival, no clock in the union of the remaining neighbourhoods may ring. Integrating the exponential densities over successive gaps thus divides the product of rates by the successive union weights, each at least the neighbourhood weight of the next arrival. Include the coin factors and sum over orders. Disjoint neighbourhoods give independent selections.

Let $M=\max_{i\in S}Z_i$ (zero for the empty set), $H(x)=\Pr(M\le x)$, $\mu=n/L_*$. The scores of two selected indices have zero tie probability, since distinct projections define distinct quadratics. We work on
$$
 W=[x_-,x_+]=[b-6\log\log t,b+30\log t].
$$
Here $n f(x), n\bar F(x)$ are both comparable to $e^{b-x}$. We claim that for some $\kappa>0$, uniformly on $W$,
$$
 \begin{aligned}
 H(x)&=\exp(-\mu\bar F(x))+O(t^{-\kappa}),\\
 \mathbb E\left[Y_i(x)1_{\{Z_j(g_i(x))\le x\ \forall j\in S\setminus\{i\}\}}\mid i\in S\right]
 &=m_i(x) H(x)+O(t^{-\kappa}D_i).
 \end{aligned} \tag{6}
$$
In the second line the claims also hold with $Y_i,m_i,D_i$ replaced by $1,1,1$ respectively. Exponents denoted by $\kappa$ may decrease a finite number of times. All estimates below are uniform in the frame and its length.


### Removing nearby indices

Call $j$ far from $i$ if $\rho_{ij}\le t^{-100}$. All remaining indices have total $c$-weight at most $rt^{200}$. Selection of the entire far family is independent of selection of $i$: intersecting neighbourhoods would imply $1-h_{ij}\le4\delta$ by the triangle inequality for $\sqrt{1-h}$, a scaled projection distance.

We detail a conditional tail estimate which also applies to partially intersecting blocks. Suppose $h_{ij}\le1-\delta$, $\rho_{ij}>1/2$, and $x\in W$. Some eigenvalue of $P_i Q_j P_i$ on the $i$-space is at least $\delta$. The squared component of $u_i$ along that eigenvector is below $t^{-1/4}$ with probability $O_r(t^{-1/8})$ by the spherical coordinate law (zero probability in dimension one). Otherwise
$$
 l=1-\|P_j u_i\|^2\ge t^{-1/2}.
$$
Write $P_j g_i(x)=\sqrt{2x}\,w+v$ with $w=P_j u_i$ and $v=P_j Q_i g$. The variance of $w^{\mathsf T}v$ is at most $l$, since $\|Q_iP_j u_i\|\le\|Q_j u_i\|$. The covariance of $v$ is a contraction of rank at most $r$. To exceed squared length $2x-O(1)$ one needs either $\|v\|^2\ge xl/2$ or $w^{\mathsf T}v\ge c\sqrt{x}l$. Both probabilities are $O_r(e^{-cxl})$. Thus the exceedance probability is $O_r(t^{-1/8})$. If $\rho_{ij}\le1/2$ the same argument with $l\ge3/4$ gives $O_r(e^{-ct})$. The estimates persist under changes of the deterministic projected mean by $O(t^{-10})$ and under any decrease of the Gaussian covariance in positive order.

Conditional on selection of $i$, the probability some nonfar competitor exceeds the level is $O(t^{-\kappa})$: apply (5), noting that $\rho_{ij}>1/2$ has weight at most $4r$ and selected neighbours are impossible. For the unconditioned maximum all nonfar indices together cost at most $rt^{200}\bar F(x)$. For the far indices replace $g_i(x)$ by the original $g$ in the event only. Outside $\|P_i g\|>4\sqrt t$ this changes projected lengths by $O(t^{1/2-100})$. A change of status requires an unconditioned length in a strip of this width at $\sqrt{2x}$, of probability $O(t^{-98}(\log t)^6/n)$ per index. Summation using (5) gives $O(t^{-\kappa})$. These probability errors cost $O(t^{-\kappa}D_i)$ in tested expectations by (3) and Cauchy–Schwarz.


### Removing transverse quadratic errors

Average $Y_i(x)$ over the sphere after the event replacement. Its deviation from $m_i(x)$ is now $g^{\mathsf T}Tg-\operatorname{tr}T$ with $T=Q_iT_iQ_i$. Test it against the indicator of all far selected balls. Gaussian integration by parts against a smooth product $f_0$ of radial cutoffs gives $\mathbb E[(Tg)\cdot\nabla f_0]$. Differentiate one factor at a time, bounding all others by one. At radius $s=\|P_j g\|$, the conditional mean norm of $P_jTg$ is at most $(1+s)\|P_j T\|_{\rm HS}$ by independent Gaussian projection. Use monotone radial cutoffs of shrinking transition width and derivative of absolute integral one. The density of the radius at $\sqrt{2x}$ is $\sqrt{2x} f(x)$. Averaging the bound over selections, the absolute error is at most
$$
 C t f(x)\sum_j c_j\|P_j T\|_{\rm HS}
 \le C t f(x)\sqrt n\,\|T\|_{\rm HS}
$$
by the frame identity. This proves the second line of (6), as well as its probability version.

By integrating the density of the unique winner, $H'(x)=\mu f(x)(H(x)+O(t^{-\kappa}))$ almost everywhere in $W$. The distribution is absolutely continuous there by the same winner formula. At $x_+$ the union bound costs $O(t^{-30})$. Integrate the differential equation backwards: an error bounded by $C t^{-\kappa}\mu f(y)$ contributes at most $C t^{-\kappa}$ since the integrating weight is $\exp(-\mu\int_x^y f)$ for $y\ge x$. This proves (6).

## 5. The baseline and its fallback

On $M\in W$ choose its winning label. Integrating the second identity in (6) against $\mu p_i f(x)\,dx$ and summing over labels cancels all $m_i(x)$ terms, since their weighted sum is zero. Thus the expected contribution of the deviations on this branch is $o(D)$, as $\mu\int_W f=O((\log t)^6)$. The reference score is $L(M)$.

On $M>x_+$ use probabilities $p_i$. The average test is a centered quadratic of Hilbert–Schmidt norm at most $C(1+D)$ by (3)'s block decomposition, $a=1$ and $\sum p_i|a_i-1|\le D$. This branch costs $o(1+D)$ by Cauchy–Schwarz.


On $M<x_-$ we need a score close to $L(x_-)$, since a mere probability bound $o(1)$ would lose too much. Use all indices with scores in $J=[x_-,x_-+1]$, choosing proportionally to $c_i$. If their total weight is less than half its expectation $\lambda=n\int_J f\asymp(\log t)^6$, use probabilities $p_i$ instead.

The latter exception has probability at most $e^{-c\lambda}$. Indeed the geometric Gaussian Brascamp–Lieb inequality gives
$$
 \mathbb E\prod F_i(P_i g)^{c_i}\le \prod(\mathbb E F_i(P_i g))^{c_i}.
$$
For completeness, evolve bounded smooth positive factors bounded away from zero by the standard Ornstein–Uhlenbeck semigroup on their spaces. For their logarithms $h_i$ the time derivative is the generator applied to $h_i$ plus $\|\nabla h_i\|^2$. Differentiating the integral of the product and integrating the generator by parts leaves the product times
$\sum c_i\|\nabla h_i\|^2-\|\sum c_i\nabla h_i\|^2\ge0$,
since the row of inclusions weighted by $\sqrt{c_i}$ is a coisometry. The limit gives the inequality by Gaussian mixing, with bounded indicator functions obtained by smoothing. Apply this to $\exp(-1_{\{Z_i\in J\}})$ and use exponential Markov.

Uniformly conditional on $Z_i=x\in J$, even without requiring $i\in S$, the chance $M<x_-$ is $O(t^{-\kappa})$: retain only the far selected competitors, use the same unconditioned replacement and strip estimate as in Section 4 at threshold $x_-$, and restore the missing indices in the unconditioned law. Then use (6). By (3) and Cauchy–Schwarz the expected absolute deviation cost on the fallback branch is bounded, outside the small-weight exception, by
$$
 \frac{2}{\lambda}\sum_i c_i\int_J f(x)\,C(1+|x-b|)D_i\, t^{-\kappa/2}\,dx=o(D).
$$
The exception costs $o(1+D)$ even after including the reference score, by the exponential estimate and the same centered quadratic bound.

Consequently the expected score of this rule is at least
$$
 2(b+\gamma)-r-o(1)-o(1)D . \tag{7}
$$
Indeed the clipped maximum on $[x_-,x_+]$ minus $b$ has mean $\gamma+o(1)$. The error in (6) integrates to $o(1)$ over that window. For $\exp(-\mu\bar F(x))$ the centered limit is Gumbel since $\mu/n\to1$, with the same integrable tail bounds as in Section 2 on the window. Below $x_-$ our replacement reference is at least $L(x_-)$ except on the small-weight exception, and above $x_+$ even discarding the clipped reference costs $o(1)$.


## 6. Gain from switching outcomes

We show that switching to a second high score when beneficial adds at least $c D-C$ in expectation, with $c>0$. A bounded subtraction suffices. Combined with (7), this will absorb the small factor multiplying $D$ even when the tests are very large.

Take a large fixed $A>1$ and $I=[b+A,b+A+1]$. First consider ideal high points $g_i(x),g_j(y)$ constructed with the **same** background $g$ and independent uniform directions. At equal scores $x=y$,
$$
 \sum_{i,j}p_i p_j\mathbb E(Y_j(x)-Y_i(x))_+
 \ \ge\ \tfrac12\sum_i p_i \mathbb E|Y_i(x)|-O(n^{-1/2}). \tag{8}
$$
Take independent label and direction draws conditional on $g$, using independent copies also for a repeated label. By (2) their common conditional mean is $-(\|g\|^2-d)/n$. Exchangeability and the triangle inequality prove (8). Integrating gives at least $c_0 D/(1+A)-O(n^{-1/2})$ by (4). The indicated dependence follows since the first absolute moment of an affine function on $[A,A+1]$ controls its slope and its value at $A$ with absolute constants. In these comparisons take $t$ sufficiently large after fixing $A$.

We record why the actual two-score law permits this comparison. Call an ordered pair distant if $\rho_{ij}\le t^{-100}$. Dropping nondistant pairs costs $o(1)D$ in (8), since at fixed $i$ their $p_j$-mass is at most $rt^{200}/n$, and (3) holds. Distant indices have disjoint neighbourhoods and are selected with joint probability $c_i c_j/L_*^2$.

Given two scores $x,y\in I$, for distant pairs the joint density including the two directions is $(1+O(t^{-99})) f(x)f(y)$ against independent uniform directions and $dx\,dy$. To see this, take orthonormal column matrices of the subspaces and concatenate them as $U$. The covariance $U^{\mathsf T}U$ differs from identity by at most $t^{-100}$ in operator norm. The density ratio follows from the Gaussian formula since the squared length of the given coordinates is $2(x+y)$. With $z$ the concatenated specified coordinate vectors, the conditional Gaussian can be realized as
$$
 g_{ij}=g+U(U^{\mathsf T}U)^{-1}(z-U^{\mathsf T}g).
$$


In the $i$-test we can replace $X_i(g_{ij})$ by $X_i(g_i(x))$ at mean absolute cost at most
$$
 Ct\big(\|T_i P_j\|_{\rm HS}+t^{-100}\|T_i\|_{\rm HS}\big).
$$
Indeed the added vector is $\sqrt{2y}u_j-P_jg$ plus an error in the span of $U$ of second norm $O(t^{1/2-100})$. Expand the quadratic and use Cauchy–Schwarz with the second norms of $P_j T_i g_i(x)$ and $T_i g_i(x)$, bounded by $C\sqrt t$ times the respective matrix norms. Since $\sum_j p_j\|T_iP_j\|_{\rm HS}^2=\|T_i\|_{\rm HS}^2/n$ and $\sum p_i\|T_i\|_{\rm HS}\le C(1+D)$, the integrated cost with pair weights $p_i p_j$ is $o(1)(1+D)$. The other test has the same bound. Thus we can use the ideal gains even with an additional event indicator, evaluated on the original conditional sample. The density error is also $o(1)(1+D)$.

### A third competitor

We need the two indicated indices to be the only selected ones above $b+A$. Let $q_{ij}$ denote the probability of a third such index given both selections and specified $x,y\in I$ in the ideal direction and background law, using $g_{ij}$ for the third test's projection score. Uniformly in $i$ and in $x,y$,
$$
 \sum_{j\text{ distant}}p_j q_{ij}\le C e^{-A}+o(1), \tag{9}
$$
and the same holds with $j$ fixed. Here $C$ can be taken independent of $A$.

Indeed (5) gives a conditional inclusion bound $6c_l/L_*$ for a third label $l$. If $l$ is far from both, its projected conditional mean has norm $O(\sqrt t\,t^{-100})$ and covariance at most the identity. The triangle inequality and the gamma tail bound give probability at most $Ce^{-A}/n$ of exceeding the level. If $l$ is nonfar from precisely one, say $i$, the mean differs from $\sqrt{2x}P_l u_i$ by $O(\sqrt t\,t^{-100})$ and its covariance is bounded by $P_l Q_i P_l$. Section 4 gives $o(1)$ in total, using the weight bounds there and excluding neighbours. If $l$ is nonfar from both, the total weight averaged over $j$ is at most $(rt^{200})^2/n$: sum over $l$ nonfar from $i$ and then $j$ nonfar from $l$. This proves (9).


### Completing the switch

On a distant pair with $x>y$ in $I$ and no third selected score above $b+A$, the baseline chooses $i$. Switch to $j$ if that improves its test value. These events for ordered pairs are disjoint. In ideal variables the improvement is
$$
 [Y_j(y)-Y_i(x)+2(y-x)]_+ .
$$
Removing events with a third competitor costs in the $p_i p_j$ average at most
$$
 C(1+A)(1+D)\big(C e^{-A}+o(1)\big)^{1/2}
$$
at each $x,y$, by (3), Cauchy–Schwarz and both versions of (9). For example the $D_i$ contribution sums using $\sum_j p_j\sqrt{q_{ij}}$ on distant pairs.

Restrict to $x\in I$ and $x-\varepsilon<y<x$ with $y\in I$. Replacing $Y_j(y)$ by $Y_j(x)$ costs at most $C_A\varepsilon D$ per unit area after averaging, and the reference difference costs at most $2\varepsilon$. The strip misses length at most $\varepsilon$ of the $x$ interval at each fixed difference, at cost $O_A(\varepsilon D)$ in (8). Throughout the strip the factor $\mu^2 f(x)f(y)$ is between $c e^{-2A}$ and $C e^{-2A}$ for large $t$, with positive bounds depending only on $r$. This is the density factor converting the pair weights to actual selection and score probabilities. Use the lower bound for the nonnegative equal-score gain and the upper bound for absolute errors.

Choose $A$ first so the third-competitor coefficient of $D$ after removing the common factor $e^{-2A}$ is less than half the lower coefficient from (8), possible by exponential decay versus $1/(1+A)$. Then take $\varepsilon>0$ sufficiently small and finally $t$ sufficiently large. Integration over the strip gives a gain at least $cD-C$, as asserted.

## 7. Conclusion

All selection rules give lower bounds on $B$. When $D$ is larger than a sufficiently large fixed constant, the gain from Section 6 dominates the error in (7). When $D$ stays below that constant, (7) itself has error $o(1)$. All bounds are uniform in the finite frame and the tests. Thus $B\ge2(b+\gamma)-r-o(1)$ under our normalization, as required for the real case since $d/(d-r)=1+O(1/d)$. Realification proves the complex case. This finishes (1).


## 8. Simultaneous growth of dimension and number of settings

There is a sharp comparison with the rules of [Selected, Sections 1 and 7](Selected.md) without taking an iterated limit. Write $U_g,U_w$ for the infimal optimal generalized and white-noise visibilities over $k$ settings of weighted rank-$r$ projections, and $S_g,S_w$ for the corresponding best universal visibilities with a kernel seeing just the selected projections, multiplied by the product of their weights. Generalized visibility means each marginal dominates the specified effect times the visibility. The unrestricted infima are unchanged for the whole effective-rank class by refinement.

**Corollary.** For fixed $r$ over either field, if $k/(d\log^2 d\log\log d)\to\infty$, then
$$
 \begin{aligned}
 dU_g&=(b+\gamma)/\beta+o(1),&
 dU_w&=(b+\gamma)/\beta-r+o(1),\\
 dS_g&=r+1/\beta+o(1/\log d),&
 dS_w&=1/\beta+o(1/\log d).
 \end{aligned}
$$
In particular
$$
 U_w/S_w=b+\gamma-\beta r+o(1),\qquad
 U_g/S_g=(b+\gamma)/(\beta r+1)+o(1).
$$
The coefficient of $\log\log n$ in the first ratio depends on the rank even though the restricted white-noise limit is independent of it.

**Proof.** The lower bounds use (1), the inequality $D_\eta(E)\ge(\eta+(1-\eta)r/d)E$, and the two explicit Haar rules of [Selected, Section 7](Selected.md). We prove the upper bounds using a net of mesh $\epsilon=(\log d)^{-2}$ of the unit sphere with log cardinality at most $B=2d\log(1+2/\epsilon)$. Put $v=\sqrt{B/k}=o(1/\log d)$. For any positive operator its largest quadratic form on the net is at least $1-2\epsilon$ times its norm. This follows by expanding the difference at two unit vectors.

For the restricted rules let $P$ be a Haar rank-$r$ projection and put $X=u^*Pu$ for a fixed unit vector. Then
$$
 \mathbb E(dX)^m=d^m(\beta r)_m/(\beta d)_m\le(\beta r)_m/\beta^m,
$$
where the parentheses are rising factorials, by the beta law. Thus $dX$ has uniformly bounded exponential moments at small fixed positive parameters. Weight a Haar measurement by $\exp(vdX)$. The operator
$$
 (d/r)\mathbb E[P\exp(vdX)]
$$
has largest eigenvalue $L=(d/r)\mathbb E[X\exp(vdX)]$ along $u$ by symmetry and positive covariance of $X$ and its increasing tilt. Indeed the other eigenvalue is the remaining trace divided by $d-1$. Taylor expansion with the moment bound gives $\log L\le v d p_r+C_r v^2$, where $p_r=(\beta r+1)/(\beta d+1)$.

Choose a **single** finite cubature matching the untilted operator and all the tilted operators for the finite net, by convex hull in finite dimension. For each net point the tilted measurement divided by $L$ can be completed by rank-$r$ projections, since the remainder is a nonnegative multiple of the projection onto $u^\perp$. Use the original cubature as input in each slot. By the old-label argument of [Selected, Section 2](Selected.md), under the normalized trace law of the output tuple with average selected projection $\bar P$,
$$
 \mathbb E\exp(vkd\,u^*\bar P u)\le L^k
$$
for each net point. In particular no measurability of the kernel is necessary. Jensen and the net bound give
$$
 (1-2\epsilon)d\mathbb E\|\bar P\|\le d p_r+C_r v+B/(kv).
$$
As in that argument, testing the marginals lower bounds the left side by $(1-2\epsilon)d$ times the guaranteed score, which is the visibility for generalized noise and for white noise is $r/d+(1-r/d)\eta$. This gives both restricted estimates.

For the unrestricted upper bounds sample $k$ independent rotations of the block decomposition of Section 2. For any fixed unit $u$ put $Y=d\max_j u^*P_j u$ for one setting. Its law is independent of $u$ and $\mathbb E Y=(b+\gamma)/\beta+o(1)$ by Section 2. The moment bound above with ranks at most $2r$ and a union bound give $\Pr(Y>z)\le\min(1,C_r d e^{-c_r z})$. Hence $Y/\log d$ has bounded exponential moment at some fixed positive parameter, by integrating the tail above a sufficiently large multiple of $\log d$. For $s=v/\log d$ we have $\log\mathbb E e^{sY}\le s\mathbb E Y+C_r v^2$ by Taylor expansion. Jensen and the exponential sum over the net now bound the expected maximum of the empirical averages over the net by
$$
 \mathbb E Y+C_r v\log d+B/(ks)=\mathbb E Y+o(1).
$$
The supremum over the sphere increases the bound by at most the factor $(1-2\epsilon)^{-1}$, since the empirical average is the maximum of positive quadratic forms indexed by choices of one block per setting. This costs $o(1)$. Some family therefore meets this bound. The block tests of Section 2 give lower scores $d\eta$ for generalized and $r+(d-r)\eta$ for white noise. An enlarged block can be split into weighted rank-$r$ projections within its range by the sliced-cube argument, since any successful parent of the refinement would coarsen. This proves the corollary. $\square$

## References and distinctions

* [H] Xiapeng Huang, [The exact steering threshold of isotropic states in sufficiently large dimension](https://doi.org/10.5281/zenodo.25527029), Theorems 1 and 2. We use the Gaussian support formulation and compare switching gains as in that work. Its determinant sampling of individual rays is replaced here by random priority selection in the projection metric. No external formalization or numerical certificate is required for (1).
* [G] [The harmonic asymptote for incompatibility of arbitrary quantum measurements](../VisibilityAndSubrank/Harmonic.md), for the generalized visibility formulation. In complex dimension with $r=1$, Huang's lower endpoint gives generalized visibility at least $\eta+(1-\eta)/d=H_d/d$ by the operator inequality $E\le(\operatorname{tr}E)I$, and the basis upper bound matches.
* H. M. Wiseman, S. J. Jones and A. C. Doherty, [Steering, Entanglement, Nonlocality, and the EPR Paradox](https://arxiv.org/abs/quant-ph/0612147), for the projective benchmark. M. Kotowski and M. Oszmaniec, [Pretty-good simulation of all quantum measurements by projective measurements](https://arxiv.org/abs/2501.09339), Proposition 5, give a general visibility bound of the correct leading order.
* See also [the rank-one comparison with an explicit error rate](White.md) and [selected-outcome rules](Selected.md). The Haar response here may depend on the entire setting, a freedom essential to interpreting the visibility.
