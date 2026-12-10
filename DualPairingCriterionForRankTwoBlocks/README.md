# The dual-pairing criterion for rank-two blocks

Status: informal, not independently audited. Universality uses DPRM and J. Robinson's identity only.

**Question.** The two-edge path u_1v_1 + u_2v_2, u_2v_2 + u_3v_3 is universal (TwoEdgePathIsUniversal, same release), although every single-equation product gate has a trapped port. The mechanism is a 2×2 block of four equations. Which interfaces does this mechanism make universal, and what replaces the port number?

**Answer.** A rank-two form λ with carriers P (rows) and Q (columns) and affinely readable functionals f on P and g on Q gives a four-equation gate. It is a real product gate iff the *dual pairing* λ*(f, g) = fΛ^{−T}gᵀ is nonzero. Readability on both sides is not enough.

| | Statement | Status |
|---|---|---|
| Prop 1.1 | **Block identity.** If λ(R_i, C_j) = κδ_ij on two rows and two columns of a rank-two carrier pair, then f(R_1)g(C_1) + f(R_2)g(C_2) = κλ*(f, g), and the column values g(C_j) read the rotated row functional g′(x) = gΛ^{−1}Jx. The four values are independent iff λ*(f, g) = det[f; g′] ≠ 0 | proved |
| Prop 1.2 | A functional made readable by a block never gives a nondegenerate block with the functional it came from (λ*(g′, g) = 0). One-sided readability does not bootstrap | proved |
| Thm 2.1 | **Monomial families.** If a rank-two monomial form λ = c u_iv_j + c′u_kv_l has u_k seen by a rank-2 form missing u_i and v_l seen by a rank-2 form missing v_j, one fixed instance realises every c.e. set; over every domain R, POLY(R) reduces to it | proved |
| Cor 2.2 | (a) Diagonal families with a vertex of degree ≥ 2 (TwoEdgePathIsUniversal). (b) The alternating triangle: rows and columns in ℤ³ observed through the three Plücker coordinates of x ∧ y, one coordinate per equation, is universal. (c) Minors | proved |
| Prop 3.1 | In monomial families of rank ≤ 2, readable functionals on realisable carriers are coordinate functionals, so the criterion of Thm 2.1 (term by term) is exactly "λ*(f, g) ≠ 0 for some readable pair" | proved; integral bookkeeping written for coordinate carriers |
| Ex 3.2 | **Alternating two-edge path** (Plücker coordinates 12 and 23 observed separately): readable on both sides, but λ*(f, g) = 0. Blocks only copy | open cell |
| Ex 3.3 | **One-sided readability** (rows ℤ², λ = u_1v_1 + u_2v_2, μ = u_1v_3 + u_2v_2): degenerate by Prop 1.2 | open cell |
| §4 | **Corrected invariant (block port).** Block port 3 iff some form has rank ≥ 3, or π = 3, or some λ has a readable pair with λ*(f, g) ≠ 0. Block port 3 ⇒ universal (proved for monomial families and minors). Conjecture: block port ≤ 2 and untwisted ⇒ decidable | conjecture, proved in the cells listed in §4 |

**Why it matters outside logic.** For several integer "dot-product" statistics observed on pairs of unknown integer vectors, the dividing line between "decidable" and "encodes every Diophantine problem" is a one-line linear-algebra test on a single 2×2 Gram matrix: is the readable coordinate on the row side paired with the readable coordinate on the column side? It explains, in one formula, why the two-edge path of symmetric statistics is universal while the same path of alternating statistics (two Plücker coordinates) is not reached: for an alternating form the dual pairing of a coordinate with itself is zero.

**Corrects.**
- PortNumberOfBilinearInterfaces §5: the port law (π = 3 ⟺ universal) is false (TwoEdgePathIsUniversal); the port number must be replaced by the block port of §4.
- TwoEdgePathIsUniversal, Open (2), and the parallel suggestion that "two-sided readability" is the invariant: insufficient. The alternating two-edge path is two-sided readable and degenerate. The condition is λ*(f, g) ≠ 0.
- SupportGraphDichotomyForDiagonalInterfaces §4(a): the divisibility heuristic holds for a carrier against one-parameter partners only.

**Open.** (1) The alternating two-edge path and the one-sided cell (both: block port 2, readable carriers present, no known gate). (2) Twisted pencils (no readable carrier at all; companion package RankTwoPencilsAndHeckeTwists). (3) A proof that every pp-defined product gate in a rank-two family is a single-equation gate or a block (this would be the necessity theorem). (4) Non-monomial families: the criterion is stated with realisable carriers in general, proved for monomial families and their minors.

**Credits.** J. Robinson (1949); DPRM; the port-number framework of PortNumberOfBilinearInterfaces; the block lemma for the two-edge path, found first in TwoEdgePathIsUniversal and independently here.
