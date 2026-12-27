# One-variable word equations are in logspace; letter-count constraints are undecidable with ten variables; the tensor ladder over global function fields

Status: Informal, for review.

## Summary

This note settles or sharpens four open entries in earlier packages of this collection on decidability thresholds. (1) A *stabilisation lemma* for one-variable word equations: for each candidate shape A^j A′ of a solution, whether it is a solution does not depend on j once j passes an explicit quadratic threshold. Consequences: every solvable one-variable equation of length n has a solution of length at most 3n³ + 5n; one-variable word equations, and finite systems of them, are decidable in deterministic logarithmic space; with one DFA constraint on the variable the problem stays in L, and with one NFA constraint it is in NL. This answers the question "is the one-variable case in L?" and lowers P to L in an earlier regular-constraint theorem. (2) Word equations with linear letter-count constraints are undecidable already with **ten** variables over a fixed alphabet. Before this the bound was 2μ, with μ the number of multiplications in a universal polynomial. The new idea is to keep all intermediate monomial values in the letter counts of a single free variable. The bound is ν + 1, where ν is the number of unknowns of a universal Diophantine equation over N, and ν ≤ 9 by Matiyasevich and Jones. The same construction gives undecidability of free-group equations with exponent-sum constraints with ten variables. (3) An obstruction: two-variable gadgets of the commuting type express only linear systems over Z[j] with a single scalar j, so they cannot by themselves lower the threshold to 2. (4) For every global function field K and every n ≥ 1, the tensor-prenex questions of level n over K are Σ⁰_n-complete. This settles the F_q(t) part of an open question on the tensor ladder.

## Results

| # | Result | Status |
|---|--------|--------|
| 1 | Stabilisation lemma: for a one-variable equation and fixed (p, q), [p^E q is a solution] is constant for E ≥ E₀ = ⌈M/\|p\|⌉ + 2, M ≤ 3n² | PROVED |
| 1a | Every solvable one-variable equation of length n has a solution of length ≤ 3n³ + 5n | PROVED (self-contained; sharper structure results are known) |
| 1b | One-variable word equations, and finite systems of them, are in L | PROVED |
| 1c | One variable plus one DFA constraint: in L. One variable plus one NFA constraint: in NL | PROVED |
| 2 | Word equations with linear letter-count constraints, 10 variables, fixed alphabet: undecidable (Σ⁰₁-complete). In general the bound is ν_N + 1 | PROVED MODULO Matiyasevich–Jones (9-unknown universal equation over N) |
| 2a | Free-group equations with linear exponent-sum constraints, 10 variables: undecidable | PROVED MODULO the same |
| 3 | Commuting-type gadgets in two variables express only "∃j: A(j)y = b(j), y ≥ 0", entries in Z + Zj | PROVED (an obstruction; decidability of that fragment is OPEN) |
| 4 | Global function field K, every n ≥ 1: tensor-prenex level n over K is Σ⁰_n-complete | PROVED MODULO Goel Thm A, Demeyer, and the tensor-ladder translation |

---

## 1. One-variable word equations

Conventions. Σ is the alphabet and x the variable. The equation is U = V with U, V ∈ (Σ ∪ {x})*, n = |U| + |V|. A solution is a word w with h_w(U) = h_w(V), where h_w fixes Σ and sends x to w. Empty w is allowed.

### 1.1 Normal form

Let P be the longest common prefix of U and V as words over Σ ∪ {x}. Cancelling it does not change the solution set, since h_w is a morphism and the free monoid is cancellative. Write U = P U₁ and V = P V₁.

- If U₁ = V₁ = ε, every w is a solution.
- If U₁ and V₁ both begin with letters of Σ, these letters differ and there is no solution.
- If one of them is ε, the other must be sent to ε. This happens iff it lies in x*, and then the only solution is w = ε.
- Otherwise, up to symmetry, U₁ = A R with A ∈ Σ⁺ maximal and R empty or beginning with x, and V₁ begins with x.

**Lemma 1.1.** In the last case every solution has the form w = A^j A′ with j ≥ 0 and A′ a proper prefix of A.

