# Idempotence caps complexity only through closure

Status: **informal, not independently audited.** Lemmas 1–2 and Theorems A, B, C are proved in full below. Theorem A is classical (credited). Theorem B is classical for lattices and max-plus; its instance for Boolean group semirings is new here. Theorem C is elementary and, as far as we found, not stated explicitly in the literature. The instance table cites each result to its source; nothing in it is re-proved except where marked.

## The question

Idempotent operations (max, min, ∨, ∧, union, the tropical sum) appear on both sides of the decidability and complexity map. Horn-SAT, max-closed constraints and one-sided max-plus systems are polynomial. Yet Boolean semiring systems are NP-complete, tropical polynomial systems are NP-complete, two-sided max-plus systems are equivalent to mean-payoff games, and bilinear systems over the Boolean group semiring 𝔹[Z²] are Σ⁰₁-complete. "Idempotence caps complexity" is therefore false as stated. This package locates exactly where idempotence does cap, and why it fails elsewhere.

## The law

Let D be a set with a semilattice operation ∨ (associative, commutative, idempotent). We say ∨ **acts through closure** on a family Γ of relations on D when every relation in Γ is closed under ∨ applied coordinatewise, that is, ∨ is a polymorphism of Γ. We say ∨ **acts in the signature** when ∨ (or its graph) is one of the basic operations from which problem instances are built, alongside other operations.

> **Idempotence law.** An idempotent operation caps complexity only when it acts through closure, and then the cap is exactly the cost of descending to the greatest solution:
> 1. (finite descent) finite domain: P, by local consistency (Theorem A); residuated one-sided systems: P, by the principal solution (Theorem B);
> 2. (long descent) translation-invariant semilinear constraints: the mean-payoff class, in NP ∩ coNP and not known to be in P;
> 3. (unbounded descent) no cap at all: a finite language of computable max-closed relations on N has a Σ⁰₁-complete CSP (Theorem C).
>
> When ∨ acts in the signature together with any operation ⊗ that distributes over it, closure is destroyed by the product graph itself (Lemma 2), and idempotence caps nothing: NP-hardness follows whenever the structure retracts onto 𝔹, and Σ⁰₁-completeness occurs.

The uniform hypothesis is the single closure condition "∨ is a polymorphism of the atomic relations". The four regimes are determined by the length of the descent from the top, which is the certificate length in the sense of CompactnessIsCertificateLength (1949efd).

## §1 Two lemmas on closure

**Lemma 1 (linear equations are closed).** Let (S, ⊕, ⊗, 0, 1) be a semiring with ⊕ idempotent. Every equation

  ⊕_j a_j ⊗ x_j ⊕ c = ⊕_j b_j ⊗ x_j ⊕ d   (a_j, b_j, c, d ∈ S)

defines a ⊕-closed subset of S^n. The graph {(x, y, x ⊕ y)} of ⊕ is ⊕-closed.

*Proof.* Write L(x) = ⊕_j a_j x_j ⊕ c. By distributivity, commutativity and associativity of ⊕, L(x ⊕ y) = ⊕_j a_j x_j ⊕ ⊕_j a_j y_j ⊕ c, and since c ⊕ c = c this is L(x) ⊕ L(y). The same holds for the right side R, so L(x) = R(x) and L(y) = R(y) give L(x ⊕ y) = R(x ⊕ y). For the graph, (x ⊕ x') ⊕ (y ⊕ y') = (x ⊕ y) ⊕ (x' ⊕ y'). ∎

**Lemma 2 (products are never closed).** Let S be an idempotent semiring with 0 ≠ 1. The graph G⊗ = {(x, y, x ⊗ y)} is not ⊕-closed.

*Proof.* Closure of G⊗ means (x ⊕ x') ⊗ (y ⊕ y') = (x ⊗ y) ⊕ (x' ⊗ y') for all x, x', y, y'. Take x = 1, y = 0, x' = 0, y' = 1. The left side is (1 ⊕ 0) ⊗ (0 ⊕ 1) = 1. The right side is (1 ⊗ 0) ⊕ (0 ⊗ 1) = 0. Since 0 ≠ 1, closure fails. ∎

Lemma 2 is the whole of the signature half of the law: as soon as an instance may multiply two unknowns, the solution sets stop being ⊕-closed, and there is no greatest solution to descend to. Multiplying an unknown by a *constant* is harmless (Lemma 1). This is the line between tropical linear systems (closed) and tropical polynomial systems (not closed) in the table below.

## §2 Finite descent

**Theorem A (Jeavons–Cohen–Gyssens 1997; Jeavons–Cooper 1995).** Let D be finite and Γ a finite set of ∨-closed relations on D. Then CSP(Γ) is decided by generalised arc consistency in polynomial time, and when an instance is satisfiable the assignment x ↦ ⋁ Dom(x) of the arc-consistent domains is its greatest solution.

