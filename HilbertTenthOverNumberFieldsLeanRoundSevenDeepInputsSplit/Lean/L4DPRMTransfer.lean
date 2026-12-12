import Mathproof.H10NumberFields.Interfaces
import Mathproof.ManinKPSystemGates
import Mathproof.ManinKPFreerGateAdapter

/-!
# L4: DPRM and the transfer to `K` (`DPRMTransfer`)

`IntegersDiophantine K → ¬ H10Decidable K` for every number field `K`.

Reused (no new DPRM proof):
* `ManinBilinear.KPDPRM.not_computablePred_integerGateSat` — H10 over `ℤ` is undecidable,
  from the port of Cameron Freer's `hilbert10` (DPRM, Apache-2.0) in
  `Mathproof/ManinKPFreerPort.lean` + `ManinKPFreerGateAdapter.lean`;
* `imposeIntegers_correct`, `primrec_imposeIntegers` (`ManinKPDPRM.lean`): relativising an
  integer gate system to a ring through a gate definition of `ℤ`;
* `intGateDefinable_of_systemDiophantine` (`ManinKPSystemGates.lean`): a polynomial-system
  definition of `ℤ` gives a gate definition, for a surjective constant decoding.

New here: the constant decoding `decodeQ α (cs, N) = (∑ cs_l α^l)/(N+1)`, its surjectivity onto
`K = ℚ(α)` for a primitive integral `α`, and the computable translation of gate systems over
`decodeQ α` into L1's `SysCode`s (one polynomial per gate, no new variables:
the constant gate `x_i = c/(N+1)` becomes `(N+1) x_i − c = 0`).
-/

set_option autoImplicit false

namespace H10NumberFields
namespace L4

open ManinBilinear ManinBilinear.KPDPRM

variable {K : Type} [Field K]

/-! ## Constants -/

/-- `∑_{l < |cs|} cs_l α^l`. -/
noncomputable def alphaEval (α : K) (cs : List ℤ) : K :=
  ((List.range cs.length).map fun l => (cs.getD l 0 : K) * α ^ l).sum

/-- Constant decoding: `(cs, N) ↦ (∑ cs_l α^l) / (N + 1)`. -/
noncomputable def decodeQ (α : K) (c : List ℤ × ℕ) : K :=
  alphaEval α c.1 / ((c.2 : K) + 1)

theorem listSum_range (n : ℕ) (f : ℕ → K) :
    ((List.range n).map f).sum = ∑ l ∈ Finset.range n, f l := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih, Finset.sum_range_succ]
    simp

