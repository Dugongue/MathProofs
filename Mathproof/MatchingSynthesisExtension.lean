import Mathproof.MatchingSynthesisPrime
import Mathlib.Algebra.Module.ZMod
import Mathlib.Tactic.Group

/-!
# Group extensions with elementary abelian kernel in every characteristic

The three tags can jointly choose three different linear maps, a translation,
and whether the tag triple is allowed. Applied to a group, this prices the
kernel in prime field coordinates and charges the quotient only once.
The choice of section and conjugation argument follow the binary case in
`Mathproof.TensorGeometry.ExtremalAffine`.
-/

namespace PrimeMatching

open Finset

variable {p : ℕ} [Fact p.Prime] {I A U : Type} [Fintype I] [Fintype A] [Fintype U]
variable {d : I → ℕ} {D : ℕ} {f : Word p I → Word p I → Word p I → ZMod p}

theorem Low.scale (hf : Low d D f) (c : ZMod p) :
    Low d D (fun x y z => c * f x y z) := by
  simpa only [zero_add] using (Low.const d c).mul hf

theorem Low.sum {J : Type} (s : Finset J) (F : J → Word p I → Word p I → Word p I → ZMod p)
    (h : ∀ j, Low d D (F j)) : Low d D (fun x y z => ∑ j ∈ s, F j x y z) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using ((Low.const d (0 : ZMod p)).mono (Nat.zero_le D))
  | @insert j s hj ih => simpa only [sum_insert hj] using (h j).add ih

theorem Low.left (d : I → ℕ) (i : I) :
    Low d (d i) (fun x _ _ : Word p I => x i) := by
  classical
  refine ⟨Unit, inferInstance, fun _ => Pi.single i 1, fun _ => 0, fun _ => 0, ?_, ?_⟩
  · simp [degree, Pi.single_apply, mul_ite]
  · simp [mon, Pi.single_apply, pow_ite]

theorem Low.middle (d : I → ℕ) (i : I) :
    Low d (d i) (fun _ y _ : Word p I => y i) := by
  classical
  refine ⟨Unit, inferInstance, fun _ => 0, fun _ => Pi.single i 1, fun _ => 0, ?_, ?_⟩
  · simp [degree, Pi.single_apply, mul_ite]
  · simp [mon, Pi.single_apply, pow_ite]

theorem Low.right (d : I → ℕ) (i : I) :
    Low d (d i) (fun _ _ z : Word p I => z i) := by
  classical
  refine ⟨Unit, inferInstance, fun _ => 0, fun _ => 0, fun _ => Pi.single i 1, ?_, ?_⟩
  · simp [degree, Pi.single_apply, mul_ite]
  · simp [mon, Pi.single_apply, pow_ite]

abbrev Transform (p : ℕ) [Fact p.Prime] (I : Type) := Word p I →ₗ[ZMod p] Word p I

private theorem low_linear (L : Transform p I) (i : I)
    (F : Word p I → Word p I → Word p I → Word p I)
    (h : ∀ j, Low (fun _ => 1) 1 (fun x y z => F x y z j)) :
    Low (fun _ => 1) 1 (fun x y z => L (F x y z) i) := by
  classical
  have expand (u : Word p I) : L u i = ∑ j, L (Pi.single j 1) i * u j := by
    have reconstruct : (∑ j, u j • (Pi.single j 1 : Word p I)) = u := by
      funext k
      simp [Finset.sum_apply, Pi.single_apply, mul_ite]
    have he := congrArg (fun v => L v i) reconstruct
    simpa only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, mul_comm]
      using he.symm
  conv =>
    arg 3
    ext x y z
    rw [expand]
  exact Low.sum univ _ (fun j => (h j).scale (L (Pi.single j 1) i))

/-- The tag triple chooses all three linear maps and the translation.
Singular maps and forbidden tag triples are allowed. -/
theorem affine_bound (ok : A × A × A → Prop)
    (L R S : A × A × A → Transform p I) (h : A × A × A → Word p I)
    (a b c : U → A) (x y z : U → Word p I)
    (matching : ∀ u v w, let e := (a u, b v, c w)
      (ok e ∧ L e (x u) + R e (y v) + h e = S e (z w)) ↔ u = v ∧ v = w)
    (r t : ℕ) (hrt : r ≤ t) :
    Fintype.card U ^ 3 * (r * t ^ 2) ^ ((p - 1) * Fintype.card I) ≤
      (Fintype.card A * (∑ j : Fin p, r ^ j.val * t ^ (p - 1 - j.val)) ^ Fintype.card I) ^ 3 := by
  classical
  let f (e : A × A × A) : Option I → Word p I → Word p I → Word p I → ZMod p
    | none => fun _ _ _ => if ok e then 0 else 1
    | some i => fun x y z => L e x i + R e y i + h e i + (-1) * S e z i
  let cost (_ : A × A × A) (j : Option I) := j.elim 0 (fun _ => 1 : I → ℕ)
  let d : I → ℕ := fun _ => 1
  have hf (e : A × A × A) (j : Option I) : Low d (cost e j) (f e j) := by
    cases j with
    | none => exact Low.const d _
    | some i =>
      have hl := low_linear (L e) i (fun x _ _ => x) (Low.left d)
      have hr := low_linear (R e) i (fun _ y _ => y) (Low.middle d)
      have hs := low_linear (S e) i (fun _ _ z => z) (Low.right d)
      exact ((hl.add hr).add ((Low.const d (h e i)).mono (by decide : 0 ≤ 1))).add (hs.scale (-1))
  have eq (u v w : U) :
      (∀ j, f (a u, b v, c w) j (x u) (y v) (z w) = 0) ↔ u = v ∧ v = w := by
    dsimp only at matching
    rw [← matching]
    simp [Option.forall, f, ← sub_eq_add_neg, sub_eq_zero, funext_iff]
  simpa [d] using tagged_bound d a b c x y z f cost hf
    (fun e => by simp [cost, d, Fintype.sum_option]) eq r t hrt