*Proof.* Run generalised arc consistency: repeatedly delete a value v from Dom(x) if some constraint R(x_1, …, x_k) with x = x_i has no tuple in R ∩ ∏ Dom(x_j) whose i-th entry is v. This takes polynomially many rounds, never deletes a value used by a solution, and an empty domain certifies unsatisfiability. Otherwise, fix a constraint R(x_1, …, x_k). For every j and every v ∈ Dom(x_j) choose a supporting tuple t^{j,v} ∈ R ∩ ∏ Dom. Their coordinatewise join t lies in R by closure. Its j-th coordinate is a join of elements of Dom(x_j) that includes every element of Dom(x_j), so it equals ⋁ Dom(x_j). Hence the assignment x_j ↦ ⋁ Dom(x_j) satisfies every constraint. Every solution lies inside the domains, so it is below this assignment. ∎

**Theorem B (principal solution for residuated systems).** Let S be an idempotent semiring whose natural order (a ≤ b ⟺ a ⊕ b = b) is a lattice, and suppose that for each a ≠ 0 and each b the set {x : a ⊗ x ≤ b} has a greatest element a ⊳ b, computable in time T. Then a one-sided system ⊕_j a_ij ⊗ x_j = b_i (i ≤ m, j ≤ n) is decided with O(mn) residuals, meets and products: put

  x*_j = ⋀_{i : a_ij ≠ 0} (a_ij ⊳ b_i)   (and x*_j = 0 if column j is zero).

The system is solvable if and only if A ⊗ x* = b.

*Proof.* If x is a solution, then a_ij ⊗ x_j ≤ b_i for all i, j, so x_j ≤ a_ij ⊳ b_i for every i with a_ij ≠ 0, so x ≤ x*. By construction a_ij ⊗ x*_j ≤ b_i, so A ⊗ x* ≤ b. Monotonicity of ⊗ and ⊕ gives b = A ⊗ x ≤ A ⊗ x* ≤ b. Conversely, if A ⊗ x* = b then x* is a solution. If column j is zero, x_j does not occur. ∎

**Instance (new): Boolean group semirings.** Let G be a group with word problem decidable in time W, and 𝔹[G] the semiring of finite subsets of G under union and setwise product. For finite A ≠ ∅ and B, the greatest X with AX ⊆ B is A ⊳ B = {g : Ag ⊆ B}, which is contained in a_0^{-1}B for any fixed a_0 ∈ A. It is therefore found by testing the |B| candidates a_0^{-1}b against all of A, in time O(|A||B| W). Theorem B then decides one-sided linear systems over 𝔹[G] in polynomial time relative to the word problem.

This holds for G = Z², where *bilinear* systems over 𝔹[Z²] are Σ⁰₁-complete (BooleanGroupSemiringsAndTheIdempotenceWall, c817a36). The same semiring is therefore polynomial while ∨ acts through closure (linear) and Σ⁰₁-complete once products of unknowns appear (Lemma 2). This is the sharpest instance of the law that we know.

## §3 Long and unbounded descent

**Long descent (cited).** Tropical linear systems A ⊗ x = B ⊗ x over (Z ∪ {−∞}, max, +) are ⊕-closed by Lemma 1, and their solution sets are also closed under adding a constant to all coordinates. They are polynomial-time equivalent to mean-payoff games (Akian, Gaubert and Guterman, *Tropical polyhedra are equivalent to mean payoff games*, IJAC 2012, arXiv:0912.2462; Grigoriev and Podolskii, *Complexity of tropical and min-plus linear prevarieties*, Comput. Complexity 2015, arXiv:1204.4578). More generally, CSPs of semilinear relations closed under max and translation are in NP ∩ coNP and mean-payoff-equivalent (Bodirsky and Mamino, *Tropically convex constraint satisfaction*, Theory Comput. Syst. 2018, arXiv:1506.04184). Here the greatest solution exists (after normalisation), but the descent from the top is value iteration, of pseudo-polynomial length: membership in NP ∩ coNP comes from positional strategies, not from descent.

**Theorem C (closure without a descent bound caps nothing).** There is a finite language Γ of computable relations on N, each closed under max, such that CSP(Γ) is Σ⁰₁-complete.

*Proof.* Let Γ consist of Z = {0}, the successor graph Succ = {(x, x+1)}, and

  H = {(e, s) ∈ N² : the e-th Turing machine on empty input halts within s steps}.

All three are decidable. Z is closed under max trivially, and Succ is closed because max(x, x') + 1 = max(x+1, x'+1). For H, let (e_1, s_1), (e_2, s_2) ∈ H and say e_1 ≥ e_2 (the other case is symmetric). The join is (e_1, max(s_1, s_2)). Machine e_1 halts within s_1 ≤ max(s_1, s_2) steps, so the join is in H. Given e, the instance

  Z(z_0), Succ(z_0, z_1), …, Succ(z_{e−1}, z_e), H(z_e, s)

has size O(e). It is satisfiable if and only if machine e halts. So the halting problem reduces to CSP(Γ), and CSP(Γ) is Σ⁰₁ since H is decidable. ∎

Theorem C refutes the candidate law "a semilattice polymorphism implies decidability" on infinite domains. What Theorem A uses beyond closure is finiteness of the descent. H is upward closed in s, so every satisfiable instance has a greatest solution only "at infinity", and no computable bound governs the descent.

## §4 Instance table

