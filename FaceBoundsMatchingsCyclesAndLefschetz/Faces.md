# Kalai's face bound with up to five coordinates left in one block

Write $s(P)$ for the number of nonempty faces of a polytope, including $P$ itself. Let $c_j$ be the minimum of $s$ over centrally symmetric $j$-polytopes, with $c_0=1$. We prove the following transfer bound.

**Theorem.** Let $P\subset\mathbb R^m\oplus\mathbb R^k$ be a full-dimensional polytope containing the origin in its interior. Write its points as $(x,y)$. Suppose that setting any one $x_i$ to zero preserves membership in $P$, and that the involution $R(x,y)=(x,-y)$ preserves $P$. Then

$$
s(P)\ \ge\ 3^m c_k .
$$

In particular $s(P)\ge 3^{m+k}$ for $0\le k\le 5$. This includes centrally symmetric $d$-polytopes admitting reflections in $d-5$ mutually orthogonal hyperplanes through their center for $d\ge 5$. In that case, average each reflection with the identity to delete a coordinate, and compose all reflections with central inversion to obtain $R$. More generally, the theorem needs no individual reflection symmetry. The cube shows sharpness for $k\le 5$.

The assertion $c_j=3^j$ is Kalai's conjecture. For the low-dimensional inputs see [Sanyal, Werner and Ziegler](https://arxiv.org/abs/0708.3661) and [De Loera et al.](https://arxiv.org/abs/2612.32282). The theorem gives no resolution in unrestricted dimension.

