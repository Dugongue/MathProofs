import Mathproof.H10NumberFields.R8ABridge

/-!
# the configuration `𝒞_Σ` of v2 Thm 2.3 (slot-k §2.5), abstractly

Source: arXiv 2611.16130 v2, Theorem 2.3 (the star graph); Deicyde `docs/research/slot-k.md`
§2.2–§2.5 (Lemmas 1, 2, 3 and the proof of DL). The index type of `𝒞_Σ` is
`Unit ⊕ (Option G ⊕ G)`: `.inl ()` is `q₀`, `.inr (.inl none)` is `p₀`, `.inr (.inl (some p))` is
`p ∈ P ∖ {p₀}` and `.inr (.inr p)` is the glue slot `r_p`.

* `sigma_main`: under `SigmaHyp` (gluing of the `r_p` onto `P`, `c_{q₀} = 3`, `Π_P c = 7`,
  `Σ_P [q₀/p] = 1`, `[q₀/p] = 1 + λ_p`), `c(𝒞) = 5`, `#Σ(𝒞) = 8`, and `Σ(𝒞)` has a solution with
  `a₀ = b₁ = 0`, `u = 𝟏_P`, `v_{q₀} = 0`, `μ·v = 0` (Lemma 2 + Lemma 3, step 4 of the proof).
* `partners_main`: the first curve, `R_T` hung on `q₀` by Lemma 1 (step 1).
* `glue_main`: the second curve, `T ∪ R_T` glued into `q₀*` by Lemma 2 (steps 5–6).

