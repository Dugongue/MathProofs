import Mathproof.TensorGeometry.NetworkCover

/-!
# A uniform approximation for arbitrary sums of triangle tensors

For each block let its cost be the smallest of its three cut dimensions.
Suppose each block has some wire of dimension at most D. The sum of
the block costs is an upper bound on arbitrary linear diagonal extraction.
We attain it by coordinate extraction within a factor of
8 exp(4 √(log D)), independent of the number of blocks and of the
other two wire dimensions.

In a block ordered by side length, divide each of the two long edges
into equally sized groups. Copy the group label through those two edges
and run a progression-free triangle construction inside each group.
This extends the use of triangle tensors in OpenAI's *Euclidean geometry
in the asymptotic spectrum of tensors* to very uneven dimensions.
-/

namespace TensorGeometry.Approximation

open TensorGeometry.Cover Real Finset

noncomputable def factor (D : ℕ) : ℝ := exp (-4 * √(log D))

def cost {I : Type} [Fintype I] (a b c : I → ℕ) : ℕ :=
  ∑ i, TensorGeometry.Cover.cheap (a i) (b i) (c i)

section
variable {a b c n p D : ℕ}

lemma grouped (ha : 2*n+1 ≤ a) (hb : p*(2*n+1) ≤ b) (hc : p*(2*n+1) ≤ c) :
    Pack a b c (p*(2*n+1)*rothNumberNat n) := by
  obtain ⟨S,hs,hn,_⟩ := Progressions.optimal.2 n
  let T := Fin p × Fin (2*n+1) × S
  obtain ⟨f⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin (p*(2*n+1)*rothNumberNat n)) ≤ Fintype.card T by
      simp [T,hn,mul_assoc])
  obtain ⟨g⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin p × Fin (2*n+1)) ≤ Fintype.card (Fin b) by simpa)
  obtain ⟨h⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin p × Fin (2*n+1)) ≤ Fintype.card (Fin c) by simpa)
  refine ⟨fun i => (f i).2.1.castLE ha,
    fun i => g ((f i).1, (f i).2.1 + (f i).2.2.val),
    fun i => h ((f i).1, (f i).2.1 + (f i).2.2.val + (f i).2.2.val),?_⟩
  intro i j k hx hy hz
  obtain ⟨hij,hy'⟩ := Prod.mk.inj (g.injective hy)
  obtain ⟨hjk,hz'⟩ := Prod.mk.inj (h.injective hz)
  obtain ⟨hi,hj⟩ := (hs (f i).2 (f j).2 (f k).2).mp
    ⟨hy',hz',Fin.ext (congrArg (@Fin.val a) hx.symm)⟩
  exact ⟨f.injective (Prod.ext hij hi), f.injective (Prod.ext hjk hj)⟩

private def Good (D a b c : ℕ) : Prop :=
  ∃ m, Pack a b c m ∧ factor D * cheap a b c ≤ 8 * (m : ℝ)

private lemma turn (h : Good D b c a) : Good D a b c := by
  obtain ⟨m,hm,hh⟩ := h
  exact ⟨m,hm.rotate.rotate,by simpa only [cheap, min_assoc, min_comm, min_left_comm] using hh⟩

private lemma swap (h : Good D b a c) : Good D a b c := by
  obtain ⟨m,⟨x,y,z,hm⟩,hh⟩ := h
  refine ⟨m,⟨y,x,z,?_⟩,by simpa only [cheap, mul_comm, min_assoc, min_comm, min_left_comm] using hh⟩
  intro i j k hy hx hz
  obtain ⟨rfl,rfl⟩ := hm i k j hx hy hz.symm
  exact ⟨rfl,rfl⟩

