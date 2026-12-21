# Equations of tensor networks with a cycle

Let $G$ be any fixed finite simple graph containing a cycle. Give every edge bond dimension $N$ and every vertex $v$ physical dimension $N^{\deg v}$. Denote by $Y_{G,N}$ the reduced complex closure of tensor network realizations. This is the orbit closure of the product of the edge identity tensors, with factors grouped at each vertex, under the product of the physical general linear groups. Indeed realizations use arbitrary square local maps, and invertible maps are dense. For background see [Bernardi, De Lazzari and Gesmundo](https://arxiv.org/abs/2101.03148).

**Theorem.** For every sufficiently large $N$ the following statements hold.

1. On a rational affine line every equation separating any exterior point from $Y_{G,N}$ has degree at least $2^{\Omega(N^2)}$. There are exterior points there.
2. At one point the local ideal requires $\exp(\Omega(N^5))$ generators, with at least that many of degree $2^{\Omega(N^2)}$ or higher for polynomial generators.
3. Every ideal generating family has a member of border arithmetic circuit size $\exp(\Omega((\log N)^2/(\log\log N)^2))$ or higher, using the external permanent lower bound in [the transfer theorem](Transfer.md).

For a forest the edge flattening bounds and component rank-one conditions already suffice set-theoretically. In contrast, item 1 holds even for set-theoretic defining equations. To see the forest assertion, split a nonzero tensor by the component rank-one conditions. Root each tree. For each subtree take the span obtained by contracting the complement. The span lies in the physical space at the root of the subtree tensored with all child spans, since the child factors are disjoint. Expand its basis recursively in these spaces, padding each edge to dimension $N$. This gives the required network. The bounds are necessary by cutting the edges.

## 1. A local retraction for induced subgraphs

More generally fix an induced subgraph $H$. At its vertex $i$ write the physical space as $V_i\otimes B_i$ where $V_i$ holds the internal edge slots and $B_i$ holds the slots crossing to the outside. Let $b_i=\dim B_i$, $B=\bigotimes_i B_i$, and $b=\dim B$. Let $E(T)$ be the tensor obtained by attaching the crossing identity tensors and the outside internal edge identities to an arbitrary tensor $T\in\bigotimes_i V_i$. Then $E$ is linear and takes $Y_{H,N}$ into $Y_{G,N}$.

Fix $T_0$ concise on every $V_i$, meaning the flattening onto each factor is surjective. Near $E(T_0)$ there is a holomorphic map $R$ such that
$$
 R(E(T))=T,\qquad R(Y_{G,N})\subseteq Y_{H,N}
$$
where both statements are local. The statement applies even at a concise tensor outside the subgraph variety.

Indeed flatten across the cut, taking columns on the $H$ side. At the embedded tensor the column span is $T\otimes B$, of dimension $b$. Fix $b$ columns which are $T\otimes e_\nu$ for a product basis of $B$, by fixing consistent coordinates on every outside internal edge. Their span $L$ varies holomorphically on an ambient neighborhood since a fixed minor stays nonzero. On the graph orbit these columns span the full column space by the cut bound. There they give
$$
                  L=(\bigotimes_i A_i)(T_H\otimes B)
$$
where $A_i$ are invertible local maps and $T_H$ is the graph tensor for $H$. The outside change of basis has no effect on this span.

Consider the linear system on endomorphisms of $V_i\otimes B_i$ that their action in slot $i$ sends $L$ into $L$. On $L=T\otimes B$ with $T$ concise its kernel is precisely
$$
                      I_{V_i}\otimes\operatorname{End}(B_i).
$$
Indeed each block on $V_i$ indexed by a pair of boundary basis elements must send $T$ into its own line, hence is scalar by conciseness. Similarly on the graph orbit the kernel is the conjugate of this algebra by $A_i$, since $T_H$ is concise by the edge identity formula. Thus on both loci its dimension is $b_i^2$.

At the central point take independent rows of the system of full row rank after discarding redundant equations. Complement them by $b_i^2$ fixed linear functionals to obtain an invertible system. Continue the boundary projector $I_{V_i}\otimes e_1 e_1^{\mathsf T}$ holomorphically by keeping its values on those functionals and solving the retained rows, which depend holomorphically on $L$. On the embedded locus it remains constant. On the graph orbit it belongs to the kernel. Take the spectral projector about one using a circle of radius $1/3$. This gives a holomorphic operator $P_i$ of rank $\dim V_i$ by continuity near the central projector. On the graph orbit it has the form
$$
             A_i(I_{V_i}\otimes p_i)A_i^{-1}
$$
where $p_i$ is a rank-one projector, by the resolvent formula and the rank. No bound on the conditioning of $A_i$ is required.

Apply $\bigotimes_i P_i$ to the chosen column indexed by all first boundary coordinates, and read out the first boundary coordinate at every site. This is $R$. It recovers $T$ on the embedded locus. On the graph orbit the projectors inside the $A_i$ send the possibly entangled boundary vector into a product of lines. Reading out therefore gives a local image of $T_H$, including possibly zero. The assertion extends by density and continuity since complex algebraic orbits are Euclidean dense in their closures.

It follows that for every concise point the pullback of the large ideal equals the small ideal locally. In fact, compose any equation of the smaller variety with $R$. Its germ belongs to the analytification of the larger ideal by the analytic Nullstellensatz and reducedness under complex analytification. Pull back by $E$ and use faithful flatness of the analytic local ring over the algebraic local ring. The opposite inclusion follows from the forward construction. This also proves the claim outside the smaller variety.

## 2. Subdivisions preserving unital algebra sections

Choose a shortest cycle of length $l$ as $H$, so it is induced. In the [matrix construction](MatrixProducts.md), let $A$ denote any table in an affine family of the displayed corner type, and let $T(A)$ be the tensor of
$$
                    (x_1,\ldots,x_{l-1})\longmapsto
                                   x_1\cdots x_{l-1}
$$
in the law $A$, in fixed bases. This is concise at every site by inserting the unit in the other inputs. On the full matrix law this tensor is the cycle tensor, up to fixed basis choices, by summing over the successive matrix indices. The map on laws is polynomial and equivariant for simultaneous change of basis. Therefore $A\in W_N$ implies $T(A)\in Y_{H,N}$.

Conversely inserting the fixed unit in all but the first two inputs takes any cycle realization into $V_N$ since contracting at an inserted site just places a matrix on the path, absorbable into an adjacent local map. This remains true on the closure. On $T(A)$ this operation recovers $A$. Moreover $T(A)$ is affine-linear on the families used here. In a basis product, intervening idempotents either select compatible corners or kill the term. Three radical inputs kill the product, and two radical inputs use at most one variable structure constant.

Consequently the pullback along $A\mapsto E(T(A))$ of the graph ideal contains the restricted ideal of $V_N$ and is contained in that of $W_N$. The containments follow locally at each parameter by the retraction and the two polynomial maps, hence globally. In [the degree construction](MatrixDegrees.md) the two endpoints have identical membership on the line. In [the generator construction](MatrixGenerators.md) they give the same power of a maximal ideal, and in [the arithmetic construction](MatrixProducts.md) they give the same product ideal. These observations prove all three assertions, since for fixed $G$ the ambient dimension and the cost of the affine substitutions are polynomial in $N$.
