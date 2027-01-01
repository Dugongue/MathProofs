# Graph comparison with large local groups

These are informal mathematical proofs for independent review. The scope is restricted unambiguous comparison and algorithms for permutation groups. No result here establishes unrestricted $\mathsf{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. No formal verification or priority claim is intended.

## A graph result without a pair-orbit bound

Fix $t=t(n)\ge5$ with $\log^2(t+2)=O(\log(n+2))$. Choose a polynomial-time invariant vertex coloring with common names, possibly the constant coloring. Here is one sufficient condition from [Hall, Theorem 1 and Corollary 7](Hall.md).

* The full automorphism group is nilpotent, with at most $t$ vertex orbits per color.
* On each vertex orbit, for each prime dividing its size, the transitive Sylow action on the corresponding prime coordinate has a bounded number of generators. The bound is uniform across orbits and inputs.

On this promise full group recovery, group order and the entire comparison coset have unambiguous polynomial-time procedures. The two decisions are in promise $\mathsf{UP}\cap\mathsf{coUP}$. Neither groups nor orbit counts are given. The proof uses the Frattini quotient at the first layer of a prime-power action to control all later linear maps. It bounds neither the number of generators of the whole group nor the sizes of the Sylow primes. A more general product bound appears in Corollary 7.

The same method applies to a normal nilpotent Hall subgroup for a specified set of primes, with the orbit conditions on that subgroup. Other variants in Hall allow a nonnormal Hall subgroup under extra conditions, or use only the action of a normal $p$-subgroup. These statements have distinct hypotheses.

[Refinement](Refinement.md) combines group recovery with tuple refinement after individualizing a retained induced subgraph. It allows a polynomial invariant list of possible retained sets, unbounded deletions, and some nonsingleton final classes. It gives ordinary $\mathsf{UP}$ languages for recognition and both in-domain comparison outcomes under its explicit tests. The promise version combines directly with Hall. In the special case of [Sets, Section 5](Sets.md) with the improvement in [AllSets](AllSets.md), arbitrary deleted neighborhoods may be used if they distinguish the deleted vertices and the retained comparison satisfies the stated group and recovery hypotheses.

## Transport results

Write $\widehat\Gamma_t$ for groups whose composition factors all embed in $S_t$, including cyclic factors. A complete answer is emptiness or a representative with generators of the full source stabilizer. Let $L$ count explicit input size.

| Note | Sufficient hypotheses and conclusion |
| --- | --- |
| [Tower](Tower.md) | Complete string transport for $U/K\in\widehat\Gamma_t$ with solvable normal kernel having a normal Hall tower on the primes above $t$. This includes supersolvable kernels. The time is $2^{O(\log^2(t+2))}L^{O(1)}$. |
| [Local](Local.md) and [Links](Links.md) | For **arbitrary** normal $K$ and $U/K\in\widehat\Gamma_t$, put $M=\max_\Delta[K^\Delta:F(K^\Delta)]$ over the individual $K$-orbits, where $F$ denotes the Fitting subgroup. Complete string transport, including on ordered pairs, takes $2^{O(\log^2(t+2))}(L+M)^{O(1)}$. Local gives the solvable case. Links supplies the nonabelian steps. |
| [Sets](Sets.md) | Rational vector and subset-family transport through solvable groups of bounded derived length given suitable string algorithms. The application to graph comparison uses refinement on movable names. |
| [AllSets](AllSets.md) | For nilpotent normal kernel and quotient in $\widehat\Gamma_t$, no derived-length bound is needed for rational vectors, their multisets and subset families. The finite-field statement has separate nonmodularity, characteristic and exponent conditions. |

These algorithms use preprint results of [Ye](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf) and [Ye, Chu and Zhang](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf), in particular on tables, affine points, strings and nonmodular vectors. The local proof adapts Ye's common translations and linked simple factors. The cited algorithms are external inputs. A supplied group in a transport theorem is distinct from the unknown full graph group in a recognition problem.

## Reductions to rigid comparison

[Quotient](Quotient.md) treats quasiregular groups with a distributive lattice of point stabilizers and gives alternative linear tests for abelian groups. Its partial-sum construction can enforce relations of unbounded support. [Defect](Defect.md) allows the local equations to be incomplete when the residual abelian quotient has bounded rank at boundedly many primes. In that case the group of the label graph acts on the residual quotient with trivial stabilizer of zero.

These reductions preserve the promise of every rigid query. Their two-sided unambiguous conclusions require an unambiguous negative verifier for rigid pairs. A rigid graph has trivial automorphism group, so its vertex orbits are individual vertices. These proofs provide no general vertex coloring satisfying the small multiplicity condition, and a rigid pair with no isomorphism supplies no positive witness. This is why the reductions and the restricted verifiers cannot yet be combined into an unrestricted proof.
