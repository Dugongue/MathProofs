/-!
# Verification Appendix for GrammarCanonizationMonoidCrossovers

Standalone Lean 4.33.0 verification (no external dependencies, zero `sorry`) of:
1. Acyclic binary straight-line grammar distinct-substring bound `|S_m(g)| ≤ r * (m - 1)`.
2. Exact length identity `|(lexConcat m)| = m * 2 ^ m` and polynomial upper bound
   `|(lexConcat (mParam d n))| ≤ ((d + 1) * 2 ^ (d + 1)) * (n + 2) ^ (d + 1)`.
3. Polynomial gap `C * (n + 2) ^ k < concatCount g` for `n ≥ C * (k + 2)` (Theorem 1).
4. Stride-8 clock-code lower bound: for any clock sequence `τ : Nat → Bool`, any acyclic
   grammar whose output contains `clockEncode τ (lexConcat m)` (with `B_{t,b} = 1100t0b0`
   from `CanonizationExtensions/TwoGeneratorMonoids.md` §6) has
   `2 ^ m ≤ concatCount g * (8 * m - 1)` (Theorem 2).
-/

namespace GrammarCanonizationMonoidCrossovers

/-! ## 1. Duplicate-Free Lists and Subset Cardinality -/

def Nodup {α : Type} : List α → Prop
  | [] => True
  | a :: l => a ∉ l ∧ Nodup l

theorem nodup_cons {α : Type} {a : α} {l : List α} :
    Nodup (a :: l) ↔ a ∉ l ∧ Nodup l := Iff.rfl

theorem nodup_of_filter {α : Type} (p : α → Bool) :
    ∀ {l : List α}, Nodup l → Nodup (l.filter p)
  | [], _ => trivial
  | a :: l, ⟨ha, hl⟩ => by
    simp only [List.filter]
    cases hp : p a
    · exact nodup_of_filter p hl
    · refine ⟨?_, nodup_of_filter p hl⟩
      intro hmem
      exact ha (List.mem_filter.mp hmem).1

def dedup {α : Type} [DecidableEq α] : List α → List α
  | [] => []
  | a :: l => a :: (dedup l).filter (fun x => decide (x ≠ a))

theorem mem_dedup {α : Type} [DecidableEq α] :
    ∀ {l : List α} {x : α}, x ∈ dedup l ↔ x ∈ l
  | [], x => by simp [dedup]
  | a :: l, x => by
    simp only [dedup, List.mem_cons, List.mem_filter, decide_eq_true_eq]
    constructor
    · rintro (rfl | ⟨hx, _⟩)
      · exact Or.inl rfl
      · exact Or.inr (mem_dedup.mp hx)
    · rintro (rfl | hx)
      · exact Or.inl rfl
      · by_cases hxa : x = a
        · exact Or.inl hxa
        · exact Or.inr ⟨mem_dedup.mpr hx, hxa⟩

theorem nodup_dedup {α : Type} [DecidableEq α] :
    ∀ (l : List α), Nodup (dedup l)
  | [] => trivial
  | a :: l => by
    simp only [dedup, nodup_cons]
    refine ⟨?_, nodup_of_filter _ (nodup_dedup l)⟩
    intro hmem
    have h := (List.mem_filter.mp hmem).2
    simp at h

def eraseFirst {α : Type} [DecidableEq α] (a : α) : List α → List α
  | [] => []
  | b :: l => if b = a then l else b :: eraseFirst a l

theorem mem_eraseFirst_of_ne {α : Type} [DecidableEq α] {a x : α}
    (hne : x ≠ a) : ∀ {l : List α}, x ∈ l → x ∈ eraseFirst a l
  | [], h => nomatch h
  | b :: l, h => by
    simp only [eraseFirst]
    split
    · rename_i hba
      rcases List.mem_cons.mp h with rfl | hl
      · exact absurd hba hne
      · exact hl
    · rcases List.mem_cons.mp h with rfl | hl
      · exact List.mem_cons_self
      · exact List.mem_cons_of_mem b (mem_eraseFirst_of_ne hne hl)

theorem length_eraseFirst_of_mem {α : Type} [DecidableEq α] {a : α} :
    ∀ {l : List α}, a ∈ l → (eraseFirst a l).length + 1 = l.length
  | [], h => nomatch h
  | b :: l, h => by
    simp only [eraseFirst]
    split
    · simp
    · rename_i hba
      rcases List.mem_cons.mp h with rfl | hl
      · exact absurd rfl hba
      · simp only [List.length_cons]
        have ih := length_eraseFirst_of_mem hl
        omega

