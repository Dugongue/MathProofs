import Mathlib.LinearAlgebra.Matrix.Trace

/-! # Correction of errors in projector side data

The packet identities and erasure criterion are from MUBProjectorRecovery.
-/

namespace MUBPairCover

variable {R I K : Type*} [Fintype R] [DecidableEq R] [Fintype I] [DecidableEq I]
    [Nonempty I] [CommRing K] [Nontrivial K]

variable (P : R → I → Matrix I I K)

/-- Each basis contributes its weighted sum of projectors. -/
def packet (x : R → I → K) : Matrix I I K :=
  ∑ r, ∑ i, x r i • P r i

variable (res : ∀ r, ∑ i, P r i = 1)
    (cross : R → R → I → K)
    (gram : ∀ r s i j, Matrix.trace (P r i * P s j) =
      if r = s then (if i = j then 1 else 0) else cross r s j)

omit [Nonempty I] [Nontrivial K] in
include gram in
/-- Subtracting two readings from a single basis cancels every other basis. -/
theorem readDifference (x : R → I → K) (r : R) (i k : I) :
    Matrix.trace (P r i * packet P x) - Matrix.trace (P r k * packet P x) =
      x r i - x r k := by
  simp only [packet, Matrix.mul_sum, Matrix.mul_smul, Matrix.trace_sum,
    Matrix.trace_smul, smul_eq_mul, gram]
  rw [← Finset.sum_sub_distrib, Finset.sum_eq_single r]
  · simp
  · intro s _ hs
    simp [Ne.symm hs]
  · simp

omit [Nonempty I] [Nontrivial K] [DecidableEq R] in
include res in
theorem constantPacket (c : R → K) :
    packet P (fun r _ => c r) = (∑ r, c r) • (1 : Matrix I I K) := by
  simp only [packet, ← Finset.smul_sum, res]
  ext i j
  simp [Matrix.sum_apply, Finset.sum_mul]

omit [Nontrivial K] in
include res gram in
/-- All invisible messages are constant within each basis and sum to zero
across bases. In particular the kernel description uses no division. -/
theorem kernel (x : R → I → K) :
    packet P x = 0 ↔ ∃ c : R → K, (∑ r, c r) = 0 ∧ ∀ r i, x r i = c r := by
  constructor
  · intro hx
    obtain ⟨k⟩ := ‹Nonempty I›
    have hc (r : R) (i : I) : x r i = x r k := by
      apply sub_eq_zero.mp
      rw [← readDifference P cross gram x r i k, hx]
      simp
    refine ⟨fun r => x r k, ?_, hc⟩
    have h := constantPacket P res (fun r => x r k)
    rw [← show x = (fun r _ => x r k) from funext fun r => funext (hc r), hx] at h
    simpa using congrArg (fun A : Matrix I I K => A k k) h.symm
  · rintro ⟨c, hc, he⟩
    rw [show x = (fun r _ => c r) from funext fun r => funext (he r),
      constantPacket P res, hc, zero_smul]

/-- The receiver knows exactly the entries selected by S. -/
def Recovers (S : R → I → Prop) : Prop :=
  ∀ x y : R → I → K, packet P x = packet P y →
    (∀ r i, S r i → x r i = y r i) → x = y

include res gram in
/-- Exact criterion for an arbitrary pattern of known entries.
At most one basis may lack a known coordinate. -/
theorem recovers_iff (S : R → I → Prop) :
    Recovers P S ↔ ∀ r s, (∀ i, ¬ S r i) → (∀ i, ¬ S s i) → r = s := by
  constructor
  · intro recover r s hr hs
    by_contra hne
    let c : R → K := fun t => (if t = r then 1 else 0) - (if t = s then 1 else 0)
    have hc : (∑ t, c t) = 0 := by simp [c, Finset.sum_sub_distrib]
    have eq : packet P (fun t _ => c t) = packet P (fun _ _ => 0) := by
      rw [constantPacket P res c, hc, zero_smul]
      simp [packet]
    have same := recover _ _ eq (by
      intro t i hi
      have tr : t ≠ r := fun h => hr i (h ▸ hi)
      have ts : t ≠ s := fun h => hs i (h ▸ hi)
      simp [c, tr, ts])
    obtain ⟨i⟩ := ‹Nonempty I›
    have bad := congrFun (congrFun same r) i
    simp [c, hne] at bad
  · intro unique x y he known
    have hz : packet P (fun r i => x r i - y r i) = 0 := by
      simp only [packet, sub_smul, Finset.sum_sub_distrib]
      exact sub_eq_zero.mpr he
    obtain ⟨c, hc, hxy⟩ := (kernel P res cross gram _).mp hz
    have empty (r : R) (h : c r ≠ 0) (i : I) (hi : S r i) : False :=
      h ((hxy r i).symm.trans (sub_eq_zero.mpr (known r i hi)))
    funext r i
    apply sub_eq_zero.mp
    rw [hxy]
    by_contra hn
    rw [Finset.sum_eq_single r] at hc
    · exact hn hc
    · intro s _ hs
      by_contra h
      exact hs (unique s r (empty s h) (empty r hn))
    · simp

