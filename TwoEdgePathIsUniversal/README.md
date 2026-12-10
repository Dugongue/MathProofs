# The two-edge path is universal

Status: informal, not independently audited. The universal side is proved from DPRM and J. Robinson's identity. The decidable side is quoted (SupportGraphDichotomyForDiagonalInterfaces Thm 3, modulo Diekert–Elder).

**Question.** Unknown integer vectors u, v ∈ ℤ³ are observed through two pairings,

  A(u, v) = u_1v_1 + u_2v_2  and  B(u, v) = u_2v_2 + u_3v_3,

one prescribed value per equation, with constant vectors allowed. Is this decidable? Every product gate built from one equation has a trapped port (port number 2). The candidate port law of this release (universal ⟺ port number 3) predicted decidability. The competing coupled-dimension law predicted universality.

**Answer.** The problem is universal. One fixed instance has, as answer sets, all the c.e. sets. The port law is false.

| | Statement | Status |
|---|---|---|
| Lemma 1.1 | **Block lemma.** Take two rows with entries (a_i, b_i) and two columns with entries (y_j, w_j), and impose a_iy_j + b_iw_j = δ_ij. This forces b_1w_1 + b_2w_2 = 1, and every (b, w) with b·w = 1 extends. The trapped entries a, y are *eliminated*, not read. Weighted version: α_1a_iy_j + α_2b_iw_j = α_1²α_2δ_ij | proved |
| Thm 4.1 | The two-edge path, with any nonzero integer weights, has one fixed instance (two right sides linear in e, n) solvable iff n ∈ W_e. Over every integral domain R, POLY(R) reduces to it | proved |
| Cor 4.2 | Every diagonal family whose support graph has a vertex of degree ≥ 2 is universal. The same holds for every interface with such a diagonal minor | proved |
| Thm 4.3 | **Diagonal dichotomy, corrected.** Universal iff some support has ≥ 3 elements or the support graph is not a matching. Decidable for matchings with sign-proportional weights. Open only for twisted matchings | proved, modulo Diekert–Elder on the decidable side |
| §5 | Refutes the port law. Confirms the coupled-dimension law in the diagonal class. Flattening-rank laws survive | consequence |

**How it works.** The B-equations read the shared coordinate u_2 of any vector whose third coordinate is pinned. The A-equations on a 2×2 block of such vectors force the column block to be the inverse of the row block, and the (2,2) entry of the identity YX = I involves only the shared coordinates. Pinning b_2 = 1 gives

  w_2 = 1 − b_1w_1,

a product with all three ports linked. Over a field the identity behind it is Σ_j φ(y_j)λ(x_j, q) = φ(q) for dual bases x, y of a nondegenerate block. A gate with a one-parameter partner never sees it, which is why the port number undercounts.

**Why it matters outside logic.** Several partial integer "dot-product" statistics are observed on pairs of unknown integer vectors. The theorem says that two rank-two statistics sharing one coordinate can already encode every Diophantine problem. For diagonal statistics, the dividing line is exactly whether any coordinate is shared, i.e. whether some coupled block has dimension ≥ 3. It is not the finer port count.

**Corrects.** PortNumberOfBilinearInterfaces §5, the port law, and its Open item (1). SupportGraphDichotomyForDiagonalInterfaces cell 4(a), and its §4(a) heuristic: eliminating the trapped coordinate leaves more than divisibility once carriers meet carriers. UnifiedProductReadoutLaw §5 item 2 and Proof §3 (the 2-edge path row): the port-law prediction "D" there is wrong.

**Open.** (1) Twisted matchings, e.g. u_1v_1 + u_2v_2 together with u_1v_1 + 2u_2v_2 on one block. No readable carrier coordinate exists there. (2) The non-diagonal analogue, treated in a companion package of this release. Readable functionals f, g on both carriers of a nondegenerate block are needed, together with the nondegeneracy f^TΛ^{−T}g ≠ 0 (for alternating blocks the block only copies). That package also covers the pencil cell and the one-sided cell.

**Credits.** J. Robinson (1949); DPRM; Diekert–Elder (decidable side, via SupportGraphDichotomyForDiagonalInterfaces); Shitov and RankLawForIntegralBilinearForms (supports of size ≥ 3). The same block mechanism was found independently in a parallel analysis of this release.
