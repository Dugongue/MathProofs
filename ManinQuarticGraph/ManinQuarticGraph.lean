import Mathproof.ManinQuarticEdits
import Mathproof.ManinGraphEdits
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
# Complete unit-step reachability on a quartic polynomial graph

Any polynomial F with zeros on the diagonal of two key variables u and v
admits a graph representation preserving paths between all its zeros.
The new equation is v = u + 2 F(u,u,x). A unit edit cannot change u or v
because of parity. Consequently the original zero set is a union of whole
components of the graph. This transformation preserves the degree bound
for every positive bound and needs no additional variables.

Applying this to the Manin quartic makes the prescribed endpoint problem
complete for recursively enumerable sets even on a polynomial graph
with a partial derivative identically one over the integers.
-/

namespace ManinBilinear.QuarticGraph

open MvPolynomial UnitEdit FixedEdits
open GraphEdits (insertTwin twin)
open QuarticEdits (quartic quartic_degree quartic_zero_set Index endpoint_good path_iff)

noncomputable section

variable {I : Type} (P : FixedEdits.Poly I)

def diagonal : Vars I → Vars I
  | .inl b => .inl b
  | .inr (.inl _) => .inr (.inl false)
  | .inr (.inr i) => .inr (.inr i)

def graph : FixedEdits.Poly I :=
  pin true - (pin false + C 2 * rename diagonal P)

theorem graph_degree {d : ℕ} (hd : 1 ≤ d) (h : P.totalDegree ≤ d) :
    (graph P).totalDegree ≤ d := by
  have hp (b : Bool) : (pin b : FixedEdits.Poly I).totalDegree ≤ d := by
    simpa [pin] using hd
  have hr : (C 2 * rename diagonal P).totalDegree ≤ d := by
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact (totalDegree_rename_le _ _).trans h
  exact (totalDegree_sub _ _).trans (max_le (hp true)
    ((totalDegree_add _ _).trans (max_le (hp false) hr)))

/-- The graph has a unit partial derivative over the integers. -/
theorem unit_partial : pderiv (.inr (.inl true)) (graph P) = 1 := by
  classical
  have hh : pderiv (.inr (.inl true)) (rename diagonal P) = 0 := by
    apply pderiv_eq_zero_of_notMem_vars
    intro h
    obtain ⟨i,_,hi⟩ := Finset.mem_image.mp (vars_rename diagonal P h)
    rcases i with i | i | i <;> simp [diagonal] at hi
  have hz : pderiv (.inr (.inl true)) (pin false : FixedEdits.Poly I) = 0 := by
    unfold pin
    exact pderiv_X_of_ne (by simp)
  unfold graph
  rw [map_sub,map_add,pderiv_C_mul,hh,hz]
  simp [pin]

theorem equation (x : Wide I) :
    zeros (graph P) x ↔ twin x = readKey x + 2 * eval (values x ∘ diagonal) P := by
  simp [zeros,graph,pin,values,twin,readKey,sub_eq_zero,eval_rename]

theorem graph_iff (a b : ℤ) (x : Node I) :
    zeros (graph P) (insertTwin a b x) ↔ b = a + 2 * eval (values (embed a x)) P := by
  have e : values (insertTwin a b x) ∘ diagonal = values (embed a x) := by
    funext i
    rcases i with i | i | i <;> rfl
  rw [equation,e]
  rfl

theorem unique_coordinate (a : ℤ) (x : Node I) :
    ∃! b, zeros (graph P) (insertTwin a b x) := by
  simp only [graph_iff]
  exact ⟨_,rfl,fun _ h => h⟩

theorem lock_zero (x : Wide I) (hx : locked x) : zeros (graph P) x ↔ zeros P x := by
  have e : values x ∘ diagonal = values x := by
    funext i
    rcases i with i | i | i
    · rfl
    · cases i
      · rfl
      · exact hx
    · rfl
  have ht : twin x = readKey x := hx.symm
  rw [equation,ht,e]
  unfold zeros
  omega

theorem key_preserved {x y : Wide I} (hx : zeros (graph P) x)
    (hy : zeros (graph P) y) (e : Edge x y) :
    readKey x = readKey y ∧ twin x = twin y := by
  have even (u : Wide I) (hu : zeros (graph P) u) :
      ∃ v : ℤ, twin u = readKey u + 2 * v := by
    rw [equation] at hu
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

theorem invariant {x y : Wide I} (w : Walk (zeros (graph P)) x y) :
    readKey x = readKey y ∧ twin x = twin y := by
  induction w with
  | stay _ => exact ⟨rfl,rfl⟩
  | step h g e => exact key_preserved P h g e
  | rev _ ih => exact ⟨ih.1.symm,ih.2.symm⟩
  | join _ _ ih jk => exact ⟨ih.1.trans jk.1,ih.2.trans jk.2⟩

