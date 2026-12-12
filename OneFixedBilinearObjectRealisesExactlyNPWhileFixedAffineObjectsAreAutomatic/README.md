# One fixed bilinear object realises exactly NP; fixed affine objects are automatic

Status: informal, not independently audited. Proofs in `Proof.md`. Theorem 1 and Theorem 3 are PROVED (unaudited) and unconditional. Theorem 2 is PROVED (unaudited) using NP = D over ℤ (J. Yu, hexagon 2612.00279; short proof in the repository package ShortProofNPEqualsD), which is cited as proved. Theorem 4 is KNOWN in its polynomial form and is recorded for comparison.

## The question

FixedObjectUniversalityForDecisionProblems (Theorems B, C) says: a pinned bilinear interface gives one fixed object whose answer sets R_e are exactly the c.e. sets, while affine interfaces give cosets or semilinear sets. What is the polynomial-time picture? Is there one fixed object whose answer sets are exactly the NP languages, with short witnesses? What exactly do fixed affine objects compute?

## Results

Notation: an object X* with markings m_0, m_1, m_2 and R_e = {n ∈ ℕ : P(X*, m_0 + e m_1 + n m_2)}. Bit length is ℓ(·).

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Any uniformly c.e. family, on one object.** If P has a pinned bilinear interface for some B with B ⊗ ℚ ≠ 0, then for every uniformly c.e. sequence (V_e) there is one object with R_e = V_e for all e. Choosing V_e = the language of the e-th clocked nondeterministic machine gives **{R_e : e ∈ ℕ} = NP exactly**; the same works for P, PSPACE, or any class with a uniformly c.e. presentation | PROVED (unconditional; for non-unimodular B, modulo the compiler cited in the base package as for its Theorem 1.3) |
| Thm 2 | **Honest version under NP = D.** For the standard pairing on ℤ^r (r ≥ 1; systems with linear combinations), and for integer rank-3 matrix completion with one fixed partial matrix and two varying entries (e, n), there is one fixed object with {R_e} = NP such that, for each e, every n ∈ R_e has a witness (solution, respectively completion) with all entries of bit length ≤ q_e(ℓ(n)) for a polynomial q_e. Conversely, if one fixed integer polynomial H(e, n, w) has the analogous property, then NP = D. So **NP = D ⟺ one fixed honest NP-universal object exists** | PROVED, using NP = D |
| Thm 3 | **Affine ceiling, automatic form.** For every fixed affine pattern (integer or natural unknowns), the answer set {(e, n) ∈ ℕ² : solvable} is recognised by a finite automaton reading the binary expansions of e and n in parallel. Every section R_e is ultimately periodic. In particular, the answer sets are decidable in linear time with constant memory, uniformly computable from the pattern | PROVED (from base Theorem 3.1 and the Büchi–Bruyère theorem) |
| Cor 3.1 | **Dichotomy for fixed objects.** For problems with an interface: either the interface is affine, and every section of every fixed object is ultimately periodic; or it is bilinear with B ⊗ ℚ ≠ 0, and one fixed object has all c.e. sets as sections, and another has exactly the NP languages. Nothing lies between, at the level of interface type: one-argument-fixed bilinear interfaces are affine | PROVED |
| Thm 4 | One fixed quadratic polynomial with two parameters entering linearly, (β + 1)y₁² + βy₂ = γ over ℕ, has an NP-complete answer set with automatically short witnesses | KNOWN (Manders–Adleman; repository package FewestUnknownsForNPCompleteFixedDiophantineFamilies, Result 2) |
| Rem 5 | **ETH false gives nothing for fixed objects through standard reductions.** Fixed answer sets reduce to 3-SAT with Θ(t log t) variables (t the clock), so a 2^{o(N)} algorithm for 3-SAT gives only 2^{o(t log t)}, which does not improve on brute force over the 2^{O(t)} certificates | OPEN (a fine-grained fixed-object statement needs linear-size reductions) |

## What is new

1. Thm 1 replaces "all c.e. sets" by "exactly a prescribed uniformly c.e. class". The proof is the base proof with Lemma 1.1 applied to a different c.e. relation. The point is the **class equality** {R_e} = NP, which the base package does not state.
2. Thm 2 is the honest form for the matrix-completion object. It turns NP = D into a statement about one fixed partial integer matrix: completions of polynomial bit length exist exactly on NP languages, all of them.
3. Thm 3 sharpens the affine ceiling from "decidable" to "regular", and shows the dividing line of the base package (both arguments unknown) also separates finite automata from NP.

## Prior art

- Universal Diophantine equation: Matiyasevich; J. P. Jones (J. Symbolic Logic 47 (1982)).
- NP-completeness of fixed quadratic families: K. Manders and L. Adleman (J. Comput. System Sci. 16 (1978)). NP = D: J. Yu (hexagon 2612.00279). Bounded ladders with one fixed polynomial (Σ^p_k): repository package FeasibleThresholdsOfDiophantineNPCompleteness, item 7; NP sets as value sets of one polynomial: PolynomialIsomorphismOfDiophantineEncodingsOfNP, item 1. Thm 2 for B = multiplication on ℤ is close to these; the new points are the class equality through clocking and the transfer to fixed completion patterns.
- Presburger-definable sets are exactly the sets recognisable by automata in every base: J. R. Büchi (1960); V. Bruyère, G. Hansel, C. Michaux, R. Villemaire (Bull. Belg. Math. Soc. 1994), with Cobham–Semenov. Semilinearity: S. Ginsburg and E. Spanier (1966).
- Shitov (arXiv 1611.01559) for rank-3 completion over rings.

## Open questions

1. A fine-grained fixed-object law: is there a fixed bilinear object whose answer set is decidable in time 2^{o(ℓ(n))} iff ETH fails, through linear-size reductions in both directions?
2. Exact index-set complexities at the NP level for the object of Thm 2: is {e : R_e ∈ P} Σ⁰₃-complete unconditionally, or does its level depend on P versus NP?
3. Honest version for every B with B ⊗ ℚ ≠ 0: the compiler of the base Theorem 1.3 goes through Koymans–Pagano, whose definitions of ℤ in O_K have exponentially long witnesses (see NPEqualsDOverNumberFieldsIsOneQuestionAboutShortDefinitionsOfTheIntegers). Is the honest Thm 2 true for non-unimodular B?

## Credits

M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; J. P. Jones; K. Manders, L. Adleman; J. Yu; J. R. Büchi; V. Bruyère, G. Hansel, C. Michaux, R. Villemaire; A. Cobham; A. L. Semenov; S. Ginsburg, E. Spanier; Y. Shitov; S. Cook, L. Levin.
