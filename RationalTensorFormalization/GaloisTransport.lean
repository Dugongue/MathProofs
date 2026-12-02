import Mathlib.Algebra.Ring.Rat
import Mathlib.FieldTheory.Galois.GaloisClosure
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.GroupTheory.GroupAction.Defs
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring
import TensorEncoding

namespace RationalTensorFormal

open Matrix
open scoped BigOperators

section Coordinates

variable {k L : Type*} [Field k] [Field L] [Algebra k L]

/-- A finite collection of coordinates lies in a finite Galois intermediate field. -/
theorem finite_coordinates_in_galois_field [IsGalois k L] {ι : Type*} [Finite ι]
    (coordinates : ι → L) :
    ∃ E : FiniteGaloisIntermediateField k L,
      ∀ i, coordinates i ∈ E.toIntermediateField := by
  let s := Set.range coordinates
  have : Finite s := (Set.finite_range coordinates).to_subtype
  exact ⟨FiniteGaloisIntermediateField.adjoin k s, fun i =>
    FiniteGaloisIntermediateField.subset_adjoin k s ⟨i, rfl⟩⟩

omit [Algebra k L] in
/-- Entrywise membership in a subfield is enough to lift a general linear matrix. -/
theorem gl_preimage_of_entrywise {n : ℕ} (f : k →+* L) (g : GL (Fin n) L)
    (entry : ∀ i j, ∃ a : k, f a = g i j) :
    ∃ b : GL (Fin n) k, GeneralLinearGroup.map f b = g := by
  choose a ha using entry
  let A : Matrix (Fin n) (Fin n) k := Matrix.of a
  have hA : f.mapMatrix A = (g : Matrix (Fin n) (Fin n) L) :=
    Matrix.ext fun i j => ha i j
  have hd : A.det ≠ 0 := by
    intro hz
    apply GeneralLinearGroup.det_ne_zero g
    rw [← hA, ← f.map_det, hz, map_zero]
  refine ⟨GeneralLinearGroup.mkOfDetNeZero A hd, ?_⟩
  apply GeneralLinearGroup.ext
  intro i j
  exact ha i j

/-- An invertible matrix descends if and only if it is Galois-fixed. -/
theorem gl_map_range_iff_fixed [IsGalois k L] [FiniteDimensional k L] {n : ℕ}
    (g : GL (Fin n) L) :
    (∃ b : GL (Fin n) k, GeneralLinearGroup.map (algebraMap k L) b = g) ↔
      ∀ σ : Gal(L/k), GeneralLinearGroup.map σ.toRingHom g = g := by
  constructor
  · rintro ⟨b, rfl⟩ σ
    apply GeneralLinearGroup.ext
    intro i j
    simp [GeneralLinearGroup.map_apply, σ.commutes]
  · intro hf
    refine gl_preimage_of_entrywise (algebraMap k L) g fun i j =>
      (IsGalois.mem_range_algebraMap_iff_fixed (F := k) (g i j)).2
        (fun σ => congrArg (fun u : GL (Fin n) L => u i j) (hf σ))

/-- Products of general linear groups for the modes of a tensor. -/
abbrev ModeGL {ι : Type*} (dims : ι → ℕ) (K : Type*) [Field K] :=
  (i : ι) → GL (Fin (dims i)) K

def mapModeGL {ι : Type*} {dims : ι → ℕ} (f : k →+* L) : ModeGL dims k →* ModeGL dims L where
  toFun a i := GeneralLinearGroup.map f (a i)
  map_one' := funext fun _ => map_one (GeneralLinearGroup.map f)
  map_mul' a b := funext fun i => map_mul (GeneralLinearGroup.map f) (a i) (b i)

/-- Descent of all the mode matrices at once. -/
theorem modeGL_map_range_iff_fixed [IsGalois k L] [FiniteDimensional k L] {ι : Type*}
    {dims : ι → ℕ} (g : ModeGL dims L) :
    (∃ b : ModeGL dims k, mapModeGL (algebraMap k L) b = g) ↔
      ∀ σ : Gal(L/k), mapModeGL σ.toRingHom g = g := by
  constructor
  · rintro ⟨b, hb⟩ σ
    funext i
    exact (gl_map_range_iff_fixed (k := k) (g i)).1 ⟨b i, congrFun hb i⟩ σ
  · intro hf
    have entry (i : ι) := (gl_map_range_iff_fixed (k := k) (g i)).2
      (fun σ => congrFun (hf σ) i)
    choose b hb using entry
    exact ⟨b, funext hb⟩

