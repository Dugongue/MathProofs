# Rational intersections of one smooth quartic with its orthogonal translates

Assume the integer-definition hypothesis of [the rotation theorem](../Rotation/README.md). Fix a computably enumerable set $A$ of positive odd integers and $l\ge2$. There exist a **single smooth quartic** $Y\subset\mathbf P^{N-1}$ over the rationals and a **single rational special orthogonal matrix** $T$ such that
$$
 X_m=Y\cap T^{-m}Y,\qquad
 \{m\in\mathbb Z:X_m(\mathbb Q)\ne\varnothing\}
 =2\mathbb Z\ \cup\ A\ \cup\ (-A).
$$
The symmetry under negation is automatic for intersections of translates of one variety. Taking $A$ complete gives a computably enumerable complete problem with only the iterate as input.

For every nonzero integer $m$ the following conclusions hold.

* $X_m$ is a geometrically integral terminal Fano complete intersection of type $(4,4)$. On it and on its affine cone the singular locus has codimension and minimal log discrepancy at least $l$ when nonempty.
* $X_m$ has index one. At every finite place one can choose a smooth local point simultaneously for all nonzero iterates. Over every number field the whole adelic set survives étale Brauer–Manin descent and is nonempty.
* For even $m$ there is a common smooth rational point. For odd $m$ there are real points, all singular, and no smooth proper birational model has a real point.

At $m=0$ the intersection is $Y$ itself. The geometric construction below takes any projective family over the projective line and uses no arithmetic hypothesis.

## 1. Two arrays and a fixed rotation

Write $R$ for rotation on column vectors by the complex number $\xi=(3+4i)/5$. Put $p_m=[a_m:b_m]$ for $a_m+i b_m=\xi^m$. These projective directions are distinct for all integers $m$, since a coincidence would make $\xi$ a root of unity whereas its rational trace $6/5$ is not integral.

For a projective family $W\to\mathbf P^1$, use the [Segre presentation, §1](../Rotation/README.md) in coordinates $(a x,b x)$ with parameter $[a:b]$. Thus there is a fixed quadratic presentation on an array of planar pairs, and a fibre is obtained by prescribing their common direction. Let $y=(U,V)$ consist of two such arrays. In its projective space take the disjoint union of the following two loci.

* $V=0$, with every pair of $U$ horizontal.
* $U=0$, with $V$ in the given quadratic presentation of $W$.

Use homogeneous quadrics $D_j(y)$ to present this union. Take all products across the two arrays, the horizontal linear constraints multiplied by each coordinate of $U$, and the equations of $W$ on $V$. On charts with one coordinate invertible these are exactly the required equations.

On $y$ use $T_y(U,V)=(RV,RU)$, acting pairwise. For odd $m$, a point of this union whose $T_y^m$ image also belongs to the union is exactly a point of
$$
 W_{p_m}\ \sqcup\ W_{p_{-m}}.
 \tag{1}
$$
Indeed a horizontal array moves to direction $p_m$ in the other block. An array in the second block must have direction $p_{-m}$ to become horizontal. This is an identification on schemes by the two block charts and the inverse linear rotation.

## 2. A smooth quartic adapted to the action

For a planar pair define
$$
 H(a,b)=(a^3-3ab^2,3a^2b-b^3),\qquad P(a,b)=a^4+b^4.
$$
Thus $H(Rx)=R^3 H(x)$. Take a second set of pairs $z$ indexed just like $y$, and let $T_z$ exchange the two arrays and apply $-R^3$ to every pair. Then
$$
 \sum_i (T_z z)_i\cdot H((T_y y)_i)
 =-\sum_i z_i\cdot H(y_i).
$$
Here $i$ runs through all planar pairs in both arrays. Take $s\ge\max(32,8(2+l))$ further planar pairs $w_j$, each acted on by $R$. Finally add scalars $c,d,e$ acted on by $(c,d,e)\mapsto(c,-d,-e)$. These operations together give $T\in\mathrm{SO}_N(\mathbb Q)$, since exchanges of entire pairs have positive determinant.

