import ManinSingleFile
import Mathlib.Tactic.Ring

/-!
# Integer arithmetic for a cup-square obstruction

A unit row and local copy equations transform integer addition, multiplication,
and constant gates into two-sorted bilinear rows. Doubling only the target
converts the equations to the normalization for a mixed cup-square term.
Compare Čadek, Krčál, Matoušek, Vokřínek, and Wagner,
*Extendability of Continuous Maps Is Undecidable*, Lemma 2.1 and §5.2,
https://arxiv.org/abs/1302.2370.
-/

namespace IntegerCupSquareInput

open ManinBilinear

abbrev Term := ℤ × ℕ × ℕ
abbrev Row := List Term × ℤ
abbrev BilinearSystem := List Row

def rowValue (x y : ℕ → ℤ) (r : Row) : ℤ :=
  (r.1.map fun t => t.1 * (x t.2.1 * y t.2.2)).sum

def BilinearSat (S : BilinearSystem) : Prop :=
  ∃ x y : ℕ → ℤ, ∀ r ∈ S, rowValue x y r = r.2

def CupSat (S : BilinearSystem) : Prop :=
  ∃ x y : ℕ → ℤ, ∀ r ∈ S, 2 * rowValue x y r = r.2

def unitRow : Row := ([(1, 0, 0)], 1)

def addRow (i j k : ℕ) : Row :=
  ([(1, i+1, 0), (1, j+1, 0), (-1, k+1, 0)], 0)

def copyRow (j : ℕ) : Row :=
  ([(1, j+1, 0), (-1, 0, j+1)], 0)

def mulRow (i j k : ℕ) : Row :=
  ([(1, i+1, j+1), (-1, k+1, 0)], 0)

def constRow (i : ℕ) (z : ℤ) : Row := ([(1, i+1, 0)], z)

def gateRows : Gate ℤ → BilinearSystem
  | .inl (i,j,k) => [addRow i j k]
  | .inr (.inl (i,j,k)) => [copyRow j, mulRow i j k]
  | .inr (.inr (i,z)) => [constRow i z]

def compileGates (G : List (Gate ℤ)) : BilinearSystem :=
  unitRow :: G.flatMap gateRows

def liftAssignment (a : ℕ → ℤ) : ℕ → ℤ
  | 0 => 1
  | i+1 => a i

def decodeAssignment (x y : ℕ → ℤ) (i : ℕ) : ℤ :=
  x (i+1) * y 0

private theorem gateRows_lift (a : ℕ → ℤ) (g : Gate ℤ)
    (hg : g.Holds id a) (r : Row) (hr : r ∈ gateRows g) :
    rowValue (liftAssignment a) (liftAssignment a) r = r.2 := by
  rcases g with ⟨i,j,k⟩ | (⟨i,j,k⟩ | ⟨i,c⟩)
  · obtain rfl := List.mem_singleton.mp hr
    change a i + a j = a k at hg
    simp [addRow, rowValue, liftAssignment]
    omega
  · change a i * a j = a k at hg
    change r ∈ [copyRow j, mulRow i j k] at hr
    simp only [List.mem_cons, List.mem_nil_iff, or_false] at hr
    rcases hr with rfl | rfl
    · simp [copyRow, rowValue, liftAssignment]
    · simp [mulRow, rowValue, liftAssignment, hg]
  · obtain rfl := List.mem_singleton.mp hr
    change a i = c at hg
    simp [constRow, rowValue, liftAssignment, hg]

