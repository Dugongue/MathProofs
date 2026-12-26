# Canonical diagrams of modules with a moving coefficient algebra

Let $F$ be a fixed coordinatized finite field of order $q$. Given a finite-dimensional associative unital algebra $A$ by structure constants, consider an ordered family of finite-dimensional unital left $A$-modules. Allow the following additional data in any ordered list.

- Module maps between specified modules, including endomorphisms.
- Submodules of specified direct sums.
- $F$-linear subspaces of specified direct sums of spaces $\operatorname{Hom}_A(M_i,M_j)$.

Comparisons use **one common algebra isomorphism** $\sigma$ and one simultaneous invertible $F$-linear map $g_i$ per module satisfying
$$
 g_i(a x)=\sigma(a)g_i(x).
$$
Maps move by $f\mapsto g_j f g_i^{-1}$. Direct sums and subspaces use the induced actions. This includes diagrams with relations, complexes, and exact sequences without any bound on the number of arrows or the ranks of their differentials.

The main parameter on a module is a multiplicity in its head or socle. There is no requirement that the module be semisimple, cyclic or indecomposable. We work with split semisimple quotients. A quotient presentation is auxiliary when simple matrix blocks have size greater than one.

## 1. Parameters and statement

Write $J$ for the radical and assume $A/J=\prod_v M_{m_v}(F)$ in given quotient coordinates. For split basic algebras, where $m_v=1$, no quotient map is needed. Let
$$
 b=\max\left(1,\max_i \min\left\{
 \max_v [M_i/JM_i:S_v],\ 
 \max_v [\operatorname{soc} M_i:S_v]\right\}\right).
$$
Here $S_v$ is the simple at $v$ and $\operatorname{soc} M_i=\{x:Jx=0\}$. Brackets denote multiplicity, not vector dimension. Different modules may use different sides of this minimum.

Use the algebra parameters $p,R$ of [socle corner canonization](../SocleCornerCanonization/README.md). Briefly $p$ is the largest vertex color class after refining by matrix sizes and arrow dimensions. For the intrinsic initial algebra of the basic corner, each homogeneous socle corner gives a quotient by vectors invisible to all two-sided products into that corner. The sum of squares of the generator color dimensions greater than one in this quotient is measured separately at each such top. $R$ is the largest sum rounded up to at least one.

**Theorem 1.** The coefficient algebra and the whole diagram admit a canonical representative, a witness and generators of the full group of joint symmetries in deterministic time
$$
 q^{O(p^4R+p b^2)}N^{O(1)}
$$
for explicit input length $N$. For local algebras with residue field $F$ the bound is $q^{O(R+b^2)}N^{O(1)}$ with $R$ as in [local algebras without an index](../LocalAlgebrasWithoutIndex/README.md). No bound on the dimensions of the relation modules of minimal presentations is used.

**Theorem 2.** If a split basic algebra is fixed with labeled primitive idempotents and no algebra movement is allowed, the same diagram problem takes $q^{O(b^2)}N^{O(1)}$ time without $p$ or $R$. This statement uses a common based coefficient algebra supplied on both sides. The general problem additionally canonizes the coefficient algebra itself.

## 2. Group operations and the coefficient filtration

We specify the prior algorithms used in the proof.

**Small-image principle.** Suppose an explicit matrix group acts faithfully on a family of filtered spaces. Each factor image has size at most $T$, and the filtration and matrices are supplied. Then simultaneous vectors and subspaces in those representations and their invariant subquotients can be canonized under the group, with witnesses and stabilizer generators, in time polynomial in $T$ and the input. The same bound applies to direct sums, duals and two-factor tensor products, replacing $T$ by at most $T^2$.

For vectors this is [small-image matrix canonization, Lemmas 1–2 and Theorem 3](../LocalAlgebrasWithoutIndex/README.md). The faithful matrix action must be retained when passing to a subquotient, even when part of the group becomes invisible on the subquotient. Intersecting a flag with an invariant subspace or projecting it to a quotient yields successive subquotients of single original factors. Concatenation, reversed dual flags and the lexicographic tensor flag give the other assertions.

For a subspace, expose its projections through successive quotients starting at zero. Over an already normalized projection $U$ and with next layer $B$, normalize the kernel $K\le B$ by enumerating its orbit. The extension is a graph modulo $K$ of a map from $U$ to $B/K$ in fixed splitting coordinates. The action on maps is affine, given by $f\mapsto (c f+d)a^{-1}$ with $a,c$ the corresponding linear pieces and $d$ the off-diagonal block restricted to $U$. Normalize the map on the induced filtration of $U$ successively. Once the preceding restriction is fixed, the new possibilities form an affine space with linear part acting on maps from one subquotient into $B/K$. The linear image size is bounded by the product of two factor image orders. The affine procedure of the cited lemmas applies, as in [local orbit subspaces](../LocalOrbitSubspaces/README.md). In a list always retain the full target stabilizer and carry all pending data by a winner. No ordered choice of a basis of the subspace has to be respected.

