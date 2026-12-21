# Radial gaps in all translation fibres of an infinite pattern

**Theorem.** Let $A\subset\mathbb R$ be any infinite set and let $\eta>0$. Prescribe countably many sequences of positive radii tending to zero. There is a single compact $E\subset[0,1]$ of measure greater than $1-\eta$ with the following property. Put
$$
 T_s=\{x\in\mathbb R:x+sA\subset E\}.
$$
For **every** $s\ne0$, $x\in T_s$, $C>1$, and each prescribed sequence $(r_n)$, there are arbitrarily large $n$ with
$$
 T_s\cap\{y:r_n/C\le |y-x|\le r_n\}=\varnothing .
$$
The same conclusion holds for translates of every infinite tail of a fixed convergent sequence of distinct elements of $A$.

In particular, include $r_n=2^{-n}$. Each fibre has arbitrarily large multiplicative gaps about every one of its points. Thus no fibre contains a uniformly perfect set with at least two points, since such a set supplies a point in every sufficiently small annulus of some fixed radius ratio around each of its points. A nonempty fibre is closed and has measure zero by the Lebesgue density theorem. Equivalently, $E$ avoids every $sA+B$ simultaneously whenever $s\ne0$ and some point of $B$ sees other points of $B$ in all sufficiently small annuli of one fixed ratio. Even one such point in the closure of $B$ suffices.

