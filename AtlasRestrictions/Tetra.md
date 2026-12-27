# A four-scale analytic obstruction for regular tetrahedra

## Scope

For any packing by regular tetrahedra of side one, allowing independent rotations and translations, the upper density in expanding balls satisfies

$$
\overline\phi\le 1-3\cdot10^{-19}.
$$

The point of the argument is a short analytic reduction from five possible pieces to four, three and then two, keeping the same pieces across nested balls. It uses no numerical certificates. The bound strengthens the explicit deficit in [Gravel, Elser and Kallus](https://arxiv.org/abs/1008.2830). Much larger deficits are reported in computer-assisted work, for example [Houlberg](https://aixiv.online/pdf/2612.08537v1), whose account also describes the edge probes, spherical traces and weighted volume method used below. This argument does not verify those certificates. The exact optimum in ProofAtlas 446 remains unresolved, with [Chen, Engel and Glotzer](https://arxiv.org/abs/1001.0586) giving density $4000/4671$.

## Spherical estimates

Write $\alpha=\arccos(1/3)/(2\pi)$ for the solid angle fraction at an edge. We use $0.195<\alpha<0.196$. For example, $\arccos(1/3)=\pi/2-\arcsin(1/3)$, and $0.3395<\arcsin(1/3)<0.34$ follows from the alternating sine bounds through degree five and degree three, respectively, with $3.14<\pi<22/7$ for the comparison with $\pi$.

Take a wedge with inward unit normals $n_1,n_2$ of mutual dot product $-1/3$. The trace on a sphere of radius $r$ means the fraction of its area inside the wedge. If the wedge contains a point $v$ at distance at most $z$ from the center, its trace is at least

$$
\alpha-\frac{z}{2\sqrt3\,r}>\alpha-0.3z/r\qquad(z>0).
$$

Indeed, with center zero, translate the centered parallel wedge to $v$ to obtain a subwedge. In the centered wedge a strip $0\le n_i\cdot x\le h$ occupies at most $h/(4r)$ of the sphere. Each latitude at nonnegative height has at most half its circle on the allowed side of the other plane by the negative dot product. Heights are uniform. The sum of the positive parts of $n_i\cdot v$ is at most $2z/\sqrt3$ by considering one positive term or the norm of $n_1+n_2$. This proves the estimate, also valid for a half-space by inserting a wedge.

A piece excluding the center from its interior is written

$$
n_1\cdot x\ge d,\qquad n_2\cdot x\ge -s,\qquad d\ge0,
$$

allowing $s=+\infty$ for a half-space. Its trace is at most $1/2$, and at most $\alpha+\max(s,0)/(2r)$ by the unrestricted latitude strip bound. If $r\le s$ and $d\le r$ the trace is exactly $(1-d/r)/2$.

## Four nested tests

Work in the unit ball with a central edge wedge and other disjoint-interior pieces of the preceding form, all cut by the ball. Set

$$
R=1/10,\qquad t=18\cdot10^{-5},\qquad h=17\cdot10^{-7},\qquad q=5\cdot10^{-8}.
$$

At most five pieces meet the open $R$-ball, since six on the unit sphere would occupy at least $6\alpha-5(0.3)R>1$. Include the central wedge in all counts.

If five pieces still meet the $t$-ball, all four other pieces have $s<0.009R$. Otherwise on the sphere of radius $a=0.009R$ the large-offset piece gives a cap, and the central wedge and three remaining pieces give a total together with that cap of at least

$$
4\alpha+1/2-(1/2+3\cdot0.3)t/a>1.
$$

Consequently on every sphere $0.95R\le r<R$ the occupied fraction is at most $5\alpha+4(0.009)/(2\cdot0.95)<0.999$. Here the count matters because no additional piece can enter between $t$ and $R$.

Otherwise at most four pieces meet the $t$-ball. If four still meet the $h$-ball, each other than the central wedge has $s<0.13t$, since at radius $a=0.13t$ a violating piece would give a total with the others of at least

$$
3\alpha+1/2-(1/2+2\cdot0.3)h/a>1.
$$

Thus for $0.95t\le r<t$ the occupied fraction is at most $4\alpha+3(0.13)/(2\cdot0.95)<0.99$.

Otherwise at most three pieces meet the $h$-ball. If three still meet the $q$-ball, one of the two other pieces has $s<0.16h$, since two caps at radius $a=0.16h$ would give total trace at least $\alpha+1-q/a>1$. Hence for $0.95h\le r<h$ the occupied fraction is at most $2\alpha+1/2+0.16/(2\cdot0.95)<0.98$.

Finally if at most two pieces meet the $q$-ball, every sphere of smaller radius has empty fraction at least $1/2-\alpha>0.30$.

## A joint volume inequality

Write $U$ for uncovered space and set

$$
K_a(x)=\frac{1}{\pi\sqrt{a^2-|x|^2}}\quad (|x|<a),
\qquad K_a(x)=0\quad (|x|\ge a).
$$

Its mass is $\pi a^2$ by integration over parallel lines, each chord contributing one. At least a tenth of that mass lies outside $0.95a$ by radial monotonicity within the ball. Thus with

$$
K=10^{-8}K_R+10^{-3}K_t+\tfrac16 K_h+K_q
$$

each of the four alternatives gives

$$
\int_U K(x)\,dx\ \ge\ 0.30\pi q^2.
$$

Indeed the first three terms separately suffice in their respective alternatives by multiplying the mass by the weight, a tenth and the corresponding empty fraction. For a ball of radius $b$ replace every subscript by $b$ times itself, obtaining $K^{(b)}$ and an extra factor $b^2$ on the right.

## Counting edges and vertices

Use the central half of each edge, and $b=1/100$. Discard points at distance less than $3b$ from any packing vertex. For each remaining point $p$, the owner in the $b$-ball is an exact wedge since its other face distances are at least one quarter of the altitude $\sqrt{2/3}$. Any other tetrahedron penetrating the ball has at most two face planes cutting it. Indeed if three planes cut, the three signed distances at $p$ have absolute values below $b$. Their unit normals have Gram matrix with diagonal one and off-diagonal $-1/3$, of least eigenvalue $1/3$. The intersection vertex is therefore within $\sqrt3\sqrt{3b^2}=3b$, impossible. The other tetrahedra cannot contain $p$ in their interiors. Hence the local inequality applies.

For a fixed vertex $w$, at most six central half-edges come within $3b$ of it. Each corresponding owner contains a full wedge within the sphere of radius $0.173$ about $w$, in the sense that only its two incident planes matter there, since $0.173+3b<\sqrt{2/3}/4$. Its trace exceeds $0.195-0.3(3b)/0.173>1/7$. Distinct central half-edges of the same tetrahedron have separation at least $1/4$ by the sixty-degree angle at a vertex and the separation $1/\sqrt2$ of opposite edges. Thus each indexed vertex costs at most $6\cdot6b$ of edge length.

Likewise any point $y$ lies within $bR$ of at most five central half-edges by the same sphere estimate with $bR$ in place of $3b$, giving trace above $1/6$. Each edge contributes at most the sum of the weights, below $6/5$, to the integral of $K^{(b)}(y-p)$ over its retained points $p$. This uses the unit chord integral separately at each radius. Hence the total multiplicity is at most six.

Let $N_L$ count tetrahedra with centers in the radius-$L$ ball. For any fixed positive $c$, $N_{L+c}-N_L=O(L^2)$ by disjoint inscribed balls. The retained length for these $N_L$ owners is at least

$$
3N_L-4N_{L+3}\cdot36b\ \ge\ 1.5N_L-O(L^2).
$$

All relevant vertices belong to owners counted by $N_{L+3}$. Integrating the local inequality over this length and reversing the integrals yields

$$
6|U\cap B_{L+2}|\ge 0.30\pi b^2q^2(1.5N_L-O(L^2)).
$$

Covered volume in $B_{L+2}$ equals $N_L/(6\sqrt2)+O(L^2)$. Thus the upper density is at most

$$
\left(1+0.30\pi b^2q^2\cdot1.5\sqrt2\right)^{-1}
\le 1-3\cdot10^{-19}.
$$

The main loss comes from permitting the count to drop at each successive radius. Closing the gap would require substantially more control of the relative positions of the pieces than these trace inequalities supply.

