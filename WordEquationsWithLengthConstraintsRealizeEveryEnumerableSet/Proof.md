# Proofs

Status: informal, not independently audited. Numbering of the cited paper: S. Gambhir, arXiv 2612.13897 (LLNCS, one shared counter): Theorem 1 (EPAD with a scale predicate), Lemmas 2–3 (Section 4, returns in a Nielsen graph), Theorem 4 (EPAD with scale to word constraints), Theorem 5 (undecidability), Corollary 6 (one word equation).

## 0. Setting and the cited facts

Σ = {0, 1}. A *word system* is a finite conjunction of word equations L = R and length equalities |P| = |Q|, where L, R, P, Q are words over Σ ∪ 𝒳 and variables range over Σ* (the empty word allowed). For a system Φ and distinguished variables X_1, …, X_k write

  Len_Φ(X_1, …, X_k) = {(|ρ(X_1)|, …, |ρ(X_k)|) : ρ a solution of Φ} ⊆ ℕ^k.

EPADS_U denotes positive conjunctive existential formulas over (ℕ; 0, 1, +, ≤, |, Scale_U), where Scale_U(g, n) holds iff g > 0 and n = gu for some u ∈ U.

**(G1) Gambhir, Theorem 1 and its proof.** Let U ⊆ ℕ_{>0} be unbounded with v ≥ 2u whenever u < v in U. Given P_+, P_− ∈ ℕ[x_1, …, x_r], the construction of Section 3 produces a positive conjunctive EPADS_U formula Ψ(x_1, …, x_r, w̄) (w̄ the auxiliary variables: evaluation results, B, D, H and the p_y) such that:
 (i) if ν is a solution of Ψ, then (ν(x_1), …, ν(x_r)) solves P_+ = P_− (the proof recovers every multiplication and the output equality r_+ = r_−);
 (ii) if ā ∈ ℕ^r solves P_+ = P_−, then Ψ(ā, w̄) has a solution (choose B ∈ U above all values of the evaluation, D = B(B + 1), H = DB, p_y = Dy).
So ∃w̄ Ψ(x̄, w̄) defines exactly the zero set of P_+ − P_− in ℕ^r. The paper states the sentence version; (i) and (ii) are the two directions of its proof, read with x̄ free.

**(G2) Gambhir, Theorem 4 with Theorem 5's scale.** For the set U = {K·S(M^j t) : j ∈ ℕ} of Section 4 (unbounded, doubling), there is a word system defining Scale_U on lengths. With it, every positive conjunctive EPADS_U formula Ψ(y_1, …, y_s) with positive divisors is translated into a word system Φ_Ψ with one word variable Y_i per arithmetic variable y_i, such that: every solution ρ of Φ_Ψ gives a solution y_i ↦ |ρ(Y_i)| of Ψ; and every solution ν of Ψ extends, with Y_i ↦ 0^{ν(y_i)}, to a solution of Φ_Ψ (the proof of Theorem 4 constructs the auxiliary witnesses atom by atom). The positive-divisor guards are part of (G1)'s output.

**(G3) Gambhir, proof of Corollary 6.** For a word system with word equations L_1 = R_1, …, L_m = R_m (m ≥ 1), replacing them by the single equation L_1⋯L_m = R_1⋯R_m together with |L_i| = |R_i| (1 ≤ i ≤ m) gives a system with the same variables and the same solutions.

**(DPRM).** Every c.e. S ⊆ ℕ^k is {ā : ∃ȳ ∈ ℕ^m P(ā, ȳ) = 0} for some P ∈ ℤ[x̄, ȳ].

## 1. Theorem 1 (DPRM for strings)

**Theorem 1.** For S ⊆ ℕ^k the following are equivalent:
 (a) S is computably enumerable;
 (b) S = Len_Φ(X_1, …, X_k) for some word system Φ;
 (c) the same, with Φ containing exactly one word equation.
The passage from a Diophantine definition of S to Φ is computable.

