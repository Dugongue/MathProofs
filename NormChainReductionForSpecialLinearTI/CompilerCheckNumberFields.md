# Compiler check over number fields (and every field)

Status: informal, for review. Written proof, not independently audited. Verdict: **the weakest step of this package holds. No correction is needed.** The fixed-signature compiler and the ordered-coordinate-algebra slot device do not depend on the field. They work verbatim over Q, over number fields, over R and Q_p, and over finite fields. The compiled tensors have the same bit size as the input up to a polynomial factor. Open Question 1.9 remains open.

## 1. Source

CGQTZ Theorem 4.1 is a restatement of Futorny–Grochow–Sergeichuk, *Wildness for tensors*, Linear Algebra Appl. 2019 (arXiv 1810.09219), Theorem 1.1. We read the full proof (Sections 2–5). Statement: let G be a directed bipartite graph whose left vertices (tensors) each have at most three arrows, and let d be a dimension vector. Then there is a partitioned 3-array F(X) with the following properties. Its first p spatial blocks are the arrays of the representation, and every other entry is 0 or 1. Two representations of dimension d are isomorphic iff their images are equivalent under GL × GL × GL. The abstract and Section 1 say "over an arbitrary field", and the proof bears this out.

## 2. Every step of the proof is field-free

| Step (FGS 2019) | What it uses | Field dependence |
|---|---|---|
| Lemma 2.1 (equivalence = linear reconstructions of slices) | Elementary row and column operations | none |
| Lemma 2.2 / Thm 2.1 (deleting a partition) | Identity blocks of size 2^{k−1}r, with r = min(m, n) + 1. Rank comparisons force the slice-reconstruction matrix to be block diagonal (eq. 29). Then the Krull–Schmidt theorem for representations of the quiver with t parallel arrows | Ranks are field-free. Krull–Schmidt holds for finite-dimensional representations over any field (endomorphism rings of indecomposables are local) |
| Cor. 3.2–3.4 (tuples; (1,2)- and (0,3)-tensors) | Equating identity blocks gives relations such as R^T I U s = I | none |
| Thm 4.1 (linked block-equivalence: equal or contragredient diagonal blocks) | Identity blocks attached to fresh strata. A final 1×1×1 block [1] gives abc = 1, and rescaling by (a^{-1}, b^{-1}, c^{-1}) gives an exact linked equivalence | none: the scalars satisfy abc = 1 by an equation, not by root extraction |
| Lemma 5.1 (padding vertices with fewer than three arrows) | New 1×1×1 tensors [1] whose arrows have mixed directions, so the scalar acts as (a, a, a^{−T}). This forces a = 1 | none. With three same-direction arrows one would get a^3 = 1, which depends on the field. FGS avoid this by the choice of directions |
| Section 5 (system ⇔ linked block-equivalence of the direct sum) | Bookkeeping | none |

Size: the array has polynomial size in Σ dims times 2^{O(t̄)}, where t̄ is the number of strata. That number is fixed by the signature (number of spaces and tensors, plus a fixed number of linking strata). Entries outside the input blocks are 0 or 1, so over a number field the compiled pair has the same coefficient field and the same coefficient heights as the input.

## 3. The ordered-coordinate-algebra slot device is field-free

The device consists of an algebra C = K^I with multiplication, a shift s, a marked first idempotent e_0, and an action C × Z → Z by block projections. An invertible linear map preserving the multiplication of the split étale algebra K^I is an algebra automorphism: it sends 1 to a nonzero idempotent fixed under multiplication, hence to 1. Over any field such an automorphism permutes the primitive idempotents e_i, the only primitive idempotents of K^I. Commuting with s and fixing e_0 forces e_j = s^j e_0 to be fixed, so φ_C = id. Pinning a finite field extension M by a marked primitive element θ works over any K: an algebra automorphism fixing a generator is the identity. The slot argument (multipliers w_j ∈ M^×) is linear algebra over M.

The norm-chain system uses spaces shared between several maps (U in μ_U and α; Z in κ, α, β and the marks). FGS allow a right vertex to carry several arrows, so this is a legitimate representation of a bipartite graph. Marked vectors are order-1 tensors, which Lemma 5.1(2°) pads. Every map in the system has order ≤ 3.

## 4. Consequence

Theorems 1–3 of this package hold as stated, over every number field and indeed every field. The cyclic-algebra package, which uses the same compiler over number fields, inherits this check. The only cost to watch is the 2^{#strata} factor, which is bounded for fixed signatures.

## Credits

V. Futorny, J. A. Grochow, V. V. Sergeichuk (Wildness for tensors, 2019); Chen, Grochow, Qiao, Tang, Zhang (Theorem 4.1, Open Question 1.9).
