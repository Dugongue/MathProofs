# A common sequence of rotations for Steiner symmetrals of compact sets

**Catalogue 744.** This note answers [Open Problem 6.2 of Bianchi, Burchard, Gronchi and Volčič](https://arxiv.org/pdf/1206.2041v1#page=11) in the affirmative. Section 4 also gives a sufficient condition for convergence to a ball that covers [their Open Problem 5.2](https://arxiv.org/pdf/1206.2041v1#page=9).

**Theorem.** Let $u_1,u_2,\ldots$ be any unit vectors in $\mathbb R^n$. There are rotations $R_j\in SO(n)$ depending only on this sequence such that, for **every** nonempty compact set $K$, the sets
$$
              R_j K_j,\qquad K_0=K,\qquad K_j=S_{u_j}K_{j-1},
$$
converge in Hausdorff distance and in symmetric difference. The limiting compact set has the volume of $K$.

The compact-set convention is important. Steiner symmetrization $S_u$ replaces each nonempty fiber parallel to $u$ by a closed interval of the same one-dimensional measure centered on $u^\perp$. A nonempty null fiber becomes a single point. Empty fibers remain empty.

[Jacopo Ulivelli's convex-body result](https://arxiv.org/pdf/2611.21167#page=2) uses averages of reflections acting on support functions. His final extension to arbitrary compact sets concerns Minkowski symmetrization. We use the same averaging principle on moments of all positive-radius neighborhoods. The essential estimate below bounds the accumulated error in **every fixed moment** by the loss of volume and of the second moment. This retains information about parts of a compact set of zero volume.

## 1. An estimate for thickened sets

Write $B$ for the closed unit ball, $A^\delta=A+\delta B$, $|A|$ for volume and $J(A)=\int_A |x|^2\,dx$. Steiner symmetrization preserves volume by integration on lines, preserves inclusions and fixes centered balls. It preserves compactness. Indeed the projection is compact, and lengths of fibers are upper semicontinuous on the projection because fibers over nearby base points lie in any prescribed open neighborhood of the given fiber, by compactness.

We use the neighborhood inclusion from [Bianchi et al., equation (2.2)](https://arxiv.org/pdf/1206.2041v1#page=3),
$$
                       (S_u A)^\delta\subset S_u(A^\delta).
                       \tag{1}
$$
To see this, take a nonempty fiber $E$ of $A$ and any fiber $[-b,b]$ of $\delta B$, in coordinates along $u$. Their sum is inside the fiber at the sum of the base points, and has length at least $|E|+2b$. Indeed it contains $E$ and extends by $b$ beyond both its extreme points. Centering the enlarged fiber thus contains the sum of the centered intervals. This also proves (1) for null fibers.

Fix $\delta>0$, let $A_j=K_j^\delta$, and take a centered ball of radius $M$ containing all $A_j$ and all $S_{u_j}A_{j-1}$. By (1),
$$
 A_j\subset S_{u_j} A_{j-1},\qquad |A_j|\le |A_{j-1}|,\qquad
 J(A_j)\le J(S_{u_j}A_{j-1})\le J(A_{j-1}).
$$
The last inequality follows because centered intervals minimize the second moment on a line among sets of their length.

For $k\ge0$ let $V_k=(\mathbb R^n)^{\otimes k}$ with the Euclidean tensor norm, using $V_0=\mathbb R$. Put
$$
       m_k(A)=\int_A x^{\otimes k}\,dx,\qquad
       U_k(Q)=Q^{\otimes k},\qquad
       P_{j,k}=\tfrac12(I+U_k(\rho_j)),
$$
where $\rho_j$ is reflection in $u_j^\perp$. Each $P_{j,k}$ is an orthogonal projection.

**Moment estimate.** With a constant depending only on $k,n,M$,
$$
\begin{aligned}
 \|m_k(A_j)-P_{j,k}m_k(A_{j-1})\|
 \le C\big(&|A_{j-1}|-|A_j|\\
           &+J(A_{j-1})-J(A_j)\big).
\end{aligned}
\tag{2}
$$
In particular these errors are summable in $j$.

To prove (2), first compare $A=A_{j-1}$ with $S_u A$, where $u=u_j$. On the line $x=w+su$ with $w\perp u$, the projected integrand is
$$
    p_w(s)=\tfrac12\big((w+su)^{\otimes k}+(w-su)^{\otimes k}\big).
$$
This even polynomial in $s$ is Lipschitz as a function of $s^2$ on $[0,M^2]$, uniformly for $|w|\le M$ and all unit $u$, by expansion. Let $I=[-a,a]$ be the centered interval for the fiber $E$ of $A$. We can use $p_w$ on $I$ as well, since the odd part integrates to zero. Subtracting the same constant $p_w(a)$ on sets of equal measure gives
$$
 \left\|\int_E p_w-\int_I p_w\right\|
 \le C\int_{E\triangle I}|s^2-a^2|\,ds
 = C\left(\int_E s^2\,ds-\int_I s^2\,ds\right).
$$
The equality holds since $s^2-a^2$ is nonnegative outside $I$ and nonpositive inside. Integrating over $w$ gives the bound $C(J(A)-J(S_u A))$ because the $|w|^2$ terms cancel. Passing from $S_u A$ to its subset $A_j$ costs at most $M^k(|A|-|A_j|)$ in moment norm. This proves (2).

## 2. Rotations chosen before the initial set

For $j\ge s\ge0$ define
$$
              T_{j,s,k}=P_{j,k}\cdots P_{s+1,k},\qquad T_{s,s,k}=I.
$$
We construct rotations $R_j$ for which
$$
                  U_k(R_j)T_{j,s,k}\quad\text{converges for every }s,k.
                  \tag{3}
$$
The inclusion of every starting time permits errors introduced at any stage.

List the countable family of vector sequences $T_{j,s,k}v$, with $v$ ranging over the standard basis of $V_k$. Values before time $s$ can be ignored. By contraction and finite dimensionality, one common subsequence $j_\ell\to\infty$ gives limits for every sequence, by diagonal extraction.

Fix a finite initial list. Write $z_j$ for its tuple of vectors in the orthogonal direct sum, $z_*$ for its limit on the subsequence, and $U$ for the direct sum representation. After all starting times have passed, $\|z_j\|$ is nonincreasing. For $b>a$ after these times, $z_b$ is the average of the vectors $U(Q)z_a$ where $Q$ runs through all products formed by taking or skipping each reflection from $a+1$ to $b$ in chronological order. This follows by expanding the product of the averages. Therefore
$$
        \operatorname{avg}_Q \|U(Q)z_a-z_b\|^2
                       =\|z_a\|^2-\|z_b\|^2.
$$
The smallest discrepancy is at most the square root of this difference. If its matrix has determinant $-1$, replace $Q$ by $Q\rho_a$, since each component of $z_a$ is fixed by the reflection at time $a$. Take $a$ strictly larger than every starting time here. Letting $b$ tend to infinity along $j_\ell$ proves
$$
           \min_{R\in SO(n)}\|U(R)z_a-z_*\|^2
                       \le\|z_a\|^2-\|z_*\|^2\longrightarrow0.
$$
For each $r$ choose a threshold $N_r$ strictly increasing to infinity beyond which the first $r$ sequences can jointly be aligned to their limits with error at most $1/r$. At time $j$ use a minimizing rotation for the largest $r$ with $N_r\le j$, and use the identity before $N_1$. Compactness of $SO(n)$ ensures attainment. These rotations prove (3), by convergence on each basis. Only the directions have entered this construction.

## 3. Recovering the compact sets

Let $e_i=m_k(A_i)-P_{i,k}m_k(A_{i-1})$. We have
$$
 U_k(R_j)m_k(A_j)=U_k(R_j)T_{j,0,k}m_k(A_0)
      +\sum_{i=1}^j U_k(R_j)T_{j,i,k}e_i .
$$
All fixed terms converge by (3). The tail from $i>N$ is uniformly bounded in norm by $\sum_{i>N}\|e_i\|$, tending to zero by (2). Thus the moments of $(R_jK_j)^\delta$ converge for every $k$ and every $\delta>0$, with the very same rotations. Polynomial approximation on a fixed ball gives convergence of the integrals of every continuous test function on these neighborhoods.

Nonempty compact subsets of a fixed closed ball are sequentially compact in Hausdorff distance. For example, their distance functions are bounded and 1-Lipschitz on that ball. A uniformly convergent subsequence has a nonempty limiting zero set by compactness, and the sets converge to it in Hausdorff distance by the same compactness argument.

If two subsequential limits $L,L'$ differed, take $x\in L\setminus L'$ after interchanging them as necessary, with $4\delta<\operatorname{dist}(x,L')$. Along the first subsequence the $\delta$-neighborhoods eventually contain $B(x,\delta/2)$, and along the second they eventually miss it. A nonzero continuous nonnegative function supported inside this ball contradicts convergence of its integrals. Hence there is a unique limit $L$.

For every $\delta>0$, eventually $R_jK_j\subset L^\delta$ and $L\subset (R_jK_j)^\delta$. Thus
$$
           |K|\le |L^\delta|,\qquad
           |L|\le |K_j^\delta|\le |K^\delta|.
$$
Letting $\delta$ decrease to zero proves $|K|=|L|$. The first inclusion now gives $|(R_jK_j)\triangle L|\to0$. This completes the proof of the theorem.

## 4. Directions of small discrepancy

Here is a second consequence. Suppose that for every fixed open spherical cap $C$ the direction sequence satisfies
$$
     \#\{j\le N:u_j\in C\}=N\sigma(C)+O_C(\sqrt N),
     \tag{4}
$$
where $\sigma$ is uniform probability measure on the sphere. Then $K_j$ itself converges to the centered ball of volume $|K|$, with the ball interpreted as $\{0\}$ for zero volume. In the plane the minimal discrepancy assumption in Open Problem 5.2 gives even $O(\log N)$ counting error for arcs, so (4) suffices for that question.

Fix $k$ and let $H$ be the subspace of $V_k$ fixed by every orthogonal map. Equivalently it is fixed by all reflections, since reflections generate the orthogonal group. Indeed one can send a unit vector to its desired image by one reflection when needed and then work on the orthogonal complement. Every $P_{j,k}$ fixes $H$ pointwise and preserves $H^\perp$.

For any $v\in H^\perp$ and fixed $s$, let $x_j=T_{j,s,k}v$. Orthogonal projection gives
$$
              \sum_{j>s}\|x_j-x_{j-1}\|^2\le\|v\|^2 .
$$
We claim $x_j\to0$. Otherwise its decreasing norms have limit $b>0$. Denote the projection for normal $u$ by $P(u)$. For each unit $x\in H^\perp$ some $u$ has $\|(I-P(u))x\|>0$. Continuity and compactness of the unit sphere of $H^\perp$ give finitely many open caps and a $c>0$ such that for each unit $x$ at least one of these caps satisfies $\|(I-P(u))x\|\ge c$ throughout the cap.

Every block of $h=\lceil A\sqrt N\rceil$ consecutive indices in $(N,2N]$ visits every one of the chosen caps when $A$ is a sufficiently large fixed constant and $N$ is large. This follows by subtracting the two prefix counts in (4). For such a block starting after $a$, choose the cap for $x_a/\|x_a\|$ and a visiting index $j$. Since $P(u_j)x_j=x_j$,
$$
 cb\le\|(I-P(u_j))x_a\|\le\|x_a-x_j\|
 \le\sqrt h\left(\sum_{i=a+1}^{a+h}\|x_i-x_{i-1}\|^2\right)^{1/2}.
$$
There are $\lfloor N/h\rfloor$ disjoint full blocks, so the squared increments on each sufficiently large dyadic interval sum to at least a fixed positive constant. This contradicts summability and proves the claim.

Thus every $T_{j,s,k}$ tends to the projection onto $H$. Section 3 applies with $R_j=I$, and all limiting moments of every neighborhood are orthogonally invariant. The Hausdorff limit $L$ is therefore invariant under every orthogonal map. Indeed the integrals of each continuous test on the neighborhoods and on their images under any fixed orthogonal map have identical limits. If that map moved $L$, the separating ball from Section 3 would contradict this.

Finally choose a subsequence with $u_j\to u$. For each $x\in L$ take $x_j\in K_j$ tending to $x$ along it. Each $K_j$ contains the segment from $x_j$ to $\rho_j x_j$, so $L$ contains the segment from $x$ to its reflection in $u^\perp$. If $r=\max_{x\in L}|x|$, orthogonal invariance puts $ru$ in $L$. The segment just obtained contains all radii up to $r$, and invariance gives the full ball. Its volume follows from Section 3.

## 5. What the convergence theorem cannot compute

Even in the plane the limiting diameter need not be computable from computable directions. Here the compact-set convention allows a particularly direct encoding of enumerable sets.

Let $r_0=1\ge r_1\ge r_2\ge\cdots$ be a computable sequence of strictly positive rationals. Start with the unit segment centered at the origin in direction $v_0=e_1$. Given $v_{j-1}$, rotate it by an angle in $[0,\pi/2)$ with cosine $r_j/r_{j-1}$ to get $v_j$, and take $u_j$ perpendicular to $v_j$. These are computable directions since the sine is the positive or zero square root. Every nonempty fiber of the previous segment in direction $u_j$ is a point, as $v_j\cdot v_{j-1}>0$. Thus this Steiner step is orthogonal projection to the line of $v_j$. Inductively the new segment has length $r_j$. Every correcting sequence of isometries yielding Hausdorff convergence gives limit diameter $\lim_j r_j$, since a Hausdorff perturbation of size $\varepsilon$ changes diameter by at most $2\varepsilon$.

In particular let $W_j$ be the finite set of indices observed by stage $j$ in an enumeration of an undecidable computably enumerable set $W$, starting empty. One may take the indices of programs that halt on their own index. Enumerability follows by parallel simulation, and a decider would let a program halt exactly when that decider predicts it does not halt on its own index, a contradiction. Take
$$
                      r_j=1-\sum_{i\in W_j}4^{-(i+1)} .
$$
The limit is at least $2/3$. Knowing it to arbitrary precision would recover membership in $W$ successively. After subtracting the earlier digits from $1-\lim r_j$, the remaining sum at digit $i$ is at most $4^{-(i+1)}/3$ if absent and at least $4^{-(i+1)}$ if present. This gap suffices to decide. The example even has square-summable angles, since $1-\cos\theta\ge 2\theta^2/\pi^2$ on this range and $\sum_j(1-r_j/r_{j-1})\le-\log(\lim r_j)$.

For a uniform decision problem one can use only rational direction vectors. Given an enumerator, take $r_j=(3/5)^{|W_j|}$ and arrange at most one new element per stage. Each rotation then has cosine and sine $(1,0)$ or $(3/5,4/5)$. The limiting shape is a point exactly when $W$ is infinite. This index set is $\Pi^0_2$-complete. Infinitude is $\forall m\,\exists j\ (|W_j|\ge m)$, and any condition $\forall i\,\exists t\,R(a,i,t)$ with decidable $R$ reduces to it by enumerating $m$ once witnesses have appeared for all $i<m$.
