# An explicit five-slice witness for the sharp quadratic exponent

Over $\mathbb C$, for every sufficiently large $r$, there is a deterministic polynomial-time construction of an integral tensor in format $5\times r\times r$ outside the border cactus rank at most $r$ locus at which **every** separator from the border rank at most $r$ locus has degree $\exp(\Omega(r^2))$ or higher. Every such separator also has cost $\exp(\Omega(r^2))$ or higher in the [border sum of products of powers model](../OrbitAndSecantEquations/DetBorder.md). This includes equations separating the point from the larger cactus locus. The unrestricted circuit result for [five slices](../FewSliceEquations/SecFive.md) concerns ideal generators.

## Proof

Use the fixed star with the three additional lines of [the explicit tensor construction, Section 4](../SharpSegreDefiningDegree/DetSegre.md), including its specified transverse spaces, bases and projections. Its ambient dimensions sum to $O(k)$. The arrow maps and decompositions are independent of all parameters. The linear tests depend polynomially on the auxiliary parameters $u,H$ and affinely on $T,X,Y$ for fixed auxiliary parameters. For general $u,H$ the incidence has graph solutions on at least $\exp(\Omega(k^2))$ distinct planes
$$
                         T=\beta X+\beta^2Y.
$$
At $u=0,H=0,T=1,X=Y=0$ it has no solution even without the graph requirement.

Implement precisely this system by [the five-slice construction](../FewSliceEquations/SecFive.md). Use successive positive integers for the vertex labels and likewise for the distinct copy scalars. Use rational elimination to split the fixed lower left arrow blocks as in the explicit construction. In the notation of the five-slice proof let $a$ be the order of the commutator $[N_J,N_i]$. As a polynomial in the cyclic shift coefficient $\gamma$, its determinant has degree $a$ and nonzero leading coefficient. By the triangular decomposition there it is independent of the linear tests. Evaluate at the indicated exterior specialization and take the first integer in $1,\ldots,a+1$ giving nonzero determinant. This same choice works throughout.

All matrices have polynomial dimension. The fixed jet and basis entries have polynomial bit length by the explicit construction. Rational elimination and the determinant checks preserve polynomial bit length by minor bounds, and only a bounded number of successive basis changes and matrix product stages occur. Choose a multiple of 32 for $k$ proportional to $r$ with sufficiently small constant and pad as in the five-slice proof. Clear the denominators of the exterior tensor by one positive integer, multiplying the whole parameter family by the same constant. This preserves membership since the loci are cones.

A separator restricts to a nonzero polynomial for general auxiliary parameters by nonvanishing at the specified specialization. It must vanish on every indicated plane by graph sufficiency. Their distinct linear factors give the degree bound. The [hyperplane estimate](../OrbitAndSecantEquations/DetProducts.md) and the cited limit argument give the cost bound since the restriction is affine in the three plane parameters and the plane normals lie on a nonsingular conic. This proves the claims.
