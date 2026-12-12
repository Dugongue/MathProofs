import Mathproof.ManinCubicEdits

/-!
# A single connected component of a cubic integer graph

For every recursively enumerable set, a single component cuts out exactly
that set on a marked affine ray. One endpoint is fixed for all inputs.

The upper layer carries the original cubic. The lower layer joins the reset
states of all keys. The quadratic cost of leaving the upper layer is zero
only at a reset state when the two keys agree. Multiplying this cost by a
linear switch preserves the cubic bound.
-/

namespace ManinBilinear.CubicHub

open MvPolynomial CubicEdits ProductEdit SelectorEdit
open FixedImage (Program)

variable {U : Type}

def energy (P L : (U → ℤ) → ℤ) (t : ℤ) (x : U → ℤ) :=
  t * (t - 1) + 4 * P x + 4 * (1 - t) * L x

def graph (P L : (U → ℤ) → ℤ) (v : Bool ⊕ U → ℤ) :=
  copyKey v = 2 * energy P L (key v) (data v)

variable (P L : (U → ℤ) → ℤ)

theorem upper (x : U → ℤ) : graph P L (pack 1 0 x) ↔ P x = 0 := by
  change (0 : ℤ) = 2 * energy P L 1 x ↔ _
  unfold energy
  omega

theorem lift_upper {x y : U → ℤ} (w : Chain (fun v => P v = 0) x y) :
    Chain (graph P L) (pack 1 0 x) (pack 1 0 y) := by
  induction w with
  | stay h => exact .stay ((upper P L _).mpr h)
  | step hx hy e =>
    obtain ⟨i,hi,hj⟩ := e
    refine .step ((upper P L _).mpr hx) ((upper P L _).mpr hy) ⟨.inr i,hi,?_⟩
    rintro (j|j) h
    · rfl
    · exact hj j (by simpa using h)
  | rev _ ih => exact ih.rev
  | join _ _ ih jk => exact ih.join jk

/-- A path from the upper layer to the lower one first reaches a zero of
the cost within the original component. The cost can have either sign. -/
theorem exit {x y : U → ℤ} (hx : P x = 0)
    (w : Chain (graph P L) (pack 1 0 x) (pack 0 0 y)) :
    ∃ z, Chain (fun v => P v = 0) x z ∧ L z = 0 := by
  by_contra hno
  let A (v : Bool ⊕ U → ℤ) := key v = 1 ∧ copyKey v = 0 ∧
    Chain (fun u => P u = 0) x (data v)
  have keep {u v : Bool ⊕ U → ℤ} (hu : graph P L u) (hv : graph P L v)
      (e : flip u v) (ha : A u) : A v := by
    obtain ⟨a,b,c⟩ := ha
    have hn : L (data u) ≠ 0 := fun h => hno ⟨_,c,h⟩
    unfold graph energy at hu hv
    rw [a,b] at hu
    have pu : P (data u) = 0 := by omega
    rcases split_flip e with ⟨es,ed⟩|⟨es,ed⟩
    · rw [← ed,pu] at hv
      have hf : switches u false = 1 := a
      have ht : switches u true = 0 := b
      unfold key copyKey at hv
      change switches v true = 2 * (switches v false * (switches v false - 1) +
        4 * 0 + 4 * (1 - switches v false) * L (data u)) at hv
      rcases es with ⟨i,hi,hj⟩|⟨i,hi,hj⟩ <;> cases i
      · have h := hj true (by decide)
        rw [show switches v false = 2 by omega] at hv
        omega
      · have h := hj false (by decide)
        omega
      · have h := hj true (by decide)
        rw [show switches v false = 0 by omega] at hv
        omega
      · have h := hj false (by decide)
        omega
    · have av : key v = 1 := (congrFun es false).symm.trans a
      have bv : copyKey v = 0 := (congrFun es true).symm.trans b
      rw [av,bv] at hv
      have pv : P (data v) = 0 := by omega
      refine ⟨av,bv,c.join ?_⟩
      rcases ed with e | e
      · exact .step pu pv e
      · exact (Chain.step pv pu e).rev
  have invariant {u v} (p : Chain (graph P L) u v) : A u ↔ A v := by
    induction p with
    | stay _ => rfl
    | step hu hv e => exact ⟨keep hu hv (.inl e),keep hv hu (.inr e)⟩
    | rev _ ih => exact ih.symm
    | join _ _ ih jk => exact ih.trans jk
  have h : (0 : ℤ) = 1 := ((invariant w).mp ⟨rfl,rfl,.stay hx⟩).1
  omega

