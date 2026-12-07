# Decidability over function fields and non-archimedean rings (fourth pass)

> **Corrections (fifth pass).** (1) §4.2: the reduction of BLIN_2(F_q[T]) to a Thue problem missed even q (inseparable and Artin–Schreier quadratic forms); the gap is closed, and BLIN_2(F_q[T]) is proved decidable for every q, in [DecidabilityFifthPass.md](DecidabilityFifthPass.md) §2. (2) §3.2: the remark that affinoid algebras look closer to the decidable side is false: H10 over the Tate algebra is undecidable and its complement is not c.e. (DecidabilityFifthPass.md §1). Prop. 4 itself stands.

Informal proofs, self-checked, not audited. Literature: the literature cited below and the first-pass files in the literature cited below. Notation: BLIN_r(R) = given A_1, …, A_r ∈ k_0^{p×N}, c ∈ k_0^p (k_0 a computable coefficient ring inside R), decide ∃x ∈ R^r ∃y ∈ R^N with M(x)y = c, M(x) = Σ x_i A_i. H_n(R) = linear system plus n constraints l_i·l'_i = l''_i with affine forms. H10_n(R) = finite systems of polynomial equations in n unknowns. Th_∃n(K) = existential L_ring(k_0)-sentences with at most n quantifiers (AF26 convention, `arxiv-arXiv:2601.17395` l.101-104).

## Results

| # | Result | Status | § |
|---|---|---|---|
| 1 | For every field K: BLIN_{n+1}(K) ≤_m Th_∃n(K) and Th_∃n(K) ≤_dtt BLIN_{n+1}(K). So BLIN_{n+1}(K) is decidable iff Th_∃n(K) is. Also H_n(K) ≤_m Th_∃n(K). | PROVED | 1 |
| 2 | BLIN_5, H_4 and H10 with ≤ 4 unknowns (inequations allowed) are decidable over every completion K_P of F_q(t), coefficients in F_q(t), uniformly in P and q. Improves first-pass "r ≤ 4" to r ≤ 5 and makes all places unconditional. | PROVED (AF26 Thm 4.8(1a) + Cor 7.4, i.e. Cossart–Piltant) | 1 |
| 3 | BLIN_2(K) decidable for every computable field with decidable ∃_1-theory (F_q(t), number fields, finitely generated fields, F_q((t)), Q_p, C_p). Over Z the same needed Baker. | PROVED | 1 |
| 4 | BLIN_3(F_q(t)) ≡_T Th_∃2(F_q(t)); BLIN_3(Q) ≡_T Th_∃2(Q). Both contain "does a genus-one plane curve have a point" and "is E(K) ≠ {O}". H_3(K) contains "E(K) ≠ {O}" for Weierstrass E. | PROVED (reductions); decidability OPEN | 1 |
| 5 | H10(κ[[t_1,…,t_m]]) ≡_m H10(κ) for every computable field κ; same for κ[t]^h, κ⟨t⟩^alg, and κ{t} (κ complete valued, char 0). Decidable for κ = F_q, C, C_p, R, Q_p; undecidable for κ = F_q(s). BLIN, H_n inherit. | PROVED given strong Artin approximation (BDLvdD) and Artin 1968 | 2 |
| 6 | H10 over C(Z_p, Q_p) and C(Q_p, Q_p) (continuous functions, constant z = identity, coefficients in Z[z]) is DECIDABLE. Non-archimedean analogue of the C(C,C) theorem. | PROVED given Michael's 0-dimensional selection theorem, van den Dries' definable Skolem functions, generic continuity of definable functions, decidability of Th(Q_p) | 3.1 |
| 7 | Tate algebra K⟨z⟩ (char K ≠ 2, residue char ≠ 2): X² − (z² − 1)Y² = 1 has infinitely many non-polynomial solutions. Kills the Denef / Lipshitz–Pheidas / Garcia-Fritz–Pasten Pell route on the closed disc. | PROVED | 3.2 |
| 8 | K = Q_p or F_q((s)): the set of systems over Z[z] (resp. F_q[s][z]) solvable in K⟨z⟩ is c.e. | PROVED given Popescu (approximation for excellent henselian pairs) | 3.3 |
| 9 | Entire functions A_R over any non-archimedean R (C_p, F_q((s))^, …): BLIN_r(A_R) undecidable for some fixed r_0. | PROVED on Garcia-Fritz–Pasten Thm 1.2 / Lipshitz–Pheidas + Sun | 3.4 |
| 10 | Closed H_n over F_q[T] reduces to finitely many H_{n−1} instances. | PROVED | 4.1 |
| 11 | Theorem A (BLIN_2 decidable) transfers to F_q[T] except the Thue step: Mahler's T s^p − T s u^{p−1} + u^p = T has infinitely many primitive solutions over F_p[T]. BLIN_2(F_q[T]) reduces to a char-p Thue problem. | KILL of the verbatim transfer; reduction PROVED; decidability OPEN | 4.2 |
| 12 | third-pass Open 1 (one-variable fragment), Open 2 | OPEN, remarks only | 5 |

