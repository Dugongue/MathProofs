# Undecidability of nonconstant maps from one fixed threefold

## 1. The theorem

There exists a **single** smooth projective geometrically integral threefold $X/\mathbb Q$ with ample canonical bundle, geometric Picard number one and irregularity zero with the following property. Fix the elliptic curve
$$
 E\colon y^2=x^3-x+1,\qquad P=(1,1).
$$
For every computably enumerable set $I\subseteq\mathbb N$ there is a smooth projective surjection $\mathcal Y\to X\times E$ over $\mathbb Q$ with geometrically integral fibres. For the projection $\rho_t:Y_t\to X$ at any parameter $t$ over any characteristic-zero field, the following are equivalent.

1. $t=[n]P$ for some $n\in I$.
2. There is a nonconstant morphism $X\to Y_t$.
3. There is a closed immersion $X\hookrightarrow Y_t$.
4. The map $\rho_t$ admits a section.
5. The variety $X$ is a retract of $Y_t$ by some pair of morphisms.
6. There are morphisms $X\to Y_t\to X$ with dominant composite.

Every nonconstant map $X\to Y_t$ is a section of $\rho_t$ precomposed by an automorphism of $X$. Every $\rho_t$ has a section on a Zariski open neighborhood of any given closed subscheme of dimension at most one, with complement of codimension at least two. If $I$ is nonempty every complex $\rho_t$ also has a smooth section, since the projections are all diffeomorphic over $X$. In particular the complex manifolds $Y_t$ have one diffeomorphism type.

Choosing a computably enumerable complete set, the problem on the sequence $t=[n]P$ is computably enumerable complete for each of the five geometric conditions. In the second and third conditions the projection is entirely forgotten. The complex statements hold for holomorphic maps by projectivity.

