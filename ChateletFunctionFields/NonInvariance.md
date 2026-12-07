# Non-invariance of weak approximation over global function fields, and related questions (fifth pass)

Informal mathematics only; nothing machine-checked. Status labels as in ResolutionFallout/README.md. No result here uses the Resolution project.

## Error in fourth-pass files, stated first

**ChateletFunctionFields/WeakApproximation.md §B.3 (public in ChateletFunctionFields/WeakApproximation.md if copied there): the "iff" is wrong as stated.** It says X_α is a counterexample to the Hasse principle iff (L) holds, where (L) includes "α is geometric (not in H¹(F_q, G))", and (N) holds.

- The requirement "α geometric" is forced only when B has an F_q-rational point.
- If B(F_q) = ∅, which needs g(B) ≥ 2, a constant α can satisfy the local conditions. A constant α means X_α = X′₀ ⊗ k for an F_q-form X′₀.
- Correct statement: X_α is a counterexample iff
  - (L′) for every closed point v of B there is y ∈ Y₀(F_v) with [y] = α(Frob_v), and
  - (N) no F_q-morphism h: B → Y₀ has h*[X₀] = α.
- When B(F_q) ≠ ∅, (L′) forces α to be geometric.
- The sufficiency direction used in ChateletFunctionFields/WeakApproximation.md, (L) + (N) ⇒ counterexample, is unaffected. §B.2 below exploits the missed case.

No other error found in ChateletFunctionFields/WeakApproximation.md §A or §B.1–B.2. I re-checked Lemma A.1, the torus correction and Step 2.

## Results table

| Result | Status | Section |
|---|---|---|
| Function-field Liang Thm 3.1: for every global function field k of odd characteristic there are a Châtelet surface V/k and a quadratic L/k such that V(k) ≠ ∅, V satisfies WA over k, and V_L fails WA. Explicit over F_q(t): y² − az² = x⁴ + 2tx² + t, with a ∈ F_q^* a non-square and L = k(√(t² − t)). | PROVED given Tian (through ChateletFunctionFields/WeakApproximation.md Thm A) | §A.1 |
| Function-field Liang Thm 1.2/4.5, unconditional: a nice 3-fold X/k with X(k) ≠ ∅, X(k) dense in X(A_k)^{Br} (and in X(A_k)^{ét,Br}), while X(L) is not dense in X(A_L)^{Br} (nor in X(A_L)^{ét,Br}). Over number fields this is conditional on Stoll's conjecture except for special K. | PROVED given Tian, Poonen 2010 Thm 8.2/9.1, Creutz–Voloch 2023 Thm 1.1, Samuel 1966 | §A.2 |
| Correction of ChateletFunctionFields/WeakApproximation.md §B.3, and a group-free device: X′₀ ⊗ F_q(B) with X′₀ a smooth hypersurface without F_q-points and B a curve without F_q-points. A Hasse failure ⟺ (N′): no non-constant F_q-map B → X′₀. If J_B is simple, (N′) ⟺ X′₀ contains no F_q-curve birational to a Frobenius twist of B. | PROVED (reduction); (N′) OPEN | §B |
| Density / union-bound proof of (N) or (N′) | KILLED (Hilbert function at fixed d is bounded in the curve degree; Frobenius) | §B.3 |
| G3 for p ≥ 5: in Poonen's construction (JEMS 2009 §6–7, over F_q(B)) the irreducible quartic P̃ can be chosen, computably, so that every curve C_i of Lemma 7.1 is smooth over k. ChateletFunctionFields/BrauerManin.md Prop B.4 then applies, so ResolutionFallout/ChateletAndRationalPoints.md Cor B(i)–(ii) effectivity is complete from fully read sources. p = 3 stays open. | PROVED (p ≥ 5) | §C |
| Birational invariance of "X(k) dense in X(A)^{Br}" for smooth proper geometrically rational surfaces over global function fields | PROVED | §D.1 |
| Torus/Tian template for Châtelet surfaces with deg P = 5 or 6 | KILLED (descent varieties are 3 or 4 quadrics; Tian covers 2) | §D.2 |
| dP4 conic bundles with non-constant a(x) over k | OPEN; exact missing statement | §D.3 |

Literature, new in a cited source (curl from arxiv.org/pdf, pdftotext -layout):

| file | source | size |
|---|---|---|
| 0806.1312.pdf | Poonen, Insufficiency of the Brauer–Manin obstruction applied to étale covers (Annals 2010). Read §4–§9: every global field of char ≠ 2. | 222,349 B |
| 2308.13075.pdf | Creutz–Voloch (appendix Rössler), BM obstruction for nonisotrivial curves over global function fields. Thm 1.1: X(A_K)^{Br} = X(K) for non-isotrivial genus ≥ 2. | 195,684 B |
| math_0612263.pdf | Poonen–Voloch (Annals 2010) | 290,850 B |
| 1909.10102.pdf | Creutz–Voloch, constant curves | 249,129 B |
| 2203.09858.pdf | H. Wu, non-invariance for any extension L/K (number fields, conditional on Stoll) | 270,483 B |
| 2010.04919, 2106.10643 (.pdf) | Liang, Châtelet surface bundles: non-invariance (number fields) | 521,618 / 287,495 B |

