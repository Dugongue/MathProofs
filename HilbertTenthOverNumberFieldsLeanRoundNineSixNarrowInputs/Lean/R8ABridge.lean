import Mathproof.H10NumberFields.R7DProp314
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Assembly.Realize
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.System.Base
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.System.Glue

/-!
# Deicyde's Selmer system `Σ(𝒞)` versus our Monsky system `N(l)`

Deicyde's `Config.IsSol` (vendored, `Vendor/Deicyde/RouteK/System/Selmer.lean`, Apache-2.0) is the
full 2-Selmer system with unknowns `(a₀, a₁, b₀, b₁, u, v)`. Our `R7D.InN` (arXiv 2611.16130 v1
Def. 3.4; v2 Lemma 2.4, system (2.2)) is its homogeneous part `a₀ = a₁ = b₀ = b₁ = 0`.

* `HomSol 𝒞 u v`: the homogeneous rows.
* `sum_monsky`: `Σ_x (Ku)_x = (Λ + 1)·(λ·u)`, `Λ = Σ λ` (reciprocity, summed).
* For `c(𝒞) = 5`: every homogeneous solution satisfies the 2-adic rows, and
  `(s, t, u, v) ↦ (s, 0, s, t, u + t𝟏, v + s𝟏)` embeds `𝔽₂² × N` into `sols` (`liftSol_mem`).
  So `#sols = 8` forces `N` to be a line (`homSol_line`): this is `Sel₂ = T ⊕ N`, `#T = 4`.
* `inN_iff`: for a product `d = ∏ f` of distinct odd primes, `R7D.InN d.primeFactors u v` is
  `HomSol (primeCfg f) (u ∘ e) (v ∘ e)` (`lbit = legBit`, `ybit = λ`, `zbit = μ`).
* `spannedB_of_config`: a solution `σ` of `Σ(primeCfg f)` with `a₀ = b₁ = 0`, `u = 𝟏_{p ∣ β}`,
  `μ·v = 0`, and `#sols = 8`, `c = 5`, gives `R7D.SpannedB β (∏ f)`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8A

open ZInQ.RouteK Finset

section ConfigLevel

variable {κ : Type*} [Fintype κ] [DecidableEq κ] (𝒞 : Config κ)

/-- The homogeneous Selmer rows (`a₀ = a₁ = b₀ = b₁ = 0`): Monsky's `N`. -/
def HomSol (u v : κ → ZMod 2) : Prop :=
  ∀ x, 𝒞.monsky u x + 𝒞.lam x * v x = 0 ∧ 𝒞.mu x * u x + 𝒞.monsky v x + 𝒞.lam x * v x = 0

theorem zmod2_mul_self (a : ZMod 2) : a * a = a := by revert a; decide
theorem zmod2_add_self (a : ZMod 2) : a + a = 0 := by revert a; decide

/-- The symmetrized symbols: `Σ_y ([x/y] + [y/x]) = λ_x Λ + λ_x`. -/
theorem sum_bit_symm (x : κ) :
    ∑ y, (𝒞.bit x y + 𝒞.bit y x) = 𝒞.lam x * ∑ y, 𝒞.lam y + 𝒞.lam x := by
  rw [← Finset.add_sum_erase _ _ (mem_univ x), mul_sum, ← Finset.add_sum_erase _ _ (mem_univ x),
    zmod2_add_self, zero_add,
    Finset.sum_congr rfl fun y hy => 𝒞.recip' (Ne.symm (Finset.ne_of_mem_erase hy)),
    zmod2_mul_self]
  linear_combination (norm := (ring_nf; reduce_mod_char)) (0 : ZMod 2)