noncomputable section

variable {S I : Type} [Fintype S] [Fintype I]

def cost (x : Vars S I → ℤ) :=
  key x - copyKey x + ∑ i, (data x i)^2

def costPoly (S I : Type) [Fintype S] [Fintype I] : MvPolynomial (Vars S I) ℤ :=
  X (.inl false) - X (.inl true) + ∑ i : S ⊕ I, X (.inr i)^2

theorem eval_cost (x : Vars S I → ℤ) : eval x (costPoly S I) = cost x := by
  simp [costPoly,cost,key,copyKey,data]

def hub (P : MvPolynomial (Vars S I) ℤ) : MvPolynomial (Bool ⊕ Vars S I) ℤ :=
  let t : MvPolynomial (Bool ⊕ Vars S I) ℤ := X (.inl false)
  X (.inl true) - C 2 * (t * (t - 1) + C 4 * rename Sum.inr P +
    C 4 * (1 - t) * rename Sum.inr (costPoly S I))

theorem hub_zeros (P : MvPolynomial (Vars S I) ℤ) :
    (fun v => eval v (hub P) = 0) = graph (fun x => eval x P) cost := by
  funext v
  apply propext
  simp only [hub,map_sub,map_mul,map_add,map_one,eval_C,eval_X,eval_rename,
    eval_cost,sub_eq_zero]
  rfl

theorem degree (P : MvPolynomial (Vars S I) ℤ) (h : P.totalDegree ≤ 3) :
    (hub P).totalDegree ≤ 3 := by
  have g : (costPoly S I).totalDegree ≤ 2 := by
    apply (totalDegree_add _ _).trans
    refine max_le ((totalDegree_sub _ _).trans (max_le (by simp) (by simp))) ?_
    apply totalDegree_finsetSum_le
    intro i _
    exact (totalDegree_pow _ _).trans (by simp)
  let t : MvPolynomial (Bool ⊕ Vars S I) ℤ := X (.inl false)
  have ht : t.totalDegree ≤ 1 := by simp [t]
  have hs : (C 4 * (1 - t)).totalDegree ≤ 1 := by
    refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact (totalDegree_sub _ _).trans (max_le (by simp) ht)
  unfold hub
  refine (totalDegree_sub _ _).trans (max_le (by simp) ((totalDegree_mul _ _).trans ?_))
  rw [totalDegree_C,zero_add]
  refine (totalDegree_add _ _).trans (max_le ((totalDegree_add _ _).trans
    (max_le ?_ ?_)) ((totalDegree_mul _ _).trans
      (Nat.add_le_add hs ((totalDegree_rename_le _ _).trans g))))
  · exact (totalDegree_mul _ _).trans ((Nat.add_le_add ht
      ((totalDegree_sub _ _).trans (max_le ht (by simp : (1 : MvPolynomial
        (Bool ⊕ Vars S I) ℤ).totalDegree ≤ 1)))).trans (by decide : 1 + 1 ≤ 3))
  · refine (totalDegree_mul _ _).trans ?_
    rw [totalDegree_C,zero_add]
    exact (totalDegree_rename_le _ _).trans h

variable (G : Program)

abbrev V (G : Program) := Vars (Sel G) (Input G)
def test (x : V G → ℤ) := eval x (cubic G)
def mark (a b : ℤ) := endpoint (Sel G) (Input G) a b

theorem marked (a b : ℤ) (hb : b = 0 ∨ b = 1) : test G (mark G a b) = 0 := by
  change zeros (cubic G) _
  rw [zero_set]
  exact endpoints G a b hb

theorem reset (a : ℤ) {z : V G → ℤ}
    (h : Chain (fun x => test G x = 0) (mark G a 1) z)
    (hc : cost z = 0) : z = mark G a 0 := by
  change Chain (zeros (cubic G)) _ _ at h
  rw [zero_set] at h
  obtain ⟨hk,hl,_⟩ := projection _ h
  change a = key z at hk
  change a = copyKey z at hl
  unfold cost at hc
  rw [← hk,← hl,sub_self,zero_add] at hc
  have h0 := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg (data z i))).mp hc
  funext i
  rcases i with (_|_)|i
  · exact hk.symm
  · exact hl.symm
  · have hz : data z i = 0 := sq_eq_zero_iff.mp (h0 i (Finset.mem_univ _))
    cases i <;> exact hz

def base (a b : ℤ) : Bool ⊕ V G → ℤ := pack 0 0 (pack a b 0)

