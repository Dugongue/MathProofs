# Sharp Hilbert distortion for finite groups of Clifford translations

Let $(X,d)$ be any metric space admitting an isometric embedding $f$ into a real Hilbert space. A Clifford translation is an isometry whose displacement is constant. Suppose a finite group $H$ acts on $X$ by Clifford translations, so that

$$
\ell(h)=d(x,hx)
$$

is independent of $x$ for every $h\in H$. Equip the orbit space with the metric $\delta([x],[y])=\min_{h\in H}d(x,hy)$. Write $c_2$ for the infimal distortion of a bi-Lipschitz embedding in a Hilbert space.

**Theorem.** With a universal constant $C$,

$$
\boxed{\quad c_2(X/H)\le C\sqrt{\log(2|H|)}.\quad}
$$

The order is optimal, even for binary linear codes acting on Euclidean cubes by bit flips. The bound is independent of the dimension of the ambient Hilbert space and the ratio between the largest and smallest positive displacements.

This applies to every quotient of an Abelian group carrying a translation-invariant Hilbertian metric by a finite subgroup. It also applies to a finite translation quotient of a rectangular flat torus with the Euclidean product of circle geodesic distances, up to a factor $\pi/2$. Indeed, replacing each circle metric by the chord metric costs at most this factor, preserves translation invariance, and gives a Hilbertian product. The comparison survives taking minima over the subgroup. The same holds for products of finite cycles with arbitrary edge lengths constant on each cycle.

