import Mathproof.ManinChecksumEdit
import Mathproof.ManinFixedEdits
import Mathlib.Algebra.MvPolynomial.PDeriv

/-!
# A fixed cubic integer polynomial with complete unit-step reachability

The integer gate tape in the Manin project gives a fixed list of quadratic
tests with one input. Apply the checksum and selector construction to this
list. Each selector multiplies a single quadratic test, so total degree
three suffices. The input u is encoded in an endpoint, and a second
coordinate v is determined by v = u + 2 times the selector score.
A walk cannot change either u or v by parity, and on the diagonal u = v
the graph realizes precisely the zero set of the score.

The only moves are unit changes of one integer coordinate and every
integer solution is a vertex. The two endpoint families are explicit
and affine. This develops the lattice version of the Open Math target
myrisiotis-2611.09020-edit-graph (arXiv:2611.09020).
-/

namespace ManinBilinear.CubicEdits

open MvPolynomial SelectorEdit ChecksumEdit
open ProductEdit (Step)
open FixedEdits (Address accepts accepts_iff)
open FixedImage (Program Reg readReg indices)

variable {U : Type}

def pack (a b : ℤ) (x : U → ℤ) : Bool ⊕ U → ℤ :=
  Sum.elim (fun i => if i then b else a) x

def key (v : Bool ⊕ U → ℤ) := v (.inl false)
def copyKey (v : Bool ⊕ U → ℤ) := v (.inl true)

variable (H : ℤ → (U → ℤ) → ℤ)

def law (v : Bool ⊕ U → ℤ) := copyKey v = key v + 2 * H (key v) (data v)

theorem law_step {u v : Bool ⊕ U → ℤ} (hu : law H u) (hv : law H v) (he : Step u v) :
    key u = key v ∧ copyKey u = copyKey v ∧ Step (data u) (data v) := by
  rcases split_step he with ⟨e,_⟩|⟨e,g⟩
  · obtain ⟨i,hi,hj⟩ := e
    unfold law key copyKey at hu hv
    cases i
    · have h := hj true (by decide)
      unfold switches at hi h
      omega
    · have h := hj false (by decide)
      unfold switches at hi h
      omega
  · exact ⟨congrFun e false,congrFun e true,g⟩

def level (a b : ℤ) (x : U → ℤ) := b = a + 2 * H a x

theorem projection {u v : Bool ⊕ U → ℤ} (w : ProductEdit.Chain (law H) u v) :
    key u = key v ∧ copyKey u = copyKey v ∧
    ProductEdit.Chain (level H (key u) (copyKey u)) (data u) (data v) := by
  induction w with
  | stay h => exact ⟨rfl,rfl,.stay h⟩
  | step hu hv e =>
    obtain ⟨a,b,g⟩ := law_step H hu hv e
    refine ⟨a,b,.step hu ?_ g⟩
    rw [a,b]
    exact hv
  | rev _ ih =>
    refine ⟨ih.1.symm,ih.2.1.symm,?_⟩
    rw [← ih.1,← ih.2.1]
    exact ih.2.2.rev
  | join _ _ ih jk =>
    refine ⟨ih.1.trans jk.1,ih.2.1.trans jk.2.1,ih.2.2.join ?_⟩
    rw [ih.1,ih.2.1]
    exact jk.2.2

theorem lifting (a b : ℤ) {x y : U → ℤ} (w : ProductEdit.Chain (level H a b) x y) :
    ProductEdit.Chain (law H) (pack a b x) (pack a b y) := by
  have pass (z : U → ℤ) (h : level H a b z) : law H (pack a b z) := h
  induction w with
  | stay h => exact .stay (pass _ h)
  | step hx hy e =>
    obtain ⟨i,hi,hj⟩ := e
    refine .step (pass _ hx) (pass _ hy) ⟨.inr i,hi,?_⟩
    rintro (j|j) h
    · rfl
    · exact hj j (by simpa using h)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem path_diag (a : ℤ) (x y : U → ℤ) :
    ProductEdit.Chain (law H) (pack a a x) (pack a a y) ↔
      ProductEdit.Chain (fun d => H a d = 0) x y := by
  have e : level H a a = fun d => H a d = 0 := by
    funext d
    apply propext
    unfold level
    omega
  rw [← e]
  exact ⟨fun w => (projection H w).2.2,lifting H a a⟩

noncomputable section

variable (G : Program)

abbrev Test (G : Program) := Option (Fin G.length)
abbrev Sel (G : Program) := Option (Option (Test G))
abbrev Input (G : Program) := Option (Address G)
abbrev Vars (S I : Type) := Bool ⊕ S ⊕ I
abbrev RingOf (G : Program) := MvPolynomial (Vars (Sel G) (Input G)) ℤ

