# Rigid graph nonisomorphism, normalizers and geometric comparison

These are informal proofs for independent review. The target problem promises that each input graph has trivial automorphism group. On that promise, an isomorphism is already a unique certificate of a positive comparison. For the opposite answer one needs a polynomial-time verifier with exactly one accepting transcript on every nonisomorphic pair and none on any isomorphic pair.

**Scope.** The results here give sufficient conditions for this opposite answer, along with algorithms that return full comparison cosets even on some nonrigid classes. They do not prove unrestricted rigid graph nonisomorphism in promise $\mathsf{UP}$. No claim of priority or independent validation of the cited preprints is intended.

## Graph results

* [Unbounded splitting after retained comparison](Splitting.md) removes the previous test on the number and structure of successive small-class split rounds. One can individualize a retained induced graph while allowing its full comparison group to move the names. The hypotheses include unambiguous comparison of the retained structures, a group test and successful refinement. The primitive retained-set version gives ordinary $\mathsf{UP}$ languages for domain recognition and each comparison answer within that domain.
* [Geometric and spectral comparison](Geometry.md) gives deterministic complete graph comparison in $2^{O((d+1)^2)}\operatorname{poly}(L)$ time for explicit size $L$, where $d$ can be the largest multiplicity of any strictly negative adjacency eigenvalue. Alternatively take the largest multiplicity among eigenvalues strictly above $-1$. In particular $d=O(\sqrt{\log n})$ suffices for polynomial time with $n$ vertices. The point-set result allows exact joint distance ranks, and a more general graph criterion combines different invariant matrices and tuple refinement.
* [Reducing high contact multiplicity](Contacts.md) improves the geometric exponent under a local condition on contacts or child orbits, using an additional recent preprint. It also describes how to combine independent local groups of different types.
* [Overlapping comparisons and partial maps](Repair.md) gives unambiguous canonical labeling for a recursive class using compatible approximate comparisons. The family of close pairs can itself be unknown. A separate greatest-partial-map theorem allows omissions and repeated images. The existence and separation assumptions are stated there.

## Group results and dependencies

The main group statement is [Transport, Theorem 1](Transport.md). On permutation quotients with a fixed number of normal layers, each either nilpotent or having all composition factors embeddable in $S_t$, it gives complete transport in
$$
                      2^{O_s(\log^2(t+2))} L^{O_s(1)}
$$
time for fixed length $s$. The types may occur in any order. The problems include strings, coset records on moving rows, affine points with a permutation source, rational vectors, families of subsets and coset intersection. The prime and source degree in the affine case are charged at value. There is no bound on the number of simple direct factors in a chief factor. [Splitting, Lemma 1](Splitting.md) gives series recognition.

| Chapter | Input to the proof |
|---|---|
| [Transitive](Transitive.md) | A coprime normalizer bound of $n^3$ in degree $n$, subgroup construction and one strict restriction |
| [Linear](Linear.md) | A bound of $d^6$ for automorphisms preserving an irreducible representation, and its local algorithmic consequence |
| [Nilpotent](Nilpotent.md) | Two nilpotent layers suffice below a restricted quotient for normalizers of transitive nilpotent groups |
| [Blocks](Blocks.md) | Direct comparison with movable blocks of arbitrary size under the stated local and global group hypotheses |
| [Transport](Transport.md) | Assembly and the order of the inductions |

For the order of dependencies, Transitive Sections 1–2 precede Linear Theorem 2 and Corollary 3, which in turn precede Transitive Section 3. The proofs extend [the earlier fixed-series arguments](../GraphOrbitDescent/README.md). The transport and geometric results use in particular [Ye's canonical labeling preprint](https://hexagonmath.org/2701.00751v1) and its [author's text](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). Contacts additionally uses [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2612.39483v1). The synchronization arguments in Repair Sections 1–5 are separate from these preprint inputs.

## Why the promise matters

For connected rigid graphs, the automorphism group of their disjoint union has order one or two. Guessing an automorphism proves the existence of a swap if the graphs are isomorphic. Listing the identity alone does not verify its absence. More generally, the [smart reduction of Allender, Grochow, van Melkebeek, Moore and Morgan](https://arxiv.org/abs/1511.08189v2) shows how consequential even a verifier restricted to rigid pairs would be. Trivial final symmetry does not supply an intermediate group presentation, a low-dimensional spectral family or the compatible approximate comparisons required above.

