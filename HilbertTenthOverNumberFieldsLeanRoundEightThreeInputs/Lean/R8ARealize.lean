import Mathproof.H10NumberFields.R8ASigma
import Mathproof.H10NumberFields.Vendor.Deicyde.RouteK.Slots

/-!
# `R7D.Gap_Prop311` is a theorem (v2 Theorem 2.3, the star graph)

Source: arXiv 2611.16130 v2, Theorem 2.3 and its proof (the auxiliary primes `q₀`, `r_p`, `r_ℓ`,
`n = β q₀ Π r_p Π r_ℓ`); the same construction is Deicyde `docs/research/slot-k.md` §2.4–2.5. The
slots come from Deicyde's `exists_slots` (vendored, Apache-2.0; it uses Dirichlet's theorem through
Mathlib's `Nat.setOf_prime_and_eq_mod_infinite`). The Selmer-system counts are Deicyde's Lemmas 1–3
(`Partners.card_sols`, `Gluing.card_sols`, `base_card_sols'`), assembled in `R8ASigma`, and
`R8ABridge` turns `#Σ = 8` plus the lifted class into `R7D.SpannedB`.

With `β > 0`, `β ≡ 7 (mod 8)`, `η ≡ 1 (mod 8)` and (3.7), `n = β q₀ Π r_p Π r_ℓ` has `n ≡ 5 (mod 8)`,
is squarefree, prime to `η`, and both `N(n)` and `N(nη)` are lines spanned by `(𝟏_B, v)`, `zᵀv = 0`.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8A

open ZInQ.RouteK Finset

/-! ## Number-theoretic helpers -/

theorem legBit_eq_zero_of_jacobi {p : ℕ} (hp : p.Prime) {a : ℤ} (h : jacobiSym a p = 1) :
    legBit p a = 0 := by
  have := Fact.mk hp
  rcases legBit_eq_zero_or_one p a with h0 | h1
  · exact h0
  · have h2 := legBit_eq_one_iff.mp h1
    rw [jacobiSym.legendreSym.to_jacobiSym, h] at h2
    norm_num at h2

/-- `Σ_{q∈S} [q/p] = [Π S/p]` for a set of primes different from `p`. -/
theorem sum_legBit_eq {p : ℕ} (hp : p.Prime) (S : Finset ℕ) (hS : ∀ q ∈ S, q.Prime ∧ q ≠ p) :
    ∑ q ∈ S, legBit p (q : ℤ) = legBit p ((∏ q ∈ S, q : ℕ) : ℤ) := by
  have := Fact.mk hp
  rw [Nat.cast_prod, legBit_prod S (fun q => (q : ℤ)) fun q hq =>
    natCast_zmod_ne_zero_of_prime_ne hp (hS q hq).1 (hS q hq).2.symm]

theorem not_dvd_of_not_dvd_mul {x β θ : ℕ} (h : ¬ (x : ℤ) ∣ 2 * (β : ℤ) * (θ : ℤ)) :
    ¬ x ∣ β ∧ ¬ x ∣ θ := by
  refine ⟨fun hx => h ?_, fun hx => h ?_⟩
  · exact Dvd.dvd.mul_right (Dvd.dvd.mul_left (Int.natCast_dvd_natCast.mpr hx) 2) _
  · exact Dvd.dvd.mul_left (Int.natCast_dvd_natCast.mpr hx) _

theorem primesOf_natCast (m : ℕ) : primesOf (m : ℤ) = m.primeFactors := by
  simp [primesOf]

theorem signBit_natCast (m : ℕ) : signBit (m : ℤ) = 0 := by
  unfold signBit; rw [if_neg (by omega)]

theorem cast8 {n a : ℕ} (h : n % 8 = a) : (n : ZMod 8) = (a : ZMod 8) := natCast_zmod8_of_mod h

/-! ## The construction -/

section Construction

variable {β η p₀ : ℕ} (D : Slots (β : ℤ) (η : ℤ) p₀)

/-- `G = P ∖ {p₀}`. -/
abbrev GG (β p₀ : ℕ) := ↥(primesOf (β : ℤ) \ {p₀})
/-- `T`. -/
abbrev TT (η : ℕ) := ↥(primesOf (η : ℤ))

