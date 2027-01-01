# The sharp support order for six points in Wasserstein space

Give the following set $V$ the maximum norm distance in three dimensions, with the four $v_i$ in cyclic order.

$$
 \begin{aligned}
 v_0&=(-1,-1/2,0),&v_1&=(0,1/2,1),\\
 v_2&=(1,-1/2,0),&v_3&=(0,1/2,-1),\\
 a_-&=(0,-2,0),&a_+&=(0,2,0).
 \end{aligned}
$$

For a real normed space $X$ and $0<\varepsilon<1$, let $N_X(\varepsilon)$ be the least number of sites in $X$ on which one can support six probabilities whose 1-Wasserstein distances lie between $b$ and $b(1+\varepsilon)$ times the corresponding distances of $V$, for some $b>0$. Count the union of the supports.

**Theorem.** Suppose $\dim X\ge2$ and for some $c>0$ and $p\ge 1$ all unit vectors satisfy

$$
 1-\|(u+v)/2\|\ge c\|u-v\|^p.
 \tag{1}
$$

Then, as $\varepsilon$ decreases to zero,

$$
 N_X(\varepsilon)=\Theta_{c,p}\big(\log(1/\varepsilon)\big).
$$

This includes every real Hilbert space of dimension at least two, with $p=2$ and $c=1/8$ by the parallelogram identity. The lower bound needs a support bound only on the four cycle vertices. The upper bound works in **every** real normed space of dimension at least two and on **every** finite subset of $\ell_\infty^3$, with no dependence on the size of the subset. It also bounds the dimension of a finite transportation cost space needed for a linear embedding of $\ell_\infty^3$.

