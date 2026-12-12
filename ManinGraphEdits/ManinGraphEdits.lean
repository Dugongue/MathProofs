import Mathproof.ManinFixedEdits
import Mathproof.ManinQuintic

/-!
# A polynomial graph with complete unit-step queries

Take the Manin edit controls a,b, witness z and two copies u,v of a key.
Let E be the sum of squared errors of the fixed integer gate system with
input u and set t = b − a. Use only the equation

    v = u + 2t ((t − 1)² + E).

Every choice of (u,a,b,z) determines v uniquely. The factor two prevents
changing either key by a unit move. On the diagonal u = v this recovers
the consecutive-sheet construction of the quintic. This gives a single
polynomial graph for each recursively enumerable set, in the spirit of
Myrisiotis (arXiv:2611.09020) and the Open Math edit graph target.
-/

namespace ManinBilinear.GraphEdits

open MvPolynomial UnitEdit FixedEdits
open FixedImage (Program)

variable {I : Type}

def twin (x : Wide I) := x.2.2 (.inl true)

def insertTwin (a b : ℤ) (x : Node I) : Wide I :=
  (x.1,x.2.1,Sum.elim (fun i => if i then b else a) x.2.2)

noncomputable section

variable (G : Program)

def graph : FixedEdits.Poly (Address G) :=
  pin true - (pin false + C 2 * (ctrl true - ctrl false) *
    ((ctrl true - ctrl false - 1)^2 + energy G))