/-- `Option G → P`, `none ↦ p₀`. -/
def fP (p₀ : ℕ) {β : ℕ} : Option (GG β p₀) → ℕ := fun o => o.elim p₀ Subtype.val
/-- `P ∪ R_P`. -/
def fX : Option (GG β p₀) ⊕ GG β p₀ → ℕ := Sum.elim (fP p₀) fun g => D.rP g
/-- `{q₀} ∪ P ∪ R_P`. -/
def fS : Unit ⊕ (Option (GG β p₀) ⊕ GG β p₀) → ℕ := Sum.elim (fun _ => D.q₀) (fX D)
/-- The primes of `d₁ = n`. -/
def f₁ : (Unit ⊕ (Option (GG β p₀) ⊕ GG β p₀)) ⊕ TT η → ℕ := Sum.elim (fS D) fun ℓ => D.rT ℓ
/-- `Option T → {q₀} ∪ T`, `none ↦ q₀`. -/
def fQ : Option (TT η) → ℕ := fun o => o.elim D.q₀ Subtype.val
/-- The primes of `d₂ = nη`. -/
def f₂ : (Option (GG β p₀) ⊕ GG β p₀) ⊕ (Option (TT η) ⊕ TT η) → ℕ :=
  Sum.elim (fX D) (Sum.elim (fQ D) fun ℓ => D.rT ℓ)

variable (hβ7 : β % 8 = 7) (hη1 : η % 8 = 1) (hβsq : Squarefree β) (hηsq : Squarefree η)
  (hcop : Nat.Coprime β η) (hp₀ : p₀ ∈ primesOf (β : ℤ))
  (hJη : ∀ b ∈ β.primeFactors, jacobiSym (η : ℤ) b = 1)
  (hJβ : ∀ j ∈ η.primeFactors, jacobiSym (β : ℤ) j = 1)

include hβ7 in
theorem mem_P {p : ℕ} (hp : p ∈ primesOf (β : ℤ)) : p.Prime ∧ p ∣ β ∧ p ≠ 2 := by
  rw [primesOf_natCast] at hp
  obtain ⟨h1, h2, -⟩ := Nat.mem_primeFactors.mp hp
  refine ⟨h1, h2, fun h => ?_⟩
  subst h; omega

include hη1 in
theorem mem_T {p : ℕ} (hp : p ∈ primesOf (η : ℤ)) : p.Prime ∧ p ∣ η ∧ p ≠ 2 := by
  rw [primesOf_natCast] at hp
  obtain ⟨h1, h2, -⟩ := Nat.mem_primeFactors.mp hp
  refine ⟨h1, h2, fun h => ?_⟩
  subst h; omega

theorem mem_G (g : GG β p₀) : (g : ℕ) ∈ primesOf (β : ℤ) ∧ (g : ℕ) ≠ p₀ := by
  have := Finset.mem_sdiff.mp g.2
  exact ⟨this.1, fun h => this.2 (Finset.mem_singleton.mpr h)⟩

include hp₀ in
theorem fP_mem (o : Option (GG β p₀)) : fP p₀ o ∈ primesOf (β : ℤ) := by
  rcases o with _ | g
  · exact hp₀
  · exact (mem_G g).1

theorem q₀_nd : ¬ D.q₀ ∣ β ∧ ¬ D.q₀ ∣ η := not_dvd_of_not_dvd_mul D.q₀_not_dvd
theorem rP_nd (g : GG β p₀) : ¬ D.rP g ∣ β ∧ ¬ D.rP g ∣ η := not_dvd_of_not_dvd_mul (D.rP_not_dvd g g.2)
theorem rT_nd (ℓ : TT η) : ¬ D.rT ℓ ∣ β ∧ ¬ D.rT ℓ ∣ η := not_dvd_of_not_dvd_mul (D.rT_not_dvd ℓ ℓ.2)

theorem q₀_ne2 : D.q₀ ≠ 2 := by have := D.q₀_mod_eight; omega
theorem rP_ne2 (g : GG β p₀) : D.rP g ≠ 2 := by have := D.rP_mod_eight g g.2; omega
theorem rT_ne2 (ℓ : TT η) : D.rT ℓ ≠ 2 := by have := D.rT_mod_eight ℓ ℓ.2; omega

