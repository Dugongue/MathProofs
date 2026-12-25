# Frankl's conjecture at positive density, and families containing a top subcube

Frankl's union-closed sets conjecture is open, and it is not settled here. This package shows that its dense regime, taken at every fixed positive density, is the whole conjecture, and it proves one family of cases below the known density thresholds.

A family is union-closed if it contains the union of any two of its members. An element is abundant if it lies in at least half the members. The density of a family on n points with m members is m/2ⁿ.

## Results

| | Statement | Status |
|---|---|---|
| Thm 1 | From any counterexample with M members on n₀ points (empty set included) one gets a counterexample on n₀+N points, for every N, with the same value of (m−1)/2ⁿ. It contains every superset of an n₀-point set. | proved |
| Cor 2 | Frankl's conjecture is equivalent to its case m ≥ ε_n·2ⁿ, for any one sequence ε_n → 0. It is also equivalent to the statement, for every s, that a family containing all supersets of some s-point set has an abundant element. | proved |
| Cor 3 | If the s-point statement holds on a single ground size n ≥ s, Frankl's conjecture holds for all families on at most s points. | proved |
| (1) | With k = n − log₂ m and frequencies p_i: Σ(1/2 − p_i) ≤ k/2. So at bounded codimension the maximum frequency is at least 1/2 − k/(2n), and the difficulty is only in the strict inequality. | Reimer's theorem, restated |
| Thm 4 | A union-closed family containing every superset of some nonempty set of at most three points has an abundant element. | proved |

The construction in Theorem 1 is a few lines: multiply the counterexample by a power set and remove the rows that are empty on the old points but not on the new ones. Theorem 4 combines the relations between the eight fibres over the three points with the edge-isoperimetric inequality. Its families can have density close to 1/8.

Proofs are in [Proof.md](Proof.md). They are written by hand and use no computation. They have not been independently audited.

## What this says about the dense regime

Results of the form "Frankl's conjecture holds when m ≥ c·2ⁿ" have been proved for smaller and smaller c. By Corollary 2, proving this for every c > 0, even with the ground size allowed to depend on c, would prove the conjecture. A method that loses at any fixed density cannot be repaired by taking n large.

## Relation to earlier work

* Density thresholds: 2/3 (Balla, Bollobás and Eccles), slightly lower (Eccles), 1/2 − c (Karpas, arXiv:1708.01434), 17/48 (Long, Hexagon 2612.01185). A recent preprint of X. Bai, *The union-closed sets conjecture for dense families* (alphaXiv, 22 December 2026, DOI 10.5281/zenodo.25519906), claims 83/384. We have read only its abstract page and a summary of its statements, not its proofs. We do not improve these thresholds.
* Bai also states a local theorem: more than a quarter of the subsets of Y, with one of them nonempty, force an abundant element of Y. Together with Step 1 of our proof it gives Theorem 4 at once. The proof here is independent of it.
* The observation that a missing set has at most one immediate predecessor in a union-closed family is used by Karpas. The facts about the Takagi-type function are in Long's paper. The average size theorem is due to D. Reimer (2003).
* Long (Hexagon 2612.06645, 2612.06957) constructs new counterexamples from old ones with all frequencies strictly decreased, or with an odd number of members. Those constructions use large powers and do not keep the density. Bouchard's product with one free point (Graduate J. Math. 9, 2024) keeps the density but gives the new point frequency exactly 1/2.
* We searched the Hexagon and arXiv listings on union-closed families and did not find Corollary 2 or Theorem 4. The argument for Corollary 2 is short, so it may be known.

## Open

* Families containing all supersets of a four-point set.
* For a fixed density c, is Frankl's conjecture at density c a finite problem? By (1) this is so for counterexamples whose frequencies stay below 1/2 − ζ, which have at most log₂(1/c)/(2ζ) points.