All of it is the `x = 1`, `s = 0` case (`β > 0`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R8A

open ZInQ.RouteK Finset

section Sigma

variable {G : Type*} [Fintype G] [DecidableEq G]

/-- `u = 𝟏_P` on `{q₀} ∪ P ∪ R_P`. -/
def uP : Unit ⊕ (Option G ⊕ G) → ZMod 2
  | .inl _ => 0
  | .inr (.inl _) => 1
  | .inr (.inr _) => 0

/-- The hypotheses on `𝒞_Σ` (slot-k §2.4–2.5 with `x = 1`). -/
structure SigmaHyp (𝒞 : Config (Unit ⊕ (Option G ⊕ G))) : Prop where
  glue : 𝒞.Gluing
  cls_q : 𝒞.cls (.inl ()) = 3
  cls_P : ∏ o, 𝒞.cls (.inr (.inl o)) = 7
  sum_q : ∑ o, 𝒞.bit (.inl ()) (.inr (.inl o)) = 1
  bit_q : ∀ g : G, 𝒞.bit (.inl ()) (.inr (.inl (some g))) = 1 + 𝒞.lam (.inr (.inl (some g)))

theorem option_unit_all (z : Option Unit) : z = none ∨ z = some () := by
  rcases z with _ | ⟨⟩
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- **`𝒞_Σ`**: `c = 5`, eight solutions, and the class `β` with `μ·v = 0`. -/
theorem sigma_main {𝒞 : Config (Unit ⊕ (Option G ⊕ G))} (h : SigmaHyp 𝒞) :
    𝒞.prodClass = 5 ∧ 𝒞.sols.card = 8 ∧
      ∃ σ, 𝒞.IsSol σ ∧ σ.a0 = 0 ∧ σ.b1 = 0 ∧ σ.u = uP ∧ σ.v (.inl ()) = 0 ∧
        dot 𝒞.mu σ.v = 0 := by
  have hn : 𝒞.glue.cls none = 7 := by rw [Config.glue_cls_none, h.cls_P]
  have hs : 𝒞.glue.cls (some ()) = 3 := by rw [Config.glue_cls_some, h.cls_q]
  have hpq : (none : Option Unit) ≠ some () := by simp
  refine ⟨?_, ?_, ?_⟩
  · rw [← Config.glue_prodClass 𝒞 h.glue.cls_eq_one, Config.prodClass, Fintype.prod_option,
      hn, Fintype.prod_unique, show (default : Unit) = () from rfl, hs]
    decide
  · rw [h.glue.card_sols]
    exact Config.base_card_sols' 𝒞.glue hpq option_unit_all hn hs
  · have hτ := Config.base_mem_sols' 𝒞.glue hpq option_unit_all hn hs 0
    rw [Config.mem_sols] at hτ
    set τ : Unknowns (Option Unit) := _ with hτdef
    have hbit : 𝒞.glue.bit (some ()) none = 1 := by
      rw [Config.glue_bit_some_none]; exact h.sum_q
    refine ⟨𝒞.glueLift τ, h.glue.glueLift_isSol hτ, rfl, rfl, ?_, ?_, ?_⟩
    · funext z
      rcases z with ⟨⟩ | (o | g)
      · simp [Config.glueLift, uP, τ]
      · simp [Config.glueLift, uP, τ]
      · simp only [Config.glueLift, uP, τ, hbit, Fintype.univ_unit, sum_singleton, if_true,
          reduceCtorEq, if_false, h.bit_q g]
        simp only [zero_add, add_zero, mul_one]
        linear_combination (norm := (ring_nf; reduce_mod_char)) (0 : ZMod 2)
    · simp [Config.glueLift, τ, hbit]
      decide
    · rw [h.glue.dot_mu (Config.glueLift_v_const 𝒞 τ),
        show Config.glueVec (𝒞.glueLift τ).v = τ.v from congrArg Unknowns.v (Config.glueMap_glueLift 𝒞 τ)]
      rw [dot, Fintype.sum_option, Fintype.sum_unique, show (default : Unit) = () from rfl]
      simp only [Config.mu, hn, hs, τ, hbit]
      decide

end Sigma

section Partners

variable {G T : Type*} [Fintype G] [DecidableEq G] [Fintype T] [DecidableEq T]

/-- **The first curve** (step 1 of slot-k §2.5): the `r_ℓ` are partners of `q₀`. -/
theorem partners_main {𝒞 : Config ((Unit ⊕ (Option G ⊕ G)) ⊕ T)}
    (hP : Config.Partners 𝒞 (fun _ => .inl ())) (h : SigmaHyp 𝒞.restrictLeft) :
    𝒞.prodClass = 5 ∧ 𝒞.sols.card = 8 ∧
      ∃ σ, 𝒞.IsSol σ ∧ σ.a0 = 0 ∧ σ.b1 = 0 ∧ σ.u = Sum.elim uP 0 ∧ dot 𝒞.mu σ.v = 0 := by
  obtain ⟨h5, h8, σ, hσ, ha, hb, hu, hvq, hmu⟩ := sigma_main h
  refine ⟨by rw [hP.prodClass_eq, h5], by rw [hP.card_sols, h8], ?_⟩
  have hmem := hP.extend_mem ((Config.mem_sols _).2 hσ)
  refine ⟨Config.partnerExtend _ σ, (Config.mem_sols _).1 hmem, ha, hb, ?_, ?_⟩
  · funext z
    rcases z with z | r
    · simp [Config.partnerExtend, hu]
    · simp [Config.partnerExtend, hu, uP]
  · rw [hP.dot_mu]; exact hmu

end Partners

section Glue2

variable {G T : Type*} [Fintype G] [DecidableEq G] [Fintype T] [DecidableEq T]

/-- `Unit ⊕ α ≃ Option α`. -/
def unitSumEquiv (α : Type*) : Unit ⊕ α ≃ Option α where
  toFun := Sum.elim (fun _ => none) some
  invFun := fun o => o.elim (.inl ()) .inr
  left_inv := by rintro (⟨⟩ | a) <;> rfl
  right_inv := by rintro (_ | a) <;> rfl

/-- **The second curve** (steps 5–6 of slot-k §2.5): `T ∪ R_T` glued into `q₀*`. -/
theorem glue_main {𝒞 : Config ((Option G ⊕ G) ⊕ (Option T ⊕ T))} (hg : 𝒞.Gluing)
    (h : SigmaHyp (𝒞.glue.reindex (unitSumEquiv _)))
    (hT : ∀ ℓ : T, ∑ o : Option G, 𝒞.bit (.inl (.inl o)) (.inr (.inl (some ℓ))) = 0) :
    𝒞.prodClass = 5 ∧ 𝒞.sols.card = 8 ∧
      ∃ σ, 𝒞.IsSol σ ∧ σ.a0 = 0 ∧ σ.b1 = 0 ∧ σ.u = Sum.elim (Sum.elim (1 : Option G → ZMod 2) 0) (0 : Option T ⊕ T → ZMod 2) ∧
        dot 𝒞.mu σ.v = 0 := by
  set e := unitSumEquiv (Option G ⊕ G)
  obtain ⟨h5, h8, σ', hσ', ha, hb, hu, hvq, hmu⟩ := sigma_main h
  refine ⟨?_, ?_, ?_⟩
  · rw [← Config.glue_prodClass 𝒞 hg.cls_eq_one, ← Config.prodClass_reindex _ e, h5]
  · rw [hg.card_sols, ← Config.card_sols_reindex _ e, h8]
  set τ := σ'.comp e.symm with hτdef
  have hτ : 𝒞.glue.IsSol τ := by
    rw [← Config.isSol_reindex_comp _ e]
    have : τ.comp e = σ' := by ext <;> simp [τ, Unknowns.comp]
    rw [this]; exact hσ'
  have hτu : ∀ z, τ.u z = σ'.u (e.symm z) := fun _ => rfl
  have hτv : ∀ z, τ.v z = σ'.v (e.symm z) := fun _ => rfl
  have hun : τ.u none = 0 := by rw [hτu]; show σ'.u (.inl ()) = 0; rw [hu]; rfl
  have hvn : τ.v none = 0 := by rw [hτv]; exact hvq
  have hus : ∀ z, τ.u (some z) = uP (.inr z) := fun z => by rw [hτu, hu]; rfl
  refine ⟨𝒞.glueLift τ, hg.glueLift_isSol hτ, ha, hb, ?_, ?_⟩
  · funext z
    rcases z with (o | g) | (o | ℓ)
    · simp only [Config.glueLift, hus]; rfl
    · simp only [Config.glueLift, hus]; rfl
    · simp only [Config.glueLift, hun]; rfl
    · simp only [Config.glueLift, hun, hvn, add_zero, zero_add, hus, show τ.a0 = 0 from ha,
        mul_zero]
      rw [Fintype.sum_sum_type]
      simp only [uP, mul_one, mul_zero, sum_const_zero, add_zero]
      rw [hT ℓ]; rfl
  · rw [hg.dot_mu (Config.glueLift_v_const 𝒞 τ),
      show Config.glueVec (𝒞.glueLift τ).v = τ.v from congrArg Unknowns.v (Config.glueMap_glueLift 𝒞 τ)]
    rw [← hmu, dot, dot, ← e.sum_comp]
    simp only [hτv, Equiv.symm_apply_apply]; rfl

end Glue2

end R8A
end H10NumberFields

#print axioms H10NumberFields.R8A.sigma_main
#print axioms H10NumberFields.R8A.partners_main
#print axioms H10NumberFields.R8A.glue_main
