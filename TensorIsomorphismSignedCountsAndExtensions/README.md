# Exact signed counting for tensor and solvable group isomorphism

## Abstract

A signed verifier assigns each polynomial-length witness weight $-1,0$ or $1$ in polynomial time. We give verifiers whose total weight over the integers is exactly the isomorphism bit. The tensor theorem works over a finite field specified in the input, with arbitrary stabilizers, shared spaces, duals and simultaneous determinant equations. A matrix coset theorem reduces the main calculation to intersections with products of fields. It also allows arbitrary membership predicates in polynomially bounded characteristic. We extend the signed bound to tensors over finite commutative rings and to isomorphism of finite solvable groups with unique black-box encodings. The group proof chooses all derived-factor maps jointly at small primes and uses a Hall decomposition and equivariant Lie ring comparisons at large primes. We also give separate results for canonical forms, comparison search, group-structured witnesses and counts of equivalence classes.

These are proposed mathematical proofs. The individual arguments are included for checking. The solvable-group inclusion has an earlier statement. The comparison with that argument and the limitations of the priority evidence are given below.

## Principal results

| Input | Conclusion | Where the main work occurs |
| --- | --- | --- |
| Dense tensors over an explicitly presented finite field, including $\mathrm{TI}_{\mathrm{SL}}$ | Uniform $\mathrm{SPP}$, with binary field characteristic and no stabilizer promise | [Decision theorem](proof.md), [matrix theorem](matrix.md) |
| An arbitrary tested translate of a hidden matrix group, possibly empty | Promise $\mathrm{SPP}$ when the characteristics are polynomially bounded, including mixed fields. In general binary characteristic there is a section criterion and a nonuniform bound | [Products of fields and normalizers](matrix.md) |
| Finite abelian diagrams, module tensors and free-module determinant constraints over finite commutative rings | Uniform $\mathrm{SPP}$ with the explicit additive presentations and coefficient formats in the statements | [Ring theorem](rings.md), [short lifting proof](bridge.md) |
| Finite presentations, including straight-line relators | Both maximal class-at-most-two quotients finite and isomorphic is in $\mathrm{SPP}$, including at two. Higher fixed class has a large-prime variant | [Sections 6–9](rings.md) |
| Generated solvable groups with unique encodings | Promise $\mathrm{SPP}$ for abstract isomorphism, without order information. With small primes, arbitrary tested comparison cosets are allowed | [Full proof](general.md), [simultaneous layers](layers.md) |
| Solvable groupy witnesses | $\mathrm{SPP}$ language and exact predicates of the witness count. Even elementary abelian witnesses include all of FewP | [Upper bound](groupy.md), [lower bound and oracle separation](classes.md) |
| Canonization and actual tensor comparisons | $\mathrm{FP}^{\mathrm{Mod}_\ell\mathrm P}$ for each fixed prime $\ell$ over all explicit fields. In polynomially bounded characteristic one integer distribution works for all supplied binary moduli | [Orbit and comparison distributions](canon.md) |
| Full binary order of an unrestricted tensor automorphism group | Each polynomial-time predicate of the value belongs to $\mathrm{WPP}$, and to $\mathrm{LWPP}$ in fixed characteristic. Stronger exact tests hold on specified slices | [Relative subgroup counts](recovery.md) |

On promise problems the same signed predicate must work on all promised inputs. Off the promise it can have any integer value. Empty comparisons on valid input types are always included. On ordinary tensor inputs there is no such group promise. For black boxes the bounds are relative to the supplied operations. An input must pay for encoding lengths, dimensions and all explicit tables. Every use of a variable-length encoding can be padded injectively to a fixed length by appending a delimiter bit and zeros. This convention applies throughout.

## Proof guide

**Tensor route.** Start with the model and theorem in [the tensor proof](proof.md). For a shorter proof use Theorem 2 and the final application in [the matrix proof](matrix.md), with the [field arithmetic](fields.md). The older direct tensor argument is included in full, with [prime-subgroup codes](subgroups.md) and [defining characteristic lifting](defining.md). The matrix route bypasses the need to derive new torus equations after grading.

Three steps explain why the result gives an integer bit.

1. Alternating normal-chain sums decorated by normalizer orbits isolate the true valuation of the unknown group order at each prime. The surviving weight is an index, usually much larger than one.
2. At large primes a second count inside a normalizer quotient supplies a label predicting the residue of that index. There is no iteration of this operation down a chain of normalizers.
3. The local counts give a baseline equal to one modulo an explicit common multiple on positive instances. A joint label predicts the entire baseline and its own multiplicity. The verifier divides explicit integers on this label to correct the baseline to one. It never divides an unknown gap.

The complete arithmetic is in Section 5 of either proof. The [recovery argument](recovery.md) explains why keeping only the labels with a desired order bit would not justify an unrestricted $\mathrm{SPP}$ order oracle. It gives exact equality tests for listed groups and defining-characteristic subgroups, including projective versions. In the large scalar-kernel case separate the output of a projective comparison with completion equations from an actual comparison.

**Group route.** For the general theorem the following order avoids circular dependencies.

