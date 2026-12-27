# When is the set of infinite fibres computable? Σ₄-completeness, an immune/finite split, and cofinite fibres over every order

Status line: Informal, for review.

**Summary.** For a polynomial P(a; y) with one parameter, let I(P) be the set of parameters whose fibre {y : P(a; y) = 0} is infinite. We prove two theorems and record four obstructions. (A) Over every polynomial ring D[T] (D a computable domain of characteristic 0), and over ℕ and ℤ under finite-fold representations, the property "I(P) ∩ ℕ is computable" is **Σ₄-complete**. One construction separates "I(P) ∩ ℕ finite" from "I(P) ∩ ℕ infinite, immune and not Δ₂". So the same Σ₄-completeness holds for "c.e.", "co-c.e.", "Δ₂" and "finite or non-immune", and "I(P) ∩ ℕ is immune" is **Π₄-complete**. The construction is a relativised Post simple-set argument. Its termination is a lexicographic descent in the sense of the Universal Engine's descent contract. (B) Theorem 4.1(c) of SolutionCountLevelsUnderSingleFoldRepresentations, "all but finitely many fibres infinite", with parameters ranging over all of D[T], is **Σ₃-complete** for every order D in a number field (every ring of integers O_k, not only totally real k) and for every number field D. More generally it holds whenever D is finite-fold Diophantine in D[T] and D ∖ ℕ is Diophantine in D[T]. The new ingredient is a Pell block. It has exactly two solutions over each constant and infinitely many over each nonconstant parameter, so nonconstant parameters get infinite fibres without a Diophantine definition of "≠ 0". For FD_fg over ℤ, for H10 ≤_tt Ω(H10) under size-based codes, and for Inf(ℤ) not c.e. or Ex_k over ℤ without finite-fold, the engine methods fail. We record exactly why.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | {e : the e-th Σ₂ set is computable} is Σ₄-complete. One computable map sends Cof^{∅′} to "cofinite" and its complement to "co-infinite with immune, non-Δ₂ complement" | PROVED |
| A2 | Over every D[T]: {P : I(P) ∩ ℕ ∈ 𝒞} is Σ₄-complete for 𝒞 = computable, c.e., co-c.e., Δ₂, or finite-or-non-immune. It is Σ₄-hard for every 𝒞 containing all finite sets and no infinite immune non-Δ₂ set. "I(P) ∩ ℕ immune" is Π₄-complete | PROVED modulo Miller–Shlapentokh Thm 4.9, Prop. 3.1 |
| A3 | The same over ℕ and ℤ | CONDITIONAL on FF (finite-fold representations over ℕ) |
| B1 | Pell block: for b ∈ D[T], the system X² − ((bT)² + 1)Y² = 1, T ∣ Y has exactly 2 solutions if b = 0 and infinitely many if b ≠ 0, for every char-0 domain D | PROVED |
| B2 | If (H1) D has a finite-fold Diophantine definition in D[T] and (H2) D ∖ ℕ is Diophantine in D[T], then {P : I(P) is cofinite in D[T]} is Σ₃-complete | PROVED modulo Miller–Shlapentokh Thm 4.9, Prop. 3.1 |
| B3 | (H1) and (H2) hold for every order in a number field (all O_k, ℤ[i], ℤ[√−5], …) and for every number field. So 4.1(c) with all parameters holds there | PROVED modulo the same |
| O1 | FD_fg over ℤ: no engine certificate can exist for the open shapes | OBSTRUCTION |
| O2 | H10 ≤_tt Ω(H10) for size-based codes: the counting (capped-mass) method cannot work | OBSTRUCTION |
| O3 | Inf(ℤ) not c.e. and Ex_k over ℤ: every route found needs a finite-fold representation of one primitive-recursive relation. The NP = D representations do not supply it | OBSTRUCTION |

## Conventions

