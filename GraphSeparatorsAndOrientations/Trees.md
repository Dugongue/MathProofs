# Tournament anti-Sidorenko orientations of spiders and subdivisions

For an orientation $H$ of a tree with $m$ edges and a nonempty tournament $T$, let $t(H,T)$ be the probability that a uniformly random map from $V(H)$ to $V(T)$ preserves every arc. Call $H$ tournament anti-Sidorenko if $2^m t(H,T)\le 1$ for every $T$.

[Fox, Himwich, Mani and Zhou, Conjecture 1.12](https://arxiv.org/abs/2402.08418) ask whether every tree has such an orientation. We prove two cases.

* **Theorem 1.** Every spider has a tournament anti-Sidorenko orientation. The paths meeting at the centre may have arbitrary positive lengths, with arbitrary multiplicities.
* **Theorem 2.** Replace each edge of any tree by a path of length at least $18005$. The resulting tree has a tournament anti-Sidorenko orientation. Lengths may vary independently and there is no bound on the degrees.

The first result extends the three-leg theorem of [Chen, Clemen and Noel, Theorem 1.7](https://arxiv.org/abs/2605.14138). The second allows arbitrarily many branching vertices. Its length bound is chosen for convenience. Neither result settles the conjecture for all trees.

## Operators and a pointwise upper bound

Use the uniform probability measure on the vertices of $T$. Write $\mathbf 1$ for the constant one function and $Jf=(\mathbb E f)\mathbf 1$. Add diagonal entries $1/2$ to the adjacency matrix of $T$ to obtain $W$. Write $n=|T|$ and

$$
K=2W/n=J+C,\qquad K^*=J-C.
$$

Here $C^*=-C$ and $|C_{ij}|\le 1/n$. Both $J+C$ and $J-C$ preserve pointwise inequalities. A rooted oriented tree has a profile obtained by fixing the root image, averaging over all other images, and weighting each arc by twice the corresponding entry of $W$. A child profile $f$ contributes $(J+C)f$ for an edge from parent to child and $(J-C)f$ for the reverse edge. Multiply the contributions at each vertex. The average root profile bounds $2^m t(H,T)$ from above since adding diagonal weights only increases it.

Set $d=C\mathbf 1$, $\delta=\|d\|_2^2$, and $a=41/100$. We use

$$
\|C\|_{2\to 2}\le 2/\pi<\sqrt a<2/3,\qquad
\delta\le 1/3,\qquad
\|Cf\|_\infty\le\|f\|_2.
$$

The first two bounds are in [Chen and Lin, Section 2.2](https://arxiv.org/pdf/2609.14655v2). Their Euclidean normalization identifies our $\mathbf 1$ with the Euclidean unit constant vector. The last estimate follows by Cauchy–Schwarz on each row.

Define

$$
g_k=\sum_{j=0}^k C^j\mathbf 1,\qquad D_k=1-\mathbb E g_k.
$$

Odd powers have zero mean, and $\mathbb E C^{2j}\mathbf 1=(-1)^j\|C^j\mathbf 1\|_2^2$. The magnitudes decrease by a factor at most $a$ at each step of this alternating series. Hence $D_0=D_1=0$, and for $k\ge 2$,

$$
(1-a)\delta\le D_k\le\delta.
$$

The key pointwise bound for a directed path starting at its root is

$$
0\le K^k\mathbf 1\le g_k.
$$

Indeed $K g_k=g_{k+1}-D_k\mathbf 1$, so induction proves the bound. In particular $v=\sum_{j\ge 0} C^j\mathbf 1$ is nonnegative. This implies

$$
1\pm Cv\ge 0
$$

because $(J\pm C)v\ge 0$ and $\mathbb E v\le 1$.

## Proof of Theorem 1

First remove pairs of legs of equal length $k+1$. Both tails of length $k$, starting one step from the centre, are directed away from the centre. Give their two initial edges opposite directions. With $f=K^k\mathbf 1$, their joint contribution is

$$
(\mathbb E f)^2-(Cf)^2\le 1.
$$

Thus each such pair can be restored without increasing the root profile. If at most three legs remain, use the three-leg theorem cited above, or a consistently directed path for one or two legs. For the path the bound follows from $\mathbb E g_k\le 1$. The empty collection has profile one. In the three-leg case the cited theorem applies to fractional tournaments as well, by the equivalence in [Chen and Lin, Proposition 2.1](https://arxiv.org/pdf/2609.14655v2).

Suppose now that $t\ge 4$ legs remain, of distinct lengths $\ell_1>\cdots>\ell_t$. Direct all tails away from the centre and give the initial edges signs $s_i=\eta(-1)^{i-1}$, where $+1$ means outwards. The sign $\eta$ will depend only on the lengths. The contribution of leg $i$ is at most

$$
1-D_{\ell_i-1}+s_i\sum_{j=1}^{\ell_i} C^j\mathbf 1.
$$

The majorant is nonnegative by the pointwise bound and positivity of $J+s_i C$. Using $1+x\le e^x$, the product is at most $\exp(h-D)$, where

$$
D=\sum_i D_{\ell_i-1},\qquad
h=\eta\sum_{j\ge 1} b_j C^j\mathbf 1,\qquad
b_j=\#\{i \mid \ell_i\ge j\}\pmod 2\ \in\{0,1\}.
$$

If any even index occurs with $b_{2u}=1$, take the least such $u$ and choose $\eta$ so its mean contribution is nonpositive. Otherwise use $\eta=1$. Then $\mathbb E h\le 0$. Indeed, the total magnitude of all later mean contributions is at most $a/(1-a)$ times that of the chosen term, and $a<1/2$.

We record a norm estimate for any such binary mask. If the first allowed odd and even indices are respectively $p$ and $q$, then

$$
\left\|\sum_{j\ge1} b_j C^j\mathbf 1\right\|_2^2
\le \delta\,\frac{a^{p-1}+a^{q-1}}{(1-a^2)^2}.
$$

Here an absent parity contributes zero. The odd and even sums are orthogonal by skew-symmetry. In the odd sum factor out $C^p$ and apply the spectral theorem to $-C^2$, whose eigenvalues lie in $[0,a]$. For each such eigenvalue $x$, the scalar sum $\sum_{r\ge 0} b_{p+2r}(-x)^r$ lies between $-x/(1-x^2)$ and $1/(1-x^2)$ by retaining just the negative or positive terms. Now $\|C^p\mathbf 1\|_2^2\le a^{p-1}\delta$. The even sum has the same proof.

Separating the first term of $h$ and using the row bound on the rest with the shifted mask gives

$$
\|h\|_\infty\le 1+\sqrt{\delta(1+a)}/(1-a^2)<2.
$$

For $x\le2$, Taylor's integral remainder gives $e^x\le 1+x+(11/10)x^2$ since $(e^2-3)/4<11/10$. Thus $\log\mathbb E e^h\le (11/10)\|h\|_2^2$. It remains to compare this bound with $D$.

* If $t$ is even, $b_1=0$. Use $p=3,q=2$. At least two lengths are at least three, so

$$
\frac{11}{10}\frac{a^2+a}{(1-a^2)^2}<2(1-a)\le D/\delta.
$$

* If $t$ is odd and $b_2=0$, use $p=1,q=4$. At least three lengths are at least three, so

$$
\frac{11}{10}\frac{1+a^3}{(1-a^2)^2}<3(1-a)\le D/\delta.
$$

* If $t$ is odd and $b_2=1$, no leg has length one, since lengths are distinct. At least four lengths are at least three. Use $p=1,q=2$ to get

$$
\frac{11}{10}\frac{1+a}{(1-a^2)^2}<4(1-a)\le D/\delta.
$$

When $\delta=0$ the profile is identically one and no division is needed. In all cases the product has mean at most one, proving Theorem 1.

## Long directed paths

For Theorem 2 we need the following quantitative consequence of [Chen and Lin, Lemma 3.1 and its proof in Sections 3.1–3.2](https://arxiv.org/pdf/2609.14655v2).

$$
\|K^j\|_{2\to2}\le e^{-(j-4)\delta/3}\qquad(j\ge4).
$$

Their bound is $\theta^{j-c}$ with $c=2/(1-4/\pi^2)<4$. For $0<\delta\le1/6$ their choice satisfies

$$
1=\theta\langle\mathbf 1,(\theta^2 I+A)^{-1}\mathbf 1\rangle,
\qquad A=-C^2,\qquad 0<\theta<1.
$$

Consequently

$$
1-\theta=\langle\mathbf 1,A(\theta^2 I+A)^{-1}\mathbf 1\rangle
\ge\delta/(1+a).
$$

For $1/6\le\delta\le1/3$ their choice is $(1+2\delta/3)^{-3/4}\le e^{-\delta/3}$ by $\log(1+y)\ge y/(1+y)$. The regular case follows since $C\mathbf 1=0$. We also have $\|K^j\|_{2\to2}\le 3$ for every $j$, using $\|K\|_{2\to2}\le\sqrt{2}$ for the first three powers. This last bound follows from the Frobenius norm since $0\le K_{ij}\le 2/n$ and the sum of all entries is $n$.

Suppose $f$ is a nonnegative function with

$$
\|f\|_2\le 1,\qquad \|f-\mathbf 1\|_2\le100\sqrt\delta.
$$

Write $w_j=K^j f$ and $\mu_j=\mathbb E w_j$. We claim the following decomposition for $m\ge1$.

$$
w_m=\mu_m v+U_m+R_m,\qquad
\|U_m\|_2\le 1000\delta,\qquad
\|R_m\|_2\le103(2/3)^m\sqrt\delta.
$$

To see this, let $z_j=\|w_j-\mu_j\mathbf 1\|_2$. Since $0\le\mu_j\le3$ and $w_{j+1}=\mu_j\mathbf 1+Cw_j$,

$$
z_{j+1}\le3\sqrt\delta+(2/3)z_j.
$$

Thus $z_j\le109\sqrt\delta$ for all $j$. Also

$$
|\mu_{j+1}-\mu_j|=|\langle d,w_j-\mu_j\mathbf 1\rangle|\le109\delta.
$$

Expanding the recursion and using $v=\mathbf 1+Cv$ gives the decomposition with

$$
U_m=\sum_{i=0}^{m-1}(\mu_{m-1-i}-\mu_m)C^i\mathbf 1
   + C^m(\mu_0-\mu_m)v,\qquad
R_m=C^m(f-\mu_0 v).
$$

Since $v=(I-C)^{-1}\mathbf 1$, skew-symmetry gives $\|v\|_2\le1$ and $\|v-\mathbf 1\|_2=\|Cv\|_2\le\sqrt\delta$ by applying $(I-C)^{-1}$ to $d$. The term at index $m$ costs at most $109m(2/3)^m\delta$. Including it in the sum gives $\|U_m\|_2\le109\delta\sum_{i\ge0}(i+1)(2/3)^i<1000\delta$. Finally $\|f-\mu_0v\|_2\le z_0+\mu_0\sqrt\delta\le101\sqrt\delta$, as required.

## Proof of Theorem 2

Set $L=18005$. Split each replacement path into segments of lengths from $L$ to $2L-1$, using lengths $L$ until a final segment remains. Root the tree formed by the segment endpoints. Depth in this tree counts segments. A vertex's word is the list of segment lengths from the root to that vertex.

Assign signs $\tau_x\in\{-1,1\}$ to the endpoints so that each of the following sets has sign sum of absolute value at most one.

1. The children of any vertex.
2. The descendants of any vertex with any one specified word.

Indeed, work separately at each depth. Sets in the second family are nested or disjoint. Pair elements within each of these sets from the smallest sets upwards, matching the still unpaired elements until at most one in the set remains. Independently pair siblings leaving at most one unpaired in each sibling set. The union of these two matchings is bipartite since its cycles alternate. Signs from a bipartition therefore work.

For a segment from $x$ to its child $y$, assign the first edge sign $s_y=\tau_x\tau_y$, positive towards the child. Direct all other edges towards the child. These choices depend only on the tree.

Define functions $h_x$ recursively by

$$
h_x=\sum_{y} s_y\left(\sum_{j=1}^{\ell_y} C^j\mathbf 1+C^{\ell_y}h_y\right),
$$

where $y$ ranges over children and $\ell_y$ is the segment length. Write $h_x=\sum_{j\ge1} b_j C^j\mathbf 1$, using the formal expansion at this vertex. For $j\le L$ the coefficient is the sibling sum $\sigma=\sum_y s_y$, so $|\sigma|\le1$. For $j>L$, the terms correspond to descendants whose last segment contains the step at distance $j$ from $x$. All descendants with a fixed word either contribute together or are all absent within this subtree. Each contributes the product of signs along its route, which telescopes to $\tau_x\tau_{\rm descendant}$. Thus each word contributes at most one in absolute value. When $(k-1)L<j\le kL$, the contributing routes have at most $k$ segments, so there are at most $\sum_{i=1}^k L^i\le2L^k$ possible word extensions. With $\rho=2/3$ this yields

$$
\sum_{j>L}|b_j|\rho^{j-2}
\le \frac{6L^2\rho^{L-1}}{1-L\rho^L}<1.
$$

For the last inequality one can use $\rho^{10}<1/50$. Since $\sum_{j=2}^L\rho^{j-2}\le3$, writing $h_x=\sigma d+C u$ gives $\|u\|_2\le4\sqrt\delta$ by taking $u=\sum_{j\ge2}b_j C^{j-1}\mathbf 1$. In particular

$$
\|h_x\|_2\le4\sqrt\delta,\qquad
\|h_x\|_\infty\le1+4\sqrt\delta,\qquad
|\mathbb E h_x|\le4\delta.
$$

We induct from the leaves upwards. At each endpoint the actual profile is bounded pointwise by a nonnegative function $f$ satisfying the two norm bounds of the preceding section. Leaves have $f=\mathbf 1$. A child with majorant $f_y$ at distance $\ell_y=m+1$ contributes at most $(J+s_y C)K^m f_y$. By the power estimate the mean $\mu_m$ of $K^m f_y$ is at most $e^{-6000\delta}$. If $\delta\ge 1/6000$, each contribution is at most $2\mu_m\le 2/e$ by the entry bound, so taking $\mathbf 1$ at each endpoint works. The case $\delta=0$ is immediate.

Now suppose $0<\delta<1/6000$. Strengthen the induction by requiring $\|f-\mathbf 1-h_x\|_1\le4000\delta$, which holds at leaves. Set $B=1-3000\delta$. Then $e^{-6000\delta}\le B$ since $e^{-z}\le1-z/2$ for $0\le z\le1$.

In the decomposition for child $y$, $R_m=C^m(f_y-\mu_0v)$. We may replace this by $C^m(\mathbf 1+h_y-v)$ at cost at most $\delta$ in $L^2$. Indeed $|1-\mu_0|\le4004\delta$ by induction and the mean bound on $h_y$. The difference before applying $C^m$ has $L^1$ norm below $9000\delta$ since $\|v\|_1\le1$. The first application of $C$ maps $L^1$ to $L^\infty$ with norm at most one, and the remaining applications cost a factor at most $\rho^{m-1}$ in $L^2$.

Using $1\pm Cv\ge0$ and the row bound, the child's contribution is at most

$$
B(1+s_y Cv)+1001\delta+s_y C^{\ell_y}(\mathbf 1+h_y-v).
$$

Use $Cv-C^{\ell_y}(v-\mathbf 1)=\sum_{j=1}^{\ell_y}C^j\mathbf 1$. Applying $1+z\le e^z$ to each bound, at a parent with $t\ge1$ children the product is at most

$$
\exp(-1999t\delta+X)\le F:=\exp(-400\delta+X),
\qquad X=h_x-3000\delta\,\sigma Cv.
$$

Since $\|Cv\|_2\le\sqrt\delta$, $\|Cv\|_\infty\le1$ and $|\mathbb E Cv|\le\delta$, we have

$$
\|X\|_2\le 5\sqrt\delta,\qquad
\|X\|_\infty\le 2,\qquad
|\mathbb E X|\le5\delta.
$$

For $z\le4$ Taylor's integral remainder gives $e^z\le1+z+4z^2$. Hence $\mathbb E F^2\le e^{-800\delta}(1+10\delta+400\delta)\le1$. By the mean value theorem,

$$
\|F-\mathbf 1\|_2\le400\delta+e^2\|X\|_2\le100\sqrt\delta.
$$

Finally $\mathbb E e^X\le1+105\delta$, so

$$
\|F-\mathbf 1-h_x\|_1
\le400\delta(1+105\delta)+4\|X\|_2^2+3000\delta\|Cv\|_1
\le4000\delta.
$$

This closes the induction. The mean of the root profile is at most its majorant's $L^2$ norm, proving the theorem.
