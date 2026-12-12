# Proofs

## 0. Conventions and inputs

For an integer z, ℓ(z) is the length of its signed binary expansion, and ℓ of a tuple is the sum of the lengths of its entries. Tuples are encoded by a fixed self-delimiting code, so the code of y has length Θ(ℓ(y) + m). *Shortlex* orders tuples first by code length, then lexicographically. For a fixed Q, evaluating Q(n, y) takes time polynomial in ℓ(n) + ℓ(y).

Inputs.

- **(NPD) NP = D, with constructive witnesses.** For every NP set Z ⊆ ℤ^r there are G ∈ ℤ[z, w] and a polynomial p with the following properties:
  - z ∈ Z ⟹ some w with ℓ(w) ≤ p(ℓ(z)) satisfies G(z, w) = 0;
  - z ∉ Z ⟹ G(z, w) ≠ 0 for every w;
  - for z ∈ Z, such a w is computable in time polynomial in ℓ(z) from an accepting computation.

  Sources: Yu, Hexagon 2612.00279; the repository's short proof ShortProofNPEqualsD, whose witnesses are built explicitly from the computation; and ParsimoniousDiophantineRepresentationsOfNP, item 3, for the forward witness map in polynomial time. When Z ∈ P, the accepting computation is itself computable, so w is computable in time polynomial in ℓ(z).
- **(Sel)** NPSV_t = FP^{NP ∩ coNP} (Selman 1994; as recalled in Hexagon 2612.00981 §3.3).
- **Over ℤ:** a = b = 0 ⟺ a² + b² = 0.

## 1. Theorem A (upper bound, every Q)

Let σ(n) be the shortlex-least element of Sol_Q(n) when that set is nonempty. If y ∈ Sol_Q(n), then |code σ(n)| ≤ |code y|. Consider

  E_Q = {(n, 1^L, π) : ∃z ∈ Sol_Q(n) with |code z| = L and code z beginning with π}.

E_Q is in NP, because the witness z has length L, which is given in unary.

On input (n, y), proceed as follows.
1. Find the least L ≤ |code y| with (n, 1^L, ε) ∈ E_Q. This takes at most |code y| queries.
2. Extend π one bit at a time, keeping (n, 1^L, π) ∈ E_Q, for L steps.

The output is σ(n), which does not depend on y. Under P = NP each query takes polynomial time, so the whole procedure runs in time polynomial in ℓ(n) + ℓ(y). ∎

The same procedure gives two more results.
- **NPSV_t version.** If NP = coNP, every query lies in NP ∩ coNP. So σ ∈ FP^{NP∩coNP} = NPSV_t by (Sel). This is the upper half of C.
- **Las Vegas version.** If NP ⊆ ZPP, answer each query with a zero-error procedure, repeating it until it answers. The expected total time is polynomial, by linearity of expectation. Truncating at twice the expected time and outputting "?" when time runs out gives a strict-time Las Vegas map with success probability at least 1/2. This is the upper half of D.

## 2. The equation Q\*

Let
- A = {(x, d, T) ∈ ℕ³ : T = 2^{(ℓ(x)+2)^d}};
- W = {x ∈ ℕ : x encodes a satisfiable CNF}.

A ∈ P, measured in its input length, which is at least ℓ(T) = (ℓ(x)+2)^d + 1. W ∈ NP. Apply (NPD) to both:
- G_A(x, d, T, u), where for (x, d, T) ∈ A a solution u_A of length poly(ℓ(x, d, T)) is computable in polynomial time;
- G_W(x, v), with honesty polynomial p.

Define

  Q\*(x, d; t, T, u, v) := (t² − t)² + (t·G_A(x, d, T, u) + (1 − t)·G_W(x, v))².

**Lemma 2.1.** The solutions of Q\*(x, d; ·) = 0 are of two kinds.
- **Anchor type:** t = 1, G_A(x, d, T, u) = 0, v arbitrary. Then (x, d, T) ∈ A, so T = 2^{(ℓ(x)+2)^d} and the solution has length > (ℓ(x)+2)^d.
- **Witness type:** t = 0, G_W(x, v) = 0, T and u arbitrary. Then x ∈ W.

