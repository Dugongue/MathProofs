# Trace entropy, generator incidence and complementary pairs in union-closed families

Let $\mathcal F$ be a finite union-closed family of $m$ distinct sets with finite nonempty union $V$. Write $p_i=\Pr(i\in X)$ for uniform $X\in\mathcal F$. We give independent sufficient conditions for $\max_i p_i\ge 1/2$. These are informal mathematical proofs for restricted classes. We do not establish the general conjecture or claim priority.

## 1. A strict majority from trace counts

Put $\phi=(1+\sqrt5)/2$ and $\alpha=1-1/\phi$. Choose any $H\subseteq V$ containing every coordinate with $p_i>\alpha$. Let $a_S$ count the members with trace $S$ on $H$.

**Theorem 1.** Suppose for all $A,B\subseteq H$ that

$$
a_A a_B\ge a_{A\cap B}a_{A\cup B}.
$$

Then some coordinate in $H$ occurs strictly more than half the time or $\mathcal F=2^V$. The counts may vanish.

**Proof.** Use natural logs, entropy $\mathsf H$ and binary entropy $h$. Let $Y$ be an independent copy of $X$, $Z=X\cup Y$, $S=X\cap H$, $T=Y\cap H$, and $f(S)=\log a_S$ on the support.

Order $H$ before its complement and write $X_i$ for the membership bit with predecessors $X_{<i}$. Without any shape assumption,

$$
D:=\mathbb E[f(S\cup T)-f(S)]
\ge \sum_{i\notin H}[\phi(1-p_i)-1]\mathsf H(X_i\mid X_{<i})\ge0. \tag{1}
$$

