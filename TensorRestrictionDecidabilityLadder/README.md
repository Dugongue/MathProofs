# Tensor restriction over Q and Z: which invertibility constraints decide decidability

**Status.** Informal, not independently audited. Much of the territory is prior art; the table says which parts.

## The problem

For tensors T ∈ R^{n1}⊗R^{n2}⊗R^{n3} and T′ ∈ R^{m1}⊗R^{m2}⊗R^{m3} over a commutative ring R, write (A,B,C)·T′ for the tensor obtained by applying matrices A ∈ R^{n1×m1}, B ∈ R^{n2×m2}, C ∈ R^{n3×m3} to the three modes. For a pattern P ∈ {G, M}³ let RES_P(R) be the problem: given T, T′, is T = (A,B,C)·T′ for some A, B, C, where the i-th matrix must be invertible (G) or may be arbitrary (M)?

- RES_GGG is tensor isomorphism (TI).
- RES_MMM is tensor restriction; with T′ the unit tensor ⟨r⟩ it is "rank ≤ r".
- RES_GGM asks whether the slice span of T′, transformed by a two-sided equivalence, contains the slices of T: matrix-space containment up to equivalence.

Over finite fields TI is in NP ∩ coAM and restriction is NP-complete. Over Q and Z the question is where decidability is lost. Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q) makes Hilbert's tenth problem over Q Σ⁰₁-complete, and that is what we use over Q.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | RES_GGG (TI) is decidable over Q (and every number field) and over Z. | PRIOR ART: Sarkisyan's orbit algorithm (stated as Theorem 4.3 / Corollary 4.4 of arXiv 2512.21182); applied to TI in the earlier package RationalTensorTransporters. Over Z: Grunewald–Segal 1980, as stated in Grochow–Qiao–Stange–Sun arXiv 2611.00735, §1 |
| 2 | RES_MMM is Σ⁰₁-complete over Z and over Q, already with T′ a unit tensor. | PRIOR ART: Shitov arXiv 1611.01559, Theorem 2 and Corollary 4. Over Q this is one line from Bhargava–Burungale |
| 3 | RES_GGM is Σ⁰₁-complete over Z and over Q, already with T a single slice diag(I_ρ, 0). There is a fixed format and a fixed source for which it is undecidable. Over every finite field it is NP-complete; over R it is ∃R-complete. | PROVED here. The matrix-rank core is close to Buss–Frandsen–Shallit (MinRank ≡ ∃-theory of the field, their Corollary 20); the tensor form, the integral Smith-form version and the fixed format are written out here |
| 4 | The step from GGG to GGM already loses decidability over Q and Z, and loses "not NP-hard unless PH collapses" over F_q. | PROVED (corollary of 1–3) |
| 5 | The one-G pattern (GMM, the same as MMG after permuting modes) contains SPAN-R1: is a given matrix space spanned by its rank-one elements? Equivalently, is the rank of a tensor equal to one of its flattening ranks? | PROVED reduction; decidability of SPAN-R1 and of GMM over Q is OPEN |
| 6 | Zariski orbit-closure containment over Q, "T ∈ closure of GL³(Q)·T′", and restriction-closure containment are decidable. | PROVED, routine; the border-rank case is in the earlier package UncomputableMultiplicationCounts |

The finite-field corollary in row 4 is a precise sharp line. TI over F_q is in NP ∩ coAM, so it is not NP-hard unless the polynomial hierarchy collapses (Boppana–Håstad–Zachos). Freeing a single mode makes it NP-complete. Over Q and Z the same single step goes from decidable to Σ⁰₁-complete.

## Method in one paragraph

A system of quadratic equations in z ∈ Q^m becomes a space 𝒦 of symmetric (m+1)×(m+1) matrices M, cut out by linear conditions in which M_00 plays the role of the homogenising 1. The target space is {diag(M_00·I_{m+1}, M) : M ∈ 𝒦}. A member has rank m+2 exactly when M_00 ≠ 0 and M has rank one, which means M = M_00·(1,z)(1,z)ᵀ with z a solution. If M_00 = 0, the rank is at most m+1. So "contains a matrix equivalent to diag(I_{m+2}, 0)" is solvability of the system. Over Z the Smith form needs |M_00|^{m+1}·content(M) = 1, which forces M_00 = ±1 and an integral solution.

## Open questions

1. Is SPAN-R1 decidable over Q? (Equivalently: is "rank = third flattening rank" decidable for rational tensors?) A negative answer settles the one-G pattern GMM. Up to permuting modes, it is the only pattern left open.
2. Is restriction-type degeneration over Q[ε] (approximation by curves defined over Q) decidable?
3. What is the complexity of TI over Q? Sarkisyan's algorithm gives no elementary bound.

## Credits

Sarkisyan (orbit problem for linear algebraic groups over number fields); Grunewald–Segal (arithmetic groups); Shitov (tensor rank ≡ polynomial systems); Buss–Frandsen–Shallit (MinRank); Bhargava–Burungale (Z Diophantine in Q); Matiyasevich–Robinson–Davis–Putnam. The ladder formulation, the GGM tensor theorem over Z with Smith forms, and the fixed-format statement are the additions of this note.