*Proof.* (a) ⇒ (b). Take P from (DPRM) and split P = P_+ − P_− by the signs of the coefficients, with P_± ∈ ℕ[x̄, ȳ]. Apply (G1) with variables (x̄, ȳ): ∃w̄ Ψ(x̄, ȳ, w̄) defines {(ā, b̄) : P(ā, b̄) = 0}. Apply (G2) to Ψ, giving Φ with word variables X_i for x_i, Y_j for y_j and further variables for w̄ and for the gadgets. If ā ∈ S, choose b̄ with P(ā, b̄) = 0, extend to a solution ν of Ψ by (G1)(ii), and then to a solution ρ of Φ with ρ(X_i) = 0^{a_i} by (G2); so ā ∈ Len_Φ. Conversely, a solution ρ of Φ gives a solution of Ψ with x_i = |ρ(X_i)| (G2), hence a zero of P by (G1)(i), so (|ρ(X_i)|)_i ∈ S.
(b) ⇒ (c). (G3) does not change the solution set, so Len is unchanged. If Φ has no word equation, add the trivial equation X_1 = X_1.
(c) ⇒ (a). Enumerate all assignments of binary words to the finitely many variables and output the length tuples of those that satisfy Φ. ∎

## 2. Theorem 2 (one fixed equation)

**Theorem 2.** There are a word equation E(X, Z̄) and a finite set C of length equalities such that the set {n ∈ ℕ : E ∧ C ∧ |X| = |0^n| is solvable} is Σ⁰₁-complete. For every c.e. S ⊆ ℕ the same holds with "Σ⁰₁-complete" replaced by "equal to S".

*Proof.* Apply Theorem 1(c) with k = 1 to S; write the resulting system as E ∧ C. Then E ∧ C ∧ |X| = |0^n| is solvable iff n ∈ Len_{E∧C}(X) = S. The map n ↦ (E, C ∪ {|X| = |0^n|}) is computable, and for S the halting set this is a many-one reduction from a Σ⁰₁-complete set; the set is Σ⁰₁ by Theorem 1(c) ⇒ (a). ∎

## 3. Corollary 3 (length abstractions)

For a word equation E in variables X_1, …, X_m let Λ_E = Len_E(X_1, …, X_m) ⊆ ℕ^m.

**Corollary 3.** For E, C as in Theorem 2 with X = X_1, there is an affine subspace H ⊆ ℚ^m defined over ℤ such that π_1(Λ_E ∩ H) is Σ⁰₁-complete. Hence the existential theory of (ℕ; 0, 1, +, Λ_E) is undecidable; Λ_E is not definable in any expansion of (ℕ, +) with decidable theory, and not existentially definable in any expansion with decidable existential theory.

