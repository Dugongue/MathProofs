import Mathproof.ManinFixedImage
import Mathproof.ManinUnitEdits
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.Linarith

/-!
# One fixed sextic with prescribed integer path queries

For each recursively enumerable subset R of the natural numbers there is
a single nonnegative polynomial of total degree at most six. On its
integer zero set the unit-step reachability answers for two explicit
affine families of vertices are precisely the bits of R. Only the
vertices vary with the input. All registers are unrestricted integers.

This construction combines the fixed integer tape from the Manin project
with the lattice form of the Myrisiotis edit graph question (arXiv:2611.09020).
See the Open Math target myrisiotis-2611.09020-edit-graph, repository
kolinhuang0427/open-math-results at 313fcff443d5470f67193aefae7e4f8baecf1ca0.
-/

namespace ManinBilinear.FixedEdits

open UnitEdit MvPolynomial

variable {I : Type}

abbrev Wide (I : Type) := Node (Bool ⊕ I)

def readKey (x : Wide I) := x.2.2 (.inl false)

def locked (x : Wide I) := readKey x = x.2.2 (.inl true)

def project (x : Wide I) : Node I := (x.1,x.2.1,fun i => x.2.2 (.inr i))

def embed (a : ℤ) (x : Node I) : Wide I :=
  (x.1,x.2.1,Sum.elim (fun _ => a) x.2.2)

def endpoint (I : Type) (a b : ℤ) : Wide I := embed a (base I b)

def allowed (W : ℤ → (I → ℤ) → Prop) (x : Wide I) : Prop :=
  locked x ∧ guardRows (W (readKey x)) (project x)

theorem edge_project {x y : Wide I} (hx : locked x) (hy : locked y)
    (h : Edge x y) : readKey x = readKey y ∧ Edge (project x) (project y) := by
  rcases h with ⟨u,v⟩ | ⟨u,v,w⟩ | ⟨u,v,i,hi,hj⟩
  · exact ⟨by simp [readKey,v],.inl ⟨u,by simp [project,v]⟩⟩
  · exact ⟨by simp [readKey,w],.inr (.inl ⟨u,v,by simp [project,w]⟩)⟩
  · cases i with
    | inl b =>
      unfold locked readKey at hx hy
      cases b
      · have he := hj (.inl true) (by simp)
        omega
      · have he := hj (.inl false) (by simp)
        omega
    | inr i =>
      exact ⟨(hj (.inl false) (by simp)).symm,
        .inr (.inr ⟨u,v,i,hi,fun j h => hj (.inr j) (by simp [h])⟩)⟩

theorem edge_embed (a : ℤ) {x y : Node I} (e : Edge x y) :
    Edge (embed a x) (embed a y) := by
  rcases e with ⟨u,v⟩ | ⟨u,v,w⟩ | ⟨u,v,i,hi,hj⟩
  · exact .inl ⟨u,by simp [embed,v]⟩
  · exact .inr (.inl ⟨u,v,by simp [embed,w]⟩)
  · refine .inr (.inr ⟨u,v,.inr i,hi,?_⟩)
    rintro (j|j) h
    · rfl
    · exact hj j (by simpa using h)

theorem preservation {W : ℤ → (I → ℤ) → Prop} {x y : Wide I}
    (w : Walk (allowed W) x y) :
    readKey x = readKey y ∧ Walk (guardRows (W (readKey x))) (project x) (project y) := by
  induction w with
  | stay h => exact ⟨rfl,.stay h.2⟩
  | step h g e =>
    obtain ⟨he,hed⟩ := edge_project h.1 g.1 e
    refine ⟨he,.step h.2 ?_ hed⟩
    rw [he]
    exact g.2
  | rev _ ih =>
    refine ⟨ih.1.symm,?_⟩
    rw [← ih.1]
    exact ih.2.rev
  | join _ _ ih jk =>
    refine ⟨ih.1.trans jk.1,ih.2.join ?_⟩
    rw [ih.1]
    exact jk.2

theorem lifting {W : ℤ → (I → ℤ) → Prop} (a : ℤ) {x y : Node I}
    (w : Walk (guardRows (W a)) x y) : Walk (allowed W) (embed a x) (embed a y) := by
  have ok (u : Node I) (hu : guardRows (W a) u) : allowed W (embed a u) := ⟨rfl,hu⟩
  induction w with
  | stay h => exact .stay (ok _ h)
  | step h g e => exact .step (ok _ h) (ok _ g) (edge_embed a e)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem bridge_iff [Fintype I] (W : ℤ → (I → ℤ) → Prop) (a : ℤ) :
    Walk (allowed W) (endpoint I a 0) (endpoint I a 1) ↔ ∃ z, W a z := by
  constructor
  · intro h
    exact (bridge (W a)).mp (preservation h).2
  · intro h
    exact lifting a ((bridge (W a)).mpr h)

