# Prescribed Galois descent for graph and determinant-one tensor isomorphism

## The result

Let \(K/k\) be a finite Galois extension with group \(G\), and let \(C\) be a finite nonempty set of colors. For every subgroup \(H\le G\) specify an equivalence relation \(\sim_H\) on \(C\). Suppose that

- \(\sim_H\) depends only on the conjugacy class of \(H\).
- \(\sim_H\) refines \(\sim_J\) whenever \(J\le H\).
- \(\sim_1\) has one class.

There is an ordered three-tensor \(T_X\) over \(k\) for each \(C\)-colored complete graph \(X\) on \(n\ge 3\) vertices. All these tensors are concise and absolutely indecomposable. For each \(n\) they lie in one geometric special-linear orbit.

Let \(E/k\) be any field extension. Embed \(K\) in a common overfield with \(E\) and let \(H\le G\) be the image of \(\operatorname{Gal}(KE/E)\) by restriction to \(K\). For graphs \(X,Y\) on the same number of vertices, both ordinary tensor isomorphisms and determinant-one tensor isomorphisms over \(E\) map onto the set of graph isomorphisms after forgetting the color distinctions inside each \(\sim_H\)-class. Every tensor isomorphism induces exactly one such graph isomorphism. Each fiber has the explicit description below. If \(E\) is finite, every ordinary fiber shrinks by the same explicit factor on imposing the three determinant conditions.

An ordinary tensor isomorphism uses an invertible linear map in each of the three ordered modes. A determinant-one isomorphism requires each of those three maps to have determinant one in the given tensor coordinates. The output consists of the tensor entries in standard vector spaces. It supplies no marked basis lines, colored subspaces, graph vertices, or volume forms as additional input. When \(\sim_G\) is discrete, base-field isomorphism recovers the original colored graph problem. In particular, using two colors for edges and nonedges gives ordinary Graph Isomorphism.

The earlier Lens incidence construction handled a two-color Frobenius test for a squarefree union of divisibility progressions. The project also realized all binary finite-field spectra and all binary subgroup downsets by ordinary étale multiplication tensors. The present scope is simultaneous graph-color profiles for arbitrary finite Galois groups, absolute indecomposability, and exact ordinary and determinant-one transporter fibers. [Lens incidence descent](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/ComplexityLensIsomorphism/Descent.md) · [Finite-field spectra](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/OptimalMaxRankAndDescent/ExtensionSpectra.md) · [Binary subgroup downsets](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/SimultaneousComputabilityAndGrochow/ArithmeticTI.md)

## 1. Realizing the subgroup profile by finite sets

For a finite \(G\)-set \(P\) let \(m_H(P)=|P^H|\) be its mark at \(H\). One transitive \(G\)-set \(G/J\) for each conjugacy class of subgroups gives a basis of the free abelian group of virtual \(G\)-sets. Order these conjugacy classes by subgroup size. The mark matrix with entries \(m_H(G/J)\) is triangular in that order. An entry is zero unless \(H\) is contained in a conjugate of \(J\), and equal sizes require conjugacy. At \(J=H\) the diagonal entry is \([N_G(H):H]\). Thus the matrix is invertible over \(\mathbb Q\).

At every \(H\), assign distinct integer labels to the \(\sim_H\)-classes. Use label zero at \(H=1\). For each color \(c\), the resulting mark vector is realized by a rational virtual \(G\)-set. Multiply all these vectors by one positive integer to clear all denominators in the orbit coefficients. Then add one common combination of the transitive \(G\)-sets, with enough copies of each orbit to make every coefficient nonnegative. This produces actual \(G\)-sets \(P_c\), all of the same cardinality by the identity mark. Both operations preserve equality and inequality of the marks at every subgroup.

The same triangular-matrix argument for \(H\) shows that two finite \(H\)-sets are isomorphic exactly when they have the same marks at every subgroup of \(H\). Therefore
\[
P_c|_H\simeq P_b|_H
\quad\Longleftrightarrow\quad
c\sim_H b .
\]
For the forward implication compare marks at \(H\). For the reverse implication use refinement to compare marks at all subgroups of \(H\). Conversely the isomorphism relations on restrictions of any equal-size family of \(G\)-sets satisfy the three hypotheses, by restriction of equivariant maps, conjugation, and equality of sizes. Thus these hypotheses characterize the possible block profiles.