Prior art: Liang §5.2 (lit/ChateletFunctionFields/WeakApproximation.md, lines 784–801) poses the function-field case as unclear. Wu, Liang 2010.04919 and Liang 2106.10643 are number-field only; grep for "function field" there finds only K(C). A web search found nothing over function fields. Novelty of §A is therefore probable, not certain.

---

## A. Non-invariance of weak approximation over global function fields

Notation:
- k is a global function field of characteristic p > 2, and F_q is its full constant field.
- For a place v, F_v is its residue field, of degree deg v over F_q.
- k has no archimedean places, so "off ∞" is vacuous and X(A_k) = Π_v X(k_v) for proper X.

### A.1 The Châtelet surface (function-field Theorem 3.1)

**Theorem ChateletFunctionFields/NonInvariance.md-A1.** Let a ∈ F_q^* be a non-square. Let w be a place of k of odd degree. Let c ∈ k with v_w(c) = 1. Put
  P(x) = x⁴ + 2cx² + c,  D = c² − c = c(c − 1),  L = k(√D),
and let V be the smooth projective Châtelet surface y² − az² = P(x) (Poonen 0806.1312 §4, with B = P¹ and s the homogenization of P). Then:
- (i) V(k) ≠ ∅, and V(k) is dense in V(A_k).
- (ii) L/k is a separable quadratic extension, and V_L(L) is not dense in V_L(A_L). More precisely, for the place 𝔓 of L above w, V_L(L) is not dense in V_L(L_𝔓) × Π_{u≠𝔓} V_L(L_u).

Existence of w: the index of a global function field over its full constant field is 1 (F. K. Schmidt), so the degrees of places have gcd 1, and some place has odd degree. A uniformizer c exists. For k = F_q(t) take w = (t) and c = t.

*Proof.*
1. **Irreducibility.** P is Eisenstein at w: it is monic, the coefficients 2c and c lie in the maximal ideal (2 is a unit), and v_w(c) = 1. So P is irreducible over k_w, hence over k. Since deg P = 4 and p ∤ 4, P is separable: an irreducible inseparable polynomial is a polynomial in x^p, so its degree is divisible by p.
2. **A rational point.** In Poonen's model, the fibre over x = ∞ is the conic y² − az² = (leading coefficient of P)·t² = t², which contains (1 : 0 : 1). So V(k) ≠ ∅, and V(A_k) ≠ ∅.
3. **WA over k.** P is a separable irreducible quartic, so ChateletFunctionFields/WeakApproximation.md Cor A.4(a) applies (PROVED there given Tian Thm 1.1(3), 1.2): V(k) is dense in V(A_k). This proves (i).
4. **L is quadratic.** v_w(D) = v_w(c) + v_w(c − 1) = 1 + 0, so D ∉ k^{*2}. L = k(√D) is separable quadratic (p odd) and ramified at w. Let 𝔓 | w. Then L_𝔓/k_w is totally ramified of degree 2, v_𝔓(√D) = 1, v_𝔓(c) = 2, and the residue field of 𝔓 is F_w.
5. **Factorization over L.** (x² + c)² − D = x⁴ + 2cx² + c² − c² + c = P. So P = g₁g₂ with g₁ = x² + c + √D and g₂ = x² + c − √D. These are coprime, since g₁ − g₂ = 2√D ≠ 0.
6. **The class A := (a, g₁) ∈ Br L(V)[2] lies in Br V_L.**
   - V_L is a smooth projective surface and 2 is prime to p. By purity for the prime-to-p part of the Brauer group of a regular scheme of dimension 2 (Grothendieck, Brauer II–III), it suffices to see that all residues ∂_E(A) ∈ H¹(κ(E), Z/2) vanish at prime divisors E ⊂ V_L.
   - a is a unit along every E, so ∂_E(a, f) is the class of a^{v_E(f)} in κ(E)^*/κ(E)^{*2}. It vanishes when v_E(f) is even.
   - g₁ is a function of x alone. So v_E(g₁) ≠ 0 only for components E of fibres over zeros of g₁, or over x = ∞.
   - Over x = ∞: g₁ = x²(1 + (c + √D)x^{-2}). (a, x²) = 0, and 1 + (c + √D)x^{-2} is a unit along E with value 1 there, so its symbol with a has zero residue.
   - Over a root θ of g₁: in Br L(V), (a, g₁) + (a, g₂) = (a, y² − az²) = 0, because y² − az² is a norm from L(V)(√a). So (a, g₁) = (a, g₂). Now g₂(θ) = −2√D ≠ 0, so g₂ is a unit along every component over θ, and the residue is 0.
   - Elsewhere g₁ is a unit. Hence A ∈ Br V_L.
