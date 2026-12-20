# Full cubics from smoothable Frobenius algebras

Let $A$ be a commutative associative unital complex algebra of dimension $n$. Assume a linear functional $\lambda$ makes $\lambda(ab)$ a nondegenerate pairing. For the cubic $F(a)=\lambda(a^3)$ the following conditions are equivalent.

1. $A$ is smoothable.
2. The symmetric border rank of $F$ is $n$.
3. The ordinary border rank of its symmetric trilinear form is $n$.

This is the Frobenius case of the connection between binding tensors and smoothability. For background see [Ganz, Section 9](https://hexagonmath.org/pdf/2612.04058v1).

**Proof.** In a smoothing retain the fixed functional on the ambient vector space. In the split algebras it gives a weighted sum of $n$ coordinate cubes. Passing to the limit proves the symmetric upper bound. The contraction at the unit is invertible, giving the opposite lower bound even without symmetry.

For the converse write $T(a,b,c)=\lambda(abc)$. Approximate it by tensors $T_i$ of rank at most $n$. With $e$ the original unit, identify $T_i(a,-,-)$ with a map from the second space to the dual third space and put

$$
L_i(a)=T_i(e,-,-)^{-1}T_i(a,-,-).
$$

The inverses exist eventually. In a length-$n$ expression, invertibility forces the second and third lists of covectors to be bases and all first covectors to be nonzero at $e$. In the coordinates given by the second covectors the operators are diagonal, with entries the first covectors evaluated at $a$ divided by their values at $e$. Their limit is multiplication by $a$ in $A$ by nondegeneracy. Therefore $P_i(a)=L_i(a)e$ converges to the identity map. Eventually it is invertible, so the $L_i(a)$ fill the diagonal algebra and evaluation there at $e$ is an isomorphism. Transport its product by that evaluation. Explicitly the product of $x,y$ is $L_i(P_i^{-1}x)y$, which tends to $xy$. These are split products, proving smoothability.

For rational structure constants and a supplied rational functional the cubic coefficients are obtained by two multiplications and symmetrization on basis vectors, with polynomial bit complexity. This is a transfer theorem. The local algebras in [the half-ideal theorem](Half.md) generally have a multidimensional socle, precluding such a functional since a socle vector killed by the functional then pairs to zero with the whole algebra. Moreover their decision problem constrains the smoothing. The two results cannot simply be chained to assert hardness for fully specified cubics.