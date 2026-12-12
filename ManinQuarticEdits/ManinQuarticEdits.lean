import Mathproof.ManinFixedEdits
import Mathproof.ManinProductEdit

/-!
# A fixed nonnegative quartic with complete unit-step reachability

Compile a fixed integer gate tape into independently writable product cells.
The quadratic law xy − z + (z+h)(y+w) = 0 holds throughout the walk.
Only linear wiring conditions are switched on between the two free sheets.
Consequently every residual has degree at most two, including the controls.
Their squared sum gives a single nonnegative polynomial of degree at most four.

This is a lattice analogue of the edit graph question of Myrisiotis
(arXiv:2611.09020, Open Math target myrisiotis-2611.09020-edit-graph).
All solutions of the one polynomial are vertices. A move adds or subtracts
one in exactly one integer coordinate. Only the two endpoints vary.
-/

namespace ManinBilinear.QuarticEdits

open FixedEdits UnitEdit ProductEdit MvPolynomial
open FixedImage (Program readReg Reg indices)

noncomputable section

variable (G : Program)

abbrev Bank (G : Program) := Address G ⊕ Fin G.length
abbrev Index (G : Program) := Bank G × Slot
abbrev Data (G : Program) := Index G → ℤ

def register (d : Data G) : Reg G := fun i => d (.inl i, .arg)

def block (d : Data G) (i : Fin G.length) : Cell := fun j => d (.inr i,j)

/-- All tests in this predicate are affine linear in the registers. -/
def wire (d : Data G) (s : Fin G.length) : Gate ℤ → Prop
  | .inl (i,j,k) => readReg G (register G d) i + readReg G (register G d) j =
      readReg G (register G d) k
  | .inr (.inl (i,j,k)) =>
      block G d s .arg = readReg G (register G d) i ∧
      block G d s .mul = readReg G (register G d) j ∧
      block G d s .out = readReg G (register G d) k ∧
      block G d s .aux = -block G d s .out
  | .inr (.inr (i,c)) => readReg G (register G d) i = c

def wires (a : ℤ) (d : Data G) : Prop :=
  readReg G (register G d) 0 = a ∧ ∀ s, wire G d s (G.get s)

def good (x : Wide (Index G)) : Prop :=
  validArray (project x).2.2 ∧ allowed (wires G) x

theorem unpack {a : ℤ} {d : Data G} (hv : validArray d) (hw : wires G a d) :
    accepts G a (register G d) := by
  refine ⟨hw.1,?_⟩
  intro g hg
  obtain ⟨s,rfl⟩ := List.mem_iff_get.mp hg
  have h := hw.2 s
  generalize he : G.get s = g at h ⊢
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · exact h
  · obtain ⟨hi,hj,hk,ha⟩ := h
    have e := read_product (block G d s) (hv (.inr s)) ha
    rw [hi,hj,hk] at e
    exact e
  · exact h

private def fstVal (z : Reg G) : Bank G → ℤ
  | .inl i => z i
  | .inr s =>
    match G.get s with
    | .inr (.inl (i,_,_)) => readReg G z i
    | _ => 0

private def sndVal (z : Reg G) : Bank G → ℤ
  | .inl _ => 0
  | .inr s =>
    match G.get s with
    | .inr (.inl (_,j,_)) => readReg G z j
    | _ => 0

private def loadData (z : Reg G) : Data G :=
  spread fun j => clean (fstVal G z j) (sndVal G z j)

theorem load {a : ℤ} {z : Reg G} (hz : accepts G a z) :
    ∃ d : Data G, validArray d ∧ wires G a d ∧ ProductEdit.Chain validArray 0 d := by
  refine ⟨loadData G z,fun i => valid_clean (fstVal G z i) (sndVal G z i),
    ⟨hz.1,?_⟩,prepare_array (fstVal G z) (sndVal G z)⟩
  intro s
  have h := hz.2 _ (List.get_mem G s)
  have hr : register G (loadData G z) = z := by funext i; rfl
  generalize he : G.get s = g at h ⊢
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · exact h
  · change readReg G z i * readReg G z j = readReg G z k at h
    simp only [wire,hr]
    simp only [block,loadData,spread,clean,cell,fstVal,sndVal,he]
    exact ⟨trivial,trivial,h,trivial⟩
  · exact h

