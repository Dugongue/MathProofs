import Mathlib.Topology.MetricSpace.Pseudo.Basic
import Mathlib.Tactic.Linarith

namespace PolynomialRobustRoots

variable {System : Type*} [PseudoMetricSpace System]

/-- Every system in the closed perturbation ball satisfies the solution predicate. -/
def RobustAt (Solves : System → Prop) (f : System) (radius : ℝ) : Prop :=
  ∀ g, dist g f ≤ radius → Solves g

theorem robust_after_approximation {Solves : System → Prop} {f p : System}
    {r δ : ℝ} (error : dist p f ≤ δ) (robust : RobustAt Solves f r) :
    RobustAt Solves p (r - δ) := by
  intro g perturbs
  apply robust g
  calc
    dist g f ≤ dist g p + dist p f := dist_triangle g p f
    _ ≤ (r - δ) + δ := add_le_add perturbs error
    _ = r := sub_add_cancel r δ

theorem root_free_after_approximation {Solves : System → Prop} {f p : System}
    {r δ : ℝ} (error : dist p f ≤ δ)
    (rootFree : ∃ g, dist g f ≤ r ∧ ¬ Solves g) :
    ∃ g, dist g p ≤ r + δ ∧ ¬ Solves g := by
  obtain ⟨g, perturbs, noSolution⟩ := rootFree
  refine ⟨g, ?_, noSolution⟩
  calc
    dist g p ≤ dist g f + dist p f := dist_triangle_right g p f
    _ ≤ r + δ := add_le_add perturbs error

/-- An error bounded by one eighth preserves the radius-half decision for the gap. -/
theorem half_radius_preserves_gap {Solves : System → Prop} {f p : System}
    (error : dist p f ≤ 1 / 8) :
    (RobustAt Solves f (3 / 4) → RobustAt Solves p (1 / 2)) ∧
    ((∃ g, dist g f ≤ 3 / 8 ∧ ¬ Solves g) → ¬ RobustAt Solves p (1 / 2)) := by
  constructor
  · intro robust g perturbs
    apply robust_after_approximation error robust g
    linarith
  · intro rootFree robust
    obtain ⟨g, bound, noSolution⟩ := root_free_after_approximation error rootFree
    exact noSolution (robust g (by linarith))

end PolynomialRobustRoots