def gateError (z : Reg G) : Gate ℤ → ℤ
  | .inl (i,j,k) => readReg G z i + readReg G z j - readReg G z k
  | .inr (.inl (i,j,k)) => readReg G z i * readReg G z j - readReg G z k
  | .inr (.inr (i,c)) => readReg G z i - c

def errorAt (a : ℤ) (z : Reg G) : Test G → ℤ
  | none => readReg G z 0 - a
  | some i => gateError G z (G.get i)

theorem errors_iff (a : ℤ) (z : Reg G) :
    (∀ i, errorAt G a z i = 0) ↔ accepts G a z := by
  have hg (g : Gate ℤ) : gateError G z g = 0 ↔
      g.Holds (id : ℤ → ℤ) (readReg G z) := by
    rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩ <;>
      simp only [gateError,sub_eq_zero,Gate.Holds,id_eq]
  constructor
  · intro h
    refine ⟨sub_eq_zero.mp (h none),?_⟩
    intro g hmem
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hmem
    exact (hg _).mp (h (some i))
  · rintro ⟨h₀,h⟩ (_|i)
    · exact sub_eq_zero.mpr h₀
    · exact (hg _).mpr (h _ (List.get_mem G i))

def height (a : ℤ) (u : State (Sel G) (Input G)) :=
  score (tests (padded (errorAt G a))) (switches u) (data u)

def endpoint (S I : Type) (a b : ℤ) : Vars S I → ℤ :=
  pack a a (point (fun _ => b) 0)

theorem reach (a : ℤ) :
    ProductEdit.Chain (law (height G))
      (endpoint (Sel G) (Input G) a 0) (endpoint (Sel G) (Input G) a 1) ↔
    ∃ z, accepts G a z := by
  unfold endpoint
  rw [path_diag]
  exact (ChecksumEdit.path_iff (errorAt G a)).trans (exists_congr (errors_iff G a))

theorem endpoints (a : ℤ) (b : ℤ) (hb : b = 0 ∨ b = 1) :
    law (height G) (endpoint (Sel G) (Input G) a b) := by
  let B := tests (padded (errorAt G a))
  change a = a + 2 * score B (fun _ => b) 0
  have h : ∑ j, B 0 j = 0 := balanced _
  rcases hb with rfl|rfl
  · simp [score,term]
  · simp [score,term,← Finset.mul_sum,h]

def inputVar (i : Input G) : RingOf G := X (.inr (.inr i))

def selector (j : Sel G) : RingOf G := X (.inr (.inl j))

def addr (i : ℕ) : RingOf G :=
  if h : i ∈ indices G then inputVar G (some ⟨i,h⟩) else 0

def gatePoly : Gate ℤ → RingOf G
  | .inl (i,j,k) => addr G i + addr G j - addr G k
  | .inr (.inl (i,j,k)) => addr G i * addr G j - addr G k
  | .inr (.inr (i,c)) => addr G i - C c

def paddedPoly : Option (Test G) → RingOf G
  | none => 0
  | some none => addr G 0 - X (.inl false)
  | some (some i) => gatePoly G (G.get i)

def entry (j : Option (Test G)) : RingOf G :=
  (∑ i, inputVar G i) + C (modulus (Option (Test G))) * paddedPoly G j

def testPoly : Sel G → RingOf G
  | none => -(∑ j, entry G j)
  | some j => entry G j

def heightPoly : RingOf G :=
  ∑ j, (selector G j * (selector G j - 1) + C 4 * selector G j * testPoly G j)

def cubic : RingOf G :=
  X (.inl true) - (X (.inl false) + C 2 * heightPoly G)

private theorem addr_deg (i : ℕ) : (addr G i).totalDegree ≤ 1 := by
  unfold addr
  split <;> simp [inputVar]

theorem gate_deg (g : Gate ℤ) : (gatePoly G g).totalDegree ≤ 2 := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · exact (totalDegree_sub _ _).trans
      ((max_le ((totalDegree_add _ _).trans (max_le (addr_deg G i) (addr_deg G j)))
        (addr_deg G k)).trans (by decide : 1 ≤ 2))
  · exact (totalDegree_sub _ _).trans
      (max_le ((totalDegree_mul _ _).trans (Nat.add_le_add (addr_deg G i) (addr_deg G j)))
        ((addr_deg G k).trans (by decide : 1 ≤ 2)))
  · exact (totalDegree_sub_C_le _ _).trans ((addr_deg G i).trans (by decide : 1 ≤ 2))

