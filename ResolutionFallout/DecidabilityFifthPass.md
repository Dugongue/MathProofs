# Small existential theories over F_q(t), the Tate algebra, and bilinear systems over F_q[T] (fifth pass)

Informal proofs, self-checked, not audited. Literature in a cited source. Notation as in ResolutionFallout/DecidabilityFourthPass.md: K = F_q(t) (or F_q(T)), A = F_q[T], BLIN_r, H10, Th_∃n. No Resolution input anywhere in this file.

## Corrections to the fourth pass (stated first)

1. **ResolutionFallout/DecidabilityFourthPass.md §4.2 (reduction of BLIN_2(F_q[T]) to Thue_q) has a gap for q even.** The quadratic step of Lemma A.3 was transferred "with q odd" (norm equations in F_q[T][√D]) and Thue_q covers only degree ≥ 3. For q even an irreducible quadratic form can be inseparable (s² − γt², γ ∉ K²) or Artin–Schreier; neither case was covered, so the claimed reduction was incomplete for q even. Closed below (Theorem 2.3 covers all q).
2. **ResolutionFallout/DecidabilityFourthPass.md §3.2 Kill 2, exchange sentence "affinoid algebras look closer to the decidable side": false.** H10 of the Tate algebra is undecidable (Theorem 1.2). Proposition 4 itself (non-polynomial Pell solutions) is correct; only the heuristic is wrong.

## Results

| # | Result | Status | § |
|---|---|---|---|
| 1 | The unit ball O_K⟨z⟩ is existentially definable in K⟨z⟩ (K complete discretely valued, any characteristic); O_K⟨z⟩/π = k[z]. Hence H10(k[z_1..z_m]) ≤_m H10(K⟨z_1..z_m⟩). | PROVED | 1 |
| 2 | H10 over K⟨z_1..z_m⟩ is UNDECIDABLE for every complete discretely valued K (Q_p, its finite extensions, F_q((s)), C((s)), …). With ResolutionFallout/DecidabilityFourthPass.md Prop 5: for K = Q_p, F_q((s)) the solvable set is c.e. and its **complement is not c.e.** (fourth-pass Open 2 settled negatively). | PROVED given Denef 1978/1979 | 1 |
| 3 | Lemma F: for c_j, w_j in a global function field L, {e ≥ 0 : c_0 + Σ c_j w_j^{p^e} = 0} is effectively eventually periodic. | PROVED | 2.1 |
| 4 | Char-p Thue problem decidable: for P ∈ F_q[T][x,y] irreducible, d ≠ 0, modulus, class, exclusion set, one decides emptiness and infiniteness of the primitive solution set; it is a finite set plus finitely many Frobenius families (or unit orbits) indexed by eventually periodic sets. Mahler's family is one such Frobenius family. | PROVED given Mason–Silverman | 2.2–2.4 |
| 5 | **BLIN_2(F_q[T]) is decidable, every q, uniformly.** (fourth-pass Open 3, second half.) | PROVED given Mason–Silverman + ResolutionFallout/DecidabilityFourthPass.md §4.2 transfer | 2.5 |
| 6 | Isotrivial smooth curves of genus ≥ 2 over F_q(t): "X(K) ⊄ S" decidable (Frobenius cancellation + de Franchis degree bound). | PROVED | 3.3 |
| 7 | Non-conservative curves (genus changes under inseparable extension): X(K) (finite by Voloch) is computable when the absolute genus is ≠ 1; for absolute genus 1, computable given (Rk) and (Loc). Includes a new δ-argument for Voloch's degree-divisible-by-p case. | PROVED given Voloch 1991 + (H) | 3.4 |
| 8 | **Th_∃2(F_q(t)) ≡_T Rk ⊕ Loc**, uniformly in q, where Rk = "is rank E(K) > 0" (E/K elliptic) and Loc = "does a genus-one curve over K have a K-point". Same for BLIN_3(F_q(t)). | PROVED given (H) (effective height bound, Szpiro/Kim) and Voloch 1991 | 3.1–3.5 |
| 9 | Unconditional decidable fragments: all ∃_2-sentences whose curves have no component of absolute genus 1; also genus-one components whose Jacobian has a rational elliptic surface (Sha = 0, rank by Shioda–Tate). Rk decidable for every E with finite Sha (rational, K3, constant/isotrivial, dominated by products of curves). | PROVED given cited | 3.6 |
| 10 | Th_∃2(F_q(t)) and BLIN_3(F_q(t)) decidable if (T) Tate's conjecture holds for all elliptic surfaces over F_q and (M_p) Manin's theorem (Brauer–Manin is the only obstruction for genus-one curves with finite Sha of the Jacobian) holds for p-primary classes. The prime-to-p part of Loc needs only (T). | CONDITIONAL | 3.6 |

Kills: §4. Open: end.

---

## 1. H10 over the Tate algebra is undecidable

Setting. K is complete for a discrete valuation v (normalized, v(K^×) = Z), O its valuation ring, π a uniformizer, k = O/π. K⟨z⟩ = K⟨z_1,…,z_m⟩ = power series Σ a_α z^α with a_α → 0, Gauss norm ‖·‖; O⟨z⟩ = {‖f‖ ≤ 1}. Coefficients: a computable subring O_0 ⊆ O containing π, whose reduction is a computable subfield k_0 ⊆ k, with a computable section k_0 → O_0 (examples: (Q_p, Z, F_p), (F_q((s)), F_q[s], F_q), (C((s)), Q̄[s], Q̄)). This is the coefficient convention of ResolutionFallout/DecidabilityFourthPass.md Prop 5.

### Lemma 1.1 (the unit ball is existential). PROVED

Let ℓ ∈ {2, 3} with ℓ ≠ char k. For f ∈ K⟨z⟩: ‖f‖ ≤ 1 ⟺ ∃g ∈ K⟨z⟩ with g^ℓ = 1 + π f^ℓ.

