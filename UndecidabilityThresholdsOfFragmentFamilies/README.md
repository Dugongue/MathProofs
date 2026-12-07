# UndecidabilityThresholdsOfFragmentFamilies

**Status: written proof, not independently audited.** Statements marked BB assume Bhargava–Burungale (arXiv 2611.16130). Statements about product systems are conditional on Z.-W. Sun's universal system (arXiv 2609.01594).

Many undecidable problems come in graded families: number of unknowns, degree, number of products, fibre dimension, base dimension. This package sets up three thresholds for such a family and proves laws for them: monotonicity, a Myhill collapse, and transfer along Diophantine models. It shows that the undecidability threshold and the completeness threshold can differ, by an arbitrary amount. It also tabulates every threshold known for the problems under study, with its gap.

## Results

| # | Statement | Status |
|---|---|---|
| 0 | Definitions: undecidability threshold θ, completeness threshold θ₁, template threshold θ_T, known gap; θ ≤ θ₁ ≤ θ_T | definitions |
| Law 1 | Monotonicity: undecidable grades and Σ1-hard grades are up-sets | PROVED (trivial) |
| Law 2 | Germs: the identity map reduces dimension n to n + 1 for every regularity class, so the C^0 germ threshold θ = 3 is sharp, with empty gap | PROVED |
| Law 3 | Fibre dimension is monotone (free unknowns) | PROVED (trivial) |
| Law 4 | Above θ₁ every c.e. fragment is computably isomorphic to the halting set; e.g. all H_n, n ≥ 99, are isomorphic (cond. Sun) | KNOWN in substance (Myhill) |
| Law 5 | "Product-count-preserving" reductions are vacuous; the right notion is template reduction, and θ_T(H) ≤ 99 (cond. Sun) | PROVED |
| Law 6 | A linked Diophantine model of Z transfers a finite Σ1-hard fragment, with an explicit count; for Q (BB), 11(1 + w) unknowns suffice, w = number of witnesses in a Diophantine definition of Z in Q | PROVED |
| Law 7 | For fields: θ finite ⟺ uniformly undecidable | PROVED (in GaloisSourcesOfUndecidability) |
| 2.1 | There is a pseudo-finite field whose fragments of degree ≥ 2 all have one intermediate c.e. degree (so θ = (1, 2)) while no fragment is Σ1-hard (θ₁ = ∞), and the whole H10 has degree 0′ with H10(Z) ≤_1 it. No collapse above the undecidability threshold | PROVED |
| 3 | Table of thresholds and gaps: H10(Z) by unknowns (gap 2–10), by degree (gap {3}), by pairs (Jones, Sun); H_n (gap 3–98), Q_k (2–50); H10(Q) (BB); C[z] fibre dimension (2–10); C^0 germs (sharp at 3); Galois-source fields (θ = ∞) | KNOWN / CONDITIONAL / PROVED per row |
| 4.1–4.2 | Conjectures: fragment dichotomy over Z (each HZ(d, v), H_n, Q_k is decidable or 1-complete); θ = θ₁ = θ_T for finitely generated rings | CONJECTURE |

Strongest new statement (Theorem 2.1): the undecidability and completeness thresholds of a natural graded H10 family can differ. One field has every fragment of degree ≥ 2 at a fixed intermediate degree and no complete fragment, though the whole problem is Σ1-hard. So Conjecture 4.1 can only hold because of the arithmetic source of Z.

## Known versus new

- KNOWN: the threshold data for Z (Matiyasevich, Jones 1982, Sun 2021, Siegel 1972, Grunewald–Segal, Baker–Coates, Poulakis; collected in Gasarch's survey). Myhill's isomorphism theorem. Friedberg–Muchnik.
- From earlier packages in this collection, used as stated: the product and quadratic thresholds, the C[z], O(C) and germ thresholds.
- Not found stated: Laws 2, 5 and 6 in this form, and Theorem 2.1.

## Weakest step

Theorem 2.1 inherits Lemma 2.4 of GaloisSourcesOfUndecidability. That lemma bounds the degree of root queries by effective Bezout bounds (Heintz), which are cited and not re-derived. The table rows marked conditional inherit their conditions unchanged.

## Credits

Matiyasevich. Davis, Putnam and Robinson. Jones. Z.-W. Sun. Siegel. Grunewald and Segal. Baker and Coates. Poulakis. Gasarch (survey). Myhill. Friedberg and Muchnik. Ax. Chebotarev. Heintz. Bhargava and Burungale. Koymans and Pagano. Alpöge, Bhargava, Ho and Shnidman. Fried and Jarden.