private lemma sorted (ha : a ≤ b) (hb : b ≤ c) (hd : a ≤ D) : Good D a b c := by
  have hf : 0 < factor D := exp_pos _
  have hbase : factor D * cheap a b c ≤ factor D * (a*b : ℕ) :=
    mul_le_mul_of_nonneg_left (Nat.cast_le.mpr (min_le_left _ _)) hf.le
  rw [Nat.cast_mul] at hbase
  by_cases hz : a = 0
  · subst a
    exact ⟨0,encode (Nat.zero_le _) (Nat.zero_le _),by simp [cheap]⟩
  by_cases hsmall : a ≤ 2
  · have h1 : factor D ≤ 1 := Real.exp_le_one_iff.mpr
      (mul_nonpos_of_nonpos_of_nonneg (by norm_num) (Real.sqrt_nonneg _))
    refine ⟨b,encode (Nat.le_mul_of_pos_left b (by omega)) hb,hbase.trans ?_⟩
    have hs : (a : ℝ) ≤ 2 := by exact_mod_cast hsmall
    calc
      _ ≤ 1 * (2 * (b : ℝ)) := by gcongr
      _ ≤ _ := by linarith [Nat.cast_nonneg (α := ℝ) b]
  let n := (a-1)/2
  let t := 2*n+1
  let p := b/t
  have ht : t ≤ a := by unfold t n; omega
  have ht0 : 0 < t := by unfold t; omega
  have hn : a ≤ 4*n := by unfold n; omega
  have hn0 : 0 < n := by omega
  have hp : p*t ≤ b := Nat.div_mul_le_self _ _
  have hb' : b ≤ 2*(p*t) := by
    have h1 : 1 ≤ p := (Nat.le_div_iff_mul_le ht0).mpr (by simpa using ht.trans ha)
    have h2 := Nat.mul_le_mul_right t h1
    have h3 : b % t < t := Nat.mod_lt _ ht0
    have h4 : b % t + p*t = b := Nat.mod_add_div' b t
    omega
  have hlog : log n ≤ log D := log_le_log (by positivity)
    (Nat.cast_le.mpr (by unfold n; omega))
  have hr : (n : ℝ) * factor D ≤ rothNumberNat n := by
    refine le_trans (mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg n))
      Behrend.roth_lower_bound
    exact exp_le_exp.mpr (by linarith [sqrt_le_sqrt hlog])
  refine ⟨_,grouped ht hp (hp.trans hb),hbase.trans ?_⟩
  have hu : (a : ℝ) ≤ 4*n := by exact_mod_cast hn
  have hv : (b : ℝ) ≤ 2*((p : ℝ)*t) := by exact_mod_cast hb'
  calc
    _ ≤ factor D * ((4*n) * (2*((p : ℝ)*t))) := by gcongr
    _ = 8 * ((p : ℝ)*t) * (n * factor D) := by ring
    _ ≤ 8 * ((p : ℝ)*t) * rothNumberNat n :=
      mul_le_mul_of_nonneg_left hr (by positivity)
    _ = _ := by simp only [Nat.cast_mul, mul_assoc, t]

private lemma allSides (hd : min a (min b c) ≤ D) : Good D a b c := by
  rcases le_total a b with h|h
  · rcases le_total b c with k|k
    · exact sorted h k (by omega)
    · rcases le_total a c with l|l
      · exact swap (turn (sorted l k (by omega)))
      · exact turn (turn (sorted l h (by omega)))
  · rcases le_total a c with k|k
    · exact swap (sorted h k (by omega))
    · rcases le_total b c with l|l
      · exact turn (sorted l k (by omega))
      · exact turn (swap (sorted l h (by omega)))

end

theorem optimal {I : Type} [Fintype I] [DecidableEq I] (K : Type) [Field K]
    (a b c : I → ℕ) (D : ℕ) (hd : ∀ i, min (a i) (min (b i) (c i)) ≤ D) :
    (∀ (U : Type) [Fintype U] [DecidableEq U],
      TensorGeometry.Blocks.Extract K a b c U → Fintype.card U ≤ cost a b c) ∧
    ∃ m : I → ℕ, (∀ i, TensorGeometry.Cover.Pack (a i) (b i) (c i) (m i)) ∧
      TensorGeometry.Blocks.Extract K a b c (TensorGeometry.Cover.Labels m) ∧
      factor D * cost a b c ≤ 8 * (Fintype.card (TensorGeometry.Cover.Labels m) : ℝ) := by
  refine ⟨fun _ _ _ h => Cover.upper h,?_⟩
  choose m hp hm using fun i => allSides (hd i)
  refine ⟨m,hp,Cover.linear hp,?_⟩
  rw [cost, Nat.cast_sum, Finset.mul_sum, Fintype.card_sigma, Nat.cast_sum, Finset.mul_sum]
  exact Finset.sum_le_sum fun i _ => by simpa using hm i

end TensorGeometry.Approximation