/-- Any tuple of invertible matrices over a Galois extension is defined over a finite
Galois intermediate field. -/
theorem modeGL_in_finite_galois_field [IsGalois k L] {ι : Type*} [Finite ι]
    {dims : ι → ℕ} (g : ModeGL dims L) :
    ∃ (E : FiniteGaloisIntermediateField k L) (gE : ModeGL dims E),
      mapModeGL E.toIntermediateField.val.toRingHom gE = g := by
  obtain ⟨E, hE⟩ := finite_coordinates_in_galois_field (k := k)
    (fun x : (i : ι) × Fin (dims i) × Fin (dims i) => g x.1 x.2.1 x.2.2)
  have entry (i : ι) := gl_preimage_of_entrywise E.toIntermediateField.val.toRingHom (g i)
    (fun a b => ⟨⟨g i a b, hE ⟨i, a, b⟩⟩, rfl⟩)
  choose gE hgE using entry
  exact ⟨E, gE, funext hgE⟩

theorem galois_mode_map_mul {ι : Type*} {dims : ι → ℕ} (σ τ : Gal(L/k))
    (g : ModeGL dims L) :
    (mapModeGL (σ * τ).toRingHom) g = mapModeGL σ.toRingHom (mapModeGL τ.toRingHom g) := by
  funext i
  apply GeneralLinearGroup.ext
  intro a b
  rfl

/-- A finite Galois extension has the simple-extension presentation used for its
coefficient field. Both the defining polynomial and the isomorphism are witnesses. -/
theorem finite_galois_primitive_presentation [IsGalois k L] [FiniteDimensional k L] :
    ∃ p : Polynomial k, p.Monic ∧ Irreducible p ∧
      (p.map (algebraMap k L)).Splits ∧ Nonempty (AdjoinRoot p ≃ₐ[k] L) := by
  obtain ⟨α, hα⟩ := Field.exists_primitive_element k L
  have hi : IsIntegral k α := IsGalois.integral k α
  exact ⟨minpoly k α, minpoly.monic hi, minpoly.irreducible hi, IsGalois.splits k α,
    ⟨(IntermediateField.adjoinRootEquivAdjoin k hi).trans
      ((IntermediateField.equivOfEq hα).trans IntermediateField.topEquiv)⟩⟩

/-- A finite Galois group can be indexed by the degree of the extension. -/
theorem galois_automorphisms_have_finrank_indexing [IsGalois k L] [FiniteDimensional k L] :
    Nonempty (Gal(L/k) ≃ Fin (Module.finrank k L)) := by
  have hc := IsGalois.card_aut_eq_finrank k L
  have hn : Nat.card Gal(L/k) ≠ 0 := hc.trans_ne (ne_of_gt Module.finrank_pos)
  exact ⟨(Nat.equivFinOfCardPos hn).trans (finCongr hc)⟩

