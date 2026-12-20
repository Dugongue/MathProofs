# Finite categories realized by hyperbolic hypersurfaces

Call a finite category **direct** if its objects can be ordered so every nonidentity arrow goes strictly forward. A monomorphism here has the ordinary left cancellation property on parallel arrows.

**Theorem 1.** Let $\mathcal C$ be a finite direct category in which every arrow is a monomorphism. There are smooth projective hypersurfaces $V_i$ over $\mathbb Q$, one per object, and closed immersions over $\mathbb Q$ representing the arrows with exactly the given composition law, such that for every field $k$ of characteristic zero the resulting maps give bijections
$$
\mathcal C(i,j)\ \simeq\ \{\text{nonconstant morphisms }(V_i)_k\to(V_j)_k\}.
$$
The same bijections hold for nonconstant rational maps. Each hypersurface has ample canonical bundle, trivial geometric fundamental group, geometric Picard group $\mathbb Z$, trivial geometric automorphism group, and is Brody hyperbolic over $\mathbb C$.

In particular every finite poset occurs with **exactly one** nonconstant map from $V_i$ to $V_j$ for $i\le j$, and none otherwise. Diamonds commute. One can also prescribe parallel arrows and their coincidences after precomposition, subject to the stated hypotheses.

A second version includes nilpotents in spaces of maps.

**Theorem 2.** Let a finite directed acyclic graph carry a projective $\mathbb Q$-scheme $W_e$ on each edge. One can choose smooth projective hypersurfaces over $\mathbb Q$ with the same canonical, fundamental group, Picard and automorphism properties and
$$
\operatorname{Hom}_{\rm nc}(V_i,V_j)
\simeq
\coprod_{\gamma:i\to j}\ \prod_{e\in\gamma} W_e
$$
as schemes, with composition given by concatenation. The empty path contributes one reduced identity point. The subscript means all nonconstant maps in all degrees. All maps on geometric points are closed immersions. If every $W_e$ admits no nonconstant complex entire curve, all the hypersurfaces can again be Brody hyperbolic.

In Theorem 1 every nonconstant morphism scheme is a finite disjoint union of reduced rational points. Theorem 2 prescribes the full morphism schemes for the free path construction.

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

## 2. Gluing the prescribed coincidences

We give the gluing details because taking a disjoint union of predecessors would generally create extra maps when paths are supposed to agree.

We use an elementary projective pushout. If projective schemes $B,C$ have a common closed subscheme $S$ and ample line bundles identified there, form $B\cup_S C$ with the two pieces closed and their scheme-theoretic intersection exactly $S$. To construct it, take the same sufficiently large power of both bundles so that restriction of sections to $S$ is surjective, all three complete systems are embeddings, and the twisted ideals of $S$ on both pieces are generated by sections. Identify the two projective spans of $S$ in the embeddings and put the remaining linear coordinates in disjoint directions. Equivalently take the projective space of lines in the sum of the two dual section spaces amalgamated over the dual section space on $S$. The span of $S$ cuts out exactly $S$ on either side by ideal generation. Take the scheme-theoretic union. Empty $S$ gives disjoint union.

The structure sheaf of the union is the fiber product of the two structure sheaves over that of $S$, with the closed pushforwards understood. This gives the pushout property for morphisms by gluing on affine target opens. The original line bundles glue by their identification to an invertible sheaf. Locally along $S$ one can adjust a frame on one side by a lift of a unit and shrink to make it a unit there too. The high power used above becomes the hyperplane bundle by the chosen identifications, proving ampleness. If $B'\subset B$ is closed and contains $S$, then $B'\cup_S C$ is closed in the union, by the same fiber product formula. Several attachments to a base can be made successively, with their intersections determined by the base. The resulting scheme with its pieces is independent up to canonical isomorphism of the order of attachments by the pushout property.

Order the objects as in the definition of direct category. For a prefix of the objects consider a finite system of labels $F(i)$, with restriction maps $a\mapsto a|_u$ from $F(j)$ to $F(i)$ for arrows $u:i\to j$, respecting identities and composition. Require that for every $a\in F(j)$ the function
$$
\mathcal C(i,j)\to F(i),\qquad u\mapsto a|_u
$$
be injective. In particular the labels consisting of arrows into a fixed later object, with restriction by composition, have this property by monicity.

Inductively we construct the hypersurfaces and also a polarized projective scheme $P(F)$ for each such system on the current prefix. It consists of one copy of $V_i$ for every label at $i$, attached along its previously prescribed boundary. These copies are closed, cover $P(F)$, and the copy of $V_j$ for $a$ contains the copy of $V_i$ for $a|_u$ via the arrow $u$. Inclusions of subsystems of labels give closed immersions preserving the polarizations. Relabeling is allowed, with the evident identifications. Start with the empty scheme.