include hβ7 hp₀ in
theorem hp₁ : ∀ k, (f₁ D k).Prime ∧ f₁ D k ≠ 2 := by
  rintro ((⟨⟩ | (o | g)) | ℓ)
  · exact ⟨D.q₀_prime, q₀_ne2 D⟩
  · have := mem_P hβ7 (fP_mem hp₀ o); exact ⟨this.1, this.2.2⟩
  · exact ⟨D.rP_prime g g.2, rP_ne2 D g⟩
  · exact ⟨D.rT_prime ℓ ℓ.2, rT_ne2 D ℓ⟩

include hβ7 hη1 hp₀ in
theorem hp₂ : ∀ k, (f₂ D k).Prime ∧ f₂ D k ≠ 2 := by
  rintro ((o | g) | ((_ | ℓ) | ℓ))
  · have := mem_P hβ7 (fP_mem hp₀ o); exact ⟨this.1, this.2.2⟩
  · exact ⟨D.rP_prime g g.2, rP_ne2 D g⟩
  · exact ⟨D.q₀_prime, q₀_ne2 D⟩
  · have := mem_T hη1 ℓ.2; exact ⟨this.1, this.2.2⟩
  · exact ⟨D.rT_prime ℓ ℓ.2, rT_ne2 D ℓ⟩

theorem option_elim_injective {α : Type*} (a : ℕ) {g : α → ℕ} (hg : Function.Injective g)
    (hne : ∀ x, g x ≠ a) : Function.Injective (fun o : Option α => o.elim a g) := by
  rintro (_ | x) (_ | y) h
  · rfl
  · exact absurd h.symm (hne y)
  · exact absurd h (hne x)
  · exact congrArg some (hg h)

theorem fP_injective : Function.Injective (fP p₀ (β := β)) :=
  option_elim_injective p₀ Subtype.val_injective fun g => (mem_G g).2

theorem rP_injective : Function.Injective fun g : GG β p₀ => D.rP g := fun a b h =>
  Subtype.ext (D.rP_injOn a.2 b.2 h)

theorem rT_injective : Function.Injective fun ℓ : TT η => D.rT ℓ := fun a b h =>
  Subtype.ext (D.rT_injOn a.2 b.2 h)

include hβ7 hp₀ in
theorem fX_injective : Function.Injective (fX D) :=
  Function.Injective.sumElim fP_injective (rP_injective D) fun o g h =>
    (rP_nd D g).1 (h ▸ (mem_P hβ7 (fP_mem hp₀ o)).2.1)

include hβ7 hp₀ in
theorem fS_injective : Function.Injective (fS D) := by
  refine Function.Injective.sumElim (fun _ _ _ => rfl) (fX_injective D hβ7 hp₀) ?_
  rintro ⟨⟩ (o | g) h
  · exact (q₀_nd D).1 (h ▸ (mem_P hβ7 (fP_mem hp₀ o)).2.1)
  · exact D.rP_ne_q₀ g g.2 h.symm

include hβ7 hp₀ in
theorem f₁_injective : Function.Injective (f₁ D) := by
  refine Function.Injective.sumElim (fS_injective D hβ7 hp₀) (rT_injective D) ?_
  rintro (⟨⟩ | (o | g)) ℓ h
  · exact D.rT_ne_q₀ ℓ ℓ.2 h.symm
  · exact (rT_nd D ℓ).1 (h ▸ (mem_P hβ7 (fP_mem hp₀ o)).2.1)
  · exact D.rT_ne_rP ℓ ℓ.2 g g.2 h.symm

include hη1 in
theorem fQ_injective : Function.Injective (fQ D) :=
  option_elim_injective D.q₀ Subtype.val_injective fun ℓ h =>
    (q₀_nd D).2 (h ▸ (mem_T hη1 ℓ.2).2.1)

