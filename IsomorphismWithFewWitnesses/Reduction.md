# One negative certificate for an entire computation

All complexity classes here are uniform. A FewP verifier has polynomial witness length, zero accepting words on no inputs and between one and a fixed polynomial number of accepting words on yes inputs. For a promise problem we impose these conditions only on the two promised sides. The oracle in a class superscript answers exactly. Ambiguity of an oracle machine counts its accepting branches with those answers fixed.

## Theorem 1

Write GI for the decision language of pairs of isomorphic finite simple graphs and GNI for its complement. The following are equivalent.

1. $\mathsf P^{\rm GI}\subseteq\mathsf{FewP}\cap\mathsf{coFewP}$.
2. $\mathrm{GNI}\in\mathsf{FewP}$.
3. $\mathsf{FewP}^{\rm GI}=\mathsf{FewP}$.
4. Given generators for a permutation group $H$ on a colored graph $X$, equality $H=\operatorname{Aut}X$ is in $\mathsf{FewP}$.

In fact under item 2 a deterministic polynomial-time adaptive GI computation admits a polynomially balanced verifier with at least one and at most polynomially many accepting words on **every** input. Every accepting word recovers the exact transcript. One auxiliary GNI certificate suffices even if there are polynomially many negative answers.

### Combining negative tests

Use a new distinguished root to make each graph connected, with fresh colors to distinguish old vertices, and disjoint unions to represent pairs. Position colors on the children encode an ordered pair $[A,B]$. Equal position colors encode an unordered pair. For comparisons $A$ versus $B$ and $C$ versus $D$, compare
$$
 \{[A,C],[B,D]\}\quad\text{and}\quad\{[A,D],[B,C]\}.
$$
The two possible matchings witness respectively $C\cong D$ and $A\cong B$. Each implication works in both directions. Use typed roots by depth, with a parent adjacent just to the two child roots. This gives a balanced disjunction of polynomially many GI instances in polynomial size since each level makes only constantly many copies. For the empty disjunction use a fixed no pair. All colors have common meanings across a comparison. To remove colors numbered $c\ge1$, attach three private paths of lengths $1,2,3+c$ at every vertex of color $c$. Old vertices have degree at least three and every color-preserving map extends uniquely. Renumber the palette jointly before performing this operation.

Guess the answer transcript and simulate the given computation, using a fixed clock even for false guesses. For each claimed yes comparison supply a bijection $f$ and verify it. In source order, for every position $i$ and unused target $j<f(i)$, form the comparison pinning all preceding images as in $f$ and sending $i$ to $j$. Distinct pin colors refine the existing colors. Add all these comparisons and all purported no comparisons to one disjunction. Require **one** accepting GNI word for the resulting pair. Determine malformed and trivial queries directly. Use fixed encodings and unique padding throughout.

On a successful record the transcript is correct and every supplied map is lexicographically least. Conversely the correct transcript with precisely these least maps gives a negative disjunction. The transcript and maps contribute no multiplicity. Only the one GNI word varies. Filtering on either predicted output gives item 1. More generally, guess the original nondeterministic choices of a FewP oracle machine, using its actual branching conventions. Each accepting branch contributes between one and a polynomial number of new branches, and no other branch contributes. This proves item 3. Both items 1 and 3 imply item 2 by one complemented oracle call.

### Group tables

For item 4 first check that all generators preserve the graph. For each $i$ let $H_{i-1}$ fix all earlier vertices. For each $j$ outside the $H_{i-1}$-orbit of $i$, test whether an automorphism fixing those earlier vertices sends $i$ to $j$. The disjunction is negative exactly at equality, by orbit-stabilizer along the chain. This gives item 4 from item 2.

For the reverse direction guess the full group on the disjoint union of the two rooted inputs. Use the unique table described below and one proof of equality. Require that its two roots be in different orbits. This works because the two connected pieces can be exchanged exactly on a yes instance of GI.

For any subgroup the table lists, for each successive point stabilizer and each possible next image, the least permutation with this image or a fixed blank. Those elements generate the group by successive coset decomposition. Verify the code by regenerating the table from its entries. Computing orbits, point stabilizers, group orders and least coset elements takes polynomial time by the [permutation group algorithms used by Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). No arbitrary generating set is included in a guessed table.

### A useful alternative for adaptive queries

For a tentative transcript put all its rooted pairs in one disjoint union, with fresh colors per query and a common root color within each pair. Include one dummy vertex of a new color. Given the full group, check each guessed answer by the orbit of its roots. The first incorrect answer cannot pass. Thus any test supplying polynomially many proofs of fullness and none for proper subgroups gives the same simulation with one table and one auxiliary proof. This version avoids an extra disjunction when the fullness test already handles all missing images together.

### Variants

The same proof with at most one accepting word gives the UP version, and without a bound on multiplicity gives the NP version. The implication for FewP needs the packing step. Independent polynomial ambiguities at polynomially many queries can multiply to an exponential number.

There is also a version for the [unique maximum condition](../UniqueScoresAndIsomorphism/structure.md). If GNI admits a polynomial-time verifier with a polynomially bounded integer score and a unique highest-scoring word on yes instances, the one auxiliary word transfers its score to the whole transcript. In a simulation of a scored oracle verifier, give its original score priority over the auxiliary score by multiplying by one more than the latter's range. This proves lowness for that condition as well, assuming GNI has it. These equivalences leave open the existence of the required uniform GNI verifier.