theorem padded_deg (j : Option (Test G)) : (paddedPoly G j).totalDegree ≤ 2 := by
  rcases j with _|(_|i)
  · simp [paddedPoly]
  · have h : (X (.inl false) : RingOf G).totalDegree ≤ 1 := by simp
    exact (totalDegree_sub _ _).trans
      ((max_le (addr_deg G 0) h).trans (by decide : 1 ≤ 2))
  · exact gate_deg G (G.get i)

private theorem scaled {P : RingOf G} {d : ℕ} (c : ℤ) (h : P.totalDegree ≤ d) :
    (C c * P).totalDegree ≤ d := by
  refine (totalDegree_mul _ _).trans ?_
  rw [totalDegree_C,zero_add]
  exact h

theorem entry_deg (j : Option (Test G)) : (entry G j).totalDegree ≤ 2 := by
  unfold entry
  refine (totalDegree_add _ _).trans (max_le ?_ (scaled G _ (padded_deg G j)))
  apply totalDegree_finsetSum_le
  intro i _
  simp [inputVar]

theorem test_deg (j : Sel G) : (testPoly G j).totalDegree ≤ 2 := by
  cases j with
  | none =>
    rw [testPoly,totalDegree_neg]
    apply totalDegree_finsetSum_le
    exact fun i _ => entry_deg G i
  | some i => exact entry_deg G i

theorem height_deg : (heightPoly G).totalDegree ≤ 3 := by
  apply totalDegree_finsetSum_le
  intro j _
  have h : (selector G j).totalDegree ≤ 1 := by simp [selector]
  have t : (selector G j - 1).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le h (by simp))
  exact (totalDegree_add _ _).trans (max_le
    (((totalDegree_mul _ _).trans (Nat.add_le_add h t)).trans (by decide : 1+1 ≤ 3))
    ((totalDegree_mul _ _).trans (Nat.add_le_add (scaled G 4 h) (test_deg G j))))

theorem cubic_degree : (cubic G).totalDegree ≤ 3 := by
  have h (b : Bool) : (X (.inl b) : RingOf G).totalDegree ≤ 3 := by simp
  exact (totalDegree_sub _ _).trans (max_le (h true)
    ((totalDegree_add _ _).trans (max_le (h false) (scaled G 2 (height_deg G)))))

/-- The derivative in the output coordinate is a unit everywhere. -/
theorem unit_partial : pderiv (.inl true) (cubic G) = 1 := by
  classical
  have ha (i : ℕ) : pderiv (.inl true) (addr G i) = 0 := by
    unfold addr
    split <;> simp [inputVar,pderiv_X]
  have hg (g : Gate ℤ) : pderiv (.inl true) (gatePoly G g) = 0 := by
    rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩ <;> simp [gatePoly,ha]
  have hp (j : Option (Test G)) : pderiv (.inl true) (paddedPoly G j) = 0 := by
    rcases j with _|(_|i) <;> simp [paddedPoly,pderiv_X,ha,hg]
  have he (j : Option (Test G)) : pderiv (.inl true) (entry G j) = 0 := by
    simp [entry,inputVar,pderiv_X,hp]
  have ht (j : Sel G) : pderiv (.inl true) (testPoly G j) = 0 := by
    cases j <;> simp [testPoly,he]
  have h₂ : pderiv (.inl true) (2 : RingOf G) = 0 := by
    rw [show (2 : RingOf G) = 1 + 1 by norm_num,map_add]
    simp
  have h₄ : pderiv (.inl true) (4 : RingOf G) = 0 := by
    rw [show (4 : RingOf G) = 2 + 2 by norm_num,map_add,h₂,add_zero]
  have hh : pderiv (.inl true) (heightPoly G) = 0 := by
    simp [heightPoly,selector,pderiv_X,ht,h₄]
  simp [cubic,hh,pderiv_X,h₂]

variable (v : Vars (Sel G) (Input G) → ℤ)

def readData : Reg G := fun i => data (data v) (some i)

theorem eval_addr (i : ℕ) : eval v (addr G i) = readReg G (readData G v) i := by
  by_cases h : i ∈ indices G <;> simp [addr,inputVar,readReg,readData,data,h]

theorem eval_gate (g : Gate ℤ) : eval v (gatePoly G g) = gateError G (readData G v) g := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩ <;>
    simp only [gatePoly,map_sub,map_add,map_mul,eval_addr,eval_C,gateError]

