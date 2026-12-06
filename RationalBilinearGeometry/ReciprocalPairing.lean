import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! Pairing coordinates gives explicit points on the intersection of two
rational hyperplanes after coordinatewise inversion. -/

namespace FourReciprocalWeights

def torus (a b c d : ℚ) : Prop :=
  ∃ x y z w : ℚ, x ≠ 0 ∧ y ≠ 0 ∧ z ≠ 0 ∧ w ≠ 0 ∧ x+y+z+w = 0 ∧
    a/x+b/y+c/z+d/w = 0

/-- One perfect matching whose differences are either both zero or both nonzero. -/
def matched (a b c d : ℚ) : Prop := (a = b ↔ c = d)

theorem matched_witness {a b c d : ℚ} (h : matched a b c d) : torus a b c d := by
  by_cases hab : a = b
  · have hcd := h.mp hab
    subst b
    subst d
    refine ⟨1,-1,1,-1,by decide,by decide,by decide,by decide,by ring,?_⟩
    simp [div_neg]
  · have hcd : c ≠ d := fun hh => hab (h.mpr hh)
    have he := sub_ne_zero.mpr hab
    have hf := sub_ne_zero.mpr hcd
    refine ⟨a-b,-(a-b),-(c-d),c-d,he,neg_ne_zero.mpr he,neg_ne_zero.mpr hf,hf,by ring,?_⟩
    field_simp
    ring

theorem permute_middle {a b c d : ℚ} (h : torus a c b d) : torus a b c d := by
  obtain ⟨x,z,y,w,hx,hz,hy,hw,hs,hr⟩ := h
  exact ⟨x,y,z,w,hx,hy,hz,hw,by simpa only [add_right_comm] using hs,
    by simpa only [add_right_comm] using hr⟩

theorem permute_outer {a b c d : ℚ} (h : torus a d c b) : torus a b c d := by
  obtain ⟨x,w,z,y,hx,hw,hz,hy,hs,hr⟩ := h
  exact ⟨x,y,z,w,hx,hy,hz,hw,by simpa only [add_assoc,add_left_comm,add_comm] using hs,
    by simpa only [add_assoc,add_left_comm,add_comm] using hr⟩

/-- Three equal weights and a different fourth weight, in any order. -/
def triple (a b c d : ℚ) : Prop :=
  (a=b ∧ a=c ∧ a≠d) ∨ (a=b ∧ a=d ∧ a≠c) ∨
  (a=c ∧ a=d ∧ a≠b) ∨ (b=c ∧ b=d ∧ b≠a)

theorem pairing_criterion (a b c d : ℚ) :
    ¬triple a b c d ↔ matched a b c d ∨ matched a c b d ∨ matched a d c b := by
  unfold triple matched
  grind

theorem point_of_no_exception (a b c d : ℚ) (h : ¬triple a b c d) : torus a b c d := by
  rcases (pairing_criterion ..).mp h with h | h | h
  · exact matched_witness h
  · exact permute_middle (matched_witness h)
  · exact permute_outer (matched_witness h)

/-- Normalize the product of the two hyperplane coefficients in each column. -/
theorem normalize {a b c d A B C D : ℚ} (ha : a≠0) (hb : b≠0) (hc : c≠0) (hd : d≠0) :
    (∃ p q r s : ℚ, p≠0 ∧ q≠0 ∧ r≠0 ∧ s≠0 ∧
      a*p+b*q+c*r+d*s=0 ∧ A/p+B/q+C/r+D/s=0) ↔ torus (a*A) (b*B) (c*C) (d*D) := by
  have cancel (k v u : ℚ) (hk : k≠0) (hu : u≠0) : (k*v)/(k*u)=v/u := by field_simp
  have undo (k v : ℚ) (hk : k≠0) : k*(v/k)=v := by field_simp
  constructor
  · rintro ⟨p,q,r,s,hp,hq,hr,hs,hlin,hinv⟩
    exact ⟨a*p,b*q,c*r,d*s,mul_ne_zero ha hp,mul_ne_zero hb hq,mul_ne_zero hc hr,
      mul_ne_zero hd hs,hlin,by simpa only [cancel _ _ _ ha hp,cancel _ _ _ hb hq,cancel _ _ _ hc hr,cancel _ _ _ hd hs] using hinv⟩
  · rintro ⟨p,q,r,s,hp,hq,hr,hs,hlin,hinv⟩
    refine ⟨p/a,q/b,r/c,s/d,div_ne_zero hp ha,div_ne_zero hq hb,div_ne_zero hr hc,
      div_ne_zero hs hd,?_,?_⟩
    · simpa only [undo _ _ ha, undo _ _ hb, undo _ _ hc, undo _ _ hd] using hlin
    · simpa [div_div_eq_mul_div,mul_comm] using hinv

end FourReciprocalWeights
