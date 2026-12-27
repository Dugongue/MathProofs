# Equality of analytic sets in four-dimensional face orders

Here is a family whose **abstract** face orders remember arbitrary analytic subsets of Cantor space. The parameter can be a single price on a fixed exposed face. No continuity, measurability or preservation of coordinates is imposed on an isomorphism.

**Theorem 1.** There is a computably continuous family $T\mapsto K_T$ of four-dimensional convex bodies, with Hausdorff distance on bodies and bitwise coding of trees, such that
$$
 \mathcal F(K_T)\cong\mathcal F(K_S)\quad\Longleftrightarrow\quad
 \operatorname{proj}[T]=\operatorname{proj}[S].
$$
Here $\mathcal F$ is the inclusion order of all faces. All nonempty proper faces are exposed points or exposed segments. The same equivalence holds for isomorphism of the ordinary edge graphs on extreme points. The projections are onto Cantor space from trees on pairs of binary and natural-number strings of equal length.

Consequently every analytic equivalence relation on a standard Borel space Borel-reduces to these isomorphism problems. On the displayed family, isomorphism is $\boldsymbol{\Pi}^1_2$-complete even with **one body fixed**. The completeness upper bound refers to inputs given by their parameters. We make no corresponding upper-bound assertion for all convex bodies.

**Theorem 2.** A single computably compact six-dimensional convex body has **every** nonempty compact convex subset of the four-cube up to affine isomorphism as a maximizing face for a fixed functional plus one varying real multiple of a second fixed functional. The reduction from $T$ to prices for $K_T$ is continuous. Even on a particular computable sequence of **rational** prices, isomorphism of the selected face order to one fixed selected face order is lightface $\Pi^1_2$-complete.

This holds inside the sum-optimal face of one finite undirected vector-linear index coding problem and inside the minimizing face of a single flag of **eight** nested dimension observations on **five** subspaces, with the field conventions in §4. The price optimization is relative to that first face.

## 1. Compact graphs that forget the witnesses

Let $C=2^{\mathbb N}$ and $D=\mathbb N\cup\{\infty\}$ with its convergent sequence topology. Write $A_T=\operatorname{proj}[T]$. We allow arbitrary bit tables for $T$ and require membership at every prefix, including the empty prefix, thus implicitly closing the code downwards by discarding nodes with missing ancestors.

Make one label vertex for each element of $D$. Make two compact families of witnesses:
$$
 (x,u,w)\in C\times C\times C,\qquad
 (x,j,w)\in C\times D\times C .
$$
Use disjoint copies. The coordinate $w$ plays no role in any test. Give **every** witness an edge to the label $\infty$ and an edge to label $2i$ exactly when $x_i=1$.

For a first-family witness parse $u$ into successive blocks $1^n0$. A final infinite run of ones yields no further block. Join the witness to label $2i+1$ exactly when the first $i+1$ blocks do **not** exist with their decoded numbers and the matching bits of $x$ satisfying all the tree tests through length $i+1$. This failure set is closed since success uses a finite prefix. The set of odd-label indices adjacent to the witness is a terminal segment, possibly empty.

For the second family give edges to $2i+1$ for $i\ge j$ if $j$ is finite. At $j=\infty$ give edges to **all** odd labels. This last convention makes the relation closed and adds no empty terminal segment. These auxiliary witnesses supply every nonempty terminal segment for every $x$, independently of $T$.

Give each witness exactly two private leaves. Give each finite label $n$ exactly $n+3$ private leaves and the infinite label countably infinitely many. Use the compact leaf space
$$
 \{(n,r)\in D^2:n=\infty\ \text{or}\ (n<\infty,\ r\le n+2)\}
$$
for the labels, with attachment by first coordinate. Use two tagged copies of the witness spaces for their leaves. There are no other edges.

This is a compact zero-dimensional vertex space with closed adjacency. Indeed edges to any fixed finite label form a closed condition. Escaping labels approach $\infty$, to which every witness is connected. The leaf graphs are compact. Embed the fixed vertex space in $[0,1/4]$ by coding $n$ as $1^n0^\infty$ and $\infty$ as $1^\infty$, interleaving bits, adding disjoint finite tags and using scaled ternary Cantor digits.

In the abstract graph each witness is recognized by exactly two leaf neighbors. Each finite label is individually identified by its number of leaf neighbors and the infinite label is unique with infinitely many. The witnesses with given even-label pattern $x$ and no odd labels exist precisely for $x\in A_T$. For each such pattern the cardinality is continuum whenever nonzero, by the coordinate $w$. The same cardinality holds for each nonempty terminal segment and every $x$. Thus an isomorphism forces $A_T=A_S$. Conversely equality permits bijections between corresponding witness classes, fixing labels and extending over the private leaves. This proves the equivalence for these graphs. The arbitrary class bijections explain why the conclusion concerns abstract isomorphisms.

## 2. Continuity and passage to face orders

