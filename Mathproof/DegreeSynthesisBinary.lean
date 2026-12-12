import Mathproof.ManinFixedEdits
import Mathlib.Algebra.MvPolynomial.Rename
import Mathlib.Computability.Primrec.List

/-!
# A quartic certificate for two integer inputs

The code (a + b)² + a has integer square root a + b on natural inputs.
We use this decoder to run one fixed gate list for a binary predicate.
Two four-square identities exclude negative inputs. Each new residual is
quadratic, so the sum of all squared errors still has degree at most four.
-/

namespace BinaryWitness
open MvPolynomial ManinBilinear ManinBilinear.FixedEdits
open ManinBilinear.FixedImage (Program)

private def decode (n : ℕ) : ℕ × ℕ :=
  (n - n.sqrt * n.sqrt, n.sqrt - (n - n.sqrt * n.sqrt))

private theorem decode_code (a b : ℕ) : decode ((a+b)^2+a) = (a,b) := by
  have hs : Nat.sqrt ((a+b)^2+a) = a+b :=
    (Nat.eq_sqrt.mpr ⟨by nlinarith,by nlinarith⟩).symm
  simp only [decode,hs]
  simp [sq]

private theorem decode_prim : Primrec decode := by
  have h := Primrec.nat_sub.comp Primrec.id
    (Primrec.nat_mul.comp Primrec.nat_sqrt Primrec.nat_sqrt)
  exact h.pair (Primrec.nat_sub.comp Primrec.nat_sqrt h)

noncomputable section
variable (G : Program)

private abbrev J (G : Program) := Vars (Address G)
private abbrev Aux (G : Program) := J G ⊕ (Bool × Fin 4)
private abbrev T (G : Program) := Bool ⊕ Aux G
private abbrev P (G : Program) := MvPolynomial (T G) ℤ
private def slot (i : J G) : T G := .inr (.inl i)
private def input (b : Bool) : P G := X (.inl b)
private def digit (b : Bool) (k : Fin 4) : P G := X (.inr (.inr (b,k)))
private def four (f : Fin 4 → ℤ) := f 0 ^ 2 + f 1 ^ 2 + f 2 ^ 2 + f 3 ^ 2
private def check (b : Bool) : P G := input G b -
  (digit G b 0 ^ 2 + digit G b 1 ^ 2 + digit G b 2 ^ 2 + digit G b 3 ^ 2)
private def codeError : P G := X (slot G (.inr (.inl false))) -
  ((input G false + input G true)^2 + input G false)
private def certificate : P G :=
  rename (slot G) (energy G) + (codeError G ^ 2 + (check G false ^ 2 + check G true ^ 2))

private theorem degree_bound : (certificate G).totalDegree ≤ 4 := by
  have hd (b : Bool) (k : Fin 4) : (digit G b k ^ 2).totalDegree ≤ 2 :=
    (totalDegree_pow _ _).trans (by simp [digit])
  have hi (b : Bool) : (input G b).totalDegree ≤ 2 := by simp [input]
  have hc (b : Bool) : (check G b).totalDegree ≤ 2 := by
    apply (totalDegree_sub _ _).trans
    exact max_le (hi b) ((totalDegree_add _ _).trans (max_le
      ((totalDegree_add _ _).trans (max_le
        ((totalDegree_add _ _).trans (max_le (hd b 0) (hd b 1))) (hd b 2))) (hd b 3)))
  have he : (codeError G).totalDegree ≤ 2 := by
    apply (totalDegree_sub _ _).trans
    refine max_le (by simp) ((totalDegree_add _ _).trans (max_le ?_ (hi false)))
    apply (totalDegree_pow _ _).trans
    have h : (input G false + input G true).totalDegree ≤ 1 :=
      (totalDegree_add _ _).trans (by simp [input])
    exact Nat.mul_le_mul_left 2 h
  have sqb (q : P G) (h : q.totalDegree ≤ 2) : (q^2).totalDegree ≤ 4 :=
    (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2 h)
  exact (totalDegree_add _ _).trans (max_le
    ((totalDegree_rename_le _ _).trans (energy_deg G))
    ((totalDegree_add _ _).trans (max_le (sqb _ he)
      ((totalDegree_add _ _).trans (max_le (sqb _ (hc false)) (sqb _ (hc true)))))))

private theorem pos (v : T G → ℤ) : 0 ≤ eval v (certificate G) := by
  simp only [certificate,map_add,map_pow,eval_rename]
  exact add_nonneg (energy_nonneg G _)
    (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)))