private theorem sheet_path {a b : ℤ} (hb : b = 0 ∨ b = 1)
    {u v : Data G} (w : ProductEdit.Chain validArray u v) :
    Walk (good G) (embed a (b,b,u)) (embed a (b,b,v)) := by
  have ok (d : Data G) (hd : validArray d) : good G (embed a (b,b,d)) :=
    ⟨hd,rfl,sheet (wires G a) hb d⟩
  induction w with
  | stay h => exact .stay (ok _ h)
  | step h k e =>
    exact .step (ok _ h) (ok _ k) (edge_embed a (.inr (.inr ⟨rfl,rfl,e⟩)))
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

private theorem sound {x y : Wide (Index G)} (w : Walk (good G) x y) :
    Walk (allowed fun a d => validArray d ∧ wires G a d) x y := by
  have ok (u : Wide (Index G)) (hu : good G u) :
      allowed (fun a d => validArray d ∧ wires G a d) u := by
    obtain ⟨hv,hl,h₀,h₁,h₂,h⟩ := hu
    exact ⟨hl,h₀,h₁,h₂,fun hn => ⟨hv,h hn⟩⟩
  induction w with
  | stay h => exact .stay (ok _ h)
  | step h k e => exact .step (ok _ h) (ok _ k) e
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

theorem endpoint_good (a b : ℤ) (hb : b = 0 ∨ b = 1) : good G (endpoint (Index G) a b) := by
  refine ⟨?_,rfl,sheet (wires G a) hb 0⟩
  change validArray (0 : Data G)
  intro i
  simp [valid]

theorem path_iff (a : ℤ) :
    Walk (good G) (endpoint (Index G) a 0) (endpoint (Index G) a 1) ↔ ∃ z, accepts G a z := by
  constructor
  · intro w
    obtain ⟨d,hv,hw⟩ := (bridge_iff (fun n d => validArray d ∧ wires G n d) a).mp (sound G w)
    exact ⟨_,unpack G hv hw⟩
  · rintro ⟨z,hz⟩
    obtain ⟨d,hv,hw,w⟩ := load G hz
    have l := sheet_path G (a := a) (b := 0) (.inl rfl) w
    have r := sheet_path G (a := a) (b := 1) (.inr rfl) w
    have h₀ : good G (embed a (0,0,d)) := ⟨hv,rfl,sheet (wires G a) (.inl rfl) d⟩
    have h₁ : good G (embed a (1,1,d)) := ⟨hv,rfl,sheet (wires G a) (.inr rfl) d⟩
    have hm : good G (embed a (0,1,d)) :=
      ⟨hv,rfl,le_rfl,(show (0:ℤ) ≤ 1 by decide),le_rfl,fun _ => hw⟩
    have u := Walk.step h₀ hm (edge_embed a (.inr (.inl ⟨rfl,rfl,rfl⟩)))
    have v := Walk.step hm h₁ (edge_embed a (.inl ⟨rfl,rfl⟩))
    exact ((l.join u).join v).join r.rev

variable {I : Type}

def atSlot (i : Bank G) (s : Slot) : FixedEdits.Poly (Index G) := X (.inr (.inr (i,s)))

def regVar (i : ℕ) : FixedEdits.Poly (Index G) :=
  if h : i ∈ indices G then atSlot G (.inl ⟨i,h⟩) .arg else 0

def curve (i : Bank G) : FixedEdits.Poly (Index G) :=
  atSlot G i .arg * atSlot G i .mul - atSlot G i .out +
    (atSlot G i .out + atSlot G i .aux) * (atSlot G i .mul + atSlot G i .pad)

def surface : FixedEdits.Poly (Index G) := ∑ i : Bank G, (curve G i)^2

def wireCost (s : Fin G.length) : Gate ℤ → FixedEdits.Poly (Index G)
  | .inl (i,j,k) => (regVar G i + regVar G j - regVar G k)^2
  | .inr (.inl (i,j,k)) =>
      (atSlot G (.inr s) .arg - regVar G i)^2 +
      ((atSlot G (.inr s) .mul - regVar G j)^2 +
      ((atSlot G (.inr s) .out - regVar G k)^2 +
       (atSlot G (.inr s) .aux + atSlot G (.inr s) .out)^2))
  | .inr (.inr (i,c)) => (regVar G i - C c)^2

def cost : FixedEdits.Poly (Index G) :=
  (regVar G 0 - pin false)^2 + ∑ s : Fin G.length, wireCost G s (G.get s)

