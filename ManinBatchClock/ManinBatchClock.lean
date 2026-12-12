import Mathproof.ManinKPFreerGateAdapter

/-!
# Exact settling times for finite batches of Manin integer gates

The clocked Busy Beaver construction in the Open Math treatment of Allender,
Buhrman and Koucký (TR04-044) motivates a finite-batch question. Here a batch
is a list of polynomial codes sent to the Manin integer gate compiler. Time
counts witness codes inspected in Cameron Freer's difference substitution.
We study the complete cut of the settling time, without a running-time claim.

https://github.com/kolinhuang0427/open-math-results/tree/313fcff443d5470f67193aefae7e4f8baecf1ca0/targets/allender-tr04-044-dtt-rc-decidable
-/

namespace ManinBilinear.BatchClock

open Hilbert10 Hilbert10.PolynomialCode KPDPRM Encodable

def solved (p : PolynomialCode) : Prop :=
  gateSat (id : ℤ → ℤ) (translateFreerPolynomial p)

def rootAt (n : ℕ) (p : PolynomialCode) : Prop :=
  p.subUV.eval ((decode (α := List ℕ) n).getD []) = 0

def seen (s : ℕ) (p : PolynomialCode) : Prop := ∃ n < s, rootAt n p

theorem search_correct (p : PolynomialCode) : solved p ↔ ∃ s, seen s p := by
  unfold solved
  rw [← translateFreerPolynomial_correct, intSolvable_iff_natSolvable_subUV,
    natSolvable_iff]
  constructor
  · rintro ⟨x,h⟩
    exact ⟨encode x + 1, encode x, Nat.lt_succ_self _, by simpa [rootAt] using h⟩
  · rintro ⟨_,n,_,hn⟩
    exact ⟨_,hn⟩

theorem seen_primrec : PrimrecRel seen := by
  have h : PrimrecRel rootAt := Primrec.eq.comp
    (primrec₂_eval.comp (primrec_subUV.comp Primrec.snd)
      (Primrec.option_getD.comp (Primrec.decode.comp Primrec.fst) (Primrec.const [])))
    (Primrec.const 0)
  exact (h.exists_mem_list.comp (Primrec.list_range.comp Primrec.fst) Primrec.snd).of_eq
    (by simp [seen])

theorem seen_mono {s t : ℕ} (h : s ≤ t) {p : PolynomialCode} :
    seen s p → seen t p := by
  rintro ⟨n,hn,e⟩
  exact ⟨n,lt_of_lt_of_le hn h,e⟩

def settled (a : List PolynomialCode × ℕ) : Prop :=
  ∀ p ∈ a.1, solved p → seen a.2 p

theorem finite_settling (L : List PolynomialCode) : ∃ s, settled (L,s) := by
  induction L with
  | nil => exact ⟨0,by simp [settled]⟩
  | cons p L ih =>
    obtain ⟨t,ht⟩ := ih
    have hp : ∃ s, solved p → seen s p := by
      by_cases h : solved p
      · obtain ⟨s,hs⟩ := (search_correct p).mp h
        exact ⟨s,fun _ => hs⟩
      exact ⟨0,fun hs => (h hs).elim⟩
    obtain ⟨s,hs⟩ := hp
    refine ⟨max s t, ?_⟩
    intro q hq h
    rcases List.mem_cons.mp hq with rfl | hq
    · exact seen_mono (le_max_left _ _) (hs h)
    · exact seen_mono (le_max_right _ _) (ht q hq h)

theorem exact_cut (L : List PolynomialCode) :
    ∃! b : ℕ, ∀ s, settled (L,s) ↔ b ≤ s := by
  classical
  let b := Nat.find (finite_settling L)
  have hb : settled (L,b) := Nat.find_spec (finite_settling L)
  have cut (s : ℕ) : settled (L,s) ↔ b ≤ s :=
    ⟨fun h => Nat.find_min' (finite_settling L) h,
      fun h p hp hs => seen_mono h (hb p hp hs)⟩
  exact ⟨b,cut,fun c hc => le_antisymm ((hc b).mp hb) ((cut c).mp ((hc c).mpr le_rfl))⟩

