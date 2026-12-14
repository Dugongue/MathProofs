# Full embeddings by schemes over one surface

*Research proof for independent review.*

## 1. Statement and scope

Fix **any** smooth connected projective complex surface $S$. Write $\mathrm{Aff}/S$ for schemes affine over $S$, with **all** morphisms over $S$. Equivalently we can work oppositely with commutative quasi-coherent unital algebras on $S$. The structure map to $S$ matters. Unrestricted complex morphisms between nonempty complex varieties always include constant maps, whereas a pair of mathematical structures may admit no homomorphism.

Let $\mathcal G$ denote loopless directed graphs and all edge-preserving vertex maps. Opposite arrows are allowed. Write $\mathfrak c=|\mathbf C|$.

**Theorem 1.** There are full and faithful functors

$$
 \mathcal G^{\mathrm{op}}\longrightarrow \mathrm{Aff}/S,\qquad
 \mathcal G_{\le\mathfrak c}\longrightarrow \mathrm{Aff}/S.
$$

1. The first uses a fixed smooth curve and a fixed moving divisor over $S$. A finite nonempty graph with $v$ vertices gives a smooth integral affine complex variety of dimension $2+v$, smooth and surjective over $S$. An arbitrary nonempty graph gives an inverse limit of these varieties with smooth surjective affine transition maps.
2. The second uses just two fixed integral cubic covers of $S$ and two fixed curves on $S$. Its schemes are reduced and flat over $S$. A finite graph with $v$ vertices and $e$ directed edges gives a finite flat scheme over $S$ of degree $3(v+e)$, projective over $\mathbf C$. For two finite graphs the relative-map problem over the fixed surface, parameterized by complex schemes, is represented by a finite reduced scheme with one point for each graph homomorphism.

**Consequences.**

- Every small category admits a full and faithful **covariant** realization in $\mathrm{Aff}/S$. Every finite category admits such a realization by connected reduced finite flat covers, with all the Hom schemes finite and reduced. The latter also holds for the category of all finite structures in a fixed finite finitary signature.
- For each countable many-sorted finitary signature, all its set-based structures with all homomorphisms admit the first realization, reversing arrows, without a size bound on individual sets. Those of total cardinality at most $\mathfrak c$ also admit the second realization in the original direction. One can put countably many such signatures together by using different sort and relation names and a marker for the active signature.
- This includes the entire category of finitely presented algebras of any fixed finite finitary type. Here an algebra is a set with operations, and a finite presentation uses finitely many generators and equations in a fixed variety of algebras. Every such algebra is at most countable, as a quotient of the set of finite terms. In particular all finitely presented groups, their homomorphisms and their compositions fit at once. The same conclusion applies to finitely presented categories and functors, since a category can be specified by objects, arrows, source, target, identity and the ternary relation recording composition. A category presented by a finite generating graph and relations has countably many arrows at most.
- Models of a countable finite-limit sketch with natural transformations fit in the corresponding size ranges. A set-valued diagram is a many-sorted system with unary operations for its arrows. Functoriality, the imposed equations and the specified limit properties select a full subcategory. Similarly any collection of axioms on a signature can be imposed by restricting the objects while keeping all homomorphisms.

Here full faithfulness means exact bijections on Hom sets respecting identities and composition. This preserves, among other things, automorphism groups and all equations between arrows. In the reversed construction endomorphism monoids are reversed. It does not assert that an ambient geometric product or quotient computes the corresponding construction in the source. Infinite structures can require infinite-type schemes. A presentation by finitely many generators and relations need not give a finite underlying set or a procedure for enumerating its distinct elements.