theorem project_walk {x y : Wide I} (w : Walk (zeros (graph P)) x y) (hx : locked x) :
    Walk (zeros P) x y := by
  have transfer {u v : Wide I} (h : Walk (zeros (graph P)) u v) (e : locked u) : locked v := by
    change readKey v = twin v
    rw [← (invariant P h).1,← (invariant P h).2]
    exact e
  induction w with
  | stay h => exact .stay ((lock_zero P _ hx).mp h)
  | step h g e =>
    have hy := transfer (.step h g e) hx
    exact .step ((lock_zero P _ hx).mp h) ((lock_zero P _ hy).mp g) e
  | rev w ih => exact (ih (transfer w.rev hx)).rev
  | join w _ ih jk => exact (ih hx).join (jk (transfer w hx))

theorem lift_walk (hp : ∀ x, zeros P x → locked x) {x y : Wide I}
    (w : Walk (zeros P) x y) : Walk (zeros (graph P)) x y := by
  have ok (u : Wide I) (h : zeros P u) := (lock_zero P u (hp u h)).mpr h
  induction w with
  | stay h => exact .stay (ok _ h)
  | step h g e => exact .step (ok _ h) (ok _ g) e
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem walk_iff (hp : ∀ x, zeros P x → locked x) {x y : Wide I} (hx : locked x) :
    Walk (zeros (graph P)) x y ↔ Walk (zeros P) x y :=
  ⟨fun w => project_walk P w hx,lift_walk P hp⟩

theorem fixed_graph {R : ℕ → Prop} (h : REPred R) :
    ∃ (J : Type) (_ : Fintype J) (F : FixedEdits.Poly J),
      F.totalDegree ≤ 4 ∧ pderiv (.inr (.inl true)) F = 1 ∧
      (∀ (a : ℤ) (x : Node J), ∃! b, zeros F (insertTwin a b x)) ∧
      (∀ (a : ℤ) (i : ℤ), i = 0 ∨ i = 1 → zeros F (endpoint J a i)) ∧
      ∀ (a b : ℕ),
        Walk (zeros F) (endpoint J a 0) (endpoint J b 1) ↔ a = b ∧ R a := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Index G,inferInstance,graph (quartic G),
    graph_degree _ (by decide : 1 ≤ 4) (quartic_degree G),unit_partial _,unique_coordinate _,?_,?_⟩
  · intro a i hi
    rw [lock_zero _ (endpoint (Index G) a i) rfl,quartic_zero_set]
    exact endpoint_good G a i hi
  · intro a b
    have hp : ∀ x, zeros (quartic G) x → locked x := by
      rw [quartic_zero_set]
      exact fun _ hu => hu.2.1
    have he : Walk (zeros (graph (quartic G))) (endpoint (Index G) a 0)
        (endpoint (Index G) a 1) ↔ R a := by
      rw [walk_iff _ hp (x := endpoint (Index G) a 0) rfl,quartic_zero_set,path_iff]
      exact (accepts_iff G a).trans (hG a).symm
    constructor
    · intro w
      have e : (a : ℤ) = b := (invariant _ w).1
      have hab : a = b := by omega
      subst b
      exact ⟨rfl,he.mp w⟩
    · rintro ⟨rfl,ha⟩
      exact he.mpr ha

open Hilbert10 Encodable

theorem complete_graph :
    ∃ (I : Type) (_ : Fintype I) (F : FixedEdits.Poly I),
      F.totalDegree ≤ 4 ∧ pderiv (.inr (.inl true)) F = 1 ∧
      (∀ (a : ℤ) (x : Node I), ∃! b, zeros F (insertTwin a b x)) ∧
      (∀ (a i : ℤ), i = 0 ∨ i = 1 → zeros F (endpoint I a i)) ∧
      REPred (route F) ∧
      (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ route F) ∧
      ¬ ComputablePred (route F) := by
  let f := fun n : ℕ => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  have hf : Primrec f := Primrec.option_getD.comp Primrec.decode (Primrec.const _)
  have hR : REPred (fun n => IntSolvable (f n)) :=
    Partrec.comp rePred_intSolvable hf.to_comp
  obtain ⟨I,fi,F,hd,hp,hu,hs,h⟩ := fixed_graph hR
  have he (n : ℕ) : route F n ↔ IntSolvable (f n) := by
    simpa [route] using h n n
  have red : IntSolvable ≤₀ route F := by
    refine ⟨encode,Primrec.encode.to_comp,fun p => ?_⟩
    rw [he]
    simp [f]
  exact ⟨I,fi,F,hd,hp,hu,hs,REPred.of_eq hR (fun n => (he n).symm),
    fun hr => (intSolvable_re_complete hr).trans red,
    fun hc => not_computablePred_intSolvable (ComputablePred.computable_of_manyOneReducible red hc)⟩

end
end ManinBilinear.QuarticGraph
