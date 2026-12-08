# Two commutative modes remove the torus coset search in special-linear tensor isomorphism

Status: informal, for review. Written proofs, not independently audited. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open:** it asks whether special-linear 3-tensor isomorphism reduces to ordinary 3-tensor isomorphism over the same field.

The geometric rank-frame reduction and its torus-kernel extension use covariant point data in one mode. With large commutative point-fixing algebras, both leave a cyclic torus coset search (CTS). This package shows that the search disappears when a second mode also carries commutative covariant point data. The coset of transporters then becomes an explicit free rank-one module over an étale multiplier algebra, computed by linear algebra. The determinant question becomes one multiplicative system over finite fields.

| Result | Statement | Status |
| --- | --- | --- |
| Lemma 1 (multiplier module) | After matching the covariant points in two modes, the transporters correspond to pure tensors c ⊗ b^{-1} in an explicit coset τ_* B^* inside the étale algebra L_Y ⊗ L_X. Here B is the multiplier algebra of the slice space and τ_* is found by linear algebra. | proved (elementary) |
| Lemma 2 (Kummer system) | For each prescribed determinant triple, existence of a transporter respecting a matching is a mixed-field multiplicative system. It is decided deterministically (generator-free, no discrete logarithms). Its obstructions are Kummer classes in H^1(F, π_0) of a diagonalisable kernel. | proved, using the companion generator-free decision |
| Theorem C | Over fixed F_q, suppose two of the three modes carry covariant finite point data whose point-fixing algebras are commutative semisimple, with any number and degrees of factors. The third mode is arbitrary. Then prescribed-determinant transport, and the full determinant coset, have a deterministic polynomial-time Turing reduction to ordinary TI over F_q. | proved (informal) |
| Proposition 3 (family) | Galois-twisted code tensors V × R → R, (v, u) ↦ vu, for étale R and V ⊂ R with no zero or proportional coordinates. The centroid gives the point data in two modes, and ordinary TI on the family contains monomial equivalence of projective linear codes. Theorem C applies. With a field factor of degree above C log N, these instances lie in the residual CTS core of the one-mode framework, because every spectral pencil is rank-constant. | proved (informal) |

Known versus new. The marked-query compiler, rank-point matching and stabiliser chain are from the earlier rank-frame work and CGQTZ Theorem 4.1. The kernel and CTS framework is from the torus-kernel package. The mixed-field decision procedure is from the generator-free package. Code equivalence as tensor isomorphism is from Grochow–Qiao. New here: the two-mode linearisation (Lemma 1), Theorem C, the code-tensor family with its centroid point data, and the observation that the CTS residual is a single-commutative-mode phenomenon. A web search found no prior treatment.

How the naturality barrier is evaded. Oracle queries only match covariant points. The orientation-sensitive data are determinants of base maps computed from the target's raw coordinates (det g_0, det h_0 and κ_1 in the proof). They are compared with the norm characters of the kernel torus outside the oracle. The reduction is Turing.

Weakest step: reliance on the companion mixed-field decision theorem, which is itself unaudited. The compilation of point marks in two non-label modes into one ordinary TI query has now been checked against the published compiler (CGQTZ Theorem 4.1 = Futorny–Grochow–Sergeichuk Theorem 1.1). It holds: that theorem treats all spaces of a tensor system alike, and the marks pack into 16 tensors of order at most 3, independent of the number of marks. See [CompilerCheck.md](CompilerCheck.md).

Open questions: CTS with commutative data in only one mode; large non-commutative simple factors; tensors with no finite covariant point sets (the generic hard core); a many-one version.

Proofs: [Proof.md](Proof.md).

Credits: X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Open Question 1.9, Theorem 4.1); V. Futorny, J. A. Grochow, V. V. Sergeichuk (tensor systems); J. A. Grochow, Y. Qiao (code equivalence and TI); H. W. Lenstra (finite field isomorphisms); E. Berlekamp (factoring); R. Kannan, A. Bachem (Smith form); S. Lang (Lang's theorem).
