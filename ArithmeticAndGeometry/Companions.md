# Arbitrary diagrams of companions of a smooth projective curve

For a smooth projective geometrically integral curve $C$ over a global field $K$, let $\mathcal C_C(E)$ denote the pointed set of $E$-isomorphism classes of forms of $C_E$ isomorphic to $C_E$ over **every** completion of $E$. The distinguished element is $[C_E]$. Extension of scalars gives maps of pointed sets.

**Theorem.** Fix $r\geq 0$. Choose an elementary abelian extension $L/K$ of degree $2^{r+2}$ with cyclic decomposition groups and identify its group $Q$ with $\mathbf F_2^{r+2}$. Use two auxiliary coordinates and $r$ numbered coordinates. Let $K_i$ be the quadratic field for numbered coordinate $i$, and $K_I$ the compositum for $i\in I$, with $K_\varnothing=K$.

For each subset $I$ of $\{1,\ldots,r\}$ prescribe a finite pointed set $S_I$. For each inclusion $I\subseteq J$ prescribe **any** pointed map $S_I\to S_J$, subject only to identities and composition. There is a single smooth projective geometrically integral curve $C/K$ of arbitrarily large genus such that

$$
             (\mathcal C_C(K_I))_I \simeq (S_I)_I
$$

as diagrams of pointed sets. The geometric automorphism group acts freely on the curve and is a finite $2$-group of nilpotency class at most two and exponent dividing four. The smallest field over which all geometric automorphisms are defined is exactly $L$. All the companions in the diagram become isomorphic to the original curve over $L$.

Such $L$ exist over every global field, even with complete splitting at a prescribed finite set of places. The degree $2^{r+2}$ is the least uniform degree of a Galois extension that contains the compositum of $r$ independent quadratic fields and splits the automorphism group scheme.

Forgetting basepoints, this realizes every diagram of finite nonempty sets on the subset lattice. Choose an element at the empty subset and take its images as the distinguished elements. Compatibility under composition makes every map pointed.

For example, one may prescribe a surjection of pointed sets with fibres of sizes $1,2,7$ on a single quadratic step. No homomorphism of finite groups has these fibres. More generally, the theorem applies to any finite poset on selected intermediate fields. Embed the poset by principal downsets and extend its diagram to the subset lattice by taking the colimit of all objects whose downsets are contained in the subset. This is a finite disjoint union modulo the given identifications and the identification of basepoints, with a singleton for the empty diagram. At a principal downset there is a terminal object.

The earlier arguments in *Prescribing entire local–global fibres with arbitrary abelian transition maps*, §§2–4, and *Curve Companions, Cohomological Mackey Functors, and Local–Global Fibres*, Theorem E, motivate the permutation modules and the use of noncommutative groups. Here the maps on **entire** sets of forms may be nonlinear. The key is a central extension which enforces one quadratic equation at a chosen subgroup without enforcing it at smaller selected subgroups.

## 1. Reduction to finite groups

Write $k=\mathbf F_2$ throughout, independently of the characteristic of $K$. For a finite $Q$-group $A$ and $D\leq Q$, use the notation

$$
 \mathcal L(D,A)=\ker\left(H^1(D,A)\longrightarrow
                 \prod_{R\le D\ {\rm cyclic}}H^1(R,A)\right).
$$

The kernel means the fibre over the distinguished point. A cocycle satisfies $z(gh)=z(g)\,g z(h)$, and a coboundary has the form $b^{-1}g b$.

View $A$ by descent as a finite étale group scheme over $K$. Then $\mathcal L(D,A)$ is the set of everywhere locally trivial torsors over $L^D$. Indeed a locally trivial cocycle restricts over $L$ to a homomorphism trivial on every decomposition group. Chebotarev applied to the extension cut out by its kernel makes it trivial. Thus the cocycle factors through $D$, and equivalence of factored cocycles is exactly equivalence at the finite level. The same coboundary test works on each local image. These images are cyclic, and every cyclic subgroup occurs by Chebotarev for $L/L^D$. This description respects restriction.

