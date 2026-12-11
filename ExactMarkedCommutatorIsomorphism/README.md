# Exactly marked commutator isomorphism is tensor isomorphism

Status: informal, not independently audited. Unconditional; nothing here depends on the Qiao–Zhang manuscript.

## Problem

An *alternating system with exact marks* consists of:
- an alternating bilinear map b: V × V → W, given by structure constants;
- vectors w_1, …, w_d ∈ W.

Two such systems are equivalent if there are A ∈ GL(V) and C ∈ GL(W) with b′(x, y) = C·b(Ax, Ay) and w′_k = C·w_k exactly.

For p odd and K = F_p, Baer's correspondence makes this isomorphism of p-groups of class 2 and exponent p in which given elements z_1, …, z_d of the derived subgroup must map to given elements z′_1, …, z′_d.

The companion package PinnedSystemEquivalenceIsTensorIsomorphism (its Theorem 3) proved only the *projective* version ≡ 3-TI. There the marks must match up to a common scalar ν. It left the exact version open, because the common scalar is only determined up to its square class. In group language the projective version allows a common power map on the marks.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Over every field K, exact pinned alternating equivalence (PinAlt_K) many-one reduces to the projective version (PPinAlt_K). One appends K³ with the three marks e_1∧e_2, e_2∧e_3, e_1∧e_3. Then any projective equivalence has ν = c² and can be rescaled to an exact one. | proved |
| 2 | Hence PinAlt_K ≡ AltMSI_K ≡ 3-TI over every field, with polynomial-time many-one reductions. This closes the open cell of the companion package's Theorem 3. | proved (with the companion Theorem 3 and Grochow–Qiao Prop. 7.3 / Cor. B, opened) |
| 3 | Duality with Λ²V: alternating maps with exact marks ≡ PinAlt_K, over every field. | proved |
| 4 | For p odd: isomorphism of p-groups of class 2 and exponent p with exactly marked elements of G′ is TI-complete (succinct model: structure constants of the commutator map). | proved (Baer; uniqueness by a Baer-sum argument written out) |
| 5 | By Cayley table, the marked version is in poly(N) given Qiao–Zhang Thm 9.1, by imposing marks on the isomorphism coset (Zhang–Wang–Zhuang, arXiv 2611.18084, Lemma 2.6). | proved modulo Qiao–Zhang 9.1 (unrefereed); routine |

**The key computation.** D ∈ GL_3(K) with D ω Dᵀ = ν ω for every alternating 3 × 3 matrix ω. Identify ω with w ∈ K³ via the form (x, y) ↦ det(w, x, y). Then DωDᵀ corresponds to det(D)·D^{-T}w. So det(D)·D^{-T} = ν I, which forces D = cI and ν = c². This holds over every commutative field, including characteristic 2.

## Prior art

- Grochow–Qiao, arXiv 1907.00309: 3-TI ≤ alternating matrix space isometry (Prop. 7.3) and membership (Cor. B).
- The companion package: the projective theorem and the gadget for PPinAlt ≤ AltMSI.
- Baer 1938 (correspondence for class 2, exponent p, p odd).
- Grochow–Qiao, arXiv 2306.16317, §4.3, "automorphism gadget lemmas": a general method for restricting TI to stabilisers. The exact problem might also follow from it, but we did not derive it that way.
- Using a rigid object to kill the scalar ambiguity is standard. We found no statement of this exact reduction.

## Open questions

- A version for alternating *trilinear* forms with marks: does a rigid 4-dimensional gadget with Λ³ do the same?
- The exact version over Z. The companion package's Step 0 fails over Z; the gadget part of this package works over every commutative ring where D = cI is forced, which includes Z.

## Credits

R. Baer. J. A. Grochow, Y. Qiao. W. Zhang, Z. Wang, J. Zhuang (mark imposition). Y. Qiao, C. Zhang (claimed polynomial-time group isomorphism). Companion package PinnedSystemEquivalenceIsTensorIsomorphism.
