# Adaptive edge radii for regular tetrahedron packings

Let $\delta$ be the supremum over packings by congruent regular tetrahedra with disjoint interiors of the limiting upper covered fraction in balls about the origin.

**Theorem.** The density satisfies

$$
\delta\le 0.999999872.
$$

We also give an exact series in finite counts of compatible words with explicit upper and lower errors. The proof of the numerical bound uses the geometric and computer-assisted disk inequalities of [Zhang and Yang, Lemmas 6 and 9](https://hexagonmath.org/pdf/2612.02294v1). Their Theorem 2 gives an uncovered fraction of at least $5\cdot10^{-8}$. Here we obtain $1.28\cdot10^{-7}$ by integrating the squared clearance along entire edges and combining two tests at the same radius. The [independent integer replay](Disks.md) reproduces the four numerical tests in their disk certificate.

## 1. An exact series using only word counts and integer roots

Use the tetrahedron with vertices $(1,1,1),(1,-1,-1),(-1,1,-1),(-1,-1,1)$. Its volume is $v=8/3$, its inradius is $1/\sqrt3$ and its circumradius is $\sqrt3$. A reflection symmetry permits restriction to rotations.

For an integer $m\ge8$ put $b=32m$. Use every center in $[2,m-2]^3\cap b^{-1}\mathbb Z^3$ and every rotation from a nonzero integer quaternion with coordinates between $-b$ and $b$. Keep all $M$ labels, including different labels of the same placement. The rotations act on imaginary quaternions by $x\mapsto h x\bar h/|h|^2$ and have rational entries. Declare two distinct labels compatible when the interiors are disjoint. This is tested by infeasibility of equating two strictly positive barycentric combinations of the vertices with each set of coefficients summing to one, a rational linear test. A label is compatible with itself for the word rule only.

Count the ordered words of length $M^2$ for which every two letters are compatible, allowing repetitions. Denote this integer by $W_m$. Define

$$
A_m=\lfloor W_m^{1/M^2}\rfloor,\qquad
D_m=\frac{v A_m}{m^3},\qquad
c_m=\left(\frac{m-5}{m+1}\right)^3.
$$

If the largest compatible subset has size $a$, one alphabet contributes $a^{M^2}$ words and the count is at most $2^M a^{M^2}$ by grouping according to supports. Since $(1+1/a)^M>2$ for $M\ge2$ and $1\le a\le M$, integer root extraction recovers $a$ exactly. Repeating the placements with period $m$ in each direction gives $D_m\le\delta$.

Conversely, dilate any packing by $1+1/m$. Round centers to the grid and unit quaternions after multiplication by $b$ to integers, normalizing again. Center error is at most $1/b$, quaternion error at most $2/b$, and rotation operator error at most $4/b$ by expanding the quaternion action. Every rounded copy of the original size lies in the corresponding dilated tetrahedron since

$$
(1+4\sqrt3)/b<1/(m\sqrt3).
$$

This uses convexity and the inscribed ball. Before rounding, any translate of $[5/2,m-5/2]^3$ thus contains at most $A_m$ dilated centers, translating to this box before applying the rule. Integrate this count over translations in a ball enlarged by the box diameter. Each center in the original ball contributes the full box volume. Passing to upper densities yields $c_m\delta\le D_m$, since before dilation the upper center density equals the upper covered fraction divided by $v$. Centers within a fixed-width boundary shell number only $O(R^2)$ by disjoint inballs. In particular the supremum over periodic packings is $\delta$.

Set $m_j=2^{2^j}$ for $j\ge2$ and $L_j=c_{m_j}D_{m_j}$. Then

$$
\delta=L_2+\sum_{j\ge2}(L_{j+1}-L_j),\qquad
D_{m_j}-L_j\le\delta-L_j\le D_{m_j}/c_{m_j}-L_j
\le36/m_j.
$$

Indeed $1-c_m^2\le36/(m+1)$, and $c_{m^2}^2>c_m$ follows from $(1-6/(m^2+1))^2>1-6/(m+1)$ for $m\ge16$. Thus all increments are positive. The double-exponential tail in $j$ reflects the scale choice. The word counts are enormous. Zhang and Yang already give an effective rational series using an independence polynomial. Our word formula is an alternative finite count. Neither series settles whether the [Chen–Engel–Glotzer packing](https://arxiv.org/abs/1001.0586) of density $4000/4671$ is optimal.

## 2. Clearance along edges

Now normalize to unit edges and write $v_1=\sqrt2/12$. Consider a periodic packing with $n>0$ copies per period. Count all $6n$ edges with multiplicity, choosing one representative per indexed edge orbit. Let $d(p)$ be the distance to the nearest packing vertex, capped at $.062$. Put $a=.47125$ and $R(p)=a d(p)$. All terminating decimals are exact.

Use $\alpha=\arccos(1/3)/(2\pi)>.19591$ and

$$
f(t)=\alpha-\frac{t}{2\sqrt3}+\frac{\sqrt2}{6\pi}t^2,\qquad
g(t)=.19591-.28868t+.075t^2.
$$

The spherical wedge bound of Zhang and Yang, Lemma 6, gives trace fraction at least $f(t)\ge g(t)$ for a dihedral wedge whose edge line is $t$ sphere radii from the sphere center, for $0\le t<1$. Their weaker hypothesis of meeting the concentric ball of relative radius $t$ suffices for wedges or caps when $0<t\le.4$.

For $0<r\le6/97$ we claim

$$
\sum_e|\{p\in e:d(p)\ge r\}|\ge (6-97r)n,
$$

where bars here denote length. Trim $3.8r$ from both ends of each edge. For any vertex $w$, the ball of radius $r$ around it misses the trimmed edges of its own tetrahedron. For each other tetrahedron at most one trimmed edge meets this ball. Adjacent trimmed edges are separated by at least $3.8r$ by the angle of $60$ degrees and opposite edges are separated by $1/\sqrt2$.

For a trimmed edge meeting the ball, the inward signed distances of $w$ from the two face planes away from that edge are at least $(3.8\sqrt{2/3}-1)r>2.1r$. Thus on the sphere of radius $2.1r$ around $w$ its tetrahedron has the full wedge trace. Write $x r$ for the distance from $w$ to its edge line. The trace fraction is at least

$$
g(x/2.1)\ge .18978-.11706x
$$

by the tangent at $x=.6$. The deleted length is at most $2r\sqrt{1-x^2}$. Its ratio to the trace fraction is at most $13.4r$, since $2/\sqrt{.18978^2-.11706^2}<13.4$ by Cauchy–Schwarz applied to the linear and square-root terms. The tetrahedron of $w$ occupies fraction $3\alpha/2-1/4$ on this sphere by spherical excess. Thus the other traces have total fraction less than $.9562$. Counting incidences modulo simultaneous period translations, the total lost per period is at most

$$
(12\cdot3.8+4\cdot13.4\cdot.9562)rn<97rn.
$$

Integrating the claim against $2r\,dr$ gives

$$
\sum_e\int_e R(p)^2\,dp\ \ge\ 2a^2(6/97)^2n.
\qquad(1)
$$

## 3. Four scales and one shared test

Let $V$ be the uncovered set. For $s>0$ let

$$
D_p(s)=\int_{V\cap B(p,s)}
\frac{dx}{\pi^2\sqrt{s^2-|x-p|^2}}.
$$

Set $D_p(0)=0$. At a point with $R=R(p)>0$ all pieces meeting $B(p,R)$ are caps or wedges by Lemma 6, since $3R/\sqrt2<d(p)$ and $R<.1$. The edge itself gives a centered wedge, as both remaining face planes are at least $\sqrt{2/3}\,d(p)$ away. Write $J(t)=D_p(tR)/R^2$ and $N(t)$ for the number of pieces meeting $B(p,tR)$.

We show the following nonnegative sum is at least one.

$$
\frac{J(.0264)}{.074(.0264)^2}
+\frac{J(.044)}{.010(.044/.70)^2}
+\frac{.654J(.08)}{.009(.08)^2}
+\frac{.103J(.096)+.382J(.112)+.515J(.32)}{.0015(.32)^2}
+\frac{J(.1344)}{.010(.192)^2}.
\qquad(2)
$$

Apply Zhang and Yang, Lemma 9, scaling its disk deficits by the square of the selected relative radius as in their equation (9). Negative weights can be dropped. Their parameters $d,s$ denote the larger inward normal offset and the negative of the smaller, normalized by the test radius, with caps assigned $s=1$.

* If $N(.0264)\le3$, part 1 gives the first term.
* If $N(.0264)\ge4$ and $N(.08)\le4$, there are four pieces at both radii. At scale $.08$ the additional first offsets are at most $.33$. If all $s\le.80$, part 2 applies. The coefficient needed at $.044$ is $.346/(.009(.08)^2)$, bounded by the coefficient already present. If some $s>.80$, pass to scale $.044/.70<.064$. All four pieces remain, one additional piece becomes a cap and the first offsets are at most $.42$. Part 4 gives the second term alone.
* If $N(.08)\ge5$, then $N(.32)=5$. A sixth piece would force total spherical fraction at least $\alpha+4f(.08)+f(.32)>1$. At scale $.32$ the four first offsets are at most $.25$. If all $s\le.60$, part 3 applies. Otherwise pass to scale $.192$, which gives a cap and first offsets below $.42$, so part 4 applies.

This proves (2). Using the same $.044$ test in two cases lets one pay for it just once.

## 4. Integrating a variable-radius chord

Fix $0<\sigma\le.32$ and $x\in V$. Parametrize any edge by arclength $t$ and put

$$
F(t)=(\sigma R(p(t)))^2-|x-p(t)|^2,\qquad
\lambda=1-(\sigma a)^2.
$$

The function $F(t)+\lambda t^2$ is concave. Indeed, for each packing vertex the corresponding squared distance contributes a quadratic with leading coefficient $(\sigma a)^2$ before the subtraction, and the cap contributes a constant. After subtraction and addition of $\lambda t^2$ all the functions are affine or concave, and their infimum is concave. If the positive set is an interval $(l,h)$, both endpoints are zeros since $R$ vanishes at the edge endpoints. Concavity implies

$$
F(t)\ge\lambda(t-l)(h-t),\qquad
\int_{F>0}\frac{dt}{\pi^2\sqrt{F(t)}}\le\frac1{\pi\sqrt{\lambda}}.
$$

This estimate avoids replacing the radius by a supremum inside the singular kernel.

We bound the number of indexed edges contributing at $x$. No tetrahedron contributes twice. For adjacent edges the distance between two points is at least half the sum of their distances from the common vertex, hence at least $(d(p)+d(p'))/2$, whereas contribution of both forces distance below $\sigma a(d(p)+d(p'))$. Opposite edges are too far apart by the cap on $d$. Choose one contributing point on each contributing edge and let $d_*$ be the largest of their clearances. There are only finitely many by local finiteness. Every packing vertex is at distance at least $(1-\sigma a)d_*$ from $x$, and every contributing tetrahedron meets $B(x,\sigma a d_*)$. Apply Lemma 6 on the sphere of radius $\sqrt2(1-\sigma a)d_*/3$ about $x$. The smaller relative radius is

$$
z=\frac{3\sigma a}{\sqrt2(1-\sigma a)}<.4.
$$

Each piece covers fraction at least $g(z)$. This decreases over the range and exceeds $1/6,1/7,1/11$ at $\sigma=.08,.1344,.32$ respectively. Thus the respective multiplicity bounds are $5,6,10$ up to those endpoints.

Let $V_0$ be the uncovered volume per period. By Tonelli and translation of the period cells, the sum of integrals of $D_p(\sigma R(p))$ along the representative edges is bounded by $V_0$ times the corresponding multiplicity divided by $.988\pi$, since $\sqrt\lambda>.988$. Multiply (2) by $R^2$, integrate, and apply (1). The five coefficient costs including multiplicity are bounded above by $96947,126550,56771,52474,16277$, whose sum is below $349020$. Therefore

$$
2a^2(6/97)^2 n\le\frac{349020}{.988\pi}V_0,\qquad
\frac{V_0}{nv_1}>\frac{.000000128}{1-.000000128}.
$$

The periodic covered fraction $nv_1/(nv_1+V_0)$ satisfies the claimed bound. Section 1 transfers it to arbitrary packings.

[Overview and companion proofs](README.md)
