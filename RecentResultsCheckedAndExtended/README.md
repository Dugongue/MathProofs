# Recent results checked and extended: function fields, braid groups, inflexible manifolds

**Status.** Written proofs, not independently audited. Each file first checks a recent result in this repository step by step against the cited sources, repairs what needs repair, and then proves new results on top of it. Every repaired step and every new item is marked PROVED, PARTIAL or OPEN. Exact computations (brute-force searches over finite fields, exact rational and modular linear algebra, braid word problems) were used as checks only and are listed separately in each file. No literature search was made beyond the sources named in each file.

## Files

| File | Checked | Verdict | New results |
|---|---|---|---|
| [HilbertTenthOverRationalFunctionFieldsOfCharacteristicP.md](HilbertTenthOverRationalFunctionFieldsOfCharacteristicP.md) | [ArtinSchreierH10](../ArtinSchreierH10/Proof.md), [FrobeniusQuartic](../FrobeniusQuartic/Proof.md) | Confirmed after one repair: the power predicate of its Section 3 had a gap and is replaced by a new one valid in every characteristic | 7 |
| [MembershipProblemsInBraidAndArtinGroups.md](MembershipProblemsInBraidAndArtinGroups.md) | [ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups](../ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups/), [SemigroupFreenessIsUndecidableForPositivePureFourBraids](../SemigroupFreenessIsUndecidableForPositivePureFourBraids/), [IdentityAndGroupProblemsAreUndecidableInFourStrandBraids](../IdentityAndGroupProblemsAreUndecidableInFourStrandBraids/) | All three confirmed, conditional on Kazachkov (arXiv 2611.37215), whose proofs were read line by line | 4 |
| [StronglyInflexibleManifoldsAndMappingDegreeSets.md](StronglyInflexibleManifoldsAndMappingDegreeSets.md) | [SimplyConnectedStronglyInflexibleManifolds](../SimplyConnectedStronglyInflexibleManifolds/), [EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet](../EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet/), [OneAsphericalNineManifoldRealizesAllMappingDegreeSets](../OneAsphericalNineManifoldRealizesAllMappingDegreeSets/) | All three confirmed; Theorem B, Theorems 5.2, 5.4 and 6.4, Conjecture 1.1 and Corollaries 7.2, 7.4 and 7.7 of Costoya, Muñoz and Viruel (arXiv 2101.01961) are false (Theorem A, Theorem 4.7 and Propositions 7.1, 7.3, 7.5, 7.6 stand) | 6 |
| ExplicitPrimitiveDimension208.txt, ExplicitPrimitiveDimension64.txt | | the explicit primitives refuting Costoya–Muñoz–Viruel Theorem 5.2, checked exactly over Q | |

## Selected results

| Result | File, item |
|---|---|
| **Hilbert's tenth problem over k(t), every k of characteristic p.** For every prime p one positive-existential interpretation of F_p[T] in k(t), with t named, works for every field k of characteristic p, including algebraically closed k. Hence Hilbert's tenth problem with coefficients in F_p[t] is undecidable over F̄_p(t), and over every k(t) and k(t_1, ..., t_n) of characteristic p, by one reduction independent of k. The undecidability statement appears in Fehm (arXiv 2612.11560, Corollary 1.6) conditionally on a companion preprint; the argument here is elementary and unconditional. | Function fields, 4, 5 |
| u ≡ t, 1/u ≡ 1/t and 1/(u − 1) ≡ 1/(t − 1) modulo Artin–Schreier differences hold in k(t) exactly when u = t^(p^N), for every k of characteristic p. Two conditions suffice for odd p; for p = 2 they do not, with the explicit counterexample (t + t³ + t⁷)/(1 + t² + t³)². | Function fields, 1–3 |
| **Subgroup membership in the four-strand braid group is undecidable** (conditional on Kazachkov): for large N the pure braids σ₁^(2N), (σ₁σ₂)^(3N), σ₂^(2N), (σ₂σ₃)^(3N), σ₃^(2N) generate the pentagon right-angled Artin group, so B_n has decidable subgroup membership exactly for n ≤ 3. Gray and Nyberg-Brodda (arXiv 2409.11335) list B₄ as open; it also follows from Kazachkov's theorem on mapping class groups, which does not state it. N = 1 does not work. | Braids, 1, 2 |
| For spherical-type Artin groups, subgroup membership, identity, group, submonoid and rational subset problems are all decidable exactly when the Coxeter diagram has at most one edge. | Braids, 3 |
| **Costoya–Muñoz–Viruel refuted.** In their universal algebra the image of the top class is exact, with an explicit primitive; a derivation argument shows their positive-weight criterion can never apply to models whose top class is killed by derivations. | Manifolds, 1, 2 |
| **Gromov's finite question fails in infinitely many dimensions.** Products of the Crowley–Löh 64-manifold and the Arkowitz–Lupton 208-manifold are simply connected and strongly inflexible in every dimension 64i + 208j, including every multiple of 16 from 576 on. [Update 2026-12-17: superseded; simply connected strongly inflexible manifolds exist in every even dimension ≥ 36 and every dimension ≥ 106.] | Manifolds, 3 |
| Z≤1 is a mapping-degree set with a fixed aspherical 10-dimensional target, a case listed as open in Hexagon 2612.00860. | Manifolds, 6 |

## Open

H10 over F̄_p(t) without t in the language; the same interpretation over finite extensions of k(t); the least N for which the five braids above generate the pentagon group; decidability of the identity problem in coherent Artin groups (first case the path RAAG on four vertices); the least dimension of a simply connected strongly inflexible manifold (between 7 and 36; no infinitesimally rigid class exists in positive degree ≤ 7).
