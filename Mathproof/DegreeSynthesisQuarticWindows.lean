import Mathproof.DegreeSynthesisApproximation
import Mathproof.DegreeSynthesisBinary

/-!
# Arbitrary bounded sections of a quartic projection

Fix any computable bound f. In the nonnegative region b ≤ f(a), the
projection of the integral zero set of a single nonnegative quartic can
be any recursively enumerable relation. Every point above that bound
belongs to the projection.

For each fixed natural input a and every prescribed integer b, there is
one coherent family of solutions modulo all positive integers with these
exact input coordinates. Each full residue class in that family contains
actual integral zeros with first coordinate a and arbitrarily large
second coordinate. Taking f identically zero already permits arbitrary
recursively enumerable truth at b = 0.
-/

namespace QuarticApproximation

open MvPolynomial

private theorem extend {R : ℕ → ℕ → Prop} (h : REPred (Function.uncurry R))
    (f : ℕ → ℕ) (hf : Computable f) :
    REPred (Function.uncurry (fun a b => R a b ∨ f a < b)) := by
  have k : REPred (fun p : ℕ × ℕ => f p.1 < p.2) :=
    Partrec.comp (Primrec.nat_lt.computablePred.to_re)
      ((hf.comp Computable.fst).pair Computable.snd)
  unfold REPred at h k ⊢
  obtain ⟨g,hg,he⟩ := Partrec.merge h k (fun _ _ _ _ _ => Subsingleton.elim _ _)
  refine hg.of_eq fun x => Part.ext fun y => ?_
  cases y
  rw [he]
  simp [Part.mem_assert_iff,Function.uncurry]

private theorem modular {J : Type} {x y z : J → ℤ} {m : ℤ}
    (h : x - y = m • z) (P : MvPolynomial J ℤ) :
    eval x P ≡ eval y P [ZMOD m] := by
  induction P using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq =>
    rw [map_add,map_add]
    exact hp.add hq
  | mul_X p i hp =>
    rw [map_mul,map_mul,eval_X,eval_X]
    exact hp.mul (Int.modEq_iff_dvd.mpr ⟨z i,congrFun h i⟩).symm

theorem quartic_windows {R : ℕ → ℕ → Prop} (h : REPred (Function.uncurry R))
    (f : ℕ → ℕ) (hf : Computable f) :
    ∃ (I : Type) (_ : Fintype I) (P : MvPolynomial (Bool ⊕ I) ℤ),
      P.totalDegree ≤ 4 ∧ (∀ x, 0 ≤ eval x P) ∧
      (∀ a b : ℤ, (∃ x : I → ℤ, eval (Sum.elim (fun i : Bool => if i then b else a) x) P = 0) ↔
        0 ≤ a ∧ 0 ≤ b ∧ (R a.toNat b.toNat ∨ f a.toNat < b.toNat)) ∧
      ∀ (a : ℕ) (b : ℤ), ∃ X : ℕ → (Bool ⊕ I → ℤ),
        (∀ m : ℕ, 0 < m → X m (.inl false) = a ∧ X m (.inl true) = b ∧
          (m : ℤ) ∣ eval (X m) P) ∧
        (∀ m l : ℕ, 0 < m → 0 < l → m ∣ l → ∃ z, X l - X m = (m : ℤ) • z) ∧
        ∀ m : ℕ, 0 < m → ∀ N : ℕ, ∃ y : Bool ⊕ I → ℤ,
          eval y P = 0 ∧ y (.inl false) = a ∧ (N : ℤ) < y (.inl true) ∧
          ∃ z, X m - y = (m : ℤ) • z := by
  obtain ⟨I,fi,P,hP,hpos,hP'⟩ := BinaryWitness.quartic (R := fun a b => R a b ∨ f a < b)
    (extend h f hf)
  refine ⟨I,fi,P,hP,hpos,hP',fun a b => ?_⟩
  let A (x : Bool ⊕ I → ℤ) := x (.inl false) = a ∧ x (.inl true) = b
  let B (N : ℕ) (y : Bool ⊕ I → ℤ) :=
    eval y P = 0 ∧ y (.inl false) = a ∧ (N : ℤ) < y (.inl true)
  have mono : ∀ i j, i ≤ j → ∀ y, B j y → B i y := by
    rintro i j hij y ⟨hy,ha,hb⟩
    exact ⟨hy,ha,by omega⟩
  have near (m : ℕ) (hm : 0 < m) (N : ℕ) :
      ∃ x y, A x ∧ B N y ∧ ∃ z, x - y = (m : ℤ) • z := by
    let q : ℤ := (N : ℤ) + f a + b.natAbs + 1
    let c := b + (m : ℤ)*q
    have hc : (N : ℤ) < c ∧ (f a : ℤ) < c := by
      have he := mul_le_mul_of_nonneg_right (show (1 : ℤ) ≤ m by omega)
        (show 0 ≤ q by unfold q; omega)
      unfold c
      unfold q at *
      omega
    obtain ⟨v,hv⟩ := (hP' a c).mpr
      ⟨by omega,by omega,.inr (by rw [Int.toNat_natCast]; omega)⟩
    let point (d : ℤ) := Sum.elim (fun i : Bool => if i then d else (a : ℤ)) v
    refine ⟨point b,point c,⟨rfl,rfl⟩,⟨hv,rfl,hc.1⟩,
      Sum.elim (fun i : Bool => if i then -q else 0) (fun _ => 0),?_⟩
    funext i
    rcases i with (_|_)|i <;> simp [point,c]
  obtain ⟨X,hX,hcompat,happrox⟩ := (IntegralApproximation.coherent_closure A B mono).mp near
  refine ⟨X,?_,hcompat,?_⟩
  · intro m hm
    obtain ⟨y,⟨hy,_,_⟩,z,hz⟩ := happrox m hm 0
    have e := modular hz P
    rw [hy,Int.modEq_zero_iff_dvd] at e
    exact ⟨(hX m hm).1,(hX m hm).2,e⟩
  · intro m hm N
    obtain ⟨y,⟨hy,ha,hb⟩,hz⟩ := happrox m hm N
    exact ⟨y,hy,ha,hb,hz⟩

end QuarticApproximation