The [previous nonconstant-map construction](https://github.com/Dugongue/MathProofs/blob/e966aae6c6ef8e4544cdd0d1228aedc8d04b01b2/ManinGanzProjectiveMorphisms/Nonconstant.md) used a source of large dimension. Here the dimension three results from two constraints. Blowup fibres have dimension at most two. Also each arithmetic gate is represented by a symmetric form with at most two positive and two negative directions. The second fact will give a vanishing theorem on an ample complete intersection. We adapt the two kinds of centres in [the surface retraction paper](https://github.com/Dugongue/MathProofs/blob/08e2e078b73bbf49aa8031c24e472a9dbd68fe8c/ManinGanzMorphismDiagrams/Rigidity.md) to a single elliptic power.

## 2. A threefold with a useful finite cover

We work geometrically over $\mathbb C$ for necessity. The construction and explicit witnesses will be over $\mathbb Q$. The elliptic curve has geometric endomorphism ring $\mathbb Z$ by its nonintegral $j$-invariant $-6912/23$. The point $P$ has infinite order since $[4]P=(3,-5)$ violates Nagell–Lutz.

Let $A=E^{16}$. Let $G=S_5\times S_5$ act on $A$ by integral matrices using a basis of the tensor product of two copies of the rank-four lattice of vectors of coordinate sum zero in $\mathbb Z^5$. This representation is absolutely irreducible. Indeed the usual sum-zero representation is irreducible since a nonzero vector differs from one of its transposes by a nonzero multiple of a coordinate difference, and such differences span under permutations. The tensor product for the direct product is irreducible by the character inner product. There is a unique invariant symmetric form up to scalar by Schur's lemma and existence of the invariant positive definite form.

Every nonidentity element of $G$ has fixed locus of codimension at least four on $A$. No nonidentity permutation acts as a scalar on the sum-zero representation, as is seen on all coordinate differences. Its eigenspaces thus have dimension at most three. In a tensor product with the other four-dimensional factor, the eigenspace for eigenvalue one therefore has dimension at most twelve, by decomposing the other factor into eigenlines. This bounds the dimension of the kernel of the difference from the identity on $A$.

Take a smooth complete intersection $Z\subset A$ of thirteen invariant divisors from the same sufficiently ample system, avoiding these fixed loci. Start with a very ample line, tensor all its translates by the group action to obtain a linearized ample line, then take a sufficiently large power divisible by the group order. The invariant system is basepoint free by taking products of translates of sections nonvanishing at all points of an orbit. Denote the resulting line by $H$. Bertini gives smooth successive intersections. Each fixed locus has dimension at most twelve and is avoided by thirteen general cuts. The system and these open conditions are defined over $\mathbb Q$, so the cuts can be chosen over $\mathbb Q$.

By the Lefschetz hyperplane theorem $Z$ is geometrically connected and $H^i(A,\mathbb Z)\to H^i(Z,\mathbb Z)$ is an isomorphism for $i=1,2$. In particular the Albanese map is the inclusion up to translation, by the integral Hodge structure in degree one. Every morphism $Z\to E$ thus has the form
$$
 c+\lambda z,\qquad c\in E,\quad\lambda\in\mathbb Z^{1\times16},
 \tag{1}
$$
using the inclusion $z\in A$. Likewise the geometric Néron–Severi spaces of $A$ and $Z$ agree by the $(1,1)$ theorem. Restriction also induces an isomorphism on $\operatorname{Pic}^0$.

Using the product principal polarization, $\operatorname{NS}(A)_{\mathbb Q}$ identifies with rational symmetric matrices of size sixteen. The polarization homomorphism of a line bundle is symmetric, with kernel of the assignment precisely $\operatorname{Pic}^0$. Pullback of the origin divisor on $E$ by $\lambda$ has matrix $\lambda^t\lambda$, and these matrices span. See [Milne, *Abelian Varieties*](https://www.jmilne.org/math/CourseNotes/AV.pdf). Ample classes give positive definite matrices, as follows by restricting to all integral slope curves and using rationality to exclude a nonzero nullspace.

Put $X=Z/G$. This is smooth projective and geometrically integral. Its canonical bundle is ample by étale pullback and adjunction. Pullback injects the numerical divisor space into the invariant space, of dimension one by the representation above. Similarly invariant one-forms vanish. Thus $X$ has irregularity zero and geometric Picard number one.

In particular $X$ maps constantly to any abelian variety and to any projective variety of dimension below three. Indeed a nonconstant map would in the latter case pull back an ample line to a nonzero nef class, hence an ample class, with vanishing cube. Every nonconstant endomorphism of $X$ is an automorphism. It is finite surjective by ampleness of the pullback. Ramification gives $K_X=f^*K_X+R$ for $R$ effective. The numerical scaling of $K_X$ is therefore at most one and its cube equals the positive integral degree of $f$, giving degree one.

## 3. Two facts about the complete intersection

**Elliptic fibres.** Every nonzero primitive integral row $\lambda$ gives a surjective morphism $Z\to E$ with integral fibres. For two rationally independent integral rows the map to $E^2$ is surjective and all its fibres have dimension one.

For the first assertion the map is nonconstant by (1) and the Albanese isomorphism. A primitive fibre in $A$ is a translate of an elliptic power $E^{15}$, by completion to a unimodular basis. The fibre on $Z$ is a surface cut out there by thirteen ample divisors of class $H$, a complete intersection because it has the expected dimension. It is connected. Indeed the Koszul resolution gives only constants in degree zero, since each negative ample term has cohomology only in degree fifteen by Serre duality and Kodaira vanishing.

For integral fibres it suffices to check isolated singularities. The conormal bundle of $Z$ in $A$ is $(H^{-1}|_Z)^{\oplus 13}$ inside the trivial cotangent bundle restricted from $A$. Its bundle of one-dimensional subspaces is $Z\times\mathbb P^{12}$. The resulting map
$$
 Z\times\mathbb P^{12}\longrightarrow\mathbb P^{15}
$$
to the projective space of invariant differentials pulls back the hyperplane line to $H|_Z\boxtimes\mathcal O(1)$, which is ample. The map is therefore finite. For any nonzero invariant differential the locus on $Z$ where its restriction vanishes is finite. This proves the assertion about isolated singularities. By Serre's criterion the complete intersection fibre is normal, hence integral by connectedness.

For the pair of independent rows the locus of rank less than two is contained in the projection of the inverse image of the projective line spanned by their two differentials. It thus has dimension at most one. The map is dominant and proper and is therefore surjective. No fibre can have a component of dimension at least two, since that component would be contained in the rank-drop locus. Dimension gives the lower bound one on each component. This proves the second assertion. In particular any two primitive fibres in independent directions meet. A nonprimitive nonzero row gives a finite disjoint union of primitive fibres over each point, by étaleness of nonzero elliptic multiplication.

**Vanishing.** Let $N$ be a line bundle on $A$ whose symmetric matrix has at most two positive eigenvalues and at least one negative eigenvalue. Then
$$
 H^0(Z,N|_Z)=0. \tag{2}
$$
For clarity, a line bundle on $A$ whose matrix has $b$ negative eigenvalues has no cohomology below degree $b$. Diagonalize the rational symmetric matrix by rational congruence and clear denominators to obtain an integral matrix of nonzero determinant. Its isogeny pulls the line back to an exterior product of lines on $E$, since the matrix is now diagonal and $\operatorname{Pic}^0$ also splits. Each negative-degree factor has no sections. Künneth gives the vanishing after pullback, and the original cohomology injects there by trace.

The hypothesis gives $H^0(A,N)=0$. For each $1\le j\le13$, the matrix of $N\otimes H^{-j}$ is strictly negative on a subspace of dimension at least fourteen. Hence $H^j(A,N\otimes H^{-j})=0$. These are precisely the groups on the total-degree-zero diagonal of the Koszul resolution spectral sequence for $N|_Z$. This proves (2).

In particular suppose $T$ has matrix $S$ with at most two positive and at most two negative eigenvalues. Let $U$ be a primitive fibre on $Z$ in direction $\lambda$ such that $\lambda^t$ lies outside the image of $S$. Then
$$
 H^0(Z,T^{\pm1}|_Z\otimes\mathcal O_Z(-U))=0 . \tag{3}
$$
Indeed $U$ is cut by an ambient fibre with matrix $\lambda^t\lambda$. Each matrix $\pm S-\lambda^t\lambda$ still has at most two positive directions and is strictly negative on a vector in $\ker S$ where $\lambda$ is nonzero. Apply (2). Consequently no effective divisor in either line class can contain $U$.

## 4. Five copies of a line test

Write $p_1,\ldots,p_{16}:Z\to E$ for the coordinates inherited from $A$. Start over a base
$$
 D=Z\times E^m
$$
with any additional parameter space allowed. For a line bundle $T$ on $D$ we will test triviality after restriction to a graph $b:Z\to D$ over $Z$ at a fixed parameter. Assume that on every such graph $b^*T$ is the restriction from $A$ of a line with at most two positive and at most two negative eigenvalues. This assumption will follow from the arithmetic construction.

For $k=1,\ldots,5$ take a separate copy of $\mathbb P_D(\mathcal O\oplus T)$ in quotient convention, with its own auxiliary factors $E_u\times E_v$. Denote its two canonical quotient sections by $s_0,s_1$ and its projective coordinate by $y$. Within copy $k$, put $i_0=2k-1$, $i_1=2k$. For each $\delta\in\{0,1\}$ take two centres
$$
\begin{array}{ll}
 y=s_\delta, & [2]u=p_{i_\delta},\\
 y=s_\delta, & [2]u=p_{i_\delta}+P,\quad [2]v=p_{11}.
\end{array}
\tag{4}
$$
Blow up their union in that copy. The four centres are disjoint since the two sections are disjoint and $P$ is nonzero. They are smooth over $D$ of relative codimensions two and three since multiplication by two is étale. Take the fibre product of the five resulting spaces over $D$. Further tests use independent copies, again combined by fibre product over $D$. This construction is smooth projective over $D$ with geometrically integral fibres. Indeed étale locally the blowups are relative blowups of coordinate subspaces, and each geometric fibre in one copy is the blowup of a smooth integral variety along the indicated disjoint centres. The product statement follows.

**Claim.** A graph $b$ lifts to these five spaces simultaneously if and only if $b^*T$ is trivial. Triviality suffices by using the quotient $(1,1)$ in a trivialization and $u=v=0$. This misses every centre. Triviality detected geometrically suffices over the original field by base change on global sections of a geometrically trivial line on a proper geometrically integral variety.

For necessity work geometrically. In a fixed copy, write $u,v$ also for the two auxiliary maps on the graph after blowdown. By (1) their slope rows are integral, say $\alpha,\beta$. The three rows
$$
 \lambda_\delta=2\alpha-e_{i_\delta}^t\quad(\delta=0,1),\qquad
 \mu=2\beta-e_{11}^t
$$
are independent modulo two and thus over $\mathbb Q$. We use $e_i^t$ for the standard row indexed by $i$. In particular no graph lies entirely in a centre. For a lift the scheme-theoretic inverse image of every centre is either empty or an effective Cartier divisor. Indeed its ideal becomes invertible on the [blowup](https://stacks.math.columbia.edu/tag/01OF), and the resulting local equation is nonzero on the integral graph.

If the row is identically one of the canonical sections, its preimage of the corresponding second centre in (4) is a nonempty curve by the two-row assertion of §3 applied to $\lambda_\delta,\mu$. Such a preimage cannot be Cartier on the threefold. Thus the two coincidence loci $D_0,D_1$ with the canonical sections are disjoint effective Cartier divisors, either possibly empty. They are the zero divisors of the two component maps of the quotient
$$
 \mathcal O\oplus b^*T\longrightarrow M
$$
in opposite order.

If $D_\delta$ is nonempty, it contains a primitive fibre in direction $\lambda_\delta$ after dividing this row by its positive content. To see this, let $F$ be the inverse image of $[2]u=p_{i_\delta}$ on $Z$, a nonempty disjoint union of integral primitive fibres. If $D_\delta$ meets $F$, the inverse image of the first centre is their intersection and must be Cartier. Its support therefore contains an entire component of $F$, as required. If $D_\delta$ misses $F$, each irreducible component of $D_\delta$ maps to a point under the primitive elliptic projection, since its image is closed and misses a point. It then equals a primitive fibre by integrality and dimension. In either case containment of the reduced fibre also gives containment as a subdivisor on smooth $Z$.

The directions for the two sections are independent. Hence they cannot both give nonempty coincidence divisors, since their primitive fibres would meet. If both are empty both line components are isomorphisms, giving triviality of $b^*T$. Otherwise the nowhere-zero component trivializes either $M$ or $M\otimes b^*T^{-1}$. The nonempty divisor therefore has line class $(b^*T)^{\pm1}$.

Now suppose $b^*T$ nontrivial. Each of the five copies supplies such a divisor and a primitive fibre contained in it. The five primitive rows are independent modulo two, since each has its single odd coordinate in its own disjoint pair of indices and the content divided out was odd. They are thus independent over $\mathbb Q$. The ambient matrix $S$ of $b^*T$ has rank at most four by the signature assumption. Some primitive row therefore has transpose outside $\operatorname{im}S$, contradicting (3). This proves the claim.

## 5. Arithmetic on the cover

Fix a computably enumerable $I$. By [Davis–Putnam–Robinson–Matiyasevich](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) choose an integral homogeneous system $Q_j(x)=0$ of quadratic gates whose solutions with $x_0=1$ project onto $I$ in coordinate $x_d$. Use sums of four squares for nonnegativity, including on the distinguished input, and introduce separate variables for elementary arithmetic operations. Every gate can be written in one of the two forms
$$
 x_0\ell(x),\qquad x_a x_b-x_0x_c
$$
with $\ell$ an integral linear form. Indeed the first handles sums, constants and equalities, and the second handles products. In particular each gate is a sum of at most two products of linear forms.

Use one elliptic coordinate $q_a$ per variable on $D=Z\times E^m$, except $q_0=p_{16}$, with $m$ the number of remaining variables. Let $L=\mathcal O_E([0])$ and $\xi_t=\mathcal O_E([t]-[0])$. To each quadratic $Q$ assign the line $J(Q)$ by multiplicative extension of
$$
 x_a^2\mapsto(q_a^*L)^2,\qquad
 x_a x_b\mapsto(q_a+q_b)^*L\otimes(q_a^*L)^{-1}\otimes(q_b^*L)^{-1}
 \quad (a\ne b).
$$
Also take the single varying line
$$
 q_d^*\xi_P\otimes q_0^*\xi_{-t}. \tag{5}
$$
It varies algebraically on the parameter copy of $E$ by the Poincaré line.

On any graph over $Z$, let $\lambda_a$ be the slope row of its $a$th map to $E$ by (1), with $\lambda_0=e_{16}^t$. The matrix of the pullback of $J(Q)$ has quadratic form
$$
 v\longmapsto 2Q\big((\lambda_a v)_a\big)
$$
by the matrix formula in §2. This is a sum of at most two products of linear forms. Each product has at most one positive and one negative direction, as seen by writing it as a difference of squares. Thus the matrix has at most two positive and two negative eigenvalues. The line (5) has zero matrix. All lines therefore meet the hypothesis of §4, regardless of the unknown translations.

Apply the tests of §4 and forget the $m$ variable coordinates to obtain a smooth projective surjection
$$
 W\longrightarrow Z\times E
$$
with geometrically integral fibres. Indeed the projection forgetting the coordinates has these same properties, and the preimage of each of its geometric fibres is smooth with connected fibres over a connected smooth base, hence geometrically integral.

A section at $t$ supplies a graph on which all the tested lines are trivial. Hence the quadratic forms vanish by the Néron–Severi restriction isomorphism. Evaluate at $v=e_{16}$. The integers $x_a=\lambda_a e_{16}$ solve all the gates with $x_0=1$. Triviality of (5) gives $[x_d]P=t$, since restriction on $\operatorname{Pic}^0$ is injective and the sixteenth component of the pullback class is $[x_d]P-t$. Thus $t=[n]P$ with $n\in I$.

Conversely, take any integral solution giving $n$ and use $q_a=[x_a]p_{16}$, with zero translations. Symmetry gives $[x]^*L\simeq L^{x^2}$ and duality gives $[x]^*\xi_P\simeq\xi_{[x]P}$. Hence every gate line pulls back to $p_{16}^*L^{2Q_j(x)}$, trivial, and (5) is trivial at $[n]P$. The explicit lift in §4 gives a section over $\mathbb Q$.

## 6. Descent and arbitrary morphisms

Let $\pi:Z\to X$ denote the finite étale quotient. Over $Z\times E$ take the fibre product of the pullbacks of $W$ along all $(g,\mathrm{id}_E)$, $g\in G$. At $(z,t)$ its fibre is the product of the spaces $W_{gz,t}$. The action taking $z$ to $hz$ reindexes the tuple by taking the old component $gh$ as the new component $g$. Quotient by this free action to obtain
$$
 \mathcal Y\longrightarrow X\times E.
$$
The product is projective, and the quotient is projective by finite group descent, for example using the tensor product of translates of an ample line. After étale base change it is the displayed product, so smoothness, surjectivity and geometric integrality of fibres hold.

Sections of $\rho_t$ are in bijection with sections of $W_t\to Z$. Indeed a section $\sigma$ of the latter gives the equivariant tuple $(\sigma(gz))_g$, and any equivariant tuple is determined in this way by its identity component. The argument works over the field of definition. It works also for rational sections by intersecting the finitely many translates of a dense open. To get a rational section on $Z$, take constant variable coordinates and trivialize all row lines at the generic point. Then the quotient $(1,1)$ in these frames misses the centres. Here and below a rational section means a section defined on a dense open, with no assertion of global regularity.

In fact let $D_0\subset X$ be any closed subscheme of dimension at most one. On $Z$ set the variable coordinates and the auxiliary $v$ coordinates to constants. Choose the constants $u$ in the respective copies so that none of the equations on $u$ in (4) holds identically along any curve component of $\pi^{-1}(D_0)$. This excludes only finitely many choices, and $E(\mathbb Q)$ is infinite. Thus the corresponding surfaces meet $\pi^{-1}(D_0)$ in just a finite set. For each row on $Z$ use a pair of sections of $M$ and $M\otimes T^{-1}$, with $M$ sufficiently ample and $T$ the resulting row line. Both bundles are globally generated. General sections have no common zeros outside a set of dimension at most one, by incidence dimension, and each is nonzero at all the finitely many points just specified. Also each section vanishes on no whole component of the corresponding surfaces, again by global generation. These choices are nonempty open conditions over the infinite ground field. The row quotient is defined off the common zeros and misses its blowup centres off a further set of dimension at most one. All deleted sets avoid $\pi^{-1}(D_0)$. Intersect the resulting open with its translates and descend as above. This yields a section on a neighborhood of $D_0$ with complement of codimension at least two. It restricts to compatible sections on all infinitesimal thickenings of $D_0$.

Every map from $X$ to a geometric fibre of $\rho_t$ is constant. It suffices to work with one factor $W_{gz,t}$ after choosing a lift of the geometric base point. Project first to the variable coordinates in $E^m$ and all auxiliary elliptic coordinates. These maps are constant by irregularity zero. After blowdown each row is therefore a map to a fixed projective line, again constant by §2. Over the resulting point of each unmodified copy the blowup fibre is a point, a projective line or a projective plane by disjointness and the codimensions in (4). The map to each is constant by §2, proving the claim for the whole product.

It follows that any nonconstant $f:X\to Y_t$ makes $\rho_t f$ a nonconstant endomorphism of $X$, hence an automorphism. Then $f(\rho_t f)^{-1}$ is a section and $f$ is a closed immersion since a section of a separated map is a closed immersion. Conversely a section gives a closed immersion, retraction and dominant composite. Either a retraction or a dominant composite requires a nonconstant forward map. This proves all the equivalences.

For necessity over any characteristic-zero field one descends the input and maps to a finitely generated subfield and embeds that subfield in $\mathbb C$. The resulting point equality $t=[n]P$ descends, and so do the properties of being an automorphism and a closed immersion. The positive witnesses are already over $\mathbb Q$. Finally the proper smooth complex family over $X\times E$ gives diffeomorphisms between the projections over $X$ by horizontal transport along a path in $E$ holding the $X$ coordinate fixed. Compactness ensures transport along the whole path. This proves the remaining promises.

The source threefold and elliptic parameter curve are independent of the chosen computably enumerable set. The target dimension is large and the construction does not address dominance between varieties of equal dimension. The argument above uses the threefold dimension both in (2) and in excluding maps into projective planes.

## 7. A shorter construction with one copy per line

The intersecting centres from [the companion paper on retract surfaces, §2](Surface.md) give a second proof. This version needs no signature bound on the line being tested, and no application of (2) or (3). It also describes the lifts of a fixed graph exactly.

For each line $T$ on $D$ take one projective row with auxiliary coordinates $u,v$ as in §4. For each of its two canonical sections $s$ take
$$
 A_s=\{y=s,\ [2]u=p_1\},\qquad B_s=\{y=s,\ [2]v=p_2\}.
$$
Blow up $A_s\cap B_s$ first, then the strict transforms of $A_s$ and $B_s$. Distinct sections involve disjoint operations. Étale locally the ideals at the intersection are $(a,b)$ and $(a,c)$ in smooth relative coordinates $a,b,c$. In the blowup of the origin the two strict transforms are smooth and disjoint. The pullbacks of the two ideals are the exceptional ideal times the respective strict transform ideals, as verified on the three coordinate charts. Thus the final space maps to both individual blowups. All modifications and centres are smooth over the base in the sense of §4, with geometrically integral modified fibres.

On a lifted graph, the equations in $u,v$ define unions of primitive fibres in independent directions, since their slope rows reduce to distinct basis vectors modulo two. By §3 the preimage of the intersection centre has dimension at most one and hence is empty by the Cartier condition. The preimage of $A_s$ must likewise be empty. Otherwise it contains a whole primitive fibre by the Cartier condition, and that fibre meets the equation in $v$, contradicting avoidance of the intersection centre. The same argument applies to $B_s$.

Therefore coincidence with $s$ cannot hold identically. Any nonempty coincidence divisor would miss both equations. Each of its irreducible components would project to a point in both elliptic directions by properness, placing a surface in a fibre of dimension one, impossible. Thus both canonical sections are avoided everywhere. Conversely avoiding them suffices for a unique lift. For a fixed graph realizing $b^*T\simeq\mathcal O$, the choices consist of arbitrary $u,v$ and a trivialization of $b^*T$, given by the ratio of the two nowhere-zero quotient components. If $b^*T$ is nontrivial there is no lift.

Using these rows in §§5–6 gives the same theorem. Once the variables and auxiliary coordinates are constant on a map from $X$ to a geometric fibre, the projective coordinates after blowdown are again constant. The inverse image of a fixed point in each modified row is a proper closed subset of the corresponding integral three-dimensional row over a point of $D$. It therefore has dimension at most two, which suffices for constancy. For the neighborhood assertion choose both $u$ and $v$ generically so that neither equation contains a given curve component. The rest of that argument is unchanged.