noncomputable section

open FixedImage (Program indices readReg Reg)

abbrev Vars (I : Type) := Bool ⊕ Bool ⊕ I
abbrev Poly (I : Type) := MvPolynomial (Vars I) ℤ

def values (x : Wide I) : Vars I → ℤ := Sum.elim (fun b => if b then x.2.1 else x.1) x.2.2

def zeros (P : Poly I) (x : Wide I) := eval (values x) P = 0

variable (G : Program)

abbrev Address (G : Program) := ↥(indices G)

def accepts (a : ℤ) (z : Reg G) : Prop :=
  readReg G z 0 = a ∧ ∀ g ∈ G, g.Holds (id : ℤ → ℤ) (readReg G z)

theorem accepts_iff (a : ℤ) :
    (∃ z, accepts G a z) ↔ ∃ f : ℕ → ℤ, f 0 = a ∧ ∀ g ∈ G, g.Holds (id : ℤ → ℤ) f := by
  constructor
  · rintro ⟨z,hz⟩
    exact ⟨readReg G z,hz⟩
  · rintro ⟨f,hf,h⟩
    let z : Reg G := fun i => f i.val
    have hr (i : ℕ) (hi : i ∈ indices G) : readReg G z i = f i := by
      simp [readReg,hi,z]
    refine ⟨z,(hr 0 (by simp [indices])).trans hf,?_⟩
    intro g hg
    have agree (j : ℕ) (hj : j ∈ gateRegisters g) : readReg G z j = f j :=
      hr j (Finset.mem_insert_of_mem (List.mem_toFinset.mpr (List.mem_flatMap.mpr ⟨g,hg,hj⟩)))
    specialize h g hg
    rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
    · simp only [Gate.Holds]
      rw [agree i (by simp [gateRegisters]), agree j (by simp [gateRegisters]),
        agree k (by simp [gateRegisters])]
      exact h
    · simp only [Gate.Holds]
      rw [agree i (by simp [gateRegisters]), agree j (by simp [gateRegisters]),
        agree k (by simp [gateRegisters])]
      exact h
    · simp only [Gate.Holds]
      rw [agree i (by simp [gateRegisters])]
      exact h

private def reg (i : ℕ) : Poly (Address G) :=
  if h : i ∈ indices G then X (.inr (.inr ⟨i,h⟩)) else 0

private def residual : Gate ℤ → Poly (Address G)
  | .inl (i,j,k) => reg G i + reg G j - reg G k
  | .inr (.inl (i,j,k)) => reg G i * reg G j - reg G k
  | .inr (.inr (i,c)) => reg G i - C c

def ctrl (b : Bool) : Poly I := X (.inl b)
def pin (b : Bool) : Poly I := X (.inr (.inl b))

def energy : Poly (Address G) :=
  (reg G 0 - pin false)^2 + ∑ i : Fin G.length, (residual G (G.get i))^2

private def guards : Poly I :=
  (pin false - pin true)^2 +
    ((ctrl false * (ctrl false - 1))^2 +
      ((ctrl true * (ctrl true - 1))^2 + (ctrl false * (ctrl true - 1))^2))

def sextic : Poly (Address G) :=
  guards + (ctrl true - ctrl false)^2 * energy G

private theorem reg_deg (i : ℕ) : (reg G i).totalDegree ≤ 1 := by
  unfold reg
  split <;> simp

private theorem residual_deg (g : Gate ℤ) : (residual G g).totalDegree ≤ 2 := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · exact (totalDegree_sub _ _).trans
      ((max_le ((totalDegree_add _ _).trans (max_le (reg_deg G i) (reg_deg G j)))
        (reg_deg G k)).trans (by decide : 1 ≤ 2))
  · exact (totalDegree_sub _ _).trans
      (max_le ((totalDegree_mul _ _).trans (Nat.add_le_add (reg_deg G i) (reg_deg G j)))
        ((reg_deg G k).trans (by decide : 1 ≤ 2)))
  · exact (totalDegree_sub_C_le _ _).trans ((reg_deg G i).trans (by decide : 1 ≤ 2))

private theorem square_bound {P : Poly I} {n : ℕ} (h : P.totalDegree ≤ n) :
    (P^2).totalDegree ≤ 2*n :=
  (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2 h)