Resolution input: only in #2, and there only through Cossart–Piltant (dimension 3), which is classical. Nothing in this file is PROVED-MOD-RES beyond what rounds 1–3 already recorded (all-r over K_P: ResolutionFallout/Decidability.md Thm 7.2(b); with Thm 1 below it gives H_n for all n over K_P, mod res).

---

## 1. Fields: BLIN_{n+1} ≡ ∃_n

### Theorem 1. PROVED

Let K be a field and k_0 ⊆ K a computable subfield containing all coefficients.
- (a) BLIN_{n+1}(K) ≤_m Th_∃n(K) (n ≥ 0; for n = 0 the target is quantifier-free, i.e. linear algebra over k_0).
- (b) Th_∃n(K) ≤_dtt BLIN_{n+1}(K): every σ is mapped to finitely many instances, σ true iff one of them is solvable. In particular every system f_1 = … = f_k = 0 ∧ g ≠ 0 in n unknowns is ≤_m BLIN_{n+1}(K).
- (c) H_n(K) ≤_m Th_∃n(K).

**Proof of (a).** Let (x, y) be a solution with x ≠ 0 and x_i ≠ 0. For λ ∈ K^×, M(λx)(λ^{−1}y) = M(x)y = c, so (x/x_i, x_i y) is a solution whose i-th left coordinate is 1. If x = 0 then c = 0. For fixed x, M(x)y = c is solvable in K^N iff rank M(x) = rank [M(x) | c] (Rouché–Capelli), i.e. iff

 φ(x) := ⋁_{k=0}^{min(p,N)} [ all (k+1)-minors of [M(x)|c] vanish ∧ some k-minor of M(x) is nonzero ] (empty minor = 1).

Let ι_i: K^n → K^{n+1} insert 1 in position i. The instance is solvable iff c = 0 or K ⊨ ∃x' ∈ K^n ⋁_{i=0}^{n} φ(ι_i(x')). "c = 0" is decided in k_0; the second disjunct is one ∃_n-sentence with coefficients in k_0 (the chart variables are reused). ∎