7. **Two local values at 𝔓.**
   - a ∈ F_q^* is a non-square in F_w = F_{q^{deg w}}, because deg w is odd. So L_𝔓(√a)/L_𝔓 is the unramified quadratic extension.
   - Its norm group is {u : v_𝔓(u) even}, and inv_𝔓(a, u) = v_𝔓(u)/2 mod 1 (local class field theory in characteristic p; p odd).
   - Points of V_L(L_𝔓) on the affine chart exist above every x ∈ L_𝔓 with P(x) ≠ 0 and v_𝔓(P(x)) even.
   - **x with v_𝔓(x) = −1.** Then v_𝔓(P(x)) = −4 and v_𝔓(g₁(x)) = −2. So there is a point Q₀ with inv A(Q₀) = 0.
   - **x = 0.** Then P(0) = c with v_𝔓(c) = 2, and g₁(0) = c + √D with v_𝔓 = min(2, 1) = 1. So there is a point Q₁ with inv A(Q₁) = 1/2.
8. **Failure of WA.** By reciprocity (Σ_u inv_u = 0 on Br L) and local constancy of evaluation, the closure of V_L(L) lies in V_L(A_L)^{A}. Take any (P_u) ∈ V_L(A_L) (nonempty by step 2). Changing its 𝔓-component between Q₀ and Q₁ changes Σ inv_u A(P_u) by 1/2. So one of the two adelic points is not in the closure, and the open set {Q₀- or Q₁-neighbourhood at 𝔓} × (fixed components) proves the precise form of (ii). ∎

**What makes this work where Liang needed number theory.** The constant non-square a makes k(√a)/k unramified at every place, split at the even-degree places and inert at the odd-degree places. Liang's Prop 2.1 and Lemma 2.3 (principal primes, reciprocity with conditions at 2 and at ∞) are not needed.

### A.2 The 3-fold (function-field Theorem 1.2/4.5), unconditional

**Theorem ChateletFunctionFields/NonInvariance.md-A2.** Let k, a, w, c, V, L be as in A.1. There is a nice (smooth, projective, geometrically integral) 3-fold X over k such that:
- (i) X(k) ≠ ∅, and X(k) is dense in X(A_k)^{Br}, and also in X(A_k)^{ét,Br};
- (ii) X_L(L) is not dense in X(A_L)^{Br}, nor in X(A_L)^{ét,Br}.

So weak approximation with Brauer–Manin obstruction (and with étale-Brauer–Manin obstruction) is not invariant under a separable quadratic extension of a global function field of odd characteristic. Over number fields Liang needs Stoll's conjecture except for K = Q and a few quadratic fields. Here Creutz–Voloch removes that hypothesis for every k.

*Construction.*
- **The curve C.** Choose t ∈ k transcendental over F_q, and let C be the smooth projective model of s² = r(r² − 1)(r² − t²).
  - The five roots 0, ±1, ±t are distinct (p odd), so C has genus 2. The point (0, 0) is in C(k).
  - C is not isotrivial. Its Weierstrass points are {0, 1, −1, t, −t, ∞}. If C ⊗ k̄ were defined over F̄_q, this configuration would be PGL₂(k̄)-equivalent to one in P¹(F̄_q), and all its cross-ratios would lie in F̄_q. But the cross-ratio (0, 1; ∞, t) is t ∉ F̄_q. The same holds over L, so C_L is not isotrivial.
  - By Samuel (Publ. IHÉS 29, 1966; PMIHES_1966__29__55_0), C(L) is finite. Hence C(k) is finite and nonempty.
- **The map γ.** Let Σ be the finite set of closed points of C underlying C(L). Pick a point P₀ ∈ Σ and m ≡ 1 mod p with m deg(Σ) ≥ 2g + deg P₀ + 1.
  - Riemann–Roch gives f ∈ H⁰(C, O(mΣ)) ∖ H⁰(C, O(mΣ − P₀)). Its pole order at P₀ is m, which is prime to p, so f is not a p-th power and k(C)/k(f) is separable.
  - Every point of C(L) is a pole of f.
  - Let F ⊂ P¹ be the branch locus of Poonen's Z₁ → P¹ (below); it is finite and ∞ ∉ F. The branch locus of f in A¹ is finite. Choose μ ∈ k so that μ + (branch values of f) avoids F, and put γ := f + μ.
  - Then γ: C → P¹ is separable, étale above F, and γ(C(L)) = {∞}.
- **The 3-fold.** Choose λ ∈ F_q^* and P₀(x) := x⁴ − λ. It is separable (p odd) and coprime to P.
  - Indeed, a common root satisfies P − P₀ = 2cx² + c + λ = 0, so x² = −(c + λ)/(2c), and x⁴ = λ. Hence (1 − 4λ)c² + 2λc + λ² = 0. This is a nonzero polynomial over F_q (its constant term is λ² ≠ 0). But c is transcendental over F_q, because v_w(c) = 1 means c is non-constant. Contradiction.
  - Run Poonen's §7 construction (0806.1312 lines 401–464) over k with this (a, P, P₀, C, γ): s₁ = u²P̃ + v²P̃₀ on P¹ × P¹, the conic bundle 𝒱 → P¹ × P¹ given by y² − az² = s₁, and X := 𝒱 ×_{P¹} C.
  - Poonen's Lemma 8.1 (Z nice) uses only separability, coprimality and étaleness of γ above F. So X is nice.
  - The fibre of X → C over each point of C(L) is the fibre of 𝒱 → P¹ over ∞ = (1 : 0), which is V. Over L it is V_L.

