# Rank-four relations transfer countable spectra to groups, rings and tensors

## 1. Result and dependencies

Let $T$ be any complete first-order theory of infinite simple graphs. Write $\mathcal I(T)$ for its countable isomorphism types, and put $D=\{0,1,2,\ldots,\aleph_0\}$.

**Transfer theorem.** For each of the following choices there is a complete first-order theory $T^*$ in the indicated language with
$$
\mathcal I(T^*)\ \simeq\ \mathcal I(T)\times D\times D .
$$
This means an explicitly described classification with Borel maps on codes in both directions. The two numbers are dimensions of vector space quotients. No coloring, basis, ordering or chosen system of representatives is part of the output.

1. Pure groups, nilpotent of class two and exponent $p$, for **each odd prime** $p$.
2. Pure groups of class two and exponent four, with every involution central.
3. Pure commutative local rings with identity, residue field $\mathbf F_p$ and maximal ideal $\mathfrak m$ satisfying $\mathfrak m^3=0\ne\mathfrak m^2$, for **each prime** $p$.
4. Two-step nilpotent Lie algebras over $\mathbf F_p$ for each prime. The same multiplication also gives a nonunital associative algebra with all triple products zero.
5. A bilinear map of three vector space sorts over $\mathbf F_p$ with **independent** changes of basis in the three sorts, for each prime. These are algebraic maps on countable spaces, with no topology on the vector spaces.

In the groups, two noncentral elements commute precisely when their images modulo the center span a single line. In particular the commuting relation on noncentral elements is an equivalence relation and all its classes have the same size. The graph is read from equalities of commutators beyond the commuting relation.

