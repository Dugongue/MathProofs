# The Connective Engine across observation systems

A solver must return an answer that works in every world compatible with its information. Three different prices arise. The first buys information about the actual world. The second measures how many conditions suffice to refute a proposed common answer. The third measures the error of the best simultaneous answer.

| Question | Result |
| --- | --- |
| Can infinitely many observations be replaced by a finite decision tree? | [Finite strategies](FiniteStrategies.md) characterizes solvability by closed sets of bad observations. For positive integral prices a test on limiting bits controls passage from finite restrictions to global solutions at every budget. |
| What information about a subsystem matters in every larger problem? | [Exclusion costs](Exclusion.md) represents possible costs by subadditive set functions and proves a replacement theorem. |
| When two systems share an unknown, how expensive is an inconsistency? | [Affine gluing](Gluing.md) gives the exact price by balanced matrix ranks. Single extra scalar equations suffice to test replacement in all affine surroundings. |
| Can changing fields reduce this price? | [Multiple coverage](Descent.md) identifies the uniform threshold with the largest primitive summand for a unital obstruction algebra. A field of minimum degree realizes a prescribed multiple cover of a hypergraph. |
| How many linear observations preserve the full approximation error? | [Shared parameters](Parameters.md) gives sharp rank bounds for convex families and separates exact consistency from preservation of error over the complex numbers. |
| Do answers transported around loops fit together? | [Transport](Transport.md) compares simultaneous error to the growth of walk displacements. The optimal universal factor is a projection constant of the answer space. |

[Repeated challenges](Products.md) recover the matching number and the full maximum coverage profile of a uniform hypergraph from powers of one matrix space. In particular, the first loss of multiplicativity detects exactly when disjoint edges run out.

[Polynomial responses](Polynomial.md) distinguish generic tests from all tests. [Minimal conflicts](Conflicts.md) characterize exactly which Euclidean constraints can be jointly indispensable at a positive tolerance. Both use partition inequalities on ranks.

## From obstructions to optimal observations

Here is a direct composition rule. In each world $x$ the answer is one shared value $z$ and one private choice $u$. A finite family of requirements on $(z,u)$ specifies correctness in that world. Both choices must be uniform throughout a leaf. For a set of worlds $Y$, let $d(Y)$ be the least number of individual requirements from those worlds jointly excluding every answer. Use infinity for no finite contradiction. The exclusion and gluing results apply to these requirements, keeping every variable shared wherever uniformity requires it.

Assume either finitely many worlds or compact answer space and closed requirements. Then a leaf on $Y$ is valid exactly when $d(Y)=\infty$. This follows by taking all the requirements in the finite case or by compactness. Label each minimal inconsistent family of requirements by the worlds supplying it. A question separates this family when its bit varies on those worlds. A fixed set of questions suffices exactly when it separates every such family. For an adaptive tree the precise condition is that every such family is split somewhere before its worlds reach a common leaf. Both claims follow because every invalid leaf contains a finite contradiction.

In particular, suppose each world supplies one linear equation obtained by evaluating a matrix identity on a vector. A minimal inconsistent family in a leaf gives a separating dual functional by extending a basis of the restricted image. Conversely a functional supported on the permitted evaluations and nonzero on the target proves inconsistency there. When arbitrary vectors are allowed, the minimum number of evaluations in one block equals the minimum rank of a separating matrix. With a restricted menu one must instead count the fewest available vectors whose span contains its image. This distinction prevents a rank bound from silently granting extra observations.

These are mathematical proofs for independent review. They give conditional equivalences under explicit hypotheses. They do not imply a decision procedure for arbitrary mathematical statements or a method to recognize every valid encoding.