theorem energy_deg : (energy G).totalDegree ≤ 4 := by
  have hp : (pin false : Poly (Address G)).totalDegree ≤ 1 := by simp [pin]
  have h0 := square_bound ((totalDegree_sub _ _).trans (max_le (reg_deg G 0) hp))
  refine (totalDegree_add _ _).trans (max_le (h0.trans (by decide : 2*1 ≤ 4)) ?_)
  apply totalDegree_finsetSum_le
  exact fun i _ => square_bound (residual_deg G (G.get i))

private theorem guards_deg : (guards : Poly I).totalDegree ≤ 4 := by
  have hp (b : Bool) : (pin b : Poly I).totalDegree ≤ 1 := by simp [pin]
  have hc (b : Bool) : (ctrl b : Poly I).totalDegree ≤ 1 := by simp [ctrl]
  have ht (c : Bool) : ((ctrl c : Poly I) - 1).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le (hc c) (by simp))
  have hh (b c : Bool) :
      (((ctrl b : Poly I) * (ctrl c - 1))^2).totalDegree ≤ 4 :=
    square_bound ((totalDegree_mul _ _).trans (Nat.add_le_add (hc b) (ht c)))
  have h := square_bound ((totalDegree_sub _ _).trans (max_le (hp false) (hp true)))
  exact (totalDegree_add _ _).trans (max_le (h.trans (by decide : 2*1 ≤ 4))
    ((totalDegree_add _ _).trans (max_le (hh false false)
      ((totalDegree_add _ _).trans (max_le (hh true true) (hh false true))))))

theorem degree : (sextic G).totalDegree ≤ 6 := by
  have h (b : Bool) : (ctrl b : Poly (Address G)).totalDegree ≤ 1 := by simp [ctrl]
  have hg := square_bound ((totalDegree_sub _ _).trans (max_le (h true) (h false)))
  exact (totalDegree_add _ _).trans (max_le
    ((guards_deg (I := Address G)).trans (by decide : 4 ≤ 6))
    ((totalDegree_mul _ _).trans (Nat.add_le_add hg (energy_deg G))))

private theorem eval_reg (x : Wide (Address G)) (i : ℕ) :
    eval (values x) (reg G i) = readReg G (project x).2.2 i := by
  by_cases h : i ∈ indices G <;> simp [values,reg,readReg,project,h]

/-- The second copy of the input does not enter the gate errors. -/
theorem energy_ext (x y : Wide (Address G)) (h : readKey x = readKey y)
    (e : project x = project y) : eval (values x) (energy G) = eval (values y) (energy G) := by
  have key (u : Wide (Address G)) : eval (values u) (pin false) = readKey u := by
    simp [pin,values,readKey]
  simp only [energy,map_add,map_pow,map_sub,eval_reg,key,h,e,map_sum]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rcases G.get i with ⟨a,b,c⟩ | ⟨a,b,c⟩ | ⟨a,c⟩ <;>
    simp only [residual,map_add,map_sub,map_mul,eval_reg,eval_C,e]

private theorem eval_residual (x : Wide (Address G)) (g : Gate ℤ) :
    eval (values x) (residual G g) = 0 ↔
      g.Holds (id : ℤ → ℤ) (readReg G (project x).2.2) := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩ <;>
    simp only [residual, map_add, map_sub, map_mul, eval_reg, eval_C, sub_eq_zero,
      Gate.Holds,id_eq]

theorem energy_nonneg (v : Vars (Address G) → ℤ) : 0 ≤ eval v (energy G) := by
  unfold energy
  rw [map_add,map_pow,map_sum]
  exact add_nonneg (sq_nonneg _) (Finset.sum_nonneg fun i _ => by rw [map_pow]; exact sq_nonneg _)

private theorem guards_nonneg (v : Vars I → ℤ) : 0 ≤ eval v guards := by
  simp only [guards,map_add,map_pow]
  exact add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)))

theorem nonnegative (v : Vars (Address G) → ℤ) : 0 ≤ eval v (sextic G) := by
  unfold sextic
  rw [map_add,map_mul,map_pow]
  exact add_nonneg (guards_nonneg v) (mul_nonneg (sq_nonneg _) (energy_nonneg G v))

theorem energy_zero (x : Wide (Address G)) :
    eval (values x) (energy G) = 0 ↔ accepts G (readKey x) (project x).2.2 := by
  unfold energy
  rw [map_add,map_pow,map_sum,add_eq_zero_iff_of_nonneg (sq_nonneg _)
    (Finset.sum_nonneg fun i _ => by rw [map_pow]; exact sq_nonneg _),
    Finset.sum_eq_zero_iff_of_nonneg (fun i _ => by rw [map_pow]; exact sq_nonneg _)]
  simp only [map_sub,eval_reg,map_pow,sq_eq_zero_iff,sub_eq_zero,eval_residual]
  have hr : eval (values x) (pin false) = readKey x := by simp [pin,values,readKey]
  rw [hr]
  unfold accepts
  refine and_congr Iff.rfl ?_
  constructor
  · intro h g hg
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hg
    exact h i (Finset.mem_univ _)
  · exact fun h i _ => h _ (List.get_mem G i)