At the next object $j$, take as boundary
$$
S_j=P\big(\mathcal C(-,j)|_{i<j}\big).
$$
Embed it by a sufficiently high power $d_j$ of its ample bundle, and use Section 1 to put it in $V_j$, testing all earlier sources and choosing dimension strictly larger than all earlier dimensions. The arrows into $j$ are the copies in this boundary. The already prescribed inclusions inside the boundary give exactly the required composition equalities. Every entire curve in $V_j$ lands in the boundary unless constant. A connected smooth complex curve mapping into a finite union of closed subvarieties lands in one of them, by the identity theorem. Thus by induction $V_j$ is Brody hyperbolic.

For any extended label system, take the previous scheme with its polarization raised to $d_j$. For each $a\in F(j)$ attach one copy of $V_j$ along $S_j$. The attaching map is the inclusion of the subsystem indexed by $u\mapsto a|_u$, which is injective by the requirement on labels. It is therefore a closed immersion by induction. The polarizations match since $\mathcal O_{V_j}(1)$ restricts to precisely the chosen power on $S_j$. Use the projective pushout above. For a subsystem one keeps a closed part of the previous base and a subset of these attachments, each with its entire boundary in that closed part. The closed immersion and polarization claims follow from the pushout description, first attaching the retained copies and then the others. This completes the simultaneous induction.

## 3. There are no extra arrows

Each $V_i$ is smooth and geometrically integral with ample generator of its Picard group the hyperplane bundle. Thus a nonconstant morphism to any projective variety pulls back an ample bundle to a positive power of that generator. It is finite onto its image, ruling out backward arrows. For a self-map the ramification formula and ample canonical bundle force the positive integral scaling of the generator to be at most one, hence one. Its degree is one, so the map is an automorphism and therefore the identity.

For $i<j$ every nonconstant map $V_i\to V_j$ lands in $S_j$ by Section 1. By irreducibility and reducedness it factors through one of the closed copies of some $V_k$, $k<j$. Induction makes the map to that copy one of the prescribed arrows. Composing gives a prescribed arrow to $j$.

Distinct labels of type $i$ in a system yield distinct copies, since when attached their points away from the lower-dimensional boundaries are disjoint, and all subsequent operations are closed inclusions. Hence distinct arrows into $j$ do give distinct maps. This proves the bijections over $\mathbb C$. Any map over a characteristic-zero field descends to a finitely generated subfield embedding in $\mathbb C$. Equality to one of the rationally defined arrows descends by faithful flatness.

Finally every rational map between these hypersurfaces extends. Over $\mathbb C$ resolve its indeterminacy by successive blowups in smooth centers. The last blowup has projective-space fibers, on which the resolved map must be constant since the target has no rational curves. It descends by properness and the equality of the pushforward of the structure sheaf with the structure sheaf of the smooth base. Indeed near each fiber put its image in an affine open and use this equality on functions. Repeat to the original source. The same field argument as for morphisms gives the rational-map statement over every characteristic-zero field. 

### Reducedness of the mapping schemes

The equation at each attachment has a useful additional property. Write $S_k\subset V_k$ for the prescribed boundary and $\mathcal I$ for its ideal in $V_k$. For every nonconstant map $f:V_i\to S_k$ with $i<k$,
$$
\operatorname{Hom}_{\mathcal O_{V_i}}(f^*\mathcal I,\mathcal O_{V_i})=0.
$$
Indeed a homomorphism gives sections $s_j$ of $f^*\mathcal O(a)$ by applying it to the degree-$a$ generators $G_j$ on $V_k$. They satisfy the relation of Section 1 since the equation $F$ is zero on $V_k$. Applying the test on the same curves used for $V_i$ gives zero sections, and the generators suffice.

Fix a label copy $f:V_i\hookrightarrow P(F)$. Consider an infinitesimal deformation of this map over the dual numbers. Whenever the image lies in a closed piece $D$ of the union, the obstruction to the deformation still landing in $D$ is the homomorphism from the pullback of its ideal to $\mathcal O_{V_i}$ obtained by taking the coefficient of the infinitesimal parameter. This map is linear over the structure sheaf by the product rule and is zero exactly when the ideal pulls back to zero.

Remove the attachments made after this label copy, in reverse order. At one step write the current union as $B\cup_{S_k}V_k$, where the copy lies in $B$. If it is not contained in the attaching boundary, the ideal of $B$ vanishes on a dense open of the copy, so its infinitesimal pullback is zero there and hence everywhere by integrality. If it is contained in the boundary, its map factors through $S_k$ by reducedness. Then $i<k$ by dimension and the construction. The ideal of $B$ in the union is exactly the ideal of $S_k$ in $V_k$ pushed forward from $V_k$, by the fiber product formula. Its pullback to $V_i$ is therefore the module in the displayed vanishing. Thus in either case the deformation factors through $B$.

At the stage where the copy first entered, it meets the preceding union only along its proper lower-dimensional boundary. By the same dense open argument applied to its own ideal, the deformation factors through that copy, so is a deformation of the identity. There is none, since the automorphism scheme is open in the endomorphism scheme and is a finite type group scheme with trivial geometric points in characteristic zero. We have proved zero tangent space at every label inclusion.

