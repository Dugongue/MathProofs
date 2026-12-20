# Prescribing composition on projective schemes of morphisms

Fix a finite ordered list of objects $1,\ldots,r$. For $i<j$ prescribe a projective $\mathbb Q$-scheme $C_{ij}$, possibly empty or nonreduced. Prescribe associative composition morphisms
$$
C_{jk}\times C_{ij}\longrightarrow C_{ik}\qquad(i<j<k).
$$
Append a single reduced identity at each object and no backward arrows.

**Theorem.** Suppose each displayed composition morphism is a closed immersion. Suppose also that there are ample line bundles $L_{ij}$ with isomorphisms
$$
L_{ik}|_{C_{jk}\times C_{ij}}\simeq L_{jk}\boxtimes L_{ij}
$$
compatible on triples of composable arrows, so the two ways of applying these identifications agree. Then smooth projective hypersurfaces $V_i$ over $\mathbb Q$ realize these data exactly. There are isomorphisms
$$
\operatorname{Hom}_{\rm nc}(V_i,V_j)\simeq C_{ij}
$$
for $i<j$, compatible with the prescribed composition **as morphisms of schemes**. The only nonconstant endomorphism is the reduced identity, and there are no nonconstant backward maps. Each evaluation $C_{ij}\times V_i\to V_j$ is a closed immersion.

All hypersurfaces have ample canonical bundles, geometric Picard group $\mathbb Z$, trivial geometric fundamental group and trivial geometric automorphism group. If each arrow scheme admits only constant complex entire curves, the hypersurfaces are Brody hyperbolic.

For example, any polarized closed embedding of a product $B\times A\hookrightarrow C$ with product polarization can be the entire law of composition of nonconstant maps between three such hypersurfaces. This includes embeddings into a nonreduced thickening of the product. No smoothness, reducedness or transversality of the arrow schemes or their intersections is required.

## 1. A rigid ambient hypersurface

We use the methods of David Ganz, [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1). We give details to arrange trivial automorphism group at the same time.

Let $S\subset\mathbb P^p$ be projective, possibly empty or nonreduced, and let $U_1,\ldots,U_m$ be finitely many smooth geometrically integral projective varieties of dimensions at least three. In arbitrarily large ambient dimensions $N$, linearly enlarging $\mathbb P^p$, we can put $S$ inside a smooth hypersurface $V\subset\mathbb P^N$ over $\mathbb Q$ such that
$$
\operatorname{Hom}_{\rm nc}(U_i,S)\overset{\sim}{\longrightarrow}
\operatorname{Hom}_{\rm nc}(U_i,V).
$$
The inclusion preserves the hyperplane bundle on $S$. We can require $V$ to have all the stated rigidity properties and every nonconstant entire curve in $V$ to lie in $S$.

Choose $N>p$ with $N-p>\dim S$, $N\ge5$. Let $G_1,\ldots,G_h$ be a basis of degree $a$ equations generating the ideal sheaf of $S$ in $\mathbb P^N$, with $a\ge1$ sufficiently large. Put $m'=h+6N+2$. Take $m'$ rational linear combinations $B_i$ of the $G_j$ so every $h$ rows are independent, using Vandermonde rows. Take linear forms $L_i$ in linear general position such that the ratios on the edges of every forest with more than $2N$ edges on a subset of the indices separate points where the participating forms are nonzero. Indeed for two distinct points with representatives on affine charts, equality of ratios requires one proportionality scalar per tree relating the evaluations at the two points. For fixed points and scalars this gives one independent linear condition per vertex. The number of vertices minus trees exceeds $2N$. Thus the bad incidence image has proper closure, for each of finitely many forests, and rational choices exist.