include hη1 in
theorem fR_injective : Function.Injective (Sum.elim (fQ D) fun ℓ : TT η => D.rT ℓ) := by
  refine Function.Injective.sumElim (fQ_injective D hη1) (rT_injective D) ?_
  rintro (_ | ℓ') ℓ h
  · exact D.rT_ne_q₀ ℓ ℓ.2 h.symm
  · exact (rT_nd D ℓ).2 (h ▸ (mem_T hη1 ℓ'.2).2.1)

include hβ7 hη1 hcop hp₀ in
theorem f₂_injective : Function.Injective (f₂ D) := by
  refine Function.Injective.sumElim (fX_injective D hβ7 hp₀) (fR_injective D hη1) ?_
  rintro (o | g) ((_ | ℓ) | ℓ) h
  · exact (q₀_nd D).1 ((show fP p₀ o = D.q₀ from h) ▸ (mem_P hβ7 (fP_mem hp₀ o)).2.1)
  · have h1 := mem_P hβ7 (fP_mem hp₀ o)
    have h2 := mem_T hη1 ℓ.2
    have hc : Nat.Coprime (fP p₀ o) η := Nat.Coprime.coprime_dvd_left h1.2.1 hcop
    have : fP p₀ o ∣ η := by
      have h3 := h2.2.1
      exact (show fP p₀ o = (ℓ : ℕ) from h) ▸ h3
    exact h1.1.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hc this)
  · exact (rT_nd D ℓ).1 ((show fP p₀ o = D.rT ℓ from h) ▸ (mem_P hβ7 (fP_mem hp₀ o)).2.1)
  · exact D.rP_ne_q₀ g g.2 h
  · exact (rP_nd D g).2 ((show D.rP g = (ℓ : ℕ) from h) ▸ (mem_T hη1 ℓ.2).2.1)
  · exact D.rT_ne_rP ℓ ℓ.2 g g.2 h.symm

/-! ### Sums and products over the index types -/

include hp₀ in
theorem sum_fP {M : Type*} [AddCommMonoid M] (F : ℕ → M) :
    ∑ o : Option (GG β p₀), F (fP p₀ o) = ∑ p ∈ primesOf (β : ℤ), F p := by
  rw [Fintype.sum_option]
  simp only [fP, Option.elim]
  rw [Finset.sum_coe_sort (primesOf (β : ℤ) \ {p₀}) F, Finset.sdiff_singleton_eq_erase,
    Finset.add_sum_erase _ _ hp₀]

include hp₀ hβsq in
theorem prod_fP : ∏ o : Option (GG β p₀), fP p₀ o = β := by
  rw [Fintype.prod_option]
  simp only [fP, Option.elim]
  have h1 : (∏ i : GG β p₀, (i : ℕ)) = ∏ x ∈ (primesOf (β : ℤ)).erase p₀, x := by
    rw [← Finset.sdiff_singleton_eq_erase]; exact Finset.prod_coe_sort _ id
  have h2 := Finset.mul_prod_erase (primesOf (β : ℤ)) (fun x : ℕ => x) hp₀
  rw [h1, h2, primesOf_natCast]
  exact Nat.prod_primeFactors_of_squarefree hβsq

include hηsq in
theorem prod_T : ∏ ℓ : TT η, (ℓ : ℕ) = η := by
  have h1 : (∏ ℓ : TT η, (ℓ : ℕ)) = ∏ x ∈ primesOf (η : ℤ), x := Finset.prod_coe_sort _ id
  rw [h1, primesOf_natCast]
  exact Nat.prod_primeFactors_of_squarefree hηsq

theorem sum_fQ {M : Type*} [AddCommMonoid M] (F : ℕ → M) :
    ∑ o : Option (TT η), F (fQ D o) = F D.q₀ + ∑ ℓ ∈ primesOf (η : ℤ), F ℓ := by
  rw [Fintype.sum_option]
  simp only [fQ, Option.elim]
  rw [Finset.sum_coe_sort (primesOf (η : ℤ)) F]

include hηsq in
theorem prod_fQ : ∏ o : Option (TT η), fQ D o = D.q₀ * η := by
  rw [Fintype.prod_option]
  simp only [fQ, Option.elim]
  rw [prod_T hηsq]

include hp₀ hβsq in
theorem prod_f₁ : ∏ k, f₁ D k = D.q₀ * (β * ∏ g : GG β p₀, D.rP g) * ∏ ℓ : TT η, D.rT ℓ := by
  simp only [f₁, fS, fX, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr, Fintype.prod_unique,
    prod_fP hβsq hp₀]

include hp₀ hβsq hηsq in
theorem prod_f₂ : ∏ k, f₂ D k = (∏ k, f₁ D k) * η := by
  rw [prod_f₁ D hβsq hp₀]
  simp only [f₂, fX, Fintype.prod_sum_type, Sum.elim_inl, Sum.elim_inr, prod_fP hβsq hp₀,
    prod_fQ D hηsq]
  ring

/-! ### Symbols -/

include hβ7 hη1 hcop hηsq hJη in
/-- `[θ/p] = 0`: for `p ∈ P`, `Σ_{ℓ∈T}[ℓ/p] = 0`. -/
theorem sum_T_at_P {p : ℕ} (hp : p ∈ primesOf (β : ℤ)) :
    ∑ ℓ ∈ primesOf (η : ℤ), legBit p (ℓ : ℤ) = 0 := by
  have hP := mem_P hβ7 hp
  rw [sum_legBit_eq hP.1 _ fun ℓ hℓ => ⟨(mem_T hη1 hℓ).1, fun h => ?_⟩]
  · rw [primesOf_natCast, Nat.prod_primeFactors_of_squarefree hηsq]
    exact legBit_eq_zero_of_jacobi hP.1 (hJη p (by rw [← primesOf_natCast]; exact hp))
  · have hc : Nat.Coprime p η := Nat.Coprime.coprime_dvd_left hP.2.1 hcop
    exact hP.1.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hc (h ▸ (mem_T hη1 hℓ).2.1))

include hβ7 hη1 hcop hβsq hp₀ hJβ in
/-- `[β/ℓ] = 0`: for `ℓ ∈ T`, `Σ_{p∈P}[p/ℓ] = 0`. -/
theorem sum_P_at_T {ℓ : ℕ} (hℓ : ℓ ∈ primesOf (η : ℤ)) :
    ∑ o : Option (GG β p₀), legBit ℓ (fP p₀ o : ℤ) = 0 := by
  have hT := mem_T hη1 hℓ
  rw [sum_fP hp₀ (fun p => legBit ℓ (p : ℤ)), sum_legBit_eq hT.1 _ fun p hp =>
    ⟨(mem_P hβ7 hp).1, fun h => ?_⟩]
  · rw [primesOf_natCast, Nat.prod_primeFactors_of_squarefree hβsq]
    exact legBit_eq_zero_of_jacobi hT.1 (hJβ ℓ (by rw [← primesOf_natCast]; exact hℓ))
  · have hc : Nat.Coprime p η := Nat.Coprime.coprime_dvd_left (mem_P hβ7 hp).2.1 hcop
    exact (mem_P hβ7 hp).1.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hc (h ▸ hT.2.1))

