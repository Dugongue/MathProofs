import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Exact length threshold for coordinate copying around a cycle

A wire takes n − 1 values. On each side of it the same coordinate
is read for a given output label. Write f t i for that coordinate on
edge t at label i. The product tensor has coefficient one precisely when
each neighboring pair reads equal coordinates. Exact copying means that
only constant labelings survive.

For n ≥ 2 the maximum number of sites is floor(n² / 4). The collision
graph is triangle-free, giving Mantel's bound. To attain it, schedule
each edge of a balanced complete bipartite graph in lexicographic order.
On a nonconstant walk that returns to its starting part, the vertex in
that part strictly increases, precluding a closed walk.

The weighted version allows a scalar at each site and independent choices
at the two ends of each wire. With denominator D and modulus q, the first
extra site becomes feasible exactly when q divides D². All arguments are
finite. The model restricts the local maps in OpenAI, *Arithmetic tensor
geometry*, §1.1 to single-coordinate rows.
-/

namespace ArithmeticCoordinateCycle

open Finset

private theorem bound {n L : ℕ} (hn : 2 ≤ n)
    (f : ℕ → Fin n → Fin (n - 1))
    (ok : ∀ (i j k : Fin n) (x : ℕ → Fin n), (∀ s, x s = i ∨ x s = j ∨ x s = k) →
        x 0 = x L →
        (∀ t < L, f t (x t) = f t (x (t + 1))) →
          ∀ t < L, x t = x (t + 1)) : 4 * L ≤ n ^ 2 := by
  classical
  have pick (t : ℕ) : ∃ a b, a ≠ b ∧ f t a = f t b :=
    Fintype.exists_ne_map_eq_of_card_lt (f t) (by simp; omega)
  choose a b hp using pick
  let E (t : ℕ) (i j : Fin n) := (i = a t ∧ j = b t) ∨ (j = a t ∧ i = b t)
  have rev {t i j} (h : E t i j) : E t j i := Or.symm h
  have ne {t i j} (h : E t i j) : i ≠ j := by
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (hp t).1
    · exact (hp t).1.symm
  have eq {t i j} (h : E t i j) : f t i = f t j := by
    rcases h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
    · exact (hp t).2
    · exact (hp t).2.symm
  have repeatPair {t u i j} (ht : t < u) (hu : u < L)
      (e : E t i j) (g : E u i j) : False := by
    let x (s : ℕ) := if t < s ∧ s ≤ u then j else i
    have h := ok i j i x (by intro s; unfold x; split <;> simp) (by simp [x,hu.not_ge]) (by
      intro s _
      by_cases hst : s = t
      · subst s; simpa [x,ht,show t + 1 ≤ u by omega] using eq e
      by_cases hsu : s = u
      · subst s; simpa [x,ht,show t + 1 ≤ u by omega] using (eq g).symm
      unfold x
      split_ifs <;> first | rfl | omega) t (by omega)
    exact ne e (by simpa [x,ht,show t + 1 ≤ u by omega] using h)
  have unique {t u i j} (ht : t < L) (hu : u < L)
      (e : E t i j) (g : E u i j) : t = u := by
    rcases lt_trichotomy t u with h|h|h
    · exact (repeatPair h hu e g).elim
    · exact h
    · exact (repeatPair h ht g e).elim
  have ordered {t u v i j k} (h : t < u) (h' : u < v) (hv : v < L)
      (e : E t i j) (g : E u j k) (l : E v k i) : False := by
    let x (s : ℕ) := if s ≤ t then i else if s ≤ u then j else if s ≤ v then k else i
    have p := ok i j k x (by intro s; unfold x; split_ifs <;> simp) (by simp [x,hv.not_ge,show ¬L ≤ u by omega,show ¬L ≤ t by omega]) (by
      intro s _
      by_cases st : s = t
      · subst s; simpa [x,show t + 1 ≤ u by omega] using eq e
      by_cases su : s = u
      · subst s; simpa [x,h.not_ge,show ¬u+1 ≤ t by omega,show u+1 ≤ v by omega] using eq g
      by_cases sv : s = v
      · subst s; simpa [x,h'.not_ge,show ¬v ≤ t by omega,show ¬v+1 ≤ u by omega,
          show ¬v+1 ≤ t by omega] using eq l
      unfold x
      split_ifs <;> first | rfl | omega) t (by omega)
    exact ne e (by simpa [x,show t+1 ≤ u by omega] using p)
  have funE {t i j k} (e : E t i j) (g : E t i k) : j = k := by
    have := (hp t).1
    unfold E at *
    grind
  have triangle {t u v i j k} (ht : t < L) (hu : u < L) (hv : v < L)
      (e : E t i j) (g : E u j k) (l : E v k i) : False := by
    have tu : t ≠ u := fun he => ne l (funE g (he ▸ rev e))
    have uv : u ≠ v := fun he => ne e (funE l (he ▸ rev g))
    have vt : v ≠ t := fun he => ne g (funE e (he ▸ rev l))
    rcases lt_or_gt_of_ne tu with h|h
    · rcases lt_or_gt_of_ne uv with j|j
      · exact ordered h j hv e g l
      rcases lt_or_gt_of_ne vt with k|k
      · exact ordered k h hu l e g
      · exact ordered k j hu (rev e) (rev l) (rev g)
    · rcases lt_or_gt_of_ne vt with j|j
      · rcases lt_or_gt_of_ne uv with k|k
        · exact ordered k j ht g l e
        · exact ordered k h ht (rev l) (rev g) (rev e)
      · exact ordered h j hv (rev g) (rev e) (rev l)
  let N (i : Fin n) := univ.filter fun j => ∃ t < L, E t i j
  have : Nonempty (Fin n) := ⟨⟨0, by omega⟩⟩
  obtain ⟨c,_,maximal⟩ := univ.exists_max_image (fun i => (N i).card) univ_nonempty
  let S := (N c)ᶜ
  let times (i : Fin n) := (range L).filter fun t => ∃ j, E t i j
  have cover : range L ⊆ S.biUnion times := by
    intro t ht
    have e : E t (a t) (b t) := Or.inl ⟨rfl,rfl⟩
    apply mem_biUnion.mpr
    by_cases h : a t ∈ N c
    · refine ⟨b t, mem_compl.mpr ?_, mem_filter.mpr ⟨ht, _, rev e⟩⟩
      intro g
      obtain ⟨u,hu,p⟩ := (mem_filter.mp h).2
      obtain ⟨v,hv,q⟩ := (mem_filter.mp g).2
      exact triangle hu (mem_range.mp ht) hv p e (rev q)
    · exact ⟨a t, mem_compl.mpr h, mem_filter.mpr ⟨ht, _, e⟩⟩
  have degree (i : Fin n) : (times i).card ≤ (N i).card := by
    let other (t : ℕ) := if i = a t then b t else a t
    have edge (t) (ht : t ∈ times i) : E t i (other t) := by
      obtain ⟨j,hj⟩ := (mem_filter.mp ht).2
      unfold other
      split
      · exact Or.inl ⟨by assumption,rfl⟩
      · unfold E at *
        grind
    have small (t) (ht : t ∈ times i) := mem_range.mp (mem_filter.mp ht).1
    refine card_le_card_of_injOn other (fun t ht =>
      mem_filter.mpr ⟨mem_univ _, t, small t ht, edge t ht⟩) ?_
    intro t ht u hu he
    exact unique (small t ht) (small u hu) (edge t ht) (he.symm ▸ edge u hu)
  have count : L ≤ (n - (N c).card) * (N c).card := by
    calc
      L = (range L).card := by simp
      _ ≤ _ := card_le_card cover
      _ ≤ ∑ i ∈ S, (times i).card := card_biUnion_le
      _ ≤ ∑ _i ∈ S, (N c).card :=
        sum_le_sum fun i _ => (degree i).trans (maximal i (mem_univ _))
      _ = _ := by simp [S,card_compl]
  have d := (N c).card_le_univ
  rw [Fintype.card_fin] at d
  have h := Nat.sub_add_cancel d
  nlinarith [sq_nonneg ((n - (N c).card : ℕ) - ((N c).card : ℤ))]

private theorem monotoneWalk {L : ℕ} (x u v : ℕ → ℕ) (A : ℕ → Prop)
    (start : A (x 0)) (close : x 0 = x L)
    (left : ∀ t < L, A (u t)) (right : ∀ t < L, ¬ A (v t))
    (inc : ∀ s t, s < t → t < L → v s = v t → u s < u t)
    (step : ∀ t < L, x t = x (t + 1) ∨
       (x t = u t ∧ x (t+1) = v t) ∨ (x t = v t ∧ x (t+1) = u t)) :
    ∀ t < L, x t = x (t+1) := by
  have h (t) (ht : t ≤ L) :
      (A (x t) ∧ x 0 ≤ x t ∧ (x 0 = x t → ∀ j < t, x j = x (j+1))) ∨
      (∃ s < t, x t = v s ∧ x 0 ≤ u s) := by
    induction t with
    | zero => exact Or.inl ⟨start, le_rfl, by simp⟩
    | succ t ih =>
      have ht' : t < L := ht
      rcases step t ht' with stay | ⟨e,g⟩ | ⟨e,g⟩
      · rw [← stay]
        rcases ih ht'.le with ⟨a,b,c⟩ | ⟨s,hs,d,p⟩
        · refine Or.inl ⟨a,b,fun eq j hj => ?_⟩
          by_cases h : j = t
          · subst j; exact stay
          exact c eq _ (by omega)
        · exact Or.inr ⟨s, by omega, d, p⟩
      · rcases ih ht'.le with ⟨_,b,_⟩ | ⟨s,hs,d,_⟩
        · exact Or.inr ⟨t, by omega, g, e ▸ b⟩
        · exact (right s (by omega) ((e.symm.trans d) ▸ left t ht')).elim
      · rcases ih ht'.le with ⟨a,_,_⟩ | ⟨s,hs,d,b⟩
        · exact (right t ht' (e ▸ a)).elim
        · have lt := b.trans_lt (inc s t hs ht' (d.symm.trans e))
          rw [g]
          exact Or.inl ⟨left t ht', lt.le, fun he => (lt.ne he).elim⟩
  rcases h L le_rfl with ⟨_,_,p⟩ | ⟨s,hs,e,_⟩
  · exact p close
  · exact (right s hs ((close.trans e) ▸ start)).elim

private theorem grid (n L m h : ℕ) (hn : 2 ≤ n) (hh : 0 < h)
    (tot : n = m + h) (size : L ≤ m * h) :
    ∃ f : ℕ → Fin n → Fin (n - 1),
      (∀ t < L, ∀ i j, f t i = f t j →
        i = j ∨ (i.val = t / h ∧ m ≤ j.val) ∨ (j.val = t / h ∧ m ≤ i.val)) ∧
      ∀ x : ℕ → Fin n, x 0 = x L →
        (∀ t < L, f t (x t) = f t (x (t + 1))) →
          ∀ t < L, x t = x (t + 1) := by
  let a := fun t => t / h
  let b := fun t => m + t % h
  have low (t) (ht : t < L) : a t < m :=
    (Nat.div_lt_iff_lt_mul hh).mpr (ht.trans_le size)
  have high (t : ℕ) : m ≤ b t := Nat.le_add_right _ _
  have less (t : ℕ) : b t < n := by
    have := Nat.mod_lt t hh
    unfold b
    omega
  let f (t : ℕ) (i : Fin n) : Fin (n - 1) :=
    if ht : t < L then
      ⟨if i.val = b t then a t else if i.val < b t then i.val else i.val - 1, by
        have := low t ht
        have := high t
        have := less t
        split_ifs <;> omega⟩
    else ⟨0,by omega⟩
  refine ⟨f, ?_, fun x close ok => ?_⟩
  · intro t ht i j eq
    have e := congrArg Fin.val eq
    simp only [f, dif_pos ht] at e
    have := low t ht
    have := high t
    change i = j ∨ (i.val = a t ∧ m ≤ j.val) ∨ (j.val = a t ∧ m ≤ i.val)
    split_ifs at e <;> omega
  let y (t : ℕ) := (x t).val
  have endeq : y 0 = y L := congrArg Fin.val close
  have step (t) (ht : t < L) :
      y t = y (t+1) ∨ (y t = a t ∧ y (t+1) = b t) ∨ (y t = b t ∧ y (t+1) = a t) := by
    have e := congrArg Fin.val (ok t ht)
    simp only [f, dif_pos ht] at e
    have := low t ht
    have := high t
    unfold y
    split_ifs at e <;> omega
  have pair (t : ℕ) : t = a t * h + t % h := by
    simpa [a,mul_comm] using (Nat.div_add_mod t h).symm
  by_cases hs : y 0 < m
  · have inc (s t : ℕ) (hst : s < t) (_ : t < L) (e : b s = b t) : a s < a t := by
      have he : s % h = t % h := Nat.add_left_cancel e
      by_contra! he'
      have hp := Nat.mul_le_mul_right h he'
      have := pair s
      have := pair t
      omega
    exact fun t ht => Fin.ext (monotoneWalk y a b (· < m) hs endeq low
      (fun i _ => (high i).not_gt) inc step t ht)
  · have inc (s t : ℕ) (hst : s < t) (_ : t < L) (e : a s = a t) : b s < b t := by
      have hs' := pair s
      rw [e] at hs'
      have := pair t
      unfold b
      omega
    exact fun t ht => Fin.ext (monotoneWalk y b a (m ≤ ·) (le_of_not_gt hs) endeq
      (fun i _ => high i) (fun i hi => (low i hi).not_ge) inc
      (fun i hi => (step i hi).imp_right Or.symm) t ht)

theorem coordinate_capacity (n L : ℕ) (hn : 2 ≤ n) :
    (∃ f : ℕ → Fin n → Fin (n - 1),
      ∀ x : ℕ → Fin n, x 0 = x L →
        (∀ t < L, f t (x t) = f t (x (t + 1))) →
          ∀ t < L, x t = x (t + 1)) ↔ 4 * L ≤ n ^ 2 := by
  constructor
  · rintro ⟨f, ok⟩
    exact bound hn f (fun _ _ _ x _ => ok x)
  intro cap
  let m := n / 2
  let h := n - m
  have hm : 0 < m := by unfold m; omega
  have hh : 0 < h := by unfold h m; omega
  have size : L ≤ m * h := by
    have sum : n = m + h := by unfold h m; omega
    have diff : h = m ∨ h = m + 1 := by unfold h m; omega
    rcases diff with he | he <;> rw [sum, he] at cap <;> rw [he] <;> nlinarith
  obtain ⟨f,_,ok⟩ := grid n L m h hn hh (by unfold h m; omega) size
  exact ⟨f,ok⟩


/-- Each site reads one coordinate from each incident wire and contributes
a scalar weight depending on the requested label. Endpoints of a wire may
choose their coordinates independently. A closed labeling has coefficient
zero on any mismatch, and otherwise the product of its site weights.

Even with zero divisors, the same sharp threshold holds for copying a
scalar with nonzero cube. For example take the class of a positive integer
D modulo qD when q does not divide D². A forbidden walk on at most three
labels would have weight zero dividing the product of three diagonals. -/
theorem weighted_capacity {R : Type*} [CommMonoidWithZero R] (d : R) (hd : d ^ 3 ≠ 0)
    (n L : ℕ) (hn : 2 ≤ n) (hL : 0 < L) :
    (∃ (f g : ℕ → Fin n → Fin (n - 1)) (w : ℕ → Fin n → R),
      ∀ x : ℕ → Fin n, x 0 = x L →
        (if ∀ t < L, f t (x t) = g t (x (t+1)) then ∏ t ∈ range L, w t (x t) else 0) =
        (if ∀ t < L, x t = x (t+1) then d else 0)) ↔ 4 * L ≤ n ^ 2 := by
  constructor
  · rintro ⟨f,g,w,ok⟩
    have agree (i : Fin n) : ∀ t < L, f t i = g t i := by
      have h := ok (fun _ => i) rfl
      by_contra bad
      rw [if_neg bad, if_pos (fun _ _ => rfl)] at h
      exact hd (by rw [← h]; simp)
    have diag (i : Fin n) : (∏ t ∈ range L, w t i) = d := by
      have h := ok (fun _ => i) rfl
      rw [if_pos (agree i), if_pos (fun _ _ => rfl)] at h
      exact h
    apply bound hn f
    intro i j k x three close compat
    have h := ok x close
    rw [if_pos (show ∀ t < L, f t (x t) = g t (x (t+1)) from
        fun t ht => (compat t ht).trans (agree _ t ht))] at h
    by_contra bad
    rw [if_neg bad] at h
    have div : (∏ t ∈ range L, w t (x t)) ∣
        ∏ t ∈ range L, w t i * w t j * w t k := by
      apply prod_dvd_prod_of_dvd
      intro t _
      rcases three t with e | e | e
      · rw [e]; exact (dvd_mul_right _ _).trans (dvd_mul_right _ _)
      · rw [e]; exact (dvd_mul_left _ _).trans (dvd_mul_right _ _)
      · rw [e]; exact dvd_mul_left _ _
    rw [h, prod_mul_distrib, prod_mul_distrib, diag, diag, diag, zero_dvd_iff] at div
    exact hd (by rw [pow_succ, sq, div])
  · intro cap
    obtain ⟨f,ok⟩ := (coordinate_capacity n L hn).mpr cap
    refine ⟨f,f,fun t _ => if t = 0 then d else 1,fun x close => ?_⟩
    by_cases compat : ∀ t < L, f t (x t) = f t (x (t+1))
    · rw [if_pos compat, if_pos (ok x close compat), prod_eq_single_of_mem 0 (mem_range.mpr hL)]
      · simp
      · intro t _ ht; simp [ht]
    · have bad : ¬ ∀ t < L, x t = x (t+1) :=
        fun h => compat (fun t ht => congrArg (f t) (h t ht))
      rw [if_neg compat, if_neg bad]


/-- At the first site count past the threshold, copying is equivalent to
the vanishing of the cube of the requested scalar. Place the collision
between labels zero and one last. A new mixed walk has to start at zero,
cross to the other part by the first row boundary, and end at one before
the final switch. Put one weight on each label at a time that charges all
three of these visits. -/
theorem first_excess {R : Type*} [CommMonoidWithZero R] (d : R)
    (n L : ℕ) (hn : 3 ≤ n) (hL : L = n ^ 2 / 4) :
    (∃ (f g : ℕ → Fin n → Fin (n - 1)) (w : ℕ → Fin n → R),
      ∀ x : ℕ → Fin n, x 0 = x (L+1) →
        (if ∀ t < L+1, f t (x t) = g t (x (t+1)) then ∏ t ∈ range (L+1), w t (x t) else 0) =
        (if ∀ t < L+1, x t = x (t+1) then d else 0)) ↔ d ^ 3 = 0 := by
  constructor
  · intro copy
    by_contra hd
    have := (weighted_capacity d hd n (L+1) (by omega) (by omega)).mp copy
    omega
  intro hd
  let h := n / 2
  let m := n - h
  have hh : 0 < h := by unfold h; omega
  have hm : 2 ≤ m := by unfold m h; omega
  have sum : n = m + h := by unfold m h; omega
  have size : L = m * h := by
    have diff : m = h ∨ m = h + 1 := by unfold m h; omega
    rw [hL, sum]
    rcases diff with he|he <;> rw [he] <;> ring_nf <;> omega
  have hlt : h < L := by
    have := Nat.mul_le_mul_right h hm
    omega
  obtain ⟨f,edge,rigid⟩ := grid n L m h (by omega) hh sum size.le
  let g (t : ℕ) (i : Fin n) : Fin (n - 1) :=
    if t = L then ⟨i.val - 1, by omega⟩ else f t i
  let mark (i : Fin n) := if i.val = 0 then 0 else if i.val < m then L else h
  let w (t : ℕ) (i : Fin n) := if t = mark i then d else 1
  refine ⟨g,g,w,fun x close => ?_⟩
  by_cases constant : ∀ t < L+1, x t = x (t+1)
  · have matchAll : ∀ t < L+1, g t (x t) = g t (x (t+1)) :=
      fun t ht => congrArg (g t) (constant t ht)
    have same (t) (ht : t < L+1) : x t = x 0 := by
      induction t with
      | zero => rfl
      | succ t ih => exact (constant t (by omega)).symm.trans (ih (by omega))
    have mem : mark (x 0) ∈ range (L+1) := by
      apply mem_range.mpr
      unfold mark
      split_ifs <;> omega
    rw [if_pos matchAll, if_pos constant, prod_eq_single_of_mem _ mem]
    · rw [same _ (mem_range.mp mem)]
      simp [w]
    · intro t ht ne
      rw [same t (mem_range.mp ht)]
      simp [w,ne]
  rw [if_neg constant]
  split
  case isFalse => rfl
  case isTrue compat =>
    have comp (t) (ht : t < L) : f t (x t) = f t (x (t+1)) := by
      simpa [g,ht.ne] using compat t (by omega)
    have distinct : x 0 ≠ x L := by
      intro he
      apply constant
      intro t ht
      by_cases ht' : t = L
      · subst t; exact he.symm.trans close
      exact rigid x he comp t (by omega)
    have last := congrArg Fin.val (compat L (by omega))
    simp only [g, if_pos rfl, ← close] at last
    have first (t) (ht : t ≤ h) :
        (x t).val = (x 0).val ∨ (x t).val = 0 ∨ m ≤ (x t).val := by
      induction t with
      | zero => exact Or.inl rfl
      | succ t ih =>
        have e := edge t (by omega) _ _ (comp t (by omega))
        rw [Nat.div_eq_of_lt (by omega : t < h)] at e
        have := ih (by omega)
        omega
    have stays (t) (ht : t ≤ h) (one : (x 0).val = 1) : (x t).val = 1 := by
      induction t with
      | zero => exact one
      | succ t ih =>
        have e := edge t (by omega) _ _ (comp t (by omega))
        rw [Nat.div_eq_of_lt (by omega : t < h)] at e
        have := ih (by omega)
        omega
    have later (t) (ht : h ≤ t) (ht' : t ≤ L) :
        (x t).val = 0 ↔ (x h).val = 0 := by
      induction t, ht using Nat.le_induction with
      | base => rfl
      | succ t ht ih =>
        have e := edge t (by omega) _ _ (comp t (by omega))
        have pos : 0 < t / h := Nat.div_pos ht hh
        have := ih (by omega)
        omega
    have back := later L hlt.le le_rfl
    have start : (x 0).val = 0 := by
      by_contra bad
      have := stays h le_rfl (by omega)
      omega
    have stop : (x L).val = 1 := by omega
    have middle : m ≤ (x h).val := by
      have := first h le_rfl
      omega
    let s : Finset ℕ := {0,h,L}
    have sub : s ⊆ range (L+1) := by
      intro t ht
      simp [s] at ht
      exact mem_range.mpr (by omega)
    have zero : (∏ t ∈ s, w t (x t)) = 0 := by
      have h₀ : w 0 (x 0) = d := by simp [w,mark,start]
      have h₁ : w L (x L) = d := by simp [w,mark,stop,show 1 < m by omega]
      have h₂ : w h (x h) = d := by
        simp [w,mark,middle.not_gt,show (x h).val ≠ 0 by omega]
      simpa [s, hh.ne', hh.ne, hlt.ne, show 0 ≠ L by omega, h₀, h₁, h₂, pow_succ, mul_assoc]
        using hd
    rw [← prod_sdiff sub, zero, mul_zero]

/-- Exact modular threshold through the first extra site. The scalar
D is the numerator of a unit coefficient after division by D. Reducing
numerators modulo qD permits arbitrary multiples of q after division. -/
theorem modular_capacity (n L D q : ℕ) (hn : 3 ≤ n) (hD : 0 < D)
    (hL : 0 < L) (limit : L ≤ n ^ 2 / 4 + 1) :
    (∃ (f g : ℕ → Fin n → Fin (n - 1)) (w : ℕ → Fin n → ZMod (q * D)),
      ∀ x : ℕ → Fin n, x 0 = x L →
        (if ∀ t < L, f t (x t) = g t (x (t+1)) then ∏ t ∈ range L, w t (x t) else 0) =
        (if ∀ t < L, x t = x (t+1) then (D : ZMod (q * D)) else 0)) ↔
        4 * L ≤ n ^ 2 ∨ q ∣ D ^ 2 := by
  by_cases small : 4 * L ≤ n ^ 2
  · obtain ⟨f,ok⟩ := (coordinate_capacity n L (by omega)).mpr small
    refine ⟨fun _ => Or.inl small,fun _ => ⟨f,f,fun t _ => if t = 0 then D else 1,fun x close => ?_⟩⟩
    by_cases compat : ∀ t < L, f t (x t) = f t (x (t+1))
    · rw [if_pos compat, if_pos (ok x close compat), prod_eq_single_of_mem 0 (mem_range.mpr hL)]
      · simp
      · intro t _ ht; simp [ht]
    · have bad : ¬ ∀ t < L, x t = x (t+1) :=
        fun h => compat (fun t ht => congrArg (f t) (h t ht))
      rw [if_neg compat, if_neg bad]
  rw [or_iff_right small, show L = n ^ 2 / 4 + 1 by omega,
    first_excess _ n _ hn rfl, ← Nat.cast_pow, ZMod.natCast_eq_zero_iff,
    pow_succ, Nat.mul_dvd_mul_iff_right hD]

end ArithmeticCoordinateCycle

#print axioms ArithmeticCoordinateCycle.coordinate_capacity
#print axioms ArithmeticCoordinateCycle.weighted_capacity
#print axioms ArithmeticCoordinateCycle.first_excess
#print axioms ArithmeticCoordinateCycle.modular_capacity