Take the quartic
$$
 F=\sum_i\big(P(z_i)+z_i\cdot H(y_i)\big)+
 \epsilon\sum_j D_j(y)^2+
 \sum_j P(w_j)+d^4-8dc^3+c^4+e^4 .
 \tag{2}
$$
At $\epsilon=0$ it defines a smooth projective hypersurface. To verify this for the first blocks work over the algebraic closure and use $y_\pm=y_1\pm i y_2$, $z_\pm=z_1\pm i z_2$ within one pair. The mixed term is
$$
 (z_- y_+^3+z_+ y_-^3)/2,
 \qquad
 P(z)=(z_+^4+6z_+^2z_-^2+z_-^4)/8 .
$$
If both $y_\pm$ are nonzero, their derivatives force both $z_\pm$ to vanish, contradicting the $z$ derivatives. If only $y_+$ is nonzero, its derivative forces $z_-=0$, the derivative in $z_+$ then forces $z_+=0$, and the remaining derivative is nonzero. The other case is symmetric. At $y=0$ use the smooth binary fourth powers. The block $d^4-8dc^3+c^4$ has no nonzero critical vector since for $c\ne0$ the derivatives would require both $d/c=1/6$ and $(d/c)^3=2$. The other blocks are diagonal. Thus the gradient has no common nonzero zero. Choose a fixed sufficiently small positive rational $\epsilon$ retaining geometric smoothness by projectivity. Write $Y=V(F)$.

For odd $m$ the mixed terms cancel in $F+F\circ T^m$. The scalar block contributes $2(c^4+d^4+e^4)$ and every other summand is a sum of squares or fourth powers with positive coefficients. Consequently over every ordered field a common projective zero has
$$
 z=w=c=d=e=0,\qquad D_j(y)=D_j(T_y^m y)=0\quad\text{for all }j .
$$
Conversely these conditions give common zeros. This gives exactly (1) on ordered points. The two schemes in (1) also embed as closed subschemes over the ground field by setting the other coordinates to zero, without any assertion of equality on geometric points. At every real solution the sum has zero derivative, so the intersection is singular there once expected dimension is established.

## 3. Points independent of the iterate

For even $m$ set $y=z=0$, $c=d=1$, $e=0$. Use four pairs $w_j=(1,0)$, one pair $(1,1)$ and zero elsewhere. The sum of the five fourth-power contributions after any common rotation with first column $(a,b)$ is
$$
 4(a^4+b^4)+(a-b)^4+(a+b)^4=6(a^2+b^2)^2=6.
$$
The scalar block contributes $-6$ before and after every even power. This gives one rational point for all even powers.

For a finite completion take any nonzero vector $v$ of length $s$ with $\sum v_j^4=0$, as constructed in [the quartic proof, §3](../QuarticLevel/README.md). Set $w_j=(v_j,0)$ and all other variables zero. Each rotated fourth-power sum remains zero, giving a point simultaneously for all powers.

Both constructions have a nonzero horizontal pair. For $m\ne0$ the gradients of $P$ and $P\circ R^m$ at $(1,0)$ are independent. Indeed the second coordinate of the latter gradient is $4a_m b_m(b_m^2-a_m^2)$, nonzero since otherwise $\xi^m$ would be an eighth root of unity. Homogeneity gives independence at any nonzero horizontal vector over any field extension in characteristic zero. This proves the indicated smoothness.

## 4. Terminality for all nonzero powers

Fix $m\ne0$. The two quartics $P,P\circ R^m$ on a pair are linearly independent by §3. In particular every nonzero combination of the gradients of the two global equations vanishes only if on every auxiliary pair the gradient of the corresponding nonzero binary quartic vanishes. Each such binary critical locus has dimension at most one. Allowing a projective line of combinations, the deficient locus in the ambient affine space has dimension at most $N-s+1$.