private theorem late_re : REPred fun a => ¬ settled a := by
  have h : PrimrecRel (fun (p : PolynomialCode) (st : ℕ × ℕ) =>
      seen st.2 p ∧ ¬ seen st.1 p) :=
    (seen_primrec.comp (Primrec.snd.comp Primrec.snd) Primrec.fst).and
      (seen_primrec.comp (Primrec.fst.comp Primrec.snd) Primrec.fst).not
  have test : PrimrecPred (fun z : (List PolynomialCode × ℕ) × ℕ =>
      ∃ p ∈ z.1.1, seen z.2 p ∧ ¬ seen z.1.2 p) :=
    h.exists_mem_list.comp (Primrec.fst.comp Primrec.fst)
      ((Primrec.snd.comp Primrec.fst).pair Primrec.snd)
  refine (Hilbert10.ComputablePred.rePred_exists test.computablePred).of_eq fun a => ?_
  constructor
  · rintro ⟨t,p,hp,ht,hs⟩ ha
    exact hs (ha p hp ((search_correct p).mpr ⟨t,ht⟩))
  · intro ha
    by_contra h
    apply ha
    intro p hp hs
    obtain ⟨t,ht⟩ := (search_correct p).mp hs
    exact Classical.byContradiction fun hn => h ⟨t,p,hp,ht,hn⟩

/-- Every co-enumerable predicate reduces to the settling cut. -/
theorem cut_complete :
    REPred (fun a => ¬ settled a) ∧
    (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred (fun a => ¬ R a) → R ≤₀ settled)
    ∧ ¬ REPred settled := by
  have single (p : PolynomialCode) : settled ([p],0) ↔ ¬ IntSolvable p := by
    simp [settled, solved, seen, ← translateFreerPolynomial_correct]
  have comp : Computable (fun p : PolynomialCode => ([p], (0 : ℕ))) :=
    ((Primrec.list_cons.comp Primrec.id (Primrec.const [])).pair (Primrec.const 0)).to_comp
  refine ⟨late_re,?_,?_⟩
  · intro A inst R h
    obtain ⟨f,hf,e⟩ := intSolvable_re_complete h
    refine ⟨_,comp.comp hf,fun a => ?_⟩
    rw [single, ← e a, not_not]
  · intro h
    apply not_rePred_not_intSolvable
    exact REPred.of_eq (p := fun p => settled ([p],0)) (Partrec.comp h comp) single

/-- Every computable deadline misses solvable compiled systems of arbitrarily
large source code, even if the deadline depends on the entire polynomial. -/
theorem arbitrarily_late (d : PolynomialCode → ℕ) (hd : Computable d) (N : ℕ) :
    ∃ p, N ≤ encode p ∧ solved p ∧ ¬ seen (d p) p := by
  let L := (List.range N).map fun n => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  obtain ⟨t,ht⟩ := finite_settling L
  by_contra h
  have hc : Computable (fun p => max (d p) t) :=
    Primrec.nat_max.to_comp.comp hd (Computable.const t)
  have checked : ComputablePred (fun a : ℕ × PolynomialCode => seen a.1 a.2) :=
    PrimrecPred.computablePred seen_primrec
  have test : ComputablePred (fun p => seen (max (d p) t) p) :=
    ComputablePred.computable_of_manyOneReducible (q := fun a : ℕ × PolynomialCode => seen a.1 a.2)
      ⟨_,hc.pair Computable.id,fun _ => Iff.rfl⟩ checked
  apply not_computablePred_intSolvable
  refine test.of_eq fun p => ?_
  rw [translateFreerPolynomial_correct]
  change seen (max (d p) t) p ↔ solved p
  refine ⟨fun hs => (search_correct p).mpr ⟨_,hs⟩,fun hs => ?_⟩
  by_cases hn : N ≤ encode p
  · exact seen_mono (le_max_left _ _) (Classical.byContradiction fun he => h ⟨p,hn,hs,he⟩)
  · have hp : p ∈ L :=
      List.mem_map.mpr ⟨encode p,List.mem_range.mpr (lt_of_not_ge hn),by simp⟩
    exact seen_mono (le_max_right _ _) (ht p hp hs)

end ManinBilinear.BatchClock
