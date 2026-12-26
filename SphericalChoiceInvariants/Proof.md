# A two-term threshold for vector discrepancy in all dimensions above two

For a finite real matrix $M$ and units $u_j\in S^{r-1}$ on its columns set
$$
D_M(u)=\max_i\left\|\sum_j M_{ij}u_j\right\|_2.
$$
Write $X_r(M)$ for the space of minimizers modulo the simultaneous action of $SO(r)$. An orientation-reversing orthogonal map induces an involution on $X_r(M)$. Its fixed points are precisely the classes of configurations spanning a proper subspace. Indeed a reflection across a hyperplane containing the configuration fixes every vector, whereas only the identity fixes a spanning list.

For a free involution let $t$ denote the first Stiefel–Whitney class of its double cover in the mod-two cohomology of its quotient. Write height for the largest $k$ with $t^k\ne0$. Height cannot decrease along an equivariant map. It bounds below the dimension of any antipodal sphere to which there is such a map.

**Theorem 1.** Fix any $r\ge3$. For arbitrarily large $N$ there are nonnegative rational matrices with $N$ unit columns, bounded column supports, $O_r(N)$ rows and at most **two nonzeros in every row**, such that $X_r(M)$ is free and contains a connected invariant subset of height at least $c_r N$ for some $c_r>0$. The entries can be taken from a fixed finite set. The coefficient set, column support bound and positive minimum can even be chosen independently of $r$.

Width one always permits a fixed point since all configurations then have the same cost. The change between dimensions two and three is also sharp. For planar units, width two forces height zero whenever the involution is free. To see this, if a pair must avoid both equal and opposite directions, use the sign of their oriented area for an equivariant map to the two-point antipodal space. Otherwise sign configurations must satisfy a list of required ratios $\epsilon_{ab}\in\{\pm1\}$ on pairs. This list has no solution by freeness, so their product around some cycle is $-1$. On actual minimizers the complex units satisfy $u_a/u_b\ne-\epsilon_{ab}$ for each such requirement. Summing the principal arguments of $\epsilon_{ab}u_a/u_b$ along the cycle gives an odd multiple of $\pi$, varying continuously and changing sign under reflection. Its sign gives the map.