Write $H_I=\operatorname{Gal}(L/K_I)$, spanned by the two auxiliary basis vectors and those numbered outside $I$. Call these subgroups selected. Their intersections are selected, and $H_J\le H_I$ for $I\subseteq J$. We construct $A$ with the prescribed sets $\mathcal L(H_I,A)$.

## 2. A linear diagram with explicit coordinates

For $H=H_I$ let $V_H$ have basis the nonbasepoint elements of $S_I$ over $k$. The basepoint represents zero. Extend the pointed maps linearly to restrictions $r_{HD}:V_H\to V_D$ for selected $D\le H$. Also set $V_D=0$ for cyclic $D$, with the evident zero restrictions to them. Use the family consisting of the selected and cyclic subgroups.

Take $P_0$ to be a direct sum of permutation modules $k[Q/E]$, one for each basis vector of each selected $V_E$. Define $\pi_D:P_0^D\to V_D$ on the basis of $D$-orbit sums. A singleton in the summand for $e\in V_E$ goes to $r_{ED}(e)$ and every larger orbit sum goes to zero. A singleton requires $D\le E$. These surjections commute with $Q$ acting trivially on the targets. They commute with restriction to subgroups in the family because a larger orbit either splits into nonsingleton orbits or becomes an even number of singletons with equal images.

Build $P_1$ by taking a summand $k[Q/D]$ for each vector of a basis of $\ker\pi_D$, for every $D$ in the family. Send its generating coset to that vector, defining $u:P_1\to P_0$. Then

$$
 u(P_1^H)=\ker\pi_H
 \qquad\text{for every }H\text{ in the family}.
 \tag{1}
$$

Indeed, the summands for $H$ supply all relations. A singleton $H$-orbit from a summand for $D$ gives a translate of a restricted relation. For an orbit of size greater than one, its image has coefficient zero on every $H$-fixed basis point of $P_0$, since the summands there have equal coefficients and there are evenly many. This proves (1). In particular $u$ is onto by taking $H=1$.

Put $B=\ker u$. For selected $D$ we have natural identifications

$$
 V_D\simeq \mathcal L(D,B),\qquad
 \pi_D(v)\longmapsto [g\mapsto ga-a],\quad v\in P_0^D,\quad ua=v.
 \tag{2}
$$

Indeed (1) gives the kernel and a fixed lift of $v$ on every cyclic subgroup. Conversely a locally trivial cocycle becomes a coboundary in $P_1$. For any permutation module the locally trivial part of $H^1$ vanishes by Shapiro's lemma, since on a transitive summand the class is a homomorphism from the stabilizer to $k$, detected on its cyclic subgroups by the coordinate at the fixed coset. Thus every class arises by (2).

## 3. A single quadratic equation

Fix selected $H$ and two distinct basis coordinates $i,j$ of $V_H$. Let $\lambda_i:P_0\to k$ be coordinate $i$ of $\pi_H$ on $H$-fixed basis points and zero on all other basis points. It is $H$-invariant and agrees with that coordinate on $P_0^H$. Define $\lambda_j$ similarly, and write $w_\ell=\lambda_\ell u$ for $\ell=i,j$. Both weights vanish on $B$ and on $P_1^H$.

Let $U$ be the line generated by the sum of all basis vectors spanning $H$. No proper selected subgroup of $H$ contains $U$. Write $X$ for the permutation basis of $P_1$ and $X_U$ for the set of points with stabilizer **in $H$** equal to $U$. Any $x\in X$ fixed by $U$ belongs to $X_U$ or is fixed by $H$. Indeed its stabilizer is the intersection of $H$ with a selected or cyclic subgroup.

