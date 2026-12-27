# Full second-order arithmetic in a graph of real tensor conversions

Write $D(X,Y)$ for the positive integers $d$ such that three real linear maps carry $X\boxtimes J_d$ to $Y\boxtimes J_d$, grouping corresponding sites, where $J_d$ has a single matrix slice $I_d$.

**Theorem.** There are two fixed three-tensor pencils $A(x),B(y)$ of the same format, each with just one varying entry in $[0,1]$ and all remaining entries zero or one, with these properties.

* Every pair admits a returned $J_2$.
* On disjoint copies of the parameter intervals join $x$ to $y$ when $D(A(x),B(y))$ is cofinite. The first-order theory of this **undirected graph in adjacency alone** is computably many-one equivalent to full second-order arithmetic truth. There is a parameter-free interpretation with standard natural numbers and **all** their subsets.
* The graph is unchanged at every common positive power. Equivalently test whether **any** catalyst works whose first-site slice space has odd minimum nonzero matrix rank.
* For lists of equal positive length the product conversion has cofinite spectrum exactly when the lists admit a perfect matching by edges. A returned $J_2$ always works even for lists.

Cofiniteness concerns the identity slices. Merely permitting larger side lengths by zero padding would destroy the test. A single fixed $d$ gives a semialgebraic relation by real quantifier elimination.

## 1. Integer and real quantifiers

