# Return times outside any subgroup and an obstruction near the identity

The [quartic rotation construction](../QuarticRotation/README.md) leaves every even power soluble. We can prescribe the pattern on every residue class except zero, subject to symmetry, for any chosen period. We also prove a restriction on removing the exceptional times altogether.

## 1. Necessary return times

Let $Y\subset\mathbf P^{N-1}$ be a smooth real hypersurface with $N\ge3$ and a real point. There is a neighbourhood $U$ of the identity in $\mathrm O_N(\mathbb R)$ with the following property. Whenever $g\in U$ and $Y\cap gY$ is a proper geometrically generically reduced complete intersection, it has a **smooth real point**.

Take a connected component $M$ of the inverse image of $Y(\mathbb R)$ on the unit sphere. This compact connected embedded hypersurface separates the sphere into two regions by Jordan–Brouwer separation. Choose one region $D$. For all sufficiently small perturbations of the identity, $gM$ is a graph of smooth normal displacement on $M$ in a tubular neighbourhood. Indeed normal projection restricted to $gM$ is a diffeomorphism by compactness and closeness in the first derivatives to the identity. The side $gD$ agrees with $D$ outside the tube, with the same choice of side inside, by continuity along a path of small rotations.

The two regions have equal volume. Thus the displacement is either identically zero or takes both signs, since a nonzero displacement of one sign would add or remove a region of positive volume. The first possibility would give a real subset of dimension $N-2$ in the proper intersection of dimension $N-3$. In the second case the zero set separates $M$. If there were no smooth real point this separating set would be contained in the lift of the geometric singular locus. That locus has dimension at most $N-4$ by generic reducedness in characteristic zero. Its real lift cannot separate $M$. Indeed stratify the real algebraic set into finitely many smooth pieces and perturb a path between opposite signs, keeping its endpoints outside the closed locus, to be transverse to all pieces. Their codimensions are at least two, so the perturbed path avoids them. This contradiction proves the assertion.

For a fixed $T\in\mathrm O_N(\mathbb R)$ the set
$$
 B_U=\{m\in\mathbb Z\mid T^m\in U\}
$$
contains a symmetric Bohr neighbourhood of zero, here the inverse image of an identity neighbourhood in the compact abelian closure of the powers of $T$. It has bounded gaps. Indeed finitely many translates of that neighbourhood by powers of $T$ cover the compact group, by density and compactness. Pulling back gives a finite family of translates covering the integers.

**Rational consequence.** Assume now $Y$ is a smooth quartic over the rationals with a real point and $T$ is rational orthogonal. Suppose for all nonzero $m$ the intersection $X_m=Y\cap T^{-m}Y$ is a geometrically integral complete intersection of type $(4,4)$ with a smooth point over every finite completion, and its affine cone has singular codimension at least $144$. Then every nonzero power sufficiently close to the identity gives a rational point. In particular the return set has bounded gaps, and an arbitrary symmetric computably enumerable set cannot be realized with these guarantees.

Let $F,G$ be the two quartics in $N$ variables and $V^*$ the geometric affine locus where their gradients are dependent, without imposing either equation. Then
$$
 V^*\cap V(F)=\operatorname{Sing}(\text{affine cone of }X_m)
$$
set-theoretically. Away from zero the gradient of $F$ never vanishes, so dependence and Euler's identity imply $G=0$ on the left. At zero both gradients vanish. Every component of the homogeneous locus $V^*$ contains zero, so cutting by $F$ loses at most one dimension. Hence
$$
 N-\dim V^*\ge144+1>2\cdot3\cdot(4-1)2^{4-1}.
$$
Apply Birch's theorem on forms in many variables, in the smooth Hasse principle formulation recalled in [van Ittersum, §1](https://arxiv.org/pdf/1709.05126#page=1). The real argument supplies the remaining smooth local point. This rational obstruction uses the indicated rank and finite-place hypotheses. The real obstruction itself has no such hypotheses. This argument does not force an entire nonzero subgroup of return times for every example.

## 2. Any prescribed period

Assume the integer-definition hypothesis of [the rotation theorem](../Rotation/README.md). Fix $h\ge2$, $l\ge2$ and any computably enumerable set $A$ of positive integers not divisible by $h$. There exist one smooth projective quartic $Y$ and one rational special orthogonal matrix $T$ with
$$
 \{m\in\mathbb Z\mid(Y\cap T^{-m}Y)(\mathbb Q)\ne\varnothing\}
 =h\mathbb Z\cup A\cup(-A).
$$
For each nonzero $m$ the intersection is a geometrically integral terminal Fano complete intersection of type $(4,4)$ with singular codimension and minimal log discrepancy at least $l$ along the singular locus, also on the affine cone. It has index one, simultaneous smooth points over the finite completions and nonempty étale Brauer–Manin set over every number field. Multiples of $h$ other than zero have a common smooth rational point. All remaining powers have real points, all singular, and no smooth proper birational model with a real point.

Thus the periodic set of mandatory returns in this construction can have arbitrarily small positive density. Already period three permits a prescribed pattern on both odd and even integers away from the multiples of three.

## 3. The quartic for a cyclic permutation

Keep the notation $R,p_m,H,P$ of [the quartic rotation proof, §§1–2](../QuarticRotation/README.md). Thus $R$ is rotation by $(3+4i)/5$, $p_m$ is the direction of $R^m(1,0)$, $H$ is the cubic planar map induced by complex cubing, and $P(a,b)=a^4+b^4$. Choose the projective family $W$ with rational image $\{p_j\mid j\in A\}$ and the extra quadratic and cubic constant field components as in §5 there. Use its Segre presentation in an array of planar pairs $y$, with quadratic equations $D_j(y)$. Write $E_j(y)$ for equations of the horizontal subspace, obtained by multiplying each second coordinate by every coordinate.

