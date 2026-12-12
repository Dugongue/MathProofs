# A single surface testing all computably enumerable relations by nonconstant maps

## 1. Statement

There is one smooth projective geometrically integral **surface** $S/\mathbb Q$ with ample canonical class, geometric Picard number one and irregularity zero, independent of every choice below. Take
$$
 E\colon y^2=x^3-x+1,\qquad P=(1,1).
$$

**Theorem.** For every $k\ge1$ and every computably enumerable $R\subseteq\mathbb N^k$, there is a smooth projective surjection $\mathcal Y\to S\times E^k$ over $\mathbb Q$ with geometrically integral fibres. Write $\rho_z:Y_z\to S$ at a parameter $z\in E^k$. Over every characteristic-zero field, for every parameter over that field, the following are equivalent.

1. $z=([n_1]P,\ldots,[n_k]P)$ with $(n_1,\ldots,n_k)\in R$.
2. There exists any nonconstant morphism $S\to Y_z$.
3. There is a closed immersion $S\hookrightarrow Y_z$.
4. There is a section of $\rho_z$.
5. There is a pair of morphisms exhibiting $S$ as a retract of $Y_z$.
6. There are morphisms $S\to Y_z\to S$ with dominant composite.

Every nonconstant map in item 2 is a closed immersion and becomes a section after precomposition by an automorphism of $S$. In particular neither the projection nor the desired image dimension needs to be specified in the nonconstant-map problem. The complex assertions hold for holomorphic maps.

The targets are mutually birational over a common field and are diffeomorphic over $S$ over the complex numbers. If $R$ is nonempty then every complex projection admits a smooth section. Every proper closed subscheme of $S$ has a Zariski neighborhood with finite complement on which an algebraic section exists, on every input. This is sharp for the section problem under the promise of a rational section, since on a smooth projective curve properness extends any such section.

For example, take $k=2$ and the universal enumeration $R=\{(e,n):n\in W_e\}$ of computably enumerable subsets of $\mathbb N$. One surface and one family now suffice for every such set, by fixing the first parameter. Necessity is geometric and sufficiency on the indicated orbit is over $\mathbb Q$. The fixed surface is obtained by existence and specialization arguments. No explicit small equations for it or uniform search algorithm for the required specialization are claimed. For the decision reduction the finite rational data can be fixed once and evaluating the family at multiples of $P$ is effective.

We use [the threefold construction](Maps.md) and [intersecting blowup centres](Surface.md). Two extra issues in dimension two are controlling all elliptic directions at once and preventing a map from the surface into a projective plane appearing over a blowup centre.

## 2. A uniform surface cut

Use $A=E^{16}$, $Z\subset A$, $G=S_5\times S_5$ and $\pi:Z\to X=Z/G$ from §§2–3 of [the threefold paper](Maps.md). Thus $Z$ is a smooth complete intersection of thirteen invariant divisors of the same ample class. The quotient map is finite étale, $X$ has Picard number one and irregularity zero, and $K_X$ is ample. For any two-plane $\Pi$ in the sixteen-dimensional space of invariant differentials on $A$, the locus $B_\Pi\subset Z$ where $\Pi$ has rank below two on the tangent space has dimension at most one. Indeed it is the projection of the inverse image of $\mathbb P(\Pi)$ under the finite map from the projectivized conormal bundle of $Z$. This statement applies even to planes which do not come from elliptic maps.

**Lemma.** For a sufficiently high power $H^m$ of a very ample line on $X$, a nonempty Zariski open of smooth members $S\in|H^m|$ has the following property. Put $D=\pi^{-1}S$. For **every** pair of independent integral rows $\lambda,\mu$ the map
$$
 D\longrightarrow E^2,\qquad z\longmapsto(\lambda z,\mu z)
$$
is finite surjective.

**Proof.** Work over the algebraic closure. We exclude all contracted curves with two incidence estimates over the Grassmannian of two-planes, of dimension $2(16-2)=28$. Write $N=\dim |H^m|$ and take $m\ge32$.

First exclude every $S$ such that $D$ contains a curve in some $B_\Pi$. For fixed $\Pi$ the only possibilities are the finitely many curve components. Containing one of them imposes at least $m+1$ independent linear conditions. Its image under the finite map $\pi$ is a curve, so choose two sections of $H$ whose ratio is nonconstant on that image. Their degree-$m$ monomials restrict independently. The incidence $\dim(D\cap B_\Pi)\ge1$ is closed by properness and upper semicontinuity of fibre dimension, with dimension at most $N-(m+1)+28<N$. Its projection misses a nonempty open.