Section 1 transfers this result from $S_j$ to $V_j$ for maps from $V_i$, $i<j$. The self-maps have already been covered by the identity argument. Hence all these nonconstant Hom schemes are reduced by Nakayama, with the asserted discrete rational points. This finishes Theorem 1.

## 4. The scheme of paths

For Theorem 2 choose a topological ordering of the vertices. Take every hypersurface dimension strictly larger than every edge-label dimension, and increasing along the ordering. At vertex $j$ use the simpler boundary
$$
S_j=\coprod_{e:k\to j} W_e\times V_k
$$
over the individual incoming edges. Apply Section 1 with all preceding sources. If there are no incoming edges take the empty scheme. By induction, when all labels admit only constant entire curves, the same holds for every boundary and hence every hypersurface.

A nonconstant map from an earlier $V_i$ lands in the boundary, including in families, by Section 1. A family selects a block locally on the base, since the source fibers are connected and the projections of the inverse images of complementary blocks are closed by properness. The projection to $W_e$ is fiberwise constant by the dimension and Picard argument. It therefore factors through the parameter scheme, even if that scheme is nonreduced. Indeed after shrinking around each point, place the image in an affine open of $W_e$ by properness and use the universal identity $(\operatorname{pr}_B)_*\mathcal O_{V_i\times B}=\mathcal O_B$. The remaining projection to $V_k$ must be nonconstant. Thus
$$
\operatorname{Hom}_{\rm nc}(V_i,V_j)
\simeq
\coprod_{e:k\to j} W_e\times\operatorname{Hom}_{\rm nc}(V_i,V_k).
$$
There are no backward maps. The nonconstant self-map scheme consists of the identity with reduced structure, since it is supported at the identity and its tangent space there is that of the trivial automorphism group in characteristic zero. More explicitly all automorphisms preserve the polarization and form a finite type group scheme, smooth in characteristic zero. The automorphism locus is open in the self-map scheme.

Induction gives exactly the stated path formula. Each map is obtained by appending the chosen block point to the preceding map and then applying the closed inclusion of that block. This proves the embedding assertion and identifies the composition morphisms on arbitrary parameter schemes with concatenation of the tuples. $\square$

## 5. Prescribing Galois action as well as composition

**Theorem 3.** In Theorem 1 one may also prescribe any continuous action of the absolute Galois group of $\mathbb Q$ on the finite category by automorphisms fixing each object. The hypersurfaces remain defined over $\mathbb Q$. Now the arrows label the **geometric** nonconstant maps equivariantly. The morphism schemes are the finite étale schemes of the specified Galois sets, with the specified composition morphisms.

To verify this, choose a finite Galois extension $L/\mathbb Q$ through which the action factors, with group $\Delta$. Run the label construction over $L$, keeping the object hypersurfaces over $\mathbb Q$. For a label system $F$ over a prefix and $\delta\in\Delta$, write $\delta F$ for the system of the same underlying sets whose restriction along $u$ is the old restriction along $\delta^{-1}u$. We have compatible identifications of the scalar conjugate of $P(F)$ with $P(\delta F)$, respecting the polarization, the labeled copies and subsystem inclusions. They satisfy the cocycle law.

Here are the inductive details. On the empty scheme the assertion is automatic. The boundary labels $\mathcal C(i,j)$ have actual $\Delta$-action, and the maps $u\mapsto\delta u$ identify the conjugated system with the original one because composition is equivariant. Consequently $S_j$ and its ample bundle have descent data. Take an invariant high power and use its complete sections to descend the polarized embedding to $\mathbb Q$ by ordinary Galois descent of vector spaces and homogeneous ideals. Apply Section 1 over $\mathbb Q$ with this descended boundary. The inclusion of the boundary and the identification of its powered polarization with the restricted hyperplane bundle are then defined over $\mathbb Q$. On extending a label system, conjugation carries each attaching map to the corresponding attaching map for the conjugated system, via the conjugation of the boundary just described. It is therefore compatible with the pushout and the gluing of line bundles. The resulting isomorphisms satisfy the cocycle law because their restrictions to the previous base and every attached copy do, and the structure sheaf of the union injects into the sum of those of the pieces. This completes the induction. The geometric classification and tangent proof are unchanged. Descent of the finite reduced mapping schemes gives the assertion.

For example one can take three hypersurfaces $V_1,V_2,H$ for which the two nonconstant morphism schemes into $H$ are isomorphic over **every completion of $\mathbb Q$**, while exactly one source admits a nonconstant map over $\mathbb Q$. Use $L=\mathbb Q(\sqrt{13},\sqrt{17})$ with group the Klein four-group. Take only arrows from the two sources to the target, apart from identities. For the first source use the regular orbit and two fixed points. For the second use the three two-element quotients. On every subgroup of order two both sets consist of two fixed points and two free orbits. All decomposition groups are cyclic. At $2$ the number $17$ is a square, at $13$ the number $17$ is a square, and at $17$ the number $13$ is a square by quadratic reciprocity. The remaining finite places are unramified and the extension is totally real. Thus the two sets become isomorphic locally and have different global fixed point counts. $\square$

