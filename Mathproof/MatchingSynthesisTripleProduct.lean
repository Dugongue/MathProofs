import Mathproof.MatchingSynthesisVolume
import Mathlib.GroupTheory.QuotientGroup.Basic

/-!
# A simultaneous triple product inequality for finite groups

An elementary abelian normal subgroup forces a fixed discount per
rank in the sum of the two-thirds powers of the block volumes. The
sets in different blocks can have unrelated sizes. The result only
uses the group law and the indicated subgroup and has no coefficient
field in its statement.
-/

namespace PrimeMatching.Border

open Finset
open scoped IsMulCommutative

/-- The simultaneous triple product property, in cyclic order.
Taking all block indices equal includes the individual triple
product property. -/
def Simultaneous {G B : Type} [Group G] (X Y Z : B → Finset G) : Prop :=
  ∀ i j k, ∀ x ∈ X k, ∀ x' ∈ X i, ∀ y ∈ Y i, ∀ y' ∈ Y j, ∀ z ∈ Z j, ∀ z' ∈ Z k,
    x * x'⁻¹ * (y * y'⁻¹) * (z * z'⁻¹) = 1 →
      i = j ∧ j = k ∧ x = x' ∧ y = y' ∧ z = z'

private theorem coords {G : Type} [Group G] [Fintype G] {p r : ℕ} [Fact p.Prime]
    (H : Subgroup G) [IsMulCommutative H]
    (exponent : ∀ x : H, x ^ p = 1) (size : Nat.card H = p ^ r) :
    ∃ ι : Word p (Fin r) → G, Function.Injective ι ∧ (∀ v w, ι (v + w) = ι v * ι w) ∧
      ∀ g, g ∈ H ↔ ∃ v, ι v = g := by
  classical
  let _ : Module (ZMod p) (Additive H) := AddCommGroup.zmodModule (n := p) (G := Additive H) (fun x => by
    apply Additive.toMul.injective
    exact exponent x.toMul)
  let _ : Module.Finite (ZMod p) (Additive H) := by infer_instance
  let _ : Module.Free (ZMod p) (Additive H) := by infer_instance
  let e : Additive H ≃ₗ[ZMod p] (Fin (Module.finrank (ZMod p) (Additive H)) → ZMod p) := by
    exact (Module.finBasis (ZMod p) (Additive H)).equivFun
  have rank : Module.finrank (ZMod p) (Additive H) = r := by
    apply Nat.pow_right_injective (Fact.out : p.Prime).two_le
    dsimp only
    rw [← size]
    have eq := Nat.card_congr e.toEquiv.symm
    rw [Nat.card_eq_fintype_card, Fintype.card_fun, Fintype.card_fin, ZMod.card] at eq
    exact eq
  let q : (Fin r → ZMod p) ≃ₗ[ZMod p] Additive H := by
    exact (Module.finBasisOfFinrankEq (ZMod p) (Additive H) rank).equivFun.symm
  let f := q.toEquiv
  have law (v w : Word p (Fin r)) : f (v + w) = f v + f w := q.map_add v w
  refine ⟨fun v => (f v).toMul.val, ?_, ?_, ?_⟩
  · intro v w h
    exact f.injective (Additive.toMul.injective (Subtype.ext h))
  · intro v w
    exact congrArg (fun x : Additive H => x.toMul.val) (law v w)
  · intro g
    constructor
    · intro hg
      obtain ⟨v, hv⟩ := f.surjective (Additive.ofMul ⟨g,hg⟩)
      exact ⟨v, congrArg (fun x : Additive H => x.toMul.val) hv⟩
    · rintro ⟨v,rfl⟩
      exact (f v).toMul.property

private noncomputable def enumerateSet {G : Type} (s : Finset G) := (Fintype.equivFinOfCardEq
  (show Fintype.card s = s.card from Fintype.card_coe s)).symm

private noncomputable def leg {G B : Type} [Group G] (X Y : B → Finset G)
    (i : Port (fun b => (X b).card) (fun b => (Y b).card)) :=
  (enumerateSet (X i.1) i.2.1).val⁻¹ * (enumerateSet (Y i.1) i.2.2).val

private theorem support {G B : Type} [Group G] {X Y Z : B → Finset G}
    (ok : Simultaneous X Y Z) (i j) (k : Port (fun b => (Z b).card) (fun b => (X b).card)) :
    leg X Y i * leg Y Z j = leg X Z ⟨k.1, k.2.2, k.2.1⟩ ↔ matched i j k := by
  rcases i with ⟨i,a,b⟩
  rcases j with ⟨j,c,d⟩
  rcases k with ⟨k,e,f⟩
  simp only [leg, matched]
  constructor
  · intro h
    have hh := ok i j k _ (enumerateSet (X k) f).property _ (enumerateSet (X i) a).property
      _ (enumerateSet (Y i) b).property _ (enumerateSet (Y j) c).property
      _ (enumerateSet (Z j) d).property _ (enumerateSet (Z k) e).property
    have prod := congrArg (fun t => (enumerateSet (X k) f).val * t * (enumerateSet (Z k) e).val⁻¹) h
    simp only [mul_assoc, mul_inv_cancel, mul_one] at prod
    obtain ⟨h₁,h₂,hx,hy,hz⟩ := hh (by simpa only [mul_assoc] using prod)
    subst j k
    exact ⟨rfl,rfl, congrArg Fin.val ((enumerateSet _).injective (Subtype.ext hy)),
      congrArg Fin.val ((enumerateSet _).injective (Subtype.ext hz)),
      congrArg Fin.val ((enumerateSet _).injective (Subtype.ext hx))⟩
  · rintro ⟨rfl,rfl,hb,hd,hf⟩
    have := Fin.ext hb
    have := Fin.ext hd
    have := Fin.ext hf
    subst c e f
    group

/-- A uniform volume discount for every simultaneous triple product
family in a finite group with an elementary abelian normal subgroup. -/
theorem simultaneous_gap {G B : Type} [Group G] [Fintype G] [Fintype B]
    {p r : ℕ} [Fact p.Prime] (H : Subgroup G) [H.Normal] [IsMulCommutative H]
    (exponent : ∀ x : H, x ^ p = 1) (size : Nat.card H = p ^ r)
    (X Y Z : B → Finset G) (ok : Simultaneous X Y Z) :
    (∑ i, (((X i).card : ℝ) * (Y i).card * (Z i).card) ^ ((2 : ℝ) / 3)) ^ 3 *
      (32 : ℝ) ^ r ≤ (Fintype.card G : ℝ) ^ 3 * (27 : ℝ) ^ r := by
  classical
  obtain ⟨ι, hi, ha, hk⟩ := coords H exponent size
  let _ : Fintype (G ⧸ H) := Fintype.ofFinite _
  let π := QuotientGroup.mk' H
  have onto : Function.Surjective π := QuotientGroup.mk_surjective
  have ker (g : G) : π g = 1 ↔ ∃ v, ι v = g := (QuotientGroup.eq_one_iff g).trans (hk g)
  let a (i : B) := (X i).card
  let b (i : B) := (Y i).card
  let c (i : B) := (Z i).card
  let L (u : G) (i : Port a b) : Polynomial (ZMod p) := if u = leg X Y i then 1 else 0
  let M (v : G) (j : Port b c) : Polynomial (ZMod p) := if v = leg Y Z j then 1 else 0
  let N (w : G) (k : Port c a) : Polynomial (ZMod p) :=
    if w = leg X Z ⟨k.1,k.2.2,k.2.1⟩ then 1 else 0
  let P (i : Port a b) (j : Port b c) (k : Port c a) : Polynomial (ZMod p) :=
    if matched i j k then 1 else 0
  have fac (i j k) : (∑ u, ∑ v, L u i * (M v j * N (u*v) k)) = Polynomial.X ^ 0 * P i j k := by
    rw [Fintype.sum_eq_single (leg X Y i)]
    · rw [Fintype.sum_eq_single (leg Y Z j)]
      · simp [L, M, N, P, support ok]
      · intro v hv
        simp [M, hv]
    · intro u hu
      simp [L, hu]
  have lim (i j k) : (P i j k).eval 0 = if matched i j k then 1 else 0 := by
    unfold P
    split <;> simp
  have bound := volume_gap π onto ι hi ha ker (RingHom.id _) a b c L M N P 0 fac lim
  have card : (Fintype.card G : ℝ) = Fintype.card (G ⧸ H) * (p : ℝ)^r := by
    have h := H.card_eq_card_quotient_mul_card_subgroup
    rw [size, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card] at h
    exact_mod_cast h
  rw [Fintype.card_fin] at bound
  rw [card]
  refine bound.trans_eq ?_
  rw [mul_pow _ _ r, pow_right_comm (p : ℝ), mul_pow]
  ring

end PrimeMatching.Border

#print axioms PrimeMatching.Border.simultaneous_gap