This sharpens the finite-support estimates in the [six-point argument](../CircleTransportSix/README.md). The new ingredients are a logarithmic average over length thresholds and a dyadic subdivision of a square. The example concerns near isometry for a fixed metric. [ProofAtlas 194](https://www.proofatlas.ai/open-problems/#problem-finite-universality-of-the-planar-wasserstein-one-space) concerns a uniform finite distortion over all finite metrics.

## 1. A square with alternating signs

In a two-dimensional subspace choose unit vectors $e,f$ maximizing the absolute value of their determinant in fixed coordinates. The maximum is positive by compactness and independence of some pair. Replacing either vector by an arbitrary unit vector proves

$$
 \|a e+b f\|\ge\max(|a|,|b|).
$$

Traverse the sides of the parallelogram with vertices $0,e,e+f,f$ in this order. Each side has length one. Use the four labels

$$
 s_0=(+++),\quad s_1=(+--),\quad
 s_2=(-+-),\quad s_3=(--+),
$$

interpreted numerically, so $v_{i+1}-v_i=s_i$. Use labels $s_0,s_1$ on the first and third sides, and $s_2,s_3$ on the second and fourth. The first sign is constant on each side and alternates between sides.

Fix $k\ge1$. Put $h=2^{-k-1}$. In the first half of each side take the interval $[0,h]$ and the $k$ intervals

$$
 [2^j h,2^{j+1}h],\qquad 0\le j<k.
$$

On the latter intervals alternate the two labels. Give the initial interval either permitted label. Reflect this partition in the midpoint of the side, exchanging the two labels upon reflection. We obtain $8(k+1)$ sites around the boundary. Each label has total length one.

On these sites define three potentials starting at zero at the first corner. Across an oriented interval of length $l$ labeled $s_i$ their vector increment is $l s_i$, except on the two end intervals of length $h$ on each side, where the last two increments are replaced by zero. They close up since the first signs alternate by side and each other potential returns to zero at every corner by reflection.

All three potentials are 1-Lipschitz. On each side this follows by addition. The first potential takes values between zero and one, and at distances $a,b$ on adjacent sides from their common corner its difference has magnitude $|a-b|$. For either remaining potential the magnitude at any site is at most half the distance along the side to the nearer corner. Indeed at distance $2^j h$ from the starting corner in the first half, the alternating sum of preceding nonzero increments has magnitude at most its largest term, at most $2^{j-1}h$, including the empty sum at $j=0$. Reflection proves the other half. Thus across adjacent sides the difference is at most $(a+b)/2$. Both bounds are at most $\max(a,b)$, a lower bound on the norm distance. Opposite sides are separated by at least one, sufficient for all three potentials.

For each $i$ let $H_i$ be the sum of $\delta_y-\delta_x$ over the directed intervals $(x,y)$ carrying label $s_i$. In the transportation cost norm $\|H_i\|_{\rm TC}\le1$, and $\sum_i H_i=0$ by telescoping. Each label has total end-interval length $2h$, by reflection on its two sides. Thus evaluation of the three potentials sends $H_i$ to

$$
 \operatorname{diag}(1,1-2h,1-2h)s_i .
$$

On vectors $w\in\mathbb R^3$ put

$$
 Jw=\tfrac14\sum_i (s_i\cdot w) H_i.
$$

The signs have mutual inner products $-1$ for distinct labels and squared length three, so $J s_i=H_i$. The $\pm s_i$ are all cube vertices. By convexity and by the potential evaluations just proved,

$$
 (1-2^{-k})\|w\|_\infty\le\|Jw\|_{\rm TC}\le\|w\|_\infty .
$$

Here the transportation cost norm of a zero-mass vector is the minimum cost of moving its positive part to its negative part. It equals the Wasserstein distance of any two probabilities with that difference, by finite transport duality. For a finite input set, multiply all images by a common sufficiently small positive scalar and add the uniform probability on the sites. Every resulting vector is a probability. Choosing $k=\lceil\log_2(1+1/\varepsilon)\rceil$ gives distortion at most $1+\varepsilon$.

## 2. A circulation with three potentials

For the converse let the four cycle images use $N$ sites in total. The anchor images may be any finitely supported probabilities. Take 1-Lipschitz potentials $F_1,F_2,F_3$ attaining the distances of the ordered pairs

$$
 (v_0,v_2),\quad (a_-,a_+),\quad (v_3,v_1)
$$

by finite transport duality, increasing in expectation from the first endpoint to the second. For each directed cycle edge take an optimal transport plan from the initial probability to the final one. Give its arcs label $s_i$ for edge $i$. An arc from $x$ to $y$ of length $l>0$ has nonnegative error

$$
 e(x,y,i)=\sum_{j=1}^3 \left(l-s_{ij}(F_j(y)-F_j(x))\right).
$$

Discard diagonal arcs. The union of the plans, with masses as weights and labels retained, has equal incoming and outgoing mass at each site. Its total weighted length is at least $4b$. Its total weighted error is at most $32b\varepsilon$. Indeed for coordinates one and three each edge, with appropriate orientation, is half of a shortest two-edge path between the defining endpoints. Its signed expected increment is at least $2b-b(1+\varepsilon)$. For coordinate two orient from lower to higher and append the two links to the anchors. Their source lengths sum to three, so the signed expected increment is at least $4b-3b(1+\varepsilon)$. Subtract all three bounds from three times the edge cost bound $b(1+\varepsilon)$ and sum over the four edges.

This weighted circulation is a positive combination of simple directed cycles, each of at most $N$ arcs. Follow positive arcs until a vertex repeats and subtract the smallest weight on the resulting cycle. This preserves balance and removes at least one arc at each iteration.

## 3. Averaging the length threshold

Consider one cycle. Write $L$ for its longest length, $P$ for its perimeter and $E$ for its total error, all unweighted. Put

$$
 A=8p c^{-1/p}.
$$

We claim

$$
 E\ge \frac{c e^{-AN}}{4^p N^{p+1}}P .
 \tag{2}
$$

For $0<t\le L$ put $B(t)=\sum_{l<t}(l/t)^{1/p}$, summing over the arc lengths with multiplicity. Each arc contributes at most $p$ to the integral of $B(t)$ against $dt/t$ on $(0,L]$. Hence some threshold $L e^{-AN}\le t\le L$ satisfies

$$
 B(t)\le p/A=c^{1/p}/8.
$$

Call arcs of length at least $t$ long. The total length of the rest is at most $t B(t)$, since $p\ge1$. Note $c^{1/p}\le1/2$ by taking $v=-u$ in (1).

Suppose (2) fails. Since $P\le NL$, we have $E<c t/(4N)^p$. Consider two successive long arcs of lengths $l,m$ and directions $u,v$, separated by short arcs of total length $r$. Their two labels share a sign in at least one coordinate. The corresponding signed potential increases over their combined path by at least $l+m-E-r$. The endpoint distance is at most $\|lu+mv\|+r$. On splitting off the excess of the longer arc over the shorter one, (1) gives

$$
 2ct\|u-v\|^p\le l+m-\|lu+mv\|\le E+2r .
$$

If at least two long arcs occur, sum the resulting direction differences around the list. The gaps are disjoint, and $(a+b)^{1/p}\le a^{1/p}+b^{1/p}$ for nonnegative numbers. The total is at most

$$
 N\left(\frac{E}{2ct}\right)^{1/p}
   +c^{-1/p} B(t)<\tfrac14+\tfrac18.
$$

Thus every long direction is at distance less than $1/2$ from the longest arc's direction. This also holds for a single long arc. A norm-one functional attaining one on the longest direction therefore gives more than $L/2$ on the sum of the long displacements. The short arcs have total length at most $t/16$. This contradicts closure and proves (2).

Sum (2) with the weights from Section 2. Comparing the total error and length gives

$$
 \varepsilon\ge \frac{c\, e^{-AN}}{8\cdot 4^p N^{p+1}} .
$$

Taking logarithms gives the asserted lower bound. Together with the square construction this proves the theorem. The same order holds if one counts the maximum support size of an individual image, since there are only six images.
