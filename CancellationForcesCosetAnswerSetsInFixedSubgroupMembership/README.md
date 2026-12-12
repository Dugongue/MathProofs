# Cancellation forces coset answer sets in fixed subgroup membership, and when fixed-object universality is nontrivial

Status: informal, not independently audited. Theorem 1, Corollary 2 and Propositions 3–4 are PROVED in `Proof.md` (elementary). The classification table records KNOWN results with citations.

## Summary

FixedObjectUniversalityForDecisionProblems calls a marked decision problem on one fixed object *strongly universal* if the answer sets R_e = {n : P(X*, m_0 + e m_1 + n m_2)} are exactly the c.e. sets W_e. A universal Turing machine trivially has a property of this kind. This package does two things.

1. **A barrier for groups.** Membership of a power-marked element g_0 a^e g_1 b^n g_2 in a fixed subgroup H of any group is never strongly universal. Each R_e is empty, a single point, or an arithmetic progression. Several classical and recent fixed-object results are of this form: Mikhailova's fixed subgroup of F_2 × F_2, the fixed subgroup of B_4 in FreeGenerationOfBraidsAndTheFourStrandWall, and Kazachkov's fixed subgroup of A(C_5). They can only be *weakly* universal: one Σ⁰₁-complete section, not every c.e. set. Their index-set questions also collapse. "R_e is infinite" is Σ⁰₁ instead of Π⁰₂-complete, and "R_e is decidable" is always true. Group *equations* (FixedSystemUniversalityInNilpotentGroups) and submonoid membership escape the barrier, because there the marked letter can be used more than once or cannot be cancelled.

2. **A nontriviality criterion.** Four conditions separate interesting instances from the universal machine: natural class (N1), linear markings (N2), a natural decidable regime of the same problem (N3), and the strong form (N4). The universal counter machine with initial counters (e, n) satisfies N2 and N4. So linear markings alone do not rule out triviality; N1 and N3 do the work. Every instance obtained from a pinned bilinear interface satisfies N3 automatically, by the affine ceiling.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For any group G, subgroup H, elements g_i, a, b, and any one-parameter marking n ↦ φ(n) (a homomorphism ℤ → G): each R_e = {n ≥ 0 : g_0 a^e g_1 φ(n) g_2 ∈ H} is ∅ or (n_0 + dℤ) ∩ ℕ, d ≥ 0 | PROVED |
| 2 | For such problems: "R_e infinite" and "R_e cofinite" are Σ⁰₁; every R_e is decidable; R_e = W_e fails for some e | PROVED |
| 3 | Affine matrix markings X(e, n) = A_e(I + nN)B_e with N² = 0 are one-parameter markings, so Result 1 applies to fixed subgroups of GL_k(ℤ). With N² ≠ 0, n ↦ I + nN is not a homomorphism and the barrier does not apply | PROVED |
| 4 | Witness criterion: a strongly universal fixed object has no computable bound on the size of the witness in terms of the marking | PROVED (trivial) |
| 5 | Every problem with a pinned bilinear interface satisfies N3 (Theorem C of the base package) | PROVED |
| 6 | Strong universality of membership in a fixed finitely generated *submonoid* of SL_k(ℤ) with linearly marked target | OPEN |

## Classification of classical results

| result | N1 natural | N2 linear | N3 tame regime | N4 strong | verdict |
|---|---|---|---|---|---|
| universal Turing machine; universal counter machine with counters (e, n) (Minsky 1967) | no | yes (counters) | no | yes | trivial; KNOWN |
| fixed Wang tile set with a seed row encoding (e, n) (Wang 1961; Kahr–Moore–Wang 1962) | partly | no (seed is a word) | no | yes | machine in disguise; KNOWN |
| universal Diophantine equation (Matiyasevich; Jones, J. Symb. Logic 47 (1982)) | yes | yes (constant terms) | yes (affine, one-variable) | yes | nontrivial; KNOWN |
| fixed f.p. group with unsolvable word problem (Novikov 1955, Boone 1959) | yes | no (words) | — | no (Result 1 if power-marked) | weak; KNOWN |
| Mikhailova's fixed subgroup of F_2 × F_2 (1958); fixed subgroups of B_4 and A(C_5) (this repository; Kazachkov arXiv 2611.37215) | yes | power-marked at best | yes | **impossible** (Result 1) | weak only |
| Higman's universal f.p. group (contains every f.p. group) | yes | — | — | — | different notion (embedding universality), not an answer-set statement |
| Kirby–Paris hydra, Goodstein, Paris–Harrington | yes | — | — | — | not an instance: the answer set is ℕ; the phenomenon is unprovability in PA, not undecidability |
| word equations with length markings (Gambhir arXiv 2612.13897; WordEquationsWithLengthConstraintsRealizeEveryEnumerableSet) | yes | yes (lengths) | yes (no lengths: Makanin) | yes | nontrivial; proved modulo Gambhir |
| fixed-pattern integer completion, rank 3; fixed CW pairs; fixed weak configurations (FixedObjectUniversalityForDecisionProblems) | yes | yes | yes (rank ≤ 2; complete data) | yes | nontrivial |
| (ℤ; +, Sq) template (AdditionAndSquaresFormAFixedUniversalConstraintTemplate) | yes | yes | yes (+ alone; + and \|) | yes (under Büchi B₂) | nontrivial |

## Open questions

1. Result 6, submonoid membership. Roman'kov showed that submonoid membership is undecidable in large direct powers of the Heisenberg group. Does a fixed submonoid with a target whose central coordinates are e and n realise every c.e. set?
2. Is there a natural group-theoretic membership problem (subgroup, not submonoid) with nonlinear but polynomial markings that is strongly universal?
3. A formal version of N1: is there a model-theoretic property of a class (for instance, closure under ultraproducts or a decidable complete-data theory) that excludes all machine-like classes?

## Credits

K. A. Mikhailova; P. S. Novikov; W. W. Boone; G. Higman; H. Wang; A. S. Kahr, E. F. Moore and H. Wang; M. Minsky; J. P. Jones; Y. Matiyasevich; L. Kirby and J. Paris; G. S. Makanin; S. Gambhir; I. Kazachkov; V. Roman'kov.
