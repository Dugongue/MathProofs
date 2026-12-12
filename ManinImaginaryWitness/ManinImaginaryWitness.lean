import Mathproof.ManinImaginaryPell
import Mathproof.ManinKPAnalytic
import Mathlib.NumberTheory.PellMatiyasevic
import Mathlib.Data.Fintype.Pigeonhole

/-!
# Positive witnesses for the two-Pell integer test

A collision of residues along the powers of 2 + √3 supplies a nontrivial
Pell solution whose real coordinate is one modulo a prescribed modulus.
Raising this solution to the input index gives the congruence witness.
-/

namespace ManinKP.ImaginaryOrder

theorem pell_base (N : ℕ) [NeZero N] :
    ∃ a b : ℤ, a*a - 3*b*b = 1 ∧ b ≠ 0 ∧ (N : ℤ) ∣ a-1 := by
  have h2 : 1 < (2 : ℕ) := by decide
  let X := Pell.xz h2
  let Y := Pell.yz h2
  have eqn (k : ℕ) : X k * X k - 3*Y k*Y k = 1 := by
    have h := Pell.pell_eqz h2 k
    rw [Pell.dz_val] at h
    norm_num [Pell.az] at h
    exact h
  let f (k : ℕ) : ZMod N × ZMod N := (X k,Y k)
  obtain ⟨m,n,hlt,hf⟩ : ∃ m n, n < m ∧ f m = f n := by
    obtain ⟨i,j,hij,e⟩ := Finite.exists_ne_map_eq_of_infinite f
    rcases lt_or_gt_of_ne hij with h | h
    · exact ⟨j,i,h,e.symm⟩
    · exact ⟨i,j,h,e⟩
  have hx : (X m : ZMod N) = X n := congrArg Prod.fst hf
  have hy : (Y m : ZMod N) = Y n := congrArg Prod.snd hf
  have hsub : X (m-n) = X m * X n - 3 * Y m * Y n := by
    have h := Pell.xz_sub h2 hlt.le
    rw [Pell.dz_val] at h
    norm_num [Pell.az] at h
    exact h
  refine ⟨X (m-n), Y (m-n), eqn _, ?_, ?_⟩
  · have hpos : 0 < Pell.yn h2 (m-n) :=
      lt_of_lt_of_le (Nat.sub_pos_of_lt hlt) (Pell.yn_ge_n h2 _)
    change (Pell.yn h2 (m-n) : ℤ) ≠ 0
    exact_mod_cast hpos.ne'
  · apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ N).mp
    rw [hsub]
    push_cast
    rw [hx,hy]
    apply sub_eq_zero.mpr
    simpa using congrArg (fun z : ℤ => (z : ZMod N)) (eqn n)

theorem pell_index {a b : ℤ} (hab : a*a - 3*b*b = 1) (n : ℕ) :
    ∃ x y t : ℤ, x*x - 3*y*y = 1 ∧ y = b*((n : ℤ)+(a-1)*t) ∧ a-1 ∣ x-1 := by
  induction n with
  | zero => exact ⟨1,0,0,by norm_num,by simp,by simp⟩
  | succ n ih =>
    obtain ⟨x,y,t,hxy,hy,u,hu⟩ := ih
    refine ⟨a*x+3*b*y, b*x+a*y, u+n+a*t, ?_, ?_, ?_⟩
    · linear_combination (a*a-3*b*b)*hxy + hab
    · rw [hy, Nat.cast_succ]
      linear_combination b*hu
    · refine ⟨1+a*u+(a+1)*((n : ℤ)+(a-1)*t), ?_⟩
      rw [hy]
      linear_combination a*hu - ((n : ℤ)+(a-1)*t)*hab

theorem test_nat {R : Type*} [CommRing R] (n : ℕ) : Test (n : R) := by
  letI : NeZero (2*(n+1)) := ⟨by omega⟩
  obtain ⟨a,b,hab,hb,w,hw⟩ := pell_base (2*(n+1))
  obtain ⟨x,y,t,hxy,hy,_⟩ := pell_index hab n
  obtain ⟨r,s,hg⟩ := (ManinKP.ne_zero_iff_guard b).mp hb
  refine ⟨a,b,x,y,r,s,t,w,?_,?_,?_,?_,?_⟩
  · simpa using congrArg (fun z : ℤ => (z : R)) hab
  · simpa using congrArg (fun z : ℤ => (z : R)) hxy
  · simpa using congrArg (fun z : ℤ => (z : R)) hg
  · simpa using congrArg (fun z : ℤ => (z : R)) hy
  · simpa using congrArg (fun z : ℤ => (z : R)) hw

end ManinKP.ImaginaryOrder
