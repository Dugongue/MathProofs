# Transfer theorems for simultaneous observations, orbit closures and selection

The strongest simultaneous result starts with a finite population. Assign each person one exponent, once and for all. A group observes the corresponding powers of a single sparse nilpotent matrix, up to a common change of basis. The following prescriptions can each be made for **every group at once**.

* Any list of polynomial rank tests can be made visible according to independent monotone access rules. For the assigned powers the ranks seen determine the whole joint similarity class and their order determines degeneration.
* Prescribe any family of finitely generated ideals $`J_C`$ in one polynomial ring, increasing with the group $`C`$ and zero for the empty group. One affine matrix family and one reference matrix realize $`J_C`$ as the inverse image ideal of the reference tuple's orbit closure. The equality includes multiplicities.
* Prescribe any decreasing family of computably enumerable sets of natural numbers, universal at the empty group. One integral affine family realizes these sets exactly by existence of integral parameters giving simultaneous unimodular similarity to a fixed reference.

For example take three observers. Require a parameter to vanish to order two for the first pair, impose a different equation for the second pair, and impose nothing for the third. All three together may impose any ideal containing the first two ideals. In the integral version the two pairs can carry unrelated enumerable problems, and all three can carry any enumerable subset of their intersection.

## Proofs and their scope

| Result | Transfer |
|---|---|
| [1. Sparse powers](Powers.md) | Arbitrary polynomial matrices to selected powers with exact shifted minors over rings |
| [2–3. Joint observation](Coalitions.md) | Connectivity criterion, one power per person and classification of integral solvability profiles |
| [4. Orbit ideals](OrbitIdeals.md) | A finite calculus of sums, products and powers and the simultaneous realization of inclusion diagrams |
| [5. Matrix triples](Triples.md) | Polynomial quiver families to affine triples preserving orbit ideals and singularities up to smooth factors, with every fixed pencil constant up to equivalence |
| [6–7. Congruence and composition](Doubles.md) | Symmetric and alternating triples, including all finite ideal expressions in one affine family |
| [8. Growth and selection](Selection.md) | Effective Presburger choice for positive upper tests with expanding residual functions |
| [9. Domain dichotomy](Domains.md) | A complete decision and synthesis classification on Boolean polynomial domains of semilinear carrier dimension at most two |
| [10. Stationary realizations](Entropy.md) | One stationary match simultaneously attaining the minimum rates of every Rényi order from zero to one under subexponentially many local schedules |

The geometric results compose. Apply the nilpotent construction to a list of ideals, view the resulting matrix as a one-loop representation, then pass to triples. One obtains the prescribed equations from orbit closures even though every fixed proper coefficient subspace gives a constant equivalence class. The affine family and reference sizes depend on the prescribed finite data. No efficient size bound is claimed.

The selection and entropy results are independent. In the first, the distinction between choosing all coordinates and choosing one with hidden witnesses already changes the exact arithmetical complexity on the domain $`m\le n^2`$. In the second, the same stationary law works for a continuum of entropy objectives. The output law for each schedule is required separately.

These are written mathematical proofs. The completeness statements concern the specified decision problems. The geometric statements concern pullbacks of defining ideals, with smooth equivalence asserted for the undoubled quiver construction.
