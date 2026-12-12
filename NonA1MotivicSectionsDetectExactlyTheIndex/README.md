# Non-A¹ motivic sections detect exactly the index

**Status:** written proof, not independently audited.

## Summary

Annala, Hoyois and Iwasa built a category MS of motivic spectra without A¹-invariance. Binda, Park and Østvær built the log motivic category logSH. D. Park (arXiv 2612.15717) proved that the two are equivalent.

A natural hope is that these non-A¹-invariant categories carry finer obstructions to rational points than classical A¹-homotopy theory. We show that for stable sections they do not. Over a field of characteristic 0, the existence of a stable section of a smooth variety's structure map is governed by the index alone, and in every one of the four categories.

## Main theorems

**Theorem A.** Let k be a field of characteristic 0 and U a smooth k-scheme, not necessarily proper. The following are equivalent:

1. U₊ → 1 has a section in MS(k).
2. U₊ → 1 has a section in logSH(k).
3. U₊ → 1 has a section in SH(k).
4. M(U) → ℤ has a section in DM(k).
5. ind(U) = 1, i.e. U has a 0-cycle of degree 1.

**Theorem B (log version).** Let (Y, ∂Y) be a smooth log-smooth pair over k. Then (Y,∂Y)₊ → 1 splits in logSH(k) if and only if the open part Y − ∂Y has index 1.

**Corollary C (decidability).** Over a number field K, the set of smooth K-varieties whose structure map splits in MS(K) is recursively enumerable. It is decidable if and only if "index = 1" is decidable. It is strictly larger than the set of varieties with a K-point, already for 0-dimensional affine examples.

**Consequence.** The MS/logSH section obstruction coincides with the index obstruction. It is blind to every Hasse-principle failure and every Brauer–Manin obstruction on a variety of index 1. On quadrics and cubic surfaces, where index 1 forces a rational point (Springer, Coray), it is equivalent to having a rational point.

## What is new compared with Park, AHI and BPØ

- Park's Corollary 1.2 makes smooth proper X₊ A¹-local in MS(k). Hom-groups between smooth proper objects therefore agree with those in SH.
- Theorem A covers **all smooth U**, including non-proper U whose U₊ need not be A¹-local. The section is assembled from transfers along the closed points (Spec k(x))₊, which are A¹-local by Park's corollary.
- Two further ingredients are needed to show that the transfers generate the unit of GW(k) exactly when the index is 1:
  - an Euler-trace computation, Tr(⟨1/f'(α)⟩) = ⟨1⟩ + m·h in odd degree 2m+1;
  - the identity Tr(h) = d·h.
- The logSH and decidability statements (Theorems B and C) are not in the cited papers.
- For SH alone and smooth proper X, the equivalence with 0-cycles of degree 1 is in the spirit of Asok–Haesemeyer (arXiv 1011.3186, 1108.3854). Our proof is independent and works for non-proper U.

## Open questions

1. For non-proper U, compute the image ideal of Hom_MS(1, U₊) → GW(k) and compare it with the SH image. Is Hom_MS(1, U₊) → Hom_SH(1, U₊) surjective?
2. Unstable or S¹-stable non-A¹ analogues: do they see more than the index?
3. Is the index-1 problem decidable for smooth varieties over ℚ? By Theorem A, this is equivalent to deciding MS-splitting.
4. Positive characteristic, with ℤ[1/p]-coefficients, via alterations.

## Credits

- D. Park, *Motivic spectra are logarithmic*, arXiv 2612.15717 (Theorem 1.1, Corollary 1.2). The proof of Theorem 1.1 was first found by an AI system with the author's hints, documented in Hexagon 2612.00199v2.
- D. Park, *On the log motivic stable homotopy groups*, HHA 27 (2025).
- T. Annala, M. Hoyois, R. Iwasa, arXiv 2303.02051.
- F. Binda, D. Park, P. A. Østvær, arXiv 2303.02729.
- X. Chen, arXiv 2611.39983.
- F. Morel (GW(k) = π₀ of the sphere).
- M. Hoyois and T. Bachmann (motivic transfers and trace forms).
- V. Voevodsky (motives, Suslin homology).
- A. Asok, C. Haesemeyer (stable A¹-homotopy and 0-cycles).

See [Proof.md](Proof.md) for definitions, statements and full proofs.