private def locks : FixedEdits.Poly I :=
  (pin false - pin true)^2 +
    ((ctrl false * (ctrl false - 1))^2 +
      ((ctrl true * (ctrl true - 1))^2 + (ctrl false * (ctrl true - 1))^2))

def quartic : FixedEdits.Poly (Index G) :=
  surface G + (locks + (ctrl true - ctrl false)^2 * cost G)

private theorem square_bound {P : FixedEdits.Poly I} {n : ℕ} (h : P.totalDegree ≤ n) :
    (P^2).totalDegree ≤ 2*n :=
  (totalDegree_pow _ _).trans (Nat.mul_le_mul_left 2 h)

private theorem locks_deg : (locks : FixedEdits.Poly I).totalDegree ≤ 4 := by
  have hp (b : Bool) : (pin b : FixedEdits.Poly I).totalDegree ≤ 1 := by simp [pin]
  have hc (b : Bool) : (ctrl b : FixedEdits.Poly I).totalDegree ≤ 1 := by simp [ctrl]
  have ht (c : Bool) : ((ctrl c : FixedEdits.Poly I) - 1).totalDegree ≤ 1 :=
    (totalDegree_sub _ _).trans (max_le (hc c) (by simp))
  have hh (b c : Bool) :
      (((ctrl b : FixedEdits.Poly I) * (ctrl c - 1))^2).totalDegree ≤ 4 :=
    square_bound ((totalDegree_mul _ _).trans (Nat.add_le_add (hc b) (ht c)))
  have h := square_bound ((totalDegree_sub _ _).trans (max_le (hp false) (hp true)))
  exact (totalDegree_add _ _).trans (max_le (h.trans (by decide : 2*1 ≤ 4))
    ((totalDegree_add _ _).trans (max_le (hh false false)
      ((totalDegree_add _ _).trans (max_le (hh true true) (hh false true))))))

private theorem add_bound {P Q : FixedEdits.Poly I} {n : ℕ}
    (h : P.totalDegree ≤ n) (g : Q.totalDegree ≤ n) : (P + Q).totalDegree ≤ n :=
  (totalDegree_add _ _).trans (max_le h g)

private theorem sub_bound {P Q : FixedEdits.Poly I} {n : ℕ}
    (h : P.totalDegree ≤ n) (g : Q.totalDegree ≤ n) : (P - Q).totalDegree ≤ n :=
  (totalDegree_sub _ _).trans (max_le h g)

private theorem prod_bound {P Q : FixedEdits.Poly I}
    (h : P.totalDegree ≤ 1) (g : Q.totalDegree ≤ 1) : (P * Q).totalDegree ≤ 2 :=
  (totalDegree_mul _ _).trans (Nat.add_le_add h g)

private theorem slot_deg (i : Bank G) (s : Slot) : (atSlot G i s).totalDegree ≤ 1 := by
  simp [atSlot]

private theorem regVar_deg (i : ℕ) : (regVar G i).totalDegree ≤ 1 := by
  unfold regVar
  split
  · exact slot_deg _ _ _
  · simp

theorem curve_deg (i : Bank G) : (curve G i).totalDegree ≤ 2 := by
  have h := slot_deg G i
  exact add_bound (sub_bound (prod_bound (h .arg) (h .mul))
    ((h .out).trans (by decide : 1 ≤ 2)))
    (prod_bound (add_bound (h .out) (h .aux)) (add_bound (h .mul) (h .pad)))

theorem surface_deg : (surface G).totalDegree ≤ 4 := by
  apply totalDegree_finsetSum_le
  exact fun i _ => square_bound (curve_deg G i)

theorem wireCost_deg (s : Fin G.length) (g : Gate ℤ) :
    (wireCost G s g).totalDegree ≤ 2 := by
  have h := regVar_deg G
  have a := slot_deg G (.inr s)
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · exact square_bound (sub_bound (add_bound (h i) (h j)) (h k))
  · exact add_bound (square_bound (sub_bound (a .arg) (h i)))
      (add_bound (square_bound (sub_bound (a .mul) (h j)))
        (add_bound (square_bound (sub_bound (a .out) (h k)))
          (square_bound (add_bound (a .aux) (a .out)))))
  · exact square_bound ((totalDegree_sub_C_le _ _).trans (h i))

theorem cost_deg : (cost G).totalDegree ≤ 2 := by
  have hp : (pin false : FixedEdits.Poly (Index G)).totalDegree ≤ 1 := by simp [pin]
  refine add_bound (square_bound (sub_bound (regVar_deg G 0) hp)) ?_
  apply totalDegree_finsetSum_le
  exact fun s _ => wireCost_deg _ _ _

