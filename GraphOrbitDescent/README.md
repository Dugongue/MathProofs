# Graph comparison through nilpotent layers and chief factors

These are informal proofs for independent review. The transport algorithms use preprint results, principally [Xuda Ye, Graph Canonical Labeling with an Excluded Topological Minor is FPT](https://hexagonmath.org/2701.00751v1) and the [author's text](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). We give no independent verification of all those inputs and make no claim of priority.

## Main results

[Theorem 1 of Tower](Tower.md) gives deterministic complete transport of strings, tables, affine points with a permutation source, rational vectors and families of rational vectors. It also gives subgroup coset intersection. The group may be a permutation quotient. A complete answer includes the empty case, or a representative and generators of the whole source stabilizer.

For fixed $r,h$ the bound is
$$
                  2^{O_{r,h}(\log^2(t+2))}L^{O_{r,h}(1)}.
$$
Here $L$ includes the explicit input and cover sizes, and for affine transport the prime and permutation source degree at value. The supplied normal series has the following form from bottom to top.

1. There are $r$ layers in which all composition factors embed in $S_t$ and the action of each layer on each of its own chief factors has image of order at most $2^{t^2}$. These include sections of direct products of copies of $S_t$.
2. There are $h$ nilpotent layers. Their prime divisors and nilpotency classes are unrestricted.
3. All composition factors of the remaining quotient embed in $S_t$, cyclic factors included.

The order bound on the chief actions applies within a layer. The ambient group can permute its factors. The bound on $t$ for polynomial time allows $t=2^{O(\sqrt{\log L})}$.

[Theorem 1 of Graphs](Graphs.md) applies this to comparison after individualizing a retained induced graph while still permitting its full group to act. Small classes can be split even when moved by large primes. A test on successive kernels allows further rounds. With the stated unambiguous retained-set procedures this gives both comparison answers in promise $\mathsf{UP}$ and recovers the full automorphism group. The primitive retained-set variant gives ordinary $\mathsf{UP}$ languages for recognition and each comparison answer inside that domain. A rigid example separates two splitting criteria.

The group theorem takes a presentation as input. The graph theorem obtains the necessary presentations only on its specified domain. These arguments do **not** establish $\mathsf{GI}\in\mathsf{UP}\cap\mathsf{coUP}$ on unrestricted inputs. Even a rigid final graph may have large groups in its intermediate comparisons.

## Proof guide

| File | Role |
|---|---|
| [String](String.md) | Simultaneous induction for a solvable normal subgroup of fixed Fitting height |
| [Tables](Tables.md) | Named labels, merging nilpotent orbits and restoring arbitrary records |
| [Affine](Affine.md) | Eigenvalue orders from permutation sources and transport in prime characteristic |
| [Comparison](Comparison.md) | Rational representations, multisets and a first graph comparison criterion |
| [Index](Index.md) | Bound on the index of the Fitting subgroup in a transitive section |
| [Automorphisms](Automorphisms.md) | Trivial action of sufficiently large primes modulo the Fitting subgroup |
| [Normalizer](Normalizer.md) | Fitting index in a group normalizing a transitive subgroup |
| [Cells](Cells.md) | Compact simple group actions and simultaneous comparisons under a kernel with small orbits |
| [Actions](Actions.md) | Passage to arbitrary additional actions |
| [Rational](Rational.md) | Primitive and imprimitive linear images, rational isotypic components |
| [Modular](Modular.md) | Arbitrary characteristic and effective semisimple layers |
| [Equalizer](Equalizer.md) | Coset intersection from string and affine transport without assuming a faithful action of the quotient |
| [Tower](Tower.md) | Assembly for fixed normal series, including the order of the inductions |
| [Graphs](Graphs.md) | Movable individualizations and repeated splits |

## Other graph results

* [Recovery](Recovery.md) gives a separate unambiguous recovery theorem with a hidden normal nilpotent Hall subgroup, using spanning families on elementary abelian sections and a test on auxiliary names.
* [Links](Links.md) allows arbitrary kernels with a local bound on the index of each Fitting subgroup. It also gives a variant of the recovery theorem for structured families of names.
* [Rigid](Rigid.md) gives sufficient reductions to rigid comparison for supplied full abelian groups, including a criterion using visible differences and an example with exponentially many obstruction values. It does not give a general verifier for rigid nonisomorphism.

The local arguments build on [earlier group and graph lemmas](../GraphOrbitExtensions/README.md). Each chapter identifies the prior arguments it uses and the changes required. In particular the fixed-height induction uses the earlier local theorem, independently of the later generalization in Links.