The graph universality input is classical. See Z. Hedrlín and A. Pultr, *On full embeddings of categories of algebras*, Illinois J. Math. 10 (1966), 392–406, and A. Pultr, *Concerning universal categories*, Comment. Math. Univ. Carol. 5 (1964), 227–239. The relevant statements and references are collected in [I. Eleftheriadis, *Universal slices of the category of graphs*, Introduction and Fact 2.1](https://api.repository.cam.ac.uk/server/api/core/bitstreams/4b035a15-75f4-4513-a990-661cf91c9c86/content). Simple loopless undirected graphs fully embed in $\mathcal G$ by doubling the edges. Applying classical universality to the opposite of a small category and then using the first construction gives the first assertion for arbitrary small categories. This use requires no assertion about all large concrete categories.

For another approach to graph realizations using curves see [Miller, Poonen, Schoutens and Shlapentokh, *A computable functor from graphs to fields*](https://arxiv.org/abs/1510.07322). Their graph morphisms are isomorphisms onto induced subgraphs. The input here allows identifications of vertices and preservation of edges in just the forward direction. The arguments below establish the particular relative-geometric forms directly.

## 2. An explicit finite and countable signature translation

Replace every operation by its graph, including constants as singleton unary relations. For each element put a vertex of its sort. For each true relation tuple put a vertex of its relation type and for each position a slot vertex of type (relation, position). Add arrows from the tuple to its slots and from each slot to the corresponding element. A true nullary relation has just a tuple vertex. Color by the indicated types. Color-preserving homomorphisms between these digraphs correspond exactly to structure homomorphisms. Indeed the element images determine the tuple and slot images uniquely, and the existence of these images says that each true tuple maps to a true tuple. Repetitions within a tuple are harmless.

For finite signatures use a transitive tournament of $m\ge5$ anchors $p_0,\ldots,p_{m-1}$, with arrows from lower to higher indices. Assign each color a distinct positive index $i<m$. Attach a data vertex $x$ of color $i$ by the two arrows $p_i\to x\to p_0$. Every graph homomorphism preserves the tournament pointwise. Its image must be a clique of size $m$ in the underlying undirected graph. A clique using data vertices has size at most four since the data graph is bipartite and each data vertex is adjacent to only two anchors. The tournament has only the identity automorphism. A data vertex cannot map to an anchor because that would give a descending two-step path in the tournament. Thus every homomorphism preserves the colors and is unique on the added vertices.

For countably many colors use a transitive tournament on $p_0,p_1,\ldots$ and assign distinct color indices at least three. In addition to the same color attachments add vertices $q_i$ for $i\ge0$ with arrows

$$
 q_i\to p_i,\qquad q_i\to p_{i+1},\qquad p_{i+2}\to q_i,
$$

and one vertex $r$ with $r\to p_0$, $p_1\to r$, $p_2\to r$. There are no other new arrows. An infinite clique uses only anchors because nonanchors have at most three anchor neighbors and the nonanchor graph has clique size at most two. The induced map on anchors is strictly increasing. Each added vertex adjacent to three anchors must map to such a vertex, since its pattern precludes an anchor and data vertices have too few anchor neighbors. The two distinct orientation patterns on an increasing triple distinguish $r$ from every $q_i$. Thus the first triple is fixed and every consecutive triple maps to a consecutive triple, forcing all anchors and all added vertices fixed. No added vertex has both the anchor neighbors $p_0,p_i$ for $i\ge3$. The same color recovery works.

For a finite category $\mathcal C$, use the Yoneda embedding into set-valued presheaves on $\mathcal C$. Representables have finite values, and this is a finite signature of sorts and unary operations. The finite construction therefore proves the finite-category claim. The same proof uses countable objects and arrows for a countable category. To combine signatures as a disjoint union, include one nullary predicate per signature, true precisely in its own structures. First replace operations by relations and allow empty inactive sorts. This prevents unintended cross-signature maps.

## 3. Contravariant realization by configuration spaces

Choose a smooth projective curve $C$ of genus $g>\max(1,h^0(S,\Omega_S^1))$, and a nonconstant map $f:C\to\mathbf P^1$. The group $\operatorname{Aut}(C)$ is finite. Indeed the tricanonical embedding realizes it as a closed subgroup of a projective linear group and its tangent space vanishes since $T_C$ has negative degree. Choose $z$ outside the automorphism orbits of the poles of $f$ and outside the fixed sets of all nonidentity automorphisms. Set

$$
 U=C\setminus\big(f^{-1}(\infty)\cup\{z\}\big).
$$

Only the identity automorphism of $C$ carries $U$ into itself. Such an automorphism must permute the deleted points and then fix $z$ by its choice.

Choose a finite surjection $\pi:S\to\mathbf P^2$ by a basepoint-free triple of sections of a very ample bundle. A general triple works, and ampleness excludes any contracted curve. For $s\in S$ write $\pi(s)=[a:b:c]$ and $p_s(T)=a+bT+cT^2$, defined up to scalar. For a finite graph $G=(V,E)$ define $X_G$ as the open part of $S\times U^V$ given by

$$
 p_s(f(x_i))\ne0\quad(i\in V),\qquad
 f(x_j)-f(x_i)\notin\{0,1\}\quad((i,j)\in E).
$$

In particular $X_\varnothing=S$. A graph map $G\to H$ acts by coordinate selection $X_H\to X_G$ over $S$. The morphism $X_G\to S$ is smooth and surjective. On any geometric fibre one may choose one coordinate at a time, avoiding finitely many forbidden values. The same extension argument shows that forgetting vertices for an induced subgraph is smooth and surjective.

For $V\ne\varnothing$, the simultaneous moving conditions are the nonvanishing of a product of homogenized sections on $S\times C^V$. Its line bundle is the exterior product of $\pi^*\mathcal O(|V|)$ on $S$ and $f^*\mathcal O(2)$ on each curve. It is ample. Including the fixed punctures keeps it ample by adding positive divisors on the respective curves. The complement is affine, as is seen by taking a very ample power of the section. Inverting the additional finite list of regular functions for the edges preserves affineness. Thus $X_G$ is smooth, integral and affine over $\mathbf C$, hence also affine over the separated scheme $S$ by the graph factorization. Forgetful maps above are affine by the same argument.

**Rigidity.** Any rational map $S\times C^m\dashrightarrow C$ is constant or a projection to one curve followed by an automorphism. To see this, restrict to one curve factor over the function field of the remaining factors. A nonconstant rational self-map of this curve extends by properness, and has degree one by Riemann–Hurwitz. The automorphism is defined over $\mathbf C$ since the automorphism scheme is finite reduced over this algebraically closed field. A constant restriction factors the original map rationally through the remaining factors, using the rational point of the constant curve given by any complex point. Repeat. A residual nonconstant rational map $S\dashrightarrow C$ would pull back $g$ independent regular differentials. Indeed the map is defined at codimension-one points by properness, differential pullback is injective at the generic point in characteristic zero, and regular one-forms extend over the missing codimension-two set on the smooth surface. This contradicts the choice of $g$.

Now let $X_H\to X_G$ be a morphism over $S$. Each target curve coordinate extends rationally from the dense open domain, so the rigidity assertion applies. A constant $y\in U$ is impossible since there exists $s$ with $p_s(f(y))=0$ and the fibre of $X_H$ there is nonempty. Every source coordinate takes every value in $U$ somewhere: first choose $s$ avoiding the corresponding vanishing and then complete the tuple. Therefore any automorphism occurring must take $U$ into itself and is the identity. We obtain a uniquely specified map from target vertices to source vertices.

A target edge cannot be sent to a single vertex by the exclusion of difference zero. If it is sent to distinct vertices $i,j$ without the forward edge $(i,j)$, choose $x_i,x_j$ with $f(x_j)=f(x_i)+1$. This is possible because $f(U)$ is cofinite in the affine line. A reverse edge is allowed by the value $-1$. Choose $s$ avoiding the two forbidden hyperplanes and complete the remaining coordinates as before. The image violates the edge condition. This proves

$$
 \operatorname{Hom}_S(X_H,X_G)=\operatorname{Hom}_{\mathcal G}(G,H)
$$

naturally, including the empty-graph cases.

For arbitrary vertex sets put $X_G=\varprojlim_{J}X_{G[J]}$ over finite induced subgraphs. These are limits of affine $S$-schemes. Since each finite stage is finitely presented over $S$, the affine-transition limit theorem [Stacks Project, Proposition 32.6.1](https://stacks.math.columbia.edu/tag/01ZB) gives

$$
 \operatorname{Hom}_S(X_H,X_G)
 =\varprojlim_J\varinjlim_I
   \operatorname{Hom}_{\mathcal G}(G[J],H[I])
 =\operatorname{Hom}_{\mathcal G}(G,H).
$$

A map on a finite subgraph uses finitely many image vertices, and compatible choices on all finite subgraphs are exactly a graph map. This finishes the contravariant construction. It still works when an infinite configuration has no complex point.

## 4. Covariant realization by two cubic covers

### 4.1. The covers

Fix a very ample line bundle $L$ on $S$. Choose sections $a,d_0,d_1,b$ of $L$ with smooth irreducible pairwise distinct zero divisors in general position. Write $D_j=(d_j=0)$. Use the two cubic equations in the total space of $L$

$$
 z^3+c_\tau ab\,z-bd_0d_1=0,\qquad
 c_{\mathrm v}=1,\quad c_{\mathrm e}=2 .
$$

Here $\tau$ denotes the vertex or edge type. The covers $Y_\tau$ are finite locally free of degree three. They are integral by Eisenstein at the generic point of $(b=0)$ and local freeness. Both have the zero section over each $D_j$.

The two generic cubic fields are nonisomorphic and have no nonidentity automorphisms over $K=\mathbf C(S)$. To check this, their discriminants in local coordinates are

$$
 -b^2 F_\tau,\qquad F_\tau=4 c_\tau^3 a^3 b+27d_0^2d_1^2.
$$

For fixed general $a,d_0,d_1$ choose $b$ general as well. Each quartic section $F_\tau$ has reduced divisor in codimension one by Bertini applied to the system spanned by $a^3 H^0(L)$ and $d_0^2 d_1^2$. Its base locus is finite and the coefficient of the latter generator can be normalized to $27$ on a dense chart. The divisors are nonempty by ampleness. They share no component by subtraction and the general positions of the four initial divisors. Thus both discriminants are nonsquares and their square classes differ, as can be checked at a prime divisor of each $F_\tau$ with a local trivialization of $L$. Changing trivialization multiplies the discriminant by a sixth power. The discriminant square class is intrinsic to the separable field by change of trace-form basis. An irreducible separable cubic of nonsquare discriminant has Galois closure with group $S_3$, so the cubic field itself has no nonidentity automorphism. This proves the assertion. Consequently even on restriction to a nonempty open subset of the base there is only the identity map between copies of one type and no map across types, by the generic-point assertion and separatedness.

### 4.2. The algebra and its flatness

Take a loopless digraph $G$ with $I=V\sqcup E$ of size at most $\mathfrak c$. Use $s_0,s_1:E\to V$ for the tail and head maps. Each index $i\in I$ has its designated type. Form the complex algebra $W=\mathbf C^I$ of **all** scalar functions on the index set. Take the quasi-coherent algebra $\mathcal B$ which as a module is

$$
 (\mathcal O_S\otimes_{\mathbf C}W)
 \oplus(L^{-1}\otimes_{\mathbf C}W)
 \oplus(L^{-2}\otimes_{\mathbf C}W).
$$

Use the cubic multiplication componentwise, with the scalar tuple $(c_{\tau(i)})$ in $W$. Thus in a local generator $z$ the three summands are the coefficients of $1,z,z^2$. Even for infinite $I$ these tensor products are ordinary algebraic tensor products, so on a trivializing affine open each coefficient tuple is a finite sum of regular functions times scalar tuples. Evaluation on all indices is jointly injective, by expanding any finite sum in a linearly independent list of regular functions.

Define subspaces

$$
 W_j=\{w\in W:w(e)=w(s_j(e))\text{ for all }e\in E\},\quad j=0,1 .
$$

Let $\mathcal R_G\subset\mathcal B$ consist of the sections whose constant coefficients on $D_j$ lie in $\mathcal O_{D_j}\otimes W_j$, for each $j$. These are precisely the equalities of values on the respective zero sections. Since evaluation at $z=0$ on each $D_j$ is multiplicative, this is a quasi-coherent subalgebra. Define $Z_G=\operatorname{Spec}_S\mathcal R_G$, using the empty scheme for $I=\varnothing$.

For flatness choose a simultaneous splitting

$$
 W=W_{01}\oplus U_0\oplus U_1\oplus U_*,
 \qquad W_{01}=W_0\cap W_1,\quad W_j=W_{01}\oplus U_j .
$$

This is elementary linear algebra, valid for arbitrary dimension. The constant-coefficient part of $\mathcal R_G$ is the direct sum of these four spaces tensored respectively with

$$
 \mathcal O_S,\quad\mathcal O_S(-D_1),\quad
 \mathcal O_S(-D_0),\quad\mathcal O_S(-D_0-D_1).
$$

Indeed vanishing on both divisors is vanishing along their sum since there is no common component. The two other coefficient summands are unrestricted. This proves local freeness over the base and degree $3|I|$ in the finite case. Reducedness follows from the joint injection into the coordinate algebras of the integral covers. Finite $Z_G$ is projective over $\mathbf C$ by finiteness over $S$.

In fact the only underlying line bundles used in the algebra are $\mathcal O_S,L^{-1},L^{-2}$. The multiplicity of $\mathcal O_S$ is the dimension of $W_{01}$, the space of functions constant on each connected component of the underlying undirected graph. For a nonempty connected finite graph, $H^0(Z_G,\mathcal O)=\mathbf C$, so $Z_G$ is connected. Furthermore $H^1(Z_G,\mathcal O)=H^1(S,\mathcal O)$ by Kodaira vanishing and duality on the surface. The anchor construction in §2 always gives a connected graph. Thus all finite categories can be represented by connected reduced projective surfaces finite flat over the same $S$ using only the three indicated line bundles. The covers can be reducible and singular.

A graph map $G\to H$ takes an edge to the edge specified by the images of its two ends. Pulling back scalar tuples along the resulting index map preserves the multiplication and the two equalities. This gives a covariant functor $G\mapsto Z_G$.

### 4.3. Recovery of every morphism

Each index $i$ gives a map from its copy of $Y_{\tau(i)}$ to $Z_G$ over $S$ by evaluation. Given a morphism $Z_G\to Z_H$, compose with that map and first restrict over $S^\circ=S\setminus(D_0\cup D_1)$. There the target has the unrestricted algebra $\mathcal B_H$. We show the composite lands in a single copy, including for an infinite target.

The scalar functions $\mathbf C^{I_H}$ act by global functions on the integral source copy over $S^\circ$. Pick a complex point of this copy and evaluate to get a unital character of $\mathbf C^{I_H}$. An injective function $\lambda:I_H\to\mathbf C$ exists by the size bound. If its character value is $\mu$, define the tuple $u$ by taking the reciprocal of $\lambda-\mu$ wherever nonzero and zero elsewhere. Then

$$
 (\lambda-\mu)u=1-\mathbf 1_{\lambda^{-1}(\mu)}.
$$

Thus the character is one on the idempotent of a singleton. This idempotent acts as one on the whole connected source copy. The map therefore factors through this one target copy, since the corresponding direct factor of the algebra on $S^\circ$ is precisely its cubic algebra. The two generic fields force the same type and the identity on that copy. Separatedness extends the equality of the original composite and the designated copy map over all of $S$.

This recovers maps on vertices and edges. To see that they commute with $s_j$, compare the two zero sections over the generic point of $D_j$. The sections of a source edge and its $j$th endpoint agree in $Z_G$. In the target a given edge section there agrees with precisely the vertex section of its $j$th endpoint. Indeed scalar tuples in $W_j$ distinguish the different classes consisting of a vertex together with the edges having it as $j$th endpoint, and the other divisor imposes no condition near that generic point. Therefore the index maps preserve endpoints and come from a graph homomorphism. Joint injectivity of evaluation shows that these index maps determine the whole algebra morphism, including on both gluing divisors. The empty cases are immediate. This proves full faithfulness.

### 4.4. The finite Hom schemes

For finite $G,H$ the functor taking a complex scheme $T$ to the maps $Z_G\times T\to Z_H\times T$ over $S\times T$ is represented by an affine scheme of finite type. Indeed impose unit and multiplication equations in the finite-dimensional space

$$
 H^0(S,\mathcal{H}om_{\mathcal O_S}(\mathcal R_H,\mathcal R_G)).
$$

These linear and quadratic equations represent the functor because all the sheaves are finite locally free, and sections commute with extending the field of scalars to any complex algebra by flatness over $\mathbf C$ (or an affine Čech cover). At a geometric map the tangent vectors over $\mathbf C$ are relative derivations from $\mathcal R_H$ to $\mathcal R_G$ for its given algebra action. They vanish at the generic point since the source algebra there is a finite product of separable fields. They therefore vanish everywhere since $\mathcal R_G$ is torsion-free over $S$. The represented scheme has only finitely many complex points by the graph description and no tangent directions at any of them. Finite type over the algebraically closed field now gives the claimed finite reduced scheme.

## 5. What the two constructions preserve

In the first construction an entire diagram of structures becomes a diagram of configuration spaces in reverse, with each arrow a coordinate selection. In the second construction it becomes a diagram of flat schemes in the same direction. For finite structures this makes the search for homomorphisms itself a finite reduced geometric solution scheme. For instance the endomorphism monoid of any finite structure, including all noninvertible maps and their compositions, is realized by all the endomorphisms over $S$ of a single finite flat reduced cover.

The two constructions use the same freely chosen surface. They vary the objects above the surface. They do not assert that a single finite-type space contains all structures as connected components, or that all infinite models are represented by finite covers. Nor does the construction identify arbitrary relations with unmarked subvarieties on $S$ itself.
