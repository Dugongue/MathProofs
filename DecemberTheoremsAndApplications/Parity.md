# Two numerical consequences of level-four independence

**Status.** Informal implications of the level-four basis assertion below. The independence input comes from the separate [conditional argument on Catalan’s constant and alternating sums](Cyclotomic.md). Neither assertion is attributed directly to the OpenAI preprints.

Write $C_w$ for the rational span of convergent weight-$w$ multiple zeta values colored by fourth roots of unity. We use increasing indices $0<n_1<\cdots<n_d$, positive exponents $k_j$ summing to $w$ and numerators $\prod_j c_j^{n_j}$ with $c_j\in\{1,-1,i,-i\}$. The last color must differ from $1$ when $k_d=1$. We use the following precise input. The family
$$
 (2\pi i)^p I_a(i),\qquad p+|a|=w,
 \qquad I_a(i)=\sum_{0<n_1<\cdots<n_r}
 \frac{i^{n_r}}{n_1^{a_1}\cdots n_r^{a_r}}
$$
with $I_\varnothing(i)=1$ spans $C_w$ over $\mathbb Q$ and is independent over $\mathbb Q(i)$. The spanning statement is [Deligne, Theorem 6.1](https://www.numdam.org/article/PMIHES_2010__112__101_0.pdf). The independence statement is essential.

## Even and odd depths cannot cancel

[Kaneko and Tsumura, p. 5](https://arxiv.org/pdf/2208.05146), predict that the rational spans of even-depth and odd-depth $\widetilde T$-values are disjoint. [Otsuka, Remark 5.12](https://arxiv.org/pdf/2404.01678), explains its connection to the period conjecture. The assertion in weight $w$ follows just from $C_w\cap iC_w=\{0\}$, which holds by the independence input since rational plus purely imaginary rational coefficients can add to zero only separately.

Indeed, by definition
$$
 \widetilde T(k_1,\ldots,k_d)=
 2^d\sum_{\substack{0<n_1<\cdots<n_d\\n_j\equiv j\pmod2}}
 \frac{(-1)^{(n_d-d)/2}}{n_1^{k_1}\cdots n_d^{k_d}}.
$$
After multiplication by $i^d$, the numerator sign becomes $i^{n_d}$. Replacing the parity restrictions by factors $1+(-1)^{n_j-j}$ and absorbing $2^d$ gives a rational combination of colored sums with last color $i$ or $-i$. Thus even depth lies in $C_w$ and odd depth in $iC_w$. Consequently $d_w=d_{w,\mathrm{ev}}+d_{w,\mathrm{od}}$ in the authors’ notation. The doubling and equal-dimension patterns also mentioned in their table are separate questions.

## The dimension of alternating multiple mixed values

The full space $A_w$ of convergent alternating multiple mixed values of weight $w\ge1$ has rational dimension $2^w$. This is the full-space assertion in [Xu, Yan and Zhao, Conjecture 5.12(ii)](https://arxiv.org/pdf/2208.09593) and the conditional conclusion of [Otsuka, Corollary 5.16](https://arxiv.org/pdf/2404.01678). We give a direct basis argument, keeping the original convergence restriction in Xu, Yan and Zhao, pp. 3–4. These values impose a specified parity on each index and optionally alternate the sign on successive terms of that parity. When $k_d=1$ the last index must carry this alternating sign. Factors of two and constant signs do not affect spans.

Let $K=\mathbb Q(i)$. Period-four functions of an index are $K$-linear combinations of the four characters $n\mapsto c^n$. An alternating sign on one parity class uses only $i^n$ and $(-i)^n$. Thus $KA_w\subseteq KC_w$. Conversely, any colored sum with final color $\pm i$ belongs to $KA_w$ by splitting each index according to parity. On either parity, such a last color is a constant multiple of a sign alternating with step two, preserving convergence.

To cover the whole basis including the powers of $2\pi i$, note that
$$
 2\pi i=4\big(\operatorname{Li}_1(i)-\operatorname{Li}_1(-i)\big).
$$
Represent $I_a(i)$ by an iterated integral from zero to one with successive blocks $\omega_i\omega_0^{a_j-1}$, where $\omega_c=c\,dt/(1-ct)$ for $c=\pm i$ and $\omega_0=dt/t$. The formula follows by geometric series up to a real endpoint less than one and passage to the limit. In a shuffle of these words with the words for $\operatorname{Li}_1(\pm i)$ the first differential is always $\omega_i$ or $\omega_{-i}$. If a shuffled word has blocks $\omega_{b_j}\omega_0^{k_j-1}$ in increasing integration order, expanding the forms gives numerator
$$
 b_1^{n_1} b_2^{n_2-n_1}\cdots b_d^{n_d-n_{d-1}}.
$$
Thus all colors are fourth roots and the last is $b_d=\pm i$. All the products in the basis therefore lie in $KA_w$. This proves equality of the $K$-spans.

The number of basis elements is $1+\sum_{j=1}^w2^{j-1}=2^w$. Since the elements of $A_w$ are real, rational independence among them is equivalent to $K$-linear independence by real and imaginary parts. Hence $\dim_{\mathbb Q} A_w=2^w$. No dimension assertion about the subspace with prescribed parity of the smallest index is needed.