Choose a linear character $\theta:H\to k$ nonzero on $U$. There is a function $\eta:X\times X\to k$ satisfying, whenever $w_i(x)w_j(y)\ne0$,

$$
 \eta(gx,gy)-\eta(x,y)
   =\theta(g)(1_{X_U}(x)-1_{X_U}(y)).
 \tag{3}
$$

Set it to zero when the indicators agree or the weight product is zero. In the remaining case the pair stabilizer is trivial, since a point of nonzero weight outside $X_U$ is not fixed by $U$. Assign zero to an orbit representative and use (3) on that orbit.

Extend $f(x,y)=w_i(x)w_j(y)\eta(x,y)$ bilinearly to $P_1$. Let $s_\ell$ be the linear functional with coefficients $1_{X_U}(x)w_\ell(x)$. These functionals are $H$-invariant. Thus

$$
 f(gb,gc)-f(b,c)
  =\theta(g)\big(s_i(b)w_j(c)-w_i(b)s_j(c)\big).
 \tag{4}
$$

In particular $f$ is invariant on $B\times B$. Define an $H$-group $E$ on $B\times k$ by

$$
 (b,t)(c,t')=(b+c,t+t'+f(b,c)),\qquad
 g(b,t)=(gb,t).
$$

Bilinearity gives associativity, and the kernel over $B$ is central. The section $b\mapsto(b,0)$ is equivariant as a map of sets.

**Lifting lemma.** Let $J\le H$ be selected and $v\in P_0^J$. The class (2) lifts to $\mathcal L(J,E)$ always if $J<H$, and precisely when $\lambda_i(v)\lambda_j(v)=0$ if $J=H$.

**Proof.** Choose $a$ with $ua=v$, put $z_g=ga-a$, and set

$$
 k_a(g)=f(a,a)-f(a,ga).
$$

Then $(z_g,k_a(g))$ is a cocycle. Indeed
$f(ga,gha)-f(ga,ga)=f(a,ha)-f(a,a)$ by (4) and invariance of the weights and $s_j$. Expanding $f(z_g,gz_h)$ gives the required identity
$k_a(gh)=k_a(g)+k_a(h)+f(z_g,gz_h)$. Every lift of this particular cocycle differs by a character $J\to k$. Any lift of its class can first be adjusted to project to this cocycle by lifting a conjugating element.

For a line $R\le J$ take $a_R\in P_1^R$ with $ua_R=v$, possible by (1). Over $R$, the unique coboundary above $z$ has central component $k_{a-a_R}(g)$, obtained from $(a-a_R,0)$. Uniqueness holds since any other witness differs in projection by an $R$-fixed vector, which has an $R$-fixed lift, and the central kernel is fixed. Subtraction and (4) give

$$
 k_{a-a_R}(g)-k_a(g)
  = f(a_R,ga)-f(a_R,a)
  =\theta(g)\big(s_i(a_R)w_j(a)-w_i(a)s_j(a)\big)
 \quad(g\in R).
 \tag{5}
$$

For $R\ne U$, the action of $R$ on $X_U$ is free, hence $s_i(a_R)=0$ by cancellation on its two-point orbits. For $R=U$, all nonfixed orbits cancel in $w_i(a_U)$ and $H$-fixed points have weight zero. Thus $s_i(a_U)=w_i(a_U)=\lambda_i(v)$.

The second term on the right of (5) is the restriction of a single character of $J$. The first term is supported on $U$, which is absent for $J<H$. When $J=H$ it takes value $\lambda_i(v)\lambda_j(v)$ at the generator of $U$. A character of $H$ vanishing off $U$ is zero, since $\dim H\ge2$ and that generator is the sum of two vectors outside $U$. The corrections in (5) therefore glue to one character exactly as asserted. This proves the lemma.

## 4. Assembly and exactness

For each selected $H$ and each unordered pair of distinct coordinates choose an ordering $i,j$ and construct $E$ as above. Form the induced group

