import Mathlib.Algebra.Module.Rat
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Pi
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.CharZero.Infinite
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

namespace Dec06CircuitBilinear

/-- A trace equation identifies a product of affine forms with a third affine form.
Their homogeneous versions act on the constant coordinate and the original wires. -/
structure Trace (n m : ℕ) where
  a : Fin m → (ℚ × (Fin n → ℚ)) →ₗ[ℚ] ℚ
  b : Fin m → (ℚ × (Fin n → ℚ)) →ₗ[ℚ] ℚ
  c : Fin m → (ℚ × (Fin n → ℚ)) →ₗ[ℚ] ℚ

def offset (a b : ℚ) : Fin 4 → ℚ := ![0, a, b, a+b]

def Trace.Holds {n m} (T : Trace n m) (x : Fin n → ℚ) : Prop :=
  ∀ i, T.a i (1,x) * T.b i (1,x) = T.c i (1,x)

/-- Every equation is the product of a left and a right linear form equal to one.
The left coordinates are h, x, s, q. The right coordinates are k, u, v. -/
def Trace.Rows {n m} (T : Trace n m)
    (h k : ℚ) (x : Fin n → ℚ) (s : ℚ)
    (q u v : Fin m → Fin 4 → ℚ) : Prop :=
  h*k = 1 ∧ ∀ i,
    (∀ j, let t := s + offset (T.a i (h,x)) (T.b i (h,x)) j
          t * u i j = 1 ∧ (t-h) * v i j = 1 ∧ (q i j - t) * (v i j - u i j) = 1) ∧
    (h + q i 3 - q i 1 - q i 2 + q i 0 - 2 * T.c i (h,x)) * k = 1

private theorem square_sound {h t q u v : ℚ} (hu : t*u=1) (hv : (t-h)*v=1)
    (hw : (q-t)*(v-u)=1) : q*h=t^2 := by
  linear_combination t*(t-h)*hw - (q-t)*t*hv + (q-t)*(t-h)*hu

