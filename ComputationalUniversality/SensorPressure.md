# A direct bound for the pressure of arithmetic sensors

The question is how much a tensor can gain by using new signals when congruences make those signals expensive. There is a short way to go from the finite-place comparisons to a bound on pressure itself. One optimizes a scalar parameter. The argument works at every admissible intercept vector, including ties between active facets.

The application uses OpenAI, *The extended Riemann hypothesis for Dedekind zeta functions* (11 December 2026), pp. 73–81. It replaces the differentiation and activation estimates between the common-sector comparison on p. 77 and the first batch estimate on p. 81. The local arithmetic comparison and the existence of the tensor functionals remain external inputs.

## The finite inequality

Write $x$ for a vector of real intercepts, grouped into blocks $j$. Let $e_j$ be the indicator vector of the whole block. Suppose the real function $B$ is continuous and coordinatewise nondecreasing on an open neighborhood of $x_0$. At each $x$ in that neighborhood suppose there are numbers $k_j\ge0$ with

$$
B(x+u e_j)\ge B(x)+u k_j,\qquad
B(x)\le\sum_j P_j k_j
$$

for small $u$ of either sign and fixed $P_j\ge0$. For a finite list of nonnegative vectors $v_l$ with positive weights $w_l$, put $\gamma=\sum_l w_l v_l$. Allow the list to depend on $x$. In block $j$ require $\gamma_i\ge G_j$ except on coordinates where $B$ is locally constant along that coordinate at $x$.

Suppose the same $k_j$ satisfy, for every real vector $\lambda$ and all sufficiently small $c>0$,

$$
0\le\sum_l w_l[B(x-cv_l)-B(x)]
+c\left[U+\sum_j\left(\lambda_j k_j+
D_j\log(1+\exp(h_j-\lambda_j))\right)\right]+o(c).
\tag{1}
$$

Here $U,D_j\ge0$ and $h_j$ are fixed. No uniformity in $x$ of the remainder or step size is needed.

**Proposition.** For every $\tau>0$,

$$
 B(x_0)\le \tau U+\tau\sum_j D_j
 \log\!\left(1+\exp(h_j-G_j+P_j/\tau)\right).
\tag{2}
$$

**Proof.** On a small closed ball about $x_0$, maximize $B(x)-M\|x-x_0\|^2$. For large $M$ the maximum is interior by boundedness. At this point $x$ one has $B(x)\ge B(x_0)$ and, with $a=2M(x-x_0)$,

$$
 B(x+y)-B(x)\le a\cdot y+M\|y\|^2.
$$

Testing positive coordinate directions shows $a_i\ge0$. Testing both signs on locally constant coordinates gives $a_i=0$ there. Testing both signs of $u e_j$ gives $a\cdot e_j=k_j$. Substitute $y=-cv_l$ in the upper bound, apply (1), divide by $c$ and send $c$ to zero at this fixed $x$. Thus

$$
\sum_j G_j k_j\le a\cdot\gamma
\le U+\sum_j\left(\lambda_j k_j+
D_j\log(1+\exp(h_j-\lambda_j))\right).
$$

Set $\lambda_j=G_j-P_j/\tau$. The remaining left side dominates $B(x_0)/\tau$. This proves (2). $\square$

**Exact numerical interpretation.** Write $H(p)=-p\log p-(1-p)\log(1-p)$ with endpoint values zero. The infimum of the right side of (2) is precisely

$$
 \max\left\{\sum_j P_j D_j p_j: \ 0\le p_j\le 1,\quad
 g(p):=\sum_j D_j[(G_j-h_j)p_j-H(p_j)]\le U\right\}.
\tag{3}
$$

Thus the best numerical bound is available by varying just one scalar, even with different gains, heights and excess read values. This equality concerns the aggregate budget alone. It makes no assumption that a tensor realizes the maximizing vector.

Indeed, differentiation gives $\log(1+e^z)=\max_{0\le p\le1}(zp+H(p))$, attained at $p=e^z/(1+e^z)$. Consequently the right side of (2) is the maximum over the box of
$\sum_j P_jD_j p_j+\tau(U-g(p))$, an upper bound for (3). Write $p(s)$ for the componentwise maximizers with $z_j=h_j-G_j+sP_j$, where $s=1/\tau$. At $s=0$ one has $g(p(0))=-\sum_j D_j\log(1+e^{h_j-G_j})\le0$. If every $D_j$ vanishes, the identity follows by taking $\tau$ to zero. Otherwise this last inequality is strict. If the limiting vector as $s\to\infty$ is feasible, it maximizes the objective because every coordinate with $P_j>0$ tends to one, and the bound tends to that objective since $g$ is bounded. If the limit is infeasible, continuity gives a finite $s>0$ with $g(p(s))=U$, again giving equality. In fact $d g(p(s))/ds=s\sum_j D_j P_j^2 p_j(s)(1-p_j(s))$, so the latter root is unique.

## Why the tensor pressure satisfies the hypotheses