Replace every \(P_c\) by two disjoint copies of itself and add a common fixed point. Both operations preserve the profile, by comparing marks again. Add further common fixed points if needed so the common size \(N\) is at least three. Every group element now acts by an even permutation on each \(P_c\), and every \(P_c\) has a \(G\)-fixed point.

## 2. The common tensor and descent

Make a simple graph \(D\) with the \(n\) graph vertices as hubs. For each unordered pair \(B\) of hubs, add \(N\) twin vertices, each adjacent to both hubs of \(B\), with no other edges. The hubs have common degree \(D_0=N(n-1)>2\) and twins have degree two. The graph is connected.

Take the three modes over \(K\) with bases indexed by the vertices \(v\), the edges \(e\), and the incidences \((v,e)\) of \(D\). The common tensor is
\[
T_*=\sum_{v\in e} u_v\otimes w_e\otimes z_{v,e}.
\]
For the graph \(X\), let \(G\) fix each hub and act on the twin block for \(B\) by \(P_{c_X(B)}\). Use an arbitrary enumerated identification between that \(G\)-set and the \(N\) template twins of \(B\). This induces actions on the edges and incidences. Combine each basis permutation with the action on the field \(K\) to get semilinear actions. Their diagonal action fixes \(T_*\), which therefore descends to a tensor \(T_X\) on the three \(k\)-spaces of invariants.

For these modes, descent can be seen directly. In a permutation basis, the invariant vectors on a \(G\)-orbit are determined by the coefficient at one index \(a\), which can be any element of the intermediate field \(K^{G_a}\). The natural extension of this invariant space from \(k\) to \(K\) gives the whole orbit space. In fact a power basis for a primitive element of \(K^{G_a}/k\) gives, after extending scalars, the matrix of its distinct conjugates to successive powers. The resulting Vandermonde matrix is invertible. This proves that the three invariant spaces recover the split template after scalar extension, and the same argument on the tensor product identifies the descended tensor.

Fix an ordering of each of the three template bases. Every \(g\in G\) acts evenly on the vertex basis, by the choice of \(P_c\). It acts evenly on edges because each twin block contributes two copies of its permutation, one for each adjacent hub. It acts evenly on incidences because the incidences are two equivariant copies of the edges, distinguished by the hub and twin ends. Consequently the three ordered top exterior products are invariant and descend to volume elements on the three \(k\)-spaces. Choose a \(k\)-basis in each space with the designated top exterior product, by rescaling the last vector of any basis. Output \(T_X\) in those coordinates. This is a choice of output coordinates. The isomorphism problem itself includes no exterior-power marks in addition to its determinant-one condition.

For fixed \(K/k\) and a fixed color profile, all orbit field bases, field actions and color actions can be fixed once. The three mode dimensions are \(O(n^2)\). Over a fixed finite base field, or over \(\mathbb Q\) with the extension fixed, the construction gives a polynomial-size explicit tensor and a polynomial-time reduction in the corresponding finite-field or rational bit encoding. The orbit fields and their basis changes come from finitely many fixed blocks. After the block changes the volume correction is a nonzero scalar formed from their determinants and their ordering signs, so it has polynomial bit length in the rational case.

## 3. Recovering the unmarked graph from a tensor transporter

Over any field on which the template is split, the third slice space is
\[
S=\operatorname{span}\{u_v\otimes w_e:v\in e\}.
\]
Its left idealizer consists of the linear maps \(A\) with \((A\otimes 1)S\subseteq S\), and its right idealizer is defined using the second factor. Both are full diagonal algebras in the template bases. For the left idealizer, an off-diagonal entry from \(v\) to \(v'\) could occur only if every edge incident to \(v\) is also incident to \(v'\). This cannot happen for distinct vertices since the graph is simple and every degree is at least two. For the right idealizer an off-diagonal entry requires containment of distinct two-element endpoint sets, which is also impossible.

A tensor transporter conjugates these two algebras. Their primitive idempotents are the coordinate-axis projections, so the first and second maps are monomial. Their permutations preserve the incidence support, which says that they come from a single automorphism of \(D\). In particular the vertex permutation preserves the hubs, the twins and each pair-indexed twin block up to the induced hub permutation. Conversely any automorphism \(\pi\) of \(D\), vertex scales \(a_v\ne0\), and edge scales \(b_e\ne0\) yield a unique tensor transporter. The third map sends the incidence basis vector to its permuted incidence vector with scale \((a_vb_e)^{-1}\). This follows by comparing coefficients against the two surviving axis bases in \(T_*\). Thus the relevant axes are recovered intrinsically from the unmarked tensor.

