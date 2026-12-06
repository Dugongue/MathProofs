import Mathlib.Tactic.Abel

namespace MarkedQuadrilateral

variable {G : Type*} [AddCommGroup G]

/-- Label the six vertices of a complete quadrilateral by 12, 13, 14, 23,
24, 34 respectively. Equal sums on the four triples of collinear vertices
force opposite vertices to differ by one common nonzero point of order two. -/
theorem opposite_pair_translation (a b c d e f : G)
    (hab : a+b+c = a+d+e) (hac : a+b+c = b+d+f)
    (had : a+b+c = c+e+f) (hcd : c ≠ d) :
    ∃! T : G, T ≠ 0 ∧ 2 • T = 0 ∧ f = a+T ∧ e = b+T ∧ c = d+T := by
  have he : e = b+(c-d) := calc
    e = (a+d+e)-(a+d) := by abel
    _ = b+(c-d) := by rw [← hab]; abel
  have hf : f = a+(c-d) := calc
    f = (b+d+f)-(b+d) := by abel
    _ = a+(c-d) := by rw [← hac]; abel
  have ht : 2 • (c-d) = 0 := calc
    2 • (c-d) = (c+e+f)-(a+b+c) := by rw [he,hf]; abel
    _ = 0 := by rw [← had]; abel
  refine ⟨c-d, ⟨sub_ne_zero.mpr hcd,ht,hf,he,by abel⟩, ?_⟩
  rintro u ⟨_,_,hu,_,_⟩
  exact add_left_cancel (hu.symm.trans hf)

end MarkedQuadrilateral