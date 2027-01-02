# Isomorphism, hidden orbit classes and bounded ambiguity

Informal mathematical proofs for review. The main results are a simultaneous separation in an explicit multilinear oracle model and closure results for isomorphism comparisons. No separation of ordinary complexity classes or historical priority is asserted.

## Results

* [Permuting objects with hidden orbit classes](Index.md). Let a permutation group rearrange a list of objects whose colors are their unknown isomorphism classes. Testing whether the index of the color stabilizer is at most a supplied integer preserves EP and belongs to NP and SZK. Base SPP membership suffices for exact signed evaluation of every polynomial-time predicate of the canonical stabilizer table. A single approximate aggregate of input stabilizer orders gives a large-index NISZK promise problem, including rank and connectivity for edges activated by nonisomorphism.
* [Simultaneous oracle separation](Oracle.md). For each polynomially bounded, polynomial-time computable ambiguity bound $d\ge1$, one unary language has one-sided randomization and at most $d+1$ accepting paths relative to a Boolean oracle, but cannot be decided with $d$ accepting paths or by coNP even given the specified canonical multilinear extension. One recursive oracle works for the entire sequence of bounds.
* [Exact finite query cost](Queries.md). For an ordinary dense and sparse pair of tests the optimal cost with multiplicity bound $d$ is the minimum of two explicit ceiling functions when $N\ge2d^2$.
* [Adaptive batches with predicted answer counts](Scores.md). A lower bound $1/B$ on the probability assigned to the realized count sequence gives $B-1$ parallel or $\lceil\log_2 B\rceil$ adaptive unique-maximum queries, for polynomial $B$. The new query language can retain coAM membership.
* [Scope of reductions and encodings](Scope.md). We separate arbitrary constraints from group transporters, give a width bound on primary determinant clauses and spell out the domain dependence of a communication bound.

## What the common upper bound says

For graph isomorphism and ordinary and special-linear comparison of explicitly given dense finite-field tensors, the common bound using the two counting preprints cited in [the first note](Index.md) is

$$
 \mathrm{EP}\cap\mathrm{SPP}\cap\mathrm{PZK}\cap\mathrm{NP}
 \cap\mathrm{coAM}\cap\mathrm{PCW}\cap\mathrm{PTW}.
$$

The graph SPP theorem is classical. The EP and tensor SPP applications here use those preprints as external inputs. They do not need the stronger candidate tensor unique-maximum argument. EP is [powers-of-two acceptance](https://arxiv.org/abs/cs/9907041). SPP is a signed count exactly equal to the decision bit. These are different assertions, and neither is a quantum acceptance definition. The signed count gives the same zero-or-one residue for every fixed modulus at least two by replacing each negative contribution by the modulus minus one copies.

For clarity, the protocol and tournament parts have independent explanations. A move is an NP certificate. For the [Goldreich–Micali–Wigderson protocol](https://www.wisdom.weizmann.ac.il/~oded/annot/node29.html) the prover sends a uniformly random translate of the first object and answers a random binary challenge with a move from the requested object to this translate. The honest prover uses a fixed isomorphism for conversion. On disjoint orbits at most one answer exists for any first message. On equal orbits the response conditional on the translate and challenge is uniform over its transporter. A simulator guesses the challenge, samples a uniform move from the guessed object, sends the translate and retries from the same verifier state on a mismatch. For a malformed challenge use a fixed effective bit and simulate the specified abort on a match. The translate is independent of the guess, so this is exact with two trials in expectation, also for each round of sequential amplification. This uses the expected-time perfect simulation convention. Exact uniform group sampling is possible by rejection with polynomial expected cost, including for SL by determinant adjustment. No prover-controlled abort is an accepting event. With bounded sampling time the statistical version follows as well.

The complement has a constant-round private-coin protocol by challenging the prover to identify which input produced a random translate. On disjoint orbits it succeeds perfectly and on equal orbits the bit is hidden. Truncation with negligible error and the [Goldwasser–Sipser public-coin transformation](https://www.cs.toronto.edu/tss/files/papers/goldwasser-Sipser.pdf) give coAM for comparison. Thus NP-hardness under deterministic polynomial many-one reductions would imply NP contained in coAM, the classical polynomial-hierarchy collapse criterion. No appeal to SPP or quantum algorithms is needed. The tournament inclusions already hold throughout NP by [Theorems 4.1 and 4.2 of Gilboa et al.](https://arxiv.org/pdf/2510.19084#page=9).

The oracle result constructs a witness language for a failure of class inclusion. It does not identify that language with GI or TI. In particular none of the common bounds above asserts unrestricted RP, FewP, NISZK or UP for these isomorphism problems.