theorem degree : (graph G).totalDegree ≤ 5 := by
  have c (v : Bool) : (ctrl v : FixedEdits.Poly (Address G)).totalDegree ≤ 1 := by simp [ctrl]
  have p (v : Bool) : (pin v : FixedEdits.Poly (Address G)).totalDegree ≤ 1 := by simp [pin]
  have t := (totalDegree_sub _ _).trans (max_le (c true) (c false))
  have t' : (((ctrl true : FixedEdits.Poly (Address G)) - ctrl false) - 1).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le t (by simp))
  have h : ((C 2 : FixedEdits.Poly (Address G)) * (ctrl true - ctrl false)).totalDegree ≤ 1 := by
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact t
  have q : ((((ctrl true : FixedEdits.Poly (Address G)) - ctrl false) - 1)^2).totalDegree ≤ 4 :=
    (totalDegree_pow _ _).trans ((Nat.mul_le_mul_left 2 t').trans (by decide))
  exact (totalDegree_sub _ _).trans (max_le ((p true).trans (by decide : 1 ≤ 5))
    ((totalDegree_add _ _).trans (max_le ((p false).trans (by decide : 1 ≤ 5))
      ((totalDegree_mul _ _).trans (Nat.add_le_add h
        ((totalDegree_add _ _).trans (max_le q (energy_deg G))))))))

theorem equation (x : Wide (Address G)) :
    zeros (graph G) x ↔ twin x = readKey x +
      2 * (x.2.1 - x.1) * ((x.2.1 - x.1 - 1)^2 + eval (values x) (energy G)) := by
  simp [zeros,graph,ctrl,pin,values,twin,readKey,sub_eq_zero]

theorem graph_iff (a b : ℤ) (x : Node (Address G)) :
    zeros (graph G) (insertTwin a b x) ↔ b = a +
      2 * (x.2.1 - x.1) * ((x.2.1 - x.1 - 1)^2 + eval (values (embed a x)) (energy G)) := by
  rw [equation, energy_ext G (insertTwin a b x) (embed a x) rfl rfl]
  rfl

theorem unique_coordinate (a : ℤ) (x : Node (Address G)) :
    ∃! b, zeros (graph G) (insertTwin a b x) := by
  simp only [graph_iff]
  exact ⟨_,rfl,fun _ h => h⟩

theorem key_preserved {x y : Wide (Address G)} (hx : zeros (graph G) x)
    (hy : zeros (graph G) y) (e : Edge x y) :
    readKey x = readKey y ∧ twin x = twin y := by
  have even (u : Wide (Address G)) (hu : zeros (graph G) u) :
      ∃ v : ℤ, twin u = readKey u + 2 * v := by
    rw [equation,mul_assoc (2 : ℤ)] at hu
    exact ⟨_,hu⟩
  obtain ⟨a,ha⟩ := even x hx
  obtain ⟨b,hb⟩ := even y hy
  unfold readKey twin at *
  rcases e with ⟨_,h⟩ | ⟨_,_,h⟩ | ⟨_,_,i,hi,hj⟩
  · simp [h]
  · simp [h]
  · rcases i with (i | i)
    · cases i
      · have h := hj (.inl true) (by simp)
        omega
      · have h := hj (.inl false) (by simp)
        omega
    · exact ⟨(hj (.inl false) (by simp)).symm,(hj (.inl true) (by simp)).symm⟩

theorem invariant {x y : Wide (Address G)} (w : Walk (zeros (graph G)) x y) :
    readKey x = readKey y ∧ twin x = twin y := by
  induction w with
  | stay _ => exact ⟨rfl,rfl⟩
  | step h g e => exact key_preserved G h g e
  | rev _ ih => exact ⟨ih.1.symm,ih.2.symm⟩
  | join _ _ ih jk => exact ⟨ih.1.trans jk.1,ih.2.trans jk.2⟩

theorem lock_zero (x : Wide (Address G)) (hx : locked x) :
    zeros (graph G) x ↔ Quintic.corridor (accepts G (readKey x)) (project x) := by
  have ht : twin x = readKey x := hx.symm
  rw [equation,ht]
  change _ ↔ x.1 = x.2.1 ∨ (x.2.1 = x.1 + 1 ∧ accepts G (readKey x) (project x).2.2)
  have test (c r : ℤ) : c = c + r ↔ r = 0 := by omega
  rw [test, mul_eq_zero,mul_eq_zero,add_eq_zero_iff_of_nonneg (sq_nonneg _) (energy_nonneg G _),
    sq_eq_zero_iff,energy_zero]
  have hu : (2 : ℤ) ≠ 0 := by decide
  have h1 : x.2.1 - x.1 = 0 ↔ x.1 = x.2.1 := by omega
  have h2 : x.2.1 - x.1 - 1 = 0 ↔ x.2.1 = x.1 + 1 := by omega
  rw [h1,h2]
  tauto

private theorem lock_project {x y : Wide (Address G)} (w : Walk (zeros (graph G)) x y)
    (hx : locked x) :
    Walk (Quintic.corridor (accepts G (readKey x))) (project x) (project y) := by
  have transfer {u v : Wide (Address G)} (h : Walk (zeros (graph G)) u v)
      (e : locked u) : locked v := by
    change readKey v = twin v
    rw [← (invariant G h).1,← (invariant G h).2]
    exact e
  induction w with
  | stay h => exact .stay ((lock_zero G _ hx).mp h)
  | step h g e =>
    have hy := transfer (.step h g e) hx
    obtain ⟨hk,hed⟩ := edge_project hx hy e
    refine .step ((lock_zero G _ hx).mp h) ?_ hed
    rw [hk]
    exact (lock_zero G _ hy).mp g
  | rev w ih =>
    rw [← (invariant G w).1]
    exact (ih (transfer w.rev hx)).rev
  | join w _ ih jk =>
    refine (ih hx).join ?_
    rw [(invariant G w).1]
    exact jk (transfer w hx)

private theorem lock_embed (a : ℤ) {x y : Node (Address G)}
    (w : Walk (Quintic.corridor (accepts G a)) x y) :
    Walk (zeros (graph G)) (embed a x) (embed a y) := by
  have ok (u : Node (Address G)) (hu : Quintic.corridor (accepts G a) u) :
      zeros (graph G) (embed a u) := (lock_zero G (embed a u) rfl).mpr hu
  induction w with
  | stay h => exact .stay (ok _ h)
  | step h g e => exact .step (ok _ h) (ok _ g) (edge_embed a e)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem endpoints (a i : ℤ) : zeros (graph G) (endpoint _ a i) :=
  (lock_zero G (endpoint (Address G) a i) rfl).mpr (.inl rfl)

theorem sheet_iff (a i j : ℤ) :
    Walk (zeros (graph G)) (endpoint _ a i) (endpoint _ a j) ↔
      i = j ∨ ∃ z, accepts G a z := by
  have hi : Quintic.corridor (accepts G a) (base _ i) := .inl rfl
  have hj : Quintic.corridor (accepts G a) (base _ j) := .inl rfl
  constructor
  · intro w
    exact (Quintic.classify hi hj).mp (lock_project G w rfl)
  · intro h
    exact lock_embed G a ((Quintic.classify hi hj).mpr h)

theorem all_pairs (a b i j : ℤ) :
    Walk (zeros (graph G)) (endpoint _ a i) (endpoint _ b j) ↔
      a = b ∧ (i = j ∨ ∃ z, accepts G a z) := by
  constructor
  · intro w
    have e : a = b := (invariant G w).1
    subst b
    exact ⟨rfl,(sheet_iff G a i j).mp w⟩
  · rintro ⟨rfl,h⟩
    exact (sheet_iff G a i j).mpr h

theorem fixed_graph {R : ℕ → Prop} (h : REPred R) :
    ∃ (I : Type) (_ : Fintype I) (F : FixedEdits.Poly I),
      F.totalDegree ≤ 5 ∧
      (∀ (a : ℤ) (x : Node I), ∃! b, zeros F (insertTwin a b x)) ∧
      (∀ (a i : ℤ), zeros F (endpoint _ a i)) ∧
      ∀ (a b : ℕ) (i j : ℤ),
        Walk (zeros F) (endpoint _ a i) (endpoint _ b j) ↔ a = b ∧ (i = j ∨ R a) := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Address G,inferInstance,graph G,degree G,unique_coordinate G,endpoints G,?_⟩
  intro a b i j
  rw [all_pairs, accepts_iff, ← hG]
  simp

open Hilbert10 Encodable

theorem complete_graph :
    ∃ (I : Type) (_ : Fintype I) (F : FixedEdits.Poly I),
      F.totalDegree ≤ 5 ∧
      (∀ (a : ℤ) (x : Node I), ∃! b, zeros F (insertTwin a b x)) ∧
      (∀ (a i : ℤ), zeros F (endpoint _ a i)) ∧
      REPred (route F) ∧
      (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ route F) ∧
      ¬ ComputablePred (route F) := by
  let f := fun n : ℕ => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  have hf : Primrec f := Primrec.option_getD.comp Primrec.decode (Primrec.const _)
  have hR : REPred (fun n => IntSolvable (f n)) :=
    Partrec.comp rePred_intSolvable hf.to_comp
  obtain ⟨I,fi,F,hd,hu,hs,h⟩ := fixed_graph hR
  have he (n : ℕ) : route F n ↔ IntSolvable (f n) := by
    simpa [route] using h n n 0 1
  have red : IntSolvable ≤₀ route F := by
    refine ⟨encode,Primrec.encode.to_comp,fun p => ?_⟩
    rw [he]
    simp [f]
  exact ⟨I,fi,F,hd,hu,hs,REPred.of_eq hR (fun n => (he n).symm),
    fun hr => (intSolvable_re_complete hr).trans red,
    fun hc => not_computablePred_intSolvable (ComputablePred.computable_of_manyOneReducible red hc)⟩

end
end ManinBilinear.GraphEdits
