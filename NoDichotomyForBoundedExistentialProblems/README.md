# No dichotomy for bounded existential problems

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

> **Correction (2026-12-11).** As first written, Theorems A, B, C and E use the predicate U = 1W ∪ 0A. That predicate is decidable in polynomial time only when A is, but the Setting requires the atomic relations to be polynomial-time, and Theorem B applies the construction to a Ladner set A that is not in P. So B, C and E were not proved in the stated setting. A repair is in [NoDichotomyRepairedWithPolynomialTimeRelations](../NoDichotomyRepairedWithPolynomialTimeRelations/). There, a single polynomial-time binary relation R(x, #xa), which checks an NP witness, gives A ≤ BEX ≤ A^∧ for every A in NP. That restores **B (dichotomy ⇔ P = NP)** and **E (a graph-isomorphism-complete structure)** with polynomial-time relations. **Theorem C (small slices) is downgraded to OPEN.** The repaired argument relativizes.

## The question

The CSP dichotomy theorem (Bulatov, arXiv 1703.03021; Zhuk, arXiv 1704.01914) says that for a fixed *finite* template, constraint satisfaction is in P or NP-complete, and the dividing line is algebraic: a Taylor polymorphism. Many results built on Manin's Conjecture 7.2 are *bounded* versions of undecidable existential problems over infinite structures: B-systems in a box (FeasibleManinBilinearSystems, 0eaa0f3), idempotent semirings (IdempotentSemiringBilinearSystems, ff2d8ac), box tensor isomorphism over Z (02ac9e5), bounded equations in nilpotent groups (053d102). All of them came out NP-complete or polynomial. Is there a dichotomy theorem behind this: for every structure M and every bounding device, is the bounded existential problem in P or NP-complete?

## Setting

A **structure** M: countable, finite signature, elements coded by binary strings. A **device** D = (M_N)_{N≥1}: increasing finite subsets with union M, *polynomially coded*: codes of elements of M_N have length ≤ p(N), and membership in M_N and the atomic relations of M are decidable in polynomial time. The **bounded existential problem** BEX(M, D): given a primitive positive formula φ (a finite conjunction of atomic formulas, all variables existentially quantified, parameters given by codes) and N in unary, is there an assignment of elements of M_N to all variables satisfying φ? Every such problem is in NP (certificate-length route (W) of CompactnessIsCertificateLength, 1949efd).

## Results

| # | Statement | Status |
|---|---|---|
| A | **Universality.** For every language A ⊆ {0,1}* there is a structure M_A in a finite relational language (two binary relations, two unary relations) with the length device such that BEX(M_A, D) ≡ A^∧ under polynomial-time many-one reductions, where A^∧ is the set of finite tuples of members of A. In particular BEX(M_A, D) ≡ A whenever A is closed under conjunction (A^∧ ≤ A), e.g. SAT or graph isomorphism | PROVED |
| B | **Dichotomy ⟺ P = NP.** The statement "for every structure M in a finite language and every polynomially coded device D, BEX(M, D) is in P or NP-complete" is equivalent to P = NP | PROVED (uses Ladner's theorem in its polynomial-time Turing form) |
| C | **Small slices.** Even for devices with |M_N| ≤ N + 1 the dichotomy fails, for structures (ℕ; successor, 0, U) with U a set of doubly exponential numbers, under the hypothesis that some tally set separates nondeterministic from deterministic time 2^{O(2^n)}. Such problems are never NP-complete unless P = NP | PROVED modulo the named hypothesis (H_EE), which implies P ≠ NP |
| D | **Where the dichotomy does hold.** For a fixed finite algebra (finite device), BEX is Larose–Zádori's SysPol(A), which is P or NP-complete, with P iff A has a compatible (commuting, idempotent) Taylor operation | KNOWN: Larose–Zádori (IJAC 16, 2006, Thms 2.2 and 2.4) plus Bulatov / Zhuk |
| E | **A structure whose bounded problem is graph-isomorphism-complete**, hence NP-intermediate if graph isomorphism is neither in P nor NP-complete | PROVED (corollary of A) |

## What this means

There is no algebraic invariant of (structure, device) that sorts all bounded existential problems into P and NP-complete, unless P = NP. Any dichotomy theorem for bounded problems must restrict the class of structures. The companion packages identify two such classes:

- congruence-modular algebras (groups, rings, modules, lattices, quasigroups, loops), where the line is "the slices are affine" (LocallyFiniteCongruenceModularDichotomy);
- unital rings, where every device is NP-hard and only NP membership is in question (UnitalHardnessForBoundedEquations).

The device matters as much as the structure: the length device on the free monoid action is what lets one structure carry an arbitrary NP degree. The role of the predicate U is the role of the Manin-type parameters: it is fixed, the formula varies.

## Corollary table

| Prior result | How it is a special case or relates |
|---|---|
| Bodirsky–Grohe, ICALP 2008: every problem is polynomial-time equivalent to the CSP of some infinite structure | A is the bounded analogue: the template has a finite language and a polynomially coded length device, and the degree is realised exactly (as A^∧) |
| Ladner, J. ACM 1975 | B is Ladner's theorem transported through A |
| Feder–Vardi, Bulatov, Zhuk; Larose–Zádori SysPol | D: the finite-device case, where the dichotomy holds |
| CompactnessIsCertificateLength, 1949efd: no algebraic compactness law, NP only from certificate length | B strengthens this from "devices do not force NP" to "within NP, devices do not force P-or-NP-complete" |
| BooleanGadgetTransferLaw, 5671756: every bounded NP-hardness in the repository is a gadget or a lattice box | A shows that hardness in general needs neither: in M_A the hardness sits in a unary predicate |
| New | E (a graph-isomorphism-complete bounded existential problem over a finite-language structure); C (failure of dichotomy with slices of linear size) |

## Open questions

1. Universality for a purely functional language (an algebra without predicates). Replacing U by a characteristic function χ with values in two absorbing points ⊤, ⊥ handles pinned components, but free components then ask mixed membership patterns "∃ r: r u_i ∈ U, r u_j ∉ U", which can raise the degree. Is every A^∧ the bounded problem of a finitely generated unary algebra? of a semigroup?
2. Small slices without hypotheses: is there, assuming only P ≠ NP, a structure with |M_N| ≤ poly(N) and BEX NP-intermediate?
3. For which varieties V does every algebra in V with every polynomially coded device satisfy the dichotomy? The companion package answers this for subalgebra and box devices in congruence-modular varieties.

## Credits

M. Bodirsky and M. Grohe (infinite-template non-dichotomy); R. E. Ladner (intermediate degrees); B. Larose and L. Zádori (SysPol and compatible Taylor operations); A. A. Bulatov and D. Zhuk (CSP dichotomy); T. Feder and M. Vardi (dichotomy conjecture); P. Berman and S. Mahaney (sparse sets, whose self-reduction argument is adapted in C).
