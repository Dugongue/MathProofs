import Mathproof.H10NumberFields.R3BPheidas

/-!
# Lemma A.3 (arXiv 2612.08971, §A.2) reduced to its norm-polynomial valuation core

`L4.Gap_LemmaA3_normPolynomial : Gap_BB26Th_ThmA → LemmaA3` is reduced to `Gap_NormPolyCore`, the
purely algebraic statement about valuations of the coefficients of
`G(Y, T) = N_{F/ℚ}(1 + a(Y) a(T))` (l.1840–1856), plus Rumely's valuation rings at the ramified
places (`R2D.Gap_Rumely`, l.1856–1858). The Diophantine assembly
`D = {a(y) : all coefficients G_α(y) ∈ Ψ, a(y) ∈ 𝒪_v for v ∈ S_ram}` and both inclusions are proved.
-/

set_option autoImplicit false

namespace H10NumberFields
namespace R3B

open NumberField IsDedekindDomain Manin72Full.Dioph MvPolynomial

/-- Negative odd valuation. -/
def NegOdd {F : Type} [Field F] [NumberField F] (v : HeightOneSpectrum (𝓞 F)) (x : F) : Prop :=
  ord F v x < 0 ∧ Odd (ord F v x)

/-- **Gap: the norm-polynomial core of Lemma A.3** (arXiv 2612.08971, l.1840–1856). For every number
field `F` there are an integral basis `ω` (`a(Y) = ∑ ωⱼ Yⱼ`), finitely many integer polynomials `G_α`
(the coefficients, in the `T`-monomials, of `G(Y, T) = N_{F/ℚ}(1 + a(Y) a(T)) ∈ ℤ[Y, T]`) and a
finite set `S_ram` of places (those over primes ramified in `F`) such that
* every algebraic integer is `a(y)` with `y ∈ ℤⁿ`;
* at `v ∉ S_ram`, if no `G_α(y)` has negative odd valuation then neither has `a(y)`
  (valuations in the normal closure, the invertible integral change of variables
  `S_σ = ∑ σ(ωⱼ) Tⱼ`, "sum of the `m` smallest valuations"). -/
def Gap_NormPolyCore : Prop :=
  ∀ (F : Type) [Field F] [NumberField F], ∃ (n : ℕ) (ω : Fin n → F) (m : ℕ)
    (G : Fin m → MvPolynomial (Fin n) ℤ) (Sram : Finset (HeightOneSpectrum (𝓞 F))),
    (∀ u : 𝓞 F, ∃ y : Fin n → ℤ, algebraMap (𝓞 F) F u = ∑ j, (y j : F) * ω j) ∧
    ∀ y : Fin n → F, ∀ v ∉ Sram, (∀ i, ¬ NegOdd v (eval₂ (Int.castRingHom F) y (G i))) →
      ¬ NegOdd v (∑ j, y j * ω j)

section

variable {F : Type} [Field F]

theorem eval₂_intCast_mem {n : ℕ} (p : MvPolynomial (Fin n) ℤ) (y : Fin n → ℤ) :
    ∃ z : ℤ, eval₂ (Int.castRingHom F) (fun j => (y j : F)) p = (z : F) := by
  induction p using MvPolynomial.induction_on with
  | C a => exact ⟨a, by rw [eval₂_C]; simp⟩
  | add p q hp hq =>
    obtain ⟨a, ha⟩ := hp; obtain ⟨b, hb⟩ := hq
    exact ⟨a + b, by rw [eval₂_add, ha, hb]; push_cast; ring⟩
  | mul_X p j hp =>
    obtain ⟨a, ha⟩ := hp
    exact ⟨a * y j, by rw [eval₂_mul, ha, eval₂_X]; push_cast; ring⟩

end