*Proof.* w is a prefix of h_w(U₁) = A h_w(R). If |w| ≤ |A|, then w is a prefix of A, which is the case j = 0 (or j = 1, A′ = ε, if w = A). If |w| > |A|, then R ≠ ε, because |h_w(V₁)| ≥ |w| > |A| forces h_w(R) ≠ ε. So R = x R₂ and A w h_w(R₂) = w h_w(V₂), where V₁ = x V₂. Comparing prefixes of length |w| gives w[i + |A|] = w[i] whenever i + |A| < |w|. So w has period |A| and begins with A, hence w = A^j A′. ∎

Let p be the primitive root of A, so A = p^m. Every A^j A′ equals p^E q with E = mj + r, 0 ≤ r < m, and q a proper prefix of p. So it suffices to study w_E := p^E q with q fixed.

Let a = |U|_x and b = |V|_x. If a ≠ b, then |h_w(U)| = |h_w(V)| forces (a − b)|w| = |V|_Σ − |U|_Σ. So |w| ≤ n, and there is at most one candidate length. Assume from now on that a = b ≥ 1. Then |h_w(U)| = |h_w(V)| for every w.

### 1.2 The stabilisation lemma

Write p = q s, with s ≠ ε because q is a proper prefix, and P := s q. P is a conjugate of the primitive word p, so it is primitive. Then w_E = p^E q = q (s q)^E = q P^E. Let U = c₀ x c₁ x ⋯ x c_a with c_i ∈ Σ*, and similarly V = c′₀ x ⋯ x c′_a. Then

  h(U) = u₀ P^E u₁ P^E ⋯ P^E u_a,  u_i = c_i q (i < a), u_a = c_a,

and h(V) has the same form with u′_i. Put M := Σ|u_i| + Σ|u′_i| ≤ n + 2a|q| ≤ n + 2n² ≤ 3n². Write U_i := |u₀| + ⋯ + |u_i| and U_{−1} := 0, and define U′_i in the same way. Since total lengths agree, U_a = U′_a.

**Lemma 1.2 (stabilisation).** Let W(E) = u₀ P^E u₁ ⋯ P^E u_a and W′(E) = u′₀ P^E ⋯ P^E u′_a, with P primitive and the same number a of P-blocks on both sides. If E|P| ≥ M + 2|P|, then whether W(E) = W′(E) does not depend on E.

*Proof.* Let L := |P|. In W(E) the word u_i occupies [iEL + U_{i−1}, iEL + U_i). The P-block after u_i occupies [iEL + U_i, (i+1)EL + U_i). The same holds in W′(E) with primes. Put m_i = min(U_{i−1}, U′_{i−1}) and M_i = max(U_i, U′_i). Define window i to be I_i = [iEL + m_i − L, iEL + M_i + L), intersected with [0, N), where N is the common length.

*Window contents do not depend on E.* Take i ≥ 1 and look at the left side inside I_i. Positions before iEL + U_{i−1} belong to the P-block preceding u_i. That block starts at (i−1)EL + U_{i−1} ≤ iEL + m_i − L, because EL ≥ M + L. So these positions carry the suffix of P^E of length U_{i−1} − m_i + L. Then comes u_i. Then come positions in the following block, the prefix of P^E of length M_i − U_i + L ≤ EL. Suffixes and prefixes of P^E of length ≤ EL do not depend on E. So the content of window i on each side, shifted by −iEL, is a fixed word. For i = 0 the window starts at 0 with u₀. For i = a it ends at N, because M_a = U_a = U′_a.

*Gaps are forced by the windows.* The region between I_i and I_{i+1} is G_i = [iEL + M_i + L, (i+1)EL + m_{i+1} − L). Since m_{i+1} ≤ U_i, U′_i ≤ M_i, both sides are inside their i-th following P-block on G_i. They are also inside it on the last L positions of I_i. On their common domain both blocks are factors of the periodic word P^ℤ, at shifts s and s′. If they agree on L consecutive positions, the length-L factors of P^ℤ at those positions coincide. A primitive word has |P| distinct conjugates, so s ≡ s′ (mod L), and the two sides agree on all of G_i. EL ≥ M + 2L guarantees that consecutive windows do not overlap, so the windows and gaps cover [0, N).

