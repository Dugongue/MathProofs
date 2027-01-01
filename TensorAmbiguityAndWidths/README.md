# Stabilizer projections and the ambiguity of tensor isomorphism

Informal mathematical proofs for review. We consider dense three-tensors over explicit finite fields with separate changes of basis on the named modes. Both ordinary and determinant-one comparison are included. Bounds are in the total bit length $N$. In every polynomial promise the exponent is fixed before specifying the machine.

**The main result is [exact counting with two large Sylow projections](Loss.md).** Pass to concise supports and choose two modes. Let $G_i$ be the projections of the ordinary stabilizer on them. For $p=\operatorname{char} k$ assume

$$
          \prod_{i=1}^2 [\mathrm{GL}(V_i):G_i]_p \le (2+N)^a .
$$

The subscript takes the largest power of $p$ dividing the index. On this class there is a unique polynomially checkable transcript for the exact number of comparisons, even for zero and with prescribed determinants. Thus the two comparisons belong to promise $\mathrm{UP}\cap\mathrm{coUP}$. The condition itself has a UP test. All dimensions may grow, neither representation needs to be completely reducible, and no bound on the index of the joint action is imposed. Section 8 gives a family with growing losses in both modes.

The key distinction is between choosing among many Sylow subgroups and checking the short list of flags fixed by **one** proposed subgroup. The latter certifies Sylow maximality. Local changes around that list recover the action on composition factors, including coupled copies. Sorting and a separate small-field argument select one pair of flags. The proof uses [Panels](Panels.md) for the geometry of complete flags and [Widths](Widths.md) for the elementary complete-flag algorithm. Its large-field arithmetic is also detailed in [Dimension](Dimension.md).

## Other bounds

| Result | Scope |
|---|---|
| [Adjoint algebras, Theorems 1–2](Dimension.md) | On all inputs a verifier has at most $[G:K_1K_2K_3]$ accepting words, using the ordinary stabilizer of the concise tensor and the kernels of its three projections. Polynomial index suffices for FewP. A finer count uses only center maps and projective actions on multiplicities. |
| [Multiplicity spaces, Theorem 3](Dimension.md) | Small multiplicity spaces can be left free even when the corresponding simple matrix algebras are large. Section 6 gives exact counts for matrix multiplication over truncated polynomial rings in arbitrary dimensions. |
| [One large projection, Section 9](Loss.md) | With polynomial first projected $p$-index and a second intrinsic Sylow flag of width $w$ satisfying $q^w\le N^{O(1)}$, there are exactly $s^2$ words on positives, for $s$ second projected Sylow subgroups. Polynomial $s$ gives FewP. |
| [Low-rank generators](Radical.md) | A uniform bound modulo the normal $p$-subgroup extends the semisimple argument to arbitrary extensions. The tensor applications explicitly account for the remaining index inside the normal $p$-subgroup. |
| [Connected groups](Certificates.md) | Subject to the cited earlier frame and section lemmas, smooth ordinary stabilizers give an ambiguity bound by the Frobenius-fixed components of the determinant-constrained stabilizer, with a further refinement by the action on grades. |

The sharp width bound uses [Qiao and Zhang, Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=97). Enumeration gives a separate elementary bound with squared width in the exponent. The main two-projection theorem needs neither the sharp width theorem nor the Lie frame arguments. No membership assumption in a unique-maximum class is used to certify optimality.

**Unrestricted FewP remains open in these arguments.** In particular the all-input verifier bounds its ambiguity by a group index that can be superpolynomial. The results do not assert that the structural promises cover all inputs, and the alternative verifiers do not automatically give a verifier achieving their pointwise minimum.

