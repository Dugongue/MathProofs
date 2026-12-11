# The repaired Manin statement for hypersurfaces of degree d ≤ 2, and its fidelity

## 0. Setting and notation

Left to Solve problem `wp-manin-conjecture` (statement by @whiteblueman) encodes Manin's conjecture for smooth Fano hypersurfaces over Q. For v in Z^{n+1} write ‖v‖ = max_i |v_i|; v is primitive if gcd(v_0, …, v_n) = 1. For a homogeneous F in Q[X_0, …, X_n] of degree d, a set Gs of homogeneous polynomials and e in N,

  countFn(F, Gs, e)(B) = (1/2) · #{ v primitive : F(v) = 0, g(v) ≠ 0 for all g in Gs, ‖v‖^e ≤ B }.

Hypotheses of the file: 1 ≤ d ≤ n; F homogeneous of degree d;

- (S) for every z in C^{n+1} \ {0} with F(z) = 0 some ∂F/∂X_i(z) ≠ 0;
- (D) every homogeneous G vanishing at all primitive integer zeros of F vanishes at all complex zeros of F.

Write X = V(F) ⊂ P^n. (S) says X is a smooth hypersurface (it also forces F ≠ 0). (D) says X(Q) is Zariski dense in X. Taking G = 1, which is homogeneous of degree 0, (D) forces X(Q) ≠ ∅.

**The repaired statement RM.** Add n ≥ 2, and let Gs range over **finite** sets of homogeneous polynomials. The conclusion asks for ρ, a finite Gs, a primitive zero v of F with g(v) ≠ 0 for all g in Gs, and c > 0 with

  countFn(F, Gs, n+1−d)(B) ~ c · B · (log B)^{ρ−1}   (B → ∞).

- **RM-strict:** ρ = rk Pic(X), the Picard rank over Q.
- **RM-weak:** ρ is existential.

With Gs finite, the survivor set is U(Q), where U = X \ V(∏_{g∈Gs} g). This U is Zariski open, and it is nonempty exactly when some survivor exists (by (D)). Every nonempty open subset of X contains a nonempty open set of this form.

**Anticanonical normalization.** For a smooth hypersurface of degree d in P^n with n ≥ 2, adjunction gives ω_X = O_X(d − n − 1). So −K_X = O_X(e) with e = n + 1 − d, and X is Fano exactly when d ≤ n. Let H be the O(1)-height H([v]) = ‖v‖ (v primitive), which is the standard height for the sup-norm metric at ∞. Then H^e is an anticanonical height for a continuous adelic metric. The file's exponent `n + 1 - d` in N is this e, and no truncation happens because d ≤ n. The predicted count is #{P in U(Q) : H(P)^e ≤ B} ~ c B (log B)^{rk Pic X − 1}. Each point P has exactly the two primitive representatives ±v, so countFn = #{P ∈ U(Q) : H(P)^e ≤ B}. The factor 1/2 in the file is therefore correct.

## 1. Fidelity of RM

**F1 (height).** The height is the anticanonical one: H^e with e = n + 1 − d, as checked above. The max-norm metric at ∞ is continuous but not smooth. The Manin–Peyre setting allows continuous adelic metrics, and for these the predicted leading constant is still defined (Peyre 1995). **No gap.**

**F2 (constant).** RM asks only for c > 0. Manin–Peyre predicts c = α(X)·β(X)·τ_H(closure of X(Q) in X(A_Q)), with β = #H^1(Q, Pic X̄). The positivity is consistent with this: under (D), X(Q) ≠ ∅, so the Brauer set X(A_Q)^{Br} contains X(Q) and has positive Tamagawa measure, and the predicted c is positive. RM is therefore **weaker** than Manin–Peyre exactly by dropping the value of c. Brauer–Manin obstructions to weak approximation, which occur for some cubic surfaces, change only the value of c and not the shape B (log B)^{ρ−1}. A Brauer–Manin obstruction to the Hasse principle makes X(Q) empty, and then (D) fails. So no Brauer–Manin case is a counterexample to RM. For n ≥ 4 we have Br(X) = Br(Q), and this point is empty.

**F3 (ρ − 1 truncation).** In RM-strict, ρ = rk Pic X ≥ 1 because the hyperplane class is ample, so ρ − 1 in N is the true integer and no truncation happens. In RM-weak, ρ = 0 and ρ = 1 give the same function. That is harmless: if N(B) ~ c B (log B)^k, then k is determined by N. So RM-weak for F is equivalent to

  (W) there is a principal open U = X \ V(g) with U(Q) ≠ ∅ and some k in N with N_U(B) ~ c B (log B)^k.

RM-strict adds k = rk Pic X − 1. RM-weak still encodes the a-invariant part of Manin's conjecture (growth linear in B up to logarithms). It drops only the b-invariant.

**F4 (density hypothesis).** (D) is exactly "X(Q) is Zariski dense in X", which is the hypothesis in Manin's conjecture. For d ≤ 2 and n ≥ 2, (D) ⟺ X(Q) ≠ ∅, because a smooth quadric with a rational point, and a linear space, is rational over Q. By Hasse–Minkowski this is also equivalent to F being isotropic over every Q_p and over R. For smooth cubic surfaces, (D) ⟺ X(Q) ≠ ∅ by Segre–Manin unirationality. **No gap.**

