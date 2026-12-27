# A two-point flatness condition at the strict half-density threshold

ProofAtlas 429 asks if a planar Borel set of finite length with lower one-density strictly above one half almost everywhere is countably rectifiable. We prove a sufficient condition using a simultaneous test at **both** ends of a gap. It allows flatness to fail at single centers and scales. The unrestricted conjecture remains open here.

Write $\mu=\mathcal H^1|E$, with $E$ Borel in the plane and $\mu(E)<\infty$. All balls are open. Put

$$
b(x,r)=\inf_{L\ni x}r^{-2}\int_{B(x,r)}\operatorname{dist}(z,L)\,d\mu(z)
$$

over affine lines through the center. For $0<e\le1/2$ put $J=\lceil\log_2(64/e)\rceil$ and

$$
W_e(x,d)=\sum_{j=0}^J b(x,4d\,2^{-j}),\qquad
P_e(x,y)=\mathbf 1_{\{\min(W_e(x,d),W_e(y,d))\ge 1/4096\}},
\quad d=|x-y|>0 .
$$

Set $P_e(x,x)=0$ and neglect the diagonal in integrals. The functions are measurable by using a countable dense family of directions.

**Theorem.** Let $F\subset E$ be Borel and assume

$$
\liminf_{r\downarrow0}\mu(B(x,r))/r>1+e
$$

at almost every point of $F$. Then the part of $F$ where

$$
\int_{F\cap B(x,1)} \frac{P_e(x,y)}{|x-y|}\,d\mu(y)<\infty
\tag{1}
$$

is countably one-rectifiable. In particular on a purely unrectifiable $F$ satisfying the density inequality this integral diverges almost everywhere, even if all flatness numbers are measured using $E$.

A simpler sufficient condition on $F$ is $\limsup_{r\downarrow0} b(x,r)<1/(4096(J+1))$ almost everywhere. Indeed the test at $x$ alone then kills all pairs at sufficiently small distances. The allowed bound thus deteriorates only inversely logarithmically in the density excess. One may use countably many $F$ with different excesses.

## Uniform pieces

