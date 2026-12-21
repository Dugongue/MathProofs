# Three constant planes suffice, and two give only a distance test

Work over an infinite field $k$. Use a smooth cubic with the binary relation on its largest planes
$$
                U\sim V \quad\Longleftrightarrow\quad
                        \dim(U\cap V)>f ,
$$
where $f$ is the vector dimension of the common intersection of all largest geometric planes. Use the determinantal equations as in [Intrinsic incidence](IntrinsicIncidence.md).

**Theorem.** Any fixed finite language of projective schemes and closed relations between them admits the solution-scheme translation of [Intrinsic incidence](IntrinsicIncidence.md) using just **three constant planes**. All other conditions are instances of the one binary relation. The translation has linear size in the given conjunction, for the fixed language, and each original solution has unique auxiliary planes.

For comparison, in any fixed reflexive symmetric relation, satisfiability of a conjunction with at most two distinct named constants depends only on shortest path lengths. This includes the relation above whenever there are at least two distinct largest planes and the common intersection is strictly smaller than each. In particular a fixed undecidable feasibility problem in this form needs at least three constants.

## 1. Two constants

Treat variables and constants as vertices of the input graph, identifying occurrences of the same variable or named constant. A satisfying assignment is a graph homomorphism to the graph of the relation on the allowed points, fixing the constants. With at most one constant and a nonempty target, each component can be sent to a single point. With two distinct constants $A,B$ in a common component, their input distance must be at least the target distance $d(A,B)$, with infinite distance allowed.

Conversely if that inequality holds, take a shortest target path from $A$ to $B$. Map each vertex in the component to the point at position
$$
           \min\big(d(A,B),\,d_{\rm input}(A,v)\big)
$$
on this path. Positions of adjacent vertices differ by at most one, and equality is allowed by reflexivity. The other components use constant assignments. When the two pins are in separate components, constant assignments suffice as well. This is a statement about one fixed target and constants, so the single distance is a fixed integer or infinity. It does not require a uniform distance algorithm for targets supplied as part of the input.

## 2. Three terminals specify any finite list of types

Begin with the simple graph of types and edges encoding the given relations by copies and graph projections in Section 1 of [Intrinsic incidence](IntrinsicIncidence.md). Omit the private tags there. We add a finite graph of singleton types, with full edge relations on all added edges. The only constants will be three singleton vertices $A,B,C$.

For each type to be recognized provide two new distinct singleton centers. Index all centers by $i=1,\ldots,m$. Choose integers
$$
                     H>2m+2,\qquad L>3H .
$$
Join center $i$ to $A,B,C$ respectively by private paths of lengths
$$
               \alpha_i=L+i,\qquad
               \beta_i=L+m-i,\qquad
               \gamma_i=L .
$$
All internal vertices are fresh singleton types. In addition join center $i$ to its assigned original type by a path of length $H$, again with fresh singleton internal vertices. Use the incidence realization of this whole graph. Its constants and every singleton along the paths correspond to unique reduced rational planes. The edge test between distinct types is exactly the declared binary relation. Edges within a type may be present, but projecting to the type graph makes them loops and they cannot shorten any distances.

We claim that the three requirements of a walk from $A,B,C$ to an unknown plane of respective lengths $\alpha_i,\beta_i,\gamma_i$ specify exactly center $i$. In a reflexive graph each walk condition is a distance upper bound. Prove uniqueness already in the type graph, forgetting the restrictions on the original edges.

A terminal has distance at least $2L$ to each other terminal. A vertex in the original part is at distance at least $L+H>L+m$ from each terminal. On the attachment path at positive distance $t$ from a center, any route through the original part to a terminal has length at least $L+H$, so only the route via that center can qualify. The sum of its distances then exceeds $3L+m$, the common sum of the three bounds.

It remains to consider a center $j$ or a vertex of one of its terminal arms. On the arm to $A$, at distance $t$ from the center, the direct lengths to the terminals are
$$
                      \alpha_j-t,\quad \beta_j+t,\quad\gamma_j+t .
$$
A path to a terminal through another terminal already has length at least $2L$. A path through the original part must use an attachment of length $H$ and a terminal arm of length at least $L$. Neither can satisfy a bound of at most $L+m$. Thus the three bounds force $3L+m+t\le3L+m$, giving $t=0$. The other arms are identical by symmetry. At a center the common sum forces equality of the three coordinates, hence $j=i$. Every required walk to that center is a shortest path with its unique chain of internal vertices.

## 3. Recovering an entire type

For a type $X_j$ take its two centers. Require the unknown plane to be reachable from both by walks of length $H$, and specify each center by Section 2. In the type graph the centers are exactly $2H$ apart. Any path of length at most $2H$ between them must use both private attachments in full, since a route through a terminal has length at least $2L$. Thus the common midpoint must have type $X_j$. Conversely every plane of that type satisfies both tests and the internal choices are unique.

These arguments also verify the scheme assertion. All types are open and closed components of the prescribed disjoint union, in the sense of open and closed summands even if a type is disconnected. The impossible type assignments have no geometric points, hence are empty schemes. On the surviving assignments every auxiliary vertex is a reduced singleton and every added edge has the full product as its relation. Thus no extra equations or multiplicities are introduced on the original variables. Applying the graph-of-relations construction gives the claimed natural solution-scheme isomorphism. $\square$