Hence W(E) = W′(E) holds iff each of the a + 1 windows agrees, and these conditions do not depend on E. ∎

**Theorem 1a.** A solvable one-variable equation of length n has a solution of length at most 3n³ + 5n.

*Proof.* If x does not occur, or the normal form is degenerate, there is a solution of length ≤ n or none, and w = ε covers the trivial case. If a ≠ b, every solution has length ≤ n. Otherwise every solution is p^E q with p, q as above. Fix q. By Lemma 1.2, the truth value for E ≥ E₀ := ⌈M/|p|⌉ + 2 equals the truth value at the least E ≥ E₀ with E ≡ r (mod m). That E is < E₀ + m. So if some p^E q is a solution, one with E < E₀ + m ≤ 3n² + 2 + n is one too. Its length is at most (E₀ + m)|p| + |q| ≤ (3n² + 3)|p| + m|p| + |p| ≤ 3n³ + 5n, using |p| ≤ m|p| = |A| ≤ n. ∎

Remark. Much sharper statements are known. The solution set is a finite set together with at most one family (pq)^i p (Eyono Obono, Goralčík and Maksimenko 1994). Dąbrowski and Plandowski give an O(n + #_x log n) algorithm, and Jeż (2016) gives a linear-time one. A finite solution set has O(log #_x) elements (Saarela, ICALP 2018). The point of Lemma 1.2 is that it is elementary and position-local, which is what a logspace machine needs.

**Theorem 1b.** One-variable word equations are decidable in deterministic logarithmic space. So are finite systems of them.

*Proof.* The machine computes the cancelled prefix length, the block A and its length, and the primitive-root length |p| (the least d dividing |A| with A[i] = A[i + d] for all i). Each of these needs a constant number of O(log n)-bit counters. For the case a ≠ b it computes the unique candidate length ℓ. It enumerates the candidates w = A^j A′ with j ≤ 3n² + n + 3 and |A′| < |A|, each named by O(log n) bits. For each candidate it checks h(U) = h(V) position by position. Position t of h(U) is found by scanning U and accumulating lengths. Inside an occurrence of x at offset o, the symbol is A[o mod |A|], because w is a prefix of A^ω. All counters are polynomially bounded. Correctness follows from Lemma 1.1 and Theorem 1a. For a system, apply Lemma 1.1 to the first non-trivial equation (a trivial equation imposes nothing). Every common solution then has the form A^j A′. Lemma 1.2 holds for each equation with its own E₀, so it holds for all of them beyond the maximum. Check candidates up to that maximum plus m. ∎

**Theorem 1c.** With one constraint w ∈ L(D) for a DFA D with s states, the one-variable problem is in L. With an NFA it is in NL.

*Proof.* Consider the non-degenerate case with a = b. On each residue class E ≡ r (mod m) the equation is satisfied either for all E ≥ E₀ or for none. The DFA state after reading p^E q is δ(δ(q₀, p^E), q). The sequence δ(q₀, p^E) is eventually periodic with preperiod plus period at most s. So whether p^E q ∈ L(D) for E in a residue class beyond E₀ is decided by the values E < E₀ + m·s + m. The logspace machine checks all E below that bound, both conditions, for each q, simulating D with a state counter of log s bits. The cases a ≠ b and degenerate ones have at most one candidate length or w = ε. For an NFA, guess a run of the NFA along p^E q, with E counted up to the bound E₀ + m·2^s + m. Equivalently, guess E and a run on the fly with a counter of O(s + log n) bits. That is NL in the input size, because the NFA's description has size ≥ s. ∎

This lowers part (b) of the earlier regular-constraint theorem (one variable, one DFA: P) to L. Kozen's PSPACE-hardness of DFA intersection shows that several automata on the one variable cannot be handled. The k = 2 PSPACE-completeness proved there is unaffected.

---

## 2. Letter-count constraints: ten variables suffice for undecidability

A *letter-count constraint* is a linear equation with integer coefficients among the numbers |Z|_c (Z a variable, c a letter).

**Lemma 2.1.** Let Y ∈ Σ* with |Y|_b = 0 for a letter b. Then X Y b = Y b X iff X = (Y b)^j for some j ≥ 0.

*Proof.* Y b contains exactly one b, so it is not a proper power, that is, it is primitive. Two words commute iff they are powers of a common word (Lyndon–Schützenberger). The only words of which a primitive word is a power are the word itself, so X ∈ (Yb)*. The converse is clear. ∎

So |X|_c = j·|Y|_c for c ≠ b, and |X|_b = j. One extra variable contributes one scalar j, and j multiplies *every* letter count of Y at once. The point is that one free variable Y holds unboundedly many independent numbers, one per letter.

**Theorem 2.** Let P(t, x₁, …, x_ν) ∈ Z[t, x] be such that S = {t ∈ N : ∃x ∈ N^ν P(t, x) = 0} is not recursive. Then the following problem is undecidable, uniformly over a fixed alphabet of size depending only on P: given a word equation in the ν + 1 variables Y, X₁, …, X_ν together with linear letter-count equations, decide whether it has a solution. With Matiyasevich's universal equation in 9 unknowns over N (published by Jones, J. Symbolic Logic 47, 1982), this gives undecidability with **10 variables**. Since solutions can be enumerated, the problem is Σ⁰₁-complete.

*Proof.* Write P(t, x) = Σ_{α ∈ Λ} c_α(t) x^α, with Λ ⊂ N^ν finite and c_α ∈ Z[t]. Λ and the c_α depend only on P. Choose a finite set T ⊂ N^ν that contains 0 and Λ and is closed under predecessors along fixed chains: each β ∈ T ∖ {0} has a designated parent β′ = β − e_{s(β)} ∈ T. Taking the union of one coordinate-by-coordinate chain from 0 to each α works. The alphabet is {a_β : β ∈ T} ∪ {b₁, …, b_ν}, plus two further letters for combining equations. Given t, output:

- equations X_s Y b_s = Y b_s X_s for s = 1, …, ν;
- constraints |Y|_{b_s} = 0 for all s, and |Y|_{a_0} = 1;
- for each β ∈ T ∖ {0}: |Y|_{a_β} = |X_{s(β)}|_{a_{β′}};
- Σ_{α ∈ Λ} c_α(t) |Y|_{a_α} = 0, with the integers c_α(t) written in binary.

The ν equations are combined into a single equation in the same variables by the classical two-letter construction (Hmelevskii; see Karhumäki, Mignosi and Plandowski, J. ACM 2000).

(⇒) Take a solution. By Lemma 2.1, X_s = (Y b_s)^{j_s} with j_s ∈ N, so |X_s|_{a_γ} = j_s |Y|_{a_γ}. Induction along parents gives |Y|_{a_β} = j^β (the monomial) for every β ∈ T, since |Y|_{a_0} = 1 = j^0. The last constraint reads P(t, j) = 0, so t ∈ S.

(⇐) Given x ∈ N^ν with P(t, x) = 0, put Y = Π_{β ∈ T} a_β^{x^β} in any order and X_s = (Y b_s)^{x_s}. All constraints hold.

The variable count is ν + 1, independent of t. The alphabet size is |T| + ν + 2, independent of t. ∎

**Corollary 2a (free groups).** The same holds for equations in a free group F(Σ) with linear constraints on the exponent sums σ_c(Z) (the abelianisation). The bound is again 10 variables, using constraints j_s ≥ 0 if they are needed, or 12 variables without inequalities, using Sun's universal equation in 11 unknowns over Z (Sci. China Math. 2021).

*Proof.* If σ_{b_s}(Y) = 0, then σ_{b_s}(Y b_s) = 1, so Y b_s ≠ 1. In a free group the centraliser of a nontrivial element is the cyclic group generated by its root ρ, where Y b_s = ρ^e. Applying σ_{b_s} gives e·σ_{b_s}(ρ) = 1, so e = ±1 and the centraliser is ⟨Y b_s⟩. Hence X_s = (Y b_s)^{j_s} with j_s ∈ Z, and σ_c(X_s) = j_s σ_c(Y) because σ is a homomorphism. With j_s ≥ 0 imposed as linear inequalities, the proof of Theorem 2 goes through verbatim. Alternatively, use a universal equation over Z, where the j_s and the σ_c(Y) range over Z. ∎

Effect on the earlier threshold table. In the row "letter counts (≥ 2 independent)", undecidability at k ≥ k₀ now holds with k₀ ≤ 10. Polynomial time at k = 1 is the earlier Theorem 1. **The exact threshold lies in {2, …, 10}.** Any reduction of the unknown count ν of a universal Diophantine equation over N lowers the upper end by the same amount.

### 3. Why commuting gadgets in two variables do not obviously suffice (obstruction)

With two variables the natural gadgets are X Y b = Y b X with Y free, which gives (y, j·y, j), and X Y = Y X, which gives X = ρ^i and Y = ρ^ℓ. In the second case the letter counts are (i·r, ℓ·r) with r = Parikh(ρ), and if some count of ρ is pinned to 1 this reduces to the first. In both cases every expressible relation has the form

  ∃ j ∈ N ∃ y ∈ N^M : A(j) y = c(j), with entries of A(j) and c(j) in Z + Z j.

This is the existential theory of (N, +, z ↦ j z) with one existentially quantified scalar j. Theorem 2 needs ν ≥ 2 independent scalars because a universal equation needs products of independent unknowns. Whether this one-scalar fragment is decidable is OPEN. A decision procedure for it would be a first step towards decidability at k = 2. An undecidability proof for it would settle the threshold at 2 for systems built from these gadgets. Two-variable equations with constants have richer solution sets than these two gadgets, so this obstruction covers the method, not the problem.

---

## 4. The tensor ladder over global function fields

The earlier entry *TensorLadderRealisesTheArithmeticalAndAnalyticHierarchy* proves (its Theorem A) that for every field K and every n ≥ 1, the tensor-prenex sentences of level n over K and the prenex Σ_n-sentences of the field K translate into each other by computable maps that do not depend on K. Its open question 3 asks whether the higher levels over F_q(t) are Σ⁰_n-complete.

**Theorem 4.** Let K be a global function field of characteristic p with constant field F_q. For every n ≥ 1 the set of true parameter-free prenex Σ_n-sentences of K is Σ⁰_n-complete. Hence tensor-prenex truth of level n over K is Σ⁰_n-complete, and dually Π⁰_n-complete for the Π form.

This is also Theorem 7 of the earlier entry *PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM*, proved there by a different route. We give a short direct proof.

*Proof.* Upper bound: K has a computable presentation with decidable equality, so a Σ_n-sentence over K is a Σ⁰_n statement.

Lower bound. By Goel's Theorem A (hexagon:2612.04094) there is a parameter-free existential formula φ(z, u), namely φ_{p,g} with g the genus of K, such that for every u ∈ K ∖ F_q the set {z : K ⊨ φ(z, u)} is exactly F_p[u]. Such u are transcendental over F_p, so T ↦ u is an isomorphism F_p[T] ≅ F_p[u]. Code n ∈ N as T^n. The sets D = {T^n}, Add = {(T^a, T^b, T^{a+b})} and Mul = {(T^a, T^b, T^{ab})}, together with F_p[T] ∖ D, D³ ∖ Add and D³ ∖ Mul, are decidable. By Demeyer (Invent. Math. 170, 2007) each is Diophantine over F_p[T] with coefficients in Z[T]. Relativise each definition ∃z̄ E(x̄, z̄, T) = 0 to the existential K-formula ∃z̄ (⋀ φ(z_i, u) ∧ E(x̄, z̄, u) = 0). This defines the corresponding set inside F_p[u], uniformly in u.

Given a prenex arithmetic Σ_n-sentence θ with matrix in negation normal form, translate it as follows:

- ∃x becomes ∃x (D_u(x) ∧ …), where D_u is existential;
- ∀x becomes ∀x (¬D_u(x) ∨ …), where ¬D_u is universal;
- if the innermost block is ∃, each literal becomes the existential definition of its relation or of its complement;
- if the innermost block is ∀, each literal becomes the negation of the existential definition of the opposite relation.

These equivalences are used only for arguments in D_u. Positive Boolean combinations of existential (or universal) formulas stay existential (or universal), so every added quantifier merges into an adjacent block of the same kind. Finally put ∃u (u^q ≠ u ∧ …) in front, merged into the first ∃ block. For the Π form use ∀u (u^q = u ∨ …) instead. The result is a parameter-free prenex Σ_n K-sentence Θ, and Θ holds in K iff θ holds in N. Truth of prenex Σ_n arithmetic sentences is Σ⁰_n-complete, and the tensor statement follows from Theorem A of the tensor-ladder entry. ∎

Still open: level 1 over C(t) (the existential theory of C(t) is open); the Rice-type transfer (part B of the tensor-ladder entry) over K, where parameter-free Diophantine sets are the End-stable c.e. sets (Goel, Theorem C), so index sets must be restricted to End-stable properties; and F_q((t)).

---

## Earlier open questions settled or changed (by package)

- *WordEquationParameterisedLandscape*, open question 3, third part ("Is the one-variable case in L?"): **yes** (Theorem 1b). NL-hardness at some fixed k, and L for fixed k ≥ 2, remain open.
- *FixedVariableWordEquationConsequences*, Theorem G(b) (k = 1 with one DFA: P): **lowered to L**, and NFA in NL (Theorem 1c).
- *WordEquationConstraintThresholds*, question Q2 (least k at which letter counts become undecidable): **narrowed to {2, …, 10}** (Theorem 2). The k = 2 method is limited by the one-scalar fragment (Section 3).
- *FixedVariableEquationsBeyondFreeMonoids*: free-group equations become undecidable with 10 variables once exponent-sum constraints are added (Corollary 2a). This complements its power-constraint Theorem 4.1, which needs Z².
- *TensorLadderRealisesTheArithmeticalAndAnalyticHierarchy*, open question 3, F_q(t) part: **settled**, Σ⁰_n-complete at every level, for every global function field (Theorem 4, combined with Theorem 7 of *PointlessCurveRingsAndUniformityLimitsOfFunctionFieldDPRM*).

## Remaining open questions

1. Is the exact letter-count threshold 2? Is the one-scalar theory ∃j ∃y ≥ 0: A(j)y = c(j), with entries in Z + Zj, decidable?
2. Length constraints only (no letter counts), at fixed k: can an equation with few variables force one exponent onto two powers whose bases have independent lengths (question Q1 of the thresholds entry)?
3. Are two-variable word equations in L? Is Word Equation NL-hard for some fixed k?
4. A universal Diophantine equation over N with fewer than 9 unknowns would lower Theorem 2's bound directly. It suffices to have a representation in which all but r unknowns occur linearly with coefficients polynomial in the r others. The bound would then be r + 1.
5. Rice-type transfer for rank charts over global function fields.

## Credits

- A. Kumabe and Y. Uezato, word equations in XP, hexagon:2612.03778 (context for the fixed-k thresholds).
- R. C. Lyndon and M.-P. Schützenberger (1962), commuting words.
- S. Eyono Obono, P. Goralčík and M. Maksimenko (1994); R. Dąbrowski and W. Plandowski (Algorithmica 2011); A. Jeż (Algorithmica 2016); A. Saarela (ICALP 2018), one-variable equations.
- D. Kozen (1977), DFA intersection.
- J. R. Büchi and S. Senger, letter-count undecidability (the (a^x b)^y idea). J. D. Day, V. Ganesh, P. He, F. Manea and D. Nowotka, arXiv:1802.00523 (unbounded-variable letter-count results; no fixed-variable bound there).
- Yu. Matiyasevich; J. P. Jones, "Universal Diophantine equation", J. Symbolic Logic 47 (1982), 9 unknowns over N; Z.-W. Sun, Sci. China Math. 64 (2021), 11 unknowns over Z.
- Yu. I. Hmelevskii; J. Karhumäki, F. Mignosi and W. Plandowski (J. ACM 2000), systems to single equations.
- D. Goel, hexagon:2612.04094 (Theorems A and C); J. Demeyer, Invent. Math. 170 (2007).
- D. Ganz, Hexagon 2612.03193, via the tensor-ladder entry.

Authored by AI; not verified by humans.