We use the classical upper diameter density theorem as recalled in [De Lellis, Glaudo, Massaccesi and Vittone, §11](https://arxiv.org/abs/2404.17536). At almost every $x$ the inequality $\mu(U)\le(1+e/8)\operatorname{diam} U$ holds for all sufficiently small Borel sets $U$ containing $x$. It suffices to test finite unions of rational open balls by outer approximation of a bounded set in a small neighborhood, using total boundedness.

Split the set in the theorem into countably many Borel pieces on each of which (1) is bounded. For the rest of the proof replace $F$ by one such piece, which only decreases (1). By the upper theorem, differentiation of $\mathbf 1_F$ relative to $\mu$, and inner regularity, the part in the theorem is covered up to a null set by countably many compact sets $K\subset F$ with a common radius $r_0>0$ on each such set for which

$$
\mu(F\cap B(x,r))\ge(1+e)r,\qquad
\mu(U)\le(1+e/8)\operatorname{diam} U
$$

for $x\in K$, $0<r<r_0$, $x\in U$, $\operatorname{diam} U<r_0$. Also take (1) uniformly bounded on $K$. Rational radii from below suffice for the first test. We fix one nonempty $K$.

## Rotation estimate

Put $\tau=e/1024$. Suppose $x,y\in K$ have distance $l<\min(r_0/32,1/4)$. Let $|x'-x|,|y'-y|<\tau l$ and $d=|x'-y'|$. If $W_e(x',d)<1/4096$, all directions from $x$ to points $z\in K$ with

$$
el/8\le |z-x|\le l
$$

have pairwise angle less than $\pi/6$ **as unoriented lines**.

Indeed choose minimizing lines through $x'$ at the displayed dyadic scales by compactness. For consecutive scales $r,2r$ we have $r\ge e d/32$ and $|x'-x|<r/16$. Then

$$
\int_{B(x',r)}|z-x'|\,d\mu(z)\ge r^2/16 .
$$

The annulus $B(x,15r/16)\setminus B(x,r/4)$ has mass at least $15r/16-(1+e/8)r/2$ and distance at least $3r/16$ from $x'$. Thus the sine of the angle between those lines is at most $16(b(x',r)+4b(x',2r))$, by bounding the sine times radial distance by the sum of the two perpendicular distances. The sum of those sines across the window is at most $80W_e(x',d)$.

For any indicated $z$, choose a scale $R$ in the window with $2|z-x'|\le R<4|z-x'|$. If $D$ is its distance from that line, then $B(z,D/2)$ lies inside $B(x',R)$ and gives $D^2/4\le R^2 b(x',R)$ by the lower bound at $z$. Thus the sine of the angle from $z-x'$ to the line is at most $8\sqrt{W_e(x',d)}$. Replacing $z-x'$ by $z-x$ costs at most $\tau l/|z-x|\le1/128$ in sine. The sine of the unoriented angle is a metric on lines through zero, being the norm of the difference of orthogonal projections. The pairwise bound follows from

$$
16/64+2/128+80/4096<1/2 .
$$

## A gap charges either missing mass or both endpoints

For small $\delta>0$ take a maximal $\delta$-separated net $V$ in $K$ and a Euclidean minimum spanning tree on it. Deleting any tree edge $xy$ of length $l$ leaves two classes at mutual distance at least $l$, by minimality. In particular there is no net point strictly closer than $l$ to both ends.

Consider lengths $2\delta/\tau<l<\min(r_0/32,1/4)$. First charge the edge to the set

$$
U=B(x,(1-e/8)l)\cap\{z : \operatorname{dist}(z,K)\ge\tau l\}
$$

if $\mu(U)\ge el/8$, allowing either endpoint as center. If neither endpoint permits this charge, the remaining part of that ball at $x$ has mass at least

$$
((1+e)(1-e/8)-e/8)l>(1+e/8)(1+e/4)l .
$$

It contains $x$, so the diameter bound gives two points separated by more than $(1+e/4)l$. Approximate them by points $p,q$ of $K$ within $\tau l$. They are more than $l$ apart, and each has distance between $el/8$ and $(1-e/8+\tau)l$ from $x$, by the triangle inequality.

For all $x'\in F\cap B(x,\tau l)$ and $y'\in F\cap B(y,\tau l)$ we must have $W_e(x',|x'-y'|)\ge1/4096$. Otherwise the preceding estimate applies to $p,q,y$. Neither direction from $x$ toward $p,q$ can be within $\pi/6$ of the **oriented** direction toward $y$. Indeed in that case, writing $a=|p-x|$ for example,

$$
|p-y|^2\le l^2+a^2-\sqrt3\,al\le l^2-(\sqrt3-1)al,
$$

so $|p-y|\le l-a/4$. A net point within $\delta$ of $p$ would then be strictly closer than $l$ to both endpoints. Thus both directions point within $\pi/6$ of the negative direction. Their mutual angle is below $\pi/3$, giving $|p-q|\le\max(|p-x|,|q-x|)\le l$, a contradiction. Interchange $x,y$ to obtain the other bound. Hence $P_e=1$ on this entire product of patches, which contributes at least $\tau^2 l/2$ to the double integral of (1) over $F$.

## Bounded multiplicity

For lengths in $[a,2a)$ the number of edges with an endpoint in any ball of radius $3a$ is bounded by an absolute constant. Delete all edges of length at least $a$. Different components are separated by at least $a$, again by the tree exchange argument. Only boundedly many components meet the concentric ball of radius $5a$ by planar packing. Contracting the components gives a tree, and both endpoints of every counted edge belong to these components.

Consequently the first charges overlap boundedly in terms of $e$, since a charged point has distance from $K$ between $\tau l$ and $l$. Product charges overlap absolutely boundedly since $|x'-y'|$ is between $l/2$ and $2l$. Summation bounds the total of the indicated edge lengths independently of $\delta$, using finite $\mu$ and the bounded integral on $F$.

Longer edges are bounded in total by compactness and the same packing argument on finitely many dyadic ranges. Shorter edges contribute at most $2\delta |V|/\tau$, uniformly bounded by applying the lower mass bound to the disjoint $\delta/2$ balls centered at net points. Thus all the trees have uniformly bounded length.

Traverse each tree twice at constant speed on $[0,1]$, taking a constant path for a singleton. A uniformly convergent subsequence as $\delta\downarrow0$ gives a Lipschitz curve containing $K$ by compactness and the net property. This proves the theorem.

The argument does not show finiteness of (1) from strict lower density alone. In particular it leaves possible unrectifiable sets exhibiting simultaneous rotation at both ends of gaps on infinitely many scales.

## A stronger pointwise consequence

One can dispense with summability entirely. In the theorem the following condition may replace (1),

$$
\limsup_{r\downarrow0}\frac1r\int_{F\cap B(x,r)} P_e(x,y)\,d\mu(y)<\frac{e}{2048}.
$$

Indeed (1) implies the limsup is zero by absolute continuity of the integral. For the new assertion take countably many pieces where the strict bound holds for all sufficiently small radii with a common cutoff on each piece. As above one may shrink $F$ to a piece and use compact subsets $K$ with the uniform estimates. For sufficiently short tree edges in the tested range, failure of the first charge would give $P_e(x,y')=1$ throughout $F\cap B(y,\tau l)$ by setting $x'=x$. This contributes at least $(1+e)\tau l$ at radius $2l$, contradicting the new bound. Thus only the first charges are needed. In particular a purely unrectifiable counterexample would exhibit a positive upper density of partners with simultaneous flatness losses at almost every point on every positive-measure piece of fixed excess.