private theorem gateRows_sound (x y : ℕ → ℤ) (hu : x 0 * y 0 = 1) (g : Gate ℤ)
    (hg : ∀ r ∈ gateRows g, rowValue x y r = r.2) :
    g.Holds id (decodeAssignment x y) := by
  rcases g with ⟨i,j,k⟩ | (⟨i,j,k⟩ | ⟨i,c⟩)
  · have h := hg (addRow i j k) (by simp [gateRows])
    simp [rowValue, addRow] at h
    change decodeAssignment x y i + decodeAssignment x y j = decodeAssignment x y k
    unfold decodeAssignment
    omega
  · have hc := hg (copyRow j) (by simp [gateRows])
    have hm := hg (mulRow i j k) (by simp [gateRows])
    simp [rowValue, copyRow] at hc
    simp [rowValue, mulRow] at hm
    change decodeAssignment x y i * decodeAssignment x y j = decodeAssignment x y k
    unfold decodeAssignment
    have hj : x (j+1) * y 0 = x 0 * y (j+1) := by omega
    calc
      _ = (x 0 * y 0) * (x (i+1) * y (j+1)) := by rw [hj]; ring
      _ = _ := by rw [hu, one_mul]; omega
  · have h := hg (constRow i c) (by simp [gateRows])
    change decodeAssignment x y i = c
    simpa [constRow, rowValue, decodeAssignment] using h

/-- The reduction preserves each register assignment under anchor normalization. -/
theorem compileGates_fibre (G : List (Gate ℤ)) (a : ℕ → ℤ) :
    (∀ g ∈ G, g.Holds id a) ↔
      ∃ x y : ℕ → ℤ, decodeAssignment x y = a ∧
        ∀ r ∈ compileGates G, rowValue x y r = r.2 := by
  constructor
  · intro ha
    refine ⟨liftAssignment a, liftAssignment a, ?_, ?_⟩
    · funext i
      simp [decodeAssignment, liftAssignment]
    · intro r hr
      rcases List.mem_cons.mp hr with rfl | hr
      · simp [rowValue, unitRow, liftAssignment]
      · obtain ⟨g, hg, hr⟩ := List.mem_flatMap.mp hr
        exact gateRows_lift a g (ha g hg) r hr
  · rintro ⟨x,y,he,hxy⟩ g hg
    have hu : x 0 * y 0 = 1 := by
      simpa [unitRow, rowValue] using hxy unitRow (by simp [compileGates])
    rw [← he]
    apply gateRows_sound x y hu g
    intro r hr
    exact hxy r (List.mem_cons_of_mem _ (List.mem_flatMap.mpr ⟨g, hg, hr⟩))

theorem compileGates_correct (G : List (Gate ℤ)) :
    gateSat (id : ℤ → ℤ) G ↔ BilinearSat (compileGates G) := by
  constructor
  · rintro ⟨a,ha⟩
    obtain ⟨x,y,_,h⟩ := (compileGates_fibre G a).1 ha
    exact ⟨x,y,h⟩
  · rintro ⟨x,y,h⟩
    exact ⟨decodeAssignment x y, (compileGates_fibre G _).2 ⟨x,y,rfl,h⟩⟩

def doubleTargets (S : BilinearSystem) : BilinearSystem :=
  S.map fun r => (r.1, 2 * r.2)

def cupInput (G : List (Gate ℤ)) : BilinearSystem := doubleTargets (compileGates G)

theorem doubleTargets_correct (S : BilinearSystem) :
    BilinearSat S ↔ CupSat (doubleTargets S) := by
  constructor
  · rintro ⟨x,y,h⟩
    refine ⟨x,y,?_⟩
    simp only [doubleTargets, List.mem_map, forall_exists_index, and_imp]
    intro r s hs hrs
    subst r
    have hv := h s hs
    change 2 * rowValue x y s = 2 * s.2
    rw [hv]
  · rintro ⟨x,y,h⟩
    refine ⟨x,y,?_⟩
    intro r hr
    have hv := h (r.1, 2 * r.2) (List.mem_map.mpr ⟨r, hr, rfl⟩)
    change 2 * rowValue x y r = 2 * r.2 at hv
    omega

theorem cupInput_correct (G : List (Gate ℤ)) :
    gateSat (id : ℤ → ℤ) G ↔ CupSat (cupInput G) :=
  (compileGates_correct G).trans (doubleTargets_correct (compileGates G))

def Sparse (S : BilinearSystem) : Prop :=
  ∀ r ∈ S, r.1.length ≤ 3 ∧ ∀ t ∈ r.1, t.1 = 1 ∨ t.1 = -1