*Proof.*
- **The Brauer set is the pull-back of the curve's Brauer set.** Let F′ ∈ {k, L}. X(A_{F′}) ⊇ V(A_{F′}) × C(F′) ≠ ∅. Poonen's Prop 6.4 and the proof of Thm 8.2 hold for every global field of characteristic ≠ 2; their inputs are Z nice, Br B̄ = 0, X(A) ≠ ∅ and H³(F′, G_m) = 0. They give that π^*: Br C_{F′} → Br X_{F′} is an isomorphism, hence

    X(A_{F′})^{Br} = π_A^{-1}(C(A_{F′})^{Br}).   (∗)

- By Creutz–Voloch Thm 1.1 (arXiv:2308.13075), applied to the non-isotrivial genus-2 curve C over F′, C(A_{F′})^{Br} = C(F′). Here C(F′) is embedded diagonally and finite. So

    X(A_{F′})^{Br} = ⊔_{P∈C(F′)} (π^{-1}(P))(A_{F′}) = ⊔_{P∈C(F′)} V(A_{F′}).

- **(i).** Let (x_v) ∈ X(A_k)^{Br}. Then (x_v) ∈ V(A_k) for the fibre over some P ∈ C(k). By A.1(i), V(k) ⊂ X(k) is dense in V(A_k), which is an open and closed piece of X(A_k)^{Br}. So X(k) is dense in X(A_k)^{Br}. X(k) ⊇ V(k) ≠ ∅.
  - Étale version: the closure of X(k) is contained in X(A)^{ét,Br}, which is contained in X(A)^{Br}, and X(A)^{Br} equals the closure of X(k). So all three coincide.
- **(ii).** Fix P ∈ C(L). By A.1(ii) there are a place 𝔓 and an open W ⊂ V_L(L_𝔓) such that W × Π_{u≠𝔓} V_L(L_u) meets V_L(A_L) but contains no point of V_L(L).
  - Since C(L) is finite and C(L_𝔓) is Hausdorff, choose an open N ∋ P in C(L_𝔓) with N ∩ C(L) = {P}.
  - Since the fibre π^{-1}(P)(L_𝔓) = V_L(L_𝔓) carries the subspace topology, choose an open U ⊂ X(L_𝔓) with U ∩ π^{-1}(P) = W and π(U) ⊂ N.
  - By (∗) and step 8 of A.1, U × Π_{u≠𝔓} X(L_u) meets X(A_L)^{Br}: take the adelic point of V_L(A_L) × {P} with 𝔓-component in W.
  - Suppose x ∈ X(L) lies in U. Then π(x) ∈ C(L) ∩ N = {P}, so x ∈ V_L(L) ∩ W, which is impossible. So X(L) is not dense in X(A_L)^{Br}.
  - Étale version: Poonen Thm 9.1's proof (lines 485–510; it uses only the equivalence Ét(C) ≅ Ét(X) and (∗) for twists of C, and needs γ to send the relevant rational points to ∞) gives X(A_L)^{ét,Br} ⊇ V_L(A_L) × C(L). The same argument applies. ∎

**Explicit instance over k = F_q(t), q odd.** a a non-square in F_q, X glued from y² − az² = u²(x⁴ + 2tx² + t) + v²(x⁴ − λ) pulled back along γ: C → P¹, with C: s² = r(r² − 1)(r² − t²), and L = F_q(t)(√(t² − t)). Note that L is again a rational function field: the conic σ² = t² − t has the point (t, σ) = (0, 0).

**What is used.**
- ChateletFunctionFields/WeakApproximation.md Thm A / Cor A.4(a), hence Tian 1505.06548 Thm 1.1(3) and 1.2.
- Poonen 0806.1312 Lemma 8.1, Prop 6.4, Thm 8.2, Thm 9.1.
- Creutz–Voloch 2308.13075 Thm 1.1.
- Samuel 1966.
- Local class field theory and purity for prime-to-p Brauer classes on surfaces.
- No resolution input.

**Kill-first record.**
- (a) "Constant a makes V_L rational." This happens only if √a ∈ L. But L/k is ramified at w, so it is not the constant extension F_{q²}k.
- (b) "Creutz–Voloch requires a model or a semiabelian hypothesis." No: Thm 1.1 assumes only non-isotrivial and genus ≥ 2 (lines 15–19).
- (c) "Poonen's Br iso needs C(k) and C(L) to map to ∞." Arranged by γ.
- (d) "Isotriviality might appear after base change to L." Not possible: cross-ratios are base-change invariant.

**Consequences.**
- For ChateletFunctionFields/WeakApproximation.md: over global function fields the Scharaschkin–Skorobogatov–Stoll input is now a theorem (Creutz–Voloch) for every non-isotrivial curve of genus ≥ 2. So every Poonen- and Liang-type fibration argument over a number field that is conditional on Stoll becomes unconditional over odd-characteristic function fields, once its fibre input exists there (Châtelet: ChateletFunctionFields/WeakApproximation.md A).
- Candidate next transfer: Wu 2203.09858 (any non-trivial L/K). The constant-a trick fails when L ⊇ F_{q²}k (a becomes a square), so a non-constant a is needed there. See Open 2.