Here are the precise dependencies of the application. Use the normalized limiting increment $B$ of §11.2.1, with finite data fixed before the scale $t$ tends to infinity along the chosen ultrafilter. Block $j$ consists of the intercepts of a sensor with profile $W_j=\min(f_j,g_j)$, where both clauses are maxima of affine functions. The previous sensors are fixed. Remark 7.13 gives continuity and monotonicity. A facet is inactive if nowhere does its value equal both its clause value and the nonnegative profile value $W_j$. Changing only this facet slightly leaves the positive part of the profile unchanged. Indeed any change would require activity at an intermediate value and the possible horizontal coordinates lie in a common compact interval. Thus $B$ is locally constant in that direction.

At each $x$ choose one sequence of nearly optimal characteristic-zero sectors, independently of $c$ and of the selected primes. Let $k_j$ be the limiting signal degree divided by $tN$, where $N$ is the number of copies, and $D_j$ an upper bound on the limiting first-clause tap degree in the same units. Lemma 11.1 allows $D_j=1/s_{0,j}$ if $f_j<\min(0,g_j)$ up to $s_{0,j}>0$. Shifting all intercepts of a block by $u$ changes the chosen rate by $u k_j$ in the limit and preserves the subtracted dummy pressure. This proves the support inequality. Lowering all blocks simultaneously until their profiles lie below previous reads gives the second inequality by Theorem 7.12 and (11.4). Take $P_j$ to bound the maximum positive excess over the previous read. One may use neighborhood suprema for these bounds and then shrink the neighborhood by continuity of the profiles in the uniform norm.

At a selected prime $p>m$ over $\mathbb Q$ let $w_p=1$ and $(v_p)_i=n_i(p)(p-1)\log(p)/p^2$ for the certified tags $0\le n_i(p)\le m$ of §11.2.2. A certificate is required on a closed neighborhood of the entire active set, with a strict read gap. These finitely many gaps persist locally by compactness. A facet that becomes inactive can have its tags set to zero. By (11.6) the local difference is bounded above by $B(x-cv_p)-B(x)$. The common-sector product inequality (4.4), applied as on p. 77 before taking $c$ to zero, therefore gives (1) with the bracket initially replaced by the normalized logarithmic norm bound at infinity. Neither comparison uses an intercept derivative.

For completeness, if the first-clause tap degree is $A$ and the signal degree is $K$, the single-entry estimate in Lemma 11.1 uses the product of binomial coefficients over copies. It is bounded by $\binom AK$ because these choices form a subset of all $K$-subsets of $A$ slots. For any $\lambda$,

$$
 e^{hK}\binom AK\le e^{\lambda K}(1+e^{h-\lambda})^A
$$

by retaining one term of the expansion. Here $e^h$ bounds the absolute signal value. The logarithm of the entry count is $O(N\log(2+t))$ for fixed data by weak composition counting, negligible after division by $tN$. Use the preceding estimate for each new block and a common bound $U$ for the old contributions. This proves (1) directly, including $K=0$ and $K=A$. The variables $\lambda_j$ change only the estimate on the same tensor.

## A logarithmic surplus suffices for the first batch over the rationals

Keep the geometry, low-sensor bound and tag eligibility of §§12.1–12.2.2. Thus $m\asymp X^{1/2-\delta}$ with $0<\delta<10^{-3}$ and $\xi=\delta/1000$. There are $O(n\log m)$ new sensors, with scales $S_j$ between $m^{-\xi}/X$ and $m^\xi/X$, and

$$
 U\le n m^{2+60\xi},\qquad P_j\le C S_j,\qquad D_j\le 2/S_j .
$$

Suppose every active facet can use tag $m$ on a set of eligible primes with
$$
 \sum_{p\ \mathrm{eligible}}\frac{p-1}{p^2}\log p
 \ \ge\ \log q + (2\xi+\epsilon)\frac{\log m}{m}
$$
for any fixed $\epsilon>0$, and $h_j\le m\log q+o(\log m)$ uniformly. This is a sufficient condition on already certified prime sets. The sets can differ from facet to facet. In the cited construction eligibility comes from Lemma 12.2 and trimming around a chosen dilation for each facet.

For large $m$ the gain $G_j$ exceeds $h_j$ by at least $(2\xi+3\epsilon/4)\log m$. Choose $\tau=4C m^\xi/(\epsilon X\log m)$. Then $P_j/\tau\le(\epsilon/4)\log m$. By (2) and $\log(1+y)\le y$,

$$
 \frac{B(x_0)}n\ll_{\epsilon,C}
 \frac{m^{2+61\xi}}{X\log m}
 + m^{2\xi} m^{-2\xi-\epsilon/2}=o(1),
$$

since $1/(1/2-\delta)>2+61\xi$. In particular the original excess $m^{-1+\xi}$ suffices. The logarithmic version also follows by retuning the free slope in the original Corollary 11.3. The contribution here is the direct estimate at all intercepts with an exact binomial cost.

This bounds only the first group of high sensors. The argument invokes no Riemann hypothesis to obtain the displayed prime surplus. It takes that surplus as a premise, as supplied in the contradiction setup by the manuscript's Lemma 3.3 under failure of the hypothesis. It neither verifies that lemma independently nor replaces the subsequent propagation, output recovery or tensor lower bound. An independent proof of the Riemann hypothesis would require those additional steps.