| # | Known result | Regime | How it is the special case |
|---|---|---|---|
| 1 | Horn-SAT and dual Horn-SAT in P (Schaefer 1978) | closure, finite | Horn clauses are ∧-closed, dual Horn clauses ∨-closed; Theorem A on D = {0,1} |
| 2 | Max-closed constraints over finite ordered domains in P (Jeavons–Cooper 1995); semilattice polymorphism ⇒ P (Jeavons–Cohen–Gyssens 1997) | closure, finite | Theorem A |
| 3 | Semilattice type in the variety of the template ⇒ CSP is P-hard (Larose–Tesson, TCS 410, 2009) | closure, finite: lower bound | the descent is as hard as Horn-SAT, so finite descent is exactly P, not lower |
| 4 | One-sided max-plus systems solved by the principal solution (Cuninghame-Green, *Minimax Algebra*, 1979) | closure, residuated | Theorem B with a ⊳ b = b − a |
| 5 | Max–min fuzzy relational equations solved by the greatest solution (Sanchez 1976) | closure, residuated | Theorem B with the Gödel residual |
| 6 | Two-sided max-plus systems ≡ mean-payoff games (Akian–Gaubert–Guterman 2012; Grigoriev–Podolskii 2015) | closure, long descent | Lemma 1 gives closure; translation invariance removes the top |
| 7 | Tropically convex semilinear CSPs in NP ∩ coNP (Bodirsky–Mamino 2018) | closure, long descent | as row 6 |
| 8 | Tropical polynomial systems NP-complete (Theobald, J. Symb. Comput. 41, 2006) | signature | Lemma 2: the products x_i + x_j of tropical monomials break closure |
| 9 | Bilinear systems over 𝔹, finite lattices and tropical semirings NP-complete (IdempotentSemiringBilinearSystems, ff2d8ac) | signature | Lemma 2; hardness is the Boolean gadget of BooleanGadgetTransferLaw (5671756), which needs a retraction onto 𝔹 and no closure |
| 10 | 𝔹[Z²] bilinear systems Σ⁰₁-complete (c817a36) | signature | Lemma 2; idempotence present, closure absent, no cap |
| 11 | "No idempotence wall" (SemilatticeMethodsForManinIndex, 35f36b7) | signature | the wall is the absence of closure, not the absence of idempotence |
| 12 | 𝔹[G] one-sided linear systems in P^{WP(G)} (new, §2) | closure, residuated | Theorem B |
| 13 | Max-closed Σ⁰₁-complete CSP on N (new, Theorem C) | closure, unbounded descent | Theorem C |

Rows 1–7 are the classical positive cases, rows 8–11 the classical and repository hardness results, and rows 12–13 the new cases the law predicts.

## §5 What the law predicts, and its exceptions

- **Prediction 1 (proved, row 12).** Any idempotent semiring of sets that is residuated has polynomial one-sided linear systems, however high its bilinear complexity. Examples are 𝔹[G] for every group with polynomial word problem, and finite-subset semirings of free monoids under union and concatenation (here the greatest X with AX ⊆ B is the intersection of the left quotients a⁻¹B over a ∈ A, which is finite and computable).
- **Prediction 2 (proved, Theorem C).** Closure caps only in the presence of a descent bound.
- **Exception to "closure ⇒ ≤ NP" on finite domains: none.** Theorem A gives P.
- **Possible exception to "signature idempotence ⇒ NP-hard":** the hardness half needs a retraction onto 𝔹 (Theorem 1 of BooleanGadgetTransferLaw). An idempotent semiring is automatically zero-sum-free (a ⊕ b = 0 gives a = a ⊕ a ⊕ b = 0), so when it has no zero divisors the support map s ↦ [s ≠ 0] is a homomorphism onto 𝔹 with section {0, 1}. With zero divisors a retraction exists exactly when there is a strong prime ideal (5671756). For example, the chain 0 < a < 1 with a ⊗ a = 0 still retracts, via the ideal {0, a}. We know no nontrivial idempotent semiring without a homomorphism onto 𝔹. Recorded as Open question 2.

## Open questions

1. Two-sided ⊕-linear systems over 𝔹[Z] (finite sets, union, Minkowski sum). They are closed under union by Lemma 1, and max and min are homomorphisms onto the tropical semirings, so a solution yields a max-plus and a min-plus solution. Is the problem mean-payoff-hard, and is it decidable?
2. Is there a nontrivial idempotent semiring with no homomorphism onto 𝔹? If so, are its bilinear systems still NP-hard, and through which gadget?
3. A uniform descent theorem for infinite domains: under what computable bound on the height of the solution lattice does closure give P, NP ∩ coNP, or decidability?

## Credits

Classical results are due to Schaefer; Jeavons, Cohen and Gyssens; Jeavons and Cooper; Larose and Tesson; Cuninghame-Green; Sanchez; Akian, Gaubert and Guterman; Grigoriev and Podolskii; Bodirsky and Mamino; and Theobald, as cited. The repository packages cited by name and commit supply rows 9–11. New here: Lemma 2 as the dividing line, the 𝔹[G] instance of Theorem B, Theorem C, and the organisation of the four regimes by descent.