theorem alphaEval_coeffs (α : K) (q : Polynomial ℤ) :
    alphaEval α ((List.range (q.natDegree + 1)).map q.coeff) = Polynomial.aeval α q := by
  rw [Polynomial.aeval_eq_sum_range, alphaEval, listSum_range]
  simp only [List.length_map, List.length_range]
  refine Finset.sum_congr rfl fun l hl => ?_
  have hl' : l < q.natDegree + 1 := Finset.mem_range.mp hl
  rw [zsmul_eq_mul]
  congr 2
  simp [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hl']

theorem alphaEval_singleton (α : K) (z : ℤ) : alphaEval α [z] = (z : K) := by
  simp [alphaEval]

variable [CharZero K]

theorem decodeQ_int (α : K) (z : ℤ) : decodeQ α ([z], 0) = (z : K) := by
  simp [decodeQ, alphaEval_singleton]

/-- Every element of `K = ℚ(α)` is `(integer polynomial in α) / (positive integer)`. -/
theorem exists_denom (α : K) (hα : IsIntegral ℚ α)
    (hprim : IntermediateField.adjoin ℚ {α} = ⊤) (x : K) :
    ∃ (N : ℕ) (q : Polynomial ℤ), 0 < N ∧ (N : K) * x = Polynomial.aeval α q := by
  have hx : x ∈ Algebra.adjoin ℚ {α} := by
    rw [← IntermediateField.adjoin_simple_toSubalgebra_of_isAlgebraic hα.isAlgebraic, hprim]
    trivial
  induction hx using Algebra.adjoin_induction with
  | mem y hy =>
    rw [Set.mem_singleton_iff.mp hy]
    exact ⟨1, Polynomial.X, one_pos, by simp⟩
  | algebraMap r =>
    refine ⟨r.den, Polynomial.C r.num, r.den_pos, ?_⟩
    have h1 : Polynomial.aeval α (Polynomial.C r.num) = algebraMap ℚ K (r.num : ℚ) := by
      simp
    rw [h1, ← map_natCast (algebraMap ℚ K), ← map_mul]
    congr 1
    rw [mul_comm]
    exact Rat.mul_den_eq_num r
  | add y z _ _ hy hz =>
    obtain ⟨N₁, q₁, h₁, e₁⟩ := hy
    obtain ⟨N₂, q₂, h₂, e₂⟩ := hz
    refine ⟨N₁ * N₂, Polynomial.C (N₂ : ℤ) * q₁ + Polynomial.C (N₁ : ℤ) * q₂,
      Nat.mul_pos h₁ h₂, ?_⟩
    have c₁ : Polynomial.aeval α (Polynomial.C (N₁ : ℤ)) = (N₁ : K) := by simp
    have c₂ : Polynomial.aeval α (Polynomial.C (N₂ : ℤ)) = (N₂ : K) := by simp
    rw [map_add, map_mul, map_mul, c₁, c₂]
    push_cast
    linear_combination (N₂ : K) * e₁ + (N₁ : K) * e₂
  | mul y z _ _ hy hz =>
    obtain ⟨N₁, q₁, h₁, e₁⟩ := hy
    obtain ⟨N₂, q₂, h₂, e₂⟩ := hz
    refine ⟨N₁ * N₂, q₁ * q₂, Nat.mul_pos h₁ h₂, ?_⟩
    rw [map_mul]
    push_cast
    linear_combination ((N₂ : K) * z) * e₁ + Polynomial.aeval α q₁ * e₂

theorem decodeQ_surjective (α : K) (hα : IsIntegral ℚ α)
    (hprim : IntermediateField.adjoin ℚ {α} = ⊤) : Function.Surjective (decodeQ α) := by
  intro x
  obtain ⟨N, q, hN, e⟩ := exists_denom α hα hprim x
  refine ⟨((List.range (q.natDegree + 1)).map q.coeff, N - 1), ?_⟩
  have hN' : (((N - 1 : ℕ) : K) + 1) = (N : K) := by
    rw [← Nat.cast_add_one, Nat.sub_add_cancel hN]
  have hN0 : (N : K) ≠ 0 := by exact_mod_cast hN.ne'
  rw [decodeQ, alphaEval_coeffs, hN', ← e]
  field_simp

/-! ## Gate systems to `SysCode`s -/

/-- Exponent list of `x_i`. -/
def unitExps (i : ℕ) : List ℕ := List.replicate i 0 ++ [1]

/-- Exponent list of `x_i x_j`. -/
def pairExps (i j : ℕ) : List ℕ :=
  if i = j then List.replicate i 0 ++ [2]
  else if i < j then List.replicate i 0 ++ 1 :: (List.replicate (j - i - 1) 0 ++ [1])
  else List.replicate j 0 ++ 1 :: (List.replicate (i - j - 1) 0 ++ [1])

/-- One polynomial code per gate. -/
def gateCode : Gate (List ℤ × ℕ) → PolyCode
  | .inl (i, j, k) => [(1, 0 :: unitExps i), (1, 0 :: unitExps j), (-1, 0 :: unitExps k)]
  | .inr (.inl (i, j, k)) => [(1, 0 :: pairExps i j), (-1, 0 :: unitExps k)]
  | .inr (.inr (i, c)) => ((c.2 : ℤ) + 1, 0 :: unitExps i) ::
      (List.range c.1.length).map fun l => (-(c.1.getD l 0), [l])

/-- The translation of a gate system. -/
def translate (gs : List (Gate (List ℤ × ℕ))) : SysCode := gs.map gateCode

theorem evalExps_replicate (x : ℕ → K) (i s : ℕ) (l : List ℕ) :
    evalExps x s (List.replicate i 0 ++ l) = evalExps x (s + i) l := by
  induction i generalizing s with
  | zero => simp
  | succ i ih =>
    rw [List.replicate_succ, List.cons_append, evalExps, pow_zero, one_mul, ih]
    congr 1; omega

theorem evalExps_single (x : ℕ → K) (s e : ℕ) : evalExps x s [e] = x s ^ e := by
  simp [evalExps]

theorem evalExps_unit (x : ℕ → K) (i : ℕ) : evalExps x 0 (unitExps i) = x i := by
  rw [unitExps, evalExps_replicate, evalExps_single, zero_add, pow_one]

theorem evalExps_pair (x : ℕ → K) (i j : ℕ) : evalExps x 0 (pairExps i j) = x i * x j := by
  unfold pairExps
  split_ifs with h₁ h₂
  · subst h₁; rw [evalExps_replicate, evalExps_single, zero_add, sq]
  · rw [evalExps_replicate, evalExps, evalExps_replicate, evalExps_single, zero_add, pow_one,
      pow_one, show i + 1 + (j - i - 1) = j by omega]
  · rw [evalExps_replicate, evalExps, evalExps_replicate, evalExps_single, zero_add, pow_one,
      pow_one, show j + 1 + (i - j - 1) = i by omega, mul_comm]

theorem sum_map_neg_aux (l : List ℕ) (f : ℕ → K) :
    (l.map fun a => -f a).sum = -(l.map f).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]; ring

theorem evalPoly_gateCode (α : K) (x : ℕ → K) (g : Gate (List ℤ × ℕ)) :
    evalPoly α x (gateCode g) = 0 ↔ g.Holds (decodeQ α) x := by
  rcases g with ⟨i, j, k⟩ | (⟨i, j, k⟩ | ⟨i, c⟩)
  · simp only [gateCode, evalPoly, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      evalMono, evalExps_unit]
    change _ ↔ x i + x j = x k
    constructor <;> intro h <;> push_cast at h ⊢ <;> linear_combination h
  · simp only [gateCode, evalPoly, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil,
      evalMono, evalExps_unit, evalExps_pair]
    change _ ↔ x i * x j = x k
    constructor <;> intro h <;> push_cast at h ⊢ <;> linear_combination h
  · change _ ↔ x i = decodeQ α c
    have hden : ((c.2 : K) + 1) ≠ 0 := by
      have : ((c.2 + 1 : ℕ) : K) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.succ_ne_zero _)
      simpa using this
    have hsum : ((List.range c.1.length).map
        (evalMono α x ∘ fun l => (-(c.1.getD l 0), [l]))).sum = -alphaEval α c.1 := by
      rw [alphaEval, ← sum_map_neg_aux]
      congr 1
      refine List.map_congr_left fun l _ => ?_
      simp [evalMono, evalExps]
    simp only [gateCode, evalPoly, List.map_cons, List.sum_cons, List.map_map, hsum, evalMono,
      evalExps_unit, decodeQ]
    rw [eq_div_iff hden]
    push_cast
    constructor <;> intro h <;> linear_combination h