private theorem guards_zero (x : Wide I) : eval (values x) guards = 0 ↔
    locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1 := by
  simp only [guards,map_add,map_pow,map_mul,map_sub,map_one,pin,ctrl,eval_X]
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _)
        (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _))),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp only [sq_eq_zero_iff,mul_eq_zero,sub_eq_zero]
  change ((_ = _) ∧ (x.1 = 0 ∨ x.1 = 1) ∧
    (x.2.1 = 0 ∨ x.2.1 = 1) ∧ (x.1 = 0 ∨ x.2.1 = 1)) ↔ _
  refine and_congr Iff.rfl ?_
  omega

theorem zero_set : zeros (sextic G) = allowed (accepts G) := by
  funext x
  apply propext
  unfold zeros sextic
  rw [map_add,map_mul,map_pow,add_eq_zero_iff_of_nonneg (guards_nonneg _)
    (mul_nonneg (sq_nonneg _) (energy_nonneg G _)),guards_zero,mul_eq_zero,
    energy_zero,sq_eq_zero_iff,map_sub,sub_eq_zero]
  have ht (b : Bool) : eval (values x) (ctrl b) = if b then x.2.1 else x.1 := by
    simp [values,ctrl]
  rw [ht,ht]
  change (locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1) ∧
    (x.2.1 = x.1 ∨ accepts G (readKey x) (project x).2.2) ↔
    locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1 ∧
      (x.1 ≠ x.2.1 → accepts G (readKey x) (project x).2.2)
  rw [show x.2.1 = x.1 ↔ x.1 = x.2.1 from eq_comm]
  tauto

theorem fixed_sextic {R : ℕ → Prop} (h : REPred R) :
    ∃ (I : Type) (_ : Fintype I) (F : Poly I),
      F.totalDegree ≤ 6 ∧ (∀ v, 0 ≤ eval v F) ∧
      ∀ n : ℕ,
        zeros F (endpoint I n 0) ∧ zeros F (endpoint I n 1) ∧
        (Walk (zeros F) (endpoint I n 0) (endpoint I n 1) ↔ R n) := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Address G,inferInstance,sextic G,degree G,nonnegative G,fun n => ?_⟩
  rw [zero_set]
  refine ⟨⟨rfl,sheet _ (.inl rfl) _⟩,⟨rfl,sheet _ (.inr rfl) _⟩,?_⟩
  exact (bridge_iff (accepts G) n).trans ((accepts_iff G n).trans (hG n).symm)


def route (F : Poly I) (n : ℕ) :=
  Walk (zeros F) (endpoint I n 0) (endpoint I n 1)

open Hilbert10 Encodable

/-- One fixed polynomial suffices even for complete reachability. -/
theorem complete_sextic :
    ∃ (I : Type) (_ : Fintype I) (F : Poly I),
      F.totalDegree ≤ 6 ∧ (∀ v, 0 ≤ eval v F) ∧
      (∀ n : ℕ, zeros F (endpoint I n 0) ∧ zeros F (endpoint I n 1)) ∧
      REPred (route F) ∧
      (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ route F) ∧
      ¬ ComputablePred (route F) := by
  let f := fun n : ℕ => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  have hf : Primrec f := Primrec.option_getD.comp Primrec.decode (Primrec.const _)
  have hR : REPred (fun n => IntSolvable (f n)) :=
    Partrec.comp rePred_intSolvable hf.to_comp
  obtain ⟨I,fi,F,hd,hn,h⟩ := fixed_sextic hR
  have he (n : ℕ) : route F n ↔ IntSolvable (f n) := (h n).2.2
  have red : IntSolvable ≤₀ route F := by
    refine ⟨encode,Primrec.encode.to_comp,fun p => ?_⟩
    rw [he]
    simp [f]
  exact ⟨I,fi,F,hd,hn,fun n => ⟨(h n).1,(h n).2.1⟩,
    REPred.of_eq hR (fun n => (he n).symm),
    fun hr => (intSolvable_re_complete hr).trans red,
    fun hc => not_computablePred_intSolvable (ComputablePred.computable_of_manyOneReducible red hc)⟩

end
end ManinBilinear.FixedEdits