There is no growth or regularity condition on $A$. The assertion does not exclude a single isolated translation and does not settle the full Erdős similarity conjecture. For context see [Mora Cuellar and coauthors on two summands](https://arxiv.org/abs/2607.03584), [the exposition by Iosevich and Yavicoli of the geometric case](https://arxiv.org/abs/2611.02454), [the reciprocal frequency construction in Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/) and [work on exceptional parameters](https://arxiv.org/abs/2611.15734). The distinction here is uniformity over the entire second summand under a radial condition. We give the argument in full.

## A finite family of annuli

If $A$ is unbounded its translation fibres are empty. Otherwise choose $a_*\in\overline A$ and a sequence of nonzero differences $a-a_*$ tending to zero, with $a\in A$. Fix $L>0$ and consider $L\le|s|\le2L$. Fix one radius sequence, a starting index $N_0$, an integer $C\ge2$ and $0<p<1/8$. We will delete a measurable $H\subset[0,1]$ of measure less than $4p$.

Take $k=\lceil100/p\rceil$, $M=\lceil 2Ck\rceil$, and $m=M^k$. Enumerate all digit vectors in $\{0,\ldots,M-1\}^k$ as $b_i$, $1\le i\le m$. Choose $D$ with $(1-8^{-m})^D<p$. Put $N=Dm$. Index $N$ points by pairs $(h,i)$ in lexicographic order, $1\le h\le D$ and $1\le i\le m$. For position $n$ choose $a_n'\in A$ so the positive lengths $u_n=L|a_n'-a_*|$ satisfy
$$
 u_1<1,\qquad u_{n+1}<p u_n/(1000N).
$$
Append an auxiliary positive $u_{N+1}$ with the same bound.

For each $n$ take an independent uniform translate of the periodic union $P_n$ of half-open intervals of length $u_n/2$ and period $4u_n$. Define $I_h(z)$ as the first $i$ at stage $h$ with $z\notin P_n$, or zero if none. For fixed $z$ the probability that no stage has label zero is $(1-8^{-m})^D$. By integration choose translates for which deleting those points costs less than $p$. Also delete the points within $3u_{n+1}$ of any endpoint of $P_n$ for every $n$. At most $10/u_n$ endpoints per position have such neighbourhoods meeting the unit interval. Thus the total extra cost is at most $60\sum_n u_{n+1}/u_n<p$.

If $z_*=x+sa_*$ and the points $w_{h,i}=x+sa_n'$ survive these two deletions, take $h$ with $I_h(z_*)=0$. Then
$$
 I_\ell(w_{h,i})=I_\ell(z_*)\quad(\ell<h),\qquad
 I_h(w_{h,i})=i .
$$
Indeed $u_n\le|w_{h,i}-z_*|\le2u_n$ preserves all preceding membership tests by the endpoint condition and reverses membership at position $n$ by the interval and gap lengths. Also every shift of $w_{h,i}$ by at most $u_{N+1}$ preserves all labels.

## One phase test covering unknown signed offsets

Choose radii $\rho_{h,j}$ from the prescribed sequence beyond $N_0$, in reverse stage order $h=D,\ldots,1$ and increasing $j=1,\ldots,k$ within each stage. Set
$$
 B_{h,0}=0,\qquad B_{h,i}=\sum_{j=1}^k\frac{b_{i,j}}{k\rho_{h,j}} .
$$
The choices are made so that
$$
 \rho_{h,1}<u_{N+1},\qquad
 \rho_{h,1}\sum_{\ell>h}\max_i B_{\ell,i}<p/20,\qquad
 \rho_{h,j+1}<\rho_{h,j}/(100M).
$$
These requirements use only previously fixed data.

For a given $h$, suppose we are given **any** signed offsets $d_j$ satisfying $\rho_{h,j}/C\le|d_j|\le\rho_{h,j}$. For every real $Q$ there is an $i$ such that, writing $\|\cdot\|$ for distance to the nearest integer,
$$
 \|(Q+B_{h,i})d_j-j/k\|<2/k\qquad(1\le j\le k).
$$
Indeed choose digits backwards, starting at $j=k$. At step $j$ the absolute step size of the phase is $|d_j|/(k\rho_{h,j})\in[1/(Ck),1/k]$. The first $M$ multiples of that signed step have circular gaps at most $1/k$ since they include the multiples from zero through one less than the ceiling of the reciprocal absolute step. Choose the digit achieving error at most $1/k$. The remaining choices with indices $l<j$ disturb this phase by at most
$$
 \frac{M}{k}\sum_{l<j}\frac{\rho_{h,j}}{\rho_{h,l}}
 \le \frac{M}{k(100M-1)}<1/k.
$$
The resulting digit vector has its own row.

Put $B(z)=\sum_{h=1}^D B_{h,I_h(z)}$. Choose $\gamma$ by averaging over the unit interval so the final deletion
$$
 \{z\in[0,1]:\|B(z)z+\gamma\|<p\}
$$
has measure at most $2p$. This finishes $H$.

Suppose $z_*$ and all rows survived and the fibre about $x$ supplies offsets $d_j$ for the chosen stage $h$, so that **every** $w_{h,i}+d_j$ also survives in the unit interval. Use the digit claim with $Q=\sum_{\ell<h}B_{\ell,I_\ell(z_*)}$. For the resulting row $w=w_{h,i}$,
$$
 \|B(w)d_j-j/k\|<2/k+p/20 .
$$
Here later stages cost less than $p/20$ by the reverse ordering. Choose $j$ so $\|B(w)w+\gamma+j/k\|\le1/(2k)$. All labels at $w+d_j$ are unchanged from $w$, so this shifted point belongs to the final deletion, a contradiction.

## Assembly

Run the construction for $L=2^a$ with $a\in\mathbb Z$, all specified sequences, all starting indices and integer $C\ge2$. Choose positive budgets $p$ with $\sum4p<\eta$. By inner regularity choose a compact $E$ of measure greater than $1-\eta$ in the common complement. If $x\in T_s$, closedness of $E$ gives $z_*\in E$ and all rows belong to $E$. For every starting index at least one of the selected annuli must be empty of other translations, since witnesses in all annuli would provide the prohibited signed offsets common to every row. Rounding the ratio upwards covers every real $C>1$. Including any countable list of infinite patterns in the same budget proves the tail assertion. $\square$