We develop a spherical packing construction using only pairwise inner product bounds. For related settings see [Kapovich and Millson on realization spaces](https://arxiv.org/abs/math/9803150) and [Chewi, Gerber, Rigollet and Turner on rank-constrained discrepancy](https://arxiv.org/abs/2109.08280). The colored chain parameter below also occurs in *A sharp three-term threshold for the topology of planar discrepancy*. We include the chain argument and examples here for completeness.

## 1. The transfer theorem

Let $K$ be a finite flag complex properly colored by $m$ colors with every color used, and assume no face uses all colors. A flag complex has a face on every clique. For a color set $S$ let $A_S$ be the faces with color set exactly $S$, including the empty face. Use **weights modulo two** $\lambda_S(a)$ on $a\in A_S$ for $|S|\le d$, with
$$
\lambda_\varnothing=1,\qquad
\lambda_S(a)=\sum_{b\in A_{S\cup\{j\}},\ b|_S=a}\lambda_{S\cup\{j\}}(b)
\qquad (j\notin S,\ |S|<d).
\tag{1}
$$
Here $b|_S$ means the subface on the specified colors. Write $D$ for the maximum such $d$. It lies between one and $m-1$. In chain language (1) asks for a section of the coloring map on augmented simplicial chains through dimension $d-1$, supported on the indicated colors.

**Theorem 2.** Suppose the color classes have sizes at most $q$ with $q\ge2$. For each $r\ge3$ there is a matrix with the normalization and two-term bound of Theorem 1 such that
$$
D\ \le\ \operatorname{height} X_r(M)\ \le\ D+q-1 .
$$
The involution is free, and the lower bound already holds on a connected invariant subset. With $r,q$ fixed, the number of rows and columns is linear at most in the number of vertices plus the number of missing pairs between distinct colors. If the graph joining colors with any missing pair admits a bounded number of colors of its own, a single finite set of coefficients and a common minimum suffice, depending only on that bound and $q$.

### A space of colored paths

For every color take a graph consisting of two endpoints joined by one interval for each vertex of this color. Parametrize each interval by $[-1,1]$, identifying like endpoints. In the product keep just those cubes whose varying intervals are indexed by faces of $K$. Denote the resulting space by $P$. Reflection negates every parameter. Every cube retains a fixed endpoint coordinate, since no full-color face exists, so the action is free. The space is connected since every color occurs and every point joins a product vertex.

We recall the chain argument giving height at least $D$ for $P$. In an ordinary $m$-cube with central inversion $\tau$, take a mod-two chain $h_k$ containing exactly one face with each set of $k$ varying axes and with $\partial h_k=(1+\tau)h_{k-1}$ for $k\ge1$. Build them from the point by replacing each $h_k$ when adding an axis by
$$
h_k\times\{1\}+\tau h_{k-1}\times[-1,1],
$$
with missing terms zero. Directly taking boundaries verifies the recursion. Lift each face with varying set $S$ to the sum of corresponding cubes in $P$ with the same fixed endpoints, weighted by $\lambda_S$. This commutes with inversion and, by (1), with boundary through dimension $D$. Projecting the lifted $h_k$ to the quotient gives cycles. The connecting map for transfer followed by projection in the short exact sequence of mod-two chains of a double cover sends each such cycle class to the preceding one. It equals cap product with $t$. Indeed on a triangulation lift each simplex by a chosen lift of its first vertex. The only boundary mismatches arise on deleting the first vertex, with coefficient the covering cocycle on the first edge. This computes the connecting map and subdivision commutes with transfer. The projected zero-chain has augmentation one. Thus $t^D\ne0$.

## 2. Spherical packing

Take $r-3$ orthonormal units and require all other units to lie in their common orthogonal complement. Within this three-space take two more orthonormal units $F,E$. We can uniquely fix this ordered $(r-1)$-frame at prescribed coordinates using $SO(r)$. The involution then negates the last coordinate orthogonal to the frame. Call that coordinate axis $H$. For a real angle $a$ put
$$
p(a)=F\cos a+E\sin a .
$$
Every constant of this form used as a unit in the construction is forced by two inner product equalities with $F,E$. Use spherical distance $d$, in radians.

Assign to each color an angle $0<\theta<\pi/4$, distinct for any two colors sharing a missing pair. Use a finite palette, for example one angle per class in a proper coloring of the graph in Theorem 2. Define
$$
B_\theta=p(\theta/2),\qquad L_\theta=p(\theta),\qquad
C_\theta=\{z\in S^2\mid d(z,B_\theta)=\theta/2\}.
$$
These circles pass through $F$ and $L_\theta$. Two different circles meet only at $F$. Indeed their equations are $z_F+\tan(\theta/2)z_E=1$ in frame coordinates. Each circle has a semicircle in $z_H\ge0$ from $F$ to $L_\theta$ and the reflected semicircle in $z_H\le0$. On it $z_E\ge0$ and $d(z,F)\le\theta$, by its equation and the triangle inequality.

Choose small constants $\beta,\gamma>0$ so that
$$
2\beta<\gamma<d(L_\theta,C_{\theta'})
$$
for all distinct palette angles, with $\gamma<\pi/4$. Finally choose a sufficiently small $\delta>0$. All angles can be chosen with rational sine and cosine of their quarter angles by rational parametrization and density.

We may suppose that every color has at least two vertices. Otherwise double every singleton vertex, giving the copies the same neighbors and making all copies of neighboring vertices adjacent. This preserves $D$ by choosing one copy or by summing weights under projection. It preserves the missing-pair graph and increases vertex and missing-pair counts by factors at most two and four.

For every vertex $v$ take two units $U_v,R_v$. In a color with $l$ vertices and angle $\theta$ impose
$$
(U_v)_E\ge0,\qquad d(U_v,F)\le\theta+(l-2)\delta,\qquad
d(U_v,B_\theta)\ge\theta/2,\qquad
d(R_v,U_v)\le\beta .
$$
Within each color require the $U_v$ to have mutual distances at least $\delta$. For every missing pair $v,w$ in distinct colors require
$$
d(R_v,R_w)\ge\gamma.
$$

For a point fixed by reflection all units lie in the plane of $F,E$ in these coordinates. In that plane each $U_v$ for $l\ge2$ is either $F$ or lies on the arc
$$
p([\theta,\theta+(l-2)\delta]).
$$
Choose $\delta$ with $\theta+q\delta<\pi/2$ throughout. This arc fits at most $l-1$ points with separation $\delta$. Thus exactly one point per color must be $F$. If two such points correspond to a missing pair their associated $R$ units are at distance at most $2\beta<\gamma$, a contradiction. The selected vertices would therefore form a full-color face. This proves freeness for the constrained space.

## 3. Moving into the third coordinate

Use polar angle $a$ from $F$ and azimuth $b$ from $E$, so
$$
z(a,b)=F\cos a+\sin a(E\cos b+H\sin b).
$$
Within each color assign distinct small positive azimuths $b_v$ to its vertices. Put $Z_v=z(\theta,b_v)$. These points are all strictly outside the closed disk of radius $\theta/2$ about $B_\theta$, since their scalar products with the center are strictly smaller than at $L_\theta$. The small arc of $C_\theta$ starting at $L_\theta$ toward positive azimuths is given by
$$
a(b)=2\arctan\big(\tan(\theta/2)\cos b\big)
$$
by the circle equation. On each such azimuth the allowed part near $L_\theta$ is $a\ge a(b)$. Choose the azimuths small enough that all these small arcs, all $Z_v$, and all radial segments from $z(a(b_v),b_v)$ to $Z_v$ lie strictly within distance $\beta/2$ of $L_\theta$. This is possible by continuity.

We construct a map from $P$ to the constrained space. Work separately on the interval of each possible selected vertex $v$ of a color. At parameter zero put $U_v=R_v=F$. Put the other $U$ units in any order at
$$
p(\theta),p(\theta+\delta),\ldots,p(\theta+(l-2)\delta),
$$
with their $R$ units all at $L_\theta$. Move to the positive endpoint in the following stages.

1. For each $w\ne v$ move $U_w$ to azimuth $b_w$ keeping its polar angle fixed. Complete all azimuth changes before reducing any polar angle. Then reduce the polar angles to $\theta$, arriving at the respective $Z_w$. Keep all the $R_w$ fixed. During the azimuth changes, polar differences ensure separation. During the radial changes the paths converge uniformly to the distinct fixed points $Z_w$ as $\delta$ decreases. Thus for small enough $\delta$ the separations exceed $\delta$. The forbidden disk is avoided since $a\ge\theta$, and proximity to $L_\theta$ holds by the choice of azimuths and small $\delta$.
2. Move $U_v=R_v$ together along the semicircle of $C_\theta$ in $z_H\ge0$ from $F$ to $L_\theta$. This circle has strictly positive distance from each $Z_w$.
3. Keep $R_v=L_\theta$ and move $U_v$ along the short arc of $C_\theta$ to $z(a(b_v),b_v)$, then radially to $Z_v$. The last segment misses every $Z_w$ for $w\ne v$ since their azimuths differ. The fixed compact paths therefore allow $\delta$ small enough for every separation.

There are only finitely many cases, even uniformly over the family for fixed $q$ and palette if we use a fixed list of azimuths for each size and angle. Thus one $\delta$ works for all. The endpoint is independent of the choice of $v$. Use the reflected path at negative parameters. Across a missing pair at least one $R$ unit is always at its $L_\theta$, since both intervals cannot be active with the two forbidden labels. The other unit lies on a different palette circle. This verifies every cross-color requirement by the choice of $\gamma$. The paths fit continuously and equivariantly, giving the required connected image and height lower bound.

## 4. Upper bound from the same packing

Pass to the quotient of the constrained configuration space by reflection. For each $v$ the $H$ coordinate of $U_v$ is a section of the line bundle of the double cover. Its zeros lie on two disjoint closed sets, the first with $U_v=F$ and the second with $U_v$ on the remaining permitted planar arc. Write $x_v$ and $t+x_v$ for the two contributions to its mod-two Euler class $t$.

Explicitly, pull back the relative Thom class by the section and split it by excision in two disjoint neighborhoods of the closed zero sets. Take the corresponding absolute classes. Thus products supported on sets with empty common intersection vanish by the relative cup product. No regularity assumption on the zeros is needed. One can use ordinary singular cohomology of the compact semialgebraic spaces here.

The first sets for vertices of the same color are pairwise disjoint by separation. The same holds for missing pairs by the triangle inequality on the $R$ units. Within one color the second sets have empty total intersection by packing. Thus
$$
x_v x_w=0\quad\text{on every distinct nonadjacent pair},\qquad
0=\prod_{v\text{ of color }i}(t+x_v)
=t^l+t^{l-1}\sum_{v\text{ of color }i}x_v .
$$
If $t^{d+q-1}\ne0$, take a linear functional on its degree taking that power to one. For each face $a$ on $S$ with $|S|\le d$ evaluate the functional on
$$
t^{d+q-1-|S|}\prod_{v\in a}x_v .
$$
These values satisfy (1), since at each extension there are at least $q-1$ spare powers to apply the displayed color relation. Any nonface on distinct colors contains a missing pair. Thus $d\le D$, proving the claimed upper bound.

## 5. Two-term rows

Every distance bound in Section 2 is a rational inner product bound by the angle choices. For orthogonality and for $E$-coordinate nonnegativity use $\|3X\pm4Y\|\le5$ with both signs or with the minus sign, respectively. Divide the row by five to put its bound at one.

To impose any rational inner product equality $X\cdot Y=c$ with $0<|c|<1$, use the following rational coefficients on that pair. For $s\in\mathbb Q$ put
$$
a=1+s b,\qquad b=-2(s+c)/(1+s^2+2sc).
$$
Then $a^2+b^2+2cab=1$. Choosing $s$ close to $-c$ on either side makes $a>0$ and gives the two signs of $b$. Impose $\|aX+bY\|\le1$ for both choices. This realizes the inner product exactly. Use it for the two prescribed coordinates of $B_\theta$, which force the remaining coordinate to be zero by unit length.

Include a singleton row of weight one. To remove negative coefficients make two columns per occurrence of a logical unit. A row $\|2X+Y\|\le1$ forces $Y=-X$. Use this for the two copies at each occurrence and for the positive column at one occurrence with the negative column at the next in a list of occurrences of the same unit. Read each coefficient by its absolute value on the appropriate copy. There are now at most three entries per column and all copies are forced.

Choose an integer $C$ greater than all column norms. For each column express the deficit in squared norm from $C^2$ as a sum of four rational squares by clearing denominators and applying the four-square theorem. For every term $h^2$ add $C^2$ private singleton rows of weight $|h|/C$, omitting zeros. These weights are at most one. Divide the whole matrix by $C$. The minimum is $1/C$ by feasibility and the original singleton. Fixing the frame identifies its minimizer space modulo rotations equivariantly with the constrained space. Indeed all copies are unique, and the identification is continuous with continuous inverse by the ordered frame and compactness.

The number of pair constraints before copying is bounded for fixed $r,q$ by a constant times the number of vertices plus the number of missing pairs. For fixed $q$ and palette only finitely many coefficients and column deficits are used, independent of $r$. In the general case where the palette grows, choose one fixed bound on the coefficients instead by using the same rational inner product construction for all inequalities as well. Taking $s$ sufficiently close to $-c$ makes $|a|,|b|\le2$ for every pair, and the sign of $ab$ selects the desired inequality. Hence $C$ can always be bounded by an absolute constant. This proves Theorem 2.

## 6. Linear height

For completeness we construct the colored graphs needed for the linear assertion. Use a bipartite cubic multigraph with parts of size $n$, in which deletion of at most $d=\lfloor n/100\rfloor$ edges always leaves a component of size greater than $n$.

Such a graph exists for all large $n$. Take three independent uniform perfect matchings. If a cut of size between $n/2$ and $n$ in vertices has at most $d$ crossing edges, its two side counts within the chosen set, $a,b$, differ by at most $d$. Each matching sends its $a$ vertices to within $d$ changes of its $b$ vertices on the other side. For fixed $a,b$, putting $H=\sum_{i\le d}\binom ni$, the union bound is at most
$$
\binom na\binom nb\left(H/\binom na\right)^3\le H^4/\binom na .
$$
Indeed every $b$-set is within $d$ changes of an $a$-set. We have $a,n-a\ge n/5$, so $\binom na\ge2^{0.6n}$ eventually by Stirling, while $H\le(1.01)^n100^d<2^{0.1n}$. Summing over sizes leaves positive probability of no such cut. If no large component survived, a union of components would have between $n/2$ and $n$ vertices, by taking a single such component or accumulating smaller ones.

Orient edges and prescribe outgoing minus incoming flow in $\mathbb Z/3$ at each vertex. Take charges zero except one unit at a vertex of the original large component. The system is inconsistent by summation. Use **one color per vertex** of this graph. The nine vertices of that color are the triples of incident values meeting the charge. Join two vertices of different colors if they agree on all shared edge values. Take the flag complex. There is no full-color face, and only $O(n)$ cross-color pairs are missing.

For $|S|\le\lfloor d/3\rfloor$ delete all edges incident with the colors in $S$. Choose a vertex in the remaining large component. Subtract one from the charge at this vertex and count modulo two **all** flows meeting the modified charges on the original graph, grouped by restriction to $S$. The modified vertex is outside $S$, so these give faces. The count is odd as the solution set is a nonempty affine space over the three-element field. Indeed each original component has total modified charge zero, and one can route its charges along a spanning tree. Moving the modified vertex along any surviving path translates flows bijectively without changing the values seen on $S$. For nested color sets the large component after more deletions lies in the previous one, so the same vertex may be used. This proves (1) and gives $D\ge \lfloor d/3\rfloor$. Each color has missing pairs only with colors at neighboring vertices of the cubic graph, so a palette of four angles suffices by greedy coloring. Theorem 2 now gives Theorem 1, since the number of columns grows linearly at fixed $r$. $\square$

The use of graph equations of odd order for mod-two weights is inspired by [Buss, Grigoriev, Impagliazzo and Pitassi](https://www.sciencedirect.com/science/article/pii/S0022000000917264). Here they supply the chain sections used to measure the topology of a family of spherical configurations.