private theorem zero_iff (a b : ℤ) (x : Aux G → ℤ) :
    eval (Sum.elim (fun i : Bool => if i then b else a) x) (certificate G) = 0 ↔
    eval (fun i => x (.inl i)) (energy G) = 0 ∧
    x (.inl (.inr (.inl false))) = (a+b)^2+a ∧
    a = four (fun k => x (.inr (false,k))) ∧ b = four (fun k => x (.inr (true,k))) := by
  simp only [certificate,map_add,map_pow,eval_rename]
  rw [add_eq_zero_iff_of_nonneg (energy_nonneg G _)
        (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _))),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp [sub_eq_zero,codeError,check,input,digit,slot,four,Function.comp_def]

private theorem energy_iff (a : ℤ) :
    (∃ v : J G → ℤ, eval v (energy G) = 0 ∧ v (.inr (.inl false)) = a) ↔
    ∃ z, accepts G a z := by
  constructor
  · rintro ⟨v,hv,ha⟩
    let x : Wide (Address G) := (v (.inl false),v (.inl true),fun i => v (.inr i))
    have he : values x = v := by
      funext i
      rcases i with (_|_)|i <;> rfl
    rw [← he,energy_zero] at hv
    rw [← ha]
    exact ⟨_,hv⟩
  · rintro ⟨z,hz⟩
    let x : Wide (Address G) := (0,0,Sum.elim (fun _ => a) z)
    exact ⟨values x,(energy_zero G x).mpr hz,rfl⟩

private theorem four_iff (a : ℤ) : (∃ f, a = four f) ↔ 0 ≤ a := by
  constructor
  · rintro ⟨f,rfl⟩
    exact add_nonneg (add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _))
      (sq_nonneg _)) (sq_nonneg _)
  · intro h
    obtain ⟨w,x,y,z,he⟩ := Nat.sum_four_squares a.toNat
    refine ⟨![w,x,y,z],?_⟩
    change a = (w : ℤ)^2 + (x : ℤ)^2 + (y : ℤ)^2 + (z : ℤ)^2
    rw [← Int.toNat_of_nonneg h]
    exact_mod_cast he.symm

private theorem projection (a b : ℤ) :
    (∃ x : Aux G → ℤ, eval (Sum.elim (fun i : Bool => if i then b else a) x)
      (certificate G) = 0) ↔ 0 ≤ a ∧ 0 ≤ b ∧ ∃ z, accepts G ((a+b)^2+a) z := by
  rw [← four_iff,← four_iff,← energy_iff]
  constructor
  · rintro ⟨x,hx⟩
    obtain ⟨hv,he,ha,hb⟩ := (zero_iff G a b x).mp hx
    exact ⟨⟨_,ha⟩,⟨_,hb⟩,fun i => x (.inl i),hv,he⟩
  · rintro ⟨⟨f,ha⟩,⟨g,hb⟩,v,hv,he⟩
    let x : Aux G → ℤ := Sum.elim v (fun p => if p.1 then g p.2 else f p.2)
    exact ⟨x,(zero_iff G a b x).mpr ⟨hv,he,ha,hb⟩⟩

end

theorem quartic {R : ℕ → ℕ → Prop} (h : REPred (Function.uncurry R)) :
    ∃ (I : Type) (_ : Fintype I) (P : MvPolynomial (Bool ⊕ I) ℤ),
      P.totalDegree ≤ 4 ∧ (∀ x, 0 ≤ eval x P) ∧
      ∀ a b : ℤ, (∃ x : I → ℤ, eval (Sum.elim (fun i : Bool => if i then b else a) x) P = 0) ↔
        0 ≤ a ∧ 0 ≤ b ∧ R a.toNat b.toNat := by
  have hr : REPred (fun n => Function.uncurry R (decode n)) :=
    Partrec.comp h decode_prim.to_comp
  obtain ⟨G,hG⟩ := FixedMachine.tape hr
  refine ⟨Aux G,inferInstance,certificate G,degree_bound G,pos G,fun a b => ?_⟩
  rw [projection,accepts_iff]
  refine and_congr_right fun ha => and_congr_right fun hb => ?_
  have ht := hG ((a.toNat+b.toNat)^2+a.toNat)
  rw [decode_code] at ht
  push_cast at ht
  rw [Int.toNat_of_nonneg ha,Int.toNat_of_nonneg hb] at ht
  exact ht.symm

end BinaryWitness