Moreover:
- every (x, d) has the anchor solution s_A = (1, 2^{(ℓ(x)+2)^d}, u_A, 0), computable in time poly((ℓ(x)+2)^d + ℓ(d));
- if x ∈ W, there is a witness solution s_W = (0, 0, 0, v) with ℓ(s_W) ≤ p(ℓ(x)) + 1.

*Proof.* Over ℤ the sum of squares vanishes exactly when t ∈ {0, 1} and the second bracket vanishes. The rest follows from (NPD). ∎

## 3. Theorem B (Q\* canonizable ⟹ P = NP)

Let c be a canonical solution map for Q\* running in time ≤ N^k + k on inputs of length N. Any input ((x, d), s_W) has length at most N_W(ℓ) := ℓ + ℓ(d) + p(ℓ) + 1 + O(1), where ℓ = ℓ(x). Choose d = d(k, p) so large that

  (ℓ + 2)^d > (N_W(ℓ))^k + k for all ℓ ≥ 0.

This is possible because ℓ(d) = O(log d), while the left side is at least 2^d and dominates every fixed polynomial in ℓ once d > k·deg p + k.

**Algorithm for SAT.**
1. On input x, compute s_A for (x, d). This takes polynomial time, since d is a constant.
2. Compute s := c((x, d), s_A).
3. Accept iff t(s) = 0.

**Correctness.**
- If t(s) = 0, then s is a witness-type solution, so x ∈ W.
- If x ∈ W, then s = c((x, d), s_W). Hence ℓ(s) ≤ N_W(ℓ)^k + k < (ℓ + 2)^d. Every anchor-type solution is longer than that, so s is witness-type and t(s) = 0.

So SAT ∈ P, and therefore P = NP. Combined with Theorem A, Q\* has a polynomial-time canonical solution map iff P = NP. ∎

A satisfying assignment can then be found by self-reducibility. Decoding v(s) directly is not needed.

## 4. Theorems C and D (lower halves)

**C.** Let c be an NPSV_t transducer that is a canonical solution map for Q\*. Its running time bounds the output length on every path, so the argument of §3 applies to the unique output s on s_A: for a suitable constant d, t(s) = 0 ⟺ x ∈ W. Two NP machines decide SAT and its complement:
- guess an accepting path of c on s_A and accept iff t(output) = 0;
- guess an accepting path of c on s_A and accept iff t(output) = 1.

Single-valuedness and totality make them correct. So SAT ∈ NP ∩ coNP, hence NP = coNP. ∎

**D.** Let c be a Las Vegas canonical map: strict time bound N^k + k, output either "?" or the canonical value, with probability ≥ 1/2 of the latter. Every non-"?" output on s_W is the canonical value s, so ℓ(s) obeys the same bound as in §3. Run c on s_A until it gives an answer and test t(s). This is a zero-error algorithm with expected polynomial time, so SAT ∈ ZPP, hence NP ⊆ ZPP. Since ZPP ⊆ NP, NP = ZPP. ∎

## 5. Theorem E

**Computable rung.** σ(n) is found by enumerating tuples in shortlex order up to the code length of the given solution. This always halts.

**Σ¹₁ rung.** By the cited Theorem 5.2 of UniversalSigmaOneOneDiophantineEquations, solutions of the universal Witt equation are computably equivalent to infinite chains of a computable relation. Kleene's classical example of a computable tree with paths but no hyperarithmetical path transfers to a solvable instance with no hyperarithmetical solution. A canonical solution map evaluated at that instance would output a solution, so no hyperarithmetical map exists. Kleene's basis theorem (the leftmost path) gives a map recursive in O. We record this only as the top of the ladder. ∎

## 6. Theorem F (index sets)

Use the numbering of the cited Corollary 1.1. There, R_e = L_e is the language of the e-th clocked nondeterministic machine N_e, and n ↦ [n ∈ L_e] is decidable uniformly in e.

**Upper bounds.**
- R_e ∈ P ⟺ ∃j ∀n M_j(n) = N_e(n), with (M_j) the clocked deterministic machines. The matrix is decidable, so Ix_P ∈ Σ⁰₂.
- R_e is NP-complete ⟺ ∃j ∀x [x ∈ SAT ⟺ f_j(x) ∈ L_e], with (f_j) the clocked polynomial-time transducers. So Ix_NPC ∈ Σ⁰₂.