On the open of pairs $(z,\Pi)$ of rank two, the common kernel in $T_z Z$ is a line. Locally choose an algebraic generator $v$ of this line field, differentiating in the $Z$ variable with $\Pi$ fixed. In a local frame write $s$ for the pullback of a section of $H^m$. Consider the conditions
$$
 s(z)=vs(z)=\cdots=v^{32}s(z)=0 .
$$
The simultaneous vanishing is independent of both choices by the product rule. At fixed $(z,\Pi)$ these are 33 independent linear conditions. Choose sections $a,b$ of $H$ with $a(\pi z)\ne0$, $b(\pi z)=0$ and $v(\pi^*b)(z)\ne0$ in a local frame, using very ampleness and étaleness. On $a^{m-i}b^i$, $0\le i\le32$, the derivative matrix is triangular with nonzero diagonal, including a factor $i!$. The pair space has dimension at most $3+28=31$, so even the closure of the projection of this incidence has dimension at most $N-33+31<N$.

Both exclusions are defined over $\mathbb Q$ and compatible with the Bertini open for smoothness. For an actual elliptic pair, a contracted curve not contained in its rank-drop locus would meet the rank-two open. There the fibre on $Z$ is a smooth curve with tangent line generated by $v$. Vanishing of $s$ on the curve implies vanishing of all its derivatives along $v$ there, excluded by the second incidence. The first excluded the remaining case. Thus no fibre on $D$ contains a curve. Proper quasi-finiteness gives finiteness and the image has dimension two, proving surjectivity. $\square$

## 3. Simultaneous Picard rank one over the rationals