/-! ### The configurations -/

include hβ7 hp₀ hcop in
theorem P_nd_η {p : ℕ} (hp : p ∈ primesOf (β : ℤ)) : ¬ p ∣ η := fun h =>
  (mem_P hβ7 hp).1.one_lt.ne'
    (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left (mem_P hβ7 hp).2.1 hcop) h)

include hη1 hcop in
theorem T_nd_β {ℓ : ℕ} (hℓ : ℓ ∈ primesOf (η : ℤ)) : ¬ ℓ ∣ β := fun h =>
  (mem_T hη1 hℓ).1.one_lt.ne'
    (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h hcop) (mem_T hη1 hℓ).2.1)

/-! ### The symbols of `q₀` at `P` (slot-k §2.4, `x = 1`) -/

include hβ7 in
theorem bitq_P (g : GG β p₀) : legBit g (D.q₀ : ℤ) = 1 + lam8 ((g : ℕ) : ZMod 8) := by
  have h := mem_P hβ7 (mem_G g).1
  rw [lam8_natCast_eq_lamBit h.1 h.2.2, D.q₀_sym_P g g.2, signBit_natCast, zero_add, mul_one]

include hp₀ in
theorem sumq_P : ∑ o : Option (GG β p₀), legBit (fP p₀ o) (D.q₀ : ℤ) = 1 := by
  rw [sum_fP hp₀ (fun p => legBit p (D.q₀ : ℤ)), D.sum_q₀_sym hp₀, signBit_natCast, zero_add]