The proof combines the coordinate-product and relative-complement arguments of [Sanyal and Winter](https://arxiv.org/abs/2308.02909), Sections 3 and 5. Their reflection induction also gives the reflection case above using the low-dimensional inputs. To handle coordinate deletions in the absence of individual reflections, we use a pair of centrally symmetric sections of complementary dimensions for each sign pattern.

## Proof

Fix $\sigma\in\{-1,0,1\}^m$ and let $I$ be its support. Let $D$ be the section obtained by setting all inactive coordinates to zero, viewed in $\mathbb R^I\oplus\mathbb R^k$. We will produce at least $c_k$ faces of $P$ having a point of sign vector $\sigma$ in their relative interiors, with all active signs strict throughout those relative interiors.

We use a basic fact about sections. Each nonempty face $J$ of a section $K\cap L$ by an affine subspace lifts to the minimal face of $K$ containing a point of $\operatorname{relint} J$. Indeed, the intersection of that face with $L$ is a face of the section containing the chosen point in its relative interior, hence is $J$. The lift is the smallest face containing $J$, and distinct faces have distinct lifts.

If $I$ is empty, $D$ is a centrally symmetric $k$-polytope, and each of its faces lifts to a face of $P$ having a relative interior point with all $x_i=0$. Here and below we need only that the inactive coordinates vanish at **one** relative interior point. The active signs will hold throughout the relative interior. These two properties suffice to separate different patterns.

### Strictly supporting coordinates

For $I\ne\varnothing$ write $Q=\{x:(x,0)\in D\}$. By averaging with $R$, this is the projection of $D$ onto the active coordinates. Maximize

$$
\sum_{i\in I}\log(\sigma_i x_i)
$$

on $Q$ where all arguments are positive. Such points exist near zero, and a maximum $a$ exists by compactness and the divergence to $-\infty$ at a vanishing argument. The gradient $(1/a_i)_{i\in I}$ supports $Q$ at $a$ by directional differentiation along segments. Normalize it to have pairing one with $a$. This gives a point in the polar face of $Q^\circ$ dual to the face containing $a$ in its relative interior. Move it slightly into the relative interior of this dual face, keeping the strict signs $\sigma_i$, and call the result $b$.

Let $F$ be the face of $D$ containing $(a,0)$ in its relative interior, and $F^*$ its dual face in $D^\circ$. Then $(b,0)\in\operatorname{relint}F^*$. To see this, $F$ is $R$-invariant and its section at $y=0$ is the minimal face of $Q$ at $a$. The face of $D$ exposed by $(b,0)$ is also invariant and has the same section by the choice of $b$. Invariant faces are determined by their sections, since averaging any relative interior point with its reflection gives a relative interior point in the section. Thus $(b,0)$ exposes exactly $F$.

### Two sections

Consider the polytopes

$$
U=\{y:(a,y)\in D\},\qquad V=\{w:(b,w)\in D^\circ\}.
$$

Both are centrally symmetric. Since $\langle a,b\rangle=1$, these sections lie in $F$ and $F^*$ respectively after reinstating the fixed coordinates. Their dimensions add up to $k$. Indeed, let $E$ and $E^*$ be the direction spaces of the affine hulls of $F$ and $F^*$. These spaces are orthogonal by the constant pairing of dual faces. Their dimensions sum to $|I|+k-1$ by face duality. The vector $(b,0)$ is perpendicular to $E$ and is outside $E^*$ because all vectors in $E^*$ are perpendicular to $(a,0)$. Hence the whole space is the direct sum of $E$, $E^*$, and the line through $(b,0)$. This decomposition respects $R$. Taking the $(-1)$-eigenspaces gives the residual space as the direct sum of the residual directions in $E$ and $E^*$. These have dimensions $\dim U$ and $\dim V$ because the section centers are relative interior points.

### Counting faces

Lift each nonempty face of $U$ to a face $A\subseteq F$ of $D$, and each nonempty face of $V$ to a face of $D^\circ$ contained in $F^*$. Dualize the latter lift to obtain a face $B\supseteq F$ of $D$. For each pair, choose a complement $H$ of $F$ in the interval $[A,B]$ of the face lattice of $D$. Such complements exist by relative complementation of polytope face lattices, for instance Lemma 23 of Sanyal and Winter. Thus

$$
H\wedge F=A,\qquad H\vee F=B.
$$

The pair is recovered from $H$, so we obtain $s(U)s(V)=s(U\times V)\ge c_k$ distinct faces. The equality uses the product rule for nonempty faces, and the inequality follows since the product is centrally symmetric of dimension $k$.

Each $H$ contains a point $(a,y)$ from $A$ and lies in $B$, on which some $(b,w)$ from the dual lift has pairing one. Extend $(b,w)$ by zeros on the inactive coordinates. It still supports $P$, since inactive coordinate deletions send $P$ into $D$. The lift of $H$ to $P$ lies in this supporting face. There no active coordinate can have sign opposite to $b_i$, since deleting it would increase the pairing. Each active sign therefore holds strictly throughout the relative interior of the lift, since it holds at $(a,y)$. Finally the lift has a relative interior point from $H$ with inactive coordinates zero.

The faces from different patterns are disjoint as collections. For distinct supports, a coordinate active for just one pattern is strict throughout the relative interior of one face and vanishes somewhere in the relative interior of the other. For identical supports the strict signs distinguish the patterns. Summing gives the theorem. $\square$

## The additional scope in dimensions at least six

For every $m\ge 4$ there are centrally symmetric polytopes satisfying the theorem with $k=2$ that have no linear hyperplane reflection symmetry, even allowing oblique reflections, and are not affinely equivalent to locally anti-blocking polytopes. Here locally anti-blocking means that in some coordinate system each single-coordinate deletion preserves membership. We prove the distinction via a smooth limiting body.

Choose symmetric $2\times 2$ matrices $Q_i$ with every pairwise difference invertible and no common eigenvector. One choice is

$$
Q_1=\begin{pmatrix}2&0\\0&3\end{pmatrix},
\quad Q_2=\begin{pmatrix}6&1\\1&6\end{pmatrix},
\quad Q_i=4i\,\mathrm{Id}\quad(i\ge 3).
$$

Let $K=\{f\le 1\}$ for the homogeneous quartic

$$
f(x,y)=(\|x\|^2+\|y\|^2)^2+\varepsilon\sum_{i=1}^m x_i^2\, y^{\mathsf T} Q_i y .
$$

Take $\varepsilon>0$ sufficiently small. The Hessian of the first term is uniformly positive definite on the unit sphere, so compactness and homogeneity give convexity. We now break the individual reflection symmetries without losing the deletion property.

Choose a nonnegative smooth bump on the unit sphere, supported in a small neighborhood of a point with all $x_i>0$ and $y\ne 0$, and positive at that point. Take the neighborhood small enough that all $x_i$ stay positive and $\|y\|$ stays bounded away from zero on the support. Sum its images under independent negations of the entire $x$ and $y$ blocks. Extend this sum by homogeneity of degree four to a function $g$ on the ambient space, setting $g(0)=0$. Replace $K$ by

$$
K'=\{f+\delta g\le 1\}
$$

for sufficiently small $\delta>0$. Convexity again follows by the uniform Hessian bound on the sphere and homogeneity, with the Hessian extending continuously by zero at the origin. The body is centrally symmetric and invariant under $R$. Each coordinate deletion in $x$ decreases $f$ weakly and sets $g$ to zero, so it preserves $K'$.

### Restrictions on projections

Suppose a linear hyperplane projection $T=\mathrm{Id}-v\phi$ satisfies $TK'\subseteq K'$, with $\phi(v)=1$. Write $v=(c,h)$ and $\phi(x,y)=a\cdot x+b\cdot y$. Homogeneity gives $(f+\delta g)(Tz)\le (f+\delta g)(z)$ everywhere. Thus for $z\in\ker\phi$ the function $t\mapsto(f+\delta g)(z+tv)$ is minimized at zero. The directional derivative $D_v f$ thus vanishes on a nonempty relatively open subset of $\ker\phi$, since $g$ vanishes near every nonzero point of $y=0$ and this subspace meets the hyperplane nontrivially. As a polynomial it vanishes on the whole hyperplane. This gives

$$
4(\|x\|^2+\|y\|^2)(c\cdot x+h\cdot y)
+2\varepsilon\sum_i
\left(c_i x_i\, y^{\mathsf T} Q_i y+x_i^2 h^{\mathsf T} Q_i y\right)=0
\qquad (a\cdot x+b\cdot y=0).
$$

Setting $y=0$ shows that $c$ is a multiple of $a$, including $c=0$ if $a=0$. If $a=0$, setting $x=0$ then gives $h$ parallel to $b$. Varying $x$ with $y\perp b$ gives $Q_i h$ parallel to $b$ for every $i$, impossible since $b\cdot h=1$ and there is no common eigenvector.

Now take $a\ne 0$ and $c=\lambda a$. For $s\perp a$, substitute $x=s-a(b\cdot y)/\|a\|^2$. The terms linear in $y$ yield

$$
\sum_i s_i^2 D_i=0,\qquad D_i=4(h-\lambda b)+2\varepsilon Q_i h .
$$

At least two $D_i$ vanish. Indeed, they vanish for each $a_i=0$, which suffices if $a$ has at most two nonzero entries. Otherwise, for every pair of nonzero entries testing $s=a_j e_i-a_i e_j$ gives $D_i/a_i^2=-D_j/a_j^2$. Using triples forces all these vectors to vanish. Subtracting two vanishing equations and using invertibility gives $h=0$. Since $\phi(v)=1$, we have $\lambda\ne 0$, and hence $b=0$. In particular every such projection has its kernel in the first $m$ coordinates.

### No reflections

Suppose a linear involution $S$ fixing a hyperplane pointwise and negating a complementary line preserves $K'$. Then $(\mathrm{Id}+S)/2$ is a projection as above. Hence $S$ acts on $x$ as an orthogonal reflection and fixes $y$, by $c=\lambda a$ and $h=b=0$. Invariance of $f+\delta g$ implies invariance of $f$ near $y=0$ away from the origin, where the bump vanishes both before and after applying $S$. Polynomiality extends this to all points. Evaluating at each of the two coordinate unit vectors in the $y$ plane and adding shows that the action on $x$ preserves $\sum_i\operatorname{tr}(Q_i)x_i^2$. The traces are distinct, so the orthogonal action must be diagonal. It therefore flips exactly one coordinate. This violates invariance of $g$, which is positive at the chosen point but zero at its image with mixed signs.

### Passage to polytopes

Approximate $K'$ in Hausdorff distance by inscribed polytopes $P_n$ obtained from increasingly fine finite nets of $K'$ by taking convex hulls of their images under all compositions of the coordinate deletions in $x$, central inversion, and $R$, including the identity. These maps commute and generate only finitely many maps, so $P_n$ has all the required invariances and deletion properties. These polytopes contain a common centered ball after discarding finitely many terms. If infinitely many admitted linear reflections, these would be uniformly bounded since the polytopes lie between two fixed centered balls. A subsequential limit would preserve $K'$ and would still be a reflection by the involution identity and trace $m$. This contradicts the preceding paragraph.

If infinitely many were affinely equivalent to locally anti-blocking polytopes, they would admit affine coordinate deletions in suitable affine coordinates. In that case their linear parts $T_{n,i}$ would also preserve $P_n$ by central symmetry, by taking half the difference of the affine images of $z$ and $-z$. The linear parts are uniformly bounded since the polytopes lie between two fixed centered balls. Extract simultaneous limits $T_i$. These preserve $K'$ and are idempotent with trace $m+1$, hence hyperplane projections. The identity

$$
\sum_{i=1}^{m+2}(\mathrm{Id}-T_i)=\mathrm{Id}
$$

passes from the coordinate deletions to the limit. This is impossible since every summand has image in the first $m$ coordinates. Thus all sufficiently late approximants give the asserted examples. $\square$

## Distinction from unconditional face lattices

There is also a combinatorial distinction. [Sanyal, *Unconditional Lattices*](https://arxiv.org/abs/2612.45590), Definition 1.3, requires $d$ commuting involutions whose common fixed sublattices have rank $d+1-|I|$ for each subset $I$ of the involutions. These generate an elementary abelian group of rank $d$, since any dependence would make the addition of one involution leave the common fixed sublattice unchanged.

We give examples with no such subgroup. Let $A$ be a regular centered $30$-gon in the plane. Let $B$ be a centered hexagon strictly inside $A$, with its six outward edge normals chosen from directions midway between successive edge normals of $A$. In cyclic order the six successive spacings, measured in steps of $2\pi/30$, are

$$
4,5,6,4,5,6.
$$

One can take the six corresponding tangents to a sufficiently small centered circle. The normals occur in opposite pairs, so $B=-B$. Set

$$
C=\operatorname{conv}\big((\{0\}\times A)\cup(\{-1,1\}\times B)\big),
\qquad P=C\times[-1,1]^k.
$$

These polytopes have $d=k+3$ and the required $d-2$ coordinate reflections.

We detail the graph of $C$. Its three layers induce precisely their respective polygon cycles. Indeed, at a planar functional $u\ne 0$ the middle support value $h_A(u)$ exceeds $h_B(u)$, and the two outer support values at height coefficient $t$ are $h_B(u)\pm t$. The outer layers cannot both maximize a nonzero functional. A middle vertex is adjacent to an outer vertex precisely when their open arcs of uniquely maximizing planar directions overlap, by choosing the height coefficient to tie the two support values. Thus an outer vertex with spacing $j$ between its incident edge normals sees $j+1$ middle vertices. Its degree is $j+3$, and the cyclic degrees on each outer layer are $7,8,9,7,8,9$. A middle vertex sees one or two vertices on each outer layer, so has degree $4$ or $6$.

Every graph automorphism preserves the middle layer and possibly exchanges the outer layers. On either outer cycle the degree sequence allows only the identity and the half-turn. An automorphism fixing one outer layer pointwise fixes the middle cycle pointwise. In fact it fixes the six distinct middle vertices each shared as a neighbor by two consecutive vertices of that outer cycle. It then fixes the other outer cycle because its vertices have distinct middle neighbor sets. Thus the graph of $C$ has automorphism group of order at most four.

For clarity, the product introduces no extra mixing of the factors. Its graph is the Cartesian product of the graph of $C$ with the cube graph $Q_k$. Degrees increase by $k$, so the middle layer is still intrinsic. In the middle induced graph $C_{30}\mathbin{\square} Q_k$ the polygon edges belong to $k$ four-cycles and the cube edges to $k+1$. This follows since a four-cycle is either within one factor or a square using one edge in each factor. An automorphism therefore acts there by a single polygon symmetry and a single cube automorphism, as adjacency forces identical actions on parallel copies. Each outer vertex has a nonempty middle neighbor set at exactly its own cube coordinate. Hence the permutation of cube coordinates extends to all vertices. After undoing this cube automorphism, each copy of the graph of $C$ is preserved, and the matching edges between neighboring copies force identical actions on them.

Every cube graph automorphism acts by signed permutations of the $k$ coordinates. Indeed, after moving one vertex back to itself and fixing its neighbors by a permutation, distances from these vertices distinguish all remaining vertices. Consequently an elementary abelian $2$-subgroup of cube graph automorphisms has rank at most $k$ by simultaneous orthogonal diagonalization. Together with the order bound for the other factor, this bounds the elementary abelian $2$-rank of the graph automorphism group by $k+2=d-1$. The same bound holds for the face lattice because a face is determined by its vertices. $\square$