Increase $m$ if needed. For a very general complex $S$ the map $\operatorname{Pic}X\to\operatorname{Pic}S$ is an isomorphism by [Brevik–Nollet, *Moishezon's theorem and degeneration*](https://faculty.tcu.edu/snollet/research/Moishezon.pdf). Here $H^m$ is the tensor product of two very ample lines and $H^0(X,K_X\otimes H^m)$ is nonzero for large $m$. Thus the geometric generic Picard number in the open of §2 is one, using injectivity of Néron–Severi specialization up to torsion and the ample class.

Apply [Maulik–Poonen, Theorem 8.3 and Definition 8.1](https://arxiv.org/pdf/0907.4781#page=19) to the universal smooth projective surface over this open in the parameter projective space over $\mathbb Q$. Its jumping closed points are sparse. More explicitly there is an irreducible generically finite dominant cover such that over each jumping point the fibre is empty or has more than one closed point. Shrink the base to make the cover finite étale and surjective. Hilbert irreducibility over $\mathbb Q$ gives a rational parameter there with irreducible fibre. It cannot be a jumping point. Fix such an $S$.

The geometric Picard number of $S$ is therefore one. Adjunction gives ample $K_S$. Weak Lefschetz gives irregularity zero. As in the threefold paper this implies that every map from $S$ to a curve or an abelian variety is constant, and each nonconstant self-map is an automorphism, by the ramification formula. In particular a map from $S$ into a variety admitting a map to a curve with fibres of dimension at most one is constant.

The pullback $D$ is a smooth connected ample divisor on $Z$. By integral weak Lefschetz on $A,Z,D$, the inclusion $D\to A$ induces an isomorphism on Albanese varieties and restriction is an isomorphism on $\operatorname{Pic}^0$. Here one may use the integral first homology isomorphisms together with the Hodge structures. Restriction on rational degree-two cohomology is injective and therefore so is restriction on rational Néron–Severi spaces. We do not require surjectivity in degree two on this cover. Every morphism $D\to E$ is a translation of an integral row on $E^{16}$ restricted to $D$.

## 4. Triviality of a line bundle on the cover

Let $p_i$ be the coordinate maps from $D$ to $E$. Over $D$ times a product of elliptic variables and parameters take a line bundle $T$. For each tested line use a separate projective row $\mathbb P(\mathcal O\oplus T)$ in quotient convention, with coordinate $y$ and auxiliary elliptic variables $u,v$. For each of the two canonical sections $s$ form the centres
$$
 A_s=\{y=s,\ [2]u=p_1\},\qquad B_s=\{y=s,\ [2]v=p_2\}.
$$

Blow up the intersection first, then the disjoint strict transforms. The two canonical sections give disjoint operations. Each modified row is smooth projective with integral geometric fibres over the base before adjoining the auxiliary variables, by the local coordinate calculation in [the retract surface paper](Surface.md). In relative étale coordinates at the intersection the ideals are $(a,b)$ and $(a,c)$. Their pullbacks under the first blowup are the exceptional ideal times the respective strict transform ideals. Consequently the final space maps to both separate blowups.

A graph from $D$ to the base at a fixed parameter lifts to the modified row exactly when $T$ pulls back trivially. The quotient $(1,1)$ in a trivialization always works. Conversely, on a lifted graph the two elliptic differences $[2]u-p_1$ and $[2]v-p_2$ have independent rows, since they are independent modulo two. Together they give a finite surjection onto $E^2$ by §2, including the translations. The inverse image of the intersection centre is contained in a finite set. It must be empty since a lift requires a Cartier inverse image when the graph is not contained in the centre.

Similarly a nonempty inverse image of $A_s$ would contain a curve, by the Cartier condition for its separate blowup. The curve lies over zero in the first elliptic difference. Finiteness makes it surject onto the second elliptic factor, contradicting avoidance of the intersection. The same argument excludes $B_s$. Thus coincidence with $s$ cannot hold everywhere. If it occurred at all it would give a divisor avoiding both zero slices. Each irreducible curve in that divisor would map constantly to both elliptic factors by properness, again impossible. The row therefore avoids both canonical sections, so both quotient components are nowhere zero. This trivializes the pulled-back line. As usual geometric triviality of a line bundle on a proper geometrically integral variety descends by base change of sections.

**The exceptional fibre.** Over a specified point of the original row the inverse image is a point, a projective line, or the blowup of a projective plane in two distinct points. For the last case the first blowup has exceptional plane of directions $[a:b:c]$. The strict transforms of the two axes meet it transversely at two distinct points. The next blowups restrict to the blowups at these points, as one also sees in the $b$ and $c$ charts. No extra surface component appears since neither axis is contained in the plane. Projection from one of the points resolves to a morphism to $\mathbb P^1$ with fibres of dimension one, even after the second point is blown up. Hence all these inverse images admit only constant maps from $S$.

## 5. Encoding and descent

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf) with four squares for nonnegativity and sum and product variables to obtain homogeneous quadratics $Q$ with $x_0=1$ imposed separately. The possible integer tuples at distinguished slots $d_1,\ldots,d_k$ are exactly $R$. Use $q_0=p_{16}$ and other elliptic variables $q_i$ over $D$. Put $L=\mathcal O_E([0])$ and $\xi_t=\mathcal O_E([t]-[0])$. For each quadratic test the line $J(Q)$ given multiplicatively by
$$
 x_i^2\mapsto (q_i^*L)^2,\qquad
 x_ix_j\mapsto(q_i+q_j)^*L\otimes(q_i^*L)^{-1}\otimes(q_j^*L)^{-1}
 \quad(i\ne j).
$$
Also test each $q_{d_i}^*\xi_P\otimes q_0^*\xi_{-z_i}$, using the Poincaré bundle in families. Take the fibre product of the modified rows with independent auxiliary variables, and forget all the free coordinates, obtaining $W\to D\times E^k$ smooth projective with geometrically integral fibres.

By §4 a section supplies a simultaneous trivialization on a graph. With slope rows $\lambda_i$ for its variables, including $\lambda_0=e_{16}^t$, the ambient quadratic form of $J(Q)$ on the graph is $v\mapsto 2Q((\lambda_i v)_i)$ as in [the threefold paper, §5](Maps.md). Translations do not affect it. It vanishes by injectivity of restriction on Néron–Severi spaces. Evaluate at $v=e_{16}$. The integers $x_i=\lambda_i e_{16}$ satisfy the quadratics and $x_0=1$. The degree-zero tests on component sixteen give $[x_{d_i}]P=z_i$ by injectivity on $\operatorname{Pic}^0$. Conversely an integer solution gives $q_i=[x_i]p_{16}$. By symmetry of $L$ and duality these lines all pull back trivially, and §4 supplies the section over $\mathbb Q$.

Descend by taking the product over $D\times E^k$ of all the translates of $W$ by $G$, then quotienting by the free action permuting the factors as in [the threefold paper, §6](Maps.md). This gives the claimed $\mathcal Y$ over $S\times E^k$. After the finite étale base change it is the product, so the geometric properties follow, with projectivity also given by descent of the tensor product of translates of an ample line. A section of $W_z$ gives the equivariant tuple of its values on the translates, and the identity component recovers it. Thus sections are equivalent in both constructions.

Every map from $S$ into a fixed geometric fibre of $\rho_z$ is constant. After choosing a lift of that base point, project to each factor and blow down. All elliptic coordinates are constant by irregularity zero, and the projective row coordinates are now maps to fixed projective lines, hence constant too. The exceptional fibre calculation in §4 finishes the argument. Consequently for any nonconstant $j:S\to Y_z$ the composite $\rho_z j$ is a nonconstant self-map, hence an automorphism. Then $j(\rho_z j)^{-1}$ is a section. A section is a closed immersion and gives a retraction, proving all implications. The geometric arguments apply over any characteristic-zero field by descent of finite data to finitely generated subfields, embedding in $\mathbb C$, and checking isomorphisms after extension of scalars. The positive orbit witnesses are rational.

## 6. Uniform promises

Before descent all modified rows are birational to projective bundles with their auxiliary elliptic coordinates. For any two parameters these projective bundles trivialize on a common dense open of the base including the variable coordinates. Taking products of all translates of the resulting birational maps gives an equivariant birational identification and hence the claim after descent. Proper smooth transport along complex parameter paths, keeping the point of $S$ fixed, gives diffeomorphisms over $S$. Any one section gives a smooth section for every parameter.

For a proper closed subscheme of $S$ let $K$ be its inverse image in $D$. Take the free coordinates constant. In each row choose constant $u,v$ so that neither zero slice of the elliptic differences contains a curve component of $K$. Only finitely many choices are excluded and $E$ has infinitely many rational points. The union of these slices meets $K$ in a finite set. Use a sufficiently ample quotient line on $D$ so that both coefficient lines of the two quotient components are globally generated. General sections of these lines are nonvanishing at the specified finite set, have no curve of common zeros, and neither vanishes identically on any component of its designated slices. Indeed each nonvanishing condition excludes a proper linear subspace and the common-zero condition follows by incidence dimension, with two independent linear conditions at each point on a surface. These nonempty open choices are available over the given infinite field. Deleting the finitely many common zeros and the finitely many incidences with the centres gives a section on an open containing $K$. Intersect over the finitely many rows and group translates, then descend the equivariant tuple. The complement remains finite, proving the promised neighborhood statement, including compatibility on all infinitesimal thickenings.

The target dimensions in this construction are large. The fixed surface result makes no assertion about deciding dominance between smooth projective varieties of equal dimension.

## 7. The dimensions of all components of a smooth Hom scheme

One can also prescribe the size of the spaces of nonconstant maps. The following result concerns **every** connected component of a single scheme, without any selection by a property of its points.

**Theorem.** For any computably enumerable $I\subseteq\mathbb N$ there are a smooth projective geometrically integral variety $Y/\mathbb Q$ and an integer $d>\dim Y$ such that $\operatorname{Hom}(S_{\mathbb C},Y_{\mathbb C})$ is smooth and the set of its connected component dimensions is exactly
$$
 \{\dim Y\}\ \cup\ \{d+n:n\in I\}.
$$
The component of dimension $\dim Y$ consists of constants. Every other point is a closed immersion. Thus membership among the dimensions of connected components of **one fixed smooth Hom scheme** can be computably enumerable complete. The scheme is locally of finite type. No assertion of finite type for the whole scheme is intended.

We specify a harmless choice in §2 once for all. Take $H$ on $X$ to descend from a high power of the invariant linearized ample line defining $Z$ in $A$, restricted to $Z$. This is possible by the free action and ampleness under finite pullback. Write $p=p_{16}:D\to E$. Then
$$
 p_*\mathcal O_D=\mathcal O_E .
$$
Indeed on each ambient coordinate fibre $E^{15}$ the first thirteen cuts and the further divisor defining $D$ give a curve of the expected dimension, by finiteness for the pair $(p_1,p)$. The further section extends to the ambient $A$ for large $m$ by Serre vanishing for the ideal of $Z$. Thus on $E^{15}$ these are fourteen ample equations forming a complete intersection. The Koszul resolution gives only constant global functions, since negative ample terms have cohomology only in degree fifteen. Equivalently the generic fibre has only constant functions and the Stein factor is finite birational over the normal curve $E$.

For the algebraic construction make the following changes in §5 and use no parameter. Use quadratic equations selecting $n\in I$ with extra variables $h\ge0$ and $\epsilon\in\{0,1\}$ such that $n=2h+1-\epsilon$. For **each** variable $x_i$ of this system append an equation $x_i^2=x_0 x_i'$ with a fresh slot $x_i'$. On any solution by slope rows the quadratic identity
$$
 (\lambda_i v)^2=v_{16}(\lambda_i'v)
$$
forces $\lambda_i=x_i e_{16}^t$ and $\lambda_i'=x_i^2 e_{16}^t$ by restriction to $v_{16}=0$ and cancellation. Thus every ordinary coordinate has the form $c_i+[x_i]p$, also for the new slots. Write $N$ for their total number excluding $x_0$ and $q$ for the resulting number of equations.

As in [the retract surface construction, §§3–5](Surface.md), replace the test of each quadratic by two tests with one fresh elliptic coordinate $w$ per equation, using lines
$$
 (w^*L)^2,\qquad J(Q)\otimes(w+p)^*L\otimes(w^*L)^{-1}\otimes(p^*L)^{-1}.
$$
The first forces $w$ constant. The second still forces the same numerical quadratic identity. Once the ordinary slopes have the displayed form and solve the system, the class of $J(Q)$ is $p^*\xi_\delta$ for an integral linear combination $\delta$ of the translations, by the elliptic translation formula. The correction terms contribute $p^*\xi_{-w}$. The unique correction is $w=\delta$ by injectivity of $p^*$ on degree-zero classes. The ordinary translations are entirely free.

Add two more rows in which the blowups of §4 are performed only for the quotient onto $\mathcal O$. The proof for this one forbidden section still applies. Avoiding it means precisely that the component from $T$ is an isomorphism onto the quotient line. Thus choices of the row are arbitrary sections of the pulled-back line $T$. Write $q_h,q_\epsilon$ for the two indicated coordinates and take these lines to be
$$
 (q_h+p)^*L\otimes(q_h^*L)^{-1}\otimes(p^*L)^{-1}\otimes(p^*L)^b,
 \qquad q_\epsilon^*\xi_P ,
$$
where $b$ is a positive integer to be chosen last. These rows always allow zero and impose no further equations.

On each solution the first line is pulled back under $p$ from a line of degree $2h+b$ on $E$. Thus it contributes exactly $2h+b$ dimensions by the projection formula and Riemann–Roch on $E$. The second is pulled back from $\xi_{[\epsilon]P}$ and contributes one dimension for $\epsilon=0$ and zero otherwise. The sum is $b+n$.

For completeness we verify that these parameter counts give the actual scheme. Before descent fix the slope rows of all ordinary, correction and auxiliary elliptic maps from $D$. These labels cut out open and closed pieces. Indeed each translation family is a closed copy of $E$ in the scheme of maps to $E$, by evaluation at a complex point and separatedness. The tangent dimension there is $h^0(D,\mathcal O_D)=1$, so the local ring is regular of dimension one and this copy also fills a neighborhood. Every map is accounted for by the Albanese calculation.

A nonempty slope piece of the section scheme is built over the smooth translation base $E^{N+2r}$, where $r=2q+2$ is the number of rows and each supplies two auxiliary translations. The ordinary triviality tests are scheme-theoretic. Indeed the line class formulas hold as maps to the Picard scheme on the reduced base of translations including the corrections, by their equality at geometric points. The zero-class condition cuts out each $w=\delta$ scheme-theoretically since $p^*$ on degree-zero lines is a closed immersion. After rigidifying at a point on $D$ these families are then trivial, so before rigidification the choices of trivialization form $2q$ multiplicative group torsors. The two extra rows supply vector bundles of sections by cohomology and base change, since the ranks computed above are constant on the smooth translation base. These descriptions work on nonreduced test schemes as well. Avoidance is an open condition verified on geometric fibres and all row choices take place on the unmodified opens. Each piece is therefore smooth and irreducible of dimension
$$
 N+2r+2q+b+n .
$$
All solutions occur, for instance with zero translations. The product over translates and descent in §5 identify the two section schemes, since the equivariant tuple construction and its inverse work over every parameter scheme.

Finally consider the whole Hom scheme after descent, writing $\rho:Y\to S$ for the new projection. The argument of §5 again shows every nonconstant $j$ is a closed immersion with $\rho j$ an automorphism. Such automorphisms are reduced isolated points of the endomorphism scheme of $S$. Indeed vector fields on $S$ lift to invariant vector fields on $D$, which inject into the invariant sections of the trivial ambient tangent bundle on $D$. The representation has no invariants. Thus for each automorphism the fibre of postcomposition by $\rho$ is open and closed, and is the section scheme by precomposition with the inverse. The constants form a closed copy of $Y$ by evaluation at a fixed point of $S_{\mathbb C}$. It is open as well since the tangent dimension of the Hom scheme there is $\dim Y$ by connectedness and properness of $S$, so the same local dimension argument as for translations applies. This accounts for every component.

The dimension of $Y$ is independent of $b$ since changing the twist changes no fibre dimension. Choose $b$ large enough that $d=N+2r+2q+b>\dim Y$. This proves the theorem.