def Corrects (S : Finset (R × I)) (A : Finset (R × I) → Prop) : Prop :=
  ∀ x y z : R → I → K, packet P x = packet P y →
    ∀ U V, A U → A V →
    (∀ r i, (r,i) ∈ S → (r,i) ∉ U → x r i = z r i) →
    (∀ r i, (r,i) ∈ S → (r,i) ∉ V → y r i = z r i) → x = y

def rows (S : Finset (R × I)) (r s : R) :=
  S.filter fun p => p.1 = r ∨ p.1 = s

include res gram in
theorem corrects_iff (S : Finset (R × I)) (A : Finset (R × I) → Prop) :
    Corrects P S A ↔ ∀ U V, A U → A V → ∀ r s, rows S r s ⊆ U ∪ V → r = s := by
  classical
  constructor
  · intro h U V hu hv r s sub
    have recov : Recovers P (fun a i => (a,i) ∈ S ∧ (a,i) ∉ U ∪ V) := by
      intro x y he hk
      apply h x y (fun a i => if (a,i) ∈ U then y a i else x a i) he U V hu hv
      · intro a i _ hn
        simp [hn]
      · intro a i hi hn
        split
        · rfl
        · rename_i ha
          exact (hk a i ⟨hi, by simp [ha, hn]⟩).symm
    apply (recovers_iff P res cross gram _).mp recov r s
    · exact fun i hi => hi.2 (sub (Finset.mem_filter.mpr ⟨hi.1, Or.inl rfl⟩))
    · exact fun i hi => hi.2 (sub (Finset.mem_filter.mpr ⟨hi.1, Or.inr rfl⟩))
  · intro h x y z he U V hu hv hx hy
    apply (recovers_iff P res cross gram (fun a i => (a,i) ∈ S ∧ (a,i) ∉ U ∪ V)).mpr _ x y he
    · intro a i hi
      exact (hx a i hi.1 (fun u => hi.2 (Finset.mem_union_left _ u))).trans
        (hy a i hi.1 (fun v => hi.2 (Finset.mem_union_right _ v))).symm
    · intro r s hr hs
      apply h U V hu hv r s
      rintro ⟨a,i⟩ hp
      obtain ⟨hi, ha⟩ := Finset.mem_filter.mp hp
      change a = r ∨ a = s at ha
      by_contra hn
      rcases ha with rfl | rfl
      · exact hr i ⟨hi, hn⟩
      · exact hs i ⟨hi, hn⟩

include res gram in
theorem corrects_t_iff (S : Finset (R × I)) (t : ℕ) :
    Corrects P S (fun U => U.card ≤ t) ↔ ∀ r s, r ≠ s → 2*t < (rows S r s).card := by
  classical
  rw [corrects_iff P res cross gram]
  constructor
  · intro h r s hrs
    by_contra! hn
    obtain ⟨U, hu, hc⟩ := Finset.exists_subset_card_eq (min_le_right t (rows S r s).card)
    apply hrs (h U (rows S r s \ U) (by omega) (by rw [Finset.card_sdiff_of_subset hu]; omega) r s ?_)
    intro p hp
    by_cases hU : p ∈ U
    · exact Finset.mem_union_left _ hU
    · exact Finset.mem_union_right _ (Finset.mem_sdiff.mpr ⟨hp,hU⟩)
  · intro h U V hu hv r s sub
    by_contra hrs
    have := (Finset.card_le_card sub).trans (Finset.card_union_le U V)
    have := h r s hrs
    omega

#print axioms corrects_iff
#print axioms corrects_t_iff
end MUBPairCover
