# Sparse patterns with forced omissions

We construct a sequence with arbitrarily severe spacing constraints on **all** finite subsets. A single large compact set forces many omissions in its nonlinear images, even after independent perturbations. The sequence is designed here. The problem for an arbitrary given sequence remains open.

Write $\|u\|$ for distance to the nearest integer. All measures of sets on the line are Lebesgue measures.

## 1. Rows with separated lengths

**Theorem 1.** Fix $0<h<1/10$, $H\ge 2$ and $m\ge 1000h^{-1}\log(100/h)$ an integer. For arbitrarily large integers $D$ there are $R$ rows
$$
v_{ij}=c_{ij}D^j,\qquad 1<c_{ij}<2,\quad 1\le j\le m,
$$
with the following properties.

* In each column, distinct coefficients differ by more than $D^{-1/2}$.
* For every $1/H\le |t|\le H$, at least half the rows satisfy, **for every** $z\in\mathbb R$,
$$
\#\{j \mid \|z+tv_{ij}\|<h\}\ge hm/8.
$$

**Proof.** Draw the coefficients independently and uniformly. For fixed $t,z$ the phase in each column comes from an interval of length at least $D/H$. Counting whole periods gives probability at least $h/2$ of distance less than $h/2$ when $D>4H$. The independent count has mean at least $hm/2$. The exponential Markov bound with exponent $-1$ bounds the probability of fewer than $hm/8$ hits by
$$
\exp(hm/8-(1-e^{-1})hm/2)<e^{-hm/8}.
$$
Use a circular $h/8$-net of at most $10/h$ shifts. The probability of a bad row at fixed $t$ is below $1/64$. Thus the probability that at least half are bad is at most $2^R 64^{-R/2}=4^{-R}$. A net of the two slope intervals with mesh $h/(16D^m)$ has at most $100HD^m/h$ members. Take $R=\lceil 10\log(100HD^m/h)\rceil$. The net failure probability is below $1/4$, and the probability of any coefficient collision within the stated tolerance is at most $mR^2D^{-1/2}$, tending to zero. Rounding the shift and slope costs at most $h/4$ in total. This proves both assertions. $\square$

## 2. Arbitrary spacing and prescribed derivatives

Let $L(k)\ge1$ be any finite increasing function on integers $k\ge2$. Prescribe any $h_n\in(0,1/10)$ tending to zero and any modulus $\omega(r)\to0$ as $r\downarrow0$, nondecreasing and nonnegative. We can choose successively small positive bases $b_n\to0$. After choosing each base, allow an arbitrary finite bound $H_n\ge2$ depending on that base. A function $F$ qualifies on a level if it is differentiable throughout the level interval $[b_n,b_n+w_n]$ and
$$
1/H_n\le |F'(b_n)|\le H_n,\qquad
|F'(x)-F'(b_n)|\le\omega(w_n)
$$
there. The widths $w_n$ will be specified in the construction.

**Theorem 2.** There are disjoint finite levels $A_n$ inside these intervals and integers $N_n$ tending to infinity such that $A=\bigcup A_n$ is a positive decreasing sequence when ordered from largest to smallest, with only limit point zero. For every finite $B\subset A$ of size $k\ge3$,
$$
\operatorname{diam} B\ge L(k)\operatorname{sep} B\qquad(k\ge3),
$$
where separation is the least pair distance. For any $\eta>0$ a compact $E\subset[0,1]$ of measure greater than $1-\eta$ has this property on an infinite subsequence of levels. For **every** qualifying $F$, every translation $z$ and all independent errors $|e_a|\le h_n/N_n$, at least $h_n|A_n|/16$ values $z+F(a)+e_a$ counted by input lie outside $E$. If $\sum h_n<\infty$ this holds on every sufficiently late level.

**Construction.** Use Theorem 1 at each level with $h=h_n,H=H_n$ and any sufficiently large $m=m_n$. Choose decreasing positive row offsets $u_1,\ldots,u_R$ and put
$$
A_n=\{b_n+u_i+v_{ij}/N_n\},\quad
N_n=\lceil K_n D^m/u_R\rceil,\quad w_n=2u_1.
$$
Here $K_n\ge 10^5$ is chosen below. The offsets can be taken so small that $2D^m\omega(w_n)<h_n$.

Here are the precise spacing choices. Regard the lengths in the following order as successive scales, with $n$ increasing,
$$
b_n,\quad u_1,\ldots,u_R,\quad D^m/N_n,\ldots,D/N_n,\quad b_{n+1},\ldots
$$
Require every ratio of a larger scale to its successor to exceed $10^4$.

