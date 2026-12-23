import Mathproof.FortnowGrochow.Basic
import Mathproof.FortnowGrochow.Encodings
import Mathproof.FortnowGrochow.SATCore
import Mathproof.FortnowGrochow.FixedSATDefs
import Mathproof.FortnowGrochow.LogSpaceAC0

/-!
# DLOGTIME-Uniform `AC^0` Circuit Family for `f_SAT`

Constructs a concrete `DLOGTIMEUniformAC0Family` of constant depth (`D = 12`),
polynomial size, with concrete bit-costed `DLogTimeMachine` uniformity witnesses
for all 8 Direct Connection Language queries computing `f_SAT : Bits → Bits`,
and proves `f_SAT_in_DLOGTIMEUniformAC0 : InDLOGTIMEUniformAC0 f_SAT`.
-/

namespace Mathproof.FortnowGrochow

/-! ## Section 1: Bit-Packing Parameters and Arithmetic Bounds -/

/-- Field bit-width `W(N) = ⌊log₂(N + 1)⌋ + 5`. -/
def satW (N : ℕ) : ℕ := Nat.log2 (N + 1) + 5

/-- Carry bit-width bound `L(W) = ⌊log₂ W⌋ + 1`. -/
def satL (W : ℕ) : ℕ := Nat.log2 W + 1

/-- Power-of-two carry slot shift `shM(W) = ⌊log₂(L(W))⌋ + 1`. -/
def satShM (W : ℕ) : ℕ := Nat.log2 (satL W) + 1

/-- Carry slot bit-width `M(W) = 2 ^ shM(W)`. -/
def satM (W : ℕ) : ℕ := 1 <<< satShM W

/-- Block size shift `shB(W) = (L(W) + 2) / 2`. -/
def satShB (W : ℕ) : ℕ := (satL W + 2) / 2

/-- Block size `B(W) = 2 ^ shB(W)`. -/
def satB (W : ℕ) : ℕ := 1 <<< satShB W

/-- Field stride `2 ^ W`. -/
def satStride (W : ℕ) : ℕ := 1 <<< W

/-- Number of gate tags in `satCircuit`. -/
def satNumTags : ℕ := 26

/-- Payload bit-width `14 * W`. -/
def satPayBits (W : ℕ) : ℕ := 14 * W

/-- Pack `(tag, pay)` into a single gate index `tag * 2^(14*W) + pay`. -/
def mkGate (W tag pay : ℕ) : ℕ := (tag <<< satPayBits W) + pay

/-- Extract the gate tag `g >>> (14 * W)`. -/
def gateTag (W g : ℕ) : ℕ := g >>> satPayBits W

/-- Extract the gate payload `g &&& ((1 <<< (14 * W)) - 1)`. -/
def gatePay (W g : ℕ) : ℕ := g &&& ((1 <<< satPayBits W) - 1)

/-- Extract the `idx`-th `W`-bit field from a payload. -/
def getField (W pay idx : ℕ) : ℕ := (pay >>> (idx * W)) &&& ((1 <<< W) - 1)

/-- Extract carry `j` (masked to `L` bits) from a packed carry word. -/
def extractCarry (W carries j : ℕ) : ℕ :=
  (carries >>> (j <<< satShM W)) &&& ((1 <<< satL W) - 1)

theorem satW_ge_five (N : ℕ) : 5 ≤ satW N := by
  unfold satW; omega

theorem satW_le_clog (N : ℕ) : satW N ≤ Nat.clog 2 (N + 2) + 5 := by
  unfold satW
  have h1 : Nat.log2 (N + 1) ≤ Nat.clog 2 (N + 2) := by
    rw [Nat.log2_eq_log_two]
    exact (Nat.log_le_clog 2 (N + 1)).trans (Nat.clog_mono_right 2 (by omega))
  omega

theorem two_pow_log2_le_self {n : ℕ} (hn : 1 ≤ n) : 2 ^ Nat.log2 n ≤ n := by
  rw [Nat.log2_eq_log_two]
  exact Nat.pow_log_le_self 2 (by omega)

theorem self_lt_two_pow_log2_succ (n : ℕ) : n < 2 ^ (Nat.log2 n + 1) := by
  rw [Nat.log2_eq_log_two]
  exact Nat.lt_pow_succ_log_self (by decide : 1 < 2) n

theorem two_pow_satW_gt (N : ℕ) : 16 * (N + 1) < 2 ^ satW N := by
  unfold satW
  have h := self_lt_two_pow_log2_succ (N + 1)
  have hpow : 2 ^ (Nat.log2 (N + 1) + 5) = 16 * 2 ^ (Nat.log2 (N + 1) + 1) := by
    rw [show Nat.log2 (N + 1) + 5 = (Nat.log2 (N + 1) + 1) + 4 by omega, pow_add]
    ring
  omega

theorem two_pow_satW_le (N : ℕ) : 2 ^ satW N ≤ 32 * (N + 1) := by
  unfold satW
  have h := two_pow_log2_le_self (show 1 ≤ N + 1 by omega)
  have hpow : 2 ^ (Nat.log2 (N + 1) + 5) = 32 * 2 ^ Nat.log2 (N + 1) := by
    rw [pow_add]; ring
  omega

theorem satW_lt_two_pow (W : ℕ) : W < 2 ^ W := Nat.lt_two_pow_self

theorem satL_spec (W : ℕ) : W < 2 ^ satL W :=
  self_lt_two_pow_log2_succ W

theorem two_pow_satL_le {W : ℕ} (hW : 1 ≤ W) : 2 ^ satL W ≤ 2 * W := by
  unfold satL
  rw [pow_succ']
  have h := two_pow_log2_le_self hW
  omega

theorem two_pow_satL_lt_two_pow {W : ℕ} (hW : 5 ≤ W) : 2 ^ satL W < 2 ^ W := by
  have h1 := two_pow_satL_le (by omega : 1 ≤ W)
  have h2 : ∀ k, 5 ≤ k → 2 * k < 2 ^ k := by
    intro k hk
    induction k with
    | zero => omega
    | succ k ih =>
      by_cases hk5 : k = 4
      · subst hk5; decide
      · have := ih (by omega)
        rw [pow_succ']
        omega
  exact lt_of_le_of_lt h1 (h2 W hW)

theorem satB_eq_pow (W : ℕ) : satB W = 2 ^ satShB W := by
  simp [satB, Nat.shiftLeft_eq]

theorem satM_eq_pow (W : ℕ) : satM W = 2 ^ satShM W := by
  simp [satM, Nat.shiftLeft_eq]

theorem satStride_eq_pow (W : ℕ) : satStride W = 2 ^ W := by
  simp [satStride, Nat.shiftLeft_eq]

theorem satB_sq_gt_two_W (W : ℕ) : 2 * W < satB W * satB W := by
  rw [satB_eq_pow, ← pow_add]
  have h1 : satL W + 1 ≤ satShB W + satShB W := by
    unfold satShB; omega
  have h2 : 2 ^ (satL W + 1) ≤ 2 ^ (satShB W + satShB W) :=
    Nat.pow_le_pow_right (by decide) h1
  have h3 : 2 * W < 2 ^ (satL W + 1) := by
    rw [pow_succ']
    have := satL_spec W
    omega
  omega

theorem satB_sq_lt_two_pow {W : ℕ} (hW : 5 ≤ W) : satB W * satB W < 2 ^ W := by
  rw [satB_eq_pow, ← pow_add]
  have h1 : satShB W + satShB W ≤ satL W + 2 := by
    unfold satShB; omega
  have h2 : 2 ^ (satShB W + satShB W) ≤ 2 ^ (satL W + 2) :=
    Nat.pow_le_pow_right (by decide) h1
  have h3 : 2 ^ (satL W + 2) = 4 * 2 ^ satL W := by rw [pow_add]; ring
  have h4 := two_pow_satL_le (by omega : 1 ≤ W)
  by_cases h5' : W = 5
  · subst h5'; decide
  · by_cases h6' : W = 6
    · subst h6'; decide
    · have h7 : ∀ k, 7 ≤ k → 8 * k < 2 ^ k := by
        intro k hk
        induction k with
        | zero => omega
        | succ k ih =>
          by_cases hk7 : k = 6
          · subst hk7; decide
          · have := ih (by omega)
            rw [pow_succ']
            omega
      have := h7 W (by omega)
      omega

theorem satL_lt_satM (W : ℕ) : satL W < satM W := by
  rw [satM_eq_pow]
  exact self_lt_two_pow_log2_succ (satL W)

theorem satM_le_two_satL (W : ℕ) : satM W ≤ 2 * satL W := by
  rw [satM_eq_pow]
  unfold satShM
  rw [pow_succ']
  have hpos : 1 ≤ satL W := by unfold satL; omega
  have h := two_pow_log2_le_self hpos
  omega

theorem satCarryBits_le {W : ℕ} (hW : 5 ≤ W) : (satB W + 1) * satM W ≤ 10 * W := by
  have hM := satM_le_two_satL W
  have hL_le : (satB W + 1) * satL W ≤ 5 * W := by
    rw [satB_eq_pow]
    set L := satL W
    have hWge : 2 ^ (L - 1) ≤ W := by
      have : L - 1 = Nat.log2 W := by unfold L satL; omega
      rw [this]
      exact two_pow_log2_le_self (by omega)
    have hLge : 3 ≤ L := by
      unfold L satL
      have : 2 ≤ Nat.log2 W := by
        have h4 : 4 ≤ W := by omega
        have := log2_le_of_le h4
        have : Nat.log2 4 = 2 := by decide
        omega
      omega
    have hsh : satShB W = (L + 2) / 2 := rfl
    rw [hsh]
    -- Prove `(2^((L+2)/2) + 1) * L ≤ 5 * 2^(L-1)` for all `L ≥ 3` by strong induction
    have hkey : ∀ l, 3 ≤ l → (2 ^ ((l + 2) / 2) + 1) * l ≤ 5 * 2 ^ (l - 1) := by
      intro l
      induction l using Nat.strongRecOn with
      | ind l ih =>
        intro hl
        match l with
        | 3 => decide
        | 4 => decide
        | l' + 5 =>
          have hih := ih (l' + 3) (by omega) (by omega)
          have hpow1 : 2 ^ ((l' + 5 + 2) / 2) = 2 * 2 ^ ((l' + 3 + 2) / 2) := by
            rw [show (l' + 5 + 2) / 2 = (l' + 3 + 2) / 2 + 1 by omega, pow_succ']
          have hpow2 : 2 ^ (l' + 5 - 1) = 4 * 2 ^ (l' + 3 - 1) := by
            rw [show l' + 5 - 1 = (l' + 3 - 1) + 2 by omega, pow_add]; ring
          rw [hpow1, hpow2]
          have hm1 : 2 * 2 ^ ((l' + 3 + 2) / 2) + 1 ≤ 2 * (2 ^ ((l' + 3 + 2) / 2) + 1) := by omega
          have hm2 : l' + 5 ≤ 2 * (l' + 3) := by omega
          calc (2 * 2 ^ ((l' + 3 + 2) / 2) + 1) * (l' + 5)
              ≤ (2 * (2 ^ ((l' + 3 + 2) / 2) + 1)) * (2 * (l' + 3)) := Nat.mul_le_mul hm1 hm2
            _ = 4 * ((2 ^ ((l' + 3 + 2) / 2) + 1) * (l' + 3)) := by ring
            _ ≤ 4 * (5 * 2 ^ (l' + 3 - 1)) := Nat.mul_le_mul_left 4 hih
            _ = 5 * (4 * 2 ^ (l' + 3 - 1)) := by ring
    have := hkey L hLge
    nlinarith
  nlinarith

theorem and_pow_two_sub_one (x k : ℕ) : x &&& ((1 <<< k) - 1) = x % 2 ^ k := by
  rw [Nat.shiftLeft_eq, one_mul, Nat.and_two_pow_sub_one_eq_mod]

theorem gateTag_mkGate {W tag pay : ℕ} (hpay : pay < 2 ^ satPayBits W) :
    gateTag W (mkGate W tag pay) = tag := by
  unfold gateTag mkGate
  rw [Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, Nat.mul_comm,
    Nat.mul_add_div (Nat.two_pow_pos _), Nat.div_eq_of_lt hpay, Nat.add_zero]

theorem gatePay_mkGate {W tag pay : ℕ} (hpay : pay < 2 ^ satPayBits W) :
    gatePay W (mkGate W tag pay) = pay := by
  unfold gatePay mkGate
  rw [and_pow_two_sub_one, Nat.shiftLeft_eq, Nat.mul_comm, Nat.mul_add_mod,
    Nat.mod_eq_of_lt hpay]

theorem mkGate_lt_size {W tag pay : ℕ} (htag : tag < satNumTags)
    (hpay : pay < 2 ^ satPayBits W) :
    mkGate W tag pay < satNumTags * 2 ^ satPayBits W := by
  unfold mkGate
  rw [Nat.shiftLeft_eq]
  have hle : tag + 1 ≤ satNumTags := htag
  have h1 : (tag + 1) * 2 ^ satPayBits W ≤ satNumTags * 2 ^ satPayBits W :=
    Nat.mul_le_mul_right _ hle
  rw [Nat.add_mul, one_mul] at h1
  omega

theorem mkGate_reconstruct (W g : ℕ) :
    mkGate W (gateTag W g) (gatePay W g) = g := by
  unfold mkGate gateTag gatePay
  rw [and_pow_two_sub_one, Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, Nat.mul_comm]
  exact Nat.div_add_mod g (2 ^ satPayBits W)

theorem gatePay_lt (W g : ℕ) : gatePay W g < 2 ^ satPayBits W := by
  unfold gatePay
  rw [and_pow_two_sub_one]
  exact Nat.mod_lt g (Nat.two_pow_pos _)

theorem gateTag_lt {W g : ℕ} (hg : g < satNumTags * 2 ^ satPayBits W) :
    gateTag W g < satNumTags := by
  unfold gateTag
  rw [Nat.shiftRight_eq_div_pow]
  exact Nat.div_lt_of_lt_mul (by rw [Nat.mul_comm]; exact hg)

theorem getField_lt (W pay idx : ℕ) : getField W pay idx < 2 ^ W := by
  unfold getField
  rw [and_pow_two_sub_one]
  exact Nat.mod_lt _ (Nat.two_pow_pos _)

theorem extractCarry_lt (W carries j : ℕ) : extractCarry W carries j < 2 ^ satL W := by
  unfold extractCarry
  rw [and_pow_two_sub_one]
  exact Nat.mod_lt _ (Nat.two_pow_pos _)

/-! ## Section 2: Exact Multiplication via Column Sums and Block Carries -/

/-- Reverse the lowest `len` bits of `x`. -/
def bitRevAux : ℕ → ℕ → ℕ → ℕ
  | 0, _, acc => acc
  | len + 1, x, acc => bitRevAux len (x / 2) (2 * acc + x % 2)

/-- Reverse the lowest `len` bits of `x`. -/
def bitRev (len x : ℕ) : ℕ := bitRevAux len x 0

/-- Popcount (number of `1` bits) of a natural number. -/
def popcount : ℕ → ℕ
  | 0 => 0
  | n + 1 => (n + 1) % 2 + popcount ((n + 1) / 2)
termination_by n => n

/-- Column sum `S_k(a, b) = ∑_{i+j=k} a_i b_j` for `a, b < 2^W` and `k < B^2`. -/
def colSum (W a b k : ℕ) : ℕ :=
  if k < 2 * W then popcount (a &&& bitRev (k + 1) b) else 0

theorem bitRevAux_testBit (len x acc i : ℕ) :
    (bitRevAux len x acc).testBit i =
      if i < len then x.testBit (len - 1 - i)
      else acc.testBit (i - len) := by
  induction len generalizing x acc i with
  | zero => simp [bitRevAux]
  | succ len ih =>
    simp only [bitRevAux, ih]
    by_cases hi : i < len
    · have hi' : i < len + 1 := by omega
      simp only [hi, hi', ↓reduceIte]
      rw [Nat.testBit_div_two]
      congr 1; omega
    · by_cases heq : i = len
      · subst heq
        simp only [lt_irrefl, Nat.lt_succ_self, ↓reduceIte, Nat.sub_self]
        rw [show i + 1 - 1 - i = 0 by omega, Nat.testBit_zero, Nat.testBit_zero]
        rcases Nat.mod_two_eq_zero_or_one x with h | h <;> simp [h]
      · have hgt : ¬ (i < len + 1) := by omega
        simp only [hi, hgt, ↓reduceIte]
        have hpos : i - len = (i - (len + 1)) + 1 := by omega
        rw [hpos, Nat.testBit_succ]
        have hdiv : (2 * acc + x % 2) / 2 = acc := by omega
        rw [hdiv]

theorem bitRev_testBit (len x i : ℕ) :
    (bitRev len x).testBit i = (decide (i < len) && x.testBit (len - 1 - i)) := by
  unfold bitRev
  rw [bitRevAux_testBit]
  by_cases hi : i < len <;> simp [hi]

theorem popcount_zero : popcount 0 = 0 := by
  rw [popcount]

theorem popcount_eq (n : ℕ) : popcount n = n % 2 + popcount (n / 2) := by
  cases n with
  | zero => simp [popcount_zero]
  | succ n => rw [popcount]

theorem popcount_eq_sum (n K : ℕ) (hK : n < 2 ^ K) :
    popcount n = ∑ i ∈ Finset.range K, if n.testBit i then 1 else 0 := by
  induction K generalizing n with
  | zero =>
    have hn : n = 0 := by simp at hK; exact hK
    subst hn; simp [popcount_zero]
  | succ K ih =>
    rw [popcount_eq, Finset.sum_range_succ']
    have hdiv : n / 2 < 2 ^ K := by
      rw [pow_succ'] at hK; omega
    rw [ih (n / 2) hdiv]
    have h0 : (if n.testBit 0 then 1 else 0) = n % 2 := by
      rw [Nat.testBit_zero]
      rcases Nat.mod_two_eq_zero_or_one n with h | h <;> simp [h]
    rw [h0, Nat.add_comm]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    rw [Nat.testBit_succ]

theorem popcount_le_of_lt_pow {n K : ℕ} (hK : n < 2 ^ K) : popcount n ≤ K := by
  rw [popcount_eq_sum n K hK]
  calc ∑ i ∈ Finset.range K, (if n.testBit i then 1 else 0)
      ≤ ∑ _i ∈ Finset.range K, 1 := Finset.sum_le_sum fun i _ => by split_ifs <;> omega
    _ = K := by simp

theorem colSum_le_W {W a b k : ℕ} (ha : a < 2 ^ W) : colSum W a b k ≤ W := by
  unfold colSum
  split_ifs
  · apply popcount_le_of_lt_pow
    exact lt_of_le_of_lt Nat.and_le_left ha
  · exact Nat.zero_le W

theorem colSum_eq_sum {W a b k : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) :
    colSum W a b k =
      ∑ i ∈ Finset.range W, ∑ j ∈ Finset.range W,
        if i + j = k ∧ a.testBit i ∧ b.testBit j then 1 else 0 := by
  unfold colSum
  by_cases hk : k < 2 * W
  · simp only [hk, ↓reduceIte]
    have hlt : (a &&& bitRev (k + 1) b) < 2 ^ W := lt_of_le_of_lt Nat.and_le_left ha
    rw [popcount_eq_sum _ W hlt]
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    rw [Nat.testBit_and, bitRev_testBit]
    by_cases hik : i ≤ k
    · have hilt : i < k + 1 := by omega
      have hsub : k + 1 - 1 - i = k - i := by omega
      simp only [hilt, decide_true, Bool.true_and, hsub]
      by_cases hki : k - i < W
      · rw [Finset.sum_eq_single (k - i)]
        · have heq : i + (k - i) = k := by omega
          simp [heq]
        · intro j _ hne
          have : i + j ≠ k := by omega
          simp [this]
        · intro hmem; exact absurd (Finset.mem_range.mpr hki) hmem
      · have hbf : b.testBit (k - i) = false :=
          Nat.testBit_eq_false_of_lt (lt_of_lt_of_le hb (Nat.pow_le_pow_right (by decide) (by omega)))
        simp only [hbf, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
        symm
        apply Finset.sum_eq_zero
        intro j hj
        rw [Finset.mem_range] at hj
        have : i + j ≠ k := by omega
        simp [this]
    · have hilt : ¬ (i < k + 1) := by omega
      simp only [hilt, decide_false, Bool.false_and, Bool.and_false, Bool.false_eq_true, ↓reduceIte]
      symm
      apply Finset.sum_eq_zero
      intro j _
      have : i + j ≠ k := by omega
      simp [this]
  · simp only [hk, ↓reduceIte]
    symm
    apply Finset.sum_eq_zero
    intro i hi
    apply Finset.sum_eq_zero
    intro j hj
    rw [Finset.mem_range] at hi hj
    have : i + j ≠ k := by omega
    simp [this]

theorem sum_testBit_two_pow {n K : ℕ} (hK : n < 2 ^ K) :
    ∑ i ∈ Finset.range K, (if n.testBit i then 1 else 0) * 2 ^ i = n := by
  induction K generalizing n with
  | zero =>
    have hn : n = 0 := by simp at hK; exact hK
    subst hn; simp
  | succ K ih =>
    rw [Finset.sum_range_succ']
    have hdiv : n / 2 < 2 ^ K := by rw [pow_succ'] at hK; omega
    have h0 : (if n.testBit 0 then 1 else 0) * 2 ^ 0 = n % 2 := by
      rw [Nat.testBit_zero, pow_zero, mul_one]
      rcases Nat.mod_two_eq_zero_or_one n with h | h <;> simp [h]
    rw [h0]
    have hsum : ∑ i ∈ Finset.range K, (if n.testBit (i + 1) then 1 else 0) * 2 ^ (i + 1) =
        2 * ∑ i ∈ Finset.range K, (if (n / 2).testBit i then 1 else 0) * 2 ^ i := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [Nat.testBit_succ, pow_succ']
      ring
    rw [hsum, ih hdiv]
    omega

theorem sum_colSum_two_pow {W a b K : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hK : 2 * W ≤ K) :
    ∑ k ∈ Finset.range K, colSum W a b k * 2 ^ k = a * b := by
  have h1 : ∑ k ∈ Finset.range K, colSum W a b k * 2 ^ k =
      ∑ k ∈ Finset.range K, ∑ i ∈ Finset.range W, ∑ j ∈ Finset.range W,
        (if i + j = k ∧ a.testBit i ∧ b.testBit j then 1 else 0) * 2 ^ k := by
    apply Finset.sum_congr rfl
    intro k _
    rw [colSum_eq_sum ha hb, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [Finset.sum_mul]
  rw [h1]
  rw [Finset.sum_comm]
  have h2 : ∑ i ∈ Finset.range W, ∑ k ∈ Finset.range K, ∑ j ∈ Finset.range W,
        (if i + j = k ∧ a.testBit i ∧ b.testBit j then 1 else 0) * 2 ^ k =
      ∑ i ∈ Finset.range W, ∑ j ∈ Finset.range W,
        ((if a.testBit i then 1 else 0) * 2 ^ i) * ((if b.testBit j then 1 else 0) * 2 ^ j) := by
    apply Finset.sum_congr rfl
    intro i hi
    rw [Finset.mem_range] at hi
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j hj
    rw [Finset.mem_range] at hj
    have hij : i + j < K := by omega
    rw [Finset.sum_eq_single (i + j)]
    · rw [pow_add]
      cases a.testBit i <;> cases b.testBit j <;> simp
    · intro k _ hne
      simp [hne.symm]
    · intro hmem; exact absurd (Finset.mem_range.mpr hij) hmem
  rw [h2, ← Finset.sum_mul_sum, sum_testBit_two_pow ha, sum_testBit_two_pow hb]

/-- Carry-chain characterization of `a * b = c` on `W`-bit numbers over `K = B^2` columns. -/
theorem mul_eq_iff_carry_chain {W a b c K : ℕ}
    (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hK : 2 * W ≤ K) :
    a * b = c ↔
      ∃ γ : ℕ → ℕ, γ 0 = 0 ∧ γ K = 0 ∧
        (∀ k < K, γ k ≤ W ∧ γ (k + 1) ≤ W ∧
          colSum W a b k + γ k = ((c >>> k) &&& 1) + 2 * γ (k + 1)) := by
  have hbit : ∀ k, ((c >>> k) &&& 1) = if c.testBit k then 1 else 0 := by
    intro k
    rw [Nat.testBit, Nat.and_one_is_mod]
    rcases Nat.mod_two_eq_zero_or_one (c >>> k) with h | h <;> simp [h]
  constructor
  · intro heq
    let γ : ℕ → ℕ := Nat.rec 0 fun k prev => (colSum W a b k + prev) / 2
    let rem : ℕ → ℕ := fun k => (colSum W a b k + γ k) % 2
    have hγ_le : ∀ k, γ k ≤ W := by
      intro k
      induction k with
      | zero => exact Nat.zero_le W
      | succ k ih =>
        change (colSum W a b k + γ k) / 2 ≤ W
        have hcS := colSum_le_W (b := b) (k := k) ha
        omega
    have hsum_rem : ∀ n,
        ∑ j ∈ Finset.range n, colSum W a b j * 2 ^ j =
          ∑ j ∈ Finset.range n, rem j * 2 ^ j + γ n * 2 ^ n := by
      intro n
      induction n with
      | zero => simp [γ]
      | succ n ih =>
        rw [Finset.sum_range_succ, Finset.sum_range_succ, ih]
        have hstep : colSum W a b n + γ n = rem n + 2 * γ (n + 1) := by
          dsimp [rem, γ]; omega
        have hmul : (colSum W a b n + γ n) * 2 ^ n = (rem n + 2 * γ (n + 1)) * 2 ^ n :=
          congrArg (· * 2 ^ n) hstep
        rw [pow_succ']
        linarith
    have hrem_lt : ∀ n, ∑ j ∈ Finset.range n, rem j * 2 ^ j < 2 ^ n := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Finset.sum_range_succ, pow_succ']
        have hr : rem n ≤ 1 := by dsimp [rem]; omega
        have : rem n * 2 ^ n ≤ 2 ^ n := by
          simpa [one_mul] using Nat.mul_le_mul_right (2 ^ n) hr
        omega
    have hmod : ∀ n, n ≤ K →
        (∑ j ∈ Finset.range n, colSum W a b j * 2 ^ j) % 2 ^ n = c % 2 ^ n := by
      intro n hn
      have hsplit : ∑ j ∈ Finset.range K, colSum W a b j * 2 ^ j =
          ∑ j ∈ Finset.range n, colSum W a b j * 2 ^ j +
            (∑ j ∈ Finset.range (K - n), colSum W a b (n + j) * 2 ^ j) * 2 ^ n := by
        have hKeq : K = n + (K - n) := by omega
        conv_lhs => rw [hKeq, Finset.sum_range_add]
        congr 1
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j _
        rw [pow_add]; ring
      rw [sum_colSum_two_pow ha hb hK, heq] at hsplit
      rw [hsplit, Nat.add_mul_mod_self_right]
    have hrem_eq : ∀ k < K, rem k = ((c >>> k) &&& 1) := by
      intro k hk
      have hm := hmod (k + 1) (by omega)
      rw [hsum_rem (k + 1), Nat.add_mul_mod_self_right,
        Nat.mod_eq_of_lt (hrem_lt (k + 1))] at hm
      rw [Finset.sum_range_succ] at hm
      have hdiv := congrArg (· / 2 ^ k) hm
      rw [Nat.add_mul_div_right _ _ (Nat.two_pow_pos k),
        Nat.div_eq_of_lt (hrem_lt k), Nat.zero_add] at hdiv
      rw [hdiv, Nat.and_one_is_mod, Nat.shiftRight_eq_div_pow]
      rw [Nat.mod_pow_succ, Nat.add_mul_div_left _ _ (Nat.two_pow_pos k),
        Nat.div_eq_of_lt (Nat.mod_lt c (Nat.two_pow_pos k)), Nat.zero_add]
    have hγK : γ K = 0 := by
      have hKsum := hsum_rem K
      rw [sum_colSum_two_pow ha hb hK, heq] at hKsum
      have hcK : c < 2 ^ K := lt_of_lt_of_le hc (Nat.pow_le_pow_right (by decide) (by omega))
      have hge : γ K * 2 ^ K ≤ c := by omega
      rcases Nat.eq_zero_or_pos (γ K) with h0 | hpos
      · exact h0
      · have : 2 ^ K ≤ γ K * 2 ^ K := Nat.le_mul_of_pos_left _ hpos
        omega
    refine ⟨γ, rfl, hγK, fun k hk => ⟨hγ_le k, hγ_le (k + 1), ?_⟩⟩
    rw [← hrem_eq k hk]
    dsimp [rem, γ]; omega
  · rintro ⟨γ, h0, hK0, hsteps⟩
    -- Telescope `∑_{k < K} (colSum k + γ k) * 2^k = ∑_{k < K} (bit c k + 2 * γ (k+1)) * 2^k`
    have htele : ∀ n, n ≤ K →
        ∑ k ∈ Finset.range n, colSum W a b k * 2 ^ k + γ 0 =
          ∑ k ∈ Finset.range n, ((c >>> k) &&& 1) * 2 ^ k + γ n * 2 ^ n := by
      intro n hn
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Finset.sum_range_succ, Finset.sum_range_succ]
        have hih := ih (by omega)
        have hs := (hsteps n (by omega)).2.2
        have hmul : (colSum W a b n + γ n) * 2 ^ n =
            (((c >>> n) &&& 1) + 2 * γ (n + 1)) * 2 ^ n := congrArg (· * 2 ^ n) hs
        rw [pow_succ']
        linarith
    have hKeq := htele K le_rfl
    rw [h0, hK0, zero_mul, Nat.add_zero, Nat.add_zero] at hKeq
    rw [sum_colSum_two_pow ha hb hK] at hKeq
    have hcK : c < 2 ^ K := lt_of_lt_of_le hc (Nat.pow_le_pow_right (by decide) (by omega))
    have hcSum : ∑ k ∈ Finset.range K, ((c >>> k) &&& 1) * 2 ^ k = c := by
      calc ∑ k ∈ Finset.range K, ((c >>> k) &&& 1) * 2 ^ k
          = ∑ k ∈ Finset.range K, (if c.testBit k then 1 else 0) * 2 ^ k := by
            apply Finset.sum_congr rfl; intro k _; rw [hbit k]
        _ = c := sum_testBit_two_pow hcK
    rw [hcSum] at hKeq
    exact hKeq

/-- Pack `B + 1` carry values `f 0, ..., f B` (each `< 2^L`) into a single `< 2^(10*W)` word. -/
def packCarries (W : ℕ) (f : ℕ → ℕ) : ℕ :=
  ∑ j ∈ Finset.range (satB W + 1), f j * 2 ^ (j * satM W)

theorem packCarries_lt {W : ℕ} (hW : 5 ≤ W) {f : ℕ → ℕ}
    (hf : ∀ j ≤ satB W, f j < 2 ^ satL W) :
    packCarries W f < 2 ^ (10 * W) := by
  have hMlt : ∀ j ≤ satB W, f j < 2 ^ satM W := fun j hj =>
    lt_of_lt_of_le (hf j hj) (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt (satL_lt_satM W)))
  have hgen : ∀ n, n ≤ satB W + 1 →
      ∑ j ∈ Finset.range n, f j * 2 ^ (j * satM W) < 2 ^ (n * satM W) := by
    intro n hn
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Finset.sum_range_succ, Nat.add_mul, one_mul, pow_add]
      have hih := ih (by omega)
      have hfn : f n + 1 ≤ 2 ^ satM W := hMlt n (by omega)
      have hmul : (f n + 1) * 2 ^ (n * satM W) ≤ 2 ^ satM W * 2 ^ (n * satM W) :=
        Nat.mul_le_mul_right _ hfn
      rw [Nat.add_mul, one_mul, Nat.mul_comm (2 ^ satM W)] at hmul
      omega
  have h1 := hgen (satB W + 1) le_rfl
  exact lt_of_lt_of_le h1 (Nat.pow_le_pow_right (by decide) (satCarryBits_le hW))

theorem extractCarry_packCarries {W : ℕ} {f : ℕ → ℕ}
    (hf : ∀ j ≤ satB W, f j < 2 ^ satL W) {j : ℕ} (hj : j ≤ satB W) :
    extractCarry W (packCarries W f) j = f j := by
  unfold extractCarry packCarries
  rw [and_pow_two_sub_one, Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, ← satM_eq_pow]
  have hMlt : ∀ i ≤ satB W, f i < 2 ^ satM W := fun i hi =>
    lt_of_lt_of_le (hf i hi) (Nat.pow_le_pow_right (by decide) (Nat.le_of_lt (satL_lt_satM W)))
  have hsplit : ∑ i ∈ Finset.range (satB W + 1), f i * 2 ^ (i * satM W) =
      (∑ i ∈ Finset.range j, f i * 2 ^ (i * satM W)) +
        (f j + (∑ i ∈ Finset.range (satB W - j),
          f (j + 1 + i) * 2 ^ ((i + 1) * satM W))) * 2 ^ (j * satM W) := by
    have h1 : satB W + 1 = j + (satB W + 1 - j) := by omega
    conv_lhs => rw [h1, Finset.sum_range_add]
    congr 1
    have h2 : satB W + 1 - j = 1 + (satB W - j) := by omega
    rw [h2, Finset.sum_range_add, Finset.sum_range_one, Nat.add_zero, Nat.add_mul]
    congr 1
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro i _
    rw [show j + (1 + i) = j + 1 + i by omega]
    have hexp : (j + 1 + i) * satM W = (i + 1) * satM W + j * satM W := by ring
    rw [hexp, pow_add]; ring
  have hlow : ∑ i ∈ Finset.range j, f i * 2 ^ (i * satM W) < 2 ^ (j * satM W) := by
    have hgen : ∀ n, n ≤ j →
        ∑ i ∈ Finset.range n, f i * 2 ^ (i * satM W) < 2 ^ (n * satM W) := by
      intro n hn
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Finset.sum_range_succ, Nat.add_mul, one_mul, pow_add]
        have hih := ih (by omega)
        have hfn : f n + 1 ≤ 2 ^ satM W := hMlt n (by omega)
        have hmul : (f n + 1) * 2 ^ (n * satM W) ≤ 2 ^ satM W * 2 ^ (n * satM W) :=
          Nat.mul_le_mul_right _ hfn
        rw [Nat.add_mul, one_mul, Nat.mul_comm (2 ^ satM W)] at hmul
        omega
    exact hgen j le_rfl
  rw [hsplit, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.div_eq_of_lt hlow, Nat.zero_add]
  have hhi_dvd : 2 ^ satL W ∣ ∑ i ∈ Finset.range (satB W - j),
      f (j + 1 + i) * 2 ^ ((i + 1) * satM W) := by
    apply Finset.dvd_sum
    intro i _
    apply dvd_mul_of_dvd_right
    have hle : satL W ≤ (i + 1) * satM W := by
      have h1 := satL_lt_satM W
      have h2 : satM W ≤ (i + 1) * satM W := Nat.le_mul_of_pos_left _ (by omega)
      omega
    exact Nat.pow_dvd_pow 2 hle
  rcases hhi_dvd with ⟨q, hq⟩
  rw [hq, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (hf j hj)]

/-! ## Section 3: Bit-Level Characterizations of Headers, `ofBitsMSB`, and 3-CNF -/

theorem ofBitsMSB_lt_pow (bs : Bits) : ofBitsMSB bs < 2 ^ bs.length := by
  induction bs using List.reverseRecOn with
  | nil => simp [ofBitsMSB]
  | append_singleton u bit ih =>
    rw [ofBitsMSB_append_singleton, List.length_append, List.length_singleton, pow_succ']
    cases bit <;> simp <;> omega

theorem ofBitsMSB_eq_iff {W : ℕ} (bs : Bits) {j : ℕ} (hj : j < 2 ^ W) :
    ofBitsMSB bs = j ↔
      (bs.length < W → j >>> bs.length = 0) ∧
      ∀ off (hoff : off < bs.length),
        let bitPos := bs.length - 1 - off
        bs[off] = if bitPos < W then ((j >>> bitPos) &&& 1 == 1) else false := by
  have htest : ∀ u : Bits, ∀ k : ℕ,
      (ofBitsMSB u).testBit k =
        if hk : k < u.length then u[u.length - 1 - k]'(by omega) else false := by
    intro u
    induction u using List.reverseRecOn with
    | nil => intro k; simp [ofBitsMSB]
    | append_singleton u bit ih =>
      intro k
      rw [ofBitsMSB_append_singleton]
      cases k with
      | zero =>
        rw [Nat.testBit_zero]
        simp only [List.length_append, List.length_singleton, Nat.lt_add_one_iff, Nat.zero_le,
          ↓reduceDIte, Nat.add_sub_cancel_right, Nat.sub_zero, List.getElem_append_right le_rfl,
          Nat.sub_self, List.getElem_cons_zero]
        cases bit <;> simp
      | succ k =>
        rw [Nat.testBit_succ]
        have hdiv : (2 * ofBitsMSB u + if bit then 1 else 0) / 2 = ofBitsMSB u := by
          cases bit
          · simp
          · simp; omega
        rw [hdiv, ih k]
        simp only [List.length_append, List.length_singleton]
        by_cases hk : k < u.length
        · have hk' : k + 1 < u.length + 1 := by omega
          simp only [hk, hk', ↓reduceDIte]
          have hlt : u.length - 1 - k < u.length := by omega
          have hidx : u.length + 1 - 1 - (k + 1) = u.length - 1 - k := by omega
          rw [List.getElem_append_left (by omega : u.length + 1 - 1 - (k + 1) < u.length)]
          congr 1; omega
        · have hk' : ¬ (k + 1 < u.length + 1) := by omega
          simp [hk, hk']
  constructor
  · intro heq
    refine ⟨?_, ?_⟩
    · intro _
      rw [← heq, Nat.shiftRight_eq_div_pow]
      exact Nat.div_eq_of_lt (ofBitsMSB_lt_pow bs)
    · intro off hoff
      have hbit := htest bs (bs.length - 1 - off)
      rw [heq] at hbit
      have hlt : bs.length - 1 - off < bs.length := by omega
      have hidx : bs.length - 1 - (bs.length - 1 - off) = off := by omega
      simp only [hlt, ↓reduceDIte, hidx] at hbit
      rw [← hbit]
      by_cases hW : bs.length - 1 - off < W
      · simp only [hW, ↓reduceIte, Nat.testBit, Nat.and_one_is_mod]
        rcases Nat.mod_two_eq_zero_or_one (j >>> (bs.length - 1 - off)) with h | h <;> simp [h]
      · simp only [hW, ↓reduceIte]
        exact Nat.testBit_eq_false_of_lt (lt_of_lt_of_le hj (Nat.pow_le_pow_right (by decide) (by omega)))
  · rintro ⟨hhi, hall⟩
    apply Nat.eq_of_testBit_eq
    intro k
    rw [htest bs k]
    by_cases hk : k < bs.length
    · simp only [hk, ↓reduceDIte]
      have hspec := hall (bs.length - 1 - k) (by omega)
      have hidx : bs.length - 1 - (bs.length - 1 - k) = k := by omega
      simp only [hidx] at hspec
      rw [hspec]
      by_cases hW : k < W
      · simp only [hW, ↓reduceIte, Nat.testBit, Nat.and_one_is_mod]
        rcases Nat.mod_two_eq_zero_or_one (j >>> k) with h | h <;> simp [h]
      · simp only [hW, ↓reduceIte]
        symm
        exact Nat.testBit_eq_false_of_lt (lt_of_lt_of_le hj (Nat.pow_le_pow_right (by decide) (by omega)))
    · simp only [hk, ↓reduceDIte]
      by_cases hW : bs.length < W
      · have hdiv0 := hhi hW
        rw [Nat.shiftRight_eq_div_pow] at hdiv0
        have hjlt : j < 2 ^ bs.length := by
          by_contra hge
          have : 1 ≤ j / 2 ^ bs.length := (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).mpr (by omega)
          omega
        symm
        exact Nat.testBit_eq_false_of_lt (lt_of_lt_of_le hjlt (Nat.pow_le_pow_right (by decide) (by omega)))
      · symm
        exact Nat.testBit_eq_false_of_lt (lt_of_lt_of_le hj (Nat.pow_le_pow_right (by decide) (by omega)))

theorem parseUnary_bit_iff (u : Bits) (k : ℕ) :
    (∃ rest, parseUnary u = some (k, rest)) ↔
      k < u.length ∧
      (∀ i, i < k → u[i]? = some true) ∧
      u[k]? = some false := by
  constructor
  · rintro ⟨rest, h⟩
    have hu := (parseUnary_eq_some_iff u k rest).mp h
    subst hu
    refine ⟨by simp; omega, ?_, ?_⟩
    · intro i hi
      simp [unary, List.append_assoc, List.getElem?_append_left (by simp; omega : i < (List.replicate k true).length), hi]
    · simp [unary, List.append_assoc]
  · rintro ⟨hk, hones, hzero⟩
    refine ⟨u.drop (k + 1), (parseUnary_eq_some_iff u k (u.drop (k + 1))).mpr ?_⟩
    apply List.ext_getElem?
    intro i
    by_cases hi : i < k
    · rw [hones i hi]
      simp [unary, List.append_assoc, List.getElem?_append_left (by simp; omega : i < (List.replicate k true).length), hi]
    · by_cases heq : i = k
      · rw [heq, hzero]
        simp [unary, List.append_assoc]
      · have hgt : k + 1 ≤ i := by omega
        have hlen : (unary k).length ≤ i := by simp; omega
        rw [List.getElem?_append_right hlen, unary_length, List.getElem?_drop]
        congr 1; omega

theorem parseHeader_bit_iff (z : Bits) (n d : ℕ) (hd : 1 ≤ d) :
    (∃ x tail, x.length = n ∧ z.drop 1 = header x d ++ tail) ↔
      2 * n + d + 3 ≤ z.length ∧
      (∀ i, 1 ≤ i → i ≤ n → z[i]? = some true) ∧
      z[n + 1]? = some false ∧
      (∀ i, 2 * n + 2 ≤ i → i ≤ 2 * n + d + 1 → z[i]? = some true) ∧
      z[2 * n + d + 2]? = some false := by
  have hhdr_get : ∀ (x tail : Bits) (j : ℕ),
      (header x d ++ tail)[j]? =
        if j < x.length then some true
        else if j = x.length then some false
        else if j < 2 * x.length + 1 then x[j - (x.length + 1)]?
        else if j < 2 * x.length + d + 1 then some true
        else if j = 2 * x.length + d + 1 then some false
        else tail[j - (2 * x.length + d + 2)]? := by
    intro x tail j
    unfold header unary
    simp only [List.append_assoc]
    by_cases h1 : j < x.length
    · rw [List.getElem?_append_left (by simp; omega)]
      simp [h1]
    · simp only [h1, ↓reduceIte]
      rw [List.getElem?_append_right (by simp; omega)]
      simp only [List.length_replicate]
      by_cases h2 : j = x.length
      · subst h2; simp
      · simp only [h2, ↓reduceIte]
        rw [List.getElem?_append_right (by simp; omega)]
        simp only [List.length_singleton]
        by_cases h3 : j < 2 * x.length + 1
        · simp only [h3, ↓reduceIte]
          rw [List.getElem?_append_left (by omega)]
          rw [show j - x.length - 1 = j - (x.length + 1) by omega]
        · simp only [h3, ↓reduceIte]
          rw [List.getElem?_append_right (by omega)]
          by_cases h4 : j < 2 * x.length + d + 1
          · simp only [h4, ↓reduceIte]
            rw [List.getElem?_append_left (by simp; omega)]
            simp [show j - x.length - 1 - x.length < d by omega]
          · simp only [h4, ↓reduceIte]
            rw [List.getElem?_append_right (by simp; omega)]
            simp only [List.length_replicate]
            by_cases h5 : j = 2 * x.length + d + 1
            · simp only [h5, ↓reduceIte, show 2 * x.length + d + 1 - x.length - 1 - x.length - d = 0 by omega]
              rfl
            · simp only [h5, ↓reduceIte]
              rw [List.getElem?_append_right (by simp; omega)]
              simp only [List.length_singleton]
              congr 1; omega
  constructor
  · rintro ⟨x, tail, hx, hdrop⟩
    have hlen : z.length = 1 + (header x d ++ tail).length := by
      have h1 := congrArg List.length hdrop
      simp only [List.length_drop, List.length_append, header_length, hx] at h1 ⊢
      omega
    have hget : ∀ i, 1 ≤ i → z[i]? = (header x d ++ tail)[i - 1]? := by
      intro i hi
      have := congrArg (fun l => l[i - 1]?) hdrop
      rw [List.getElem?_drop, show 1 + (i - 1) = i by omega] at this
      exact this
    refine ⟨by simp [hlen, header_length, hx]; omega, ?_, ?_, ?_, ?_⟩
    · intro i hi1 hin
      rw [hget i hi1, hhdr_get, hx, if_pos (by omega)]
    · rw [hget (n + 1) (by omega), hhdr_get, hx, if_neg (by omega), if_pos (by omega)]
    · intro i hi1 hi2
      rw [hget i (by omega), hhdr_get, hx, if_neg (by omega), if_neg (by omega),
        if_neg (by omega), if_pos (by omega)]
    · rw [hget (2 * n + d + 2) (by omega), hhdr_get, hx, if_neg (by omega), if_neg (by omega),
        if_neg (by omega), if_neg (by omega), if_pos (by omega)]
  · rintro ⟨hlen, h1, h2, h3, h4⟩
    let x := (z.drop (n + 2)).take n
    let tail := z.drop (2 * n + d + 3)
    have hx : x.length = n := by simp [x]; omega
    refine ⟨x, tail, hx, ?_⟩
    apply List.ext_getElem?
    intro i
    rw [List.getElem?_drop, hhdr_get, hx]
    by_cases hi1 : i < n
    · rw [if_pos hi1]; exact h1 (1 + i) (by omega) (by omega)
    · rw [if_neg hi1]
      by_cases hi2 : i = n
      · rw [if_pos hi2, hi2, show 1 + n = n + 1 by omega]; exact h2
      · rw [if_neg hi2]
        by_cases hi3 : i < 2 * n + 1
        · rw [if_pos hi3]
          simp only [x, List.getElem?_take_of_lt (by omega : i - (n + 1) < n), List.getElem?_drop]
          congr 1; omega
        · rw [if_neg hi3]
          by_cases hi4 : i < 2 * n + d + 1
          · rw [if_pos hi4]; exact h3 (1 + i) (by omega) (by omega)
          · rw [if_neg hi4]
            by_cases hi5 : i = 2 * n + d + 1
            · rw [if_pos hi5, hi5, show 1 + (2 * n + d + 1) = 2 * n + d + 2 by omega]; exact h4
            · rw [if_neg hi5]
              simp only [tail, List.getElem?_drop]
              congr 1; omega

theorem decodeClauses3_iff (b : ℕ) (hb : 1 ≤ b) (body w : Bits) :
    (∃ φ, decodeClauses3 b body.length body = some φ ∧ φ.all (evalClause3 w) = true) ↔
      (∃ m, 3 * (b + 1) * m = body.length ∧
        ∀ c p, p < body.length → 3 * (b + 1) * c = p →
          ∃ r < 3, ∃ s : Bool, ∃ j < w.length,
            body[p + r * (b + 1)]? = some s ∧
            w[j]? = some s ∧
            ofBitsMSB ((body.drop (p + r * (b + 1) + 1)).take b) = j) := by
  have hfuel_indep : ∀ n (bs : Bits), bs.length = n → ∀ fuel1 fuel2,
      bs.length ≤ fuel1 → bs.length ≤ fuel2 →
      decodeClauses3 b fuel1 bs = decodeClauses3 b fuel2 bs := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro bs hbs fuel1 fuel2 h1 h2
      cases bs with
      | nil => cases fuel1 <;> cases fuel2 <;> rfl
      | cons s rest =>
        cases fuel1 with
        | zero => simp at h1
        | succ f1 =>
          cases fuel2 with
          | zero => simp at h2
          | succ f2 =>
            simp only [decodeClauses3, bind]
            cases hd1 : decodeLit3 b (s :: rest) with
            | none => rfl
            | some p1 =>
              rcases p1 with ⟨l1, r1⟩
              simp only [Option.bind_some]
              cases hd2 : decodeLit3 b r1 with
              | none => rfl
              | some p2 =>
                rcases p2 with ⟨l2, r2⟩
                simp only [Option.bind_some]
                cases hd3 : decodeLit3 b r2 with
                | none => rfl
                | some p3 =>
                  rcases p3 with ⟨l3, r3⟩
                  simp only [Option.bind_some]
                  have hdecLen : ∀ {bs r : Bits} {l : Lit3}, decodeLit3 b bs = some (l, r) →
                      bs.length = b + 1 + r.length := by
                    intro bs r l hd
                    cases bs with
                    | nil => simp [decodeLit3] at hd
                    | cons _ rs =>
                      simp only [decodeLit3] at hd
                      split at hd
                      · simp only [Option.some.injEq, Prod.mk.injEq] at hd
                        rcases hd with ⟨_, rfl⟩
                        simp only [List.length_cons, List.length_drop]; omega
                      · simp at hd
                  have hlen1 := hdecLen hd1
                  have hlen2 := hdecLen hd2
                  have hlen3 := hdecLen hd3
                  have hr3 : r3.length < n := by omega
                  simp only [List.length_cons] at h1 h2 hlen1
                  rw [ih r3.length hr3 r3 rfl f1 f2 (by omega) (by omega)]
  induction hlen : body.length using Nat.strongRecOn generalizing body with
  | ind n ih =>
    subst hlen
    cases body with
    | nil =>
      constructor
      · intro _
        exact ⟨0, by simp, fun _ _ hp _ => by simp at hp⟩
      · intro _
        exact ⟨[], rfl, rfl⟩
    | cons bit rest =>
      have hdecode_step : ∀ (bs : Bits),
          decodeLit3 b bs =
            if h : b + 1 ≤ bs.length then
              some ((bs[0]'(by omega), ofBitsMSB ((bs.drop 1).take b)), bs.drop (b + 1))
            else none := by
        intro bs
        cases bs with
        | nil => simp [decodeLit3]
        | cons s rs =>
          simp only [decodeLit3, List.length_cons, List.drop_succ_cons, List.drop_zero,
            List.getElem_cons_zero]
          by_cases h : b ≤ rs.length
          · have h' : b + 1 ≤ rs.length + 1 := by omega
            simp [h, h']
          · have h' : ¬ (b + 1 ≤ rs.length + 1) := by omega
            simp [h, h']
      have hlit_sat : ∀ (l : Lit3),
          evalLit3 w l = true ↔ ∃ j < w.length, w[j]? = some l.1 ∧ l.2 = j := by
        intro l
        unfold evalLit3
        cases hw : w[l.2]? with
        | none =>
          simp only [Bool.false_eq_true, false_iff, not_exists, not_and]
          intro j hj _ heq
          subst heq
          rw [List.getElem?_eq_getElem hj] at hw
          cases hw
        | some bit' =>
          simp only [beq_iff_eq]
          constructor
          · intro hbit
            have hlt : l.2 < w.length := by
              by_contra hge
              rw [List.getElem?_eq_none (by omega)] at hw
              cases hw
            exact ⟨l.2, hlt, by rw [hw, hbit], rfl⟩
          · rintro ⟨j, _, hwj, heq⟩
            rw [heq, hwj] at hw
            exact (Option.some.inj hw).symm
      constructor
      · rintro ⟨φ, hdec, hall⟩
        rw [show (bit :: rest).length = rest.length + 1 from rfl] at hdec
        simp only [decodeClauses3, bind] at hdec
        rw [hdecode_step] at hdec
        split_ifs at hdec with h1
        · simp only [Option.bind_some] at hdec
          rw [hdecode_step] at hdec
          split_ifs at hdec with h2
          · simp only [Option.bind_some] at hdec
            rw [hdecode_step] at hdec
            split_ifs at hdec with h3
            · simp only [Option.bind_some] at hdec
              have hlen_ge : 3 * (b + 1) ≤ (bit :: rest).length := by
                simp only [List.length_drop] at h2 h3; omega
              set r3 := (bit :: rest).drop (3 * (b + 1))
              have hr3_eq : (((bit :: rest).drop (b + 1)).drop (b + 1)).drop (b + 1) = r3 := by
                simp only [r3, List.drop_drop]; congr 1; omega
              rw [hr3_eq] at hdec
              have hr3_len : r3.length < (bit :: rest).length := by
                simp only [r3, List.length_drop]; omega
              rw [hfuel_indep r3.length r3 rfl rest.length r3.length
                (by simp only [r3, List.length_drop, List.length_cons]; omega) le_rfl] at hdec
              cases hrec : decodeClauses3 b r3.length r3 with
              | none => simp [hrec] at hdec
              | some φ' =>
                simp only [hrec, Option.bind_some, Option.some.injEq] at hdec
                subst hdec
                simp only [List.all_cons, Bool.and_eq_true] at hall
                obtain ⟨m', hm', hcl'⟩ := (ih r3.length hr3_len r3 rfl).mp ⟨φ', hrec, hall.2⟩
                refine ⟨m' + 1, ?_, ?_⟩
                · rw [Nat.mul_succ]; simp only [r3, List.length_drop] at hm'; omega
                · intro c p hp hcp
                  cases c with
                  | zero =>
                    have hp0 : p = 0 := by omega
                    subst hp0
                    have hcl0 := hall.1
                    simp only [evalClause3, Bool.or_eq_true] at hcl0
                    rcases hcl0 with (hl0 | hl1) | hl2
                    · obtain ⟨j, hj, hwj, hidx⟩ := (hlit_sat _).mp hl0
                      refine ⟨0, by omega, (bit :: rest)[0], j, hj, ?_, hwj, ?_⟩
                      · simp
                      · simpa using hidx
                    · obtain ⟨j, hj, hwj, hidx⟩ := (hlit_sat _).mp hl1
                      have hlt1 : b + 1 < (bit :: rest).length := by omega
                      refine ⟨1, by omega, ((bit :: rest).drop (b + 1))[0]'(by simp only [List.length_drop]; omega), j, hj, ?_, hwj, ?_⟩
                      · rw [Nat.zero_add, one_mul, List.getElem?_eq_getElem hlt1]; simp
                      · simp only [List.drop_drop] at hidx ⊢
                        have heq1 : 0 + 1 * (b + 1) + 1 = b + 1 + 1 := by omega
                        rw [heq1]; exact hidx
                    · obtain ⟨j, hj, hwj, hidx⟩ := (hlit_sat _).mp hl2
                      have hlt2 : 2 * (b + 1) < (bit :: rest).length := by omega
                      refine ⟨2, by omega, (((bit :: rest).drop (b + 1)).drop (b + 1))[0]'(by simp only [List.length_drop]; omega), j, hj, ?_, hwj, ?_⟩
                      · rw [Nat.zero_add, List.getElem?_eq_getElem hlt2]
                        simp only [Option.some.injEq, List.drop_drop, List.getElem_drop, Nat.add_zero]
                        congr 1; omega
                      · simp only [List.drop_drop] at hidx ⊢
                        have heq2 : 0 + 2 * (b + 1) + 1 = (b + 1) + (b + 1) + 1 := by omega
                        rw [heq2]; exact hidx
                  | succ c' =>
                    rw [Nat.mul_succ] at hcp
                    have hp_ge : 3 * (b + 1) ≤ p := by omega
                    have hp' : p - 3 * (b + 1) < r3.length := by simp only [r3, List.length_drop]; omega
                    have hcp' : 3 * (b + 1) * c' = p - 3 * (b + 1) := by omega
                    obtain ⟨r, hr, s, j, hj, hget, hwj, hidx⟩ := hcl' c' (p - 3 * (b + 1)) hp' hcp'
                    refine ⟨r, hr, s, j, hj, ?_, hwj, ?_⟩
                    · simp only [r3, List.getElem?_drop] at hget
                      rw [show 3 * (b + 1) + (p - 3 * (b + 1) + r * (b + 1)) = p + r * (b + 1) by omega] at hget
                      exact hget
                    · simp only [r3, List.drop_drop] at hidx
                      rw [show 3 * (b + 1) + (p - 3 * (b + 1) + r * (b + 1) + 1) = p + r * (b + 1) + 1 by omega] at hidx
                      exact hidx
            · simp at hdec
          · simp at hdec
        · simp at hdec
      · rintro ⟨m, hm, hcl⟩
        cases m with
        | zero => simp at hm
        | succ m' =>
          rw [Nat.mul_succ] at hm
          have hlen_ge : 3 * (b + 1) ≤ (bit :: rest).length := by omega
          set r3 := (bit :: rest).drop (3 * (b + 1))
          have hr3_len : r3.length < (bit :: rest).length := by simp only [r3, List.length_drop]; omega
          have hr3_cond : ∃ m, 3 * (b + 1) * m = r3.length ∧
              ∀ c p, p < r3.length → 3 * (b + 1) * c = p →
                ∃ r < 3, ∃ s : Bool, ∃ j < w.length,
                  r3[p + r * (b + 1)]? = some s ∧
                  w[j]? = some s ∧
                  ofBitsMSB ((r3.drop (p + r * (b + 1) + 1)).take b) = j := by
            refine ⟨m', by simp only [r3, List.length_drop]; omega, ?_⟩
            intro c p hp hcp
            have hp' : 3 * (b + 1) + p < (bit :: rest).length := by simp only [r3, List.length_drop] at hp; omega
            have hcp' : 3 * (b + 1) * (c + 1) = 3 * (b + 1) + p := by rw [Nat.mul_succ]; omega
            obtain ⟨r, hr, s, j, hj, hget, hwj, hidx⟩ := hcl (c + 1) (3 * (b + 1) + p) hp' hcp'
            refine ⟨r, hr, s, j, hj, ?_, hwj, ?_⟩
            · simp only [r3, List.getElem?_drop]
              rw [show 3 * (b + 1) + (p + r * (b + 1)) = 3 * (b + 1) + p + r * (b + 1) by omega]
              exact hget
            · simp only [r3, List.drop_drop]
              rw [show 3 * (b + 1) + (p + r * (b + 1) + 1) = 3 * (b + 1) + p + r * (b + 1) + 1 by omega]
              exact hidx
          obtain ⟨φ', hdec', hall'⟩ := (ih r3.length hr3_len r3 rfl).mpr hr3_cond
          let l1 : Lit3 := ((bit :: rest)[0], ofBitsMSB (((bit :: rest).drop 1).take b))
          let l2 : Lit3 := (((bit :: rest).drop (b + 1))[0]'(by simp only [List.length_drop]; omega),
            ofBitsMSB ((((bit :: rest).drop (b + 1)).drop 1).take b))
          let l3 : Lit3 := ((((bit :: rest).drop (b + 1)).drop (b + 1))[0]'(by simp only [List.length_drop]; omega),
            ofBitsMSB (((((bit :: rest).drop (b + 1)).drop (b + 1)).drop 1).take b))
          refine ⟨(l1, l2, l3) :: φ', ?_, ?_⟩
          · rw [show (bit :: rest).length = rest.length + 1 from rfl]
            simp only [decodeClauses3, bind]
            rw [hdecode_step, dif_pos (by omega), Option.bind_some]
            rw [hdecode_step, dif_pos (by simp only [List.length_drop]; omega), Option.bind_some]
            rw [hdecode_step, dif_pos (by simp only [List.length_drop]; omega), Option.bind_some]
            have hr3_eq : (((bit :: rest).drop (b + 1)).drop (b + 1)).drop (b + 1) = r3 := by
              simp only [r3, List.drop_drop]; congr 1; omega
            rw [hr3_eq, hfuel_indep r3.length r3 rfl rest.length r3.length
              (by simp only [r3, List.length_drop, List.length_cons]; omega) le_rfl, hdec']
            rfl
          · simp only [List.all_cons, Bool.and_eq_true]
            refine ⟨?_, hall'⟩
            obtain ⟨r, hr, s, j, hj, hget, hwj, hidx⟩ := hcl 0 0 (by omega) (by simp)
            simp only [evalClause3, Bool.or_eq_true]
            match r with
            | 0 =>
              left; left
              rw [hlit_sat l1]
              have hs : l1.1 = s := by simpa [l1] using hget
              exact ⟨j, hj, by rw [hs]; exact hwj, by simpa [l1] using hidx⟩
            | 1 =>
              left; right
              rw [hlit_sat l2]
              have hlt1 : b + 1 < (bit :: rest).length := by omega
              have hs : l2.1 = s := by
                simp only [Nat.zero_add, one_mul, List.getElem?_eq_getElem hlt1, Option.some.injEq] at hget
                simpa [l2] using hget
              refine ⟨j, hj, by rw [hs]; exact hwj, ?_⟩
              simp only [l2, List.drop_drop]
              have heq1 : b + 1 + 1 = 0 + 1 * (b + 1) + 1 := by omega
              rw [heq1]; exact hidx
            | 2 =>
              right
              rw [hlit_sat l3]
              have hlt2 : 2 * (b + 1) < (bit :: rest).length := by omega
              have hs : l3.1 = s := by
                simp only [Nat.zero_add, List.getElem?_eq_getElem hlt2, Option.some.injEq] at hget
                simp only [l3, List.drop_drop, List.getElem_drop, Nat.add_zero]
                simpa [show b + 1 + (b + 1) = 2 * (b + 1) by omega] using hget
              refine ⟨j, hj, by rw [hs]; exact hwj, ?_⟩
              simp only [l3, List.drop_drop]
              have heq2 : (b + 1) + (b + 1) + 1 = 0 + 2 * (b + 1) + 1 := by omega
              rw [heq2]; exact hidx
            | r' + 3 => omega

/-! ## Section 4: The Concrete 12-Layer Circuit `satCircuit` and Evaluation Correctness -/

/-- Pack fields into a payload word. -/
def pack2 (W a b : ℕ) : ℕ := a + (b <<< W)
def pack3 (W a b c : ℕ) : ℕ := a + (b <<< W) + (c <<< (2 * W))
def pack4 (W a b c d : ℕ) : ℕ := a + (b <<< W) + (c <<< (2 * W)) + (d <<< (3 * W))
def pack5 (W a b c d e : ℕ) : ℕ := a + (b <<< W) + (c <<< (2 * W)) + (d <<< (3 * W)) + (e <<< (4 * W))
def pack6 (W a b c d e f : ℕ) : ℕ :=
  a + (b <<< W) + (c <<< (2 * W)) + (d <<< (3 * W)) + (e <<< (4 * W)) + (f <<< (5 * W))
def packCar (W a b c d car : ℕ) : ℕ :=
  a + (b <<< W) + (c <<< (2 * W)) + (d <<< (3 * W)) + (car <<< (4 * W))

theorem shift_add_div_pow {W a hi : ℕ} (ha : a < 2 ^ W) :
    (a + (hi <<< W)) >>> W = hi := by
  rw [Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq, Nat.add_mul_div_right _ _ (Nat.two_pow_pos W),
    Nat.div_eq_of_lt ha, Nat.zero_add]

theorem shift_add_mod_pow {W a hi : ℕ} (ha : a < 2 ^ W) :
    (a + (hi <<< W)) &&& ((1 <<< W) - 1) = a := by
  rw [and_pow_two_sub_one, Nat.shiftLeft_eq, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]

theorem pack2_lt {W a b : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) :
    pack2 W a b < 2 ^ (2 * W) := by
  unfold pack2; rw [Nat.shiftLeft_eq, show 2 * W = W + W by omega, pow_add]
  have : (b + 1) * 2 ^ W ≤ 2 ^ W * 2 ^ W := Nat.mul_le_mul_right _ hb
  rw [Nat.add_mul, one_mul] at this; omega

theorem pack3_lt {W a b c : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) :
    pack3 W a b c < 2 ^ (3 * W) := by
  have h2 := pack2_lt ha hb
  change pack2 W a b + (c <<< (2 * W)) < 2 ^ (3 * W)
  rw [Nat.shiftLeft_eq, show 3 * W = W + 2 * W by omega, pow_add]
  have : (c + 1) * 2 ^ (2 * W) ≤ 2 ^ W * 2 ^ (2 * W) := Nat.mul_le_mul_right _ hc
  rw [Nat.add_mul, one_mul] at this; omega

theorem pack4_lt {W a b c d : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    pack4 W a b c d < 2 ^ (4 * W) := by
  have h3 := pack3_lt ha hb hc
  change pack3 W a b c + (d <<< (3 * W)) < 2 ^ (4 * W)
  rw [Nat.shiftLeft_eq, show 4 * W = W + 3 * W by omega, pow_add]
  have : (d + 1) * 2 ^ (3 * W) ≤ 2 ^ W * 2 ^ (3 * W) := Nat.mul_le_mul_right _ hd
  rw [Nat.add_mul, one_mul] at this; omega

theorem pack5_lt {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W)
    (hd : d < 2 ^ W) (he : e < 2 ^ W) : pack5 W a b c d e < 2 ^ (5 * W) := by
  have h4 := pack4_lt ha hb hc hd
  change pack4 W a b c d + (e <<< (4 * W)) < 2 ^ (5 * W)
  rw [Nat.shiftLeft_eq, show 5 * W = W + 4 * W by omega, pow_add]
  have : (e + 1) * 2 ^ (4 * W) ≤ 2 ^ W * 2 ^ (4 * W) := Nat.mul_le_mul_right _ he
  rw [Nat.add_mul, one_mul] at this; omega

theorem pack6_lt {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W)
    (hd : d < 2 ^ W) (he : e < 2 ^ W) (hf : f < 2 ^ W) : pack6 W a b c d e f < 2 ^ (6 * W) := by
  have h5 := pack5_lt ha hb hc hd he
  change pack5 W a b c d e + (f <<< (5 * W)) < 2 ^ (6 * W)
  rw [Nat.shiftLeft_eq, show 6 * W = W + 5 * W by omega, pow_add]
  have : (f + 1) * 2 ^ (5 * W) ≤ 2 ^ W * 2 ^ (5 * W) := Nat.mul_le_mul_right _ hf
  rw [Nat.add_mul, one_mul] at this; omega

theorem packCar_lt {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W)
    (hd : d < 2 ^ W) (hcar : car < 2 ^ (10 * W)) : packCar W a b c d car < 2 ^ satPayBits W := by
  have h4 := pack4_lt ha hb hc hd
  change pack4 W a b c d + (car <<< (4 * W)) < 2 ^ (14 * W)
  rw [Nat.shiftLeft_eq, show 14 * W = 10 * W + 4 * W by omega, pow_add]
  have : (car + 1) * 2 ^ (4 * W) ≤ 2 ^ (10 * W) * 2 ^ (4 * W) := Nat.mul_le_mul_right _ hcar
  rw [Nat.add_mul, one_mul] at this; omega

theorem pow_le_payBits {W k : ℕ} (hk : k ≤ 14) : 2 ^ (k * W) ≤ 2 ^ satPayBits W :=
  Nat.pow_le_pow_right (by decide) (by unfold satPayBits; exact Nat.mul_le_mul_right W hk)

theorem getField_add_shift_hi {W lo hi idx k : ℕ} (_hlo : lo < 2 ^ (k * W)) (hidx : idx < k) :
    getField W (lo + (hi <<< (k * W))) idx = getField W lo idx := by
  unfold getField
  rw [and_pow_two_sub_one, and_pow_two_sub_one, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow,
    Nat.shiftLeft_eq]
  have hk : k * W = (k - idx) * W + idx * W := by
    rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hidx)]
  rw [hk, pow_add, ← Nat.mul_assoc, Nat.add_mul_div_right _ _ (Nat.two_pow_pos _)]
  have h1 : 1 ≤ k - idx := by omega
  have hdvd : 2 ^ W ∣ 2 ^ ((k - idx) * W) :=
    Nat.pow_dvd_pow 2 (by simpa [one_mul] using Nat.mul_le_mul_right W h1)
  rcases hdvd with ⟨q, hq⟩
  rw [hq, show hi * (2 ^ W * q) = (hi * q) * 2 ^ W by ring, Nat.add_mul_mod_self_right]

theorem getField_add_shift_eq {W lo hi k : ℕ} (hlo : lo < 2 ^ (k * W)) (hhi : hi < 2 ^ W) :
    getField W (lo + (hi <<< (k * W))) k = hi := by
  unfold getField
  rw [and_pow_two_sub_one, Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq,
    Nat.add_mul_div_right _ _ (Nat.two_pow_pos _), Nat.div_eq_of_lt hlo, Nat.zero_add,
    Nat.mod_eq_of_lt hhi]

theorem shr_eq_zero_of_lt {W pay k : ℕ} (h : pay < 2 ^ (k * W)) : pay >>> (k * W) = 0 := by
  rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_eq_of_lt h

theorem pay_eq_pack1 {W pay : ℕ} (hhi : pay >>> W = 0) : pay = getField W pay 0 := by
  unfold getField
  rw [Nat.zero_mul, Nat.shiftRight_zero, and_pow_two_sub_one]
  rw [Nat.shiftRight_eq_div_pow] at hhi
  have hlt : pay < 2 ^ W := by
    by_contra hge
    have : 1 ≤ pay / 2 ^ W := (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).mpr (by omega)
    omega
  exact (Nat.mod_eq_of_lt hlt).symm

theorem pay_eq_pack2 {W pay : ℕ} (hhi : pay >>> (2 * W) = 0) :
    pay = pack2 W (getField W pay 0) (getField W pay 1) := by
  unfold pack2 getField
  rw [Nat.zero_mul, one_mul, Nat.shiftRight_zero, and_pow_two_sub_one, and_pow_two_sub_one,
    Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow]
  rw [Nat.shiftRight_eq_div_pow] at hhi
  have hlt : pay / 2 ^ W < 2 ^ W := by
    have hlt2 : pay < 2 ^ (2 * W) := by
      by_contra hge
      have : 1 ≤ pay / 2 ^ (2 * W) := (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).mpr (by omega)
      omega
    rw [show 2 * W = W + W by omega, pow_add] at hlt2
    exact Nat.div_lt_of_lt_mul hlt2
  rw [Nat.mod_eq_of_lt hlt, Nat.mul_comm, Nat.mod_add_div]

theorem pay_eq_pack3 {W pay : ℕ} (hhi : pay >>> (3 * W) = 0) :
    pay = pack3 W (getField W pay 0) (getField W pay 1) (getField W pay 2) := by
  have hdiv : (pay % 2 ^ (2 * W)) >>> (2 * W) = 0 :=
    shr_eq_zero_of_lt (Nat.mod_lt _ (Nat.two_pow_pos _))
  have h2 := pay_eq_pack2 hdiv
  have hlt3 : pay < 2 ^ (3 * W) := by
    rw [Nat.shiftRight_eq_div_pow] at hhi
    by_contra hge
    have : 1 ≤ pay / 2 ^ (3 * W) := (Nat.le_div_iff_mul_le (Nat.two_pow_pos _)).mpr (by omega)
    omega
  have hq : pay / 2 ^ (2 * W) < 2 ^ W := by
    rw [show 3 * W = 2 * W + W by omega, pow_add] at hlt3
    exact Nat.div_lt_of_lt_mul hlt3
  have hf2 : getField W pay 2 = pay / 2 ^ (2 * W) := by
    unfold getField; rw [and_pow_two_sub_one, Nat.shiftRight_eq_div_pow, Nat.mod_eq_of_lt hq]
  have hf0 : getField W (pay % 2 ^ (2 * W)) 0 = getField W pay 0 := by
    unfold getField; simp only [Nat.zero_mul, Nat.shiftRight_zero, and_pow_two_sub_one]
    have hdvd : 2 ^ W ∣ 2 ^ (2 * W) := Nat.pow_dvd_pow 2 (by omega)
    exact Nat.mod_mod_of_dvd pay hdvd
  have hf1 : getField W (pay % 2 ^ (2 * W)) 1 = getField W pay 1 := by
    unfold getField; simp only [one_mul, and_pow_two_sub_one, Nat.shiftRight_eq_div_pow]
    rw [show 2 * W = W + W by omega, pow_add, Nat.mod_mul_left_div_self, Nat.mod_mod]
  rw [hf0, hf1] at h2
  change pay = pack2 W (getField W pay 0) (getField W pay 1) + (getField W pay 2 <<< (2 * W))
  rw [← h2, hf2, Nat.shiftLeft_eq, Nat.mul_comm (pay / 2 ^ (2 * W)), Nat.mod_add_div]

/-- Layer of each gate tag (`0..25`), bounded by `D = 12`. -/
def satLayerTag (tag : ℕ) : Fin 13 :=
  match tag with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨2, by decide⟩
  | 8 => ⟨2, by decide⟩
  | 9 => ⟨2, by decide⟩
  | 10 => ⟨2, by decide⟩
  | 11 => ⟨3, by decide⟩
  | 12 => ⟨3, by decide⟩
  | 13 => ⟨3, by decide⟩
  | 14 => ⟨4, by decide⟩
  | 15 => ⟨5, by decide⟩
  | 16 => ⟨5, by decide⟩
  | 17 => ⟨6, by decide⟩
  | 18 => ⟨7, by decide⟩
  | 19 => ⟨8, by decide⟩
  | 20 => ⟨9, by decide⟩
  | 21 => ⟨9, by decide⟩
  | 22 => ⟨10, by decide⟩
  | 23 => ⟨11, by decide⟩
  | 24 => ⟨12, by decide⟩
  | 25 => ⟨12, by decide⟩
  | _ => ⟨0, by decide⟩

/-- Gate kind of gate `g` in `satCircuit N`. -/
def satKind (N : ℕ) (g : Fin (satNumTags * 2 ^ satPayBits (satW N))) : GateKind N :=
  let W := satW N
  let tag := gateTag W g.val
  let pay := gatePay W g.val
  match tag with
  | 0 => .const false
  | 1 => .const true
  | 2 =>
      let i := getField W pay 0
      if hi : i < N then .input ⟨i, hi⟩ else .const false
  | 3 =>
      let a := getField W pay 0
      let b := getField W pay 1
      let c := getField W pay 2
      let k := getField W pay 3
      let gIn := getField W pay 4
      let gOut := getField W pay 5
      .const (decide (gIn ≤ W ∧ gOut ≤ W ∧ colSum W a b k + gIn = ((c >>> k) &&& 1) + 2 * gOut))
  | 4 => .notGate
  | 5 => .andGate
  | 6 => .orGate
  | 7 => .andGate
  | 8 => .andGate
  | 9 => .andGate
  | 10 => .andGate
  | 11 => .andGate
  | 12 => .orGate
  | 13 => .andGate
  | 14 => .orGate
  | 15 => .notGate
  | 16 => .orGate
  | 17 => .orGate
  | 18 => .andGate
  | 19 => .orGate
  | 20 => .orGate
  | 21 => .andGate
  | 22 => .notGate
  | 23 => .andGate
  | 24 => .orGate
  | 25 => .orGate
  | _ => .const false

/-- Wire relation `satWire N hVal gVal` (from `h` to `g`) in `satCircuit N`. -/
def satWire (N hVal gVal : ℕ) : Bool :=
  let W := satW N
  let B := satB W
  let shB := satShB W
  let hTag := gateTag W hVal
  let hPay := gatePay W hVal
  let gTag := gateTag W gVal
  let gPay := gatePay W gVal
  let h0 := getField W hPay 0
  let h1 := getField W hPay 1
  let h2 := getField W hPay 2
  let h3 := getField W hPay 3
  let h4 := getField W hPay 4
  let h5 := getField W hPay 5
  let g0 := getField W gPay 0
  let g1 := getField W gPay 1
  let g2 := getField W gPay 2
  let g3 := getField W gPay 3
  let g4 := getField W gPay 4
  let g5 := getField W gPay 5
  let hCar := hPay >>> (4 * W)
  let gCar := gPay >>> (4 * W)
  match gTag with
  | 4 => decide (hTag = 2 ∧ hPay = g0)
  | 5 =>
      if g3 < B then
        let j := h3 &&& (B - 1)
        decide (hTag = 3 ∧ hPay >>> (6 * W) = 0 ∧
          h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ (h3 >>> shB) = g3 ∧
          h4 = extractCarry W gCar j ∧ h5 = extractCarry W gCar (j + 1))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 6 =>
      decide (g3 < B ∧ hTag = 5 ∧
        h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ h3 = g3 ∧
        extractCarry W hCar 0 = g4 ∧ extractCarry W hCar B = g5)
  | 7 =>
      if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N then
        decide ((hTag = 2 ∧ hPay >>> W = 0 ∧
            ((1 ≤ h0 ∧ h0 ≤ g0) ∨ (2 * g0 + 2 ≤ h0 ∧ h0 ≤ 2 * g0 + g1 + 1))) ∨
          (hTag = 4 ∧ hPay >>> W = 0 ∧ (h0 = g0 + 1 ∨ h0 = 2 * g0 + g1 + 2)))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 8 =>
      decide (hTag = 4 ∧ hPay >>> W = 0 ∧ 2 * g0 + g1 + 3 ≤ h0 ∧ h0 < N)
  | 9 =>
      if 1 ≤ g1 ∧ g1 < g0 ∧ 2 * g0 + 2 ≤ N then
        decide ((hTag = 2 ∧ hPay >>> W = 0 ∧ g0 + 2 ≤ h0 ∧ h0 < g0 + 2 + g1) ∨
          (hTag = 4 ∧ hPay >>> W = 0 ∧ h0 = g0 + 2 + g1))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 10 =>
      let r := g4 / 2
      let s := g4 % 2
      let posTail := 2 * g0 + g1 + 3
      let posLit := g0 + 2 + (g2 + 1) + g3 + r * (g2 + 1)
      if 1 ≤ g1 ∧ posTail ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
          g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - posTail ∧
          (W ≤ g2 ∨ g5 >>> g2 = 0) then
        decide (hPay >>> W = 0 ∧
          ((hTag = 2 ∧ ((s = 1 ∧ (h0 = posLit ∨ h0 = posTail + g5)) ∨
              (posLit + 1 ≤ h0 ∧ h0 ≤ posLit + g2 ∧
                let bitPos := g2 - 1 - (h0 - (posLit + 1))
                bitPos < W ∧ ((g5 >>> bitPos) &&& 1) = 1))) ∨
           (hTag = 4 ∧ ((s = 0 ∧ (h0 = posLit ∨ h0 = posTail + g5)) ∨
              (posLit + 1 ≤ h0 ∧ h0 ≤ posLit + g2 ∧
                let bitPos := g2 - 1 - (h0 - (posLit + 1))
                (W ≤ bitPos ∨ ((g5 >>> bitPos) &&& 1) = 0))))))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 11 =>
      if extractCarry W gCar 0 = 0 ∧ extractCarry W gCar B = 0 then
        decide (hTag = 6 ∧ hPay >>> (6 * W) = 0 ∧
          h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ h3 < B ∧
          h4 = extractCarry W gCar h3 ∧ h5 = extractCarry W gCar (h3 + 1))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 12 =>
      decide (hTag = 10 ∧ hPay >>> (6 * W) = 0 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ h3 = g3)
  | 13 =>
      if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1 then
        decide ((hTag = 4 ∧ hPay = 0) ∨
          (hTag = 7 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g1) ∨
          (hTag = 8 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g1))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 14 =>
      decide (hTag = 11 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ h3 = 0)
  | 15 =>
      decide (hTag = 14 ∧ hPay >>> (3 * W) = 0 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2)
  | 16 =>
      decide (hTag = 14 ∧ hPay >>> (3 * W) = 0 ∧ h0 = g0 ∧ h2 = g1)
  | 17 =>
      decide ((hTag = 15 ∧ hPay >>> (3 * W) = 0 ∧ h0 = 3 * (g2 + 1) ∧ h1 = g3 ∧ h2 = g4) ∨
        (hTag = 12 ∧ hPay >>> (4 * W) = 0 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧ h3 = g4))
  | 18 =>
      if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) ≤ g0 ∧ 1 ≤ g2 ∧ g2 < g0 then
        decide ((hTag = 2 ∧ hPay = 0) ∨
          (hTag = 7 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g1) ∨
          (hTag = 9 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g2) ∨
          (hTag = 16 ∧ hPay >>> (2 * W) = 0 ∧ h0 = 3 * (g2 + 1) ∧ h1 = g0 - (g2 + 1)) ∨
          (hTag = 17 ∧ hPay >>> (5 * W) = 0 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧
            h3 < g0 ∧ h4 < g0 - (g2 + 1)))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 19 =>
      decide ((hTag = 13 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g1) ∨
        (hTag = 18 ∧ hPay >>> (3 * W) = 0 ∧ h0 = g0 ∧ h1 = g1))
  | 20 =>
      decide (hTag = 19 ∧ hPay >>> (2 * W) = 0)
  | 21 =>
      if 1 ≤ g0 ∧ g0 < 2 * g1 + g2 + 3 ∧ 2 * g1 + g2 + 3 ≤ N then
        decide ((hTag = 19 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g1 ∧ h1 = g2) ∨
          (hTag = 2 ∧ hPay >>> W = 0 ∧ h0 = g0))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 22 =>
      decide (hTag = 20 ∧ hPay = 0)
  | 23 =>
      if 1 ≤ g0 ∧ g0 ≤ N then
        decide ((hTag = 22 ∧ hPay = 0) ∨ (hTag = 2 ∧ hPay >>> W = 0 ∧ h0 = g0 - 1))
      else
        decide (hTag = 0 ∧ hPay = 0)
  | 24 =>
      if g0 = 0 then
        decide (hTag = 22 ∧ hPay = 0)
      else
        decide ((hTag = 23 ∧ hPay >>> W = 0 ∧ h0 = g0) ∨
          (hTag = 21 ∧ hPay >>> (3 * W) = 0 ∧ h0 = g0))
  | 25 =>
      if g0 = 0 then
        decide (hTag = 1 ∧ hPay = 0)
      else
        decide ((hTag = 22 ∧ hPay = 0) ∨
          (hTag = 19 ∧ hPay >>> (2 * W) = 0 ∧ g0 < 2 * h0 + h1 + 3 ∧ 2 * h0 + h1 + 3 ≤ N))
  | _ => false

private theorem of_ite_decide {p q r : Prop} [Decidable p] [Decidable q] [Decidable r]
    (h : (if p then decide q else decide r) = true) : q ∨ r := by
  by_cases hp : p
  · rw [if_pos hp] at h; exact Or.inl (of_decide_eq_true h)
  · rw [if_neg hp] at h; exact Or.inr (of_decide_eq_true h)

theorem satWire_layer (N hVal gVal : ℕ) (hw : satWire N hVal gVal = true) :
    (satLayerTag (gateTag (satW N) hVal)).val < (satLayerTag (gateTag (satW N) gVal)).val := by
  unfold satWire at hw
  dsimp only at hw
  generalize hgt : gateTag (satW N) gVal = gt at hw ⊢
  generalize hht : gateTag (satW N) hVal = ht at hw ⊢
  match gt with
  | 0 | 1 | 2 | 3 => cases hw
  | 4 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 5 =>
    rcases of_ite_decide hw with hw' | hw' <;> (rw [hw'.1]; decide)
  | 6 =>
    have hw' := of_decide_eq_true hw; rw [hw'.2.1]; decide
  | 7 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 8 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 9 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 10 =>
    rcases of_ite_decide hw with ⟨_, ⟨rfl, _⟩ | ⟨rfl, _⟩⟩ | ⟨rfl, _⟩ <;> decide
  | 11 =>
    rcases of_ite_decide hw with hw' | hw' <;> (rw [hw'.1]; decide)
  | 12 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 13 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 14 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 15 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 16 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 17 =>
    rcases of_decide_eq_true hw with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> decide
  | 18 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 19 =>
    rcases of_decide_eq_true hw with ⟨rfl, _⟩ | ⟨rfl, _⟩ <;> decide
  | 20 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 21 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 22 =>
    have hw' := of_decide_eq_true hw; rw [hw'.1]; decide
  | 23 =>
    rcases of_ite_decide hw with (⟨rfl, _⟩ | ⟨rfl, _⟩) | ⟨rfl, _⟩ <;> decide
  | 24 =>
    rcases of_ite_decide hw with ⟨rfl, _⟩ | (⟨rfl, _⟩ | ⟨rfl, _⟩) <;> decide
  | 25 =>
    rcases of_ite_decide hw with ⟨rfl, _⟩ | (⟨rfl, _⟩ | ⟨rfl, _⟩) <;> decide
  | n + 26 => cases hw

/-- The concrete depth-12 layered circuit computing `f_SAT` on inputs of length `N`. -/
def satCircuit (N : ℕ) : LayeredCircuit N 12 where
  size := satNumTags * 2 ^ satPayBits (satW N)
  maxOut := N + 1
  kind := satKind N
  layer := fun g => satLayerTag (gateTag (satW N) g.val)
  wire := fun h g => satWire N h.val g.val
  wire_layer := fun g h hw => satWire_layer N h.val g.val hw
  valGate := fun i =>
    ⟨mkGate (satW N) 24 i.val,
      mkGate_lt_size (by decide)
        (lt_of_lt_of_le (lt_trans i.isLt (show N + 1 < 2 ^ satW N by have := two_pow_satW_gt N; omega))
          (by simpa [one_mul] using pow_le_payBits (W := satW N) (k := 1) (by omega)))⟩
  maskGate := fun i =>
    ⟨mkGate (satW N) 25 i.val,
      mkGate_lt_size (by decide)
        (lt_of_lt_of_le (lt_trans i.isLt (show N + 1 < 2 ^ satW N by have := two_pow_satW_gt N; omega))
          (by simpa [one_mul] using pow_le_payBits (W := satW N) (k := 1) (by omega)))⟩

/-- Helper to construct a `Fin (satCircuit N).size` gate from `(tag, pay)`. -/
def mkFinGate (N tag pay : ℕ) (htag : tag < satNumTags)
    (hpay : pay < 2 ^ satPayBits (satW N)) : Fin (satCircuit N).size :=
  ⟨mkGate (satW N) tag pay, mkGate_lt_size htag hpay⟩

@[simp] theorem mkFinGate_val (N tag pay : ℕ) (htag : tag < satNumTags)
    (hpay : pay < 2 ^ satPayBits (satW N)) :
    (mkFinGate N tag pay htag hpay).val = mkGate (satW N) tag pay := rfl

private theorem satCircuit_kind (N : ℕ) (g : Fin (satCircuit N).size) :
    (satCircuit N).kind g = satKind N g := rfl

private theorem lt_two_pow_satW {N i : ℕ} (hi : i < N + 1) : i < 2 ^ satW N :=
  lt_trans hi (by have := two_pow_satW_gt N; omega)

private theorem lt_payBits_of_lt_W {W x : ℕ} (hx : x < 2 ^ W) : x < 2 ^ satPayBits W :=
  lt_of_lt_of_le hx (by simpa [one_mul] using pow_le_payBits (W := W) (k := 1) (by omega))

private theorem shr_W_eq_zero {W x : ℕ} (hx : x < 2 ^ W) : x >>> W = 0 := by
  rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_eq_of_lt hx

private theorem satWire_eq_4 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 4) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 2 ∧
        gatePay (satW N) hVal = getField (satW N) (gatePay (satW N) gVal) 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_5 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 5) :
    satWire N hVal gVal =
      if getField (satW N) (gatePay (satW N) gVal) 3 < satB (satW N) then
        decide (gateTag (satW N) hVal = 3 ∧ gatePay (satW N) hVal >>> (6 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
          getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
          (getField (satW N) (gatePay (satW N) hVal) 3 >>> satShB (satW N)) = getField (satW N) (gatePay (satW N) gVal) 3 ∧
          getField (satW N) (gatePay (satW N) hVal) 4 =
            extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N))
              (getField (satW N) (gatePay (satW N) hVal) 3 &&& (satB (satW N) - 1)) ∧
          getField (satW N) (gatePay (satW N) hVal) 5 =
            extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N))
              ((getField (satW N) (gatePay (satW N) hVal) 3 &&& (satB (satW N) - 1)) + 1))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_6 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 6) :
    satWire N hVal gVal =
      decide (getField (satW N) (gatePay (satW N) gVal) 3 < satB (satW N) ∧
        gateTag (satW N) hVal = 5 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
        getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
        getField (satW N) (gatePay (satW N) hVal) 3 = getField (satW N) (gatePay (satW N) gVal) 3 ∧
        extractCarry (satW N) (gatePay (satW N) hVal >>> (4 * satW N)) 0 = getField (satW N) (gatePay (satW N) gVal) 4 ∧
        extractCarry (satW N) (gatePay (satW N) hVal >>> (4 * satW N)) (satB (satW N)) = getField (satW N) (gatePay (satW N) gVal) 5) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_11 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 11) :
    satWire N hVal gVal =
      if extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N)) 0 = 0 ∧
         extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N)) (satB (satW N)) = 0 then
        decide (gateTag (satW N) hVal = 6 ∧ gatePay (satW N) hVal >>> (6 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
          getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
          getField (satW N) (gatePay (satW N) hVal) 3 < satB (satW N) ∧
          getField (satW N) (gatePay (satW N) hVal) 4 =
            extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N)) (getField (satW N) (gatePay (satW N) hVal) 3) ∧
          getField (satW N) (gatePay (satW N) hVal) 5 =
            extractCarry (satW N) (gatePay (satW N) gVal >>> (4 * satW N)) (getField (satW N) (gatePay (satW N) hVal) 3 + 1))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_14 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 14) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 11 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
        getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
        getField (satW N) (gatePay (satW N) hVal) 3 = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_15 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 15) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 14 ∧ gatePay (satW N) hVal >>> (3 * satW N) = 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
        getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_16 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 16) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 14 ∧ gatePay (satW N) hVal >>> (3 * satW N) = 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 1) := by
  unfold satWire; dsimp only; rw [ht]; rfl

theorem satCircuit_size_le (N : ℕ) :
    (satCircuit N).size ≤ (satNumTags * 32 ^ 14) * (N + 1) ^ 14 := by
  change satNumTags * 2 ^ (14 * satW N) ≤ (satNumTags * 32 ^ 14) * (N + 1) ^ 14
  have h1 : 2 ^ (14 * satW N) = (2 ^ satW N) ^ 14 := by rw [Nat.mul_comm, pow_mul]
  rw [h1]
  have h2 : (2 ^ satW N) ^ 14 ≤ (32 * (N + 1)) ^ 14 := Nat.pow_le_pow_left (two_pow_satW_le N) 14
  rw [mul_pow] at h2
  calc satNumTags * (2 ^ satW N) ^ 14
      ≤ satNumTags * (32 ^ 14 * (N + 1) ^ 14) := Nat.mul_le_mul_left _ h2
    _ = (satNumTags * 32 ^ 14) * (N + 1) ^ 14 := by ring

/-! ### Section 4b: Evaluation Correctness of `satCircuit` -/

theorem getField_zero_of_lt {W a : ℕ} (ha : a < 2 ^ W) : getField W a 0 = a := by
  unfold getField; rw [Nat.zero_mul, Nat.shiftRight_zero, and_pow_two_sub_one, Nat.mod_eq_of_lt ha]

theorem getField_pack2_0 {W a b : ℕ} (ha : a < 2 ^ W) : getField W (pack2 W a b) 0 = a := by
  unfold pack2
  have := getField_add_shift_hi (W := W) (lo := a) (hi := b) (idx := 0) (k := 1) (by simpa using ha) (by omega)
  simpa [getField_zero_of_lt ha] using this

theorem getField_pack2_1 {W a b : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) : getField W (pack2 W a b) 1 = b := by
  unfold pack2
  simpa using getField_add_shift_eq (W := W) (lo := a) (hi := b) (k := 1) (by simpa using ha) hb

theorem getField_pack3_0 {W a b c : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) : getField W (pack3 W a b c) 0 = a := by
  change getField W (pack2 W a b + (c <<< (2 * W))) 0 = a
  rw [getField_add_shift_hi (pack2_lt ha hb) (by omega), getField_pack2_0 ha]

theorem getField_pack3_1 {W a b c : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) : getField W (pack3 W a b c) 1 = b := by
  change getField W (pack2 W a b + (c <<< (2 * W))) 1 = b
  rw [getField_add_shift_hi (pack2_lt ha hb) (by omega), getField_pack2_1 ha hb]

theorem getField_pack3_2 {W a b c : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) : getField W (pack3 W a b c) 2 = c := by
  change getField W (pack2 W a b + (c <<< (2 * W))) 2 = c
  exact getField_add_shift_eq (pack2_lt ha hb) hc

theorem getField_pack4_0 {W a b c d : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) : getField W (pack4 W a b c d) 0 = a := by
  change getField W (pack3 W a b c + (d <<< (3 * W))) 0 = a
  rw [getField_add_shift_hi (pack3_lt ha hb hc) (by omega), getField_pack3_0 ha hb]

theorem getField_pack4_1 {W a b c d : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) : getField W (pack4 W a b c d) 1 = b := by
  change getField W (pack3 W a b c + (d <<< (3 * W))) 1 = b
  rw [getField_add_shift_hi (pack3_lt ha hb hc) (by omega), getField_pack3_1 ha hb]

theorem getField_pack4_2 {W a b c d : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) : getField W (pack4 W a b c d) 2 = c := by
  change getField W (pack3 W a b c + (d <<< (3 * W))) 2 = c
  rw [getField_add_shift_hi (pack3_lt ha hb hc) (by omega), getField_pack3_2 ha hb hc]

theorem getField_pack4_3 {W a b c d : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) : getField W (pack4 W a b c d) 3 = d := by
  change getField W (pack3 W a b c + (d <<< (3 * W))) 3 = d
  exact getField_add_shift_eq (pack3_lt ha hb hc) hd

theorem getField_pack5_0 {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (pack5 W a b c d e) 0 = a := by
  change getField W (pack4 W a b c d + (e <<< (4 * W))) 0 = a
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_0 ha hb hc]

theorem getField_pack5_1 {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (pack5 W a b c d e) 1 = b := by
  change getField W (pack4 W a b c d + (e <<< (4 * W))) 1 = b
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_1 ha hb hc]

theorem getField_pack5_2 {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (pack5 W a b c d e) 2 = c := by
  change getField W (pack4 W a b c d + (e <<< (4 * W))) 2 = c
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_2 ha hb hc]

theorem getField_pack5_3 {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (pack5 W a b c d e) 3 = d := by
  change getField W (pack4 W a b c d + (e <<< (4 * W))) 3 = d
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_3 ha hb hc hd]

theorem getField_pack5_4 {W a b c d e : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack5 W a b c d e) 4 = e := by
  change getField W (pack4 W a b c d + (e <<< (4 * W))) 4 = e
  exact getField_add_shift_eq (pack4_lt ha hb hc hd) he

theorem getField_pack6_0 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack6 W a b c d e f) 0 = a := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 0 = a
  rw [getField_add_shift_hi (pack5_lt ha hb hc hd he) (by omega), getField_pack5_0 ha hb hc hd]

theorem getField_pack6_1 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack6 W a b c d e f) 1 = b := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 1 = b
  rw [getField_add_shift_hi (pack5_lt ha hb hc hd he) (by omega), getField_pack5_1 ha hb hc hd]

theorem getField_pack6_2 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack6 W a b c d e f) 2 = c := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 2 = c
  rw [getField_add_shift_hi (pack5_lt ha hb hc hd he) (by omega), getField_pack5_2 ha hb hc hd]

theorem getField_pack6_3 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack6 W a b c d e f) 3 = d := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 3 = d
  rw [getField_add_shift_hi (pack5_lt ha hb hc hd he) (by omega), getField_pack5_3 ha hb hc hd]

theorem getField_pack6_4 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) :
    getField W (pack6 W a b c d e f) 4 = e := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 4 = e
  rw [getField_add_shift_hi (pack5_lt ha hb hc hd he) (by omega), getField_pack5_4 ha hb hc hd he]

theorem getField_pack6_5 {W a b c d e f : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) (he : e < 2 ^ W) (hf : f < 2 ^ W) :
    getField W (pack6 W a b c d e f) 5 = f := by
  change getField W (pack5 W a b c d e + (f <<< (5 * W))) 5 = f
  exact getField_add_shift_eq (pack5_lt ha hb hc hd he) hf

theorem packCar_shr {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    packCar W a b c d car >>> (4 * W) = car := by
  change (pack4 W a b c d + (car <<< (4 * W))) >>> (4 * W) = car
  exact shift_add_div_pow (pack4_lt ha hb hc hd)

theorem getField_packCar_0 {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (packCar W a b c d car) 0 = a := by
  change getField W (pack4 W a b c d + (car <<< (4 * W))) 0 = a
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_0 ha hb hc]

theorem getField_packCar_1 {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (packCar W a b c d car) 1 = b := by
  change getField W (pack4 W a b c d + (car <<< (4 * W))) 1 = b
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_1 ha hb hc]

theorem getField_packCar_2 {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (packCar W a b c d car) 2 = c := by
  change getField W (pack4 W a b c d + (car <<< (4 * W))) 2 = c
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_2 ha hb hc]

theorem getField_packCar_3 {W a b c d car : ℕ} (ha : a < 2 ^ W) (hb : b < 2 ^ W) (hc : c < 2 ^ W) (hd : d < 2 ^ W) :
    getField W (packCar W a b c d car) 3 = d := by
  change getField W (pack4 W a b c d + (car <<< (4 * W))) 3 = d
  rw [getField_add_shift_hi (pack4_lt ha hb hc hd) (by omega), getField_pack4_3 ha hb hc hd]

theorem eval_constFalse (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 0) : (satCircuit N).evalGate x g = false :=
  (satCircuit N).evalGate_const x (by simp [satCircuit, satKind, ht])

theorem eval_constTrue (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 1) : (satCircuit N).evalGate x g = true :=
  (satCircuit N).evalGate_const x (by simp [satCircuit, satKind, ht])

theorem eval_inputBit (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 2)
    (hi : getField (satW N) (gatePay (satW N) g.val) 0 < N) :
    (satCircuit N).evalGate x g = x ⟨getField (satW N) (gatePay (satW N) g.val) 0, hi⟩ :=
  (satCircuit N).evalGate_input x (by simp [satCircuit, satKind, ht, hi])

theorem eval_mulStep (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 3) :
    (satCircuit N).evalGate x g =
      decide (getField (satW N) (gatePay (satW N) g.val) 4 ≤ satW N ∧
        getField (satW N) (gatePay (satW N) g.val) 5 ≤ satW N ∧
        colSum (satW N) (getField (satW N) (gatePay (satW N) g.val) 0)
          (getField (satW N) (gatePay (satW N) g.val) 1)
          (getField (satW N) (gatePay (satW N) g.val) 3) +
          getField (satW N) (gatePay (satW N) g.val) 4 =
          ((getField (satW N) (gatePay (satW N) g.val) 2 >>>
            getField (satW N) (gatePay (satW N) g.val) 3) &&& 1) +
          2 * getField (satW N) (gatePay (satW N) g.val) 5) :=
  (satCircuit N).evalGate_const x (by simp [satCircuit, satKind, ht])

theorem eval_notInput (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 4)
    (hi : getField (satW N) (gatePay (satW N) g.val) 0 < N) :
    (satCircuit N).evalGate x g = !(x ⟨getField (satW N) (gatePay (satW N) g.val) 0, hi⟩) := by
  have hk : (satCircuit N).kind g = .notGate := by simp [satCircuit, satKind, ht]
  set W := satW N
  set i := getField W (gatePay W g.val) 0
  have hiW : i < 2 ^ satPayBits W :=
    lt_of_lt_of_le (getField_lt W _ 0) (by simpa [one_mul] using pow_le_payBits (W := W) (k := 1) (by omega))
  let h0 : Fin (satCircuit N).size := mkFinGate N 2 i (by decide) hiW
  have huniq : ∀ h : Fin (satCircuit N).size, (satCircuit N).wire h g = true ↔ h = h0 := by
    intro h
    change satWire N h.val g.val = true ↔ h = h0
    rw [satWire_eq_4 ht, decide_eq_true_eq]
    constructor
    · rintro ⟨hht, hhp⟩
      apply Fin.ext
      change h.val = mkGate W 2 i
      rw [← mkGate_reconstruct W h.val, hht, hhp]
    · rintro rfl
      exact ⟨gateTag_mkGate hiW, gatePay_mkGate hiW⟩
  rw [(satCircuit N).evalGate_notGate_unique x hk huniq]
  have hh0t : gateTag W h0.val = 2 := gateTag_mkGate hiW
  have hh0f : getField W (gatePay W h0.val) 0 = i := by
    rw [mkFinGate_val, gatePay_mkGate hiW, getField_zero_of_lt (getField_lt W _ 0)]
  have hev := eval_inputBit N x h0 hh0t (by rw [hh0f]; exact hi)
  rw [hev]; congr 2; exact Fin.ext hh0f

theorem eval_mulBlockCheck (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 5) :
    (satCircuit N).evalGate x g = true ↔
      getField (satW N) (gatePay (satW N) g.val) 3 < satB (satW N) ∧
      ∀ j < satB (satW N),
        extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) j ≤ satW N ∧
        extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) (j + 1) ≤ satW N ∧
        colSum (satW N) (getField (satW N) (gatePay (satW N) g.val) 0)
          (getField (satW N) (gatePay (satW N) g.val) 1)
          ((getField (satW N) (gatePay (satW N) g.val) 3 <<< satShB (satW N)) + j) +
          extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) j =
          ((getField (satW N) (gatePay (satW N) g.val) 2 >>>
            ((getField (satW N) (gatePay (satW N) g.val) 3 <<< satShB (satW N)) + j)) &&& 1) +
          2 * extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) (j + 1) := by
  have hk : (satCircuit N).kind g = .andGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  set t := getField W p 3; set car := p >>> (4 * W)
  have hW5 : 5 ≤ W := satW_ge_five N
  rw [(satCircuit N).evalGate_andGate x hk]
  constructor
  · intro hall
    by_cases htB : t < satB W
    · refine ⟨htB, fun j hj => ?_⟩
      set k := (t <<< satShB W) + j
      set gIn := extractCarry W car j
      set gOut := extractCarry W car (j + 1)
      have hjB : j < 2 ^ satShB W := by rwa [← satB_eq_pow]
      have hklt : k < 2 ^ W := by
        have hkB2 : k < satB W * satB W := by
          dsimp [k]; rw [Nat.shiftLeft_eq, ← satB_eq_pow]
          have : (t + 1) * satB W ≤ satB W * satB W := Nat.mul_le_mul_right _ htB
          rw [Nat.add_mul, one_mul] at this; omega
        exact lt_trans hkB2 (satB_sq_lt_two_pow hW5)
      have hgIn : gIn < 2 ^ W := lt_trans (extractCarry_lt W car j) (two_pow_satL_lt_two_pow hW5)
      have hgOut : gOut < 2 ^ W := lt_trans (extractCarry_lt W car (j + 1)) (two_pow_satL_lt_two_pow hW5)
      have ha : a < 2 ^ W := getField_lt W p 0
      have hb : b < 2 ^ W := getField_lt W p 1
      have hc : c < 2 ^ W := getField_lt W p 2
      have hpay6 : pack6 W a b c k gIn gOut < 2 ^ (6 * W) := pack6_lt ha hb hc hklt hgIn hgOut
      have hpayLt : pack6 W a b c k gIn gOut < 2 ^ satPayBits W :=
        lt_of_lt_of_le hpay6 (pow_le_payBits (by omega))
      let h : Fin (satCircuit N).size := mkFinGate N 3 (pack6 W a b c k gIn gOut) (by decide) hpayLt
      have hwire : (satCircuit N).wire h g = true := by
        change satWire N h.val g.val = true
        rw [satWire_eq_5 ht, if_pos htB, decide_eq_true_eq, mkFinGate_val,
          gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
        have hk_shr : k >>> satShB W = t := by
          dsimp [k]
          rw [Nat.shiftRight_eq_div_pow, Nat.shiftLeft_eq,
            Nat.mul_comm t, Nat.mul_add_div (Nat.two_pow_pos _), Nat.div_eq_of_lt hjB, Nat.add_zero]
        have hk_and : k &&& (satB W - 1) = j := by
          dsimp [k]; rw [satB_eq_pow, Nat.and_two_pow_sub_one_eq_mod, Nat.shiftLeft_eq,
            Nat.mul_comm t, Nat.mul_add_mod, Nat.mod_eq_of_lt hjB]
        refine ⟨rfl, shr_eq_zero_of_lt hpay6, getField_pack6_0 ha hb hc hklt hgIn,
          getField_pack6_1 ha hb hc hklt hgIn, getField_pack6_2 ha hb hc hklt hgIn, ?_, ?_, ?_⟩
        · rw [getField_pack6_3 ha hb hc hklt hgIn]; exact hk_shr
        · rw [getField_pack6_4 ha hb hc hklt hgIn, getField_pack6_3 ha hb hc hklt hgIn, hk_and]
        · rw [getField_pack6_5 ha hb hc hklt hgIn hgOut, getField_pack6_3 ha hb hc hklt hgIn, hk_and]
      have hev := hall h hwire
      rw [eval_mulStep N x h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
        getField_pack6_0 ha hb hc hklt hgIn, getField_pack6_1 ha hb hc hklt hgIn,
        getField_pack6_2 ha hb hc hklt hgIn, getField_pack6_3 ha hb hc hklt hgIn,
        getField_pack6_4 ha hb hc hklt hgIn, getField_pack6_5 ha hb hc hklt hgIn hgOut] at hev
      exact of_decide_eq_true hev
    · let h0 : Fin (satCircuit N).size := mkFinGate N 0 0 (by decide) (Nat.two_pow_pos _)
      have hwire : (satCircuit N).wire h0 g = true := by
        change satWire N h0.val g.val = true
        rw [satWire_eq_5 ht, if_neg htB, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hwire
      rw [eval_constFalse N x h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨htB, hsteps⟩ h hwire
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_5 ht, if_pos htB, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1, hh2, hh3, hh4, hh5⟩
    rw [eval_mulStep N x h hht]
    set k := getField W (gatePay W h.val) 3
    set j := k &&& (satB W - 1)
    have hjB : j < satB W := by
      dsimp [j]; rw [satB_eq_pow, Nat.and_two_pow_sub_one_eq_mod]
      exact Nat.mod_lt k (Nat.two_pow_pos _)
    have hkeq : (t <<< satShB W) + j = k := by
      change (getField (satW N) (gatePay (satW N) g.val) 3 <<< satShB (satW N)) + j = k
      rw [← hh3]; dsimp [j]
      rw [Nat.shiftLeft_eq, Nat.shiftRight_eq_div_pow, satB_eq_pow, Nat.and_two_pow_sub_one_eq_mod,
        Nat.mul_comm, Nat.div_add_mod]
    rw [hh0, hh1, hh2, hh4, hh5, ← hkeq]
    exact decide_eq_true (hsteps j hjB)

theorem eval_mulBlockValid (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 6) :
    (satCircuit N).evalGate x g = true ↔
      getField (satW N) (gatePay (satW N) g.val) 3 < satB (satW N) ∧
      ∃ γ : ℕ → ℕ,
        γ 0 = getField (satW N) (gatePay (satW N) g.val) 4 ∧
        γ (satB (satW N)) = getField (satW N) (gatePay (satW N) g.val) 5 ∧
        ∀ j < satB (satW N),
          γ j ≤ satW N ∧ γ (j + 1) ≤ satW N ∧
          colSum (satW N) (getField (satW N) (gatePay (satW N) g.val) 0)
            (getField (satW N) (gatePay (satW N) g.val) 1)
            ((getField (satW N) (gatePay (satW N) g.val) 3 <<< satShB (satW N)) + j) + γ j =
            ((getField (satW N) (gatePay (satW N) g.val) 2 >>>
              ((getField (satW N) (gatePay (satW N) g.val) 3 <<< satShB (satW N)) + j)) &&& 1) +
            2 * γ (j + 1) := by
  have hk : (satCircuit N).kind g = .orGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  set t := getField W p 3; set gStart := getField W p 4; set gEnd := getField W p 5
  have hW5 : 5 ≤ W := satW_ge_five N
  rw [(satCircuit N).evalGate_orGate x hk]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_6 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨htB, hht, hh0, hh1, hh2, hh3, hst, hen⟩
    rw [eval_mulBlockCheck N x h hht] at hev
    rw [hh0, hh1, hh2, hh3] at hev
    exact ⟨htB, fun j => extractCarry W (gatePay W h.val >>> (4 * W)) j, hst, hen, hev.2⟩
  · rintro ⟨htB, γ, hγ0, hγB, hsteps⟩
    have hγL : ∀ j ≤ satB W, γ j < 2 ^ satL W := by
      intro j hj
      by_cases hj0 : j < satB W
      · exact lt_of_le_of_lt (hsteps j hj0).1 (satL_spec W)
      · have hjeq : j = satB W := by omega
        have hBpos : 0 < satB W := by rw [satB_eq_pow]; exact Nat.two_pow_pos _
        have hlast := (hsteps (satB W - 1) (by omega)).2.1
        rw [Nat.sub_add_cancel hBpos] at hlast
        rw [hjeq]; exact lt_of_le_of_lt hlast (satL_spec W)
    set car := packCarries W γ
    have hcarLt : car < 2 ^ (10 * W) := packCarries_lt hW5 hγL
    have ha : a < 2 ^ W := getField_lt W p 0
    have hb : b < 2 ^ W := getField_lt W p 1
    have hc : c < 2 ^ W := getField_lt W p 2
    have htLt : t < 2 ^ W := getField_lt W p 3
    have hpayLt : packCar W a b c t car < 2 ^ satPayBits W := packCar_lt ha hb hc htLt hcarLt
    let h : Fin (satCircuit N).size := mkFinGate N 5 (packCar W a b c t car) (by decide) hpayLt
    refine ⟨h, ?_, ?_⟩
    · change satWire N h.val g.val = true
      rw [satWire_eq_6 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt,
        gatePay_mkGate hpayLt, getField_packCar_0 ha hb hc htLt, getField_packCar_1 ha hb hc htLt,
        getField_packCar_2 ha hb hc htLt, getField_packCar_3 ha hb hc htLt,
        packCar_shr ha hb hc htLt]
      exact ⟨htB, rfl, rfl, rfl, rfl, rfl,
        by rw [extractCarry_packCarries hγL (Nat.zero_le _), hγ0],
        by rw [extractCarry_packCarries hγL le_rfl, hγB]⟩
    · rw [eval_mulBlockCheck N x h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
        getField_packCar_0 ha hb hc htLt, getField_packCar_1 ha hb hc htLt,
        getField_packCar_2 ha hb hc htLt, getField_packCar_3 ha hb hc htLt,
        packCar_shr ha hb hc htLt]
      refine ⟨htB, fun j hj => ?_⟩
      have hj' : j < satB W := hj
      rw [extractCarry_packCarries hγL (by omega), extractCarry_packCarries hγL (by omega)]
      exact hsteps j hj'

theorem eval_mulGlobalCheck (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 11) :
    (satCircuit N).evalGate x g = true ↔
      extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) 0 = 0 ∧
      extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) (satB (satW N)) = 0 ∧
      ∀ t < satB (satW N), ∃ γ : ℕ → ℕ,
        γ 0 = extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) t ∧
        γ (satB (satW N)) = extractCarry (satW N) (gatePay (satW N) g.val >>> (4 * satW N)) (t + 1) ∧
        ∀ j < satB (satW N),
          γ j ≤ satW N ∧ γ (j + 1) ≤ satW N ∧
          colSum (satW N) (getField (satW N) (gatePay (satW N) g.val) 0)
            (getField (satW N) (gatePay (satW N) g.val) 1) ((t <<< satShB (satW N)) + j) + γ j =
            ((getField (satW N) (gatePay (satW N) g.val) 2 >>> ((t <<< satShB (satW N)) + j)) &&& 1) +
            2 * γ (j + 1) := by
  have hk : (satCircuit N).kind g = .andGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  set car := p >>> (4 * W)
  have hW5 : 5 ≤ W := satW_ge_five N
  rw [(satCircuit N).evalGate_andGate x hk]
  constructor
  · intro hall
    by_cases hbd : extractCarry W car 0 = 0 ∧ extractCarry W car (satB W) = 0
    · refine ⟨hbd.1, hbd.2, fun t htB => ?_⟩
      have ha : a < 2 ^ W := getField_lt W p 0
      have hb : b < 2 ^ W := getField_lt W p 1
      have hc : c < 2 ^ W := getField_lt W p 2
      have htLt : t < 2 ^ W := lt_trans (lt_of_lt_of_le htB (Nat.le_mul_of_pos_right _ (by rw [satB_eq_pow]; exact Nat.two_pow_pos _))) (satB_sq_lt_two_pow hW5)
      have hg0 : extractCarry W car t < 2 ^ W := lt_trans (extractCarry_lt W car t) (two_pow_satL_lt_two_pow hW5)
      have hg1 : extractCarry W car (t + 1) < 2 ^ W := lt_trans (extractCarry_lt W car (t + 1)) (two_pow_satL_lt_two_pow hW5)
      have hpay6 : pack6 W a b c t (extractCarry W car t) (extractCarry W car (t + 1)) < 2 ^ (6 * W) :=
        pack6_lt ha hb hc htLt hg0 hg1
      have hpayLt : pack6 W a b c t (extractCarry W car t) (extractCarry W car (t + 1)) < 2 ^ satPayBits W :=
        lt_of_lt_of_le hpay6 (pow_le_payBits (by omega))
      let h : Fin (satCircuit N).size := mkFinGate N 6 _ (by decide) hpayLt
      have hwire : (satCircuit N).wire h g = true := by
        change satWire N h.val g.val = true
        rw [satWire_eq_11 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val,
          gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
        exact ⟨rfl, shr_eq_zero_of_lt hpay6, getField_pack6_0 ha hb hc htLt hg0,
          getField_pack6_1 ha hb hc htLt hg0, getField_pack6_2 ha hb hc htLt hg0,
          by rw [getField_pack6_3 ha hb hc htLt hg0]; exact htB,
          by rw [getField_pack6_4 ha hb hc htLt hg0, getField_pack6_3 ha hb hc htLt hg0],
          by rw [getField_pack6_5 ha hb hc htLt hg0 hg1, getField_pack6_3 ha hb hc htLt hg0]⟩
      have hev := hall h hwire
      rw [eval_mulBlockValid N x h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
        getField_pack6_0 ha hb hc htLt hg0, getField_pack6_1 ha hb hc htLt hg0,
        getField_pack6_2 ha hb hc htLt hg0, getField_pack6_3 ha hb hc htLt hg0,
        getField_pack6_4 ha hb hc htLt hg0, getField_pack6_5 ha hb hc htLt hg0 hg1] at hev
      exact hev.2
    · let h0 : Fin (satCircuit N).size := mkFinGate N 0 0 (by decide) (Nat.two_pow_pos _)
      have hwire : (satCircuit N).wire h0 g = true := by
        change satWire N h0.val g.val = true
        rw [satWire_eq_11 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hwire
      rw [eval_constFalse N x h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨h0, hB, hblocks⟩ h hwire
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_11 ht, if_pos ⟨h0, hB⟩, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1, hh2, hh3, hh4, hh5⟩
    rw [eval_mulBlockValid N x h hht]
    rw [hh0, hh1, hh2, hh4, hh5]
    exact ⟨hh3, hblocks _ hh3⟩

theorem eval_mulEq (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 14) :
    (satCircuit N).evalGate x g = true ↔
      getField (satW N) (gatePay (satW N) g.val) 0 *
        getField (satW N) (gatePay (satW N) g.val) 1 =
      getField (satW N) (gatePay (satW N) g.val) 2 := by
  have hk : (satCircuit N).kind g = .orGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  have hW5 : 5 ≤ W := satW_ge_five N
  have ha : a < 2 ^ W := getField_lt W p 0
  have hb : b < 2 ^ W := getField_lt W p 1
  have hc : c < 2 ^ W := getField_lt W p 2
  have hK : 2 * W ≤ satB W * satB W := Nat.le_of_lt (satB_sq_gt_two_W W)
  have hBpos : 0 < satB W := by rw [satB_eq_pow]; exact Nat.two_pow_pos _
  rw [(satCircuit N).evalGate_orGate x hk, mul_eq_iff_carry_chain ha hb hc hK]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_14 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, hh0, hh1, hh2, _⟩
    rw [eval_mulGlobalCheck N x h hht] at hev
    rw [hh0, hh1, hh2] at hev
    rcases hev with ⟨h0, hB, hblocks⟩
    let blk : (t : ℕ) → t < satB W → ℕ → ℕ := fun t htB => (hblocks t htB).choose
    have hblk : ∀ t (htB : t < satB W),
        blk t htB 0 = extractCarry W (gatePay W h.val >>> (4 * W)) t ∧
        blk t htB (satB W) = extractCarry W (gatePay W h.val >>> (4 * W)) (t + 1) ∧
        ∀ j < satB W,
          blk t htB j ≤ W ∧ blk t htB (j + 1) ≤ W ∧
          colSum W a b ((t <<< satShB W) + j) + blk t htB j =
            ((c >>> ((t <<< satShB W) + j)) &&& 1) + 2 * blk t htB (j + 1) :=
      fun t htB => (hblocks t htB).choose_spec
    let γ : ℕ → ℕ := fun k =>
      if hk : k < satB W * satB W then
        blk (k / satB W) (Nat.div_lt_of_lt_mul hk) (k % satB W)
      else 0
    refine ⟨γ, ?_, ?_, ?_⟩
    · have h0lt : 0 < satB W * satB W := Nat.mul_pos hBpos hBpos
      simp only [γ, h0lt, ↓reduceDIte, Nat.zero_div, Nat.zero_mod]
      rw [(hblk 0 hBpos).1, h0]
    · simp [γ]
    · intro k hklt
      set t := k / satB W
      set j := k % satB W
      have htB : t < satB W := Nat.div_lt_of_lt_mul hklt
      have hjB : j < satB W := Nat.mod_lt k hBpos
      have hdm : satB W * t + j = k := Nat.div_add_mod k (satB W)
      have hkeq : (t <<< satShB W) + j = k := by
        rw [Nat.shiftLeft_eq, ← satB_eq_pow, Nat.mul_comm]; exact hdm
      have hγk : γ k = blk t htB j := by simp only [γ, hklt, ↓reduceDIte]; rfl
      have hγk1 : γ (k + 1) = blk t htB (j + 1) := by
        by_cases hjlast : j + 1 < satB W
        · have hk1lt : k + 1 < satB W * satB W := by
            have h1 : (t + 1) * satB W ≤ satB W * satB W := Nat.mul_le_mul_right _ htB
            rw [Nat.add_mul, one_mul, Nat.mul_comm t] at h1; omega
          simp only [γ, hk1lt, ↓reduceDIte]
          have hk_eq : k + 1 = (j + 1) + satB W * t := by omega
          have hdiv1 : (k + 1) / satB W = t := by
            rw [hk_eq, Nat.add_mul_div_left _ _ hBpos, Nat.div_eq_of_lt hjlast, Nat.zero_add]
          have hmod1 : (k + 1) % satB W = j + 1 := by
            rw [hk_eq, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hjlast]
          simp only [hdiv1, hmod1]
        · have hjeq : j + 1 = satB W := by omega
          have hk1_eq : k + 1 = satB W * (t + 1) := by rw [Nat.mul_succ]; omega
          by_cases htlast : t + 1 < satB W
          · have hk1lt : k + 1 < satB W * satB W := by
              rw [hk1_eq]; exact Nat.mul_lt_mul_of_pos_left htlast hBpos
            simp only [γ, hk1lt, ↓reduceDIte]
            have hdiv1 : (k + 1) / satB W = t + 1 := by
              rw [hk1_eq, Nat.mul_div_cancel_left _ hBpos]
            have hmod1 : (k + 1) % satB W = 0 := by
              rw [hk1_eq, Nat.mul_mod_right]
            have h1 : blk ((k + 1) / satB W) (Nat.div_lt_of_lt_mul hk1lt) ((k + 1) % satB W) =
                blk (t + 1) htlast 0 := by simp only [hdiv1, hmod1]
            rw [h1, (hblk (t + 1) htlast).1, hjeq, (hblk t htB).2.1]
          · have hteq : t + 1 = satB W := by omega
            have hk1eq : k + 1 = satB W * satB W := by rw [hk1_eq, hteq]
            simp only [γ, hk1eq, lt_irrefl, ↓reduceDIte]
            rw [hjeq, (hblk t htB).2.1, hteq, hB]
      rw [hγk, hγk1]
      have hst := (hblk t htB).2.2 j hjB
      rw [hkeq] at hst
      exact hst
  · rintro ⟨γ, hγ0, hγK, hsteps⟩
    have hγL : ∀ t ≤ satB W, γ (t * satB W) < 2 ^ satL W := by
      intro t ht
      by_cases htB : t < satB W
      · have hlt : t * satB W < satB W * satB W := Nat.mul_lt_mul_of_pos_right htB hBpos
        exact lt_of_le_of_lt (hsteps _ hlt).1 (satL_spec W)
      · have hteq : t = satB W := by omega
        rw [hteq, hγK]; exact Nat.two_pow_pos _
    set car := packCarries W (fun t => γ (t * satB W))
    have hcarLt : car < 2 ^ (10 * W) := packCarries_lt hW5 hγL
    have h0Lt : 0 < 2 ^ W := Nat.two_pow_pos W
    have hpayLt : packCar W a b c 0 car < 2 ^ satPayBits W := packCar_lt ha hb hc h0Lt hcarLt
    let h : Fin (satCircuit N).size := mkFinGate N 11 (packCar W a b c 0 car) (by decide) hpayLt
    refine ⟨h, ?_, ?_⟩
    · change satWire N h.val g.val = true
      rw [satWire_eq_14 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt,
        gatePay_mkGate hpayLt, getField_packCar_0 ha hb hc h0Lt, getField_packCar_1 ha hb hc h0Lt,
        getField_packCar_2 ha hb hc h0Lt, getField_packCar_3 ha hb hc h0Lt]
      exact ⟨rfl, rfl, rfl, rfl, rfl⟩
    · rw [eval_mulGlobalCheck N x h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
        getField_packCar_0 ha hb hc h0Lt, getField_packCar_1 ha hb hc h0Lt,
        getField_packCar_2 ha hb hc h0Lt, packCar_shr ha hb hc h0Lt]
      refine ⟨by rw [extractCarry_packCarries hγL (Nat.zero_le _), Nat.zero_mul, hγ0],
        by rw [extractCarry_packCarries hγL le_rfl, hγK], fun t htB => ?_⟩
      have htB' : t < satB W := htB
      refine ⟨fun j => γ (t * satB W + j),
        by dsimp only; rw [extractCarry_packCarries hγL (by omega), Nat.add_zero],
        by dsimp only; rw [extractCarry_packCarries hγL (by omega), Nat.succ_mul],
        fun j hjB => ?_⟩
      have hjB' : j < satB W := hjB
      have hk_eq : (t <<< satShB W) + j = t * satB W + j := by
        rw [Nat.shiftLeft_eq, ← satB_eq_pow]
      have hklt : t * satB W + j < satB W * satB W := by
        have : (t + 1) * satB W ≤ satB W * satB W := Nat.mul_le_mul_right _ htB'
        rw [Nat.add_mul, one_mul] at this; omega
      change γ (t * satB W + j) ≤ W ∧ γ (t * satB W + (j + 1)) ≤ W ∧
        colSum W a b ((t <<< satShB W) + j) + γ (t * satB W + j) =
          ((c >>> ((t <<< satShB W) + j)) &&& 1) + 2 * γ (t * satB W + (j + 1))
      rw [hk_eq, show t * satB W + (j + 1) = (t * satB W + j) + 1 by omega]
      exact hsteps (t * satB W + j) hklt

theorem eval_notMulEq (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 15) :
    (satCircuit N).evalGate x g = true ↔
      getField (satW N) (gatePay (satW N) g.val) 0 *
        getField (satW N) (gatePay (satW N) g.val) 1 ≠
      getField (satW N) (gatePay (satW N) g.val) 2 := by
  have hk : (satCircuit N).kind g = .notGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  have ha := getField_lt W p 0; have hb := getField_lt W p 1; have hc := getField_lt W p 2
  have hp3 : pack3 W a b c < 2 ^ (3 * W) := pack3_lt ha hb hc
  have hpayLt : pack3 W a b c < 2 ^ satPayBits W := lt_of_lt_of_le hp3 (pow_le_payBits (by omega))
  let h0 : Fin (satCircuit N).size := mkFinGate N 14 (pack3 W a b c) (by decide) hpayLt
  have huniq : ∀ h : Fin (satCircuit N).size, (satCircuit N).wire h g = true ↔ h = h0 := by
    intro h
    change satWire N h.val g.val = true ↔ h = h0
    rw [satWire_eq_15 ht, decide_eq_true_eq]
    constructor
    · rintro ⟨hht, hhi, hh0, hh1, hh2⟩
      apply Fin.ext
      change h.val = mkGate W 14 (pack3 W a b c)
      rw [← mkGate_reconstruct W h.val, hht, pay_eq_pack3 hhi, hh0, hh1, hh2]
    · rintro rfl
      rw [mkFinGate_val, gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
      exact ⟨rfl, shr_eq_zero_of_lt hp3, getField_pack3_0 ha hb, getField_pack3_1 ha hb, getField_pack3_2 ha hb hc⟩
  rw [(satCircuit N).evalGate_notGate_unique x hk huniq]
  have hev := eval_mulEq N x h0 (gateTag_mkGate hpayLt)
  rw [mkFinGate_val, gatePay_mkGate hpayLt, getField_pack3_0 ha hb, getField_pack3_1 ha hb, getField_pack3_2 ha hb hc] at hev
  rw [Bool.not_eq_true']
  cases hval : (satCircuit N).evalGate x h0 <;> simp_all [a, b, c]

theorem eval_divides (N : ℕ) (x : Fin N → Bool) (g : Fin (satCircuit N).size)
    (ht : gateTag (satW N) g.val = 16)
    (hs : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 0) :
    (satCircuit N).evalGate x g = true ↔
      ∃ m, getField (satW N) (gatePay (satW N) g.val) 0 * m =
        getField (satW N) (gatePay (satW N) g.val) 1 := by
  have hk : (satCircuit N).kind g = .orGate := by simp [satCircuit, satKind, ht]
  set W := satW N; set p := gatePay W g.val
  set s := getField W p 0; set L := getField W p 1
  have hsLt := getField_lt W p 0; have hLLt := getField_lt W p 1
  rw [(satCircuit N).evalGate_orGate x hk]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_16 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh2⟩
    rw [eval_mulEq N x h hht] at hev
    rw [hh0, hh2] at hev
    exact ⟨getField W (gatePay W h.val) 1, hev⟩
  · rintro ⟨m, hm⟩
    have hmLt : m < 2 ^ W := by
      have : m ≤ s * m := Nat.le_mul_of_pos_left m hs
      omega
    have hp3 : pack3 W s m L < 2 ^ (3 * W) := pack3_lt hsLt hmLt hLLt
    have hpayLt : pack3 W s m L < 2 ^ satPayBits W := lt_of_lt_of_le hp3 (pow_le_payBits (by omega))
    let h : Fin (satCircuit N).size := mkFinGate N 14 (pack3 W s m L) (by decide) hpayLt
    refine ⟨h, ?_, ?_⟩
    · change satWire N h.val g.val = true
      rw [satWire_eq_16 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
      exact ⟨rfl, shr_eq_zero_of_lt hp3, getField_pack3_0 hsLt hmLt, getField_pack3_2 hsLt hmLt hLLt⟩
    · rw [eval_mulEq N x h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
        getField_pack3_0 hsLt hmLt, getField_pack3_1 hsLt hmLt, getField_pack3_2 hsLt hmLt hLLt]
      exact hm

private theorem satWire_eq_7 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 7) :
    satWire N hVal gVal =
      if 1 ≤ getField (satW N) (gatePay (satW N) gVal) 1 ∧
         2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 3 ≤ N then
        decide ((gateTag (satW N) hVal = 2 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            ((1 ≤ getField (satW N) (gatePay (satW N) hVal) 0 ∧ getField (satW N) (gatePay (satW N) hVal) 0 ≤ getField (satW N) (gatePay (satW N) gVal) 0) ∨
             (2 * getField (satW N) (gatePay (satW N) gVal) 0 + 2 ≤ getField (satW N) (gatePay (satW N) hVal) 0 ∧
              getField (satW N) (gatePay (satW N) hVal) 0 ≤ 2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 1))) ∨
          (gateTag (satW N) hVal = 4 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            (getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 + 1 ∨
             getField (satW N) (gatePay (satW N) hVal) 0 = 2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 2)))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_8 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 8) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 4 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
        2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 3 ≤
          getField (satW N) (gatePay (satW N) hVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 < N) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_9 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 9) :
    satWire N hVal gVal =
      if 1 ≤ getField (satW N) (gatePay (satW N) gVal) 1 ∧
         getField (satW N) (gatePay (satW N) gVal) 1 < getField (satW N) (gatePay (satW N) gVal) 0 ∧
         2 * getField (satW N) (gatePay (satW N) gVal) 0 + 2 ≤ N then
        decide ((gateTag (satW N) hVal = 2 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            getField (satW N) (gatePay (satW N) gVal) 0 + 2 ≤ getField (satW N) (gatePay (satW N) hVal) 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 < getField (satW N) (gatePay (satW N) gVal) 0 + 2 + getField (satW N) (gatePay (satW N) gVal) 1) ∨
          (gateTag (satW N) hVal = 4 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 + 2 + getField (satW N) (gatePay (satW N) gVal) 1))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_10 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 10) :
    satWire N hVal gVal =
      let W := satW N; let gPay := gatePay W gVal
      let g0 := getField W gPay 0; let g1 := getField W gPay 1; let g2 := getField W gPay 2
      let g3 := getField W gPay 3; let g4 := getField W gPay 4; let g5 := getField W gPay 5
      let r := g4 / 2; let s := g4 % 2
      let posTail := 2 * g0 + g1 + 3
      let posLit := g0 + 2 + (g2 + 1) + g3 + r * (g2 + 1)
      let hTag := gateTag W hVal; let hPay := gatePay W hVal; let h0 := getField W hPay 0
      if 1 ≤ g1 ∧ posTail ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
          g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - posTail ∧
          (W ≤ g2 ∨ g5 >>> g2 = 0) then
        decide (hPay >>> W = 0 ∧
          ((hTag = 2 ∧ ((s = 1 ∧ (h0 = posLit ∨ h0 = posTail + g5)) ∨
              (posLit + 1 ≤ h0 ∧ h0 ≤ posLit + g2 ∧
                let bitPos := g2 - 1 - (h0 - (posLit + 1))
                bitPos < W ∧ ((g5 >>> bitPos) &&& 1) = 1))) ∨
           (hTag = 4 ∧ ((s = 0 ∧ (h0 = posLit ∨ h0 = posTail + g5)) ∨
              (posLit + 1 ≤ h0 ∧ h0 ≤ posLit + g2 ∧
                let bitPos := g2 - 1 - (h0 - (posLit + 1))
                (W ≤ bitPos ∨ ((g5 >>> bitPos) &&& 1) = 0))))))
      else decide (hTag = 0 ∧ hPay = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_12 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 12) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 10 ∧ gatePay (satW N) hVal >>> (6 * satW N) = 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
        getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
        getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
        getField (satW N) (gatePay (satW N) hVal) 3 = getField (satW N) (gatePay (satW N) gVal) 3) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_13 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 13) :
    satWire N hVal gVal =
      if 1 ≤ getField (satW N) (gatePay (satW N) gVal) 1 ∧
         2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 3 ≤ N ∧
         N - (2 * getField (satW N) (gatePay (satW N) gVal) 0 + getField (satW N) (gatePay (satW N) gVal) 1 + 3) =
           satPadLen (getField (satW N) (gatePay (satW N) gVal) 0) (getField (satW N) (gatePay (satW N) gVal) 1) then
        decide ((gateTag (satW N) hVal = 4 ∧ gatePay (satW N) hVal = 0) ∨
          (gateTag (satW N) hVal = 7 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1) ∨
          (gateTag (satW N) hVal = 8 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_17 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 17) :
    satWire N hVal gVal =
      decide ((gateTag (satW N) hVal = 15 ∧ gatePay (satW N) hVal >>> (3 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = 3 * (getField (satW N) (gatePay (satW N) gVal) 2 + 1) ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 3 ∧
          getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 4) ∨
        (gateTag (satW N) hVal = 12 ∧ gatePay (satW N) hVal >>> (4 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
          getField (satW N) (gatePay (satW N) hVal) 2 = getField (satW N) (gatePay (satW N) gVal) 2 ∧
          getField (satW N) (gatePay (satW N) hVal) 3 = getField (satW N) (gatePay (satW N) gVal) 4)) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_18 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 18) :
    satWire N hVal gVal =
      let W := satW N; let gPay := gatePay W gVal
      let g0 := getField W gPay 0; let g1 := getField W gPay 1; let g2 := getField W gPay 2
      let hTag := gateTag W hVal; let hPay := gatePay W hVal
      let h0 := getField W hPay 0; let h1 := getField W hPay 1; let h2 := getField W hPay 2
      let h3 := getField W hPay 3; let h4 := getField W hPay 4
      if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) ≤ g0 ∧ 1 ≤ g2 ∧ g2 < g0 then
        decide ((hTag = 2 ∧ hPay = 0) ∨
          (hTag = 7 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g1) ∨
          (hTag = 9 ∧ hPay >>> (2 * W) = 0 ∧ h0 = g0 ∧ h1 = g2) ∨
          (hTag = 16 ∧ hPay >>> (2 * W) = 0 ∧ h0 = 3 * (g2 + 1) ∧ h1 = g0 - (g2 + 1)) ∨
          (hTag = 17 ∧ hPay >>> (5 * W) = 0 ∧ h0 = g0 ∧ h1 = g1 ∧ h2 = g2 ∧
            h3 < g0 ∧ h4 < g0 - (g2 + 1)))
      else decide (hTag = 0 ∧ hPay = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_19 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 19) :
    satWire N hVal gVal =
      decide ((gateTag (satW N) hVal = 13 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1) ∨
        (gateTag (satW N) hVal = 18 ∧ gatePay (satW N) hVal >>> (3 * satW N) = 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 ∧
          getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 1)) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_20 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 20) :
    satWire N hVal gVal =
      decide (gateTag (satW N) hVal = 19 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_21 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 21) :
    satWire N hVal gVal =
      if 1 ≤ getField (satW N) (gatePay (satW N) gVal) 0 ∧
         getField (satW N) (gatePay (satW N) gVal) 0 <
           2 * getField (satW N) (gatePay (satW N) gVal) 1 + getField (satW N) (gatePay (satW N) gVal) 2 + 3 ∧
         2 * getField (satW N) (gatePay (satW N) gVal) 1 + getField (satW N) (gatePay (satW N) gVal) 2 + 3 ≤ N then
        decide ((gateTag (satW N) hVal = 19 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 1 ∧
            getField (satW N) (gatePay (satW N) hVal) 1 = getField (satW N) (gatePay (satW N) gVal) 2) ∨
          (gateTag (satW N) hVal = 2 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_22 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 22) :
    satWire N hVal gVal = decide (gateTag (satW N) hVal = 20 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_23 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 23) :
    satWire N hVal gVal =
      if 1 ≤ getField (satW N) (gatePay (satW N) gVal) 0 ∧ getField (satW N) (gatePay (satW N) gVal) 0 ≤ N then
        decide ((gateTag (satW N) hVal = 22 ∧ gatePay (satW N) hVal = 0) ∨
          (gateTag (satW N) hVal = 2 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0 - 1))
      else decide (gateTag (satW N) hVal = 0 ∧ gatePay (satW N) hVal = 0) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_24 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 24) :
    satWire N hVal gVal =
      if getField (satW N) (gatePay (satW N) gVal) 0 = 0 then
        decide (gateTag (satW N) hVal = 22 ∧ gatePay (satW N) hVal = 0)
      else
        decide ((gateTag (satW N) hVal = 23 ∧ gatePay (satW N) hVal >>> satW N = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0) ∨
          (gateTag (satW N) hVal = 21 ∧ gatePay (satW N) hVal >>> (3 * satW N) = 0 ∧
            getField (satW N) (gatePay (satW N) hVal) 0 = getField (satW N) (gatePay (satW N) gVal) 0)) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem satWire_eq_25 {N hVal gVal : ℕ} (ht : gateTag (satW N) gVal = 25) :
    satWire N hVal gVal =
      if getField (satW N) (gatePay (satW N) gVal) 0 = 0 then
        decide (gateTag (satW N) hVal = 1 ∧ gatePay (satW N) hVal = 0)
      else
        decide ((gateTag (satW N) hVal = 22 ∧ gatePay (satW N) hVal = 0) ∨
          (gateTag (satW N) hVal = 19 ∧ gatePay (satW N) hVal >>> (2 * satW N) = 0 ∧
            getField (satW N) (gatePay (satW N) gVal) 0 <
              2 * getField (satW N) (gatePay (satW N) hVal) 0 + getField (satW N) (gatePay (satW N) hVal) 1 + 3 ∧
            2 * getField (satW N) (gatePay (satW N) hVal) 0 + getField (satW N) (gatePay (satW N) hVal) 1 + 3 ≤ N)) := by
  unfold satWire; dsimp only; rw [ht]; rfl

private theorem mk_inputBit_eval {z : Bits} {i : ℕ} (hi : i < z.length)
    (hiW : i < 2 ^ satPayBits (satW z.length)) :
    (satCircuit z.length).evalGate (bitsToInput z) (mkFinGate z.length 2 i (by decide) hiW) = z[i]'hi := by
  have hlt : i < 2 ^ satW z.length := lt_two_pow_satW (by omega)
  have hf0 : getField (satW z.length) (gatePay (satW z.length) (mkFinGate z.length 2 i (by decide) hiW).val) 0 = i := by
    rw [mkFinGate_val, gatePay_mkGate hiW, getField_zero_of_lt hlt]
  have hev := eval_inputBit z.length (bitsToInput z) (mkFinGate z.length 2 i (by decide) hiW)
    (gateTag_mkGate hiW) (by rw [hf0]; exact hi)
  rw [hev]; simp only [bitsToInput, hf0]

private theorem mk_notInput_eval {z : Bits} {i : ℕ} (hi : i < z.length)
    (hiW : i < 2 ^ satPayBits (satW z.length)) :
    (satCircuit z.length).evalGate (bitsToInput z) (mkFinGate z.length 4 i (by decide) hiW) = !(z[i]'hi) := by
  have hlt : i < 2 ^ satW z.length := lt_two_pow_satW (by omega)
  have hf0 : getField (satW z.length) (gatePay (satW z.length) (mkFinGate z.length 4 i (by decide) hiW).val) 0 = i := by
    rw [mkFinGate_val, gatePay_mkGate hiW, getField_zero_of_lt hlt]
  have hev := eval_notInput z.length (bitsToInput z) (mkFinGate z.length 4 i (by decide) hiW)
    (gateTag_mkGate hiW) (by rw [hf0]; exact hi)
  rw [hev]; simp only [bitsToInput, hf0]

theorem eval_hdrMatch (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 7) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      1 ≤ getField (satW z.length) (gatePay (satW z.length) g.val) 1 ∧
      ∃ x tail, x.length = getField (satW z.length) (gatePay (satW z.length) g.val) 0 ∧
        z.drop 1 = header x (getField (satW z.length) (gatePay (satW z.length) g.val) 1) ++ tail := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1
  rw [(satCircuit N).evalGate_andGate (bitsToInput z) hk]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ d ∧ 2 * n + d + 3 ≤ N
    · refine ⟨hbd.1, (parseHeader_bit_iff z n d hbd.1).mpr ⟨hbd.2, ?_, ?_, ?_, ?_⟩⟩
      · intro i hi1 hin
        have hiN : i < N := by omega
        have hiW : i < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : i < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate N 2 i (by decide) hiP
        have hw : (satCircuit N).wire h g = true := by
          change satWire N h.val g.val = true
          rw [satWire_eq_7 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          left; exact ⟨rfl, shr_W_eq_zero hiW, by rw [getField_zero_of_lt hiW]; left; exact ⟨hi1, hin⟩⟩
        have hev := hall h hw
        rw [mk_inputBit_eval hiN] at hev
        rw [List.getElem?_eq_getElem hiN, hev]
      · have hiN : n + 1 < N := by omega
        have hiW : n + 1 < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : n + 1 < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate N 4 (n + 1) (by decide) hiP
        have hw : (satCircuit N).wire h g = true := by
          change satWire N h.val g.val = true
          rw [satWire_eq_7 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          right; exact ⟨rfl, shr_W_eq_zero hiW, by rw [getField_zero_of_lt hiW]; left; rfl⟩
        have hev := hall h hw
        rw [mk_notInput_eval hiN, Bool.not_eq_true'] at hev
        rw [List.getElem?_eq_getElem hiN, hev]
      · intro i hi1 hi2
        have hiN : i < N := by omega
        have hiW : i < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : i < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate N 2 i (by decide) hiP
        have hw : (satCircuit N).wire h g = true := by
          change satWire N h.val g.val = true
          rw [satWire_eq_7 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          left; exact ⟨rfl, shr_W_eq_zero hiW, by rw [getField_zero_of_lt hiW]; right; exact ⟨hi1, hi2⟩⟩
        have hev := hall h hw
        rw [mk_inputBit_eval hiN] at hev
        rw [List.getElem?_eq_getElem hiN, hev]
      · have hiN : 2 * n + d + 2 < N := by omega
        have hiW : 2 * n + d + 2 < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : 2 * n + d + 2 < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate N 4 (2 * n + d + 2) (by decide) hiP
        have hw : (satCircuit N).wire h g = true := by
          change satWire N h.val g.val = true
          rw [satWire_eq_7 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          right; exact ⟨rfl, shr_W_eq_zero hiW, by rw [getField_zero_of_lt hiW]; right; rfl⟩
        have hev := hall h hw
        rw [mk_notInput_eval hiN, Bool.not_eq_true'] at hev
        rw [List.getElem?_eq_getElem hiN, hev]
    · let h0 := mkFinGate N 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit N).wire h0 g = true := by
        change satWire N h0.val g.val = true
        rw [satWire_eq_7 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse N _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hd1, hex⟩ h hwire
    obtain ⟨hlen, h1, h2, h3, h4⟩ := (parseHeader_bit_iff z n d hd1).mp hex
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_7 ht, if_pos ⟨hd1, hlen⟩, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, (⟨hi1, hin⟩ | ⟨hi1, hi2⟩)⟩ | ⟨hht, _, (heq | heq)⟩
    · have hiN : getField W (gatePay W h.val) 0 < N := by dsimp only [n, d, p, W] at *; omega
      rw [eval_inputBit N _ h hht hiN]; dsimp [bitsToInput]
      have hg := h1 _ hi1 hin; rw [List.getElem?_eq_getElem hiN] at hg; exact Option.some.inj hg
    · have hiN : getField W (gatePay W h.val) 0 < N := by dsimp only [n, d, p, W] at *; omega
      rw [eval_inputBit N _ h hht hiN]; dsimp [bitsToInput]
      have hg := h3 _ hi1 hi2; rw [List.getElem?_eq_getElem hiN] at hg; exact Option.some.inj hg
    · have hiN : getField W (gatePay W h.val) 0 < N := by dsimp only [n, d, p, W] at *; omega
      rw [eval_notInput N _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      have hg := h2; rw [← heq, List.getElem?_eq_getElem hiN] at hg; exact Option.some.inj hg
    · have hiN : getField W (gatePay W h.val) 0 < N := by dsimp only [n, d, p, W] at *; omega
      rw [eval_notInput N _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      have hg := h4; rw [← heq, List.getElem?_eq_getElem hiN] at hg; exact Option.some.inj hg

theorem eval_allZeroTail (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 8) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      isAllZero (z.drop (2 * getField (satW z.length) (gatePay (satW z.length) g.val) 0 +
        getField (satW z.length) (gatePay (satW z.length) g.val) 1 + 3)) = true := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1
  set posTail := 2 * n + d + 3
  rw [(satCircuit N).evalGate_andGate (bitsToInput z) hk]
  have hzero_iff : isAllZero (z.drop posTail) = true ↔ ∀ i, posTail ≤ i → (hi : i < N) → z[i] = false := by
    unfold isAllZero
    rw [List.all_eq_true]
    constructor
    · intro hall i hge hi
      have hmem : z[i] ∈ z.drop posTail := by
        have hlt : i - posTail < (z.drop posTail).length := by simp; omega
        have heq : (z.drop posTail)[i - posTail]'hlt = z[i] := by
          simp only [List.getElem_drop]; congr 1; omega
        rw [← heq]; exact List.getElem_mem hlt
      have hb := hall _ hmem
      simpa using hb
    · intro hall b hb
      rw [List.mem_iff_getElem] at hb
      rcases hb with ⟨k, hk, rfl⟩
      simp only [List.length_drop] at hk
      simp only [List.getElem_drop, Bool.not_eq_true']
      exact hall (posTail + k) (by omega) (by omega)
  rw [hzero_iff]
  constructor
  · intro hall i hge hi
    have hiW : i < 2 ^ W := lt_two_pow_satW (by omega)
    have hiP : i < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
    let h := mkFinGate N 4 i (by decide) hiP
    have hw : (satCircuit N).wire h g = true := by
      change satWire N h.val g.val = true
      rw [satWire_eq_8 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
        getField_zero_of_lt hiW]
      exact ⟨rfl, shr_W_eq_zero hiW, hge, hi⟩
    have hev := hall h hw
    rw [mk_notInput_eval hi, Bool.not_eq_true'] at hev
    exact hev
  · intro hall h hwire
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_8 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hge, hi⟩
    rw [eval_notInput N _ h hht hi, Bool.not_eq_true']
    exact hall _ hge hi

theorem eval_bHdrMatch (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 9)
    (h2n : 2 * getField (satW z.length) (gatePay (satW z.length) g.val) 0 + 2 ≤ z.length) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      1 ≤ getField (satW z.length) (gatePay (satW z.length) g.val) 1 ∧
      ∃ body, parseUnary ((z.drop (getField (satW z.length) (gatePay (satW z.length) g.val) 0 + 2)).take
        (getField (satW z.length) (gatePay (satW z.length) g.val) 0)) =
        some (getField (satW z.length) (gatePay (satW z.length) g.val) 1, body) := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set b := getField W p 1
  set x := (z.drop (n + 2)).take n
  have hxLen : x.length = n := by simp [x]; omega
  rw [(satCircuit z.length).evalGate_andGate (bitsToInput z) hk, parseUnary_bit_iff x b, hxLen]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ b ∧ b < n ∧ 2 * n + 2 ≤ z.length
    · refine ⟨hbd.1, hbd.2.1, ?_, ?_⟩
      · intro i hi
        have hiN : n + 2 + i < z.length := by omega
        have hiW : n + 2 + i < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : n + 2 + i < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate z.length 2 (n + 2 + i) (by decide) hiP
        have hw : (satCircuit z.length).wire h g = true := by
          change satWire z.length h.val g.val = true
          rw [satWire_eq_9 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          left; refine ⟨rfl, shr_W_eq_zero hiW, ?_, ?_⟩
          · rw [getField_zero_of_lt hiW]; dsimp only [n, b, p, W] at *; omega
          · rw [getField_zero_of_lt hiW]; dsimp only [n, b, p, W] at *; omega
        have hev := hall h hw
        rw [mk_inputBit_eval hiN] at hev
        simp only [x, List.getElem?_take_of_lt (by omega : i < n), List.getElem?_drop,
          List.getElem?_eq_getElem hiN, hev]
      · have hiN : n + 2 + b < z.length := by omega
        have hiW : n + 2 + b < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : n + 2 + b < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        let h := mkFinGate z.length 4 (n + 2 + b) (by decide) hiP
        have hw : (satCircuit z.length).wire h g = true := by
          change satWire z.length h.val g.val = true
          rw [satWire_eq_9 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
          right; exact ⟨rfl, shr_W_eq_zero hiW, by rw [getField_zero_of_lt hiW]⟩
        have hev := hall h hw
        rw [mk_notInput_eval hiN, Bool.not_eq_true'] at hev
        simp only [x, List.getElem?_take_of_lt hbd.2.1, List.getElem?_drop,
          List.getElem?_eq_getElem hiN, hev]
    · let h0 := mkFinGate z.length 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit z.length).wire h0 g = true := by
        change satWire z.length h0.val g.val = true
        rw [satWire_eq_9 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse z.length _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hb1, hbn, hones, hzero⟩ h hwire
    change satWire z.length h.val g.val = true at hwire
    rw [satWire_eq_9 ht, if_pos ⟨hb1, hbn, h2n⟩, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hge, hlt⟩ | ⟨hht, _, heq⟩
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [n, b, p, W] at *; omega
      rw [eval_inputBit z.length _ h hht hiN]; dsimp [bitsToInput]
      have ho := hones (getField W (gatePay W h.val) 0 - (n + 2)) (by dsimp only [n, b, p, W] at *; omega)
      simp only [x, List.getElem?_take_of_lt (by dsimp only [n, b, p, W] at *; omega : getField W (gatePay W h.val) 0 - (n + 2) < n),
        List.getElem?_drop, show n + 2 + (getField W (gatePay W h.val) 0 - (n + 2)) = getField W (gatePay W h.val) 0 by dsimp only [n, b, p, W] at *; omega,
        List.getElem?_eq_getElem hiN, Option.some.injEq] at ho
      exact ho
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [n, b, p, W] at *; omega
      rw [eval_notInput z.length _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      have heq' : getField W (gatePay W h.val) 0 = n + 2 + b := heq
      simp only [x, List.getElem?_take_of_lt hbn, List.getElem?_drop, ← heq',
        List.getElem?_eq_getElem hiN, Option.some.injEq] at hzero
      exact hzero

theorem eval_litMatch (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 10) :
    let W := satW z.length; let p := gatePay W g.val
    let n := getField W p 0; let d := getField W p 1; let b := getField W p 2
    let pos := getField W p 3; let rs := getField W p 4; let j := getField W p 5
    let r := rs / 2; let s := (rs % 2 == 1)
    let posTail := 2 * n + d + 3
    let body := ((z.drop (n + 2)).take n).drop (b + 1)
    let w := z.drop posTail
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ rs < 6 ∧
      pos + 3 * (b + 1) ≤ n - (b + 1) ∧ j < w.length ∧
      body[pos + r * (b + 1)]? = some s ∧
      w[j]? = some s ∧
      ofBitsMSB ((body.drop (pos + r * (b + 1) + 1)).take b) = j := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  dsimp only
  set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1; set b := getField W p 2
  set pos := getField W p 3; set rs := getField W p 4; set j := getField W p 5
  set r := rs / 2; set sBit := rs % 2; set s : Bool := (sBit == 1)
  set posTail := 2 * n + d + 3
  set posLit := n + 2 + (b + 1) + pos + r * (b + 1)
  set body := ((z.drop (n + 2)).take n).drop (b + 1)
  set w := z.drop posTail
  have hwLen : w.length = z.length - posTail := by simp [w]
  have hjW : j < 2 ^ W := getField_lt W p 5
  rw [(satCircuit z.length).evalGate_andGate (bitsToInput z) hk]
  have hbody_get : ∀ idx, posTail ≤ z.length → b < n → idx < n - (b + 1) →
      body[idx]? = z[n + 2 + (b + 1) + idx]? := by
    intro idx hpt hbn hidx
    simp only [body, List.getElem?_drop, List.getElem?_take_of_lt (by omega : b + 1 + idx < n)]
    congr 1; omega
  have hslice_len : ∀ (hpt : posTail ≤ z.length) (hbn : b < n) (hr : rs < 6) (hpos : pos + 3 * (b + 1) ≤ n - (b + 1)),
      ((body.drop (pos + r * (b + 1) + 1)).take b).length = b := by
    intro hpt hbn hr hpos
    have hr3 : r ≤ 2 := by dsimp [r]; omega
    have hblen : body.length = n - (b + 1) := by simp [body]; omega
    simp only [List.length_take, List.length_drop, hblen]
    have : r * (b + 1) ≤ 2 * (b + 1) := Nat.mul_le_mul_right _ hr3
    omega
  have hslice_get : ∀ (hpt : posTail ≤ z.length) (hbn : b < n) (hr : rs < 6) (hpos : pos + 3 * (b + 1) ≤ n - (b + 1))
      (off : ℕ) (hoff : off < b),
      ((body.drop (pos + r * (b + 1) + 1)).take b)[off]'(by rw [hslice_len hpt hbn hr hpos]; exact hoff) =
        z[posLit + 1 + off]'(by
          have hr3 : r ≤ 2 := by dsimp [r]; omega
          have : r * (b + 1) ≤ 2 * (b + 1) := Nat.mul_le_mul_right _ hr3
          dsimp [posLit, posTail] at *; omega) := by
    intro hpt hbn hr hpos off hoff
    have hr3 : r ≤ 2 := by dsimp [r]; omega
    have hrmul : r * (b + 1) ≤ 2 * (b + 1) := Nat.mul_le_mul_right _ hr3
    have hidxN : posLit + 1 + off < z.length := by dsimp [posLit, posTail] at *; omega
    have h1 := hbody_get (pos + r * (b + 1) + 1 + off) hpt hbn (by omega)
    have h2 : ((body.drop (pos + r * (b + 1) + 1)).take b)[off]? =
        body[pos + r * (b + 1) + 1 + off]? := by
      rw [List.getElem?_take_of_lt hoff, List.getElem?_drop]
    rw [h1, show n + 2 + (b + 1) + (pos + r * (b + 1) + 1 + off) = posLit + 1 + off by dsimp [posLit]; omega,
      List.getElem?_eq_getElem (by rw [hslice_len hpt hbn hr hpos]; exact hoff),
      List.getElem?_eq_getElem hidxN] at h2
    exact Option.some.inj h2
  constructor
  · intro hall
    by_cases hbd : 1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ rs < 6 ∧
        pos + 3 * (b + 1) ≤ n - (b + 1) ∧ j < z.length - posTail ∧ (W ≤ b ∨ j >>> b = 0)
    · rcases hbd with ⟨hd1, hpt, hb1, hbn, hrs6, hpos, hjlt, hjhi⟩
      have hr3 : r ≤ 2 := by dsimp [r]; omega
      have hrmul : r * (b + 1) ≤ 2 * (b + 1) := Nat.mul_le_mul_right _ hr3
      have hposLitN : posLit < z.length := by dsimp [posLit, posTail] at *; omega
      have hposTailJ : posTail + j < z.length := by omega
      have hcond : 1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ rs < 6 ∧
          pos + 3 * (b + 1) ≤ n - (b + 1) ∧ j < z.length - posTail ∧ (W ≤ b ∨ j >>> b = 0) :=
        ⟨hd1, hpt, hb1, hbn, hrs6, hpos, hjlt, hjhi⟩
      refine ⟨hd1, hpt, hb1, hbn, hrs6, hpos, by rw [hwLen]; exact hjlt, ?_, ?_, ?_⟩
      · -- body[pos + r*(b+1)]? = some s
        rw [hbody_get _ hpt hbn (by omega), show n + 2 + (b + 1) + (pos + r * (b + 1)) = posLit by dsimp [posLit]; omega,
          List.getElem?_eq_getElem hposLitN]
        have hiW : posLit < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : posLit < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        rcases Nat.mod_two_eq_zero_or_one rs with hs0 | hs1
        · let h := mkFinGate z.length 4 posLit (by decide) hiP
          have hw : (satCircuit z.length).wire h g = true := by
            change satWire z.length h.val g.val = true
            rw [satWire_eq_10 ht]; dsimp only
            rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
              getField_zero_of_lt hiW]
            exact ⟨shr_W_eq_zero hiW, Or.inr ⟨rfl, Or.inl ⟨hs0, Or.inl rfl⟩⟩⟩
          have hev := hall h hw
          rw [mk_notInput_eval hposLitN, Bool.not_eq_true'] at hev
          simp [s, sBit, hs0, hev]
        · let h := mkFinGate z.length 2 posLit (by decide) hiP
          have hw : (satCircuit z.length).wire h g = true := by
            change satWire z.length h.val g.val = true
            rw [satWire_eq_10 ht]; dsimp only
            rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
              getField_zero_of_lt hiW]
            exact ⟨shr_W_eq_zero hiW, Or.inl ⟨rfl, Or.inl ⟨hs1, Or.inl rfl⟩⟩⟩
          have hev := hall h hw
          rw [mk_inputBit_eval hposLitN] at hev
          simp [s, sBit, hs1, hev]
      · -- w[j]? = some s
        simp only [w, List.getElem?_drop, List.getElem?_eq_getElem hposTailJ]
        have hiW : posTail + j < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : posTail + j < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        rcases Nat.mod_two_eq_zero_or_one rs with hs0 | hs1
        · let h := mkFinGate z.length 4 (posTail + j) (by decide) hiP
          have hw : (satCircuit z.length).wire h g = true := by
            change satWire z.length h.val g.val = true
            rw [satWire_eq_10 ht]; dsimp only
            rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
              getField_zero_of_lt hiW]
            exact ⟨shr_W_eq_zero hiW, Or.inr ⟨rfl, Or.inl ⟨hs0, Or.inr rfl⟩⟩⟩
          have hev := hall h hw
          rw [mk_notInput_eval hposTailJ, Bool.not_eq_true'] at hev
          simp [s, sBit, hs0, hev]
        · let h := mkFinGate z.length 2 (posTail + j) (by decide) hiP
          have hw : (satCircuit z.length).wire h g = true := by
            change satWire z.length h.val g.val = true
            rw [satWire_eq_10 ht]; dsimp only
            rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
              getField_zero_of_lt hiW]
            exact ⟨shr_W_eq_zero hiW, Or.inl ⟨rfl, Or.inl ⟨hs1, Or.inr rfl⟩⟩⟩
          have hev := hall h hw
          rw [mk_inputBit_eval hposTailJ] at hev
          simp [s, sBit, hs1, hev]
      · -- ofBitsMSB = j
        rw [ofBitsMSB_eq_iff _ hjW]
        have hlen := hslice_len hpt hbn hrs6 hpos
        refine ⟨fun hlt => by rw [hlen] at hlt ⊢; exact hjhi.elim (fun hW => absurd hlt (not_lt_of_ge hW)) id, fun off hoff => ?_⟩
        have hoff' : off < b := by rw [hlen] at hoff; exact hoff
        rw [hslice_get hpt hbn hrs6 hpos off hoff']
        have hidxN : posLit + 1 + off < z.length := by dsimp [posLit, posTail] at *; omega
        have hiW : posLit + 1 + off < 2 ^ W := lt_two_pow_satW (by omega)
        have hiP : posLit + 1 + off < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
        dsimp only
        rw [hlen]
        set bitPos := b - 1 - off
        have hsub : posLit + 1 + off - (posLit + 1) = off := by omega
        by_cases hbpW : bitPos < W
        · simp only [hbpW, ↓reduceIte]
          rcases Nat.mod_two_eq_zero_or_one (j >>> bitPos) with hb0 | hb1
          · have hand0 : ((j >>> bitPos) &&& 1) = 0 := by rw [Nat.and_one_is_mod]; exact hb0
            let h := mkFinGate z.length 4 (posLit + 1 + off) (by decide) hiP
            have hw : (satCircuit z.length).wire h g = true := by
              change satWire z.length h.val g.val = true
              rw [satWire_eq_10 ht]; dsimp only
              rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
                getField_zero_of_lt hiW]
              refine ⟨shr_W_eq_zero hiW, Or.inr ⟨rfl, Or.inr ⟨by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, ?_⟩⟩⟩
              rw [hsub]; exact Or.inr hand0
            have hev := hall h hw
            rw [mk_notInput_eval hidxN, Bool.not_eq_true'] at hev
            rw [hev, hand0]; rfl
          · have hand1 : ((j >>> bitPos) &&& 1) = 1 := by rw [Nat.and_one_is_mod]; exact hb1
            let h := mkFinGate z.length 2 (posLit + 1 + off) (by decide) hiP
            have hw : (satCircuit z.length).wire h g = true := by
              change satWire z.length h.val g.val = true
              rw [satWire_eq_10 ht]; dsimp only
              rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
                getField_zero_of_lt hiW]
              refine ⟨shr_W_eq_zero hiW, Or.inl ⟨rfl, Or.inr ⟨by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, ?_⟩⟩⟩
              rw [hsub]; exact ⟨hbpW, hand1⟩
            have hev := hall h hw
            rw [mk_inputBit_eval hidxN] at hev
            rw [hev, hand1]; rfl
        · simp only [hbpW, ↓reduceIte]
          let h := mkFinGate z.length 4 (posLit + 1 + off) (by decide) hiP
          have hw : (satCircuit z.length).wire h g = true := by
            change satWire z.length h.val g.val = true
            rw [satWire_eq_10 ht]; dsimp only
            rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP,
              getField_zero_of_lt hiW]
            refine ⟨shr_W_eq_zero hiW, Or.inr ⟨rfl, Or.inr ⟨by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, by dsimp only [posLit, n, d, b, pos, rs, r, p, W] at *; omega, ?_⟩⟩⟩
            rw [hsub]; exact Or.inl (by dsimp only [bitPos, b, p, W] at *; omega)
          have hev := hall h hw
          rw [mk_notInput_eval hidxN, Bool.not_eq_true'] at hev
          exact hev
    · let h0 := mkFinGate z.length 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit z.length).wire h0 g = true := by
        change satWire z.length h0.val g.val = true
        rw [satWire_eq_10 ht]; dsimp only
        rw [if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse z.length _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hd1, hpt, hb1, hbn, hrs6, hpos, hjlt, hbody_s, hw_s, hmsb⟩ h hwire
    have hr3 : r ≤ 2 := by dsimp [r]; omega
    have hrmul : r * (b + 1) ≤ 2 * (b + 1) := Nat.mul_le_mul_right _ hr3
    have hposLitN : posLit < z.length := by dsimp [posLit, posTail] at *; omega
    have hposTailJ : posTail + j < z.length := by rw [hwLen] at hjlt; omega
    have hlen := hslice_len hpt hbn hrs6 hpos
    obtain ⟨hjhi, hbits⟩ := (ofBitsMSB_eq_iff _ hjW).mp hmsb
    have hcond : 1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ rs < 6 ∧
        pos + 3 * (b + 1) ≤ n - (b + 1) ∧ j < z.length - posTail ∧ (W ≤ b ∨ j >>> b = 0) := by
      refine ⟨hd1, hpt, hb1, hbn, hrs6, hpos, by rw [hwLen] at hjlt; exact hjlt, ?_⟩
      by_cases hWb : W ≤ b
      · exact Or.inl hWb
      · exact Or.inr (by have := hjhi (by rw [hlen]; omega); rwa [hlen] at this)
    change satWire z.length h.val g.val = true at hwire
    rw [satWire_eq_10 ht] at hwire; dsimp only at hwire
    rw [if_pos hcond, decide_eq_true_eq] at hwire
    rcases hwire with ⟨_, ⟨hht, ⟨hs1, heq | heq⟩ | ⟨hge, hle, hbpW, hand1⟩⟩ | ⟨hht, ⟨hs0, heq | heq⟩ | ⟨hge, hle, hbp0⟩⟩⟩
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, p, W] at *; omega
      rw [eval_inputBit z.length _ h hht hiN]; dsimp [bitsToInput]
      rw [hbody_get _ hpt hbn (by omega), show n + 2 + (b + 1) + (pos + r * (b + 1)) = posLit by dsimp [posLit]; omega,
        List.getElem?_eq_getElem hposLitN, Option.some.injEq] at hbody_s
      have : s = true := by dsimp only [s, sBit, rs, p, W] at *; rw [hs1]; rfl
      simpa [heq, this] using hbody_s
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, j, p, W] at *; omega
      rw [eval_inputBit z.length _ h hht hiN]; dsimp [bitsToInput]
      simp only [w, List.getElem?_drop, List.getElem?_eq_getElem hposTailJ, Option.some.injEq] at hw_s
      have : s = true := by dsimp only [s, sBit, rs, p, W] at *; rw [hs1]; rfl
      simpa [heq, this] using hw_s
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, p, W] at *; omega
      rw [eval_inputBit z.length _ h hht hiN]; dsimp [bitsToInput]
      let off := getField W (gatePay W h.val) 0 - (posLit + 1)
      have hoff : off < b := by dsimp only [off, posLit, n, d, b, pos, rs, r, p, W] at *; omega
      have hspec := hbits off (by rw [hlen]; exact hoff)
      rw [hslice_get hpt hbn hrs6 hpos off hoff] at hspec
      dsimp only at hspec; rw [hlen, if_pos hbpW, hand1] at hspec
      simpa [show posLit + 1 + off = getField W (gatePay W h.val) 0 by dsimp only [off, posLit, n, d, b, pos, rs, r, p, W] at *; omega] using hspec
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, p, W] at *; omega
      rw [eval_notInput z.length _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      rw [hbody_get _ hpt hbn (by omega), show n + 2 + (b + 1) + (pos + r * (b + 1)) = posLit by dsimp [posLit]; omega,
        List.getElem?_eq_getElem hposLitN, Option.some.injEq] at hbody_s
      have : s = false := by dsimp only [s, sBit, rs, p, W] at *; rw [hs0]; rfl
      simpa [heq, this] using hbody_s
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, j, p, W] at *; omega
      rw [eval_notInput z.length _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      simp only [w, List.getElem?_drop, List.getElem?_eq_getElem hposTailJ, Option.some.injEq] at hw_s
      have : s = false := by dsimp only [s, sBit, rs, p, W] at *; rw [hs0]; rfl
      simpa [heq, this] using hw_s
    · have hiN : getField W (gatePay W h.val) 0 < z.length := by dsimp only [posLit, posTail, n, d, b, pos, rs, r, p, W] at *; omega
      rw [eval_notInput z.length _ h hht hiN, Bool.not_eq_true']; dsimp [bitsToInput]
      let off := getField W (gatePay W h.val) 0 - (posLit + 1)
      have hoff : off < b := by dsimp only [off, posLit, n, d, b, pos, rs, r, p, W] at *; omega
      have hspec := hbits off (by rw [hlen]; exact hoff)
      rw [hslice_get hpt hbn hrs6 hpos off hoff] at hspec
      dsimp only at hspec; rw [hlen] at hspec
      have hval : z[posLit + 1 + off]'(by omega) = false := by
        rcases hbp0 with hgeW | hand0
        · rw [if_neg (by dsimp only [off, posLit, n, d, b, pos, rs, r, p, W] at *; omega)] at hspec; exact hspec
        · by_cases hbpW : b - 1 - off < W
          · rw [if_pos hbpW, hand0] at hspec; exact hspec
          · rw [if_neg hbpW] at hspec; exact hspec
      simpa [show posLit + 1 + off = getField W (gatePay W h.val) 0 by dsimp only [off, posLit, n, d, b, pos, rs, r, p, W] at *; omega] using hval

theorem eval_clauseAtPosSat (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 12) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let W := satW z.length; let p := gatePay W g.val
      let n := getField W p 0; let d := getField W p 1; let b := getField W p 2; let pos := getField W p 3
      let posTail := 2 * n + d + 3
      let body := ((z.drop (n + 2)).take n).drop (b + 1)
      let w := z.drop posTail
      1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ pos + 3 * (b + 1) ≤ n - (b + 1) ∧
      ∃ r < 3, ∃ s : Bool, ∃ j < w.length,
        body[pos + r * (b + 1)]? = some s ∧ w[j]? = some s ∧
        ofBitsMSB ((body.drop (pos + r * (b + 1) + 1)).take b) = j := by
  have hk : (satCircuit z.length).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  dsimp only
  set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1; set b := getField W p 2; set pos := getField W p 3
  rw [(satCircuit z.length).evalGate_orGate (bitsToInput z) hk]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire z.length h.val g.val = true at hwire
    rw [satWire_eq_12 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1, hh2, hh3⟩
    have hev' := (eval_litMatch z h hht).mp hev
    rw [hh0, hh1, hh2, hh3] at hev'
    rcases hev' with ⟨hd1, hpt, hb1, hbn, hrs6, hpos, hjlt, hbody, hw, hmsb⟩
    exact ⟨hd1, hpt, hb1, hbn, hpos, getField W (gatePay W h.val) 4 / 2, by dsimp only [W] at *; omega,
      (getField W (gatePay W h.val) 4 % 2 == 1), getField W (gatePay W h.val) 5, hjlt, hbody, hw, hmsb⟩
  · rintro ⟨hd1, hpt, hb1, hbn, hpos, r, hr3, s, j, hjlt, hbody, hw, hmsb⟩
    let rs := 2 * r + if s then 1 else 0
    have hrs6 : rs < 6 := by dsimp [rs]; cases s <;> simp <;> omega
    have hW5 : 5 ≤ W := satW_ge_five z.length
    have hrsW : rs < 2 ^ W := lt_of_lt_of_le hrs6 (by
      have : 2 ^ 5 ≤ 2 ^ W := Nat.pow_le_pow_right (by decide) hW5; omega)
    have hjW : j < 2 ^ W := by
      have hjN : j < z.length := by simp at hjlt; omega
      exact lt_two_pow_satW (by omega)
    have hnW := getField_lt W p 0; have hdW := getField_lt W p 1
    have hbW := getField_lt W p 2; have hposW := getField_lt W p 3
    have hp6 : pack6 W n d b pos rs j < 2 ^ (6 * W) := pack6_lt hnW hdW hbW hposW hrsW hjW
    have hpayLt : pack6 W n d b pos rs j < 2 ^ satPayBits W := lt_of_lt_of_le hp6 (pow_le_payBits (by omega))
    let h := mkFinGate z.length 10 (pack6 W n d b pos rs j) (by decide) hpayLt
    refine ⟨h, ?_, ?_⟩
    · change satWire z.length h.val g.val = true
      rw [satWire_eq_12 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
      exact ⟨rfl, shr_eq_zero_of_lt hp6, getField_pack6_0 hnW hdW hbW hposW hrsW,
        getField_pack6_1 hnW hdW hbW hposW hrsW, getField_pack6_2 hnW hdW hbW hposW hrsW,
        getField_pack6_3 hnW hdW hbW hposW hrsW⟩
    · apply (eval_litMatch z h (gateTag_mkGate hpayLt)).mpr
      rw [mkFinGate_val, gatePay_mkGate hpayLt, getField_pack6_0 hnW hdW hbW hposW hrsW,
        getField_pack6_1 hnW hdW hbW hposW hrsW, getField_pack6_2 hnW hdW hbW hposW hrsW,
        getField_pack6_3 hnW hdW hbW hposW hrsW, getField_pack6_4 hnW hdW hbW hposW hrsW,
        getField_pack6_5 hnW hdW hbW hposW hrsW hjW]
      have hdiv : rs / 2 = r := by dsimp [rs]; cases s <;> simp; omega
      have hmod : (rs % 2 == 1) = s := by dsimp [rs]; cases s <;> simp
      rw [hdiv, hmod]
      exact ⟨hd1, hpt, hb1, hbn, hrs6, hpos, hjlt, hbody, hw, hmsb⟩

theorem eval_clauseImp (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 17)
    (hb3 : 3 * (getField (satW z.length) (gatePay (satW z.length) g.val) 2 + 1) < 2 ^ satW z.length) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let W := satW z.length; let p := gatePay W g.val
      let n := getField W p 0; let d := getField W p 1; let b := getField W p 2
      let c := getField W p 3; let pos := getField W p 4
      let posTail := 2 * n + d + 3
      let body := ((z.drop (n + 2)).take n).drop (b + 1)
      let w := z.drop posTail
      3 * (b + 1) * c = pos →
        1 ≤ d ∧ posTail ≤ z.length ∧ 1 ≤ b ∧ b < n ∧ pos + 3 * (b + 1) ≤ n - (b + 1) ∧
        ∃ r < 3, ∃ s : Bool, ∃ j < w.length,
          body[pos + r * (b + 1)]? = some s ∧ w[j]? = some s ∧
          ofBitsMSB ((body.drop (pos + r * (b + 1) + 1)).take b) = j := by
  have hk : (satCircuit z.length).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; let W := satW N; let p := gatePay W g.val
  let n := getField W p 0; let d := getField W p 1; let b := getField W p 2
  let c := getField W p 3; let pos := getField W p 4
  rw [(satCircuit N).evalGate_orGate (bitsToInput z) hk]
  dsimp only
  constructor
  · rintro ⟨h, hwire, hev⟩ hmul
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_17 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1, hh2⟩ | ⟨hht, _, hh0, hh1, hh2, hh3⟩
    · rw [eval_notMulEq N _ h hht, hh0, hh1, hh2] at hev
      exact absurd hmul hev
    · have hev' := (eval_clauseAtPosSat z h hht).mp hev
      dsimp only at hev'
      rwa [hh0, hh1, hh2, hh3] at hev'
  · intro himp
    by_cases hmul : 3 * (b + 1) * c = pos
    · have hnW := getField_lt W p 0; have hdW := getField_lt W p 1
      have hbW := getField_lt W p 2; have hposW := getField_lt W p 4
      have hp4 : pack4 W n d b pos < 2 ^ (4 * W) := pack4_lt hnW hdW hbW hposW
      have hpayLt : pack4 W n d b pos < 2 ^ satPayBits W := lt_of_lt_of_le hp4 (pow_le_payBits (by omega))
      let h := mkFinGate N 12 (pack4 W n d b pos) (by decide) hpayLt
      refine ⟨h, ?_, ?_⟩
      · change satWire N h.val g.val = true
        rw [satWire_eq_17 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
        right; exact ⟨rfl, shr_eq_zero_of_lt hp4, getField_pack4_0 hnW hdW hbW,
          getField_pack4_1 hnW hdW hbW, getField_pack4_2 hnW hdW hbW, getField_pack4_3 hnW hdW hbW hposW⟩
      · rw [eval_clauseAtPosSat z h (gateTag_mkGate hpayLt)]
        dsimp only
        rw [mkFinGate_val, gatePay_mkGate hpayLt, getField_pack4_0 hnW hdW hbW,
          getField_pack4_1 hnW hdW hbW, getField_pack4_2 hnW hdW hbW, getField_pack4_3 hnW hdW hbW hposW]
        exact himp hmul
    · have hcW := getField_lt W p 3; have hposW := getField_lt W p 4
      have hp3 : pack3 W (3 * (b + 1)) c pos < 2 ^ (3 * W) := pack3_lt hb3 hcW hposW
      have hpayLt : pack3 W (3 * (b + 1)) c pos < 2 ^ satPayBits W := lt_of_lt_of_le hp3 (pow_le_payBits (by omega))
      let h := mkFinGate N 15 (pack3 W (3 * (b + 1)) c pos) (by decide) hpayLt
      refine ⟨h, ?_, ?_⟩
      · change satWire N h.val g.val = true
        rw [satWire_eq_17 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hpayLt, gatePay_mkGate hpayLt]
        left; exact ⟨rfl, shr_eq_zero_of_lt hp3, getField_pack3_0 hb3 hcW,
          getField_pack3_1 hb3 hcW, getField_pack3_2 hb3 hcW hposW⟩
      · rw [eval_notMulEq N _ h (gateTag_mkGate hpayLt), mkFinGate_val, gatePay_mkGate hpayLt,
          getField_pack3_0 hb3 hcW, getField_pack3_1 hb3 hcW, getField_pack3_2 hb3 hcW hposW]
        exact hmul

theorem eval_anchorValid (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 13) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let W := satW z.length; let p := gatePay W g.val
      let n := getField W p 0; let d := getField W p 1
      1 ≤ d ∧ ∃ x tail, x.length = n ∧ z = false :: header x d ++ tail ∧
        isAllZero tail = true ∧ tail.length = satPadLen n d := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  dsimp only
  set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1
  rw [(satCircuit z.length).evalGate_andGate (bitsToInput z) hk]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ d ∧ 2 * n + d + 3 ≤ z.length ∧ z.length - (2 * n + d + 3) = satPadLen n d
    · have h0N : 0 < z.length := by omega
      have h0P : 0 < 2 ^ satPayBits W := Nat.two_pow_pos _
      let hNot0 := mkFinGate z.length 4 0 (by decide) h0P
      have hw0 : (satCircuit z.length).wire hNot0 g = true := by
        change satWire z.length hNot0.val g.val = true
        rw [satWire_eq_13 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        left; exact ⟨rfl, rfl⟩
      have hz0 : z[0]'h0N = false := by
        have hev := hall hNot0 hw0
        rw [mk_notInput_eval h0N, Bool.not_eq_true'] at hev; exact hev
      have hnW := getField_lt W p 0; have hdW := getField_lt W p 1
      have hp2 : pack2 W n d < 2 ^ (2 * W) := pack2_lt hnW hdW
      have hp2Lt : pack2 W n d < 2 ^ satPayBits W := lt_of_lt_of_le hp2 (pow_le_payBits (by omega))
      let hHdr := mkFinGate z.length 7 (pack2 W n d) (by decide) hp2Lt
      have hwHdr : (satCircuit z.length).wire hHdr g = true := by
        change satWire z.length hHdr.val g.val = true
        rw [satWire_eq_13 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt]
        right; left; exact ⟨rfl, shr_eq_zero_of_lt hp2, getField_pack2_0 hnW, getField_pack2_1 hnW hdW⟩
      have hHdrEv := (eval_hdrMatch z hHdr (gateTag_mkGate hp2Lt)).mp (hall hHdr hwHdr)
      rw [mkFinGate_val, gatePay_mkGate hp2Lt, getField_pack2_0 hnW, getField_pack2_1 hnW hdW] at hHdrEv
      obtain ⟨_, x, tail, hxLen, hdrop⟩ := hHdrEv
      let hZero := mkFinGate z.length 8 (pack2 W n d) (by decide) hp2Lt
      have hwZero : (satCircuit z.length).wire hZero g = true := by
        change satWire z.length hZero.val g.val = true
        rw [satWire_eq_13 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt]
        right; right; exact ⟨rfl, shr_eq_zero_of_lt hp2, getField_pack2_0 hnW, getField_pack2_1 hnW hdW⟩
      have hZeroEv := (eval_allZeroTail z hZero (gateTag_mkGate hp2Lt)).mp (hall hZero hwZero)
      rw [mkFinGate_val, gatePay_mkGate hp2Lt, getField_pack2_0 hnW, getField_pack2_1 hnW hdW] at hZeroEv
      have hz_eq : z = false :: header x d ++ tail := by
        cases hzc : z with
        | nil => rw [hzc] at h0N; simp at h0N
        | cons b rest =>
          have hb0 : b = false := by
            have := hz0; simp only [hzc, List.getElem_cons_zero] at this; exact this
          subst hb0
          simp only [hzc, List.drop_succ_cons, List.drop_zero] at hdrop
          rw [hdrop]; rfl
      have htail_eq : z.drop (2 * n + d + 3) = tail := by
        rw [hz_eq]
        have hlen : (false :: header x d).length = 2 * n + d + 3 := by simp [header_length, hxLen]; omega
        rw [← hlen, List.drop_left]
      rw [htail_eq] at hZeroEv
      have htail_len : tail.length = satPadLen n d := by
        have h1 := congrArg List.length hz_eq
        simp only [List.length_cons, List.length_append, header_length, hxLen] at h1
        omega
      exact ⟨hbd.1, x, tail, hxLen, hz_eq, hZeroEv, htail_len⟩
    · let h0 := mkFinGate z.length 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit z.length).wire h0 g = true := by
        change satWire z.length h0.val g.val = true
        rw [satWire_eq_13 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse z.length _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hd1, x, tail, hxLen, hz_eq, hzero, hlen⟩ h hwire
    have hN_eq : z.length = 2 * n + d + 3 + tail.length := by
      have h1 := congrArg List.length hz_eq
      simp only [List.length_cons, List.length_append, header_length, hxLen] at h1
      omega
    have hbd : 1 ≤ d ∧ 2 * n + d + 3 ≤ z.length ∧ z.length - (2 * n + d + 3) = satPadLen n d := ⟨hd1, by omega, by omega⟩
    change satWire z.length h.val g.val = true at hwire
    rw [satWire_eq_13 ht, if_pos hbd, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, hhp⟩ | ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0, hh1⟩
    · have h0N : 0 < z.length := by omega
      have hf0 : getField W (gatePay W h.val) 0 = 0 := by rw [hhp, getField_zero_of_lt (Nat.two_pow_pos _)]
      rw [eval_notInput z.length _ h hht (by rw [hf0]; exact h0N), Bool.not_eq_true']
      dsimp [bitsToInput]
      have hz0 : z[0]? = some false := by rw [hz_eq]; rfl
      rw [← hf0, List.getElem?_eq_getElem (by rw [hf0]; exact h0N)] at hz0
      exact Option.some.inj hz0
    · have hh0' : getField (satW z.length) (gatePay (satW z.length) h.val) 0 = n := hh0
      have hh1' : getField (satW z.length) (gatePay (satW z.length) h.val) 1 = d := hh1
      rw [eval_hdrMatch z h hht, hh0', hh1']
      exact ⟨hd1, x, tail, hxLen, by rw [hz_eq]; rfl⟩
    · rw [eval_allZeroTail z h hht, hh0, hh1]
      have htail_eq : z.drop (2 * n + d + 3) = tail := by
        rw [hz_eq]
        have hl : (false :: header x d).length = 2 * n + d + 3 := by simp [header_length, hxLen]
        rw [← hl, List.drop_left]
      rwa [htail_eq]

theorem eval_satValid (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 18) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let W := satW z.length; let p := gatePay W g.val
      let n := getField W p 0; let d := getField W p 1; let b := getField W p 2
      1 ≤ d ∧ 1 ≤ b ∧ ∃ x w, x.length = n ∧ z = true :: header x d ++ w ∧
        w.length ≤ n ∧ ∃ φ, decodeCNF3 x = some (b, φ) ∧ φ.all (evalClause3 w) = true := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  dsimp only
  set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1; set b := getField W p 2
  rw [(satCircuit z.length).evalGate_andGate (bitsToInput z) hk]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ d ∧ 2 * n + d + 3 ≤ z.length ∧ z.length - (2 * n + d + 3) ≤ n ∧ 1 ≤ b ∧ b < n
    · rcases hbd with ⟨hd1, hpt, hwle, hb1, hbn⟩
      have hcond : 1 ≤ d ∧ 2 * n + d + 3 ≤ z.length ∧ z.length - (2 * n + d + 3) ≤ n ∧ 1 ≤ b ∧ b < n :=
        ⟨hd1, hpt, hwle, hb1, hbn⟩
      have h0N : 0 < z.length := by omega
      have h0P : 0 < 2 ^ satPayBits W := Nat.two_pow_pos _
      let hIn0 := mkFinGate z.length 2 0 (by decide) h0P
      have hw0 : (satCircuit z.length).wire hIn0 g = true := by
        change satWire z.length hIn0.val g.val = true
        rw [satWire_eq_18 ht]; dsimp only
        rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        left; exact ⟨rfl, rfl⟩
      have hz0 : z[0]'h0N = true := by
        have hev := hall hIn0 hw0; rw [mk_inputBit_eval h0N] at hev; exact hev
      have hnW := getField_lt W p 0; have hdW := getField_lt W p 1; have hbW := getField_lt W p 2
      have hp2nd : pack2 W n d < 2 ^ (2 * W) := pack2_lt hnW hdW
      have hp2ndLt : pack2 W n d < 2 ^ satPayBits W := lt_of_lt_of_le hp2nd (pow_le_payBits (by omega))
      let hHdr := mkFinGate z.length 7 (pack2 W n d) (by decide) hp2ndLt
      have hwHdr : (satCircuit z.length).wire hHdr g = true := by
        change satWire z.length hHdr.val g.val = true
        rw [satWire_eq_18 ht]; dsimp only
        rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2ndLt, gatePay_mkGate hp2ndLt]
        right; left; exact ⟨rfl, shr_eq_zero_of_lt hp2nd, getField_pack2_0 hnW, getField_pack2_1 hnW hdW⟩
      have hHdrEv := (eval_hdrMatch z hHdr (gateTag_mkGate hp2ndLt)).mp (hall hHdr hwHdr)
      rw [mkFinGate_val, gatePay_mkGate hp2ndLt, getField_pack2_0 hnW, getField_pack2_1 hnW hdW] at hHdrEv
      obtain ⟨_, x, w, hxLen, hdrop⟩ := hHdrEv
      have hz_eq : z = true :: header x d ++ w := by
        cases hzc : z with
        | nil => rw [hzc] at h0N; simp at h0N
        | cons bit rest =>
          have hb0 : bit = true := by
            have := hz0; simp only [hzc, List.getElem_cons_zero] at this; exact this
          subst hb0
          simp only [hzc, List.drop_succ_cons, List.drop_zero] at hdrop
          rw [hdrop]; rfl
      have hx_slice : (z.drop (n + 2)).take n = x := by
        rw [hz_eq]; unfold header
        have hlen1 : (true :: unary x.length).length = n + 2 := by simp [hxLen]; omega
        have h1 : ((true :: unary x.length) ++ (x ++ (unary d ++ w))).drop (n + 2) = x ++ (unary d ++ w) := by
          rw [← hlen1, List.drop_left]
        have h2 : ((true :: (unary x.length ++ x ++ unary d)) ++ w).drop (n + 2) = x ++ (unary d ++ w) := by
          simpa [List.append_assoc] using h1
        rw [h2, show n = x.length from hxLen.symm, List.take_left]
      have hw_slice : z.drop (2 * n + d + 3) = w := by
        rw [hz_eq]
        have hlen : (true :: header x d).length = 2 * n + d + 3 := by simp [header_length, hxLen]; omega
        rw [← hlen, List.drop_left]
      have hwLen_le : w.length ≤ n := by
        have h1 := congrArg List.length hz_eq
        simp only [List.length_cons, List.length_append, header_length, hxLen] at h1; omega
      -- bHdrMatch
      have hp2nb : pack2 W n b < 2 ^ (2 * W) := pack2_lt hnW hbW
      have hp2nbLt : pack2 W n b < 2 ^ satPayBits W := lt_of_lt_of_le hp2nb (pow_le_payBits (by omega))
      let hBHdr := mkFinGate z.length 9 (pack2 W n b) (by decide) hp2nbLt
      have hwBHdr : (satCircuit z.length).wire hBHdr g = true := by
        change satWire z.length hBHdr.val g.val = true
        rw [satWire_eq_18 ht]; dsimp only
        rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2nbLt, gatePay_mkGate hp2nbLt]
        right; right; left; exact ⟨rfl, shr_eq_zero_of_lt hp2nb, getField_pack2_0 hnW, getField_pack2_1 hnW hbW⟩
      have hBHdrEv := (eval_bHdrMatch z hBHdr (gateTag_mkGate hp2nbLt) (by
        rw [mkFinGate_val, gatePay_mkGate hp2nbLt, getField_pack2_0 hnW]; omega)).mp (hall hBHdr hwBHdr)
      rw [mkFinGate_val, gatePay_mkGate hp2nbLt, getField_pack2_0 hnW, getField_pack2_1 hnW hbW, hx_slice] at hBHdrEv
      obtain ⟨_, body, hparseU⟩ := hBHdrEv
      have hx_body : x = unary b ++ body := (parseUnary_eq_some_iff x b body).mp hparseU
      have hbody_eq : x.drop (b + 1) = body := by
        rw [hx_body, show b + 1 = (unary b).length by simp, List.drop_left]
      have hbody_len : body.length = n - (b + 1) := by
        have := congrArg List.length hx_body; simp [hxLen] at this; omega
      -- divides
      have hb3W : 3 * (b + 1) < 2 ^ W := by
        have : 3 * (b + 1) ≤ 3 * z.length := by omega
        have := two_pow_satW_gt z.length; dsimp only [W]; omega
      have hLW : n - (b + 1) < 2 ^ W := lt_of_le_of_lt (Nat.sub_le _ _) hnW
      have hp2div : pack2 W (3 * (b + 1)) (n - (b + 1)) < 2 ^ (2 * W) := pack2_lt hb3W hLW
      have hp2divLt : pack2 W (3 * (b + 1)) (n - (b + 1)) < 2 ^ satPayBits W :=
        lt_of_lt_of_le hp2div (pow_le_payBits (by omega))
      let hDiv := mkFinGate z.length 16 (pack2 W (3 * (b + 1)) (n - (b + 1))) (by decide) hp2divLt
      have hwDiv : (satCircuit z.length).wire hDiv g = true := by
        change satWire z.length hDiv.val g.val = true
        rw [satWire_eq_18 ht]; dsimp only
        rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2divLt, gatePay_mkGate hp2divLt]
        right; right; right; left; exact ⟨rfl, shr_eq_zero_of_lt hp2div, getField_pack2_0 hb3W, getField_pack2_1 hb3W hLW⟩
      have hDivEv := (eval_divides z.length _ hDiv (gateTag_mkGate hp2divLt) (by
        rw [mkFinGate_val, gatePay_mkGate hp2divLt, getField_pack2_0 hb3W]; omega)).mp (hall hDiv hwDiv)
      rw [mkFinGate_val, gatePay_mkGate hp2divLt, getField_pack2_0 hb3W, getField_pack2_1 hb3W hLW] at hDivEv
      obtain ⟨m, hm⟩ := hDivEv
      -- clauseImp
      have hclauses : ∃ φ, decodeClauses3 b body.length body = some φ ∧ φ.all (evalClause3 w) = true := by
        rw [decodeClauses3_iff b hb1 body w]
        refine ⟨m, by omega, fun c pos hpos hmul => ?_⟩
        have hc_lt_n : c < n := by
          have : c ≤ 3 * (b + 1) * c := Nat.le_mul_of_pos_left c (by omega)
          omega
        have hcW : c < 2 ^ W := lt_trans hc_lt_n hnW
        have hposW : pos < 2 ^ W := lt_trans (by omega : pos < n) hnW
        have hp5 : pack5 W n d b c pos < 2 ^ (5 * W) := pack5_lt hnW hdW hbW hcW hposW
        have hp5Lt : pack5 W n d b c pos < 2 ^ satPayBits W := lt_of_lt_of_le hp5 (pow_le_payBits (by omega))
        let hImp := mkFinGate z.length 17 (pack5 W n d b c pos) (by decide) hp5Lt
        have hwImp : (satCircuit z.length).wire hImp g = true := by
          change satWire z.length hImp.val g.val = true
          rw [satWire_eq_18 ht]; dsimp only
          rw [if_pos hcond, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp5Lt, gatePay_mkGate hp5Lt]
          right; right; right; right
          exact ⟨rfl, shr_eq_zero_of_lt hp5, getField_pack5_0 hnW hdW hbW hcW,
            getField_pack5_1 hnW hdW hbW hcW, getField_pack5_2 hnW hdW hbW hcW,
            by rw [getField_pack5_3 hnW hdW hbW hcW]; exact hc_lt_n,
            by rw [getField_pack5_4 hnW hdW hbW hcW hposW]; dsimp only [n, b, p, W] at *; omega⟩
        have hImpEv := (eval_clauseImp z hImp (gateTag_mkGate hp5Lt) (by
          rw [mkFinGate_val, gatePay_mkGate hp5Lt, getField_pack5_2 hnW hdW hbW hcW]; exact hb3W)).mp (hall hImp hwImp)
        dsimp only at hImpEv
        rw [mkFinGate_val, gatePay_mkGate hp5Lt, getField_pack5_0 hnW hdW hbW hcW,
          getField_pack5_1 hnW hdW hbW hcW, getField_pack5_2 hnW hdW hbW hcW,
          getField_pack5_3 hnW hdW hbW hcW, getField_pack5_4 hnW hdW hbW hcW hposW,
          hx_slice, hbody_eq, hw_slice] at hImpEv
        exact (hImpEv hmul).2.2.2.2.2
      obtain ⟨φ, hdec, hallφ⟩ := hclauses
      refine ⟨hd1, hb1, x, w, hxLen, hz_eq, hwLen_le, φ, ?_, hallφ⟩
      unfold decodeCNF3
      rw [hparseU]
      simp only [bind, Option.bind_some]
      rw [if_pos hb1, hdec]
      rfl
    · let h0 := mkFinGate z.length 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit z.length).wire h0 g = true := by
        change satWire z.length h0.val g.val = true
        rw [satWire_eq_18 ht]; dsimp only
        rw [if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse z.length _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hd1, hb1, x, w, hxLen, hz_eq, hwLen_le, φ, hdecCNF, hallφ⟩ h hwire
    unfold decodeCNF3 at hdecCNF
    cases hpu : parseUnary x with
    | none => simp [hpu] at hdecCNF
    | some pair =>
      rcases pair with ⟨b', body⟩
      simp only [hpu, bind, Option.bind_some] at hdecCNF
      split at hdecCNF
      · rename_i hb'
        cases hdc : decodeClauses3 b' body.length body with
        | none => simp [hdc] at hdecCNF
        | some φ' =>
          simp only [hdc, Option.bind_some, Option.some.injEq, Prod.mk.injEq] at hdecCNF
          rcases hdecCNF with ⟨hb_eq, rfl⟩
          have hx_body : x = unary b ++ body := by rw [← hb_eq]; exact (parseUnary_eq_some_iff x b' body).mp hpu
          have hbn : b < n := by
            have := congrArg List.length hx_body; simp [hxLen] at this; omega
          have hN_eq : z.length = 2 * n + d + 3 + w.length := by
            have h1 := congrArg List.length hz_eq
            simp only [List.length_cons, List.length_append, header_length, hxLen] at h1
            omega
          have hcond : 1 ≤ d ∧ 2 * n + d + 3 ≤ z.length ∧ z.length - (2 * n + d + 3) ≤ n ∧ 1 ≤ b ∧ b < n :=
            ⟨hd1, by omega, by omega, hb1, hbn⟩
          have hx_slice : (z.drop (n + 2)).take n = x := by
            rw [hz_eq]; unfold header
            have hlen1 : (true :: unary x.length).length = n + 2 := by simp [hxLen]
            have h1 : ((true :: unary x.length) ++ (x ++ (unary d ++ w))).drop (n + 2) = x ++ (unary d ++ w) := by
              rw [← hlen1, List.drop_left]
            have h2 : ((true :: (unary x.length ++ x ++ unary d)) ++ w).drop (n + 2) = x ++ (unary d ++ w) := by
              simpa [List.append_assoc] using h1
            rw [h2, show n = x.length from hxLen.symm, List.take_left]
          have hbody_eq : x.drop (b + 1) = body := by
            rw [hx_body, show b + 1 = (unary b).length by simp, List.drop_left]
          have hbody_len : body.length = n - (b + 1) := by
            have := congrArg List.length hx_body; simp [hxLen] at this; omega
          have hw_slice : z.drop (2 * n + d + 3) = w := by
            rw [hz_eq]
            have hlen : (true :: header x d).length = 2 * n + d + 3 := by simp [header_length, hxLen]; try omega
            rw [← hlen, List.drop_left]
          obtain ⟨m, hm, hcl⟩ := (decodeClauses3_iff b hb1 body w).mp ⟨φ', by rw [← hb_eq]; exact hdc, hallφ⟩
          change satWire z.length h.val g.val = true at hwire
          rw [satWire_eq_18 ht] at hwire; dsimp only at hwire
          rw [if_pos hcond, decide_eq_true_eq] at hwire
          rcases hwire with ⟨hht, hhp⟩ | ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0, hh1, hh2, _, hh4⟩
          · have h0N : 0 < z.length := by omega
            have hf0 : getField W (gatePay W h.val) 0 = 0 := by rw [hhp, getField_zero_of_lt (Nat.two_pow_pos _)]
            rw [eval_inputBit z.length _ h hht (by rw [hf0]; exact h0N)]
            dsimp [bitsToInput]
            have hz0 : z[0]? = some true := by rw [hz_eq]; rfl
            rw [← hf0, List.getElem?_eq_getElem (by rw [hf0]; exact h0N)] at hz0
            exact Option.some.inj hz0
          · have hh0' : getField (satW z.length) (gatePay (satW z.length) h.val) 0 = n := hh0
            have hh1' : getField (satW z.length) (gatePay (satW z.length) h.val) 1 = d := hh1
            rw [eval_hdrMatch z h hht, hh0', hh1']
            exact ⟨hd1, x, w, hxLen, by rw [hz_eq]; rfl⟩
          · have hh0' : getField (satW z.length) (gatePay (satW z.length) h.val) 0 = n := hh0
            have hh1' : getField (satW z.length) (gatePay (satW z.length) h.val) 1 = b := hh1
            rw [eval_bHdrMatch z h hht (by rw [hh0']; omega), hh0', hh1', hx_slice]
            exact ⟨hb1, body, by rw [← hb_eq]; exact hpu⟩
          · have hh0' : getField (satW z.length) (gatePay (satW z.length) h.val) 0 = 3 * (b + 1) := hh0
            have hh1' : getField (satW z.length) (gatePay (satW z.length) h.val) 1 = n - (b + 1) := hh1
            rw [eval_divides z.length _ h hht (by rw [hh0']; omega), hh0', hh1']
            exact ⟨m, by omega⟩
          · have hh0' : getField (satW z.length) (gatePay (satW z.length) h.val) 0 = n := hh0
            have hh1' : getField (satW z.length) (gatePay (satW z.length) h.val) 1 = d := hh1
            have hh2' : getField (satW z.length) (gatePay (satW z.length) h.val) 2 = b := hh2
            have hh4' : getField (satW z.length) (gatePay (satW z.length) h.val) 4 < n - (b + 1) := hh4
            have hb3W : 3 * (b + 1) < 2 ^ W := by
              have : 3 * (b + 1) ≤ 3 * z.length := by omega
              have := two_pow_satW_gt z.length; dsimp only [W]; omega
            rw [eval_clauseImp z h hht (by rw [hh2']; exact hb3W)]
            dsimp only
            rw [hh0', hh1', hh2', hx_slice, hbody_eq, hw_slice]
            intro hmul
            have hpos_le : getField (satW z.length) (gatePay (satW z.length) h.val) 4 + 3 * (b + 1) ≤ n - (b + 1) := by
              have hc_lt_m : getField (satW z.length) (gatePay (satW z.length) h.val) 3 < m := by
                by_contra hge
                have : 3 * (b + 1) * m ≤ 3 * (b + 1) * getField (satW z.length) (gatePay (satW z.length) h.val) 3 :=
                  Nat.mul_le_mul_left _ (by omega)
                omega
              have hle : 3 * (b + 1) * (getField (satW z.length) (gatePay (satW z.length) h.val) 3 + 1) ≤ 3 * (b + 1) * m :=
                Nat.mul_le_mul_left _ hc_lt_m
              rw [Nat.mul_succ] at hle; omega
            exact ⟨hd1, by omega, hb1, hbn, hpos_le, hcl _ _ (by omega) hmul⟩
      · simp at hdecCNF

/-- Predicate characterizing when `z` is a valid anchor or witness record for `(n, d)`. -/
def isValidRecordFor (z : Bits) (n d : ℕ) : Prop :=
  1 ≤ d ∧
    ((∃ x tail, x.length = n ∧ z = false :: header x d ++ tail ∧
        isAllZero tail = true ∧ tail.length = satPadLen n d) ∨
     (∃ x w, x.length = n ∧ z = true :: header x d ++ w ∧
        w.length ≤ n ∧ evalSAT x w = true))

theorem eval_validPair (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 19) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      isValidRecordFor z (getField (satW z.length) (gatePay (satW z.length) g.val) 0)
        (getField (satW z.length) (gatePay (satW z.length) g.val) 1) := by
  have hk : (satCircuit z.length).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; set W := satW z.length; set p := gatePay W g.val
  set n := getField W p 0; set d := getField W p 1
  rw [(satCircuit N).evalGate_orGate (bitsToInput z) hk]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_19 ht, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0, hh1⟩
    · have hev' := (eval_anchorValid z h hht).mp hev
      dsimp only at hev'; rw [hh0, hh1] at hev'
      exact ⟨hev'.1, Or.inl hev'.2⟩
    · have hev' := (eval_satValid z h hht).mp hev
      dsimp only at hev'; rw [hh0, hh1] at hev'
      rcases hev' with ⟨hd1, _, x, w, hxLen, hz_eq, hwle, φ, hdec, hall⟩
      refine ⟨hd1, Or.inr ⟨x, w, hxLen, hz_eq, hwle, ?_⟩⟩
      simp [evalSAT, hdec, hall]
  · rintro ⟨hd1, hanc | hwit⟩
    · have hnW := getField_lt W p 0; have hdW := getField_lt W p 1
      have hp2 : pack2 W n d < 2 ^ (2 * W) := pack2_lt hnW hdW
      have hp2Lt : pack2 W n d < 2 ^ satPayBits W := lt_of_lt_of_le hp2 (pow_le_payBits (by omega))
      let h := mkFinGate N 13 (pack2 W n d) (by decide) hp2Lt
      refine ⟨h, ?_, ?_⟩
      · change satWire N h.val g.val = true
        rw [satWire_eq_19 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt]
        left; exact ⟨rfl, shr_eq_zero_of_lt hp2, getField_pack2_0 hnW, getField_pack2_1 hnW hdW⟩
      · rw [eval_anchorValid z h (gateTag_mkGate hp2Lt)]
        dsimp only; rw [mkFinGate_val, gatePay_mkGate hp2Lt, getField_pack2_0 hnW, getField_pack2_1 hnW hdW]
        exact ⟨hd1, hanc⟩
    · rcases hwit with ⟨x, w, hxLen, hz_eq, hwle, heval⟩
      unfold evalSAT at heval
      cases hdec : decodeCNF3 x with
      | none => simp [hdec] at heval
      | some pair =>
        rcases pair with ⟨b, φ⟩
        simp only [hdec] at heval
        have hb1 : 1 ≤ b ∧ b < n := by
          unfold decodeCNF3 at hdec
          cases hpu : parseUnary x with
          | none => simp [hpu] at hdec
          | some pr =>
            rcases pr with ⟨b', body⟩
            simp only [hpu, bind, Option.bind_some] at hdec
            split at hdec
            · cases hdc : decodeClauses3 b' body.length body <;> simp [hdc] at hdec
              rcases hdec with ⟨rfl, _⟩
              have hx_eq := (parseUnary_eq_some_iff x b' body).mp hpu
              have := congrArg List.length hx_eq; simp [hxLen] at this; omega
            · simp at hdec
        have hnW := getField_lt W p 0; have hdW := getField_lt W p 1
        have hbW : b < 2 ^ W := lt_trans hb1.2 hnW
        have hp3 : pack3 W n d b < 2 ^ (3 * W) := pack3_lt hnW hdW hbW
        have hp3Lt : pack3 W n d b < 2 ^ satPayBits W := lt_of_lt_of_le hp3 (pow_le_payBits (by omega))
        let h := mkFinGate N 18 (pack3 W n d b) (by decide) hp3Lt
        refine ⟨h, ?_, ?_⟩
        · change satWire N h.val g.val = true
          rw [satWire_eq_19 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp3Lt, gatePay_mkGate hp3Lt]
          right; exact ⟨rfl, shr_eq_zero_of_lt hp3, getField_pack3_0 hnW hdW, getField_pack3_1 hnW hdW⟩
        · rw [eval_satValid z h (gateTag_mkGate hp3Lt)]
          dsimp only; rw [mkFinGate_val, gatePay_mkGate hp3Lt, getField_pack3_0 hnW hdW,
            getField_pack3_1 hnW hdW, getField_pack3_2 hnW hdW hbW]
          exact ⟨hd1, hb1.1, x, w, hxLen, hz_eq, hwle, φ, hdec, heval⟩

theorem eval_anyValid (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 20) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔ ∃ n d, isValidRecordFor z n d := by
  have hk : (satCircuit z.length).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; let W := satW N
  rw [(satCircuit N).evalGate_orGate (bitsToInput z) hk]
  constructor
  · rintro ⟨h, hwire, hev⟩
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_20 ht, decide_eq_true_eq] at hwire
    rw [eval_validPair z h hwire.1] at hev
    exact ⟨_, _, hev⟩
  · rintro ⟨n, d, hval⟩
    have hbd : 2 * n + d + 3 ≤ N := by
      rcases hval with ⟨_, ⟨x, tail, hx, hz, _, _⟩ | ⟨x, w, hx, hz, _, _⟩⟩
      · have := congrArg List.length hz; simp [header_length, hx] at this; dsimp [N]; omega
      · have := congrArg List.length hz; simp [header_length, hx] at this; dsimp [N]; omega
    have hnW : n < 2 ^ W := lt_two_pow_satW (by omega)
    have hdW : d < 2 ^ W := lt_two_pow_satW (by omega)
    have hp2 : pack2 W n d < 2 ^ (2 * W) := pack2_lt hnW hdW
    have hp2Lt : pack2 W n d < 2 ^ satPayBits W := lt_of_lt_of_le hp2 (pow_le_payBits (by omega))
    let h := mkFinGate N 19 (pack2 W n d) (by decide) hp2Lt
    refine ⟨h, ?_, ?_⟩
    · change satWire N h.val g.val = true
      rw [satWire_eq_20 ht, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt]
      exact ⟨rfl, shr_eq_zero_of_lt hp2⟩
    · rw [eval_validPair z h (gateTag_mkGate hp2Lt), mkFinGate_val, gatePay_mkGate hp2Lt,
        getField_pack2_0 hnW, getField_pack2_1 hnW hdW]
      exact hval

theorem eval_notAnyValid (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 22) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔ ¬ ∃ n d, isValidRecordFor z n d := by
  have hk : (satCircuit z.length).kind g = .notGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; let W := satW N
  have h0P : 0 < 2 ^ satPayBits W := Nat.two_pow_pos _
  let h0 := mkFinGate N 20 0 (by decide) h0P
  have huniq : ∀ h : Fin (satCircuit N).size, (satCircuit N).wire h g = true ↔ h = h0 := by
    intro h
    change satWire N h.val g.val = true ↔ h = h0
    rw [satWire_eq_22 ht, decide_eq_true_eq]
    constructor
    · rintro ⟨hht, hhp⟩
      apply Fin.ext; change h.val = mkGate W 20 0
      rw [← mkGate_reconstruct W h.val, hht, hhp]
    · rintro rfl; exact ⟨gateTag_mkGate h0P, gatePay_mkGate h0P⟩
  rw [(satCircuit N).evalGate_notGate_unique (bitsToInput z) hk huniq]
  have hev := eval_anyValid z h0 (gateTag_mkGate h0P)
  rw [Bool.not_eq_true']
  cases hval : (satCircuit N).evalGate (bitsToInput z) h0 <;> simp_all [N]

theorem eval_validBitTerm (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 21) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let W := satW z.length; let p := gatePay W g.val
      let i := getField W p 0; let n := getField W p 1; let d := getField W p 2
      1 ≤ i ∧ i < 2 * n + d + 3 ∧ 2 * n + d + 3 ≤ z.length ∧
      isValidRecordFor z n d ∧ z[i]? = some true := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; set W := satW z.length; set p := gatePay W g.val
  set i := getField W p 0; set n := getField W p 1; set d := getField W p 2
  rw [(satCircuit N).evalGate_andGate (bitsToInput z) hk]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ i ∧ i < 2 * n + d + 3 ∧ 2 * n + d + 3 ≤ N
    · have hiN : i < N := by omega
      have hiW := getField_lt W p 0; have hnW := getField_lt W p 1; have hdW := getField_lt W p 2
      have hp2 : pack2 W n d < 2 ^ (2 * W) := pack2_lt hnW hdW
      have hp2Lt : pack2 W n d < 2 ^ satPayBits W := lt_of_lt_of_le hp2 (pow_le_payBits (by omega))
      let hVP := mkFinGate N 19 (pack2 W n d) (by decide) hp2Lt
      have hwVP : (satCircuit N).wire hVP g = true := by
        change satWire N hVP.val g.val = true
        rw [satWire_eq_21 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt]
        left; exact ⟨rfl, shr_eq_zero_of_lt hp2, getField_pack2_0 hnW, getField_pack2_1 hnW hdW⟩
      have hVPEv := (eval_validPair z hVP (gateTag_mkGate hp2Lt)).mp (hall hVP hwVP)
      rw [mkFinGate_val, gatePay_mkGate hp2Lt, getField_pack2_0 hnW, getField_pack2_1 hnW hdW] at hVPEv
      have hiP : i < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
      let hIn := mkFinGate N 2 i (by decide) hiP
      have hwIn : (satCircuit N).wire hIn g = true := by
        change satWire N hIn.val g.val = true
        rw [satWire_eq_21 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
        right; exact ⟨rfl, by simpa [one_mul] using shr_eq_zero_of_lt (W := W) (k := 1) (by simpa using hiW), getField_zero_of_lt hiW⟩
      have hInEv := hall hIn hwIn
      rw [mk_inputBit_eval hiN] at hInEv
      exact ⟨hbd.1, hbd.2.1, hbd.2.2, hVPEv, by rw [List.getElem?_eq_getElem hiN, hInEv]⟩
    · let h0 := mkFinGate N 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit N).wire h0 g = true := by
        change satWire N h0.val g.val = true
        rw [satWire_eq_21 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse N _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hi1, hi2, hpt, hvp, hzi⟩ h hwire
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_21 ht, if_pos ⟨hi1, hi2, hpt⟩, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _, hh0, hh1⟩ | ⟨hht, _, hh0⟩
    · rw [eval_validPair z h hht, hh0, hh1]; exact hvp
    · have hiN : getField W (gatePay W h.val) 0 < N := by dsimp only [i, n, d, p, W] at *; omega
      rw [eval_inputBit N _ h hht hiN]; dsimp [bitsToInput]
      rw [← hh0, List.getElem?_eq_getElem hiN] at hzi
      exact Option.some.inj hzi

theorem eval_invalidBitTerm (z : Bits) (g : Fin (satCircuit z.length).size)
    (ht : gateTag (satW z.length) g.val = 23) :
    (satCircuit z.length).evalGate (bitsToInput z) g = true ↔
      let i := getField (satW z.length) (gatePay (satW z.length) g.val) 0
      1 ≤ i ∧ i ≤ z.length ∧ (¬ ∃ n d, isValidRecordFor z n d) ∧ z[i - 1]? = some true := by
  have hk : (satCircuit z.length).kind g = .andGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [ht]; rfl
  let N := z.length; let W := satW N; let i := getField W (gatePay W g.val) 0
  rw [(satCircuit N).evalGate_andGate (bitsToInput z) hk]
  constructor
  · intro hall
    by_cases hbd : 1 ≤ i ∧ i ≤ N
    · have h0P : 0 < 2 ^ satPayBits W := Nat.two_pow_pos _
      let hNot := mkFinGate N 22 0 (by decide) h0P
      have hwNot : (satCircuit N).wire hNot g = true := by
        change satWire N hNot.val g.val = true
        rw [satWire_eq_23 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        left; exact ⟨rfl, rfl⟩
      have hNotEv := (eval_notAnyValid z hNot (gateTag_mkGate h0P)).mp (hall hNot hwNot)
      have hiN : i - 1 < N := by omega
      have hiW : i - 1 < 2 ^ W := lt_two_pow_satW (by omega)
      have hiP : i - 1 < 2 ^ satPayBits W := lt_payBits_of_lt_W hiW
      let hIn := mkFinGate N 2 (i - 1) (by decide) hiP
      have hwIn : (satCircuit N).wire hIn g = true := by
        change satWire N hIn.val g.val = true
        rw [satWire_eq_23 ht, if_pos hbd, decide_eq_true_eq, mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP]
        right; exact ⟨rfl, by simpa [one_mul] using shr_eq_zero_of_lt (W := W) (k := 1) (by simpa using hiW), getField_zero_of_lt hiW⟩
      have hInEv := hall hIn hwIn
      rw [mk_inputBit_eval hiN] at hInEv
      exact ⟨hbd.1, hbd.2, hNotEv, by rw [List.getElem?_eq_getElem hiN, hInEv]⟩
    · let h0 := mkFinGate N 0 0 (by decide) (Nat.two_pow_pos _)
      have hw : (satCircuit N).wire h0 g = true := by
        change satWire N h0.val g.val = true
        rw [satWire_eq_23 ht, if_neg hbd, decide_eq_true_eq]
        exact ⟨gateTag_mkGate (Nat.two_pow_pos _), gatePay_mkGate (Nat.two_pow_pos _)⟩
      have hev := hall h0 hw
      rw [eval_constFalse N _ h0 (gateTag_mkGate (Nat.two_pow_pos _))] at hev
      cases hev
  · rintro ⟨hi1, hiN, hnot, hzi⟩ h hwire
    change satWire N h.val g.val = true at hwire
    rw [satWire_eq_23 ht, if_pos ⟨hi1, hiN⟩, decide_eq_true_eq] at hwire
    rcases hwire with ⟨hht, _⟩ | ⟨hht, _, hh0⟩
    · rw [eval_notAnyValid z h hht]; exact hnot
    · have hi1N : getField W (gatePay W h.val) 0 < N := by dsimp only [i, W, N] at *; omega
      rw [eval_inputBit N _ h hht hi1N]; dsimp [bitsToInput]
      rw [← hh0, List.getElem?_eq_getElem hi1N] at hzi
      exact Option.some.inj hzi

theorem isValidRecordFor_unique {z : Bits} {n₁ d₁ n₂ d₂ : ℕ}
    (h1 : isValidRecordFor z n₁ d₁) (h2 : isValidRecordFor z n₂ d₂) : n₁ = n₂ ∧ d₁ = d₂ := by
  have hdrop : ∀ n d, isValidRecordFor z n d → ∃ x t, x.length = n ∧ z.drop 1 = header x d ++ t := by
    rintro n d ⟨_, ⟨x, t, hx, hz, _, _⟩ | ⟨x, w, hx, hz, _, _⟩⟩
    · exact ⟨x, t, hx, by rw [hz]; rfl⟩
    · exact ⟨x, w, hx, by rw [hz]; rfl⟩
  obtain ⟨x₁, t₁, hx₁, hd₁⟩ := hdrop n₁ d₁ h1
  obtain ⟨x₂, t₂, hx₂, hd₂⟩ := hdrop n₂ d₂ h2
  rw [hd₁] at hd₂
  obtain ⟨rfl, rfl, _⟩ := header_append_injective hd₂
  exact ⟨hx₁.symm.trans hx₂, rfl⟩

/-- Main circuit evaluation theorem: `satCircuit` computes `f_SAT` on every bitstring `z`. -/
theorem satCircuit_eval (z : Bits) :
    (satCircuit z.length).evalCircuit (bitsToInput z) = f_SAT z := by
  let N := z.length; let W := satW N
  have h0P : 0 < 2 ^ satPayBits W := Nat.two_pow_pos _
  -- Split on whether `z` is a valid anchor/witness record
  by_cases hvalid : ∃ n d, isValidRecordFor z n d
  · obtain ⟨n, d, hnd⟩ := hvalid
    have hpt : 2 * n + d + 3 ≤ N := by
      rcases hnd with ⟨_, ⟨x', t, hx', hz, _, _⟩ | ⟨x', w, hx', hz, _, _⟩⟩
      · have := congrArg List.length hz; simp [header_length, hx'] at this; dsimp [N]; omega
      · have := congrArg List.length hz; simp [header_length, hx'] at this; dsimp [N]; omega
    have hex_hdr : ∃ x, x.length = n ∧ f_SAT z = false :: header x d ∧
        (∀ i, 1 ≤ i → i < 2 * n + d + 3 →
          (false :: header x d)[i]? = z[i]?) := by
      rcases hnd with ⟨hd1, ⟨x, tail, hxLen, hz_eq, hzero, hlen⟩ | ⟨x, w, hxLen, hz_eq, hwle, heval⟩⟩
      · refine ⟨x, hxLen, ?_, fun i hi1 hi2 => ?_⟩
        · rw [hz_eq]; simp [f_SAT, hd1, hzero, hlen, hxLen]
        · have hidx : i < (false :: header x d).length := by simp [header_length, hxLen]; omega
          rw [hz_eq, List.getElem?_append_left hidx]
      · refine ⟨x, hxLen, ?_, fun i hi1 hi2 => ?_⟩
        · rw [hz_eq]; simp [f_SAT, hd1, hwle, heval, hxLen]
        · have hidx : i - 1 < (header x d).length := by simp [header_length, hxLen]; omega
          rw [hz_eq]
          cases i with
          | zero => omega
          | succ k =>
            simp only [List.cons_append, List.getElem?_cons_succ]
            rw [List.getElem?_append_left (by omega : k < (header x d).length)]
    obtain ⟨x, hxLen, hf_eq, hbit_eq⟩ := hex_hdr
    have houtLen : (f_SAT z).length = 2 * n + d + 3 := by
      rw [hf_eq]; simp [header_length, hxLen]
    apply (satCircuit N).evalCircuit_eq_of_spec (bitsToInput z) (f_SAT z)
    · change (f_SAT z).length ≤ N + 1; omega
    · intro i
      rw [houtLen]
      set g := (satCircuit N).maskGate i
      have hiW : i.val < 2 ^ satW N := lt_two_pow_satW i.isLt
      have hiP : i.val < 2 ^ satPayBits (satW N) := lt_payBits_of_lt_W hiW
      have hgt : gateTag (satW N) g.val = 25 := gateTag_mkGate hiP
      have hgp : gatePay (satW N) g.val = i.val := gatePay_mkGate hiP
      have hgf0 : getField (satW N) (gatePay (satW N) g.val) 0 = i.val := by rw [hgp, getField_zero_of_lt hiW]
      have hk : (satCircuit N).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [hgt]; rfl
      rw [Bool.eq_iff_iff, (satCircuit N).evalGate_orGate (bitsToInput z) hk, decide_eq_true_eq]
      by_cases hi0 : i.val = 0
      · constructor
        · intro _; omega
        · intro _
          let h1 := mkFinGate N 1 0 (by decide) h0P
          refine ⟨h1, ?_, eval_constTrue N _ h1 (gateTag_mkGate h0P)⟩
          change satWire N h1.val g.val = true
          rw [satWire_eq_25 hgt, if_pos (by rw [hgf0]; exact hi0), decide_eq_true_eq,
            mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
          exact ⟨rfl, rfl⟩
      · constructor
        · rintro ⟨h, hwire, hev⟩
          change satWire N h.val g.val = true at hwire
          rw [satWire_eq_25 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0] at hwire
          rcases hwire with ⟨hht, _⟩ | ⟨hht, _, hilt, _⟩
          · rw [eval_notAnyValid z h hht] at hev
            exact absurd ⟨n, d, hnd⟩ hev
          · rw [eval_validPair z h hht] at hev
            obtain ⟨hn_eq, hd_eq⟩ := isValidRecordFor_unique hev hnd
            rw [hn_eq, hd_eq] at hilt; exact hilt
        · intro hilt
          have hnW : n < 2 ^ satW N := lt_two_pow_satW (by omega)
          have hdW : d < 2 ^ satW N := lt_two_pow_satW (by omega)
          have hp2 : pack2 (satW N) n d < 2 ^ (2 * satW N) := pack2_lt hnW hdW
          have hp2Lt : pack2 (satW N) n d < 2 ^ satPayBits (satW N) := lt_of_lt_of_le hp2 (pow_le_payBits (by omega))
          let h := mkFinGate N 19 (pack2 (satW N) n d) (by decide) hp2Lt
          refine ⟨h, ?_, ?_⟩
          · change satWire N h.val g.val = true
            rw [satWire_eq_25 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0,
              mkFinGate_val, gateTag_mkGate hp2Lt, gatePay_mkGate hp2Lt,
              getField_pack2_0 hnW, getField_pack2_1 hnW hdW]
            right; exact ⟨rfl, shr_eq_zero_of_lt hp2, hilt, hpt⟩
          · rw [eval_validPair z h (gateTag_mkGate hp2Lt), mkFinGate_val, gatePay_mkGate hp2Lt,
              getField_pack2_0 hnW, getField_pack2_1 hnW hdW]
            exact hnd
    · intro i hi
      set g := (satCircuit N).valGate i
      have hiW : i.val < 2 ^ satW N := lt_two_pow_satW i.isLt
      have hiP : i.val < 2 ^ satPayBits (satW N) := lt_payBits_of_lt_W hiW
      have hgt : gateTag (satW N) g.val = 24 := gateTag_mkGate hiP
      have hgp : gatePay (satW N) g.val = i.val := gatePay_mkGate hiP
      have hgf0 : getField (satW N) (gatePay (satW N) g.val) 0 = i.val := by rw [hgp, getField_zero_of_lt hiW]
      have hk : (satCircuit N).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [hgt]; rfl
      rw [Bool.eq_iff_iff, (satCircuit N).evalGate_orGate (bitsToInput z) hk]
      by_cases hi0 : i.val = 0
      · have hout0 : (f_SAT z)[i.val]'hi = false := by simp [hf_eq, hi0]
        rw [hout0]; simp only [Bool.false_eq_true, iff_false, not_exists, not_and]
        intro h hwire hev
        change satWire N h.val g.val = true at hwire
        rw [satWire_eq_24 hgt, if_pos (by rw [hgf0]; exact hi0), decide_eq_true_eq] at hwire
        rw [eval_notAnyValid z h hwire.1] at hev
        exact hev ⟨n, d, hnd⟩
      · have hilt : i.val < 2 * n + d + 3 := by omega
        have houti : (f_SAT z)[i.val]'hi = z[i.val]'(by omega) := by
          have hb := hbit_eq i.val (by omega) hilt
          rw [← hf_eq, List.getElem?_eq_getElem hi, List.getElem?_eq_getElem (by omega : i.val < z.length)] at hb
          exact Option.some.inj hb
        rw [houti]
        constructor
        · rintro ⟨h, hwire, hev⟩
          change satWire N h.val g.val = true at hwire
          rw [satWire_eq_24 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0] at hwire
          rcases hwire with ⟨hht, _, _⟩ | ⟨hht, _, hh0⟩
          · have hev' := (eval_invalidBitTerm z h hht).mp hev
            exact absurd ⟨n, d, hnd⟩ hev'.2.2.1
          · have hev' := (eval_validBitTerm z h hht).mp hev
            dsimp only at hev'; rw [hh0] at hev'
            have hzi := hev'.2.2.2.2
            rw [List.getElem?_eq_getElem (by omega : i.val < z.length)] at hzi
            exact Option.some.inj hzi
        · intro hzi
          have hnW : n < 2 ^ satW N := lt_two_pow_satW (by omega)
          have hdW : d < 2 ^ satW N := lt_two_pow_satW (by omega)
          have hp3 : pack3 (satW N) i.val n d < 2 ^ (3 * satW N) := pack3_lt hiW hnW hdW
          have hp3Lt : pack3 (satW N) i.val n d < 2 ^ satPayBits (satW N) := lt_of_lt_of_le hp3 (pow_le_payBits (by omega))
          let h := mkFinGate N 21 (pack3 (satW N) i.val n d) (by decide) hp3Lt
          refine ⟨h, ?_, ?_⟩
          · change satWire N h.val g.val = true
            rw [satWire_eq_24 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0,
              mkFinGate_val, gateTag_mkGate hp3Lt, gatePay_mkGate hp3Lt, getField_pack3_0 hiW hnW]
            right; exact ⟨rfl, shr_eq_zero_of_lt hp3, rfl⟩
          · rw [eval_validBitTerm z h (gateTag_mkGate hp3Lt)]
            dsimp only; rw [mkFinGate_val, gatePay_mkGate hp3Lt, getField_pack3_0 hiW hnW,
              getField_pack3_1 hiW hnW, getField_pack3_2 hiW hnW hdW]
            exact ⟨by omega, hilt, hpt, hnd, by rw [List.getElem?_eq_getElem (by omega), hzi]⟩
  · -- Invalid case: `f_SAT z = true :: z`
    have hf_eq : f_SAT z = true :: z := by
      cases z with
      | nil => rfl
      | cons b rest =>
        cases b
        · simp only [f_SAT]
          cases hp : parseHeader rest with
          | none => rfl
          | some triple =>
            rcases triple with ⟨x, d, tail⟩
            simp only []
            split
            · rename_i hcond
              have hrest := (parseHeader_eq_some_iff rest x d tail).mp hp
              exfalso; exact hvalid ⟨x.length, d, hcond.1, Or.inl ⟨x, tail, rfl, by rw [hrest]; rfl, hcond.2.1, hcond.2.2⟩⟩
            · rfl
        · simp only [f_SAT]
          cases hp : parseHeader rest with
          | none => rfl
          | some triple =>
            rcases triple with ⟨x, d, w⟩
            simp only []
            split
            · rename_i hcond
              have hrest := (parseHeader_eq_some_iff rest x d w).mp hp
              exfalso; exact hvalid ⟨x.length, d, hcond.1, Or.inr ⟨x, w, rfl, by rw [hrest]; rfl, hcond.2.1, hcond.2.2⟩⟩
            · rfl
    have houtLen : (f_SAT z).length = N + 1 := by rw [hf_eq]; rfl
    apply (satCircuit N).evalCircuit_eq_of_spec (bitsToInput z) (f_SAT z)
    · change (f_SAT z).length ≤ N + 1; omega
    · intro i
      rw [houtLen, decide_eq_true (show i.val < N + 1 from i.isLt)]
      set g := (satCircuit N).maskGate i
      have hiW : i.val < 2 ^ satW N := lt_two_pow_satW i.isLt
      have hiP : i.val < 2 ^ satPayBits (satW N) := lt_payBits_of_lt_W hiW
      have hgt : gateTag (satW N) g.val = 25 := gateTag_mkGate hiP
      have hgp : gatePay (satW N) g.val = i.val := gatePay_mkGate hiP
      have hgf0 : getField (satW N) (gatePay (satW N) g.val) 0 = i.val := by rw [hgp, getField_zero_of_lt hiW]
      have hk : (satCircuit N).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [hgt]; rfl
      rw [(satCircuit N).evalGate_orGate (bitsToInput z) hk]
      by_cases hi0 : i.val = 0
      · let h1 := mkFinGate N 1 0 (by decide) h0P
        refine ⟨h1, ?_, eval_constTrue N _ h1 (gateTag_mkGate h0P)⟩
        change satWire N h1.val g.val = true
        rw [satWire_eq_25 hgt, if_pos (by rw [hgf0]; exact hi0), decide_eq_true_eq,
          mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        exact ⟨rfl, rfl⟩
      · let hNot := mkFinGate N 22 0 (by decide) h0P
        refine ⟨hNot, ?_, (eval_notAnyValid z hNot (gateTag_mkGate h0P)).mpr hvalid⟩
        change satWire N hNot.val g.val = true
        rw [satWire_eq_25 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq,
          mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        left; exact ⟨rfl, rfl⟩
    · intro i hi
      set g := (satCircuit N).valGate i
      have hiW : i.val < 2 ^ satW N := lt_two_pow_satW i.isLt
      have hiP : i.val < 2 ^ satPayBits (satW N) := lt_payBits_of_lt_W hiW
      have hgt : gateTag (satW N) g.val = 24 := gateTag_mkGate hiP
      have hgp : gatePay (satW N) g.val = i.val := gatePay_mkGate hiP
      have hgf0 : getField (satW N) (gatePay (satW N) g.val) 0 = i.val := by rw [hgp, getField_zero_of_lt hiW]
      have hk : (satCircuit N).kind g = .orGate := by rw [satCircuit_kind]; unfold satKind; dsimp only; rw [hgt]; rfl
      rw [Bool.eq_iff_iff, (satCircuit N).evalGate_orGate (bitsToInput z) hk]
      by_cases hi0 : i.val = 0
      · have hout0 : (f_SAT z)[i.val]'hi = true := by simp [hf_eq, hi0]
        rw [hout0]; simp only [iff_true]
        let hNot := mkFinGate N 22 0 (by decide) h0P
        refine ⟨hNot, ?_, (eval_notAnyValid z hNot (gateTag_mkGate h0P)).mpr hvalid⟩
        change satWire N hNot.val g.val = true
        rw [satWire_eq_24 hgt, if_pos (by rw [hgf0]; exact hi0), decide_eq_true_eq,
          mkFinGate_val, gateTag_mkGate h0P, gatePay_mkGate h0P]
        exact ⟨rfl, rfl⟩
      · have hiN : i.val ≤ N := Nat.le_of_lt_succ i.isLt
        have houti : (f_SAT z)[i.val]'hi = z[i.val - 1]'(by omega) := by
          have hb : (f_SAT z)[i.val]? = z[i.val - 1]? := by
            rw [hf_eq]
            have hsucc : i.val = (i.val - 1) + 1 := by omega
            conv_lhs => rw [hsucc]
            rfl
          rw [List.getElem?_eq_getElem hi, List.getElem?_eq_getElem (by omega : i.val - 1 < z.length)] at hb
          exact Option.some.inj hb
        rw [houti]
        constructor
        · rintro ⟨h, hwire, hev⟩
          change satWire N h.val g.val = true at hwire
          rw [satWire_eq_24 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0] at hwire
          rcases hwire with ⟨hht, _, hh0⟩ | ⟨hht, _, _⟩
          · have hev' := (eval_invalidBitTerm z h hht).mp hev
            dsimp only at hev'; rw [hh0] at hev'
            have hzi := hev'.2.2.2
            rw [List.getElem?_eq_getElem (by omega : i.val - 1 < z.length)] at hzi
            exact Option.some.inj hzi
          · have hev' := (eval_validBitTerm z h hht).mp hev
            exact absurd ⟨_, _, hev'.2.2.2.1⟩ hvalid
        · intro hzi
          let h := mkFinGate N 23 i.val (by decide) hiP
          refine ⟨h, ?_, ?_⟩
          · change satWire N h.val g.val = true
            rw [satWire_eq_24 hgt, if_neg (by rw [hgf0]; exact hi0), decide_eq_true_eq, hgf0,
              mkFinGate_val, gateTag_mkGate hiP, gatePay_mkGate hiP, getField_zero_of_lt hiW]
            left; exact ⟨rfl, by simpa [one_mul] using shr_eq_zero_of_lt (W := satW N) (k := 1) (by simpa using hiW), rfl⟩
          · rw [eval_invalidBitTerm z h (gateTag_mkGate hiP)]
            dsimp only; rw [mkFinGate_val, gatePay_mkGate hiP, getField_zero_of_lt hiW]
            exact ⟨by omega, hiN, hvalid, by rw [List.getElem?_eq_getElem (by omega), hzi]⟩

/-! ## Section 5: DLOGTIME Uniformity Witnesses and `f_SAT_in_DLOGTIMEUniformAC0` -/

/-! ### Section 5a: Structured `SProg` Compiler and Bit-Cost Bounds -/

private theorem log2_le_of_lt_pow {x k : ℕ} (hx : x < 2 ^ k) : Nat.log2 x ≤ k := by
  by_cases h0 : x = 0
  · subst h0; simp
  · rw [Nat.log2_eq_log_two]
    have h1 : 2 ^ Nat.log 2 x ≤ x := Nat.pow_log_le_self 2 h0
    have h2 : 2 ^ Nat.log 2 x < 2 ^ k := lt_of_le_of_lt h1 hx
    have h3 : Nat.log 2 x < k := (Nat.pow_lt_pow_iff_right (by decide : 1 < 2)).mp h2
    omega

private theorem satW_le_three_L (N : ℕ) : satW N ≤ 3 * (Nat.clog 2 (N + 2) + 1) := by
  have h1 := satW_le_clog N
  have h2 := clog2_pos N
  omega

private theorem log2_gate_le {N : ℕ} (g : Fin (satCircuit N).size) :
    Nat.log2 g.val ≤ 14 * satW N + 5 := by
  apply log2_le_of_lt_pow
  have hlt : g.val < satNumTags * 2 ^ satPayBits (satW N) := g.isLt
  have hpow : 2 ^ (14 * satW N + 5) = 32 * 2 ^ (14 * satW N) := by rw [pow_add]; ring
  unfold satNumTags satPayBits at hlt
  omega

private theorem log2_and_le_left (a b : ℕ) : Nat.log2 (a &&& b) ≤ Nat.log2 a :=
  log2_le_of_le Nat.and_le_left

private theorem log2_and_le_right (a b : ℕ) : Nat.log2 (a &&& b) ≤ Nat.log2 b :=
  log2_le_of_le Nat.and_le_right

private theorem log2_sub_le (a b : ℕ) : Nat.log2 (a - b) ≤ Nat.log2 a :=
  log2_le_of_le (Nat.sub_le a b)

private theorem log2_shr_le (a k : ℕ) : Nat.log2 (a >>> k) ≤ Nat.log2 a := by
  rw [Nat.shiftRight_eq_div_pow]
  exact log2_le_of_le (Nat.div_le_self a _)

private theorem log2_shl_le (a k : ℕ) : Nat.log2 (a <<< k) ≤ Nat.log2 a + k + 1 := by
  apply log2_le_of_lt_pow
  rw [Nat.shiftLeft_eq, show Nat.log2 a + k + 1 = (Nat.log2 a + 1) + k by omega, pow_add]
  exact Nat.mul_lt_mul_of_pos_right (self_lt_two_pow_log2_succ a) (Nat.two_pow_pos k)

private theorem log2_add_le (a b : ℕ) : Nat.log2 (a + b) ≤ max (Nat.log2 a) (Nat.log2 b) + 2 := by
  apply log2_le_of_lt_pow
  have ha := self_lt_two_pow_log2_succ a
  have hb := self_lt_two_pow_log2_succ b
  have hm1 : 2 ^ (Nat.log2 a + 1) ≤ 2 ^ (max (Nat.log2 a) (Nat.log2 b) + 1) :=
    Nat.pow_le_pow_right (by decide) (by omega)
  have hm2 : 2 ^ (Nat.log2 b + 1) ≤ 2 ^ (max (Nat.log2 a) (Nat.log2 b) + 1) :=
    Nat.pow_le_pow_right (by decide) (by omega)
  rw [show max (Nat.log2 a) (Nat.log2 b) + 2 = (max (Nat.log2 a) (Nat.log2 b) + 1) + 1 by omega, pow_succ']
  omega

private theorem log2_ite_01 (P : Prop) [Decidable P] : Nat.log2 (if P then 1 else 0) = 0 := by
  split_ifs <;> decide

private theorem log2_one_shl (k : ℕ) : Nat.log2 (1 <<< k) = k := by
  rw [Nat.shiftLeft_eq, one_mul, Nat.log2_two_pow]

private theorem satL_le_W {W : ℕ} (hW : 5 ≤ W) : satL W ≤ W := by
  have h1 : Nat.log2 W < W := by
    have := Nat.lt_two_pow_self (n := Nat.log2 W)
    have := two_pow_log2_le_self (by omega : 1 ≤ W)
    omega
  unfold satL; omega

private theorem satShB_le_W {W : ℕ} (hW : 5 ≤ W) : satShB W ≤ W := by
  unfold satShB; have := satL_le_W hW; omega

private theorem satShM_le_W {W : ℕ} (hW : 5 ≤ W) : satShM W ≤ W := by
  have hL := satL_le_W hW
  have h1 : Nat.log2 (satL W) ≤ Nat.log2 W := log2_le_of_le hL
  unfold satShM satL at *; omega

private theorem satB_le_ten_W {W : ℕ} (hW : 5 ≤ W) : satB W ≤ 10 * W := by
  have h1 := satCarryBits_le hW
  have hM : 1 ≤ satM W := by rw [satM_eq_pow]; exact Nat.one_le_two_pow
  have : satB W + 1 ≤ (satB W + 1) * satM W := Nat.le_mul_of_pos_right _ hM
  omega

private theorem satPadLen_clog_eq (n : ℕ) : Nat.clog 2 (n + 2) = Nat.log2 (n + 1) + 1 := by
  rw [Nat.log2_eq_log_two]
  have h1 : 2 ^ Nat.log 2 (n + 1) < n + 2 :=
    lt_of_le_of_lt (Nat.pow_log_le_self 2 (by omega)) (by omega)
  have h2 : n + 2 ≤ 2 ^ (Nat.log 2 (n + 1) + 1) :=
    Nat.lt_pow_succ_log_self (by decide : 1 < 2) (n + 1)
  have hle : Nat.clog 2 (n + 2) ≤ Nat.log 2 (n + 1) + 1 :=
    (Nat.clog_le_iff_le_pow (by decide : 1 < 2)).mpr h2
  have hgt : Nat.log 2 (n + 1) < Nat.clog 2 (n + 2) :=
    (Nat.lt_clog_iff_pow_lt (by decide : 1 < 2)).mpr h1
  omega

private theorem bitRevNat_eq_bitRevAux (w x acc : ℕ) :
    bitRevNat w x acc = bitRevAux w x acc := by
  induction w generalizing x acc with
  | zero => rfl
  | succ w ih => simp only [bitRevNat, bitRevAux, ih]

private theorem popcountNat_eq_popcount (n : ℕ) : popcountNat n = popcount n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    cases n with
    | zero => rw [popcountNat, popcount_zero]
    | succ m =>
      rw [popcountNat, popcount, ih ((m + 1) / 2) (Nat.div_lt_self (Nat.succ_pos m) (by decide))]

/-- Non-control-flow instruction semantics on a register bank. -/
private def execNonCtrl {R : ℕ} (r : Fin R → ℕ) : DLogInstr R → Fin R → ℕ
  | .loadConst dst val => Function.update r dst val
  | .copy dst src => Function.update r dst (r src)
  | .inc dst => Function.update r dst (r dst + 1)
  | .dec dst => Function.update r dst (r dst - 1)
  | .shl1 dst src => Function.update r dst (2 * r src)
  | .shr1 dst src => Function.update r dst (r src / 2)
  | .lsb dst src => Function.update r dst (r src % 2)
  | .log2 dst src => Function.update r dst (Nat.log2 (r src))
  | .add dst a b => Function.update r dst (r a + r b)
  | .sub dst a b => Function.update r dst (r a - r b)
  | .eq dst a b => Function.update r dst (if r a = r b then 1 else 0)
  | .lt dst a b => Function.update r dst (if r a < r b then 1 else 0)
  | .bitAnd dst a b => Function.update r dst (r a &&& r b)
  | .bitOr dst a b => Function.update r dst (r a ||| r b)
  | .bitXor dst a b => Function.update r dst (r a ^^^ r b)
  | .shl dst src amt => Function.update r dst (r src <<< r amt)
  | .shr dst src amt => Function.update r dst (r src >>> r amt)
  | .bitRev dst src width => Function.update r dst (bitRevNat (r width) (r src) 0)
  | .popcount dst src => Function.update r dst (popcountNat (r src))
  | _ => r

private def DLogInstr.isNonCtrl {R : ℕ} : DLogInstr R → Bool
  | .jz _ _ => false
  | .jnz _ _ => false
  | .jmp _ => false
  | .halt => false
  | _ => true

/-- Structured DLOGTIME register-machine program. -/
private inductive SProg (R : ℕ) : Type
  | nop
  | instr (i : DLogInstr R)
  | seq (p q : SProg R)
  | ite (cond : Fin R) (t f : SProg R)
  | whileNZ (cond : Fin R) (body : SProg R)

private def SProg.compile {R : ℕ} (base : ℕ) : SProg R → List (DLogInstr R)
  | .nop => []
  | .instr i => [i]
  | .seq p q =>
      let cp := p.compile base
      cp ++ q.compile (base + cp.length)
  | .ite cond t f =>
      let ct := t.compile (base + 1)
      let cf := f.compile (base + 1 + ct.length + 1)
      [.jz cond (base + 1 + ct.length + 1)] ++ ct ++ [.jmp (base + 1 + ct.length + 1 + cf.length)] ++ cf
  | .whileNZ cond body =>
      let cb := body.compile (base + 1)
      [.jz cond (base + 1 + cb.length + 1)] ++ cb ++ [.jmp base]

private abbrev SProg.toMachine {R : ℕ} (hR : 3 ≤ R) (p : SProg R) : DLogTimeMachine :=
  ⟨R, hR, p.compile 0 ++ [.halt]⟩

private def SProg.seqList {R : ℕ} : List (SProg R) → SProg R
  | [] => .nop
  | [p] => p
  | p :: ps => .seq p (seqList ps)

private def SProg.instrs {R : ℕ} (is : List (DLogInstr R)) : SProg R :=
  seqList (is.map .instr)

private def SliceAt (M : DLogTimeMachine) (base : ℕ) (code : List (DLogInstr M.numRegs)) : Prop :=
  ∀ i (hi : i < code.length), M.prog[base + i]? = some code[i]

private theorem SliceAt.at_zero {M : DLogTimeMachine} {base : ℕ} {i : DLogInstr M.numRegs}
    {rest : List (DLogInstr M.numRegs)} (h : SliceAt M base (i :: rest)) :
    M.prog[base]? = some i := by
  have := h 0 (Nat.zero_lt_succ _)
  simpa using this

private theorem SliceAt.append_left {M : DLogTimeMachine} {base : ℕ}
    {a b : List (DLogInstr M.numRegs)} (h : SliceAt M base (a ++ b)) :
    SliceAt M base a := by
  intro i hi
  have := h i (by simp; omega)
  rwa [List.getElem_append_left hi] at this

private theorem SliceAt.append_right {M : DLogTimeMachine} {base : ℕ}
    {a b : List (DLogInstr M.numRegs)} (h : SliceAt M base (a ++ b)) :
    SliceAt M (base + a.length) b := by
  intro i hi
  have := h (a.length + i) (by simp; omega)
  rw [← Nat.add_assoc] at this
  have hget : (a ++ b)[a.length + i]'(by simp; omega) = b[i] := by
    rw [List.getElem_append_right (Nat.le_add_right _ _)]
    congr 1; omega
  rwa [hget] at this

private theorem SliceAt.of_toMachine {R : ℕ} (hR : 3 ≤ R) (p : SProg R) :
    SliceAt (p.toMachine hR) 0 (p.compile 0) := by
  unfold SliceAt SProg.toMachine
  intro i hi
  rw [Nat.zero_add, List.getElem?_append_left hi, List.getElem?_eq_getElem hi]

private theorem toMachine_halt_step {R : ℕ} (hR : 3 ≤ R) (p : SProg R) (r : Fin R → ℕ) :
    (p.toMachine hR).step ⟨(p.compile 0).length, r⟩ = none := by
  unfold DLogTimeMachine.step SProg.toMachine
  simp

/-- Relocatable execution of `SProg` at code offset `base`. -/
private abbrev SRun (M : DLogTimeMachine) (base : ℕ) (p : SProg M.numRegs)
    (r r' : Fin M.numRegs → ℕ) (cost : ℕ) : Prop :=
  M.Run cost ⟨base, r⟩ ⟨base + (p.compile base).length, r'⟩

private theorem srun_nop {M : DLogTimeMachine} {base : ℕ} (r : Fin M.numRegs → ℕ) :
    SRun M base .nop r r 0 := by
  simpa [SRun, SProg.compile] using DLogTimeMachine.Run.refl (M := M) ⟨base, r⟩

private theorem srun_instr {M : DLogTimeMachine} {base : ℕ} (i : DLogInstr M.numRegs)
    (hnc : i.isNonCtrl = true) (hSlice : SliceAt M base [i]) (r : Fin M.numRegs → ℕ) :
    SRun M base (.instr i) r (execNonCtrl r i) (i.cost r) := by
  have hprog : M.prog[base]? = some i := hSlice.at_zero
  have hstep : M.step ⟨base, r⟩ = some (⟨base + 1, execNonCtrl r i⟩, i.cost r) := by
    unfold DLogTimeMachine.step
    rw [hprog]
    cases i <;> simp [DLogInstr.isNonCtrl] at hnc <;> rfl
  simpa [SRun, SProg.compile] using
    DLogTimeMachine.Run.step hstep (DLogTimeMachine.Run.refl _)

private theorem srun_seq {M : DLogTimeMachine} {base : ℕ} {p q : SProg M.numRegs}
    {r r1 r2 : Fin M.numRegs → ℕ} {c1 c2 : ℕ}
    (hp : SRun M base p r r1 c1)
    (hq : SRun M (base + (p.compile base).length) q r1 r2 c2) :
    SRun M base (.seq p q) r r2 (c1 + c2) := by
  unfold SRun at hp hq ⊢
  simp only [SProg.compile, List.length_append]
  rw [← Nat.add_assoc]
  exact hp.trans hq

private theorem srun_ite_true {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {t f : SProg M.numRegs} {r r' : Fin M.numRegs → ℕ} {c : ℕ}
    (hSlice : SliceAt M base ((SProg.ite cond t f).compile base))
    (hcond : r cond ≠ 0)
    (ht : SRun M (base + 1) t r r' c) :
    SRun M base (.ite cond t f) r r' ((Nat.log2 (r cond) + 1) + (c + 1)) := by
  simp only [SProg.compile, List.append_assoc] at hSlice
  set ct := t.compile (base + 1)
  set cf := f.compile (base + 1 + ct.length + 1)
  have h_jz : M.prog[base]? = some (.jz cond (base + 1 + ct.length + 1)) :=
    (hSlice.append_left).at_zero
  have h_after_t : SliceAt M (base + 1 + ct.length)
      ([.jmp (base + 1 + ct.length + 1 + cf.length)] ++ cf) := by
    have h1 := hSlice.append_right
    simp only [List.length_singleton] at h1
    exact h1.append_right
  have h_jmp : M.prog[base + 1 + ct.length]? =
      some (.jmp (base + 1 + ct.length + 1 + cf.length)) :=
    (h_after_t.append_left).at_zero
  have hstep1 : M.step ⟨base, r⟩ = some (⟨base + 1, r⟩, Nat.log2 (r cond) + 1) := by
    unfold DLogTimeMachine.step; rw [h_jz]; simp [DLogInstr.cost, hcond]
  have hstep2 : M.step ⟨base + 1 + ct.length, r'⟩ =
      some (⟨base + 1 + ct.length + 1 + cf.length, r'⟩, 1) := by
    unfold DLogTimeMachine.step; rw [h_jmp]; rfl
  have hrun2 : M.Run 1 ⟨base + 1 + ct.length, r'⟩
      ⟨base + 1 + ct.length + 1 + cf.length, r'⟩ :=
    DLogTimeMachine.Run.step hstep2 (DLogTimeMachine.Run.refl _)
  have hlen : base + ((SProg.ite cond t f).compile base).length =
      base + 1 + ct.length + 1 + cf.length := by
    simp only [SProg.compile, List.length_append, List.length_singleton, ct, cf]; omega
  unfold SRun; rw [hlen]
  exact DLogTimeMachine.Run.step hstep1 (ht.trans hrun2)

private theorem srun_ite_false {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {t f : SProg M.numRegs} {r r' : Fin M.numRegs → ℕ} {c : ℕ}
    (hSlice : SliceAt M base ((SProg.ite cond t f).compile base))
    (hcond : r cond = 0)
    (hf : SRun M (base + 1 + (t.compile (base + 1)).length + 1) f r r' c) :
    SRun M base (.ite cond t f) r r' (1 + c) := by
  simp only [SProg.compile, List.append_assoc] at hSlice
  set ct := t.compile (base + 1)
  set cf := f.compile (base + 1 + ct.length + 1)
  have h_jz : M.prog[base]? = some (.jz cond (base + 1 + ct.length + 1)) :=
    (hSlice.append_left).at_zero
  have hstep1 : M.step ⟨base, r⟩ = some (⟨base + 1 + ct.length + 1, r⟩, 1) := by
    unfold DLogTimeMachine.step; rw [h_jz]; simp [DLogInstr.cost, hcond]
  have hlen : base + ((SProg.ite cond t f).compile base).length =
      base + 1 + ct.length + 1 + cf.length := by
    simp only [SProg.compile, List.length_append, List.length_singleton, ct, cf]; omega
  unfold SRun; rw [hlen]
  exact DLogTimeMachine.Run.step hstep1 hf

private theorem srun_whileNZ_false {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {body : SProg M.numRegs} {r : Fin M.numRegs → ℕ}
    (hSlice : SliceAt M base ((SProg.whileNZ cond body).compile base))
    (hcond : r cond = 0) :
    SRun M base (.whileNZ cond body) r r 1 := by
  simp only [SProg.compile, List.append_assoc] at hSlice
  set cb := body.compile (base + 1)
  have h_jz : M.prog[base]? = some (.jz cond (base + 1 + cb.length + 1)) :=
    (hSlice.append_left).at_zero
  have hstep : M.step ⟨base, r⟩ = some (⟨base + 1 + cb.length + 1, r⟩, 1) := by
    unfold DLogTimeMachine.step; rw [h_jz]; simp [DLogInstr.cost, hcond]
  have hlen : base + ((SProg.whileNZ cond body).compile base).length =
      base + 1 + cb.length + 1 := by
    simp only [SProg.compile, List.length_append, List.length_singleton, cb]; omega
  unfold SRun; rw [hlen]
  exact DLogTimeMachine.Run.step hstep (DLogTimeMachine.Run.refl _)

private theorem srun_whileNZ_step {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {body : SProg M.numRegs} {r r1 r2 : Fin M.numRegs → ℕ} {c1 c2 : ℕ}
    (hSlice : SliceAt M base ((SProg.whileNZ cond body).compile base))
    (hcond : r cond ≠ 0)
    (hbody : SRun M (base + 1) body r r1 c1)
    (hrest : SRun M base (.whileNZ cond body) r1 r2 c2) :
    SRun M base (.whileNZ cond body) r r2 ((Nat.log2 (r cond) + 1) + (c1 + (1 + c2))) := by
  simp only [SProg.compile, List.append_assoc] at hSlice
  set cb := body.compile (base + 1)
  have h_jz : M.prog[base]? = some (.jz cond (base + 1 + cb.length + 1)) :=
    (hSlice.append_left).at_zero
  have h_jmp : M.prog[base + 1 + cb.length]? = some (.jmp base) := by
    have h1 := hSlice.append_right
    simp only [List.length_singleton] at h1
    exact (h1.append_right).at_zero
  have hstep1 : M.step ⟨base, r⟩ = some (⟨base + 1, r⟩, Nat.log2 (r cond) + 1) := by
    unfold DLogTimeMachine.step; rw [h_jz]; simp [DLogInstr.cost, hcond]
  have hstep2 : M.step ⟨base + 1 + cb.length, r1⟩ = some (⟨base, r1⟩, 1) := by
    unfold DLogTimeMachine.step; rw [h_jmp]; rfl
  exact DLogTimeMachine.Run.step hstep1 (hbody.trans (DLogTimeMachine.Run.step hstep2 hrest))

private theorem slice_ite_then {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {t f : SProg M.numRegs} (h : SliceAt M base ((SProg.ite cond t f).compile base)) :
    SliceAt M (base + 1) (t.compile (base + 1)) := by
  simp only [SProg.compile, List.append_assoc] at h
  have h1 := h.append_right; simp only [List.length_singleton] at h1
  exact h1.append_left

private theorem slice_ite_else {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {t f : SProg M.numRegs} (h : SliceAt M base ((SProg.ite cond t f).compile base)) :
    SliceAt M (base + 1 + (t.compile (base + 1)).length + 1)
      (f.compile (base + 1 + (t.compile (base + 1)).length + 1)) := by
  simp only [SProg.compile, List.append_assoc] at h
  have h1 := h.append_right; simp only [List.length_singleton] at h1
  have h2 := h1.append_right
  have h3 := h2.append_right; simp only [List.length_singleton] at h3
  exact h3

private theorem slice_while_body {M : DLogTimeMachine} {base : ℕ} {cond : Fin M.numRegs}
    {body : SProg M.numRegs} (h : SliceAt M base ((SProg.whileNZ cond body).compile base)) :
    SliceAt M (base + 1) (body.compile (base + 1)) := by
  simp only [SProg.compile, List.append_assoc] at h
  have h1 := h.append_right; simp only [List.length_singleton] at h1
  exact h1.append_left

/-- Pure straight-line + branching evaluator for loop-free `SProg`. -/
private def SProg.isSL {R : ℕ} : SProg R → Bool
  | .nop => true
  | .instr i => i.isNonCtrl
  | .seq p q => p.isSL && q.isSL
  | .ite _ t f => t.isSL && f.isSL
  | .whileNZ _ _ => false

private def SProg.evalSL {R : ℕ} : SProg R → (Fin R → ℕ) → (Fin R → ℕ) × ℕ
  | .nop, r => (r, 0)
  | .instr i, r => (execNonCtrl r i, i.cost r)
  | .seq p q, r =>
      let res1 := p.evalSL r
      let res2 := q.evalSL res1.1
      (res2.1, res1.2 + res2.2)
  | .ite cond t f, r =>
      if r cond ≠ 0 then
        let res := t.evalSL r
        (res.1, (Nat.log2 (r cond) + 1) + (res.2 + 1))
      else
        let res := f.evalSL r
        (res.1, 1 + res.2)
  | .whileNZ _ _, r => (r, 0)

private theorem evalSL_seq {R : ℕ} (p q : SProg R) (r : Fin R → ℕ) :
    (SProg.seq p q).evalSL r = ((q.evalSL (p.evalSL r).1).1, (p.evalSL r).2 + (q.evalSL (p.evalSL r).1).2) := rfl

private theorem extractStep_cost_le {x y c W A : ℕ}
    (hc : c = max x y + 1 + (W + x + 1)) (hx : x ≤ A) (hy : y ≤ A) :
    c ≤ 2 * A + W + 2 := by omega

private theorem srun_evalSL {M : DLogTimeMachine} {base : ℕ} (p : SProg M.numRegs)
    (hsl : p.isSL = true) (hSlice : SliceAt M base (p.compile base)) (r : Fin M.numRegs → ℕ) :
    SRun M base p r (p.evalSL r).1 (p.evalSL r).2 := by
  induction p generalizing base r with
  | nop => exact srun_nop r
  | instr i => exact srun_instr i hsl hSlice r
  | seq p q ihp ihq =>
      simp only [SProg.isSL, Bool.and_eq_true] at hsl
      simp only [SProg.compile] at hSlice
      have hp := ihp hsl.1 hSlice.append_left r
      have hq := ihq hsl.2 hSlice.append_right (p.evalSL r).1
      exact srun_seq hp hq
  | ite cond t f iht ihf =>
      simp only [SProg.isSL, Bool.and_eq_true] at hsl
      simp only [SProg.evalSL]
      by_cases hc : r cond ≠ 0
      · rw [if_pos hc]
        exact srun_ite_true hSlice hc (iht hsl.1 (slice_ite_then hSlice) r)
      · rw [if_neg hc]
        have hc0 : r cond = 0 := Classical.byContradiction hc
        exact srun_ite_false hSlice hc0 (ihf hsl.2 (slice_ite_else hSlice) r)
  | whileNZ _ _ => simp [SProg.isSL] at hsl

private def initRegs (R : ℕ) (a₀ a₁ a₂ : ℕ) : Fin R → ℕ :=
  fun r => if r.val = 0 then a₀ else if r.val = 1 then a₁ else if r.val = 2 then a₂ else 0

private theorem toMachine_computesWithin {R : ℕ} (hR : 3 ≤ R) (p : SProg R)
    {a₀ a₁ a₂ out budget cost : ℕ} {rFinal : Fin R → ℕ}
    (hrun : SRun (p.toMachine hR) 0 p (initRegs R a₀ a₁ a₂) rFinal cost)
    (hout : rFinal ⟨0, by omega⟩ = out)
    (hcost : cost ≤ budget) :
    (p.toMachine hR).ComputesWithin a₀ a₁ a₂ out budget := by
  refine ⟨cost, ⟨(p.compile 0).length, rFinal⟩, ?_, toMachine_halt_step hR p rFinal, hout, hcost⟩
  unfold SRun at hrun
  rw [Nat.zero_add] at hrun
  exact hrun

private theorem toMachine_computesWithin_evalSL {R : ℕ} (hR : 3 ≤ R) (p : SProg R)
    (hsl : p.isSL = true) {a₀ a₁ a₂ out budget : ℕ}
    (hout : (p.evalSL (initRegs R a₀ a₁ a₂)).1 ⟨0, by omega⟩ = out)
    (hcost : (p.evalSL (initRegs R a₀ a₁ a₂)).2 ≤ budget) :
    (p.toMachine hR).ComputesWithin a₀ a₁ a₂ out budget :=
  toMachine_computesWithin hR p (srun_evalSL (M := p.toMachine hR) p hsl (SliceAt.of_toMachine hR p) _) hout hcost

/-! ### Section 5b: Uniformity Machines for `maxOut`, `size`, `valGate`, `maskGate`, `layer`, `inputPos` -/

/-- Helper subroutine: given `r[0] = N`, sets `r[rW] = satW N` and `r[rP14] = 14 * satW N`
using scratch register `rTmp`. Preserves all other registers. -/
private def progComputeWP14 {R : ℕ} (r0 rW rP14 rTmp : Fin R) : SProg R :=
  SProg.instrs [
    .copy rW r0,
    .inc rW,
    .log2 rW rW,
    .loadConst rTmp 5,
    .add rW rW rTmp,        -- rW = satW N
    .shl1 rP14 rW,          -- 2 * W
    .shl1 rTmp rP14,        -- 4 * W
    .add rP14 rP14 rTmp,    -- 6 * W
    .shl1 rTmp rTmp,        -- 8 * W
    .add rP14 rP14 rTmp     -- 14 * W
  ]

private theorem progComputeWP14_eval {R : ℕ} {r0 rW rP14 rTmp : Fin R}
    (h0W : r0 ≠ rW) (h0P : r0 ≠ rP14) (h0T : r0 ≠ rTmp)
    (hWP : rW ≠ rP14) (hWT : rW ≠ rTmp) (hPT : rP14 ≠ rTmp)
    (r : Fin R → ℕ) :
    let res := (progComputeWP14 r0 rW rP14 rTmp).evalSL r
    let W := satW (r r0)
    res.1 rW = W ∧
    res.1 rP14 = satPayBits W ∧
    (∀ k, k ≠ rW → k ≠ rP14 → k ≠ rTmp → res.1 k = r k) ∧
    res.2 ≤ 30 * (Nat.clog 2 (r r0 + 2) + 1) := by
  have hW_le := satW_le_three_L (r r0)
  have hlogN0 : Nat.log2 (r r0) ≤ Nat.clog 2 (r r0 + 2) := log2_le_clog2 (r r0)
  have hlogN : Nat.log2 (r r0 + 1) ≤ Nat.clog 2 (r r0 + 2) := by
    rw [Nat.log2_eq_log_two]
    exact (Nat.log_le_clog 2 (r r0 + 1)).trans (Nat.clog_mono_right 2 (by omega))
  have hlogW : Nat.log2 (satW (r r0)) ≤ satW (r r0) := by
    have := Nat.lt_two_pow_self (n := Nat.log2 (satW (r r0)))
    have hW5 := satW_ge_five (r r0)
    have := two_pow_log2_le_self (show 1 ≤ satW (r r0) by omega)
    omega
  have hlog6W : Nat.log2 (2 * satW (r r0) + 2 * (2 * satW (r r0))) ≤ satW (r r0) := by
    apply log2_le_of_lt_pow
    have hW5 := satW_ge_five (r r0)
    have h6 : ∀ k, 5 ≤ k → 6 * k < 2 ^ k := by
      intro k hk
      induction k with
      | zero => omega
      | succ k ih =>
        by_cases hk5 : k = 4
        · subst hk5; decide
        · have := ih (by omega); rw [pow_succ']; omega
    have := h6 (satW (r r0)) hW5; omega
  have hlog8W : Nat.log2 (2 * (2 * (2 * satW (r r0)))) ≤ satW (r r0) + 1 := by
    apply log2_le_of_lt_pow
    have hW5 := satW_ge_five (r r0)
    have h8 : ∀ k, 5 ≤ k → 8 * k < 2 ^ (k + 1) := by
      intro k hk
      induction k with
      | zero => omega
      | succ k ih =>
        by_cases hk5 : k = 4
        · subst hk5; decide
        · have := ih (by omega); rw [pow_succ']; omega
    have := h8 (satW (r r0)) hW5; omega
  have hlog2W : Nat.log2 (2 * satW (r r0)) ≤ satW (r r0) :=
    (log2_le_of_le (by omega : 2 * satW (r r0) ≤ 2 * satW (r r0) + 2 * (2 * satW (r r0)))).trans hlog6W
  have hlog4W : Nat.log2 (2 * (2 * satW (r r0))) ≤ satW (r r0) :=
    (log2_le_of_le (by omega : 2 * (2 * satW (r r0)) ≤ 2 * satW (r r0) + 2 * (2 * satW (r r0)))).trans hlog6W
  have hlog5 : Nat.log2 5 = 2 := by decide
  have hloglog : Nat.log2 (Nat.log2 (r r0 + 1)) ≤ Nat.log2 (r r0 + 1) := by
    by_cases h0 : Nat.log2 (r r0 + 1) = 0
    · simp [h0]
    · have := Nat.lt_two_pow_self (n := Nat.log2 (Nat.log2 (r r0 + 1)))
      have := two_pow_log2_le_self (show 1 ≤ Nat.log2 (r r0 + 1) by omega)
      omega
  simp only [progComputeWP14, SProg.instrs, SProg.seqList, List.map, SProg.evalSL,
    execNonCtrl, DLogInstr.cost, Function.update_self,
    Function.update_of_ne hWP, Function.update_of_ne hWP.symm,
    Function.update_of_ne hWT, Function.update_of_ne hWT.symm,
    Function.update_of_ne hPT, Function.update_of_ne hPT.symm]
  refine ⟨rfl, ?_, fun k hkW hkP hkT => ?_, ?_⟩
  · unfold satPayBits satW; omega
  · simp [Function.update_of_ne hkW, Function.update_of_ne hkP, Function.update_of_ne hkT]
  · change _ ≤ 30 * (Nat.clog 2 (r r0 + 2) + 1)
    unfold satW at hW_le hlogW hlog6W hlog8W hlog2W hlog4W
    omega

/-- `maxOutMachine`: computes `N + 1`. -/
private def satMaxOutMachine : DLogTimeMachine :=
  ⟨3, le_rfl, [.inc ⟨0, by omega⟩, .halt]⟩

private theorem satMaxOut_uniform (N : ℕ) :
    satMaxOutMachine.ComputesWithin N 0 0 (satCircuit N).maxOut (logSpaceBound 1 N) := by
  refine ⟨_, _, DLogTimeMachine.Run.step rfl (DLogTimeMachine.Run.refl _), rfl, ?_, ?_⟩
  · simp [satMaxOutMachine, DLogTimeMachine.initState, satCircuit]
  · have := log2_le_clog2 N
    simp [logSpaceBound, DLogInstr.cost, DLogTimeMachine.initState]; omega

/-- `sizeMachine`: computes `satNumTags * 2 ^ satPayBits (satW N) = 26 <<< (14 * satW N)`. -/
private def satSizeProg : SProg 5 :=
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩)
    (SProg.instrs [.loadConst ⟨0, by decide⟩ 26, .shl ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨4, by decide⟩])

private def satSizeMachine : DLogTimeMachine := satSizeProg.toMachine (by decide)

private theorem satSize_uniform (N : ℕ) :
    satSizeMachine.ComputesWithin N 0 0 (satCircuit N).size (logSpaceBound 100 N) := by
  let r0 : Fin 5 → ℕ := initRegs 5 N 0 0
  apply toMachine_computesWithin_evalSL (by decide) satSizeProg (by decide)
  · have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
      (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
    have hr0 : r0 ⟨0, by decide⟩ = N := rfl
    simp only [satSizeProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      Function.update_self, Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩)]
    rw [hp.2.1, hr0]
    simp [satCircuit, satNumTags, Nat.shiftLeft_eq]
  · have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
      (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
    have hr0 : r0 ⟨0, by decide⟩ = N := rfl
    simp only [satSizeProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩)]
    rw [hp.2.1, hr0]
    have hW := satW_le_three_L N
    have h26 : Nat.log2 26 = 4 := by decide
    have hc := hp.2.2.2; rw [hr0] at hc; dsimp only [r0] at hc
    unfold logSpaceBound satPayBits
    omega

/-- `valGateMachine` / `maskGateMachine`: computes `mkGate (satW N) tag i = (tag <<< (14 * W)) + i`. -/
private def satOutGateProg (tag : ℕ) : SProg 5 :=
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩)
    (SProg.instrs [
      .loadConst ⟨0, by decide⟩ tag,
      .shl ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨4, by decide⟩,
      .add ⟨0, by decide⟩ ⟨0, by decide⟩ ⟨1, by decide⟩
    ])

private def satValGateMachine : DLogTimeMachine := (satOutGateProg 24).toMachine (by decide)
private def satMaskGateMachine : DLogTimeMachine := (satOutGateProg 25).toMachine (by decide)

private theorem satOutGate_uniform (tag : ℕ) (htag : tag ≤ 25) (N : ℕ) (i : Fin (satCircuit N).maxOut) :
    ((satOutGateProg tag).toMachine (by decide)).ComputesWithin N i.val 0
      (mkGate (satW N) tag i.val) (logSpaceBound 180 N) := by
  let r0 : Fin 5 → ℕ := initRegs 5 N i.val 0
  have hsl : (satOutGateProg tag).isSL = true := by
    simp [satOutGateProg, progComputeWP14, SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl]
  apply toMachine_computesWithin_evalSL (by decide) (satOutGateProg tag) hsl
  · have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
      (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
    have hr0 : r0 ⟨0, by decide⟩ = N := rfl
    have hr1 : r0 ⟨1, by decide⟩ = i.val := rfl
    have h1 := hp.2.2.1 ⟨1, by decide⟩ (by decide) (by decide) (by decide)
    simp only [satOutGateProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      Function.update_self,
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩)]
    rw [hp.2.1, h1, hr0, hr1]; rfl
  · have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
      (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
      (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
    have hr0 : r0 ⟨0, by decide⟩ = N := rfl
    have hr1 : r0 ⟨1, by decide⟩ = i.val := rfl
    have h1 := hp.2.2.1 ⟨1, by decide⟩ (by decide) (by decide) (by decide)
    simp only [satOutGateProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 5) ≠ ⟨0, by decide⟩)]
    rw [hp.2.1, h1, hr0, hr1]
    have hW := satW_le_three_L N
    have hlogT : Nat.log2 tag ≤ 5 := log2_le_of_lt_pow (by omega : tag < 2 ^ 5)
    have hlogShl : Nat.log2 (tag <<< (14 * satW N)) ≤ 14 * satW N + 6 := by
      have := log2_shl_le tag (14 * satW N); omega
    have hlogI : Nat.log2 i.val ≤ satW N := log2_le_of_lt_pow (lt_two_pow_satW i.isLt)
    have hc := hp.2.2.2; rw [hr0] at hc; dsimp only [r0] at hc
    unfold logSpaceBound satPayBits
    omega

/-- `inputPosMachine`: computes `((satCircuit N).kind g).inputPos`. -/
private def satInputPosProg : SProg 7 :=
  -- r0=N, r1=g, r2=tmp, r3=W, r4=14*W, r5=tag, r6=g0
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩)
    (.seq (SProg.instrs [
        .shr ⟨5, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩,     -- tag = g >>> (14*W)
        .loadConst ⟨2, by decide⟩ 1,
        .shl ⟨6, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩,     -- 1 <<< W
        .dec ⟨6, by decide⟩,                                   -- (1 <<< W) - 1
        .bitAnd ⟨6, by decide⟩ ⟨1, by decide⟩ ⟨6, by decide⟩,  -- g0 = g &&& ((1<<<W)-1)
        .loadConst ⟨2, by decide⟩ 2,
        .eq ⟨5, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩,      -- tag == 2
        .lt ⟨2, by decide⟩ ⟨6, by decide⟩ ⟨0, by decide⟩,      -- g0 < N
        .bitAnd ⟨5, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩   -- (tag == 2) && (g0 < N)
      ])
      (.ite ⟨5, by decide⟩
        (.instr (.copy ⟨0, by decide⟩ ⟨6, by decide⟩))
        (.instr (.loadConst ⟨0, by decide⟩ 0))))

private def satInputPosMachine : DLogTimeMachine := satInputPosProg.toMachine (by decide)

private theorem getField_gatePay_zero {W g : ℕ} :
    getField W (gatePay W g) 0 = g &&& ((1 <<< W) - 1) := by
  unfold getField gatePay satPayBits
  simp only [Nat.zero_mul, Nat.shiftRight_zero, and_pow_two_sub_one]
  exact Nat.mod_mod_of_dvd g (Nat.pow_dvd_pow 2 (by omega))

private theorem satInputPos_uniform (N : ℕ) (g : Fin (satCircuit N).size) :
    satInputPosMachine.ComputesWithin N g.val 0 ((satCircuit N).kind g).inputPos (logSpaceBound 350 N) := by
  obtain ⟨hpW, hpP, hpOther, hpCost⟩ := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
    (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (initRegs 7 N g.val 0)
  have hr0 : initRegs 7 N g.val 0 ⟨0, by decide⟩ = N := rfl
  have hr1 : initRegs 7 N g.val 0 ⟨1, by decide⟩ = g.val := rfl
  have h0' : ((progComputeWP14 (R := 7) ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩).evalSL
      (initRegs 7 N g.val 0)).1 ⟨0, by decide⟩ = N :=
    (hpOther ⟨0, by decide⟩ (by decide) (by decide) (by decide)).trans hr0
  have h1' : ((progComputeWP14 (R := 7) ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩).evalSL
      (initRegs 7 N g.val 0)).1 ⟨1, by decide⟩ = g.val :=
    (hpOther ⟨1, by decide⟩ (by decide) (by decide) (by decide)).trans hr1
  rw [hr0] at hpW hpP hpCost
  apply toMachine_computesWithin_evalSL (by decide) satInputPosProg (by decide)
  · simp only [satInputPosProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      Function.update_self,
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      hpW, hpP, h0', h1']
    rw [satCircuit_kind]; unfold satKind; dsimp only
    rw [getField_gatePay_zero]; unfold gateTag
    cases hgt : g.val >>> satPayBits (satW N) with
    | zero => simp [GateKind.inputPos]
    | succ t1 =>
      cases t1 with
      | zero => simp [GateKind.inputPos]
      | succ t2 =>
        cases t2 with
        | zero =>
          by_cases hlt : g.val &&& ((1 <<< satW N) - 1) < N
          · simp [hlt, GateKind.inputPos]
          · simp [hlt, GateKind.inputPos]
        | succ t3 =>
          match t3 with
          | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | _ + 23 =>
            simp [GateKind.inputPos]
  · simp only [satInputPosProg, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 7) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 7) ≠ ⟨2, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 7) ≠ ⟨5, by decide⟩),
      hpW, hpP, h0', h1']
    have hW := satW_le_three_L N
    have hlg := log2_gate_le g
    have hlN : Nat.log2 N ≤ satW N := log2_le_of_lt_pow (lt_two_pow_satW (Nat.lt_succ_self N))
    have hlTag : Nat.log2 (g.val >>> satPayBits (satW N)) ≤ 5 :=
      log2_le_of_lt_pow (lt_trans (gateTag_lt g.isLt) (by decide : satNumTags < 2 ^ 5))
    have hlMask : Nat.log2 ((1 <<< satW N) - 1) ≤ satW N :=
      log2_le_of_lt_pow (by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one)
    have hlG0 : Nat.log2 (g.val &&& ((1 <<< satW N) - 1)) ≤ satW N :=
      (log2_and_le_right _ _).trans hlMask
    have hlShl1W : Nat.log2 (1 <<< satW N) = satW N := log2_one_shl (satW N)
    have h1 : Nat.log2 1 = 0 := by decide
    have h2 : Nat.log2 2 = 1 := by decide
    have h0l : Nat.log2 0 = 0 := by decide
    have hite1 : Nat.log2 (if g.val >>> satPayBits (satW N) = 2 then 1 else 0) = 0 := log2_ite_01 _
    have hite2 : Nat.log2 (if g.val &&& ((1 <<< satW N) - 1) < N then 1 else 0) = 0 := log2_ite_01 _
    unfold logSpaceBound satPayBits at *
    split_ifs <;> simp only [Nat.and_zero, Nat.zero_and, Nat.and_self, h0l, h1] <;> omega

/-- Helper: lookup table `if r[rKey] = k then r[rOut] := v` chain for small constants. -/
private def progLookup {R : ℕ} (rKey rOut rTmp : Fin R) (default : ℕ) :
    List (ℕ × ℕ) → SProg R
  | [] => .instr (.loadConst rOut default)
  | (k, v) :: rest =>
      .seq (SProg.instrs [.loadConst rTmp k, .eq rTmp rKey rTmp])
        (.ite rTmp (.instr (.loadConst rOut v)) (progLookup rKey rOut rTmp default rest))

private theorem progLookup_isSL {R : ℕ} (rKey rOut rTmp : Fin R) (default : ℕ)
    (tbl : List (ℕ × ℕ)) : (progLookup rKey rOut rTmp default tbl).isSL = true := by
  induction tbl with
  | nil => rfl
  | cons kv rest ih => simp [progLookup, SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl, ih]

private theorem progLookup_eval {R : ℕ} {rKey rOut rTmp : Fin R}
    (hKO : rKey ≠ rOut) (hKT : rKey ≠ rTmp) (hOT : rOut ≠ rTmp)
    (default : ℕ) (tbl : List (ℕ × ℕ)) (r : Fin R → ℕ)
    (hKey : Nat.log2 (r rKey) ≤ 5) (hTbl : ∀ kv ∈ tbl, kv.1 < 32 ∧ kv.2 < 32) (hDef : default < 32) :
    let res := (progLookup rKey rOut rTmp default tbl).evalSL r
    res.1 rOut = (tbl.lookup (r rKey)).getD default ∧
    res.2 ≤ 25 * (tbl.length + 1) := by
  induction tbl generalizing r with
  | nil =>
    simp only [progLookup, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self,
      List.lookup, Option.getD_none, List.length_nil]
    have := log2_le_of_lt_pow (show default < 2 ^ 5 by omega)
    exact ⟨trivial, by omega⟩
  | cons kv rest ih =>
    rcases kv with ⟨k, v⟩
    have hkv := hTbl (k, v) (List.mem_cons.mpr (Or.inl rfl))
    have hrest : ∀ x ∈ rest, x.1 < 32 ∧ x.2 < 32 := fun x hx => hTbl x (List.mem_cons.mpr (Or.inr hx))
    simp only [progLookup, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self, Function.update_of_ne hKT,
      List.lookup, List.length_cons]
    have hlk : Nat.log2 k ≤ 5 := log2_le_of_lt_pow (show k < 2 ^ 5 by omega)
    have hlv : Nat.log2 v ≤ 5 := log2_le_of_lt_pow (show v < 2 ^ 5 by omega)
    have h1l : Nat.log2 1 = 0 := by decide
    by_cases heq : r rKey = k
    · simp only [heq, ↓reduceIte, beq_self_eq_true, Option.getD_some, ne_eq, one_ne_zero,
        not_false_eq_true, Function.update_self]
      exact ⟨trivial, by omega⟩
    · simp only [heq, ↓reduceIte, not_true_eq_false, ne_eq]
      have hbeq : (r rKey == k) = false := beq_false_of_ne heq
      rw [hbeq]
      let r1 := Function.update (Function.update r rTmp k) rTmp 0
      have hr1Key : r1 rKey = r rKey := by simp [r1, Function.update_of_ne hKT]
      have hih := ih r1 (by rw [hr1Key]; exact hKey) hrest
      rw [hr1Key] at hih
      exact ⟨hih.1, by have := hih.2; dsimp only [r1] at this; omega⟩

/-- `layerMachine`: computes `(satLayerTag (gateTag (satW N) g.val)).val`. -/
private def satLayerTable : List (ℕ × ℕ) :=
  [(0, 0), (1, 0), (2, 0), (3, 0), (4, 1), (5, 1), (6, 2), (7, 2), (8, 2), (9, 2), (10, 2),
   (11, 3), (12, 3), (13, 3), (14, 4), (15, 5), (16, 5), (17, 6), (18, 7), (19, 8),
   (20, 9), (21, 9), (22, 10), (23, 11), (24, 12), (25, 12)]

private def satLayerProg : SProg 6 :=
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩)
    (.seq (.instr (.shr ⟨5, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩))
      (progLookup ⟨5, by decide⟩ ⟨0, by decide⟩ ⟨2, by decide⟩ 0 satLayerTable))

private def satLayerMachine : DLogTimeMachine := satLayerProg.toMachine (by decide)

private theorem satLayerTable_eq (t : ℕ) (ht : t < 26) :
    (satLayerTable.lookup t).getD 0 = (satLayerTag t).val := by
  match t with
  | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12
  | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 => rfl
  | _ + 26 => omega

private theorem satLayer_uniform (N : ℕ) (g : Fin (satCircuit N).size) :
    satLayerMachine.ComputesWithin N g.val 0 ((satCircuit N).layer g).val (logSpaceBound 950 N) := by
  let r0 : Fin 6 → ℕ := initRegs 6 N g.val 0
  have hsl : satLayerProg.isSL = true := by
    simp [satLayerProg, progComputeWP14, SProg.isSL, SProg.instrs, SProg.seqList,
      DLogInstr.isNonCtrl, progLookup_isSL]
  have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
    (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
  have hr0 : r0 ⟨0, by decide⟩ = N := rfl
  have hr1 : r0 ⟨1, by decide⟩ = g.val := rfl
  have h1' := hp.2.2.1 ⟨1, by decide⟩ (by decide) (by decide) (by decide)
  let r1 := (progComputeWP14 (R := 6) ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩).evalSL r0
  let r2 := Function.update r1.1 ⟨5, by decide⟩ (r1.1 ⟨1, by decide⟩ >>> r1.1 ⟨4, by decide⟩)
  have hr2Key : r2 ⟨5, by decide⟩ = gateTag (satW N) g.val := by
    simp only [r2, Function.update_self, r1]
    rw [hp.2.1, h1', hr0, hr1]; rfl
  have hgt : gateTag (satW N) g.val < 26 := gateTag_lt g.isLt
  have hlk := progLookup_eval (rKey := ⟨5, by decide⟩) (rOut := ⟨0, by decide⟩)
    (rTmp := ⟨2, by decide⟩) (by decide) (by decide) (by decide) 0 satLayerTable r2
    (by rw [hr2Key]; exact log2_le_of_lt_pow (by omega : gateTag (satW N) g.val < 2 ^ 5))
    (by decide) (by decide)
  apply toMachine_computesWithin_evalSL (by decide) satLayerProg hsl
  · simp only [satLayerProg, SProg.evalSL, execNonCtrl]
    exact hlk.1.trans (by rw [hr2Key, satLayerTable_eq _ hgt]; rfl)
  · simp only [satLayerProg, SProg.evalSL, execNonCtrl]
    have hc1 := hp.2.2.2; rw [hr0] at hc1
    have hW := satW_le_three_L N
    have hlg := log2_gate_le g
    have hsh : DLogInstr.cost r1.1 (.shr ⟨5, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩) =
        satPayBits (satW N) + Nat.log2 g.val + 1 := by
      simp only [DLogInstr.cost, r1]; rw [hp.2.1, h1', hr0, hr1]
    have hc2 := hlk.2
    have hlen : satLayerTable.length = 26 := rfl
    unfold logSpaceBound satPayBits at *
    have hLpos := clog2_pos N
    dsimp only [r1, r2, r0] at hc1 hsh hc2 ⊢
    rw [hsh]
    omega

/-! ### Section 5c: `kindTagMachine` (Straight-Line via `.bitRev` and `.popcount`) -/

private theorem getField_gatePay_eq {W g idx : ℕ} (hidx : idx < 14) :
    getField W (gatePay W g) idx = (g >>> (idx * W)) &&& ((1 <<< W) - 1) := by
  unfold getField gatePay satPayBits
  simp only [and_pow_two_sub_one, Nat.shiftRight_eq_div_pow]
  have h14 : 14 * W = (14 - idx) * W + idx * W := by
    rw [← Nat.add_mul, Nat.sub_add_cancel (Nat.le_of_lt hidx)]
  rw [h14, pow_add, Nat.mod_mul_left_div_self]
  have hdvd : 2 ^ W ∣ 2 ^ ((14 - idx) * W) :=
    Nat.pow_dvd_pow 2 (by simpa [one_mul] using Nat.mul_le_mul_right W (show 1 ≤ 14 - idx by omega))
  exact Nat.mod_mod_of_dvd _ hdvd

private theorem shr_iter_eq (g W k : ℕ) : (g >>> (k * W)) >>> W = g >>> ((k + 1) * W) := by
  rw [Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow,
    Nat.div_div_eq_div_mul, ← pow_add, Nat.add_mul, one_mul]

/-- Extract one `W`-bit field from `rCur` into `rDst` using mask `rMask`, then shift `rCur` right by `rW`. -/
private def extractStep {R : ℕ} (rCur rDst rMask rW : Fin R) : SProg R :=
  SProg.instrs [.bitAnd rDst rCur rMask, .shr rCur rCur rW]

private theorem extractStep_isSL {R : ℕ} (rCur rDst rMask rW : Fin R) :
    (extractStep rCur rDst rMask rW).isSL = true := by
  simp [extractStep, SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl]

private theorem extractStep_eval {R : ℕ} {rCur rDst rMask rW : Fin R}
    (hCD : rCur ≠ rDst) (hDM : rDst ≠ rMask) (hDW : rDst ≠ rW) (r : Fin R → ℕ) :
    let res := (extractStep rCur rDst rMask rW).evalSL r
    res.1 rDst = r rCur &&& r rMask ∧
    res.1 rCur = r rCur >>> r rW ∧
    (∀ k, k ≠ rCur → k ≠ rDst → res.1 k = r k) ∧
    res.2 = (max (Nat.log2 (r rCur)) (Nat.log2 (r rMask)) + 1) + (r rW + Nat.log2 (r rCur) + 1) := by
  simp only [extractStep, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
    DLogInstr.cost, Function.update_self, Function.update_of_ne hCD, Function.update_of_ne hCD.symm,
    Function.update_of_ne hDW.symm]
  exact ⟨trivial, trivial, fun k hk1 hk2 => by rw [Function.update_of_ne hk1, Function.update_of_ne hk2], trivial⟩

private def satKindTagTable : List (ℕ × ℕ) :=
  [(0, 0), (1, 1), (4, 3), (5, 4), (6, 5), (7, 4), (8, 4), (9, 4), (10, 4),
   (11, 4), (12, 5), (13, 4), (14, 5), (15, 3), (16, 5), (17, 5), (18, 4),
   (19, 5), (20, 5), (21, 4), (22, 3), (23, 4), (24, 5), (25, 5)]

private theorem satKindTagTable_eq (t : ℕ) (ht : t < 26) (ht2 : t ≠ 2) (ht3 : t ≠ 3)
    (N : ℕ) (g : Fin (satCircuit N).size) (hgt : gateTag (satW N) g.val = t) :
    (satKindTagTable.lookup t).getD 0 = ((satCircuit N).kind g).tag := by
  rw [satCircuit_kind]; unfold satKind; dsimp only; rw [hgt]
  match t with
  | 0 | 1 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13
  | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 => rfl
  | 2 => exact absurd rfl ht2
  | 3 => exact absurd rfl ht3
  | _ + 26 => omega

/-- Tag-3 body for `satKindTagProg` (registers: 0=out, 1=g, 2=tmp, 3=W, 4=p14, 5=tag,
    6=maskW, 7=a, 8=b, 9=c, 10=k, 11=gIn, 12=gOut, 13=acc, 14=cnt, 15=bit). -/
private def progKindTag3Stage1 : SProg 16 :=
  .seq (SProg.instrs [
      .loadConst ⟨2, by decide⟩ 1,
      .shl ⟨6, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩,
      .dec ⟨6, by decide⟩,
      .copy ⟨14, by decide⟩ ⟨1, by decide⟩
    ])
  (.seq (extractStep ⟨14, by decide⟩ ⟨7, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨14, by decide⟩ ⟨8, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨14, by decide⟩ ⟨9, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨14, by decide⟩ ⟨10, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨14, by decide⟩ ⟨11, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩)
    (SProg.instrs [
      .bitAnd ⟨12, by decide⟩ ⟨14, by decide⟩ ⟨6, by decide⟩,
      .shl1 ⟨2, by decide⟩ ⟨3, by decide⟩,
      .lt ⟨2, by decide⟩ ⟨10, by decide⟩ ⟨2, by decide⟩
    ]))))))

private def progKindTag3 : SProg 16 :=
  .seq progKindTag3Stage1
  (.seq (.ite ⟨2, by decide⟩
      (SProg.instrs [
        .copy ⟨14, by decide⟩ ⟨10, by decide⟩,
        .inc ⟨14, by decide⟩,
        .bitRev ⟨13, by decide⟩ ⟨8, by decide⟩ ⟨14, by decide⟩,
        .bitAnd ⟨14, by decide⟩ ⟨7, by decide⟩ ⟨13, by decide⟩,
        .popcount ⟨13, by decide⟩ ⟨14, by decide⟩
      ])
      (.instr (.loadConst ⟨13, by decide⟩ 0)))
  (.seq (.instr (.lt ⟨2, by decide⟩ ⟨10, by decide⟩ ⟨3, by decide⟩))
  (.seq (.ite ⟨2, by decide⟩
      (SProg.instrs [.shr ⟨15, by decide⟩ ⟨9, by decide⟩ ⟨10, by decide⟩,
        .lsb ⟨15, by decide⟩ ⟨15, by decide⟩])
      (.instr (.loadConst ⟨15, by decide⟩ 0)))
  (.seq (SProg.instrs [
      .lt ⟨2, by decide⟩ ⟨3, by decide⟩ ⟨11, by decide⟩,        -- W < gIn
      .lt ⟨14, by decide⟩ ⟨3, by decide⟩ ⟨12, by decide⟩,       -- W < gOut
      .bitOr ⟨2, by decide⟩ ⟨2, by decide⟩ ⟨14, by decide⟩      -- (W < gIn) || (W < gOut)
    ])
    (.ite ⟨2, by decide⟩
      (.instr (.loadConst ⟨0, by decide⟩ 0))
      (SProg.instrs [
        .add ⟨13, by decide⟩ ⟨13, by decide⟩ ⟨11, by decide⟩,   -- colSum + gIn
        .shl1 ⟨12, by decide⟩ ⟨12, by decide⟩,                  -- 2 * gOut
        .add ⟨15, by decide⟩ ⟨15, by decide⟩ ⟨12, by decide⟩,   -- bitC + 2 * gOut
        .eq ⟨0, by decide⟩ ⟨13, by decide⟩ ⟨15, by decide⟩
      ]))))))

private def satKindTagProg : SProg 16 :=
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩)
  (.seq (SProg.instrs [
      .shr ⟨5, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩,        -- r5 = tag
      .loadConst ⟨2, by decide⟩ 2,
      .eq ⟨2, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩
    ])
    (.ite ⟨2, by decide⟩
      -- tag = 2
      (.seq (SProg.instrs [
          .loadConst ⟨2, by decide⟩ 1,
          .shl ⟨6, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩,
          .dec ⟨6, by decide⟩,
          .bitAnd ⟨6, by decide⟩ ⟨1, by decide⟩ ⟨6, by decide⟩,
          .lt ⟨2, by decide⟩ ⟨6, by decide⟩ ⟨0, by decide⟩
        ])
        (.ite ⟨2, by decide⟩ (.instr (.loadConst ⟨0, by decide⟩ 2))
          (.instr (.loadConst ⟨0, by decide⟩ 0))))
      -- tag ≠ 2
      (.seq (SProg.instrs [.loadConst ⟨2, by decide⟩ 3,
          .eq ⟨2, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩])
        (.ite ⟨2, by decide⟩
          progKindTag3
          (progLookup ⟨5, by decide⟩ ⟨0, by decide⟩ ⟨2, by decide⟩ 0 satKindTagTable)))))

private abbrev satKindTagMachine : DLogTimeMachine := satKindTagProg.toMachine (by decide)

set_option maxHeartbeats 600000 in
private theorem progKindTag3_run {base : ℕ} (N : ℕ) (g : Fin (satCircuit N).size)
    (r : Fin 16 → ℕ)
    (hrG : r ⟨1, by decide⟩ = g.val) (hrW : r ⟨3, by decide⟩ = satW N)
    (hSlice : SliceAt satKindTagMachine base (progKindTag3.compile base)) :
    ∃ r' cost, SRun satKindTagMachine base progKindTag3 r r' cost ∧
      r' ⟨0, by decide⟩ =
        (let W := satW N; let p := gatePay W g.val
         let a := getField W p 0; let b := getField W p 1; let c := getField W p 2
         let k := getField W p 3; let gIn := getField W p 4; let gOut := getField W p 5
         if gIn ≤ W ∧ gOut ≤ W ∧ colSum W a b k + gIn = ((c >>> k) &&& 1) + 2 * gOut then 1 else 0) ∧
      cost ≤ 1200 * (Nat.clog 2 (N + 2) + 1) := by
  let M := satKindTagMachine
  set W := satW N
  set p := gatePay W g.val
  set a := getField W p 0; set b := getField W p 1; set c := getField W p 2
  set k := getField W p 3; set gIn := getField W p 4; set gOut := getField W p 5
  have hW_le := satW_le_three_L N
  have hlg := log2_gate_le g
  have hmaskW_log : Nat.log2 ((1 <<< W) - 1) ≤ W :=
    log2_le_of_lt_pow (by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one)
  have hlShl1W : Nat.log2 (1 <<< W) = W := log2_one_shl W
  have hlW : Nat.log2 W ≤ W := log2_le_of_lt_pow (satW_lt_two_pow W)
  have haW : a < 2 ^ W := getField_lt W p 0
  have hbW : b < 2 ^ W := getField_lt W p 1
  have hcW : c < 2 ^ W := getField_lt W p 2
  have hkW : k < 2 ^ W := getField_lt W p 3
  have hgInW : gIn < 2 ^ W := getField_lt W p 4
  have hgOutW : gOut < 2 ^ W := getField_lt W p 5
  -- Decompose progKindTag3 into its 3 sequential stages
  unfold progKindTag3 at hSlice ⊢
  -- Stage 1: extract fields (via extractStep, instant!)
  set s1 : SProg 16 := progKindTag3Stage1
  have hs1_sl : s1.isSL = true := by decide
  have hs1_slice : SliceAt satKindTagMachine base (s1.compile base) := hSlice.append_left
  have hfg0 : g.val &&& ((1 <<< W) - 1) = a := by
    have := getField_gatePay_eq (W := W) (g := g.val) (idx := 0) (by omega)
    simpa [a, p] using this.symm
  have hfg1 : (g.val >>> W) &&& ((1 <<< W) - 1) = b := by
    have := getField_gatePay_eq (W := W) (g := g.val) (idx := 1) (by omega)
    simpa [b, p, one_mul] using this.symm
  have hfg2 : ((g.val >>> W) >>> W) &&& ((1 <<< W) - 1) = c := by
    rw [show g.val >>> W = g.val >>> (1 * W) by rw [one_mul], shr_iter_eq]
    exact (getField_gatePay_eq (W := W) (g := g.val) (idx := 2) (by omega)).symm
  have hfg3 : (((g.val >>> W) >>> W) >>> W) &&& ((1 <<< W) - 1) = k := by
    rw [show g.val >>> W = g.val >>> (1 * W) by rw [one_mul], shr_iter_eq, shr_iter_eq]
    exact (getField_gatePay_eq (W := W) (g := g.val) (idx := 3) (by omega)).symm
  have hfg4 : ((((g.val >>> W) >>> W) >>> W) >>> W) &&& ((1 <<< W) - 1) = gIn := by
    rw [show g.val >>> W = g.val >>> (1 * W) by rw [one_mul], shr_iter_eq, shr_iter_eq, shr_iter_eq]
    exact (getField_gatePay_eq (W := W) (g := g.val) (idx := 4) (by omega)).symm
  have hfg5 : (((((g.val >>> W) >>> W) >>> W) >>> W) >>> W) &&& ((1 <<< W) - 1) = gOut := by
    rw [show g.val >>> W = g.val >>> (1 * W) by rw [one_mul], shr_iter_eq, shr_iter_eq, shr_iter_eq, shr_iter_eq]
    exact (getField_gatePay_eq (W := W) (g := g.val) (idx := 5) (by omega)).symm
  have hs1_ex : ∃ (r1 : Fin 16 → ℕ) (c1 : ℕ), SRun satKindTagMachine base s1 r r1 c1 ∧
      r1 ⟨3, by decide⟩ = W ∧ r1 ⟨7, by decide⟩ = a ∧ r1 ⟨8, by decide⟩ = b ∧
      r1 ⟨9, by decide⟩ = c ∧ r1 ⟨10, by decide⟩ = k ∧ r1 ⟨11, by decide⟩ = gIn ∧
      r1 ⟨12, by decide⟩ = gOut ∧ r1 ⟨2, by decide⟩ = (if k < 2 * W then 1 else 0) ∧
      c1 ≤ 230 * W + 100 := by
    have hs1_run := srun_evalSL (M := satKindTagMachine) s1 hs1_sl hs1_slice r
    have hl0 := log2_shr_le g.val W
    have hl1 := (log2_shr_le (g.val >>> W) W).trans hl0
    have hl2 := (log2_shr_le ((g.val >>> W) >>> W) W).trans hl1
    have hl3 := (log2_shr_le (((g.val >>> W) >>> W) >>> W) W).trans hl2
    have hl4 := (log2_shr_le ((((g.val >>> W) >>> W) >>> W) >>> W) W).trans hl3
    have hl5 := (log2_shr_le (((((g.val >>> W) >>> W) >>> W) >>> W) >>> W) W).trans hl4
    have hlk : Nat.log2 k ≤ W := log2_le_of_lt_pow hkW
    have hl2W : Nat.log2 (2 * W) ≤ W :=
      log2_le_of_lt_pow (lt_trans (satB_sq_gt_two_W W) (satB_sq_lt_two_pow (satW_ge_five N)))
    have h1l : Nat.log2 1 = 0 := by decide
    set p0 : SProg 16 := SProg.instrs [.loadConst ⟨2, by decide⟩ 1,
      .shl ⟨6, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩, .dec ⟨6, by decide⟩,
      .copy ⟨14, by decide⟩ ⟨1, by decide⟩]
    set q0 := p0.evalSL r
    have hq0_3 : q0.1 ⟨3, by decide⟩ = W := by
      simp [q0, p0, SProg.evalSL, SProg.instrs, SProg.seqList, execNonCtrl]; exact hrW
    have hq0_6 : q0.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := by
      simp [q0, p0, SProg.evalSL, SProg.instrs, SProg.seqList, execNonCtrl]; rw [show r 3 = W from hrW]
    have hq0_14 : q0.1 ⟨14, by decide⟩ = g.val := by
      simp [q0, p0, SProg.evalSL, SProg.instrs, SProg.seqList, execNonCtrl]; exact hrG
    have hq0_c : q0.2 ≤ 20 * W + 20 := by
      simp only [q0, p0, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
        DLogInstr.cost, Function.update_self,
        Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 16) ≠ ⟨6, by decide⟩),
        Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩), hrG, hrW]
      omega
    have he1 := extractStep_eval (rCur := ⟨14, by decide⟩) (rDst := ⟨7, by decide⟩)
      (rMask := ⟨6, by decide⟩) (rW := ⟨3, by decide⟩) (by decide) (by decide) (by decide) q0.1
    set q1 := (extractStep (R := 16) ⟨14, by decide⟩ ⟨7, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩).evalSL q0.1
    have hq1_3 : q1.1 ⟨3, by decide⟩ = W := (he1.2.2.1 _ (by decide) (by decide)).trans hq0_3
    have hq1_6 : q1.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := (he1.2.2.1 _ (by decide) (by decide)).trans hq0_6
    have hq1_7 : q1.1 ⟨7, by decide⟩ = a := by rw [he1.1, hq0_14, hq0_6, hfg0]
    have hq1_14 : q1.1 ⟨14, by decide⟩ = g.val >>> W := by rw [he1.2.1, hq0_14, hq0_3]
    have he2 := extractStep_eval (rCur := ⟨14, by decide⟩) (rDst := ⟨8, by decide⟩)
      (rMask := ⟨6, by decide⟩) (rW := ⟨3, by decide⟩) (by decide) (by decide) (by decide) q1.1
    set q2 := (extractStep (R := 16) ⟨14, by decide⟩ ⟨8, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩).evalSL q1.1
    have hq2_3 : q2.1 ⟨3, by decide⟩ = W := (he2.2.2.1 _ (by decide) (by decide)).trans hq1_3
    have hq2_6 : q2.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := (he2.2.2.1 _ (by decide) (by decide)).trans hq1_6
    have hq2_7 : q2.1 ⟨7, by decide⟩ = a := (he2.2.2.1 _ (by decide) (by decide)).trans hq1_7
    have hq2_8 : q2.1 ⟨8, by decide⟩ = b := by rw [he2.1, hq1_14, hq1_6, hfg1]
    have hq2_14 : q2.1 ⟨14, by decide⟩ = (g.val >>> W) >>> W := by rw [he2.2.1, hq1_14, hq1_3]
    have he3 := extractStep_eval (rCur := ⟨14, by decide⟩) (rDst := ⟨9, by decide⟩)
      (rMask := ⟨6, by decide⟩) (rW := ⟨3, by decide⟩) (by decide) (by decide) (by decide) q2.1
    set q3 := (extractStep (R := 16) ⟨14, by decide⟩ ⟨9, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩).evalSL q2.1
    have hq3_3 : q3.1 ⟨3, by decide⟩ = W := (he3.2.2.1 _ (by decide) (by decide)).trans hq2_3
    have hq3_6 : q3.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := (he3.2.2.1 _ (by decide) (by decide)).trans hq2_6
    have hq3_7 : q3.1 ⟨7, by decide⟩ = a := (he3.2.2.1 _ (by decide) (by decide)).trans hq2_7
    have hq3_8 : q3.1 ⟨8, by decide⟩ = b := (he3.2.2.1 _ (by decide) (by decide)).trans hq2_8
    have hq3_9 : q3.1 ⟨9, by decide⟩ = c := by rw [he3.1, hq2_14, hq2_6, hfg2]
    have hq3_14 : q3.1 ⟨14, by decide⟩ = ((g.val >>> W) >>> W) >>> W := by rw [he3.2.1, hq2_14, hq2_3]
    have he4 := extractStep_eval (rCur := ⟨14, by decide⟩) (rDst := ⟨10, by decide⟩)
      (rMask := ⟨6, by decide⟩) (rW := ⟨3, by decide⟩) (by decide) (by decide) (by decide) q3.1
    set q4 := (extractStep (R := 16) ⟨14, by decide⟩ ⟨10, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩).evalSL q3.1
    have hq4_3 : q4.1 ⟨3, by decide⟩ = W := (he4.2.2.1 _ (by decide) (by decide)).trans hq3_3
    have hq4_6 : q4.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := (he4.2.2.1 _ (by decide) (by decide)).trans hq3_6
    have hq4_7 : q4.1 ⟨7, by decide⟩ = a := (he4.2.2.1 _ (by decide) (by decide)).trans hq3_7
    have hq4_8 : q4.1 ⟨8, by decide⟩ = b := (he4.2.2.1 _ (by decide) (by decide)).trans hq3_8
    have hq4_9 : q4.1 ⟨9, by decide⟩ = c := (he4.2.2.1 _ (by decide) (by decide)).trans hq3_9
    have hq4_10 : q4.1 ⟨10, by decide⟩ = k := by rw [he4.1, hq3_14, hq3_6, hfg3]
    have hq4_14 : q4.1 ⟨14, by decide⟩ = (((g.val >>> W) >>> W) >>> W) >>> W := by rw [he4.2.1, hq3_14, hq3_3]
    have he5 := extractStep_eval (rCur := ⟨14, by decide⟩) (rDst := ⟨11, by decide⟩)
      (rMask := ⟨6, by decide⟩) (rW := ⟨3, by decide⟩) (by decide) (by decide) (by decide) q4.1
    set q5 := (extractStep (R := 16) ⟨14, by decide⟩ ⟨11, by decide⟩ ⟨6, by decide⟩ ⟨3, by decide⟩).evalSL q4.1
    have hq5_3 : q5.1 ⟨3, by decide⟩ = W := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_3
    have hq5_6 : q5.1 ⟨6, by decide⟩ = (1 <<< W) - 1 := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_6
    have hq5_7 : q5.1 ⟨7, by decide⟩ = a := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_7
    have hq5_8 : q5.1 ⟨8, by decide⟩ = b := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_8
    have hq5_9 : q5.1 ⟨9, by decide⟩ = c := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_9
    have hq5_10 : q5.1 ⟨10, by decide⟩ = k := (he5.2.2.1 _ (by decide) (by decide)).trans hq4_10
    have hq5_11 : q5.1 ⟨11, by decide⟩ = gIn := by rw [he5.1, hq4_14, hq4_6, hfg4]
    have hq5_14 : q5.1 ⟨14, by decide⟩ = ((((g.val >>> W) >>> W) >>> W) >>> W) >>> W := by rw [he5.2.1, hq4_14, hq4_3]
    have hc1e := he1.2.2.2; rw [hq0_14, hq0_6, hq0_3] at hc1e
    have hc2e := he2.2.2.2; rw [hq1_14, hq1_6, hq1_3] at hc2e
    have hc3e := he3.2.2.2; rw [hq2_14, hq2_6, hq2_3] at hc3e
    have hc4e := he4.2.2.2; rw [hq3_14, hq3_6, hq3_3] at hc4e
    have hc5e := he5.2.2.2; rw [hq4_14, hq4_6, hq4_3] at hc5e
    set pEnd : SProg 16 := SProg.instrs [
      .bitAnd ⟨12, by decide⟩ ⟨14, by decide⟩ ⟨6, by decide⟩,
      .shl1 ⟨2, by decide⟩ ⟨3, by decide⟩,
      .lt ⟨2, by decide⟩ ⟨10, by decide⟩ ⟨2, by decide⟩]
    have hpEnd : (pEnd.evalSL q5.1).1 ⟨3, by decide⟩ = W ∧ (pEnd.evalSL q5.1).1 ⟨7, by decide⟩ = a ∧
        (pEnd.evalSL q5.1).1 ⟨8, by decide⟩ = b ∧ (pEnd.evalSL q5.1).1 ⟨9, by decide⟩ = c ∧
        (pEnd.evalSL q5.1).1 ⟨10, by decide⟩ = k ∧ (pEnd.evalSL q5.1).1 ⟨11, by decide⟩ = gIn ∧
        (pEnd.evalSL q5.1).1 ⟨12, by decide⟩ = gOut ∧
        (pEnd.evalSL q5.1).1 ⟨2, by decide⟩ = (if k < 2 * W then 1 else 0) ∧
        (pEnd.evalSL q5.1).2 ≤ 20 * W + 20 := by
      simp only [pEnd, SProg.evalSL, SProg.instrs, SProg.seqList, List.map,
        execNonCtrl, DLogInstr.cost, Function.update_self,
        Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨7, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨7, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨9, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨9, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨10, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨10, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨11, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨11, by decide⟩ : Fin 16) ≠ ⟨12, by decide⟩),
        Function.update_of_ne (by decide : (⟨12, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        hq5_3, hq5_6, hq5_7, hq5_8, hq5_9, hq5_10, hq5_11, hq5_14, hfg5]
      exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, trivial, by omega⟩
    have hmaskA : Nat.log2 ((1 <<< W) - 1) ≤ 14 * W + 5 := hmaskW_log.trans (by omega)
    have hq1_c : q1.2 ≤ 2 * (14 * W + 5) + W + 2 := extractStep_cost_le hc1e hlg hmaskA
    have hq2_c : q2.2 ≤ 2 * (14 * W + 5) + W + 2 := extractStep_cost_le hc2e (hl0.trans hlg) hmaskA
    have hq3_c : q3.2 ≤ 2 * (14 * W + 5) + W + 2 := extractStep_cost_le hc3e (hl1.trans hlg) hmaskA
    have hq4_c : q4.2 ≤ 2 * (14 * W + 5) + W + 2 := extractStep_cost_le hc4e (hl2.trans hlg) hmaskA
    have hq5_c : q5.2 ≤ 2 * (14 * W + 5) + W + 2 := extractStep_cost_le hc5e (hl3.trans hlg) hmaskA
    have hcost_sum : q0.2 + (q1.2 + (q2.2 + (q3.2 + (q4.2 + (q5.2 + (pEnd.evalSL q5.1).2))))) ≤ 230 * W + 100 := by
      have hpe := hpEnd.2.2.2.2.2.2.2.2
      exact (Nat.add_le_add hq0_c (Nat.add_le_add hq1_c (Nat.add_le_add hq2_c (Nat.add_le_add hq3_c
        (Nat.add_le_add hq4_c (Nat.add_le_add hq5_c hpe)))))).trans (by omega)
    have hr1_unfold : s1.evalSL r = ((pEnd.evalSL q5.1).1,
        q0.2 + (q1.2 + (q2.2 + (q3.2 + (q4.2 + (q5.2 + (pEnd.evalSL q5.1).2)))))) := by
      simp only [s1, progKindTag3Stage1, evalSL_seq, q0, q1, q2, q3, q4, q5, p0, pEnd]
    refine ⟨(s1.evalSL r).1, (s1.evalSL r).2, hs1_run, ?_⟩
    rw [hr1_unfold]; dsimp only
    exact ⟨hpEnd.1, hpEnd.2.1, hpEnd.2.2.1, hpEnd.2.2.2.1, hpEnd.2.2.2.2.1,
      hpEnd.2.2.2.2.2.1, hpEnd.2.2.2.2.2.2.1, hpEnd.2.2.2.2.2.2.2.1, hcost_sum⟩
  obtain ⟨r1, c1, hs1_run, hr1_eq⟩ := hs1_ex
  -- Stage 2: compute colSum W a b k in r13 using .bitRev and .popcount
  set b2 := base + (s1.compile base).length
  have hslice2 := hSlice.append_right
  set s2 : SProg 16 := .ite ⟨2, by decide⟩
      (SProg.instrs [
        .copy ⟨14, by decide⟩ ⟨10, by decide⟩,
        .inc ⟨14, by decide⟩,
        .bitRev ⟨13, by decide⟩ ⟨8, by decide⟩ ⟨14, by decide⟩,
        .bitAnd ⟨14, by decide⟩ ⟨7, by decide⟩ ⟨13, by decide⟩,
        .popcount ⟨13, by decide⟩ ⟨14, by decide⟩
      ])
      (.instr (.loadConst ⟨13, by decide⟩ 0))
  have hs2_slice : SliceAt M b2 (s2.compile b2) := hslice2.append_left
  have hs2_sl : s2.isSL = true := by decide
  have hs2_eval := srun_evalSL (M := M) s2 hs2_sl hs2_slice r1
  set r2 := (s2.evalSL r1).1
  set c2 := (s2.evalSL r1).2
  have hr2_eq : r2 ⟨3, by decide⟩ = W ∧ r2 ⟨9, by decide⟩ = c ∧ r2 ⟨10, by decide⟩ = k ∧
      r2 ⟨11, by decide⟩ = gIn ∧ r2 ⟨12, by decide⟩ = gOut ∧
      r2 ⟨13, by decide⟩ = colSum W a b k ∧ c2 ≤ 20 * W + 30 := by
    have hla : Nat.log2 a ≤ W := log2_le_of_lt_pow haW
    have hlb : Nat.log2 b ≤ W := log2_le_of_lt_pow hbW
    have hlk : Nat.log2 k ≤ W := log2_le_of_lt_pow hkW
    have h0l : Nat.log2 0 = 0 := by decide
    have h1l : Nat.log2 1 = 0 := by decide
    simp only [r2, c2, s2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map,
      execNonCtrl, DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨7, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨7, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨9, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨9, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨10, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨10, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨11, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨11, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨12, by decide⟩ : Fin 16) ≠ ⟨13, by decide⟩),
      Function.update_of_ne (by decide : (⟨12, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      Function.update_of_ne (by decide : (⟨13, by decide⟩ : Fin 16) ≠ ⟨14, by decide⟩),
      hr1_eq.1, hr1_eq.2.1, hr1_eq.2.2.1, hr1_eq.2.2.2.1, hr1_eq.2.2.2.2.1,
      hr1_eq.2.2.2.2.2.1, hr1_eq.2.2.2.2.2.2.1, hr1_eq.2.2.2.2.2.2.2.1]
    by_cases hk2W : k < 2 * W
    · simp only [hk2W, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true]
      have hbr : bitRevNat (k + 1) b 0 = bitRev (k + 1) b := bitRevNat_eq_bitRevAux (k + 1) b 0
      have hpc : popcountNat (a &&& bitRev (k + 1) b) = popcount (a &&& bitRev (k + 1) b) :=
        popcountNat_eq_popcount _
      have hlr : Nat.log2 (bitRev (k + 1) b) ≤ 2 * W := by
        apply log2_le_of_lt_pow
        have hbit : ∀ i, 2 * W ≤ i → (bitRev (k + 1) b).testBit i = false := by
          intro i hi; rw [bitRev_testBit]; simp [show ¬(i < k + 1) by omega]
        by_contra hge
        have hpos : 0 < 2 ^ (2 * W) := Nat.two_pow_pos _
        have hne : bitRev (k + 1) b ≠ 0 := by omega
        have hlog : 2 * W ≤ Nat.log2 (bitRev (k + 1) b) := by
          rw [Nat.log2_eq_log_two]; exact Nat.le_log_of_pow_le (by decide) (by omega)
        have ht := Nat.testBit_log2 hne
        rw [hbit _ hlog] at ht; cases ht
      have hland : Nat.log2 (a &&& bitRev (k + 1) b) ≤ W := (log2_and_le_left _ _).trans hla
      rw [hbr, hpc]
      simp only [Function.update_apply, Fin.mk.injEq, show (3 : ℕ) ≠ 13 by decide, show (3 : ℕ) ≠ 14 by decide,
        show (9 : ℕ) ≠ 13 by decide, show (9 : ℕ) ≠ 14 by decide,
        show (10 : ℕ) ≠ 13 by decide, show (10 : ℕ) ≠ 14 by decide,
        show (11 : ℕ) ≠ 13 by decide, show (11 : ℕ) ≠ 14 by decide,
        show (12 : ℕ) ≠ 13 by decide, show (12 : ℕ) ≠ 14 by decide, ↓reduceIte,
        hr1_eq.1, hr1_eq.2.2.2.1, hr1_eq.2.2.2.2.1, hr1_eq.2.2.2.2.2.1, hr1_eq.2.2.2.2.2.2.1]
      refine ⟨trivial, trivial, trivial, trivial, trivial, by simp [colSum, hk2W], by omega⟩
    · simp only [hk2W, ↓reduceIte, ne_eq, not_true_eq_false]
      simp only [Function.update_apply, Fin.mk.injEq, show (3 : ℕ) ≠ 13 by decide,
        show (9 : ℕ) ≠ 13 by decide, show (10 : ℕ) ≠ 13 by decide,
        show (11 : ℕ) ≠ 13 by decide, show (12 : ℕ) ≠ 13 by decide, ↓reduceIte,
        hr1_eq.1, hr1_eq.2.2.2.1, hr1_eq.2.2.2.2.1, hr1_eq.2.2.2.2.2.1, hr1_eq.2.2.2.2.2.2.1]
      refine ⟨trivial, trivial, trivial, trivial, trivial, by simp [colSum, hk2W], by omega⟩
  obtain ⟨hr2W, hr2C, hr2K, hr2In, hr2Out, hr2Col, hc2⟩ := hr2_eq
  -- Stage 3: remaining part is completely loop-free!
  set b3 := b2 + (s2.compile b2).length
  set s3 : SProg 16 :=
    .seq (.instr (.lt ⟨2, by decide⟩ ⟨10, by decide⟩ ⟨3, by decide⟩))
    (.seq (.ite ⟨2, by decide⟩
        (SProg.instrs [.shr ⟨15, by decide⟩ ⟨9, by decide⟩ ⟨10, by decide⟩,
          .lsb ⟨15, by decide⟩ ⟨15, by decide⟩])
        (.instr (.loadConst ⟨15, by decide⟩ 0)))
    (.seq (SProg.instrs [
        .lt ⟨2, by decide⟩ ⟨3, by decide⟩ ⟨11, by decide⟩,
        .lt ⟨14, by decide⟩ ⟨3, by decide⟩ ⟨12, by decide⟩,
        .bitOr ⟨2, by decide⟩ ⟨2, by decide⟩ ⟨14, by decide⟩
      ])
      (.ite ⟨2, by decide⟩
        (.instr (.loadConst ⟨0, by decide⟩ 0))
        (SProg.instrs [
          .add ⟨13, by decide⟩ ⟨13, by decide⟩ ⟨11, by decide⟩,
          .shl1 ⟨12, by decide⟩ ⟨12, by decide⟩,
          .add ⟨15, by decide⟩ ⟨15, by decide⟩ ⟨12, by decide⟩,
          .eq ⟨0, by decide⟩ ⟨13, by decide⟩ ⟨15, by decide⟩
        ]))))
  have hs3_sl : s3.isSL = true := by decide
  have hs3_slice : SliceAt M b3 (s3.compile b3) := hslice2.append_right
  have hs3_run := srun_evalSL (M := M) s3 hs3_sl hs3_slice r2
  have hbitC_eq : (if k < W then (c >>> k) % 2 else 0) = ((c >>> k) &&& 1) := by
    rw [Nat.and_one_is_mod]
    by_cases hkW' : k < W
    · rw [if_pos hkW']
    · rw [if_neg hkW', Nat.shiftRight_eq_div_pow]
      have hlt : c < 2 ^ k := lt_of_lt_of_le hcW (Nat.pow_le_pow_right (by decide) (by omega))
      rw [Nat.div_eq_of_lt hlt]
  refine ⟨(s3.evalSL r2).1, c1 + (c2 + (s3.evalSL r2).2),
    srun_seq hs1_run (srun_seq hs2_eval hs3_run), ?_, ?_⟩
  · simp +decide only [s3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      Function.update_apply, Fin.mk.injEq, hr2W, hr2C, hr2K, hr2In, hr2Out, hr2Col]
    by_cases hkW' : k < W <;> by_cases hIn : W < gIn <;> by_cases hOut : W < gOut
    all_goals simp +decide only [hkW', hIn, hOut, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true,
      not_true_eq_false, Function.update_apply, Fin.mk.injEq, hr2W, hr2C, hr2K, hr2In, hr2Out, hr2Col]
    all_goals first
      | (intro _ _; dsimp only [gIn, gOut, p] at hIn hOut; omega)
      | (have : ¬ (gIn ≤ W ∧ gOut ≤ W ∧ colSum W a b k + gIn = ((c >>> k) &&& 1) + 2 * gOut) := by omega
         simp [this]; try (intro _ _; dsimp only [gIn, gOut, p] at hIn hOut; omega))
      | (have h1 : (if k < W then (c >>> k) % 2 else 0) = ((c >>> k) &&& 1) := hbitC_eq
         simp only [hkW', ↓reduceIte] at h1
         rw [← h1]
         have : gIn ≤ W ∧ gOut ≤ W := by omega
         dsimp only [a, b, c, k, gIn, gOut, p] at this ⊢
         simp [this])
  · have hlk : Nat.log2 k ≤ W := log2_le_of_lt_pow hkW
    have hlc : Nat.log2 c ≤ W := log2_le_of_lt_pow hcW
    have hlShrC : Nat.log2 (c >>> k) ≤ W := (log2_shr_le c k).trans hlc
    have hlIn : Nat.log2 gIn ≤ W := log2_le_of_lt_pow hgInW
    have hlOut : Nat.log2 gOut ≤ W := log2_le_of_lt_pow hgOutW
    have hlCol : Nat.log2 (colSum W a b k) ≤ W :=
      log2_le_of_lt_pow (lt_of_le_of_lt (colSum_le_W haW) (satW_lt_two_pow W))
    have hlColIn : Nat.log2 (colSum W a b k + gIn) ≤ W + 2 := by
      have := log2_add_le (colSum W a b k) gIn; omega
    have hl2Out : Nat.log2 (2 * gOut) ≤ W + 1 := by
      have : 2 * gOut < 2 ^ (W + 1) := by rw [pow_succ']; omega
      exact log2_le_of_lt_pow this
    have hlBit : ∀ x, x ≤ 1 → Nat.log2 x = 0 := fun x hx => by
      match x with | 0 => decide | 1 => decide | _ + 2 => omega
    have hlRhs : ∀ x, x ≤ 1 → Nat.log2 (x + 2 * gOut) ≤ W + 3 := fun x hx => by
      have := log2_add_le x (2 * gOut); have := hlBit x hx; omega
    have h0l : Nat.log2 0 = 0 := by decide
    have h1l : Nat.log2 1 = 0 := by decide
    have hite1 : Nat.log2 (if W < gIn then 1 else 0) = 0 := log2_ite_01 _
    have hite2 : Nat.log2 (if W < gOut then 1 else 0) = 0 := log2_ite_01 _
    simp +decide only [s3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_apply, Fin.mk.injEq, hr2W, hr2C, hr2K, hr2In, hr2Out, hr2Col]
    have hmodle : (c >>> k) % 2 ≤ 1 := by omega
    have hlr1 := hlRhs ((c >>> k) % 2) hmodle
    have hlr0 := hlRhs 0 (by omega)
    have hlb1 := hlBit ((c >>> k) % 2) hmodle
    have hc1_le := hr1_eq.2.2.2.2.2.2.2.2
    by_cases hkW' : k < W <;> by_cases hIn : W < gIn <;> by_cases hOut : W < gOut <;>
      simp +decide only [hkW', hIn, hOut, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true,
        not_true_eq_false, Function.update_apply, Fin.mk.injEq, hr2W, hr2C, hr2K, hr2In, hr2Out, hr2Col,
        h0l, h1l, hlb1, Nat.or_zero, Nat.zero_or, Nat.or_self] <;>
      omega

private theorem satKindTag_uniform (N : ℕ) (g : Fin (satCircuit N).size) :
    satKindTagMachine.ComputesWithin N g.val 0 ((satCircuit N).kind g).tag (logSpaceBound 2000 N) := by
  let r0 : Fin 16 → ℕ := initRegs 16 N g.val 0
  have hSlice0 : SliceAt satKindTagMachine 0 (satKindTagProg.compile 0) :=
    SliceAt.of_toMachine (by decide) satKindTagProg
  have hW_le := satW_le_three_L N
  have hlg := log2_gate_le g
  have hgt_lt : gateTag (satW N) g.val < 26 := gateTag_lt g.isLt
  have hlTag : Nat.log2 (gateTag (satW N) g.val) ≤ 5 :=
    log2_le_of_lt_pow (by omega : gateTag (satW N) g.val < 2 ^ 5)
  -- Step 1: progComputeWP14
  set p1 : SProg 16 := progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨2, by decide⟩
  have hp1_run := srun_evalSL (M := satKindTagMachine) p1 (by decide) hSlice0.append_left r0
  have hp1 := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
    (rP14 := ⟨4, by decide⟩) (rTmp := ⟨2, by decide⟩)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
  set r1 : Fin 16 → ℕ := (p1.evalSL r0).1
  set c1 := (p1.evalSL r0).2
  have hr1_0 : r1 ⟨0, by decide⟩ = N := hp1.2.2.1 ⟨0, by decide⟩ (by decide) (by decide) (by decide)
  have hr1_1 : r1 ⟨1, by decide⟩ = g.val := hp1.2.2.1 ⟨1, by decide⟩ (by decide) (by decide) (by decide)
  have hr1_W : r1 ⟨3, by decide⟩ = satW N := hp1.1
  have hr1_P : r1 ⟨4, by decide⟩ = satPayBits (satW N) := hp1.2.1
  have hc1 : c1 ≤ 30 * (Nat.clog 2 (N + 2) + 1) := hp1.2.2.2
  -- Step 2: extract tag & check tag == 2
  have hSlice2 := hSlice0.append_right
  set p2 : SProg 16 := SProg.instrs [
      .shr ⟨5, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩,
      .loadConst ⟨2, by decide⟩ 2,
      .eq ⟨2, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩
    ]
  have hp2_run := srun_evalSL (M := satKindTagMachine) p2 (by decide) hSlice2.append_left r1
  set r2 : Fin 16 → ℕ := (p2.evalSL r1).1
  set c2 := (p2.evalSL r1).2
  have hr2_0 : r2 ⟨0, by decide⟩ = N := by
    simp only [r2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
    rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr1_0]
  have hr2_1 : r2 ⟨1, by decide⟩ = g.val := by
    simp only [r2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
    rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr1_1]
  have hr2_W : r2 ⟨3, by decide⟩ = satW N := by
    simp only [r2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
    rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr1_W]
  have hr2_tag : r2 ⟨5, by decide⟩ = gateTag (satW N) g.val := by
    simp only [r2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
    rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), Function.update_self, hr1_1, hr1_P]; rfl
  have hr2_eq2 : r2 ⟨2, by decide⟩ = (if gateTag (satW N) g.val = 2 then 1 else 0) := by
    simp only [r2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      Function.update_self, Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩)]
    rw [hr1_1, hr1_P]; rfl
  have hc2 : c2 ≤ 30 * satW N + 25 := by
    simp only [c2, p2, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩)]
    rw [hr1_1, hr1_P]
    have h2l : Nat.log2 2 = 1 := by decide
    change satPayBits (satW N) + Nat.log2 g.val + 1 + (Nat.log2 2 + 1 + (max (Nat.log2 (gateTag (satW N) g.val)) (Nat.log2 2) + 1)) ≤ 30 * satW N + 25
    unfold satPayBits; omega
  -- Step 3: dispatch
  have hSlice3 := hSlice2.append_right
  by_cases ht2 : gateTag (satW N) g.val = 2
  · have hcond : r2 ⟨2, by decide⟩ ≠ 0 := by rw [hr2_eq2, if_pos ht2]; decide
    have hr2_2_log : Nat.log2 (r2 ⟨2, by decide⟩) = 0 := by rw [hr2_eq2, if_pos ht2]; decide
    set pThen : SProg 16 := .seq (SProg.instrs [
        .loadConst ⟨2, by decide⟩ 1,
        .shl ⟨6, by decide⟩ ⟨2, by decide⟩ ⟨3, by decide⟩,
        .dec ⟨6, by decide⟩,
        .bitAnd ⟨6, by decide⟩ ⟨1, by decide⟩ ⟨6, by decide⟩,
        .lt ⟨2, by decide⟩ ⟨6, by decide⟩ ⟨0, by decide⟩
      ])
      (.ite ⟨2, by decide⟩ (.instr (.loadConst ⟨0, by decide⟩ 2))
        (.instr (.loadConst ⟨0, by decide⟩ 0)))
    have hthen_run := srun_evalSL (M := satKindTagMachine) pThen (by decide) (slice_ite_then hSlice3) r2
    have hthen_spec : (pThen.evalSL r2).1 ⟨0, by decide⟩ = (if g.val &&& ((1 <<< satW N) - 1) < N then 2 else 0) ∧
        (pThen.evalSL r2).2 ≤ 30 * satW N + 40 := by
      have hlMask : Nat.log2 ((1 <<< satW N) - 1) ≤ satW N :=
        log2_le_of_lt_pow (by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one)
      have hlShl1W : Nat.log2 (1 <<< satW N) = satW N := log2_one_shl (satW N)
      have hlG0 : Nat.log2 (g.val &&& ((1 <<< satW N) - 1)) ≤ satW N :=
        (log2_and_le_right _ _).trans hlMask
      have hlN : Nat.log2 N ≤ satW N := log2_le_of_lt_pow (lt_two_pow_satW (Nat.lt_succ_self N))
      have h0l : Nat.log2 0 = 0 := by decide
      have h1l : Nat.log2 1 = 0 := by decide
      have h2l : Nat.log2 2 = 1 := by decide
      simp only [pThen, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
        DLogInstr.cost, Function.update_self,
        Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 16) ≠ ⟨6, by decide⟩),
        Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 16) ≠ ⟨6, by decide⟩),
        Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩),
        hr2_0, hr2_1, hr2_W]
      by_cases hlt : g.val &&& ((1 <<< satW N) - 1) < N <;> simp [hlt] <;> omega
    apply toMachine_computesWithin (by decide) satKindTagProg
      (srun_seq hp1_run (srun_seq hp2_run (srun_ite_true hSlice3 hcond hthen_run)))
    · rw [hthen_spec.1, satCircuit_kind]; unfold satKind; dsimp only; rw [ht2, getField_gatePay_zero]
      by_cases hlt : g.val &&& ((1 <<< satW N) - 1) < N <;> simp [hlt, GateKind.tag]
    · have := hthen_spec.2; unfold logSpaceBound; omega
  · have hcond2 : r2 ⟨2, by decide⟩ = 0 := by rw [hr2_eq2, if_neg ht2]
    have hSliceElse := slice_ite_else hSlice3
    set pChk3 : SProg 16 := SProg.instrs [.loadConst ⟨2, by decide⟩ 3, .eq ⟨2, by decide⟩ ⟨5, by decide⟩ ⟨2, by decide⟩]
    have hchk3_run := srun_evalSL (M := satKindTagMachine) pChk3 (by decide) hSliceElse.append_left r2
    set r3 : Fin 16 → ℕ := (pChk3.evalSL r2).1
    set c3 := (pChk3.evalSL r2).2
    have hr3_1 : r3 ⟨1, by decide⟩ = g.val := by
      simp only [r3, pChk3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
      rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr2_1]
    have hr3_W : r3 ⟨3, by decide⟩ = satW N := by
      simp only [r3, pChk3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
      rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr2_W]
    have hr3_tag : r3 ⟨5, by decide⟩ = gateTag (satW N) g.val := by
      simp only [r3, pChk3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
      rw [Function.update_of_ne (by decide), Function.update_of_ne (by decide), hr2_tag]
    have hr3_eq3 : r3 ⟨2, by decide⟩ = (if gateTag (satW N) g.val = 3 then 1 else 0) := by
      simp only [r3, pChk3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
        Function.update_self, Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩)]
      rw [hr2_tag]
    have hc3 : c3 ≤ 15 := by
      simp only [c3, pChk3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
        DLogInstr.cost, Function.update_self,
        Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 16) ≠ ⟨2, by decide⟩)]
      rw [hr2_tag]
      have h3l : Nat.log2 3 = 1 := by decide
      omega
    have hSlice3b := hSliceElse.append_right
    by_cases ht3 : gateTag (satW N) g.val = 3
    · have hcond3 : r3 ⟨2, by decide⟩ ≠ 0 := by rw [hr3_eq3, if_pos ht3]; decide
      have hr3_2_log : Nat.log2 (r3 ⟨2, by decide⟩) = 0 := by rw [hr3_eq3, if_pos ht3]; decide
      obtain ⟨r4, c4, hr4_run, hr4_out, hc4⟩ :=
        progKindTag3_run N g r3 hr3_1 hr3_W (slice_ite_then hSlice3b)
      apply toMachine_computesWithin (by decide) satKindTagProg
        (srun_seq hp1_run (srun_seq hp2_run (srun_ite_false hSlice3 hcond2
          (srun_seq hchk3_run (srun_ite_true hSlice3b hcond3 hr4_run)))))
      · rw [hr4_out, satCircuit_kind]; unfold satKind; dsimp only; rw [ht3]
        by_cases hP : getField (satW N) (gatePay (satW N) g.val) 4 ≤ satW N ∧
            getField (satW N) (gatePay (satW N) g.val) 5 ≤ satW N ∧
            colSum (satW N) (getField (satW N) (gatePay (satW N) g.val) 0)
              (getField (satW N) (gatePay (satW N) g.val) 1)
              (getField (satW N) (gatePay (satW N) g.val) 3) +
              getField (satW N) (gatePay (satW N) g.val) 4 =
            ((getField (satW N) (gatePay (satW N) g.val) 2 >>>
              getField (satW N) (gatePay (satW N) g.val) 3) &&& 1) +
              2 * getField (satW N) (gatePay (satW N) g.val) 5
        · rw [if_pos hP, decide_eq_true hP]; rfl
        · rw [if_neg hP, decide_eq_false hP]; rfl
      · unfold logSpaceBound; omega
    · have hcond3 : r3 ⟨2, by decide⟩ = 0 := by rw [hr3_eq3, if_neg ht3]
      set pLk : SProg 16 := progLookup ⟨5, by decide⟩ ⟨0, by decide⟩ ⟨2, by decide⟩ 0 satKindTagTable
      have hlk_run := srun_evalSL (M := satKindTagMachine) pLk (progLookup_isSL _ _ _ _ _) (slice_ite_else hSlice3b) r3
      have hlk := progLookup_eval (rKey := ⟨5, by decide⟩) (rOut := ⟨0, by decide⟩)
        (rTmp := ⟨2, by decide⟩) (by decide) (by decide) (by decide) 0 satKindTagTable r3
        (by rw [hr3_tag]; exact hlTag) (by decide) (by decide)
      apply toMachine_computesWithin (by decide) satKindTagProg
        (srun_seq hp1_run (srun_seq hp2_run (srun_ite_false hSlice3 hcond2
          (srun_seq hchk3_run (srun_ite_false hSlice3b hcond3 hlk_run)))))
      · rw [hlk.1, hr3_tag]
        exact satKindTagTable_eq _ hgt_lt ht2 ht3 N g rfl
      · have hc4 : (pLk.evalSL r3).2 ≤ 25 * (satKindTagTable.length + 1) := hlk.2
        have hlen : satKindTagTable.length = 24 := rfl
        have hLpos := clog2_pos N
        unfold logSpaceBound; omega

/-! ### Section 5d: `wireMachine` (`NExpr`/`BExpr` DSL + `satPadLen` Loop) -/

/-- Register layout for `satWireMachine` (`R = 48`):
  0=N, 1=h, 2=g, 3=W, 4=14*W, 5=maskW, 6=hTag, 7=hPay, 8=gTag, 9=gPay,
  10..15=h0..h5, 16..21=g0..g5, 22=B, 23=shB, 24=shM, 25=maskL, 26=hCar, 27=gCar,
  28..47=scratch stack. -/
private def WireEnvOK (N : ℕ) (h g : Fin (satCircuit N).size) (r : Fin 48 → ℕ) : Prop :=
  let W := satW N
  let hPay := gatePay W h.val
  let gPay := gatePay W g.val
  r ⟨0, by decide⟩ = N ∧
  r ⟨1, by decide⟩ = h.val ∧
  r ⟨2, by decide⟩ = g.val ∧
  r ⟨3, by decide⟩ = W ∧
  r ⟨4, by decide⟩ = satPayBits W ∧
  r ⟨5, by decide⟩ = (1 <<< W) - 1 ∧
  r ⟨6, by decide⟩ = gateTag W h.val ∧
  r ⟨7, by decide⟩ = hPay ∧
  r ⟨8, by decide⟩ = gateTag W g.val ∧
  r ⟨9, by decide⟩ = gPay ∧
  r ⟨10, by decide⟩ = getField W hPay 0 ∧
  r ⟨11, by decide⟩ = getField W hPay 1 ∧
  r ⟨12, by decide⟩ = getField W hPay 2 ∧
  r ⟨13, by decide⟩ = getField W hPay 3 ∧
  r ⟨14, by decide⟩ = getField W hPay 4 ∧
  r ⟨15, by decide⟩ = getField W hPay 5 ∧
  r ⟨16, by decide⟩ = getField W gPay 0 ∧
  r ⟨17, by decide⟩ = getField W gPay 1 ∧
  r ⟨18, by decide⟩ = getField W gPay 2 ∧
  r ⟨19, by decide⟩ = getField W gPay 3 ∧
  r ⟨20, by decide⟩ = getField W gPay 4 ∧
  r ⟨21, by decide⟩ = getField W gPay 5 ∧
  r ⟨22, by decide⟩ = satB W ∧
  r ⟨23, by decide⟩ = satShB W ∧
  r ⟨24, by decide⟩ = satShM W ∧
  r ⟨25, by decide⟩ = (1 <<< satL W) - 1 ∧
  r ⟨26, by decide⟩ = hPay >>> (4 * W) ∧
  r ⟨27, by decide⟩ = gPay >>> (4 * W)

/-- Arithmetic expression over the read-only `WireEnv` registers `0..27`. -/
private inductive NExpr : Type
  | reg (k : Fin 28)
  | const (c : ℕ)
  | add (a b : NExpr)
  | sub (a b : NExpr)
  | bitAnd (a b : NExpr)
  | shl1 (a : NExpr)
  | shr1 (a : NExpr)
  | lsb (a : NExpr)
  | mul3 (a : NExpr)
  | shrMulW (a : NExpr) (k : ℕ)
  | shrShB (a : NExpr)
  | shrSafe (a amt : NExpr)
  | extCarry (car j : NExpr)
  | mulR (rExpr a : NExpr)

private def NExpr.denote (r : Fin 48 → ℕ) : NExpr → ℕ
  | .reg k => r ⟨k.val, by omega⟩
  | .const c => c
  | .add a b => a.denote r + b.denote r
  | .sub a b => a.denote r - b.denote r
  | .bitAnd a b => a.denote r &&& b.denote r
  | .shl1 a => 2 * a.denote r
  | .shr1 a => a.denote r / 2
  | .lsb a => a.denote r % 2
  | .mul3 a => 3 * a.denote r
  | .shrMulW a k => a.denote r >>> (k * r ⟨3, by decide⟩)
  | .shrShB a => a.denote r >>> r ⟨23, by decide⟩
  | .shrSafe a amt => if amt.denote r < r ⟨3, by decide⟩ then a.denote r >>> amt.denote r else 0
  | .extCarry car j =>
      if r ⟨22, by decide⟩ < j.denote r then 0
      else (car.denote r >>> (j.denote r <<< r ⟨24, by decide⟩)) &&& r ⟨25, by decide⟩
  | .mulR rExpr a =>
      if rExpr.denote r = 0 then 0
      else if rExpr.denote r = 1 then a.denote r
      else 2 * a.denote r

private def NExpr.depth : NExpr → ℕ
  | .reg _ => 1
  | .const _ => 1
  | .add a b => max a.depth (b.depth + 1)
  | .sub a b => max a.depth (b.depth + 1)
  | .bitAnd a b => max a.depth (b.depth + 1)
  | .shl1 a => a.depth
  | .shr1 a => a.depth
  | .lsb a => a.depth
  | .mul3 a => max a.depth 2
  | .shrMulW a _ => a.depth
  | .shrShB a => a.depth
  | .shrSafe a amt => max a.depth (max (amt.depth + 1) 3)
  | .extCarry car j => max car.depth (max (j.depth + 1) 3)
  | .mulR rExpr a => max rExpr.depth (max (a.depth + 1) 3)

private def NExpr.size : NExpr → ℕ
  | .reg _ => 1
  | .const _ => 1
  | .add a b => a.size + b.size + 1
  | .sub a b => a.size + b.size + 1
  | .bitAnd a b => a.size + b.size + 1
  | .shl1 a => a.size + 1
  | .shr1 a => a.size + 1
  | .lsb a => a.size + 1
  | .mul3 a => a.size + 2
  | .shrMulW a k => a.size + k + 1
  | .shrShB a => a.size + 1
  | .shrSafe a amt => a.size + amt.size + 3
  | .extCarry car j => car.size + j.size + 5
  | .mulR rExpr a => rExpr.size + a.size + 4

private def NExpr.constOK : NExpr → Bool
  | .reg _ => true
  | .const c => decide (c < 32)
  | .add a b => a.constOK && b.constOK
  | .sub a b => a.constOK && b.constOK
  | .bitAnd a b => a.constOK && b.constOK
  | .shl1 a => a.constOK
  | .shr1 a => a.constOK
  | .lsb a => a.constOK
  | .mul3 a => a.constOK
  | .shrMulW a k => a.constOK && decide (k ≤ 6)
  | .shrShB a => a.constOK
  | .shrSafe a amt => a.constOK && amt.constOK
  | .extCarry car j => car.constOK && j.constOK
  | .mulR rExpr a => rExpr.constOK && a.constOK

private def shrWRepeat (dst : Fin 48) : ℕ → SProg 48
  | 0 => .nop
  | k + 1 => .seq (shrWRepeat dst k) (.instr (.shr dst dst ⟨3, by decide⟩))

private def NExpr.compile (dst : ℕ) (hdst : dst + 3 ≤ 48) : NExpr → SProg 48
  | .reg k => .instr (.copy ⟨dst, by omega⟩ ⟨k.val, by omega⟩)
  | .const c => .instr (.loadConst ⟨dst, by omega⟩ c)
  | .add a b =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (a.compile dst hdst)
          (.seq (b.compile (dst + 1) h)
            (.instr (.add ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩)))
      else .nop
  | .sub a b =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (a.compile dst hdst)
          (.seq (b.compile (dst + 1) h)
            (.instr (.sub ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩)))
      else .nop
  | .bitAnd a b =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (a.compile dst hdst)
          (.seq (b.compile (dst + 1) h)
            (.instr (.bitAnd ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩)))
      else .nop
  | .shl1 a => .seq (a.compile dst hdst) (.instr (.shl1 ⟨dst, by omega⟩ ⟨dst, by omega⟩))
  | .shr1 a => .seq (a.compile dst hdst) (.instr (.shr1 ⟨dst, by omega⟩ ⟨dst, by omega⟩))
  | .lsb a => .seq (a.compile dst hdst) (.instr (.lsb ⟨dst, by omega⟩ ⟨dst, by omega⟩))
  | .mul3 a =>
      .seq (a.compile dst hdst)
        (.seq (.instr (.shl1 ⟨dst + 1, by omega⟩ ⟨dst, by omega⟩))
          (.instr (.add ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩)))
  | .shrMulW a k => .seq (a.compile dst hdst) (shrWRepeat ⟨dst, by omega⟩ k)
  | .shrShB a => .seq (a.compile dst hdst) (.instr (.shr ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨23, by decide⟩))
  | .shrSafe a amt =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (a.compile dst hdst)
          (.seq (amt.compile (dst + 1) h)
            (.seq (.instr (.lt ⟨dst + 2, by omega⟩ ⟨dst + 1, by omega⟩ ⟨3, by decide⟩))
              (.ite ⟨dst + 2, by omega⟩
                (.instr (.shr ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩))
                (.instr (.loadConst ⟨dst, by omega⟩ 0)))))
      else .nop
  | .extCarry car j =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (car.compile dst hdst)
          (.seq (j.compile (dst + 1) h)
            (.seq (.instr (.lt ⟨dst + 2, by omega⟩ ⟨22, by decide⟩ ⟨dst + 1, by omega⟩))
              (.ite ⟨dst + 2, by omega⟩
                (.instr (.loadConst ⟨dst, by omega⟩ 0))
                (SProg.instrs [
                  .shl ⟨dst + 1, by omega⟩ ⟨dst + 1, by omega⟩ ⟨24, by decide⟩,
                  .shr ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩,
                  .bitAnd ⟨dst, by omega⟩ ⟨dst, by omega⟩ ⟨25, by decide⟩
                ]))))
      else .nop
  | .mulR rExpr a =>
      if h : dst + 1 + 3 ≤ 48 then
        .seq (rExpr.compile dst hdst)
          (.seq (a.compile (dst + 1) h)
            (.ite ⟨dst, by omega⟩
              (.seq (SProg.instrs [.loadConst ⟨dst + 2, by omega⟩ 1,
                  .eq ⟨dst + 2, by omega⟩ ⟨dst, by omega⟩ ⟨dst + 2, by omega⟩])
                (.ite ⟨dst + 2, by omega⟩
                  (.instr (.copy ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩))
                  (.instr (.shl1 ⟨dst, by omega⟩ ⟨dst + 1, by omega⟩))))
              (.instr (.loadConst ⟨dst, by omega⟩ 0))))
      else .nop

private theorem shrWRepeat_isSL (dst : Fin 48) (k : ℕ) : (shrWRepeat dst k).isSL = true := by
  induction k with
  | zero => rfl
  | succ k ih => simp [shrWRepeat, SProg.isSL, DLogInstr.isNonCtrl, ih]

private theorem NExpr.compile_isSL (e : NExpr) :
    ∀ dst (hdst : dst + 3 ≤ 48), (e.compile dst hdst).isSL = true := by
  induction e with
  | reg _ | const _ => intros; rfl
  | add a b iha ihb | sub a b iha ihb | bitAnd a b iha ihb =>
      intro dst hdst; unfold NExpr.compile
      split_ifs with h
      · simp [SProg.isSL, DLogInstr.isNonCtrl, iha, ihb]
      · rfl
  | shl1 a iha | shr1 a iha | lsb a iha | mul3 a iha | shrShB a iha =>
      intro dst hdst; simp [NExpr.compile, SProg.isSL, DLogInstr.isNonCtrl, iha]
  | shrMulW a k iha =>
      intro dst hdst; simp [NExpr.compile, SProg.isSL, iha, shrWRepeat_isSL]
  | shrSafe a b iha ihb | extCarry a b iha ihb | mulR a b iha ihb =>
      intro dst hdst; unfold NExpr.compile
      split_ifs with h
      · simp [SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl, iha, ihb]
      · rfl

private theorem WireEnvOK.log2_le {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) (k : Fin 28) :
    Nat.log2 (r ⟨k.val, by omega⟩) ≤ 14 * satW N + 5 := by
  rcases hEnv with ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15,
    h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩
  have hW5 := satW_ge_five N
  have hN : Nat.log2 N ≤ satW N := log2_le_of_lt_pow (lt_two_pow_satW (Nat.lt_succ_self N))
  have hW : Nat.log2 (satW N) ≤ satW N := log2_le_of_lt_pow (satW_lt_two_pow _)
  have hP14 : Nat.log2 (satPayBits (satW N)) ≤ 14 * satW N :=
    log2_le_of_lt_pow (Nat.lt_two_pow_self)
  have hPayH : Nat.log2 (gatePay (satW N) h.val) ≤ 14 * satW N :=
    log2_le_of_lt_pow (gatePay_lt (satW N) h.val)
  have hPayG : Nat.log2 (gatePay (satW N) g.val) ≤ 14 * satW N :=
    log2_le_of_lt_pow (gatePay_lt (satW N) g.val)
  have hF : ∀ pay idx, Nat.log2 (getField (satW N) pay idx) ≤ satW N := fun pay idx =>
    log2_le_of_lt_pow (getField_lt (satW N) pay idx)
  match k with
  | ⟨0, _⟩ => rw [h0]; omega
  | ⟨1, _⟩ => rw [h1]; exact log2_gate_le h
  | ⟨2, _⟩ => rw [h2]; exact log2_gate_le g
  | ⟨3, _⟩ => rw [h3]; omega
  | ⟨4, _⟩ => rw [h4]; omega
  | ⟨5, _⟩ => rw [h5]; have := log2_le_of_lt_pow (show (1 <<< satW N) - 1 < 2 ^ satW N by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one); omega
  | ⟨6, _⟩ => rw [h6]; have := log2_le_of_lt_pow (lt_trans (gateTag_lt h.isLt) (by decide : satNumTags < 2 ^ 5)); omega
  | ⟨7, _⟩ => rw [h7]; omega
  | ⟨8, _⟩ => rw [h8]; have := log2_le_of_lt_pow (lt_trans (gateTag_lt g.isLt) (by decide : satNumTags < 2 ^ 5)); omega
  | ⟨9, _⟩ => rw [h9]; omega
  | ⟨10, _⟩ => rw [h10]; have := hF (gatePay (satW N) h.val) 0; omega
  | ⟨11, _⟩ => rw [h11]; have := hF (gatePay (satW N) h.val) 1; omega
  | ⟨12, _⟩ => rw [h12]; have := hF (gatePay (satW N) h.val) 2; omega
  | ⟨13, _⟩ => rw [h13]; have := hF (gatePay (satW N) h.val) 3; omega
  | ⟨14, _⟩ => rw [h14]; have := hF (gatePay (satW N) h.val) 4; omega
  | ⟨15, _⟩ => rw [h15]; have := hF (gatePay (satW N) h.val) 5; omega
  | ⟨16, _⟩ => rw [h16]; have := hF (gatePay (satW N) g.val) 0; omega
  | ⟨17, _⟩ => rw [h17]; have := hF (gatePay (satW N) g.val) 1; omega
  | ⟨18, _⟩ => rw [h18]; have := hF (gatePay (satW N) g.val) 2; omega
  | ⟨19, _⟩ => rw [h19]; have := hF (gatePay (satW N) g.val) 3; omega
  | ⟨20, _⟩ => rw [h20]; have := hF (gatePay (satW N) g.val) 4; omega
  | ⟨21, _⟩ => rw [h21]; have := hF (gatePay (satW N) g.val) 5; omega
  | ⟨22, _⟩ =>
      rw [h22]
      have hBlt : satB (satW N) < 2 ^ satW N := by
        have hsq := satB_sq_lt_two_pow hW5
        have hB1 : 1 ≤ satB (satW N) := by rw [satB_eq_pow]; exact Nat.one_le_two_pow
        exact lt_of_le_of_lt (Nat.le_mul_of_pos_right _ hB1) hsq
      have := log2_le_of_lt_pow hBlt; omega
  | ⟨23, _⟩ => rw [h23]; have := log2_le_of_lt_pow (lt_of_le_of_lt (satShB_le_W hW5) (satW_lt_two_pow _)); omega
  | ⟨24, _⟩ => rw [h24]; have := log2_le_of_lt_pow (lt_of_le_of_lt (satShM_le_W hW5) (satW_lt_two_pow _)); omega
  | ⟨25, _⟩ =>
      rw [h25]
      have hMlt : (1 <<< satL (satW N)) - 1 < 2 ^ satW N := by
        rw [Nat.shiftLeft_eq, one_mul]
        exact lt_trans (Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one) (two_pow_satL_lt_two_pow hW5)
      have := log2_le_of_lt_pow hMlt; omega
  | ⟨26, _⟩ => rw [h26]; have := (log2_shr_le (gatePay (satW N) h.val) (4 * satW N)).trans hPayH; omega
  | ⟨27, _⟩ => rw [h27]; have := (log2_shr_le (gatePay (satW N) g.val) (4 * satW N)).trans hPayG; omega
  | ⟨_ + 28, hk⟩ => omega

private theorem WireEnvOK.congr {N : ℕ} {h g : Fin (satCircuit N).size} {r1 r2 : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r1) (heq : ∀ k : Fin 48, k.val < 28 → r2 k = r1 k) :
    WireEnvOK N h g r2 := by
  unfold WireEnvOK at hEnv ⊢
  refine ⟨(heq ⟨0, by decide⟩ (by decide)).trans hEnv.1,
    (heq ⟨1, by decide⟩ (by decide)).trans hEnv.2.1,
    (heq ⟨2, by decide⟩ (by decide)).trans hEnv.2.2.1,
    (heq ⟨3, by decide⟩ (by decide)).trans hEnv.2.2.2.1,
    (heq ⟨4, by decide⟩ (by decide)).trans hEnv.2.2.2.2.1,
    (heq ⟨5, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.1,
    (heq ⟨6, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.1,
    (heq ⟨7, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.1,
    (heq ⟨8, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.1,
    (heq ⟨9, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨10, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨11, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨12, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨13, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨14, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨15, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨16, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨17, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨18, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨19, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨20, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨21, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨22, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨23, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨24, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨25, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨26, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1,
    (heq ⟨27, by decide⟩ (by decide)).trans hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2⟩

private theorem WireEnvOK.rW {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) : r ⟨3, by decide⟩ = satW N := hEnv.2.2.2.1

private theorem WireEnvOK.rB {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) : r ⟨22, by decide⟩ = satB (satW N) :=
  hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

private theorem WireEnvOK.rShB {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) : r ⟨23, by decide⟩ = satShB (satW N) :=
  hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

private theorem WireEnvOK.rShM {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) : r ⟨24, by decide⟩ = satShM (satW N) :=
  hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

private theorem WireEnvOK.rMaskL {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) : r ⟨25, by decide⟩ = (1 <<< satL (satW N)) - 1 :=
  hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1

private theorem NExpr.depth_pos (e : NExpr) : 1 ≤ e.depth := by
  induction e <;> simp [NExpr.depth] <;> omega

private theorem NExpr.denote_congr {r1 r2 : Fin 48 → ℕ}
    (h : ∀ k : Fin 48, k.val < 28 → r1 k = r2 k) (e : NExpr) :
    e.denote r1 = e.denote r2 := by
  induction e with
  | reg k => exact h ⟨k.val, by omega⟩ k.isLt
  | const c => rfl
  | add a b iha ihb => simp [NExpr.denote, iha, ihb]
  | sub a b iha ihb => simp [NExpr.denote, iha, ihb]
  | bitAnd a b iha ihb => simp [NExpr.denote, iha, ihb]
  | shl1 a iha => simp [NExpr.denote, iha]
  | shr1 a iha => simp [NExpr.denote, iha]
  | lsb a iha => simp [NExpr.denote, iha]
  | mul3 a iha => simp [NExpr.denote, iha]
  | shrMulW a k iha => simp only [NExpr.denote, iha]; rw [h ⟨3, by decide⟩ (by decide)]
  | shrShB a iha => simp only [NExpr.denote, iha]; rw [h ⟨23, by decide⟩ (by decide)]
  | shrSafe a amt iha ihb => simp only [NExpr.denote, iha, ihb]; rw [h ⟨3, by decide⟩ (by decide)]
  | extCarry car j iha ihb =>
      simp only [NExpr.denote, iha, ihb]
      rw [h ⟨22, by decide⟩ (by decide), h ⟨24, by decide⟩ (by decide), h ⟨25, by decide⟩ (by decide)]
  | mulR rE a iha ihb => simp [NExpr.denote, iha, ihb]

private theorem NExpr.log2_denote_le {N : ℕ} {h g : Fin (satCircuit N).size} {r : Fin 48 → ℕ}
    (hEnv : WireEnvOK N h g r) (e : NExpr) (hc : e.constOK = true) :
    Nat.log2 (e.denote r) ≤ 14 * satW N + 5 + 2 * e.size := by
  induction e with
  | reg k => have := hEnv.log2_le k; simp [NExpr.denote, NExpr.size]; omega
  | const c =>
      simp [NExpr.constOK] at hc
      have := log2_le_of_lt_pow (show c < 2 ^ 5 by omega)
      simp [NExpr.denote, NExpr.size]; omega
  | add a b iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1; have hb := ihb hc.2
      have := log2_add_le (a.denote r) (b.denote r)
      simp [NExpr.denote, NExpr.size]; omega
  | sub a b iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1
      have := log2_sub_le (a.denote r) (b.denote r)
      simp [NExpr.denote, NExpr.size]; omega
  | bitAnd a b iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1
      have := log2_and_le_left (a.denote r) (b.denote r)
      simp [NExpr.denote, NExpr.size]; omega
  | shl1 a iha =>
      have ha := iha hc
      have : Nat.log2 (2 * a.denote r) ≤ Nat.log2 (a.denote r) + 2 := by
        apply log2_le_of_lt_pow
        have := self_lt_two_pow_log2_succ (a.denote r)
        rw [pow_succ']; omega
      simp only [NExpr.denote, NExpr.size]; omega
  | shr1 a iha =>
      have ha := iha hc
      have := log2_le_of_le (Nat.div_le_self (a.denote r) 2)
      simp only [NExpr.denote, NExpr.size]; omega
  | lsb a iha =>
      have : a.denote r % 2 < 2 ^ 1 := by omega
      have := log2_le_of_lt_pow this
      simp only [NExpr.denote, NExpr.size]; omega
  | mul3 a iha =>
      have ha := iha hc
      have : 3 * a.denote r < 2 ^ (Nat.log2 (a.denote r) + 3) := by
        have := self_lt_two_pow_log2_succ (a.denote r)
        rw [show Nat.log2 (a.denote r) + 3 = (Nat.log2 (a.denote r) + 1) + 2 by omega, pow_add]
        omega
      have := log2_le_of_lt_pow this
      simp only [NExpr.denote, NExpr.size]; omega
  | shrMulW a k iha =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1
      have := log2_shr_le (a.denote r) (k * r ⟨3, by decide⟩)
      simp only [NExpr.denote, NExpr.size]; omega
  | shrShB a iha =>
      have ha := iha hc
      have := log2_shr_le (a.denote r) (r ⟨23, by decide⟩)
      simp only [NExpr.denote, NExpr.size]; omega
  | shrSafe a amt iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1
      simp only [NExpr.denote, NExpr.size]
      split_ifs
      · have := log2_shr_le (a.denote r) (amt.denote r); omega
      · have : Nat.log2 0 = 0 := by decide
        omega
  | extCarry car j iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := iha hc.1
      simp only [NExpr.denote, NExpr.size]
      split_ifs
      · have : Nat.log2 0 = 0 := by decide
        omega
      · have := (log2_and_le_left (car.denote r >>> (j.denote r <<< r ⟨24, by decide⟩)) (r ⟨25, by decide⟩)).trans
            (log2_shr_le (car.denote r) (j.denote r <<< r ⟨24, by decide⟩))
        omega
  | mulR rE a iha ihb =>
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have ha := ihb hc.2
      simp only [NExpr.denote, NExpr.size]
      split_ifs
      · have : Nat.log2 0 = 0 := by decide
        omega
      · omega
      · have : 2 * a.denote r < 2 ^ (Nat.log2 (a.denote r) + 2) := by
          have := self_lt_two_pow_log2_succ (a.denote r)
          rw [pow_succ']; omega
        have := log2_le_of_lt_pow this; omega

private theorem shrWRepeat_eval (dst : Fin 48) (hdst : 28 ≤ dst.val) (k : ℕ) (r : Fin 48 → ℕ) :
    let res := (shrWRepeat dst k).evalSL r
    res.1 dst = r dst >>> (k * r ⟨3, by decide⟩) ∧
    (∀ reg : Fin 48, reg ≠ dst → res.1 reg = r reg) ∧
    res.2 ≤ k * (r ⟨3, by decide⟩ + Nat.log2 (r dst) + 1) := by
  induction k with
  | zero => simp [shrWRepeat, SProg.evalSL]
  | succ k ih =>
      have hne : (⟨3, by decide⟩ : Fin 48) ≠ dst := fun heq => by
        have := congrArg Fin.val heq; simp at this; omega
      simp only [shrWRepeat, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self]
      have h3 : ((shrWRepeat dst k).evalSL r).1 ⟨3, by decide⟩ = r ⟨3, by decide⟩ := ih.2.1 _ hne
      rw [ih.1, h3, shr_iter_eq]
      refine ⟨rfl, fun reg hreg => by rw [Function.update_of_ne hreg, ih.2.1 reg hreg], ?_⟩
      have hl := log2_shr_le (r dst) (k * r ⟨3, by decide⟩)
      have hc := ih.2.2
      rw [Nat.succ_mul]; omega

private theorem cost_comb {ca cb sa sb W k e : ℕ}
    (hca : ca ≤ sa * (30 * W + 2 * sa + 40)) (hcb : cb ≤ sb * (30 * W + 2 * sb + 40))
    (he : e ≤ k * (30 * W + 40) + 4 * k * (sa + sb)) :
    ca + (cb + e) ≤ (sa + sb + k) * (30 * W + 2 * (sa + sb + k) + 40) := by
  nlinarith [Nat.zero_le (sa * sb), Nat.zero_le (k * k), Nat.zero_le (k * sa), Nat.zero_le (k * sb)]

/-- Master soundness & cost theorem for `NExpr.compile`. -/
private theorem NExpr.evalSL_spec {N : ℕ} {h g : Fin (satCircuit N).size}
    (e : NExpr) (hc : e.constOK = true) :
    ∀ (dst : ℕ) (hdst : dst + 3 ≤ 48) (h28 : 28 ≤ dst) (hdep : dst + e.depth + 2 ≤ 48)
      (r : Fin 48 → ℕ) (hEnv : WireEnvOK N h g r),
      let res := (e.compile dst hdst).evalSL r
      res.1 ⟨dst, by omega⟩ = e.denote r ∧
      (∀ reg : Fin 48, reg.val < dst → res.1 reg = r reg) ∧
      res.2 ≤ e.size * (30 * satW N + 2 * e.size + 40) := by
  induction e with
  | reg k =>
      intro dst hdst h28 _ r hEnv
      have hlk := hEnv.log2_le k
      simp only [NExpr.compile, NExpr.denote, NExpr.size, SProg.evalSL, execNonCtrl, DLogInstr.cost,
        Function.update_self]
      refine ⟨trivial, fun reg hreg => by rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)], by omega⟩
  | const c =>
      intro dst hdst h28 _ r _
      simp only [NExpr.constOK, decide_eq_true_eq] at hc
      have hlc : Nat.log2 c ≤ 5 := log2_le_of_lt_pow (by omega : c < 2 ^ 5)
      simp only [NExpr.compile, NExpr.denote, NExpr.size, SProg.evalSL, execNonCtrl, DLogInstr.cost,
        Function.update_self]
      refine ⟨trivial, fun reg hreg => by rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)], by omega⟩
  | add a b iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := b.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + b.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (a.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (b.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = a.denote r := by
        rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) b
      have hla := NExpr.log2_denote_le hEnv a hc.1
      have hlb := NExpr.log2_denote_le hEnv b hc.2
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (b.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst ha hb ⊢
      rw [hr2_dst, hb.1, hbd]
      refine ⟨rfl, fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        nlinarith only [hca, hcb, hmax]
  | sub a b iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := b.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + b.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (a.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (b.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = a.denote r := by rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) b
      have hla := NExpr.log2_denote_le hEnv a hc.1
      have hlb := NExpr.log2_denote_le hEnv b hc.2
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (b.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst ha hb ⊢
      rw [hr2_dst, hb.1, hbd]
      refine ⟨rfl, fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        nlinarith only [hca, hcb, hmax]
  | bitAnd a b iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := b.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + b.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (a.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (b.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = a.denote r := by rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) b
      have hla := NExpr.log2_denote_le hEnv a hc.1
      have hlb := NExpr.log2_denote_le hEnv b hc.2
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (b.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst ha hb ⊢
      rw [hr2_dst, hb.1, hbd]
      refine ⟨rfl, fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        nlinarith only [hca, hcb, hmax]
  | shl1 a iha =>
      intro dst hdst h28 hdep r hEnv
      have ha := iha hc dst hdst h28 hdep r hEnv
      have hla := NExpr.log2_denote_le hEnv a hc
      simp only [NExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      rw [ha.1]
      refine ⟨rfl, fun reg hreg => by rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega), ha.2.1 reg hreg], ?_⟩
      have hca := ha.2.2; nlinarith only [hca, hla]
  | shr1 a iha =>
      intro dst hdst h28 hdep r hEnv
      have ha := iha hc dst hdst h28 hdep r hEnv
      have hla := NExpr.log2_denote_le hEnv a hc
      simp only [NExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      rw [ha.1]
      refine ⟨rfl, fun reg hreg => by rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega), ha.2.1 reg hreg], ?_⟩
      have hca := ha.2.2; nlinarith only [hca, hla]
  | lsb a iha =>
      intro dst hdst h28 hdep r hEnv
      have ha := iha hc dst hdst h28 hdep r hEnv
      have hla := NExpr.log2_denote_le hEnv a hc
      simp only [NExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      rw [ha.1]
      refine ⟨rfl, fun reg hreg => by rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega), ha.2.1 reg hreg], ?_⟩
      have hca := ha.2.2; nlinarith only [hca, hla]
  | mul3 a iha =>
      intro dst hdst h28 hdep r hEnv
      have hda : dst + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc dst hdst h28 hda r hEnv
      have hla := NExpr.log2_denote_le hEnv a hc
      have hl2a : Nat.log2 (2 * a.denote r) ≤ Nat.log2 (a.denote r) + 2 := by
        apply log2_le_of_lt_pow
        have := self_lt_two_pow_log2_succ (a.denote r)
        rw [pow_succ']; omega
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (2 * a.denote r)) ≤ 14 * satW N + 7 + 2 * a.size :=
        max_le (by omega) (by omega)
      simp only [NExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      have hne : (⟨dst, by omega⟩ : Fin 48) ≠ ⟨dst + 1, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      rw [Function.update_of_ne hne, ha.1]
      refine ⟨by omega, fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          ha.2.1 reg hreg]
      · have hca := ha.2.2; nlinarith only [hca, hmax, hla]
  | shrMulW a k iha =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true, decide_eq_true_eq] at hc
      have ha := iha hc.1 dst hdst h28 hdep r hEnv
      set r1 := (a.compile dst hdst).evalSL r
      have hsh := shrWRepeat_eval ⟨dst, by omega⟩ h28 k r1.1
      have hr1_3 : r1.1 ⟨3, by decide⟩ = r ⟨3, by decide⟩ := ha.2.1 ⟨3, by decide⟩ (by change 3 < dst; omega)
      have hW_eq : r ⟨3, by decide⟩ = satW N := hEnv.rW
      have hla := NExpr.log2_denote_le hEnv a hc.1
      simp only [NExpr.compile, SProg.evalSL, NExpr.denote, NExpr.size]
      dsimp only [r1] at ha hsh hr1_3 ⊢
      refine ⟨by rw [hsh.1, ha.1, hr1_3], fun reg hreg => ?_, ?_⟩
      · rw [hsh.2.1 reg (fun heq => by have := congrArg Fin.val heq; simp at this; omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcs := hsh.2.2; rw [ha.1, hr1_3, hW_eq] at hcs; nlinarith only [hca, hcs, hla]
  | shrShB a iha =>
      intro dst hdst h28 hdep r hEnv
      have ha := iha hc dst hdst h28 hdep r hEnv
      have hshB : r ⟨23, by decide⟩ = satShB (satW N) := hEnv.rShB
      have hshBle : satShB (satW N) ≤ satW N := satShB_le_W (satW_ge_five N)
      have hla := NExpr.log2_denote_le hEnv a hc
      simp only [NExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      rw [ha.1, ha.2.1 ⟨23, by decide⟩ (by change 23 < dst; omega)]
      refine ⟨rfl, fun reg hreg => by rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega), ha.2.1 reg hreg], ?_⟩
      have hca := ha.2.2; nlinarith only [hca, hla, hshB, hshBle]
  | shrSafe a amt iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := amt.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + amt.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (a.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (amt.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = a.denote r := by rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have hr2_3 : r2.1 ⟨3, by decide⟩ = satW N := by
        rw [hb.2.1 ⟨3, by decide⟩ (by change 3 < dst + 1; omega), ha.2.1 ⟨3, by decide⟩ (by change 3 < dst; omega), hEnv.rW]
      have hamtd : amt.denote r1.1 = amt.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) amt
      have hla := NExpr.log2_denote_le hEnv a hc.1
      have hlb := NExpr.log2_denote_le hEnv amt hc.2
      have hlW : Nat.log2 (satW N) ≤ satW N := log2_le_of_lt_pow (satW_lt_two_pow _)
      have hmax : max (Nat.log2 (amt.denote r)) (Nat.log2 (satW N)) ≤ 14 * satW N + 5 + 2 * amt.size :=
        max_le (by omega) (by omega)
      have h0l : Nat.log2 0 = 0 := by decide
      have h1l : Nat.log2 1 = 0 := by decide
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst hr2_3 hamtd ha hb ⊢
      rw [hb.1, hamtd, hr2_3, hEnv.rW]
      have hne02 : (⟨dst, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hne12 : (⟨dst + 1, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      by_cases hlt : amt.denote r < satW N
      · simp only [hlt, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, Function.update_self,
          Function.update_of_ne hne02, Function.update_of_ne hne12, hr2_dst, hb.1, hamtd]
        refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
        · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            hb.2.1 reg (by omega), ha.2.1 reg hreg]
        · have hca := ha.2.2; have hcb := hb.2.2
          exact cost_comb hca hcb (by omega)
      · simp only [hlt, ↓reduceIte, ne_eq, not_true_eq_false, Function.update_self]
        refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
        · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            hb.2.1 reg (by omega), ha.2.1 reg hreg]
        · have hca := ha.2.2; have hcb := hb.2.2
          exact cost_comb hca hcb (by omega)
  | extCarry car j iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := j.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + car.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + j.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (car.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (j.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = car.denote r := by rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have hr2_env : ∀ k : Fin 48, k.val < 28 → r2.1 k = r k := fun k hk => by
        rw [hb.2.1 k (by omega), ha.2.1 k (by omega)]
      have hjd : j.denote r1.1 = j.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) j
      have hB_eq : r ⟨22, by decide⟩ = satB (satW N) := hEnv.rB
      have hShM_eq : r ⟨24, by decide⟩ = satShM (satW N) := hEnv.rShM
      have hW5 := satW_ge_five N
      have hla := NExpr.log2_denote_le hEnv car hc.1
      have hlb := NExpr.log2_denote_le hEnv j hc.2
      have hlB : Nat.log2 (r ⟨22, by decide⟩) ≤ 14 * satW N + 5 := hEnv.log2_le ⟨22, by decide⟩
      have hlML : Nat.log2 (r ⟨25, by decide⟩) ≤ 14 * satW N + 5 := hEnv.log2_le ⟨25, by decide⟩
      have hmaxB : max (Nat.log2 (r ⟨22, by decide⟩)) (Nat.log2 (j.denote r)) ≤ 14 * satW N + 5 + 2 * j.size :=
        max_le (by omega) (by omega)
      have h0l : Nat.log2 0 = 0 := by decide
      have h1l : Nat.log2 1 = 0 := by decide
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl, DLogInstr.cost,
        Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst hr2_env hjd ha hb ⊢
      rw [hb.1, hjd, hr2_env ⟨22, by decide⟩ (by decide)]
      have hne01 : (⟨dst, by omega⟩ : Fin 48) ≠ ⟨dst + 1, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hne02 : (⟨dst, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hne12 : (⟨dst + 1, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hne24_2 : (⟨24, by decide⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this; omega
      have hne25_0 : (⟨25, by decide⟩ : Fin 48) ≠ ⟨dst, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this; omega
      have hne25_1 : (⟨25, by decide⟩ : Fin 48) ≠ ⟨dst + 1, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this; omega
      have hne25_2 : (⟨25, by decide⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this; omega
      by_cases hgt : r ⟨22, by decide⟩ < j.denote r
      · simp only [hgt, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, Function.update_self]
        refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
        · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            hb.2.1 reg (by omega), ha.2.1 reg hreg]
        · have hca := ha.2.2; have hcb := hb.2.2
          exact cost_comb hca hcb (by omega)
      · simp only [hgt, ↓reduceIte, ne_eq, not_true_eq_false, Function.update_self,
          Function.update_of_ne hne01, Function.update_of_ne hne02, Function.update_of_ne hne12,
          Function.update_of_ne hne24_2, Function.update_of_ne hne25_0, Function.update_of_ne hne25_1,
          Function.update_of_ne hne25_2, hr2_dst, hb.1, hjd,
          hr2_env ⟨24, by decide⟩ (by decide), hr2_env ⟨25, by decide⟩ (by decide)]
        refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
        · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            hb.2.1 reg (by omega), ha.2.1 reg hreg]
        · have hshM_le : r ⟨24, by decide⟩ ≤ satW N := by rw [hShM_eq]; exact satShM_le_W hW5
          have hshift_le : j.denote r <<< r ⟨24, by decide⟩ ≤ 10 * satW N := by
            rw [hShM_eq, Nat.shiftLeft_eq, ← satM_eq_pow]
            have hjle : j.denote r ≤ satB (satW N) := by rw [hB_eq] at hgt; omega
            have h1 := Nat.mul_le_mul_right (satM (satW N)) hjle
            have h2 := satCarryBits_le hW5
            have h3 : satB (satW N) * satM (satW N) ≤ (satB (satW N) + 1) * satM (satW N) :=
              Nat.mul_le_mul_right _ (Nat.le_succ _)
            omega
          have hlShr := log2_shr_le (car.denote r) (j.denote r <<< r ⟨24, by decide⟩)
          have hmaxML : max (Nat.log2 (car.denote r >>> (j.denote r <<< r ⟨24, by decide⟩)))
              (Nat.log2 (r ⟨25, by decide⟩)) ≤ 14 * satW N + 5 + 2 * car.size :=
            max_le (by omega) (by omega)
          have hca := ha.2.2; have hcb := hb.2.2
          exact cost_comb hca hcb (by omega)
  | mulR rE a iha ihb =>
      intro dst hdst h28 hdep r hEnv
      simp only [NExpr.constOK, Bool.and_eq_true] at hc
      have hbp := a.depth_pos
      have hdst1 : dst + 1 + 3 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hda : dst + rE.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have hdb : (dst + 1) + a.depth + 2 ≤ 48 := by simp [NExpr.depth] at hdep; omega
      have ha := iha hc.1 dst hdst h28 hda r hEnv
      set r1 := (rE.compile dst hdst).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k (by omega))
      have hb := ihb hc.2 (dst + 1) hdst1 (by omega) hdb r1.1 hEnv1
      set r2 := (a.compile (dst + 1) hdst1).evalSL r1.1
      have hr2_dst : r2.1 ⟨dst, by omega⟩ = rE.denote r := by rw [hb.2.1 ⟨dst, by omega⟩ (by change dst < dst + 1; omega), ha.1]
      have had : a.denote r1.1 = a.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k (by omega)) a
      have hla := NExpr.log2_denote_le hEnv rE hc.1
      have hlb := NExpr.log2_denote_le hEnv a hc.2
      have h0l : Nat.log2 0 = 0 := by decide
      have h1l : Nat.log2 1 = 0 := by decide
      have hmax1 : max (Nat.log2 (rE.denote r)) (Nat.log2 1) ≤ 14 * satW N + 5 + 2 * rE.size :=
        max_le (by omega) (by omega)
      unfold NExpr.compile; rw [dif_pos hdst1]
      simp only [SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl, DLogInstr.cost,
        Function.update_self, NExpr.denote, NExpr.size]
      dsimp only [r1, r2] at hr2_dst had ha hb ⊢
      rw [hr2_dst]
      have hne02 : (⟨dst, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hne12 : (⟨dst + 1, by omega⟩ : Fin 48) ≠ ⟨dst + 2, by omega⟩ := fun heq => by have := congrArg Fin.val heq; simp at this
      have hm11 : max (Nat.log2 1) (Nat.log2 1) = 0 := by decide
      by_cases hr0 : rE.denote r = 0
      · simp only [hr0, ↓reduceIte, ne_eq, not_true_eq_false, Function.update_self]
        refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
        · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
            hb.2.1 reg (by omega), ha.2.1 reg hreg]
        · have hca := ha.2.2; have hcb := hb.2.2
          exact cost_comb hca hcb (by omega)
      · simp only [hr0, ↓reduceIte, ne_eq, not_false_eq_true, Function.update_self,
          Function.update_of_ne hne02, Function.update_of_ne hne12, hr2_dst, hb.1, had]
        by_cases hr1 : rE.denote r = 1
        · simp only [hr1, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, Function.update_self]
          refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
          · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              hb.2.1 reg (by omega), ha.2.1 reg hreg]
          · have hca := ha.2.2; have hcb := hb.2.2
            exact cost_comb hca hcb (by omega)
        · simp only [hr1, ↓reduceIte, ne_eq, not_true_eq_false, Function.update_self]
          refine ⟨(by first | trivial | rfl), fun reg hreg => ?_, ?_⟩
          · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
              hb.2.1 reg (by omega), ha.2.1 reg hreg]
          · have hca := ha.2.2; have hcb := hb.2.2
            exact cost_comb hca hcb (by omega)

/-- Boolean expression over `NExpr`, compiled to `SProg 48` writing `0/1` to register `28`. -/
private inductive BExpr : Type
  | eq (a b : NExpr)
  | lt (a b : NExpr)
  | le (a b : NExpr)
  | bAnd (p q : BExpr)
  | bOr (p q : BExpr)
  | bIte (c t f : BExpr)

private def BExpr.denote (r : Fin 48 → ℕ) : BExpr → Bool
  | .eq a b => decide (a.denote r = b.denote r)
  | .lt a b => decide (a.denote r < b.denote r)
  | .le a b => decide (a.denote r ≤ b.denote r)
  | .bAnd p q => p.denote r && q.denote r
  | .bOr p q => p.denote r || q.denote r
  | .bIte c t f => if c.denote r then t.denote r else f.denote r

private def BExpr.size : BExpr → ℕ
  | .eq a b => a.size + b.size + 1
  | .lt a b => a.size + b.size + 1
  | .le a b => a.size + b.size + 3
  | .bAnd p q => p.size + q.size + 1
  | .bOr p q => p.size + q.size + 1
  | .bIte c t f => c.size + max t.size f.size + 1

private def BExpr.ok : BExpr → Bool
  | .eq a b => a.constOK && b.constOK && decide (28 + a.depth + 2 ≤ 48 ∧ 29 + b.depth + 2 ≤ 48)
  | .lt a b => a.constOK && b.constOK && decide (28 + a.depth + 2 ≤ 48 ∧ 29 + b.depth + 2 ≤ 48)
  | .le a b => a.constOK && b.constOK && decide (28 + a.depth + 2 ≤ 48 ∧ 29 + b.depth + 2 ≤ 48)
  | .bAnd p q => p.ok && q.ok
  | .bOr p q => p.ok && q.ok
  | .bIte c t f => c.ok && t.ok && f.ok

private def BExpr.compile : BExpr → SProg 48
  | .eq a b =>
      .seq (a.compile 28 (by decide))
        (.seq (b.compile 29 (by decide))
          (.instr (.eq ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨29, by decide⟩)))
  | .lt a b =>
      .seq (a.compile 28 (by decide))
        (.seq (b.compile 29 (by decide))
          (.instr (.lt ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨29, by decide⟩)))
  | .le a b =>
      .seq (a.compile 28 (by decide))
        (.seq (b.compile 29 (by decide))
          (SProg.instrs [
            .lt ⟨28, by decide⟩ ⟨29, by decide⟩ ⟨28, by decide⟩,
            .loadConst ⟨29, by decide⟩ 1,
            .sub ⟨28, by decide⟩ ⟨29, by decide⟩ ⟨28, by decide⟩
          ]))
  | .bAnd p q => .seq p.compile (.ite ⟨28, by decide⟩ q.compile .nop)
  | .bOr p q => .seq p.compile (.ite ⟨28, by decide⟩ .nop q.compile)
  | .bIte c t f => .seq c.compile (.ite ⟨28, by decide⟩ t.compile f.compile)

private theorem BExpr.compile_isSL (e : BExpr) : e.compile.isSL = true := by
  induction e with
  | eq a b | lt a b | le a b =>
      simp [BExpr.compile, SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl, NExpr.compile_isSL]
  | bAnd p q ihp ihq | bOr p q ihp ihq => simp [BExpr.compile, SProg.isSL, ihp, ihq]
  | bIte c t f ihc iht ihf => simp [BExpr.compile, SProg.isSL, ihc, iht, ihf]

private theorem BExpr.denote_congr {r1 r2 : Fin 48 → ℕ}
    (h : ∀ k : Fin 48, k.val < 28 → r1 k = r2 k) (e : BExpr) :
    e.denote r1 = e.denote r2 := by
  induction e with
  | eq a b | lt a b | le a b => simp [BExpr.denote, NExpr.denote_congr h]
  | bAnd p q ihp ihq | bOr p q ihp ihq => simp [BExpr.denote, ihp, ihq]
  | bIte c t f ihc iht ihf => simp [BExpr.denote, ihc, iht, ihf]

/-- Master soundness & cost theorem for `BExpr.compile`. -/
private theorem BExpr.evalSL_spec {N : ℕ} {h g : Fin (satCircuit N).size}
    (e : BExpr) (hok : e.ok = true) (r : Fin 48 → ℕ) (hEnv : WireEnvOK N h g r) :
    let res := e.compile.evalSL r
    res.1 ⟨28, by decide⟩ = (if e.denote r then 1 else 0) ∧
    (∀ reg : Fin 48, reg.val < 28 → res.1 reg = r reg) ∧
    res.2 ≤ e.size * (30 * satW N + 2 * e.size + 40) := by
  induction e generalizing r with
  | eq a b =>
      simp only [BExpr.ok, Bool.and_eq_true, decide_eq_true_eq] at hok
      have ha := NExpr.evalSL_spec a hok.1.1 28 (by decide) (by decide) hok.2.1 r hEnv
      set r1 := (a.compile 28 (by decide)).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k hk)
      have hb := NExpr.evalSL_spec b hok.1.2 29 (by decide) (by decide) hok.2.2 r1.1 hEnv1
      set r2 := (b.compile 29 (by decide)).evalSL r1.1
      have hr2_28 : r2.1 ⟨28, by decide⟩ = a.denote r := by rw [hb.2.1 ⟨28, by decide⟩ (by decide), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k hk) b
      have hla := NExpr.log2_denote_le hEnv a hok.1.1
      have hlb := NExpr.log2_denote_le hEnv b hok.1.2
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (b.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      simp only [BExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, BExpr.denote, BExpr.size]
      dsimp only [r1, r2] at hr2_28 ha hb ⊢
      rw [hr2_28, hb.1, hbd]
      refine ⟨by by_cases heq : a.denote r = b.denote r <;> simp [heq], fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        nlinarith only [hca, hcb, hmax]
  | lt a b =>
      simp only [BExpr.ok, Bool.and_eq_true, decide_eq_true_eq] at hok
      have ha := NExpr.evalSL_spec a hok.1.1 28 (by decide) (by decide) hok.2.1 r hEnv
      set r1 := (a.compile 28 (by decide)).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k hk)
      have hb := NExpr.evalSL_spec b hok.1.2 29 (by decide) (by decide) hok.2.2 r1.1 hEnv1
      set r2 := (b.compile 29 (by decide)).evalSL r1.1
      have hr2_28 : r2.1 ⟨28, by decide⟩ = a.denote r := by rw [hb.2.1 ⟨28, by decide⟩ (by decide), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k hk) b
      have hla := NExpr.log2_denote_le hEnv a hok.1.1
      have hlb := NExpr.log2_denote_le hEnv b hok.1.2
      have hmax : max (Nat.log2 (a.denote r)) (Nat.log2 (b.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      simp only [BExpr.compile, SProg.evalSL, execNonCtrl, DLogInstr.cost, Function.update_self, BExpr.denote, BExpr.size]
      dsimp only [r1, r2] at hr2_28 ha hb ⊢
      rw [hr2_28, hb.1, hbd]
      refine ⟨by by_cases hlt : a.denote r < b.denote r <;> simp [hlt], fun reg hreg => ?_, ?_⟩
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        nlinarith only [hca, hcb, hmax]
  | le a b =>
      simp only [BExpr.ok, Bool.and_eq_true, decide_eq_true_eq] at hok
      have ha := NExpr.evalSL_spec a hok.1.1 28 (by decide) (by decide) hok.2.1 r hEnv
      set r1 := (a.compile 28 (by decide)).evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => ha.2.1 k hk)
      have hb := NExpr.evalSL_spec b hok.1.2 29 (by decide) (by decide) hok.2.2 r1.1 hEnv1
      set r2 := (b.compile 29 (by decide)).evalSL r1.1
      have hr2_28 : r2.1 ⟨28, by decide⟩ = a.denote r := by rw [hb.2.1 ⟨28, by decide⟩ (by decide), ha.1]
      have hbd : b.denote r1.1 = b.denote r := NExpr.denote_congr (fun k hk => ha.2.1 k hk) b
      have hla := NExpr.log2_denote_le hEnv a hok.1.1
      have hlb := NExpr.log2_denote_le hEnv b hok.1.2
      have hmax : max (Nat.log2 (b.denote r)) (Nat.log2 (a.denote r)) ≤ 14 * satW N + 5 + 2 * (a.size + b.size) :=
        max_le (by omega) (by omega)
      have h1l : Nat.log2 1 = 0 := by decide
      have hite : Nat.log2 (if b.denote r < a.denote r then 1 else 0) = 0 := log2_ite_01 _
      simp only [BExpr.compile, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
        DLogInstr.cost, Function.update_self,
        Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩),
        BExpr.denote, BExpr.size]
      dsimp only [r1, r2] at hr2_28 ha hb ⊢
      rw [hr2_28, hb.1, hbd]
      refine ⟨?_, fun reg hreg => ?_, ?_⟩
      · by_cases hle : a.denote r ≤ b.denote r
        · have hnot : ¬(b.denote r < a.denote r) := by omega
          simp [hle, hnot]
        · have hlt : b.denote r < a.denote r := by omega
          simp [hle, hlt]
      · rw [Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          Function.update_of_ne (fun heq => by have := congrArg Fin.val heq; simp at this; omega),
          hb.2.1 reg (by omega), ha.2.1 reg hreg]
      · have hca := ha.2.2; have hcb := hb.2.2
        rw [h1l, hite, max_self]
        nlinarith only [hca, hcb, hmax]
  | bAnd p q ihp ihq =>
      simp only [BExpr.ok, Bool.and_eq_true] at hok
      have hp := ihp hok.1 r hEnv
      set r1 := p.compile.evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => hp.2.1 k hk)
      have hq := ihq hok.2 r1.1 hEnv1
      have hqd : q.denote r1.1 = q.denote r := BExpr.denote_congr (fun k hk => hp.2.1 k hk) q
      simp only [BExpr.compile, SProg.evalSL, BExpr.denote, BExpr.size]
      dsimp only [r1] at hp hq hqd ⊢
      rw [hp.1]
      by_cases hpd : p.denote r = true
      · simp only [hpd, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, Bool.true_and]
        refine ⟨by rw [hq.1, hqd], fun reg hreg => by rw [hq.2.1 reg hreg, hp.2.1 reg hreg], ?_⟩
        have h1l : Nat.log2 1 = 0 := by decide
        have hcp := hp.2.2; have hcq := hq.2.2; nlinarith
      · have hpf : p.denote r = false := Bool.eq_false_iff.mpr hpd
        simp only [hpf, Bool.false_eq_true, ↓reduceIte, ne_eq, not_true_eq_false, Bool.false_and]
        refine ⟨by rw [hp.1, hpf]; rfl, hp.2.1, ?_⟩
        have hcp := hp.2.2; nlinarith
  | bOr p q ihp ihq =>
      simp only [BExpr.ok, Bool.and_eq_true] at hok
      have hp := ihp hok.1 r hEnv
      set r1 := p.compile.evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => hp.2.1 k hk)
      have hq := ihq hok.2 r1.1 hEnv1
      have hqd : q.denote r1.1 = q.denote r := BExpr.denote_congr (fun k hk => hp.2.1 k hk) q
      simp only [BExpr.compile, SProg.evalSL, BExpr.denote, BExpr.size]
      dsimp only [r1] at hp hq hqd ⊢
      rw [hp.1]
      by_cases hpd : p.denote r = true
      · simp only [hpd, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true, Bool.true_or]
        refine ⟨by rw [hp.1, hpd]; rfl, hp.2.1, ?_⟩
        have h1l : Nat.log2 1 = 0 := by decide
        have hcp := hp.2.2; nlinarith
      · have hpf : p.denote r = false := Bool.eq_false_iff.mpr hpd
        simp only [hpf, Bool.false_eq_true, ↓reduceIte, ne_eq, not_true_eq_false, Bool.false_or]
        refine ⟨by rw [hq.1, hqd], fun reg hreg => by rw [hq.2.1 reg hreg, hp.2.1 reg hreg], ?_⟩
        have hcp := hp.2.2; have hcq := hq.2.2; nlinarith
  | bIte c t f ihc iht ihf =>
      simp only [BExpr.ok, Bool.and_eq_true] at hok
      have hc := ihc hok.1.1 r hEnv
      set r1 := c.compile.evalSL r
      have hEnv1 : WireEnvOK N h g r1.1 := hEnv.congr (fun k hk => hc.2.1 k hk)
      have ht := iht hok.1.2 r1.1 hEnv1
      have hf := ihf hok.2 r1.1 hEnv1
      have htd : t.denote r1.1 = t.denote r := BExpr.denote_congr (fun k hk => hc.2.1 k hk) t
      have hfd : f.denote r1.1 = f.denote r := BExpr.denote_congr (fun k hk => hc.2.1 k hk) f
      simp only [BExpr.compile, SProg.evalSL, BExpr.denote, BExpr.size]
      dsimp only [r1] at hc ht hf htd hfd ⊢
      rw [hc.1]
      by_cases hcd : c.denote r = true
      · simp only [hcd, ↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true]
        refine ⟨by rw [ht.1, htd], fun reg hreg => by rw [ht.2.1 reg hreg, hc.2.1 reg hreg], ?_⟩
        have h1l : Nat.log2 1 = 0 := by decide
        have hcc := hc.2.2; have hct := ht.2.2
        have hle : t.size ≤ max t.size f.size := le_max_left _ _
        nlinarith
      · have hcf' : c.denote r = false := Bool.eq_false_iff.mpr hcd
        simp only [hcf', Bool.false_eq_true, ↓reduceIte, ne_eq, not_true_eq_false]
        refine ⟨by rw [hf.1, hfd], fun reg hreg => by rw [hf.2.1 reg hreg, hc.2.1 reg hreg], ?_⟩
        have hcc := hc.2.2; have hcf := hf.2.2
        have hle : f.size ≤ max t.size f.size := le_max_right _ _
        nlinarith

/-! #### `wireInitProg`: Populate `WireEnvOK` in `O(W)` Bit-Ops -/

private theorem gatePay_eq_and (W x : ℕ) : gatePay W x = x &&& ((1 <<< satPayBits W) - 1) := by
  unfold gatePay
  rw [and_pow_two_sub_one]

private theorem getField_eq_and (W pay idx : ℕ) :
    getField W pay idx = (pay >>> (idx * W)) &&& ((1 <<< W) - 1) := by
  unfold getField
  rw [and_pow_two_sub_one]

/-- Stage 1a: computes `maskW` (reg 5), `hTag` (reg 6), `gTag` (reg 8), leaving `1` in reg 28. -/
private def wireInit1a : SProg 48 :=
  SProg.instrs [
    .loadConst ⟨28, by decide⟩ 1,
    .shl ⟨5, by decide⟩ ⟨28, by decide⟩ ⟨3, by decide⟩,
    .dec ⟨5, by decide⟩,
    .shr ⟨6, by decide⟩ ⟨1, by decide⟩ ⟨4, by decide⟩,
    .shr ⟨8, by decide⟩ ⟨2, by decide⟩ ⟨4, by decide⟩
  ]

/-- Stage 1b: computes `hPay` (reg 7) and `gPay` (reg 9) from `r28 = 1`. -/
private def wireInit1b : SProg 48 :=
  SProg.instrs [
    .shl ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨4, by decide⟩,
    .dec ⟨28, by decide⟩,
    .bitAnd ⟨7, by decide⟩ ⟨1, by decide⟩ ⟨28, by decide⟩,
    .bitAnd ⟨9, by decide⟩ ⟨2, by decide⟩ ⟨28, by decide⟩
  ]

/-- Stage 1 of `wireInitProg`: computes `W, 14*W, maskW, hTag, hPay, gTag, gPay` (regs 3..9). -/
private def wireInit1 : SProg 48 :=
  .seq (progComputeWP14 ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨28, by decide⟩)
    (.seq wireInit1a wireInit1b)

/-- Unpack 6 `W`-bit fields and the `>>> (4*W)` carry word from `rSrc` using `r28` as cursor. -/
private def unpack6Car (rSrc r0 r1 r2 r3 r4 r5 rCar : Fin 48) : SProg 48 :=
  .seq (.instr (.copy ⟨28, by decide⟩ rSrc))
  (.seq (extractStep ⟨28, by decide⟩ r0 ⟨5, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨28, by decide⟩ r1 ⟨5, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨28, by decide⟩ r2 ⟨5, by decide⟩ ⟨3, by decide⟩)
  (.seq (extractStep ⟨28, by decide⟩ r3 ⟨5, by decide⟩ ⟨3, by decide⟩)
  (.seq (.instr (.copy rCar ⟨28, by decide⟩))
  (.seq (extractStep ⟨28, by decide⟩ r4 ⟨5, by decide⟩ ⟨3, by decide⟩)
    (.instr (.bitAnd r5 ⟨28, by decide⟩ ⟨5, by decide⟩))))))))

/-- Stage 2 of `wireInitProg`: unpacks `h0..h5` (regs 10..15) and `hCar` (reg 26). -/
private def wireInit2 : SProg 48 :=
  unpack6Car ⟨7, by decide⟩ ⟨10, by decide⟩ ⟨11, by decide⟩ ⟨12, by decide⟩
    ⟨13, by decide⟩ ⟨14, by decide⟩ ⟨15, by decide⟩ ⟨26, by decide⟩

/-- Stage 3 of `wireInitProg`: unpacks `g0..g5` (regs 16..21) and `gCar` (reg 27). -/
private def wireInit3 : SProg 48 :=
  unpack6Car ⟨9, by decide⟩ ⟨16, by decide⟩ ⟨17, by decide⟩ ⟨18, by decide⟩
    ⟨19, by decide⟩ ⟨20, by decide⟩ ⟨21, by decide⟩ ⟨27, by decide⟩

/-- Stage 4 of `wireInitProg`: computes `B, shB, shM, maskL` (regs 22..25). -/
private def wireInit4a : SProg 48 :=
  SProg.instrs [
    .log2 ⟨28, by decide⟩ ⟨3, by decide⟩,
    .inc ⟨28, by decide⟩,
    .loadConst ⟨29, by decide⟩ 1,
    .shl ⟨25, by decide⟩ ⟨29, by decide⟩ ⟨28, by decide⟩,
    .dec ⟨25, by decide⟩
  ]

private def wireInit4b : SProg 48 :=
  SProg.instrs [
    .log2 ⟨24, by decide⟩ ⟨28, by decide⟩,
    .inc ⟨24, by decide⟩,
    .inc ⟨28, by decide⟩,
    .inc ⟨28, by decide⟩,
    .shr1 ⟨23, by decide⟩ ⟨28, by decide⟩,
    .shl ⟨22, by decide⟩ ⟨29, by decide⟩ ⟨23, by decide⟩
  ]

private def wireInit4 : SProg 48 := .seq wireInit4a wireInit4b

private def wireInitProg : SProg 48 :=
  .seq wireInit1 (.seq wireInit2 (.seq wireInit3 wireInit4))

private theorem wireInitProg_isSL : wireInitProg.isSL = true := by decide

private theorem wireInit1_eval (N : ℕ) (h g : Fin (satCircuit N).size) :
    let r := (wireInit1.evalSL (initRegs 48 N h.val g.val)).1
    let c := (wireInit1.evalSL (initRegs 48 N h.val g.val)).2
    let W := satW N
    r ⟨0, by decide⟩ = N ∧ r ⟨1, by decide⟩ = h.val ∧ r ⟨2, by decide⟩ = g.val ∧
    r ⟨3, by decide⟩ = W ∧ r ⟨4, by decide⟩ = satPayBits W ∧
    r ⟨5, by decide⟩ = (1 <<< W) - 1 ∧
    r ⟨6, by decide⟩ = gateTag W h.val ∧ r ⟨7, by decide⟩ = gatePay W h.val ∧
    r ⟨8, by decide⟩ = gateTag W g.val ∧ r ⟨9, by decide⟩ = gatePay W g.val ∧
    c ≤ 600 * (Nat.clog 2 (N + 2) + 1) := by
  let r0 := initRegs 48 N h.val g.val
  have hp := progComputeWP14_eval (r0 := ⟨0, by decide⟩) (rW := ⟨3, by decide⟩)
    (rP14 := ⟨4, by decide⟩) (rTmp := ⟨28, by decide⟩)
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) r0
  set ra := (progComputeWP14 (R := 48) ⟨0, by decide⟩ ⟨3, by decide⟩ ⟨4, by decide⟩ ⟨28, by decide⟩).evalSL r0
  have ha0 : ra.1 ⟨0, by decide⟩ = N := hp.2.2.1 ⟨0, by decide⟩ (by decide) (by decide) (by decide)
  have ha1 : ra.1 ⟨1, by decide⟩ = h.val := hp.2.2.1 ⟨1, by decide⟩ (by decide) (by decide) (by decide)
  have ha2 : ra.1 ⟨2, by decide⟩ = g.val := hp.2.2.1 ⟨2, by decide⟩ (by decide) (by decide) (by decide)
  have ha3 : ra.1 ⟨3, by decide⟩ = satW N := hp.1
  have ha4 : ra.1 ⟨4, by decide⟩ = satPayBits (satW N) := hp.2.1
  have hca : ra.2 ≤ 30 * (Nat.clog 2 (N + 2) + 1) := hp.2.2.2
  have hW_le := satW_le_three_L N
  have hlh := log2_gate_le h
  have hlg := log2_gate_le g
  have h1l : Nat.log2 1 = 0 := by decide
  have hlShlW : Nat.log2 (1 <<< satW N) = satW N := log2_one_shl (satW N)
  have hlShl14 : Nat.log2 (1 <<< satPayBits (satW N)) = satPayBits (satW N) := log2_one_shl _
  have hlMask14 : Nat.log2 ((1 <<< satPayBits (satW N)) - 1) ≤ satPayBits (satW N) :=
    log2_le_of_lt_pow (by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one)
  set rb := wireInit1a.evalSL ra.1
  have hrb : rb.1 ⟨0, by decide⟩ = N ∧ rb.1 ⟨1, by decide⟩ = h.val ∧ rb.1 ⟨2, by decide⟩ = g.val ∧
      rb.1 ⟨3, by decide⟩ = satW N ∧ rb.1 ⟨4, by decide⟩ = satPayBits (satW N) ∧
      rb.1 ⟨5, by decide⟩ = (1 <<< satW N) - 1 ∧
      rb.1 ⟨6, by decide⟩ = gateTag (satW N) h.val ∧
      rb.1 ⟨8, by decide⟩ = gateTag (satW N) g.val ∧
      rb.1 ⟨28, by decide⟩ = 1 ∧ rb.2 ≤ 65 * satW N + 30 := by
    simp only [rb, wireInit1a, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨5, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨6, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨8, by decide⟩),
      ha0, ha1, ha2, ha3, ha4]
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, rfl, rfl, trivial, by unfold satPayBits at *; omega⟩
  set rc := wireInit1b.evalSL rb.1
  have hrc : rc.1 ⟨0, by decide⟩ = N ∧ rc.1 ⟨1, by decide⟩ = h.val ∧ rc.1 ⟨2, by decide⟩ = g.val ∧
      rc.1 ⟨3, by decide⟩ = satW N ∧ rc.1 ⟨4, by decide⟩ = satPayBits (satW N) ∧
      rc.1 ⟨5, by decide⟩ = (1 <<< satW N) - 1 ∧
      rc.1 ⟨6, by decide⟩ = gateTag (satW N) h.val ∧ rc.1 ⟨7, by decide⟩ = gatePay (satW N) h.val ∧
      rc.1 ⟨8, by decide⟩ = gateTag (satW N) g.val ∧ rc.1 ⟨9, by decide⟩ = gatePay (satW N) g.val ∧
      rc.2 ≤ 65 * satW N + 30 := by
    simp only [rc, wireInit1b, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨1, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨2, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨4, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨5, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨6, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨7, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨7, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨9, by decide⟩),
      hrb.1, hrb.2.1, hrb.2.2.1, hrb.2.2.2.1, hrb.2.2.2.2.1, hrb.2.2.2.2.2.1,
      hrb.2.2.2.2.2.2.1, hrb.2.2.2.2.2.2.2.1, hrb.2.2.2.2.2.2.2.2.1]
    exact ⟨trivial, trivial, trivial, trivial, trivial, trivial, trivial, (gatePay_eq_and _ _).symm, trivial, (gatePay_eq_and _ _).symm,
      by unfold satPayBits at *; omega⟩
  have hrb_c := hrb.2.2.2.2.2.2.2.2.2
  have hrc_c := hrc.2.2.2.2.2.2.2.2.2.2
  have htot : ra.2 + (rb.2 + rc.2) ≤ 600 * (Nat.clog 2 (N + 2) + 1) := by omega
  have hw1_unfold : wireInit1.evalSL r0 = (rc.1, ra.2 + (rb.2 + rc.2)) := by
    simp only [wireInit1, evalSL_seq, ra, rb, rc]
  dsimp only
  rw [show wireInit1.evalSL (initRegs 48 N h.val g.val) = (rc.1, ra.2 + (rb.2 + rc.2)) from hw1_unfold]
  exact ⟨hrc.1, hrc.2.1, hrc.2.2.1, hrc.2.2.2.1, hrc.2.2.2.2.1, hrc.2.2.2.2.2.1, hrc.2.2.2.2.2.2.1,
    hrc.2.2.2.2.2.2.2.1, hrc.2.2.2.2.2.2.2.2.1, hrc.2.2.2.2.2.2.2.2.2.1, htot⟩

set_option maxHeartbeats 600000 in
private theorem unpack6Car_eval {rSrc r0 r1 r2 r3 r4 r5 rCar : Fin 48}
    (h0 : r0.val ≠ 3 ∧ r0.val ≠ 5 ∧ r0.val ≠ 28)
    (h1 : r1.val ≠ 3 ∧ r1.val ≠ 5 ∧ r1.val ≠ 28 ∧ r1 ≠ r0)
    (h2 : r2.val ≠ 3 ∧ r2.val ≠ 5 ∧ r2.val ≠ 28 ∧ r2 ≠ r0 ∧ r2 ≠ r1)
    (h3 : r3.val ≠ 3 ∧ r3.val ≠ 5 ∧ r3.val ≠ 28 ∧ r3 ≠ r0 ∧ r3 ≠ r1 ∧ r3 ≠ r2)
    (hC : rCar.val ≠ 3 ∧ rCar.val ≠ 5 ∧ rCar.val ≠ 28 ∧ rCar ≠ r0 ∧ rCar ≠ r1 ∧ rCar ≠ r2 ∧ rCar ≠ r3)
    (h4 : r4.val ≠ 3 ∧ r4.val ≠ 5 ∧ r4.val ≠ 28 ∧ r4 ≠ r0 ∧ r4 ≠ r1 ∧ r4 ≠ r2 ∧ r4 ≠ r3 ∧ r4 ≠ rCar)
    (h5 : r5.val ≠ 3 ∧ r5.val ≠ 5 ∧ r5.val ≠ 28 ∧ r5 ≠ r0 ∧ r5 ≠ r1 ∧ r5 ≠ r2 ∧ r5 ≠ r3 ∧ r5 ≠ rCar ∧ r5 ≠ r4)
    (W pay : ℕ) (hpay : pay < 2 ^ satPayBits W) (r : Fin 48 → ℕ)
    (hW : r ⟨3, by decide⟩ = W)
    (hMask : r ⟨5, by decide⟩ = (1 <<< W) - 1)
    (hSrc : r rSrc = pay) :
    let res := (unpack6Car rSrc r0 r1 r2 r3 r4 r5 rCar).evalSL r
    res.1 r0 = getField W pay 0 ∧
    res.1 r1 = getField W pay 1 ∧
    res.1 r2 = getField W pay 2 ∧
    res.1 r3 = getField W pay 3 ∧
    res.1 r4 = getField W pay 4 ∧
    res.1 r5 = getField W pay 5 ∧
    res.1 rCar = pay >>> (4 * W) ∧
    (∀ k : Fin 48, k ≠ ⟨28, by decide⟩ → k ≠ r0 → k ≠ r1 → k ≠ r2 → k ≠ r3 → k ≠ r4 → k ≠ r5 → k ≠ rCar → res.1 k = r k) ∧
    res.2 ≤ 220 * W + 100 := by
  have finNe : ∀ {a b : Fin 48}, a.val ≠ b.val → a ≠ b := fun h heq => h (congrArg Fin.val heq)
  have hlhp : Nat.log2 pay ≤ 14 * W := log2_le_of_lt_pow hpay
  have hlMask : Nat.log2 ((1 <<< W) - 1) ≤ W :=
    log2_le_of_lt_pow (by rw [Nat.shiftLeft_eq, one_mul]; exact Nat.sub_lt (Nat.two_pow_pos _) Nat.zero_lt_one)
  have hl1 := (log2_shr_le pay W).trans hlhp
  have hl2 := (log2_shr_le (pay >>> W) W).trans hl1
  have hl3 := (log2_shr_le ((pay >>> W) >>> W) W).trans hl2
  have hl4 := (log2_shr_le (((pay >>> W) >>> W) >>> W) W).trans hl3
  have hl5 := (log2_shr_le ((((pay >>> W) >>> W) >>> W) >>> W) W).trans hl4
  have hsh2 : (pay >>> W) >>> W = pay >>> (2 * W) := by
    rw [show pay >>> W = pay >>> (1 * W) by rw [one_mul], shr_iter_eq]
  have hsh3 : ((pay >>> W) >>> W) >>> W = pay >>> (3 * W) := by rw [hsh2, shr_iter_eq]
  have hsh4 : (((pay >>> W) >>> W) >>> W) >>> W = pay >>> (4 * W) := by rw [hsh3, shr_iter_eq]
  have hsh5 : ((((pay >>> W) >>> W) >>> W) >>> W) >>> W = pay >>> (5 * W) := by rw [hsh4, shr_iter_eq]
  set q0 := Function.update r ⟨28, by decide⟩ (r rSrc)
  have hq0_3 : q0 ⟨3, by decide⟩ = W := by dsimp only [q0]; rw [Function.update_of_ne (by decide), hW]
  have hq0_5 : q0 ⟨5, by decide⟩ = (1 <<< W) - 1 := by dsimp only [q0]; rw [Function.update_of_ne (by decide), hMask]
  have hq0_28 : q0 ⟨28, by decide⟩ = pay := by dsimp only [q0]; rw [Function.update_self, hSrc]
  have he0 := extractStep_eval (rCur := ⟨28, by decide⟩) (rDst := r0) (rMask := ⟨5, by decide⟩) (rW := ⟨3, by decide⟩)
    (finNe h0.2.2.symm) (finNe h0.2.1) (finNe h0.1) q0
  set q1 := (extractStep ⟨28, by decide⟩ r0 ⟨5, by decide⟩ ⟨3, by decide⟩).evalSL q0
  have hq1_3 : q1.1 ⟨3, by decide⟩ = W := (he0.2.2.1 _ (by decide) (finNe h0.1.symm)).trans hq0_3
  have hq1_5 : q1.1 ⟨5, by decide⟩ = (1 <<< W) - 1 := (he0.2.2.1 _ (by decide) (finNe h0.2.1.symm)).trans hq0_5
  have hq1_0 : q1.1 r0 = getField W pay 0 := by rw [he0.1, hq0_28, hq0_5]; simpa using (getField_eq_and W pay 0).symm
  have hq1_28 : q1.1 ⟨28, by decide⟩ = pay >>> W := by rw [he0.2.1, hq0_28, hq0_3]
  have he1 := extractStep_eval (rCur := ⟨28, by decide⟩) (rDst := r1) (rMask := ⟨5, by decide⟩) (rW := ⟨3, by decide⟩)
    (finNe h1.2.2.1.symm) (finNe h1.2.1) (finNe h1.1) q1.1
  set q2 := (extractStep ⟨28, by decide⟩ r1 ⟨5, by decide⟩ ⟨3, by decide⟩).evalSL q1.1
  have hq2_3 : q2.1 ⟨3, by decide⟩ = W := (he1.2.2.1 _ (by decide) (finNe h1.1.symm)).trans hq1_3
  have hq2_5 : q2.1 ⟨5, by decide⟩ = (1 <<< W) - 1 := (he1.2.2.1 _ (by decide) (finNe h1.2.1.symm)).trans hq1_5
  have hq2_0 : q2.1 r0 = getField W pay 0 := (he1.2.2.1 _ (finNe h0.2.2) h1.2.2.2.symm).trans hq1_0
  have hq2_1 : q2.1 r1 = getField W pay 1 := by rw [he1.1, hq1_28, hq1_5]; simpa [one_mul] using (getField_eq_and W pay 1).symm
  have hq2_28 : q2.1 ⟨28, by decide⟩ = (pay >>> W) >>> W := by rw [he1.2.1, hq1_28, hq1_3]
  have he2 := extractStep_eval (rCur := ⟨28, by decide⟩) (rDst := r2) (rMask := ⟨5, by decide⟩) (rW := ⟨3, by decide⟩)
    (finNe h2.2.2.1.symm) (finNe h2.2.1) (finNe h2.1) q2.1
  set q3 := (extractStep ⟨28, by decide⟩ r2 ⟨5, by decide⟩ ⟨3, by decide⟩).evalSL q2.1
  have hq3_3 : q3.1 ⟨3, by decide⟩ = W := (he2.2.2.1 _ (by decide) (finNe h2.1.symm)).trans hq2_3
  have hq3_5 : q3.1 ⟨5, by decide⟩ = (1 <<< W) - 1 := (he2.2.2.1 _ (by decide) (finNe h2.2.1.symm)).trans hq2_5
  have hq3_0 : q3.1 r0 = getField W pay 0 := (he2.2.2.1 _ (finNe h0.2.2) h2.2.2.2.1.symm).trans hq2_0
  have hq3_1 : q3.1 r1 = getField W pay 1 := (he2.2.2.1 _ (finNe h1.2.2.1) h2.2.2.2.2.symm).trans hq2_1
  have hq3_2 : q3.1 r2 = getField W pay 2 := by rw [he2.1, hq2_28, hq2_5, hsh2]; exact (getField_eq_and W pay 2).symm
  have hq3_28 : q3.1 ⟨28, by decide⟩ = ((pay >>> W) >>> W) >>> W := by rw [he2.2.1, hq2_28, hq2_3]
  have he3 := extractStep_eval (rCur := ⟨28, by decide⟩) (rDst := r3) (rMask := ⟨5, by decide⟩) (rW := ⟨3, by decide⟩)
    (finNe h3.2.2.1.symm) (finNe h3.2.1) (finNe h3.1) q3.1
  set q4 := (extractStep ⟨28, by decide⟩ r3 ⟨5, by decide⟩ ⟨3, by decide⟩).evalSL q3.1
  have hq4_3 : q4.1 ⟨3, by decide⟩ = W := (he3.2.2.1 _ (by decide) (finNe h3.1.symm)).trans hq3_3
  have hq4_5 : q4.1 ⟨5, by decide⟩ = (1 <<< W) - 1 := (he3.2.2.1 _ (by decide) (finNe h3.2.1.symm)).trans hq3_5
  have hq4_0 : q4.1 r0 = getField W pay 0 := (he3.2.2.1 _ (finNe h0.2.2) h3.2.2.2.1.symm).trans hq3_0
  have hq4_1 : q4.1 r1 = getField W pay 1 := (he3.2.2.1 _ (finNe h1.2.2.1) h3.2.2.2.2.1.symm).trans hq3_1
  have hq4_2 : q4.1 r2 = getField W pay 2 := (he3.2.2.1 _ (finNe h2.2.2.1) h3.2.2.2.2.2.symm).trans hq3_2
  have hq4_3r : q4.1 r3 = getField W pay 3 := by rw [he3.1, hq3_28, hq3_5, hsh3]; exact (getField_eq_and W pay 3).symm
  have hq4_28 : q4.1 ⟨28, by decide⟩ = (((pay >>> W) >>> W) >>> W) >>> W := by rw [he3.2.1, hq3_28, hq3_3]
  set q4c := Function.update q4.1 rCar (q4.1 ⟨28, by decide⟩)
  have hq4c_3 : q4c ⟨3, by decide⟩ = W := by dsimp only [q4c]; rw [Function.update_of_ne (finNe (a := ⟨3, by decide⟩) hC.1.symm), hq4_3]
  have hq4c_5 : q4c ⟨5, by decide⟩ = (1 <<< W) - 1 := by dsimp only [q4c]; rw [Function.update_of_ne (finNe (a := ⟨5, by decide⟩) hC.2.1.symm), hq4_5]
  have hq4c_28 : q4c ⟨28, by decide⟩ = (((pay >>> W) >>> W) >>> W) >>> W := by dsimp only [q4c]; rw [Function.update_of_ne (finNe (a := ⟨28, by decide⟩) hC.2.2.1.symm), hq4_28]
  have he4 := extractStep_eval (rCur := ⟨28, by decide⟩) (rDst := r4) (rMask := ⟨5, by decide⟩) (rW := ⟨3, by decide⟩)
    (finNe h4.2.2.1.symm) (finNe h4.2.1) (finNe h4.1) q4c
  set q5 := (extractStep ⟨28, by decide⟩ r4 ⟨5, by decide⟩ ⟨3, by decide⟩).evalSL q4c
  have hq5_5 : q5.1 ⟨5, by decide⟩ = (1 <<< W) - 1 := (he4.2.2.1 _ (by decide) (finNe h4.2.1.symm)).trans hq4c_5
  have hq5_28 : q5.1 ⟨28, by decide⟩ = ((((pay >>> W) >>> W) >>> W) >>> W) >>> W := by rw [he4.2.1, hq4c_28, hq4c_3]
  have hc0 := he0.2.2.2; rw [hq0_28, hq0_5, hq0_3] at hc0
  have hc1 := he1.2.2.2; rw [hq1_28, hq1_5, hq1_3] at hc1
  have hc2 := he2.2.2.2; rw [hq2_28, hq2_5, hq2_3] at hc2
  have hc3 := he3.2.2.2; rw [hq3_28, hq3_5, hq3_3] at hc3
  have hc4 := he4.2.2.2; rw [hq4c_28, hq4c_5, hq4c_3] at hc4
  simp only [unpack6Car, SProg.evalSL, execNonCtrl, DLogInstr.cost]
  change Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r0 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r1 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r2 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r3 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r4 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) r5 = _ ∧
    Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) rCar = _ ∧
    (∀ k : Fin 48, k ≠ ⟨28, by decide⟩ → k ≠ r0 → k ≠ r1 → k ≠ r2 → k ≠ r3 → k ≠ r4 → k ≠ r5 → k ≠ rCar →
      Function.update q5.1 r5 (q5.1 ⟨28, by decide⟩ &&& q5.1 ⟨5, by decide⟩) k = r k) ∧
    (Nat.log2 (r rSrc) + 1) + (q1.2 + (q2.2 + (q3.2 + (q4.2 + ((Nat.log2 (q4.1 ⟨28, by decide⟩) + 1) +
      (q5.2 + (max (Nat.log2 (q5.1 ⟨28, by decide⟩)) (Nat.log2 (q5.1 ⟨5, by decide⟩)) + 1))))))) ≤ _
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [Function.update_of_ne h5.2.2.2.1.symm, he4.2.2.1 _ (finNe h0.2.2) h4.2.2.2.1.symm]
    dsimp only [q4c]; rw [Function.update_of_ne hC.2.2.2.1.symm, hq4_0]
  · rw [Function.update_of_ne h5.2.2.2.2.1.symm, he4.2.2.1 _ (finNe h1.2.2.1) h4.2.2.2.2.1.symm]
    dsimp only [q4c]; rw [Function.update_of_ne hC.2.2.2.2.1.symm, hq4_1]
  · rw [Function.update_of_ne h5.2.2.2.2.2.1.symm, he4.2.2.1 _ (finNe h2.2.2.1) h4.2.2.2.2.2.1.symm]
    dsimp only [q4c]; rw [Function.update_of_ne hC.2.2.2.2.2.1.symm, hq4_2]
  · rw [Function.update_of_ne h5.2.2.2.2.2.2.1.symm, he4.2.2.1 _ (finNe h3.2.2.1) h4.2.2.2.2.2.2.1.symm]
    dsimp only [q4c]; rw [Function.update_of_ne hC.2.2.2.2.2.2.symm, hq4_3r]
  · rw [Function.update_of_ne h5.2.2.2.2.2.2.2.2.symm, he4.1, hq4c_28, hq4c_5, hsh4]; exact (getField_eq_and W pay 4).symm
  · rw [Function.update_self, hq5_28, hq5_5, hsh5]; exact (getField_eq_and W pay 5).symm
  · rw [Function.update_of_ne h5.2.2.2.2.2.2.2.1.symm, he4.2.2.1 _ (finNe hC.2.2.1) h4.2.2.2.2.2.2.2.symm]
    dsimp only [q4c]; rw [Function.update_self, hq4_28, hsh4]
  · intro k hk28 hk0 hk1 hk2 hk3 hk4 hk5 hkC
    rw [Function.update_of_ne hk5, he4.2.2.1 k hk28 hk4]
    dsimp only [q4c]
    rw [Function.update_of_ne hkC, he3.2.2.1 k hk28 hk3, he2.2.2.1 k hk28 hk2,
      he1.2.2.1 k hk28 hk1, he0.2.2.1 k hk28 hk0]
    dsimp only [q0]
    rw [Function.update_of_ne hk28]
  · rw [hSrc, hq4_28, hq5_28, hq5_5]
    have hmaskA : (1 <<< W - 1).log2 ≤ 14 * W := hlMask.trans (by omega)
    have hq1c : q1.2 ≤ 2 * (14 * W) + W + 2 := extractStep_cost_le hc0 hlhp hmaskA
    have hq2c : q2.2 ≤ 2 * (14 * W) + W + 2 := extractStep_cost_le hc1 hl1 hmaskA
    have hq3c : q3.2 ≤ 2 * (14 * W) + W + 2 := extractStep_cost_le hc2 hl2 hmaskA
    have hq4c_c : q4.2 ≤ 2 * (14 * W) + W + 2 := extractStep_cost_le hc3 hl3 hmaskA
    have hq5c : q5.2 ≤ 2 * (14 * W) + W + 2 := extractStep_cost_le hc4 hl4 hmaskA
    have hlast : max (pay >>> W >>> W >>> W >>> W >>> W).log2 (1 <<< W - 1).log2 + 1 ≤ 14 * W + 1 :=
      Nat.add_le_add_right (Nat.max_le.mpr ⟨hl5, hmaskA⟩) 1
    exact (Nat.add_le_add (Nat.add_le_add_right hlhp 1)
      (Nat.add_le_add hq1c (Nat.add_le_add hq2c (Nat.add_le_add hq3c
        (Nat.add_le_add hq4c_c (Nat.add_le_add (Nat.add_le_add_right hl4 1)
          (Nat.add_le_add hq5c hlast))))))).trans (by omega)

private theorem wireInit2_eval (N : ℕ) (h : Fin (satCircuit N).size) (r : Fin 48 → ℕ)
    (hW : r ⟨3, by decide⟩ = satW N)
    (hMask : r ⟨5, by decide⟩ = (1 <<< satW N) - 1)
    (hPay : r ⟨7, by decide⟩ = gatePay (satW N) h.val) :
    let res := wireInit2.evalSL r
    let W := satW N
    let hp := gatePay W h.val
    res.1 ⟨10, by decide⟩ = getField W hp 0 ∧
    res.1 ⟨11, by decide⟩ = getField W hp 1 ∧
    res.1 ⟨12, by decide⟩ = getField W hp 2 ∧
    res.1 ⟨13, by decide⟩ = getField W hp 3 ∧
    res.1 ⟨14, by decide⟩ = getField W hp 4 ∧
    res.1 ⟨15, by decide⟩ = getField W hp 5 ∧
    res.1 ⟨26, by decide⟩ = hp >>> (4 * W) ∧
    (∀ k : Fin 48, k.val < 10 ∨ (16 ≤ k.val ∧ k.val < 26) ∨ k.val = 27 → res.1 k = r k) ∧
    res.2 ≤ 220 * W + 100 := by
  have hu := unpack6Car_eval (rSrc := ⟨7, by decide⟩) (r0 := ⟨10, by decide⟩) (r1 := ⟨11, by decide⟩)
    (r2 := ⟨12, by decide⟩) (r3 := ⟨13, by decide⟩) (r4 := ⟨14, by decide⟩) (r5 := ⟨15, by decide⟩)
    (rCar := ⟨26, by decide⟩) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (satW N) (gatePay (satW N) h.val) (gatePay_lt _ _) r hW hMask hPay
  refine ⟨hu.1, hu.2.1, hu.2.2.1, hu.2.2.2.1, hu.2.2.2.2.1, hu.2.2.2.2.2.1, hu.2.2.2.2.2.2.1,
    fun k hk => hu.2.2.2.2.2.2.2.1 k
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega),
    hu.2.2.2.2.2.2.2.2⟩

private theorem wireInit3_eval (N : ℕ) (g : Fin (satCircuit N).size) (r : Fin 48 → ℕ)
    (hW : r ⟨3, by decide⟩ = satW N)
    (hMask : r ⟨5, by decide⟩ = (1 <<< satW N) - 1)
    (gPay : r ⟨9, by decide⟩ = gatePay (satW N) g.val) :
    let res := wireInit3.evalSL r
    let W := satW N
    let gp := gatePay W g.val
    res.1 ⟨16, by decide⟩ = getField W gp 0 ∧
    res.1 ⟨17, by decide⟩ = getField W gp 1 ∧
    res.1 ⟨18, by decide⟩ = getField W gp 2 ∧
    res.1 ⟨19, by decide⟩ = getField W gp 3 ∧
    res.1 ⟨20, by decide⟩ = getField W gp 4 ∧
    res.1 ⟨21, by decide⟩ = getField W gp 5 ∧
    res.1 ⟨27, by decide⟩ = gp >>> (4 * W) ∧
    (∀ k : Fin 48, k.val < 16 ∨ (22 ≤ k.val ∧ k.val ≤ 26) → res.1 k = r k) ∧
    res.2 ≤ 220 * W + 100 := by
  have hu := unpack6Car_eval (rSrc := ⟨9, by decide⟩) (r0 := ⟨16, by decide⟩) (r1 := ⟨17, by decide⟩)
    (r2 := ⟨18, by decide⟩) (r3 := ⟨19, by decide⟩) (r4 := ⟨20, by decide⟩) (r5 := ⟨21, by decide⟩)
    (rCar := ⟨27, by decide⟩) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
    (satW N) (gatePay (satW N) g.val) (gatePay_lt _ _) r hW hMask gPay
  refine ⟨hu.1, hu.2.1, hu.2.2.1, hu.2.2.2.1, hu.2.2.2.2.1, hu.2.2.2.2.2.1, hu.2.2.2.2.2.2.1,
    fun k hk => hu.2.2.2.2.2.2.2.1 k
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
      (by intro heq; have := congrArg Fin.val heq; simp at this; omega),
    hu.2.2.2.2.2.2.2.2⟩

private theorem wireInit4_eval (N : ℕ) (r : Fin 48 → ℕ)
    (hW : r ⟨3, by decide⟩ = satW N) :
    let res := wireInit4.evalSL r
    let W := satW N
    res.1 ⟨22, by decide⟩ = satB W ∧
    res.1 ⟨23, by decide⟩ = satShB W ∧
    res.1 ⟨24, by decide⟩ = satShM W ∧
    res.1 ⟨25, by decide⟩ = (1 <<< satL W) - 1 ∧
    (∀ k : Fin 48, k.val < 22 ∨ k.val = 26 ∨ k.val = 27 → res.1 k = r k) ∧
    res.2 ≤ 20 * W + 50 := by
  set W := satW N
  have hW5 := satW_ge_five N
  have hLle := satL_le_W hW5
  have hShBle := satShB_le_W hW5
  have hlW : Nat.log2 W ≤ W := log2_le_of_lt_pow (satW_lt_two_pow W)
  have h1l : Nat.log2 1 = 0 := by decide
  have hlL : Nat.log2 (satL W) ≤ W := (log2_le_of_le hLle).trans hlW
  have hlL1 : Nat.log2 (satL W + 1) ≤ W + 2 := by have := log2_add_le (satL W) 1; omega
  have hlL2 : Nat.log2 (satL W + 1 + 1) ≤ W + 4 := by have := log2_add_le (satL W + 1) 1; omega
  have hlShlL : Nat.log2 (1 <<< satL W) = satL W := log2_one_shl (satL W)
  have hlLogW : Nat.log2 (Nat.log2 W) ≤ W := (log2_le_of_le hlW).trans hlW
  have hlLogL : Nat.log2 (Nat.log2 (satL W)) ≤ W := (log2_le_of_le hlL).trans hlW
  set ra := wireInit4a.evalSL r
  have hra : ra.1 ⟨25, by decide⟩ = (1 <<< satL W) - 1 ∧
      ra.1 ⟨28, by decide⟩ = satL W ∧ ra.1 ⟨29, by decide⟩ = 1 ∧
      (∀ k : Fin 48, k.val < 25 ∨ k.val = 26 ∨ k.val = 27 → ra.1 k = r k) ∧
      ra.2 ≤ 6 * W + 20 := by
    simp only [ra, wireInit4a, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩),
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨25, by decide⟩),
      Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨25, by decide⟩), hW]
    refine ⟨rfl, rfl, trivial, fun k hk => ?_, ?_⟩
    · repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]
    · unfold satL at hlShlL hLle; omega
  set rb := wireInit4b.evalSL ra.1
  have hrb : rb.1 ⟨22, by decide⟩ = satB W ∧ rb.1 ⟨23, by decide⟩ = satShB W ∧
      rb.1 ⟨24, by decide⟩ = satShM W ∧ rb.1 ⟨25, by decide⟩ = (1 <<< satL W) - 1 ∧
      (∀ k : Fin 48, k.val < 22 ∨ k.val = 26 ∨ k.val = 27 → rb.1 k = r k) ∧
      rb.2 ≤ 12 * W + 30 := by
    simp only [rb, wireInit4b, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨24, by decide⟩),
      Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨24, by decide⟩),
      Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨23, by decide⟩),
      Function.update_of_ne (by decide : (⟨23, by decide⟩ : Fin 48) ≠ ⟨22, by decide⟩),
      Function.update_of_ne (by decide : (⟨24, by decide⟩ : Fin 48) ≠ ⟨22, by decide⟩),
      Function.update_of_ne (by decide : (⟨24, by decide⟩ : Fin 48) ≠ ⟨23, by decide⟩),
      Function.update_of_ne (by decide : (⟨24, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      Function.update_of_ne (by decide : (⟨25, by decide⟩ : Fin 48) ≠ ⟨22, by decide⟩),
      Function.update_of_ne (by decide : (⟨25, by decide⟩ : Fin 48) ≠ ⟨23, by decide⟩),
      Function.update_of_ne (by decide : (⟨25, by decide⟩ : Fin 48) ≠ ⟨24, by decide⟩),
      Function.update_of_ne (by decide : (⟨25, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      hra.1, hra.2.1, hra.2.2.1]
    refine ⟨?_, ?_, ?_, trivial, fun k hk => ?_, ?_⟩
    · unfold satB satShB; rfl
    · unfold satShB; rfl
    · unfold satShM; rfl
    · repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]
      exact hra.2.2.2.1 k (by omega)
    · have hShBle' : (satL W + 2) / 2 ≤ W := hShBle
      omega
  have hw4_unfold : wireInit4.evalSL r = (rb.1, ra.2 + rb.2) := by
    simp only [wireInit4, evalSL_seq, ra, rb]
  dsimp only
  rw [hw4_unfold]
  have hra_c := hra.2.2.2.2
  have hrb_c := hrb.2.2.2.2.2
  exact ⟨hrb.1, hrb.2.1, hrb.2.2.1, hrb.2.2.2.1, hrb.2.2.2.2.1, by omega⟩

private theorem wireInitProg_eval (N : ℕ) (h g : Fin (satCircuit N).size) :
    let res := wireInitProg.evalSL (initRegs 48 N h.val g.val)
    WireEnvOK N h g res.1 ∧
    res.2 ≤ 2500 * (Nat.clog 2 (N + 2) + 1) := by
  have h1 := wireInit1_eval N h g
  set r1 := (wireInit1.evalSL (initRegs 48 N h.val g.val)).1
  have h2 := wireInit2_eval N h r1 h1.2.2.2.1 h1.2.2.2.2.2.1 h1.2.2.2.2.2.2.2.1
  set r2 := (wireInit2.evalSL r1).1
  have hr2_3 : r2 ⟨3, by decide⟩ = satW N := (h2.2.2.2.2.2.2.2.1 ⟨3, by decide⟩ (by decide)).trans h1.2.2.2.1
  have hr2_5 : r2 ⟨5, by decide⟩ = (1 <<< satW N) - 1 := (h2.2.2.2.2.2.2.2.1 ⟨5, by decide⟩ (by decide)).trans h1.2.2.2.2.2.1
  have hr2_9 : r2 ⟨9, by decide⟩ = gatePay (satW N) g.val := (h2.2.2.2.2.2.2.2.1 ⟨9, by decide⟩ (by decide)).trans h1.2.2.2.2.2.2.2.2.2.1
  have h3 := wireInit3_eval N g r2 hr2_3 hr2_5 hr2_9
  set r3 := (wireInit3.evalSL r2).1
  have hr3_3 : r3 ⟨3, by decide⟩ = satW N := (h3.2.2.2.2.2.2.2.1 ⟨3, by decide⟩ (by decide)).trans hr2_3
  have h4 := wireInit4_eval N r3 hr3_3
  set r4 := (wireInit4.evalSL r3).1
  have hp4 := h4.2.2.2.2.1
  have hp3 := h3.2.2.2.2.2.2.2.1
  have hp2 := h2.2.2.2.2.2.2.2.1
  have hW_le := satW_le_three_L N
  refine ⟨?_, ?_⟩
  · change WireEnvOK N h g r4
    unfold WireEnvOK
    refine ⟨
      (hp4 ⟨0, by decide⟩ (by decide)).trans ((hp3 ⟨0, by decide⟩ (by decide)).trans ((hp2 ⟨0, by decide⟩ (by decide)).trans h1.1)),
      (hp4 ⟨1, by decide⟩ (by decide)).trans ((hp3 ⟨1, by decide⟩ (by decide)).trans ((hp2 ⟨1, by decide⟩ (by decide)).trans h1.2.1)),
      (hp4 ⟨2, by decide⟩ (by decide)).trans ((hp3 ⟨2, by decide⟩ (by decide)).trans ((hp2 ⟨2, by decide⟩ (by decide)).trans h1.2.2.1)),
      (hp4 ⟨3, by decide⟩ (by decide)).trans hr3_3,
      (hp4 ⟨4, by decide⟩ (by decide)).trans ((hp3 ⟨4, by decide⟩ (by decide)).trans ((hp2 ⟨4, by decide⟩ (by decide)).trans h1.2.2.2.2.1)),
      (hp4 ⟨5, by decide⟩ (by decide)).trans ((hp3 ⟨5, by decide⟩ (by decide)).trans hr2_5),
      (hp4 ⟨6, by decide⟩ (by decide)).trans ((hp3 ⟨6, by decide⟩ (by decide)).trans ((hp2 ⟨6, by decide⟩ (by decide)).trans h1.2.2.2.2.2.2.1)),
      (hp4 ⟨7, by decide⟩ (by decide)).trans ((hp3 ⟨7, by decide⟩ (by decide)).trans ((hp2 ⟨7, by decide⟩ (by decide)).trans h1.2.2.2.2.2.2.2.1)),
      (hp4 ⟨8, by decide⟩ (by decide)).trans ((hp3 ⟨8, by decide⟩ (by decide)).trans ((hp2 ⟨8, by decide⟩ (by decide)).trans h1.2.2.2.2.2.2.2.2.1)),
      (hp4 ⟨9, by decide⟩ (by decide)).trans ((hp3 ⟨9, by decide⟩ (by decide)).trans hr2_9),
      (hp4 ⟨10, by decide⟩ (by decide)).trans ((hp3 ⟨10, by decide⟩ (by decide)).trans h2.1),
      (hp4 ⟨11, by decide⟩ (by decide)).trans ((hp3 ⟨11, by decide⟩ (by decide)).trans h2.2.1),
      (hp4 ⟨12, by decide⟩ (by decide)).trans ((hp3 ⟨12, by decide⟩ (by decide)).trans h2.2.2.1),
      (hp4 ⟨13, by decide⟩ (by decide)).trans ((hp3 ⟨13, by decide⟩ (by decide)).trans h2.2.2.2.1),
      (hp4 ⟨14, by decide⟩ (by decide)).trans ((hp3 ⟨14, by decide⟩ (by decide)).trans h2.2.2.2.2.1),
      (hp4 ⟨15, by decide⟩ (by decide)).trans ((hp3 ⟨15, by decide⟩ (by decide)).trans h2.2.2.2.2.2.1),
      (hp4 ⟨16, by decide⟩ (by decide)).trans h3.1,
      (hp4 ⟨17, by decide⟩ (by decide)).trans h3.2.1,
      (hp4 ⟨18, by decide⟩ (by decide)).trans h3.2.2.1,
      (hp4 ⟨19, by decide⟩ (by decide)).trans h3.2.2.2.1,
      (hp4 ⟨20, by decide⟩ (by decide)).trans h3.2.2.2.2.1,
      (hp4 ⟨21, by decide⟩ (by decide)).trans h3.2.2.2.2.2.1,
      h4.1, h4.2.1, h4.2.2.1, h4.2.2.2.1,
      (hp4 ⟨26, by decide⟩ (by decide)).trans ((hp3 ⟨26, by decide⟩ (by decide)).trans h2.2.2.2.2.2.2.1),
      (hp4 ⟨27, by decide⟩ (by decide)).trans h3.2.2.2.2.2.2.1⟩
  · change (wireInit1.evalSL _).2 + ((wireInit2.evalSL r1).2 + ((wireInit3.evalSL r2).2 + (wireInit4.evalSL r3).2)) ≤ _
    have hc1 := h1.2.2.2.2.2.2.2.2.2.2
    have hc2 := h2.2.2.2.2.2.2.2.2
    have hc3 := h3.2.2.2.2.2.2.2.2
    have hc4 := h4.2.2.2.2.2
    omega

/-! #### Binary Shift-and-Add Multiplication Loop for `satPadLen` (Tag 13) -/

/-- Binary shift-and-add multiplication: `rAcc := rAcc + rA * rB`. -/
private def progMulLoop {R : ℕ} (rA rB rAcc rBit : Fin R) : SProg R :=
  .whileNZ rA
    (.seq (.instr (.lsb rBit rA))
      (.seq (.ite rBit (.instr (.add rAcc rAcc rB)) .nop)
        (SProg.instrs [.shr1 rA rA, .shl1 rB rB])))

private theorem progMulLoop_run {M : DLogTimeMachine} {base : ℕ}
    {rA rB rAcc rBit : Fin M.numRegs}
    (hAB : rA ≠ rB) (hAAc : rA ≠ rAcc) (hABi : rA ≠ rBit)
    (hBAc : rB ≠ rAcc) (hBBi : rB ≠ rBit) (hAcBi : rAcc ≠ rBit)
    (hSlice : SliceAt M base ((progMulLoop rA rB rAcc rBit).compile base)) :
    ∀ (K M_bits : ℕ) (r : Fin M.numRegs → ℕ),
      r rA < 2 ^ K → r rB < 2 ^ M_bits → r rAcc + r rA * r rB < 2 ^ (K + M_bits) →
      ∃ r' cost, SRun M base (progMulLoop rA rB rAcc rBit) r r' cost ∧
        r' rAcc = r rAcc + r rA * r rB ∧
        r' rA = 0 ∧
        (∀ k, k ≠ rA → k ≠ rB → k ≠ rAcc → k ≠ rBit → r' k = r k) ∧
        cost ≤ K * (8 * (K + M_bits) + 20) + 1 := by
  intro K
  induction K with
  | zero =>
    intro M_bits r hA _ _
    have h0 : r rA = 0 := by simp at hA; exact hA
    refine ⟨r, 1, srun_whileNZ_false hSlice h0, by simp [h0], h0, fun _ _ _ _ _ => rfl, by omega⟩
  | succ K ih =>
    intro M_bits r hA hB hSum
    by_cases h0 : r rA = 0
    · refine ⟨r, 1, srun_whileNZ_false hSlice h0, by simp [h0], h0, fun _ _ _ _ _ => rfl, by omega⟩
    · set body : SProg M.numRegs :=
        .seq (.instr (.lsb rBit rA))
          (.seq (.ite rBit (.instr (.add rAcc rAcc rB)) .nop)
            (SProg.instrs [.shr1 rA rA, .shl1 rB rB]))
      have hsl : body.isSL = true := by
        simp [body, SProg.isSL, SProg.instrs, SProg.seqList, DLogInstr.isNonCtrl]
      have hbody := srun_evalSL body hsl (slice_while_body hSlice) r
      set r1 := (body.evalSL r).1
      set c1 := (body.evalSL r).2
      have hlA : Nat.log2 (r rA) ≤ K + 1 := log2_le_of_lt_pow hA
      have hlB : Nat.log2 (r rB) ≤ M_bits := log2_le_of_lt_pow hB
      have hlAcc : Nat.log2 (r rAcc) ≤ K + 1 + M_bits :=
        log2_le_of_lt_pow (lt_of_le_of_lt (Nat.le_add_right _ _) hSum)
      have h1l : Nat.log2 1 = 0 := by decide
      have hr1_vals : r1 rA = r rA / 2 ∧ r1 rB = 2 * r rB ∧
          r1 rAcc = r rAcc + (r rA % 2) * r rB ∧
          (∀ k, k ≠ rA → k ≠ rB → k ≠ rAcc → k ≠ rBit → r1 k = r k) ∧
          c1 ≤ 4 * (K + 1 + M_bits) + 12 := by
        simp only [r1, c1, body, SProg.evalSL, SProg.instrs, SProg.seqList, List.map,
          execNonCtrl, DLogInstr.cost, Function.update_self,
          Function.update_of_ne hAB, Function.update_of_ne hAB.symm,
          Function.update_of_ne hAAc, Function.update_of_ne hAAc.symm,
          Function.update_of_ne hABi, Function.update_of_ne hABi.symm,
          Function.update_of_ne hBAc, Function.update_of_ne hBAc.symm,
          Function.update_of_ne hBBi, Function.update_of_ne hBBi.symm,
          Function.update_of_ne hAcBi, Function.update_of_ne hAcBi.symm]
        rcases Nat.mod_two_eq_zero_or_one (r rA) with hm | hm
        · simp only [hm, ne_eq, not_true_eq_false, ↓reduceIte, Function.update_self,
            Function.update_of_ne hAB, Function.update_of_ne hAB.symm,
            Function.update_of_ne hAAc, Function.update_of_ne hAAc.symm,
            Function.update_of_ne hABi, Function.update_of_ne hABi.symm,
            Function.update_of_ne hBAc, Function.update_of_ne hBAc.symm,
            Function.update_of_ne hBBi, Function.update_of_ne hBBi.symm,
            Function.update_of_ne hAcBi, Function.update_of_ne hAcBi.symm]
          refine ⟨trivial, trivial, by omega, fun k hk1 hk2 hk3 hk4 => by
            simp [Function.update_of_ne hk1, Function.update_of_ne hk2, Function.update_of_ne hk4], by omega⟩
        · simp only [hm, ne_eq, one_ne_zero, not_false_eq_true, ↓reduceIte, Function.update_self,
            Function.update_of_ne hAB, Function.update_of_ne hAB.symm,
            Function.update_of_ne hAAc, Function.update_of_ne hAAc.symm,
            Function.update_of_ne hABi, Function.update_of_ne hABi.symm,
            Function.update_of_ne hBAc, Function.update_of_ne hBAc.symm,
            Function.update_of_ne hBBi, Function.update_of_ne hBBi.symm,
            Function.update_of_ne hAcBi, Function.update_of_ne hAcBi.symm]
          refine ⟨trivial, trivial, by simp, fun k hk1 hk2 hk3 hk4 => by
            simp [Function.update_of_ne hk1, Function.update_of_ne hk2, Function.update_of_ne hk3, Function.update_of_ne hk4], by omega⟩
      have hA1 : r1 rA < 2 ^ K := by rw [hr1_vals.1]; rw [pow_succ'] at hA; omega
      have hB1 : r1 rB < 2 ^ (M_bits + 1) := by rw [hr1_vals.2.1, pow_succ']; omega
      have hInv : r1 rAcc + r1 rA * r1 rB = r rAcc + r rA * r rB := by
        rw [hr1_vals.1, hr1_vals.2.1, hr1_vals.2.2.1]
        have hdiv : r rA = 2 * (r rA / 2) + r rA % 2 := (Nat.div_add_mod (r rA) 2).symm
        calc r rAcc + r rA % 2 * r rB + r rA / 2 * (2 * r rB)
            = r rAcc + (2 * (r rA / 2) + r rA % 2) * r rB := by ring
          _ = r rAcc + r rA * r rB := by rw [← hdiv]
      have hSum1 : r1 rAcc + r1 rA * r1 rB < 2 ^ (K + (M_bits + 1)) := by
        rw [hInv, show K + (M_bits + 1) = K + 1 + M_bits by omega]; exact hSum
      obtain ⟨r2, c2, hrest, hacc2, ha2, hpres2, hc2⟩ := ih (M_bits + 1) r1 hA1 hB1 hSum1
      refine ⟨r2, (Nat.log2 (r rA) + 1) + (c1 + (1 + c2)),
        srun_whileNZ_step hSlice h0 hbody hrest, ?_, ha2, ?_, ?_⟩
      · rw [hacc2, hInv]
      · intro k hk1 hk2 hk3 hk4
        rw [hpres2 k hk1 hk2 hk3 hk4, hr1_vals.2.2.2.1 k hk1 hk2 hk3 hk4]
      · have hKM : K + (M_bits + 1) = K + 1 + M_bits := by omega
        rw [hKM] at hc2
        have hstep : (K + 1) * (8 * (K + 1 + M_bits) + 20) + 1 =
            (8 * (K + 1 + M_bits) + 20) + (K * (8 * (K + 1 + M_bits) + 20) + 1) := by ring
        omega

private theorem mulLoop_cost_le (k : ℕ) : (k + 1) * (16 * k + 44) ≤ 100 * 2 ^ k := by
  induction k with
  | zero => norm_num
  | succ k ih =>
    by_cases hk : k < 3
    · rcases (by omega : k = 0 ∨ k = 1 ∨ k = 2) with rfl | rfl | rfl <;> norm_num
    · have h1 : (k + 1 + 1) * (16 * (k + 1) + 44) ≤ 2 * ((k + 1) * (16 * k + 44)) := by
        nlinarith
      rw [pow_succ']
      linarith

/-! #### `BExpr` Definitions for Every `satWire` Case -/

private abbrev nN : NExpr := .reg ⟨0, by decide⟩
private abbrev nW : NExpr := .reg ⟨3, by decide⟩
private abbrev nHTag : NExpr := .reg ⟨6, by decide⟩
private abbrev nHPay : NExpr := .reg ⟨7, by decide⟩
private abbrev nGTag : NExpr := .reg ⟨8, by decide⟩
private abbrev nH0 : NExpr := .reg ⟨10, by decide⟩
private abbrev nH1 : NExpr := .reg ⟨11, by decide⟩
private abbrev nH2 : NExpr := .reg ⟨12, by decide⟩
private abbrev nH3 : NExpr := .reg ⟨13, by decide⟩
private abbrev nH4 : NExpr := .reg ⟨14, by decide⟩
private abbrev nH5 : NExpr := .reg ⟨15, by decide⟩
private abbrev nG0 : NExpr := .reg ⟨16, by decide⟩
private abbrev nG1 : NExpr := .reg ⟨17, by decide⟩
private abbrev nG2 : NExpr := .reg ⟨18, by decide⟩
private abbrev nG3 : NExpr := .reg ⟨19, by decide⟩
private abbrev nG4 : NExpr := .reg ⟨20, by decide⟩
private abbrev nG5 : NExpr := .reg ⟨21, by decide⟩
private abbrev nB : NExpr := .reg ⟨22, by decide⟩
private abbrev nHCar : NExpr := .reg ⟨26, by decide⟩
private abbrev nGCar : NExpr := .reg ⟨27, by decide⟩

private abbrev bFalse : BExpr := .lt (.const 0) (.const 0)
private abbrev bZero : BExpr := .bAnd (.eq nHTag (.const 0)) (.eq nHPay (.const 0))
private abbrev bHShr (k : ℕ) : BExpr := .eq (.shrMulW nHPay k) (.const 0)

private def wireCase4 : BExpr :=
  .bAnd (.eq nHTag (.const 2)) (.eq nHPay nG0)

private def wireCase5 : BExpr :=
  let j := NExpr.bitAnd nH3 (.sub nB (.const 1))
  .bIte (.lt nG3 nB)
    (.bAnd (.eq nHTag (.const 3))
    (.bAnd (bHShr 6)
    (.bAnd (.eq nH0 nG0)
    (.bAnd (.eq nH1 nG1)
    (.bAnd (.eq nH2 nG2)
    (.bAnd (.eq (.shrShB nH3) nG3)
    (.bAnd (.eq nH4 (.extCarry nGCar j))
           (.eq nH5 (.extCarry nGCar (.add j (.const 1)))))))))))
    bZero

private def wireCase6 : BExpr :=
  .bAnd (.lt nG3 nB)
  (.bAnd (.eq nHTag (.const 5))
  (.bAnd (.eq nH0 nG0)
  (.bAnd (.eq nH1 nG1)
  (.bAnd (.eq nH2 nG2)
  (.bAnd (.eq nH3 nG3)
  (.bAnd (.eq (.extCarry nHCar (.const 0)) nG4)
         (.eq (.extCarry nHCar nB) nG5)))))))

private def wireCase7 : BExpr :=
  let twoG0 := NExpr.shl1 nG0
  let posTail := NExpr.add (.add twoG0 nG1) (.const 3)
  .bIte (.bAnd (.le (.const 1) nG1) (.le posTail nN))
    (.bOr
      (.bAnd (.eq nHTag (.const 2))
      (.bAnd (bHShr 1)
        (.bOr (.bAnd (.le (.const 1) nH0) (.le nH0 nG0))
              (.bAnd (.le (.add twoG0 (.const 2)) nH0)
                     (.le nH0 (.add (.add twoG0 nG1) (.const 1)))))))
      (.bAnd (.eq nHTag (.const 4))
      (.bAnd (bHShr 1)
        (.bOr (.eq nH0 (.add nG0 (.const 1)))
              (.eq nH0 (.add (.add twoG0 nG1) (.const 2)))))))
    bZero

private def wireCase8 : BExpr :=
  let posTail := NExpr.add (.add (.shl1 nG0) nG1) (.const 3)
  .bAnd (.eq nHTag (.const 4))
  (.bAnd (bHShr 1)
  (.bAnd (.le posTail nH0) (.lt nH0 nN)))

private def wireCase9 : BExpr :=
  let g0p2 := NExpr.add nG0 (.const 2)
  .bIte (.bAnd (.le (.const 1) nG1) (.bAnd (.lt nG1 nG0) (.le (.add (.shl1 nG0) (.const 2)) nN)))
    (.bOr
      (.bAnd (.eq nHTag (.const 2))
      (.bAnd (bHShr 1)
      (.bAnd (.le g0p2 nH0) (.lt nH0 (.add g0p2 nG1)))))
      (.bAnd (.eq nHTag (.const 4))
      (.bAnd (bHShr 1) (.eq nH0 (.add g0p2 nG1)))))
    bZero

private def wireCase10 : BExpr :=
  let rE := NExpr.shr1 nG4
  let sE := NExpr.lsb nG4
  let posTail := NExpr.add (.add (.shl1 nG0) nG1) (.const 3)
  let g2p1 := NExpr.add nG2 (.const 1)
  let posLit := NExpr.add (.add (.add (.add nG0 (.const 2)) g2p1) nG3) (.mulR rE g2p1)
  let bitPos := NExpr.sub (.sub nG2 (.const 1)) (.sub nH0 (.add posLit (.const 1)))
  let cond :=
    .bAnd (.le (.const 1) nG1)
    (.bAnd (.le posTail nN)
    (.bAnd (.le (.const 1) nG2)
    (.bAnd (.lt nG2 nG0)
    (.bAnd (.lt nG4 (.const 6))
    (.bAnd (.le (.add nG3 (.mul3 g2p1)) (.sub nG0 g2p1))
    (.bAnd (.lt nG5 (.sub nN posTail))
           (.bOr (.le nW nG2) (.eq (.shrSafe nG5 nG2) (.const 0)))))))))
  .bIte cond
    (.bAnd (bHShr 1)
      (.bOr
        (.bAnd (.eq nHTag (.const 2))
          (.bOr
            (.bAnd (.eq sE (.const 1))
              (.bOr (.eq nH0 posLit) (.eq nH0 (.add posTail nG5))))
            (.bAnd (.le (.add posLit (.const 1)) nH0)
            (.bAnd (.le nH0 (.add posLit nG2))
            (.bAnd (.lt bitPos nW)
                   (.eq (.lsb (.shrSafe nG5 bitPos)) (.const 1)))))))
        (.bAnd (.eq nHTag (.const 4))
          (.bOr
            (.bAnd (.eq sE (.const 0))
              (.bOr (.eq nH0 posLit) (.eq nH0 (.add posTail nG5))))
            (.bAnd (.le (.add posLit (.const 1)) nH0)
            (.bAnd (.le nH0 (.add posLit nG2))
                   (.bOr (.le nW bitPos)
                         (.eq (.lsb (.shrSafe nG5 bitPos)) (.const 0)))))))))
    bZero

private def wireCase11 : BExpr :=
  .bIte (.bAnd (.eq (.extCarry nGCar (.const 0)) (.const 0))
               (.eq (.extCarry nGCar nB) (.const 0)))
    (.bAnd (.eq nHTag (.const 6))
    (.bAnd (bHShr 6)
    (.bAnd (.eq nH0 nG0)
    (.bAnd (.eq nH1 nG1)
    (.bAnd (.eq nH2 nG2)
    (.bAnd (.lt nH3 nB)
    (.bAnd (.eq nH4 (.extCarry nGCar nH3))
           (.eq nH5 (.extCarry nGCar (.add nH3 (.const 1)))))))))))
    bZero

private def wireCase12 : BExpr :=
  .bAnd (.eq nHTag (.const 10))
  (.bAnd (bHShr 6)
  (.bAnd (.eq nH0 nG0)
  (.bAnd (.eq nH1 nG1)
  (.bAnd (.eq nH2 nG2) (.eq nH3 nG3)))))

private def wireTag13True : BExpr :=
  .bOr (.bAnd (.eq nHTag (.const 4)) (.eq nHPay (.const 0)))
  (.bOr (.bAnd (.eq nHTag (.const 7)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG0) (.eq nH1 nG1))))
        (.bAnd (.eq nHTag (.const 8)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG0) (.eq nH1 nG1)))))

private def wireTag13False : BExpr := bZero

private def wireCase14 : BExpr :=
  .bAnd (.eq nHTag (.const 11))
  (.bAnd (.eq nH0 nG0)
  (.bAnd (.eq nH1 nG1)
  (.bAnd (.eq nH2 nG2) (.eq nH3 (.const 0)))))

private def wireCase15 : BExpr :=
  .bAnd (.eq nHTag (.const 14))
  (.bAnd (bHShr 3)
  (.bAnd (.eq nH0 nG0) (.bAnd (.eq nH1 nG1) (.eq nH2 nG2))))

private def wireCase16 : BExpr :=
  .bAnd (.eq nHTag (.const 14))
  (.bAnd (bHShr 3) (.bAnd (.eq nH0 nG0) (.eq nH2 nG1)))

private def wireCase17 : BExpr :=
  .bOr
    (.bAnd (.eq nHTag (.const 15))
    (.bAnd (bHShr 3)
    (.bAnd (.eq nH0 (.mul3 (.add nG2 (.const 1))))
    (.bAnd (.eq nH1 nG3) (.eq nH2 nG4)))))
    (.bAnd (.eq nHTag (.const 12))
    (.bAnd (bHShr 4)
    (.bAnd (.eq nH0 nG0)
    (.bAnd (.eq nH1 nG1)
    (.bAnd (.eq nH2 nG2) (.eq nH3 nG4))))))

private def wireCase18 : BExpr :=
  let posTail := NExpr.add (.add (.shl1 nG0) nG1) (.const 3)
  let g2p1 := NExpr.add nG2 (.const 1)
  let cond :=
    .bAnd (.le (.const 1) nG1)
    (.bAnd (.le posTail nN)
    (.bAnd (.le (.sub nN posTail) nG0)
    (.bAnd (.le (.const 1) nG2) (.lt nG2 nG0))))
  .bIte cond
    (.bOr (.bAnd (.eq nHTag (.const 2)) (.eq nHPay (.const 0)))
    (.bOr (.bAnd (.eq nHTag (.const 7)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG0) (.eq nH1 nG1))))
    (.bOr (.bAnd (.eq nHTag (.const 9)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG0) (.eq nH1 nG2))))
    (.bOr (.bAnd (.eq nHTag (.const 16)) (.bAnd (bHShr 2)
            (.bAnd (.eq nH0 (.mul3 g2p1)) (.eq nH1 (.sub nG0 g2p1)))))
          (.bAnd (.eq nHTag (.const 17)) (.bAnd (bHShr 5)
            (.bAnd (.eq nH0 nG0)
            (.bAnd (.eq nH1 nG1)
            (.bAnd (.eq nH2 nG2)
            (.bAnd (.lt nH3 nG0) (.lt nH4 (.sub nG0 g2p1))))))))))))
    bZero

private def wireCase19 : BExpr :=
  .bOr
    (.bAnd (.eq nHTag (.const 13)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG0) (.eq nH1 nG1))))
    (.bAnd (.eq nHTag (.const 18)) (.bAnd (bHShr 3) (.bAnd (.eq nH0 nG0) (.eq nH1 nG1))))

private def wireCase20 : BExpr :=
  .bAnd (.eq nHTag (.const 19)) (bHShr 2)

private def wireCase21 : BExpr :=
  let bound := NExpr.add (.add (.shl1 nG1) nG2) (.const 3)
  .bIte (.bAnd (.le (.const 1) nG0) (.bAnd (.lt nG0 bound) (.le bound nN)))
    (.bOr
      (.bAnd (.eq nHTag (.const 19)) (.bAnd (bHShr 2) (.bAnd (.eq nH0 nG1) (.eq nH1 nG2))))
      (.bAnd (.eq nHTag (.const 2)) (.bAnd (bHShr 1) (.eq nH0 nG0))))
    bZero

private def wireCase22 : BExpr :=
  .bAnd (.eq nHTag (.const 20)) (.eq nHPay (.const 0))

private def wireCase23 : BExpr :=
  .bIte (.bAnd (.le (.const 1) nG0) (.le nG0 nN))
    (.bOr
      (.bAnd (.eq nHTag (.const 22)) (.eq nHPay (.const 0)))
      (.bAnd (.eq nHTag (.const 2)) (.bAnd (bHShr 1) (.eq nH0 (.sub nG0 (.const 1))))))
    bZero

private def wireCase24 : BExpr :=
  .bIte (.eq nG0 (.const 0))
    (.bAnd (.eq nHTag (.const 22)) (.eq nHPay (.const 0)))
    (.bOr
      (.bAnd (.eq nHTag (.const 23)) (.bAnd (bHShr 1) (.eq nH0 nG0)))
      (.bAnd (.eq nHTag (.const 21)) (.bAnd (bHShr 3) (.eq nH0 nG0))))

private def wireCase25 : BExpr :=
  let bound := NExpr.add (.add (.shl1 nH0) nH1) (.const 3)
  .bIte (.eq nG0 (.const 0))
    (.bAnd (.eq nHTag (.const 1)) (.eq nHPay (.const 0)))
    (.bOr
      (.bAnd (.eq nHTag (.const 22)) (.eq nHPay (.const 0)))
      (.bAnd (.eq nHTag (.const 19)) (.bAnd (bHShr 2) (.bAnd (.lt nG0 bound) (.le bound nN)))))

private def wireDispatchNon13 : BExpr :=
  .bIte (.eq nGTag (.const 4)) wireCase4
  (.bIte (.eq nGTag (.const 5)) wireCase5
  (.bIte (.eq nGTag (.const 6)) wireCase6
  (.bIte (.eq nGTag (.const 7)) wireCase7
  (.bIte (.eq nGTag (.const 8)) wireCase8
  (.bIte (.eq nGTag (.const 9)) wireCase9
  (.bIte (.eq nGTag (.const 10)) wireCase10
  (.bIte (.eq nGTag (.const 11)) wireCase11
  (.bIte (.eq nGTag (.const 12)) wireCase12
  (.bIte (.eq nGTag (.const 14)) wireCase14
  (.bIte (.eq nGTag (.const 15)) wireCase15
  (.bIte (.eq nGTag (.const 16)) wireCase16
  (.bIte (.eq nGTag (.const 17)) wireCase17
  (.bIte (.eq nGTag (.const 18)) wireCase18
  (.bIte (.eq nGTag (.const 19)) wireCase19
  (.bIte (.eq nGTag (.const 20)) wireCase20
  (.bIte (.eq nGTag (.const 21)) wireCase21
  (.bIte (.eq nGTag (.const 22)) wireCase22
  (.bIte (.eq nGTag (.const 23)) wireCase23
  (.bIte (.eq nGTag (.const 24)) wireCase24
  (.bIte (.eq nGTag (.const 25)) wireCase25
    bFalse))))))))))))))))))))

private theorem wireDispatchNon13_ok : wireDispatchNon13.ok = true := by decide
private theorem wireTag13True_ok : wireTag13True.ok = true := by decide
private theorem wireTag13False_ok : wireTag13False.ok = true := by decide

private theorem and_B_sub_one_lt {W x : ℕ} : x &&& (satB W - 1) < satB W := by
  have hB : satB W = 2 ^ satShB W := satB_eq_pow W
  conv_lhs => rw [hB, ← one_mul (2 ^ satShB W), ← Nat.shiftLeft_eq, and_pow_two_sub_one]
  rw [hB]
  exact Nat.mod_lt x (Nat.two_pow_pos _)

private theorem wireDispatchNon13_denote {N : ℕ} {h g : Fin (satCircuit N).size}
    {r : Fin 48 → ℕ} (hEnv : WireEnvOK N h g r) (hne13 : gateTag (satW N) g.val ≠ 13) :
    wireDispatchNon13.denote r = satWire N h.val g.val := by
  rcases hEnv with ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15,
    h16, h17, h18, h19, h20, h21, h22, h23, h24, h25, h26, h27⟩
  change r 0 = _ at h0; change r 1 = _ at h1; change r 2 = _ at h2; change r 3 = _ at h3
  change r 4 = _ at h4; change r 5 = _ at h5; change r 6 = _ at h6; change r 7 = _ at h7
  change r 8 = _ at h8; change r 9 = _ at h9; change r 10 = _ at h10; change r 11 = _ at h11
  change r 12 = _ at h12; change r 13 = _ at h13; change r 14 = _ at h14; change r 15 = _ at h15
  change r 16 = _ at h16; change r 17 = _ at h17; change r 18 = _ at h18; change r 19 = _ at h19
  change r 20 = _ at h20; change r 21 = _ at h21; change r 22 = _ at h22; change r 23 = _ at h23
  change r 24 = _ at h24; change r 25 = _ at h25; change r 26 = _ at h26; change r 27 = _ at h27
  have hgt_lt : gateTag (satW N) g.val < 26 := gateTag_lt g.isLt
  unfold wireDispatchNon13 satWire
  dsimp only
  generalize hgt : gateTag (satW N) g.val = gt at h8 hgt_lt hne13 ⊢
  apply Bool.eq_iff_iff.mpr
  match gt with
  | 0 | 1 | 2 | 3 =>
      simp [BExpr.denote, NExpr.denote, h8]
  | 13 => exact absurd rfl hne13
  | 4 =>
      simp [wireCase4, BExpr.denote, NExpr.denote, h6, h7, h8, h16]
  | 5 =>
      have hjlt : getField (satW N) (gatePay (satW N) h.val) 3 &&& (satB (satW N) - 1) < satB (satW N) :=
        and_B_sub_one_lt
      have hnot1 : ¬(satB (satW N) < getField (satW N) (gatePay (satW N) h.val) 3 &&& (satB (satW N) - 1)) := by omega
      have hnot2 : ¬(satB (satW N) < (getField (satW N) (gatePay (satW N) h.val) 3 &&& (satB (satW N) - 1)) + 1) := by omega
      by_cases hlt : getField (satW N) (gatePay (satW N) g.val) 3 < satB (satW N) <;>
        (simp [wireCase5, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h14, h15,
          h16, h17, h18, h19, h22, h23, h24, h25, h27, hnot1, hnot2, hlt, extractCarry];
          try exact ⟨decide_eq_true, of_decide_eq_true⟩)
  | 6 =>
      have hB0 : ¬(satB (satW N) < 0) := by omega
      have hBB : ¬(satB (satW N) < satB (satW N)) := lt_irrefl _
      simp [wireCase6, BExpr.denote, NExpr.denote, h6, h8, h10, h11, h12, h13, h16, h17, h18, h19,
        h20, h21, h22, h24, h25, h26, hB0, hBB, extractCarry]
  | 7 =>
      by_cases hc : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 1 ∧
          2 * getField (satW N) (gatePay (satW N) g.val) 0 + getField (satW N) (gatePay (satW N) g.val) 1 + 3 ≤ N <;>
        simp [wireCase7, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h16, h17, hc]
  | 8 =>
      simp [wireCase8, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h16, h17]
  | 9 =>
      by_cases hc : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 1 ∧
          getField (satW N) (gatePay (satW N) g.val) 1 < getField (satW N) (gatePay (satW N) g.val) 0 ∧
          2 * getField (satW N) (gatePay (satW N) g.val) 0 + 2 ≤ N <;>
        simp [wireCase9, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h16, h17, hc]
  | 10 =>
      set W := satW N
      set g0 := getField W (gatePay W g.val) 0
      set g1 := getField W (gatePay W g.val) 1
      set g2 := getField W (gatePay W g.val) 2
      set g3 := getField W (gatePay W g.val) 3
      set g4 := getField W (gatePay W g.val) 4
      set g5 := getField W (gatePay W g.val) 5
      set h0v := getField W (gatePay W h.val) 0
      have hcond_iff :
          (1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
            g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - (2 * g0 + g1 + 3) ∧
            (W ≤ g2 ∨ (if g2 < W then g5 >>> g2 else 0) = 0)) ↔
          (1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
            g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - (2 * g0 + g1 + 3) ∧
            (W ≤ g2 ∨ g5 >>> g2 = 0)) := by
        by_cases hWg2 : W ≤ g2
        · simp [hWg2]
        · have hlt : g2 < W := by omega
          simp [hWg2, hlt]
      by_cases hc : 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
          g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - (2 * g0 + g1 + 3) ∧
          (W ≤ g2 ∨ g5 >>> g2 = 0)
      · have hmulR : (if g4 / 2 = 0 then 0 else if g4 / 2 = 1 then g2 + 1 else 2 * (g2 + 1)) =
            g4 / 2 * (g2 + 1) := by
          have hg4 : g4 < 6 := hc.2.2.2.2.1
          have hdiv : g4 / 2 = 0 ∨ g4 / 2 = 1 ∨ g4 / 2 = 2 := by omega
          rcases hdiv with hr | hr | hr <;> simp [hr] <;> ring
        have hmulR' : (if g4 < 2 then 0 else if g4 / 2 = 1 then g2 + 1 else 2 * (g2 + 1)) =
            g4 / 2 * (g2 + 1) := by
          have hg4 : g4 < 6 := hc.2.2.2.2.1
          have hdiv : g4 / 2 = 0 ∨ g4 / 2 = 1 ∨ g4 / 2 = 2 := by omega
          rcases hdiv with hr | hr | hr <;> (have : g4 < 2 ↔ g4 / 2 = 0 := by omega) <;> simp [this, hr] <;> ring
        have hc' := hcond_iff.mpr hc
        simp [wireCase10, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10,
          h16, h17, h18, h19, h20, h21, hc, hc', hmulR, hmulR', Nat.and_one_is_mod, decide_eq_true_eq]
        set posLit := g0 + 2 + (g2 + 1) + g3 + g4 / 2 * (g2 + 1)
        set bp := g2 - 1 - (h0v - (posLit + 1))
        by_cases hbp : bp < W
        · have hnot : ¬(W ≤ bp) := by omega
          have htb : g5.testBit bp = true ↔ (g5 >>> bp) % 2 = 1 := by
            simp [Nat.testBit, Nat.and_one_is_mod]
          simp [hbp, hnot, htb]
        · have hle : W ≤ bp := by omega
          have hlt2 : g5 < 2 ^ bp := lt_of_lt_of_le (getField_lt W _ 5) (Nat.pow_le_pow_right (by decide) hle)
          have htb : g5.testBit bp = false := Nat.testBit_eq_false_of_lt hlt2
          have hshr : g5 >>> bp = 0 := by rw [Nat.shiftRight_eq_div_pow]; exact Nat.div_eq_of_lt hlt2
          simp [hbp, hle, htb, hshr]
      · have hc' : ¬(1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
            g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - (2 * g0 + g1 + 3) ∧
            (W ≤ g2 ∨ (if g2 < W then g5 >>> g2 else 0) = 0)) := fun h' => hc (hcond_iff.mp h')
        simp [wireCase10, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10,
          h16, h17, h18, h19, h20, h21, show ¬(1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g2 ∧ g2 < g0 ∧ g4 < 6 ∧
            g3 + 3 * (g2 + 1) ≤ g0 - (g2 + 1) ∧ g5 < N - (2 * g0 + g1 + 3) ∧
            (W ≤ g2 ∨ g5 >>> g2 = 0)) from hc, hc']
  | 11 =>
      have hB0 : ¬(satB (satW N) < 0) := by omega
      have hBB : ¬(satB (satW N) < satB (satW N)) := lt_irrefl _
      by_cases hc : ((gatePay (satW N) g.val >>> (4 * satW N)) &&& ((1 <<< satL (satW N)) - 1)) = 0 ∧
          ((gatePay (satW N) g.val >>> (4 * satW N) >>> (satB (satW N) <<< satShM (satW N))) &&& ((1 <<< satL (satW N)) - 1)) = 0
      · by_cases hlt : getField (satW N) (gatePay (satW N) h.val) 3 < satB (satW N)
        · have hn1 : ¬(satB (satW N) < getField (satW N) (gatePay (satW N) h.val) 3) := by omega
          have hn2 : ¬(satB (satW N) < getField (satW N) (gatePay (satW N) h.val) 3 + 1) := by omega
          simp [wireCase11, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h14, h15,
            h16, h17, h18, h22, h24, h25, h27, hB0, hBB, extractCarry, hc, hlt, hn1, hn2]
        · simp [wireCase11, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h14, h15,
            h16, h17, h18, h22, h24, h25, h27, hB0, hBB, extractCarry, hc, hlt]
      · simp [wireCase11, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h14, h15,
          h16, h17, h18, h22, h24, h25, h27, hB0, hBB, extractCarry, hc]
  | 12 =>
      simp [wireCase12, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h16, h17, h18, h19]
  | 14 =>
      simp [wireCase14, BExpr.denote, NExpr.denote, h6, h8, h10, h11, h12, h13, h16, h17, h18]
  | 15 =>
      simp [wireCase15, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h16, h17, h18]
  | 16 =>
      simp [wireCase16, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h12, h16, h17]
  | 17 =>
      simp [wireCase17, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h12, h13, h16, h17, h18, h19, h20]
  | 18 =>
      by_cases hc : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 1 ∧
          2 * getField (satW N) (gatePay (satW N) g.val) 0 + getField (satW N) (gatePay (satW N) g.val) 1 + 3 ≤ N ∧
          N - (2 * getField (satW N) (gatePay (satW N) g.val) 0 + getField (satW N) (gatePay (satW N) g.val) 1 + 3) ≤ getField (satW N) (gatePay (satW N) g.val) 0 ∧
          1 ≤ getField (satW N) (gatePay (satW N) g.val) 2 ∧
          getField (satW N) (gatePay (satW N) g.val) 2 < getField (satW N) (gatePay (satW N) g.val) 0 <;>
        simp [wireCase18, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h11, h12, h13, h14,
          h16, h17, h18, hc]
  | 19 =>
      simp [wireCase19, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h11, h16, h17]
  | 20 =>
      simp [wireCase20, BExpr.denote, NExpr.denote, h3, h6, h7, h8]
  | 21 =>
      by_cases hc : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 0 ∧
          getField (satW N) (gatePay (satW N) g.val) 0 < 2 * getField (satW N) (gatePay (satW N) g.val) 1 + getField (satW N) (gatePay (satW N) g.val) 2 + 3 ∧
          2 * getField (satW N) (gatePay (satW N) g.val) 1 + getField (satW N) (gatePay (satW N) g.val) 2 + 3 ≤ N <;>
        simp [wireCase21, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h11, h16, h17, h18, hc]
  | 22 =>
      simp [wireCase22, BExpr.denote, NExpr.denote, h6, h7, h8]
  | 23 =>
      by_cases hc : 1 ≤ getField (satW N) (gatePay (satW N) g.val) 0 ∧
          getField (satW N) (gatePay (satW N) g.val) 0 ≤ N <;>
        simp [wireCase23, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h16, hc]
  | 24 =>
      by_cases hc : getField (satW N) (gatePay (satW N) g.val) 0 = 0 <;>
        simp [wireCase24, BExpr.denote, NExpr.denote, h3, h6, h7, h8, h10, h16, hc]
  | 25 =>
      by_cases hc : getField (satW N) (gatePay (satW N) g.val) 0 = 0 <;>
        simp [wireCase25, BExpr.denote, NExpr.denote, h0, h3, h6, h7, h8, h10, h11, h16, hc]
  | _ + 26 => omega

/-! #### Tag 13 Program (`progWireTag13`) and `satWireMachine` -/

private def progWireTag13Stage3 : SProg 48 :=
  .seq (SProg.instrs [
      .shl1 ⟨33, by decide⟩ ⟨16, by decide⟩,
      .add ⟨33, by decide⟩ ⟨33, by decide⟩ ⟨17, by decide⟩,
      .loadConst ⟨34, by decide⟩ 3,
      .add ⟨33, by decide⟩ ⟨33, by decide⟩ ⟨34, by decide⟩,
      .lt ⟨34, by decide⟩ ⟨0, by decide⟩ ⟨33, by decide⟩,
      .loadConst ⟨35, by decide⟩ 1,
      .sub ⟨34, by decide⟩ ⟨35, by decide⟩ ⟨34, by decide⟩,
      .bitAnd ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨34, by decide⟩,
      .lt ⟨34, by decide⟩ ⟨17, by decide⟩ ⟨35, by decide⟩,
      .sub ⟨34, by decide⟩ ⟨35, by decide⟩ ⟨34, by decide⟩,
      .bitAnd ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨34, by decide⟩,
      .lt ⟨34, by decide⟩ ⟨31, by decide⟩ ⟨3, by decide⟩,
      .bitAnd ⟨28, by decide⟩ ⟨28, by decide⟩ ⟨34, by decide⟩
    ])
  (.ite ⟨28, by decide⟩
    (SProg.instrs [
      .loadConst ⟨35, by decide⟩ 1,
      .shl ⟨35, by decide⟩ ⟨35, by decide⟩ ⟨31, by decide⟩,
      .sub ⟨34, by decide⟩ ⟨0, by decide⟩ ⟨33, by decide⟩,
      .eq ⟨28, by decide⟩ ⟨34, by decide⟩ ⟨35, by decide⟩
    ])
    .nop)

private def progWireTag13Stage1 : SProg 48 :=
  SProg.instrs [
    .copy ⟨29, by decide⟩ ⟨17, by decide⟩,
    .copy ⟨30, by decide⟩ ⟨16, by decide⟩,
    .inc ⟨30, by decide⟩,
    .log2 ⟨30, by decide⟩ ⟨30, by decide⟩,
    .inc ⟨30, by decide⟩,
    .loadConst ⟨31, by decide⟩ 0,
    .lt ⟨28, by decide⟩ ⟨17, by decide⟩ ⟨3, by decide⟩
  ]

private def progWireTag13Stage2 : SProg 48 :=
  .ite ⟨28, by decide⟩
    (progMulLoop ⟨29, by decide⟩ ⟨30, by decide⟩ ⟨31, by decide⟩ ⟨32, by decide⟩)
    .nop

private def progWireTag13Stage4 : SProg 48 :=
  .ite ⟨28, by decide⟩ wireTag13True.compile wireTag13False.compile

private def progWireTag13 : SProg 48 :=
  .seq progWireTag13Stage1
  (.seq progWireTag13Stage2
  (.seq progWireTag13Stage3 progWireTag13Stage4))

private def satWireProg : SProg 48 :=
  .seq wireInitProg
    (.seq (SProg.instrs [
        .loadConst ⟨28, by decide⟩ 13,
        .eq ⟨28, by decide⟩ ⟨8, by decide⟩ ⟨28, by decide⟩
      ])
      (.seq (.ite ⟨28, by decide⟩ progWireTag13 wireDispatchNon13.compile)
        (.instr (.copy ⟨0, by decide⟩ ⟨28, by decide⟩))))

private abbrev satWireMachine : DLogTimeMachine := satWireProg.toMachine (by decide)

private theorem progWireTag13Stage3_isSL : progWireTag13Stage3.isSL = true := by decide

set_option maxHeartbeats 600000 in
private theorem progWireTag13Stage3_eval (N W g0 g1 : ℕ) (r r2 : Fin 48 → ℕ)
    (hW : W = satW N) (hg0W : g0 < 2 ^ W) (hg1W : g1 < 2 ^ W)
    (hr2_0 : r2 ⟨0, by decide⟩ = N) (hr2_3 : r2 ⟨3, by decide⟩ = W)
    (hr2_16 : r2 ⟨16, by decide⟩ = g0) (hr2_17 : r2 ⟨17, by decide⟩ = g1)
    (hr2_28 : r2 ⟨28, by decide⟩ = (if g1 < W then 1 else 0))
    (hr2_31 : r2 ⟨31, by decide⟩ = (if g1 < W then g1 * Nat.clog 2 (g0 + 2) else 0))
    (hr2_env : ∀ k : Fin 48, k.val < 28 → r2 k = r k) :
    let res := progWireTag13Stage3.evalSL r2
    res.1 ⟨28, by decide⟩ =
      (if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1 then 1 else 0) ∧
    (∀ k : Fin 48, k.val < 28 → res.1 k = r k) ∧
    res.2 ≤ 50 * W + 100 := by
  subst hW
  have hW5 := satW_ge_five N
  have hlN : Nat.log2 N ≤ satW N := log2_le_of_lt_pow (lt_two_pow_satW (Nat.lt_succ_self N))
  have hlW : Nat.log2 (satW N) ≤ satW N := log2_le_of_lt_pow (satW_lt_two_pow (satW N))
  have hlg0 : Nat.log2 g0 ≤ satW N := log2_le_of_lt_pow hg0W
  have hlg1 : Nat.log2 g1 ≤ satW N := log2_le_of_lt_pow hg1W
  have hlg0p1 : Nat.log2 (g0 + 1) ≤ satW N := by
    by_cases h0 : g0 + 1 < 2 ^ satW N
    · exact log2_le_of_lt_pow h0
    · have heq : g0 + 1 = 2 ^ satW N := by omega
      rw [heq, Nat.log2_two_pow]
  have hclog_le : Nat.clog 2 (g0 + 2) ≤ satW N + 1 := by
    rw [satPadLen_clog_eq g0]; omega
  set eVal := if g1 < satW N then g1 * Nat.clog 2 (g0 + 2) else 0
  have hcond_iff : (1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1) ↔
      (g1 < satW N ∧ 2 * g0 + g1 + 3 ≤ N ∧ 1 ≤ g1 ∧ eVal < satW N ∧ N - (2 * g0 + g1 + 3) = 1 <<< eVal) := by
    constructor
    · rintro ⟨hg1_1, hpos, hpad⟩
      have hNlt : N < 2 ^ satW N := by have := two_pow_satW_gt N; omega
      have hexp_lt : g1 * Nat.clog 2 (g0 + 2) < satW N := by
        by_contra hge
        have h1 : 2 ^ satW N ≤ 2 ^ (g1 * Nat.clog 2 (g0 + 2)) := Nat.pow_le_pow_right (by decide) (by omega)
        unfold satPadLen at hpad; omega
      have hclog1 : 1 ≤ Nat.clog 2 (g0 + 2) := clog2_pos g0
      have hg1ltW : g1 < satW N := by nlinarith
      refine ⟨hg1ltW, hpos, hg1_1, ?_, ?_⟩
      · simp [eVal, hg1ltW, hexp_lt]
      · simp only [eVal, hg1ltW, ↓reduceIte, Nat.shiftLeft_eq, one_mul]; exact hpad
    · rintro ⟨hg1ltW, hpos, hg1_1, _, heq⟩
      refine ⟨hg1_1, hpos, ?_⟩
      simp only [eVal, hg1ltW, ↓reduceIte, Nat.shiftLeft_eq, one_mul] at heq
      exact heq
  have hl2g0 : Nat.log2 (2 * g0) ≤ satW N + 1 :=
    log2_le_of_lt_pow (by rw [pow_succ']; omega)
  have hl2g0g1 : Nat.log2 (2 * g0 + g1) ≤ satW N + 3 := by
    have := log2_add_le (2 * g0) g1; omega
  have hlpos : Nat.log2 (2 * g0 + g1 + 3) ≤ satW N + 5 := by
    have := log2_add_le (2 * g0 + g1) 3
    have h3l' : Nat.log2 3 = 1 := by decide
    omega
  have hleVal : Nat.log2 eVal ≤ 2 * satW N + 2 := by
    apply log2_le_of_lt_pow
    by_cases hg1ltW : g1 < satW N
    · simp only [eVal, hg1ltW, ↓reduceIte]
      have h1 : g1 * Nat.clog 2 (g0 + 2) < 2 ^ satW N * 2 ^ (satW N + 1) :=
        Nat.mul_lt_mul'' hg1W (lt_of_le_of_lt hclog_le (by have := satW_lt_two_pow (satW N); rw [pow_succ']; omega))
      rw [← pow_add] at h1
      exact lt_of_lt_of_le h1 (Nat.pow_le_pow_right (by decide) (by omega))
    · simp only [eVal, hg1ltW, ↓reduceIte]; exact Nat.two_pow_pos _
  have h1l : Nat.log2 1 = 0 := by decide
  have h3l : Nat.log2 3 = 1 := by decide
  have h0l : Nat.log2 0 = 0 := by decide
  have hlNsub : Nat.log2 (N - (2 * g0 + g1 + 3)) ≤ satW N := (log2_sub_le _ _).trans hlN
  simp only [progWireTag13Stage3, SProg.evalSL, SProg.instrs, SProg.seqList, List.map,
    execNonCtrl, DLogInstr.cost, Function.update_self,
    Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨33, by decide⟩),
    Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨0, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨33, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨33, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨33, by decide⟩),
    Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨28, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨31, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨31, by decide⟩ : Fin 48) ≠ ⟨33, by decide⟩),
    Function.update_of_ne (by decide : (⟨31, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨31, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨33, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨33, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    Function.update_of_ne (by decide : (⟨33, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨34, by decide⟩ : Fin 48) ≠ ⟨35, by decide⟩),
    Function.update_of_ne (by decide : (⟨35, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨35, by decide⟩ : Fin 48) ≠ ⟨34, by decide⟩),
    hr2_0, hr2_3, hr2_16, hr2_17, hr2_28, hr2_31]
  change _ ∧ (∀ k : Fin 48, k.val < 28 → _) ∧ _
  refine ⟨?_, fun k hk => ?_, ?_⟩
  · simp only [hcond_iff]
    by_cases h1 : g1 < satW N <;> by_cases h2 : 2 * g0 + g1 + 3 ≤ N <;> by_cases h3 : 1 ≤ g1 <;>
      by_cases h4 : eVal < satW N
    all_goals (
      simp only [eVal, h1, ↓reduceIte] at h4
      simp only [h1, h2, h3, h4, show (N < 2 * g0 + g1 + 3) ↔ ¬(2 * g0 + g1 + 3 ≤ N) by omega,
        show (g1 < 1) ↔ ¬(1 ≤ g1) by omega, ↓reduceIte, Nat.sub_zero, Nat.sub_self,
        and_self, and_true, true_and, and_false, false_and, Nat.and_zero, Nat.zero_and,
        Nat.and_self, ne_eq, one_ne_zero, not_false_eq_true, not_true_eq_false, eVal,
        Function.update_self])
    all_goals try rfl
  · by_cases hc : (((if g1 < satW N then 1 else 0) &&& (1 - if N < 2 * g0 + g1 + 3 then 1 else 0)) &&&
        (1 - if g1 < 1 then 1 else 0)) &&& (if eVal < satW N then 1 else 0) ≠ 0
    · rw [if_pos hc]; dsimp only
      repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]
      exact hr2_env k hk
    · rw [if_neg hc]; dsimp only
      repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]
      exact hr2_env k hk
  · have hlShl : eVal < satW N → Nat.log2 (1 <<< eVal) ≤ satW N := fun he => by
      rw [Nat.shiftLeft_eq, one_mul, Nat.log2_two_pow]; omega
    by_cases h1 : g1 < satW N <;> by_cases h2 : N < 2 * g0 + g1 + 3 <;> by_cases h3 : g1 < 1 <;>
      by_cases h4 : eVal < satW N
    all_goals (
      have h4e := h4
      simp only [eVal, h1, ↓reduceIte] at h4e
      have hleVal' := hleVal
      simp only [eVal, h1, ↓reduceIte] at hleVal'
      simp only [h1, h2, h3, h4, h4e, ↓reduceIte, Nat.sub_zero, Nat.sub_self,
        Nat.and_zero, Nat.zero_and, Nat.and_self, ne_eq, one_ne_zero,
        not_false_eq_true, not_true_eq_false, h0l, h1l, h3l, log2_ite_01, eVal])
    all_goals try omega
    have := hlShl h4; simp only [eVal, h1, ↓reduceIte] at this; omega

private theorem progWireTag13Stage4_run {prog : List (DLogInstr 48)} {b4 : ℕ}
    (N : ℕ) (h g : Fin (satCircuit N).size)
    (r3 : Fin 48 → ℕ) (hEnv3 : WireEnvOK N h g r3)
    (hg13 : gateTag (satW N) g.val = 13)
    (hr3_28 : r3 ⟨28, by decide⟩ =
      (let W := satW N; let g0 := getField W (gatePay W g.val) 0; let g1 := getField W (gatePay W g.val) 1
       if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1 then 1 else 0))
    (hSlice4 : SliceAt ⟨48, by decide, prog⟩ b4 (progWireTag13Stage4.compile b4)) :
    ∃ (r4 : Fin 48 → ℕ) (c4 : ℕ), SRun ⟨48, by decide, prog⟩ b4 progWireTag13Stage4 r3 r4 c4 ∧
      r4 ⟨28, by decide⟩ = (if satWire N h.val g.val then 1 else 0) ∧
      c4 ≤ 2000 * satW N + 10000 := by
  let M : DLogTimeMachine := ⟨48, by decide, prog⟩
  set W := satW N
  set g0 := getField W (gatePay W g.val) 0
  set g1 := getField W (gatePay W g.val) 1
  have hT := BExpr.evalSL_spec wireTag13True wireTag13True_ok r3 hEnv3
  have hF := BExpr.evalSL_spec wireTag13False wireTag13False_ok r3 hEnv3
  have hT_den : wireTag13True.denote r3 =
      decide ((gateTag W h.val = 4 ∧ gatePay W h.val = 0) ∨
        (gateTag W h.val = 7 ∧ gatePay W h.val >>> (2 * W) = 0 ∧
          getField W (gatePay W h.val) 0 = g0 ∧ getField W (gatePay W h.val) 1 = g1) ∨
        (gateTag W h.val = 8 ∧ gatePay W h.val >>> (2 * W) = 0 ∧
          getField W (gatePay W h.val) 0 = g0 ∧ getField W (gatePay W h.val) 1 = g1)) := by
    rcases hEnv3 with ⟨_, _, _, h3', _, _, h6', h7', _, _, h10', h11', _, _, _, _, h16', h17', _⟩
    change r3 3 = _ at h3'; change r3 6 = _ at h6'; change r3 7 = _ at h7'
    change r3 10 = _ at h10'; change r3 11 = _ at h11'; change r3 16 = _ at h16'; change r3 17 = _ at h17'
    apply Bool.eq_iff_iff.mpr
    simp [wireTag13True, BExpr.denote, NExpr.denote, h3', h6', h7', h10', h11', h16', h17', W, g0, g1]
  have hF_den : wireTag13False.denote r3 =
      decide (gateTag W h.val = 0 ∧ gatePay W h.val = 0) := by
    rcases hEnv3 with ⟨_, _, _, _, _, _, h6', h7', _⟩
    change r3 6 = _ at h6'; change r3 7 = _ at h7'
    apply Bool.eq_iff_iff.mpr
    simp [wireTag13False, BExpr.denote, NExpr.denote, h6', h7', W]
  have hszT : wireTag13True.size ≤ 60 := by decide
  have hszF : wireTag13False.size ≤ 20 := by decide
  have hcT : (wireTag13True.compile.evalSL r3).2 ≤ 60 * (30 * W + 2 * 60 + 40) :=
    hT.2.2.trans (Nat.mul_le_mul hszT (by omega))
  have hcF : (wireTag13False.compile.evalSL r3).2 ≤ 20 * (30 * W + 2 * 20 + 40) :=
    hF.2.2.trans (Nat.mul_le_mul hszF (by omega))
  unfold progWireTag13Stage4 at hSlice4 ⊢
  by_cases hc : 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1
  · have hcond : r3 ⟨28, by decide⟩ ≠ 0 := by rw [hr3_28, if_pos hc]; decide
    have hlogc : Nat.log2 (r3 ⟨28, by decide⟩) = 0 := by rw [hr3_28, if_pos hc]; decide
    have hT_run := srun_evalSL (M := M) wireTag13True.compile wireTag13True.compile_isSL
      (slice_ite_then hSlice4) r3
    have hT_out := hT.1
    generalize (wireTag13True.compile.evalSL r3).1 = r4 at hT_run hT_out
    generalize (wireTag13True.compile.evalSL r3).2 = c4 at hT_run hcT
    refine ⟨r4, Nat.log2 (r3 ⟨28, by decide⟩) + 1 + (c4 + 1),
      srun_ite_true hSlice4 hcond hT_run, ?_, ?_⟩
    · rw [hT_out, hT_den]
      have hsw : satWire N h.val g.val =
          decide ((gateTag W h.val = 4 ∧ gatePay W h.val = 0) ∨
            (gateTag W h.val = 7 ∧ gatePay W h.val >>> (2 * W) = 0 ∧
              getField W (gatePay W h.val) 0 = g0 ∧ getField W (gatePay W h.val) 1 = g1) ∨
            (gateTag W h.val = 8 ∧ gatePay W h.val >>> (2 * W) = 0 ∧
              getField W (gatePay W h.val) 0 = g0 ∧ getField W (gatePay W h.val) 1 = g1)) := by
        unfold satWire; dsimp only; rw [show gateTag (satW N) g.val = 13 from hg13]; simp only [W, g0, g1] at hc ⊢; rw [if_pos hc]
      rw [hsw]
    · rw [hlogc]; omega
  · have hcond : r3 ⟨28, by decide⟩ = 0 := by rw [hr3_28, if_neg hc]
    have hF_run := srun_evalSL (M := M) wireTag13False.compile wireTag13False.compile_isSL
      (slice_ite_else hSlice4) r3
    have hF_out := hF.1
    generalize (wireTag13False.compile.evalSL r3).1 = r4 at hF_run hF_out
    generalize (wireTag13False.compile.evalSL r3).2 = c4 at hF_run hcF
    refine ⟨r4, 1 + c4, srun_ite_false hSlice4 hcond hF_run, ?_, ?_⟩
    · rw [hF_out, hF_den]
      have hsw : satWire N h.val g.val = decide (gateTag W h.val = 0 ∧ gatePay W h.val = 0) := by
        unfold satWire; dsimp only; rw [show gateTag (satW N) g.val = 13 from hg13]; simp only [W, g0, g1] at hc ⊢; rw [if_neg hc]
      rw [hsw]
    · omega

private theorem progWireTag13Stage1_isSL : progWireTag13Stage1.isSL = true := by decide

private theorem progWireTag13Stage1_eval (N W g0 g1 : ℕ) (r : Fin 48 → ℕ)
    (hW : W = satW N) (hg0W : g0 < 2 ^ W) (hg1W : g1 < 2 ^ W)
    (hr3 : r ⟨3, by decide⟩ = W) (hr16 : r ⟨16, by decide⟩ = g0) (hr17 : r ⟨17, by decide⟩ = g1) :
    let res := progWireTag13Stage1.evalSL r
    res.1 ⟨29, by decide⟩ = g1 ∧ res.1 ⟨30, by decide⟩ = Nat.clog 2 (g0 + 2) ∧
    res.1 ⟨31, by decide⟩ = 0 ∧ res.1 ⟨28, by decide⟩ = (if g1 < W then 1 else 0) ∧
    (∀ k : Fin 48, k.val < 28 → res.1 k = r k) ∧ res.2 ≤ 15 * W + 30 := by
  subst hW
  have hlW : Nat.log2 (satW N) ≤ satW N := log2_le_of_lt_pow (satW_lt_two_pow (satW N))
  have hlg0 : Nat.log2 g0 ≤ satW N := log2_le_of_lt_pow hg0W
  have hlg1 : Nat.log2 g1 ≤ satW N := log2_le_of_lt_pow hg1W
  have hlg0p1 : Nat.log2 (g0 + 1) ≤ satW N := by
    by_cases h0 : g0 + 1 < 2 ^ satW N
    · exact log2_le_of_lt_pow h0
    · have heq : g0 + 1 = 2 ^ satW N := by omega
      rw [heq, Nat.log2_two_pow]
  have hclog_eq : Nat.log2 (g0 + 1) + 1 = Nat.clog 2 (g0 + 2) := (satPadLen_clog_eq g0).symm
  have h0l : Nat.log2 0 = 0 := by decide
  have hllog : Nat.log2 (Nat.log2 (g0 + 1)) ≤ satW N := (log2_le_of_le hlg0p1).trans hlW
  simp only [progWireTag13Stage1, SProg.evalSL, SProg.instrs, SProg.seqList, List.map,
    execNonCtrl, DLogInstr.cost, Function.update_self,
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨30, by decide⟩),
    Function.update_of_ne (by decide : (⟨3, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩),
    Function.update_of_ne (by decide : (⟨16, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨30, by decide⟩),
    Function.update_of_ne (by decide : (⟨17, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩),
    Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨30, by decide⟩),
    Function.update_of_ne (by decide : (⟨29, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩),
    Function.update_of_ne (by decide : (⟨30, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    Function.update_of_ne (by decide : (⟨30, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩),
    Function.update_of_ne (by decide : (⟨31, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
    hr3, hr16, hr17]
  refine ⟨trivial, hclog_eq, trivial, trivial, fun k hk => ?_, by omega⟩
  repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]

private theorem progWireTag13_run {prog : List (DLogInstr 48)} {base : ℕ}
    (N : ℕ) (h g : Fin (satCircuit N).size)
    (r : Fin 48 → ℕ) (hEnv : WireEnvOK N h g r)
    (hg13 : gateTag (satW N) g.val = 13)
    (hSlice : SliceAt ⟨48, by decide, prog⟩ base (progWireTag13.compile base)) :
    ∃ (r' : Fin 48 → ℕ) (cost : ℕ), SRun ⟨48, by decide, prog⟩ base progWireTag13 r r' cost ∧
      r' ⟨28, by decide⟩ = (if satWire N h.val g.val then 1 else 0) ∧
      cost ≤ 3000 * satW N + 15000 := by
  let M : DLogTimeMachine := ⟨48, by decide, prog⟩
  set W := satW N
  set g0 := getField W (gatePay W g.val) 0
  set g1 := getField W (gatePay W g.val) 1
  have hW5 := satW_ge_five N
  have hr0 : r ⟨0, by decide⟩ = N := hEnv.1
  have hr3 : r ⟨3, by decide⟩ = W := hEnv.2.2.2.1
  have hr16 : r ⟨16, by decide⟩ = g0 := hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hr17 : r ⟨17, by decide⟩ = g1 := hEnv.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.2.1
  have hg0W : g0 < 2 ^ W := getField_lt W _ 0
  have hg1W : g1 < 2 ^ W := getField_lt W _ 1
  have hclog_le : Nat.clog 2 (g0 + 2) ≤ W + 1 := by
    rw [satPadLen_clog_eq g0]
    have hlg0p1 : Nat.log2 (g0 + 1) ≤ W := by
      by_cases h0 : g0 + 1 < 2 ^ W
      · exact log2_le_of_lt_pow h0
      · have heq : g0 + 1 = 2 ^ W := by omega
        rw [heq, Nat.log2_two_pow]
    omega
  unfold progWireTag13 at hSlice ⊢
  -- Stage 1
  have hs1_ex : ∃ (r1 : Fin 48 → ℕ) (c1 : ℕ), SRun M base progWireTag13Stage1 r r1 c1 ∧
      r1 ⟨29, by decide⟩ = g1 ∧ r1 ⟨30, by decide⟩ = Nat.clog 2 (g0 + 2) ∧
      r1 ⟨31, by decide⟩ = 0 ∧ r1 ⟨28, by decide⟩ = (if g1 < W then 1 else 0) ∧
      (∀ k : Fin 48, k.val < 28 → r1 k = r k) ∧ c1 ≤ 15 * W + 30 :=
    ⟨_, _, srun_evalSL (M := M) progWireTag13Stage1 progWireTag13Stage1_isSL hSlice.append_left r,
      progWireTag13Stage1_eval N W g0 g1 r rfl hg0W hg1W hr3 hr16 hr17⟩
  obtain ⟨r1, c1, hs1_run, hr1_spec⟩ := hs1_ex
  -- Stage 2: multiplication loop
  set b2 := base + (progWireTag13Stage1.compile base).length
  have hSlice2 := hSlice.append_right
  have hs2_slice : SliceAt M b2 (progWireTag13Stage2.compile b2) := hSlice2.append_left
  have hs2_ex : ∃ (r2 : Fin 48 → ℕ) (c2 : ℕ), SRun M b2 progWireTag13Stage2 r1 r2 c2 ∧
      r2 ⟨28, by decide⟩ = (if g1 < W then 1 else 0) ∧
      r2 ⟨31, by decide⟩ = (if g1 < W then g1 * Nat.clog 2 (g0 + 2) else 0) ∧
      (∀ k : Fin 48, k.val < 28 → r2 k = r k) ∧
      c2 ≤ 105 * W + 20 := by
    unfold progWireTag13Stage2 at hs2_slice ⊢
    by_cases hg1ltW : g1 < W
    · have hcond : r1 ⟨28, by decide⟩ ≠ 0 := by rw [hr1_spec.2.2.2.1, if_pos hg1ltW]; decide
      have hlogc : Nat.log2 (r1 ⟨28, by decide⟩) = 0 := by rw [hr1_spec.2.2.2.1, if_pos hg1ltW]; decide
      set K := Nat.log2 W + 1
      have hWltK : W < 2 ^ K := self_lt_two_pow_log2_succ W
      have hA : r1 ⟨29, by decide⟩ < 2 ^ K := by rw [hr1_spec.1]; omega
      have hB : r1 ⟨30, by decide⟩ < 2 ^ (K + 1) := by
        rw [hr1_spec.2.1, pow_succ']; omega
      have hSum : r1 ⟨31, by decide⟩ + r1 ⟨29, by decide⟩ * r1 ⟨30, by decide⟩ < 2 ^ (K + (K + 1)) := by
        rw [hr1_spec.2.2.1, Nat.zero_add, pow_add]
        exact Nat.mul_lt_mul'' hA hB
      have hne1 : (⟨29, by decide⟩ : Fin 48) ≠ ⟨30, by decide⟩ := by decide
      have hne2 : (⟨29, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩ := by decide
      have hne3 : (⟨29, by decide⟩ : Fin 48) ≠ ⟨32, by decide⟩ := by decide
      have hne4 : (⟨30, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩ := by decide
      have hne5 : (⟨30, by decide⟩ : Fin 48) ≠ ⟨32, by decide⟩ := by decide
      have hne6 : (⟨31, by decide⟩ : Fin 48) ≠ ⟨32, by decide⟩ := by decide
      obtain ⟨r2, c2, hmul, hacc, _, hpres, hcmul⟩ :=
        progMulLoop_run hne1 hne2 hne3 hne4 hne5 hne6
          (slice_ite_then hs2_slice) K (K + 1) r1 hA hB hSum
      have hcost_mul : c2 ≤ 100 * W + 1 := by
        have h1 : K * (8 * (K + (K + 1)) + 20) = (Nat.log2 W + 1) * (16 * Nat.log2 W + 44) := by
          dsimp only [K]; ring
        have h2 := mulLoop_cost_le (Nat.log2 W)
        have h3 : 2 ^ Nat.log2 W ≤ W := two_pow_log2_le_self (by omega)
        omega
      refine ⟨r2, _, srun_ite_true hs2_slice hcond hmul, ?_, ?_, ?_, by omega⟩
      · have h28_1 : (⟨28, by decide⟩ : Fin 48) ≠ ⟨29, by decide⟩ := by decide
        have h28_2 : (⟨28, by decide⟩ : Fin 48) ≠ ⟨30, by decide⟩ := by decide
        have h28_3 : (⟨28, by decide⟩ : Fin 48) ≠ ⟨31, by decide⟩ := by decide
        have h28_4 : (⟨28, by decide⟩ : Fin 48) ≠ ⟨32, by decide⟩ := by decide
        rw [hpres (⟨28, by decide⟩ : Fin 48) h28_1 h28_2 h28_3 h28_4, hr1_spec.2.2.2.1]
      · rw [hacc, hr1_spec.2.2.1, Nat.zero_add, hr1_spec.1, hr1_spec.2.1, if_pos hg1ltW]
      · intro k hk
        rw [hpres k (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
            (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
            (by intro heq; have := congrArg Fin.val heq; simp at this; omega)
            (by intro heq; have := congrArg Fin.val heq; simp at this; omega),
          hr1_spec.2.2.2.2.1 k hk]
    · have hcond : r1 ⟨28, by decide⟩ = 0 := by rw [hr1_spec.2.2.2.1, if_neg hg1ltW]
      refine ⟨r1, 1 + 0, srun_ite_false hs2_slice hcond (srun_nop (M := M) r1),
        hr1_spec.2.2.2.1, by rw [hr1_spec.2.2.1, if_neg hg1ltW], hr1_spec.2.2.2.2.1, by omega⟩
  obtain ⟨r2, c2, hs2_run, hr2_28, hr2_31, hr2_env, hc2⟩ := hs2_ex
  -- Stage 3
  set b3 := b2 + (progWireTag13Stage2.compile b2).length
  have hSlice3 := hSlice2.append_right
  have hr2_0 : r2 ⟨0, by decide⟩ = N := (hr2_env ⟨0, by decide⟩ (by decide)).trans hr0
  have hr2_3 : r2 ⟨3, by decide⟩ = W := (hr2_env ⟨3, by decide⟩ (by decide)).trans hr3
  have hr2_16 : r2 ⟨16, by decide⟩ = g0 := (hr2_env ⟨16, by decide⟩ (by decide)).trans hr16
  have hr2_17 : r2 ⟨17, by decide⟩ = g1 := (hr2_env ⟨17, by decide⟩ (by decide)).trans hr17
  have hs3_ex : ∃ (r3 : Fin 48 → ℕ) (c3 : ℕ), SRun M b3 progWireTag13Stage3 r2 r3 c3 ∧
      r3 ⟨28, by decide⟩ =
        (if 1 ≤ g1 ∧ 2 * g0 + g1 + 3 ≤ N ∧ N - (2 * g0 + g1 + 3) = satPadLen g0 g1 then 1 else 0) ∧
      (∀ k : Fin 48, k.val < 28 → r3 k = r k) ∧
      c3 ≤ 50 * W + 100 :=
    ⟨_, _, srun_evalSL (M := M) progWireTag13Stage3 progWireTag13Stage3_isSL hSlice3.append_left r2,
      progWireTag13Stage3_eval N W g0 g1 r r2 rfl hg0W hg1W hr2_0 hr2_3 hr2_16 hr2_17 hr2_28 hr2_31 hr2_env⟩
  obtain ⟨r3, c3, hs3_run, hr3_28, hr3_env, hc3_le⟩ := hs3_ex
  -- Stage 4: dispatch to wireTag13True / wireTag13False
  set b4 := b3 + (progWireTag13Stage3.compile b3).length
  have hSlice4 : SliceAt M b4 (progWireTag13Stage4.compile b4) := hSlice3.append_right
  have hEnv3 : WireEnvOK N h g r3 := hEnv.congr hr3_env
  obtain ⟨r4, c4, hs4_run, hr4_28, hc4⟩ :=
    progWireTag13Stage4_run N h g r3 hEnv3 hg13 hr3_28 hSlice4
  have hc1_le := hr1_spec.2.2.2.2.2
  exact ⟨r4, c1 + (c2 + (c3 + c4)),
    srun_seq hs1_run (srun_seq hs2_run (srun_seq hs3_run hs4_run)),
    hr4_28, by omega⟩

private theorem satWire_uniform (N : ℕ) (h g : Fin (satCircuit N).size) :
    satWireMachine.ComputesWithin N h.val g.val
      (if (satCircuit N).wire h g then 1 else 0) (logSpaceBound 2000000 N) := by
  let r0 : Fin 48 → ℕ := initRegs 48 N h.val g.val
  have hSlice0 : SliceAt satWireMachine 0 (satWireProg.compile 0) := by
    unfold satWireMachine; exact SliceAt.of_toMachine (by decide) satWireProg
  have hW_le := satW_le_three_L N
  -- Stage 1: wireInitProg
  have hinit_run := srun_evalSL (M := satWireMachine) wireInitProg wireInitProg_isSL hSlice0.append_left r0
  have hinit := wireInitProg_eval N h g
  set r1 := (wireInitProg.evalSL r0).1
  set c1 := (wireInitProg.evalSL r0).2
  have hEnv1 : WireEnvOK N h g r1 := hinit.1
  -- Stage 2: check gTag == 13
  have hSlice2 := hSlice0.append_right
  set pChk : SProg 48 := SProg.instrs [
      .loadConst ⟨28, by decide⟩ 13,
      .eq ⟨28, by decide⟩ ⟨8, by decide⟩ ⟨28, by decide⟩
    ]
  have hchk_run := srun_evalSL (M := satWireMachine) pChk (by decide) hSlice2.append_left r1
  set r2 := (pChk.evalSL r1).1
  set c2 := (pChk.evalSL r1).2
  have hr2_28 : r2 ⟨28, by decide⟩ = (if gateTag (satW N) g.val = 13 then 1 else 0) := by
    have hr1_8 : r1 8 = gateTag (satW N) g.val := hEnv1.2.2.2.2.2.2.2.2.1
    simp [r2, pChk, SProg.evalSL, SProg.instrs, SProg.seqList, execNonCtrl, hr1_8]
  have hr2_env : ∀ k : Fin 48, k.val < 28 → r2 k = r1 k := fun k hk => by
    simp only [r2, pChk, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl]
    repeat rw [Function.update_of_ne (by intro heq; have := congrArg Fin.val heq; simp at this; omega)]
  have hEnv2 : WireEnvOK N h g r2 := hEnv1.congr hr2_env
  have hc2 : c2 ≤ 20 := by
    have hgt : Nat.log2 (gateTag (satW N) g.val) ≤ 5 :=
      log2_le_of_lt_pow (lt_trans (gateTag_lt g.isLt) (by decide : satNumTags < 2 ^ 5))
    have h13 : Nat.log2 13 = 3 := by decide
    simp only [c2, pChk, SProg.evalSL, SProg.instrs, SProg.seqList, List.map, execNonCtrl,
      DLogInstr.cost, Function.update_self,
      Function.update_of_ne (by decide : (⟨8, by decide⟩ : Fin 48) ≠ ⟨28, by decide⟩),
      hEnv1.2.2.2.2.2.2.2.2.1]
    omega
  -- Stage 3: dispatch
  have hSlice3 := hSlice2.append_right
  have hSlice3a := hSlice3.append_left
  have hSlice4 := hSlice3.append_right
  by_cases hg13 : gateTag (satW N) g.val = 13
  · have hcond : r2 ⟨28, by decide⟩ ≠ 0 := by rw [hr2_28, if_pos hg13]; decide
    have hlogc : Nat.log2 (r2 ⟨28, by decide⟩) = 0 := by rw [hr2_28, if_pos hg13]; decide
    obtain ⟨r3, c3, hr3_run, hr3_28, hc3⟩ :=
      progWireTag13_run (prog := satWireProg.compile 0 ++ [.halt]) N h g r2 hEnv2 hg13 (slice_ite_then hSlice3a)
    have hcopy := srun_instr (M := satWireMachine) (.copy ⟨0, by decide⟩ ⟨28, by decide⟩) rfl hSlice4 r3
    have hl28 : Nat.log2 (r3 ⟨28, by decide⟩) = 0 := by rw [hr3_28]; split_ifs <;> decide
    apply toMachine_computesWithin (by decide) satWireProg
      (srun_seq hinit_run (srun_seq hchk_run (srun_seq (srun_ite_true hSlice3a hcond hr3_run) hcopy)))
    · simp only [execNonCtrl, Function.update_self, satCircuit]
      exact hr3_28
    · change c1 + (c2 + (Nat.log2 (r2 ⟨28, by decide⟩) + 1 + (c3 + 1) + (Nat.log2 (r3 ⟨28, by decide⟩) + 1))) ≤
        2000000 * (Nat.clog 2 (N + 2) + 1)
      rw [hlogc, hl28]
      have hc1 : c1 ≤ 2500 * (Nat.clog 2 (N + 2) + 1) := hinit.2
      omega
  · have hcond : r2 ⟨28, by decide⟩ = 0 := by rw [hr2_28, if_neg hg13]
    have hdis_run := srun_evalSL (M := satWireMachine) wireDispatchNon13.compile
      wireDispatchNon13.compile_isSL (slice_ite_else hSlice3a) r2
    have hdis := BExpr.evalSL_spec wireDispatchNon13 wireDispatchNon13_ok r2 hEnv2
    set r3 := (wireDispatchNon13.compile.evalSL r2).1
    have hr3_28 : r3 ⟨28, by decide⟩ = (if satWire N h.val g.val then 1 else 0) := by
      dsimp only [r3]; rw [hdis.1, wireDispatchNon13_denote hEnv2 hg13]
    have hcopy := srun_instr (M := satWireMachine) (.copy ⟨0, by decide⟩ ⟨28, by decide⟩) rfl hSlice4 r3
    have hl28 : Nat.log2 (r3 ⟨28, by decide⟩) = 0 := by rw [hr3_28]; split_ifs <;> decide
    have hsz : wireDispatchNon13.size ≤ 800 := by decide
    apply toMachine_computesWithin (by decide) satWireProg
      (srun_seq hinit_run (srun_seq hchk_run (srun_seq (srun_ite_false hSlice3a hcond hdis_run) hcopy)))
    · simp only [execNonCtrl, Function.update_self, satCircuit]
      exact hr3_28
    · change c1 + (c2 + (1 + (wireDispatchNon13.compile.evalSL r2).2 + (Nat.log2 (r3 ⟨28, by decide⟩) + 1))) ≤
        2000000 * (Nat.clog 2 (N + 2) + 1)
      rw [hl28]
      have hc1 : c1 ≤ 2500 * (Nat.clog 2 (N + 2) + 1) := hinit.2
      have hc3 := hdis.2.2
      have hLpos := clog2_pos N
      nlinarith

/-! ### Section 5e: Polynomial Bounds and `f_SAT_in_DLOGTIMEUniformAC0` -/

private theorem satCircuit_maxOut_le (N : ℕ) :
    (satCircuit N).maxOut ≤ 1 * (N + 1) ^ 1 := by
  simp [satCircuit]

/-- The DLOGTIME-uniform `AC^0` circuit family computing `f_SAT`. -/
def satAC0Family : DLOGTIMEUniformAC0Family where
  D := 12
  circuits := satCircuit
  sizeC := satNumTags * 32 ^ 14
  sizeK := 14
  size_le := satCircuit_size_le
  outC := 1
  outK := 1
  maxOut_le := satCircuit_maxOut_le
  K := 2000000
  sizeMachine := satSizeMachine
  maxOutMachine := satMaxOutMachine
  kindTagMachine := satKindTagMachine
  inputPosMachine := satInputPosMachine
  layerMachine := satLayerMachine
  wireMachine := satWireMachine
  valGateMachine := satValGateMachine
  maskGateMachine := satMaskGateMachine
  size_uniform := fun N => (satSize_uniform N).mono (by unfold logSpaceBound; omega)
  maxOut_uniform := fun N => (satMaxOut_uniform N).mono (by unfold logSpaceBound; omega)
  kindTag_uniform := fun N g => (satKindTag_uniform N g).mono (by unfold logSpaceBound; omega)
  inputPos_uniform := fun N g => (satInputPos_uniform N g).mono (by unfold logSpaceBound; omega)
  layer_uniform := fun N g => (satLayer_uniform N g).mono (by unfold logSpaceBound; omega)
  wire_uniform := fun N h g => satWire_uniform N h g
  valGate_uniform := fun N i => (satOutGate_uniform 24 (by decide) N i).mono (by unfold logSpaceBound; omega)
  maskGate_uniform := fun N i => (satOutGate_uniform 25 (by decide) N i).mono (by unfold logSpaceBound; omega)

/-- `f_SAT` is computable by a DLOGTIME-uniform `AC^0` circuit family (depth 12). -/
theorem f_SAT_in_DLOGTIMEUniformAC0 : InDLOGTIMEUniformAC0 f_SAT :=
  ⟨satAC0Family, satCircuit_eval⟩

end Mathproof.FortnowGrochow