/-- Multiplication in a coefficient field is given by its finite basis multiplication table. -/
theorem algebra_mul_coordinates {d : ℕ} (basis : Module.Basis (Fin d) k L)
    (x y : L) (i : Fin d) :
    basis.repr (x * y) i =
      ∑ j, ∑ l, (basis.repr x j * basis.repr y l) * basis.repr (basis j * basis l) i := by
  calc
    basis.repr (x * y) i =
        basis.repr ((∑ j, basis.repr x j • basis j) * (∑ l, basis.repr y l • basis l)) i := by
      rw [basis.sum_repr, basis.sum_repr]
    _ = _ := by
      simp only [Finset.sum_mul, Finset.mul_sum, Algebra.smul_mul_assoc, Algebra.mul_smul_comm,
        map_sum, map_smul, Finset.sum_apply', Finsupp.smul_apply, smul_eq_mul, mul_assoc]
      rw [Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro _ _
      apply Finset.sum_congr rfl
      intro _ _
      ring

/-- A Galois automorphism is obtained by multiplying by its finite coordinate matrix. -/
theorem galois_automorphism_coordinates {d : ℕ} (basis : Module.Basis (Fin d) k L)
    (σ : Gal(L/k)) (x : L) (i : Fin d) :
    basis.repr (σ x) i = ∑ j, basis.repr x j * basis.repr (σ (basis j)) i := by
  calc
    basis.repr (σ x) i = basis.repr (σ (∑ j, basis.repr x j • basis j)) i := by
      rw [basis.sum_repr]
    _ = _ := by
      simp only [map_sum, map_smul, Finset.sum_apply', Finsupp.smul_apply, smul_eq_mul]

end Coordinates

section Orbit

variable {Γ G V : Type*} [Group Γ] [Group G] [MulAction G V]

def transporterCocycle (act : Γ → G →* G) (g : G) (σ : Γ) : G :=
  g⁻¹ * act σ g

/-- The cocycle attached to an algebraic transporter satisfies the cocycle law. -/
theorem transporter_cocycle_law (act : Γ → G →* G)
    (act_mul : ∀ σ τ : Γ, ∀ x : G, act (σ * τ) x = act σ (act τ x))
    (g : G) (σ τ : Γ) :
    transporterCocycle act g (σ * τ) =
      transporterCocycle act g σ * act σ (transporterCocycle act g τ) := by
  simp only [transporterCocycle, act_mul, map_mul, map_inv]
  group

/-- Dividing a transporter on the left by a fixed transporter gives a stabilizer element. -/
theorem in_transporter_iff_in_stabilizer {T T' : V} {g x : G} (hg : g • T = T') :
    x • T = T' ↔ g⁻¹ * x ∈ MulAction.stabilizer G T := by
  rw [MulAction.mem_stabilizer_iff, mul_smul, ← hg]
  constructor
  · intro h
    rw [h, inv_smul_smul]
  · intro h
    simpa only [smul_inv_smul] using congrArg (g • ·) h

omit [Group Γ] in
/-- The relative cocycle of a transporter between fixed inputs takes values in the stabilizer. -/
theorem transporter_cocycle_mem_stabilizer (act : Γ → G →* G) (actV : Γ → V → V)
    (compat : ∀ σ g T, actV σ (g • T) = act σ g • actV σ T)
    {g : G} {T T' : V} (hg : g • T = T')
    (hT : ∀ σ, actV σ T = T) (hT' : ∀ σ, actV σ T' = T') (σ : Γ) :
    transporterCocycle act g σ ∈ MulAction.stabilizer G T := by
  apply (in_transporter_iff_in_stabilizer hg).1
  rw [← hT σ, ← compat, hg, hT']

omit [Group Γ] in
/-- A transporter fixed under all coefficient automorphisms exists exactly when the cocycle
of a chosen transporter is a coboundary in the stabilizer. -/
theorem orbit_fixed_iff_cocycle_trivial (act : Γ → G →* G)
    {g : G} {T T' : V} (hg : g • T = T') :
    (∃ x : G, x • T = T' ∧ ∀ σ, act σ x = x) ↔
      ∃ b ∈ MulAction.stabilizer G T, ∀ σ, transporterCocycle act g σ = b⁻¹ * act σ b := by
  constructor
  · rintro ⟨x, hx, hfix⟩
    have hst := (in_transporter_iff_in_stabilizer (x := x) hg).1 hx
    refine ⟨(g⁻¹ * x)⁻¹, (MulAction.stabilizer G T).inv_mem hst, fun σ => ?_⟩
    simp only [transporterCocycle, inv_inv, map_inv, map_mul, hfix]
    group
  · rintro ⟨b, hb, hc⟩
    refine ⟨g * b⁻¹, (in_transporter_iff_in_stabilizer hg).2 ?_, fun σ => ?_⟩
    · simpa only [inv_mul_cancel_left] using (MulAction.stabilizer G T).inv_mem hb
    · have h := congrArg (g * ·) (hc σ)
      simp only [transporterCocycle, mul_inv_cancel_left] at h
      rw [map_mul, map_inv, h]
      group

end Orbit

section Tensors

open scoped BigOperators
open RationalTensorTI

variable {k L : Type*} [Field k] [Field L] [Algebra k L]

/-- The ordinary GL action on all three tensor modes. -/
abbrev TensorGL (n m l : ℕ) (K : Type*) [Field K] :=
  GL (Fin n) K × GL (Fin m) K × GL (Fin l) K

def mapTensorGL {n m l : ℕ} (f : k →+* L) : TensorGL n m l k →* TensorGL n m l L where
  toFun a := (GeneralLinearGroup.map f a.1, GeneralLinearGroup.map f a.2.1,
    GeneralLinearGroup.map f a.2.2)
  map_one' := Prod.ext (map_one (GeneralLinearGroup.map f))
    (Prod.ext (map_one (GeneralLinearGroup.map f)) (map_one (GeneralLinearGroup.map f)))
  map_mul' a b := by simp [Prod.mul_def]

def mapTensor {n m l : ℕ} (f : k →+* L) (T : Tensor n m l k) : Tensor n m l L :=
  fun i j h => f (T i j h)

theorem tensor_action_one {n m l : ℕ} (T : Tensor n m l k) :
    action (1 : Square n k) (1 : Square m k) (1 : Square l k) T = T := by
  funext i j h
  simp [action, Matrix.one_apply, ite_mul, mul_ite]

theorem tensor_action_mul {n m l : ℕ}
    (A D : Square n k) (B E : Square m k) (C F : Square l k) (T : Tensor n m l k) :
    action (A * D) (B * E) (C * F) T = action A B C (action D E F T) := by
  funext i j h
  let term (u v : Fin n × Fin m × Fin l) :=
    A i v.1 * D v.1 u.1 * (B j v.2.1 * E v.2.1 u.2.1) *
      (C h v.2.2 * F v.2.2 u.2.2) * T u.1 u.2.1 u.2.2
  have reverseSums (P : Fin n → Fin m → Fin l → k) :
      (∑ a, ∑ b, ∑ c, P a b c) = ∑ c, ∑ b, ∑ a, P a b c := by
    calc
      _ = ∑ b, ∑ a, ∑ c, P a b c := Finset.sum_comm
      _ = ∑ b, ∑ c, ∑ a, P a b c := by
        apply Finset.sum_congr rfl
        intro b _
        exact Finset.sum_comm
      _ = _ := Finset.sum_comm
  calc
    _ = ∑ u, ∑ v, term u v := by
      simp only [term, Fintype.sum_prod_type, action, Matrix.mul_apply, Finset.sum_mul,
        Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a _
      apply Finset.sum_congr rfl
      intro b _
      apply Finset.sum_congr rfl
      intro c _
      exact (reverseSums (fun x y z =>
        A i x * D x a * (B j y * E y b) * (C h z * F z c) * T a b c)).symm
    _ = ∑ v, ∑ u, term u v := Finset.sum_comm
    _ = _ := by
      simp only [term, Fintype.sum_prod_type, action, Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i' _
      apply Finset.sum_congr rfl
      intro j' _
      apply Finset.sum_congr rfl
      intro h' _
      apply Finset.sum_congr rfl
      intro a _
      apply Finset.sum_congr rfl
      intro b _
      apply Finset.sum_congr rfl
      intro c _
      ring

instance tensorMulAction (n m l : ℕ) (K : Type*) [Field K] :
    MulAction (TensorGL n m l K) (Tensor n m l K) where
  smul g T := action g.1.val g.2.1.val g.2.2.val T
  one_smul := tensor_action_one
  mul_smul g h T := tensor_action_mul g.1.val h.1.val g.2.1.val h.2.1.val g.2.2.val h.2.2.val T

omit [Algebra k L] in
theorem mapTensor_smul {n m l : ℕ} (f : k →+* L) (g : TensorGL n m l k)
    (T : Tensor n m l k) :
    mapTensor f (g • T) = mapTensorGL f g • mapTensor f T := by
  funext i j h
  exact map_action f g.1.val g.2.1.val g.2.2.val T i j h

omit [Algebra k L] in
theorem mapTensor_injective {n m l : ℕ} (f : k →+* L) :
    Function.Injective (mapTensor (n := n) (m := m) (l := l) f) := by
  intro T U h
  funext i j l'
  exact f.injective (congrFun (congrFun (congrFun h i) j) l')

theorem tensor_isomorphic_iff_orbit {n m l : ℕ} (T U : Tensor n m l k) :
    Isomorphic T U ↔ ∃ g : TensorGL n m l k, g • T = U := by
  rw [isomorphic_iff_unit_matrices]
  exact ⟨fun ⟨a, b, c, h⟩ => ⟨(a, b, c), h⟩, fun ⟨g, h⟩ => ⟨g.1, g.2.1, g.2.2, h⟩⟩

theorem tensorGL_map_range_iff_fixed [IsGalois k L] [FiniteDimensional k L] {n m l : ℕ}
    (g : TensorGL n m l L) :
    (∃ b : TensorGL n m l k, mapTensorGL (algebraMap k L) b = g) ↔
      ∀ σ : Gal(L/k), mapTensorGL σ.toRingHom g = g := by
  constructor
  · rintro ⟨b, hb⟩ σ
    exact Prod.ext
      ((gl_map_range_iff_fixed (k := k) g.1).1 ⟨b.1, congrArg Prod.fst hb⟩ σ)
      (Prod.ext
        ((gl_map_range_iff_fixed (k := k) g.2.1).1 ⟨b.2.1, congrArg (fun x => x.2.1) hb⟩ σ)
        ((gl_map_range_iff_fixed (k := k) g.2.2).1 ⟨b.2.2, congrArg (fun x => x.2.2) hb⟩ σ))
  · intro hf
    obtain ⟨a, ha⟩ := (gl_map_range_iff_fixed (k := k) g.1).2
      (fun σ => congrArg Prod.fst (hf σ))
    obtain ⟨b, hb⟩ := (gl_map_range_iff_fixed (k := k) g.2.1).2
      (fun σ => congrArg (fun x => x.2.1) (hf σ))
    obtain ⟨c, hc⟩ := (gl_map_range_iff_fixed (k := k) g.2.2).2
      (fun σ => congrArg (fun x => x.2.2) (hf σ))
    exact ⟨(a, b, c), Prod.ext ha (Prod.ext hb hc)⟩

theorem galois_tensorGL_mul {n m l : ℕ} (σ τ : Gal(L/k)) (g : TensorGL n m l L) :
    mapTensorGL (σ * τ).toRingHom g =
      mapTensorGL σ.toRingHom (mapTensorGL τ.toRingHom g) := rfl

theorem mapTensor_fixed {n m l : ℕ} (σ : Gal(L/k)) (T : Tensor n m l k) :
    mapTensor σ.toRingHom (mapTensor (algebraMap k L) T) = mapTensor (algebraMap k L) T := by
  funext i j h
  exact σ.commutes (T i j h)

/-- The Galois action restricts to the stabilizer of a base-defined tensor. -/
def tensorStabilizerGaloisMap {n m l : ℕ} (T : Tensor n m l k) (σ : Gal(L/k)) :
    let H := MulAction.stabilizer (TensorGL n m l L) (mapTensor (algebraMap k L) T)
    H →* H := by
  let H := MulAction.stabilizer (TensorGL n m l L) (mapTensor (algebraMap k L) T)
  exact
    { toFun := fun x => ⟨mapTensorGL σ.toRingHom x.1, by
        apply MulAction.mem_stabilizer_iff.mpr
        have hx := MulAction.mem_stabilizer_iff.mp x.2
        have eq := congrArg (mapTensor σ.toRingHom) hx
        rwa [mapTensor_smul, mapTensor_fixed] at eq⟩
      map_one' := Subtype.ext (map_one (mapTensorGL σ.toRingHom))
      map_mul' := fun x y => Subtype.ext (map_mul (mapTensorGL σ.toRingHom) x.1 y.1) }

/-- The transporter cocycle as an element of the actual stabilizer at each automorphism. -/
def tensorTransporterCocycle {n m l : ℕ} {T U : Tensor n m l k} {g : TensorGL n m l L}
    (hg : g • mapTensor (algebraMap k L) T = mapTensor (algebraMap k L) U)
    (σ : Gal(L/k)) :
    MulAction.stabilizer (TensorGL n m l L) (mapTensor (algebraMap k L) T) :=
  ⟨g⁻¹ * mapTensorGL σ.toRingHom g, transporter_cocycle_mem_stabilizer
    (fun τ : Gal(L/k) => mapTensorGL τ.toRingHom) (fun τ => mapTensor τ.toRingHom)
    (fun τ => mapTensor_smul τ.toRingHom) hg (fun τ => mapTensor_fixed τ T)
    (fun τ => mapTensor_fixed τ U) σ⟩

theorem tensor_transporter_cocycle_law {n m l : ℕ} {T U : Tensor n m l k}
    {g : TensorGL n m l L}
    (hg : g • mapTensor (algebraMap k L) T = mapTensor (algebraMap k L) U)
    (σ τ : Gal(L/k)) :
    tensorTransporterCocycle hg (σ * τ) =
      tensorTransporterCocycle hg σ * tensorStabilizerGaloisMap T σ
        (tensorTransporterCocycle hg τ) := by
  apply Subtype.ext
  exact transporter_cocycle_law
    (fun υ : Gal(L/k) => mapTensorGL υ.toRingHom) galois_tensorGL_mul g σ τ

/-- On tensors of arbitrary finite dimensions, a transporter in a finite Galois extension
descends precisely when its stabilizer cocycle is a coboundary. -/
theorem tensor_isomorphic_iff_galois_coboundary [IsGalois k L] [FiniteDimensional k L]
    {n m l : ℕ} {T U : Tensor n m l k} {g : TensorGL n m l L}
    (hg : g • mapTensor (algebraMap k L) T = mapTensor (algebraMap k L) U) :
    Isomorphic T U ↔
      ∃ b ∈ MulAction.stabilizer (TensorGL n m l L) (mapTensor (algebraMap k L) T),
        ∀ σ : Gal(L/k), g⁻¹ * mapTensorGL σ.toRingHom g =
          b⁻¹ * mapTensorGL σ.toRingHom b := by
  rw [tensor_isomorphic_iff_orbit]
  apply Iff.trans ?_ (orbit_fixed_iff_cocycle_trivial (fun σ : Gal(L/k) => mapTensorGL σ.toRingHom) hg)
  constructor
  · rintro ⟨r, hr⟩
    exact ⟨mapTensorGL (algebraMap k L) r, (mapTensor_smul (algebraMap k L) r T).symm.trans
      (congrArg (mapTensor (algebraMap k L)) hr),
      (tensorGL_map_range_iff_fixed _).1 ⟨r, rfl⟩⟩
  · rintro ⟨y, hy, hfix⟩
    obtain ⟨r, rfl⟩ := (tensorGL_map_range_iff_fixed (k := k) y).2 hfix
    exact ⟨r, mapTensor_injective (algebraMap k L) ((mapTensor_smul (algebraMap k L) r T).trans hy)⟩

/-- A coboundary criterion stated entirely in the stabilizer group. -/
theorem tensor_isomorphic_iff_stabilizer_coboundary [IsGalois k L] [FiniteDimensional k L]
    {n m l : ℕ} {T U : Tensor n m l k} {g : TensorGL n m l L}
    (hg : g • mapTensor (algebraMap k L) T = mapTensor (algebraMap k L) U) :
    Isomorphic T U ↔
      ∃ b : MulAction.stabilizer (TensorGL n m l L) (mapTensor (algebraMap k L) T),
        ∀ σ : Gal(L/k), tensorTransporterCocycle hg σ = b⁻¹ * tensorStabilizerGaloisMap T σ b := by
  rw [tensor_isomorphic_iff_galois_coboundary hg]
  constructor
  · rintro ⟨b, hb, h⟩
    exact ⟨⟨b, hb⟩, fun σ => Subtype.ext (h σ)⟩
  · rintro ⟨b, h⟩
    exact ⟨b.1, b.2, fun σ => congrArg Subtype.val (h σ)⟩

/-- All entries of a tensor transporter over a Galois extension can be put in one finite
Galois intermediate field. -/
theorem tensorGL_in_finite_galois_field [IsGalois k L] {n m l : ℕ}
    (g : TensorGL n m l L) :
    ∃ (E : FiniteGaloisIntermediateField k L) (gE : TensorGL n m l E),
      mapTensorGL E.toIntermediateField.val.toRingHom gE = g := by
  let coords : (Fin n × Fin n) ⊕ ((Fin m × Fin m) ⊕ (Fin l × Fin l)) → L
    | .inl (i, j) => g.1 i j
    | .inr (.inl (i, j)) => g.2.1 i j
    | .inr (.inr (i, j)) => g.2.2 i j
  obtain ⟨E, hE⟩ := finite_coordinates_in_galois_field (k := k) coords
  obtain ⟨a, ha⟩ := gl_preimage_of_entrywise E.toIntermediateField.val.toRingHom g.1
    (fun i j => ⟨⟨g.1 i j, hE (.inl (i,j))⟩, rfl⟩)
  obtain ⟨b, hb⟩ := gl_preimage_of_entrywise E.toIntermediateField.val.toRingHom g.2.1
    (fun i j => ⟨⟨g.2.1 i j, hE (.inr (.inl (i,j)))⟩, rfl⟩)
  obtain ⟨c, hc⟩ := gl_preimage_of_entrywise E.toIntermediateField.val.toRingHom g.2.2
    (fun i j => ⟨⟨g.2.2 i j, hE (.inr (.inr (i,j)))⟩, rfl⟩)
  exact ⟨E, (a,b,c), Prod.ext ha (Prod.ext hb hc)⟩

theorem mapTensor_tower {n m l : ℕ} (E : IntermediateField k L) (T : Tensor n m l k) :
    mapTensor E.val.toRingHom (mapTensor (algebraMap k E) T) = mapTensor (algebraMap k L) T := by
  funext i j h
  exact E.val.commutes (T i j h)

/-- Existence of a transporter in a Galois field is equivalent to existence in some finite
Galois intermediate field, with no connectedness restriction. -/
theorem tensor_isomorphic_iff_finite_galois [IsGalois k L] {n m l : ℕ}
    (T U : Tensor n m l k) :
    Isomorphic (mapTensor (algebraMap k L) T) (mapTensor (algebraMap k L) U) ↔
      ∃ E : FiniteGaloisIntermediateField k L,
        Isomorphic (mapTensor (algebraMap k E) T) (mapTensor (algebraMap k E) U) := by
  simp only [tensor_isomorphic_iff_orbit]
  constructor
  · rintro ⟨g, hg⟩
    obtain ⟨E, gE, hE⟩ := tensorGL_in_finite_galois_field (k := k) g
    refine ⟨E, gE, mapTensor_injective E.toIntermediateField.val.toRingHom ?_⟩
    rwa [mapTensor_smul, hE, mapTensor_tower, mapTensor_tower]
  · rintro ⟨E, gE, hE⟩
    have h := congrArg (mapTensor E.toIntermediateField.val.toRingHom) hE
    rw [mapTensor_smul, mapTensor_tower, mapTensor_tower] at h
    exact ⟨mapTensorGL E.toIntermediateField.val.toRingHom gE, h⟩

theorem rational_tensor_isomorphic_over_closure_iff_finite_galois {n m l : ℕ}
    (T U : Tensor n m l ℚ) :
    Isomorphic (baseChange (K := AlgebraicClosure ℚ) T) (baseChange (K := AlgebraicClosure ℚ) U) ↔
      ∃ E : FiniteGaloisIntermediateField ℚ (AlgebraicClosure ℚ),
        Isomorphic (baseChange (K := E) T) (baseChange (K := E) U) := by
  let canonical : Algebra ℚ (AlgebraicClosure ℚ) := AlgebraicClosure.instAlgebra ℚ
  have hcanonical : @IsGalois ℚ _ (AlgebraicClosure ℚ) _ canonical := by
    letI : Algebra ℚ (AlgebraicClosure ℚ) := canonical
    exact IsAlgClosure.isGalois ℚ (AlgebraicClosure ℚ)
  have halg : canonical = (inferInstance : Algebra ℚ (AlgebraicClosure ℚ)) :=
    Subsingleton.elim _ _
  have hgal : IsGalois ℚ (AlgebraicClosure ℚ) := halg ▸ hcanonical
  exact @tensor_isomorphic_iff_finite_galois ℚ (AlgebraicClosure ℚ) _ _ _ hgal n m l T U

end Tensors

end RationalTensorFormal
