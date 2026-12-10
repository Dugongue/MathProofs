# Commutative nilpotent semigroup equations are hard

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

FunctionalUniversalityForBoundedEquations (ed6925d) built, for every language A, a locally finite 3-nilpotent semigroup S_A (one operator γ acting on tokens: γ·t = ĝ(t), all other products 0) whose bounded equation problem is equivalent to the conjunctive closure A^∧. So inside 3-nilpotent semigroups a P/NP-complete dichotomy holds iff P = NP. Its open question 2 asked about the commutative version S_A^c (γ·t = t·γ = ĝ(t)), where a solver no longer knows which factor of a nonzero product is the operator. The conjecture was that the extra choice only adds 2-SAT-like structure, so that BEX(S_A^c) would be equivalent to the monotone 2-CNF closure of A and would realise exactly the degrees closed under ∧ and ∨. This package refutes that conjecture.

## Results

| # | Statement | Status |
|---|---|---|
| C1 | **A four-element hard semigroup.** N₄ = {γ, τ, ⊥, 0} with γτ = τγ = ⊥ and all other products 0 (commutative, xyz = 0) has NP-complete equation satisfiability, while its target-equation problem (all right-hand sides constant) is in P (GF(2) linear algebra) | PROVED |
| C2 | **Commutative universality collapses.** For every language A: positive 1-in-3-SAT ≤_m BEX(S_A^c) already on one fixed finite slice, A^∧ ≤_m BEX(S_A^c), and BEX(S_A^c) ≤_m SAT⁺[A] (satisfiability with positive A-membership literals). So BEX(S_A^c) is NP-complete for every A ∈ NP | PROVED |
| C3 | The conjectured equivalence with the monotone 2-CNF closure of A is false unless P = NP (take A ∈ P) | PROVED |
| C4 | **Orientation is the mechanism.** In a commutative 3-nilpotent semigroup a nonzero product γ·t does not reveal which factor is γ; the two orientations give a ternary parity constraint (x·y = z·γ), and comparing u·γ with z·γ gives implications; parity plus 2-clauses is Schaefer-hard. In the noncommutative S_A the order of factors fixes the orientation and the Boolean layer is Horn | PROVED (explanation of C1, C2) |

The two gadgets, on variables x with x·x' = ⊥ (so x ∈ {γ, τ}, g_x = [x = γ]):
- x·y = z·γ  ⟺  g_x ⊕ g_y ⊕ g_z = 1;
- ∃u: u·γ = z·γ, u·τ = 0, u·x = 0  ⟺  g_z ∨ ¬g_x.

## Why this matters outside logic

Equation solving over finite semigroups is classified for monoids and for regular semigroups (Klíma–Tesson–Thérien; Larose–Zádori), and Klíma–Tesson–Thérien showed that target-equation problems over 3-nilpotent semigroups are as rich as all finite CSPs. Nilpotent semigroups are the opposite end of semigroup theory from groups, and they are where the dichotomy question for semigroup equations is open. C1 gives the smallest kind of witness that, for commutative nilpotent semigroups, allowing variables on both sides changes P to NP-complete; C2 shows that commutativity, which tames monoids (commutative Clifford monoids are exactly the tractable ones, 3318a50), does not tame nilpotent semigroups but makes them uniformly hard in the universality construction. For the theory of infinite-domain CSPs this is a concrete case where symmetry of the basic operation increases complexity.

## Corollary table

| Prior result | Relation |
|---|---|
| Klíma–Tesson–Thérien, Theory Comput. Syst. 40 (2007) (ECCC TR04-091), Theorem 7: every CSP is equivalent to target equations over some semigroup with xyz = uvw | for commutative ones the construction gives undirected graphs with constants; N₄ is the graph K₂ with constants (2-colouring, in P for target equations), yet C1 makes general equations over it NP-complete |
| Klíma–Tesson–Thérien and Tesson; Larose–Zádori Theorem 3.18: monoid equations are P iff commutative union of groups | C1 shows the commutative hypothesis does not extend tractability to semigroups without identity |
| FunctionalUniversalityForBoundedEquations, ed6925d (F2: BEX(S_A) ≡ A^∧) | C2 is the commutative counterpart: the same tokens and operator give NP-completeness for every A ∈ NP |
| CliffordMonoidsAreTheTractableMonoids, 3318a50 | for locally finite commutative monoids a dichotomy holds; C2 shows commutative semigroups behave differently from commutative monoids in the universality construction |
| Schaefer (1978): positive 1-in-3-SAT NP-complete | source of hardness |
| **New** | a four-element commutative nilpotent semigroup separating target equations (P) from equations (NP-complete); refutation of the monotone 2-CNF conjecture for S_A^c |

We did not find C1 in the literature (searched for equation satisfiability over nilpotent semigroups); it is small enough that it may be folklore.

## Open questions

1. Is there a locally finite commutative semigroup (necessarily avoiding the N₄ pattern in every slice) whose bounded equation problem is NP-intermediate under P ≠ NP? Equivalently: does commutativity restore a dichotomy for locally finite semigroups by some other route?
2. Classify finite commutative 3-nilpotent semigroups S by the complexity of EQN(S). Each is P or NP-complete (Bulatov, Zhuk); the monogenic {a, a², 0} is P (semilattice polymorphism), N₄ is NP-complete. A natural guess: P iff every nonzero product has a unique factorisation up to order and the graph of multiplication has a semilattice or affine polymorphism.

## Credits

O. Klíma, P. Tesson and D. Thérien (equations over finite semigroups); B. Larose and L. Zádori; T. Schaefer; A. Bulatov and D. Zhuk (CSP dichotomy).