*Proof.* A length equality |P| = |Q| is the affine equation Σ_j (occ_P(X_j) − occ_Q(X_j)) ℓ_j = (#letters of Q) − (#letters of P) in the length vector ℓ. Let H be the solution space of the equations from C. Then n ∈ π_1(Λ_E ∩ H) iff E ∧ C ∧ |X_1| = n is solvable. This set is defined by the existential formula ∃ℓ_2 … ℓ_m (Λ_E(n, ℓ_2, …) ∧ H(n, ℓ_2, …)) over (ℕ, +, Λ_E), so that existential theory computes a Σ⁰₁-complete set. A definition of Λ_E in an expansion 𝒩 of (ℕ, +) would turn this into a uniform family of 𝒩-sentences (existential, if the definition is existential), contradicting decidability. ∎

Lin and Majumdar (as cited in 2612.13897) exhibit a quadratic word equation whose length abstraction is not Presburger-definable; Corollary 3 shows that in general it can be as complicated as a c.e. relation can be.

## 4. Theorem 4 (free groups with positivity)

Let F = F(a, b) and φ : F → ℤ the homomorphism with φ(a) = φ(b) = 1. An instance of **EQ⁺_φ(F)** is a finite system of equations in F with constants, together with linear equations Σ_i c_i φ(V_i) = d (V_i words in variables and constants, c_i, d ∈ ℤ), and the constraint that every variable takes values in the positive monoid F⁺ = {a, b}* ⊂ F (words without inverse letters).

**Theorem 4.** EQ⁺_φ(F) is undecidable.

*Proof.* Translate a binary word system Φ by 0 ↦ a, 1 ↦ b, keep the word equations, constrain every variable to F⁺, and replace |P| = |Q| by φ(P) = φ(Q).
Facts: (1) the free monoid {a, b}* embeds in F as F⁺, and a product of positive reduced words is the concatenation, which is again reduced; so for positive values, a word equation holds in F iff it holds in {a, b}*. (2) For a positive word w, φ(w) = |w|. Hence solutions of the translated instance are exactly the solutions of Φ, and Theorem 5 of 2612.13897 gives undecidability. ∎

*Remarks.* Without the φ-equations, the positivity constraint is a rational constraint and equations with rational constraints in free groups are decidable (Diekert–Gutiérrez–Hagenah). Without positivity and with φ replaced by the full abelianisation (two independent exponent sums), undecidability is due to Ciobanu–Garreta (arXiv 2204.13946). Without positivity and with one functional φ, the problem is the open rank-one cell (Theorem 6).

## 5. Theorem 5 (trace monoids)

Let M = M(Γ, I) be a trace monoid (free partially commutative monoid) on a finite alphabet Γ with independence relation I, and a, b ∈ Γ with (a, b) ∉ I. Let ψ(x) = |x|_a + |x|_b, a monoid homomorphism M → ℕ.

**Theorem 5.** Solvability of systems of equations in M with constants together with linear equations among ψ-values is undecidable. If ψ is replaced by the Parikh map M → ℕ^Γ, undecidability follows from the theorem of Büchi and Senger on word equations with letter-count constraints.

*Proof.* Let π : M → {a, b}* erase all letters other than a, b. It is well defined: trace equivalence is generated by swapping adjacent independent letters, and such a swap never exchanges a and b, so it does not change the erased word. It is a monoid homomorphism, it is the identity on traces over {a, b} (which form a free monoid, since no commutation applies between a and b), and ψ = |·| ∘ π.
Given a binary word system Φ, rename 0 ↦ a, 1 ↦ b, keep the equations, and replace |P| = |Q| by ψ(P) = ψ(Q). A solution in {a, b}* is a solution in M. Conversely, if ρ solves the translated system in M, then π ∘ ρ solves it in {a, b}*: π commutes with substitution and fixes the constants, so equations are preserved, and ψ(P) = |π(P)|. So the two problems have the same answer and Theorem 5 of 2612.13897 applies.
For the Parikh version the same retraction π preserves equations and the a- and b-coordinates of the Parikh vectors, so an instance of Büchi–Senger's problem over {a, b}* has a solution iff its translation to M has one. ∎

*Remark.* Ciobanu and Garreta (arXiv 2204.13946, Section on conclusions, Problem 1) ask whether the Diophantine problem with abelianisation constraints is decidable for partially commutative monoids. The retraction argument above answers it negatively for every trace monoid that is not commutative. We may be missing an intended restriction of their question; we flag the overlap rather than claim it.

## 6. Theorem 6 (criterion for the rank-one group cell)

Let G be a group with constants given, and φ : G → ℤ a homomorphism. **EQ_φ(G)**: systems of equations in G with constants together with linear equations among φ-values of words. A set P ⊆ G is *existentially definable* if P = {g : ∃h̄ Σ(g, h̄)} for an instance Σ of EQ_φ(G) with one distinguished variable.

**Theorem 6.** Suppose u, v ∈ G generate a free monoid {u, v}* of rank 2, φ(u) = φ(v) = c ≠ 0, and {u, v}* is existentially definable. Then EQ_φ(G) is undecidable.

*Proof.* Translate a binary word system Φ by 0 ↦ u, 1 ↦ v, constrain every variable to {u, v}* using the definition (with fresh auxiliary variables per use), keep equations, and replace |P| = |Q| by φ(P) = φ(Q). The map {0, 1}* → {u, v}* is a monoid isomorphism, so word equations correspond; and φ(w) = c·|w| for w ∈ {u, v}*, so φ(P) = φ(Q) iff |P| = |Q| (c ≠ 0). Apply Theorem 5 of 2612.13897. ∎

Candidates: G = F(a, b), u = a, v = b (Theorem 4 with the constraint made existential); G = BS(1, 2) = ⟨a, t | t a t^{−1} = a²⟩ with φ(t) = 1, φ(a) = 0, u = t, v = at (that {t, at}* is free of rank 2 should be checked; we have not written the argument); G = B₃ with φ the exponent sum, u = σ₁², v = σ₂². In each case the missing step is the existential definability of the monoid. For the free group this is exactly the rank-one cell left open in CliffordGluingCreatesBilinearHardness.