include hβ7 hβsq hp₀ in
theorem clsP : ∏ o : Option (GG β p₀), ((fP p₀ o : ℕ) : ZMod 8) = 7 := by
  rw [← Nat.cast_prod, prod_fP hβsq hp₀, cast8 hβ7]; rfl

theorem rP_cls (g : GG β p₀) : ((D.rP g : ℕ) : ZMod 8) = 1 := by
  rw [cast8 (D.rP_mod_eight g g.2)]; rfl

theorem rT_cls (ℓ : TT η) : ((D.rT ℓ : ℕ) : ZMod 8) = 1 := by
  rw [cast8 (D.rT_mod_eight ℓ ℓ.2)]; rfl

/-! ### The first curve `d₁ = n` -/

include hβ7 hβsq hp₀ in
theorem sigmaHyp₁ :
    SigmaHyp (primeCfg (f₁ D) (f₁_injective D hβ7 hp₀) (hp₁ D hβ7 hp₀)).restrictLeft where
  glue :=
    { cls_eq_one := fun g => rP_cls D g
      bit_ell := fun g => D.rP_sym_self g g.2
      bit_g := fun g => D.rP_sym_p₀ g g.2
      bit_other := by
        rintro g (⟨⟩ | (o | g')) h1 h2 h3
        · exact D.rP_sym_q₀ g g.2
        · rcases o with _ | g'
          · exact absurd rfl h3
          · have hne : (g' : ℕ) ≠ g := fun e => h2 (by rw [Subtype.ext e])
            exact D.rP_sym_P g g.2 g' (mem_G g').1 hne (mem_G g').2
        · have hne : (g' : ℕ) ≠ g := fun e => h1 (by rw [Subtype.ext e])
          exact D.rP_sym_rP g g.2 g' g'.2 hne }
  cls_q := by
    show ((D.q₀ : ℕ) : ZMod 8) = 3
    rw [cast8 D.q₀_mod_eight]; rfl
  cls_P := clsP hβ7 hβsq hp₀
  sum_q := sumq_P D hp₀
  bit_q := fun g => bitq_P D hβ7 g

include hβ7 hp₀ in
theorem partners₁ :
    Config.Partners (primeCfg (f₁ D) (f₁_injective D hβ7 hp₀) (hp₁ D hβ7 hp₀))
      (fun _ => .inl ()) where
  cls_eq_one := fun ℓ => rT_cls D ℓ
  bit_partner := fun ℓ => D.rT_sym_q₀ ℓ ℓ.2
  bit_other := by
    rintro ℓ ((⟨⟩ | (o | g)) | ℓ') h1 h2
    · exact absurd rfl h2
    · exact D.rT_sym_P ℓ ℓ.2 _ (fP_mem hp₀ o)
    · exact D.rT_sym_rP ℓ ℓ.2 g g.2
    · exact D.rT_sym_rT ℓ ℓ.2 ℓ' ℓ'.2 (fun e => h1 (by rw [Subtype.ext e]))

/-! ### The second curve `d₂ = nη` -/

include hβ7 hη1 hcop hp₀ in
theorem glue₂ :
    (primeCfg (f₂ D) (f₂_injective D hβ7 hη1 hcop hp₀) (hp₂ D hβ7 hη1 hp₀)).Gluing where
  cls_eq_one := fun ℓ => rT_cls D ℓ
  bit_ell := fun ℓ => D.rT_sym_self ℓ ℓ.2
  bit_g := fun ℓ => D.rT_sym_q₀ ℓ ℓ.2
  bit_other := by
    rintro ℓ ((o | g) | (o | ℓ')) h1 h2 h3
    · exact D.rT_sym_P ℓ ℓ.2 _ (fP_mem hp₀ o)
    · exact D.rT_sym_rP ℓ ℓ.2 g g.2
    · rcases o with _ | ℓ'
      · exact absurd rfl h3
      · exact D.rT_sym_T ℓ ℓ.2 ℓ' ℓ'.2 (fun e => h2 (by rw [Subtype.ext e]))
    · exact D.rT_sym_rT ℓ ℓ.2 ℓ' ℓ'.2 (fun e => h1 (by rw [Subtype.ext e]))

include hβ7 hη1 hcop hβsq hηsq hp₀ hJη in
theorem sigmaHyp₂ :
    SigmaHyp ((primeCfg (f₂ D) (f₂_injective D hβ7 hη1 hcop hp₀)
      (hp₂ D hβ7 hη1 hp₀)).glue.reindex (unitSumEquiv _)) := by
  set 𝒞 := (primeCfg (f₂ D) (f₂_injective D hβ7 hη1 hcop hp₀)
      (hp₂ D hβ7 hη1 hp₀)).glue.reindex (unitSumEquiv _) with h𝒞
  have hq : ∀ o, 𝒞.bit (.inl ()) (.inr (.inl o)) = legBit (fP p₀ o) (D.q₀ : ℤ) := by
    intro o
    show ∑ o' : Option (TT η), legBit (fP p₀ o) ((fQ D o' : ℕ) : ℤ) = _
    rw [sum_fQ D (fun x => legBit (fP p₀ o) (x : ℤ)),
      sum_T_at_P hβ7 hη1 hηsq hcop hJη (fP_mem hp₀ o), add_zero]
  refine ⟨⟨fun g => rP_cls D g, fun g => D.rP_sym_self g g.2, fun g => D.rP_sym_p₀ g g.2, ?_⟩,
    ?_, clsP hβ7 hβsq hp₀, ?_, ?_⟩
  · rintro g (⟨⟩ | (o | g')) h1 h2 h3
    · show ∑ o : Option (TT η), legBit (fQ D o) ((D.rP g : ℕ) : ℤ) = 0
      rw [sum_fQ D (fun x => legBit x ((D.rP g : ℕ) : ℤ)), D.rP_sym_q₀ g g.2, zero_add]
      exact Finset.sum_eq_zero fun ℓ hℓ => D.rP_sym_T g g.2 ℓ hℓ
    · rcases o with _ | g'
      · exact absurd rfl h3
      · have hne : (g' : ℕ) ≠ g := fun e => h2 (by rw [Subtype.ext e])
        exact D.rP_sym_P g g.2 g' (mem_G g').1 hne (mem_G g').2
    · have hne : (g' : ℕ) ≠ g := fun e => h1 (by rw [Subtype.ext e])
      exact D.rP_sym_rP g g.2 g' g'.2 hne
  · show ∏ o : Option (TT η), ((fQ D o : ℕ) : ZMod 8) = 3
    rw [← Nat.cast_prod, prod_fQ D hηsq, Nat.cast_mul, cast8 D.q₀_mod_eight, cast8 hη1]; rfl
  · rw [Finset.sum_congr rfl fun o _ => hq o]; exact sumq_P D hp₀
  · intro g; rw [hq]; exact bitq_P D hβ7 g

include hβ7 hη1 hcop hβsq hp₀ hJβ in
theorem hT₂ : ∀ ℓ : TT η, ∑ o : Option (GG β p₀),
    (primeCfg (f₂ D) (f₂_injective D hβ7 hη1 hcop hp₀) (hp₂ D hβ7 hη1 hp₀)).bit
      (.inl (.inl o)) (.inr (.inl (some ℓ))) = 0 := fun ℓ =>
  sum_P_at_T hβ7 hη1 hβsq hcop hp₀ hJβ ℓ.2

end Construction

/-- **`R7D.Gap_Prop311` holds** (v2 Thm 2.3; slot-k §2.5). -/
theorem gap_Prop311_proved : R7D.Gap_Prop311 := by
  intro β η hc
  obtain ⟨-, -, hβsq, hηsq, hcop, hβ7, hη1, hJη, hJβ⟩ := hc
  obtain ⟨p₀, hp₀⟩ : ∃ p, p ∈ primesOf (β : ℤ) := by
    refine ⟨β.minFac, ?_⟩
    rw [primesOf_natCast]
    exact Nat.mem_primeFactors.mpr ⟨Nat.minFac_prime (by omega), Nat.minFac_dvd β, by omega⟩
  have hβo : Odd (β : ℤ) := by rw [Int.odd_iff]; omega
  have hηo : Odd (η : ℤ) := by rw [Int.odd_iff]; omega
  have hcz : IsCoprime (β : ℤ) (η : ℤ) := Nat.isCoprime_iff_coprime.mpr hcop
  obtain ⟨D⟩ := exists_slots hβo hηo hcz hp₀
  have hi₁ := f₁_injective D hβ7 hp₀
  have hq₁ := hp₁ D hβ7 hp₀
  have hi₂ := f₂_injective D hβ7 hη1 hcop hp₀
  have hq₂ := hp₂ D hβ7 hη1 hp₀
  obtain ⟨h5, h8, σ, hσ, ha, hb, hu, hmu⟩ :=
    partners_main (partners₁ D hβ7 hp₀) (sigmaHyp₁ D hβ7 hβsq hp₀)
  obtain ⟨h5', h8', σ', hσ', ha', hb', hu', hmu'⟩ :=
    glue_main (glue₂ D hβ7 hη1 hcop hp₀) (sigmaHyp₂ D hβ7 hη1 hβsq hηsq hcop hp₀ hJη)
      (hT₂ D hβ7 hη1 hβsq hcop hp₀ hJβ)
  have hp₀β : p₀ ∣ β := (mem_P hβ7 hp₀).2.1
  refine ⟨∏ k, f₁ D k, ?_, squarefree_prod_primes _ hi₁ hq₁, ?_, ?_, ?_, ?_⟩
  · have h := prodClass_primeCfg (f := f₁ D) (hf := hi₁) (hp := hq₁)
    rw [h5] at h
    have h' : ((∏ k, f₁ D k : ℕ) : ZMod 8) = ((5 : ℕ) : ZMod 8) := by rw [← h]; rfl
    exact (ZMod.natCast_eq_natCast_iff' _ 5 8).mp h'
  · rw [prod_f₁ D hβsq hp₀]
    exact Dvd.dvd.mul_right (Dvd.dvd.mul_left (dvd_mul_right _ _) _) _
  · rw [Nat.coprime_prod_left_iff]
    intro k _
    refine (Nat.Prime.coprime_iff_not_dvd (hq₁ k).1).mpr ?_
    rcases k with ((⟨⟩ | (o | g)) | ℓ)
    · exact (q₀_nd D).2
    · exact P_nd_η hβ7 hcop hp₀ (fP_mem hp₀ o)
    · exact (rP_nd D g).2
    · exact (rT_nd D ℓ).2
  · refine spannedB_of_config β h5 h8 hσ ha hb ?_ ⟨.inl (.inr (.inl none)), hp₀β⟩ hmu
    intro k
    rw [hu]
    rcases k with ((⟨⟩ | (o | g)) | ℓ)
    · show (0 : ZMod 2) = if D.q₀ ∣ β then 1 else 0
      rw [if_neg (q₀_nd D).1]
    · show (1 : ZMod 2) = if fP p₀ o ∣ β then 1 else 0
      rw [if_pos (mem_P hβ7 (fP_mem hp₀ o)).2.1]
    · show (0 : ZMod 2) = if D.rP g ∣ β then 1 else 0
      rw [if_neg (rP_nd D g).1]
    · show (0 : ZMod 2) = if D.rT ℓ ∣ β then 1 else 0
      rw [if_neg (rT_nd D ℓ).1]
  · rw [← prod_f₂ D hβsq hηsq hp₀]
    refine spannedB_of_config β h5' h8' hσ' ha' hb' ?_ ⟨.inl (.inl none), hp₀β⟩ hmu'
    intro k
    rw [hu']
    rcases k with ((o | g) | ((_ | ℓ) | ℓ))
    · show (1 : ZMod 2) = if fP p₀ o ∣ β then 1 else 0
      rw [if_pos (mem_P hβ7 (fP_mem hp₀ o)).2.1]
    · show (0 : ZMod 2) = if D.rP g ∣ β then 1 else 0
      rw [if_neg (rP_nd D g).1]
    · show (0 : ZMod 2) = if D.q₀ ∣ β then 1 else 0
      rw [if_neg (q₀_nd D).1]
    · show (0 : ZMod 2) = if (ℓ : ℕ) ∣ β then 1 else 0
      rw [if_neg (T_nd_β hη1 hcop ℓ.2)]
    · show (0 : ZMod 2) = if D.rT ℓ ∣ β then 1 else 0
      rw [if_neg (rT_nd D ℓ).1]

end R8A
end H10NumberFields

#print axioms H10NumberFields.R8A.gap_Prop311_proved