*Proof.* (⇒) u := πf^ℓ has ‖u‖ ≤ |π| < 1. The binomial coefficients binom(1/ℓ, j) lie in Z[1/ℓ]; their images lie in O because ℓ is a unit in O (ℓ ≠ char k; in characteristic p > 0 read them in F_p, where ℓ is invertible). So g := Σ_j binom(1/ℓ, j) u^j converges in O⟨z⟩ (terms of norm ≤ |π|^j), and g^ℓ = 1 + u because (Σ binom(1/ℓ,j) X^j)^ℓ = 1 + X in Z[1/ℓ][[X]].
(⇐) Suppose ‖f‖ = |π|^{−n} with n ≥ 1. Write f = π^{−n} f_0 with f_0 ∈ O⟨z⟩ and f̄_0 ≠ 0 in k[z] (only finitely many coefficients of f_0 are nonzero mod π). Choose a finite extension k'/k and ā ∈ k'^m with f̄_0(ā) ≠ 0 (k' = k if k is infinite; if k is finite, k' large enough, and k'/k is separable). Let K'/K be the unramified extension with residue field k' and a ∈ O_{K'}^m a lift of ā. Evaluation f ↦ f(a) is a ring homomorphism K⟨z⟩ → K' (|a_i| ≤ 1). Then f_0(a) ≡ f̄_0(ā) ≢ 0 mod π, so v(f(a)) = −n and v(π f(a)^ℓ) = 1 − ℓn < 0, hence v(1 + π f(a)^ℓ) = 1 − ℓn, which is not divisible by ℓ. But g(a)^ℓ = 1 + π f(a)^ℓ and v(K'^×) = Z, so ℓ divides it. Contradiction. ∎

Every characteristic is covered: if char k = 2 take ℓ = 3, otherwise ℓ = 2 (this includes equal characteristic 2, e.g. F_{2^a}((s)), where squares fail but cubes work).

### Theorem 1.2. PROVED given Denef