/-- **Lemma A.3 from [BB26-Th, Thm. A], Rumely and the norm-polynomial core.** -/
theorem lemmaA3_of_core (gBB : L4.Gap_BB26Th_ThmA) (gR : R2D.Gap_Rumely)
    (gN : Gap_NormPolyCore) : L4.LemmaA3 := by
  intro F _ _
  classical
  obtain ⟨Ψ, hΨd, hΨZ, hΨno⟩ := gBB F
  obtain ⟨n, ω, m, G, Sram, hint, hcore⟩ := gN F
  let Ps : F → Prop := fun y => (fun _ => y) ∈ Ψ
  have hPs : DiophPred (fun v : Unit → F => Ps (v ())) := by
    have := L4.diophPred_comap (fun _ : Fin 1 => ()) (L4.diophPred_of_isDiophantine hΨd)
    exact DiophPred.congr (fun v => Iff.rfl) this
  have hR : ∀ v : HeightOneSpectrum (𝓞 F), DiophPred (fun y : Unit → F => 0 ≤ ord F v (y ())) :=
    fun v => by
      have := L4.diophPred_comap (fun _ : Fin 1 => ()) (L4.diophPred_of_isDiophantine (gR F v))
      exact DiophPred.congr (fun y => Iff.rfl) this
  refine ⟨{x | ∃ y : Fin n → F, x 0 = ∑ j, y j * ω j ∧
      (∀ i ∈ (Finset.univ : Finset (Fin m)), Ps (eval₂ (Int.castRingHom F) y (G i))) ∧
      ∀ v ∈ Sram, 0 ≤ ord F v (x 0)}, ?_, ?_, ?_⟩
  · -- Diophantine
    apply L4.isDiophantine_of_diophPred
    have hv : ∀ a, IsPolyFun (fun z : Fin 1 ⊕ Fin n → F => z a) := fun a => IsPolyFun.var a
    have hG : ∀ i, IsPolyFun (fun z : Fin 1 ⊕ Fin n → F =>
        eval₂ (Int.castRingHom F) (fun j => z (Sum.inr j)) (G i)) := fun i =>
      ⟨rename Sum.inr (map (Int.castRingHom F) (G i)), fun z => by
        rw [eval_rename, eval_map]; rfl⟩
    have hQ : DiophPred (fun z : Fin 1 ⊕ Fin n → F =>
        z (Sum.inl 0) = ∑ j, z (Sum.inr j) * ω j ∧
        (∀ i ∈ (Finset.univ : Finset (Fin m)),
          Ps (eval₂ (Int.castRingHom F) (fun j => z (Sum.inr j)) (G i))) ∧
        ∀ v ∈ Sram, 0 ≤ ord F v (z (Sum.inl 0))) :=
      (DiophPred.eq (hv _) (R2C.isPolyFun_sum _ _ (fun j => (hv _).mul (IsPolyFun.const _)))).and
        ((diophPred_finset_forall _ (fun i _ => DiophPred.of_unary (Ψ := Ps) hPs (hG i))).and
          (diophPred_finset_forall _ (fun v _ => DiophPred.of_unary (Ψ := fun t => 0 ≤ ord F v t) (hR v) (hv _))))
    have hE := DiophPred.exists_ (β := Fin n) hQ
    exact DiophPred.congr (fun x => by simp only [Sum.elim_inl, Sum.elim_inr]) hE
  · -- contains `𝓞 F`
    intro u
    obtain ⟨y, hy⟩ := hint u
    refine ⟨fun j => (y j : F), hy, fun i _ => ?_, fun v _ => ?_⟩
    · obtain ⟨z, hz⟩ := eval₂_intCast_mem (F := F) (G i) y
      show (fun _ => _) ∈ Ψ
      rw [hz]; exact hΨZ z
    · exact R2D.ord_alg_nonneg v u
  · -- no negative odd valuation
    rintro x ⟨y, hx, hG, hS⟩ v hneg
    by_cases hv : v ∈ Sram
    · have := hS v hv; omega
    · refine hcore y v hv (fun i hi => hΨno _ (hG i (Finset.mem_univ _)) v hi) ?_
      rw [← hx]; exact hneg

/-- `L4.Gap_LemmaA3_normPolynomial` from Rumely and the norm-polynomial core. -/
theorem gap_LemmaA3_normPolynomial_of_core (gR : R2D.Gap_Rumely) (gN : Gap_NormPolyCore) :
    L4.Gap_LemmaA3_normPolynomial :=
  fun gBB => lemmaA3_of_core gBB gR gN

end R3B
end H10NumberFields

#print axioms H10NumberFields.R3B.lemmaA3_of_core
#print axioms H10NumberFields.R3B.gap_LemmaA3_normPolynomial_of_core