1. [Subgroup selection](groupy.md) obtains a preferred series by testing candidate tails and then replaying a deterministic construction. Read the straight-line provenance clause when the ambient list generates only a subgroup. [Hall subgroups](hall.md) uses these coordinates.
2. For small primes use the arbitrary-coset part of [the matrix proof](matrix.md) and the primary kernels in [the lifting proof](bridge.md). Read Sections 1–3 of [the bounded-length proof](solvable.md), then [the simultaneous argument](layers.md). It is essential to store actual maps on fixed generators between stages.
3. For large primes use the finite abelian diagram theorem, Section 1 of [the metabelian proof](metabelian.md) and Lemmas 1–4 of [the nilpotent commutator proof](nilpotent.md). The grid of shared words extracts Lie operations without a fixed nilpotency class.
4. Apply the [prime cutoff lemma](cutoff.md) and assemble the two sides in [the full proof](general.md). The action on the small radical supplies an additional abelian quotient constraint. The large-group comparison must also intertwine the action of a specified small Hall subgroup of its normalizer.

The [abelian kernel](extensions.md), [metabelian](metabelian.md) and [nilpotent-by-nilpotent](metanilpotent.md) arguments exhibit special cases and alternative constructions. Bounds on the derived lengths of small-prime groups in the preliminary arguments can be removed by joint layer selection. None of the preliminary special cases assumes the general isomorphism result.

**Counting route.** The [form and label applications](actions.md) include moving slice bases, simultaneous nonsymmetric forms and semilinear changes of coordinates. The [class counts](classes.md) include weighted orbits, isomorphic subgroups and epimorphism kernels. A common signed transcript handles adaptive choices among all supported tests. Class counts, automorphism counts, counts of comparisons, and the bit for a nonempty comparison set are different functions.

## Relation to earlier questions

* **Solvable isomorphism.** [Arvind and Vinodchandran, Corollary 5.4](https://cse.unl.edu/~vinod/papers/solv.ps) and [Vinodchandran, Theorem 4.8](https://cse.unl.edu/~vinod/papers/SIAMFinal.ps) state bounds for abstract isomorphism, the latter in SPP. In the inspected author-hosted texts the sufficiency of matching successive derived quotients fails already for the two nonabelian groups of order eight. See the [exact counterexample](extensions.md). Our proof supplies an independent argument and does not claim the first statement of the bound. No inference about the correctness of other results in those manuscripts is needed.
* **Black-box cosets.** [Arvind and Kurur, Section 7](https://doi.org/10.1016/j.ic.2006.02.002) ask for canonical elements of black-box cosets. The [signed selector](groupy.md) gives them for solvable groups and the stated permutation extensions, with the ambient generator data held fixed. It even permits membership-only input for the unknown coset. The general solvable isomorphism decision result does not give this selector for arbitrary automorphism groups.
* **Witness structure.** [Fortnow and Grochow, Question 4.11](https://arxiv.org/pdf/0907.4775#page=9) asks two existence questions. The upper bound dispenses with the extra ambient-order hypothesis discussed there and forces $\mathrm{NP}\subseteq\mathrm{SPP}$ if an NP-complete example exists. [The converse direction from FewP](classes.md) and the oracle separation constrain the UP question. Neither unrelativized existence question is settled. The class-count theorem responds to [Section 6.2](https://arxiv.org/pdf/0907.4775#page=18).
* **Classical groups.** [Chen et al., Questions 1.9–1.11](https://arxiv.org/pdf/2306.03135#page=10) motivate the [finite-field form theorem](actions.md). The bounds include singular and nonsymmetric forms, unitary, orthogonal and symplectic restrictions and simultaneous determinant conditions. This does not prove $\mathrm{TI}_{\mathrm{SL}}\le_T^p\mathrm{TI}$ over $\mathbb F_3$, nor address arbitrary real signatures.
* **Search and fields.** [Grochow and Qiao, Questions 10.5–10.6](https://arxiv.org/pdf/1907.00309#page=49) impose reduction and dimension requirements. Modular search works even with a moving alternating-space basis. Its oracle is a modular counting predicate. It does not provide the requested decision queries or a change of characteristic. The [ring results](rings.md) should also be compared with the reduction framework of [Grochow, Qiao, Stange and Sun](https://arxiv.org/pdf/2611.00735).
* **Exact gaps.** The relevant starting points are [Fenner, Fortnow and Kurtz](https://www.cse.sc.edu/~fenner/papers/gaps.pdf) for gap classes and [Steinberg, Proposition 3.1](https://arxiv.org/pdf/2303.07882#page=4) for the chain matching. The weighted adaptive result controls one family of full-value queries with a common characteristic list. It does not give arbitrary Turing closure for WPP.

## Priority and scope

[Goenka and Thakkar](https://arxiv.org/pdf/2611.29358#page=2) describe the Sylow coset method and list a [companion on graph and tensor canonization](https://arxiv.org/pdf/2611.29358#page=23). The companion text could not be checked separately. A modular decision consequence could follow from a modular canonical form. An integer gap common to all moduli requires additional justification. Comparison with that text remains a priority question.

Several nearby deterministic results address different regimes. [Invariants versus Canonical Forms](https://hexagonmath.org/pdf/2612.00981v2) treats general equivalence relations and structured tensor canonization. [Almost-All Order-Four Tensor Isomorphism](https://hexagonmath.org/pdf/2612.04214v1) treats a density regime. [Isometry of quadratic tuples in characteristic two](https://hexagonmath.org/pdf/2612.01549v1) gives deterministic algorithms for ordered tuples. Here the complexity measure is an exact signed count on worst-case inputs, including arbitrary slice mixing in the stated forms. No improvement in the deterministic running times of those algorithms is claimed.

The principal further checks for a publication are an external review of the matrix-section theorem and its large-prime correction, comparison with the complete versions of the cited manuscripts, and independent review of the simultaneous layer calculation and equivariant assembly in the solvable-group proof. The status of publication priority is provisional.