R ∈ {ℕ, ℤ, D[T]}, with D a computable integral domain of characteristic 0. P(a; y) has one parameter a and unknowns y. fibre(a) = {y : P(a; y) = 0} and I(P) = {a ∈ R : fibre(a) infinite}. Since zero sets are c.e., I(P) is Π₂ uniformly in P. W_e is the e-th c.e. set, W_e^X the e-th X-c.e. set, Φ_i^X the i-th X-computable functional, and Cof^X = {e : W_e^X cofinite}. A set is *immune* if it is infinite and has no infinite c.e. subset. A *single-fold* (*finite-fold*) Diophantine definition of S has, for each element of S, exactly one (finitely many) witness tuples.

Results from earlier packages used here:
- (MS) Miller–Shlapentokh (Ann. Pure Appl. Logic 2021, arXiv 1706.03302), Theorem 4.9: every c.e. subset of ℤ, in particular ℤ and ℕ, and uniformly every c.e. relation on ℕ, has a single-fold Diophantine definition over D[T]. Prop. 3.1: since Frac(D[T]) is not algebraically closed, a finite system is equivalent to one equation with the same zero set.
- (Real) The realisation of RosserReductionsAndTheSigmaFourCountingRung, Theorem B3: from an index of a Π₂ set B ⊆ ℕ one computes P with I(P) ∩ ℕ = B and I(P) ∖ ℕ = ∅. This holds over D[T] modulo (MS), and over ℕ and ℤ under FF. It sends a Π₂ index of B to a c.e. set whose column a is infinite iff a ∈ B. A single-fold copy then turns columns into fibres.

## A. The exact level of "the infinite-fibre set is computable"

### A1. A relativised Post construction

**Theorem A1.** There is a computable g with the following property. Let V_e := W_{g(e)}^{∅′}, a Σ₂ set, and B_e := ℕ ∖ V_e, a Π₂ set.
- (i) If e ∈ Cof^{∅′}, then V_e is cofinite, so B_e is finite.
- (ii) If e ∉ Cof^{∅′}, then B_e is infinite and immune, and V_e is not Δ₂, so B_e is not Δ₂ either.