private theorem square_lift {t : ℚ} (ht : t ≠ 0) (ht' : t-1 ≠ 0) :
    t*t⁻¹=1 ∧ (t-1)*(t-1)⁻¹=1 ∧ (t^2-t)*((t-1)⁻¹-t⁻¹)=1 := by
  refine ⟨mul_inv_cancel₀ ht, mul_inv_cancel₀ ht', ?_⟩
  field_simp
  ring

private theorem shift_exists {m : ℕ} (d : Fin m → Fin 4 → ℚ) :
    ∃ s : ℚ, ∀ i j, s + d i j ≠ 0 ∧ s + d i j - 1 ≠ 0 := by
  classical
  let bad (p : (Fin m × Fin 4) × Bool) : ℚ :=
    (if p.2 then 1 else 0) - d p.1.1 p.1.2
  obtain ⟨s, hs⟩ := Infinite.exists_notMem_finset (Finset.univ.image bad)
  refine ⟨s, fun i j => ⟨?_, ?_⟩⟩
  · intro he
    apply hs
    apply Finset.mem_image.mpr
    exact ⟨((i,j),false), Finset.mem_univ _, by simp [bad]; linarith⟩
  · intro he
    apply hs
    apply Finset.mem_image.mpr
    exact ⟨((i,j),true), Finset.mem_univ _, by simp [bad]; linarith⟩

theorem rankOneTrace {n m : ℕ} (T : Trace n m) :
    (∃ x, T.Holds x) ↔ ∃ h k x s q u v, T.Rows h k x s q u v := by
  constructor
  · rintro ⟨x, hx⟩
    let d := fun i => offset (T.a i (1,x)) (T.b i (1,x))
    obtain ⟨s, hs⟩ := shift_exists d
    let t := fun i j => s + d i j
    refine ⟨1, 1, x, s, (fun i j => (t i j)^2), (fun i j => (t i j)⁻¹),
        (fun i j => (t i j - 1)⁻¹), by norm_num, fun i => ⟨?_, ?_⟩⟩
    · intro j
      exact square_lift (hs i j).1 (hs i j).2
    · simp [t, d, offset]
      linear_combination 2 * hx i
  · rintro ⟨h, k, x, s, q, u, v, hk, rows⟩
    have hk' : k*h=1 := by simpa [mul_comm] using hk
    have hk0 : k ≠ 0 := by intro hz; simp [hz] at hk
    have scale (f : (ℚ × (Fin n → ℚ)) →ₗ[ℚ] ℚ) :
        f (1,k • x) = k*f (h,x) := by
      calc
        _ = f (k • (h,x)) := by congr 1; exact Prod.ext hk'.symm rfl
        _ = _ := f.map_smul k (h,x)
    refine ⟨k • x, fun i => ?_⟩
    obtain ⟨r,e⟩ := rows i
    have sq (j : Fin 4) := square_sound (r j).1 (r j).2.1 (r j).2.2
    have e' : h + q i 3 - q i 1 - q i 2 + q i 0 - 2 * T.c i (h,x) = h :=
      mul_right_cancel₀ hk0 (e.trans hk.symm)
    have p : (T.a i (h,x)) * (T.b i (h,x)) = h * T.c i (h,x) := by
      have s0 := sq 0
      have s1 := sq 1
      have s2 := sq 2
      have s3 := sq 3
      simp [offset] at s0 s1 s2 s3
      linear_combination (h*e' - s3 + s1 + s2 - s0) / 2
    rw [scale, scale, scale]
    linear_combination k^2*p + k*T.c i (h,x)*hk'

/-- The rational Tate model with a point of order six, written homogeneously. -/
def tateCubic (c x y z : ℚ) : ℚ :=
  let b := c*(1+c)
  y^2*z + (1-c)*x*y*z - b*y*z^2 - x^3 + b*x^2*z

/-- Four factored unit equations detect exactly the points of the cubic
off the four marked lines. The parameter is allowed whenever its anchor is nonzero. -/
theorem tateFourRows (c x y z : ℚ) (hc : c*(1+c) ≠ 0) :
    let a := x
    let b := x - c*(1+c)*z
    let d := y - c*x
    let e := y + x - c*(1+c)*z
    (∃ u v w : ℚ, a*(u-c*v+c*w)=1 ∧ b*u=1 ∧ d*v=1 ∧ e*w=1) ↔
      tateCubic c x y z=0 ∧ a≠0 ∧ b≠0 ∧ d≠0 ∧ e≠0 := by
  dsimp only
  let a := x
  let b := x - c*(1+c)*z
  let d := y - c*x
  let e := y + x - c*(1+c)*z
  change (∃ u v w : ℚ, a*(u-c*v+c*w)=1 ∧ b*u=1 ∧ d*v=1 ∧ e*w=1) ↔
    tateCubic c x y z=0 ∧ a≠0 ∧ b≠0 ∧ d≠0 ∧ e≠0
  have hid : c*(1+c)*tateCubic c x y z =
      -b*d*e + a*d*e - c*a*b*e + c*a*b*d := by
    dsimp [a,b,d,e,tateCubic]
    ring
  constructor
  · rintro ⟨u,v,w,ha,hb,hd,he⟩
    refine ⟨?_, left_ne_zero_of_mul_eq_one ha, left_ne_zero_of_mul_eq_one hb,
      left_ne_zero_of_mul_eq_one hd, left_ne_zero_of_mul_eq_one he⟩
    apply (mul_eq_zero.mp (_ : c*(1+c)*tateCubic c x y z=0)).resolve_left hc
    linear_combination hid + b*d*e*ha - a*d*e*hb + c*a*b*e*hd - c*a*b*d*he
  · rintro ⟨hf,ha,hb,hd,he⟩
    refine ⟨b⁻¹,d⁻¹,e⁻¹,?_,mul_inv_cancel₀ hb,mul_inv_cancel₀ hd,mul_inv_cancel₀ he⟩
    rw [hf, mul_zero] at hid
    field_simp
    linear_combination -hid

end Dec06CircuitBilinear