theorem nodup_length_le_of_subset {α : Type} [DecidableEq α] :
    ∀ {l m : List α}, Nodup l → (∀ x, x ∈ l → x ∈ m) → l.length ≤ m.length
  | [], _, _, _ => Nat.zero_le _
  | a :: l, m, ⟨ha, hl⟩, hsub => by
    have ham : a ∈ m := hsub a List.mem_cons_self
    have hsub' : ∀ x, x ∈ l → x ∈ eraseFirst a m := by
      intro x hx
      have hne : x ≠ a := fun h => ha (h ▸ hx)
      exact mem_eraseFirst_of_ne hne (hsub x (List.mem_cons_of_mem a hx))
    have ih := nodup_length_le_of_subset hl hsub'
    have hlen := length_eraseFirst_of_mem ham
    simp only [List.length_cons]
    omega

theorem nodup_map_of_inj {α β : Type} {f : α → β} (hinj : ∀ x y, f x = f y → x = y) :
    ∀ {l : List α}, Nodup l → Nodup (l.map f)
  | [], _ => trivial
  | a :: l, ⟨ha, hl⟩ => by
    simp only [List.map_cons, nodup_cons]
    refine ⟨?_, nodup_map_of_inj hinj hl⟩
    intro hmem
    rcases List.mem_map.mp hmem with ⟨x, hx, hfx⟩
    exact ha (hinj x a hfx ▸ hx)

theorem nodup_append {α : Type} :
    ∀ {l1 l2 : List α}, Nodup l1 → Nodup l2 → (∀ x, x ∈ l1 → x ∉ l2) → Nodup (l1 ++ l2)
  | [], _, _, h2, _ => h2
  | a :: l1, l2, ⟨ha, h1⟩, h2, hdisj => by
    simp only [List.cons_append, nodup_cons]
    refine ⟨?_, nodup_append h1 h2 (fun x hx => hdisj x (List.mem_cons_of_mem a hx))⟩
    intro hmem
    rcases List.mem_append.mp hmem with h1' | h2'
    · exact ha h1'
    · exact hdisj a List.mem_cons_self h2'

/-! ## 2. Substrings and Single-Join Bound -/

def IsSubstring {α : Type} (s w : List α) : Prop :=
  ∃ p q : List α, p ++ s ++ q = w

theorem isSubstring_trans {α : Type} {a b c : List α}
    (hab : IsSubstring a b) (hbc : IsSubstring b c) : IsSubstring a c := by
  rcases hab with ⟨p1, q1, rfl⟩
  rcases hbc with ⟨p2, q2, rfl⟩
  exact ⟨p2 ++ p1, q1 ++ q2, by simp [List.append_assoc]⟩

theorem isSubstring_flatten_of_mem {α : Type} {w : List α} :
    ∀ {L : List (List α)}, w ∈ L → IsSubstring w L.flatten
  | [], h => nomatch h
  | x :: xs, h => by
    rcases List.mem_cons.mp h with rfl | hmem
    · exact ⟨[], xs.flatten, by simp⟩
    · rcases isSubstring_flatten_of_mem hmem with ⟨p, q, hpq⟩
      exact ⟨x ++ p, q, by simp [List.flatten_cons, ← hpq, List.append_assoc]⟩

def substringsOfLen (m : Nat) (w : List Bool) : List (List Bool) :=
  if m ≤ w.length then
    (List.range (w.length - m + 1)).map (fun i => (w.drop i).take m)
  else
    []

