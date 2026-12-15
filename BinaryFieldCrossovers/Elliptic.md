# Elliptic curves, rank-two completion and code equivalence

A single division equation on $y^2=x^3+2x^2+4x$ over $\mathbb F_5$ gives three descriptions of the same extension threshold. For $s\ge1$, every solution of $[2^s]P=(2,2)$ first appears in degree $2^{s+1}$. Its abscissa determines a binary rank-two completion. For $s\ge3$ the same point equation also controls equivalence of two families of elliptic evaluation codes.

## Results

| Proof | Main conclusion |
| --- | --- |
| [Coupled Frobenius descent](Frobenius.md) | For integral point equations with a fixed coset of base-field targets, all successful degrees are multiples of a single least degree when any solution exists. The largest Smith invariant bounds it up to a sharp factor of two. |
| [Elliptic completion and certificate support](EllipticCompletion.md) | Two binary patterns have algebra dimension $4^s$ with different geometric multiplicities. The marked multiplier needs exactly $4^s$ monomials generically, even with all minors. The same argument sharpens the [earlier roots of unity](Completion.md) and [binary field](Tower.md) results. |
| [Equal Frobenius orbits](OrbitCompletion.md) | A binary pattern of linear order has $2^{s-1}$ field factors of equal degree $2^{s+1}$. The proof gives its zeta function, static and dynamic proof degrees, and an exact count of code equivalences when the evaluation set grows with the field. |
| [Elliptic evaluation codes](EllipticTransport.md) | With distinct rational points, supplied curve models, and dimension and codimension at least five, permutations come from curve isomorphisms, including at half rate. For binary fields the resulting count handles arbitrary generator constraints with field order and logarithm queries. Monomial equations admit direct polynomial-time counting. |
| [Precision of interpolation](Precision.md) | Smith coordinates give the exact number of input digits needed to recover selected outputs after division. A tensor-grid formula accounts for interactions invisible at the requested output precision. |

The proofs develop [the preceding results on binary fields and modular tensors](Further.md). They are written mathematical arguments. None requires the elliptic logarithm runtime claim, and none asserts priority. The generator-coset algorithm for codes uses the *multiplicative group of the coefficient field*, a different input from an elliptic point group.

## Source and verification scope

The starting point was Kaiyi Zhang, *Elliptic Curve Discrete Logarithms in L[1/2] Time*, research preprint, version 1, dated 16 December 2026. Sections 3, 4.1 and 7 respectively motivate the evaluation and multiplication formulas, primary decomposition, and interpolation before division.

The preprint distinguishes two bounds. In $L_q[1/2,c]=\exp((c+o(1))\sqrt{\ln q\,\ln\ln q})$, Theorem 1.1 uses some absolute positive constant. Its earlier formal search statement concerns promised valid inputs, including an explicitly presented finite field, a smooth Weierstrass curve and two rational points. It requires a fixed deterministic single-tape machine returning the least nonnegative solution or reporting absence.

A local Lean 4.36.0 kernel replay accepted the linked search export from the earlier release `ec-dlog-lean-v1`. The exported standalone specification matched the entire initial segment of the proof of that length. The linked declarations reference the expected search and single-tape statements. The axiom records were `propext`, `Quot.sound` and `Classical.choice`. The uncompressed proof SHA-256 was `9ec8e4e727cb78c4f54355247d0fa53e0b2e96f1da54b1da8c4c60fe865ebdf9`.

The export does not include the separate order-output declaration. Mathematically, a further search with target $-P$ returns $\operatorname{ord}(P)-1$, including for the identity point. Thus the existence of a bound with some constant transfers to the combined task.

Theorem 1.2 gives $\sqrt{12}$ by a different written argument. Under the stated operation and scan bounds, Section 10 minimizes $\max(10/\alpha,6/\alpha+\alpha/2)$ at $\alpha=\sqrt{12}$. Indeed the second term exceeds or equals $\sqrt{12}$ by $(\alpha-\sqrt{12})^2/(2\alpha)$ and the first is smaller there. The Lean supplements assume the needed confinement and cost bounds. The replay does not certify those assumptions, the explicit runtime bound or the new proofs here.