The family of all singletons and adjacent pairs is Hausdorff computable uniformly from the table bits. Here are details of the negative tests in this assertion. For a finite odd label and a prescribed pair of prefixes of $x,u$, extend the $u$ prefix by ones forever. If the prefix does not finish the requested number of blocks, a failure is possible. If it does finish them, the existence of failure is decided by the finitely many possible relevant extensions of the $x$ prefix and the corresponding finitely many tree tests. Thus prefix boxes meeting the failure set can be listed exactly at any finite depth. Second-family tests and the other incidences have direct finite prefix tests, including the point at infinity. Labels beyond any large cutoff in witness incidences may be replaced by $\infty$ with error tending uniformly to zero. This supplies finite nets using only finitely many input bits. All leaf spaces and their attachment graphs are fixed and computably compact.

Apply [the exact face realization](../IntrinsicUniversality/Faces.md), §4 with $k=2$, using the unit-ball variant in [the four-dimensional face-order construction](../IntrinsicUniversality/Lattices.md), §2. To recall why the extra vertices are harmless, all marked parameters are in $[0,1/4]$. The moment curve meets the unit sphere at a larger parameter where every tuple inequality is strict with uniform slack by compactness. A spherical patch therefore survives, supplying continuum many isolated vertices in the edge graph, independently of the code. The graph just constructed has no isolated vertices. The theorem supplies exactly its edges and no higher-dimensional proper faces. Affinely rescale by a fixed rational map into $[0,1]^4$.

The resulting orders and edge graphs determine one another. Vertices are atoms and two distinct atoms have a common proper upper bound exactly on an edge. Conversely insert one element above the two ends of each edge and add bottom and top. The extra isolated vertices can always be matched. The compact-name assertion in the realization proof yields computable continuity of $T\mapsto K_T$.

## 3. Complexity

Recall the tree descriptions of analytic and second projective level sets. An analytic set is a projection of a closed set with a Baire-space witness. Closed sets are path sets of trees on finite prefixes. A $\boldsymbol{\Pi}^1_2$ predicate on a real $z$ can therefore be written
$$
 \forall x\in C\ \exists y\in\mathbb N^{\mathbb N}\ 
 \forall n\ (z|n,x|n,y|n)\in R
$$
for a fixed tree $R$. Real quantifiers can use binary codes throughout by handling invalid codes in the inner analytic predicate. In the effective version the tree is recursive, and can be taken primitive recursive by recording computation histories in the witness and checking bounded prefixes. Equivalently one can defer any rejection by a recursive test until the running time available at the current level suffices. These are the usual closed-set normal forms.

For an analytic equivalence relation on a Borel subset of $C$, take a tree for its graph viewed as an analytic subset of $C^2$. Fixing the first input gives a tree for its section, continuously in that input. Two sections are equal exactly for equivalent points. This also treats any standard Borel domain by Borel coding into $C$.

For the displayed second-level predicate, fixing $z$ gives a tree $T_z$ continuously, and the predicate holds exactly when $A_{T_z}=C$. Compare to the full tree. The upper bound follows by requiring for every path on either side a path on the other with the same binary part. This proves the claimed completeness. With natural-number inputs the same reasoning shows that the indices of primitive recursive tables with full projection are lightface $\Pi^1_2$-complete in a syntactic enumeration. A single full table may be included explicitly.

## 4. A fixed body and a single price

Index all bit tables by $s\in C$ in a fixed computable order of nodes. Embed these codes as a scaled ternary Cantor set in $[1/2,1]$ and write $t(s)$ for the parameter. Add isolated parameters $q_e=2^{-e-3}$ for the syntactic enumeration of primitive recursive tables in §3. In coordinates $(z,a,b)\in[0,1]^4\times[0,1]^2$ take the convex hull of
$$
 (K_s,t(s),t(s)^2),\qquad
 (q_e K_{T_e},q_e,q_e^2),\qquad
 (0,0,0).
$$
A set in the first slot denotes all its points. The first family is computably compact by computable continuity on Cantor space. More explicitly, open-ball hits can be found by sampling a dense computable set of codes and finite open covers certified by enumerating finite prefix neighborhoods on which the compact output is covered. The isolated components approach zero with the displayed uniform bound. Convex hull preserves compactness and Hausdorff approximations in finite dimensions. The four-dimensional fibers and three noncollinear base points give dimension six.

Before taking the hull also include the following universal family. Enumerate all rational open boxes relative to the four-cube. A code $r\in C$ deletes the boxes whose bits are one, leaving a compact set $D_r$, possibly empty. At a separate scaled ternary Cantor parameter $u(r)\in[1/4,3/8]$ include the generators
$$
 (D_r,u(r),u(r)^2).
$$
This joint family is computably compact even though an individual fiber may fail to be computably compact. It is closed because a deleted box containing a point witnesses exclusion on a whole neighborhood. For each prefix of length $m$ retain the cube minus the finitely many indicated boxes, a finite union of rational closed boxes allowing lower-dimensional pieces. Use the prefix extended by zeros as its parameter code. The retained points all belong to that fiber. Every actual point with the same prefix can be moved there without changing its first four coordinates and with uniformly vanishing error in the last two coordinates. This proves the compact-name assertion.