theorem eval_padded (j : Option (Test G)) :
    eval v (paddedPoly G j) = padded (errorAt G (key v)) (data (data v)) j := by
  rcases j with _|(_|i)
  · simp [paddedPoly,padded]
  · rw [paddedPoly,map_sub,eval_addr,eval_X]
    rfl
  · exact eval_gate G v (G.get i)

theorem eval_entry (j : Option (Test G)) :
    eval v (entry G j) = checksum (data (data v)) +
      modulus (Option (Test G)) * padded (errorAt G (key v)) (data (data v)) j := by
  unfold entry
  rw [map_add,map_sum,map_mul,eval_C,eval_padded]
  simp only [inputVar,eval_X,checksum,data]

theorem eval_test (j : Sel G) : eval v (testPoly G j) =
    tests (padded (errorAt G (key v))) (data (data v)) j := by
  cases j with
  | none =>
    simp only [testPoly,map_neg,map_sum,eval_entry,tests,balance]
  | some i => exact eval_entry G v i

theorem eval_height : eval v (heightPoly G) = height G (key v) (data v) := by
  have h (i) : eval v (selector G i) = switches (data v) i := by
    simp [selector,switches,data]
  simp only [heightPoly,map_sum,map_add,map_mul,map_sub,map_one,eval_C,h,eval_test,
    height,score,term]

variable {S I : Type}

def zeros (P : MvPolynomial (Vars S I) ℤ) (x : Vars S I → ℤ) := eval x P = 0

theorem zero_set : zeros (cubic G) = law (height G) := by
  funext x
  apply propext
  unfold zeros cubic
  rw [map_sub,map_add,map_mul,eval_C,eval_height,eval_X,eval_X,sub_eq_zero]
  rfl

theorem unique_output (a : ℤ) (x : State (Sel G) (Input G)) :
    ∃! b, zeros (cubic G) (pack a b x) := by
  rw [zero_set]
  change ∃! b, b = a + 2 * height G a x
  exact ⟨_,rfl,fun _ h => h⟩

def route (P : MvPolynomial (Vars S I) ℤ) (n : ℕ) :=
  ProductEdit.Chain (zeros P) (endpoint S I n 0) (endpoint S I n 1)

theorem fixed_cubic {R : ℕ → Prop} (h : REPred R) :
    ∃ (S I : Type) (_ : Fintype S) (_ : Fintype I) (F : MvPolynomial (Vars S I) ℤ),
      F.totalDegree ≤ 3 ∧ pderiv (.inl true) F = 1 ∧
      (∀ (a : ℤ) (x : State S I), ∃! b, zeros F (pack a b x)) ∧
      (∀ (a b : ℤ), b = 0 ∨ b = 1 → zeros F (endpoint S I a b)) ∧
      ∀ n : ℕ, route F n ↔ R n := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Sel G,Input G,inferInstance,inferInstance,cubic G,cubic_degree G,unit_partial G,
    unique_output G,?_,?_⟩
  · rw [zero_set]
    exact endpoints G
  · intro n
    unfold route
    rw [zero_set]
    exact (reach G n).trans ((accepts_iff G n).trans (hG n).symm)

open Hilbert10 Encodable

theorem complete_cubic :
    ∃ (S I : Type) (_ : Fintype S) (_ : Fintype I) (F : MvPolynomial (Vars S I) ℤ),
      F.totalDegree ≤ 3 ∧ pderiv (.inl true) F = 1 ∧
      (∀ (a : ℤ) (x : State S I), ∃! b, zeros F (pack a b x)) ∧
      (∀ (a b : ℤ), b = 0 ∨ b = 1 → zeros F (endpoint S I a b)) ∧
      REPred (route F) ∧
      (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ route F) ∧
      ¬ ComputablePred (route F) := by
  let f := fun n : ℕ => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  have hf : Primrec f := Primrec.option_getD.comp Primrec.decode (Primrec.const _)
  have hR : REPred (fun n => IntSolvable (f n)) :=
    Partrec.comp rePred_intSolvable hf.to_comp
  obtain ⟨S,I,fs,fi,F,hd,hp,hu,hs,h⟩ := fixed_cubic hR
  have red : IntSolvable ≤₀ route F := by
    refine ⟨encode,Primrec.encode.to_comp,fun p => ?_⟩
    rw [h]
    simp [f]
  exact ⟨S,I,fs,fi,F,hd,hp,hu,hs,REPred.of_eq hR (fun n => (h n).symm),
    fun hr => (intSolvable_re_complete hr).trans red,
    fun hc => not_computablePred_intSolvable (ComputablePred.computable_of_manyOneReducible red hc)⟩

end
end ManinBilinear.CubicEdits