We detail the modification of [the quartic estimate, §4](../QuarticLevel/README.md). Reduce at sufficiently large primes preserving independence of the two binary quartics, and fix jet length $a$ over $\mathbb F_q$. For a nonzero pair of multipliers over $\mathbb F_q[t]/(t^a)$ of maximum conductor $h$, remove their common factor $t^{a-h}$. The resulting combination on one auxiliary pair has nonzero binary quartic reduction. Choose a direction over $\mathbb F_q$ where that reduction is nonzero, possible since $q>4$. In coordinates starting with this direction, fix the second coordinate arbitrarily over the truncated ring. As a polynomial in the first coordinate, the original scalar phase on that pair has leading coefficient of conductor $h$. All lower terms are harmless after three differences, since the linear part of the third difference depends only on the quartic coefficient.

Thus the normalized sum over this pair is $O(q^{-h/8})$, uniformly in the second coordinate, by the three-shift product estimate of the cited proof. The $s$ auxiliary pairs separate and there are at most $q^{2h}$ choices at conductor $h$. With $D=N-2$, orthogonality gives the cone count
$$
 q^{aD}+O(q^{aD-l}).
$$
The deficient locus bound $N-s+1\le D-l$ holds also after these reductions. The proof of the quartic estimate now applies in full. Lang–Weil along splitting extensions and the equation count give geometric irreducibility and expected dimension. Subtracting the smooth centres multiplied by $q^{(a-1)D}$ bounds jets over the singular locus by dimension $aD-l$. Constructibility transfers these bounds in each length to characteristic zero. The jet criterion and inversion of adjunction give terminality and the asserted discrepancy bounds on the cone and hence the projective intersection. Adjunction gives $-K_{X_m}=(N-8)H$. The prime exclusions may depend on $m$ and are unrelated to the simultaneous local points of §3.

## 5. Arithmetic and descent

Use the [exact rational image theorem](../FixedPlaneImages/README.md) under its integer-definition hypothesis for the computably enumerable subset $\{p_j:j\in A\}$ of the rational projective line. Adjoin two disjoint constant families with fibres $\operatorname{Spec}\mathbb Q(\sqrt2)$ and $\operatorname{Spec}\mathbb Q(\sqrt[3]2)$. They give real points without rational points. The embeddings in (1) give zero-cycles of degrees two and three on every odd intersection, hence index one. All even intersections have rational points. The distinct directions in §1 and the ordered-point equality give exactly the claimed integer return set.

For completeness, the descent argument concerns the **whole singular projective scheme**. Work over any number field $K$ and let $X=X_m$ with $m\ne0$. Over the algebraic closure a general linear section of dimension two is a smooth complete intersection surface, since the singular codimension is at least three by the sharper bound $N-s+1$ above. A connected finite étale cover of $X$ over that closure is integral by normality. Its inverse image of the general surface remains connected by successive Bertini irreducibility on the cover, using the base-point-free systems with finite maps onto images of dimension at least two. The smooth surface is simply connected by Lefschetz, forcing the degree of the cover to be one.

For any integer $j\ge2$, the restriction on geometric étale cohomology with $\mu_j$ coefficients from $\mathbf P^{N-1}$ to $X$ is an isomorphism in degrees at most two. Indeed the complement is covered by two principal affine opens with affine intersection. Artin affine vanishing and the Čech sequence give vanishing above degree $N$ there. By duality its compactly supported cohomology vanishes through degree $N-3$, so localization gives the claimed isomorphisms. Hence geometric $H^1$ vanishes and geometric $H^2$ is generated by the hyperplane class. This class lifts over $K$. Hochschild–Serre in degree two and the Kummer sequence now show that every torsion Brauer class comes from $K$.

By geometric simple connectivity every finite étale torsor under a finite étale $K$-group is pulled back from the field. Its corresponding twist has a section. Pulling Brauer classes back along that section and using reciprocity shows that every adelic point survives étale Brauer–Manin descent. The local points already exhibited give nonemptiness after every number-field extension. For odd $m$ any real point on a smooth proper birational model would give real points on its dense open identified with an open of the smooth locus of $X$, by real analytic local coordinates and Zariski density near a smooth real point. Section 2 rules this out.