Take one block $(y_e,z_e)$ of two such arrays for every directed edge $e=(i,j)$ with $i\ne j$ in $\mathbb Z/h$. Use the following forms on one block, summing over its planar pairs.
$$
 \begin{aligned}
 B_+(y,z)&=\sum_a (P(z_a)+z_a\cdot H(y_a)),\\
 B_-(y,z)&=\sum_a (P(z_a)-z_a\cdot H(y_a)),\\
 B_*(y,z)&=C\sum_a(P(y_a)+P(z_a)).
 \end{aligned}
$$
Choose a positive rational $C$ so large that the sum of $B_*$ and either $B_+$ or $B_-$ after independent orthogonal changes of variables is positive definite. Indeed on the real unit sphere the unscaled diagonal fourth-power sum has positive minimum and the other forms have bounded absolute values. The strict positivity persists over ordered fields by real closure.

Use $B_+$ on edges starting at zero, $B_-$ on edges ending at zero and $B_*$ on all other edges. Add to the sum of these forms the nonnegative quartic
$$
 \epsilon\left(
 \sum_{e=(0,j)}\sum_a E_a(y_e)^2+
 \sum_{e=(i,0)}\sum_a D_a(y_e)^2+
 \sum_{\{e,f\},\ e\ne f}\|y_e\|^2\|y_f\|^2
 \right).
$$
The last sum is over unordered pairs of distinct edges. Include scalars $u_i$ indexed by $\mathbb Z/h$, with contribution
$$
 -6u_0^4+7\sum_{i\ne0}u_i^4 .
$$
Include a further scalar $v$ with contribution $v^4$ and $s\ge\max(32,8(2+l))$ planar pairs $w_j$ contributing $\sum_j P(w_j)$. This defines the quartic $F$ and $Y=V(F)$. At $\epsilon=0$ the blocks are independent and each gradient vanishes only at zero. For $B_+$ this is the binary-pair calculation in the cited proof, and $B_-$ follows by negating $z$. The remaining blocks are diagonal. Choose a sufficiently small positive rational $\epsilon$ retaining smoothness.

The matrix $T$ transports the contents of edge $(i,j)$ to $(i+1,j+1)$, applying $R$ on every $y$ pair and $R^3$ on every $z$ pair. It transports $u_i$ to position $i+1$, multiplies $v$ by $(-1)^{h-1}$ and applies $R$ to each $w_j$. The edge blocks are even dimensional, so their permutation has positive determinant. The action on $v$ cancels the determinant of the scalar cycle. Thus $T$ is special orthogonal.

## 4. Intersections

Suppose $m\notin h\mathbb Z$. On a source edge the two forms $F,F\circ T^m$ use the rules at $e$ and $e+(m,m)$. Both are active, meaning of type $+$ or $-$, exactly for
$$
 e=(0,-m)\quad\text{or}\quad e=(-m,0).
$$
This remains true when $m=-m$ modulo $h$, since the edges are directed. In these two cases the signs are opposite. Equivariance $H(R^m x)=R^{3m}H(x)$ cancels the mixed terms exactly in the sum. The remaining diagonal contributions force $z_e=0$ over any ordered field. On every other edge the sum of its two blocks is positive definite by the choice of $C$. In the scalar cycle the two negative positions differ, so each summed coefficient is positive. The $v,w$ contributions are also positive definite. All penalties are nonnegative.

It follows that any common ordered point has only the two indicated $y$ arrays available, and the cross penalties permit exactly one nonzero array. On $(0,-m)$ this array is horizontal and becomes a point of $W$ after rotation by $R^m$. On $(-m,0)$ it is in $W$ and becomes horizontal. Conversely all these choices satisfy both quartics. The ordered points are thus precisely the disjoint union of those of $W_{p_m}$ and $W_{p_{-m}}$. These fibres embed as closed subschemes by the same linear changes and zero extensions, so their degree-two and degree-three points give index one. At any real common zero $F+F\circ T^m$ has zero derivative since it is globally nonnegative, proving singularity. The real birational conclusion follows by density near a smooth real point as in the quartic rotation proof.

For $m\in h\mathbb Z$ set all coordinates to zero except $u_0=1$ and five auxiliary pairs, four equal to $(1,0)$ and one equal to $(1,1)$. The total fourth-power sum of these pairs after any common rotation is six, by the identity in [§3 of the quartic rotation proof](../QuarticRotation/README.md). This gives the required simultaneous rational point.

Finally the independent rotating pairs $w_j$ are exactly the blocks used in §§3–5 of that proof. For every $m\ne0$ the gradients of $P,P\circ R^m$ at $(1,0)$ are independent. This proves smoothness of the rational point just constructed and of the simultaneous finite-place points obtained by taking only $w_j=(a_j,0)$ with $\sum_j a_j^4=0$ nontrivially. The same pairwise character-sum estimate gives a saving of $s/8$ per unit of maximal conductor against two multiplier parameters. The deficient affine locus has dimension at most $N-s+1$ in $N$ variables by the same binary-gradient incidence. None of the new terms involve these pairs. Thus the proof of terminality, discrepancy, adjunction and étale Brauer–Manin descent there applies verbatim, for all nonzero iterates.
