# Proofs

Conventions as in FunctionalUniversalityForBoundedEquations (ed6925d). EQN(S): given a finite system of equations s = s' between terms over a semigroup S (variables, constants, products), is there a solution in S? T-EQN(S): the same, but every right-hand side is a constant (Klíma–Tesson–Thérien). BEX(S) with a device (M_N): solutions in M_N.

## 1. The four-element semigroup N₄ (Theorem C1)

N₄ = {γ, τ, ⊥, 0} with γτ = τγ = ⊥ and every other product 0. It is commutative, and every product of three elements is 0 (a product is ⊥ or 0, and ⊥, 0 annihilate everything), so it is associative.

**Lemma 1.1 (type layer).** Fix a solution of a system over N₄. Call a variable x *paired* if the system contains x·x' = ⊥ for some x'. Then x, x' ∈ {γ, τ} and x ≠ x'. *Proof.* The only products equal to ⊥ are γτ and τγ. ∎

For a paired x write g_x = [x = γ]; then g_{x'} = ¬g_x.

**Gadget X (ternary parity).** For paired x, y, z, the equation x·y = z·γ (γ a constant) holds iff g_x ⊕ g_y ⊕ g_z = 1.
*Proof.* x·y = ⊥ iff {x, y} = {γ, τ} iff g_x ≠ g_y; otherwise x·y ∈ {γγ, ττ} = {0}. z·γ = ⊥ iff z = τ, else 0. So the equation says [g_x ≠ g_y] = [g_z = 0], i.e. g_x ⊕ g_y ⊕ g_z = 1. ∎

**Gadget I (implication).** For paired x, z and a fresh variable u, the three equations
 u·γ = z·γ,  u·τ = 0,  u·x = 0
have a solution in u iff (g_z ∨ ¬g_x).
*Proof.* u·τ = 0 excludes u = γ. u·γ = ⊥ iff u = τ, so the first equation says u = τ iff z = τ. The third excludes (u = τ, x = γ) (the case u = γ, x = τ is already excluded). If z = τ then u = τ, so x ≠ γ, i.e. ¬g_z → ¬g_x. Conversely: if z = γ take u = 0 (all three equations read 0 = 0); if z = τ and x = τ take u = τ (τγ = ⊥ = zγ, ττ = 0, ττ = 0). ∎

With x := a and z := b' (the partner of b, g_{b'} = ¬g_b), Gadget I expresses (¬g_a ∨ ¬g_b).

**Theorem C1.** EQN(N₄) is NP-complete; T-EQN(N₄) is in P.

*Proof.* NP membership is trivial (finite structure). Hardness from positive 1-in-3-SAT (NP-complete, Schaefer 1978): for each propositional variable a create paired variables a, a' with a·a' = ⊥; for each clause (a, b, c) add Gadget X for (a, b, c) and Gadget I for each of the three pairs, expressing (¬g_a ∨ ¬g_b), (¬g_a ∨ ¬g_c), (¬g_b ∨ ¬g_c). Parity 1 means one or three of g_a, g_b, g_c are true, and the pairwise clauses exclude three: exactly one. The fresh variables u of different gadgets are independent, so the system is solvable iff the clause set has a 1-in-3 assignment (by Lemma 1.1 every solution induces an assignment g, and every satisfying assignment extends to a solution by the explicit choices in the gadget proofs).

T-EQN(N₄): equations x = c, x·y = ⊥, x·y = 0 (constants on the left are eliminated by substitution, products of length ≥ 3 are 0). Variables occurring in some x·y = ⊥ lie in {γ, τ}; between such variables x·y = ⊥ says g_x ≠ g_y and x·y = 0 says g_x = g_y; with x = c constraints this is a system of linear equations over GF(2), solvable in polynomial time. Every other variable not fixed by a constant is set to 0, which satisfies every x·y = 0 and occurs in no ⊥-equation. For a variable fixed to ⊥ or 0 every product with it is 0; check the remaining equations directly. ∎

Remark. EQN(S) for a finite S is CSP(S; graph of multiplication, all constants), so it is P or NP-complete by Bulatov (1703.03021) and Zhuk (1704.01914). C1 shows that for commutative 3-nilpotent semigroups the passage from T-EQN to EQN can change the complexity already at four elements. Not every such semigroup is hard: for the monogenic {a, a², 0} the operation min for the chain 0 < a² < a is a polymorphism of the graph of multiplication (x·y = a² iff x = y = a, so min of two products is a² exactly when all four factors are a), a semilattice polymorphism, so EQN is in P.

## 2. The commutative version of S_A (Theorem C2)

