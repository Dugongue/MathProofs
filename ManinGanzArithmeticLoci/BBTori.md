# Powers of commutators and torus retracts of nilmanifolds

*Research draft. The arithmetic input is the theorem of [Burungale and Bhargava](https://arxiv.org/abs/2612.08971) that the integers are Diophantine in the rationals. We use that preprint as true throughout.*

## 1. A fixed group and a fixed manifold

Let $S$ be **any** computably enumerable subset of $\mathbb P^1(\mathbb Q)$, with slopes represented by coprime integer pairs up to sign.

**Theorem A.** There is a finitely generated torsion-free group $\Gamma$ of nilpotency class two, with $Z(\Gamma)=[\Gamma,\Gamma]$ and a direct summand $\langle c,d\rangle\cong\mathbb Z^2$ of its center, such that for every slope $[a:b]$, writing $g=c^a d^b$, we have

$$
 \min_{m\ge1}\operatorname{cl}_\Gamma(g^m)
 =\begin{cases}
 1 & [a:b]\in S,\\
 2 & [a:b]\notin S.
 \end{cases}
$$

Here commutator length counts factors $[x,y]$. In fact **every** positive power has length at most two. The centralizer of each noncentral element of $\Gamma$ is abelian, with cyclic image in the abelianization.

Thus for one fixed group the question whether *some* positive power is a single commutator can be c.e.-complete, even when the varying input is $cd^n$. The stable commutator length, which divides by the exponent before passing to the limit, vanishes throughout. Topologically the test asks whether some positive winding of a loop bounds a mapped once-punctured torus. The distinction between genus one and two survives arbitrary winding on negative instances.

**Theorem B.** There is a closed nilmanifold $M$ with fundamental group $\Gamma$ and a free central two-torus action. Write $M_{a,b}$ for the quotient by the circle of primitive slope $(a,b)$. All the following conditions are equivalent.

1. $[a:b]\in S$.
2. $M_{a,b}$ has a smooth retract diffeomorphic to the two-torus.
3. There is a map $T^2\to M_{a,b}$ of rank two on rational first homology.
4. Some product of two integral classes of degree one on $M_{a,b}$ evaluates nontrivially on a mapped two-torus.
5. $\pi_1(M_{a,b})$ has an abelian subgroup of rank $z+2$, where $z$ is the common rank of the centers of the quotient groups.

On negative instances the maximum abelian rank is $z+1$, and on positive instances it is exactly $z+2$. All five tests have the same answers after passing to **any connected finite cover** of the quotient, using its own fundamental group and cohomology. With $S$ c.e.-complete these give undecidable intrinsic tests in fixed dimension. The circle presentation is enough as input. The retract and cohomology tests themselves use no marked maps.

## 2. The projective arithmetic

There are integral homogeneous quadrics $Q_j$ in $N$ variables and two more integral quadrics $F,G$ such that on the nonzero rational solutions of $Q_j(x)=0$ the pair $(F(x),G(x))$ never vanishes simultaneously and its projective values are exactly $S$.

This is the one-parameter case of [the companion rank paper, §4](BBRank.md), interchanging the names of the two forms. Keep both representatives as affine coordinates, impose integrality by Burungale–Bhargava, and use [Poonen, Theorem 1.3](https://ems.press/content/serial-article-files/31670#page=2) on a projective closure to keep all rational points over the desired open. The Segre and Veronese steps there give two quadrics even when infinity is a prescribed value. Clear denominators by a common factor. Take $N\ge2$.

## 3. Building the commutator map

Append three variables $p,r,s$, append $p^2,r^2,s^2$ to the equations and replace $F,G$ by $F+pr,G+ps$. This leaves the rational values unchanged. Let $U$ be the enlarged integral coordinate lattice and $V=U\oplus U$. Decompose

$$
 \Lambda^2 V = \Lambda^2 U\oplus (U\otimes U)\oplus\Lambda^2 U.
$$

For each integral quadric $Q$ use an integral linear functional $\widehat Q$ with $\widehat Q(xx^t)=Q(x)$, reading each monomial once from the upper triangle. Define $B$ on the exterior square by recording both pure parts, all differences $M_{ij}-M_{ji}$ for $i<j$ on the mixed matrix block $M$, all values $\widehat Q_j(M)$ of the enlarged equations and finally $\widehat F(M),\widehat G(M)$.

Use the actual image $W$ as codomain. The last two coordinate vectors $c,d$ belong to $W$. Indeed the symmetric tensors $p\otimes r+r\otimes p$ and $p\otimes s+s\otimes p$, now using letters for basis vectors, give precisely these outputs. Projection splits off their span.

**Key calculation.** Suppose $v,w$ are independent over $\mathbb Q$ and $B(v\wedge w)$ is supported on the last two coordinates. The pure parts vanish, so the plane projects to dimension at most one in each copy of $U$. Both projections must be lines, and the plane is their direct sum. Its mixed matrix is a nonzero scalar times $xy^t$. Symmetry forces $y$ proportional to $x$, hence the matrix is $\lambda xx^t$ with $\lambda\ne0$. The equations give $Q_j(x)=0$, so the last pair is nonzero and has slope in $S$.

Conversely for every slope in $S$ take the plane spanned by $(x,0),(0,x)$ using a rational witness. Thus **no nonzero rational decomposable bivector lies in $\ker B$**, and the lines in the last coordinate plane hit by images of nonzero rational decomposable bivectors are exactly those prescribed.

Choose integral bilinear $C:V\times V\to W$ with $C(v,w)-C(w,v)=B(v\wedge w)$ by taking the strict upper triangle in an ordered basis. Define $\Gamma$ on $V\times W$ by

$$
 (v,h)(w,k)=(v+w,h+k+C(v,w)).
$$

Bilinearity gives associativity and the commutator is $B(v\wedge w)$ in the central factor. The group is torsion-free by projection and has derived group $W$ by construction. Its center is exactly $W$ by the key calculation. Commuting with a fixed noncentral element forces projection into its rational line, so the centralizer is abelian with cyclic projection.

A rational decomposable bivector mapping to a nonzero multiple of $ac+bd$ yields a commutator equal to a positive integral multiple by clearing denominators and adjusting sign. Conversely a single commutator giving a nonzero multiple supplies just such a bivector. Finally the mixed tensor

$$
 p\otimes(ar+bs)+(ar+bs)\otimes p
$$

is a sum of two integral simple wedges and maps to $ac+bd$. Scaling the first vector in each wedge handles every positive multiple. This proves Theorem A.

## 4. The torus criterion

Use the same group law over $\mathbb R$ and take the left quotient by $\Gamma$. The resulting $M$ is compact, since reducing the first coordinates modulo their lattice and then the central ones gives a bounded fundamental set. Its universal cover is Euclidean space as a manifold. The central real plane of $c,d$ acts by translations modulo its lattice, freely. Dividing by the stated circle replaces $W$ by the free quotient $W'=W/\mathbb Z(ac+bd)$ and $B,C$ by their projections. In particular the fundamental group is $\Gamma'=\Gamma/\langle g\rangle$.

The center of $\Gamma'$ is $W'$ and its abelianization is $V$. Indeed, for each nonzero $v$ choose $w$ so that at least one pure part of $v\wedge w$ is nonzero, since $\operatorname{rank} U\ge2$. The pure parts also show that any abelian subgroup projects to dimension at most two. The bound two is attained exactly on the desired slopes by the key calculation, clearing denominators. Adjoining the full center to such a subgroup, or to a noncentral cyclic group in the negative case, gives the exact rank assertions.

For clarity take any finite-index subgroup $\Delta$ of $\Gamma'$, including $\Gamma'$ itself. Its center is $\Delta\cap W'$ by the same rational argument. Its commutator subgroup has finite index there, as powers of generators of $\Gamma'$ lie in $\Delta$ and brackets are bilinear. Thus its rational first homology is $V_{\mathbb Q}$ and its integral projection $V_\Delta$ is a full lattice. Commuting rational planes persist in every such subgroup.

If a commuting plane exists, intersect it with $V_\Delta$. This saturated rank-two summand admits a lattice retraction $V_\Delta\to\mathbb Z^2$ after choosing a basis. Lift the basis to two elements of $\Delta$. They commute, since the bracket vanishes on the plane. Their real one-parameter subgroups commute as well. Explicitly, for an element $(v,h)$ its one-parameter subgroup is

$$
 t\longmapsto (tv,th+\tfrac12(t^2-t)C'(v,v)),
$$

where $C'$ is the projected cocycle. Together they define a smooth map from $T^2$ to the cover. The real extension of the lattice retraction composed with the projection to the base torus is a smooth left inverse. Thus this is an embedded smooth retract.

Conversely rank two on first homology supplies independent commuting projections by the fundamental group of $T^2$. A map of rank two admits two integral one-classes with independent pullbacks by rational duality and clearing denominators. Their product evaluates nontrivially, and a nonzero such evaluation forces rank two. This proves Theorem B.

## 5. Any fixed genus threshold

For each fixed $k\ge1$ the construction can force the minimum length among positive powers of $cd^n$ to be $k$ or $k+1$, according to any prescribed c.e. set of nonnegative integers. Use the slopes $[1:n]$. Enlarge $V$ by a block $D$ of rank $2(k-1)$ and record in addition all mixed $V\otimes D$ coordinates and the full $\Lambda^2D$ block of the bracket. Add to $c$ the central output of the standard full-rank bivector on $D$, the sum of the wedges of successive disjoint basis pairs.

Every rational lift of a nonzero multiple of this new target is block diagonal. Its rank is the old rank plus $2(k-1)$. Over $\mathbb Q$ the least number of simple wedges summing to a bivector is half its rank, by alternating normal form and subadditivity. Rational decompositions correspond exactly to products of commutators for some positive multiple after clearing denominators. Thus the two values increase by $k-1$. Equivalently, in a fixed closed aspherical manifold it is c.e.-complete to decide whether some positive winding of a given loop bounds a mapped orientable surface of genus at most $k$ with one boundary circle, for the choice of a complete set. Indeed the boundary word on such a surface is a product of $k$ commutators and conversely a factorization gives a map of its spine with the desired boundary up to homotopy.
