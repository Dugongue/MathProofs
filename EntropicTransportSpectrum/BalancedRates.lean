import Mathlib.Tactic

namespace EntropicSpectrum

/-- Outgoing minimum no larger than the incoming minimum. Applying the
condition to the complementary cut gives the reverse inequality. -/
def CutBalanced {ι : Type*} (w : ι → ι → ℝ) : Prop :=
  ∀ U : Set ι, U.Nonempty → Uᶜ.Nonempty →
    ∃ x ∈ U, ∃ y ∈ Uᶜ, ∀ a ∈ Uᶜ, ∀ b ∈ U, w x y ≤ w a b

theorem balanced_shift_constant {ι : Type*} [Fintype ι] [Nonempty ι]
    (w : ι → ι → ℝ) (h : ι → ℝ)
    (hw : CutBalanced w) (hv : CutBalanced fun i j => w i j + h i - h j) :
    ∀ i j, h i = h j := by
  classical
  obtain ⟨p,_,hp⟩ := Finset.exists_max_image Finset.univ h Finset.univ_nonempty
  have hmax (i : ι) : h i ≤ h p := hp i (Finset.mem_univ i)
  suffices hall : ∀ i, h i = h p by
    intro i j
    rw [hall i, hall j]
  intro i
  by_contra hn
  let U : Set ι := {j | h j = h p}
  have hpU : U.Nonempty := ⟨p,rfl⟩
  have hiU : Uᶜ.Nonempty := ⟨i,hn⟩
  obtain ⟨x,hx,y,hy,hxy⟩ := hv U hpU hiU
  have hcompl : (Uᶜ)ᶜ.Nonempty := by simpa using hpU
  obtain ⟨a,ha,b,hb,hab⟩ := hw Uᶜ hiU hcompl
  have hb' : b ∈ U := by simpa using hb
  have L := hxy a ha b hb'
  have hx' : x ∈ (Uᶜ)ᶜ := by simpa using hx
  have R := hab x hx' y hy
  have Hx : h x = h p := hx
  have Hb : h b = h p := hb'
  have Hy : h y < h p := lt_of_le_of_ne (hmax y) hy
  have Ha : h a < h p := lt_of_le_of_ne (hmax a) ha
  dsimp only at L
  linarith

theorem equal_circulant_gaps (x y s t u : ℝ) (hz : s+t+u = 0) :
    (1+x+y)^2*(s^2+t^2+u^2) -
      ((s+x*t+y*u)^2+(t+x*u+y*s)^2+(u+x*s+y*t)^2) =
    3*(x+y+x*y)*(s^2+t^2+u^2) := by
  have he : u = -(s+t) := by linarith
  rw [he]
  ring

end EntropicSpectrum