Use a large exponent $l$ and the equation
$$
F=\sum_{i=1}^{m'} c_i B_i L_i^l=0
$$
with general nonzero rational coefficients. Off $S$ this system in $c_i$ is base point free because at most $N$ forms vanish and any $h$ combinations suffice. On $S$ the derivatives of the summands span at least the $N-p$ normal directions from the linear inclusion. Bertini and the dimension estimate for singular points on $S$ give smoothness. Take $l+a>N+1$ and use adjunction and Lefschetz for the canonical bundle, fundamental group and Picard group.

### Recovering the linear forms

We show that the unordered projective classes of the $L_i$ are intrinsic to the equation. Write $D=l+a$ and $b=(m'+1)(a+1)$. Take $D-b\ge b$. The space of derivatives of $F$ of order $D-b$ lies in
$$
\sum_i L_i^{b-a}\operatorname{Sym}^a
$$
where $\operatorname{Sym}^a$ is the space of degree $a$ forms. It contains each $L_i^b$. To see this write the $i$th term up to scalar as $L_i^{D-u}C_i$ with $u=\deg C_i\le a$ and $L_i$ not dividing $C_i$. Apply $u$ directional derivatives in a direction in $\ker L_i$ where $C_i$ is nonzero. For every other $j$ include $a+1$ derivatives in a direction in $\ker L_j$ outside $\ker L_i$. Complete the order with derivatives in any direction outside $\ker L_i$. These commute, so all other terms die, and the chosen term gives a nonzero multiple of $L_i^b$.

No other pure $b$th power is in the displayed sum. Given another class $L$, apply $a+1$ derivatives for each $i$ in a direction in $\ker L_i$ outside $\ker L$. The sum dies and $L^b$ survives. Thus every automorphism permutes the indicated classes, since the ample generator is intrinsic and its complete system gives the displayed embedding. The group of projective transformations permuting them is finite and acts faithfully on the list, which contains a projective frame.

For each nonidentity transformation in this group, the locus of coefficient vectors for which $F$ is preserved up to scalar is closed and proper. Indeed preserving every vector up to scalar would in particular preserve each individual term, which has $L_i$ as its unique linear factor of multiplicity at least $l>a$. This would fix every class. Hence general rational coefficients give trivial geometric automorphism group.

### Relations on a curve

Fix $g_0\ge1$. We claim that for $l$ sufficiently large the following holds for every nonconstant map $f:C\to\mathbb P^N$ of a smooth connected projective complex curve of genus at most $g_0$. Write $\mathcal L=f^*\mathcal O(1)$, $e=\deg\mathcal L$. If $s_j\in H^0(C,\mathcal L^a)$ and $b_i$ are formed from the $s_j$ by the same coefficient rows as the $B_i$, then
$$
\sum_i c_i b_i (f^*L_i)^l=0\quad\Longrightarrow\quad s_j=0\text{ for every }j .
$$

Otherwise at least $m'-h+1-N$ summands survive since at most $h-1$ of the $b_i$ can vanish identically. Join indices whenever the corresponding sections occur together in a minimally linearly dependent subset of the surviving summands. There are no isolated vertices because every term in the relation is a combination of the others. A spanning forest has at least half as many edges as vertices, hence more than $2N$ edges.

Take a minimal dependence of size $u+1$. Any $u$ members give a basis of their span and a nonzero Wronskian independent up to scale of this choice. Its degree is
$$
u(l+a)e+u(u-1)(g(C)-1).
$$
Indeed derivatives through order $u-1$ transform triangularly under coordinate and frame changes, contributing the $u(u-1)/2$ power of the canonical bundle. A basis with distinct vanishing orders gives a nonzero leading determinant by Vandermonde. At each point omit a member of least vanishing order. Every other member of positive order contributes at least its order minus $u-1$ to the determinant order. Each summand has at most $(a+1)e$ distinct zeros, by its product form. Thus the common zero divisor of the $u+1$ members has degree at least
$$
(l+a)e-u(u-1)(g_0-1)-(u+1)(u-1)(a+1)e .
$$
For any pair of these members, writing $\delta$ for the degree of the common zero divisor of the two pulled-back linear forms, this common degree is at most $l\delta+2ae$. Therefore each edge ratio has degree
$$
e-\delta\le C_0 e/l,\qquad C_0=a+(m')^2(g_0+a+1).
$$

The linear equations given by the forest ratios in homogeneous point coordinates have rank $N$ generically on the image. Otherwise their projective kernel contains a second point avoiding all participating hyperplanes, contrary to separation. Select $N$ generically independent equations. Their signed maximal minors recover $f$, with rows written using pairs of base point free sections representing the ratios. Thus $e$ is at most the sum of those $N$ ratio degrees, since removing a common divisor can only lower degree. Taking $l>N C_0$ gives a contradiction.

### Entire curves

Every nonconstant entire curve $f \colon \mathbb C\to V$ lands in $S$. A rational curve extends to $\mathbb P^1$ and is covered by the preceding test with $s_j=f^*G_j$. For a transcendental curve assume otherwise and use the same forest on the nonzero summands $c_i(f^*B_i)(f^*L_i)^l$, with the pulled-back bundle trivialized holomorphically.

Write $T_f(R)$ for Nevanlinna characteristic. We use the first main theorem, the elementary estimates for products and ratios, and [Cartan's second main theorem with truncation](https://www.degruyterbrill.com/document/doi/10.1515/dema-2023-0136/html). For a minimal dependence of size $u+1$, use the surviving members of that dependence as projective coordinates after removing common zeros. They define a linearly nondegenerate curve $g$ in their relation hyperplane $\mathbb P^{u-1}$, with the $u+1$ coordinate hyperplanes in general position for $u\ge2$. Its characteristic satisfies
$$
T_g(R)\le (u+1)(u-1)(a+1) T_f(R)+o(T_f(R))
$$
outside an exceptional set of finite measure. Indeed for transcendental $g$ the second main theorem bounds $T_g$ by the sum of coordinate zero counts truncated at $u-1$, plus $o(T_g)$. Every such zero is a zero of either $f^*B_i$ or $f^*L_i$, whose counting functions are bounded by $aT_f+O(1)$ and $T_f+O(1)$ by the first main theorem. Absorb the error first to obtain $T_g=O(T_f)$ and then the displayed bound. For rational or constant $g$, including the case $u=1$, its characteristic is $O(\log R)=o(T_f(R))$.

Taking a coordinate ratio gives
$$
l T_{(L_i/L_j)\circ f}(R)\le T_g(R)+aT_f(R)+O(1)
$$
because the ratio of the $B$ forms contributes at most $aT_f+O(1)$. The same recovery by minors bounds $T_f$ by the sum of $N$ edge characteristics plus $O(1)$. Indeed the minors are multihomogeneous of degree one in each of the $N$ pairs, so their norm on reduced entire representatives is bounded by a constant times the product of the pair norms, and cancelling common zeros can only decrease the characteristic up to a constant by Jensen's formula. The finite collection of estimates contradicts $l>N C_0$.

### The mapping functor

For $U=U_i$ of dimension $n$, use a very ample polarization and choose $g_0$ large enough for the sectional genera of all the given sources before fixing $l$. Then
$$
\operatorname{Hom}_{\rm nc}(U,S)\ \simeq\ \operatorname{Hom}_{\rm nc}(U,V).
$$
Indeed a nonconstant morphism has positive degree on every smooth integral test curve cut by $n-1$ general hyperplanes, since a nonzero effective hyperplane pullback intersects the polarization to the power $n-1$ positively. These curves sweep a dense subset. The relation test on them gives vanishing of every $G_j$ on the morphism.

For a family over a local Artin $\mathbb C$-algebra with maximal ideal $\mathfrak m$, suppose the pulled-back $G_j$ vanish modulo $\mathfrak m^v$. Their classes modulo $\mathfrak m^{v+1}$ are sections on the special fiber with coefficients in $\mathfrak m^v/\mathfrak m^{v+1}$ by flatness. Each coefficient tuple satisfies the same relation, with the linear forms evaluated on the special fiber. Restriction to the same curves forces all coefficients to vanish. Inducting from $v=1$ proves factorization over the Artin base. Applying this to all Artin reductions of the universal map at closed points of the locally finite type Hom scheme, Krull intersection gives actual vanishing in the local rings above those points. These suffice since all closed points of the universal family map to closed points of the Hom scheme. The factorization is unique and descends from $\mathbb C$ to $\mathbb Q$. Nonconstancy is open and closed by local constancy of the degree against the fixed polarization.

## 2. Building the boundaries with their polarizations

We first recall the gluing operation. If projective schemes $B,C$ contain the same closed subscheme $D$ and their ample bundles are identified there, there is a projective union $B\cup_D C$ with structure sheaf the fiber product over $\mathcal O_D$. Indeed embed both by the same sufficiently high power so sections restrict onto the complete system on $D$ and the twisted ideals of $D$ are globally generated. Identify the spans of $D$ and put the complementary coordinates in disjoint directions. Each span cuts out exactly $D$ in the corresponding piece. The scheme-theoretic union therefore has the claimed structure sheaf. For empty $D$ use disjoint union.

The original line bundles glue to an ample bundle, since frames can be matched locally along $D$ by lifting units and the indicated power is the hyperplane bundle. The structure sheaf formula gives the pushout property by testing on affine target opens. If $B'\subset B$ is closed and contains $D$, the union $B'\cup_D C$ is closed in $B\cup_D C$. More generally if $C'\subset C$ is closed and $C'\cap D\subseteq B'\cap D$ scheme-theoretically, the union $B'\cup_{C'\cap D} C'$ maps by a closed immersion to $B\cup_D C$. Indeed lift compatible functions on the two smaller pieces locally to the two larger ones. Their difference on $D$ vanishes on $C'\cap D$, so can be adjusted by a function vanishing on $C'$ since the ideal of $C'\cap D$ in $D$ is the image of the ideal of $C'$. This proves surjectivity on structure sheaves, and the assertion on underlying spaces follows directly from the gluing.

Choose an integer $b$ at least the dimensions of all arrow schemes. Construct the hypersurfaces in increasing dimension, all of dimension greater than $\max(3,b)$. On any already constructed prefix use a system of projective label schemes $F_i$ of dimensions at most $b$ with closed immersions
$$
F_j\times C_{ij}\longrightarrow F_i
$$
respecting composition. Give them ample bundles $M_i$ with compatible pullbacks $M_j\boxtimes L_{ij}$, subject to the same associativity condition. We simultaneously construct a projective scheme $P(F)$ with ample bundle, made up of closed pieces $F_i\times V_i$. The empty prefix gives the empty scheme. Closed inclusions of systems compatible with both the restrictions and the bundles give closed immersions of the resulting schemes, preserving their polarizations.

Also keep the following precise rule. At a fixed stage the polarization on the piece indexed by $i$ is
$$
M_i^{a}\boxtimes\mathcal O_{V_i}(b_i)
$$
for common positive integer $a$ and positive integers $b_i$ independent of the label system. For the empty prefix start with $a=1$. Tensoring every label bundle externally with the same polarized factor $(F_*,M_*)$, that is, replacing each $F_i$ by $F_*\times F_i$, replaces $P(F)$ by $F_*\times P(F)$ with the external product of $M_*^a$ and its old polarization. This last rule applies whenever the resulting label dimensions are allowed.

At the next object $j$, take the boundary
$$
S_j=P((C_{ij})_{i<j}),
$$
where the label restrictions and line identifications are precisely the given compositions. Embed by a sufficiently high power $d_j$ of its polarization, and use Section 1 to put it in a new $V_j$ testing all earlier $V_i$. Thus the hyperplane bundle restricts to this power. The inclusions $C_{ij}\times V_i\hookrightarrow S_j\hookrightarrow V_j$ define the evaluation morphisms.

For a system on the larger prefix form the pushout of the previous base $P(F_{<j})$ and $F_j\times V_j$ along $F_j\times S_j$. Indeed $F_j\times S_j$ embeds in the previous base by the rule for external products and the closed inclusion of systems $F_j\times C_{ij}\hookrightarrow F_i$. The dimensions are allowed because of those closed immersions. Raise the previous polarization to $d_j$ and use $M_j^{a d_j}\boxtimes\mathcal O_{V_j}(1)$ on the new piece. They match by the external product rule and the prescribed bundle identifications. This updates $a$ to $ad_j$, multiplies all old $b_i$ by $d_j$ and sets $b_j=1$.

The new pushout satisfies the external product rule because products over a field commute with the fiber product formula on structure sheaves by flatness. Closed inclusions of systems still induce closed immersions by the more general gluing assertion above. In fact the smaller new piece meets the attaching locus in exactly $F'_j\times S_j$, which maps inside the smaller old base by compatibility. The induced polarizations agree by the same identifications. All compatibility assertions on composites follow on the pieces from associativity and then on the union from the injection of its structure sheaf into the sum over its pieces. This proves the inductive rules. In particular, applying the gluing description to the boundary labels for any later vertex, its evaluation maps compose by precisely the prescribed morphisms.

If the labels admit only constant entire curves, the same holds for the hypersurfaces by induction. Indeed a nonconstant entire curve must lie in the boundary by Section 1 and then in one of its finitely many closed product pieces by the identity theorem. Both projections must be constant.

## 3. Recovering the whole morphism schemes

Over $\mathbb C$, any nonconstant map from $V_i$ to any projective variety pulls back an ample line bundle to a positive power of the hyperplane generator. Hence it is finite onto its image. This rules out backward arrows and implies that each map to a label scheme is constant. The ramification formula for a nonconstant self-map forces the scaling of the ample canonical class to be at most one. Thus the degree is one and the map is an automorphism. The identity is reduced in the morphism scheme since the automorphism locus is open and the automorphism group is of finite type, preserving the polarization, and smooth in characteristic zero.

We need the following consequence of the relation test in Section 1. If $\mathcal I_j$ is the ideal of $S_j$ in $V_j$ and $u:V_i\to S_j$ is nonconstant with $i<j$, then
$$
\operatorname{Hom}_{\mathcal O_{V_i}}(u^*\mathcal I_j,\mathcal O_{V_i})=0.
$$
Indeed the images of the generators $G_k$ give sections of $u^*\mathcal O(a)$ satisfying the same relation, since $F$ vanishes on $V_j$. Test on the same covering curves in $V_i$. All sections vanish, proving the assertion.

We show inductively over prefixes that for each system $F$ on the prefix,
$$
\operatorname{Hom}_{\rm nc}(V_i,P(F))\simeq F_i
$$
for $i$ in the prefix. At a step adjoining $j$, this statement already identifies all maps from earlier objects to $S_j$ by taking the boundary system on the preceding prefix. Section 1 therefore gives the claimed Hom schemes into $V_j$.

For the induction on $P(F)$, on geometric points a map from $V_i$ lands in one piece by irreducibility and reducedness of the source. Its label projection is constant. If it lands in the newest piece $F_j\times V_j$ and $i<j$, its second projection lands in $S_j$, so it factors through the old base. If $i=j$ it cannot map nonconstantly to the old base, as on each product piece both projections would be constant. In this case the second projection to $V_j$ is the identity.

For $i=j$ a deformation over a local Artin base continues to factor through the newest piece. The special image meets the complement of its attaching boundary densely, so the ideal of the newest piece pulls back to zero on a dense open of the source times the Artin base. This suffices because sections of the structure sheaf of that product inject on restriction to such an open, by expanding in a vector space basis of the Artin ring. Thus the deformation is just a choice of label, since the identity is reduced and maps to the label factor through the parameter scheme by placing the single image point in an affine chart and using the fact that the global functions on the product are exactly the Artin ring.

For $i<j$ every deformation continues to land in the old base. If the special image is not contained in the attaching locus, use the same dense open argument. Otherwise the special map factors through $F_j\times S_j$ by reducedness. Its first projection is constant and its second projection $u$ is nonconstant. The ideal of the old base on the union is the pushforward from the new piece of the ideal of $F_j\times S_j$ by the structure sheaf formula. Its pullback to the special source is therefore $u^*\mathcal I_j$. If the deformation lands in the old base modulo $\mathfrak m^v$, the image of that ideal modulo $\mathfrak m^{v+1}$ gives a homomorphism from this pullback into the structure sheaf tensored with $\mathfrak m^v/\mathfrak m^{v+1}$. The displayed vanishing makes this homomorphism zero. Induction proves factorization over the Artin base.

As in Section 1 these factorizations on Artin tests give actual factorizations of the universal maps by Krull intersection, and closed inclusions give uniqueness. The resulting identifications with the label schemes are induced by the constructed evaluations, so descend from $\mathbb C$ to $\mathbb Q$. This completes the induction, including the full scheme structure of each arrow space and the prescribed composition. $\square$

