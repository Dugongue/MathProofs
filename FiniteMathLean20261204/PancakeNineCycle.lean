import Mathlib.Data.ZMod.Basic
import Mathlib.Data.List.Chain
import Mathlib.Data.List.Range

namespace GeneralizedPancake

abbrev Stack (R : Type*) := List (Nat × R)

def flip {R : Type*} [Add R] (k : Nat) (shift : R) (s : Stack R) : Stack R :=
  ((s.take k).reverse.map fun p => (p.1, p.2 + shift)) ++ s.drop k

def Adjacent {R : Type*} [Add R] [Neg R] [One R] (s t : Stack R) : Prop :=
  ∃ k, 0 < k ∧ k ≤ s.length ∧ (flip k 1 s = t ∨ flip k (-1) s = t)

def IsCycle {R : Type*} [Add R] [Neg R] [One R]
    (n length : Nat) (vertices : List (Stack R)) : Prop :=
  vertices.length = length ∧
  vertices.Nodup ∧
  (∀ s ∈ vertices, (s.map Prod.fst).Perm (List.range n)) ∧
  (vertices ++ vertices.take 1).IsChain Adjacent

private def nineRows (R : Type*) [Ring R] : List (Stack R) :=
  [[(0, 0), (1, 0), (2, 0)],
   [(0, 1), (1, 0), (2, 0)],
   [(1, 1), (0, 2), (2, 0)],
   [(1, 2), (0, 2), (2, 0)],
   [(2, -1), (0, 1), (1, 1)],
   [(2, 0), (0, 1), (1, 1)],
   [(0, 2), (2, 1), (1, 1)],
   [(1, 0), (2, 0), (0, 1)],
   [(2, 1), (1, 1), (0, 1)]]

