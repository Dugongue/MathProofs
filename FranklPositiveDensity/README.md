# Frankl's conjecture at positive density, and families containing a top subcube

Frankl's union-closed sets conjecture is open, and it is not settled here. Its dense regime, taken at every fixed positive density, is the whole conjecture. **That reduction is already in X. Bai's preprint** (Section 11.1, DOI 10.5281/zenodo.25519906, 22 December 2026), with the same construction. This package writes it out with some additions, and proves one family of cases below the known density thresholds.

A family is union-closed if it contains the union of any two of its members. An element is abundant if it lies in at least half the members. The density of a family on n points with m members is m/2ⁿ.

## Results

| | Statement | Status |
|---|---|---|
| Thm 1 | From any counterexample with M members on n₀ points (empty set included) one gets a counterexample on n₀+N points, for every N, with the same value of (m−1)/2ⁿ. It contains every superset of an n₀-point set. | proved; the construction and its density are in Bai, Section 11.1 |
| Cor 2 | Frankl's conjecture is equivalent to its case m ≥ ε_n·2ⁿ, for any one sequence ε_n → 0. It is also equivalent to the statement, for every s, that a family containing all supersets of some s-point set has an abundant element. | proved; the density part is Bai's up to rewording, the s-point part is an added remark on the same construction |
| Cor 3 | If the s-point statement holds on a single ground size n ≥ s, Frankl's conjecture holds for all families on at most s points. | proved |
| (1) | With k = n − log₂ m and frequencies p_i: Σ(1/2 − p_i) ≤ k/2. So at bounded codimension the maximum frequency is at least 1/2 − k/(2n), and the difficulty is only in the strict inequality. | Reimer's theorem, restated |
| Thm 4 | A union-closed family containing every superset of some nonempty set of at most three points has an abundant element. | proved |

The construction in Theorem 1 is a few lines: multiply the counterexample by a power set and remove the rows that are empty on the old points but not on the new ones. Theorem 4 combines the relations between the eight fibres over the three points with the edge-isoperimetric inequality. Its families can have density close to 1/8.

Proofs are in [Proof.md](Proof.md). They are written by hand and use no computation. They have not been independently audited.

## What this says about the dense regime

Results of the form "Frankl's conjecture holds when m ≥ c·2ⁿ" have been proved for smaller and smaller c. By Corollary 2, proving this for every c > 0, even with the ground size allowed to depend on c, would prove the conjecture. A method that loses at any fixed density cannot be repaired by taking n large.

## Relation to earlier work

* Density thresholds: 2/3 (Balla, Bollobás and Eccles), slightly lower (Eccles), 1/2 − c (Karpas, arXiv:1708.01434), 17/48 (Long, Hexagon 2612.01185). A recent preprint of X. Bai, *The union-closed sets conjecture for dense families* (alphaXiv, 22 December 2026, DOI 10.5281/zenodo.25519906), claims 83/384. We have not checked the proofs of that threshold. We do not improve these thresholds.
* **Priority for the reduction.** Section 11.1 of the same preprint shows: if, for every ε > 0, the conjecture holds for all union-closed families on n points with at least ε·2ⁿ members, for all n ≥ n₀(ε), then it holds in general. The proof takes a counterexample 𝓕 containing ∅ and a disjoint set R, and forms {∅} ∪ {A∪B : ∅ ≠ A ∈ 𝓕, B ⊆ R}. This is the family of our Theorem 1, with the same count (|𝓕|−1)·2^|R| + 1 and the same conclusion. Bai has priority for it. When this package was written we had read only the abstract page and a summary of that preprint.
* **What we did not find there:** the wording with one sequence ε_n → 0, which follows at once from Bai's version with n₀(ε); the observations that the new family contains all supersets of the old ground set and stays separating; the resulting s-point form in Corollary 2; Corollary 3; and Theorem 4 as a statement. All of these except Theorem 4 are short remarks on Bai's construction.
* Bai also states a local theorem: more than a quarter of the subsets of Y, with one of them nonempty, force an abundant element of Y. Together with Step 1 of our proof it gives Theorem 4 at once. The proof here is independent of it.
* The observation that a missing set has at most one immediate predecessor in a union-closed family is used by Karpas. The facts about the Takagi-type function are in Long's paper. The average size theorem is due to D. Reimer (2003); Bai also states it in terms of the density, which is inequality (1).
* Long (Hexagon 2612.06645, 2612.06957) constructs new counterexamples from old ones with all frequencies strictly decreased, or with an odd number of members. Those constructions use large powers and do not keep the density. Bouchard's product with one free point (Graduate J. Math. 9, 2024) keeps the density but gives the new point frequency exactly 1/2.
* We searched the Hexagon and arXiv listings on union-closed families and did not find Theorem 4 there. No novelty is claimed for Theorem 1 or for the density part of Corollary 2.

## Open

* Families containing all supersets of a four-point set.
* For a fixed density c, is Frankl's conjecture at density c a finite problem? By (1) this is so for counterexamples whose frequencies stay below 1/2 − ζ, which have at most log₂(1/c)/(2ζ) points.
