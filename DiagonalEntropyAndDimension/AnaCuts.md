# Dimension from coordinate entropy cuts, including exact overlaps

**Scope.** Homogeneous diagonal self-affine probability measures in arbitrary dimension with arbitrary real translations and pairwise distinct absolute contraction ratios. The result computes the dimension from the random walk entropies of all coordinate projections. It allows coincidences at every depth, including exact overlaps of the full maps. It is a mathematical formula. Computability requires additional arguments.

## 1. Statement

Take logarithms in base two. Let $X=\sum_{i\ge0}A^i B_i$ where $A=\operatorname{diag}(\lambda_1,\ldots,\lambda_d)$,
$1>|\lambda_1|>\cdots>|\lambda_d|>0$, and the $B_i$ are independent copies of a finitely supported random vector. Put $\mu=\mathcal L(X)$, $\chi_j=-\log|\lambda_j|$, $c(S)=\sum_{j\in S}\chi_j$ and $[j]=\{1,\ldots,j\}$. For $S\subseteq[d]$ let
$$
 h(S)=\lim_{n\to\infty}\frac1n H\left(\pi_S\sum_{i<n} A^i B_i\right),
 \qquad
 e(S)=\min_{T\subseteq S}\{h(T)+c(S\setminus T)\}.
$$
Here $\pi_S$ selects coordinates and $H$ denotes discrete Shannon entropy after merging equal outcomes. The limit exists by subadditivity. Empty-set values are zero.

**Theorem.** For every $S$,
$$
 I(B_0;\pi_S X)=e(S).
$$
In particular,
$$
 \dim_H\mu=\sum_{j=1}^d\frac{e([j])-e([j-1])}{\chi_j}.
$$
Full dimension holds exactly when $h(S)\ge c(S)$ for every $S$.

In the plane the information retained per step in both coordinates equals
$$
 \min\{h(12),\,h(1)+\chi_2,\,h(2)+\chi_1,\,\chi_1+\chi_2\}.
$$
Thus it is possible for a projection onto the faster contracting axis to constrain the dimension even when the slower projection already has full dimension. For example, take $\lambda_1=1/2,\lambda_2=1/4$ with independent coordinates. In the first use four equiprobable digits $0,1,\sqrt2,1+\sqrt2$ and in the second two equiprobable digits $0,1$. The first walk records two independent binary strings by rational independence, so the three walk entropies are $2,1,3$. The cut through the second projection gives $e(12)=2$ and the dimension is $3/2$.

The dimension formula in terms of projection information is Feng–Hu's. The case of no exact overlaps in each coordinate is Rapaport's Theorem 1.2. Our proof uses his Bernoulli content and entropy increment estimates directly, including their deep inputs. The extra steps are a saturation argument with the actual walk entropy, and independent supplementary digits chosen by a supermodular optimization. The latter step turns full-dimensional conclusions into exact information identities in every dimension.

## 2. Information at rectangular scales

For $S$ use the rectangular grid $E_n^S$ of side lengths $2^{-\lfloor n\chi_j\rfloor}$ in coordinates $j\in S$. Write $X_S=\pi_S X$, $f(S)=I(B_0;X_S)$. Then
$$
 \lim_{n\to\infty} n^{-1} H(X_S,E_n^S)=f(S).
$$
Indeed, conditional on the first $n$ digits the cell entropy is bounded by a constant because the remaining support has bounded diameter after rescaling by $A^{-n}$. The information the cell gives about these digits is at most $nf(S)$ by the chain rule, since given $i$ preceding digits the full observation is equivalent to an independent copy of $X_S$ viewed from digit $i$. For the reverse inequality, that same observation through the cell gives a translated and possibly reflected grid of mesh at most $2\max_j|\lambda_j|^{n-i}$ on the new copy. Its information about the first remaining digit tends uniformly to $f(S)$ as $n-i\to\infty$. To see uniformity, first approximate $f(S)$ by the information of a fixed finite partition into boxes with null boundaries, using refining partitions generating the Borel sets. A sufficiently fine grid classifies those boxes with error tending to zero uniformly in its placement. The conditional entropy of the fixed partition given that grid therefore tends to zero. Summing the lower bounds proves the limit.