H10(k[z_1,…,z_m]) with coefficients in k_0[z] is many-one reducible to H10(K⟨z_1,…,z_m⟩) with coefficients in O_0[z]. Consequently H10(K⟨z⟩) is undecidable whenever H10(k[z]) is, which holds for every field k: char k = 0 by Denef (Trans. AMS 242, 1978: R[t] for every integral domain R of characteristic 0, coefficient t), char k = p > 0 by Denef (Logic Colloquium '78, 1979: R[t], R of characteristic p; the char-2 coverage of that paper was not re-read, see Open 6). In particular H10 is undecidable over Q_p⟨z⟩, F_q((s))⟨z⟩, C((s))⟨z⟩, and over K⟨z_1,…,z_m⟩ for all m ≥ 1 (Denef applies to R[z_1] with R = k[z_2,…,z_m]).

*Proof.* Given P_1, …, P_J ∈ k_0[z][y_1,…,y_n], lift the coefficients through the section to P̃_j ∈ O_0[z][y]. Let Σ be the system in unknowns y_i, h_j, g_i, g'_j:

 g_i^ℓ = 1 + π y_i^ℓ (i ≤ n), g'_j{}^ℓ = 1 + π h_j^ℓ (j ≤ J), P̃_j(z, y) = π h_j (j ≤ J).

If ȳ ∈ k[z]^n solves the P_j, lift ȳ coefficientwise to y ∈ O_0[z]^n. P̃_j(z, y) reduces to P_j(z, ȳ) = 0, so h_j := P̃_j(z,y)/π ∈ O[z] ⊆ O⟨z⟩, and Lemma 1.1 (⇒) gives the g's. Conversely, a solution of Σ in K⟨z⟩ has y_i, h_j ∈ O⟨z⟩ by Lemma 1.1 (⇐). The reduction map O⟨z⟩ → O⟨z⟩/πO⟨z⟩ is onto k[z] (coefficients tend to 0, so only finitely many are nonzero mod π) with kernel πO⟨z⟩. Reducing P̃_j(z,y) = πh_j gives P_j(z, ȳ) = 0. ∎

### Corollary 1.3 (fourth-pass Open 2, Tate-algebra half). PROVED given Denef + ResolutionFallout/DecidabilityFourthPass.md Prop 5

For (K, O_0) = (Q_p, Z_(p)) or (F_q((s)), F_q[s]_(s)), the set of systems over O_0[z] solvable in K⟨z⟩ is c.e. (ResolutionFallout/DecidabilityFourthPass.md Prop 5, Popescu) and not decidable (Theorem 1.2), so its complement is **not** c.e.

*Remarks.* (i) The mechanism is good reduction, not Pell: K⟨z⟩ has many units (ResolutionFallout/DecidabilityFourthPass.md Prop 4), but the definable unit ball and the reduction map hand the whole Diophantine problem of k[z] over. (ii) The same proof works for any affinoid algebra with a definable "good reduction" whose reduction ring has undecidable H10. (iii) C_p⟨z⟩: Lemma 1.1 fails (|C_p^×| divisible, every element of C_p is a square); OPEN. (iv) Locally analytic LA(Z_p, Q_p): the unit ball is definable by the same formula (pointwise square roots are locally analytic), but the reduction is the ring of locally constant functions Z_p → F_p, which is von Neumann regular; the method gives nothing. OPEN. (v) Contrast: C(Z_p, Q_p) decidable (ResolutionFallout/DecidabilityFourthPass.md Thm 3), Q_p{z} and Q_p[[z]] decidable (ResolutionFallout/DecidabilityFourthPass.md Thm 2), Q_p⟨z⟩ undecidable, Q_p[z] undecidable (Denef), entire functions over C_p undecidable (Lipshitz–Pheidas). So in one non-archimedean variable the line is: radius-unspecified germs decidable, closed disc and everything larger undecidable.

*Prior art.* arXiv search "Tate algebra" × Diophantine/tenth: nothing found. The argument is short; it may be folklore. No priority claimed beyond the ResolutionFallout/DecidabilityFourthPass.md open item.

*Remark.* Any ring with an existentially definable ideal-adic unit ball whose residue ring is a polynomial ring inherits Denef's undecidability. Kills the ResolutionFallout/DecidabilityFourthPass.md heuristic for affinoids. BLIN_r(K⟨z⟩) undecidable for r ≥ r_0 (first-pass Prop 8).

---

## 2. The characteristic-p Thue problem and BLIN_2(F_q[T])

### 2.1 Lemma F (Frobenius-exponent equations). PROVED

Let L be a global function field with constant field F_{q'}, T ∈ L separating (L/F_q(T) finite separable). Given c_0, …, c_m, w_1, …, w_m ∈ L, the set Z = {e ≥ 0 : c_0 + Σ_{j=1}^m c_j w_j^{p^e} = 0} is effectively eventually periodic: one computes e_1, Π ≥ 1 and Z ∩ [0, e_1 + Π) with Z ∩ [e_1, ∞) Π-periodic.

*Proof.* Since L/F_q(T) is separable and L has transcendence degree 1 over a perfect field, [L : L^p] = p and {1, T, …, T^{p−1}} is a basis of L over L^p. Define C_i: L → L (0 ≤ i < p) by x = Σ_i C_i(x)^p T^i. Each C_i is additive with C_i(y^p x) = y C_i(x). Iterating, for a word ω = (i_1, …, i_e) put C_ω = C_{i_e} ∘ ⋯ ∘ C_{i_1} and n(ω) = Σ_s i_s p^{s−1}; then x = Σ_{|ω|=e} C_ω(x)^{p^e} T^{n(ω)}, and {T^n : 0 ≤ n < p^e} is a basis of L over L^{p^e}. Hence

 c_0 + Σ_j c_j w_j^{p^e} = Σ_{|ω|=e} T^{n(ω)} (C_ω(c_0) + Σ_j C_ω(c_j) w_j)^{p^e},

and by linear independence e ∈ Z iff ℓ_v(w) := v_0 + Σ_j v_j w_j = 0 for every v in R_e := {(C_ω(c_0), …, C_ω(c_m)) : |ω| = e}. Note R_{e+1} = Ψ(R_e), Ψ(R) := {(C_i(v_0), …, C_i(v_m)) : v ∈ R, i < p}.

*Shrinking.* Let 𝒞 be the Cartier operator on differentials: 𝒞(y^p ω) = y𝒞(ω), 𝒞(dy) = 0, 𝒞(y^{p−1}dy) = dy. Since 𝒞(T^j dT) = T^{(j+1)/p − 1}dT if p | j + 1 and 0 otherwise, 𝒞(x T^{p−1−i} dT) = Σ_{i'} C_{i'}(x) 𝒞(T^{i'+p−1−i}dT) = C_i(x) dT. In a local parameter at a place P (residue field perfect), 𝒞 sends a differential of order ≥ μ to one of order ≥ ⌈(μ+1)/p⌉ − 1. Let Σ_T be the finite set of poles of T and zeros and poles of dT. For P ∉ Σ_T: if v_P(x) ≥ 0 then v_P(C_i x) ≥ 0, and if v_P(x) ≥ −N (N ≥ 1) then v_P(C_i x) ≥ ⌈(1 − N)/p⌉ − 1, so pole orders N ↦ N' ≤ 1 + ⌊(N − 1)/p⌋, reaching ≤ 1 after O(log N) steps and staying there. For P ∈ Σ_T the same computation with the bounded shifts v_P(T^{p−1−i}), v_P(dT) gives N' ≤ (N + a_P)/p + b_P with computable constants, so N enters [0, M_P], M_P := ⌈(a_P + p b_P)/(p−1)⌉ + 1, after finitely many steps and stays. Let D* = Σ_{P ∈ Σ_T} M_P P + Σ_{P ∈ poles(c)} P. There is a computable e_0 with C_ω(c_j) ∈ L(D*) for all j and |ω| ≥ e_0. L(D*) is a finite-dimensional F_{q'}-space, hence a finite set Φ.

*Periodicity.* For e ≥ e_0, R_e ⊆ Φ^{m+1}, and R_{e+1} = Ψ(R_e) is a deterministic map on the finite set of subsets of Φ^{m+1}; so (R_e)_{e≥e_0} is eventually periodic, and e_1, Π are found by computing R_e until a repetition. Membership of e in Z depends only on R_e. ∎

(The C_i are computable: x ↦ 𝒞(xT^{p−1−i}dT)/dT is linear algebra in a presentation of L. Derksen–Masser, arXiv 1010.4519, give an effective description of V ∩ G^n for linear V and finitely generated G in characteristic p, which also implies Lemma F; the proof above is self-contained.)

### 2.2 Set-up and reduction to a separable form

Problem Thue*: given a binary form P ∈ A[x,y] irreducible over K, d ∈ A ∖ 0, Q ∈ A ∖ 0, a class (a_0,b_0) mod Q and a finite E ⊂ A², decide whether S := {(a,b) ∈ A² : gcd(a,b) = 1, (a,b) ≡ (a_0,b_0) mod Q, P(a,b) = d, (a,b) ∉ E} is empty, and whether it is infinite.

If y | P then P = cy and S is decided by linear algebra (ResolutionFallout/DecidabilityFourthPass.md §4.2 linear case). Otherwise P(x,1) is irreducible of degree n, so P(x,1) = h(x^{p^k}) with h separable irreducible, and P(x,y) = g(x^{p^k}, y^{p^k}) with g ∈ A[x,y] a separable irreducible form of degree r = n/p^k (coefficients of P and g coincide). The map (a,b) ↦ (A,B) := (a^{p^k}, b^{p^k}) is a bijection from A² onto (A^{p^k})² = A² ∩ (K^{p^k})². It preserves primitivity (A is a UFD), and (a,b) ≡ (a_0,b_0) mod Q iff (A,B) ≡ (a_0^{p^k}, b_0^{p^k}) mod Q^{p^k}, since (a − a_0)^{p^k} = A − a_0^{p^k} and Q | (a − a_0) iff Q^{p^k} | (a − a_0)^{p^k}. So S corresponds to

 S' = {(A,B) primitive, g(A,B) = d, (A,B) ≡ class mod Q^{p^k}, A, B ∈ K^{p^k}, not in E'}.

Let α_1, …, α_r be the roots of g(x,1), L = K(α_1, …, α_r) (Galois, separable over K, so T is separating in L and K ∩ L^{p^k} = K^{p^k} by linear disjointness of K and L^{p^k} over K^{p^k}).

### 2.3 Cases r = 1 and r = 2

*r = 1* (then k ≥ 1, since P is not linear here): g = γ_1 x − γ_2 y with γ_1, γ_2 ∈ A coprime and γ_2/γ_1 ∉ K^p (otherwise P = γ_1 x^{p^k} − γ_2 y^{p^k} would be reducible). Put A' = a^{p^{k−1}}, B' = b^{p^{k−1}}. Expanding γ_i = Σ_j γ_{ij}^p T^j and d = Σ_j d_j^p T^j in the basis {T^j} of K over K^p, the equation γ_1 A'^p − γ_2 B'^p = d is equivalent to γ_{1j}A' − γ_{2j}B' = d_j for all j < p. The vectors (γ_{1j})_j, (γ_{2j})_j are K-linearly independent (γ_1, γ_2 are K^p-independent), so (A', B') is unique if it exists: |S| ≤ 1, computed.

*r = 2.* β := g_0(A − α_1 B), where g_0 is the leading coefficient of g(x,1), lies in the order O = A[g_0 α_1] of the quadratic separable extension L (any q; Artin–Schreier when q is even), and N_{L/K}(β) = g_0 g(A,B) = g_0 d. The ideals of O of norm g_0 d are finitely many and computable; principality is decidable, and generators are determined up to O^×, which has rank #(places of L over ∞) − 1 ≤ 1, with a computable generator ε if the rank is 1 (bounded-height search; the bound comes from the class-number-times-regulator value of the computable L-polynomial). So the solutions (A,B) of g(A,B) = d form finitely many orbits β_j ε^m (times the finite group of torsion units), with A_m, B_m linear in (β_j ε^m, its conjugate). Multiplication by a unit acts on (A,B) by a matrix in GL_2(A), so gcd(A,B) is constant on an orbit, and the class mod Q^{p^k} is periodic in m (ε has finite order in (O/Q^{p^k}O)^×).
- k = 0: test one period of m per orbit; an orbit with ε of infinite order that meets the class does so infinitely often, so the finite E is avoided. Decided.
- k ≥ 1: also need A_m, B_m ∈ L^{p^k}. Write A_m = c_1 ε^m + c_2 ε'^m (ε' the conjugate) and m = p^k m_1 + m_0 with 0 ≤ m_0 < p^k. With Y = ε^{m_1}, Y' = ε'^{m_1} = ν^{m_1}/Y (ν = N(ε) ∈ F_q^×), and C^{(k)}_n the coordinates for the basis {T^n} of L over L^{p^k}, A_m ∈ L^{p^k} iff C^{(k)}_n(c_1ε^{m_0}) Y + C^{(k)}_n(c_2ε'^{m_0}) Y' = 0 for 0 < n < p^k, i.e. γ_n Y² + γ'_n ν^{m_1} = 0. If some γ_n ≠ 0, then ε^{2m_1} lies in a set of at most q − 1 values, so (ε non-torsion) only finitely many computable m_1 qualify; if all γ_n = 0 the condition is "all γ'_n = 0", true for all m_1 or none. Same for B_m. So for each orbit and each m_0 the good m_1 form a computable finite set or all of N, intersected with the periodic class condition. Decided.

### 2.4 Case r ≥ 3 (the Thue case proper)

Let S_L be the set of places of L over ∞ and over the primes dividing g_0 · d · disc(g). For 𝔓 ∉ S_L, the α_i are 𝔓-integral with pairwise differences 𝔓-units. For (A,B) ∈ S' with B ≠ 0 (B = 0 forces A ∈ F_q^×: finitely many) put x = A/B and β_i = A − α_i B. Each β_i is S_L-integral and g_0 ∏ β_i = d is an S_L-unit, so every β_i ∈ O_{L,S_L}^×.

*Unit equation.* For distinct i, j, l the Siegel identity (α_j − α_l)β_i + (α_l − α_i)β_j + (α_i − α_j)β_l = 0 gives u + v = 1 with u = −(α_j − α_l)β_i/((α_i − α_j)β_l), v = −(α_l − α_i)β_j/((α_i − α_j)β_l), both in O_{L,S_L}^×. Let U be the solution set of u + v = 1 in O_{L,S_L}^×. By Mason and Silverman (as quoted in Koymans–Pagano, a cited source l.25-32), u ∉ L^p implies H_L(u) ≤ χ(S_L) + 2g_L − 2. If u ∈ L^p is non-constant, then u = w^p and v = (1 − w)^p with w, 1 − w ∈ O_{L,S_L}^× (valuations divide by p) and H(w) = H(u)/p. So U = U_c ∪ {u_0^{p^e} : u_0 ∈ U_0, e ≥ 0}, where U_c (constant solutions) is finite and U_0 = {u ∈ U : u ∉ L^p} is finite and computable: its elements lie in the finite F_{q'}-space L(B·Σ_{P∈S_L}P), B = χ(S_L) + 2g_L − 2, which is enumerated and tested.

*Parametrization.* Fix (i,j,l) = (1,2,3), so u = λ(x − α_1)/(x − α_3) with λ := −(α_2 − α_3)/(α_1 − α_2). With κ := λ^{−1}, (x − α_1)/(x − α_3) = κu gives x = μ(u) := (α_1 − κα_3 u)/(1 − κu), a Möbius map of determinant κ(α_1 − α_3) ≠ 0. So every solution has x ∈ μ(U_c) (finitely many, tested directly) or x = x_e := μ(u_0^{p^e}) for some u_0 ∈ U_0, e ≥ 0. Fix u_0. Conversely, x_e gives a point of S' iff:
- (C1) x_e ∈ K: for each σ ∈ Gal(L/K), clearing denominators in σ(x_e) = x_e gives c_0 + c_1 Y + c_2 Y' + c_3 YY' = 0 with Y = u_0^{p^e}, Y' = σ(u_0)^{p^e}, YY' = (u_0σ(u_0))^{p^e}: a Lemma F set (the degenerate e with 1 − κY = 0 is at most one value).
- (C1') x_e ∈ L^{p^k} (then x_e ∈ K^{p^k}, and the primitive representative (A,B) of x_e, unique up to F_q^× = (F_q^×)^{p^k}, has A, B ∈ A^{p^k}). For e ≥ k put Y = u_0^{p^{e−k}}; expand the Möbius coefficients a, b, c, d of μ in the basis {T^n} over L^{p^k}; x_e = z^{p^k} iff (c_n Y + d_n) z = a_n Y + b_n for all n. If c_n Y + d_n ≠ 0 for some n this determines z and the remaining conditions are (c_{n'}Y + d_{n'})(a_nY + b_n) = (a_{n'}Y + b_{n'})(c_nY + d_n), quadratic in Y, i.e. Lemma F equations in w = u_0, u_0² with exponent e − k. So (C1') is a finite Boolean combination of Lemma F sets; e < k is checked directly.
- (C2a) all β_i/β_1 ∈ O_{L,S_L}^× (i = 4, …, r). Given that β_2/β_1, β_3/β_1 are S_L-units (true on the family), β_i/β_1 is an S_L-unit iff u^{(i)}(x_e) ∈ U, where u^{(i)} is the Siegel ratio for the triple (1, 2, i) (then its partner v^{(i)} is automatically an S_L-unit). Now u^{(i)}(x_e) = ψ_i(u_0^{p^e}) with ψ_i ∈ PGL_2(L), and |h(ψ_i(y)) − h(y)| ≤ C_i (computable). If ψ_i(u_0^{p^e}) = w^{p^f} with w ∈ U_0 then |p^f H(w) − p^e H(u_0)| ≤ C_i, so for e beyond a computable e* either no f works or f = e + δ_w with δ_w determined by H(w)p^{δ_w} = H(u_0); then the condition ψ_i(u_0^{p^e}) = (w^{p^{δ_w}})^{p^e} (for δ_w < 0, shift e) is a Lemma F equation in u_0, w', u_0w'. Membership in U_c happens for finitely many e (distinct u_0^{p^e}). So (C2a) is eventually a finite union of Lemma F sets.
- (C2b) Given (C2a) and primitivity, g(A,B) is supported on the finitely many primes ℓ of A below S_L. Proof: for 𝔓 ∉ S_L all v_𝔓(β_i) equal a common w ≥ 0; if w > 0 then (α_1 − α_2)B = β_2 − β_1 ∈ 𝔓, so B ∈ 𝔓, then A ∈ 𝔓, contradicting gcd(A,B) = 1. So g(A,B) = λd with λ ∈ F_q^× iff v_ℓ(g(A,B)) = v_ℓ(d) for those ℓ and the leading coefficient matches. These are conditions on x_e modulo ℓ^{v_ℓ(d)+1} in P^1, and on the leading coefficient of x_e in K_∞. They are eventually periodic in e: at a place 𝔔 of L, u_0^{p^e} → 0 or ∞ if v_𝔔(u_0) ≠ 0, and if u_0 is a 𝔔-unit, u_0^{p^e} mod 𝔔^N is eventually periodic (the p-power map kills the pro-p part of (O/𝔔^N)^× and permutes the rest). μ is uniformly continuous on P^1(L_𝔔), so the class of x_e is eventually periodic, with computable bounds. The congruence mod Q^{p^k} and the choice of scalar (finitely many in F_q^×) are of the same kind.
- (C3) (A,B) ∉ E': finitely many e (the x_e are pairwise distinct).

A finite Boolean combination of effectively eventually periodic sets is effectively eventually periodic. So for each u_0 the good e form such a set with computable (e_1, Π). Test e < e_1 + Π directly by computing (A_e, B_e). S' is infinite iff some family has a good e in [e_1, e_1 + Π). ∎

### Theorem 2.4 (Thue_q). PROVED given Mason–Silverman

Thue* is decidable, uniformly in q. *Proof.* §2.2–2.4. ∎

Example: Mahler's equation T s^p − T s u^{p−1} + u^p = T (ResolutionFallout/DecidabilityFourthPass.md §4.2) has n = p, k = 0, r = p ≥ 3. Its solutions α_n = a_n/b_n satisfy α_{n+1} = α_n^p + 1/T, a Frobenius-affine recursion, which is the shape (C1)–(C2) predicts.

### Theorem 2.5 (BLIN_2(F_q[T]) decidable). PROVED given Mason–Silverman and ResolutionFallout/DecidabilityFourthPass.md §4.2

*Proof.* ResolutionFallout/DecidabilityFourthPass.md §4.2 transfers Theorem A of FewLeftUnknowns to A = F_q[T] (Smith form, Lemma A.2 periodicity, exceptional points, bounded value D_1(a,b) = d with finitely many d up to F_q^×). Lemma A.3 over A is: F = κ ∏ P_i^{e_i}, and S is the finite union over (d_i) with κ∏d_i^{e_i} = d of {P_i(a,b) = d_i ∀i}.
- deg F = 0: SL_2(A) → SL_2(A/Q) is onto (A/Q is finite, hence semilocal). Transfers.
- At least two non-associate P_i: a common factor h of P_1 − d_1 and P_2 − d_2 over K̄ would have top-degree part dividing both P_1 and P_2, which are coprime over K̄ (nonzero resultant). So h is constant, the two affine curves meet in finitely many points, computed by a resultant. Transfers in every characteristic.
- F = κP^e with one irreducible P: Thue* (Theorem 2.4), which covers linear, all quadratic (separable, inseparable, Artin–Schreier) and all higher-degree P. This removes the q-odd restriction of ResolutionFallout/DecidabilityFourthPass.md.
The "infinite ⇒ contains a non-exceptional point" step of Theorem A holds because the exceptional set is finite. ∎

*Remark.* Over F_q[T] the r = 2 threshold is decidable, as over Z, but for a different reason: over Z Baker gives finiteness; over F_q[T] finiteness fails (Mahler) and is replaced by "finite plus Frobenius families with eventually periodic index sets". Lemma F is the char-p replacement for Baker in any problem where Frobenius families occur (S-unit equations, Thue–Mahler, norm forms). The next threshold over F_q[T] is r = 3 (integral points on affine plane curves over F_q[T]): OPEN.

---

## 3. Th_∃2(F_q(t)) ≡_T Rk ⊕ Loc

K = F_q(t). Problems:
- (Rk) given an elliptic curve E/K (Weierstrass), decide whether rank E(K) > 0;
- (Loc) given a smooth projective genus-one curve C/K (any explicit model), decide whether C(K) ≠ ∅.

Cited inputs.
- (H) Effective Mordell for non-isotrivial curves: for smooth projective non-isotrivial X/K of genus ≥ 2 one can compute B(X) with h(P) ≤ B(X) for all P ∈ X(K). Sources: Szpiro (Astérisque 86, 1981) in characteristic p with a factor p^e, e the inseparability exponent of the moduli map (not re-read); Kim (Compositio 105, 1997) as quoted in Kim–Thakur–Voloch, a cited source l.~105-115: if the Kodaira–Spencer map is nonzero, h(P) ≤ (2g − 2)d(P) + O(h(P)^{1/2}) (g > 2), h(P) ≤ (2 + ε)d(P) + O(1) (g = 2), with d(P) = 2g_S − 2 for K-rational P. If KS = 0, the family is, after a finite separable extension adding level structure, a Frobenius pullback of a family over the same base, and X(K) embeds in the points of the descended curve over K^{1/p} ≅ K. After at most e steps KS ≠ 0. The effectivity of the O-constants is taken from these sources and **not re-derived**; this is the softest input of §3.
- (V) Voloch, Bull. SMF 119 (1991) 121–126, a cited source (read in full): Thm 1 (rational r with infinitely many r(a) ∈ K^p), Thm 2 (elliptic analogue), Thm 3 (non-conservative curves have finitely many K-points), and the tower X_n with K(X_n) = K·K(X)^{p^n}.
- (Con) Conics over global fields: a smooth conic has a K-point iff it has one at every place (Albert–Brauer–Hasse–Noether); at places of good reduction it does (Chevalley–Warning and Hensel). Decidable.
- (MW) Given rank E(K) = ρ, a basis of E(K) is computable: torsion is computable; ĥ is computable exactly with denominators dividing a computable N (Shioda's height formula), so non-torsion points have ĥ ≥ 1/N; search until ρ independent points (nonzero regulator R_Λ); then [E(K)/tors : Λ]² = R_Λ/R_E ≤ R_Λ γ_ρ^ρ N^ρ (Hermite), and the saturation is done by deciding divisibility of finitely many combinations (division points are computable).

### Theorem 3.1. PROVED given (H), (V), (Con), (MW)

Th_∃2(K) ≡_T Rk ⊕ Loc, uniformly in q. With ResolutionFallout/DecidabilityFourthPass.md Thm 1, BLIN_3(K) ≡_T Rk ⊕ Loc.

### 3.2 Reduction of a sentence to problems P(X, S)

Put σ in disjunctive normal form; a disjunct is ∃(x,y) (f_1 = ⋯ = f_k = 0 ∧ g ≠ 0). If all f_i = 0 it holds iff g ≢ 0 (K is infinite). Otherwise h = gcd f_i: if h is constant, V(f) is finite, and its K-points are computed by resultants and factorization over K. If not, V(f) = V(h) ∪ (finite). Factor h over K. For a factor h_j dividing g, skip it. For a factor not geometrically irreducible, its K-points lie on the intersection with a conjugate component, a finite set. For a geometrically integral h_j, C = V(h_j) is an affine curve; let X be the regular projective model (normalization of the projective closure; computable), ν: X → C̄. Then C(K) ∖ V(g) ≠ ∅ iff some K-rational singular point of C lies outside V(g) (finite check), or X(K) ⊄ S, where S = ν^{−1}(Sing C ∪ (C̄ ∖ C) ∪ V(g)) is a finite set of closed points. So it suffices to decide

 P(X, S): X regular, projective, geometrically integral over K, S finite: is X(K) ⊄ S?

with oracles for Rk and Loc. K-points of a regular curve are smooth points (regular plus rational residue field gives smooth). Let g be the genus of X relative to K and g' the absolute genus (genus of the normalization of X_{K̄}). X is conservative (g = g') iff X is smooth over K. This is decidable, and the Voloch tower X_n computes g'.

### 3.3 Conservative X

- g = 0: X is a conic. Decide X(K) ≠ ∅ by (Con); if nonempty, X ≅ P^1 and X(K) is infinite, so the answer is yes.
- g = 1: ask Loc. If X(K) = ∅, no. Otherwise E = (X, O). Ask Rk: if rank > 0, X(K) is infinite: yes. If rank 0, X(K) = E(K)_tors is computable: compare with S.
- g ≥ 2, non-isotrivial: X(K) is finite and contained in the computable finite set of points of height ≤ B(X) (H); compute it and compare with S.
- g ≥ 2, isotrivial. **Proposition 3.3 (PROVED).** P(X,S) is decidable.

*Isotriviality is decidable.* The moduli point of X lies in M_g(F̄_q) ∩ M_g(K) = M_g(F_q) if X is isotrivial, and a point of M_g over a finite field is represented by a curve over that field. So X is isotrivial iff X_{K̄} ≅ C_0 ⊗ K̄ for one of the finitely many curves C_0/F_q of genus g. Isom(X, C_0 ⊗ K) is a finite étale K-scheme (g ≥ 2), computable from canonical models, and nonempty over K̄ iff the curves are geometrically isomorphic.

*Proof of Prop. 3.3.* Let L/K be a finite Galois extension containing a splitting field of Isom(X, C_0 ⊗ K) and the field of definition F_{q^a} of all automorphisms of C_0 (L/K separable since the Isom scheme is étale). θ: X_L ≅ C_0 ⊗ L transports X(K) to the fixed points of the twisted action P ↦ ξ_σ(σ_0 P) on C_0(L), ξ a cocycle in Aut(C_0 ⊗ F_{q^a}). Points of C_0(L) are F_q-morphisms f: B_L → C_0, where B_L is the smooth projective curve with function field L, and σ_0 f = f ∘ σ_B^{−1}.
Constant f give finitely many points (fixed points of a finite action on C_0(F̄_q) ∩ C_0(L)), computable. Let Φ be the q^a-power Frobenius endomorphism of C_0. It is defined over F_q, commutes with every ξ_σ (they are defined over F_{q^a}) and with σ_0, and it is injective on points with values in reduced rings. Hence f is fixed iff Φ ∘ f is fixed. Every non-constant f factors as f = F^n ∘ g' with g' separable: the separable closure of f^*F_q(C_0) in L is L^{p^n}, and by Riemann–Hurwitz deg g' ≤ (g(B_L) − 1)/(g − 1) (L^{p^n} has the genus of L). If p^n ≥ q^{ab} then f^*F_q(C_0) ⊆ L^{q^{ab}}, so f = Φ^b ∘ f' with f'^*(h) := (f^*h)^{1/q^{ab}} (an F_q-algebra map since λ^{q} = λ on F_q). Hence every non-constant fixed f is Φ^b ∘ f' with f' fixed and deg f' < q^a·(g(B_L) − 1)/(g − 1). Conversely a non-constant fixed f' gives the infinitely many distinct fixed points Φ^b ∘ f' (heights multiply by q^a). So X(K) is infinite iff a non-constant fixed f' of bounded degree exists. Maps B_L → C_0 of bounded degree over the finite constant field are finitely many and enumerable, and the fixed-point condition is checkable. If X(K) is infinite, the answer is yes; otherwise X(K) is the finite set of constant fixed points, compared with S. ∎

(No priority claimed: Creutz–Voloch, a cited source, treat constant curves with Frobenius descents; the decision argument above is elementary.)

### 3.4 Non-conservative X (Voloch tower). PROVED given (V), (H), and Rk, Loc for g' = 1

By (V) Thm 3, X(K) is finite. Let X_n be the curves with K(X_n) = K·K(X)^{p^n} (computable), with genera g_n non-increasing and eventually g'. Fix n minimal with g_n = g'; X_n is conservative (smooth), and K(X_{n−1}) = K(X_n)(z) with z^p = r ∈ K(X_n), r computable. The maps X_{m−1} → X_m are purely inseparable, so injective on K-points. Away from a computable finite set of closed points of X_n (zeros and poles of r, images of non-smooth points), P ∈ X_n(K) lifts to X_{n−1}(K) iff r(P) ∈ K^p. Exceptional points are lifted by direct computation. Once X_{n−1}(K) is a computed finite set, X_{n−2}(K), …, X_0(K) = X(K) follow by lifting finitely many points (decide whether the unique geometric point above has residue field K). It remains to compute A_r := {P ∈ X_n(K) : r(P) ∈ K^p} in each case. Let δ = d/dt.

- **g' ≥ 2, X_n non-isotrivial:** X_n(K) is computable by (H); test r(P) ∈ K^p.
- **g' ≥ 2, X_n isotrivial:** X_n(K) = (finite) ∪ ⋃ families {P_b = Φ^b ∘ f'} (Prop. 3.3). Transport by θ: r(P_b) = r̃(Φ^b(θP_0)) with r̃ = r ∘ θ^{−1} ∈ L(C_0). Since L/K is separable, δ extends uniquely to L, and K ∩ L^p = K^p. For b ≥ 1 the coordinates of Φ^b(θP_0) are q^{ab}-th powers, so δ(r(P_b)) = r̃^δ(Φ^b θP_0), where r̃^δ applies δ to the L-coefficients only. If r̃^δ ≢ 0, r(P_b) ∈ K^p forces Φ^b(θP_0) ∈ zeros(r̃^δ), a finite set, so only finitely many b qualify, and these are computable (the points Φ^b θP_0 are distinct, of growing height). If r̃^δ ≡ 0, every b ≥ 1 qualifies and X_{n−1}(K) would be infinite, contradicting (V) Thm 3; so this case does not occur (and would be detected anyway).
- **g' = 1:** ask Loc for X_n; if X_n(K) = ∅ then X(K) = ∅. Otherwise X_n = E. By Rk and (MW), bases of E(K) and E^{(p)}(K) are computable (isogenous, same rank), hence coset representatives of E(K)/V(E^{(p)}(K)) and E^{(p)}(K)/F(E(K)). Voloch's proof of Thm 2 (l.~170-195 of the text) is then effective: for each coset representative P_1 and P_0, the function s(Q) = r(V(Q + P_0) + P_1) on E^{(p)} must satisfy s^δ(Q) = 0 at every Q ∈ F(E(K)) with s(Q) ∈ K^p (coordinates of Q are p-th powers). s^δ ≢ 0, since otherwise infinitely many points lift (Voloch Remark 3), contradicting Thm 3. So Q lies in the finite computable zero set of s^δ.
- **g' = 0:** X_n is a conic; decide X_n(K) ≠ ∅ by (Con). If nonempty, X_n = P^1 with coordinate x. Multiply r by the p-th power of its denominator, so that r ∈ K[x] (this changes A_r by finitely many points). **Proposition 3.4 (PROVED): A_r = {a ∈ K : r(a) ∈ K^p} is computable when finite.**
  *Reductions preserving A_r.* Subtracting s^p with s ∈ K[x] preserves A_r. In particular, a leading term c_n x^n with p | n and c_n ∈ K^p can be removed. Multiplying r by a nonzero element of K^p, and substituting x ↦ λx + μ (λ ∈ K^×, μ ∈ K), are bijections on A_r. Repeating, either r ∈ K^p[x^p] (then A_r = K, infinite; excluded by Thm 3 in our situation and detected), or the leading coefficient c_n satisfies p ∤ n, or p | n with c_n ∉ K^p.
  *Case p ∤ n:* Voloch's proof of Thm 1 (text l.~120-150) is effective. Normalize c_n = 1 and c_{n−1} = 0. For a ∈ A_r, δ(r(a)) = 0 gives r'(a)δa = −r^δ(a) with deg r^δ ≤ n − 2 < n − 1 = deg r'. The pole analysis gives an explicit divisor D with δa ∈ L(D), so δa ranges over a finite computable set {b_i}. Each a is a root of r'(x)b_i + r^δ(x), and these polynomials are nonzero unless r^δ ≡ 0. Finitely many roots, computed.
  *Case p | n, c_n ∉ K^p (new):* then δc_n ≠ 0, so deg r^δ = n, while deg r' ≤ n − 2 (the x^{n−1} coefficient of r' is n c_n = 0). For a ∈ A_r with r'(a) ≠ 0 (r'(a) = 0 forces r^δ(a) = 0: finitely many a), δa = −r^δ(a)/r'(a). Let w be a place of K where a has a pole of order m. Then v_w(δa) ≥ −m − c_w with c_w = 1 at finite places (c_∞ = 0, since d/dt lowers pole order at ∞). On the other side, v_w(r^δ(a)) = −mn + v_w(δc_n) once m exceeds a computable bound depending on the coefficient valuations at w (leading term dominant), and v_w(r'(a)) ≥ −m(n − 2) + min_j v_w(j c_j). So −m − c_w ≤ −2m + C_w, i.e. m ≤ C_w + c_w. This holds at every place, with C_w = 0, c_w = 1 outside a computable finite set. So a lies in a computable finite Riemann–Roch space; enumerate and test. ∎

