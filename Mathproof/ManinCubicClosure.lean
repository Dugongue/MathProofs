import Mathproof.ManinUniversalCubic
/-!
# Simultaneous presentations on a cubic graph

Compile arbitrary directed generators. Adding a diagonal before the
compilation lets two traversals concatenate even if both enter at the
same end of a generator. The reverse inclusion follows by tracking the
generated equivalence class along the walk. Padding assigns infinitely
many isolated progressions to each presentation, uniformly in its index.
-/

namespace ManinBilinear.CubicClosure
open _root_.ManinBilinear.CubicComponents _root_.ManinBilinear.EquivalenceGraph
open _root_.ManinBilinear.FixedMachine _root_.ManinBilinear.UniversalComponents
open _root_.ManinBilinear.ProductEdit (Chain)
open MvPolynomial Relation

open CubicEdits (pack)

private def looped (E : ℕ → ℕ → Prop) (a b : ℕ) := a = b ∨ E a b

private theorem add_loops {E : ℕ → ℕ → Prop} (h : REPred (Function.uncurry E)) :
    REPred (Function.uncurry (looped E)) := by
  have d : REPred (fun p : ℕ × ℕ => p.1 = p.2) :=
    (Primrec.eq.comp Primrec.fst Primrec.snd).computablePred.to_re
  unfold REPred at h d ⊢
  obtain ⟨f,hf,he⟩ := Partrec.merge d h (fun _ _ _ _ _ => Subsingleton.elim _ _)
  refine hf.of_eq fun x => Part.ext fun y => ?_
  cases y
  rw [he]
  simp [Part.mem_assert_iff,Function.uncurry,looped]

theorem compile {E : ℕ → ℕ → Prop} (hr : REPred (Function.uncurry E)) :
    ∃ (I : Type) (_ : Fintype I) (u : I → ℤ) (F : MvPolynomial (Board I) ℤ),
      F.totalDegree ≤ 3 ∧ (∀ x, ∃! c : ℤ, eval (put c x) F = 0) ∧
      (∀ n : ℕ, eval (mark u n) F = 0) ∧
      ∀ m n : ℕ, Chain (fun v => eval v F = 0) (mark u m) (mark u n) ↔ EqvGen E m n := by
  obtain ⟨I,fin,P,u,v,hp,hu,h⟩ := BinaryCubic.cubic (add_loops hr)
  have ends : ∀ a b, test P a b u = 0 ∧ test P a b v = 0 := hu
  have good (n : ℕ) : Clean u v (test P) (mark u n) :=
    entrance u v _ ends rfl rfl rfl rfl rfl
  have link (m n : ℕ) (hmn : looped E m n) :
      Chain (ok u v (test P)) (mark u m) (target v n) :=
    crossing u v _ ends m n ((h m n).mpr ⟨by omega,by omega,by simpa using hmn⟩)
  refine ⟨I,fin,u,poly u v P,degree_three u v P hp,output u v P,?_,?_⟩
  · intro n
    exact (Iff.of_eq (congrFun (zeros u v P) _)).mpr ((good n).okay _ _ _)
  intro m n
  rw [zeros]
  constructor
  · intro path
    let D := fun a : ℤ => EqvGen E m a.toNat
    have cert (a b : ℤ) (p : Chain (fun z => test P a b z = 0) u v) : D a ↔ D b := by
      have hab : EqvGen E a.toNat b.toNat := by
        rcases ((h a b).mp p).2.2 with e|e
        · rw [e]
          exact .refl _
        · exact .rel _ _ e
      exact ⟨fun q => .trans _ _ _ q hab,fun q => .trans _ _ _ q (.symm _ _ hab)⟩
    have init : Seen u v (test P) D (mark u m) := by
      refine ⟨good m,.inl ⟨rfl,?_,.stay (ends m 0).1⟩⟩
      change EqvGen E m (m:ℤ).toNat
      rw [Int.toNat_natCast]
      exact .refl _
    obtain ⟨_,⟨_,d,_⟩|⟨s₁,_,_⟩⟩ := (follow_path u v _ D cert path).mp init
    · change EqvGen E m (n:ℤ).toNat at d
      rwa [Int.toNat_natCast] at d
    · change (0 : ℤ) = 1 at s₁
      omega
  · intro eq
    induction eq with
    | rel a b h => exact (link a b (.inr h)).join (link b b (.inl rfl)).rev
    | refl a => exact .stay ((good a).okay _ _ _)
    | symm _ _ _ ih => exact ih.rev
    | trans _ _ _ _ _ ih hj => exact ih.join hj


