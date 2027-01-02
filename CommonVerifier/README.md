# When do the power and Mersenne verifiers agree?

For graph isomorphism (GI), ordinary tensor isomorphism (TI) and determinant-one tensor isomorphism ($\mathrm{TI}_{\mathrm{SL}}$), **unrestricted UP membership remains open**. We give an exact relation between two verifiers on general inputs under the indicated hypotheses, and one common verifier on larger specified domains. These are informal mathematical arguments for review.

Use simple labeled graphs and dense trilinear forms over explicit finite fields, with three independent invertible maps and, in the special-linear case, determinant one in each slot. A field can be fixed or described by a binary prime and a dense irreducible polynomial. All auxiliary data have canonical encodings with unique padding. The two counts below concern accepting words, which need not be actual isomorphisms.

## General inputs

An EP verifier has zero accepting words on negatives and a power of two on positives. MNP uses positive counts of the form $2^b-1$ instead. With a **single** verifier the count must be $2^0=2^1-1=1$ on every positive input. This is precisely the defining condition of UP. The [earlier separate counts](../IsomorphismAndRestrictedCounts/Targets.md) alone do not give a common verifier.

[The translation theorem](Translation.md) starts with a polynomially bounded score and a unique highest-scoring word. It produces disjoint accepting sets $A,M$ in one binary space. On a positive input, for a prime $p$ and a unique translation $u$ encoding the highest word,
$$
      |A|=2^p,\qquad |M|=2^p-1,\qquad
      A=\{u\}\ \dot\cup\ (M\oplus u).
$$
Addition is bitwise exclusive-or. Every wrong translation of $M\cup\{0\}$ meets at most a $2^{-r}$ fraction of $A$, at any polynomial precision $r\ge2$ chosen for the construction. For instance $r=20$ makes the fraction less than one in a million. The statement extends to monotone Boolean combinations of comparisons and recovers all the true indices from the correct translation.

For GI the score comes from canonical permutation subgroup tables. For the two tensor languages this application uses the earlier [full-order theorem](../TensorUniqueMaxima/FullOrder.md) and its dependencies. It is stronger as a hypothesis than the inputs needed just for separate prescribed counts. The translation gives an exact bijection after removal of the winning point. Identifying that point unambiguously is the step still required in general.

## Where one verifier works

The following results give total languages by including a specified success condition in acceptance. In each case an accepted input has exactly one word. No soundness claim depends on the input satisfying an unchecked promise.

| Proof | Sufficient condition and conclusion |
|---|---|
| [Upper bounds](Bounds.md) | An upper bound on failed translations below an explicit threshold at the true marker suffices. Squared norms give polynomial-time checks allowing nonzero error bounds. |
| [Signed and direct tests](Pairing.md) | After local cancellation a rank bound at the true signed report gives a unique exact count. An alternative checks only searches below the least map, without any tensor group hypothesis. |
| [Graph stabilizers](Graphs.md) | A verified pivot stabilizer gives both full groups for doubly marked comparisons. Different pairs can use different primes. Joint constraints on omitted maps certify the full graph group, including a regular family exceeding the earlier root bound. |
| [Mixed tensor pins](Tensors.md) | A single successful path through a polynomial-size directed acyclic graph suffices, allowing exponentially many overlapping paths, different tensor slots and a nonnormal terminal subgroup. Both counts follow. |
| [Unit cosets](Cosets.md) | A short verified list of subspaces can describe exponentially many first matrices. One ordinary count determines all required short lists across different slots and gives the count for any determinant triple. |
| [Combining proofs](Union.md) | Use a later certified answer to check both success and failure of earlier methods at the true answer. This gives one accepting word on the stated unions and transfers tests across the [graph encoding](../ReciprocalComparison/Bridge.md). |

The tensor rank argument for **signed counts** uses the earlier [report selectors](../TripleCounts/Orders.md). The mixed-pin and unit-coset arguments instead specify finite-algebra arithmetic and module comparison inputs. Neither uses the unrestricted full-order theorem. Only the applications explicitly invoking the full-order or signed-report results require those earlier arguments. No independent verification or historical priority is asserted.

