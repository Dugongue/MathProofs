# One-vertex tests for nilpotent automorphism groups

**Scope.** These are informal, AI-assisted proofs for mathematical review. They give a criterion for equality with the full group and unambiguous recognition on specified graph classes. They leave unrestricted $\mathrm{NilAut}\in\mathsf{FewP}$ open, and hence do not settle the [equivalent inclusion for graph isomorphism](../IsomorphismWithFewWitnesses/Nilpotent.md#one-test-for-fullness).

## Main theorem

Let $K$ act faithfully on a finite set and let $1\ne H\le K$ be nilpotent. Write $H_p$ for its Sylow $p$-subgroup, $H_{p'}$ for the product of the other Sylow factors, and $H_x$ for a point stabilizer. The [extension theorem](Extension.md) says that $K=H$ if and only if all three conditions hold.

1. $N_K(H)=H$.
2. For each **nonabelian** $P=H_p$, elements of $P$ conjugate by $C_K(H_{p'})$ agree modulo $\Phi(P)=P^p[P,P]$.
3. $C_K(H_x)\le H$ for one $x$ per $H$-orbit.

There are no order, rank, class or prime-count bounds in this equivalence. For **abelian** $H$, one normalizer and at most $n$ centralizer tests suffice in degree $n$. The [kernels](Abelian.md) come from cyclic quotients visible at a single vertex. They include the core of $H$ in every minimal proper overgroup when $H$ is self-normalizing.

The earlier [two-vertex argument](../NilpotentGroupRecognition/Kernels.md) detects a possible missing group element. The new proof first passes to a minimal proper overgroup and finds an elementary abelian section. When this section moves blocks, averaging gives a nonzero vector fixed by a single point stabilizer in the coprime part of $H$. When it fixes the blocks, a filtration of the induced actions inside the blocks gives the same conclusion. Lifting a vector through a central kernel produces an actual permutation outside $H$. This last step allows the characteristic of the section to divide $|H|$.

## A recognition consequence

Fix $k,d$ and a deterministic polynomial-time invariant coloring rule. The following **total language is in UP**, by [projected transfer](Transfer.md#a-total-language-in-up). The full automorphism group is nontrivial nilpotent and satisfies both conditions below.

* At most $k$ vertex orbits in total participate in same-color pairs of distinct orbits in which one size divides the other, including equal sizes.
* On each color, the image of each Sylow $p$-subgroup has at most $d$ generators and has no quotient $C_p\wr C_p$.

For ordinary uncolored graphs this covers the corresponding groups with at most $k$ vertex orbits. For transitivity on each color the first condition is automatic. There are also results without a generator bound, for example [Theorem 2 for auxiliary actions](Quotient.md#theorem-2) and [Theorem 2 for signatures](Orbits.md#consequences). In all cases the verifier guesses a unique table for the proposed group. Acceptance forces equality on every input, including those outside the indicated class.

## Proof guide

| Note | Result |
| --- | --- |
| [One vertex](OnePoint.md) | Affine averaging and polynomial lists of larger subgroups that retain detection |
| [Extension](Extension.md) | The three-condition equivalence, including lifts when the orders are not coprime |
| [Sylow normalizers](Fusion.md) | A different criterion using only orbit movement after the Sylow checks for groups with several primes |
| [Abelian groups](Abelian.md) | One cyclic kernel list of size at most the degree |
| [Sylow orbits](Orbits.md) | A divisibility and prime-power test removing the point centralizer bounds |
| [Comparable orbits](Bounded.md) | Polynomial verification with bounded exceptions, using lists of regular elementary abelian groups |
| [Transfer](Transfer.md) | How projections of the Sylow groups can replace a conjugacy check |
| [Auxiliary actions](Quotient.md) | A nilpotent action faithful on the candidate, with no assumed faithfulness on the full group |
| [Verification](Verification.md) | Explicit normalizer, centralizer and Frattini signature tests |
| [Second moments](Moments.md) | A normalizer calculation using invariant pair labels and small matrix algebras on simple factors |
| [Support](Support.md) | Local tests for abelian groups under a coprime action hypothesis, including a bounded treewidth case |
| [Cores](Core.md) | For a prime-power group, detection of a core using at most two whole vertex orbits, one for odd primes |

## Where the complexity question remains

For a graph $X$, the ambient group $K=\operatorname{Aut}(X)$ is unknown. A short list of subgroups need not give a short verification of their centralizers. In particular $H_x=1$ gives $C_K(H_x)=K$ itself. The normalizer and conjugacy conditions also require verification. The polynomial results here use explicit structural conditions on the true table, and the main theorem assumes $H\ne1$. The trivial full group is part of unrestricted nilpotent recognition.