/-- Every extension of a finite quotient by an elementary abelian
p-group satisfies the geometric matching bound, with no splitting
or centrality hypothesis. -/
theorem extension_bound {p : ℕ} [Fact p.Prime] {A I U G : Type}
    [Fintype A] [Fintype I] [Fintype U] [Group G] [Group A] (π : G →* A)
    (onto : Function.Surjective π) (ι : Word p I → G)
    (inj : Function.Injective ι) (add : ∀ v w, ι (v + w) = ι v * ι w)
    (kernel : ∀ g, π g = 1 ↔ ∃ v, ι v = g)
    (x y z : U → G) (matching : ∀ u v w, x u * y v = z w ↔ u = v ∧ v = w)
    (r t : ℕ) (hrt : r ≤ t) :
    Fintype.card U ^ 3 * (r * t ^ 2) ^ ((p - 1) * Fintype.card I) ≤
      (Fintype.card A * (∑ j : Fin p, r ^ j.val * t ^ (p - 1 - j.val)) ^ Fintype.card I) ^ 3 := by
  classical
  choose s hs using onto
  let read := Function.invFun ι
  have recover (g : G) (hg : π g = 1) : ι (read g) = g := by
    obtain ⟨v, rfl⟩ := (kernel g).mp hg
    exact congrArg ι (Function.leftInverse_invFun inj v)
  have proj (v : Word p I) : π (ι v) = 1 := (kernel _).mpr ⟨v, rfl⟩
  let word (g : G) := read (g * (s (π g))⁻¹)
  have decode (g : G) : ι (word g) = g * (s (π g))⁻¹ :=
    recover _ (by rw [map_mul, map_inv, hs, mul_inv_cancel])
  let shift (a b : A) := read (s a * s b * (s (a * b))⁻¹)
  have twist (a b : A) : ι (shift a b) = s a * s b * (s (a * b))⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, hs, hs, hs, mul_inv_cancel])
  let action (a : A) (v : Word p I) := read (s a * ι v * (s a)⁻¹)
  have conj (a : A) (v : Word p I) : ι (action a v) = s a * ι v * (s a)⁻¹ :=
    recover _ (by rw [map_mul, map_mul, map_inv, proj, mul_one, mul_inv_cancel])
  have zero : ι 0 = 1 := by
    have h := add 0 0
    rw [zero_add] at h
    exact mul_left_cancel (h.symm.trans (mul_one (ι 0)).symm)
  let act (a : A) : Word p I →+ Word p I :=
    { toFun := action a
      map_zero' := by apply inj; rw [conj, zero]; group
      map_add' := by
        intro v w
        apply inj
        rw [conj, add, add, conj, conj]
        group }
  have word_mul (g h : G) :
      word g + action (π g) (word h) + shift (π g) (π h) = word (g * h) := by
    apply inj
    rw [add, add, conj, twist, decode, decode, decode, map_mul]
    group
  refine affine_bound (fun e => e.1 * e.2.1 = e.2.2) (fun _ => LinearMap.id)
    (fun e => (act e.1).toZModLinearMap p) (fun _ => LinearMap.id)
    (fun e => shift e.1 e.2.1) (π ∘ x) (π ∘ y) (π ∘ z)
    (word ∘ x) (word ∘ y) (word ∘ z) ?_ r t hrt
  intro u v w
  change (π (x u) * π (y v) = π (z w) ∧
    word (x u) + action (π (x u)) (word (y v)) + shift (π (x u)) (π (y v)) =
      word (z w)) ↔ _
  rw [← map_mul, word_mul, ← matching]
  constructor
  · rintro ⟨hp, hw⟩
    have h := congrArg ι hw
    rw [decode, decode, hp] at h
    exact mul_right_cancel h
  · intro e
    rw [e]
    exact ⟨rfl, rfl⟩

end PrimeMatching

#print axioms PrimeMatching.affine_bound
#print axioms PrimeMatching.extension_bound
