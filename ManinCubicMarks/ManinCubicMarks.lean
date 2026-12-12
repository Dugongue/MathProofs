import Mathproof.ManinExtraSquare
import Mathproof.ManinCompatibleMarks

/-!
# Local and integral degrees for one symmetric cubic

The same lattice realizes the three algebraic features of the
SharpSixRetractions construction. Integral degree one is complete for
recursively enumerable predicates. Degree one exists compatibly at every
finite modulus. One signed sum of four square-zero classes has degree one
at every mark. This last identity lets us transport the marking by a
linear automorphism, with no assumption that it preserves the cubic.
-/

namespace ManinBilinear.CubicMarks
open FixedImage FixedMarks FixedMachine TripleProduct ExtraSquare

variable (G : Program)
abbrev H (G : Program) := Lattice (V G) (Out G)
abbrev product := form (augmented G)
def label (n : ℕ) : H G →ₗ[ℤ] ℤ :=
  (degree G n).comp (LinearMap.fst ℤ _ _)

def image (n : ℕ) (d : ℤ) := ∃ x, product G x x = 0 ∧ label G n x = d

theorem lift (x : V G) (h : augmented G x x = 0) : product G (x,0) (x,0) = 0 :=
  LinearMap.ext (lift_zero _ _ h)

theorem image_iff (n : ℕ) (d : ℤ) : image G n d ↔ occurs G n d := by
  constructor
  · rintro ⟨x,hx,he⟩
    exact ⟨x.1, project_zero (augmented G) x (fun y => by
      change product G x x y = 0
      rw [hx]
      rfl), he⟩
  · rintro ⟨x,hx,he⟩
    exact ⟨(x,0),lift G x hx,he⟩

theorem coherent (n : ℕ) : Compatible (product G) (label G n) := by
  have h (d : ℤ) (hd : 2 ≤ d^2) : image G n d :=
    (image_iff G n d).mpr ((unchanged G n d).mpr (large G n d hd))
  obtain ⟨x,hx,e⟩ := h 2 (by decide)
  obtain ⟨y,hy,f⟩ := h 3 (by decide)
  exact compatible_of_two_three _ _ hx hy e f

def shared := ∃ a b c d : H G, product G a a = 0 ∧ product G b b = 0 ∧
  product G c c = 0 ∧ product G d d = 0 ∧ ∀ n, label G n ((a-b)-(c-d)) = 1

theorem shared_sum : shared G := by
  obtain ⟨a,b,c,d,ha,hb,hc,hd,h⟩ := common G
  exact ⟨(a,0),(b,0),(c,0),(d,0),lift G _ ha,lift G _ hb,lift G _ hc,lift G _ hd,h⟩

theorem transport (i j : ℕ) :
    ∃ T : H G ≃ₗ[ℤ] H G, ∀ x, label G j (T x) = label G i x := by
  obtain ⟨a,b,c,d,_,_,_,_,h⟩ := shared_sum G
  let z := (a-b)-(c-d)
  let T (p q : ℕ) (x : H G) := x + (label G p x - label G q x) • z
  have eq (p q r : ℕ) (x : H G) :
      label G r (T p q x) = label G r x + (label G p x - label G q x) := by
    simp [T,z,map_smul,h]
  have inv (p q : ℕ) (x : H G) : T q p (T p q x) = x := by
    change T p q x + (label G q (T p q x) - label G p (T p q x)) • z = x
    rw [eq,eq,add_sub_add_right_eq_sub]
    unfold T
    rw [add_assoc, ← add_smul, sub_add_sub_cancel, sub_self,zero_smul,add_zero]
  have add (x y : H G) : T i j (x+y) = T i j x + T i j y := by
    simp only [T,map_add,add_sub_add_comm,add_smul]
    exact add_add_add_comm _ _ _ _
  let A := (AddMonoidHom.mk' (T i j) add).toIntLinearMap
  refine ⟨{ A with invFun := T j i, left_inv := inv i j, right_inv := inv j i },fun x => ?_⟩
  change label G j (T i j x) = _
  rw [eq]
  ring

def unitDegree (n : ℕ) := image G n 1

theorem realization :
    ∃ G : Program, shared G ∧ (∀ n, Compatible (product G) (label G n)) ∧
      (∀ n d, image G n d ↔ (d ≠ 1 ∧ d ≠ -1) ∨ U n) ∧
      REPred (unitDegree G) ∧ ¬ ComputablePred (unitDegree G) ∧
      ∀ {A : Type} [Primcodable A] {P : A → Prop}, REPred P → P ≤₁ unitDegree G := by
  obtain ⟨G,h⟩ := ExtraSquare.spectrum
  have all (n d) := (image_iff G n d).trans (h n d)
  have he : unitDegree G = U := by
    funext n
    exact propext (by simp [unitDegree,all])
  refine ⟨G,shared_sum G,coherent G,all,?_⟩
  rw [he]
  exact ⟨U_re,U_undecidable,fun hp => U_complete hp⟩

end ManinBilinear.CubicMarks
