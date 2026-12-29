# Additive motives of the twists

Use the [partition theorem](Twists.md) over a finite field with a geometrically connected finite étale $\Gamma$-torsor $Y\to C$ over a smooth projective curve. Suppose all cyclic partitions are indiscrete. Fix the tensor $T$ and write $\mathcal X_i$ for the descended smooth hypersurface families. We assume the earlier geometric construction used in that theorem.

**Proposition.** The relative Chow motives of all $\mathcal X_i$ over $C$ are isomorphic with rational coefficients. For each prime $\lambda\nmid|\Gamma|$ the same holds with $\mathbb Z_{(\lambda)}$ coefficients. These are isomorphisms of additive motives. We need no simultaneous choice of a single integral isomorphism at all primes. For a fixed tensor the proof only uses the finite group action and its linear descent.

## 1. Intertwining the twisting actions

Put $S=S_N$ for the label group. For any $g\in\Gamma$, the permutations $\rho_i(g)$ are conjugate in $S$ by the cyclic assumption. For each pair of indices there exists
$$
       u\in\mathbb Q[S]^\times,\qquad
       u\rho_i(g)=\rho_j(g)u\quad(g\in\Gamma).
$$
Indeed over $\mathbb C$ the restrictions of every irreducible $S$-module have identical characters and hence are isomorphic. Wedderburn's theorem gives a unit intertwiner in the complex group algebra. The equations are rational and linear, and the determinant of left multiplication is a nonzero polynomial on their solution space. It is nonzero somewhere over the infinite field $\mathbb Q$.

For the localized claim take $A=\mathbb Z_{(\lambda)}[S]$ and reduce modulo $\lambda$. In the semisimple quotient of $\mathbb F_\lambda[S]$, choose a unit intertwiner as follows. Each simple matrix factor is over a finite field. The two induced representations of $\Gamma$ on its natural module have equal Brauer characters because corresponding elements are conjugate already in $S$. All elements are $\lambda$-regular and the restrictions are semisimple since $\lambda\nmid|\Gamma|$. Hence the modules are isomorphic over an algebraic closure and over the finite coefficient field by descent of module isomorphism. This last descent also follows by taking a finite extension where the isomorphism is defined, restricting scalars and cancelling equal direct-sum multiplicities by Krull–Schmidt. Choose the resulting invertible matrices simultaneously.

Lift the resulting unit arbitrarily to $a\in A$ and average
$$
                u=|\Gamma|^{-1}\sum_{g\in\Gamma}
                     \rho_j(g)a\rho_i(g)^{-1}.
$$
It is an intertwiner with the same image in the semisimple quotient. It is therefore invertible modulo $\lambda$ since the radical is nilpotent. The determinant of left multiplication is a local unit, proving invertibility in $A$. In particular $\lambda$ can divide $N!$. For related methods see [the previous integral curve argument](../ArbitraryArityFrobeniusBlindnessCurvesBrauerManinAndMixedUnipotentHierarchy/README.md).

## 2. Descent of correspondences

Over $Y$ take the linear combination of graphs of the $S$-action with coefficients $u$, in the convention in which graph composition follows the group law. Its inverse is given by $u^{-1}$. The intertwining equation gives invariance under the twisted deck actions. On the relevant fiber products the pullback and pushforward for the finite étale cover satisfy
$$
              \pi_*\pi^*=|\Gamma|,\qquad
              \pi^*\pi_*=\sum_{\gamma\in\Gamma}\gamma^* .
$$
Thus after inverting $|\Gamma|$ the invariant correspondences descend and pullback is injective. As base change preserves composition, the descended correspondences are inverse. The same proof works for any simultaneously descended smooth projective varieties functorially acted on by $S$, including the line schemes of the smooth cubics and their length-two Hilbert schemes when smooth. None of these linear combinations of graphs is asserted to preserve products.

## 3. Varying the tensor as well

There is a further consequence **conditional on the earlier balanced-family constancy proof**, [Sections 1–5 of the motive note](../TensorProductsArithmeticAndFrobeniusOnPlaneSchemes/Motives.md). In a fixed diagram format use the independent named permutation algebra of the partition theorem. Its $S$-action on the label coordinates is the same for all $T$ and preserves each polynomial $J_T$ on those coordinates. Interpolate between two such polynomials on the affine line and take the prescribed coefficientwise $p^2$-power on the second copy. This action remains defined over the entire line since its matrices are prime-field permutations. The endpoints are the original equations.

In that proof the relative cohomological motive is pulled back from the ground field after inverting $p$. Pullback to the affine line is fully faithful on constant objects by homotopy invariance. Consequently the endomorphisms given by the action descend to the same constant object under a chosen constancy isomorphism. The endpoint isomorphism is $S$-equivariant. For smooth projective endpoints use the Chow correspondence realization of the pure objects as in the cited proof. Now extend the correspondences to $Y$, compose with the intertwiner above and descend. The additive motive is independent of both $T$ and $i$ with rational coefficients, and separately with coefficients $\mathbb Z_{(\lambda)}$ for $\lambda\nmid p|\Gamma|$. The same reasoning uses the corresponding relative summand statement for lines and length-two Hilbert schemes in characteristic two.

For fixed $T$ local isomorphism already gives equality of zeta functions of the closed fibers. The joint assertion for varying $T$ follows under this additional motive input by specializing the correspondences and taking rational étale realizations. The directly prescribed large-plane scheme is identical throughout by construction, with its nilpotents. It needs no motive argument.