theorem lower (a b : ℤ) : graph (test G) cost (base G a b) := by
  have ht : test G (pack a b 0) = b - a := by
    unfold test cubic
    rw [map_sub,map_add,map_mul,eval_C,eval_height,eval_X,eval_X]
    have he : height G a 0 = 0 := by
      simp [height,score,term,switches]
    change b - (a + 2 * height G a 0) = _
    rw [he,mul_zero,add_zero]
  have hc : cost (pack a b (0 : State (Sel G) (Input G))) = a - b := by
    simp [cost,pack,key,copyKey,data]
  change (0 : ℤ) = 2 * energy (test G) cost 0 (pack a b 0)
  rw [energy,ht,hc]
  omega

theorem bridge (a : ℤ) : Chain (graph (test G) cost)
    (pack 0 0 (mark G 0 0)) (pack 1 0 (mark G a 0)) := by
  have l := line (graph (test G) cost) (fun t => base G t 0)
    (fun t => lower G t 0) (fun t => by
      refine ⟨.inr (.inl false),rfl,?_⟩
      rintro (j|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim) 0 a
  have r := line (graph (test G) cost) (base G a)
    (lower G a) (fun t => by
      refine ⟨.inr (.inl true),rfl,?_⟩
      rintro (j|((_ | _)|j)) hj <;> first | rfl | exact (hj rfl).elim) 0 a
  have eq (t : ℤ) : pack 0 0 (mark G t 0) = base G t t := by
    have e : point (fun _ : Sel G => (0 : ℤ)) (0 : Input G → ℤ) = 0 := by
      funext i
      cases i <;> rfl
    unfold mark endpoint base
    rw [e]
  rw [eq]
  refine (l.join r).join ?_
  rw [← eq]
  refine .step (by rw [eq]; exact lower G a a)
    ((upper _ _ _).mpr (marked G a 0 (.inl rfl))) ⟨.inl false,rfl,?_⟩
  rintro ((_ | _)|j) hj <;> first | rfl | exact (hj rfl).elim

theorem component (a : ℤ) :
    Chain (graph (test G) cost) (pack 0 0 (mark G 0 0)) (pack 1 0 (mark G a 1)) ↔
      ∃ z, FixedEdits.accepts G a z := by
  rw [← reach G a,← zero_set]
  constructor
  · intro w
    obtain ⟨z,hz,hc⟩ := exit _ _ (marked G a 1 (.inr rfl)) w.rev
    rw [reset G a hz hc] at hz
    exact hz.rev
  · intro w
    exact (bridge G a).join (lift_upper _ _ w)

theorem one_component {R : ℕ → Prop} (h : REPred R) :
    ∃ (S I : Type) (_ : Fintype S) (_ : Fintype I)
      (P : MvPolynomial (Bool ⊕ Vars S I) ℤ),
      P.totalDegree ≤ 3 ∧
      (∀ t x, ∃! c : ℤ, eval (pack t c x) P = 0) ∧
      eval (pack 0 0 (endpoint S I 0 0)) P = 0 ∧
      (∀ a : ℤ, eval (pack 1 0 (endpoint S I a 1)) P = 0) ∧
      ∀ n : ℕ, Chain (fun v => eval v P = 0)
        (pack 0 0 (endpoint S I 0 0)) (pack 1 0 (endpoint S I n 1)) ↔ R n := by
  obtain ⟨G,hG⟩ := FixedMachine.tape h
  refine ⟨Sel G,Input G,inferInstance,inferInstance,hub (cubic G),
    degree _ (cubic_degree G),?_,?_,?_,?_⟩
  · intro t x
    have e (c : ℤ) : eval (pack t c x) (hub (cubic G)) = 0 ↔
        c = 2 * energy (test G) cost t x :=
      Iff.of_eq (congrFun (hub_zeros (cubic G)) (pack t c x))
    exact ⟨_,(e _).mpr rfl,fun c hc => (e c).mp hc⟩
  · apply (Iff.of_eq (congrFun (hub_zeros (cubic G)) _)).mpr
    have e : point (fun _ : Sel G => (0 : ℤ)) (0 : Input G → ℤ) = 0 := by
      funext i
      cases i <;> rfl
    unfold endpoint
    rw [e]
    exact lower G 0 0
  · intro a
    apply (Iff.of_eq (congrFun (hub_zeros (cubic G)) _)).mpr
    exact (upper _ _ _).mpr (marked G a 1 (.inr rfl))
  · intro n
    rw [hub_zeros]
    exact (component G n).trans ((FixedEdits.accepts_iff G n).trans (hG n).symm)

end
end ManinBilinear.CubicHub
