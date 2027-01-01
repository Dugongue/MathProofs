# Linear conditional entropy at bounded mean coheight

The final paragraph of [*Frequent elements in union-closed families after revealing the other coordinates*, Section 8.4, Hexagon 2612.04713v1](https://hexagonmath.org/pdf/2612.04713v1#page=15) asks whether the $\log\log m$ scale of Theorem 1.1 can be increased for bounded mean coheight. The answer is yes. The optimal order is $\log m$, even at a threshold a fixed positive distance above one half.

We combine the independent-union entropy method of [Gilmer](https://arxiv.org/abs/2211.09055) with conditioning and the coheight scan of Sections 2 and 4 of the Hexagon paper. The key step is to partition the family by queries about omissions. The answers have bounded entropy on average. Two independent rows therefore have a positive probability of falling in the same cell, where every coordinate that can carry entropy has small omission probability.

## Statement

Let $\mathcal F$ be a finite union-closed family of $m\ge2$ distinct finite sets. Put $U=\bigcup\mathcal F$ and $M=\log m$, using natural logarithms. For $A\in\mathcal F$ let $c(A)$ be the greatest number of strict steps in a chain in $\mathcal F$ from $A$ to $U$. Take $X$ uniform on $\mathcal F$ and put $d=\mathbb E c(X)$. For a threshold $u$ define

$$
J(u)=\{i\in U\mid \Pr(i\in X)>u\},\qquad
\mathcal H(u)=H(X\cap J(u)\mid X\setminus J(u)).
$$

Write $h(x)=-x\log x-(1-x)\log(1-x)$ with continuous endpoint values.

**Theorem.** For $0<t<1/2$ set $B_t=h(t)/t$. For $0\le\eta\le1/2$,

$$
\mathcal H(1/2+\eta)\ \ge\
\left((1-2t)e^{-B_t d}-2\eta\right)M
-\left(B_t+1/e\right)d. \tag{1}
$$

For example, given $D\ge1$ take $t=1/4$ and $\gamma_D=e^{-B_t D}/8$. Whenever $d\le D$,

$$
\mathcal H(1/2+\gamma_D)
\ge 2\gamma_D\log m-(B_t+1/e)D.
$$

Thus for all sufficiently large $m$ the conditional entropy is at least $\gamma_D\log m$, and its trivial upper bound is $\log m$. In particular the result applies at every threshold $1/2+L/\log m$ with fixed $L\ge0$.

## A partition of low entropy

Start with the whole family. In any current cell, if a coordinate has conditional omission probability $q$ in $[t,1)$, split the cell according to whether the coordinate is omitted or present. Use any fixed choice rule. Stop when no such coordinate remains. Both children are nonempty and the procedure terminates since no coordinate can be queried twice on a path.

For each cell let its maximum be the union of all its members. It belongs to $\mathcal F$ by union closure. Along a path these maxima decrease by inclusion. At an omission branch the decrease is strict since the queried element was present in the parent maximum. The leaf maximum contains the realized row $X$. Hence, by reversing the path of maxima and including $X$ if needed, the number of omission branches is at most $c(X)$. All coheights here and below are in the original family.

Write $V$ for the leaf label, and $\alpha_v=\Pr(V=v)$. By the entropy chain rule on the tree, $H(V)$ is the sum over internal nodes of their probabilities times $h(q)$, as follows also by splitting recursively at the root. Since $h(q)/q$ decreases by concavity and $h(0)=0$, this sum is at most $B_t$ times the expected number of omission branches. Thus

$$
H(V)\le B_t d,\qquad \sum_v\alpha_v^2\ge e^{-H(V)}\ge e^{-B_t d}. \tag{2}
$$

The middle bound follows from Jensen's inequality applied to $-\log\alpha_V$. In every leaf each omission probability is either one or strictly below $t$.

## The entropy estimate for two conditional laws

Fix an order of the coordinates. For any law $\mu$ on $\mathcal F$, write $X_i$ for the membership bit and set

$$
a_i^\mu=\Pr_\mu(X_i=0\mid X_{<i}),\quad
q_i^\mu=\mathbb E_\mu a_i^\mu,\quad
h_i^\mu=H_\mu(X_i\mid X_{<i}),\quad
d_\mu=\mathbb E_\mu c(X).
$$

The maximum of all rows in the support of $\mu$ compatible with the current history belongs to $\mathcal F$. It strictly decreases on every omission with $a_i^\mu<1$. The path argument therefore gives

$$
\sum_i\mathbb E_\mu[a_i^\mu\mathbf 1_{\{a_i^\mu<1\}}]\le d_\mu. \tag{3}
$$

For $0\le x,y\le1$ we have

$$
h(xy)\ge y h(x)+x h(y)-e^{-1}x\mathbf 1_{\{x<1\}}.
$$

Indeed with $g(z)=-(1-z)\log(1-z)$ the difference $y h(x)+x h(y)-h(xy)$ is $y g(x)+x g(y)-g(xy)$. Concavity gives $g(xy)\ge y g(x)$ and $g(y)\le1/e$. When $x=1$ the difference is zero.

Take independent rows of laws $\mu,\nu$ and let $Z$ be their union. The two histories determine the history of $Z$. Given those input histories the next omission probability for $Z$ is $a_i^\mu a_i^\nu$, with the two factors independent as random variables of the histories. Apply the scalar bound and sum, using (3) and $Z\in\mathcal F$. This gives

$$
L(\mu,\nu):=\sum_i(q_i^\nu h_i^\mu+q_i^\mu h_i^\nu)-d_\mu/e
\ \le\ H(Z)\ \le\ M. \tag{4}
$$

The supports of the conditional laws need no closure property.

## Averaging the estimates

Let $\mu_v$ be the law of $X$ given leaf $v$. At a coordinate with $q_i^{\mu_v}=1$, the bit is constant and $h_i^{\mu_v}=0$. All other omission probabilities in the leaf are below $t$. Consequently

$$
L(\mu_v,\mu_v)\le 2t\sum_i h_i^{\mu_v}=2t H(\mu_v)\le 2tM.
$$

Average (4) over independent labels $v,w$ of probabilities $\alpha_v,\alpha_w$. For equal labels use this improved upper bound on $L$ itself. Write $q_i=\Pr(i\notin X)$ and $\bar h_i=H(X_i\mid X_{<i},V)$. Since $\sum_v\alpha_v d_{\mu_v}=d$, the resulting estimate is

$$
2\sum_i q_i\bar h_i-d/e
\le\left(1-(1-2t)\sum_v\alpha_v^2\right)M. \tag{5}
$$

Now take $u=1/2+\eta$ and order the coordinates outside $J(u)$ first. They all have $2q_i\ge1-2\eta$. Their $\bar h_i$ sum to

$$
H(X\setminus J(u)\mid V)\ge H(X\setminus J(u))-H(V)
=M-\mathcal H(u)-H(V).
$$

Thus the left side of (5) is at least $(1-2\eta)M-\mathcal H(u)-H(V)-d/e$ by nonnegativity of both entropies. Substitution of (2) proves (1).

## Distinct frequent columns

The estimate yields polynomially many distinct incidence columns exceeding $1/2+\gamma_D$ when $d\le D$. Let $k$ be their number. In the final block $J(1/2+\gamma_D)$ of the preceding order, take one representative of each distinct column first. The repeats contribute no further entropy. For each representative put $r_i=\mathbb E[a_i\mathbf 1_{\{a_i<1\}}]$ under the original uniform law. Since $h(1)=h(0)=0$, Jensen's inequality gives

$$
H(X_i\mid X_{<i})=\mathbb E h(a_i\mathbf 1_{\{a_i<1\}})\le h(r_i).
$$

By (3) the sum of these $r_i$ is at most $D$. For sufficiently large $m$ we have $k\ge D$, since $k\log 2\ge\mathcal H(1/2+\gamma_D)\ge\gamma_D\log m$. Concavity and $h(x)\le x\log(e/x)$ give

$$
\gamma_D\log m\le\mathcal H(1/2+\gamma_D)\le D\log(ek/D),
$$

using that $r\log(ek/r)$ increases up to $r=k$. In particular $k\ge (D/e)m^{\gamma_D/D}$.
