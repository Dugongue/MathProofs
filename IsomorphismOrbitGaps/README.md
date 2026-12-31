# Orbit gaps and certificates for graph and tensor isomorphism

These are informal proofs for review. They distinguish three ways of recognizing an isomorphism. One uses a graph in which almost every vertex changes its orbit behavior. A second uses a unique highest-scoring certificate, under a structural hypothesis on the source tensor. The third uses two quantum messages and gives both exact completeness and exact soundness for the positive decision without a structural hypothesis.

## Main results

**An extreme promise equivalent to GI.** For any fixed rational $0<\eta<1/2$, distinguish $N$-vertex graphs with at most $N^\eta$ vertex orbits from those with at least $N-N^\eta$. This is polynomial-time many-one equivalent to GI. The forward reduction gives sparse bipartite graphs of diameter three, any fixed vertex connectivity lower bound, no nontrivial modules and a vertex cover of size at most $N^\eta$. On yes inputs one orbit covers almost all vertices. On no inputs almost all vertices are individually fixed. Even a two-sided factor $N^{1/2-\epsilon}$ unambiguous estimate on the separated instances would give $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. [Construction and converse](Orbits.md)

**A tensor promise with no supplied subgroup.** Let $H$ stabilize the source tensor system in characteristic $p$. If $H/O_p(H)$ has any abelian subgroup of polynomial index, the comparison has a polynomial-time witness relation empty on negatives with a unique highest-scoring witness on positives and polynomially many integer levels. It therefore belongs to $M$ and $\mathsf{EP}$ on the promise. The winning record in the two-answer version gives the exact source order and transporter count. Every polynomial-time predicate of these numbers belongs to promise $\mathsf{SPP}$. An optimization using the Chermak–Delgado measure handles multiple certificates of the same order. Any fixed number of deterministic adaptive rounds reduces to one parallel round of promise $M\cap\mathsf{coAM}$ questions. [Proof of the abelian-index theorem](Abelian.md) and [underlying matrix records](Matrix.md)

**Two exact quantum errors.** For GI and dense finite-field tensor isomorphism in general or special linear groups, a two-message quantum protocol for equivalence accepts an honest prover with probability one and any prover on a negative instance with probability zero. It uses Hadamard and reversible classical gates. Honest-verifier simulation has negligible statistical error, with a quantitative bound even for nearly optimal provers. Separately, given symmetries acting with $d$ orbits on transporters, a one-message verifier can have perfect witness space of dimension exactly $\binom dj$ for a unary input $j$. [Protocols and proofs](Quantum.md)

## Further results

| Chapter | Precise scope |
|---|---|
| [Refinement](Refinement.md) | Two uncolored 3-connected modular-prime cubic graphs indistinguishable by $k$-WL can have vertex-orbit counts differing by a factor $\Omega(N/k)$. The block structure is recovered from six-cycles. |
| [Subgroup bounds and canonization](Graphs.md) | Combine certified lower subgroups and upper estimates before the preliminary comparisons. Canonize relations under coupled products of explicitly listed coordinate groups. Amplify orders by an exact direct power with linear size and connectivity close to half the vertex count. |
| [Matrix records](Matrix.md) | Unique records at full order for small central index modulo the normal $p$-subgroup, certain larger quotients, monomial stabilizers and sums of scalar-rigid atoms. A unique orbit certificate suffices for the public-coin results. Matrix selectors are supplied under additional hypotheses. |
| [Entropy and adaptive computations](Entropy.md) | Both orientations reduce to one batch of entropy approximations for every completion of the promise. On the unique-full-record families one final question to a total $\mathsf{NP}\cap\mathsf{coNISZK}$ language preserves every accepting path of an adaptive computation. |
| [Randomness and witness statistics](Randomness.md) | Matching leading costs for independent uniform marks in a Poisson output law when their cost dominates. Sharp degree for additive recovery of bounded witness sets. Two-sided Plancherel energy estimates from ordered tuple orbits. |

## Reading the qualifications

All matrix dimensions and dense tables are charged in the input size, and finite fields have explicit presentations. The tensor results allow both ordinary and determinant-one changes of basis. The source promise in the abelian-index theorem is weaker than the hypotheses used for unique full records. The latter are used for the single final oracle question. In the graph results a preliminary question precedes the nondeterministic guesses. A final question may depend on them.

None of these arguments settles unrestricted $\mathsf{UP}$ or $\mathsf{coUP}$ membership of GI or TI. The entropy reduction permits questions in the promise gap, while the one final oracle is a total language. The two-message protocol asserts honest-verifier statistical zero knowledge for the positive problems. The quantum witness uniqueness assertion requires the stated orbit-count promise. The randomness lower bound is specific to the output law. No priority claim is made.
