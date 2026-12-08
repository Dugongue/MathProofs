# Height barrier for tensor-isomorphism search over Q

Status: informal, for review. Written proof, not independently audited. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) remains open. No announced statement is used.

Context. Over Q, on strongly rigid 3-tensors (Aut T = {(aI, bI, cI) : abc = 1}, the generic case for n ≥ 8), special-linear isomorphism TI_SL reduces to one ordinary transporter plus an n-th-power test. So on that core, OQ 1.9 over Q is exactly TI search-to-decision. This package asks whether the arithmetic of Q (heights, order, many primes) makes search-to-decision easier than over F_q, and proves a barrier in the structure-query model.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Coset structure.** For any field K of characteristic 0, a one-sided structure query (left side built from copies of T, right side from copies of T′ = g₀T, same signature, arbitrary explicit marks and gadget sorts, any number of copies and any slot permutations) has yes-set {g₀} = g₁·P, a single left coset of P = pr_G(Stab(K)), where Stab is the algebraic stabiliser of the left data in G × (gadget group) and G = GL_n³. | PROVED |
| 2 | **Unipotent lifting.** P contains every unipotent K-point of its Zariski closure Ĥ (characteristic 0). Hence either Ĥ ⊇ SL_n³, and then the query is a function of the class of det g₀ (a charge query), or some root group meets Ĥ trivially. | PROVED |
| 3 | **Degree-free rarity.** Let g₀ be a fixed word of m = 6n(n−1) root elements x_α(t) (four alternating unitriangular blocks per mode) with t uniform in {0,…,H−1}. Then det g₀ = (1,1,1), every charge query is constant, and every other one-sided query is true with probability ≤ m/H, independent of the query size and of the gadgets. | PROVED (uses the four-unitriangular factorisation of SL_n over a field) |
| 4 | **Barrier.** In the one-sided model, any adaptive algorithm with Q queries outputs a transporter T → T′ with probability ≤ (Q+1)m/H. With entries of g₀ of b bits (H = 2^b), search needs 2^b/(6n²) queries, while the input has O(n³(b + size T)) bits. So over Q, search-to-decision in this model fails already in the height aspect, for any n ≥ 8. | PROVED |
| 5 | **Order and arithmetic do not help in-model.** Real-sign gadgets (Pfister similitudes, sums of four squares), norm gadgets and every other existential-over-Q device read g₀ only through det classes or through rare hits (by 1–2). In particular no one-sided query performs binary search on a coordinate ratio of g₀. | PROVED (corollary of 1–2) |
| 6 | **Two-sided queries** (T′ on both sides). The yes-set is a union over type-changing slot matchings σ of sets θ_σ⁻¹(c_σQ) with θ_σ(k) = (k on some slots, k⁻¹ on others). Each piece is constant on SL_n³(K) or rare (≤ m/H), so the bound becomes N_σ·m/H with N_σ the number of type-changing matchings. A bound independent of N_σ is open; this is the characteristic-0 form of the conjugation hinge already open over F_q. | PARTIAL |
| 7 | **Coordinate-reading route (outside the model).** For rigid T with infinitesimally rigid reduction at a good prime p, a Q-transporter is recovered from an F_p-transporter by Hensel lifting and rational reconstruction (LLL) in time poly(height of g₀). So Q-search on the rigid core reduces to F_p-search at one good prime. F_p-search is the hard problem itself (best known q^{O(n)}), so this gives no closure. | PROVED (standard) |

## Q versus F_q

- Over F_q (earlier barrier, TensorStructureQueriesSeeOnlyDeterminants), a non-charge query is true with probability ≤ 2·gcd(n, q−1)·q^{−(n−1)}, by minimal-index bounds, and individualisation by enumeration matches it with O(n·q^{n−1}) queries.
- Over Q the group SL_n(Q) has no proper finite-index subgroups, so counting by index is unavailable. It is replaced by unipotent lifting and a line argument in a box of height H. The bound is m/H per query, with exponent 1 rather than n−1, and it is independent of query size. Enumeration over Q needs an a priori height bound on the transporter and then costs H^{O(n)}.
- The charge part is the difference noted before: over Q the strongly rigid charge is an n-th-power test with no Kummer obstruction, so on that core search is the whole problem.

## Weakest step

Result 3 uses that a fixed word of four unitriangular blocks maps onto SL_n(K̄) (Vaserstein–Wheland); only Zariski density is needed, and any longer fixed word of root elements with dense image works with m adjusted. Second: Result 6 does not control the number of matchings.

## Literature

From memory, not re-read for this package (no PDFs were downloaded): graph isomorphism has search-to-decision by individualisation; for TI over F_q individualisation gives search with q^{O(n)} decision queries and no polynomial search-to-decision is known (Grochow–Qiao); cryptographic schemes based on tensor or code equivalence (ALTEQ, MEDS; Ji–Qiao–Song–Yun pseudorandom actions) assume hardness of search and do not supply a search-to-decision reduction. These statements should be checked against the sources.

## Open questions

1. A two-sided bound independent of the number of type-changing matchings.
2. Exponent n−1 instead of 1 over Q (box version of minimal index).
3. Height bounds for transporters of integral rigid tensors in terms of input height (polynomial or exponential bit length).

## Credits

Chen, Grochow, Qiao, Tang, Zhang (OQ 1.9); Grochow–Qiao (tensor isomorphism completeness); Vaserstein–Wheland (unitriangular factorisation); Borel (unipotent elements and Jordan decomposition in algebraic groups); Lenstra–Lenstra–Lovász (lattice reduction).
