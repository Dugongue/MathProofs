# A single sparse incidence count on smooth cubics

Fix $d\ge4$. To each finite simple graph $G$ over the combinatorial alphabet of $n$ vertices we can assign a smooth cubic $Y_G$ over $\mathbb Q$ with these properties.

* Its largest-plane scheme consists of $(d+1)(n+1)$ reduced rational points. Their intersection graph, joining planes whose intersection has vector dimension exactly one above the common intersection of all the planes, determines $G$ up to isomorphism.
* For any finite simple test graph $F$ with maximum degree at most $d$, let $a_G(F)$ count assignments of largest planes to its vertices satisfying that one edge test. Repetition is allowed. These numbers carry exactly the information of $\operatorname{hom}(F,G)$ on the same family. Every assignment scheme is finite split and reduced, so these are also its counts over every extension field.
* For each order bound $n_0$ there is **one** connected simple $d$-regular test $X$ preserving every distinction made by the entire bounded-degree family for all graphs of order at most $n_0$. Its girth can exceed an arbitrary prescribed constant and simultaneously be at least $c_d\log |V(X)|$ for some $c_d>0$.
* Consequently one such count identifies every encoded graph of order at most $2^d+d$. At order $2^d+d+1$ there are already two nonisomorphic intersection graphs for which every bounded-degree count agrees.

These claims concern the indicated family of cubics. No recovery of a cubic equation from its incidence data is asserted.

## The graph transformation

Add one universal vertex with a loop to $G$, obtaining $G^+$. Its original vertices have no loops. Form the simple graph $H_G$ on pairs $(i,v)$ with $1\le i\le d+1$, $v\in V(G^+)$. Two pairs are adjacent if their first coordinates differ and their second coordinates are adjacent in $G^+$. Then

$$
 \operatorname{hom}(F,H_G)=\operatorname{hom}(F,K_{d+1})\,
 \sum_{S\subseteq V(F)} \operatorname{hom}(F[S],G).
$$

The first coordinate gives a proper coloring. For the second choose the set of sites avoiding the added vertex. The complementary sites have a unique valid filling because the added vertex is universal and looped. The sum is $\operatorname{hom}(F,G^+)$.

On graphs of maximum degree at most $d$ the coloring factor is positive by greedy coloring. Divide it out and apply subset inversion on induced subgraphs, which all stay in the degree bound. Explicitly

$$
 \operatorname{hom}(F,G)=\sum_{S\subseteq V(F)}
 (-1)^{|V(F)|-|S|}
 \frac{\operatorname{hom}(F[S],H_G)}{\operatorname{hom}(F[S],K_{d+1})}.
$$

This gives both directions of the equivalence.

The graph $H_G$ itself determines $G$ without an order restriction. Indeed the inversion works for every $(d+1)$-colorable graph. Replace each edge of an arbitrary simple graph $F$ by a path of length $l\ge2$ with private interior. These subdivisions are three-colorable by giving every old vertex the same color and alternating two other colors on each interior. Thus $H_G$ determines their homomorphism counts into $G$. If two candidates agree on these counts then they also agree at $l=1$. To see this, the counts are obtained by using the $l$th power of the adjacency matrix on each original edge. Spectral expansion gives, for positive $l$, finite linear combinations of $\rho^l$ for nonzero real $\rho$, and equality for $l\ge2$ gives equality at one by Vandermonde inversion. The edgeless case is immediate. Equality on all graphs gives isomorphism by recovering injective counts inductively through the equality partitions of vertices and then testing each candidate itself.

## Geometry and the single count

Use the graph of types construction of [intrinsic incidence](IntrinsicIncidence.md), Sections 2–4, on $H_G$, giving each vertex a distinct singleton type. Take the full relation on every edge. Equivalently assign a shared coordinate line for each edge to its endpoints and pad each vertex with private coordinates to a common dimension, using at least two private coordinates each. A pair of distinct assigned spaces shares exactly its edge line if adjacent, and otherwise has zero intersection. There is no nonzero vector common to all, since there are at least five vertices and each coordinate occurs at most twice.

The smooth cubic construction there preserves the full scheme of types. The fixed coefficient space becomes the common intersection, and distinct types have separate row lines. Thus the exact excess-one test is the adjacency of $H_G$, with self-pairs excluded by the padding. On the finite split reduced product of types a rank stratum selecting some pairs gives just the corresponding reduced points. This proves the assertions about schemes and counts.

For all graphs up to the order bound apply [compression to one connected regular graph](single-observation.md) to the targets $G^+$. Each has a unique looped vertex which is universal, so the general version applies. The selected test has the asserted girth properties and positive coloring factor. Thus its incidence count on these cubics separates exactly the classes distinguished by all the bounded-degree tests. The [exact order threshold](exact-order.md) for ordinary homomorphism counts proves the two numerical statements. In the ambiguous pair the intersection graphs are nonisomorphic by the unrestricted recovery argument. $\square$