def EvenTargets (S : BilinearSystem) : Prop :=
  ∀ r ∈ S, ∃ z : ℤ, r.2 = 2 * z

theorem compileGates_sparse (G : List (Gate ℤ)) : Sparse (compileGates G) := by
  intro r hr
  rcases List.mem_cons.mp hr with rfl | hr
  · simp [unitRow]
  · obtain ⟨g,_,hr⟩ := List.mem_flatMap.mp hr
    rcases g with ⟨i,j,k⟩ | (⟨i,j,k⟩ | ⟨i,c⟩)
    · obtain rfl := List.mem_singleton.mp hr
      simp [addRow]
    · change r ∈ [copyRow j, mulRow i j k] at hr
      simp only [List.mem_cons, List.mem_nil_iff, or_false] at hr
      rcases hr with rfl | rfl <;> simp [copyRow, mulRow]
    · obtain rfl := List.mem_singleton.mp hr
      simp [constRow]

theorem cupInput_sparse_even (G : List (Gate ℤ)) : Sparse (cupInput G) ∧ EvenTargets (cupInput G) := by
  constructor
  · intro r hr
    obtain ⟨s,hs,rfl⟩ := List.mem_map.mp hr
    exact compileGates_sparse G s hs
  · intro r hr
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hr
    exact ⟨s.2,rfl⟩

def supportIndices (S : BilinearSystem) : List ℕ :=
  S.flatMap fun r => r.1.map fun t => max t.2.1 t.2.2 + 1

def supportBound (S : BilinearSystem) : ℕ := (supportIndices S).foldr max 0

private theorem le_foldr_max {l : List ℕ} {k : ℕ} (hk : k ∈ l) :
    k ≤ l.foldr max 0 := by
  induction l with
  | nil => simp at hk
  | cons a l ih =>
    rcases List.mem_cons.mp hk with rfl | hk
    · exact le_max_left _ _
    · exact (ih hk).trans (le_max_right _ _)

theorem term_lt_supportBound {S : BilinearSystem} {r : Row} {t : Term}
    (hr : r ∈ S) (ht : t ∈ r.1) :
    t.2.1 < supportBound S ∧ t.2.2 < supportBound S := by
  have h := le_foldr_max (l := supportIndices S)
    (List.mem_flatMap.mpr ⟨r,hr,List.mem_map.mpr ⟨t,ht,rfl⟩⟩)
  exact ⟨lt_of_lt_of_le (Nat.lt_succ_of_le (le_max_left _ _)) h,
    lt_of_lt_of_le (Nat.lt_succ_of_le (le_max_right _ _)) h⟩

def extend {n : ℕ} (x : Fin n → ℤ) (i : ℕ) : ℤ :=
  if h : i < n then x ⟨i,h⟩ else 0

def FiniteCupSat (S : BilinearSystem) : Prop :=
  ∃ x y : Fin (supportBound S) → ℤ, ∀ r ∈ S, 2 * rowValue (extend x) (extend y) r = r.2

def finiteRowValue (S : BilinearSystem) (r : Row) (hr : r ∈ S)
    (x y : Fin (supportBound S) → ℤ) : ℤ :=
  (r.1.attach.map fun t =>
    let ht := term_lt_supportBound hr t.property
    t.val.1 * (x ⟨t.val.2.1, ht.1⟩ * y ⟨t.val.2.2, ht.2⟩)).sum

theorem finiteRowValue_eq (S : BilinearSystem) (r : Row) (hr : r ∈ S)
    (x y : Fin (supportBound S) → ℤ) :
    finiteRowValue S r hr x y = rowValue (extend x) (extend y) r := by
  unfold finiteRowValue rowValue
  congr 1
  calc
    _ = r.1.attach.map (fun t =>
        t.val.1 * (extend x t.val.2.1 * extend y t.val.2.2)) := by
      apply List.map_congr_left
      intro t _
      have ht := term_lt_supportBound hr t.property
      simp [extend, ht.1, ht.2]
    _ = _ := List.attach_map_val (f := fun t : Term =>
      t.1 * (extend x t.2.1 * extend y t.2.2))