The partial sum through digit $n-1$ has the same grid entropy up to $O(1)$, by the bounded rescaled tail. Hence $f(S)\le h(S)$, and splitting coordinates in a grid gives $f(S)\le f(T)+c(S\setminus T)$ for $T\subseteq S$. Thus $f\le e$. By [Feng and Hu, Theorem 2.11](https://arxiv.org/abs/1002.2036) applied to the diagonal product, $\mu$ is exact dimensional and its dimension is the stated weighted formula with $f$ in place of $e$. Indeed the first digit is independent of the shift tail, so the projection entropy in that theorem is precisely its mutual information with the projected point. If the digit labels repeat, conditioning through their values gives the same information. This also applies to every coordinate projection. Since the successive increments of $f$ are at most the corresponding $\chi_j$, full dimension on $S$ is equivalent to $f(S)=c(S)$.

We may take all ratios positive by pairing consecutive digits. For this operation $h,c$ and $f$ double by subsequences and the grid limit, while dimensions are unchanged.

## 3. Saturation from the walk entropy

We show that
$$
 h(S)\ge c(S)\quad\text{for every }S
 \quad\Longrightarrow\quad \dim_H\mu=d.
$$
We give the details that permit exact overlaps in the argument of [Rapaport, Sections 2–3](https://arxiv.org/abs/2612.02048). By induction every proper projection has full dimension. Suppose the conclusion fails. Write $\theta_n$ for the law of the partial sum, $F_n$ for its support, $h=h([d])$, $\kappa=f([d])$. Thus $\kappa<c([d])\le h$.

Here are the inputs from that work, in its normalization. For a finite probability law $\nu$ let $C_\ell(\nu)$ be the largest mass in a decomposition of $\nu$ into equal-weight two-point probability measures and a remainder, where each allowed pair $x,y$ satisfies
$$
 \|A^{1-\ell}(x-y)\|_\infty<1\le \|A^{-\ell}(x-y)\|_\infty .
$$
This is the Bernoulli content of Definition 3.1. The following statements use no injectivity assumptions on the coding.

* By Theorem 3.4, with $M$ fixed by the ratios and dimension, for positive integers $r,k$,
$$
 k\big(H(\theta_n)-H(\theta_n,E_r^{[d]})\big)
 -\log |kF_n|
 \le M k^3\sum_{\ell\ge r-M} C_\ell(\theta_n),
$$
where $kF_n$ denotes a sumset.
* Under the present dimension assumptions, by Proposition 3.2 and (2.5)–(2.6) there exist fixed $m\ge1$, $\eta>0$, $L<\infty$ and for each $l\ge0$ a nonincreasing function $g_l$ on nonnegative integers with values in $[0,L]$ such that for $t\ge0$, $n\ge1$,
$$
 g_l(t)-g_l(t+n)\ge\eta C_{l+m-t}(\theta_n).
$$
These functions are Rapaport's averaged conditional entropies $g_{l,m}(t)$ for $A^t\mu$ between the two prescribed grids. The proper-projection hypothesis comes from induction, including the vacuous case in dimension one.

Choose $\gamma'>\gamma>1$ with $\gamma'\kappa<h$. Put $r=\lceil\gamma'n\rceil$. Since $\mu$ is the convolution of $\theta_n$ with an independent tail, concavity and bounded changes of grid entropy under translation give
$$
 H(\theta_n,E_r^{[d]})\le H(\mu,E_r^{[d]})+O(1)
 =\gamma'\kappa n+o(n).
$$
On the other hand $H(\theta_n)\ge nh$ by subadditivity. If there are $b$ digit values then $\log|kF_n|\le nb\log(k+1)$ by counting multiplicities for each digit position. Fix $k$ so large that $b\log(k+1)<k(h-\gamma'\kappa)/2$. The first input now gives, for every sufficiently large $n$, a finite interval $[a_n,b_n]$, $a_n=\lceil\gamma n\rceil$, with
$$
 \sum_{\ell=a_n}^{b_n} C_\ell(\theta_n)\ge \delta n
$$
for some fixed $\delta>0$. No upper bound on $b_n$ is needed.

For completeness, take arbitrarily many such lengths $n_1<\cdots<n_q$ with $a_{n_1}>m$ and $a_{n_i}-n_i>b_{n_j}$ for $j<i$. Fix an integer $T>2\max_i b_{n_i}$. For each $1\le l\le T$ use intervals $[t,t+n_i)$ where $t$ is a nonnegative multiple of $n_i$ at most $T/2$ and $a_{n_i}\le l+m-t\le b_{n_i}$. They are disjoint. At a fixed length this follows by spacing, and if $j<i$ the starting point for $n_j$ is later than $t+n_i$ by the chosen gap. The sum of the corresponding decreases of $g_l$ is at most $L$. Summing over $l$ counts every chosen multiple $t$ for every $\ell\in[a_{n_i},b_{n_i}]$ once, since $l=\ell+t-m$ is in range. Thus
$$
 TL\ge \eta\sum_i\frac{T}{2n_i}\delta n_i
 =\eta\delta qT/2,
$$
a contradiction. This proves saturation. The essential change from the no-overlap application is using $H(\theta_n)\ge nh$ instead of the entropy of the unmerged strings.

## 4. Completing all cuts simultaneously

The function $h$ is submodular as a limit of normalized joint entropies. Hence $c-h$ is supermodular and so is
$$
 D(S)=\max_{T\subseteq S}(c(T)-h(T))=c(S)-e(S).
$$
Indeed take maximizing subsets for two sets and use their union and intersection. Also $D$ is increasing and $D(\varnothing)=0$. Set $r_j=D([j])-D([j-1])$. Then
$$
 r_j\ge0,\qquad \sum_{j\in S}r_j\ge D(S),\qquad \sum_j r_j=D([d]).
$$
The middle inequality follows by comparing each marginal increase with the increase along the restricted order in $S$.

We realize these rates without any new collisions. First group an integer $u$ of steps so every $\lambda_j^u<1/2$. In coordinate $j$ introduce finitely many independent binary digits per block, with total entropy $u r_j$, possible by continuity of binary entropy. Multiply them by separate real coefficients linearly independent together with $1$ over the field generated over $\mathbb Q$ by the old translations and ratios. This field is countable. Use independent copies at all blocks and add these new digits to the old block translations. In each coordinate every finite partial sum in the new system determines the old partial sum and every added binary string in that coordinate. Indeed equality separates the coefficients over the field, and each binary partial sum is unique by strict domination of its leading unequal term. Therefore the new walk entropy on $S$ is
$$
 u\left(h(S)+\sum_{j\in S}r_j\right)\ge u c(S).
$$
Saturation gives full dimension. At the rectangular scale of $n$ blocks the added series has cell entropy at most $nu\sum_j r_j+O(1)$ by conditioning on its first $n$ blocks. The cell entropy of a sum is at most the sum of cell entropies plus $d$ bits for carries. Dividing by $nu$ and taking limits gives
$$
 c([d])\le f([d])+D([d]).
$$
This proves $f([d])\ge e([d])$. Applying the same argument separately to every subsystem of coordinates proves all assertions.

## 5. Context and limits

This proof depends on the entropy increment and content theorems in [A. Rapaport, *The exact overlaps conjecture for diagonal self-affine sets*](https://arxiv.org/abs/2612.02048). That work gives the no-coordinate-overlap homogeneous measure theorem and discusses the earlier one-dimensional resolution, including [S. Kittle and C. Kogler](https://arxiv.org/abs/2610.10511). For exponentially separated projections with varying ratios see [Z. Feng](https://arxiv.org/abs/2501.17378). No priority claim is made for the saturation argument by itself. Equal absolute ratios are essential to exclude here. For instance equal ratios and identical coordinates can give two full one-dimensional marginals while the vector lies on a line, even with large exact walk entropy. The argument above uses a single linear part throughout.
