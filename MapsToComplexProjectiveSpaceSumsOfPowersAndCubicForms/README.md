# Maps to CP^n: sums of powers, cubic forms, and NP-hardness for closed 6-manifolds

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

For a closed oriented 2n-manifold M, homotopy classes of maps M → CP^n are H²(M), and the degree of the map given by x is ⟨x^n, [M]⟩. Which degree sets and which complexities arise in dimensions 6 and 8, and does the open NP-hardness question for closed 4-manifolds (quadratic, unimodular forms) have an answer one dimension up?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | [M, CP^n] ≅ H²(M); degree = ⟨x^n, [M]⟩ | KNOWN (classical), proof included |
| 2 | D(#_k CP^n, CP^n) = sums of k n-th powers; homotopy classes of degree-d maps are counted by the representation number | PROVED (immediate; also follows from known connected-sum additivity) |
| 3 | D(#3 CP³, CP³) = sums of three cubes. Membership is the sums-of-three-cubes problem: decidability OPEN, in P under Heath-Brown's conjecture. k = 2: decidable, in NP. k = 4: contains all d ≢ ±4 (mod 9). k ≥ 5: all of Z | PROVED (rows 3–4 cite Heath-Brown and Demjanenko) |
| 4 | D(#_k CP⁴, CP⁴): in NP; in P for k ≥ 16 | PROVED (cites Deshouillers–Kawada–Wooley) |
| 5 | Every integral cubic form F gives a closed smooth simply connected spin 6-manifold M_F with D(M_F, CP³) = 12·F(Z^b) | PROVED from Wall's classification (cited) |
| 6 | For closed smooth simply connected spin 6-manifolds (Wall invariants as input), "is there a map to CP³ of degree 12" is NP-hard, and counting homotopy classes of degree-12 maps is #P-hard (parsimonious from #X3C) | PROVED |
| – | NP membership and decidability of degree-d maps to CP³ for general 6-manifolds | OPEN (contains sums of three cubes) |

**Headline.** In dimension 4, NP-hardness of "is there a map to CP² of degree d" for closed manifolds is open (the form must be unimodular). In dimension 6 it holds outright for closed smooth simply connected spin manifolds, with a #P-hard count of homotopy classes. And the single fixed manifold #3CP³ already carries the sums-of-three-cubes problem as its degree question onto CP³.

## Known versus new

Theorem 1, connected-sum additivity of degree sets, Wall's classification, and the number-theoretic inputs (Heath-Brown's conjecture, Demjanenko, Deshouillers–Kawada–Wooley) are known. The identification D(#3CP³, CP³) = sums of three cubes is an immediate consequence of known facts, but we did not find it stated in the literature. The complexity statements 5–6 were not found in the literature.

## Weakest step

Wall's realisation theorem, cited and not re-read. The counting part also uses the cited parsimonious #P-completeness of exact cover by 3-sets.

## Open questions

1. Is "d ∈ D(M, CP³)" decidable for all simply connected 6-manifolds? This includes the sums-of-three-cubes problem.
2. Is it in NP?
3. For n ≥ 4: is there a closed simply connected 2n-manifold M with D(M, CP^n) undecidable? This would need homogeneous forms of degree n representing an integer to be undecidable, and the realisation of such forms as cup forms.
4. Complexity of binary cubic forms (b₂ = 2) with the form in the input.

## Credits

C. T. C. Wall; H. Duan and S. Wang; C. Costoya, V. Muñoz, A. Viruel and coauthors; D. R. Heath-Brown; V. A. Demjanenko; J.-M. Deshouillers, K. Kawada and T. D. Wooley; A. Baker; A. Thue; R. M. Karp; H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns.