One can simultaneously include **any one** computably continuous family of compact convex sets indexed by Cantor space using a further disjoint ternary copy in $[3/8+1/32,7/16]$. Use the family of [the companion isomorphism theorem](Orbits.md), §4, rescaled into the four-cube. Include its comparison body at parameter $15/32$. This retains the continuous price reduction for that family. Thus comparison to a single fixed selected face order can be nonprojective, and all the projective equivalence relation reductions of that theorem transfer. Even **rational** prices can carry full second-order arithmetic truth. For sentence number $e$ take the uniformly computable body of §5 there, scale it by $3q_e/2$, and put it at that parameter, disjoint from the $q_i$. These additional components still converge effectively to the origin. Comparing each to the face at $15/32$ now tests truth. The completeness statements above concern the specified smaller parameter families.

At any displayed parameter $p$ with nonempty generator fiber maximize $2pa-b$. Its loss from $p^2$ at a generator with parameter $t$ is $(t-p)^2$. Hence precisely the convex hull of the indicated fiber is selected, since every hull point is a finite convex combination. Every compact convex set has a deletion code. In particular $q_e$ gives a rational price with positive scaling for the indexed bodies, and the fixed full table has such a price too.

By [the sharp flag theorem](../IntrinsicUniversality/Flags.md), Theorem 1, this body is rationally affinely isomorphic to the whole first-coordinate minimizing face on normalizing the last of eight nested dimensions to one, over every field. By [the unweighted realization theorem](../UnweightedRankUniversality/Proof.md), Theorem 1, it is also affinely realized as the whole sum-optimal face of one closed vector-linear index coding region over every field of characteristic different from two. The designated receiver coordinates read $a,b$ up to the same fixed scaling. In each case the price objective is a fixed linear form plus $p$ times another fixed linear form, up to a constant. Rational prices use rational coefficients. Both transfers refer to closed limiting regions. The two successive optimizations are not claimed to be a single optimization on the ambient region.

## 5. Sharp dimensions for universal price selection

**Theorem 3.** For $d\ge2$ the least dimension of a single convex body realizing every nonempty compact convex subset of the $d$-cube up to affine isomorphism by varying a single real coefficient is $d+2$. For all nonempty co-c.e. closed convex subsets with a computable choice of rational coefficient from a negative index, the least dimension is $d+1$. In the second assertion the host may itself be taken co-c.e. closed. Both upper bounds use rational forms.

For real coefficients use just the universal deletion family in §4 in dimension $d$, taking a hull and adding the two generators with zero first coordinates at parameters zero and one to secure full dimension. To prove minimality, a convex body of dimension $d+1$ has at most countably many facets. Their relative interiors are pairwise disjoint relatively open subsets of the boundary, since a disk inside a facet joined to an interior point fills an inner half-neighborhood of its center. The boundary is second countable. There are uncountably many affine types of full-dimensional $d$-polytopes already among the hulls of
$$
 0,e_1,\ldots,e_d,\ e_1+t e_2,\qquad 0<t<1 .
$$
All listed points are vertices, and each affine type occurs only finitely often in this list because images of the ordered affine frame in one representative have finitely many choices and then the last vertex has finitely many choices. Smaller dimensions are immediate.

For rational prices enumerate programs deleting rational open boxes from the $d$-cube. Let $D_e$ be the remaining set, without requiring convexity. Put $q=2^{-e-2}$ and place the following points for $y\in D_e$ in coordinates $(x,z)$:
$$
 x=q e_1+(q/8)y,\qquad z=2qx_1-q^2 .
$$
Add the origin and the box $[0,1/8]^d\times[3/4,1]$ and take the convex hull. This is a full-dimensional compact subset of the unit cube. At price $p=2^{-i-2}$ the objective $2px_1-z$ is $p^2$ on component $i$. At any other component its loss from $p^2$ is
$$
 (p-q)^2-2(p-q)(q/8)y_1>0 ,
$$
since $|p-q|\ge q/2$. The added generators also have strict loss. Thus each nonempty convex $D_i$ is selected exactly by the prescribed rational price, with a rational affine identification.

To see the effective closedness, at stage $m$ use the surviving finite-stage sets for $e\le m$ and a bounding cube $[0,2^{-m-1}]^{d+1}$ for later components. Include the fixed generators as before. These finite unions are nested compact outer approximations since each newly included component lies in the preceding tail cube. Their intersection is the generator set, by compactness and convergence of the tails to zero. Convex hull commutes with this decreasing intersection by taking convergent subsequences of convex combinations of at most $d+2$ points. Thus the host is an effective intersection of rational polytopes. Dimension $d$ cannot suffice because only the entire body can be a full-dimensional maximizing face, while even a simplex and a cube are inequivalent.

By the same two transfers, one fixed flag with $d+3$ observations and one fixed finite index coding instance each suffice for the rational-price assertion. These dimension lower bounds concern the host of the varying objective, without counting any preceding optimization.

These are informal proofs. The geometric classification does not depend on either rank realization theorem.