theorem finiteCupSat_iff (S : BilinearSystem) :
    FiniteCupSat S ↔ ∃ x y, ∀ (r : Row) (hr : r ∈ S), 2 * finiteRowValue S r hr x y = r.2 := by
  simp [FiniteCupSat, finiteRowValue_eq]

theorem cupSat_iff_finiteCupSat (S : BilinearSystem) : CupSat S ↔ FiniteCupSat S := by
  constructor
  · rintro ⟨x,y,h⟩
    refine ⟨(fun i => x i), (fun i => y i), ?_⟩
    intro r hr
    have hv :
      rowValue (extend (n := supportBound S) (fun i => x i))
        (extend (n := supportBound S) (fun i => y i)) r = rowValue x y r := by
      unfold rowValue
      congr 1
      apply List.map_congr_left
      intro t ht
      obtain ⟨hi,hj⟩ := term_lt_supportBound hr ht
      simp [extend, hi, hj]
    rw [hv]
    exact h r hr
  · rintro ⟨x,y,h⟩
    exact ⟨extend x, extend y, h⟩

private theorem primrec_sum {L R S : Type*} [Primcodable L] [Primcodable R] [Primcodable S]
    {f : L → S} {g : R → S} (hf : Primrec f) (hg : Primrec g) :
    Primrec (Sum.elim f g) :=
  (Primrec.sumCasesOn Primrec.id (hf.comp₂ Primrec₂.right)
    (hg.comp₂ Primrec₂.right)).of_eq (fun a => by cases a <;> rfl)

private theorem primrec_term {A : Type*} [Primcodable A] (c : ℤ)
    {i j : A → ℕ} (hi : Primrec i) (hj : Primrec j) :
    Primrec (fun a => ((c, i a, j a) : Term)) :=
  (Primrec.const c).pair (hi.pair hj)

private theorem primrec_gateRows : Primrec gateRows := by
  let T := ℕ × ℕ × ℕ
  have h1 : Primrec (fun p : T => p.1 + 1) := Primrec.succ.comp Primrec.fst
  have h2 : Primrec (fun p : T => p.2.1 + 1) := Primrec.succ.comp (Primrec.fst.comp Primrec.snd)
  have h3 : Primrec (fun p : T => p.2.2 + 1) := Primrec.succ.comp (Primrec.snd.comp Primrec.snd)
  have h0 : Primrec (fun _ : T => 0) := Primrec.const 0
  have ha : Primrec (fun p : T => addRow p.1 p.2.1 p.2.2) :=
    (Primrec.list_cons.comp (primrec_term 1 h1 h0)
      (Primrec.list_cons.comp (primrec_term 1 h2 h0)
        (Primrec.list_cons.comp (primrec_term (-1) h3 h0) (Primrec.const [])))).pair
      (Primrec.const (0 : ℤ))
  have hc : Primrec (fun p : T => copyRow p.2.1) :=
    (Primrec.list_cons.comp (primrec_term 1 h2 h0)
      (Primrec.list_cons.comp (primrec_term (-1) h0 h2) (Primrec.const []))).pair
      (Primrec.const (0 : ℤ))
  have hm : Primrec (fun p : T => mulRow p.1 p.2.1 p.2.2) :=
    (Primrec.list_cons.comp (primrec_term 1 h1 h2)
      (Primrec.list_cons.comp (primrec_term (-1) h3 h0) (Primrec.const []))).pair
      (Primrec.const (0 : ℤ))
  have hk : Primrec (fun p : ℕ × ℤ => constRow p.1 p.2) :=
    (Primrec.list_cons.comp (primrec_term 1 (Primrec.succ.comp Primrec.fst)
      (Primrec.const 0)) (Primrec.const [])).pair Primrec.snd
  exact (primrec_sum (Primrec.list_cons.comp ha (Primrec.const []))
    (primrec_sum (Primrec.list_cons.comp hc (Primrec.list_cons.comp hm (Primrec.const [])))
      (Primrec.list_cons.comp hk (Primrec.const [])))).of_eq
    (fun g => by rcases g with ⟨i,j,k⟩ | (⟨i,j,k⟩ | ⟨i,c⟩) <;> rfl)

