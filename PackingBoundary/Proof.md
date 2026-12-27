# Directed paths and six almost equilateral triangles on the boundary of a minimum-diameter packing

Let $P$ minimize diameter among all sets of $n$ points in the plane with mutual distances at least one. Write $D$ for its diameter and $V$ for the set of extreme points of its convex hull. We consider the case

$$
|v-p|>1\qquad(v\in V,\ p\in P\setminus V).
$$

There is no assumption on contacts among the nonextreme points.

**Theorem.** For all sufficiently large $n$ under this hypothesis, consecutive extreme points have distance one, and each extreme point belongs to a diametral pair. Write $v_i$ for the extreme points in counterclockwise order, $\kappa_i$ for their exterior turns, $e_i$ for their inward unit angle bisectors and $b_i=2\sin(\kappa_i/2)$. Then $\max_i\kappa_i=o(1)$. For each $i$ there is a path from $v_i$ to another extreme point, with at least one intermediate point, all intermediate points nonextreme, and all successive steps $z$ satisfying

$$
e_i\cdot z>0,\qquad
\sum_{\text{steps }z}\frac{|z|^2-1}{2e_i\cdot z}\le b_i.
$$

The endpoints are at distance at least $cD$ for an absolute $c>0$. The path can be chosen so that the sum of length excesses $|z|-1$ is at most $b_i$. In the assertion about shared points below we require this length bound as well.

Choose any one such path for each extreme point. On at least six pairwise vertex-disjoint hull edges $v_iv_{i+1}$, the two paths start by going to the same point $p_i$ of $P\setminus V$. The resulting triangles are vertex-disjoint, with base one and

$$
1<|p_i-v_j|\le 1+b_j \qquad(j=i,i+1).
$$

For a regular unit polygon of circumradius $R$, every $b_i$ equals $1/R$. In general the bounds adapt to the local turns. The conclusion concerns near contacts. The question of an exact unit equilateral triangle in every sufficiently large minimizer, Erdős problem 99, remains open.

## The hull and its contacts

We recall the disk limit to make the estimates uniform over minimizers. Write $\eta=\pi/(2\sqrt3)$. Averaging translates of the unit triangular lattice inside a disk of diameter $\sqrt{n/\eta}$ gives $D\le\sqrt{n/\eta}$. Oler's packing inequality applied to the convex hull $K$ gives

$$
n\le 2\operatorname{area}(K)/\sqrt3+\operatorname{per}(K)/2+1.
$$

The perimeter is at most $\pi D$ by Cauchy's formula. Thus $D\to\infty$ and $\operatorname{area}(K)/D^2\to\pi/4$ by the isodiametric inequality. By compactness of bounded convex bodies in Hausdorff distance, continuity of area and the isodiametric equality case, there are centers, now taken as origins, such that $K$ lies between disks of radii $(1/2\pm o(1))D$. Indeed one may first center at a point of $K$, pass to a convergent subsequence, and use that every limit is a disk. Uniform convergence of support functions gives the inclusions after recentering.

Every outward unit supporting normal at $v$ has dot product with $v$ at least $(1/2-o(1))D$. Thus all such normals are uniformly $o(1)$ in angle from the radial direction. In particular the maximum turn tends to zero. A diameter joins extreme points by strict convexity of squared distance, and its direction at either end points along an inward normal. Any two hull vertices within bounded distance are consecutive for all large $n$ if their distance is less than $3/2$. Indeed their shorter polar arc subtends $O(1/D)$, and every edge there points within $o(1)$ of the same oriented tangent. The sum of projections on this tangent is at least $1-o(1)$ per edge.

Consider a subset of the unit hull edges forming a forest and any subset of the diameters. There exist velocities on the extreme points strictly increasing the selected edge lengths and strictly decreasing the selected diameter lengths to first order. Otherwise Gordan's theorem of the alternative gives nonnegative weights, not all zero, balancing the signed length gradients at every vertex. At a leaf the only edge direction is nearly tangential and all directions to diametral partners lie in a small cone about the inward normal. No nonzero balance is possible there, even if only one type of term occurs. Remove that leaf and continue, with the same argument for isolated vertices.

Consequently any missing unit edge would allow a strict diameter decrease by a sufficiently small straight motion, holding all nonextreme points fixed. Every other inequality involving a moving point has strict slack. Hence every hull edge is unit. A nonnegative nonzero balance must now exist and charge every edge by the same forest argument. Every vertex requires a diameter term, since its two edge directions are not opposite.

Every nonextreme point has distance at least $\sqrt3/2$ from the boundary. At a closest point on a unit edge the perpendicular foot, if interior to the edge, is within $1/2$ of an endpoint. If the closest point is a vertex the unit separation suffices. In particular all pairs involving nonextreme points have length at most $D-\sqrt3/2$, by extending a segment into the available disk about such a point.

## A finite inward motion

Fix $v_i=v$, $e=e_i$, $b=b_i$. Give each ordered pair with step $z=q-p$ satisfying $e\cdot z>0$ and at least one nonextreme endpoint the cost $c(z)$ equal to the smallest $a\ge0$ with $|z-ae|=1$, omitting the arc if there is no such $a$. These arcs form a finite acyclic digraph. By the triangle inequality and the quadratic equation we have

$$
c(z)\ge\max\left\{|z|-1,\frac{|z|^2-1}{2e\cdot z}\right\}.
$$

