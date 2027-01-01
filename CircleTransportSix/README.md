# A six-point distinction between transport measures and the completed space

Let $W_1(X)$ denote the space of Borel probability measures with finite first moment and the 1-Wasserstein distance. Write $\mathcal F(X)$ for the real Lipschitz-free space, the completion of finite linear combinations of point masses of total mass zero in the transportation cost norm. Give the unit circle $C$ the Euclidean chord metric.

**Theorem.** The following six points with the maximum metric have infimal distortion one in $W_1(C)$, using even finitely supported probabilities:

$$
 \begin{aligned}
 v_0&=(-1,-1/2,0),&v_1&=(0,1/2,1),\\
 v_2&=(1,-1/2,0),&v_3&=(0,1/2,-1),\\
 a_-&=(0,-2,0),&a_+&=(0,2,0).
 \end{aligned}
$$

But they have **no** isometric embedding, at any common scale, in $W_1(X)$ for any separable strictly convex Banach space $X$. In a Hilbert space, if the four images of the $v_i$ together use at most $N$ support points, $N\ge 2$, then the distortion is at least

$$
 1+\frac{(100N^3)^{-N}}{64N^3}.
 \tag{1}
$$

In contrast, $\mathcal F(C)$ contains a linearly isometric, contractively complemented copy of $\ell_\infty^3$. The construction uses the circle alone, with no change to its metric.

