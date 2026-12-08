# Lang descent of the determinant charge of a tensor

Status: informal, for review. Written proofs, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open:** it asks whether special-linear tensor isomorphism reduces to ordinary tensor isomorphism.

Over a finite field, the special-linear classes inside one ordinary class of a tensor A form a torsor under the charge group C_A = (F^*)^3 / det Aut(A). This package splits C_A canonically, for every tensor, into a geometric part and a Kummer part, and records how each part behaves under extension of scalars and under invariants. The aim is to pin down what descent, twisting and extension-field routes can and cannot read.

| Result | Statement | Status |
| --- | --- | --- |
| Theorem 1 | Let S = det(Aut A) as an algebraic group. There is an exact sequence 1 → ker(H^1(F, π_0 K) → H^1(F, π_0 G)) → C_A → (F^*)^3/S(F) → 1, where K is the kernel of the determinant on G = Aut(A) (Lang's theorem). | proved (standard) |
| Theorem 2 | Restriction to an extension E is injective on the geometric part. The union of its kernels over all finite E is exactly the Kummer part. For abelian π_0 K the Kummer part dies over the extension of degree (Frobenius order)·(exponent). | proved |
| Proposition 3 | O/SL^3 ≅ G_m^3/S for the geometric orbit O. Every SL^3-invariant function sees exactly the geometric part, through relative invariants, and none of the Kummer part. | proved |
| Proposition 4 | Restriction of scalars, twisting by automorphism cocycles and all GL-functorial constructions are natural queries, hence blind to the whole charge. Extension-field queries lose exactly the Kummer part. | proved |
| Example | Rigid n×n×n tensors: geometric part F^* (product of determinants), Kummer part (F^*/F^{*n})^2, total (q − 1)·gcd(n, q − 1)^2 | recovers the known count |

Known versus new. Lang's theorem and the Galois-cohomology sequences are classical. The rigid-tensor count and the invisibility of "twins" to invariants were known for generic tensors. New here: the decomposition for every tensor, and the characterisation of the Kummer part as exactly what finite extensions forget. Together these give an exact statement of what descent and twisting queries can see. This is a structural, negative-type result; it gives no reduction.

Weakest step: the use of the reduced stabiliser in characteristic p. It has the same rational points, so the statements are unaffected.

Open questions: compute S = det(Aut A) as an algebraic group from TI answers (even its identity component); evaluate the geometric part on rigid tensors (the product of the three determinants) from TI answers; read Kummer classes from non-natural rational data beyond the classes with two commutative modes.

Proofs: [Proof.md](Proof.md).

Credits: S. Lang; J.-P. Serre (Galois cohomology); X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Open Question 1.9).
