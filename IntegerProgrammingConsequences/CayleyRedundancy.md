# Hilbert distortion and the number of redundant generators

Fix a prime $p$. On the additive group $\mathbb F_p^r$, choose $d$ distinct nonzero generators up to sign, meaning that each inverse pair counts once. Write $W_p(r,d)$ for the maximum least Hilbert distortion of the resulting unweighted word metrics, over choices that generate the group.

**Theorem.** For $r\le d\le 2r$ in the allowable range of generator counts,

$$
W_p(r,d)\asymp_p \sqrt{d(d-r+1)} .
$$

The constants depend only on the fixed prime. For binary vector spaces the result describes the full transition from cube distortion at zero redundancy to linear distortion at positive constant redundancy rate. In conjunction with the [bound for larger generating sets](AbelianCayleyDistortion.md), this yields the formula

$$
W_p(r,d)\asymp_p
\min\left\{\sqrt{d(d-r+1)},\,\log(2p^r/d)\right\}
$$

for every allowable $d$. Indeed for $d\le2r$ the logarithm is bounded below by a constant times $d$, and for $d\ge2r$ the square root is comparable to $d$.

We work with binary and $p$-ary cube quotients as in the Fourier approach of [Khot and Naor](https://arxiv.org/abs/math/0510547). The lower bound uses a high-distance dual code on a smaller space, then repeats every coordinate. The dual of the repeated code itself may have words of weight two. We use the part of its spectrum that detects translations constant on each repeated block.

## Upper bound by testing restricted coordinates

The generators give a surjection $\mathbb F_p^d\to\mathbb F_p^r$ with kernel $C$ of dimension $t=d-r$. Let $D$ be the quotient Hamming metric, so that

$$
D([x],[y])=\min_{c\in C}\operatorname{wt}(x-y-c)
$$

with $\operatorname{wt}$ counting nonzero coordinates. The word distance lies between $D$ and $\lfloor p/2\rfloor D$, by using a shortest signed representative of each nonzero coefficient.

For every power of two $a\le d$, draw a list $I$ of

$$
k_a=\left\lceil \frac d a(t\log p+\log 2)\right\rceil
$$

independent uniform indices in $[d]$. Map $[x]$ to the unit vector labelled by $x_I+C_I$, where $C_I$ is the projected code and the unit vectors are mutually orthogonal. This depends only on the input coset. Use the Hilbert direct sum over $I$ weighted by the square roots of the list probabilities, and multiply by $a$ at this scale. Finally take the orthogonal sum over scales.

When $D([x],[y])\ge a$, for each $c\in C$ the chance of seeing no disagreement between $x-y$ and $c$ is at most $e^{-ak_a/d}$. A union bound over $p^t$ choices makes the probability of equal projected cosets at most $1/2$. Taking the largest power of two at most the distance, the image separation is at least half that distance.

Across a generator step the projected coset can change only if the changed index was selected, with probability at most $k_a/d$. The squared image step is at most

$$
2\sum_a a^2 k_a/d\le C_1d(1+t\log p)
$$

by geometric summation. Applying the triangle inequality along shortest paths proves the upper bound.

## Lower bound by repeating coordinates

For $t\ge1$ choose a linear code $C_0\subseteq\mathbb F_p^{2t}$ of dimension $t$ with both its minimum weight and that of its dual at least $c_p t$. To see existence, each nonzero vector belongs to a random such code with probability $(p^t-1)/(p^{2t}-1)<p^{-t}$, and the dual has the same distribution. For sufficiently small $c_p>0$,

$$
\sum_{j\le c_p t}\binom{2t}{j}(p-1)^j\le p^{t/2}
$$

by the binomial entropy bound. A union bound suffices for large $t$, and reducing the constant covers the finitely many small values. The same estimate shows that for a uniform $u\in\mathbb F_p^{2t}$ the distance to $C_0$ is at least a positive constant times $t$ with probability bounded below by a positive constant, since the union of these balls has relative size at most $p^{-t/2}$.

Set $b=\lfloor d/(2t)\rfloor\ge1$. Let $R: \mathbb F_p^{2t}\to\mathbb F_p^d$ repeat each coordinate $b$ times and pad with zeros. Take $C=R(C_0)$ and $X=\mathbb F_p^d/C$. Its dimension is $r$ and the coordinate generators are distinct up to sign and nonzero for sufficiently large $d$. Indeed the minimum weight of $C$ is at least $b c_p t\ge c_p d/4$, eventually greater than two. For bounded $d$ the desired lower bound follows from distortion at least one.

Write $H=R(\mathbb F_p^{2t})/C\subseteq X$. A uniform $h\in H$ has quotient Hamming distance from zero equal in law to $b$ times the distance from a uniform $u$ to $C_0$. Thus its mean squared word distance is at least $c'_p d^2$.

The characters of $X$ are indexed by $v\in C^\perp$. A character nontrivial on $H$ satisfies $0\ne R^{\mathsf T}v\in C_0^\perp$. Since $R^{\mathsf T}$ sums coordinates in each repeated block,

$$
\operatorname{wt}(v)\ge \operatorname{wt}(R^{\mathsf T}v)\ge c_p t.
$$

For any noncontracting Hilbert embedding $f$ of Lipschitz constant $L$, Fourier expansion with normalized counting measure gives

$$
c'_p d^2
\le \mathbb E_{x\in X,h\in H}\|f(x+h)-f(x)\|^2
=2\sum_{v: \ R^{\mathsf T}v\ne0}\|\widehat f(v)\|^2 .
$$

On the other hand, writing $e_j$ for the coordinate generators,

$$
d L^2 \ge
\sum_{j=1}^d\mathbb E_x\|f(x+e_j)-f(x)\|^2
\ge 4\sin^2(\pi/p)\sum_v\operatorname{wt}(v)\|\widehat f(v)\|^2 .
$$

Together these imply $L^2\ge c''_p dt$, as required.

Finally for $t=0$ use $C=0$ and $H=X$. The mean squared Hamming distance is at least $(1-1/p)^2d^2$, and every nontrivial character has weight at least one. The same two inequalities give $L^2\ge c''_p d$, completing the proof.