**Proof of (b).** Put σ in disjunctive normal form, σ ⟺ ⋁_j ∃z ∈ K^n (⋀_l f_{jl}(z) = 0 ∧ g_j(z) ≠ 0), with g_j the product of the inequation polynomials of disjunct j (g_j = 1 if none). Fix j; write f for the f_{jl}, g = g_j, D ≥ all degrees. For each monomial μ ≠ 1 in z of degree ≤ D fix one factorization μ = z_{i(μ)}μ⁻. Left unknowns X = (x_0, x_1, …, x_n). Right unknowns w_μ, w'_μ for deg μ ≤ D − 1. Rows (each bilinear in (X, w, w')):
- (R1) x_0 w_1 = 1;
- (R2) x_0 w_μ − x_{i(μ)} w_{μ⁻} = 0 for 1 ≤ deg μ ≤ D − 1;
- (R3) for each f = Σ a_μ μ: Σ_{μ≠1} a_μ x_{i(μ)} w_{μ⁻} + a_1 x_0 w_1 = 0;
- (R2') x_0 w'_μ − x_{i(μ)} w'_{μ⁻} = 0 for 1 ≤ deg μ ≤ D − 1;
- (R4) for g = Σ b_μ μ: Σ_{μ≠1} b_μ x_{i(μ)} w'_{μ⁻} + b_1 x_0 w'_1 = 1.

*Solutions give zeros.* (R1) gives u := x_0 ≠ 0 and w_1 = 1/u. Put ζ := (x_1, …, x_n)/u. By (R2) and induction on degree, w_μ = (x_{i(μ)}/u)w_{μ⁻} = μ(ζ)/u. Then (R3) reads Σ a_μ ζ_{i(μ)} μ⁻(ζ) + a_1 = f(ζ) = 0. By (R2'), w'_μ = μ(ζ)w'_1, and (R4) reads u·g(ζ)·w'_1 = 1, so g(ζ) ≠ 0.
*Zeros give solutions.* Given ζ with f(ζ) = 0 for all f and g(ζ) ≠ 0, take x_0 = 1, x = ζ, w_μ = μ(ζ), w'_μ = μ(ζ)/g(ζ).
So disjunct j is true iff instance I_j ∈ BLIN_{n+1}(K) is solvable, and σ is true iff some I_j is. ∎

**Proof of (c).** Let the instance be Lz = c, l_i(z)l'_i(z) = l''_i(z) (i ≤ n), z ∈ K^m. If Lz = c has no solution (linear algebra over k_0), answer no. Otherwise parametrize z = z_0 + Bw, w ∈ K^f. Write α_i(w) := l_i(z(w)), affine. Let U ⊆ (K^f)^* be the span of the linear parts of α_1, …, α_n, of dimension e ≤ n, with basis λ_1, …, λ_e, extended to a basis λ_1, …, λ_f. In the coordinates a_j = λ_j(w) (j ≤ e), b_j = λ_{e+j}(w), each α_i depends only on a, and constraint i reads α_i(a)·β_i(a, b) = γ_i(a, b) with β_i, γ_i affine. For fixed a this is a system of n affine-linear equations in b whose coefficient matrix and right side are polynomial in a. By Rouché–Capelli its solvability is a quantifier-free formula Φ(a) as in (a). So the instance is solvable iff K ⊨ ∃a ∈ K^e Φ(a), an ∃_e ⊆ ∃_n sentence. ∎

**Remarks.** (i) first-pass Lemma 7.1 gave BLIN_r ≤ ∃_r; homogeneity saves one variable, and (b) shows this is optimal up to the dtt. (ii) Over a ring R the same rows give "f = 0 ∧ g ∈ R^×" ≤ BLIN_{n+1}(R) (x_0 a unit, scaling by units); that is first-pass Prop 8 plus a unit condition. (iii) (b) needs no determinantal (Valiant) representation of g: the inverse chain (R2'), (R4) suffices.

### Corollary 1.1 (completions of global function fields). PROVED

Let K_P be the completion of F_q(t) at a place P (finite: π = P monic irreducible; infinite: π = 1/t). Then Th_∃4(K_P, F_q(t)) is decidable, uniformly in (q, P). Hence BLIN_r (r ≤ 5), H_n (n ≤ 4) and systems with inequations in ≤ 4 unknowns, all with coefficients in F_q(t), are decidable over K_P, uniformly.

*Proof.* (C, u) = (F_q(t), v_P) is Z-valued with uniformizer π, O_u = F_q[t]_{(P)} is equicharacteristic and excellent. K_P is a henselian extension with uniformizer π and residue field F_{q^{deg P}} = Cu, so the residue extension is separable. (R4_4) holds (AF26 Cor 7.4, from Cossart–Piltant; `arxiv-arXiv:2601.17395` l.687). AF26 Thm 4.8(1a) (l.297-301) with n = 4: for henselian extensions (L, w) of (C, u) with uniformizer π and Lw/Cu separable, Th_∃4(Lw, Cu) ⊆ Th_∃4(Kv, Cu) ⟹ Th_∃4(L, C) ⊆ Th_∃4(K_P, C), and symmetrically. Let T be: H_{e,π}; the quantifier-free diagram of (C, u) (computable); "π is a uniformizer"; every true and the negation of every false ∃_4-L_ring(F_{q^d})-sentence of the residue field (decidable: finite field), where F_{q^d} is named by a root of a fixed irreducible polynomial over F_q of degree deg P. Residue fields of models of T contain F_{q^d} = Cu, which is perfect, so separability is automatic. Every model L of T has Th_∃4(Lw, Cu) = Th_∃4(F_{q^d}, Cu), hence Th_∃4(L, C) = Th_∃4(K_P, C). So for an ∃_4-sentence σ exactly one of T ⊢ σ, T ⊢ ¬σ holds; enumerate proofs. Uniformity: T is computed from (q, P). Then apply Theorem 1(a), (c). ∎

This is the "standard argument" of AF26 Cor 7.5 (l.704-710) with C = (F_q(t), v_P) in place of (F_p(t), v_t). the first pass had: unconditional r ≤ 4 only at degree-one places with F_p(t)-coefficients (ResolutionFallout/Decidability.md §1 Thm 7.2 consequence paragraph).

### Corollary 1.2 (r = 2 over fields). PROVED

BLIN_2(K) ≡ Th_∃1(K) (Theorem 1). Th_∃1(K) is decidable for every computable field K with a splitting algorithm. A one-variable sentence is a finite disjunction of ∃z (⋀_l f_l(z) = 0 ∧ g(z) ≠ 0). Let h = gcd_l f_l. If h = 0, the disjunct holds iff g ≢ 0 (K infinite). If h is a nonzero constant, it fails. Otherwise it holds iff some monic linear factor z − a of h over K (found by factoring) has g(a) ≠ 0. This covers F_q(t), Q, number fields and finitely generated fields (Fröhlich–Shepherdson). For F_q((t)) and every K_P use Cor 1.1; Q_p and C_p are classical. ∎ Over Z, BLIN_2 needed Baker (Theorem A); over fields it is linear algebra plus factoring.

### Corollary 1.3 (r = 3 over global fields). PROVED (reductions)

- BLIN_3(K) ≡_T Th_∃2(K) for K = F_q(t), Q, number fields.
- Th_∃2(K) contains: for a plane curve C, is C(K) ≠ ∅; in particular genus-one plane cubics (a Sha-membership question for the Jacobian) and, via the affine Weierstrass model, "E(K) ≠ {O}" (rank > 0 or nontrivial torsion).
- H_3(K) ⊇ "E(K) ≠ {O}": y² = x³ + ax + b is x·x = s, s·x = v, y·y = w, w = v + ax + b. The affine solutions are E(K) ∖ {O}.

So a decision procedure for BLIN_3 or H_3 over F_q(t) decides, for every elliptic curve E/F_q(t), whether E(F_q(t)) = {O}. Over F_q(t) the L-function is a computable polynomial and rank ≤ ord_{s=1}L (Tate), so analytic rank 0 certifies rank 0; the converse needs finiteness of Sha (Tate conjecture for the elliptic surface), known for rational and K3 elliptic surfaces. So BLIN_3(F_q(t)) and H_3(F_q(t)) are decidable on those families of instances that reduce to such curves, and are OPEN in general. Over Z the obstruction to BLIN_3 is integral points (Siegel); over fields it is Sha/BSD. **Consequence:** the r = 3 frontier over a global field sits exactly at the two-variable existential theory; nothing finer (Lucas index, Pell orbits) survives over a field.

### Kill 1.4
"BLIN_3 over F_q(t) is decidable by the first-pass completion results plus local–global." KILLED: Th_∃2(F_q(t)) contains plane genus-one curves, and a nonzero element of Sha of an elliptic curve over F_q(t) with a plane cubic model is a curve with points at every completion and none globally. Nonzero Sha occurs over F_q(t) (quoted, not re-derived here), so completions do not decide BLIN_3(F_q(t)).

---

## 2. Power series and germs

### Theorem 2. PROVED given strong Artin approximation

Let κ be a field with computable subfield κ_0 holding the coefficients, R ∈ {κ[[t_1,…,t_m]], κ[t]^h_{(t)}, κ⟨t⟩^{alg}} (formal, henselized, algebraic power series), and, when κ is a complete valued field of characteristic 0, also R = κ{t_1,…,t_m} (convergent). Then H10(R) with coefficients in κ_0[t] is many-one equivalent to H10(κ) with coefficients in κ_0 (systems of polynomial equations). Consequently BLIN_r(R) and H_n(R) (positive existential) are decidable whenever H10(κ) is.

*Inputs.* (SA) Strong Artin approximation with computable bound: for a system F of polynomials in κ_0[t][y] of total degree ≤ d in m + n variables there is N = N(m, n, d), computable and independent of κ, such that F has a solution in κ[[t]] iff it has one modulo (t)^N (Artin 1969; computability: Becker–Denef–Lipshitz–van den Dries, quoted in DS03 `denef-schoutens.txt` l.96-107). (AA) Artin approximation: solvable in κ[[t]] iff in κ⟨t⟩^{alg} iff in κ[t]^h; and, for κ complete valued of characteristic 0, iff in κ{t} (Artin, "On the solutions of analytic equations", 1968).

*Proof.* (≤) By (AA) all four rings have the same solvable systems as κ[[t]]. By (SA) it suffices to decide solvability modulo (t)^N. Write each unknown y_j = Σ_{|α|<N} c_{j,α}t^α with new unknowns c ∈ κ. The coefficient of each t^α, |α| < N, in each f(t, y) is a polynomial in c with coefficients in κ_0. The system mod (t)^N is solvable iff this finite polynomial system over κ_0 has a solution in κ. (≥) A system over κ_0 (no t) has a solution in R iff it has one in κ: κ ⊆ R, and t ↦ 0 is a κ-algebra map R → κ (for κ{t} evaluation at 0). ∎

*Corollary 2.1.* Decidable: κ = F_q (finite search: first-pass Thm 6), κ = C or C_p with κ_0 = Q̄ (Nullstellensatz), κ = R (Tarski), κ = Q_p (Ax–Kochen–Ershov), κ = F_q((s)) with κ_0 = F_q(s) mod res (Th_∃(F_q((s)), s), the first pass). Undecidable: κ = F_q(s) (Pheidas q odd, Videla q even): H10(F_q(s)[[t]]) is undecidable. Open exactly when H10(κ) is open (κ = Q: H10(Q[[t]]) ≡ H10(Q)).

*Remark.* The germ rings C{z}, C_p{z}, R{x} (the analytic "germ" analogues of the open items in `manin-hilbert-open-20261207`) are decidable; in one complex variable the only open entire-type case left is O(C) itself (Garcia-Fritz–Pasten 1411.7109, Problem 8.1, l.~1142 of the text). Likely folklore; no priority claimed.

---

## 3. One non-archimedean variable

### 3.1 Theorem 3 (continuous p-adic functions). PROVED given cited theorems

Let X ∈ {Z_p, Q_p}. The Diophantine problem of the ring C(X, Q_p) of continuous functions X → Q_p, in the language {0, 1, +, ·, z} with z the identity function (equivalently: systems P_1 = … = P_k = 0, P_i ∈ Z[z][y_1, …, y_n]), is decidable.

*Cited.*
- (M) Michael's zero-dimensional selection theorem (E. Michael, Continuous selections I, Ann. of Math. 63 (1956)): if X is paracompact with covering dimension 0 and Y is complete metric, every lower semicontinuous (lsc) map F from X to nonempty closed subsets of Y has a continuous selection.
- (S) Th(Q_p) has definable Skolem functions (van den Dries, JSL 49 (1984)).
- (C) A definable function from a ball of Q_p to Q_p^n is continuous on a dense open subset (Denef's cell decomposition; Haskell–Macpherson 1997 for P-minimal fields).
- (D) A definable subset of Q_p with empty interior is finite (Macintyre's quantifier elimination: definable subsets of Q_p are Boolean combinations of sets {f(x) ∈ P_m}, each open or finite).
- (Dec) Th(Q_p) is decidable (Ax–Kochen, Ershov); the valuation ring is L_ring-definable, so |a| ≤ |b| is definable.

*Set-up.* Let Γ = {(x, y) ∈ X × Q_p^n : P_i(x, y) = 0 ∀i}, with fibres Γ_x closed. A solution in C(X, Q_p)^n is exactly a continuous selection of x ↦ Γ_x. For a set Δ ⊆ X × Q_p^n define its lsc kernel

 Δ' = {(x, y) ∈ Δ : ∀ε > 0 ∃δ > 0 ∀x' ∈ X (|x' − x| < δ → ∃y' ((x', y') ∈ Δ ∧ |y' − y| < ε))}

(max norm on Q_p^n), and B(Δ) := {x : Δ'_x ≠ Δ_x}. If Δ is definable, so are Δ' and B(Δ).

*Step 1 (necessity).* If s is a continuous selection, graph(s) ⊆ Γ'. Given ε, continuity at x gives δ with |s(x') − s(x)| < ε for |x' − x| < δ, and (x', s(x')) ∈ Γ. So every fibre Γ'_x is nonempty.

*Step 2 (B(Γ) is finite).* By (D) it suffices that B(Γ) has empty interior. Suppose a ball D ⊆ B(Γ). The statement "y ∈ Γ_x is not lsc with constant ε" is definable; by (S) choose definable y: D → Q_p^n, ε: D → Q_p^× with (x, y(x)) ∈ Γ and: for every δ > 0 there is x' ∈ X with |x' − x| < δ and Γ_{x'} ∩ B(y(x), |ε(x)|) = ∅. By (C) choose a ball D' ⊆ D on which y is continuous, and x_0 ∈ D'. Put ε_0 = |ε(x_0)| > 0. Continuity gives δ such that x' ∈ D' and |y(x') − y(x_0)| < ε_0 whenever |x' − x_0| < δ. Then y(x') ∈ Γ_{x'} ∩ B(y(x_0), ε_0) for all such x', contradicting the choice of y(x_0), ε(x_0). So B(Γ) is finite.

*Step 3 (Γ' is lsc).* Let (x, y) ∈ Γ' and ε > 0. Take δ_1 from the definition of Γ', and δ ≤ δ_1 with B(x, δ) ∩ B(Γ) ⊆ {x} (B(Γ) finite). For x' ∈ B(x, δ), x' ≠ x: there is y' ∈ Γ_{x'} with |y' − y| < ε, and Γ_{x'} = Γ'_{x'} since x' ∉ B(Γ). For x' = x take y' = y ∈ Γ'_x. So x ↦ Γ'_x is lsc.

*Step 4 (sufficiency).* Suppose every Γ'_x ≠ ∅. F(x) := closure of Γ'_x is nonempty, closed, contained in Γ_x (Γ_x closed), and F is lsc (the closure of an lsc map is lsc: an open set meeting cl Γ'_x meets Γ'_x). X is metrizable, hence paracompact, and ultrametric with a clopen basis, hence of covering dimension 0; Q_p^n is complete. By (M), F has a continuous selection, which solves the system.

*Step 5 (decision).* By Steps 1 and 4, the system is solvable iff Q_p ⊨ ∀x ∈ X ∃y (x, y) ∈ Γ'. This is an L_ring-sentence with integer parameters, computed from the system (Z_p is definable). Decide it by (Dec). ∎

*Remarks.* (i) Same proof for C(O_K, K), C(K, K), K/Q_p finite. (ii) Example: y² = z is unsolvable (p ∉ Q_p^{×2}); y(y − 1) = 0, zy = 0 is solvable (Γ'_0 = {0}). (iii) Over C_p the route dies: ACVF has no definable Skolem functions (a choice of square root is not definable). Over F_q((s)) it needs the full theory of (F_q((s)), s), which is open.

*Prior art.* arXiv searches ("continuous functions" × "tenth problem"; "continuous selection" × p-adic) found nothing. The method is the p-adic version of ResolutionFallout/Decidability.md (manin-hilbert-open) Thm 1; the simplification is that total disconnectedness removes all monodromy, leaving one lsc-kernel step.

**Remark.** Picture in one variable over Q_p / C_p: H10 undecidable for Q_p[z] (Denef), entire functions over Q_p or C_p (Lipshitz–Pheidas; Garcia-Fritz–Pasten Thm 1.1); decidable for C(Z_p, Q_p) (Thm 3), Q_p{z}, Q_p[[z]] (Thm 2); open for the Tate algebra (3.2–3.3) and for locally analytic functions LA(Z_p, Q_p) (which reduces to finitely many Tate algebras of small balls). This is the opposite of the complex picture, where O(C) is open and C[z] undecidable.

### 3.2 Proposition 4 (Pell on the closed disc). PROVED

Let K be complete non-archimedean, char K ≠ 2, residue characteristic ≠ 2, K⟨z⟩ the Tate algebra. For every λ ∈ K with 0 < |λ| < 1 there is a solution (F_λ, G_λ) ∈ K⟨z⟩² of F² − (z² − 1)G² = 1 that is not polynomial, and λ ↦ F_λ + wG_λ is injective.

*Proof.* Let S = K⟨u, u^{−1}⟩ = {Σ_{n∈Z} a_n u^n : a_n → 0} (functions on |u| = 1), with Gauss norm, and the involution ι(u) = u^{−1}. Define φ: K⟨z⟩ → S by z ↦ (u + u^{−1})/2; it is a continuous K-algebra map because ‖(u + u^{−1})/2‖ = 1. Put w = (u − u^{−1})/2; then w² = ((u + u^{−1})² − 4)/4 = φ(z² − 1).
- *φ is injective.* If f ≠ 0, f has finitely many zeros in the closed unit disc over the completed algebraic closure (Weierstrass preparation), while (u + u^{−1})/2 takes infinitely many values there as u runs over roots of unity of order prime to p. So φ(f) ≠ 0.
- *Even and odd parts.* Chebyshev: u^n + u^{−n} = 2T_n((u+u^{−1})/2) and u^n − u^{−n} = (u − u^{−1})U_{n−1}((u+u^{−1})/2), with T_n, U_{n−1} ∈ Z[z], so of Gauss norm ≤ 1. If h = Σ a_n u^n ∈ S has ι(h) = h, then h = φ(a_0 + Σ_{n≥1} 2a_nT_n), the series converging in K⟨z⟩ since |a_n| → 0. If ι(h) = −h, then h = (u − u^{−1})φ(Σ_{n≥1} a_nU_{n−1}) = w·φ(2Σ a_nU_{n−1}).
- *Units.* η = 1 + λu is a unit of S (inverse Σ(−λu)^k), and so is ι(η). Put ε = η/ι(η); then ε·ι(ε) = 1. By the previous point, ε + ι(ε) = 2φ(F) and ε − ι(ε) = 2wφ(G) with F, G ∈ K⟨z⟩, so ε = φ(F) + wφ(G), ι(ε) = φ(F) − wφ(G), and 1 = ε ι(ε) = φ(F² − (z² − 1)G²). By injectivity F² − (z² − 1)G² = 1.
- *Not polynomial.* If F, G ∈ K[z] then ε ∈ K[u, u^{−1}]. But ε = u(1 + λu)/(u + λ); equality (u + λ)ε = u(1 + λu) of Laurent polynomials would force u + λ | u(1 + λu), i.e. −λ(1 − λ²) = 0, impossible for 0 < |λ| < 1. Distinct λ give distinct ε (compare poles), hence distinct solutions. ∎

*Kill.* The entire-function undecidability proofs (Lipshitz–Pheidas for C_p; Garcia-Fritz–Pasten Thm 4.1, `arXiv:1411.7109` l.626-640) rest on "all entire solutions of X² − (t² − 1)Y² = 1 are polynomials". On the closed disc this is false in every characteristic ≠ 2 with residue characteristic ≠ 2. The underlying reason: entire functions have only constant units, affinoid algebras have many (1 + small). Not proved here but expected by the same argument: every connected affinoid domain of the line meeting both branch points behaves the same way, so Pell-based Denef reductions should fail for affinoid algebras in general.

### 3.3 Proposition 5 (the positive half for the Tate algebra). PROVED given Popescu

Let (O_0, π) = (Z_(p), p) or (F_q[s]_(s), s), K = completion of Frac O_0 (Q_p or F_q((s))). The set of finite systems over O_0[z] solvable in K⟨z⟩ is c.e.

*Cited.* (P) Artin approximation for henselian pairs: if (A, I) is a henselian pair, A Noetherian, and A → Â (I-adic completion) is regular, every finite polynomial system over A solvable in Â is solvable in A (Popescu; Stacks Project, chapter "Smoothing ring maps", section on approximation for henselian pairs). (G) For a Noetherian G-ring, the henselization along an ideal is a Noetherian G-ring, and A → Â is regular for a Noetherian G-ring (Greco; Stacks, "More on Algebra"). Both (P) and (G) are cited by content and were not re-read; they are the weakest inputs of this proposition.

*Proof.* A_0 = O_0[z] is excellent. Let A be its henselization along (π). By (G), A is Noetherian and A → Â is regular; Â = π-adic completion of A_0 = O_K⟨z⟩. A solution y ∈ K⟨z⟩^n has bounded coefficients, so π^k y ∈ O_K⟨z⟩^n for some k. Then y' = π^k y solves the system P^{(k)}(z, y') := π^{k·deg P}P(z, π^{−k}y') = 0, which has coefficients in A_0. By (P) it has a solution in A, hence the original system has a solution π^{−k}y'' in A[1/π] ⊆ K⟨z⟩. Conversely solutions in A[1/π] are solutions in K⟨z⟩. A is a filtered colimit of étale A_0-algebras B with A_0/π ≅ B/πB, which can be enumerated with presentations; enumerate (k, B, candidate solution in B) and check. ∎

Whether the complement is c.e. is OPEN (O2 below).

### 3.4 Corollary 6 (entire functions). PROVED on cited

Let R be an integral domain with a non-archimedean absolute value and A_R its ring of entire functions in t (Garcia-Fritz–Pasten's notation, `arXiv:1411.7109` l.65-75). Z is positive-existentially interpretable in A_R over {0, 1, +, ·, t} (GFP Thm 5.1 for char 0, Thm 1.2 for char p > 0, uniform in R). Since H10(Z) is undecidable with 11 unknowns (Sun), there is n_0 (depending on the interpretation, not computed here) with H10_{n_0}(A_R) undecidable; by first-pass Prop 8, BLIN_{n_0+1}(A_R) is undecidable. Also undecidable for H_n(A_R), n large (products encode monomials). In characteristic p > 0 this holds uniformly over all such R (GFP Thm 1.3). ∎

---

## 4. The ring F_q[T]

### 4.1 Proposition 7 (closed systems drop a product). PROVED

The proof of ThreeProductSystemsStrata Thm 1 (`manin-hilbert-open-20261207/pub/ThreeProductSystemsStrata/Proof.md` §1) transfers to A = F_q[T] with |·| replaced by degree. Normal form: a_i(y)b_i(y) = μ_i(v(y)), v affine injective, all coordinates of v in (1/D)A. Let c_0, c_1 bound the degrees of the constants and coefficients of the μ_i. If v = 0, check directly. Otherwise let M = max deg v_j over nonzero v_j, so M ≥ −deg D, and pick v_j of degree M; it is a factor in some constraint i with partner w. If w ≠ 0 then deg w = deg μ_i(v) − M ≤ max(c_0 − M, c_1) ≤ max(c_0 + deg D, c_1) =: β. So Dw ∈ A has degree ≤ β + deg D, and there are finitely many choices (F_q finite), including w = 0. For each (argument, value θ) add the linear equation w = θ; constraint i becomes linear, leaving an H_{n−1}(A) instance. ∎ Unlike Z, no archimedean ordering is used; over k[T] with k infinite the same argument gives "partner of bounded degree", which is not a finite set.

### 4.2 Proposition 8 (Theorem A over F_q[T]: what transfers). Reduction PROVED; KILL of the Thue step

Run the proof of FewLeftUnknowns Theorem A over A = F_q[T] (Euclidean, finite residue rings, finite unit group F_q^×).
- Lemma A.1 (Heger): Smith normal form over a PID. Transfers.
- Lemma A.2: Nullstellensatz over F_q(T), E ∈ A ∖ 0, periodicity modulo Q_E = ∏ ℓ^{v_ℓ(E)+1} over monic irreducibles ℓ. Transfers.
- Proof of Theorem A: content g of c has finitely many divisors up to the finite unit group; exceptional points are the F_q(T)-rational roots of D (factorization over F_q(T)); the reduction to D_1(a, b) = d with d | RE' and a congruence class mod Q. Transfers.
- Lemma A.3, cases deg F = 0 (SL_2(A) → SL_2(A/Q) is onto since A/Q is semilocal), two non-associate factors of degree ≤ 2 (finite intersection by resultant), linear L^e (periodicity on a line), quadratic P^e with q odd (norm equations in F_q[T][√D]: unit group finite or of rank 1 with computable fundamental unit, by continued fractions in F_q((1/T))). Transfer.
- **Case "some factor of degree ≥ 3 ⇒ finitely many solutions (Baker)": FALSE over F_p[T].** Let p ≥ 3, F(s, u) = T s^p − T s u^{p−1} + u^p, a_n = Σ_{k=0}^{n} T^{p^n − p^k}, b_n = T^{p^n}. Then F is irreducible of degree p (its dehomogenization Tx^p − Tx + 1 is Artin–Schreier, x^p − x = −1/T, pole of order 1 at T = 0), gcd(a_n, b_n) = 1 (a_n ≡ 1 mod T), and F(a_n, b_n) = T for all n ≥ 0.
  *Check.* α_n := a_n/b_n = Σ_{k≤n} T^{−p^k}, α_n^p − α_n = T^{−p^{n+1}} − T^{−1}, so Tα_n^p − Tα_n + 1 = T^{1−p^{n+1}} and F(a_n, b_n) = b_n^p·T^{1−p^{n+1}} = T. (Mahler's 1949 counterexample to Liouville-type bounds in characteristic p, written as a Thue equation.)
- Hence: BLIN_2(F_q[T]) is decidable if the following problem Thue_q is: given an irreducible binary form P over F_q[T] of degree ≥ 3, d ≠ 0, a modulus Q, a class mod Q and a finite set E, decide whether P(a, b) = d has a primitive solution in the class outside E. (Proof: Theorem A's proof with Lemma A.3's Thue case replaced by an oracle call; the case analysis is otherwise unchanged.) Thue_q is OPEN here. Known structure to try: by Mason's abc for function fields, non-p-th-power solutions have bounded height, so solutions should form finitely many Frobenius-type families; the congruence condition is periodic under Frobenius on A/Q. Not checked against Mason (LMS LN 96, 1984) or Schmidt (1978).

*Remark.* Over Z the Thue step costs Baker; over F_q[T] it is not even finite. The r = 2 frontier over F_q[T] is a characteristic-p Thue problem, not a Pell problem. For BLIN over F_q[t]: any undecidability attempt at small r should look at Frobenius families (a_n, b_n) of this Mahler type, since they are the only source of infinitely many solutions to high-degree norm-type equations.

---

## 5. third-pass Open 1 and 2

- **Open 1** (Th_∃ of R = ⋃ F_p[u]/(u^{p^n}) with constants). Remark, not proved: a one-variable sentence pulls back (ResolutionFallout/ValuedFieldsThirdPass.md Thm A1 translation) to conditions v(f(x)) ≥ 1, v(g(x)) < 1 on x ∈ O of F_p((t))^perf, i.e. to conditions on the distances v(x − α) to the finitely many algebraic roots α of f, g. Deciding it reduces to computing δ(α) = sup{v(x − α) : x ∈ F_p((t))^perf} for separable algebraic α, whether δ(α) is attained, and covering questions for finitely many balls (residue field F_p is finite, so finite covers by sub-balls do occur). For Artin–Schreier α (Prop A3 of ResolutionFallout/ValuedFieldsThirdPass.md) δ = 0, not attained. A general algorithm for δ(α) was not obtained. OPEN. Theorem 1 does not apply (R is not a field), and Theorem 2 does not apply (R is not of the form κ[[t]]).
- **Open 2** (T_aa(K)). No progress. Remark: by Theorem 1, BLIN/H_n questions over almost all completions are the existential part of T_aa, which ResolutionFallout/ModelTheoryRound2.md A1 already decides mod res; the open part of T_aa is not reached by bilinear problems.

---

## Kills (with reason and exchange)

1. Verbatim transfer of Theorem A to F_q[T] (§4.2): Thue finiteness fails (Mahler form). Consequence: r = 2 over F_q[T] is a Frobenius-family problem.
2. Pell route for affinoid algebras (§3.2): non-polynomial norm-one units. Consequence: any undecidability proof for K⟨z⟩ must use something other than unit-poor Pell equations; conversely affinoid algebras look closer to the decidable side (Prop 5 gives the positive half).
3. Local–global for BLIN_3 / H_3 over F_q(t) (Kill 1.4). Consequence: field-level r = 3 is Sha/BSD.
4. C(O_{C_p}, C_p) by the Theorem 3 method: no definable Skolem functions in ACVF. C(F_q[[s]], F_q((s))): needs the full theory of (F_q((s)), s).
5. "Resolution helps BLIN_3 / H_3 over F_q(t)": no. The obstruction is two-variable arithmetic (curves), where resolution is classical.

## Remarks for related questions

- Other fourth-pass notes: Theorem 1 converts any statement "decidable ∃_n-theory" into "decidable BLIN_{n+1} and H_n" over that field; e.g. the function-field Hasse-principle results feed BLIN/H_n only through ∃_n.
- Manin project: the four-way contrast Z (r = 3 open: integral points), F_q[T] (r = 2 open: char-p Thue), F_q(t) (r = 3 open: Sha), K_P (r ≤ 5 unconditional, all r mod res) locates each threshold precisely.
- Function-ring decidability questions: Theorem 3 is the p-adic analogue of the C(C,C) theorem; Prop 4 shows the closed disc behaves unlike entire functions; Theorem 2 settles analytic germs.

## Open (ranked)

1. **Th_∃2(F_q(t))** (equivalently BLIN_3(F_q(t))): beyond Sha, needs effective Mordell in char p (Szpiro/Kim, third-pass G3) for genus ≥ 2.
2. **H10 for the Tate algebra K⟨z⟩**: is the complement of Prop 5's c.e. set c.e.? Candidate tool: the decidable continuous case (Thm 3) plus reduction mod π to (O_K/π)[z] (where H10 is undecidable, Denef) — the interplay is unclear.
3. **Thue_q over F_q[T]** (§4.2), hence BLIN_2(F_q[T]).
4. H10 over C(Z_p^m, Q_p) for m ≥ 2: the lsc-kernel may need m derivative steps; the generic-lsc lemma holds, the finiteness step does not transfer as written.
5. H10 for locally analytic functions LA(Z_p, Q_p), and for C(F_q[[s]], F_q((s))).
6. third-pass Open 1: algorithm for δ(α) = dist(α, F_p((t))^perf).
7. The fixed r_0 in Cor 6 (count GFP's interpretation overhead).