**Coefficient preparation.** First reduce to a basic corner $C=eAe$ by choosing matrix units, taking one diagonal unit $e_v$ per simple block and setting $e=\sum_v e_v$. Retain the matrix sizes as vertex colors. Write $L=eJe$. Canonize $C$ with its vertex system up to allowed permutations using [socle corner canonization, Sections 2–4](../SocleCornerCanonization/README.md). Take the resulting based algebra and its vertex system as the fixed model and let $H$ be its full vertex-system-preserving group, including allowed permutations. Use deterministic generators from the canonical model.

We need the following feature of that procedure. On $C$ there is an $H$-invariant descending filtration, refining the radical powers, with successive image orders at most
$$
 M=q^{O(p^2R)}.
$$
The filtration is compatible with decomposition into right endpoint spaces $Ce_v$ and left endpoint spaces $e_v C$, meaning every member is a direct sum of its endpoint intersections. Indeed the first filtration is by tails of multidegrees of paths, ordered first by length. Refine each associated degree by intersecting the kernels of its projections onto successive arrays of homogeneous socle quotients, grouped by degree and the colors of the two endpoints of the top. Each array has at most $p^2$ tops. Its action on a single degree is bounded as in Section 4 of the cited result. The kernels respect endpoints since they are intersections of homogeneous pieces of two-sided ideals. Taking their preimages in path tails preserves that property. The action of a strictly filtration-raising linear map is trivial on the original associated pieces when added to the identity. These flags and generators can be fixed from the canonical model alone.

In Theorem 2 take $C=A$, $H=1$ and the radical filtration with $M=1$ and singleton vertex classes. No restriction on its layers is necessary in this case.

## 3. Reduction of modules and choice of covers

Reduction of the system to the corner is literal. Take $eM_i$ at each module, restrict maps to these subspaces and replace a submodule $U$ by $eU$. In the presence of the matrix units, the original module is rebuilt by taking $m_v$ copies of each $e_v M_i$, with matrix entries acting by the corresponding corner maps. The copies are identified by the first-column and first-row units. A submodule is recovered from its first copies by the same operations. Restriction and replication give inverse linear bijections on Hom spaces, hence also on all the indicated Hom subspaces. Multiplicities in the head or socle become dimensions of the corresponding $e_v$ pieces of the corner head or socle, since $JM$ restricts to $L(eM)$ and annihilation is likewise detected on the first copies.

Any equivalence of the original algebra can be adjusted by inner automorphisms to take the chosen matrix units onto their counterparts up to permutation, by [the matrix-unit argument](../RadicalCornerCanonization/README.md). Always adjust the module maps by simultaneous multiplication by the same unit. This preserves every listed condition. It transports a submodule to itself since its inverse is also a unit, and acts trivially on module Hom spaces by linearity over the algebra. Thus the corner comparison loses no equivalences. At the end lift the corner generators by replication and include inner generators paired with their module actions. Algebra unit generators are supplied by matrix group generators and lifts of additive generators of $J^k/J^{k+1}$ as in the cited argument. Omit these inner adjustments in Theorem 2.

Work now over $C$. For each module choose its original side if the maximum head multiplicity is no larger than the maximum socle multiplicity, and otherwise use the dual right module with $(f a)(x)=f(a x)$. The head of this right module is dual to the original socle, since the annihilator of the span of the $f a$ for $a\in L$ consists precisely of vectors killed by $L$. Under equivalence the dual right module moves by the inverse transpose with the same coefficient movement. Keep the original diagrams for later transport, including when endpoint modules have made different choices.

For a chosen left module $Y$ with head multiplicities $h_v$, use
$$
 P=\bigoplus_v (C e_v)^{h_v},\qquad P\longrightarrow Y .
$$
Map the distinguished generators to lifts in $e_vY$ of a basis of the corresponding head. This is surjective by radical nilpotence and induces a head isomorphism. Record its kernel $K\subseteq LP$. For a right module use $e_vC$ and the analogous right radical. Zero modules use empty sums.

The discrete multiplicities must first be put in common coordinates. Under $H$, each vertex orbit has at most $p$ points. Normalize the multiplicity arrays on each orbit by its permutation action, retaining full stabilizers. For subgroups in a matrix representation, orbit search on these arrays takes at most $p!$ trials, and the Schreier generators can be reduced by the small-image operations above. Carry the module structures by the selected coefficient changes. Concretely one transports a representation by precomposing with the inverse algebra automorphism. This makes the original underlying vector identification semilinear for the selected movement. Reuse the surviving subgroup $H_0$ that preserves all arrays. The covers now depend only on these normalized data.