/-- **Reciprocity summed**: `Σ_x (Ku)_x = (Λ + 1)(λ·u)`. -/
theorem sum_monsky (u : κ → ZMod 2) :
    ∑ x, 𝒞.monsky u x = (∑ y, 𝒞.lam y + 1) * dot 𝒞.lam u := by
  have h : ∀ x, ∑ y, 𝒞.bit x y * u x + ∑ y, 𝒞.bit y x * u x =
      (𝒞.lam x * ∑ y, 𝒞.lam y + 𝒞.lam x) * u x := by
    intro x
    rw [← sum_add_distrib, ← sum_bit_symm, sum_mul]
    exact Finset.sum_congr rfl fun y _ => by ring
  calc ∑ x, 𝒞.monsky u x
      = ∑ x, ∑ y, 𝒞.bit y x * u y + ∑ x, ∑ y, 𝒞.bit y x * u x := by
        simp only [Config.monsky_eq_sum, mul_add, sum_add_distrib]
    _ = ∑ y, ∑ x, 𝒞.bit y x * u y + ∑ x, ∑ y, 𝒞.bit y x * u x := by
        rw [Finset.sum_comm (f := fun x y => 𝒞.bit y x * u y)]
    _ = ∑ x, (∑ y, 𝒞.bit x y * u x + ∑ y, 𝒞.bit y x * u x) := by
        rw [sum_add_distrib]
    _ = ∑ x, (𝒞.lam x * ∑ y, 𝒞.lam y + 𝒞.lam x) * u x := Finset.sum_congr rfl fun x _ => h x
    _ = (∑ y, 𝒞.lam y + 1) * dot 𝒞.lam u := by
        rw [dot, mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        ring

theorem lam_sum_of_five (h5 : 𝒞.prodClass = 5) : ∑ y, 𝒞.lam y = 0 := by
  have := lam8_prod (univ : Finset κ) 𝒞.cls fun x _ => 𝒞.cls_mem x
  rw [show (∏ k ∈ univ, 𝒞.cls k) = 𝒞.prodClass from rfl, h5] at this
  rw [show ∑ y, 𝒞.lam y = ∑ k ∈ univ, lam8 (𝒞.cls k) from rfl, ← this]; decide

theorem mu_sum_of_five (h5 : 𝒞.prodClass = 5) : ∑ y, 𝒞.mu y = 1 := by
  have := mu8_prod (univ : Finset κ) 𝒞.cls fun x _ => 𝒞.cls_mem x
  rw [show (∏ k ∈ univ, 𝒞.cls k) = 𝒞.prodClass from rfl, h5] at this
  rw [show ∑ y, 𝒞.mu y = ∑ k ∈ univ, mu8 (𝒞.cls k) from rfl, ← this]; decide

variable {𝒞}

theorem HomSol.dot_lam (h5 : 𝒞.prodClass = 5) {u v : κ → ZMod 2} (h : HomSol 𝒞 u v) :
    dot 𝒞.lam v = dot 𝒞.lam u := by
  have hs : ∑ x, (𝒞.monsky u x + 𝒞.lam x * v x) = 0 :=
    Finset.sum_eq_zero fun x _ => (h x).1
  rw [sum_add_distrib, sum_monsky, lam_sum_of_five 𝒞 h5, zero_add, one_mul] at hs
  have hs' : dot 𝒞.lam u + dot 𝒞.lam v = 0 := hs
  linear_combination (norm := (ring_nf; reduce_mod_char)) hs'

theorem HomSol.dot_mu (h5 : 𝒞.prodClass = 5) {u v : κ → ZMod 2} (h : HomSol 𝒞 u v) :
    dot 𝒞.mu u = 0 := by
  have hs : ∑ x, (𝒞.mu x * u x + 𝒞.monsky v x + 𝒞.lam x * v x) = 0 :=
    Finset.sum_eq_zero fun x _ => (h x).2
  rw [sum_add_distrib, sum_add_distrib, sum_monsky, lam_sum_of_five 𝒞 h5, zero_add,
    one_mul] at hs
  have hs' : dot 𝒞.mu u + dot 𝒞.lam v + dot 𝒞.lam v = 0 := hs
  linear_combination (norm := (ring_nf; reduce_mod_char)) hs'

theorem monsky_add_const (u : κ → ZMod 2) (t : ZMod 2) (x : κ) :
    𝒞.monsky (fun y => u y + t) x = 𝒞.monsky u x := by
  unfold Config.monsky
  exact Finset.sum_congr rfl fun y _ => by
    have := zmod2_add_self t
    linear_combination 𝒞.bit y x * this

theorem dot_add_const (w u : κ → ZMod 2) (t : ZMod 2) :
    dot w (fun y => u y + t) = dot w u + t * ∑ y, w y := by
  unfold dot; rw [mul_sum, ← sum_add_distrib]
  exact Finset.sum_congr rfl fun y _ => by ring

/-- The element `(s, 0, s, t, u + t𝟏, v + s𝟏)` of the Selmer system. -/
def liftSol (s t : ZMod 2) (u v : κ → ZMod 2) : Unknowns κ :=
  ⟨s, 0, s, t, fun y => u y + t, fun y => v y + s⟩

theorem liftSol_mem (h5 : 𝒞.prodClass = 5) {u v : κ → ZMod 2} (h : HomSol 𝒞 u v)
    (s t : ZMod 2) : 𝒞.IsSol (liftSol s t u v) := by
  refine ⟨fun x => ?_, fun x => ?_, rfl, ?_⟩
  · simp only [Config.E1, liftSol, monsky_add_const]
    linear_combination (h x).1
  · simp only [Config.E2, liftSol, monsky_add_const]
    linear_combination (h x).2
  · simp only [Config.D, liftSol, h5, Config.twoAdicRows_five, dot_add_const,
      lam_sum_of_five 𝒞 h5, mu_sum_of_five 𝒞 h5, h.dot_mu h5, h.dot_lam h5]
    refine ⟨?_, ?_, ?_⟩ <;> first | trivial | ring

theorem liftSol_injective {s t s' t' : ZMod 2} {u v u' v' : κ → ZMod 2}
    (h : liftSol s t u v = liftSol s' t' u' v') : s = s' ∧ t = t' ∧ u = u' ∧ v = v' := by
  simp only [liftSol, Unknowns.mk.injEq] at h
  obtain ⟨hs, -, -, ht, hu, hv⟩ := h
  subst hs ht
  refine ⟨rfl, rfl, funext fun y => ?_, funext fun y => ?_⟩
  · have := congrFun hu y; simpa using this
  · have := congrFun hv y; simpa using this

theorem homSol_of_mem {σ : Unknowns κ} (hσ : 𝒞.IsSol σ) (ha0 : σ.a0 = 0) (hb1 : σ.b1 = 0) :
    HomSol 𝒞 σ.u σ.v := by
  intro x
  have h1 := hσ.1 x
  have h2 := hσ.2.1 x
  have ha1 := hσ.a1_eq_zero
  have hb0 : σ.b0 = 0 := hσ.2.2.1 ▸ ha0
  simp only [Config.E1, Config.E2, ha0, ha1, hb0, hb1, zero_mul, add_zero] at h1 h2
  exact ⟨h1, h2⟩

theorem homSol_zero : HomSol 𝒞 0 0 := by
  intro x
  simp only [Pi.zero_apply, mul_zero, add_zero]
  unfold Config.monsky
  simp

/-- **`Sel₂ = T ⊕ N` with `#T = 4`**: if `#Σ(𝒞) = 8` and `c(𝒞) = 5`, the homogeneous solutions are
`0` and one non-zero `w`. -/
theorem homSol_line (h5 : 𝒞.prodClass = 5) (hcard : 𝒞.sols.card = 8)
    {u₀ v₀ : κ → ZMod 2} (hw : HomSol 𝒞 u₀ v₀) (hw0 : ¬ (u₀ = 0 ∧ v₀ = 0))
    {u v : κ → ZMod 2} (h : HomSol 𝒞 u v) : (u = 0 ∧ v = 0) ∨ (u = u₀ ∧ v = v₀) := by
  by_contra hc
  push_neg at hc
  obtain ⟨hc1, hc2⟩ := hc
  classical
  let A : Finset ((κ → ZMod 2) × (κ → ZMod 2)) := {(0, 0), (u₀, v₀), (u, v)}
  have hA : A.card = 3 := by
    have e1 : ((0 : κ → ZMod 2), (0 : κ → ZMod 2)) ≠ (u₀, v₀) := fun e =>
      hw0 ⟨(Prod.mk.inj e).1.symm, (Prod.mk.inj e).2.symm⟩
    have e2 : ((0 : κ → ZMod 2), (0 : κ → ZMod 2)) ≠ (u, v) := fun e =>
      (by
        obtain ⟨a, b⟩ := Prod.mk.inj e
        by_cases hu : u = 0
        · exact hc1 hu (b.symm)
        · exact hu a.symm)
    have e3 : (u₀, v₀) ≠ (u, v) := fun e => by
      obtain ⟨a, b⟩ := Prod.mk.inj e
      exact hc2 a.symm b.symm
    rw [card_insert_of_notMem (by simp [e1, e2]), card_pair e3]
  have hmem : ∀ p ∈ A, HomSol 𝒞 p.1 p.2 := by
    intro p hp
    simp only [A, mem_insert, mem_singleton] at hp
    rcases hp with rfl | rfl | rfl
    · exact homSol_zero
    · exact hw
    · exact h
  let F : ZMod 2 × ZMod 2 × ((κ → ZMod 2) × (κ → ZMod 2)) → Unknowns κ :=
    fun q => liftSol q.1 q.2.1 q.2.2.1 q.2.2.2
  let B : Finset (ZMod 2 × ZMod 2 × ((κ → ZMod 2) × (κ → ZMod 2))) :=
    (univ : Finset (ZMod 2)) ×ˢ (univ : Finset (ZMod 2)) ×ˢ A
  have hsub : (B.image F) ⊆ 𝒞.sols := by
    intro σ hσ
    obtain ⟨q, hq, rfl⟩ := mem_image.mp hσ
    simp only [B, mem_product, mem_univ, true_and] at hq
    rw [Config.mem_sols]
    exact liftSol_mem h5 (hmem _ hq) _ _
  have hinj : Set.InjOn F (B : Set _) := by
    rintro ⟨s, t, p, q⟩ - ⟨s', t', p', q'⟩ - he
    obtain ⟨h1, h2, h3, h4⟩ := liftSol_injective he
    simp only [Prod.mk.injEq]; exact ⟨h1, h2, h3, h4⟩
  have := card_le_card hsub
  rw [card_image_of_injOn hinj, card_product, card_product, hA, hcard] at this
  simp [ZMod.card] at this

end ConfigLevel

/-! ## Bits of a family of odd primes -/

theorem lam8_natCast {p : ℕ} (hp : p % 2 = 1) : lam8 (p : ZMod 8) = R7D.ybit p := by
  have h4 : p % 4 = p % 8 % 4 := (Nat.mod_mod_of_dvd p (by norm_num : 4 ∣ 8)).symm
  unfold R7D.ybit
  rw [h4]
  have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
  rcases h with h | h | h | h <;> rw [natCast_zmod8_of_mod h, h] <;> decide

theorem mu8_natCast {p : ℕ} (hp : p % 2 = 1) : mu8 (p : ZMod 8) = R7D.zbit p := by
  unfold R7D.zbit
  have h : p % 8 = 1 ∨ p % 8 = 3 ∨ p % 8 = 5 ∨ p % 8 = 7 := by omega
  rcases h with h | h | h | h <;> rw [natCast_zmod8_of_mod h, h] <;> decide

theorem lbit_eq_legBit {q : ℕ} (hq : q.Prime) (r : ℕ) : R7D.lbit q r = legBit q r := by
  have := Fact.mk hq
  unfold R7D.lbit
  rcases legBit_eq_zero_or_one q r with h | h
  · rw [h, if_neg]
    intro hJ
    rw [← jacobiSym.legendreSym.to_jacobiSym] at hJ
    have := legBit_eq_one_iff.mpr hJ
    rw [h] at this; exact absurd this (by decide)
  · rw [h, if_pos]
    rw [← jacobiSym.legendreSym.to_jacobiSym]
    exact legBit_eq_one_iff.mp h

/-- `(A u)_q = Σ_r [r/q] (u_r + u_q)` (the diagonal makes the row sums vanish). -/
theorem amat_mulVec_apply (S : Finset ℕ) (u : S → ZMod 2) (q : S) :
    (R7D.amat S).mulVec u q = ∑ r : S, R7D.lbit (q : ℕ) (r : ℕ) * (u r + u q) := by
  simp only [Matrix.mulVec, dotProduct, R7D.amat]
  rw [← Finset.add_sum_erase _ _ (mem_univ q), ← Finset.add_sum_erase _ _ (mem_univ q)]
  simp only [if_true, zmod2_add_self, mul_zero, zero_add]
  rw [sum_mul, ← sum_add_distrib]
  refine Finset.sum_congr rfl fun r hr => ?_
  rw [if_neg (Ne.symm (Finset.ne_of_mem_erase hr))]
  ring

section Family

variable {κ : Type*} [Fintype κ] [DecidableEq κ] (f : κ → ℕ) (hf : Function.Injective f)
  (hp : ∀ k, (f k).Prime ∧ f k ≠ 2)

include hf hp in
theorem mem_primeFactors_prod (k : κ) : f k ∈ (∏ k, f k).primeFactors := by
  rw [primeFactors_prod_primes f hf hp]; exact mem_image_of_mem f (mem_univ k)

/-- `κ ≃ (∏ f).primeFactors`, `k ↦ f k`. -/
noncomputable def famEquiv : κ ≃ (∏ k, f k).primeFactors :=
  Equiv.ofBijective (fun k => ⟨f k, mem_primeFactors_prod f hf hp k⟩)
    ⟨fun a b h => hf (congrArg Subtype.val h), fun q => by
      have h : q.1 ∈ univ.image f := by
        rw [← primeFactors_prod_primes f hf hp]; exact q.2
      obtain ⟨k, -, hk⟩ := mem_image.mp h
      exact ⟨k, Subtype.ext hk⟩⟩

@[simp] theorem famEquiv_val (k : κ) : (famEquiv f hf hp k : ℕ) = f k := rfl

include hp in
theorem f_odd (k : κ) : f k % 2 = 1 :=
  Nat.odd_iff.mp (((hp k).1.eq_two_or_odd').resolve_left (hp k).2)

variable {f hf hp}

/-- **`InN` is the homogeneous Selmer system** of the family (for any `e` with `e k = f k`). -/
theorem inN_iff (e : κ ≃ (∏ k, f k).primeFactors) (he : ∀ k, (e k : ℕ) = f k)
    (u v : (∏ k, f k).primeFactors → ZMod 2) :
    R7D.InN (∏ k, f k).primeFactors u v ↔ HomSol (primeCfg f hf hp) (u ∘ e) (v ∘ e) := by
  have hK : ∀ (w : (∏ k, f k).primeFactors → ZMod 2) (x : κ),
      (R7D.amat _).mulVec w (e x) = (primeCfg f hf hp).monsky (w ∘ e) x := by
    intro w x
    rw [amat_mulVec_apply, Config.monsky_eq_sum, ← e.sum_comp]
    refine Finset.sum_congr rfl fun y _ => ?_
    simp only [Function.comp_apply, primeCfg_bit, he]
    rw [lbit_eq_legBit (hp x).1]
  have hl : ∀ x, (primeCfg f hf hp).lam x = R7D.ybit (f x) := fun x => lam8_natCast (f_odd f hp x)
  have hm : ∀ x, (primeCfg f hf hp).mu x = R7D.zbit (f x) := fun x => mu8_natCast (f_odd f hp x)
  unfold R7D.InN HomSol
  constructor
  · rintro ⟨h1, h2⟩ x
    have a := congrFun h1 (e x)
    have b := congrFun h2 (e x)
    simp only [Pi.add_apply, Pi.zero_apply, R7D.dg, R7D.yv, R7D.zv, he] at a b
    rw [hK] at a b
    rw [hl, hm]
    exact ⟨by simpa using a, by simpa [add_assoc] using b⟩
  · intro h
    refine ⟨funext fun q => ?_, funext fun q => ?_⟩
    · obtain ⟨x, rfl⟩ := e.surjective q
      have := (h x).1
      simp only [Pi.add_apply, Pi.zero_apply, R7D.dg, R7D.yv, he]
      rw [hK]
      rw [hl] at this; simpa using this
    · obtain ⟨x, rfl⟩ := e.surjective q
      have := (h x).2
      simp only [Pi.add_apply, Pi.zero_apply, R7D.dg, R7D.yv, R7D.zv, he]
      rw [hK]
      rw [hl, hm] at this; simpa [add_assoc] using this

theorem prodClass_primeCfg : (primeCfg f hf hp).prodClass = ((∏ k, f k : ℕ) : ZMod 8) := by
  rw [Config.prodClass, Nat.cast_prod]; rfl

/-- **From a Selmer certificate with `μ·v = 0` to `SpannedB`.** -/
theorem spannedB_of_config (β : ℕ) (h5 : (primeCfg f hf hp).prodClass = 5)
    (hcard : (primeCfg f hf hp).sols.card = 8) {σ : Unknowns κ}
    (hσ : (primeCfg f hf hp).IsSol σ) (ha0 : σ.a0 = 0) (hb1 : σ.b1 = 0)
    (hu : ∀ k, σ.u k = if f k ∣ β then 1 else 0) (hβ : ∃ k, f k ∣ β)
    (hmu : dot (primeCfg f hf hp).mu σ.v = 0) : R7D.SpannedB β (∏ k, f k) := by
  let e := famEquiv f hf hp
  have he : ∀ k, (e k : ℕ) = f k := fun _ => rfl
  have huB : R7D.uB β (∏ k, f k) ∘ e = σ.u := by
    funext k; simp only [Function.comp_apply, R7D.uB, hu, he]
  have hH := homSol_of_mem hσ ha0 hb1
  have hne : ¬ (σ.u = 0 ∧ σ.v = 0) := by
    rintro ⟨h0, -⟩
    obtain ⟨k, hk⟩ := hβ
    have := congrFun h0 k
    rw [hu, if_pos hk] at this
    simp at this
  have hve : (σ.v ∘ e.symm) ∘ e = σ.v := by funext k; simp
  refine ⟨σ.v ∘ e.symm, ⟨?_, ?_, ?_⟩, ?_⟩
  · rw [inN_iff (hf := hf) (hp := hp) e he, huB, hve]
    exact hH
  · rintro ⟨h1, h2⟩
    apply hne
    refine ⟨?_, ?_⟩
    · rw [← huB, h1]; rfl
    · funext k
      have := congrFun h2 (e k)
      simpa using this
  · intro u' v' hN
    rw [inN_iff (hf := hf) (hp := hp) e he] at hN
    rcases homSol_line h5 hcard hH hne hN with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · left
      refine ⟨funext fun q => ?_, funext fun q => ?_⟩
      · obtain ⟨k, rfl⟩ := e.surjective q; exact congrFun h1 k
      · obtain ⟨k, rfl⟩ := e.surjective q; exact congrFun h2 k
    · right
      refine ⟨funext fun q => ?_, funext fun q => ?_⟩
      · obtain ⟨k, rfl⟩ := e.surjective q
        have := congrFun h1 k
        rw [← huB] at this; exact this
      · obtain ⟨k, rfl⟩ := e.surjective q
        have := congrFun h2 k
        simpa using this
  · rw [← hmu]
    unfold dotProduct dot
    rw [← e.sum_comp]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [R7D.zv, Function.comp_apply, Equiv.symm_apply_apply, he]
    rw [show (primeCfg f hf hp).mu k = mu8 ((f k : ℕ) : ZMod 8) from rfl, mu8_natCast (f_odd f hp k)]

end Family

end R8A
end H10NumberFields

#print axioms H10NumberFields.R8A.homSol_line
#print axioms H10NumberFields.R8A.inN_iff
#print axioms H10NumberFields.R8A.spannedB_of_config