**If P = NP.**
- Every L_e is in P, so Ix_P = ℕ.
- A set in P is NP-complete under ≤ᵖ_m iff it is neither ∅ nor ℕ. So Ix_NPC = {e : L_e ≠ ∅} ∩ {e : L_e ≠ ℕ}, which is Σ⁰₁.
- It is Σ⁰₁-hard. Let K be the halting set, enumerated in stages s ≥ 1, and let L_{g(i)} = {n ≥ 1 : i ∈ K_n}. Each L_{g(i)} is decidable in linear time, uniformly in i, so it has a clocked index g(i).
  - If i ∉ K, then L_{g(i)} = ∅.
  - If i enters K at stage s, then L_{g(i)} = {n ≥ s}. This set is nonempty and misses 0.

  So g(i) ∈ Ix_NPC ⟺ i ∈ K, and Ix_NPC is Σ⁰₁-complete.

**If P ≠ NP.** In both cases we reduce Fin = {i : W_i finite}, which is Σ⁰₂-complete, by delayed diagonalisation (Ladner 1975; Schöning 1982). The standard "look back log n steps" device makes the switching set H_i polynomial-time, uniformly in i. Each L^i is then in NP with a uniform clock, and its index e(i) is computable.

*Ix_P.* Let L^i = SAT ∩ H_i, built in phases. The default state is **off** (L^i empty there). Each time W_i receives a new element while the state is off, switch **on** with the next target j, and stay on until an input is found on which M_j and SAT disagree. Such an input exists among arbitrarily long inputs, because SAT ∉ P. Then switch off.
- If W_i is infinite, every M_j is eventually targeted and defeated, so L^i ∉ P.
- If W_i is finite, there are finitely many on-phases and each one ends, so L^i is finite and L^i ∈ P.

Hence Fin ≤_m Ix_P.

*Ix_NPC.* Now the default state is **on** (L^i = SAT there). Each new element of W_i starts an **off**-phase against the next reduction f_j. The phase lasts until an x is found with SAT(x) ≠ L^i(f_j(x)). Ladner's argument shows the phase ends: otherwise f_j would reduce SAT to a set that agrees with SAT on finitely many lengths and is empty beyond them, which would put SAT in P.
- If W_i is infinite, every f_j is defeated, so L^i is not NP-complete.
- If W_i is finite, L^i is a finite variant of SAT and so NP-complete.

Hence Fin ≤_m Ix_NPC.

**Corollaries.**
- A Σ⁰₂-complete set is not Σ⁰₁. So P = NP ⟺ Ix_NPC is c.e.
- Likewise P = NP ⟺ Ix_P is decidable.

The sections R_e are decidable, which is why the level is Σ⁰₂ rather than Σ⁰₃ (the level for indices of arbitrary machines). ∎

## 7. Corollary G (fixed completion matrix and fixed bilinear system)

Compile Q\* as a straight-line program into the fixed rank-3 partial matrix of the cited Theorem 2(c), and into the fixed B-system of Theorem 2(b). The two parameters x and d go to two marked entries (respectively two right sides).

**Forward direction.** Solutions map to completions whose entries are ± program values or constants. So anchor and witness solutions give completions of polynomially related length. Theorem A transfers directly: shortlex-least completions are computable under P = NP.

**Lower direction.** The proof of §3 needs one more ingredient: a polynomial-time map from an arbitrary completion back to a solution of Q\*. The compilers provide this through a change of frame, by the cited "conversely every B-solution gives a solution of the program after the frame change". Given it:
- an anchor-type completion decodes to an anchor-type solution, so it has length ≥ ((ℓ(x)+2)^d)^{1/r} for the decoder's exponent r;
- choosing d larger by the factor r, the argument of §3 goes through.

We have not checked line by line that the frame change is polynomial-time, so G is CONDITIONAL on that. ∎

## 8. Why the P = UP rung does not transfer (open question 1)

The class-size-two theorem of Hexagon 2612.00981 needs instances with at most two solutions **in total**. In Q\*, the free coordinates (v on the anchor side; T and u on the witness side) already give infinitely many solutions. The selector t can remove these, by squaring free variables to zero, but the representations G_A and G_W still have unboundedly many solutions outside the honesty box. A globally single-fold honest representation of a UP relation would close the gap. Single-fold representations of all c.e. sets are a standing open problem.