---

## B. Statement (N): the group-free device and what it reduces to

### B.1 Correction (see top) and the constant device — PROVED

Let B/F_q be a nice curve with B(F_q) = ∅ (so g(B) ≥ 2), k = F_q(B), and X′₀ ⊂ P^N_{F_q} a smooth hypersurface, N ≥ 4, with X′₀(F_q) = ∅. Put X := X′₀ ⊗ k.

**Lemma B.1.**
- (i) X(k) ≠ ∅ ⟺ there is a non-constant F_q-morphism B → X′₀.
- (ii) X(A_k) ≠ ∅ ⟺ X′₀(F_{q^{deg v}}) ≠ ∅ for every closed point v of B.

*Proof.*
- (i) A k-point extends to h: B → X′₀ (B regular, X′₀ proper). A constant h is an F_q-point, and there is none.
- (ii) X(k_v) = X′₀(F_v((π))) = X′₀(F_v[[π]]) by properness. This is nonempty iff X′₀(F_v) ≠ ∅: reduce modulo π in one direction, and in the other use Hensel's lemma, since X′₀ is smooth. ∎

So X is a counterexample to the Hasse principle iff (ii) holds and

  **(N′)** there is no non-constant F_q-morphism B → X′₀.

If N ≥ 4, X is a smooth hypersurface of dimension ≥ 3 over k. As in ChateletFunctionFields/WeakApproximation.md §B.3, the étale and the prime-to-p Brauer–Manin conditions are then vacuous, and a counterexample would be beyond étale-BM (prime-to-p).

### B.2 Reduction of (N′) when J_B is simple — PROVED

**Lemma B.2.** Suppose J_B is F_q-simple. If h: B → X′₀ is a non-constant F_q-morphism with image Γ, then the normalization Γ̃ is F_q-isomorphic to a Frobenius twist B^{(p^r)} of B. In particular Γ is an F_q-curve in X′₀ of geometric genus g(B).

*Proof.*
- h factors as B → Γ̃ → Γ, a finite F_q-morphism followed by normalization.
- Factor B → Γ̃ as a purely inseparable part (an r-fold relative Frobenius B → B^{(p^r)}) followed by a separable map φ: B^{(p^r)} → Γ̃.
- Γ̃(F_q) = ∅, since Γ̃(F_q) maps to X′₀(F_q). Curves of genus 0 and 1 over F_q have F_q-points (Chevalley–Warning for conics; Lang for genus 1). So g(Γ̃) ≥ 2.
- φ^*: J_Γ̃ → J_{B^{(p^r)}} has finite kernel. J_{B^{(p^r)}} is isogenous to J_B, because B^{(p^r)} is a Galois conjugate of B over F_q. Since J_B is simple, dim J_Γ̃ = g(B), i.e. g(Γ̃) = g(B).
- Riemann–Hurwitz, 2g − 2 ≥ deg φ (2g − 2) with g ≥ 2, forces deg φ = 1. ∎

So (N′) ⟺ X′₀ contains no F_q-curve whose normalization is isomorphic to one of the finitely many Frobenius twists of B.

**Existence of the data, apart from (N′).**
- **B.** Let c ∈ F_q^* be a non-square and h ∈ F_q[x] of odd degree such that f := c(1 + (x^q − x)h(x)) is separable. Separability is the condition disc(f) ≠ 0 on h. That some h satisfies it is assumed here, not proved: it is OPEN-ROUTINE.
  - Then B: y² = f(x) has f(a) = c, a non-square, for every a ∈ F_q.
  - deg f = q + deg h is even and the leading coefficient c·lc(h) can be made a non-square, so there are no rational points at infinity. Hence B(F_q) = ∅.
  - Whether J_B is simple is not addressed here.
- **X′₀.** Poonen's Bertini theorem with Taylor conditions on a finite subscheme (Bertini theorems over finite fields, Ann. Math. 2004, Thm 1.2; not re-read this round) gives, for d ≫ 0, smooth X′₀ with X′₀(F_q) = ∅.
  - Local solubility (ii) also needs points of X′₀ in every degree occurring on B. Prescribing points of each degree ≤ n₀ conflicts with Lang–Weil's n₀ growing with d. A version containing a fixed pointless curve Γ that has points of every degree ≥ 2 (Poonen, "Smooth hypersurface sections containing a given subscheme") would fix this.
  - The joint construction is not checked here; label it OPEN-ROUTINE.

### B.3 Kills