Thinness means absence of a perfect set of pairwise nonisomorphic models. The theorem preserves and reflects thinness, and preserves the cardinality of every infinite countable-model spectrum. Thus a thin uncountable complete graph theory gives such theories in **all** five classes. For this application one can use the companion transfer to simple graphs, conditional on the counterexample in [Conant, Freitag, Harrison-Trainor and Terry, Theorem 1.1 and its application](https://hexagonmath.org/pdf/2612.01919v1). The algebraic transfer itself is independent of that preprint.

Mekler's construction already interprets graphs in class-two groups. See [Chernikov–Hempel](https://arxiv.org/abs/1708.03724), especially §2 on transversals and covers. The target here is control of *all* countable models of a complete theory. A faithful coding of individual objects would not establish this. Our construction uses a private two-dimensional space on every edge. A matrix-rank estimate bounds the number of edge relations needed to explain any fixed finite equation. It leaves only two global dimensions free in elementary extensions.

## 2. The graph and the relation space

Replace $G\models T$ by a padded graph $H$. Attach to each vertex, by separate bridge edges, five gadgets indexed by $j=3,4,5,6,7$. Gadget $j$ consists of two vertices joined by three internally disjoint paths of lengths $1,2,j$. The bridge goes to the first of the two vertices. The original vertices are exactly those of degree at least five. All vertices have degree at least two. The attached components are distinguished by size, and fixing the bridge endpoint fixes each path and hence the entire component. Consequently every isomorphism of original graphs lifts uniquely. The padding is a fixed finite collection of copies of the original vertex set with first-order specified edges. The assertion that a graph is such a padding is first-order, by specifying the attached finite components around the high-degree vertices, excluding external neighbors there and requiring that they exhaust the remaining vertices.

Work over $k=\mathbf F_p$. Take a vector space $V$ with the following direct summands.

* One line $k x_v$ for every $v\in H$.
* One plane $M_e$ with basis $y_{e,v},y_{e,w}$ for each edge $e=\{v,w\}$.
* A space $U$ of dimension $d\in D$.

For the alternating construction let $[a,b]=a\otimes b-b\otimes a$ in $V\otimes V$. Write $F(V)$ for the span of these matrices, the usual exterior square in this realization. For the symmetric construction in odd characteristic replace the minus by plus, giving the symmetric square. Rank is matrix rank, intrinsically the rank of the contraction map $V^*\to V$. Every tensor in use has finite support in a basis. Define
$$
r_e=[x_v,x_w]+[y_{e,v},y_{e,w}],\qquad
K_H=\langle r_e:e\in H^{\rm edge}\rangle .
$$
Reversing the order of the endpoints does not change the line. Set
$$
W=(F(V)/K_H)\oplus Z_0,\qquad \dim Z_0=c\in D,
\qquad \beta(a,b)=[a,b]\bmod K_H .
$$
Here and below the span and direct sums are algebraic.

**Rank estimate.** For nonempty finite $S$ and nonzero coefficients $\lambda_e$,
$$
\operatorname{rank}\sum_{e\in S}\lambda_e r_e
=2|S|+\operatorname{rank}\sum_{e\in S}\lambda_e[x_v,x_w]
\ \ge\ 2|S|+2 .
$$
The private planes give separate rank-two blocks. The vertex matrix has a nonzero two-by-two principal minor at either end of any chosen edge, by simplicity of $H$. Thus the edge relations are independent. The rank-four lines of $K_H$ are exactly the lines $k r_e$, and there is no nonzero relation of rank at most three. In the alternating version $\beta(a,b)=0$ is equivalent to linear dependence. In the odd symmetric version the product of any two nonzero vectors is nonzero.

The use of finitely supported matrices matters. Even in infinite dimension the kernel here consists of finite sums, and it will be necessary to prove that elementary extensions retain this property.

## 3. Reconstruction in first-order logic

We start with the two-sorted map $\beta:V\times V\to W$. Write $\pi:F(V)\to W$ for the induced linear map. Although the entire tensor product is not a sort, calculations on bounded-rank tensors of these forms are first-order.

Indeed, a tensor described by a fixed number of vectors and a coefficient matrix can be tested for zero, for rank, or for equality with another such tensor by computing in the span of the listed vectors. Over the fixed finite field all dependence patterns are finite disjunctions of linear tests. Its image under $\pi$ is a linear combination of values of $\beta$. The support of a tensor is the image of contraction, computed by the same finite procedure. Every rank-four tensor of the indicated symmetry is represented on its four-dimensional support. Thus the rank-four projective kernel lines and their support incidences are interpretable without parameters.

Write $S_e$ for the four-dimensional support of a rank-four line. In the constructed model
$$
S_e=kx_v\oplus kx_w\oplus M_e .
$$
Two distinct supports intersect in a line precisely for incident edges, and otherwise in zero. The distinct nonzero intersections give the vertices of $H$ because every vertex has degree at least two. Each support contains precisely two vertex lines, its endpoints. These incidences recover $H$, hence $G$.

The private plane can also be recovered. Take nonzero vectors $a,b$ on the two endpoint lines of a support and a nonzero representative $r$ of its kernel line. There is a unique scalar $\mu$ for which $r-\mu[a,b]$ has rank two. Indeed, in the displayed direct sum the two blocks have rank two each until the vertex block vanishes. The support of the difference is exactly $M_e$, independently of the choices. All these properties are first-order. So is the property that the difference can be written $[u,v]$ with $u,v$ a basis of that plane, as is true in the models constructed here. This last observation ensures the correct form in the symmetric case.

The same construction works in a third variant needed for exponent four. Over $\mathbf F_2$ put
$$
F(V)=\Gamma^2 V=\langle a\otimes a:a\in V\rangle,\qquad
q(a)=a\otimes a\bmod K_H,
$$
where $K_H$ uses the alternating brackets and $W=(F(V)/K_H)\oplus Z_0$. The polar form $\beta(a,b)=q(a+b)-q(a)-q(b)$ is the alternating bracket modulo $K_H$. The matrices in $\Gamma^2 V$ are symmetric, including the diagonal. On any basis they have a basis of diagonal squares and symmetric off-diagonal pairs. A quadratic map with bilinear polar form determines a linear map on $\Gamma^2 V$ by giving the images of these basis tensors. Thus all bounded-rank procedures work using squares and polars, and the rank estimate for $K_H$ is unchanged. In particular $q(a)\ne0$ for $a\ne0$.

### No hidden kernel relations

Let a model satisfy the complete theory of any one of these constructions. The reconstructed graph satisfies the same first-order theory as $G$, and the reconstructed incidence graph is its padding. The individual vertex lines and private planes are jointly in direct sum, by first-order independence for each finite collection. In each variant the following is a first-order scheme indexed by $l$.

> For every $l$ vectors, any tensor of the specified form on their span with zero image is a sum of at most $\lfloor l/2\rfloor$ rank-four kernel tensors.

Use the zero sum when needed. The original model satisfies this by the rank estimate. Equality with the sum is tested on the listed vectors and the boundedly many additional support bases. Therefore in every model the **entire** kernel is spanned by the recovered lines. Any given tensor involves some finite $l$ and is covered by one sentence of the scheme.

Choose a nonzero $x_v$ on each vertex line. Normalize the representative on each edge to have endpoint coefficient one for the chosen order, and choose a private basis realizing its rank-two remainder. Choices on distinct private planes do not conflict. The kernel is now precisely as in §2. Complete the direct sum of supports to $V$, and the image of $\pi$ to $W$. The dimensions
$$
d=\dim V/\sum_e S_e,\qquad c=\dim W/\operatorname{im}\pi
$$
are intrinsic. This gives the claimed normal form in every model, with arbitrary cardinal dimensions allowed for uncountable models. Conversely graph isomorphisms and agreement of these two dimensions give isomorphisms by choosing bases and using the quotient. No choices are needed as extra predicates.

## 4. The converse at the level of complete theories

We show that **all** the countable normal forms with $G\models T$ and $d,c\in D$ have one complete theory. This step is stronger than classifying elementary extensions of a single presentation.

First fix $G$. Take the ultrapower of any of its countable forms by a nonprincipal ultrafilter on $\mathbf N$. The interpreted graph is the corresponding ultrapower of $G$. Both complementary dimensions become $2^{\aleph_0}$, even if they were zero. The upper bound follows from cardinality. For the lower bounds use the following two constructions.

* At coordinate $n\ge1$ take $2^n$ disjoint blocks of $n$ distinct vertex vectors each, indexed by binary strings of length $n$. For each infinite binary sequence use the sum on the block indexed by its initial segment. Any fixed nontrivial linear combination of distinct sequences eventually uses at least $n$ vertex coordinates. It cannot belong to the sum of the reconstructed supports in the ultrapower. Membership would use a fixed finite number of four-spaces, each of which involves just two vertex lines at each coordinate.
* At coordinate $n$ take $2^n$ disjoint blocks of $2n$ vertex vectors. Within a block sum the brackets of $n$ disjoint pairs and take its image in $W$. Again use initial segments. A fixed nontrivial linear combination eventually has a representative $R$ supported on vertices alone of rank at least $2n$. If its class had a representative of rank at most $l$, then their difference in $K_H$ would involve at most $l/2$ edges, by compressing onto the private summands. On the vertex block this difference has rank at most $l$, so $R$ has rank at most $2l$. This contradicts $n>l$. Membership in $\operatorname{im}\pi$ in the ultrapower would supply just such a uniform bound by a finite tensor expression.

Normal form now gives isomorphic ultrapowers for fixed $G$, hence elementary equivalence by Łoś's theorem.

Next let $G\equiv G'$ be countable. Start both forms with $d=c=\aleph_0$. By the [Keisler–Shelah isomorphism theorem](https://encyclopediaofmath.org/wiki/Keisler-Shelah_isomorphism_theorem) take a common ultrafilter $\mathcal U$ on some set $I$ giving isomorphic ultrapowers of the graphs. No restriction to countable $I$ is made. In these ultrapowers both complementary dimensions are $|\mathbf N^I/\mathcal U|$. Indeed take sequences of basis vectors from the original infinite complements, indexed by elements of $\mathbf N^I/\mathcal U$. Distinct indices in any finite list give distinct basis vectors simultaneously on a set in $\mathcal U$. Their linear independence modulo the indicated spans follows coordinatewise, since membership in either span in the ultrapower has a finite witness. Cardinality gives the reverse bound. Normal form again gives isomorphic ultrapowers. Together with reconstruction, this proves the two-sorted assertion and its quadratic version.

## 5. Passing to the languages in the theorem

Each construction below uses the complete theory of one countable example. The indicated intrinsic sorts and maps exist in every model by first-order sentences. We explain why they classify the original structures as well.

### Odd prime groups

With $\beta$ alternating and $p$ odd put on $V\oplus W$ the multiplication
$$
(v,w)(v',w')=(v+v',\,w+w'+\tfrac12\beta(v,v')) .
$$
Bilinearity proves associativity. The commutator $g h g^{-1}h^{-1}$ is $\beta(v,v')$. Its radical is zero, so $W$ is exactly the center and $V$ the central quotient. These elementary abelian groups with their commutator map are interpreted in the pure group.

Conversely, in any model use the same center and quotient. Choose lifts of a basis of the quotient. Every element has a unique normal word consisting of an ordered finite product of powers of these lifts with exponents from $0$ to $p-1$, followed by a central element. Existence and uniqueness follow by projecting to the quotient. Multiplication of normal words is determined by the commutators and the trivial $p$-th powers. Thus the group is determined by the interpreted data. The forward construction is first-order on the bilinear structure, so §4 supplies all dimensions.

### Exponent four

Use the quadratic version in §3. Choose a basis of $V$ with an order and take a bilinear map $f:V\times V\to W$ having $f(u,u)=q(u)$ on basis vectors, with $\beta(u,v)$ strictly above the diagonal and zero below. Then $f(x,x)=q(x)$ for all $x$. The same multiplication formula as above with $f$ in place of $\tfrac12\beta$ gives a group with squares $q$ and commutators $\beta$. It has exponent four and elementary abelian center and central quotient. The rank estimate shows again that the center is exactly $W$ and every noncentral element has order four.

The interpreted quadratic map is intrinsic since central elements square to the identity. Normal words with exponents $0,1$ are multiplied using the specified squares and commutators. This proves uniqueness even with no distinguished basis or order. To see elementary equivalence of the output groups, take a common ultrafilter giving isomorphic ultrapowers of the quadratic structures, already elementarily equivalent by §4. The center, quotient and square map in the group ultrapowers give exactly these ultrapowers. Normal words now give an isomorphism of the group ultrapowers. Thus the choice of $f$ creates no new theory.

### Lie algebras and commutative rings

With alternating $\beta$ take multiplication on $V\oplus W$ given by $(v,w)(v',w')=(0,\beta(v,v'))$. All products are central and all triple products zero, giving the Lie and associative assertions. Recover $W$ as the annihilator and $V$ as the quotient by it. Any linear splitting shows that these data suffice in every model.

For a commutative ring, take the symmetric version in odd characteristic, and the alternating version in characteristic two where it is symmetric. Adjoin an identity to this algebra in the usual way, obtaining $k\oplus V\oplus W$. The ideal $\mathfrak m=V\oplus W$ consists exactly of the nonunits. Its annihilator inside $\mathfrak m$ is $W$, since the radical of $\beta$ is zero. The quotient $\mathfrak m/W$ recovers $V$. In every model the prime field maps isomorphically to the residue field, the ring has characteristic $p$, and $\mathfrak m^2$ annihilates $\mathfrak m$. Any linear splitting of $\mathfrak m\to V$ exhibits the ring as the displayed unitization. Both forward constructions are first-order on the bilinear data.

### Independent input and output bases

Take the alternating version in any characteristic, making two copies $V_1,V_2$ of $V$ and retaining only the bilinear map $B:V_1\times V_2\to W$. There is no named comparison of inputs. For nonzero $x\in V_1$ its right zero space is exactly the corresponding line in $V_2$. Choose any nonzero $a,b$ in the respective inputs with $B(a,b)=0$. There is a definable identification $i:V_1\to V_2$ sending $a$ to $b$. On $ka$ use $i(ta)=tb$. Otherwise define $i(x)$ by the two equations
$$
B(x,i(x))=0,\qquad B(x+a,i(x)+b)=0.
$$
In the original copies, dependence of the respective pairs forces $i(x)$ to be the same nonzero scalar multiple of $x$ as $b$ is of $a$. This proves existence, uniqueness and linearity. The aligned map $B(x,i(y))$ differs from the original by a scalar, absorbed by scaling the output. All these first-order facts about the definitions hold for every such parameter pair in every model. In particular every sentence of the aligned theory holds for every choice because its universally parameterized translation holds in the original structure. This recovers the two-sorted classification. Conversely one can forget the identification by a first-order construction. This proves the assertion for tensors under independent invertible transformations.

## 6. Borel and group-theoretic information

On countable presentations the forward maps are Borel. Use finite linear combinations in enumerated bases. In the quotient remove one private bracket per relation, with the relation itself specifying how to replace it. The construction of the multiplication tables and choice of an enumeration use only countable searches. In reverse, use the first-order interpretations, choosing least representatives of definable equivalence classes in the enumeration. For the tensor version use the first available parameter pair. Membership in a span is Borel by a countable union of finite tests. The assertions that either quotient dimension is at least $m$ are Borel by testing finite lists for independence modulo the span. The normal forms in §3 prove that the resulting maps invert each other on isomorphism classes.

If the output had a perfect antichain, restrict to a Cantor set in it and then to a perfect subset with the same two dimensions. This is possible since the fibers are Borel and there are countably many pairs. On a further Cantor subset the decoded graph map is continuous by Baire measurability and restriction to a comeager set. It is injective there and gives a perfect graph antichain. Conversely fix both dimensions to zero and apply the same continuity argument to the coding map. This proves the thinness assertion.

**Automorphisms.** For the alternating construction, graph automorphisms act functorially by permuting vertices and private vectors with their incidence labels, fixing both complements pointwise. They lift to automorphisms of the odd-prime groups by the displayed group law. Thus the natural map of automorphism groups to $\operatorname{Aut}(G)$ is a split surjection, also for the pointwise convergence topologies.

More explicitly, a linear map on $V$ inducing the identity on the graph must scale each vertex vector by some $\lambda_v\in k^\times$ and preserve every private plane, since the padding has no automorphisms over $G$ and the private planes are intrinsic. The determinant on $M_e$ must equal $\lambda_v\lambda_w$ by the kernel line. These conditions suffice on the sum of supports. On $U$ one may choose an invertible quotient action and an arbitrary linear map into the sum of supports. The action on $\operatorname{im}\pi$ is induced, with arbitrary invertible quotient action on $W/\operatorname{im}\pi$ and arbitrary shear into $\operatorname{im}\pi$. Finally in the odd-prime group one may add any linear map $V\to W$ to the central coordinate. These exhaust the automorphisms above the identity because after removing the induced linear actions on quotient and center the remaining group homomorphism condition is precisely additivity of this last map. The section and the graph projection are continuous since the action on each element or interpreted finite support is determined by finitely many images.

## 7. Finite pieces and arithmetic witnesses

For finite input graphs the same padded construction and the rank-four decoding are exact, using $d=c=0$. If the padded graph has $v$ vertices and $m$ edges the input dimension is $n=v+2m$. The alternating output dimension is $\binom n2-m$ and the symmetric or divided-square output dimension is $\binom{n+1}2-m$. Inclusions of finite induced subgraphs produce inclusions of their vector data. Indeed a relation involving any omitted edge has a nonzero component in its own omitted plane, so the kernel on the smaller input is exactly its old kernel. The canonical countable bilinear data are the directed union of these finite pieces. For the group in exponent four one can take the order in the construction compatibly by restricting a single global order.

Two different questions about finite data should be distinguished. Isomorphism of canonical finite pieces is precisely isomorphism of the finite graphs. In contrast, all countable models of each fixed output theory have the same isomorphism types of finite substructures. Indeed an exact finite table and distinctness of its elements are existential first-order conditions, and the structures here are locally finite. For example a finite list in a class-two group generates only products of bounded powers of its elements and pairwise commutators. Entire countable models need not be isomorphic even when every finite substructure embeds in both directions.

There is a further realization using *any* fixed nonzero integral bilinear map. This construction works directly on spaces of isomorphisms of countable structures, independently of the transfer in §§1–6. It also describes precisely the difference between finite satisfiability and global solvability.

### Arithmetic realization theorem

Fix a nonzero bilinear map $B:X\times Y\to Z$ on finite-rank free abelian groups. Use systems of the form
$$
\sum_{i,j} n_{ij} B(x_i,y_j)=z
$$
with integer coefficients, $z\in Z$, and unknowns ranging over $X,Y$. There may be countably many equations, each with finite support. There are no named inputs to $B$ in the equations. Use the product topology with discrete coordinate groups.

For every closed $F\subseteq\mathbf N^{\mathbf N}$ specified by forbidden finite strings, there is such a system whose solution space, **after normalization of a single frame and passage modulo the two radicals**, is homeomorphic to $F$. The projection has a continuous section. The full solution space is a product of $F$ with a discrete frame space and a product of discrete radical groups. For a fixed $B$ the construction is uniform in the forbidden strings after fixing the finite algebraic data below. No number-field undecidability or Diophantine definition of the integers is needed.

We use the frame approach of [*Manin's bilinear conjecture and the decidability of map extension*, §2](https://hexagonmath.org/pdf/2612.00484v2). Here the arithmetic will take place in an idempotent corner of the adjoint ring, and the only infinite tests will be expressed as countably many finite equations.

**Frame.** Divide out the left and right radicals, obtaining free lattices $L,M$ since the radicals are saturated. In calculations write $B$ also for the induced map. Choose bases $l_i,m_j$ of the quotients and include frame unknowns $a_i,b_j$ with
$$
B(a_i,b_j)=B(l_i,m_j).
$$
The right sides are fixed outputs. Modulo radicals the frame gives endomorphisms $A,C$ taking the chosen bases to the listed elements. Nondegeneracy in each argument gives injectivity over $\mathbf Q$. In fact both endomorphisms are lattice automorphisms. Embed $L_{\mathbf Q}$ by contraction into $\operatorname{Hom}(M_{\mathbf Q},Z_{\mathbf Q})$. In this embedding $A^{-1}$ acts by precomposition with $C$, since $B(A^{-1}u,v)=B(u,Cv)$. All eigenvalues of $A^{-1}$ are algebraic integers. Its rational determinant is therefore an integer, forcing $\det A=\pm1$. The same proof applies to $C$. Normalize all unknowns modulo radicals by applying $A^{-1}$ or $C^{-1}$. This preserves every equation.

**Ring coordinates.** Use the associative unital ring
$$
R=\{(S,S^*):B(Su,v)=B(u,S^*v)\text{ for all }u,v\},
$$
with integral endomorphisms of $L,M$ and product $(S,S^*)(T,T^*)=(ST,T^*S^*)$. It is a nonzero finite-rank free abelian group additively. For each ring variable use one list of left and one list of right columns. In the normalized frame they are $S l_i,S^*m_j$. Enforce adjointness by pairing each column against a frame element on the other side. All ring equalities can be checked on the pairings $B(Sl_i,m_j)$ by nondegeneracy. In particular encode $U=ST$ by
$$
B(Ul_i,m_j)=B(T l_i,S^*m_j).
$$
These displays denote column variables and frame entries, never a variable product inside an input to $B$. Fixed ring elements can be entered by their fixed outputs on the frame. Intermediate ring calculations use a fresh variable per operation, uniquely determined after normalization. This also proves that no hidden witnesses remain beyond the frame and radical coordinates.

Choose a nonzero idempotent $e\in R$ minimizing the rank of its left image. This choice exists since the identity qualifies and the left representation is faithful. An idempotent $f$ with $ef=fe=f$ is zero or $e$, for otherwise $e=f+(e-f)$ is an orthogonal sum with two positive ranks. Thus the equations
$$
f^2=f,\qquad ef=fe=f
$$
give exactly the bits $0,e$. Moreover $e\notin 2R$. Its integral left map is the identity on a nonzero direct summand, and hence cannot have every matrix entry even. The construction only needs a choice for the fixed $B$.

**One choice from a countable list.** To encode one natural number use bits $u_j,b_j$ and ring variables $s_j$, for $j\ge0$, with
$$
u_0=e,\qquad u_{j+1}+b_j=u_j,\qquad s_j=u_j+3s_{j+1}.
$$
The bits permit one transition from $e$ to zero, after which the sequence stays zero. If no transition occurs, iteration gives
$$
2s_0+e=3^n(2s_n+e)
$$
for every $n$. The intersection of $3^n R$ is zero, contradicting $e\notin 2R$. Thus exactly one $b_j$ is $e$. Conversely a choice of this index determines all variables uniquely, since the zero tail forces the corresponding $s_j$ to vanish and the recurrence then runs backwards. In particular the index is read continuously by searching for the unique hit.

Use one such system per coordinate. To forbid the string $(j_0,\ldots,j_{k-1})$ set the product of the corresponding $k$ hit bits to zero, using the empty product $e$ at $k=0$. Each assignment in $F$ now supplies unique normalized coordinates. They depend continuously on the assignment because each coordinate uses only finitely many input indices. The inverse is continuous by the hit searches. Finally choose additive splittings of the quotient lattices once. The two frame automorphisms together with arbitrary radical entries on every variable recover all unnormalized solutions by the inverse coordinate change. This gives the claimed product description and continuous section, using the identity frame and zero radical entries for the section.

## 8. What finite tests and congruences forget

The following strengthening lets every finite test succeed, uniformly.

For a tree $T_0$ of finite strings of natural numbers, first replace it by a tree $T_1$ in which branch codes beginning with $0$ continue in $T_0$, and for each $m\ge1$ there is also the string consisting of $m$ followed by $m$ zeros, together with all its prefixes. The extra strings supply arbitrarily long nodes but no new infinite branches. The path space of $T_1$ is homeomorphic to that of $T_0$.

Use §7 on the forbidden strings of $T_1$. This is continuous in the tree code. Allocate the same finite block of multiplication equations for each possible string and impose the final zero condition only on a forbidden string, using a tautology in its place otherwise. Every finite subsystem now has an integral solution. Indeed take a node longer than every string tested in that subsystem, extend it arbitrarily to a sequence of integers and use the corresponding hit assignments. One may satisfy all the arithmetic wiring at once. Only the finitely many final prohibitions have to be checked.

In particular the whole system has a simultaneous solution over $\widehat{\mathbf Z}$ by compactness of the product of the profinite coordinate spaces and closedness of each equation. Thus it has compatible solutions modulo all integers and solutions over every $\mathbf Z_\ell$. This holds even with the identity frame and zero radical coordinates. Global integral solvability is still exactly existence of an infinite branch. Therefore integral solvability of countable systems is complete analytic under continuous reductions from zero-dimensional Polish spaces, even on this explicit family passing every finite and profinite test. Here the ambient space of systems is a sequence space of finite equations with the discrete topology on each equation. Solvability is analytic by projection of the closed set of system-assignment pairs. Hardness uses the classical completeness of ill-founded trees (Kechris, *Classical Descriptive Set Theory*, Theorem 27.1). This is a statement about countably many constraints. The construction does not collapse these constraints to a finite system.

**Isomorphism spaces.** For structures $M,N$ on $\mathbf N$ use the closed set of interleaved sequences for a function and its inverse which preserve and reflect the atomic diagram. A violation of the inverse laws or the atomic diagram is detected by a finite initial segment. One can use the tree of prefixes passing all checks available by their length, checking only the first finitely many symbols at a time in a countable language. This coding is Borel in $M,N$ and continuous in the usual diagram topologies with a fixed finite inspection schedule. Its paths are homeomorphic to $\operatorname{Iso}(M,N)$ with the pointwise topology. All constructions above preserve that space after normalization. Composition and inversion are recovered continuously by decoding the functions, composing or inverting them, and re-encoding.

Apply this to any output theory in §1 with thin uncountable spectrum. Every pair of countable presentations gives a system passing all finite and profinite tests. Global integral solvability of these systems, as a relation on presentations, is an analytic, non-Borel equivalence relation with uncountably many classes and no perfect antichain. Indeed it is exactly isomorphism. If it were Borel, the [Silver dichotomy](https://pma.caltech.edu/documents/5616/combinatorics20book.pdf#page=43) would yield a perfect antichain. One can work with a compatible Polish refinement on the model space and restrict to a Cantor subset of continuity for the identity into the original coding space. Consequently even a Borel test on these presentations cannot recover the global answer. The complete analytic complexity assertion applies to the unrestricted tree family. The thin relation needs only the non-Borel conclusion.


The accompanying [finite check](Check.py) enumerates relation spaces for four small graphs of minimum degree two over the indicated prime fields, checks recovery of the incidence graph, and tests the hit recurrence on a finite range. These examples illustrate the rank and divisibility arguments. The proofs of the spectrum and complexity statements are independent of them.
## 9. A one-unit tensor-rank test for the finite stages

We give a second, different tensor construction. Its purpose is to retain the **space of finite choices** in a distinguished chart. Rank on its own remembers only whether the space is empty.

For finite graphs $G,H$ of the same size introduce entries $z_{ij}$ of a permutation matrix. Impose idempotence, pairwise orthogonality within every row and column, and every row and column sum equal to one. Set $z_{ij}z_{kl}=0$ whenever the adjacency of $i,k$ differs from that of $j,l$. These integral quadratic equations represent the finite constant scheme of graph isomorphisms. Indeed in any commutative ring the products $\prod_i z_{i,\sigma(i)}$ are pairwise orthogonal idempotents summing to one by expansion of the row sums. Terms with repeated targets vanish by column orthogonality and terms violating adjacency also vanish. Each entry is the sum of the surviving idempotents for the permutations taking $i$ to $j$, by expanding the other rows. Conversely such a partition of one recovers the matrix. Unequal sizes use the inconsistent equation $1=0$. Exactly the same one-hot description works for any specified finite set of partial choices, using one idempotent per allowed choice. Maps of finite sets induce morphisms by summing idempotents on the fibres.

Here is the relevant construction from *When tensor rank can exceed a flattening rank by only one*, §§2–3, included to make the arithmetic uniformity explicit. Let there be $n$ scalar variables. Homogenize each quadratic test bilinearly by replacing $1,z_i,z_i z_j$ by $x_u y_u,x_i y_u,x_i y_j$. Include the ties $x_i y_u-x_u y_i$. Write the resulting forms as $B_h=\sum_{i,j\in I} b_{hij}x_i y_j$, where $I=\{u,1,\ldots,n\}$ and $1\le h\le m$. Use matrices indexed by $0$, $I$ and $m$ additional indices $s_h$. The slice space is
$$
t=M_{00},\quad M_{0u}=M_{u0}=t,\quad
M_{0s_h}=M_{s_h0}=0,\quad
M_{s_hs_h}=-\sum_{i,j\in I} b_{hij}M_{ij}.
$$
On the locus of vanishing two-by-two minors with $t=1$, one has $M_{ij}=M_{i0}M_{0j}$ everywhere. The ties and remaining tests give exactly the initial scheme, with polynomial inverse. This holds even over nonreduced rings.

At $t=0$ a free basis consists of the units in row or column zero at variable indices, every unit off row and column zero involving an extra index other than an extra diagonal, and the outer products
$$
\left(e_i+\sum_h e_{s_h}\right)
\left(e_j-\sum_h b_{hij}e_{s_h}\right)^{\mathsf T}
\qquad(i,j\in I).
$$
Indeed the last products supply the ordinary block and required extra diagonal, leaving only the stated free units. Adjoin $E_{00}+E_{0u}+E_{u0}$ to form $r=1+2n+(n+1+m)^2-m$ independent slices. This last slice is a sum of two outer products with a unit minor of size two. Over any field tensor rank lies between $r$ and $r+1$. Rank $r$ requires a rank-one basis of the slice space by flattening, hence a member with $t\ne0$ which normalizes to a solution. Conversely a solution replaces the final slice by an outer product modulo the first $r-1$ slices.

For these finite choice schemes the same answer holds over **every nonzero commutative ring with identity**. A choice gives an integral normalized point and the upper bound $r$ over every ring. If there is no choice the rank over every field is $r+1$. Reduction to any residue field gives the necessary lower bound in either case. Thus this one-unit gap and the normalized chart simultaneously retain nonemptiness and the scheme of choices.

For the isomorphism tree in §8 take at level $n$ the finite set of surviving prefixes with all indices below $k$. The normalized charts just constructed encode these sets, with the inclusions for increasing $k$ and truncations for decreasing $n$ transported by their canonical identifications. Over any fixed field, first take the union in $k$ at each level with the discrete topology, then the inverse limit in $n$. The result is the original isomorphism space, homeomorphically. In the padded tree every level is nonempty for sufficiently large $k$ even for nonisomorphic inputs. The compatibility maps are essential. The construction asserts no reduction of an infinite branch test to a single finite tensor rank.
