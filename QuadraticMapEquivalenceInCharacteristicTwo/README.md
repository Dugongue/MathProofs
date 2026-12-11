# Quadratic map equivalence in characteristic two

Status: informal, not independently audited.
- Theorems 1–4 are unconditional.
- Theorem 5 is proved modulo Qiao–Zhang Theorem 9.1 (unrefereed manuscript), applied to 2-groups. In characteristic 2, that theorem goes through its Thms 8.10 and 9.2, which rest on steps a reader of the manuscript flagged as fragile:
  - Lemma 4.6, which covers only transpose-type involutions and feeds Thm 4.1;
  - the characteristic-2 cohomology vanishing in Thm 6.3 (Lemmas C.17 and C.27–C.30);
  - the amortisation Lemma E.22.
- Treat Theorem 5 as conditional on those steps too.

## Problem

A quadratic map Q: K^n → K^m is an m-tuple of quadratic forms. Two quadratic maps are *equivalent* if Q′(x) = C·Q(Ax) for some A ∈ GL_n(K), C ∈ GL_m(K). This is Patarin's isomorphism of polynomials with two secrets (homogeneous quadratic case). It is the same as *quadratic form space isometry* (QFSI): is there A with span(Q_k∘A) = span(Q′_k)?

When char K ≠ 2, quadratic forms are symmetric matrices, and QFSI is symmetric matrix space isometry (SymMSI). That problem is 3-tensor-isomorphism complete (Grochow–Qiao, arXiv 1907.00309, Cor. 7.4 and Cor. B). Qiao–Zhang (manuscript, 3 Nov 2026, Cor. 1.4(2)) claim time q^{O(n+m)} over F_q, again only for char ≠ 2.

In characteristic 2, quadratic forms and symmetric matrices are different GL_n-modules. Grochow–Ivanyos–Qiao–Sun (arXiv 2610.00874) reduce isomorphism of 2-groups of Frattini class 2 to QFSI over F_2 (their Thm. 3.6). They solve it in 2^{O((n+m)^{1.5})} and say the succinct group problem is TI-hard. Qiao–Zhang Thm. 1.3 / 4.1 / Cor. 4.2 solve the *tuple* problem in characteristic 2 (one A, no mixing C) in 2^{O(fn)} poly(n, m).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over every field K, the pairing ⟨C, q⟩ = tr(C·Q_q) between symmetric matrices and quadratic forms is perfect and GL_n-equivariant. Taking annihilators gives a polynomial-time many-one equivalence QFSI_K ≡ SymMSI_K. Spaces of dimension m go to spaces of dimension n(n+1)/2 − m. | proved |
| 2 | Quadratic map equivalence (QFSI) is TI_K-complete over every field K, including characteristic 2. | proved from Thm 1 and Grochow–Qiao Cor. 7.4 / Cor. B (opened) |
| 3 | Quadratic systems with constants, Q(x) = c with p right-hand sides in the input, up to x ↦ Ax and recombination C, are 3-TI-complete over every field. Round 1 had this only for char ≠ 2. | proved from Thm 1 and PinnedSystemEquivalenceIsTensorIsomorphism Thm 2 |
| 4 | The squaring map gives a bijection between 2-groups of Frattini class 2 (V = G/Φ(G), W = Φ(G)) and quadratic maps V → W over F_2 whose values span W. Isomorphism of groups is equivalence of the maps. So isomorphism of 2-groups of Frattini class 2 given by presentations is TI_{F_2}-complete. | proved (TI-hardness was stated by Grochow–Ivanyos–Qiao–Sun; membership is new here) |
| 5 | Over F_q with q = 2^f, the full coset of equivalences (A, C) of two quadratic maps K^n → K^m, with any number p of pinned constants, can be computed in time q^{O(n+m)} · poly(p). The proof uses G_Q ⋊ C_{q−1} and marked isomorphisms. | proved modulo Qiao–Zhang Thm 9.1 (unrefereed) |

Theorem 5 is the characteristic-2 counterpart of Qiao–Zhang Cor. 1.4(2). The companion package TensorIsomorphismCatalogueInSinglyExponentialTime reaches the same time bound through a different black box (Qiao–Zhang Thm 8.10, quotient tensor modules). The route here uses only the group-isomorphism theorem.

**Dimension warning.** Theorem 2's reduction into 3-TI goes through the annihilator. It sends n variables to a symmetric space of dimension Θ(n²). The q^{O(n)} tensor algorithm (Qiao–Zhang Thm 1.2) therefore gives only q^{O(n²)} along that route. Theorem 5 avoids the blow-up by going through groups of order q^{n+m}(q−1).

## Prior art and what is new

- **Prior art.**
  - The duality S(n,2) ↔ Q(n,2) is Grochow–Ivanyos–Qiao–Sun Fact 3.5, over F_2. They use it to pass from Higman's symmetric-matrix description to quadratic forms.
  - The correspondence between Frattini-class-2 2-groups and quadratic maps is classical (Higman 1960, as used there).
  - TI-hardness of the group problem is stated in Grochow–Ivanyos–Qiao–Sun §1.1.
  - SymMSI is TI-complete over every field: Grochow–Qiao Cor. 7.4 for hardness, and Cor. B with Futorny–Grochow–Sergeichuk for membership.
- **New here.**
  - Membership of characteristic-2 quadratic map equivalence, and of Frattini-class-2 2-group isomorphism, in TI.
  - The constants version in characteristic 2.
  - The q^{O(n+m)} bound over F_{2^f} from Qiao–Zhang 9.1 alone.

  All of these are short once the duality is written down over an arbitrary field. We expect experts to regard them as routine, but found no statement.

## Open questions

- A reduction from characteristic-2 QFSI to 3-TI with linear dimension growth. One would then get q^{O(n+m)} from the tensor algorithm itself. In odd characteristic this is immediate, because QFSI is SymMSI.
- 2-groups of class 2 that are not of Frattini class 2: quadratic maps over Z/2^k (Grochow–Ivanyos–Qiao–Sun §1.1 flag this). Membership in a TI class over Z/2^e is open.
- Inhomogeneous quadratic maps (affine Patarin IP) in characteristic 2 as a TI-membership statement.

## Credits

J. Patarin (IP problems). G. Higman (Frattini class 2 enumeration). J. A. Grochow, G. Ivanyos, Y. Qiao, X. Sun (2-groups of Frattini class 2, duality over F_2). J. A. Grochow, Y. Qiao; V. Futorny, J. A. Grochow, V. V. Sergeichuk (TI-completeness framework). Y. Qiao, C. Zhang (group isomorphism in polynomial time, claimed). W. Zhang, Z. Wang, J. Zhuang (imposing marks on isomorphism cosets, arXiv 2611.18084 Lemma 2.6). Companion packages PinnedSystemEquivalenceIsTensorIsomorphism and TensorIsomorphismCatalogueInSinglyExponentialTime.