**F5 (shape of U).** U ranges over principal opens X \ V(g). Manin's conjecture as usually stated says "there exists a dense open U". Every dense open set contains a principal dense open set, but the asymptotic on U need not pass to a smaller U' unless (U \ U')(Q) is negligible. So RM differs from the bare "∃U" form whenever the closed set that must be removed is not a hypersurface section and the extra points removed with it are not negligible. Two examples: the 27 lines of a cubic surface lie in the hyperplane sections through them, and a line on a cubic threefold lies in a hyperplane section. In the expected picture (Peyre's "all sufficiently small U" form) every proper closed subset outside the accumulating locus contributes o(main term), and then the two forms agree. For d ≤ 2 we prove that they agree unconditionally (Theorem 6). **Gap: formal only, closed for d ≤ 2.**

**F6 (thin sets).** Manin's conjecture in its current form, after Batyrev–Tschinkel's counterexample and the thin-set version of Peyre and Lehmann–Sengupta–Tanimoto, removes a thin set rather than a closed set. RM uses closed sets. The known closed-set counterexamples (Batyrev–Tschinkel cubic bundles; Le Rudulier's Hilb² P²) are not hypersurfaces. We know of no smooth Fano hypersurface where the closed-set version is known to fail, but for d ≥ 3 we do not claim one cannot exist. For d ≤ 2 the closed-set version holds (Section 2). **Gap: RM may be stronger than the thin-set conjecture for some d ≥ 3.** That is not settled here.

**F7 (ρ over Q, not over Q̄).** RM-strict must use rk Pic(X) over Q. For n ≥ 4, Lefschetz gives Pic(X_Q̄) = Z·H, so ρ = 1. For n = 2, X is a conic with a point, X ≅ P^1, and ρ = 1. For n = 3, d = 1 we have X ≅ P^2 and ρ = 1. For n = 3, d = 2, ρ = 2 if det(F) is a square in Q^× and ρ = 1 otherwise (Section 2.4). For n = 3, d = 3, ρ ∈ {1, …, 7} is computed from the Galois action on the 27 lines (Section 1.1).

### 1.1 A Lean-expressible ρ for every case

On a smooth cubic surface, Pic(X_Q̄) is spanned by the 27 lines, and the intersection form on it is nondegenerate. Let G = Gal(Q̄/Q). Then Pic(X) ⊗ Q = (Pic X_Q̄ ⊗ Q)^G: the cokernel of Pic X → (Pic X_Q̄)^G embeds in Br(Q), which is torsion. The averaging operator shows that this space is spanned by the orbit sums O(ℓ) = Σ_{m ∈ G·ℓ} m. The linear map V → Q^{lines} given by x ↦ (x·ℓ)_ℓ is injective, because the form is nondegenerate and the lines span. So

  ρ(X) = rank over Q of the 27 × 27 matrix A(ℓ, ℓ') = Σ_{m ∈ G·ℓ'} (ℓ·m),

where ℓ·m = −1 if ℓ = m, 1 if ℓ ≠ m meet, and 0 if they are disjoint. For a quadric surface the class of either ruling generates the rank-one lattice of each ruling family. G fixes both families or swaps them, according to whether Q(√det F) = Q, which gives the rule in F7.

### 1.2 Draft repaired Lean statement (plain text, not built)

```lean
import Mathlib

namespace RepairedManin
open MvPolynomial Filter Asymptotics

-- Primitive, maxNorm, evalQ, evalC: verbatim from the original file.

/-- Counting function with a FINITE set of equations for the removed closed set. -/
noncomputable def countFn {n : ℕ} (F : MvPolynomial (Fin (n + 1)) ℚ)
    (Gs : Finset (MvPolynomial (Fin (n + 1)) ℚ)) (e : ℕ) (B : ℝ) : ℝ :=
  (Nat.card {v : Fin (n + 1) → ℤ // Primitive v ∧ evalQ F v = 0 ∧
    (∀ g ∈ Gs, evalQ g v ≠ 0) ∧ ((maxNorm v : ℝ) ^ e ≤ B)}) / 2

def SmoothHyp {n : ℕ} (F : MvPolynomial (Fin (n + 1)) ℚ) : Prop :=
  ∀ z : Fin (n + 1) → ℂ, z ≠ 0 → evalC F z = 0 → ∃ i, evalC (pderiv i F) z ≠ 0

def DenseRat {n : ℕ} (F : MvPolynomial (Fin (n + 1)) ℚ) : Prop :=
  ∀ G : MvPolynomial (Fin (n + 1)) ℚ, (∃ e : ℕ, G.IsHomogeneous e) →
    (∀ v : Fin (n + 1) → ℤ, Primitive v → evalQ F v = 0 → evalQ G v = 0) →
    (∀ z : Fin (n + 1) → ℂ, z ≠ 0 → evalC F z = 0 → evalC G z = 0)

/-- The Manin conclusion with exponent `ρ`. -/
def ManinHolds {n : ℕ} (d : ℕ) (F : MvPolynomial (Fin (n + 1)) ℚ) (ρ : ℕ) : Prop :=
  ∃ Gs : Finset (MvPolynomial (Fin (n + 1)) ℚ),
    (∀ g ∈ Gs, ∃ e : ℕ, g.IsHomogeneous e) ∧
    (∃ v : Fin (n + 1) → ℤ, Primitive v ∧ evalQ F v = 0 ∧ ∀ g ∈ Gs, evalQ g v ≠ 0) ∧
    ∃ c : ℝ, 0 < c ∧
      IsEquivalent atTop (countFn F Gs (n + 1 - d))
        (fun B : ℝ => c * B * Real.log B ^ (ρ - 1))

/-- RM-weak. -/
theorem rm_weak : ∀ (n d : ℕ), 2 ≤ n → 1 ≤ d → d ≤ n →
    ∀ F : MvPolynomial (Fin (n + 1)) ℚ, F.IsHomogeneous d → SmoothHyp F → DenseRat F →
      ∃ ρ : ℕ, ManinHolds d F ρ := by
  sorry

/-! Picard rank over ℚ, by cases. -/

abbrev Qbar := AlgebraicClosure ℚ

/-- Lines on the cubic surface `V(F) ⊂ P³` over `ℚ̄`: 2-dimensional subspaces of `ℚ̄⁴` on which
`F` vanishes. -/
def lines (F : MvPolynomial (Fin 4) ℚ) : Set (Submodule Qbar (Fin 4 → Qbar)) :=
  {W | Module.finrank Qbar W = 2 ∧
    ∀ w ∈ W, (MvPolynomial.map (algebraMap ℚ Qbar) F).eval w = 0}

/-- Galois conjugate of a subspace: apply `σ` to every coordinate. -/
def galConj (σ : Qbar ≃ₐ[ℚ] Qbar) (W : Submodule Qbar (Fin 4 → Qbar)) :
    Submodule Qbar (Fin 4 → Qbar) :=
  Submodule.span Qbar ((fun w i => σ (w i)) '' (W : Set (Fin 4 → Qbar)))

/-- Intersection number of two lines on a smooth cubic surface. -/
noncomputable def lineInt (W W' : Submodule Qbar (Fin 4 → Qbar)) : ℚ :=
  by classical exact if W = W' then -1 else if W ⊓ W' = ⊥ then 0 else 1

/-- `ρ` of a smooth cubic surface: rank of `A(ℓ, ℓ') = Σ_{m ∈ Gal·ℓ'} ℓ·m`. -/
noncomputable def cubicSurfaceRank (F : MvPolynomial (Fin 4) ℚ) : ℕ :=
  Module.finrank ℚ (Submodule.span ℚ (Set.range fun ℓ' : lines F =>
    fun ℓ : lines F => ∑ᶠ (m ∈ {m | ∃ σ : Qbar ≃ₐ[ℚ] Qbar, galConj σ ℓ'.1 = m}),
      lineInt ℓ.1 m))

/-- Gram matrix of a quadratic form (entries `∂ᵢ∂ⱼ F`, constants when `deg F = 2`). -/
noncomputable def gram (F : MvPolynomial (Fin 4) ℚ) : Matrix (Fin 4) (Fin 4) ℚ :=
  fun i j => (pderiv i (pderiv j F)).coeff 0

noncomputable def picardRank : (n : ℕ) → ℕ → MvPolynomial (Fin (n + 1)) ℚ → ℕ
  | 3, 2, F => by classical exact if IsSquare (gram F).det then 2 else 1
  | 3, 3, F => cubicSurfaceRank F
  | _, _, _ => 1   -- n = 2 (conics, lines), n = 3 with d = 1, and n ≥ 4 (Lefschetz)

/-- RM-strict. -/
theorem rm_strict : ∀ (n d : ℕ), 2 ≤ n → 1 ≤ d → d ≤ n →
    ∀ F : MvPolynomial (Fin (n + 1)) ℚ, F.IsHomogeneous d → SmoothHyp F → DenseRat F →
      ManinHolds d F (picardRank n d F) := by
  sorry

end RepairedManin
```

Notes on the draft. The `| _, _, _ => 1` branch is correct by F7. The cubic-surface branch is correct by 1.1 for smooth cubic surfaces. The Gram-matrix entries are 2a_{ii} and a_{ij}, so det(gram F) = 16·det(F) when F is written as xᵀ(a_{ij})x. The square class is unchanged.

## 2. Theorems: RM holds for d = 1 and d = 2, every n ≥ 2

**Main Theorem.** Let n ≥ 2 and d ∈ {1, 2}, and let F satisfy (S) and (D). Then RM-strict, and hence RM-weak, holds for F with Gs = ∅. More precisely, with e = n + 1 − d:

| case | X | e | ρ | countFn(B) ~ |
|---|---|---|---|---|
| d = 1, n ≥ 2 | P^{n−1} | n | 1 | c B (Thm 1) |
| d = 2, n = 2 | conic ≅ P^1 | 1 | 1 | c B (Thm 2) |
| d = 2, n = 3, det F ∈ Q^{×2} | P^1 × P^1 | 2 | 2 | c B log B (Thm 3) |
| d = 2, n = 3, det F ∉ Q^{×2} | R_{K/Q} P^1, K = Q(√det F) | 2 | 1 | c B (Thm 4) |
| d = 2, n ≥ 4 | quadric of dim ≥ 3 | n − 1 | 1 | c B (Thm 5) |

Moreover (Theorem 6) the same asymptotic, with the same c, holds for **every** finite Gs that has a survivor. So RM holds in the strong form "for every small principal open U".

Theorems 1–3 are proved from scratch below. Theorems 4 and 5 use Heath-Brown's delta method and Birch's theorem; we give the transfer to sharp max-norm boxes and to primitive vectors in full.

### 2.1 Lattice-point lemmas

**Lemma A (Davenport).** Let L ⊂ R^m be a lattice of rank m with covolume det L, and let a + L be a coset. Let K ⊂ R^m be compact, and suppose K is a finite union of convex sets (or, more generally, has a boundary covered by finitely many Lipschitz images of [0,1]^{m−1}). Then for X ≥ 1,
  #((a + L) ∩ XK) = vol(K) X^m / det L + O_{K,L}(X^{m−1}),
uniformly in a.

This is Davenport's form of Lipschitz's principle (Davenport 1951). The bound counts translates of a fundamental domain that meet the boundary.

**Lemma B (primitive vectors in a congruence class).** Let m ≥ 2, D ≥ 1, a in Z^m, and let K be as in Lemma A. Put

  δ_D(a) = Σ_{k ≥ 1, gcd(k,D) | a} μ(k) / lcm(k, D)^m,

where gcd(k, D) | a means it divides every coordinate. Then

  #{x ∈ Z^m primitive : x ≡ a (mod D), x ∈ XK} = δ_D(a) vol(K) X^m + O(X^{m−1} log X)

as X → ∞. Also Σ_{a mod D} δ_D(a) = 1/ζ(m), and δ_D(a) > 0 whenever gcd(a, D) = 1.

*Proof.* By Möbius inversion over the gcd,
 #{x primitive, x ≡ a, x ∈ XK} = Σ_{k ≥ 1} μ(k) #{x ∈ XK \ {0} : x ≡ a (D), k | x}.
The condition {x ≡ a (D), x ≡ 0 (k)} is empty unless gcd(k, D) | a. Otherwise it defines a coset of lcm(k, D)Z^m. Since K is bounded, the terms with k > c_K X vanish. Lemma A, applied with L = lcm(k,D)Z^m and the rescaled body, gives
 vol(K) X^m / lcm(k,D)^m + O((X/k)^{m−1} + 1)
for each remaining k. Summing over k ≤ c_K X gives an error O(X^{m−1} log X + X). Completing the main sum to all k costs O(X^m Σ_{k > c_K X} k^{−m}) = O(X). Summing δ_D(a) over all classes a mod D gives the density of primitive vectors, which is 1/ζ(m).

For positivity, let gcd(a, D) = 1. Then only k with gcd(k, D) = 1 contribute, and
 δ_D(a) = D^{−m} Σ_{(k,D)=1} μ(k) k^{−m} = D^{−m} ∏_{p ∤ D} (1 − p^{−m}) > 0. ∎

(For a general class, δ_D(a) is the density of the primitive vectors in a + DZ^m. It may be 0, for instance when D = 2 and a ≡ 0.)

### 2.2 Theorem 1: d = 1 (Schanuel)

**Theorem 1.** Let n ≥ 2 and F = Σ α_i X_i ≠ 0 with α in Q^{n+1}. Then

  countFn(F, ∅, n)(B) ~ c_1 B,  c_1 = vol_n({y ∈ V : ‖y‖ ≤ 1}) / (2 ζ(n) det Λ),

where V = ker F ⊂ R^{n+1}, Λ = V ∩ Z^{n+1}, and vol_n and det Λ are taken with the same Euclidean structure on V. Here X ≅ P^{n−1}, −K_X = O(n) and e = n + 1 − 1 = n. So this is RM-strict with ρ = 1.

*Exponent check.* On P^{n−1}, −K = O(n), and the anticanonical height of a point of O(1)-height H is H^n. The condition ‖v‖^e ≤ B with e = n is ‖v‖ ≤ B^{1/n} =: P. The count is ≍ P^n = B, which is linear, as Manin predicts for ρ = 1.

*Proof.* Λ is a lattice of rank n in the n-dimensional space V, and it is saturated: if v = k w with w in Z^{n+1} and v in V, then w is in V. So a vector of Λ is primitive in Z^{n+1} if and only if it is primitive in Λ. Choose a basis of Λ, which identifies Λ with Z^n and V with R^n. Then K = {y ∈ V : ‖y‖ ≤ 1} becomes a compact convex symmetric body of volume vol_n(K)/det Λ. By Lemma B with D = 1 and m = n ≥ 2,

  #{v ∈ Z^{n+1} primitive : F(v) = 0, ‖v‖ ≤ P} = vol_n(K) P^n / (ζ(n) det Λ) + O(P^{n−1} log P).

Divide by 2 and put P = B^{1/n}. Then c_1 > 0 because K has nonempty interior in V. ∎

For F = X_n this gives 2^{n−1} B/ζ(n). That is Schanuel's constant for P^{n−1}(Q) with the max height, #{P : H(P) ≤ T} ~ 2^{n−1} T^n/ζ(n) (Schanuel 1979).

### 2.3 Theorem 2: conics (n = 2, d = 2)

**Theorem 2.** Let F be a nonsingular ternary quadratic form with X(Q) ≠ ∅. Then countFn(F, ∅, 1)(B) ~ c_2 B with c_2 > 0. Here e = 2 + 1 − 2 = 1, X ≅ P^1 has −K_X = O_{P^1}(2) = O_{P^2}(1)|_X, and ρ = 1.

*Parametrization.* Scale F to have integer coefficients and let β be its bilinear form, so that F(x + y) = F(x) + 2β(x, y) + F(y). Let p ∈ Z^3 be a primitive zero, and let ℓ(s,t) = s y_1 + t y_2 parametrize a rational line L ⊂ P^2 not through [p]. Put

  q(s,t) = F(ℓ(s,t)) p − 2 β(p, ℓ(s,t)) ℓ(s,t) ∈ Z[s,t]^3.

The three entries are binary quadratic forms. Then F(q) = F(ℓ)^2 F(p) − 4F(ℓ)β(p,ℓ)^2 + 4β(p,ℓ)^2 F(ℓ) = 0, so q maps into X.

- q is the second intersection of X with the line through p and ℓ(s,t).
- If β(p, ℓ) = 0, that line is the tangent line at p. Then F(ℓ) ≠ 0, since a smooth conic contains no line, and q ∝ p.
- q has no common zero over C: q(s,t) = 0 forces both F(ℓ) = 0 and β(p, ℓ) = 0, because p and ℓ are independent. Then the tangent line at p would lie in X.

So φ = [q] : P^1 → X is a morphism defined over Q, and it is bijective on rational points (projection from p is its inverse). Its degree on O(1) is 2.

*Gcd.* Because q_0, q_1, q_2 have no common zero on P^1, the resultant gives an integer D ≥ 1 and integer binary forms with Σ_i A_i q_i = D s^k and Σ_i A'_i q_i = D t^k (effective Nullstellensatz for binary forms). Hence for primitive (s,t), the gcd g(s,t) = gcd(q_0, q_1, q_2)(s,t) divides gcd(D s^k, D t^k) = D. So g(s,t) = gcd(q(s,t), D) depends only on (s,t) mod D.

*Count.* Since q is even, q(−s,−t) = q(s,t). The primitive pairs ±(s,t) give one point [q(s,t)] with primitive representative v = q(s,t)/g(s,t) and height ‖q(s,t)‖/g(s,t). Hence

  countFn(B) = #{P ∈ X(Q) : H(P) ≤ B} = (1/2) Σ_{a mod D} #{(s,t) primitive, ≡ a (D) : (s,t) ∈ (g(a) B)^{1/2} R},

with R = {y ∈ R^2 : ‖q(y)‖ ≤ 1}. Since q has no common real zero, ‖q(y)‖ ≥ κ|y|^2 for some κ > 0, so R is compact. Since q(λy) = λ^2 q(y), R is star-shaped with continuous radial function r(θ) = ‖q(θ)‖^{−1/2}. Its boundary is a finite union of arcs of the real algebraic curves q_i = ±1, so it is covered by finitely many Lipschitz arcs and Lemma B applies with m = 2. Therefore

  countFn(B) = (1/2) Σ_a δ_D(a) area(R) g(a) B + O(B^{1/2} log B) ~ c_2 B,
  c_2 = (area(R)/2) Σ_{a mod D} g(a) δ_D(a) ≥ area(R)/(2ζ(2)) > 0. ∎

### 2.4 Quadric surfaces: the Picard rank

Let F be a nonsingular quaternary form with X(Q) ≠ ∅. Then F is isotropic, so F ≅ 𝓗 ⊥ F' with 𝓗 the hyperbolic plane and det 𝓗 ≡ −1 mod squares. Hence det F' ≡ −det F.

- **Split case, det F ∈ Q^{×2}.** Then −det F' is a square, so the binary form F' is isotropic and F' ≅ 𝓗. So F ≅ 𝓗 ⊥ 𝓗. There is A ∈ GL_4(Q) and λ ∈ Q^× with F(Ax) = λ(x_0 x_3 − x_1 x_2), and X ≅ P^1 × P^1 by the Segre map. Both rulings are defined over Q, so ρ = 2.
- **Non-split case.** Over K = Q(√det F) the form becomes split, and Gal(K/Q) swaps the two rulings (the discriminant character of a quaternary form is the character of the action on the two families of lines). So ρ = 1 and X ≅ R_{K/Q} P^1.

In both cases Pic X = (Pic X_Q̄)^G, because X(Q) ≠ ∅.

### 2.5 Theorem 3: split quadric surfaces, B log B

**Theorem 3.** In the split case, countFn(F, ∅, 2)(B) ~ c_3 B log B with c_3 > 0. Here e = 3 + 1 − 2 = 2 and ρ = 2, so (log B)^{ρ−1} = log B.

*Set-up.* Let σ(a,b) = (a_0b_0, a_0b_1, a_1b_0, a_1b_1). Choose an integer matrix M, a nonzero rational multiple of A, so that X(Q) = {[Mσ(a,b)]}. For primitive a, b in Z^2, σ(a,b) is primitive, since gcd(a_ib_j) = gcd(a) gcd(b) = 1. Put g(a,b) = gcd(Mσ(a,b)). From adj(M)·Mσ = det(M)σ we get g | D := |det M|, so g depends only on (a,b) mod D. The four pairs (±a, ±b) give the same point, and every point arises this way exactly once up to these signs. With φ(a,b) = ‖Mσ(a,b)‖:

  countFn(B) = (1/4) Σ_{α,β mod D} S_{α,β}((g(α,β)B)^{1/2}),
  S_{α,β}(T) = #{(a,b) primitive : a ≡ α, b ≡ β (D), φ(a,b) ≤ T}.

The function φ is continuous and bihomogeneous: φ(λa, μb) = |λμ| φ(a,b). It is positive when a ≠ 0 and b ≠ 0. So 0 < m_0 ≤ φ(a,b)/(‖a‖‖b‖) ≤ M_0 for constants m_0, M_0.

**Claim.** S_{α,β}(T) = δ_D(α) δ_D(β) J T^2 log T + o(T^2 log T), where

  J = ∫_{1 ≤ ‖u‖ ≤ E} A(u) du,  A(u) = area{y ∈ R^2 : φ(u,y) ≤ 1}.

A(u) is continuous and homogeneous of degree −2 in u. Here E = exp(1).

*Step 1 (uniform inner count).* For u on the unit max-sphere Σ = {‖u‖ = 1}, the region R_u = {y : φ(u,y) ≤ 1} is star-shaped with radial function r_u(θ) = 1/φ(u,θ), θ ∈ Σ. The family {r_u} is uniformly equicontinuous, with values in [1/M_0, 1/m_0], because φ is uniformly continuous on Σ × Σ.

Given ε > 0, partition Σ into finitely many arcs I_1, …, I_K (for u) and J_1, …, J_K (for θ) so that the oscillation of r_u(θ) on each I_i × J_j is less than ε. For u in I_i let
 R_i^− = ∪_j cone(J_j) ∩ {‖y‖ ≤ min_{I_i × J_j} r},
and define R_i^+ with max in place of min. Then R_i^− ⊆ R_u ⊆ R_i^+, and area(R_i^+ \ R_i^−) ≤ C ε. The sets R_i^± are finite unions of convex sets, so Lemma B applies to each of these finitely many sets. Hence there is X_0(ε) such that for all X ≥ X_0 and all u ∈ Σ,

 |#{b primitive, ≡ β : b ∈ X R_u} − δ_D(β) area(R_u) X^2| ≤ C' ε X^2.

For every X > 0 the count is also at most C'' X^2. It is 0 when X < m_0, and at most (2X/m_0 + 1)^2 ≤ C'' X^2 otherwise.

*Step 2 (outer sum).* φ(a,b) ≤ T ⟺ b ∈ (T/‖a‖) R_{â}, where â = a/‖a‖. Also A(a) = ‖a‖^{−2} area(R_â), and the sum is empty for ‖a‖ > T/m_0. Write X_a = T/‖a‖. By Step 1,

 S(T) = δ_D(β) T^2 Σ_{a prim, ≡ α, ‖a‖ ≤ T/m_0} A(a) + E,

where the a with X_a ≥ X_0 contribute at most C'ε T^2 Σ ‖a‖^{−2} ≪ ε T^2 log T. The a with X_a < X_0 satisfy T/X_0 < ‖a‖ ≤ T/m_0. They contribute at most C'' T^2 Σ_{T/X_0 < ‖a‖ ≤ T/m_0} ‖a‖^{−2} ≪ T^2 log(X_0/m_0) = O_ε(T^2).

*Step 3 (equidistribution).* For an arc I ⊆ Σ, the set cone(I) ∩ {‖u‖ ≤ 1} is convex. By Lemma B, N(Y; I) := #{a primitive, ≡ α, ‖a‖ ≤ Y, â ∈ I} = δ_D(α) w_I Y^2 + o(Y^2), with w_I = area(cone(I) ∩ {‖u‖ ≤ 1}). By partial summation,

 Σ_{a counted in N(Y;I), ‖a‖ ≥ 1} ‖a‖^{−2} = N(Y;I)/Y^2 + 2∫_1^Y N(r;I) r^{−3} dr = 2 δ_D(α) w_I log Y + o(log Y).

The function A(â) is uniformly continuous on Σ. Approximate it within ε by a step function on finitely many arcs. Since 2 Σ_I w_I A(û_I) is a Riemann sum for ∫_{1 ≤ ‖u‖ ≤ E} A(u) du = J (by homogeneity, ∫_{cone(I), 1 ≤ ‖u‖ ≤ E} ‖u‖^{−2} du = 2 w_I),

 Σ_{a prim, ≡ α, ‖a‖ ≤ Y} A(a) = δ_D(α) J log Y + o(log Y).

With Y = T/m_0 we have log Y ~ log T. Letting ε → 0 proves the Claim.

*Conclusion.* Since T^2 log T with T = (gB)^{1/2} equals (g/2) B log B + O(B),

 countFn(B) ~ c_3 B log B,  c_3 = (J/8) Σ_{α,β mod D} g(α,β) δ_D(α) δ_D(β) ≥ J/(8 ζ(2)^2) > 0. ∎

*Check.* For F = x_0x_3 − x_1x_2 we take M = I, so D = 1, φ(a,b) = ‖a‖‖b‖, A(u) = 4‖u‖^{−2} and J = 32. This gives c_3 = 4/ζ(2)^2 = 144/π^4, which agrees with the direct hyperbola computation Σ_a #{b : ‖b‖ ≤ T/‖a‖}.

The lines of the two rulings contribute ≍ B each, which is o(B log B). That is why no removal is needed, in line with Manin's prediction for P^1 × P^1.

### 2.6 Theorem 4: non-split quadric surfaces, c B

**Theorem 4.** In the non-split case, countFn(F, ∅, 2)(B) ~ c_4 B with c_4 > 0, and ρ = 1.

*Input (Heath-Brown 1996, the four-variable theorem with non-square determinant).* Let F be a nonsingular integral quaternary quadratic form with det F not a square, and let w ∈ C_c^∞(R^4). Then

 N(w; P) := Σ_{x ∈ Z^4 \ {0}, F(x) = 0} w(x/P) = σ_∞(w) 𝔖 P^2 + O_{w,F}(P^{3/2+ε}).

Here σ_∞(w) = ∫ w dω, where ω is the Leray measure on the real cone C = {F = 0} \ {0}, and 𝔖 = L(1, χ) ∏_p (1 − χ(p)/p) σ_p with χ the character of Q(√det F). We have 𝔖 > 0 when F has a nonsingular zero in every Q_p. That holds here, because X(Q) ≠ ∅ and X is smooth. We apply the input only to w supported in R^4 \ {0}, so any condition on w near 0 is satisfied.

*Transfer to the max-norm box.*

(i) ω is a positive Radon measure on R^4 \ {0}. It satisfies ω(λE) = λ^2 ω(E) and has a smooth positive density on the smooth 3-manifold C. Let S = {1/2 < ‖x‖ ≤ 1}. Then ∂S ∩ C is a semialgebraic set of dimension ≤ 2, so ω(∂S) = 0. Also ω(S) > 0, because C meets the interior of S (scale a rational point).

(ii) Given η > 0, choose w^± ∈ C_c^∞(R^4 \ {0}) with 0 ≤ w^− ≤ 1_S ≤ w^+ ≤ 1 and σ_∞(w^+) − σ_∞(w^−) < η. Then N(w^−;P) ≤ N(1_S;P) ≤ N(w^+;P), so N(1_S; P) ~ ω(S) 𝔖 P^2, and N(1_S; Q) ≤ K Q^2 for all Q ≥ 1.

(iii) N^*(P) := #{x ≠ 0 : F(x) = 0, ‖x‖ ≤ P} = Σ_{j ≥ 0} N(1_S; P/2^j), where only the terms with P/2^j ≥ 1 are nonzero. By dominated convergence with majorant K 4^{−j},

 N^*(P)/P^2 → Σ_j 4^{−j} ω(S) 𝔖 = ω({‖x‖ ≤ 1}) 𝔖.

(iv) By Möbius inversion, N_prim(P) = Σ_{k ≥ 1} μ(k) N^*(P/k). We have |N^*(P/k)| ≤ K' (P/k)^2, and N^*(P/k) = 0 for k > P. Dominated convergence gives N_prim(P) ~ ω({‖x‖ ≤ 1}) 𝔖 P^2/ζ(2).

(v) countFn(B) = N_prim(B^{1/2})/2 ~ c_4 B, with c_4 = ω({‖x‖ ≤ 1}) 𝔖/(2ζ(2)) > 0. ∎

(Theorem 3 can also be derived from Heath-Brown's square-determinant theorem, whose main term is P^2 log P, by the same transfer. The elementary proof in 2.5 avoids the analytic input.)

### 2.7 Theorem 5: quadrics with n ≥ 4

**Theorem 5.** Let n ≥ 4 and let F be a nonsingular quadratic form in m = n + 1 ≥ 5 variables with a nontrivial rational zero. Then countFn(F, ∅, n − 1)(B) ~ c_5 B, with ρ = 1 by Lefschetz.

*Exponent check.* e = n + 1 − 2 = n − 1 = m − 2. The circle method gives #{x : ‖x‖ ≤ P} ≍ P^{m−2}, and P^{m−2} = B when P = B^{1/e}.

*Proof.* Birch 1962 applies because m − dim V^* = m > 2^d (d − 1) = 4, where V^* = {0} by nonsingularity. For the sharp box P·[−1,1]^m it gives

 #{x ∈ Z^m : F(x) = 0, ‖x‖ ≤ P} = 𝔖 J P^{m−2} + O(P^{m−2−δ}),

with J > 0 because a rational zero gives a nonsingular real zero in the open box, and 𝔖 > 0 because there are nonsingular p-adic zeros for all p. Subtract 1 for x = 0 to get N^*(P). By Möbius inversion and dominated convergence with majorant K/k^{m−2} (summable since m − 2 ≥ 3), N_prim(P) ~ 𝔖 J P^{m−2}/ζ(m−2). So countFn(B) ~ 𝔖 J B/(2ζ(n−1)). Heath-Brown 1996 (the theorem for five or more variables) gives the same with a power saving. ∎

### 2.8 Theorem 6: robustness in U

**Theorem 6.** In each case of the Main Theorem, let Gs be any finite set of homogeneous polynomials with a survivor, and put Z = X ∩ V(∏ g). Then #{P ∈ Z(Q) : H(P)^e ≤ B} = o(main term). So countFn(F, Gs, e) has the same asymptotic and the same c as with Gs = ∅.

*Proof.* Since a survivor exists, ∏g does not vanish on X, and Z is a proper closed subset of pure dimension n − 2.

- **Trivial bound.** A closed subvariety of P^n of dimension k has ≪ P^{k+1} rational points of height ≤ P.
- **Pila 1995.** An irreducible subvariety of degree δ ≥ 2 and dimension k over Q has ≪_ε P^{k+1/δ+ε} rational points of height ≤ P. In particular this is o(P^{k+1}). One can also use Serre's thin-set bound P^{k+1/2} log P.
- **Geometrically reducible components.** If a Q-irreducible component of Z is geometrically reducible, Galois permutes its geometric components transitively. A rational point on one of them lies on all of them, so the rational points lie in a closed set of dimension ≤ n − 3.

Now go through the cases.

- **d = 1.** Z ⊂ P^{n−1} has dimension n − 2, so it has ≪ P^{n−1} = B^{(n−1)/n} = o(B) points.
- **Conics.** Z is finite.
- **Quadric surfaces.** Z is a curve. Components of degree ≥ 2 give ≪ P^{3/2+ε} = o(B), since B = P^2. Geometrically reducible components give O(1).
  - Split case: Z contains finitely many Q-lines, each with ≍ P^2 = B points. That is o(B log B).
  - Non-split case: there are no Q-lines. A line over K is swapped by Galois with a line of the other ruling, so its rational points lie in their single intersection point.
- **n ≥ 4.** A smooth quadric of dimension n − 1 contains no linear space of dimension > (n−1)/2. Since n − 2 > (n−1)/2 for n > 3, every geometrically irreducible component of Z has degree ≥ 2. Pila gives o(P^{n−1}) = o(B), and the other components give ≪ P^{n−2}. ∎

## 3. What remains open, and how this relates to the rest

- **d = 1 and d = 2 are completely settled for every n ≥ 2** (Theorems 1–6). Both RM-strict and RM-weak hold, with U = X, and the asymptotic is robust under every finite Gs.
- **d ≥ 3** is the circle-method region. Birch's range n + 1 > 2^d (d − 1) and its later improvements leave a finite set of (n, d) with d ≥ 3 open for general F. This always includes smooth cubic surfaces (n = d = 3), where Manin's conjecture over Q has been open since 1989 for every smooth cubic surface, and the index-one cases (d = n) for small n. The exact table of minimal n per d is outside this package.
- The fidelity gaps that remain are F2 (c is not pinned to Peyre's constant), F5 (principal opens, settled for d ≤ 2) and F6 (closed versus thin exceptional sets, which matters only for d ≥ 3).

## References

- B. J. Birch, Forms in many variables, Proc. Roy. Soc. A 265 (1962).
- H. Davenport, On a principle of Lipschitz, J. London Math. Soc. 26 (1951).
- J. Franke, Yu. I. Manin, Yu. Tschinkel, Rational points of bounded height on Fano varieties, Invent. Math. 95 (1989).
- D. R. Heath-Brown, A new form of the circle method, and its application to quadratic forms, J. reine angew. Math. 481 (1996).
- E. Peyre, Hauteurs et mesures de Tamagawa sur les variétés de Fano, Duke Math. J. 79 (1995).
- J. Pila, Density of integral and rational points on varieties, Astérisque 228 (1995).
- S. H. Schanuel, Heights in number fields, Bull. Soc. Math. France 107 (1979).
- J.-P. Serre, Lectures on the Mordell–Weil theorem, §13.
- V. V. Batyrev, Yu. Tschinkel, Rational points on some Fano cubic bundles, C. R. Acad. Sci. 323 (1996); C. Le Rudulier (Hilb² P²); B. Lehmann, A. K. Sengupta, S. Tanimoto (thin exceptional sets).