For a language A ⊆ W = {0,1}* let T, ĝ, W', ⊥, τ be as in ed6925d §1 (arbitrary or NP version), and S_A^c = T ⊔ W' ⊔ {⊥, 0, γ} with γ·t = t·γ = ĝ(t) for t ∈ T and every other product 0. Associativity and 3-nilpotency are proved exactly as for S_A (a nonzero product needs a factor γ and a factor token, neither of which is a product). Devices M_N as in ed6925d §2; every M_N contains N₄ = {γ, τ, ⊥, 0} as a subsemigroup (ĝ(τ) = ⊥).

**Lemma 2.1 (gadgets survive in S_A^c).** In S_A^c, x·x' = ⊥ forces {x, x'} = {γ, t} with t a token, ĝ(t) = ⊥. Gadgets X and I keep their meaning, with "x = τ" replaced by "x is a token" and g_x = [x = γ].
*Proof.* The products equal to ⊥ are γt, tγ with ĝ(t) = ⊥. Gadget X: for paired x, y, z, x·y ∈ {⊥, 0} with ⊥ iff exactly one of x, y is γ (two tokens or two γ's multiply to 0); z·γ = ĝ(z) = ⊥ if z is a token, 0 if z = γ. Gadget I: u·τ = 0 excludes u = γ (γτ = ⊥). u·γ = ĝ(u) if u is a token, and 0 otherwise (γγ = 0, words, ⊥, 0 annihilate); z·γ ∈ {⊥, 0}, so the first equation says: u is a token with ĝ(u) = ⊥ iff z is a token. u·x = 0 with u a token and x = γ would give ĝ(u) = ⊥ ≠ 0; so as before (z token) → (x token). The witnesses u = 0 and u = τ work as in §1. ∎

**Theorem C2.** For every language A:
(a) positive 1-in-3-SAT ≤_m BEX(S_A^c), already restricted to the fixed slice M_0;
(b) A^∧ ≤_m BEX(S_A^c);
(c) BEX(S_A^c) ≤_m SAT⁺[A], where SAT⁺[A] is the set of pairs (φ, ⟨w_1, …, w_k⟩) with φ a propositional formula in variables including q_1, …, q_k such that some satisfying assignment has w_i ∈ A whenever q_i is true.
Hence BEX(S_A^c) is NP-complete for every A ∈ NP, and NP-hard for every A.

*Proof.* (a) The reduction of §1 produces systems with constants γ, τ, ⊥, 0 only; by Lemma 2.1 their solvability in M_0 (indeed in any M_N, or in S_A^c) is equivalent to the 1-in-3 instance. (b) ⟨w_1, …, w_k⟩ ↦ {γ·y_i = w_i'} with N = max |w_i|: y_i must be a token with ĝ(y_i) = w_i', which exists in M_N iff w_i ∈ A. (c) A solution is determined, up to the choice of tokens, by the following polynomial data: for each congruence class (after closing the equations under congruence, as in ed6925d Lemma 2.2) its *type* (γ, token, or a named non-token element among the constants of the instance and 0) and, for each token class, its value ĝ(class) ∈ W' ∪ {⊥} (which, if it matters, equals a constant of the instance or ⊥; otherwise take τ). Given the types and values, checking every equation is polynomial time, and the only non-polynomial condition is "a token with value w' exists", i.e. w ∈ A, for each token class with a value w'. Cook–Levin applied to this polynomial-time verifier, with the guessed data as Boolean variables and one variable q_w per word constant w' of the instance standing for "some token class has value w'", gives φ. In the NP version the token witness is also guessed, so (c) gives membership in NP directly. ∎

**Corollary C3 (the conjecture is false).** The conjectured equivalence of BEX(S_A^c) with the monotone 2-CNF closure of A fails unless P = NP: for A ∈ P the monotone 2-CNF closure is in P, while BEX(S_A^c) is NP-complete by C2.

**Corollary C4 (what commutativity does).** For the noncommutative S_A, BEX ≡_m A^∧ for every A (ed6925d F2), so under P ≠ NP the class realises NP-intermediate degrees and has no dichotomy. For S_A^c every A ∈ NP gives an NP-complete problem: this construction cannot produce intermediate degrees. The reason is exactly orientation: x·y ≠ 0 in a commutative 3-nilpotent semigroup does not tell which factor is the operator γ, and the two orientations give the parity Gadget X, which together with the implication Gadget I is Schaefer-hard. In the noncommutative S_A the orientation is fixed by the order of the factors, and the Boolean layer is Horn.

## 3. Scope

C1 and C2 decide the commutative version of the specific universality construction. They do not decide whether some other locally finite commutative semigroup has an NP-intermediate BEX under P ≠ NP: any such example must avoid the N₄-pattern (an element γ and a token-like element t with γt ≠ 0, γ² and t² different from γt, and γt having only the two factorisations γ·t, t·γ) in every slice, for example by making all nonzero products have a unique unordered factorisation into equal factors, as in the monogenic tractable example of §1.