At level $n$ first choose $D>10^5 L(2^{2m+4})$ as in Theorem 1. Once $R$ is known let $P_n$ be the total number of scales through this level, excluding $b_{n+1}$. Impose ratio greater than $10^5 L(2^{2P_n+4})$ on the edges from $b_n$ through $D^m/N_n$ by choosing offsets and $K_n$ accordingly. Choose $b_{n+1}$ so the edge leading to it satisfies the same bound. This finishes the induction.

Every pair distance lies between $0.9s$ and $2.1s$ for a scale $s$. Different levels split at the larger base, different rows at the larger offset, and points of one row at the larger power. These splits are binary, separating one level from the tail, one row from later rows, or one point from smaller powers. Consequently if $B$ uses $l$ consecutive scales from its largest to its smallest pair scale, it has at most $2^l$ points by induction on the splits. For $k\ge3$ it uses at least two scales. If its last scale belongs to level $n$ and the span includes an external edge charged to level $n$, the bound follows from $l\le P_n$. If it enters $b_n$ and stops there the incoming edge suffices since $l\le P_{n-1}+1$. If entirely internal to one power string then $l\le m$ and $D$ suffices. These cases exhaust all spans.

**Omissions.** On a row, subtract $F(b_n+u_i)$ and multiply by $N_n$. The mean value theorem gives $F'(b_n)v_{ij}$ within $h_n$. By Theorem 1 at least half the rows give at least $h_nm/8$ hits even though the subtracted constants vary. Delete $\{x \mid \|N_n x\|<3h_n\}$ on the selected levels. This costs $6h_n$ per level in the unit interval. Choose a subsequence or tail with total cost below $\eta$. Including the allowed output errors gives the claim. $\square$

**Theorem 3.** The same conclusions hold for an algebraically independent $A$, simultaneously for every nonconstant real analytic germ at zero and, more generally, every differentiable germ on the positive side satisfying for some finite $M\ge1$
$$
x^M\le |F'(x)|\le x^{-M},\qquad |F''(x)|\le x^{-M}
$$
for all sufficiently small positive $x$. The germ may have a pole or a nonintegral power.

**Proof.** Take $b_n<1/2$, $H_n=b_n^{-n}$ and $\omega(r)=\sqrt r$. Require $w_n\le b_n^{2n}$. The derivative bounds imply qualification eventually, and the first nonzero Taylor term gives the bounds for analytic germs. In Theorem 1 all strict separation and net inequalities hold on an open set of coefficients for a fixed successful net certificate. Choose the resulting coordinates successively outside the countable algebraic closure of the field generated by the earlier ones, inside a product of open intervals in this set. The offsets and $N_n$ were chosen independently of the individual coefficients. $\square$

## 3. Excluding approximate sum grids

**Theorem 4.** For the same $A$ there do not exist two increasing triples $p_1<p_2<p_3$, $q_1<q_2<q_3$ with every $p_i+q_j$ within $\delta/100$ of $A$, where $\delta$ is the smaller of their minimum gaps.

**Proof.** Choose witnesses and interchange the triples so that $H=p_3-p_1\ge W=q_3-q_1$. The extreme witnesses have distance at most $2H+0.02\delta$. At the largest binary split of the witnesses each of the three vertical jumps has size at least $H-0.02\delta$, hence crosses that split since each child has diameter at most $0.001$ times its scale. The top and bottom triples thus lie in distinct children. Their spans agree within $0.04\delta$ and are at least $W-0.02\delta$, so they have the same scale. A base or an offset scale occurs at only one node. Thus both spans are internal to distinct rows of the same level, with the same largest index $j$. Each triple has two smaller powers, so $\delta\le 3D^{j-1}/N_n$. Their spans differ by at least $(\sqrt D-4)D^{j-1}/N_n$ by column separation, a contradiction. $\square$

**Theorem 5.** For any two $k$-point sets of minimum gaps at least $\delta>0$, the fraction of pairs whose sum lies within $r$ of $A$ tends to zero whenever $k\to\infty$ and $r/(k\delta)\to0$.

**Proof.** Independently sample three indices with replacement from each side. If the edge density is $\rho$, the probability of all nine incidences is at least $\rho^9$. Indeed average the cube of the common-neighbor proportion for three sampled left vertices, then apply Jensen again to the right degrees. The probability that two indices on either side differ by at most $100r/\delta$ is $O((1+r/\delta)/k)$. Outside this event Theorem 4 precludes all nine incidences. $\square$

This distinguishes the construction from the approximate sum grids in [Ganz, Appendix A](https://hexagonmath.org/pdf/2612.05234v1). Taking $L(k)=\exp(k^2)$ also rules out subexponential aspect ratios. A finite set with minimum gap $\delta$ and diameter $R$ then has size at most $2+\sqrt{\log(R/\delta)}$. Applying this to separated subsets of balls shows Assouad dimension zero, outside the positive-dimension hypothesis of [Burgin, Gao and Yip](https://arxiv.org/abs/2611.19824).