private lemma nineRows_nodup (R : Type*) [Ring R] [Nontrivial R] :
    (nineRows R).Nodup := by
  have one_ne_two : (1 : R) ≠ 2 := by
    intro h
    have h' : (1 : R) + 0 = 1 + 1 := by simpa [one_add_one_eq_two] using h
    exact zero_ne_one (add_left_cancel h')
  simp [nineRows, List.nodup_cons, one_ne_two, one_ne_two.symm]

private lemma nineRows_perm (R : Type*) [Ring R] (s : Stack R)
    (hs : s ∈ nineRows R) : (s.map Prod.fst).Perm (List.range 3) := by
  simp only [nineRows, List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp only [List.map_cons, List.map_nil] <;> decide

private lemma nineRows_chain (R : Type*) [Ring R] (tail : Stack R) :
    ((nineRows R ++ (nineRows R).take 1).map (· ++ tail)).IsChain Adjacent := by
  have htwo : (2 : R) - 1 = 1 := by rw [← one_add_one_eq_two, add_sub_cancel_right]
  simp only [nineRows, List.take_succ_cons, List.take_zero, List.cons_append,
    List.nil_append, List.map_cons, List.map_nil, List.isChain_cons_cons,
    List.isChain_singleton, and_true]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨1, by decide, by simp, Or.inl (by simp [flip])⟩
  · exact ⟨2, by decide, by simp, Or.inl (by simp [flip, one_add_one_eq_two])⟩
  · exact ⟨1, by decide, by simp, Or.inl (by simp [flip, one_add_one_eq_two])⟩
  · refine ⟨3, by decide, by simp, Or.inr ?_⟩
    simp [flip, ← sub_eq_add_neg, htwo]
  · exact ⟨1, by decide, by simp, Or.inl (by simp [flip])⟩
  · exact ⟨2, by decide, by simp, Or.inl (by simp [flip, one_add_one_eq_two])⟩
  · refine ⟨3, by decide, by simp, Or.inr ?_⟩
    simp [flip, ← sub_eq_add_neg, htwo]
  · exact ⟨2, by decide, by simp, Or.inl (by simp [flip])⟩
  · exact ⟨3, by decide, by simp, Or.inr (by simp [flip])⟩

theorem exists_nine_cycle (m n : Nat) (hm : 2 ≤ m) (hn : 3 ≤ n) :
    ∃ vertices : List (Stack (ZMod m)), IsCycle n 9 vertices := by
  have : Fact (1 < m) := ⟨hm⟩
  let labels := List.range' 3 (n - 3)
  let tail : Stack (ZMod m) := labels.map fun i => (i, 0)
  let vertices := (nineRows (ZMod m)).map (· ++ tail)
  have hlabels : List.range 3 ++ labels = List.range n := by
    rw [List.range_eq_range' (n := 3), List.range_eq_range' (n := n)]
    change List.range' 0 3 ++ List.range' (0 + 3) (n - 3) = List.range' 0 n
    rw [List.range'_append_1, show 3 + (n - 3) = n by omega]
  have htail : tail.map Prod.fst = labels := by simp [tail, List.map_map, Function.comp_def]
  refine ⟨vertices, ?_, ?_, ?_, ?_⟩
  · rfl
  · apply (nineRows_nodup (ZMod m)).map
    exact fun _ _ h => List.append_cancel_right h
  · intro s hs
    obtain ⟨row, hrow, rfl⟩ := List.mem_map.mp hs
    simpa [List.map_append, htail, hlabels] using
      (nineRows_perm (ZMod m) row hrow).append_right labels
  · simpa [vertices, List.map_append, List.map_take] using nineRows_chain (ZMod m) tail

#print axioms exists_nine_cycle

abbrev FlipWord := List (Nat × Bool)

def initial (R : Type*) [Zero R] (n : Nat) : Stack R :=
  (List.range n).map fun i => (i, 0)

def direction (R : Type*) [One R] [Neg R] (b : Bool) : R :=
  if b then 1 else -1

def follow {R : Type*} [Ring R] : FlipWord → Stack R → Stack R
  | [], s => s
  | (k, b) :: word, s => follow word (flip k (direction R b) s)

def mapColors {R S : Type*} (f : R → S) (s : Stack R) : Stack S :=
  s.map fun p => (p.1, f p.2)

private lemma mapColors_flip {R S : Type*} [Ring R] [Ring S] (f : R →+* S)
    (k : Nat) (a : R) (s : Stack R) :
    mapColors f (flip k a s) = flip k (f a) (mapColors f s) := by
  simp [mapColors, flip, List.map_map, Function.comp_def]

private lemma mapColors_follow {R S : Type*} [Ring R] [Ring S] (f : R →+* S)
    (word : FlipWord) (s : Stack R) :
    mapColors f (follow word s) = follow word (mapColors f s) := by
  induction word generalizing s with
  | nil => rfl
  | cons a word ih =>
    rcases a with ⟨k, b⟩
    cases b <;> simp [follow, ih, mapColors_flip, direction]

private lemma mapColors_initial {R S : Type*} [Ring R] [Ring S] (f : R →+* S) (n : Nat) :
    mapColors f (initial R n) = initial S n := by
  simp [mapColors, initial, List.map_map, Function.comp_def]

private lemma follow_bound (word : FlipWord) (s : Stack Int) (bound : Nat)
    (hs : ∀ p ∈ s, -(bound : Int) ≤ p.2 ∧ p.2 ≤ (bound : Int)) :
    ∀ p ∈ follow word s, -((bound + word.length : Nat) : Int) ≤ p.2 ∧
      p.2 ≤ ((bound + word.length : Nat) : Int) := by
  induction word generalizing s bound with
  | nil => simpa [follow] using hs
  | cons a word ih =>
    rcases a with ⟨k, b⟩
    have hnext : ∀ p ∈ flip k (direction Int b) s,
        -((bound + 1 : Nat) : Int) ≤ p.2 ∧ p.2 ≤ ((bound + 1 : Nat) : Int) := by
      intro p hp
      rw [flip, List.mem_append] at hp
      rcases hp with hp | hp
      · obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
        have hq' := hs q (List.mem_of_mem_take (List.mem_reverse.mp hq))
        cases b <;> simp only [direction, Bool.false_eq_true, if_false, if_true] <;> omega
      · have hp' := hs p (List.mem_of_mem_drop hp)
        omega
    have hresult := ih _ (bound + 1) hnext
    simpa [follow, Nat.add_right_comm, Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using hresult

private lemma eq_initial_of_cast_and_bound (m n bound : Nat) (s : Stack Int)
    (hm : bound < m)
    (hcast : mapColors (Int.castRingHom (ZMod m)) s = initial (ZMod m) n)
    (hs : ∀ p ∈ s, -(bound : Int) ≤ p.2 ∧ p.2 ≤ (bound : Int)) :
    s = initial Int n := by
  have hzero : ∀ p ∈ s, p.2 = 0 := by
    intro p hp
    have hmem : (p.1, (p.2 : ZMod m)) ∈ initial (ZMod m) n := by
      rw [← hcast]
      exact List.mem_map.mpr ⟨p, hp, rfl⟩
    obtain ⟨i, -, heq⟩ := List.mem_map.mp hmem
    have hdiv := (ZMod.intCast_zmod_eq_zero_iff_dvd p.2 m).mp
      (congrArg Prod.snd heq).symm
    apply Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdiv
    have hb := hs p hp
    simp
    omega
  have hlabels : s.map Prod.fst = List.range n := by
    simpa [mapColors, initial, List.map_map, Function.comp_def] using
      congrArg (List.map Prod.fst) hcast
  have hreplace : s.map (fun p => (p.1, (0 : Int))) = s := by
    calc
      s.map (fun p => (p.1, (0 : Int))) = s.map id := by
        apply List.map_congr_left
        intro p hp
        change (p.1, (0 : Int)) = p
        exact Prod.ext rfl (hzero p hp).symm
      _ = s := List.map_id s
  calc
    s = s.map (fun p => (p.1, (0 : Int))) := hreplace.symm
    _ = (s.map Prod.fst).map (fun i => (i, (0 : Int))) := by rw [List.map_map]; rfl
    _ = initial Int n := by rw [hlabels]; rfl

theorem returns_mod_two_of_short_or_even (m n : Nat) (word : FlipWord)
    (h : word.length < m ∨ 2 ∣ m)
    (hclosed : follow word (initial (ZMod m) n) = initial (ZMod m) n) :
    follow word (initial (ZMod 2) n) = initial (ZMod 2) n := by
  rcases h with hshort | heven
  · have hint : follow word (initial Int n) = initial Int n := by
      apply eq_initial_of_cast_and_bound m n word.length _ hshort
      · rwa [mapColors_follow, mapColors_initial]
      · have hstart : ∀ p ∈ initial Int n, -(0 : Int) ≤ p.2 ∧ p.2 ≤ (0 : Int) := by
          intro p hp
          obtain ⟨i, -, rfl⟩ := List.mem_map.mp hp
          exact ⟨le_rfl, le_rfl⟩
        simpa using follow_bound word (initial Int n) 0 hstart
    have hcast := congrArg (mapColors (Int.castRingHom (ZMod 2))) hint
    simpa only [mapColors_follow, mapColors_initial] using hcast
  · have hcast := congrArg (mapColors (ZMod.castHom heven (ZMod 2))) hclosed
    simpa only [mapColors_follow, mapColors_initial] using hcast

#print axioms returns_mod_two_of_short_or_even

private def twoRows (swapped : Bool) (a b : ZMod 2) : Stack (ZMod 2) :=
  if swapped then [(1, a), (0, b)] else [(0, a), (1, b)]

private def twoParity : Stack (ZMod 2) → ZMod 2
  | [(i, a), (_, b)] => (if i = 0 then 0 else 1) + a + b
  | _ => 0

private lemma two_step :
    ∀ (swapped : Bool) (a b : ZMod 2) (k : Fin 2) (positive : Bool),
      let t := flip (k.val + 1) (direction (ZMod 2) positive) (twoRows swapped a b)
      t = twoRows (if k = 0 then swapped else !swapped)
          ((if k = 0 then a else b) + 1) (if k = 0 then b else a + 1) ∧
        twoParity t = twoParity (twoRows swapped a b) + 1 := by decide

private lemma two_follow (word : FlipWord) (swapped : Bool) (a b : ZMod 2)
    (hw : ∀ k ∈ word, 0 < k.1 ∧ k.1 ≤ 2) :
    twoParity (follow word (twoRows swapped a b)) =
      twoParity (twoRows swapped a b) + (word.length : ZMod 2) := by
  induction word generalizing swapped a b with
  | nil => simp [follow]
  | cons entry word ih =>
    rcases entry with ⟨k, positive⟩
    have hk := hw (k, positive) List.mem_cons_self
    let k' : Fin 2 := ⟨k - 1, by omega⟩
    have hk' : k'.val + 1 = k := by dsimp [k']; omega
    have hs := two_step swapped a b k' positive
    dsimp only at hs
    rw [hk'] at hs
    obtain ⟨hstep, hparity⟩ := hs
    have hw' : ∀ j ∈ word, 0 < j.1 ∧ j.1 ≤ 2 :=
      fun j hj => hw j (List.mem_cons_of_mem _ hj)
    simp only [follow, List.length_cons]
    rw [hstep, ih _ _ _ hw', ← hstep, hparity]
    simp [Nat.cast_add, add_assoc, add_comm]

theorem two_rows_short_or_even_loop_has_even_length (m : Nat) (word : FlipWord)
    (hw : ∀ k ∈ word, 0 < k.1 ∧ k.1 ≤ 2)
    (h : word.length < m ∨ 2 ∣ m)
    (hclosed : follow word (initial (ZMod m) 2) = initial (ZMod m) 2) :
    Even word.length := by
  have hclose := returns_mod_two_of_short_or_even m 2 word h hclosed
  change follow word (twoRows false 0 0) = twoRows false 0 0 at hclose
  have hparity := two_follow word false 0 0 hw
  rw [hclose] at hparity
  exact ZMod.natCast_eq_zero_iff_even.mp (add_eq_left.mp hparity.symm)

theorem no_seven_flip_return_on_two_rows (m : Nat) (hm : 7 < m) (word : FlipWord)
    (hw : ∀ k ∈ word, 0 < k.1 ∧ k.1 ≤ 2) (hseven : word.length = 7) :
    follow word (initial (ZMod m) 2) ≠ initial (ZMod m) 2 := by
  intro hclosed
  have heven := two_rows_short_or_even_loop_has_even_length m word hw
    (Or.inl (hseven ▸ hm)) hclosed
  rw [hseven] at heven
  exact (by decide : ¬ Even (7 : Nat)) heven

#print axioms two_rows_short_or_even_loop_has_even_length
#print axioms no_seven_flip_return_on_two_rows

end GeneralizedPancake
