import Mathproof.Quantum.FourOutcomeCertificate

namespace FourOutcomeTriple
open Reflection

set_option maxRecDepth 200000
set_option maxHeartbeats 0

def shiftLetter (x : Fin 3) (i : Fin 4) (a : Letter) : Letter :=
  (a.1 + x, if a.1 = 0 then a.2 + i else a.2)

def renamePoly (f : Letter → Letter) (p : Poly) : Poly :=
  p.map fun (w,a) => (w.map f,a)

def fastMarginalTarget (residual : Poly) (x : Fin 3) (i : Fin 4) : Poly :=
  plus (scale etaCoeff (letter (x,i))) (renamePoly (shiftLetter x i) residual)

def marginalChecks : Bool :=
  let base := clean residualExpr
  (List.finRange 3).all fun x => (List.finRange 4).all fun i =>
    elimClean (margExpr x i) == elimClean (fastMarginalTarget base x i)

theorem marginalCheck (hCert : marginalChecks = true) (x : Fin 3) (i : Fin 4) :
    elimClean (margExpr x i) = elimClean (fastMarginalTarget (clean residualExpr) x i) := by
  have h := List.all_eq_true.mp hCert x (by simp)
  exact beq_iff_eq.mp (List.all_eq_true.mp h i (by simp))

section
variable {A : Type*} [Ring A] [Algebra ℝ A]

theorem eval_rename (r : ℝ) (X : Letter → A) (f : Letter → Letter) (p : Poly) :
    eval r X (renamePoly f p) = eval r (X ∘ f) p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    obtain ⟨w,a⟩ := t
    change eval r X ((w.map f,a) :: renamePoly f p) = _
    simp [termVal, wordVal, List.map_map, ih]

theorem shifted_projective (X : Letter → A)
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (x : Fin 3) (i : Fin 4) :
    ∀ s a b, (X ∘ shiftLetter x i) (s,a) * (X ∘ shiftLetter x i) (s,b) =
      if a = b then (X ∘ shiftLetter x i) (s,a) else 0 := by
  intro s a b
  by_cases hs : s = 0
  · simp only [Function.comp_apply, shiftLetter, hs, if_true]
    rw [hp]
    have hcancel : ∀ a b i : Fin 4, a + i = b + i ↔ a = b := by decide +kernel
    simp [hcancel]
  · simp only [Function.comp_apply, shiftLetter, if_neg hs]
    exact hp (s+x) a b

variable [StarRing A] [StarModule ℝ A]

theorem exact_marginal (hCert : marginalChecks = true) (r : ℝ) (hr : 8*r^3 - 6*r - 1 = 0) (X : Letter → A)
    (hp : ∀ s i j, X (s,i) * X (s,j) = if i = j then X (s,i) else 0)
    (hc : ∀ s, X (s,0) + X (s,1) + X (s,2) + X (s,3) = 1)
    (x : Fin 3) (i : Fin 4) :
    (∑ a ∈ Finset.univ.filter (fun a : Outcome => outcomeAt a x = i),
        eval r X (parentExpr a)) =
      algebraMap ℝ A ((1+r)/3) * X (x,i) +
        eval r (X ∘ shiftLetter x i) residualExpr := by
  rw [← eval_margExpr, ← eval_elimClean r hr X hp hc, marginalCheck hCert,
    eval_elimClean r hr X hp hc]
  simp [fastMarginalTarget, eval_scale r hr, eval_eta, eval_rename,
    eval_clean _ (shifted_projective X hp x i)]

end
end FourOutcomeTriple


