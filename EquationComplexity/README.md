# Defining degree, circuit complexity and multiplicities of orbit closures and secants

These notes collect informal proofs for independent review. The degree lower bounds concern equations needed to define the entire variety. Low-degree equations can still exist and can detect other points. The circuit results distinguish polynomial ideal generation from set-theoretic definition.

## Degree at an exterior point

| Locus | Parameter | Lower bound for every equation separating the indicated point |
|---|---|---|
| [Determinant orbit closure](../OrbitAndSecantEquations/DetExplicit.md), including its small quartic test family | matrix size $d$ | $\exp(\Omega(d^2))$ |
| [Matrix multiplication and algebra laws](../OrbitAndSecantEquations/MatrixDegrees.md) | matrix size $N$ | $\exp(\Omega(N^2))$ |
| [Fixed graphs containing a cycle](../OrbitAndSecantEquations/GraphEquations.md) at critical physical dimensions | bond $N$ | $\exp(\Omega(N^2))$ |
| [Five matrix slices](../FewSliceEquations/SecFive.md), also cubic format | threshold $r$ and matrix side $r$ | $\exp(\Omega(r^2))$ |
| [Four matrix slices](FourImproved.md) | threshold $r$ and matrix side $r$ | $\exp(\Omega(\sqrt r))$ |

The last two rows apply to border rank and border cactus rank in every characteristic over algebraically closed fields. For border rank in the five-slice and cubic formats the quadratic exponent is optimal up to constants by parametrization and projection. The [explicit integral witness](../SharpSegreDefiningDegree/DetSegre.md) attaining the quadratic exponent over the complex numbers uses a larger constant number of slices. The other rows work over the complex numbers.

## Circuits and ideals

The [local transfer theorem](../OrbitAndSecantEquations/Transfer.md) recovers a hard coefficient by scaling an equation at a collision of branches. The [generator argument](../OrbitAndSecantEquations/HardGenerators.md) gives an entire quotient on which every nonzero direction incurs the circuit cost. For parameter $s$ equal to $d,N$ or $r$ above this cost in border arithmetic gates is at least
$$
                   \exp\left(\Omega((\log s)^2/(\log\log s)^2)\right).
$$
The estimate uses OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1, November 24, 2026. It is superpolynomial in the matrix size. For the determinant the full coefficient count is exponential in $d\log d$, so a superpolynomial circuit estimate in that count does not follow.

In the first three rows at least $\exp(\Omega(s^5))$ independent members of any polynomial generating family have this cost. For the five-slice and cubic Segre formats the corresponding number is $\exp(\Omega(r^4))$ by the [quiver construction](../SharpSegreDefiningDegree/SecQuiverGenerators.md) and [its field-independent version](../FewSliceEquations/AllFields.md). The latter also explains how to avoid losing a coefficient in positive characteristic. A [concise construction](../SharpSegreDefiningDegree/ConciseGenerators.md) gives $\exp(\Omega(r^{5/2}))$ members at full flattening ranks over the complex numbers. The five-slice construction realizes arbitrary affine schemes given by arithmetic circuits, including nilpotents, at linear cost in circuit size.

For individual equations the [product-of-powers bound](../OrbitAndSecantEquations/DetProducts.md), [extension to limits](../OrbitAndSecantEquations/DetBorder.md) and [four-slice construction](FourRestricted.md) allow unbounded powers in a restricted model. [Two Boolean determinant reductions](../OrbitAndSecantEquations/DetBoolean.md) even have polynomial-degree separators. [Ganz, Theorem 15.1](https://hexagonmath.org/pdf/2612.02001v1) asks for hardness of every rational separator at specific negative instances under a Boolean complexity assumption. Removing that assumption for those instances remains open here.

## Multiplicity comparisons and structured secants

The [full multiplicity comparison](../QuantitativeOrbitMultiplicities/README.md) gives determinant size $C m^5$ for padded forms of degree $m$ on at most $m^2$ variables and Waring order $C m^8$ for unpadded individual orbits. These estimates hold simultaneously for every coefficient degree. The [family bound](RepFamilyBound.md) quantifies an extension to invariant cones. For ordinary tensors see the [rank threshold near rectangular weights](../SharpSegreDefiningDegree/RepSegre.md). These statements compare dimensions, so they can coexist with individual separating equations.

A separate [block Hankel classification](../BinaryQuadraticSecants/README.md) gives exact border ranks and local defining ideals for the bidegree $(D,2)$ case with a binary first factor. This illustrates a setting where comparatively small minors suffice.