theorem quartic_degree : (quartic G).totalDegree ≤ 4 := by
  have h (b : Bool) : (ctrl b : FixedEdits.Poly (Index G)).totalDegree ≤ 1 := by simp [ctrl]
  have hg := square_bound (sub_bound (h true) (h false))
  exact add_bound (surface_deg G) (add_bound locks_deg
    ((totalDegree_mul _ _).trans (Nat.add_le_add hg (cost_deg G))))

theorem surface_nonneg (v : Vars (Index G) → ℤ) : 0 ≤ eval v (surface G) := by
  unfold surface
  rw [map_sum]
  exact Finset.sum_nonneg fun i _ => by rw [map_pow]; exact sq_nonneg _

theorem wireCost_nonneg (v : Vars (Index G) → ℤ) (s : Fin G.length) (g : Gate ℤ) :
    0 ≤ eval v (wireCost G s g) := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩ <;> simp only [wireCost,map_add,map_pow]
  · exact sq_nonneg _
  · exact add_nonneg (sq_nonneg _)
      (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)))
  · exact sq_nonneg _

theorem cost_nonneg (v : Vars (Index G) → ℤ) : 0 ≤ eval v (cost G) := by
  unfold cost
  rw [map_add,map_pow,map_sum]
  exact add_nonneg (sq_nonneg _) (Finset.sum_nonneg fun s _ => wireCost_nonneg G v s _)

private theorem locks_nonneg (v : Vars I → ℤ) : 0 ≤ eval v locks := by
  simp only [locks,map_add,map_pow]
  exact add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)))

theorem quartic_nonnegative (v : Vars (Index G) → ℤ) : 0 ≤ eval v (quartic G) := by
  unfold quartic
  rw [map_add,map_add,map_mul,map_pow]
  exact add_nonneg (surface_nonneg G v)
    (add_nonneg (locks_nonneg v) (mul_nonneg (sq_nonneg _) (cost_nonneg G v)))

theorem eval_slot (x : Wide (Index G)) (i : Bank G) (s : Slot) :
    eval (values x) (atSlot G i s) = (project x).2.2 (i,s) := by
  simp [atSlot,values,project]

theorem eval_regVar (x : Wide (Index G)) (i : ℕ) :
    eval (values x) (regVar G i) = readReg G (register G (project x).2.2) i := by
  by_cases h : i ∈ indices G <;> simp [regVar,eval_slot,readReg,register,h]

theorem surface_zero (x : Wide (Index G)) :
    eval (values x) (surface G) = 0 ↔ validArray (project x).2.2 := by
  unfold surface
  rw [map_sum,Finset.sum_eq_zero_iff_of_nonneg (fun i _ => by rw [map_pow]; exact sq_nonneg _)]
  simp only [map_pow,sq_eq_zero_iff,curve,map_add,map_sub,map_mul,eval_slot,validArray,valid]
  exact ⟨fun h i => h i (Finset.mem_univ _),fun h i _ => h i⟩

theorem wireCost_zero (x : Wide (Index G)) (s : Fin G.length) (g : Gate ℤ) :
    eval (values x) (wireCost G s g) = 0 ↔ wire G (project x).2.2 s g := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · simp only [wireCost,wire,map_pow,sq_eq_zero_iff,map_sub,map_add,eval_regVar,sub_eq_zero]
  · simp only [wireCost,wire,map_add,map_pow]
    rw [add_eq_zero_iff_of_nonneg (sq_nonneg _)
          (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _))),
        add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)),
        add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
    have he (a b : ℤ) : a + b = 0 ↔ a = -b := by omega
    simp only [sq_eq_zero_iff,map_sub,eval_slot,eval_regVar,sub_eq_zero,he,block]
  · simp only [wireCost,wire,map_pow,sq_eq_zero_iff,map_sub,eval_regVar,eval_C,sub_eq_zero]

theorem cost_zero (x : Wide (Index G)) :
    eval (values x) (cost G) = 0 ↔ wires G (readKey x) (project x).2.2 := by
  unfold cost
  rw [map_add,map_pow,map_sum,add_eq_zero_iff_of_nonneg (sq_nonneg _)
    (Finset.sum_nonneg fun s _ => wireCost_nonneg G _ s _),
    Finset.sum_eq_zero_iff_of_nonneg (fun s _ => wireCost_nonneg G _ s _)]
  have hr : eval (values x) (pin false) = readKey x := by simp [pin,values,readKey]
  simp only [map_sub,sq_eq_zero_iff,sub_eq_zero,eval_regVar,hr,wireCost_zero,wires]
  exact and_congr Iff.rfl ⟨fun h i => h i (Finset.mem_univ _),fun h i _ => h i⟩

