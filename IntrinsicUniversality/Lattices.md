# Arithmetic and classification in four-dimensional face lattices

A face lattice is the inclusion order of **all** faces including the empty face and the body. Its language uses only order and equality.

**Theorem.** Within the class of four-dimensional convex bodies in which every proper nonempty face is an exposed point or an exposed segment:

1. One computably compact body has face-lattice first-order truth computably many-one equivalent to full second-order arithmetic truth. Its ordinary edge graph alone has the same property.
2. There is a continuous reduction from isomorphism of countable graphs to abstract face-lattice isomorphism, computable from the adjacency oracle. Dimension four is least for realizing arbitrary finite graphs as induced ordinary edge graphs.
3. The arithmetic assertion holds for the face lattice of the sum-optimal face of one fixed closed vector-linear index coding region and for a face in six nested observations of five subspaces.

We use [the exact realization theorem](Faces.md), §4 with $k=2$. This strengthens [the exposed-edge interpretation](../UniversalSpectra/Edges.md) by dropping a dimension, prescribing the entire collection of nonsingleton proper faces and removing any need to distinguish exposed from ordinary faces.

## 1. Compact arithmetic

Let $D=\mathbb N\cup\{\infty\}$ be a convergent sequence with limit $\infty$, including zero as a natural number. Make infinity absorbing for addition. For multiplication make zero absorbing and infinity absorbing on positive factors. Both operations are continuous by isolation of finite points and divergence of products when a factor tends to infinity and the other stays positive.

Use the following disjoint compact sorts.

* Use $D$ for numbers and Cantor space for sets. Connect finite $n$ to $S$ when $n\in S$, and connect $\infty$ to every set.
* Use two copies of $D^2$ as operation vertices for addition and multiplication. Each $(a,b)$ has three private intermediates of respective position sorts connecting it by paths of length two to $a,b$ and the operation result. Each intermediate sort is a copy of the disjoint union of the two operation sorts. Its incidences are the copy map and the indicated value map.
* Label the seven sorts by distinct numbers from 2 through 8. Give each vertex that many private leaves using additional disjoint copies with matching edges.

Embed these spaces jointly in the line by finite tags and bit interleaving, representing $n$ by $1^n0^\infty$ and $\infty$ by $1^\infty$, then using ternary Cantor digits. All incidences are compact. For membership the only new possible limit has number $\infty$, and these incidences are included. Compact names are effective. At any finite prefix depth, cylinder feasibility for the operation graphs reduces to finite truncation. Replacing numbers at least $N$ by $\infty$ preserves the truncated results, including products with zero. For membership a number beyond the prefix can be replaced by infinity, and any finite bit constraint is decidable. Matching copies are immediate. Thus the pairs together with singletons supply the compact name required by the realization theorem.

In the realized body the graph on extreme points has precisely the specified edges. Additional extreme points have degree zero. The seven sorts are definable by the exact number of adjacent degree-one vertices. The point $\infty$ is the unique number adjacent to every set. Remove it from the interpreted number sort. Read membership directly and read the two operation graphs through their three positions. This gives a parameter-free interpretation of the full standard two-sorted structure, with effective translation of sentences. In the face order the vertices are atoms and adjacency means that two distinct atoms have a common proper upper bound. Thus this translation works there too.

Conversely the computably compact body admits an arithmetical membership predicate on real names via approximating rational polytopes. Code real vectors by Cauchy sequences of rationals. Extremality is absence of a nontrivial midpoint decomposition, and adjacency of distinct extreme points is equivalent to existence of a common supporting hyperplane with nonzero normal. All these tests are formulas of second-order arithmetic. The whole face order uses only two extra symbols for bottom and top, vertices, and unordered adjacent pairs, with incidence giving the order. This proves the reverse reductions.

One consequence uses [the circuit meet theorem](Degrees.md). Fix an effective enumeration of binary strings and regard a set vertex as the truth table of a language. Each of the three circuit reducibilities is expressed by one arithmetic formula relative to the two sets, by quantifying over budgets, lengths and finite circuit descriptions. Hence the relation of having a greatest lower degree is definable on this same compact set of vertices by a first-order face-order formula, quantifying over set vertices for the lower bounds. The topology on this domain is exactly the product topology because the original Cantor embedding is a homeomorphism onto its image. The unrestricted test there is $F_\sigma$-complete and the two bounded versions are $\boldsymbol{\Sigma}^0_4$-complete, even in each nonzero fixed section for the bounded versions. This statement concerns the Euclidean topology on the designated point faces.

## 2. Classification

Given any simple graph on $\mathbb N$, place its vertices in $D$, retain its edges, and join $\infty$ to every natural. Give every point of $D$ two private leaves using two additional copies of $D$, and give $\infty$ a third private leaf. The list of edges with all singletons is closed. Indeed if one endpoint escapes to infinity the pair approaches a prescribed star edge or the singleton at infinity. This compact family is computable from the graph. Ignoring original edges with an endpoint beyond a sufficiently large cutoff costs arbitrarily little in Hausdorff distance since star edges and the singleton at infinity are always present. The matching and star families have fixed compact names.

The original graph is now definable on vertices having exactly two leaf neighbors. Every graph isomorphism extends over the marked vertices by fixing infinity and matching the leaves. We must ensure that the number of additional isolated extreme points does not depend on the graph.

Place the entire compact vertex space in $[0,1/4]$ and in §4 of the realization proof replace the bounding ball by the unit ball about zero. Every prescribed simplex is strictly inside this ball. The point $v(t)$ on the moment curve crosses the unit sphere at some $t\in(1/4,1)$. There all tuple inequalities hold strictly with uniform slack by compactness. Consequently an open patch of sphere survives. Each point of the patch is an exposed vertex on no edge, giving exactly continuum many isolated vertices in the graph-theoretic sense. The body remains full-dimensional with a uniform strict point obtained by averaging distinct samples in $[0,1/4]$. This change leaves the effectiveness proof intact.

Hence arbitrary input isomorphisms extend to edge-graph isomorphisms and so to face-order isomorphisms, while the defining formula gives the converse. The reduction is continuous for the product topology on graphs and Hausdorff topology on bodies since approximations to any prescribed precision use finitely many input bits. The five-clique obstruction in §2 of the realization proof with $k=2$ proves the dimension lower bound.

## 3. One finite graph and one six-term flag

Rescale the arithmetic body rationally into $[0,1]^4$. By [the unweighted realization theorem](../UnweightedRankUniversality/Proof.md), Theorem 1, it is affinely isomorphic to the full sum-optimal face of a closed vector-linear index coding region of a finite undirected side-information graph, simultaneously over every field of characteristic different from two. One may prescribe any odd girth at least three in the unknown-pair graph with maximum degree three. This concerns limit rates.

By [the sharp flag theorem](Flags.md), Theorem 1, the same body occurs over **every** field as the minimizing face for the first normalized dimension in a flag of six terms on five subspaces. In both applications affine isomorphism preserves the entire face order and the topology of point faces. Six is optimal for this body on a proper face of a normalized region by dimension. With four subspaces the finite-generation result cited in the flag theorem gives a polytope instead.

These are informal proofs. The two transfers and the exact circuit complexity assertions depend on the indicated results.