So X(K) is computable in all non-conservative cases; for g' = 1 the computation uses Rk and Loc.

### 3.5 Rk, Loc ≤_T Th_∃2

E(K)_tors is computable, so rank E(K) > 0 iff ∃x∃y (W(x,y) = 0 ∧ ⋀_{T ∈ E(K)_tors∖O} (x ≠ x_T ∨ y ≠ y_T)), an ∃_2-sentence. For Loc, compute a plane model C' of C. C(K) ≠ ∅ iff C' has a smooth affine K-point (∃x∃y (f = 0 ∧ (f_x ≠ 0 ∨ f_y ≠ 0)), an ∃_2-sentence), or one of the finitely many points of C over singular or infinite points of C' is K-rational (direct computation). Together with 3.2–3.4 this proves Theorem 3.1. ∎

### 3.6 Consequences

**Corollary 3.6.1 (unconditional fragment). PROVED given (H), (V)**
The set of ∃_2-sentences over K whose curves (all geometrically integral components of all disjuncts) have absolute genus ≠ 1 is decidable, uniformly in q. Indeed 3.3 and 3.4 call Rk and Loc only when g' = 1.

**Corollary 3.6.2 (Sha-finite Jacobians). PROVED given cited**
- Rk is decidable on every E/K with Sha(E) finite: L(E, T) is a computable polynomial (degree deg N_E − 4; finitely many point counts), and rank E(K) = ord_{T=1/q} L(E,T) iff Sha(E) is finite (Tate 1966; Milne 1975; Kato–Trihan 2003 for the p-part). Known finite: elliptic surface rational (Tate conjecture is known for rational surfaces) or K3 (Artin–Swinnerton-Dyer 1973 for elliptic K3; all K3 by Charles, Madapusi Pera, Kim–Madapusi Pera); E constant or isotrivial (Milne 1968 via Tate's isogeny theorem); E dominated by products of curves (Ulmer).
- If the Jacobian E has a rational elliptic surface (non-constant, deg Δ_min ≤ 12), then Sha(E) ≅ Br(𝓔) = 0 (Grothendieck, for elliptic surfaces with a section). So Loc reduces to local solubility at the finitely many bad places, and the rank is 8 − Σ_v(m_v − 1) by Shioda–Tate (ρ = 10). Every ∃_2-sentence whose genus-one components all have such Jacobians is decidable.

**Corollary 3.6.3 (conditional). CONDITIONAL on (T) and (M_p)**
(T): Tate's conjecture for all elliptic surfaces over F_q, equivalently Sha(E/K) finite for all E/K. (M_p): if C/K has genus one, Sha(Jac C) is finite and C(K) = ∅, then there is an explicit Azumaya algebra on C giving a Brauer–Manin obstruction (Manin's theorem, including p-primary classes in characteristic p).
Under (T) and (M_p), Th_∃2(K) and BLIN_3(K) are decidable. *Proof.* Rk by 3.6.2. Loc: decide local solubility. If locally soluble, [C] ∈ Sha(E) has period n dividing the degree of any K-rational divisor (e.g. the degree of the plane model). Write n = p^a n'. The prime-to-p component u[C] (u ≡ 1 mod n', u ≡ 0 mod p^a) is represented by Pic^u_C, and the p-primary component similarly. The class [C] is 0 iff both components are 0. Prime-to-p component: in parallel, search for points, and for k with u[C] ∉ ℓ^k-multiples of the image of the étale Selmer group Sel^{(n'ℓ^k)} (computable via S-units and class groups of finite extensions). Under (T) such k exists if the class is nonzero (Sha[ℓ^∞] finite, so its divisible part is 0). p-primary component: in parallel, search for points, and for a certificate (an Azumaya algebra 𝒜 on the curve, a finite set S of places outside which 𝒜 extends to a smooth model over O_S, and the local computation showing Σ_v inv_v 𝒜(P_v) ≠ 0 on the compact set ∏_{v∈S} X(K_v)). (M_p) guarantees that a certificate exists when there is no point. ∎ Only (M_p) uses the p-part; the prime-to-p half of Loc needs (T) alone (and is unconditional for the families in 3.6.2).

*Prior art.* We found no statement of Theorem 3.1 in the literature read; it assembles Voloch 1991, Szpiro/Kim and classical inputs. The new pieces are Prop. 3.3 (decision for isotrivial curves), the p | n case of Prop. 3.4 (effective Voloch Thm 1 without a known point), and the bookkeeping that only genus-one questions survive.

*Remark.* Over F_q(t), exactly as over Q, the r = 3 frontier of BLIN is genus one (rank and Sha). Genus ≥ 2 is effective in characteristic p (unlike over Q), genus 0 is classical, and genus change (impossible over Q) is effective. So BLIN_3(F_q(t)) is "BSD-complete": decidable under Tate's conjecture plus (M_p), and any undecidability proof for BLIN_3(F_q(t)) would refute (T) or (M_p).

---

## 4. Kills

1. **ResolutionFallout/DecidabilityFourthPass.md's heuristic "affinoid algebras look closer to the decidable side"**: KILLED by Theorem 1.2. Consequence: in non-archimedean H10, the presence of an existentially definable good reduction decides the answer, not the unit group.
2. **"Th_∃2(F_q(t)) needs effective Mordell for every curve of genus ≥ 2"**: false as stated. Isotrivial curves have infinitely many points but are decided by Prop. 3.3 (finitely many Frobenius orbits of bounded-degree maps), and non-conservative curves by the tower. The obstruction is only genus one.
3. **Lemma A.3 (Baker) over F_q[T]**: confirmed dead (ResolutionFallout/DecidabilityFourthPass.md), but its role is taken by Lemma F; the problem stays decidable. KILL of ResolutionFallout/DecidabilityFourthPass.md's implicit expectation that r = 2 over F_q[T] might be a genuine open frontier.
4. **Removing (M_p) via Artin–Tate**: the formula gives |Br(𝒞)|·|disc NS(𝒞)|, which is the same for the genus-one surface and its Jacobian surface, so it cannot detect the index. Dead.
5. **Removing (M_p) via Frobenius twists**: C(K^{1/p^a}) = C^{(p^a)}(K) has class F^a_*[C], and F^a_* is not injective on H^1(K, E) (kernel controlled by E^{(p^a)}(K)/F^a E(K)). Dead.
6. **H10(LA(Z_p, Q_p)) by Theorem 1.2's method**: the reduction ring is the locally constant functions, which has a decidable-looking Boolean structure. Dead route (problem open).

## Remarks for related questions

- ChateletFunctionFields/NonInvariance.md (function-field arithmetic): Prop. 3.3 and Prop. 3.4 give algorithms for X(K) for isotrivial and genus-changing curves over F_q(t); the Brauer–Manin and Frobenius-descent discussions there can cite them for effectivity.
- Manin project: BLIN thresholds now read: over Z, r = 2 decidable (Baker) and r = 3 open (integral points); over F_q[T], r = 2 decidable (Lemma F) and r = 3 open (integral points in char p); over F_q(t), r = 2 decidable and r = 3 ≡ Rk ⊕ Loc (decidable under Tate + M_p); over K_P, r ≤ 5 unconditional; over K⟨z⟩, H10 undecidable.
- Lemma F applies to any char-p problem reducing to linear equations in Frobenius families (S-unit, Thue–Mahler, norm-form equations, Skolem-type questions with p^e exponents).

## Open (ranked)

1. **(M_p)** (or computability of p^a-Selmer groups in flat cohomology over F_q(t)): the only non-Tate input for decidability of Th_∃2(F_q(t)) and BLIN_3(F_q(t)). Expected from Milne's flat Cassels–Tate duality plus Manin's argument; not checked.
2. Tate's conjecture for elliptic surfaces over F_q of height ≥ 3 (equivalently Sha finite): the remaining input for Rk.
3. BLIN_3(F_q[T]) (integral points on affine plane curves over F_q[T] in char p): next threshold over F_q[T]. Siegel-type finiteness fails for isotrivial and Frobenius phenomena; Lemma F and Prop. 3.3 are the likely tools.
4. H10 over C_p⟨z⟩ and over LA(Z_p, Q_p).
5. Re-derive the effectivity of the constants in (H) (Szpiro 1981, Kim 1997); the softest input of Theorem 3.1.
6. Check that Denef 1979 covers residue characteristic 2 (needed in Theorem 1.2 only for k = F_{2^a}).