$$
 \mathcal E=\{F:Q\to E\mid F(ht)=hF(t)\text{ for }h\in H\}
$$

with pointwise multiplication and $(gF)(t)=F(tg)$. It projects onto the analogous induced group $\mathcal B$ for $B$. There is a $Q$-map $B\to\mathcal B$ sending $b$ to $t\mapsto tb$. Let $A$ consist of a single $b\in B$ and, for every pair at every $H$, a function in the corresponding $\mathcal E$ projecting to $t\mapsto tb$. This defines a $Q$-group and a central extension

$$
 1\longrightarrow Z\longrightarrow A\longrightarrow B\longrightarrow 1,
 \qquad Z=\prod_{H,i<j} k[Q/H].
$$

The projection has an equivariant section as sets by taking $F(t)=(tb,0)$ in every factor. Both $Z$ and $B$ are elementary abelian, so $A$ has the asserted class and exponent bounds.

We detail the local conditions in this assembly. For a subgroup $D\le Q$, decompose $Q$ into double cosets $HtD$. The pointed Shapiro correspondence identifies $H^1(D,\mathcal E)$ with the product of $H^1(J,E)$ for $J=D\cap H$, one per representative $t$. It sends a cocycle $c$ to $g\mapsto c(g)(t)$ for $g\in J$. Here we used commutativity of $Q$.

For clarity, on one double coset take representatives $d_x$ of $x\in J\backslash D$ with $d_J=1$. From a $J$-cocycle $\alpha$ obtain $c(g)(td_x)=\alpha(d_xg d_{xg}^{-1})$, extending by $H$-equivariance. The cocycle identity follows by factoring $d_xgg'd_{xgg'}^{-1}$ at $d_{xg}$. Conversely a change by the cochain with values $c(d_x)(t)^{-1}$ at $td_x$ makes the values $c(d_x)(t)$ trivial, after which the cocycle identity forces this formula. A change of $\alpha$ by an element of $E$ is induced by taking that element at every $td_x$. The same description shows that local triviality is equivalent to local triviality of all the components. Indeed on restriction to a cyclic subgroup $R\le D$, evaluation at $td_x$ on $R\cap J$ in the displayed reconstruction is just $\alpha|_{R\cap J}$. Conversely every cyclic subgroup of $J$ can be used as $R$.

It follows that a class $[z]\in\mathcal L(D,B)$ lifts to $\mathcal L(D,A)$ if and only if for each factor and each $t$, the class $[t z|_J]$ lifts to $\mathcal L(J,E)$. Necessity follows by projection. For sufficiency, use the correspondence to lift separately in each induced group and adjust the cocycles by cochains so that their projections are exactly $g\mapsto(t\mapsto t z_g)$, using surjectivity onto $\mathcal B$. They then give an $A$-cocycle. To see that it is locally trivial, on any cyclic subgroup prescribe one witness $b$ for $z$. In each induced group a local witness projects to a witness in $\mathcal B$ differing from $t\mapsto tb$ by a fixed element. The latter difference has a fixed lift by the equivariant section. Multiplying the witness on the left by this lift, with the appropriate inverse, makes the projections agree. Hence the local witnesses assemble in $A$.

Moreover $\mathcal L(D,A)\to\mathcal L(D,B)$ is injective. After adjusting two cocycles to project to the same cocycle, their quotient is a $Z$-cocycle. On a cyclic subgroup one can again align the projections of their witnesses by lifting a fixed difference, this time via the section $B\to A$. The quotient is consequently locally trivial and hence a coboundary, since $Z$ is a permutation module.

Now take $D$ selected and represent its class by $v\in P_0^D$ as in (2). At $J=D\cap H$ the tested class is represented by $tv$. If $J<H$ there is no condition. If $H\le D$ its coordinates are those of $\pi_H(tv)=r_{DH}(\pi_D(v))$. Thus the lifting lemma requires at most one nonzero coordinate at $D$ itself and at every selected subgroup of $D$. The condition at $D$ already implies all the others, because each basis vector maps to a basis vector or to zero. Over $k$ the allowed vectors are exactly zero and the basis vectors. Injectivity and naturality now identify the full diagram with the given pointed sets.