Since Cof^{∅′} is Σ₄-complete (Cof is Σ₃-complete, the proof relativises, and Σ₃^{∅′} = Σ₄ by Post's theorem), {e : the e-th Σ₂ set is computable} is Σ₄-complete. Its upper bound: X computable ⇔ ∃i, j (W_i, W_j partition ℕ and W_i = X), which is Σ₄ for Σ₂ sets X.

*Construction.* Work with oracle X := ∅′. Fix e and let U := W_e^X with its X-computable enumeration U_s. We build V by an X-computable enumeration V_s, so V is X-c.e., i.e. Σ₂. At stage s:
- list the complement of V_s as a₀ˢ < a₁ˢ < … (the *markers*);
- let u_kˢ be the k-th element of ℕ ∖ U_s, which is always defined.

Requirements, in priority order R₀, R₁, …, with R_{2i} = P_i and R_{2i+1} = Q_i:
- P_i: if W_i is infinite, then W_i ∩ V ≠ ∅.
- Q_i: V ≠ Φ_i^X.

A requirement R_r may enumerate only markers of index > r, and acts at most once.

Stage s:
1. (Coding) For every k < s with u_kˢ ≠ u_k^{s−1}, enumerate a_kˢ into V.
2. (P_i, r = 2i) If W_{i,s} ∩ V_s = ∅ and some marker a_jˢ with j > r lies in W_{i,s}, enumerate the least such marker. P_i is now satisfied forever.
3. (Q_i, r = 2i+1) If Q_i has not acted, and Φ_{i,s}^X(a_{r+1}ˢ)↓ = 0 in s steps with the true oracle X, enumerate a_{r+1}ˢ. Q_i is now satisfied forever, because that point is in V and Φ_i^X gives 0 there.

The construction is X-computable and uniform in e, which gives g.

*Marker descent.* Every enumeration enumerates a current marker. So a_m changes only when a marker of index ≤ m is enumerated. Fix m and consider the pair of nonnegative integers

  ρ_m(s) = ( Σ_{k ≤ m} (number of future changes of u_k), number of R_r with r < m that have not yet acted ).

Each change of a_m strictly lowers ρ_m lexicographically: a coding change at some k ≤ m lowers the first component, and an action of some R_r, r < m, lowers the second. This is exactly the descent contract of UniversalEngineExistence (Descent.md: a nonnegative lexicographic tuple that every move strictly decreases). The only difference is that the first component is a finite quantity rather than a computed one. So **if every u_k with k ≤ m changes only finitely often, a_m reaches a final value.**

*Proof of (ii).* Suppose ℕ ∖ U is infinite. Then every u_k converges, so by the descent every marker a_m has a final value a_m. The final markers are exactly the elements of B = ℕ ∖ V, so B is infinite.
- Immune: let W_i be infinite with W_i ⊆ B. Then W_i contains a final marker a_j with j > 2i. At every late stage a_j is the current j-th marker and lies in W_{i,s}, and W_{i,s} ∩ V_s = ∅. So P_i acts and puts an element of W_i into V, a contradiction.
- Not Δ₂: take Q_i, r = 2i+1. If Q_i ever acted, it satisfied itself. Otherwise let x be the final marker a_{r+1}. Since x is final, x ∉ V. Since Q_i never acted, Φ_i^X(x) is not 0, so V(x) = 0 ≠ Φ_i^X(x) or Φ_i^X(x)↑. In both cases V ≠ Φ_i^X. So V ≰_T ∅′, and its complement B is not Δ₂.

*Proof of (i).* Suppose |ℕ ∖ U| = n < ∞. Then u_n changes at infinitely many stages, because u_nˢ → ∞. Suppose B had at least n+1 elements, and let y be its (n+1)-th smallest element. From some stage on, V_s ∩ [0, y] = V ∩ [0, y], so y = a_nˢ at every later stage. But coding enumerates a_nˢ infinitely often, so y ∈ V, a contradiction. Hence |B| ≤ n and V is cofinite. ∎

### A2. Transfer to polynomials

**Theorem A2.** Over every D[T] (modulo MS), and over ℕ and ℤ under FF (A3), let P_e be the realisation (Real) of B_e from A1. Then I(P_e) ∩ ℕ is finite if e ∈ Cof^{∅′}, and infinite, immune and not Δ₂ otherwise. Consequently:
- For every class 𝒞 of subsets of ℕ that contains all finite sets and no infinite immune non-Δ₂ set, {P : I(P) ∩ ℕ ∈ 𝒞} is Σ₄-hard.
- It is Σ₄-complete for 𝒞 ∈ {computable, c.e., co-c.e., Δ₂, finite-or-non-immune}.
- {P : I(P) ∩ ℕ immune} is Π₄-complete.

*Upper bounds* (B := I(P) ∩ ℕ is Π₂ uniformly):
- computable: ∃i, j (W_i ⊔ W_j = ℕ ∧ W_i = B). Here "W_i = B" is ∀x[(x ∉ W_i ∨ x ∈ B) ∧ (x ∉ B ∨ x ∈ W_i)] = ∀x[Π₂ ∧ Σ₂] = Π₃, so the whole is Σ₄.
- c.e. and co-c.e.: Σ₄ in the same way.
- Δ₂: ∃i (Φ_i^{∅′} total ∧ ∀x Φ_i^{∅′}(x) = B(x)), with totality Π₃ and the agreement clause Π₃, so Σ₄.
- non-immune: ∃i (W_i infinite ∧ W_i ⊆ B) is Σ₃.
- finite: Σ₄.
- immune = infinite ∧ ∀i (W_i finite ∨ W_i ⊄ B), which is Π₄ ∧ ∀(Σ₂ ∨ Σ₃) = Π₄.

*Hardness:* e ↦ P_e m-reduces Cof^{∅′} to each listed property, because finite sets are in 𝒞, the negative-case sets are not, and immune sets are infinite. For immunity, the same map reduces the complement of Cof^{∅′}. ∎

This answers the open question "the exact level of 'I(P) ∩ ℕ computable', i.e. the index set of computable Π₂ sets" in RosserReductionsAndTheSigmaFourCountingRung (Still open, item 6). The answer is Σ₄, the same rung as "I(P) finite" (that package's B1). Over D[T] with B1's construction, I(P_e) ⊆ ℕ, so for D = ℤ the full set I(P) ⊆ ℤ[T] also has a Σ₄-complete computability property. We expect A1 to be folklore in classical index-set theory, since it is Post's simple-set method run relative to ∅′ with Friedberg-style Q-requirements. We did not find the polynomial statements A2 in the literature.

## B. All but finitely many fibres infinite, with parameters in all of D[T]

The earlier construction for 4.1(c) gives parameters outside ℕ empty fibres. Those fibres are finite, so they falsify "all but finitely many fibres infinite". The audit (SolutionCountLevelsUnderSingleFoldRepresentations, row 4.1(c) over D[T]) repaired this only where D[T] ∖ ℕ is Diophantine (D = O_k with k totally real, by Denef and Zahidi). Our goal is a Diophantine block whose fibre is infinite over every a ∉ ℕ and finite over every a ∈ ℕ. "a nonconstant" is not known to be Diophantine in general, because "b ≠ 0" is not. Instead of defining it, we use a block that *counts* it.

**Lemma B1 (Pell block).** Let D be any integral domain of characteristic 0 and b ∈ D[T]. Let Π(b) be the system

  X² − ((bT)² + 1) Y² = 1,  Y = T·Y′  (unknowns X, Y, Y′ ∈ D[T]).

Then Π(0) has exactly two solutions, and Π(b) has infinitely many when b ≠ 0.

*Proof.* For b = 0 the equation is (X − Y)(X + Y) = 1. So X ± Y are units of D[T], which are the units of D, and X, Y are constants. Then T ∣ Y forces Y = 0, so X = ±1 and Y′ = 0. These are two solutions.

For b ≠ 0 put c := bT, which is nonconstant, and δ := c² + 1. Then ε := (2c² + 1) + 2c√δ has norm (2c² + 1)² − 4c²(c² + 1) = 1. Expanding ε^k = X_k + Y_k√δ, every term of Y_k carries an odd power of 2c, so Y_k = c·h_k(c²) ∈ T·D[T]. Each (X_k, Y_k) solves Π(b), with Y′_k = Y_k / T unique. For distinctness, expand at the place at infinity of Frac(D)(T), choosing √δ ~ +c. Then ε ~ 4c², and Y_k = (ε^k − ε^{−k}) / (2√δ) has degree (2k − 1)·deg c, because char D = 0 keeps the leading coefficient 4^k/4 ≠ 0. The degrees strictly increase, so the solutions are pairwise distinct. ∎

The degree potential deg Y_k is the certificate shape of UniversalEnginePointwise (Propagation.md): a strictly growing integer weight that excludes every finite orbit. Here it is used in the positive direction, to certify that a fibre is infinite.

**Theorem B2.** Let D be a computable char-0 domain with
- (H1) a finite-fold Diophantine definition δ_D(d; w) of D in D[T];
- (H2) a Diophantine definition (any fold) ν(a; v) of D ∖ ℕ in D[T].

Then {P : I(P) is cofinite in D[T]} is Σ₃-complete.

*Proof.* Upper bound: ∃ finite F ∀a ∉ F [fibre(a) infinite], which is ∃∀Π₂ = Σ₃, since D[T] is a computable countable ring.

Hardness: we reduce {e : {a : column a of W_e infinite} cofinite}. This set is Σ₃-complete, because the column sets realise every Π₂ set uniformly and cofiniteness of a Π₂ set is Fin^{∅′}. Let f_ℕ be the single-fold definition of ℕ and f_V that of {(e, π(a, x)) : ⟨a, x⟩ ∈ W_e} from MS. There are three blocks, with disjoint unknown tuples:
- C₀(a; x, y_a, y_x, y): f_ℕ(a, y_a) = 0 ∧ f_ℕ(x, y_x) = 0 ∧ f_V(e, π(a, x), y) = 0. These are the earlier fibres. For a ∈ ℕ the solutions correspond one-to-one to column a; for a ∉ ℕ there are none.
- C₁(a; d, w, b, X, Y, Y′): δ_D(d; w) = 0 ∧ a − d = T·b ∧ Π(b).
- C₂(a; v, z): ν(a; v) = 0, with z a free unknown.

Glue them with a selector s. Let the unknowns be (s, all block tuples). The system is s(s − 1)(s − 2) = 0 together with Σ_{j=0}^{2} 2χ_j(s)·H_j = 0. Here χ_j is the Lagrange basis on {0, 1, 2} (2χ_j has integer coefficients), and H_j is one polynomial, by MS Prop. 3.1, for "C_j holds and every unknown of the other two blocks is 0". Since D is a domain of characteristic 0, the solution set is the disjoint union over j of {s = j} × (solutions of C_j, other blocks zero). So fibre(a) is infinite iff some C_j has infinitely many solutions over a.

Fibre count by case:
- a ∈ ℕ. C₀ gives column a. In C₁, a is constant, so T ∣ a − d with d ∈ D forces d = a and b = 0. Then w ranges over a finite set by (H1), and Π(0) has 2 solutions, so C₁ is finite. C₂ is empty. Hence fibre(a) is infinite iff column a is infinite.
- a ∈ D ∖ ℕ. C₂ is infinite because z is free.
- a ∉ D. C₁ has d = a(0) and b = (a − a(0))/T ≠ 0 forced, so Π(b) gives infinitely many solutions.

So I(P_e) = (D[T] ∖ ℕ) ∪ {a ∈ ℕ : column a of W_e infinite}. This is cofinite in D[T] iff the column set is cofinite in ℕ. ∎

**Theorem B3.** (H1) and (H2) hold, so 4.1(c) with parameters in all of D[T] is Σ₃-complete, for:
- (a) every order D in a number field, including every ring of integers O_k (all k, not only totally real), ℤ[i] and ℤ[√−5];
- (b) every number field D = K.

*Proof.* (a) D is a free ℤ-module with a basis 1 = ω₁, ω₂, …, ω_n. The basis can start with 1 because D ∩ ℚ = ℤ, so ℤ·1 is a saturated submodule.
- (H1): d ∈ D iff ∃m₁, …, m_n ∈ ℤ with d = Σ m_i ω_i. The m_i are unique, and "m_i ∈ ℤ" is single-fold by MS.
- (H2): d ∉ ℕ iff, with these coordinates, m₂² + … + m_n² − 1 ∈ ℕ or −m₁ − 1 ∈ ℕ.

(b) The units of K[T] are K^×.
- (H1): d ∈ K iff d = 0 ∨ ∃r dr = 1. Glued with a selector, this has one witness per d.
- (H2): write d = Σ q_i ω_i over a ℚ-basis with ω₁ = 1 and q_i ∈ ℚ. Here q ∈ ℚ iff ∃n, m ∈ ℤ (qm = n ∧ m² − 1 ∈ ℕ), and q_i ≠ 0 iff ∃r q_i r = 1. Then d ∉ ℕ iff some q_i ≠ 0 with i ≥ 2, or q₁ ∉ ℤ, or q₁ ∈ ℤ ∖ ℕ.
- "q ∉ ℤ" iff ∃m, n, u, v ∈ ℤ (qm = n ∧ um + vn = 1 ∧ m − 2 ∈ ℕ). If q = n₀/m₀ in lowest terms with m₀ ≥ 2, Bézout gives u, v. Conversely, m(u + vq) = 1 with q ∈ ℤ would force m = ±1. ∎

In engine terms this is the extension pattern of UniversalEngineExistence (Structure.md): a block is appended to every instance and changes the residual question (here, the fibres off ℕ) without disturbing the part already solved (the ℕ-fibres). The Pell block is the progress witness.

## Obstructions

**O1. FD_fg over ℤ** (every fragment H10_{v,d}(ℤ) is decidable or 1-complete). By FragmentDichotomyFailsForLinkedModels, Prop. 3.1, any undecidability proof of the usual kind proves completeness. An intermediate fragment needs a decision procedure relative to a provably incomplete oracle. Its Prop. 2.2 shows that closure properties cannot force the dichotomy.

The engine's existence and potential-fitting routines (UniversalEngineExistence, Induction.md `fit`; Descent.md) only produce certificates for finitely presented families: a potential against a separation oracle, or a ranking on a transition relation. For an open shape (v, d), with 3 ≤ v ≤ 10 any d, or single cubics, a certificate either way would *be* a decision procedure or a reduction from K. That would settle open decidability questions, such as whether three-unknown cubic fragments are decidable. With v = 2 decidability is known only conditionally on effective Mordell (same package, Prop. 3.2). No finite object for the engine to fit exists in the problem as stated, so the engine reduces nothing here. FD_fg stays OPEN.

**O2. H10 ≤_tt Ω(H10) for size-based codes.** Let M_m be the number of instances with codeword length m and N_m the number of solvable ones. Then Ω = Σ_m N_m 2^{−m}.

The capped-mass optimiser of UniversalEnginePointwise (Concentration.md, `mean_bound`) gives the sharp range of the tail T_n = Σ_{m>n} N_m 2^{−m} under computable caps L_m ≤ N_m ≤ M_m − U_m. Its width is Σ_{m>n} (M_m − L_m − U_m) 2^{−m}. For a complete code, the full tail Σ_{m>n} M_m 2^{−m} = 1 − Σ_{m≤n} M_m 2^{−m} is a positive multiple of 2^{−n}. So by interval arithmetic Ω↾k fixes the partial sum S_n = Σ_{m≤n} N_m 2^{−m} only if the undetermined mass beyond n is below 2^{−n}. That needs computable caps that are almost exact at every length beyond n. The two extremal allocations returned by the price certificate realise both values of S_n.

Even exact counts N_m give membership only by a search ("enumerate until N_m solvable instances of length m have appeared"). That search is a wtt reduction and not a total truth table. So a proof of H10 ≤_tt Ω(H10) for size-based codes must use more than the counts. Size-based codes stay OPEN. Ω(H10) ≤_tt H10 (all codes) and H10 ≡₁ Ω(H10) (enumeration-order code) are in RosserReductionsAndTheSigmaFourCountingRung.

**O3. Inf(ℤ) not c.e., and Ex_k over ℤ, without finite-fold.**
- *Weakest sufficient hypothesis found.* Let NH(x, t) be "machine x has not halted within t steps", a primitive-recursive relation. If NH has a finite-fold Diophantine representation Q(x, t, w), then x ∉ K iff F_x(t, w) := Q(x, t, w) has infinitely many natural zeros. If x never halts, every t contributes. If x halts at step h, only t < h contribute, each finitely often. So Π₁ ≤_m Inf(ℕ), hence Inf(ℕ) is not c.e., and over ℤ the four-squares substitution keeps finiteness. This needs fold control for one fixed relation, not FF for all c.e. sets.
- *Why NP = D does not supply it.* By Yu (hexagon 2612.00279) and ShortProofNPEqualsD, every NP set has a Diophantine representation that is sound over all zeros and has *some* zero of polynomial bit length. A padded version of NH lies in P. But those representations bound one zero, not every zero, and Pell-type auxiliaries give infinitely many large zeros. Forcing all zeros to be short requires expressing a bound w ≤ 2^{n^k}. That is an exponential relation whose finite-fold definability is the original problem: Matiyasevich (1974, 2010) showed that a finite-fold Diophantine relation of exponential growth yields FF.
- *Engine reading.* The failure-tree alternative of UniversalEnginePointwise (Propagation.md) applies to witness trees: levels t, children = witnesses. Without a fold bound it returns its negative branch, a sparse abstract example with infinitely many witnesses on a single level. That example is consistent with every gadget constraint used so far, which is the precise sense in which gadget arguments cannot decide Inf(ℤ) unconditionally.
- *Ex_k over ℤ* additionally needs exact counts: a single-fold or constant-fold Diophantine definition of ℕ in ℤ. Four squares give r₄(n) representations, which is not constant (r₄(n) = 8σ(n) for odd n). No polynomial representing every natural number a constant number of times and no negative number is known.

Both questions stay OPEN unconditionally. Both hold under FF, by SolutionCountLevelsUnderSingleFoldRepresentations, 2.3 and 4.1.

## Earlier packages affected

- RosserReductionsAndTheSigmaFourCountingRung, Still open item 6 ("exact level of 'I(P) ∩ ℕ computable'"): SETTLED, Σ₄-complete (A2), with c.e., co-c.e. and Δ₂ variants, and Π₄-completeness of immunity. Item 4 (4.1(c) over general D[T]): SETTLED for all orders and number fields (B3). It is reduced to (H1)+(H2) in general (B2).
- SolutionCountLevelsUnderSingleFoldRepresentations, audit row "4.1(c) over D[T], general D: GAP-OPEN": now closed for every O_k (previously only totally real k) and every number field. The ladder §5 gains the Σ₄ computability and Π₄ immunity rungs.
- FragmentDichotomyFailsForLinkedModels (FD_fg), SolvabilityProbabilitiesAndStrongReducibilities (size-based tt) and the finite-fold conditional statements: unchanged; obstructions recorded above.

## Still open

1. 4.1(c) over D[T] for D failing (H1) or (H2) as far as is known, e.g. D = algebraic numbers, D = ℤ[x], or infinitely generated D.
2. FD_fg over ℤ, already for three unknowns and for single cubic equations.
3. H10 ≤_tt Ω(H10) for size-based codes, and whether any complete computable-measure code makes it fail.
4. Inf(ℤ) not c.e. unconditionally; equivalently, by O3, a finite-fold representation of NH or some other route. Ex_k over ℤ needs a constant-fold definition of ℕ in ℤ.
5. Combining A and B: whether the Σ₄ and Π₄ statements of A2 hold for the full set I(P) ⊆ D[T] when, as in B, every parameter outside ℕ is forced to have an infinite fibre.

## Credits

Post (simple sets, 1944; Post's theorem on the arithmetical hierarchy); Friedberg–Muchnik-style diagonalisation; Rogers / Soare (Σ₃-completeness of Cof and its relativisation); Miller–Shlapentokh (arXiv 1706.03302, Thm 4.9, Prop. 3.1); Denef (Diophantine definitions over D[T]); Denef and Zahidi (the earlier totally real repair); Matiyasevich (finite-fold problem, 1974, 2010); Yu (hexagon 2612.00279, NP = D); Davis (1972); Jacobi's four-square formula; the OpenAI preprint *Single-fold Diophantine representations* (2026) and Cantone–Omodeo (arXiv 2611.38234), used only as the named hypothesis FF. Universal Engine packages UniversalEngineExistence (Descent, Structure, Induction) and UniversalEnginePointwise (Propagation, Concentration). Earlier packages are cited by name above.

Authored by AI; not verified by humans.
