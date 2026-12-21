# Individual separators for four slices in the product-of-powers model

Over $\mathbb C$, for every sufficiently large $r$, in format $4\times r\times r$ there is a tensor outside the border cactus rank at most $r$ locus such that every polynomial separating it even from the smaller border rank at most $r$ locus satisfies
$$
                              s+L\ge \exp(\Omega(\sqrt r))
$$
if it is a coefficientwise limit of sums of $s$ products of arbitrary powers of polynomial bases of total degree cost $L$ in the sense of [the debordering theorem](../OrbitAndSecantEquations/DetBorder.md). Every such separator also has ordinary degree at least $\exp(\Omega(\sqrt r))$. The point here uses general constants. The circuit assertion concerns this restricted model.

## 1. A star with two extra sinks

Use the flags of [the square-root exponent construction](FourImproved.md) with $k$ divisible by 32. Before the last scalar test the solutions have distinct lines $\ell=P\cap F$ in the extra source $F$. Choose forms $L_1,H_1$ such that $L_1$ does not vanish on these lines and the ratios $\beta=H_1(p)/L_1(p)$ for generators $p$ of the lines are all distinct. There are $N\ge\exp(\Omega(k^2))$ such values.

Retain all the old inclusion arrows and omit the last scalar test. Add two sink vertices of ambient dimension two, each receiving the arrow $(L_1,H_1)$ from $F$. Add one source vertex of ambient dimension three with coordinates $(a,b,c)$ and arrows $(a,b)$ to the first new sink and $(b,c)$ to the second. At each of the three new vertices the desired dimension is one. Impose the linear equation
$$
                              T a-X b-Y c=0
$$
on the new source, with scalar parameters $T,X,Y$.

Each solution on the old vertices forces both new sink lines to be $(1,\beta)$, and these in turn force the new source line to be $(1,\beta,\beta^2)$ since $b=\beta a$, $c=\beta b$. Thus on the parameter space the solution set is the union of the planes
$$
                             T=\beta X+\beta^2Y.
$$
There are only finitely many subspace choices before the test, so choose simultaneous transverse complements as in the star construction.

For the integer weights in the moving-plane construction multiply all old weights by $5^3$ and give the three new vertices weights $1,5,25$ in any order. In the weighted dimension equality, reduction modulo $5^3$ forces the three new dimensions separately since all three ambient dimensions are less than five. Division by $5^3$ after removing their terms gives the original equality, which forces all the old dimensions by [the dimension argument](FourImproved.md). The maximum weight on the old center is still $O(k)$ and all other weights are bounded.

## 2. Recovering the incidence at a common collision

Apply [the moving-plane construction](../FewSliceEquations/FourSlices.md) with this enlarged bipartite graph. Use one diagonal block pencil with irreducible characteristic polynomial for each vertex, choosing slopes disjoint as there, with orders equal to the common multiplier $l$ times the new weights. Every arrow goes from a source to a sink. Give each arrow a private source copy and a private target copy at its two ends, possible for large $l$. Therefore all lower left blocks can still be matched independently, even for arrows leaving the same source. Put the linear test on one source copy with values in the forbidden end space. The resulting tensor depends affinely on $T,X,Y$. Total padded dimension is $O(lk^2)$, so $l$ of order $k^2$ with large enough constant again provides more grid points than the moving Plücker degree.

For clarity, project the moving subspace onto all sources and intersect it with the sum of all sinks after removing the end summands. Both resulting spaces split by vertex over the rational function field by coprimality, and also at the chosen collision of unchanged projection rank, by specialization of the coordinate projector conditions. At the common eigenvalue the restricted multiplicities recover the weighted dimension equation exactly as in the original proof. Given a source eigenvector in the projection, lift it and apply the ordinary pencil minus the common eigenvalue. The result belongs to the sink intersection. Applying the left eigenvector at **one chosen sink**, ignoring the other sinks, kills the contribution from the lift and retains the desired arrow times nonzero copy coordinates. There is at most one arrow from any given source to any given sink. This gives every inclusion separately. The scalar test follows from nonvanishing of the source copy coordinate. Conversely each solution by graphs gives membership by the constant-graph argument. Thus the inverse image of either locus is precisely the union of the displayed planes.

Choose $k=\Theta(r^{1/4})$ with a sufficiently small constant and pad to threshold $r$ as in the square-root exponent construction. The tensor at $(T,X,Y)=(1,0,0)$ is exterior to both loci. A separator pulls back to a nonzero polynomial divisible by all $N$ distinct plane factors. This proves the degree assertion. The slope pairs $(\beta,\beta^2)$ have no three collinear by Vandermonde. Affine substitution preserves the product-of-powers cost bounds. The [hyperplane estimate](../OrbitAndSecantEquations/DetProducts.md) bounds the number of these factors polynomially in the cost for exact sums, and the [limit argument](../OrbitAndSecantEquations/DetBorder.md) has polynomial overhead. Therefore $s+L$ is at least a fixed positive power of $N$ up to constants, yielding the claimed estimate. $\square$