## 4. One group on all covers

Take one cover per chosen module. Use the group $G$ acting on $C$ and the direct list of covers as follows.

1. Lift $H_0$ by applying its element to coefficients and permuting the indicated summands with copy numbers unchanged.
2. On each cover independently take the full group of module automorphisms.

This is exactly the group of tuples of invertible semilinear cover movements with a common coefficient movement in $H_0$. Indeed after removing its indicated lift the movements are linear over $C$. For generators of the second group, take general linear operations on copies of each $Ce_v$ and the kernel on the head. This kernel consists of $1+u$ for $C$-linear endomorphisms with image in $LP$. To generate it, filter endomorphisms by image in $L^j P$. Product of elements of levels $j,k$ is of level at least $j+k$ by $C$-linearity. At every positive level use $1+u$ for prime-field basis lifts of the successive quotient. These are invertible by nilpotence and generate by successive correction. Endomorphism spaces here are given by linear equations. Right covers work identically.

**Lemma 3.** The action of $G$ on the coefficient algebra and covers has explicit invariant flags with each factor image of size $q^{O(p^2R+p b^2)}$ in Theorem 1 and $q^{O(b^2)}$ in Theorem 2.

*Proof.* On one left cover take the sums of copies of the intersections of coefficient filtration members with $Ce_v$. These are preserved by the lifts of $H_0$ and the copy-number groups. If $u$ has image in $LP$, then $u(L^jP)\subseteq L^{j+1}P$, so $1+u$ acts identically on every layer of these flags. More explicitly, on a summand $Ce_v$ each component of $u$ is right multiplication by an element in $e_v L e_w$. Every path of length at least $j$ is taken to length at least $j+1$.

Refine each quotient further by taking successive direct sums over $H_0$-orbits of vertices. Endpoint compatibility guarantees this decomposition. In a single such factor the simultaneous coefficient action is determined by one coefficient layer movement and the vertex permutation there. The copy action costs at most the product of the orders of $p$ groups of degree at most $b$. The image order is bounded by $M p! q^{p b^2}$. In Theorem 2 there is one vertex per orbit and no coefficient action. The proof for right covers uses left multiplication instead. $\square$

## 5. Lifting equivalences and moving the diagrams

Normalize the kernels of the covers in the fixed module order under this one group, using the small-image principle and Lemma 3. This gives the exact comparison on module tuples. Indeed any admissible semilinear module isomorphism lifts to a semilinear map on the chosen covers. After the coefficient lift it is enough to handle a module map over $C$. Lift the images of the distinguished generators to the target cover and apply the corresponding $e_v$ to the lifts. This defines a map out of the direct sum of the $Ce_v$ lifting the given map. It induces an isomorphism on the head, hence is onto by radical nilpotence and invertible by equal dimensions. It carries the source kernel onto the target kernel. The same argument works on the right. Conversely any cover movement preserving these kernels induces the required module equivalence.

In the normalized coordinates take fixed quotient bases. Recover the original sides by duality where indicated. The residual group acts on these modules with filtered layers that are subquotients of the cover layers, or their reversed duals. This statement concerns the **linear actions of the simultaneous group** even though the maps are semilinear over the coefficient algebra. Keep its faithful representation on $C$ and the covers to retain all witnesses.

Use the small-image principle on the remaining data. A linear map is a vector in a two-factor tensor product with a dual. An $A$-linear Hom subspace is transported in the corresponding direct sum of all ambient linear maps. The condition of $A$-linearity is preserved by simultaneous semilinearity. A marked submodule is just a subspace in the direct sum for this normalization. Carry the data after every step. The bounds of Lemma 3 enter only to a fixed power. Quotient bases, projection of all winning movements, and the earlier coefficient identification give the canonical output and its witness.

Every tuple of diagram symmetries on the original modules lifts simultaneously because there is no requirement to choose maps between covers lifting the arrows. Instead the arrows are compared on the actual quotients, where the induced symmetries satisfy their equations. Therefore the projected stabilizer generators give the full automorphism group of the diagram, discarding any cover kernel. Reassemble the matrix copies and include inner movements as in Section 3. These steps prove Theorems 1 and 2. $\square$

### A parameter separation

For the fixed local algebra with radical square zero and radical dimension $n$, the regular module has one-dimensional head and $n$-dimensional socle. Its dual has the opposite pair of dimensions. A list containing both therefore has no uniformly small bound on all heads or on all socles as $n$ increases. The mixed choice still has $b=1$ in Theorem 2. One may also take arbitrary quotients of these regular modules and duals of the quotients, with marked subspaces of maps between them. The parameter depends on how many generators are needed on the chosen side, independently of the number of relations in a quotient.