Use [Exact catalyst ranks](Tensor.md), building on [Barez](https://hexagonmath.org/2612.06915v1). The edge predicate can be **any** relation
$$
 \exists n\in\mathbb Z^k\ \exists v\in\mathbb R^l: \quad P(x,y,n,v)=0
$$
for a finite list of integer polynomials. In particular it can be any effectively open subset of the square. Encode enumerated rational rectangle endpoints by their numerators and positive denominators using Davis–Putnam–Robinson–Matiyasevich and four squares. Strict tests $r>0$ are expressed by $ru^2=1$ with $u$ real. Finite unions are allowed by multiplying separate sums of squares with disjoint bound variables.

Use an idempotent $e$ commuting with all matrix unknowns. On its zero part impose $J^2=-I$. On its one part impose the following equations, multiplying branch equations by $1-e$ or $e$ respectively.

For each integer variable use the commuting triples and central $Z_i$ of Tensor §6. Represent $n_i$ by $(Z_i-I)/2$, clearing denominators. Introduce pairwise commuting real witness matrices commuting with all triples and $Z_i$, and impose $P$ on these matrices. Apply Tensor Theorem 1. The zero branch permits every even dimension by real complex structures. Any scalar witness gives an odd dimension by the integral models of Tensor §6 with signed weights $2n_i+1$ and scalar real witnesses.

Conversely in odd dimension the one part has odd dimension by determinants on the zero part. Complexify it and decompose into simultaneous generalized eigenspaces of the $Z_i$ and real witness matrices by successive primary decomposition. These spaces are invariant under the triples. Conjugate nonreal tuples contribute even total dimension. Some real tuple therefore has odd-dimensional space. There the scalar tuple satisfies the equations by simultaneous triangularization. The highest-weight argument in Tensor §6 on successive quotients writes this dimension as a sum of products of the absolute values of the same $Z_i$ eigenvalues, which are nonzero integers. Thus they are all odd, giving integral $n_i$ and real witnesses.

Direct sums show that one odd dimension and all even dimensions give cofiniteness. For lists use Tensor Theorem 1 at each size. A successful odd size supplies a matching by edges. Conversely a fixed matching by edges works for every sufficiently large size by taking the maximum of finitely many thresholds. The same theorem gives the assertion about arbitrary catalysts and powers.

## 2. A graph with no named coordinates

We describe a bipartite graph of the preceding form. Use finitely many disjoint closed rational subintervals in each part as address ranges for the types below. Within each interval use affine coordinates in $[0,1]$. For a countable type indexed by natural numbers use only the addresses $1/(n+1)$, with a computable bijective pairing for tuples. Unused vertices are isolated.

On the left place one number vertex per natural number, one set vertex per real $s\in[0,1]$, and two types of table vertices indexed by pairs $(i,j)$ for addition and multiplication. On the right place three types of port vertices indexed by $n$, and a membership vertex for each $n$.

* Connect a number $n$ to all its ports and its membership vertex.
* Connect a table vertex to the first port of $i$, the second of $j$ and the third of the result of its operation.
* Connect a set vertex to the membership vertex of $n$ when $s$ is in a prescribed finite union of rational open intervals $U_n$. Choose these uniformly to pick out digit 2 at ternary position $n+1$ on the middle-thirds Cantor set. Indeed enlarge the corresponding closed construction intervals slightly within the gaps, using ambient open intervals at endpoints. No condition is needed off the Cantor set.

Give each of these main types its own distinct number of private leaves, at least two, attached to each vertex of that type. Use a separate interval in the opposite part per type and leaf number, copying the individual address. These are all edges. All rules have the form of Section 1. On countable types the index relations are computably enumerable. Reading an address or copying it is a polynomial equation after clearing rational coefficients and denominators. For $U_n$ enumerate endpoints together with $n$. For real set vertices the leaf rules just use whole intervals, described by nonnegative tests via squares.

The count of degree-one neighbors defines each main type without naming the parts. Ports recover the two operation tables by common neighbors. Membership is read by sharing a membership vertex. Identify set vertices having the same number members by a definable equivalence relation. Every subset occurs by the Cantor coding. This interprets full second-order arithmetic, hence gives one truth reduction. Conversely code real addresses by sets of integers in second-order arithmetic. All listed tests are arithmetical relative to these codes, and quantification over vertices translates effectively to quantification over codes with a part bit. This proves the reverse reduction.


## 3. The same arithmetic from equidistance alone in a periodic flow

**Corollary.** In the homogeneous integer field of [Universal escape profiles](Dynamics.md), preserving norm and volume with every moving orbit periodic, there is a single rationally parametrized arc of unit equilibria on which the following structure has first-order theory computably many-one equivalent to full second-order arithmetic truth. Its domain consists **only of the Lyapunov stable points of the arc**. Its sole predicate is
$$
 |a-b|=|b-c|
$$
for three points of that domain, using ambient Euclidean distance. One can require all derivatives of the field through any prescribed finite order to vanish along the arc.

First keep the graph of Section 2 on its main vertices and private leaves, discarding unused isolated addresses. Restrict the set vertices to Cantor digit sequences and keep their corresponding leaves. This still realizes every subset, now uniquely. In fact the restricted graph is induced in the tensor graph, and we will recover this very graph in the flow.

Give each type, including each leaf type, a separate copy of Cantor space. A countable type uses only sequences $0^n1 0^\infty$, with indices paired as needed. A set type uses the full space. The legal vertex set is an effective countable intersection of open sets. For countable types require at most one 1 by finite prefix checks and at least one by an open test. On legal pairs of different types the edge relation is also such an intersection. Indeed a nonedge can be recognized by finite prefixes there. Read countable indices through the first 1, inspect the requested set bit for membership, and recognize failure of equality between a set and a leaf address by a differing bit. Forbidden type pairs have no edges.

Embed the finite union of the Cantor spaces computably into angles in $(0,1)$ so that all distinct image angles are linearly independent over the rationals in every finite tuple. To do so start with disjoint closed rational intervals by type and subdivide each into two disjoint closed subintervals at each stage, with lengths at most $2^{-j}$ at stage $j$. Choose stage $j$ so no nonzero integer combination of the interval coordinates with coefficients bounded by $j$ vanishes anywhere in their product. This is possible by avoiding finitely many proper hyperplanes when choosing interior points in the prescribed order, then shrinking around them. Strict inequalities allow effective rational choices. Any fixed finite tuple of distinct addresses eventually has separate intervals, proving independence.

Use the angles of legal vertices and the arithmetic mean of the two angles for each edge. This union is again an effective countable intersection of open sets. In detail, take the compact address space consisting of all full type spaces together with products for distinct type pairs in a fixed order. Map singles to their angles and pairs to their means. Independence makes the map injective. It is computable with effectively compact image, as are the images of all finite prefix cylinders by the shrinking intervals. For an open requirement on the address space, its complement is effectively closed in a computably compact space, so its image is effectively compact. Explicitly one can enumerate every finite rational open cover of this image by testing whether its preimage together with the given open requirement covers the full compact space, a finite subcover test. Thus exclude these compact images inside the full image, itself effectively closed and hence an effective intersection of open neighborhoods. This proves the assertion, including the legality conditions for endpoints of pairs.

In the arc parametrization of Dynamics §4 the angle coordinate is $2\arctan x$ measured from the second axis. Pull the constructed angle set back to $[0,1]$ by this function. By Dynamics §7 choose the arc with exactly this stable set. All other coordinates on the arc are constant. Chord length is strictly increasing in absolute angular difference on this range, so for three distinct points equidistance says precisely that the middle argument is the angular mean of the other two.

By independence the only such triples are endpoints of one edge with its chosen midpoint as center. Indeed the coefficient vectors are unit vectors and half sums of distinct unit vectors. A unit vector cannot be a proper mean, and to average to a half sum both vectors must be supported on those same two indices. Hence vertices are exactly points never serving as centers of distinct triples. Adjacency of vertices is existence of a center. The interpretation of Section 2 applies unchanged. Conversely the domain and predicate are arithmetical on real codes, giving the upper reduction as before.