theorem primrec_compileGates : Primrec compileGates :=
  Primrec.list_cons.comp (Primrec.const unitRow)
    (Primrec.list_flatMap Primrec.id (primrec_gateRows.comp₂ Primrec₂.right))

theorem primrec_doubleTargets : Primrec doubleTargets :=
  Primrec.list_map Primrec.id ((Primrec.fst.pair
    (Ripple.BoundedUniversality.BGP.primrec2_int_mul.comp (Primrec.const (2 : ℤ)) Primrec.snd)).comp₂
      Primrec₂.right)

theorem primrec_cupInput : Primrec cupInput := primrec_doubleTargets.comp primrec_compileGates

theorem primrec_supportBound : Primrec supportBound := by
  have ht : Primrec (fun t : Term => max t.2.1 t.2.2 + 1) :=
    Primrec.succ.comp (Primrec.nat_max.comp (Primrec.fst.comp Primrec.snd) (Primrec.snd.comp Primrec.snd))
  have hr : Primrec (fun r : Row => r.1.map fun t => max t.2.1 t.2.2 + 1) :=
    Primrec.list_map Primrec.fst (ht.comp₂ Primrec₂.right)
  have hs : Primrec supportIndices := Primrec.list_flatMap Primrec.id (hr.comp₂ Primrec₂.right)
  have hm : Primrec (fun p : ℕ × ℕ => max p.1 p.2) := Primrec.nat_max.comp Primrec.fst Primrec.snd
  exact Primrec.list_foldr hs (Primrec.const 0) (hm.comp₂ Primrec₂.right)

/-- Solvability for finite integer cup-square inputs is undecidable even with
even targets and at most three terms of sign +1 or −1 per row. -/
theorem not_computablePred_finiteCupSat_sparse_even :
    ¬ ComputablePred (fun S => Sparse S ∧ EvenTargets S ∧ FiniteCupSat S) := by
  intro h
  apply ManinBilinear.KPDPRM.not_computablePred_integerGateSat
  apply computablePred_pullback primrec_cupInput.to_comp _ h
  intro G
  obtain ⟨hs,he⟩ := cupInput_sparse_even G
  simp [hs, he, ← cupSat_iff_finiteCupSat, ← cupInput_correct]

theorem not_computablePred_finiteCupSat : ¬ ComputablePred FiniteCupSat := by
  intro h
  exact ManinBilinear.KPDPRM.not_computablePred_integerGateSat
    (computablePred_pullback primrec_cupInput.to_comp
      (fun G => (cupInput_correct G).trans (cupSat_iff_finiteCupSat _)) h)

theorem no_finiteCup_decider_on_sparse_even (D : BilinearSystem → Bool) (hD : Computable D) :
    ¬ ∀ S, Sparse S → EvenTargets S → (D S = true ↔ FiniteCupSat S) := by
  intro hd
  apply ManinBilinear.KPDPRM.not_computablePred_integerGateSat
  apply ComputablePred.computable_iff.mpr
  refine ⟨D ∘ cupInput, hD.comp primrec_cupInput.to_comp, ?_⟩
  funext G
  apply propext
  obtain ⟨hs,he⟩ := cupInput_sparse_even G
  have h := (cupInput_correct G).trans (cupSat_iff_finiteCupSat (cupInput G))
  exact h.trans (hd (cupInput G) hs he).symm

theorem not_computablePred_bilinearSat : ¬ ComputablePred BilinearSat := by
  intro h
  exact ManinBilinear.KPDPRM.not_computablePred_integerGateSat
    (computablePred_pullback primrec_compileGates.to_comp compileGates_correct h)

end IntegerCupSquareInput