theorem solvable_translate_iff (α : K) (gs : List (Gate (List ℤ × ℕ))) :
    Solvable K α (translate gs) ↔ gateSat (decodeQ α) gs := by
  unfold Solvable translate gateSat
  simp only [List.forall_mem_map, evalPoly_gateCode]

/-! ## Computability of the translation -/

theorem primrec_int_neg : Primrec (fun z : ℤ => -z) :=
  (Ripple.BoundedUniversality.BGP.primrec2_int_mul.comp (Primrec.const (-1)) Primrec.id).of_eq
    fun z => by simp

theorem primrec_replicate : Primrec₂ (fun a b : ℕ => List.replicate a b) :=
  (Primrec.list_map (Primrec.list_range.comp Primrec.fst)
    (Primrec.snd.comp Primrec.fst).to₂).of_eq fun p => by simp [List.map_const']

theorem primrec_unitExps : Primrec unitExps :=
  Primrec.list_append.comp (primrec_replicate.comp Primrec.id (Primrec.const 0))
    (Primrec.const [1])

theorem primrec_pairExps : Primrec₂ pairExps := by
  have hrep : Primrec₂ (fun a b : ℕ => List.replicate a b) := primrec_replicate
  have h₁ : Primrec (fun p : ℕ × ℕ => List.replicate p.1 0 ++ [2]) :=
    Primrec.list_append.comp (hrep.comp Primrec.fst (Primrec.const 0)) (Primrec.const [2])
  have h₂ : Primrec (fun p : ℕ × ℕ =>
      List.replicate p.1 0 ++ 1 :: (List.replicate (p.2 - p.1 - 1) 0 ++ [1])) :=
    Primrec.list_append.comp (hrep.comp Primrec.fst (Primrec.const 0))
      (Primrec.list_cons.comp (Primrec.const 1)
        (Primrec.list_append.comp
          (hrep.comp (Primrec.nat_sub.comp (Primrec.nat_sub.comp Primrec.snd Primrec.fst)
            (Primrec.const 1)) (Primrec.const 0)) (Primrec.const [1])))
  have h₃ : Primrec (fun p : ℕ × ℕ =>
      List.replicate p.2 0 ++ 1 :: (List.replicate (p.1 - p.2 - 1) 0 ++ [1])) :=
    Primrec.list_append.comp (hrep.comp Primrec.snd (Primrec.const 0))
      (Primrec.list_cons.comp (Primrec.const 1)
        (Primrec.list_append.comp
          (hrep.comp (Primrec.nat_sub.comp (Primrec.nat_sub.comp Primrec.fst Primrec.snd)
            (Primrec.const 1)) (Primrec.const 0)) (Primrec.const [1])))
  exact (Primrec.ite (Primrec.eq.comp Primrec.fst Primrec.snd) h₁
    (Primrec.ite (Primrec.nat_lt.comp Primrec.fst Primrec.snd) h₂ h₃)).of_eq
    fun p => by simp [pairExps]

theorem primrec_gateCode : Primrec gateCode := by
  have hmono : Primrec₂ (fun (c : ℤ) (i : ℕ) => ((c, 0 :: unitExps i) : MonoCode)) :=
    Primrec.pair Primrec.fst (Primrec.list_cons.comp (Primrec.const 0)
      (primrec_unitExps.comp Primrec.snd))
  have hadd : Primrec (fun t : ℕ × ℕ × ℕ =>
      ([(1, 0 :: unitExps t.1), (1, 0 :: unitExps t.2.1), (-1, 0 :: unitExps t.2.2)] :
        PolyCode)) :=
    Primrec.list_cons.comp (hmono.comp (Primrec.const 1) Primrec.fst)
      (Primrec.list_cons.comp (hmono.comp (Primrec.const 1) (Primrec.fst.comp Primrec.snd))
        (Primrec.list_cons.comp (hmono.comp (Primrec.const (-1)) (Primrec.snd.comp Primrec.snd))
          (Primrec.const [])))
  have hmul : Primrec (fun t : ℕ × ℕ × ℕ =>
      ([(1, 0 :: pairExps t.1 t.2.1), (-1, 0 :: unitExps t.2.2)] : PolyCode)) :=
    Primrec.list_cons.comp
      (Primrec.pair (Primrec.const 1) (Primrec.list_cons.comp (Primrec.const 0)
        (primrec_pairExps.comp Primrec.fst (Primrec.fst.comp Primrec.snd))))
      (Primrec.list_cons.comp (hmono.comp (Primrec.const (-1)) (Primrec.snd.comp Primrec.snd))
        (Primrec.const []))
  have hconst : Primrec (fun t : ℕ × (List ℤ × ℕ) =>
      ((((t.2.2 : ℤ) + 1, 0 :: unitExps t.1) : MonoCode) ::
        (List.range t.2.1.length).map fun l => ((-(t.2.1.getD l 0), [l]) : MonoCode))) := by
    refine Primrec.list_cons.comp
      (hmono.comp (Ripple.BoundedUniversality.BGP.primrec2_int_add.comp
        (Ripple.BoundedUniversality.BGP.primrec_int_ofNat.comp
          (Primrec.snd.comp Primrec.snd)) (Primrec.const 1)) Primrec.fst) ?_
    refine Primrec.list_map
      (Primrec.list_range.comp (Primrec.list_length.comp (Primrec.fst.comp Primrec.snd))) ?_
    exact Primrec.pair
      (primrec_int_neg.comp ((Primrec.list_getD 0).comp
        (Primrec.fst.comp (Primrec.snd.comp Primrec.fst)) Primrec.snd))
      (Primrec.list_cons.comp Primrec.snd (Primrec.const []))
  refine (Primrec.sumCasesOn Primrec.id (hadd.comp₂ Primrec₂.right)
    (Primrec.sumCasesOn Primrec.snd (hmul.comp₂ Primrec₂.right)
      (hconst.comp₂ Primrec₂.right)).to₂).of_eq ?_
  intro g
  rcases g with ⟨i, j, k⟩ | (⟨i, j, k⟩ | ⟨i, c⟩) <;> rfl

theorem primrec_translate : Primrec translate :=
  Primrec.list_map Primrec.id (primrec_gateCode.comp₂ Primrec₂.right)

/-! ## The transfer -/

/-- L1's `IsDiophantine` form of `ℤ ⊆ K` is a `SystemDiophantine` definition of the integer
image in the tree's syntax. -/
theorem systemDiophantine_of_integersDiophantine {L : Type} [Field L]
    (h : IntegersDiophantine L) :
    ManinKP.SystemDiophantine.{0, 0} (Set.range (Int.cast : ℤ → L)) := by
  obtain ⟨m, k, p, hp⟩ := h
  refine ⟨Fin k, Fin m, inferInstance, inferInstance,
    fun i => MvPolynomial.rename (Sum.map (fun _ => ()) id) (p i), fun a => ?_⟩
  have e (w : Fin m → L) : Sum.elim (fun _ : Unit => a) w ∘ Sum.map (fun _ : Fin 1 => ()) id =
      Sum.elim (fun _ : Fin 1 => a) w := by
    funext z; rcases z with z | z <;> rfl
  have hmem := congrArg (fun S : Set (Fin 1 → L) => (fun _ : Fin 1 => a) ∈ S) hp
  simp only [Set.mem_setOf_eq, eq_iff_iff] at hmem
  simp only [MvPolynomial.eval_rename, e, Set.mem_range]
  rw [← hmem]
  constructor
  · rintro ⟨z, rfl⟩; exact ⟨z, rfl⟩
  · rintro ⟨z, hz⟩; exact ⟨z, hz.symm⟩

/-- **DPRMTransfer**: if `ℤ` is Diophantine in a number field `K`, then H10 over `K`
(L1's encoding, any primitive integral `α`) is undecidable. -/
theorem dprmTransfer : DPRMTransfer := by
  intro K _ _ hZ ⟨α, _, hprim, hcomp⟩
  have hα : IsIntegral ℚ α := Algebra.IsIntegral.isIntegral α
  have hsurj := decodeQ_surjective α hα hprim
  obtain ⟨D, hD⟩ := intGateDefinable_of_systemDiophantine (decodeQ α) hsurj
    (systemDiophantine_of_integersDiophantine hZ)
  have hcodeP : Primrec (fun z : ℤ => ([z], (0 : ℕ))) :=
    Primrec.pair (Primrec.list_cons.comp Primrec.id (Primrec.const [])) (Primrec.const 0)
  apply not_computablePred_integerGateSat
  have hK : ComputablePred (gateSat (decodeQ α)) :=
    computablePred_pullback primrec_translate.to_comp
      (fun gs => (solvable_translate_iff α gs).symm) hcomp
  exact computablePred_pullback
    (primrec_imposeIntegers (fun z : ℤ => ([z], (0 : ℕ))) hcodeP D).to_comp
    (fun S => (imposeIntegers_correct (decodeQ α) (fun z : ℤ => ([z], (0 : ℕ)))
      (decodeQ_int α) D hD S).symm) hK

end L4
end H10NumberFields

#print axioms H10NumberFields.L4.dprmTransfer
