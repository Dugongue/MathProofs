# Modular counting for tensor isomorphism and matrix cosets

Research notes and literature assessment, 27 December 2026. These are mathematical arguments for review. The checks below are internal and have no status as external peer review.

## Verdict

The proof in *Modular counting for tensor isomorphism with the finite field in the input* survives the audit. For every fixed integer $m\ge2$,
$$
 \mathrm{TI}_{\mathrm{fin}},\quad \mathrm{TI}_{\mathrm{SL},\mathrm{fin}}
 \quad\in\quad\mathrm{Mod}_m\mathrm P .
$$
A single verifier for that modulus works across all explicitly presented finite fields. Its count is zero on negative inputs and one modulo $m$ on positive inputs. Taking $m=2$ gives parity. The input includes the binary characteristic, a dense monic irreducible polynomial and explicit tensor data with all dimensions charged. The result also covers prescribed products of determinant powers. Setting each determinant to one costs only one character equation per vertex.

**Priority is unresolved.** The most significant overlap is an expressly cited companion manuscript about tensor canonisation. The most promising claims to evaluate separately are the theorem for general matrix cosets and the result for a prescribed binary modulus. Neither depends on being first to state the tensor parity inclusion.

## Results and proofs

| Statement | Scope of conclusion | Proof |
| --- | --- | --- |
| Uniform tensor comparison | One count for every field, normalized modulo each fixed $m$ | [Proof audit and binary modulus](twentythree-review.md) |
| Matrix cosets given by a membership test | For each fixed $m$, a modular nonemptiness test when the accepted set is promised empty or a coset in a product of general linear groups. No stabilizer generators or local search algorithm are supplied. | [Signed subgroup chains](twentythree-counting.md) |
| Arbitrary prescribed binary $m$ | For tensor comparisons a single count is zero on no inputs and coprime to $m$ on yes inputs. This includes arbitrarily large prime divisors. | [Large primes and simultaneous residues](twentythree-review.md) |
| Binary $m$ with polynomially bounded prime divisors | A single count can attain residue one on yes inputs even for exponentially large prime powers. | [Field checks and normalization](twentythree-fields.md) |
| Independent local proofs | A direct proof using scalar characters and position stabilizers, and a deduction from a solvable matrix group theorem | [Group audit and prior methods](twentythree-groups.md) |

The common mechanism counts pairs of ambient Sylow cosets connected by an admissible comparison. A source orbit of length $t$ contributes $t^2$ regardless of the number of comparisons connecting a pair. The signed chain proof obtains one local decision by cancellation, using no tensor equations. The arbitrary binary modulus argument uses the tensor equations in an essential additional step. When a cross-characteristic prime exceeds the dimensions the Sylow action becomes diagonal after scalar extension, so its equations can be tested by powering and elimination. The two extensions have different hypotheses.

## How much the result changes

The fixed-modulus conclusion applies to the **whole finite-field TI class** in the sense of polynomial-time Turing reductions for each fixed finite field. A normalized witness can be multiplied along an adaptive answer transcript. Every incorrect transcript contributes zero modulo $m$. This also gives lowness for $\mathrm{Mod}_m\mathrm P$ for each fixed $m$, including composite $m$, as explained in the [counting proof](twentythree-counting.md). The same simulation applies to uniform reductions in the input-field model. Examples include matrix space isometry, matrix space conjugacy, trilinear form equivalence and algebra isomorphism under the hypotheses of [Grochow and Qiao, Definition 3.1, Theorem A and Corollary B](https://arxiv.org/pdf/1907.00309#page=8). Their [Remark 3.4](https://arxiv.org/pdf/1907.00309#page=9) records the earlier finite-field upper bound in $\mathrm{NP}\cap\mathrm{coAM}$. The modular result adds information about witness counts. No separation or ordering of those complexity classes follows.

For each fixed prime $\ell$ a full modular counting oracle can also find a comparison, the $\ell$-valuation and first nonzero base-$\ell$ digit of the number of comparisons when positive, and generators of a Sylow $\ell$-subgroup of the homogeneous stabilizer. The ability to restrict a modular count to witness prefixes is important here. An ordinary TI decision oracle has not been shown to support these tests.

The implication for special-linear comparison is substantial in scope but short once the general argument is available. The two decisions having the same upper bound does not resolve [Chen et al., Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) about reducing special-linear to ordinary comparison. No polynomial-time evaluation of the global sum, unrestricted SPP theorem, canonisation algorithm, or infinite-field result is established here.

## Evidence on priority

* **Closest overlap.** Goenka and Thakkar explicitly describe a prime-to-$p$ family of Sylow cosets, and attribute the labeled-input version to a companion work in [*Two Primes Suffice for Definable Graph Canonisation*, pp. 2–3](https://arxiv.org/pdf/2611.29358#page=2). Their [bibliography, p. 23](https://arxiv.org/pdf/2611.29358#page=23) names *Graph and Tensor Canonisation by Modular Counting*. Searches by title, both spellings of canonisation, authors and subject did not locate a separately inspectable copy. A canonisation in polynomial time with a fixed prime modular oracle would imply the corresponding decision bound by comparing outputs and simulating the answer transcript. The citation alone does not establish which tensor actions, fields, encodings or moduli are covered. Credit the prior mechanism and withhold a first-result claim.
* **Local algorithms and counting-class machinery.** [Luks, Theorem 3.2](https://ix.cs.uoregon.edu/~luks/solmatgrp.pdf#page=4) supplies a solvable matrix stabilizer algorithm whose parameters suffice for fixed primes. Its bound depends on the value of the largest noncharacteristic prime, which motivates the separate large-prime argument. The normal form and lowness ideas have precedent in [*A Note on Mod and Generalised Mod Classes*, Theorems 3.2–3.3](https://www.imsc.res.in/~meena/papers/mod.pdf#page=5).
* **General coset tests.** [Arvind and Vinodchandran](https://doi.org/10.1016/S0304-3975(98)00218-7) study languages specified by subgroup and coset witnesses. [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002) obtain an exact gap result for graph isomorphism through subgroup finding on explicit permutation domains. The [group audit](twentythree-groups.md) proves an exponential lower bound on the degree of a faithful permutation representation of the general linear ambient group for fixed field size. That particular route does not transfer the permutation theorem at polynomial cost. The [counting proof](twentythree-counting.md) compares the membership-test models.
* **Neighboring bounds.** [Qiao and Zhang](https://arxiv.org/pdf/2612.33273) give a $q^{O(n)}$ bound for tensor comparison in their group isomorphism preprint. [Pak and Zhang](https://arxiv.org/pdf/2612.26025) study counting orbits and, in Section 10.1, Sylow subgroups of permutation groups. These are different computational tasks or resource bounds from this modular test for two inputs lying in one orbit.

The review used primary papers, conference announcements, institutional reports, journal abstracts where full text was unavailable, arXiv full-text searches and recent preprint indexes including Hexagon. The linked notes give the theorem-level comparisons. Index coverage and access to unpublished manuscripts limit negative findings.

**Assessment.** This is a substantive worst-case upper bound and a plausible basis for a paper on matrix cosets and modular counting. The general membership-test theorem is particularly useful because it removes the need to solve a local tensor problem. The unresolved overlap makes a claim of the first tensor parity bound premature. An assessment of historical priority would need the companion manuscript, above all its representation of the field, type of tensor action, and dependence on the counting prime.