theorem mem_substringsOfLen_iff {m : Nat} {w s : List Bool} :
    s ∈ substringsOfLen m w ↔ s.length = m ∧ IsSubstring s w := by
  constructor
  · intro hs
    unfold substringsOfLen at hs
    split at hs
    · rename_i hle
      rcases List.mem_map.mp hs with ⟨i, hi, rfl⟩
      have hi' : i < w.length - m + 1 := List.mem_range.mp hi
      constructor
      · simp [List.length_take, List.length_drop]; omega
      · refine ⟨w.take i, w.drop (i + m), ?_⟩
        have h1 : (w.drop i).take m ++ w.drop (i + m) = w.drop i := by
          have hdrop : w.drop (i + m) = (w.drop i).drop m := by rw [List.drop_drop]
          rw [hdrop, List.take_append_drop]
        rw [List.append_assoc, h1, List.take_append_drop]
    · simp at hs
  · rintro ⟨hslen, p, q, hpq⟩
    have hwlen : w.length = p.length + m + q.length := by
      rw [← hpq, List.length_append, List.length_append, hslen]
    unfold substringsOfLen
    rw [if_pos (by omega)]
    refine List.mem_map.mpr ⟨p.length, List.mem_range.mpr (by omega), ?_⟩
    rw [← hpq, List.append_assoc, List.drop_left, List.take_left' hslen]

def allSubstrings (m : Nat) (words : List (List Bool)) : List (List Bool) :=
  dedup (words.flatMap (substringsOfLen m))

theorem mem_allSubstrings_iff {m : Nat} {words : List (List Bool)} {s : List Bool} :
    s ∈ allSubstrings m words ↔ ∃ w ∈ words, s.length = m ∧ IsSubstring s w := by
  simp only [allSubstrings, mem_dedup, List.mem_flatMap, mem_substringsOfLen_iff]

def crossSubstring (m : Nat) (u v : List Bool) (k : Nat) : List Bool :=
  u.drop (u.length - k) ++ v.take (m - k)

def crossCandidates (m : Nat) (u v : List Bool) : List (List Bool) :=
  (List.range (m - 1)).map (fun t => crossSubstring m u v (t + 1))

theorem mem_substringsOfLen_append_or_cross {m : Nat} {u v s : List Bool}
    (hs : s ∈ substringsOfLen m (u ++ v)) :
    s ∈ substringsOfLen m u ∨ s ∈ substringsOfLen m v ∨ s ∈ crossCandidates m u v := by
  unfold substringsOfLen at hs
  split at hs
  · rename_i hle
    rcases List.mem_map.mp hs with ⟨i, hi, rfl⟩
    have hi' : i < (u ++ v).length - m + 1 := List.mem_range.mp hi
    rw [List.length_append] at hle hi'
    by_cases h1 : i + m ≤ u.length
    · left
      unfold substringsOfLen
      rw [if_pos (by omega)]
      refine List.mem_map.mpr ⟨i, List.mem_range.mpr (by omega), ?_⟩
      have hdrop : (u ++ v).drop i = u.drop i ++ v := by
        rw [List.drop_append]
        have hz : i - u.length = 0 := by omega
        rw [hz, List.drop_zero]
      rw [hdrop, List.take_append]
      have hlen : (u.drop i).length = u.length - i := List.length_drop
      have hz : m - (u.drop i).length = 0 := by omega
      rw [hz, List.take_zero, List.append_nil]
    · by_cases h2 : u.length ≤ i
      · right; left
        unfold substringsOfLen
        rw [if_pos (by omega)]
        refine List.mem_map.mpr ⟨i - u.length, List.mem_range.mpr (by omega), ?_⟩
        rw [List.drop_append, List.drop_of_length_le h2, List.nil_append]
      · right; right
        unfold crossCandidates
        refine List.mem_map.mpr ⟨u.length - i - 1, List.mem_range.mpr (by omega), ?_⟩
        have hk : u.length - i - 1 + 1 = u.length - i := by omega
        rw [hk]
        unfold crossSubstring
        have hsub : u.length - (u.length - i) = i := by omega
        have hdrop : (u ++ v).drop i = u.drop i ++ v := by
          rw [List.drop_append]
          have hz : i - u.length = 0 := by omega
          rw [hz, List.drop_zero]
        have hlen : (u.drop i).length = u.length - i := List.length_drop
        have htake : (u.drop i).take m = u.drop i := List.take_of_length_le (by omega)
        rw [hsub, hdrop, List.take_append, htake, hlen]
  · simp at hs

theorem single_join_union_bound (m : Nat) (words : List (List Bool)) (u v : List Bool)
    (hu : u ∈ words) (hv : v ∈ words) :
    (allSubstrings m (words ++ [u ++ v])).length ≤ (allSubstrings m words).length + (m - 1) := by
  have hsub : ∀ s, s ∈ allSubstrings m (words ++ [u ++ v]) →
      s ∈ allSubstrings m words ++ crossCandidates m u v := by
    intro s hs
    rw [mem_allSubstrings_iff] at hs
    rcases hs with ⟨w, hw, hslen, hsw⟩
    rw [List.mem_append] at hw
    rcases hw with hw_old | hw_new
    · exact List.mem_append_left _ (mem_allSubstrings_iff.mpr ⟨w, hw_old, hslen, hsw⟩)
    · have hw_eq : w = u ++ v := List.mem_singleton.mp hw_new
      subst hw_eq
      rcases mem_substringsOfLen_append_or_cross (mem_substringsOfLen_iff.mpr ⟨hslen, hsw⟩)
        with hsu | hsv | hsc
      · rcases mem_substringsOfLen_iff.mp hsu with ⟨hlen', hsub'⟩
        exact List.mem_append_left _ (mem_allSubstrings_iff.mpr ⟨u, hu, hlen', hsub'⟩)
      · rcases mem_substringsOfLen_iff.mp hsv with ⟨hlen', hsub'⟩
        exact List.mem_append_left _ (mem_allSubstrings_iff.mpr ⟨v, hv, hlen', hsub'⟩)
      · exact List.mem_append_right _ hsc
  calc (allSubstrings m (words ++ [u ++ v])).length
      ≤ (allSubstrings m words ++ crossCandidates m u v).length :=
        nodup_length_le_of_subset (nodup_dedup _) hsub
    _ = (allSubstrings m words).length + (crossCandidates m u v).length := List.length_append
    _ = (allSubstrings m words).length + (m - 1) := by simp [crossCandidates]

/-! ## 3. Acyclic Straight-Line Grammars -/

inductive Rule where
  | bit (b : Bool)
  | concat (i j : Nat)
deriving DecidableEq, Repr

def Rule.ValidAt (k : Nat) : Rule → Prop
  | .bit _ => True
  | .concat i j => i < k ∧ j < k

def Acyclic (g : List Rule) : Prop :=
  ∀ (k : Nat) (hk : k < g.length), (g[k]'hk).ValidAt k

def Rule.isConcat : Rule → Bool
  | .bit _ => false
  | .concat _ _ => true

def concatCount (g : List Rule) : Nat :=
  (g.filter Rule.isConcat).length

def evalRule (prev : List (List Bool)) : Rule → List Bool
  | .bit b => [b]
  | .concat i j => prev.getD i [] ++ prev.getD j []

def outputsAux (acc : List (List Bool)) : List Rule → List (List Bool)
  | [] => acc
  | r :: rs => outputsAux (acc ++ [evalRule acc r]) rs

def outputs (g : List Rule) : List (List Bool) :=
  outputsAux [] g

def grammarSubstrings (m : Nat) (g : List Rule) : List (List Bool) :=
  allSubstrings m (outputs g)

theorem outputsAux_append (acc : List (List Bool)) (g1 g2 : List Rule) :
    outputsAux acc (g1 ++ g2) = outputsAux (outputsAux acc g1) g2 := by
  induction g1 generalizing acc with
  | nil => rfl
  | cons r rs ih => exact ih _

theorem length_outputsAux (acc : List (List Bool)) (g : List Rule) :
    (outputsAux acc g).length = acc.length + g.length := by
  induction g generalizing acc with
  | nil => simp [outputsAux]
  | cons r rs ih =>
    simp only [outputsAux, ih, List.length_append, List.length_cons, List.length_nil]
    omega

theorem length_outputs (g : List Rule) : (outputs g).length = g.length := by
  unfold outputs; rw [length_outputsAux]; simp

theorem list_snoc_ind {α : Type} {P : List α → Prop}
    (hnil : P []) (hsnoc : ∀ (l : List α) (a : α), P l → P (l ++ [a])) :
    ∀ l : List α, P l := by
  intro l
  have hrev : ∀ r : List α, P r.reverse := by
    intro r
    induction r with
    | nil => exact hnil
    | cons a rs ih => rw [List.reverse_cons]; exact hsnoc rs.reverse a ih
  simpa using hrev l.reverse

theorem grammar_substrings_bound (g : List Rule) (hg : Acyclic g) (m : Nat) (hm : 2 ≤ m) :
    (grammarSubstrings m g).length ≤ concatCount g * (m - 1) := by
  revert hg
  refine list_snoc_ind (P := fun g => Acyclic g → (grammarSubstrings m g).length ≤ concatCount g * (m - 1)) ?_ ?_ g
  · intro _; simp [grammarSubstrings, allSubstrings, outputs, outputsAux, dedup, concatCount]
  · intro g r ih hg
    have hg' : Acyclic g := by
      intro k hk
      have hk' : k < (g ++ [r]).length := by simp; omega
      have hval := hg k hk'
      rwa [List.getElem_append_left hk] at hval
    have hr : r.ValidAt g.length := by
      have hk' : g.length < (g ++ [r]).length := by simp
      have hval := hg g.length hk'
      simpa using hval
    have ih' := ih hg'
    have hout : outputs (g ++ [r]) = outputs g ++ [evalRule (outputs g) r] := by
      unfold outputs; rw [outputsAux_append]; rfl
    cases r with
    | bit b =>
      unfold grammarSubstrings
      rw [hout, evalRule]
      have hsub : substringsOfLen m [b] = [] := by
        unfold substringsOfLen; rw [if_neg (by simp; omega)]
      have heq : allSubstrings m (outputs g ++ [[b]]) = allSubstrings m (outputs g) := by
        unfold allSubstrings
        rw [List.flatMap_append, List.flatMap_cons, List.flatMap_nil, hsub,
            List.append_nil, List.append_nil]
      rw [heq]
      have hcc : concatCount (g ++ [.bit b]) = concatCount g := by
        simp [concatCount, List.filter_append, Rule.isConcat]
      rw [hcc]; exact ih'
    | concat i j =>
      rcases hr with ⟨hi, hj⟩
      have hi_out : i < (outputs g).length := by rw [length_outputs]; exact hi
      have hj_out : j < (outputs g).length := by rw [length_outputs]; exact hj
      have hu : (outputs g).getD i [] ∈ outputs g := by
        have h : (outputs g).getD i [] = (outputs g)[i]'hi_out := by
          simp [List.getD, List.getElem?_eq_getElem hi_out]
        rw [h]; exact List.getElem_mem hi_out
      have hv : (outputs g).getD j [] ∈ outputs g := by
        have h : (outputs g).getD j [] = (outputs g)[j]'hj_out := by
          simp [List.getD, List.getElem?_eq_getElem hj_out]
        rw [h]; exact List.getElem_mem hj_out
      unfold grammarSubstrings
      rw [hout, evalRule]
      have hcc : concatCount (g ++ [.concat i j]) = concatCount g + 1 := by
        simp [concatCount, List.filter_append, List.filter, Rule.isConcat]
      rw [hcc, Nat.succ_mul]
      exact Nat.le_trans (single_join_union_bound m (outputs g) _ _ hu hv)
        (Nat.add_le_add_right ih' (m - 1))

/-! ## 4. Lexicographic Word Concatenation and Stride-8 Clock Code -/

def allWords : Nat → List (List Bool)
  | 0 => [[]]
  | m + 1 => (allWords m).map (false :: ·) ++ (allWords m).map (true :: ·)

def lexConcat (m : Nat) : List Bool :=
  (allWords m).flatten

theorem length_allWords (m : Nat) : (allWords m).length = 2 ^ m := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [allWords, List.length_append, List.length_map, ih, Nat.pow_succ]; omega

theorem mem_allWords_iff {m : Nat} {w : List Bool} :
    w ∈ allWords m ↔ w.length = m := by
  induction m generalizing w with
  | zero => simp [allWords]
  | succ m ih =>
    cases w with
    | nil => simp [allWords]
    | cons b bs => cases b <;> simp [allWords, ih]

theorem nodup_allWords (m : Nat) : Nodup (allWords m) := by
  induction m with
  | zero => simp [allWords, Nodup]
  | succ m ih =>
    unfold allWords
    refine nodup_append
      (nodup_map_of_inj (fun _ _ h => (List.cons.inj h).2) ih)
      (nodup_map_of_inj (fun _ _ h => (List.cons.inj h).2) ih) ?_
    intro x hx1 hx2
    rcases List.mem_map.mp hx1 with ⟨u, _, rfl⟩
    rcases List.mem_map.mp hx2 with ⟨v, _, hv⟩
    cases hv

/-- 8-bit clock block `B_{t, b} = 1100t0b0` from `TwoGeneratorMonoids.md` §6. -/
def clockBlock (t b : Bool) : List Bool :=
  [true, true, false, false, t, false, b, false]

/-- Encode a binary payload `p` using clock `τ` starting at block index `idx`. -/
def clockEncodeAux (idx : Nat) (τ : Nat → Bool) : List Bool → List Bool
  | [] => []
  | b :: bs => clockBlock (τ idx) b ++ clockEncodeAux (idx + 1) τ bs

def clockEncode (τ : Nat → Bool) (p : List Bool) : List Bool :=
  clockEncodeAux 0 τ p

/-- Decode payload bits at offset 6 of each 8-bit block. -/
def decodePayload : List Bool → List Bool
  | _ :: _ :: _ :: _ :: _ :: _ :: b :: _ :: rest => b :: decodePayload rest
  | _ => []

theorem decodePayload_clockEncodeAux (idx : Nat) (τ : Nat → Bool) :
    ∀ (p : List Bool), decodePayload (clockEncodeAux idx τ p) = p
  | [] => rfl
  | b :: bs => by
    simp only [clockEncodeAux, clockBlock, List.cons_append, List.nil_append, decodePayload]
    rw [decodePayload_clockEncodeAux (idx + 1) τ bs]

theorem length_clockEncodeAux (idx : Nat) (τ : Nat → Bool) :
    ∀ (p : List Bool), (clockEncodeAux idx τ p).length = 8 * p.length
  | [] => rfl
  | b :: bs => by
    simp only [clockEncodeAux, clockBlock, List.length_append, List.length_cons, List.length_nil]
    rw [length_clockEncodeAux (idx + 1) τ bs]
    omega

theorem clockEncodeAux_append (idx : Nat) (τ : Nat → Bool) :
    ∀ (p q : List Bool),
      clockEncodeAux idx τ (p ++ q) =
      clockEncodeAux idx τ p ++ clockEncodeAux (idx + p.length) τ q
  | [], q => by simp [clockEncodeAux]
  | b :: bs, q => by
    simp only [List.cons_append, clockEncodeAux, List.length_cons, List.append_assoc]
    rw [clockEncodeAux_append (idx + 1) τ bs q]
    have hidx : idx + 1 + bs.length = idx + (bs.length + 1) := by omega
    rw [hidx]

/-- Every contiguous substring `u` of `p` yields a contiguous length-`8 * u.length`
    substring of `clockEncode τ p` that decodes back to `u`. -/
theorem clockEncode_substring_of_substring (τ : Nat → Bool) {u p : List Bool}
    (hsub : IsSubstring u p) :
    ∃ enc : List Bool, enc.length = 8 * u.length ∧
      IsSubstring enc (clockEncode τ p) ∧ decodePayload enc = u := by
  rcases hsub with ⟨p1, p2, rfl⟩
  refine ⟨clockEncodeAux p1.length τ u, length_clockEncodeAux _ _ _, ?_,
          decodePayload_clockEncodeAux _ _ _⟩
  refine ⟨clockEncodeAux 0 τ p1, clockEncodeAux (p1.length + u.length) τ p2, ?_⟩
  unfold clockEncode
  rw [clockEncodeAux_append, clockEncodeAux_append]
  simp [List.append_assoc, Nat.zero_add]

/-- Theorem 2 (Lean check): For any clock sequence `τ : Nat → Bool` and any `m ≥ 1`,
    if an acyclic grammar `g` has an output containing `clockEncode τ (lexConcat m)`,
    then `2 ^ m ≤ concatCount g * (8 * m - 1)`. -/
theorem stride8_clock_grammar_bound (τ : Nat → Bool) (g : List Rule) (hg : Acyclic g)
    (m : Nat) (hm : 1 ≤ m)
    (hcontains : ∃ w ∈ outputs g, IsSubstring (clockEncode τ (lexConcat m)) w) :
    2 ^ m ≤ concatCount g * (8 * m - 1) := by
  rcases hcontains with ⟨out, hout, hclk⟩
  have hsub_dec : ∀ u, u ∈ allWords m →
      u ∈ (grammarSubstrings (8 * m) g).map decodePayload := by
    intro u hu
    have hulen : u.length = m := mem_allWords_iff.mp hu
    have hulex : IsSubstring u (lexConcat m) := isSubstring_flatten_of_mem hu
    rcases clockEncode_substring_of_substring τ hulex with ⟨enc, henclen, hencsub, hdec⟩
    rw [hulen] at henclen
    have henc_mem : enc ∈ grammarSubstrings (8 * m) g := by
      rw [grammarSubstrings, mem_allSubstrings_iff]
      exact ⟨out, hout, henclen, isSubstring_trans hencsub hclk⟩
    exact List.mem_map.mpr ⟨enc, henc_mem, hdec⟩
  calc 2 ^ m
      = (allWords m).length := (length_allWords m).symm
    _ ≤ ((grammarSubstrings (8 * m) g).map decodePayload).length :=
        nodup_length_le_of_subset (nodup_allWords m) hsub_dec
    _ = (grammarSubstrings (8 * m) g).length := List.length_map _
    _ ≤ concatCount g * (8 * m - 1) :=
        grammar_substrings_bound g hg (8 * m) (by omega)

end GrammarCanonizationMonoidCrossovers

#print axioms GrammarCanonizationMonoidCrossovers.grammar_substrings_bound
#print axioms GrammarCanonizationMonoidCrossovers.stride8_clock_grammar_bound