The template is concise in every mode because the nonzero rows of each flattening have mutually disjoint supports. It has scalar centroid over an algebraic closure. Indeed if the first and second endomorphism actions agree on \(T_*\), comparison of each independent incidence coefficient gives
\[
A u_v\otimes w_e=u_v\otimes B w_e \qquad (v\in e).
\]
It follows that the two endomorphisms scale each paired line by the same scalar. Connectedness of the vertex–edge incidence graph makes the scalar constant. Conciseness then forces the third action to be by that same scalar. A nontrivial direct sum decomposition would give a nontrivial idempotent in the centroid by the three projections onto a summand, so the tensor is absolutely indecomposable.

## 4. Ordinary and determinant-one fibers over any extension

Over \(KE\), write a transporter in the template coordinates as in the preceding section. It descends to \(E\) exactly when it intertwines the two \(H\)-semilinear actions. Equivalently, \(\pi\) is equivariant and the source scales satisfy \(a_{hv}=h(a_v)\) and \(b_{he}=h(b_e)\). The isomorphism criterion for \(H\)-sets now gives the precise graph condition. For an allowed hub permutation \(f\), the independent choices of \(\pi\) on the twin blocks are the \(H\)-set isomorphisms
\[
P_{c_X(B)}|_H\longrightarrow P_{c_Y(f(B))}|_H .
\]
After each such choice, the vertex and edge scales are independent in the ordinary fiber, with a representative for an \(H\)-orbit \(O\) taking its value in \((KE)^{H_a,\times}\), the units of the fixed field of the stabilizer of any chosen index \(a\in O\). The remaining values on the orbit are its Galois conjugates. This is a complete parameterization, with one inverse obtained by reading the permutations and scales on the intrinsic axes. Different embeddings of \(K\) in a common overfield change the subgroup convention only by conjugacy and leave the color prescription unchanged.

Write \(\epsilon_V,\epsilon_W\) for the vertex and edge permutation signs, viewed as scalars in \(E\). On incidences the permutation has sign one since it induces the same edge permutation in the hub-end and twin-end copies. The descended volume conventions make the three determinants equal to the following template expressions:
\[
\epsilon_V\prod_v a_v,\qquad
\epsilon_W\prod_e b_e,\qquad
\prod_v a_v^{-\deg(v)}\prod_e b_e^{-2}.
\]
Require the first two to be one. Since the twins have degree two and both signs square to one, the last determinant is one exactly when
\[
\left(\prod_{v\text{ a hub}}a_v\right)^{D_0-2}=1.
\]
Every equivariant \(\pi\) admits these choices over \(E\). Set all hub scales to one, set \(a_v=\epsilon_V\) at one \(H\)-fixed twin, and set \(b_e=\epsilon_W\) at one \(H\)-fixed edge. Set all other scales to one. Such a twin and its two edges exist because the palette sets have a \(G\)-fixed point. This proves the ordinary and special-linear equivalences over every extension. At \(H=1\) all graphs of the same order give the same geometric special-linear orbit.

For an exact finite-field count, write \(|E|=Q\), and let \(c_j(B)\) count the length-\(j\) orbits in the source twin block at \(B\) under the cyclic Galois group \(H\). An admissible \(f\) has
\[
L_{\rm GL}(X,E)=(Q-1)^n\prod_B\prod_{j\ge1}
 \left(j^{c_j(B)}c_j(B)!\,(Q^j-1)^{3c_j(B)}\right)
\]
ordinary lifts. The permutation term counts the centralizer choices for every cyclic \(H\)-set. Each twin orbit gives one vertex orbit and two edge orbits, with one independent nonzero scale in \(\mathbb F_{Q^j}\) per orbit. There are also the \(n\) fixed hub scales.

The special-linear fiber size per admissible \(f\) is
\[
L_{\rm SL}(X,E)=
\frac{\gcd(Q-1,D_0-2)}{(Q-1)^3}\,L_{\rm GL}(X,E).
\]
To see this fix a compatible permutation. The product of the hub scales can be any element of \(E^\times\) and all values occur equally often. Its root-of-unity condition keeps the fraction \(\gcd(Q-1,D_0-2)/(Q-1)\). For any chosen hub scales the other two determinant conditions each impose an independent equation onto \(E^\times\). A free scale at a fixed twin supplies the needed vertex product, and a free scale at a fixed edge supplies the edge product. The two equations keep a fraction \((Q-1)^{-2}\). This argument applies also in characteristic two.

