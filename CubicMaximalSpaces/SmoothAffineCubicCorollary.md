# A smooth affine cubic isomorphic to affine space with a hard plane scheme

This corollary uses the complete zero-one cubic construction and proof in `CubicMaximalSpacesBinary.md` in the same package. Its scope concerns **ambient affine linear spaces** in the specified cubic embedding.

**Corollary.** Over every field $K$, deciding whether a smooth affine cubic hypersurface with zero-one coefficients and a marked $K$-point contains an ambient affine linear space of tangent-allowed dimension $5p$ through that point is NP-hard, even for the explicit family below whose underlying affine variety is isomorphic to $\mathbb A_K^{8p}$. On this family, the scheme of such spaces is split finite étale, with length and $K$-point count equal to the number of proper 2-colorings of an input 3-uniform hypergraph; counting is #P-complete under polynomial-time Turing reductions.

**Proof.** Take the homogeneous cubic $F_H$ of the companion proof, with $p\ge3$, and pass to the chart $w=1$. Its equation has the form
$$
 z+g_H(x_1,y_1,\ldots,x_p,y_p,t_1,s_1,\ldots,t_p,s_p)=0,
$$
where $g_H$ has degree at most three and only zero-one coefficients. Projection onto the $8p$ coordinates other than $z$ gives a polynomial isomorphism from this hypersurface to $\mathbb A_K^{8p}$, with inverse sending the coordinates to $(z=-g_H,\ldots)$. In particular the entire affine hypersurface is smooth, since its derivative with respect to $z$ is one. The origin is the marked point.

An affine linear space through the origin on this chart is the chart of a unique projective linear space through $[1:0:\cdots:0]$ in the homogenized cubic, and conversely. Its tangent quadratic is the split hyperbolic form $\sum_i x_i^{\mathsf T}y_i$ with a $2p$-dimensional radical, so the largest dimension permitted by that tangent quadratic is $5p$. The companion proof classifies the spaces attaining this bound and proves that their scheme is split finite étale, with one point per proper 2-coloring. The same bijection and reductions give the stated decision and counting hardness. $\square$

The affine variety is abstractly affine space; the hardness concerns linear subspaces in its given cubic embedding. No claim of projective smoothness is made.