Here is the conditional Gilmer–Sawin argument. By [Boppana's binary entropy inequality](https://arxiv.org/abs/2301.09664), $h(u^2)\ge\phi u h(u)$. The function $g(t)=e^t h(e^{-t})$ is concave for $t\ge0$, since for $t>0$ its second derivative is $e^t[-\log(1-e^{-t})-1/(e^t-1)]\le0$. Apply midpoint concavity at $-\log x,-\log y$ and the square inequality at $\sqrt{xy}$ to obtain

$$
2h(xy)\ge\phi[xh(y)+yh(x)]
$$

with endpoints by continuity. Apply this to the conditional absence probabilities given the two respective prefixes. They are independent with mean $1-p_i$. Conditioning on both prefixes gives at least as much information as the union prefix, so

$$
\mathsf H(Z_i\mid Z_{<i})\ge\phi(1-p_i)\mathsf H(X_i\mid X_{<i}).
$$

Sum over the tail. Given its trace, $X$ is uniform in its fibre, while $Z$ lies in the fibre of $S\cup T$ by union closure. The chain rule and the entropy upper bound by log fibre size give (1). All tail coefficients are strictly positive since $p_i$ is rational and $\alpha$ irrational.

The supported traces form an up-set. Indeed $a_H>0$ and for supported $S$ missing $i$, the hypothesis gives $a_{S+i}a_{H\setminus\{i\}}\ge a_S a_H>0$, where $S+i$ means adjoining $i$. On this up-set $f$ has diminishing increments by the hypothesis applied to two upper neighbours of a supported trace.

Assume all head frequencies are at most half. Add the bits of $T\setminus S$ in any order. Independence gives

$$
D\le\sum_{i\in H}p_i(1-p_i)\mathbb E[f(S+i)-f(S)\mid i\notin S].
$$

Jensen's inequality bounds each conditional expectation by

$$
\log\frac{\sum_{S\mid i\notin S,\ a_S>0}a_{S+i}}{m(1-p_i)}
\le\log\frac{p_i}{1-p_i}\le0.
$$

Thus all bounds are equalities. By (1) the tail has zero conditional entropy, so every supported fibre is a singleton. Equality in the numerator bound forces every supported upper neighbour to have a supported lower neighbour. Consequently the support is the full cube.

The unique lift of a trace preserves unions by uniqueness. Each tail coordinate appearing anywhere must appear at the empty trace or at some singleton trace, by taking unions. Monotonicity then gives frequency at least half, impossible outside $H$. This covers $H=\varnothing$ too. Hence $H=V$ and the family is the power set. $\square$

### Allowing positive mixed differences

**Theorem 2.** Suppose only that the trace support is an up-set and $0<p_i<1$ on $H$. For distinct head coordinates let $c_{ij}$ be the maximum of zero and all values

$$
f(S+i+j)-f(S+i)-f(S+j)+f(S)
$$

at supported $S$ missing both bits. Put $b_{ij}=\Pr(i,j\in S)\Pr(i,j\notin S)$. Let $P_i^0,P_i^1$ be the laws of $S\setminus\{i\}$ conditional on bit $i$ being zero and one respectively. Then

$$
\sum_{i\in H}p_i(1-p_i)
\left[\log\frac{1-p_i}{p_i}+\mathrm{KL}(P_i^0\Vert P_i^1)\right]
+\sum_{i\notin H}[\phi(1-p_i)-1]\mathsf H(X_i\mid X_{<i})
\le \sum_{i<j\in H}c_{ij}b_{ij}. \tag{2}
$$

**Proof.** Relative entropy is the expectation under the first law of the log likelihood ratio against the second. Substitution shows that the conditional increment in Theorem 1 equals $\log(p_i/(1-p_i))$ minus this relative entropy. When adding bits in order, each previously added bit $j$ raises the increment of $i$ by at most $c_{ij}$. Each unordered pair is charged once if both are added, an event of probability $b_{ij}$. Combine with (1). $\square$

For nonempty $H$, Frankl follows whenever the right side of (2) is at most the sum of the weighted relative entropies alone. Indeed if every frequency were below half, every head log term would be strictly positive.

## 2. A weighted majority from generator incidence

Suppose the family consists of all unions of $k$ generators $G_i$, including the empty union. For $x\in V$ let $E_x=\{i:x\in G_i\}$. Suppose these supports have common size $s\ge2$ and admit weights $w_x\ge0$ with $\sum_{x:i\in E_x}w_x=1$ for every $i$. At each $i$ suppose at least $r$ incident supports can be chosen whose remainders after deleting $i$ are pairwise disjoint. Other intersections are unrestricted.

**Theorem 3.** Use base two throughout this section. For $0<t<1$ set

$$
q=(1-t)[1-(1-t)^{s-1}]^r,\qquad
L=h(t)-(t+q)h(q/(t+q)).
$$

The weighted mean $\bar p=\sum_x w_x p_x/\sum_x w_x$ satisfies

$$
h(\bar p)+\bar p\log_2(2^s-1)\ge sL.
$$

In particular for triples with six such supports at each generator, $\bar p>0.5066$. This covers every linear triple system of constant degree at least six, using reciprocal degree weights. For example, the lines of affine space over the three-element field in dimension at least three give such supports. The generators are the sets of lines through each point.

**Proof.** Encode a union $U$ by the word $C(U)=\{i:G_i\subseteq U\}$. This is injective since its generators recover $U$. A point $x$ belongs to $U$ exactly when the word hits $E_x$.

First select generators independently with probability $t$, giving a random word $A$, union $U$ and code $C=C(U)$. We have $A\subseteq C$. If $i\in C\setminus A$, each of the $r$ disjoint remainders must be hit by $A$. Thus $q_i=\Pr(i\in C\setminus A)\le q$. The conditional entropy satisfies

$$
\mathsf H(A\mid C)\le\sum_i\mathsf H(A_i\mid C_i)
=\sum_i(t+q_i)h(q_i/(t+q_i))\le k(t+q)h(q/(t+q)),
$$

since the summand increases with $q_i$ (derivative $\log_2(1+t/q_i)$). As $C$ is determined by $A$, this gives $\log_2 m\ge\mathsf H(C)\ge kL$.

Now take uniform $X$ and $W=C(X)$. By the fractional form of Shearer's inequality,

$$
\log_2 m=\mathsf H(W)\le\sum_x w_x\mathsf H(W_{E_x})
\le\sum_x w_x[h(p_x)+p_x\log_2(2^s-1)].
$$

Indeed the chain rule on each support conditions on fewer predecessors than the full chain rule, and each bit has total weight one. The local word is zero with probability $1-p_x$ and has at most $2^s-1$ other possibilities. Concavity and $\sum_x w_x=k/s$ give the claim.

For $s=3,r=6,t=1/3$ we have $q=(2/3)(5/9)^6<1/50$. Using $h(\bar p)\le1$ gives

$$
\bar p>\frac{3[h(1/3)-(53/150)h(3/53)]-1}{\log_2 7}>0.5066.
$$

The last comparison is equivalently $(150^{150}3^3 50^{50})^{100}>(50^{50}100^{100}53^{53}2^{50})^{100}7^{2533}$. $\square$

If the empty union is omitted, adjoining it first only lowers frequencies. For fixed $s$, taking $t=1/2$ and letting $r$ grow forces $\bar p$ to approach $1-2^{-s}$ uniformly, since the strictly concave left side has unique maximum $s$ there.

## 3. Pairing by parity

Write $\mu$ for the inclusion poset's Möbius function, the inverse of the incidence matrix $M_{AB}=1[A\subseteq B]$.

**Theorem 4.** Give the members any strict priority order. For each $A$ select the highest priority $B\supseteq A$ with $\mu(A,B)$ odd. Let $b_B$ count selections of $B$. Remove one copy of each member $B$ with odd $b_B$ from the family. The remaining members can be partitioned into pairs with exactly $\lfloor b_B/2\rfloor$ pairs having union $B$, simultaneously for all $B$. Consequently

$$
mp_x\ge \sum_{B\ni x}\lceil b_B/2\rceil
$$

for every $x$, giving a majority whenever this sum reaches $\lceil m/2\rceil$.

**Proof.** Over the two-element field use variables $z_B$ and put $d_A=\sum_{B\supseteq A}\mu(A,B)z_B$. The classical join matrix factorization is immediate from inversion,

$$
(z_{A\cup C})_{A,C}=M\,\mathrm{diag}(d_A)\,M^\top.
$$

Indeed the entry is the sum of $d_B$ over supersets of the union. Since $M$ is unitriangular in a linear extension, the determinant is $\prod_A d_A$. Its leading monomial in lexicographic priority order is $\prod_B z_B^{b_B}$ with coefficient one. In the permutation expansion a permutation and its inverse yield the same term by symmetry, so all non-involutions cancel. Some involution realizes this monomial. A transposition contributes the square of the variable of its union, and a fixed member contributes its own variable once. Thus the fixed members are exactly those with odd exponents. Counting each fixed point and at least one endpoint of each relevant pair proves the bound. $\square$

**Corollary.** Let $D=\{A\mid\mu(A,V)\text{ is even}\}$. Then

$$
mp_x\ge\lceil(m-|D|)/2\rceil+|\{A\in D:x\in A\}|.
$$

Indeed put $V$ first, then smaller sets before larger ones. Every member of $D$ selects itself and every other member selects $V$. Thus outside $D$ all pairs cover $V$, with at most one singleton $V$. Any majority in $D$ transfers, even when $D$ is not union-closed. In particular this proves Frankl for $|D|\le2$ (if $D$ consists only of the empty set, the ceiling bound alone may fall short when $m$ is odd, as addressed below).

If $D$ consists only of the empty set, inversion at the empty set gives $\sum_{B\in\mathcal F}\mu(B,V)=0$ since $V\ne\varnothing$. Hence $m-1$ is even. In this case the ceiling bound alone gives $(m-1)/2$. If any pair overlaps, an element in the overlap attains the extra occurrence needed. Otherwise every paired member has its complement in the family, and the empty set and $V$ are complements too. This would partition an odd number of members into complementary pairs, a contradiction. For $D$ empty the bound suffices directly, and every other case with $1\le|D|\le2$ has a nonempty member giving a majority in $D$. $\square$