For the general orbit embedding problem see [Mixon, Qaddura and Vose](https://arxiv.org/abs/2506.04425). The constant-displacement assumption concerns the given subset $X$ of Hilbert space. A finite isometry group of an entire Hilbert space has a fixed point, so this assumption on the entire space would force a trivial action.

## 1. Orbit averages at one scale

For $t>0$ let $\phi_t(x)$ be unit vectors with inner products $\exp(-t d(x,y)^2)$. They exist by expanding $\exp(2t\langle f(x),f(y)\rangle)$ in tensor powers and multiplying the vectors by $\exp(-t\|f(x)\|^2)$. Put

$$
D_t=\sum_{h\in H}e^{-t\ell(h)^2},\qquad
F_t([x])=\frac{\sum_{h\in H}\phi_t(hx)}{\sqrt{|H|D_t}}.
$$

These are again unit vectors, with inner product

$$
K_t(x,y)=D_t^{-1}\sum_{h\in H}e^{-t d(x,hy)^2}.
$$

For any pair choose representatives with $d(x,y)=\delta([x],[y])=\delta$. For fixed $h$ write $s=\ell(h)^2$, $a=d(x,hy)^2$ and $b=d(x,h^{-1}y)^2=d(hx,y)^2$. The four-point identity gives

$$
\frac{a+b}{2}-s
=\langle f(x)-f(y),f(hx)-f(hy)\rangle\in[-\delta^2,\delta^2].
$$

Thus $(e^{-ta}+e^{-tb})/2\ge e^{-t(s+\delta^2)}$. Averaging over inverse pairs gives

$$
\|F_t([x])-F_t([y])\|^2=2(1-K_t(x,y))\le 2t\delta^2.
\tag{1}
$$

We also need an upper bound for the excess from a remote pair. For $\sqrt s\ge2\delta$,

$$
\frac{e^{-ta}+e^{-tb}}2-e^{-ts}
\le C_0\min(1,t\delta^2)e^{-ts/8}.
\tag{2}
$$

Indeed $a,b\ge s/4$ and $|a-s|,|b-s|\le(5/2)\sqrt s\,\delta$ by the triangle inequality. Taylor expansion about $s$ bounds the left side by

$$
t\delta^2 e^{-ts}+\tfrac{25}8 t^2s\delta^2 e^{-ts/4}
\le C_0t\delta^2 e^{-ts/8}.
$$

The direct bound $e^{-ts/4}$ proves (2) in the remaining range. The quadratic dependence on $\delta$ will allow a single map to handle an arbitrarily large gap in the displacement spectrum.

## 2. Allocating the scales

For $j\in\mathbb Z$ let $R_j=2^j$, $m_j=|\{h: \ell(h)\le R_j\}|$ and $a_j=\log(m_{j+1}/m_j)$. Call $j$ active if $a_j>0$. The sum of all $a_j$ is at most $\log|H|$. The number of active indices is also $O(\log |H|)$. Indeed, for an active $j$ take $h$ with $R_j<\ell(h)\le2R_j$. The elements of length at most $R_j/4$ and their left translates by $h$ form disjoint sets within length $4R_j$, by subadditivity of $\ell$ and invariance under inversion. Hence $m_{j+2}\ge2m_{j-2}$, and summing the logarithmic increments proves the assertion.

Define

$$
q_j=1+\sum_{l\ge-2}2^{-\max(l,0)}a_{j+l}.
$$

We have

$$
\sum_{j\ {\rm active}}q_j\le C_1\log |H|,\qquad
\log\frac{m_{j+l+1}}{m_{j-2}}\le 2^l q_j\quad(l\ge0).
\tag{3}
$$

These follow by summing a geometric series and bounding each coefficient in the finite partial sum below by $2^{-l}$, respectively.

For a sufficiently large universal $B$ set $t_j=Bq_j/R_j^2$. Use the map

$$
\Psi([x])=
\frac1{|H|}\sum_{h\in H}f(hx)
\ \oplus\!
\bigoplus_{j\ {\rm active}} R_j F_{t_j}([x]).
$$

The first component is 1-Lipschitz by averaging at a minimizing pair of representatives. Equations (1) and (3) show that $\Psi$ has squared Lipschitz constant at most $1+2BC_1\log |H|$.

## 3. Separation

Fix an active $j$ and abbreviate $R=R_j$, $q=q_j$, $t=t_j$.

**Nearby scales.** If $R/2\le\delta\le4R$, then $K_t\le1/2$. Indeed $D_t\ge m_{j-2}e^{-tR^2/16}$. In the numerator the terms with $\ell(h)\le8R$ contribute at most $m_{j+3}e^{-tR^2/4}$. For $\ell(h)>8R$ we have $d(x,hy)\ge\ell(h)/2$. Grouping into shells $(2^lR,2^{l+1}R]$ and applying (3) gives

$$
K_t\le e^{4q-3Bq/16}
+\sum_{l\ge3}\exp\left(2^lq-Bq(4^l/4-1/16)\right).
$$

This is at most $1/2$ for large universal $B$ since $q\ge1$. Thus this component of $\Psi$ separates the pair by at least $R\ge\delta/4$.

**Gaps.** Suppose $0<\delta\le R/2$ and every element of length at most $R$ has length at most $\delta/2$. Write $D_{\rm in}$ for the contribution of these elements to $D_t$. Then

$$
D_{\rm in}\ge m_j e^{-t\delta^2/4}\ge m_j e^{-tR^2/16}.
$$

The corresponding numerator is at most $e^{-3t\delta^2/4}D_{\rm in}$, since each $d(x,hy)\ge\delta$. Its deficit is therefore at least $c_0\min(1,t\delta^2)D_{\rm in}$ where $c_0=1-e^{-3/4}$. The other elements are paired under inversion. By (2) and (3) their total excess is at most

$$
C_0\min(1,t\delta^2) D_{\rm in}
\sum_{l\ge0}\exp\left(2^l q-Bq(4^l/8-1/16)\right).
$$

Taking $B$ sufficiently large makes the series smaller than $\min(1,c_0/(2C_0))$ uniformly for $q\ge1$, by comparison with $\sum_{l\ge0}\exp(-B4^l/32)$. The same series bounds $(D_t-D_{\rm in})/D_{\rm in}$, using the stronger exponent $4^l$ in place of $4^l/8$. Thus $D_t\le2D_{\rm in}$ and

$$
1-K_t\ge(c_0/4)\min(1,t\delta^2).
$$

Since $tR^2\ge1$ and $\delta\le R$, the scaled map separates the pair by at least $c\delta$.

**Exhaustion.** If $\delta>0$ lies in no nearby band, take the least active $j$ with $R_j\ge2\delta$, if one exists. For each earlier active $i$, we have $R_i<2\delta$ and hence $\delta>4R_i$ by exclusion of the band. All positive lengths at most $R_j$ then lie in shells with upper endpoint below $\delta/2$, as required for the gap estimate. If there is no such $j$, all lengths are at most $\delta/2$. In this case the squared separation under the first component of $\Psi$ equals

$$
\frac1{|H|}\sum_{h\in H}\big(d(x,hy)^2-\ell(h)^2\big)
\ge 3\delta^2/4
$$

by expanding the squared difference of the two means. This finishes the upper bound.

## 4. Sharpness

We include the binary code argument following the Fourier method of [Khot and Naor](https://arxiv.org/abs/math/0510547). Take $X=\mathbb F_2^{2k}$ with Euclidean distance on binary vectors, the square root of Hamming distance. Choose a $k$-dimensional subspace $H$ whose orthogonal code $H^\perp$ has minimum nonzero Hamming weight at least $\alpha (2k)$ for some universal $\alpha>0$. For large $k$ such a choice exists. A fixed nonzero vector lies in a uniformly random dual code with probability at most $2^{-k}$, and the number of vectors of weight at most $\alpha (2k)$ is at most $2^{k/2}$ for small $\alpha$, by the binomial theorem applied with weight $\alpha/(1-\alpha)$. The same count shows that at most a $2^{-k/2}$ fraction of cosets have representatives of weight at most $\alpha(2k)$.

Translation by $H$ acts by Clifford translations. The average squared distance of independent uniform points in the quotient is at least $ck$. For any Hilbert map $g$ on the quotient, lift to the cube and expand in Walsh characters. Only frequencies in $H^\perp$ occur. Thus with $x$ uniform and $i$ a uniform coordinate,

$$
\mathbb E_{x,i}\|g(x+e_i)-g(x)\|^2
=4\sum_{v\in H^\perp}\frac{\operatorname{wt}(v)}{2k}\|\widehat g(v)\|^2
\ge4\alpha\operatorname{Var}(g).
$$

For a noncontracting map the variance is at least $ck/2$, and each step has quotient length at most one. Its Lipschitz constant is therefore at least $c'\sqrt k$, as claimed since $|H|=2^k$.