These are exact-isometry results related to [ProofAtlas 194](https://www.proofatlas.ai/open-problems/#problem-finite-universality-of-the-planar-wasserstein-one-space). They leave the question about a universal finite distortion bound open. For related problems see [Andoni, Naor and Neiman](https://arxiv.org/abs/1509.08677), [Khan, Mim and Ostrovskii](https://arxiv.org/abs/1907.01155) and [isometric copies over finite metric spaces](https://arxiv.org/abs/2609.16230). Allowing the underlying finite metric to vary freely is different from requiring Euclidean distances.

## 1. Three potentials and a circulation

Suppose the distances in the image are between $b$ and $b(1+\delta)$ times the displayed metric, with $b>0$. Write $\mu_p$ for the image of $p$. Orient the four cycle edges from $v_i$ to $v_{i+1}$, with indices modulo four. The increments in order are

$$
 (+++),\quad (+--),\quad (-+-),\quad (--+).
$$

Interpret the signs as numbers and denote the four triples by $s_i$. Any two, including repetitions, agree in at least one coordinate.

By Kantorovich–Rubinstein duality take real 1-Lipschitz functions $f_1,f_2,f_3$ attaining the distances for the ordered pairs

$$
 (v_0,v_2),\qquad(a_-,a_+),\qquad(v_3,v_1),
$$

respectively, with larger integral at the second endpoint. The usual dual supremum is attained by normalizing at one point, taking a diagonal subsequence on a countable dense set and using the first moments for dominated convergence. Optimal plans exist by weak compactness of couplings and lower semicontinuity of cost.

For each cycle edge take an optimal plan $\pi_i$ from its initial measure to its final one. For a pair $(x,y)$ carrying label $i$ put

$$
 e_i(x,y)=\sum_{j=1}^3
 \big(\|y-x\|-s_{ij}(f_j(y)-f_j(x))\big)\ge0 .
$$

For coordinates one and three the signed expected increment is at least $2b-b(1+\delta)$ by subtracting the other edge of the two-edge route joining the corresponding endpoints. For coordinate two, orient the edge from the lower to the higher second coordinate and add the two links to the anchors. The two links have total source length three, so the signed increment is at least $4b-3b(1+\delta)$. As every plan has cost at most $b(1+\delta)$,

$$
 \sum_i\int e_i\,d\pi_i\le32b\delta,\qquad
 \sum_i\int \|y-x\|\,d\pi_i\ge4b .
 \tag{2}
$$

Remove every diagonal pair from the plans. Their sum still has equal first and second marginals by telescoping, and (2) is unchanged.

If $\delta=0$, normalize the remaining sum to a probability. By disintegrating over the initial point, with labels retained, we obtain a stationary chain of steps starting from the common normalized marginal. Almost surely all steps have positive length and zero error. Any consecutive two have a shared sign coordinate. The signed potential for it increases by the sum of the two lengths, forcing equality in the triangle inequality. Strict convexity makes both steps point in the same direction. Induction shows that the distance after $n$ steps equals the sum of their lengths. Its expectation grows linearly with positive slope by stationarity. Yet it is at most twice the first moment of the stationary law, a contradiction. Removing the diagonal before building the chain is important because stationary steps of length zero could otherwise allow turns.


## 2. Quantitative form for finitely many sites

On $N$ sites the labeled circulation splits as a positive sum of simple directed cycles of at most $N$ steps. Follow positive arcs up to a repeated vertex, subtract the least weight on that cycle, and repeat. Each subtraction eliminates at least one labeled arc.

On one cycle denote the total error by $E$, the longest length by $L$, and put $r=(100N^3)^{-1}$. Among the $N$ bands $[Lr^{j+1},Lr^j)$, $0\le j<N$, at least one is empty since the longest step occupies none. Put $a=Lr^j$ for such a band and call steps of length at least $a$ long. They include the longest. The total length of short steps is at most $Nra$.

Suppose $E<Lr^N/(8N^2)$. Between successive long steps of lengths $l,m$ and unit directions $u,v$, let the intervening short steps have total length $h$. Using a common signed potential on the long steps and allowing a decrease by $h$ on the intervening portion gives

$$
 l+m-\|lu+mv\|\le E+2h .
$$

In a Hilbert space the left side is at least $\min(l,m)\|u-v\|^2/4$, by taking the difference of squares. Hence $\|u-v\|<1/N$. All long directions are within distance one of the longest direction by the triangle inequality along the list, so project onto it with coefficient at least $1/2$. This conclusion also holds if there is only one long step. The short steps cannot cancel even $L/2$, contradicting closure.

Thus each cycle has error at least $r^N/(8N^3)$ times its perimeter. Sum with the cycle weights and apply (2) to obtain $32b\delta\ge 4b r^N/(8N^3)$, which is (1).

## 3. Finite approximations with distortion tending to one

Use $4k$ equally spaced circle points $z_i$, with cyclic indexing, $k\ge2$, adjacent chord length $l$. For each $j=0,1,2,3$ put

$$
 h_j=\frac1{kl}\sum_{i\equiv j\bmod4}(\delta_{z_{i+1}}-\delta_{z_i}).
$$

Each has transportation cost at most one and their sum is zero. For each coordinate $a=1,2,3$ define a potential on the vertices by successive increments $l s_{ja}$ at steps congruent to $j$. This is consistent and its oscillation is at most $2l$. Thus its Lipschitz constant is at most $\sec(\pi/(4k))$, since nonadjacent vertices have distance at least $2l\cos(\pi/(4k))$.

Define $J e_a=\frac14\sum_j s_{ja} h_j$ on coordinate vectors. Then $J s_j=h_j$ since the sign triples have squared norm three and mutual inner product minus one. The eight signed triples $\pm s_j$ exhaust the cube vertices, so $\|J\|\le1$ from the maximum norm. The three potentials recover the input coordinates by orthogonality of the sign columns. Hence $\|Jx\|\ge\cos(\pi/(4k))\|x\|_\infty$.

On any finite input set add a fixed uniform probability to a sufficiently small common positive multiple of $Jx$. This gives probabilities whose Wasserstein distances are exactly the scaled norms of the differences. In particular this proves the infimal-distortion assertion.


## 4. Exact isometry in the completion

A distributed version of the four labels overcomes the chord deficit at every scale. Take $T=2\pi/16$. We partition $[0,T)$ into four measurable colors of equal measure, so that in every dyadic subinterval of length $d$ each color occupies measure at least $d^2/(4T)$.

Start with the probability vector $(1/4,1/4,1/4,1/4)$. At each dyadic split choose the two largest coordinates, breaking ties by index. On the left child transfer half the smaller of these two entries from the second to the first. On the right child transfer the same amount in reverse. The assigned vectors form a bounded martingale under normalized Lebesgue measure and converge almost everywhere. Since the changes tend to zero, the second largest coordinate tends to zero. The limit therefore chooses a single color almost everywhere. Its averages on dyadic intervals are the assigned vectors by dominated convergence. No coordinate decreases by more than a factor two at a split, proving the bound.

Repeat this coloring with period $T$ along the circle parametrized by unit speed. Write $S(t)=s_j$ at a point of color $j$. Each scalar primitive $F_a(t)=\int_0^t S_a(u)\,du$ is periodic. It is 1-Lipschitz for chord distance. To see this, take a shorter arc of length $h\le\pi$. If $h\ge2T$, periodicity bounds the difference by $T$, whereas the chord is at least $2h/\pi$. For $0<h<2T$, the arc contains an entire cell of the repeated dyadic grid with length $h/4<d\le h/2$. Each sign in a coordinate therefore occupies at least $h^2/(64T)$ of the arc. Thus

$$
 |\Delta F_a|\le h-h^2/(32T)
 \le h-h^3/24\le 2\sin(h/2),
$$

where $2T^2\le 24/32$.

For an interval $[c,d)$ let $D1_{[c,d)}=\delta_{z(d)}-\delta_{z(c)}$, with $z$ the circle parametrization. Extend by linearity to step functions and by continuity from $L^1[0,2\pi]$ to $\mathcal F(C)$, using $\|Du\|\le\|u\|_1$ by subdividing. We have $D1=0$ and $\langle F_a,Du\rangle=\int S_a u$ by the fundamental theorem of calculus and continuity.

Take $h_j$ now to be $D$ applied to the indicator of color $j$ divided by its total length. As before these four elements sum to zero, have norm at most one, and pair with $F_a$ to give $s_{ja}$. The same map $J$ as in Section 3 is now an exact isometry. The three potential evaluations define a contractive left inverse, giving the asserted projection. The circle free space embeds isometrically into the plane free space by real Lipschitz extension.

The distinction from probability measures is essential. If the three images of the coordinate vectors were all finite signed measures of mass zero, a common dominating probability and a small rescaling would realize the six points isometrically by probabilities on the circle, contradicting Section 1.