private theorem locks_zero (x : Wide I) : eval (values x) locks = 0 ↔
    locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1 := by
  simp only [locks,map_add,map_pow,map_mul,map_sub,map_one,pin,ctrl,eval_X]
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _)
        (add_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _))),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (add_nonneg (sq_nonneg _) (sq_nonneg _)),
      add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp only [sq_eq_zero_iff,mul_eq_zero,sub_eq_zero]
  change ((_ = _) ∧ (x.1 = 0 ∨ x.1 = 1) ∧
    (x.2.1 = 0 ∨ x.2.1 = 1) ∧ (x.1 = 0 ∨ x.2.1 = 1)) ↔ _
  refine and_congr Iff.rfl ?_
  omega

theorem quartic_zero_set : zeros (quartic G) = good G := by
  funext x
  apply propext
  unfold zeros quartic good
  rw [map_add,map_add,map_mul,map_pow,
    add_eq_zero_iff_of_nonneg (surface_nonneg G _)
      (add_nonneg (locks_nonneg _) (mul_nonneg (sq_nonneg _) (cost_nonneg G _))),
    surface_zero]
  refine and_congr Iff.rfl ?_
  rw [add_eq_zero_iff_of_nonneg (locks_nonneg _)
    (mul_nonneg (sq_nonneg _) (cost_nonneg G _)),locks_zero,mul_eq_zero,
    cost_zero,sq_eq_zero_iff,map_sub,sub_eq_zero]
  have ht (b : Bool) : eval (values x) (ctrl b) = if b then x.2.1 else x.1 := by
    simp [values,ctrl]
  rw [ht,ht]
  change (locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1) ∧
    (x.2.1 = x.1 ∨ wires G (readKey x) (project x).2.2) ↔
    locked x ∧ 0 ≤ x.1 ∧ x.1 ≤ x.2.1 ∧ x.2.1 ≤ 1 ∧
      (x.1 ≠ x.2.1 → wires G (readKey x) (project x).2.2)
  rw [show x.2.1 = x.1 ↔ x.1 = x.2.1 from eq_comm]
  tauto

theorem fixed_quartic {R : ℕ → Prop} (h : REPred R) :
    ∃ (I : Type) (_ : Fintype I) (F : FixedEdits.Poly I),
      F.totalDegree ≤ 4 ∧ (∀ v, 0 ≤ eval v F) ∧
      ∀ n : ℕ,
        zeros F (endpoint I n 0) ∧ zeros F (endpoint I n 1) ∧
        (Walk (zeros F) (endpoint I n 0) (endpoint I n 1) ↔ R n) := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Index G,inferInstance,quartic G,quartic_degree G,quartic_nonnegative G,fun n => ?_⟩
  rw [quartic_zero_set]
  refine ⟨endpoint_good G n 0 (.inl rfl),endpoint_good G n 1 (.inr rfl),?_⟩
  exact (path_iff G n).trans ((accepts_iff G n).trans (hG n).symm)

open Hilbert10 Encodable

/-- One fixed polynomial suffices even for complete reachability. -/
theorem complete_quartic :
    ∃ (I : Type) (_ : Fintype I) (F : FixedEdits.Poly I),
      F.totalDegree ≤ 4 ∧ (∀ v, 0 ≤ eval v F) ∧
      (∀ n : ℕ, zeros F (endpoint I n 0) ∧ zeros F (endpoint I n 1)) ∧
      REPred (route F) ∧
      (∀ {A : Type} [Primcodable A] {R : A → Prop}, REPred R → R ≤₀ route F) ∧
      ¬ ComputablePred (route F) := by
  let f := fun n : ℕ => (decode (α := PolynomialCode) n).getD ⟨[]⟩
  have hf : Primrec f := Primrec.option_getD.comp Primrec.decode (Primrec.const _)
  have hR : REPred (fun n => IntSolvable (f n)) :=
    Partrec.comp rePred_intSolvable hf.to_comp
  obtain ⟨I,fi,F,hd,hn,h⟩ := fixed_quartic hR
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
end ManinBilinear.QuarticEdits