- **K-B1 (union bound / "very general" over F_q).** The idea: count F_q-curves of degree e and geometric genus ≤ g in P^N, about q^{(N+1)e+O(1)}, against the probability q^{−h_Γ(d)} that a random degree-d form vanishes on Γ.
  - For e ≤ d, h_Γ(d) ≥ de/2 by Castelnuovo regularity, and the sum converges.
  - For e > d, h_Γ(d) is bounded by Σ_{j≤d} (j(N−1) + 1), independently of e (Castelnuovo's bound for irreducible curves). So the tail Σ_e q^{(N+1)e − O(d²)} diverges.
  - This is forced: if one map exists then the Frobenius composites give image curves of the same Γ, but distinct maps of degree q^n·e. No density statement can distinguish them. So the union bound cannot prove (N) or (N′) for any fixed d. This is the precise sense in which "no very general hypersurface exists over F̄_q" blocks Clemens–Voisin-type arguments.
- **K-B2 (point counts / Frobenius eigenvalues).**
  - Every invariant of B and X′₀ built from ζ-functions or ℓ-adic cohomology with Frobenius is compatible with a map h. For example, h^* on H² sends the hyperplane class to deg h·[pt], and H¹(X̄′₀) = 0.
  - The degree sets of closed points are also compatible: local solubility is exactly the degree compatibility.
  - So (N′) is invisible to all cohomological and counting obstructions. This is the function-field shadow of "beyond étale-BM", and it is consistent with the hypersurface being beyond BM.

Status: (N), (N′) OPEN. Their sharpest form is §B.2: one fixed curve and its Frobenius twists, of genus g(B) ≥ (q + 1)/(2√q) (Weil, since B is pointless), must not lie on X′₀.

---

## C. G3 for p ≥ 5: Poonen's curves can be made smooth — PROVED

Setting: Poonen JEMS 2009 §6–7 over k = F_q(B), char p > 2 (a cited source lines 312–440, 665–680).
- P̃₀ is the fixed separable quartic form of the Hasse-failure Châtelet surface.
- P̃ is any irreducible quartic form.
- The thin set T of Lemma 6.1 is covered by the curves C_i → P¹_v corresponding to the intermediate fields of the splitting field Ω of f_v := P̃ + v²P̃₀ over k(v).
- ChateletFunctionFields/BrauerManin.md §B.4 proved the effective bound when all C_i are smooth over k. Gap G3 was that they are a priori only regular.

**Theorem ChateletFunctionFields/NonInvariance.md-C.** Let p ≥ 5. There is a computable irreducible quartic P̃ ∈ k[w, x] such that every C_i is smooth over k. Consequently ChateletFunctionFields/BrauerManin.md Prop B.4 applies, and the effectivity in ResolutionFallout/ChateletAndRationalPoints.md Corollary B(i)–(ii) (algorithmic existence of Poonen's Y) is proved from sources read in full (Buium–Voloch, ChateletFunctionFields/BrauerManin.md B.2–B.4), with no appeal to Szpiro 1981 or Kim 1997.

**Lemma C.1 (the discriminant hypersurface).** Let Δ ⊂ P⁴ = P(binary quartics) be the zero set of the discriminant disc (degree 6 in the coefficients) over k̄, p ≠ 2. Then disc is irreducible and reduced: disc = (unit)·E with E irreducible.

*Proof.*
- disc vanishes exactly at quartics with a repeated root. The universal identity disc = a₀^{6} Π_{i<j}(r_i − r_j)² holds over Z, hence in every characteristic.
- The zero set is the image of P¹ × P² → P⁴, (ℓ, g) ↦ ℓ²g, which is irreducible. So disc = c·E^m with E irreducible.
- To see m = 1, use the line f_s = (x² − sy²)·g(x, y) with g a separable quadratic and g(0, 1) ≠ 0. By disc(f₁f₂) = disc(f₁)disc(f₂)Res(f₁, f₂)²:
    disc(f_s) = 4s · disc(g) · Res(x² − sy², g)².
  The resultant at s = 0 is g(0, 1)² ≠ 0, and 4 ≠ 0. So disc(f_s) has a simple zero at s = 0, and m = 1. ∎

**Lemma C.2 (transversal pencil).** Let p ≥ 5 and let F be a quartic with disc(F) ≠ 0. There is a nonempty Zariski open set U ⊂ A⁵ (coefficients of G), defined over k, such that for G ∈ U the polynomial D_G(w) := disc(G + wF) ∈ k[w] has degree 6 and 6 distinct roots, and D_G(0) = disc(G) ≠ 0.

*Proof.*
- The leading coefficient of D_G in w is disc(F) ≠ 0, so deg D_G = 6.
- Projection from [F] ∉ Δ is a finite surjective morphism π: Δ → P³. Its scheme-theoretic fibre over the point [G] mod [F] is the intersection of Δ with the line through [F] and [G], which is cut out by D_G. Generic flatness over the normal P³ and integrality of Δ (Lemma C.1) give [k̄(Δ) : k̄(P³)] = deg Δ = 6.
- The inseparable degree of this extension is a power of p dividing 6. For p ≥ 5 it is 1, so the extension is separable and π is étale over a dense open V ⊂ P³. Over V the fibres are 6 reduced points, i.e. D_G has 6 simple roots.
- The condition "disc_w(D_G) · disc(G) ≠ 0" is a polynomial in the coefficients of G with coefficients in k. It is not identically zero, by the above over k̄. So U is open, defined over k, and nonempty. ∎

**Lemma C.3 (local structure at a simple branch point).** Let R be a DVR with uniformizer π, residue field κ of characteristic p ≥ 3, and f ∈ R[x] a monic quartic with v(disc f) = 1. Then f̄ = (x − r)²ḡ with r ∈ κ and ḡ separable, coprime to x − r. The splitting field of f over Frac(R̂) is M(√(πu)), with M/Frac(R̂) unramified with separable residue extension and u a unit. Ramification index ≤ 2 (tame), and every residue field above is separable over κ.

*Proof.*
- Hensel-factor f over R̂ according to the coprime factorization of f̄ into prime-power parts. Then disc f = Π disc(h_j) · Π Res(h_i, h_j)², and the resultants are units.
- A factor h with h̄ = (x − r)^e, e ≥ 2, has e·r ∈ κ (coefficient of x^{e−1}). So r ∈ κ, since e ≤ 4 and p ∤ e for e ∈ {2, 3, 4}, p ≥ 5; for p = 3 and e = 3 this step fails, but p ≥ 5 here. Shift x ↦ x + r̃.
  - e = 2: h = x² + b₁x + b₀ with b_i ∈ πR̂, and disc h = b₁² − 4b₀.
  - e = 3: all of c₀, c₁, c₂ lie in πR̂, and each term of the cubic discriminant has valuation ≥ 2.
  - e = 4: similarly the valuation is ≥ 3.
- Hence v(disc f) = 1 allows exactly one factor h with e = 2 and v(disc h) = 1; all other factors have separable reductions. Two factors with e = 2 would give valuation ≥ 2.
- The factors with separable reduction split over an unramified extension M with separable residue field: the residue extension is generated by roots of ḡ.
- The roots of h are (−b₁ ± √(disc h))/2, generating M(√(disc h)), totally and tamely ramified of degree 2 (p odd), with unchanged residue field. ∎

*Proof of Theorem ChateletFunctionFields/NonInvariance.md-C.*
1. **Choice of P̃.** Apply C.2 with F := P̃₀. By Hilbert irreducibility (k is Hilbertian), the irreducible quartics contain a Hilbert subset of A⁵(k), and Hilbert subsets meet every nonempty Zariski open set. So there is an irreducible P̃ ∈ U(k). It is found by search, because U and irreducibility over k are decidable. Such a P̃ is separable (p ∤ 4), so it is admissible in Poonen §6.
2. **The branch locus is separable.** disc(f_v) = D_{P̃}(v²), with D(w) := disc(P̃ + wP̃₀). D has 6 simple roots and D(0) ≠ 0. Since p is odd, D(v²) ∈ k[v] has 12 simple roots, so every irreducible factor is separable and κ(b)/k is separable for every branch point b. At v = ∞ the fibre P̃₀ is separable, so ∞ is not a branch point.
3. **Points above non-branch points.** disc(f_v) is a unit at b, so Ω/k(v) is unramified at b, and C_i → P¹_v is étale there. Étale over the smooth P¹_k implies smooth over k. This holds even when κ(b)/k is inseparable.
4. **Points above branch points.** D(v²) has a simple zero at b, so v_b(disc f_v) = 1. By C.3 applied to the completion at b, every point of the normalization of P¹ in Ω above b has residue field separable over κ(b), hence over k. The same holds for every intermediate field, i.e. for every C_i. A regular point with residue field separable over k is smooth (Stacks, Algebra, Lemma 10.140.5 [00TV]; equivalently EGA IV 17.15).
5. So every C_i is smooth over k. Then ChateletFunctionFields/BrauerManin.md Lemmas B.2–B.3 and Prop B.4 apply verbatim, and the bound #C̃_i(k) ≤ p^{g̃}3^{g̃}(8g̃ − 2)g̃! (Buium–Voloch) is computable. ∎

**Remark (p = 3).** Both C.2 (the inseparable degree could be 3) and C.3 (a triple root r with 3r = 0) can fail. G3 for p = 3 stays open, and ChateletFunctionFields/BrauerManin.md route (R1) (Szpiro/Kim) is still needed there.

**Consequences.**
- For ResolutionFallout/DecidabilityFourthPass.md/ResolutionFallout/DecidabilityFifthPass.md: ResolutionFallout/ChateletAndRationalPoints.md Cor B's algorithmic existence of Poonen's regular Y is now effective over F_q(B) for p ≥ 5 from read sources.
- The Hilbert-set-meets-open trick is the general device for imposing "generic transversality" on Poonen-type data without losing irreducibility.

---

## D. Further rational surfaces over k

### D.1 Birational invariance — PROVED

**Lemma D.1.** Let X, X′ be smooth projective geometrically integral surfaces over a global function field k (p odd), birational over k, with Br(X_{k^s}) = 0 (e.g. geometrically rational). If X(k) is dense in X(A_k)^{Br}, then X′(k) is dense in X′(A_k)^{Br}.

*Proof.*
- Br is a birational invariant of smooth proper surfaces, by purity for regular 2-dimensional schemes (Auslander–Goldman/Grothendieck), so Br X = Br X′ inside Br k(X).
- Br X/Br₀X ⊆ H¹(k, Pic X_{k^s}) is finite, with generators A_1, …, A_r. Br₀ pairs trivially by reciprocity.
- Let U ≅ U′ be dense opens. Given (P′_v) ∈ X′(A)^{Br} and a finite set S with neighbourhoods W′_v, v ∈ S, move every P′_v into U′(k_v). This is possible because U′(k_v) is dense in the k_v-manifold X′(k_v), and the evaluations of the A_i are locally constant, so they can be kept fixed. For v ∈ S, stay inside W′_v.
- Transport by U′ ≅ U. The evaluations are unchanged, since the classes agree in Br k(X) and the points lie in U. So the transported point lies in X(A)^{Br}.
- Approximate it by x ∈ X(k) inside the transported neighbourhoods, chosen inside U(k_v). Then x ∈ U(k) maps to X′(k) ∩ Π_{v∈S} W′_v. ∎

**Corollary D.1′.** Every smooth projective surface over k (p odd) that is k-birational to a Châtelet surface y² − az² = P(x), deg P ∈ {3, 4}, satisfies X(k) dense in X(A_k)^{Br}. This uses ChateletFunctionFields/WeakApproximation.md Thm A, given Tian. Example: the dP4 surfaces y² − az² = Q(u₀, u₁, u₂), u₀u₂ = u₁² in P⁴, which are Châtelet surfaces via u = (w², wx, x²).

### D.2 Châtelet surfaces with deg P = 5, 6: the ChateletFunctionFields/WeakApproximation.md template — KILLED

- With A = k[x]/(P) of degree n, the CT–Sansuc descent variety is ρN_{A_K/A}(ξ) ∈ k + kθ inside P(A_K) ≅ P^{2n−1}.
- That is n − 2 quadratic conditions, so:
  - n = 5: three quadrics in P⁹;
  - n = 6: four quadrics in P¹¹.
- Tian 1505.06548 covers complete intersections of two quadrics only.
- The function-field circle method for systems of R quadrics needs far more variables than 12 (Lee's F_q(t) Birch-type results need ≫ R²). A fibration over P(k + kθ) with fibres = 2-quadric pieces would need Schinzel-type input on the base.
- So the template stops at deg P ≤ 4 without a new local–global theorem for ≥ 3 quadrics in ≤ 12 variables over F_q(t).

### D.3 dP4 conic bundles with non-constant a(x) — OPEN, exact missing statement

For X → P¹ a conic bundle with 4 degenerate geometric fibres whose generic fibre is (a(x), b(x)) with residues not all equal to one constant, the ChateletFunctionFields/WeakApproximation.md argument needs two inputs:
- (D3-i) the analogue of ChateletFunctionFields/BrauerManin.md Lemma A.3′: a fixed ρ in the torsor parametrization with everywhere-local points mapping exactly to the given adelic point;
- (D3-ii) that the universal (or vertical) torsor is an open subset of a smooth intersection of two quadrics in P^n, n ≥ 5. Then Tian Thm 1.1(3) + 1.2 finish via the ResolutionFallout/ChateletAndRationalPoints.md A.4 fibration.

(D3-ii) holds for dP4 surfaces over number fields (Salberger–Skorobogatov 1991, Duke, cited from memory, not re-read). (D3-i) is the char-p torsor bookkeeping. Not attempted in full; OPEN.

---

## Kills (summary)

1. K-B1: density/union-bound proofs of (N)/(N′). The Hilbert function at fixed d is bounded in e, and Frobenius composites give arbitrarily large degrees.
2. K-B2: ζ-function, ℓ-adic and degree-set obstructions to (N′) are all vacuous.
3. D.2: torus/Tian template for Châtelet deg 5, 6 (3–4 quadrics).
4. Constant-a trick for Wu's arbitrary extension L/k: fails when L contains F_{q²}k.

## Open

1. **(N′)/(N)**: an F_q-smooth pointless hypersurface X′₀ ⊂ P^N, N ≥ 4, with points in every degree occurring on a pointless curve B with simple J_B, containing no F_q-curve birational to a Frobenius twist of B. This gives a smooth hypersurface over F_q(B) beyond étale-BM (prime-to-p).
2. **Wu over function fields**: every non-trivial separable L/k (odd characteristic). Inputs: Creutz–Voloch (done), ChateletFunctionFields/WeakApproximation.md A, and a Châtelet V₀ failing WA over L at a place split completely in L, with non-constant a. The constant-extension case L = F_{q^m}k needs a separate V₀.
3. **G3 at p = 3** (and characteristic 2 throughout).
4. **dP4 conic bundles with non-constant a(x)** (D.3), and the function-field Salberger–Skorobogatov theorem.
5. **(S-sm), (RC-red)**: unchanged from ChateletFunctionFields/WeakApproximation.md.

## Files

- our working notes
- our working notes
- a cited source (0806.1312, 2308.13075, math_0612263, 1909.10102, 2203.09858, 2010.04919, 2106.10643)