private theorem isolate {R : ℕ → ℕ → Prop} {e : ℕ}
    (row : ∀ a b, edge (slot e a) (slot e b) ↔ R a b) (f m n : ℕ) :
    EqvGen edge (slot e m) (slot f n) ↔ e = f ∧ EqvGen R m n := by
  have preserves {x y : ℕ} (p : edge x y) :
      member (EqvGen R) e m x ↔ member (EqvGen R) e m y := by
    obtain ⟨⟨⟨k,c⟩,a,b⟩,rfl,rfl,hk⟩ := p
    let t := Encodable.encode c
    have arc : edge (slot t a) (slot t b) := ⟨((k,c),a,b),rfl,rfl,hk⟩
    by_cases et : t = e
    · rw [et] at arc
      have step : EqvGen R a b := .rel _ _ ((row a b).mp arc)
      change member _ _ _ (slot t a) ↔ member _ _ _ (slot t b)
      rw [et]
      constructor
      · rintro ⟨j,hj,h⟩
        obtain rfl := (slot_eq hj).2
        exact ⟨b,rfl,.trans _ _ _ h step⟩
      · rintro ⟨j,hj,h⟩
        obtain rfl := (slot_eq hj).2
        exact ⟨a,rfl,.trans _ _ _ h (.symm _ _ step)⟩
    · constructor <;> rintro ⟨j,hj,_⟩ <;> exact (et (slot_eq hj).1).elim
  have closed {x y : ℕ} (p : EqvGen edge x y) :
      member (EqvGen R) e m x ↔ member (EqvGen R) e m y := by
    induction p with
    | rel a b h => exact preserves h
    | refl => exact .rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih hj => exact ih.trans hj
  constructor
  · intro h
    obtain ⟨j,hj,q⟩ := (closed h).mp ⟨m,rfl,.refl _⟩
    obtain ⟨he,hn⟩ := slot_eq hj
    exact ⟨he.symm,hn.symm ▸ q⟩
  · rintro ⟨rfl,h⟩
    clear closed preserves
    induction h with
    | rel a b h => exact .rel _ _ ((row a b).mpr h)
    | refl => exact .refl _
    | symm _ _ _ ih => exact .symm _ _ ih
    | trans _ _ _ _ _ ih hj => exact .trans _ _ _ ih hj

theorem simultaneous_closure :
    ∃ (I : Type) (_ : Fintype I) (u : I → ℤ) (F : MvPolynomial (Board I) ℤ),
      F.totalDegree ≤ 3 ∧ (∀ x, ∃! c : ℤ, eval (put c x) F = 0) ∧
      (∀ n : ℕ, eval (mark u n) F = 0) ∧
      ∀ R : ℕ → ℕ → ℕ → Prop, REPred (fun p : ℕ × ℕ × ℕ => R p.1 p.2.1 p.2.2) →
        ∃ f : ℕ × ℕ → ℕ, Primrec f ∧ Function.Injective f ∧
          (∀ i k, i + k < f (i,k)) ∧ ∀ i k e m n : ℕ,
          Chain (fun v => eval v F = 0) (mark u (slot (f (i,k)) m)) (mark u (slot e n)) ↔
            f (i,k) = e ∧ EqvGen (R i) m n := by
  obtain ⟨I,fin,u,F,deg,out,good,h⟩ := compile edge_re
  refine ⟨I,fin,u,F,deg,out,good,?_⟩
  intro R hR
  have recR : REPred (fun p : ℕ × ℕ => R p.1 p.2.unpair.1 p.2.unpair.2) :=
    Partrec.comp hR (Computable.fst.pair (Computable.unpair.comp Computable.snd))
  obtain ⟨f,hf,hi,hs,run⟩ := parallel recR
  refine ⟨f,hf,hi,hs,?_⟩
  intro i k e m n
  rw [h]
  apply isolate
  intro a b
  rw [on_row,← run i k,Nat.unpair_pair]

end ManinBilinear.CubicClosure