Multiplying either fiber size by the number of color-coarsened graph isomorphisms gives the raw transporter count. In particular, whenever all colors coalesce, both counts at that extension depend only on \(n\) and the prescribed data, even when the source and target are nonisomorphic over the base field.

## 5. Two consequences

### Every nested finite-field color spectrum

Take \(k=\mathbb F_q\), \(K=\mathbb F_{q^M}\). The restriction image for \(E=\mathbb F_{q^m}\) is the subgroup generated by the \(m\)-th power of Frobenius, which depends only on \(d=\gcd(m,M)\). Thus one may prescribe a color partition at every \(d\mid M\), refined at \(d\) relative to \(e\) whenever \(d\mid e\), with the one-class partition at \(M\). These choices give exactly the resulting family of graph equivalences and transporter fibers at every extension degree. For two colors, any collection of divisibility progressions can be prescribed if their union is nonempty and their generators divide \(M\). A partition need only coalesce at multiples of a prescribed composite divisor, so simultaneous divisibility requirements and prime-power requirements are included.

### Rational Graph Isomorphism hidden at every completion

Use \(K=\mathbb Q(\sqrt{13},\sqrt{17})\) and \(G=C_2\times C_2\). This is biquadratic because neither radicand nor their product is a square. Let the two colors be represented by the following \(G\)-sets of size seven:
\[
P_0=(G/1)\sqcup 3(G/G),
\qquad
P_1=\left(\bigsqcup_{\substack{J\le G\\ |J|=2}}G/J\right)\sqcup (G/G).
\]
Over \(G\) the two sets are inequivalent by their orbit sizes. On each order-two subgroup they both have three fixed points and two two-point orbits. Both already have an even action and a global fixed point. For the regular orbit each nonidentity element is a product of two disjoint swaps. In the union of the three index-two coset sets each nonidentity element swaps the points of precisely two coset sets. Hence no doubling or padding is needed here.

Every decomposition group at a completion of \(\mathbb Q\) is proper in \(G\). At \(13\), the other radicand \(17\) is a nonzero square modulo \(13\), and at \(17\) the radicand \(13\) is \(8^2\) modulo \(17\). Hensel's lemma splits one quadratic at each place. At \(2\), \(17\equiv1\pmod8\) is a square in \(\mathbb Q_2\). At all other finite places the quadratics are unramified or trivial, so the local compositum is unramified with cyclic Galois group. Both radicands are positive, so the real place splits entirely. The local action of \(\operatorname{Gal}(K\mathbb Q_v/\mathbb Q_v)\) is the decomposition subgroup for the chosen embedding.

Encode edges and nonedges by the two colors. For every \(n\ge3\), all tensors obtained from \(n\)-vertex graphs are equivalent by determinant-one maps at every completion of \(\mathbb Q\). Over \(\mathbb Q\) they are equivalent, even by ordinary invertible maps, exactly when the input graphs are isomorphic. Every graph isomorphism lifts to a rational determinant-one transporter. Thus no family of completion tests, even the family of all completions, separates the raw rational orbit classes in this construction.

The single local determinant-one class at graph order \(n\) contains at least \(2^{\binom n2}/n!\) distinct rational ordinary orbits, since this is a lower bound on the number of graph isomorphism classes. Its maximum mode dimension is \(28\binom n2\). Thus the local class contains exponentially many rational ordinary orbits in that dimension for large graph order.

The project has earlier all-place ordinary and determinant-one failures for geometrically diagonal tensors. The family above puts the entire graph-isomorphism problem inside one local class of absolutely indecomposable tensors, with exact recovery of rational graph transporters. [Earlier ordinary tensor genera](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/MatrixCongruenceAndPrimeGenera/GENUS.md) · [Earlier determinant-one local–global theorems](https://github.com/Dugongue/MathProofs/blob/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531/DiagonalTensorLocalGlobal/RESULTS.md)

## Verification scope

The results above are deductive written proofs. The project sources supply the earlier ordinary incidence-tensor and spectrum comparisons. This proof establishes the subgroup-profile realization, the explicit determinant-one construction and counts, and the rational family with full local equivalence. It provides no Lean-checked declaration for those new claims, and makes no claim about external priority.