## 5. Fields, curves and the degree bound

We give the arithmetic construction to include characteristic two. For a prescribed finite set of places choose a finite nonempty enlargement $S$ containing all archimedean places and enough places that the ring of $S$-integers has trivial class group. At each step include previous ramified places in $S$. We seek a quadratic extension split at $S$, totally ramified at a single new finite place $v$ and unramified elsewhere, with $v$ split in the previous compositum.

In characteristic different from two choose $v$ by Chebotarev, away from residue characteristic two and split also in the field obtained by adjoining square roots of generators of the finitely generated group of $S$-units. The residue quadratic character of the local units kills all $S$-units. In characteristic two choose $v$ split in the previous compositum. The local units modulo squares have elementary abelian quotients of arbitrarily large rank. Indeed modulo $1+\mathfrak m_v^n$ the principal units have order $q^{n-1}$ and their squares have order $q^{\lfloor(n-1)/2\rfloor}$ by the power series description, where $q$ is the residue cardinality. The residue constants have odd order. Hence there is a nonzero continuous quadratic character of the units killing the finitely many generators of the $S$-units.

Every idèle class has a representative with unit components off $S$ by the choice of the class group. Evaluation at $v$ by this character is well defined since two such representatives differ by an $S$-unit. It is continuous on the open subgroup of idèles with units off $S$, hence defines a continuous character of the idèle class group. Global class field theory gives the required quadratic extension. Total ramification at $v$ gives disjointness from the previous compositum. At every ramified place only one factor contributes, and unramified places have cyclic decomposition groups. Iteration gives $L$.

To ensure that the splitting field is exactly $L$, replace $A$ by
$A'=A\times (k[Q],+)$ with the left regular action on the second factor. This preserves the class and exponent bounds. Cohomology of a direct product is the product of the pointed sets, and the permutation module contributes only the distinguished point to each local kernel by Section 2. The action of $Q$ on $A'$ is faithful, so the kernel of the absolute Galois action is exactly $\operatorname{Gal}(K^{\mathrm{sep}}/L)$.

Let $G$ be the finite étale group scheme defined by $A'$. Use Daniel Bragg, [*Automorphism groups of curves over arbitrary fields*, Theorems 3.1 and 4.1](https://arxiv.org/pdf/2304.02778), to retain freeness in the realization of Theorem 1.2. With $X=\mathbf P^1_K$, Theorem 3.1 gives a smooth curve carrying a free $G$-action and a finite separable $G$-invariant map to $X$. Theorem 4.1 gives a smooth curve $C/K$ of arbitrarily large genus with full automorphism group scheme $G$ and a $G$-equivariant map to the first curve. A geometric stabilizer on $C$ fixes its image, hence is trivial. These curves are proper and geometrically integral by the convention in §1.9, and smooth proper curves are projective. Take genus at least two. Galois descent identifies its forms with $H^1$ of the group scheme, compatibly with extension and completion. Indeed isomorphisms over a separable closure give the cocycles, and the invariant pluricanonical embedding gives effective descent. The isomorphism scheme of a geometric form is a torsor under the finite étale group, so separable isomorphisms suffice. Section 1 gives the asserted companion sets, and triviality after extension to $L$ follows there as well.

For sharpness choose a diagram with at least two elements at the full subset. If a Galois extension containing the top field and splitting the automorphism group scheme had relative degree less than four over that field, its group over the top field would be cyclic. Chebotarev then gives a place with full decomposition group, and the finite cocycle argument of Section 1 forces the companion set there to be a singleton. Since the top field has degree $2^r$, this proves the uniform lower bound. $\square$
