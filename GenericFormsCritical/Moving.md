# A sublinear margin above half the dimension

**Theorem.** For every integer $m\ge2048$ over a field of characteristic zero, take $m$ general quadrics in $m+1$ variables. In their quotient $A$ let $f_j$ be general forms of any finite list of degrees
$$
e_j\ge\frac m2+\frac32 m^{3/4}.
$$
Then the maps $\bigoplus_j A_{T-e_j}\to A_T$ given by multiplication and summation have maximal rank simultaneously for all $T$, and
$$
\operatorname{Hilb}_{A/(f_j)}(s)=
\left[\frac{(1-s^2)^m\prod_j(1-s^{e_j})}{(1-s)^{m+1}}\right]_+ ,
$$
with truncation from the first nonpositive coefficient onward.

We refine the low frequency estimate of [Arbitrary mixed lists above half the dimension after quadrics](Walsh.md), retaining its notation and equation numbers. The proof takes place over the complex numbers and uses the same descent as that article.

## Two estimates on the sign cube

Take $0<\varepsilon<1/2$, $B=1/2-\varepsilon$, $\rho=2\sqrt{B(1-B)}$ and $t\le Bm$. We improve (9) to
$$
\theta_J=\frac{|\mathcal B_t\cap(\mathcal B_t\triangle J)|}{H(t)}
\le 2\rho^{|J|}. \tag{12}
$$
Indeed the intersection is invariant under $A\mapsto A\triangle J$. For at least half its members, $|A\cap J|\ge|J|/2$. Choose $A$ uniformly in the ball and condition on $|A|=s\le t$. For $q>1$, expansion over subsets of $J$ gives
$$
\mathbb E[q^{|A\cap J|}\mid |A|=s]
=\sum_{L\subseteq J}(q-1)^{|L|}\Pr(L\subseteq A\mid |A|=s)
\le (1+(q-1)B)^{|J|}.
$$
Each inclusion probability is at most $(s/m)^{|L|}$ by sampling without replacement. Taking $q=(1-B)/B$ and applying Markov's inequality proves (12).

With $\widehat g_J=N^{-1/2}\sum_v g(v)\chi_J(v)$ for $N=2^m$, we also use the Bonami–Beckner inequality
$$
\sum_J \rho^{|J|}|\widehat g_J|^2
\le N\left(\frac1N\sum_v|g(v)|^{1+\rho}\right)^{2/(1+\rho)} \tag{13}
$$
for real functions on the cube. Here is a proof. Write $p=1+\rho$. On a single sign the operator taking $a+bx$ to $a+\sqrt{\rho}\,bx$ is a contraction from $L^p$ to $L^2$ with uniform probability. This follows from
$$
(a^2+(p-1)b^2)^{p/2}\le (|a+b|^p+|a-b|^p)/2.
$$
It suffices to take $a\ge b\ge0$ since placing the larger absolute value first increases the left side. For $a>0$ divide by $a^p$. The even terms of the binomial expansion on the right in $b/a<1$ are nonnegative, and the first two of them bound the left side from above by concavity of the power $p/2$. Continuity gives the endpoint. The contraction tensorizes. Indeed apply the operator on all but the last coordinate by induction and then use
$$
\|u\|_{L^2_y(L^p_x)}\le\|u\|_{L^p_x(L^2_y)}
$$
by Minkowski for $2/p\ge1$, where $y$ is the last coordinate and $x$ collects the others. More explicitly, if $T_x,T_y$ are the operators on those coordinates, then
$$
\|T_xT_y g\|_2\le\|T_y g\|_{L^2_y(L^p_x)}
\le\|T_y g\|_{L^p_x(L^2_y)}\le\|g\|_p.
$$
The tensor product multiplies each character by $\rho^{|J|/2}$, giving (13) by Parseval.

## The fourth moment with a moving margin

Suppose the rank dimension bound (1) of the companion article fails. In its notation $H=H(t)$, $D$ satisfies (2) and $\ell_v$ satisfies (7). Put $\kappa=(1-\rho)/(1+\rho)$. Combining (8), the exact Walsh eigenvalues there, (12) and (13) gives
$$
\begin{aligned}
\mathbb E\operatorname{tr}((Z^*Z)^2)
&\le \frac{4H}N\sum_J \rho^{|J|}|\widehat\ell_J|^2\\
&\le 4H\left(\frac1N\sum_v\ell_v^{1+\rho}\right)^{2/(1+\rho)}\\
&\le\frac{16ND}{H}(D/N)^\kappa .
\end{aligned}
$$
Indeed $0\le\ell_v\le 2N/H$ and $\sum_v\ell_v\le 2ND/H$ by (7). Substituting this fourth moment in (4) and using $rN/H<2D$ from (2) yields
$$
(D_{\rm low}/D)^2\le 8\sqrt2\,(D/N)^{\kappa/2}.
$$
We have $\kappa=4\varepsilon^2/(1+\rho)^2\ge\varepsilon^2$. Also $D/N\le2\exp(-2m\varepsilon^2)$ by (2) and the entropy bound $(1-h(1/2-x))\log 2\ge2x^2$, obtained by integrating the second derivative $1/(1/4-x^2)\ge4$ twice. Therefore
$$
(D_{\rm low}/D)^2\le16\exp(-m\varepsilon^4).
$$
By (6) and the same entropy bound with $\delta=\varepsilon/2$, the total remaining share satisfies
$$
\sum_{k>K}D_k/D\le2(m+1)^3\exp(-m\varepsilon^2/4).
$$

Take $\varepsilon=(3/2)m^{-1/4}$. For $m\ge2048$ we have $\varepsilon<1/2$ and $m\ge8/\delta^2$, as required for (7). The first bound is $16\exp(-81/16)<1/4$. The second bound is $2(m+1)^3\exp(-9\sqrt m/16)<1/2$, since it is below $1/2$ at $2048$ and has negative logarithmic derivative thereafter. The shares cannot sum to one. This proves (1), and the incidence, high-degree and truncation arguments of the companion proof apply without change.