Suppose the shortest cost from $v$ to any other extreme point exceeds $b$, allowing infinity. Choose $b<h<2b$ and $0<\epsilon<1$ so that even after multiplying all costs by $1-\epsilon$ that shortest cost exceeds $h$. Let $d(p)$ denote shortest cost from $v$ with the reduced costs, and move each point $p$ by $t(p)e$ where $t(p)=\max(0,h-d(p))$, taking zero for unreachable points. Only $v$ moves among the extreme points.

For a pair with a nonextreme endpoint order it so $a=t(p)-t(q)\ge0$. Its new squared distance is

$$
|z|^2-2a e\cdot z+a^2.
$$

For a forward step of finite cost the shortest path inequality gives $a\le(1-\epsilon)c(z)$ whenever $a>0$. Thus separation persists and every formerly strict separation stays strict. For omitted or nonforward steps the conclusion is immediate. Since $h=o(1)$ all these pairs still have strict diameter slack.

The two edges incident to $v$ now have squared lengths $1+h^2-hb>1$. Other hull points within distance $D/2$ of $v$ were at distance at least $3/2$ unless adjacent. All hull points $w$ at distance above $D/2$ satisfy $e\cdot(w-v)\ge D/5$ for large $n$, by the disk inclusions, the radial approximation for $e$ and the identity $2v\cdot(v-w)=|v-w|^2+|v|^2-|w|^2$. Thus all diameters incident to $v$ become strict and no new ones arise. The remaining unit hull edges form a path. Apply the forest argument to the unmoved extreme points, leaving $v$ and all nonextreme labels fixed. This strictly lowers the diameter, a contradiction.

Take a shortest path of original cost at most $b$ and stop at the first other extreme point. Both asserted cost bounds follow. For the final step from a nonextreme point to $w$, its length is at most $1+b$, and its outward projection along any supporting normal at $w$ is at least $\sqrt3/2$ by the interior disk bound. Since the step also has positive projection on $e$, the outward normal at $w$ has distance at least $(\sqrt3/2)/(1+b)$ from $-e$. The radial approximations then imply $|v-w|\ge cD$ for an absolute $c>0$.

## Summing tangential offsets

Let $p_i$ be the first nonextreme point on the path from $v_i$. Use the counterclockwise tangent $T_i$ perpendicular to $e_i$, writing

$$
p_i-v_i=x_iT_i+y_i e_i.
$$

We have $y_i>0$ and $1<|p_i-v_i|\le1+b_i$. Taking squared distances to the two neighboring vertices gives $|x_i|\le1/2+O(\kappa_i)$, since both neighboring unit vectors have inward component $\sin(\kappa_i/2)$ and opposite tangential components $\pm\cos(\kappa_i/2)$. It follows that

$$
y_i=\sqrt{1-x_i^2}+O(\kappa_i)\ge\sqrt3/2-O(\kappa_i).
$$

Put $j=i+1$, $u=\kappa_i+\kappa_j$ and $\Delta=x_j-x_i$. In the frame of the edge $v_iv_j$ the tangential component of $p_j-p_i$ is

$$
d=1+x_j\cos(\kappa_j/2)-x_i\cos(\kappa_i/2)
-y_j\sin(\kappa_j/2)-y_i\sin(\kappa_i/2).
$$

Its normal component has absolute value at most $0.6|\Delta|+O(u)$ by the derivative bound for $\sqrt{1-x^2}$ on the indicated range, for sufficiently large $n$. If $p_i\ne p_j$ then

$$
\Delta\ge(\sqrt3/4)u-O(u^2).
$$

Indeed if $-1-O(u)\le\Delta\le0$ then $d\ge-O(u)$ and $d\le1+\Delta-(\sqrt3/4)u+O(u^2)$. Consequently the squared distance is at most

$$
(1+\Delta-(\sqrt3/4)u)^2+(0.6|\Delta|+Cu)^2+O(u^2)
$$

for a fixed $C$. By convexity the maximum over $[-1-C'u,0]$ occurs at an endpoint. At the left endpoint the bound tends to $0.36$ and at zero it equals $1-(\sqrt3/2)u+O(u^2)$, both below one. For $0<\Delta\le 2u$ the normal component is $O(u)$, so separation gives $d\ge1-O(u^2)$ and the claim follows. Larger $\Delta$ already suffices.

On edges with $p_i=p_j$ use $\Delta\ge-1-O(u)$. If there were at most five such edges, summing cyclically and using $\sum_i\kappa_i=2\pi$ and $\max_i\kappa_i=o(1)$ would give

$$
0=\sum_i(x_{i+1}-x_i)\ge\pi\sqrt3-5-o(1)>0.
$$

Finally a point cannot be chosen by two nonconsecutive vertices. If it were, the vertices would be within $2+o(1)$ of one another, so on their shorter polar arc the edge directions are uniformly close to the same tangent. Their separation projected on this tangent is at least $2-o(1)$, whereas the two offsets to the common point have total absolute tangential projection at most $1+o(1)$. Thus the shared edges and the corresponding triangles are disjoint, as claimed.

## Background

The area estimate uses N. Oler, *A finite packing problem* (1961), and the classical isodiametric inequality with its equality case. For stress and rigidity reductions in this problem see Archit Das, *Stress, rigidity and rhombic reductions for an Erdos minimum-diameter problem (Problem #99)* (2026), DOI 10.5281/zenodo.22768362. The argument above is a written proof without formal verification.
