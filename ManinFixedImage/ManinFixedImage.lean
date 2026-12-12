import Mathproof.ManinKPFreerGateAdapter
import Mathproof.ManinKPDPRM
import Mathlib.NumberTheory.SumFourSquares
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A fixed integer gate system with one varying input

Cameron Freer's Hilbert10 gives a Diophantine polynomial for each recursively
enumerable subset of the naturals. Keep its parameter unchanged and replace
only its witnesses by sums of four squares. Compiling once yields one list
of Manin gates. The parameter appears solely in the prescribed value of
register zero. This is the fixed-system form of the inversion problem.
-/

namespace ManinBilinear.FixedMachine

open MvPolynomial

private def four {m : ℕ} (w : Fin (m * 4) → ℤ) (i : Fin m) : ℤ :=
  w (finProdFinEquiv (i, (0 : Fin 4))) ^ 2 + w (finProdFinEquiv (i, (1 : Fin 4))) ^ 2 +
    w (finProdFinEquiv (i, (2 : Fin 4))) ^ 2 + w (finProdFinEquiv (i, (3 : Fin 4))) ^ 2

private theorem four_nonneg {m : ℕ} (w : Fin (m * 4) → ℤ) (i : Fin m) : 0 ≤ four w i := by
  unfold four
  exact add_nonneg (add_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _)) (sq_nonneg _))
    (sq_nonneg _)

private theorem four_onto {m : ℕ} (y : Fin m → ℕ) :
    ∃ w : Fin (m * 4) → ℤ, ∀ i, four w i = (y i : ℤ) := by
  choose a b c d h using fun i => Nat.sum_four_squares (y i)
  let row (i : Fin m) (j : Fin 4) : ℤ :=
    if j = 0 then a i else if j = 1 then b i else if j = 2 then c i else d i
  let e : Fin m × Fin 4 ≃ Fin (m * 4) := finProdFinEquiv
  refine ⟨fun k => row (e.symm k).1 (e.symm k).2, fun i => ?_⟩
  simp [four, row, e]
  exact_mod_cast h i

private noncomputable def substFour (m : ℕ) : Fin 1 ⊕ Fin m → MvPolynomial (Fin (m * 4 + 1)) ℤ
  | .inl _ => X 0
  | .inr i =>
    X (finProdFinEquiv (i, (0 : Fin 4))).succ ^ 2 +
    X (finProdFinEquiv (i, (1 : Fin 4))).succ ^ 2 +
    X (finProdFinEquiv (i, (2 : Fin 4))).succ ^ 2 +
    X (finProdFinEquiv (i, (3 : Fin 4))).succ ^ 2

private theorem eval_four {m : ℕ} (P : MvPolynomial (Fin 1 ⊕ Fin m) ℤ)
    (a : ℤ) (w : Fin (m * 4) → ℤ) :
    eval (Fin.cons a w) (eval₂Hom C (substFour m) P) =
      eval (Sum.elim (fun _ => a) (four w)) P := by
  induction P using MvPolynomial.induction_on with
  | C c => simp
  | add p q hp hq => rw [map_add, map_add, hp, hq, map_add]
  | mul_X p i hp =>
    rw [map_mul, map_mul, hp, map_mul, eval_X]
    cases i <;> simp [substFour, four]

theorem polynomial {R : ℕ → Prop} (h : REPred R) :
    ∃ (n : ℕ) (P : MvPolynomial (Fin (n + 1)) ℤ), ∀ a : ℕ,
      R a ↔ ∃ w : Fin n → ℤ, eval (Fin.cons (a : ℤ) w) P = 0 := by
  obtain ⟨m, P, hP⟩ := (Hilbert10.dioph_iff_exists_fin_mvPolynomial
    (fun v : Fin 1 → ℕ => R (v 0))).mp (Hilbert10.REPred.dioph_nat h)
  refine ⟨m * 4, eval₂Hom C (substFour m) P, fun a => ?_⟩
  constructor
  · intro ha
    obtain ⟨y, hy⟩ := (hP (fun _ => a)).mp ha
    obtain ⟨w, hw⟩ := four_onto y
    refine ⟨w, ?_⟩
    rw [eval_four, funext hw]
    exact hy
  · rintro ⟨w, hw⟩
    rw [eval_four] at hw
    apply (hP (fun _ => a)).mpr
    refine ⟨fun i => (four w i).toNat, ?_⟩
    simpa only [Int.toNat_of_nonneg (four_nonneg w _)] using hw

theorem tape {R : ℕ → Prop} (h : REPred R) :
    ∃ G : List (Gate ℤ), ∀ a : ℕ, R a ↔
      ∃ x : ℕ → ℤ, x 0 = (a : ℤ) ∧ ∀ g ∈ G, g.Holds (id : ℤ → ℤ) x := by
  obtain ⟨n, P, hP⟩ := polynomial h
  obtain ⟨G, k, hG, _, ev⟩ := KPDPRM.exists_tape_of_polynomial
    (id : ℤ → ℤ) Function.surjective_id P (n+1) le_rfl
  refine ⟨compileTape (0 : ℤ) G [k], fun a => ?_⟩
  rw [hP]
  constructor
  · rintro ⟨w, hw⟩
    let v : Fin (n+1) → ℤ := Fin.cons (a : ℤ) w
    let x : ℕ → ℤ := fun i => if h : i < n+1 then v ⟨i,h⟩ else 0
    have hx : (fun i : Fin (n+1) => x i) = v := by
      funext i
      simp only [x, dif_pos i.isLt]
    refine ⟨evalTape id G x, ?_, ?_⟩
    · rw [evalTape_agrees id G (n+1) hG x 0 (by omega)]
      simp [x,v]
    · intro g hg
      rcases List.mem_append.mp hg with hg | hg
      · exact evalTape_holds id G (n+1) hG x g hg
      · have e : g = Gate.const k 0 := by simpa using hg
        subst g
        change evalTape id G x k = 0
        rw [ev, hx]
        exact hw
  · rintro ⟨x, h0, hx⟩
    have hG' : ∀ g ∈ G, g.Holds id x := fun g hg => hx g (List.mem_append_left _ hg)
    have hout : (Gate.const k 0).Holds id x := hx _ (List.mem_append_right _ (by simp))
    have he : Fin.cons (a : ℤ) (fun i : Fin n => x i.succ) =
        (fun i : Fin (n+1) => x i) := by
      funext i
      refine Fin.cases ?_ (fun j => ?_) i
      · simpa using h0.symm
      · simp
    refine ⟨fun i => x i.succ, ?_⟩
    rw [he, ← ev, evalTape_eq_of_holds id G x hG']
    exact hout

end ManinBilinear.FixedMachine

/-!
# A fixed quadratic map for a line of targets

The inversion problem of Bullo, Cortés, Lewis and Martínez (math/0204068)
and the degree spectra of marked spheres in the Manin problem suggest
studying one line in a fixed integral quadratic image. See the Open Math
target bullo-math0204068-quadratic-surjectivity in kolinhuang0427/open-math-results
at 313fcff443d5470f67193aefae7e4f8baecf1ca0.

A finite gate list fixes both lattices and every coefficient of the map.
One output coordinate varies. The other outputs impose a unit and the
homogenized gate identities. A four-square construction makes every output
of first coordinate at least two attainable.
-/

namespace ManinBilinear.FixedImage

abbrev Program := List (Gate ℤ)

def indices (G : Program) : Finset ℕ := insert 0 (G.flatMap gateRegisters).toFinset

abbrev Reg (G : Program) := ↥(indices G) → ℤ
abbrev Core (G : Program) := ℤ × Reg G
abbrev Rows (G : Program) := ℤ × ℤ × (Fin G.length → ℤ)
abbrev Space (G : Program) := (ℤ × ℤ × ℤ × ℤ) × ℤ × Core G × Rows G

variable (G : Program)

def readReg (x : Reg G) (i : ℕ) : ℤ :=
  if h : i ∈ indices G then x ⟨i,h⟩ else 0

private theorem read_add (x y : Reg G) (i : ℕ) :
    readReg G (x+y) i = readReg G x i + readReg G y i := by
  by_cases h : i ∈ indices G <;> simp [readReg, h]

def row (x y : Core G) : Gate ℤ → ℤ
  | .inl (i,j,k) => (readReg G x.2 i + readReg G x.2 j - readReg G x.2 k) * y.1
  | .inr (.inl (i,j,k)) => readReg G x.2 i * readReg G y.2 j - readReg G x.2 k * y.1
  | .inr (.inr (i,c)) => (readReg G x.2 i - c * x.1) * y.1

private theorem row_eq (x : Core G) (hu : x.1 ^ 2 = 1) (g : Gate ℤ) :
    row G x x g = 0 ↔ g.Holds (id : ℤ → ℤ) (fun i => readReg G x.2 i * x.1) := by
  rcases g with ⟨i,j,k⟩ | ⟨i,j,k⟩ | ⟨i,c⟩
  · simp only [row, Gate.Holds, sub_mul, add_mul, sub_eq_zero]
  · simp only [row, Gate.Holds, sub_eq_zero]
    rw [mul_mul_mul_comm, ← sq, hu, mul_one]
  · simp only [row, Gate.Holds, id_eq, sub_mul, sub_eq_zero, mul_assoc, ← sq, hu, mul_one]

def base (x y : Core G) : Rows G :=
  (x.1 * y.1, readReg G x.2 0 * y.1, fun i => row G x y (G.get i))

def output (n : ℤ) : Rows G := (1, n, 0)

theorem base_iff (n : ℤ) :
    (∃ x, base G x x = output G n) ↔
      ∃ f : ℕ → ℤ, f 0 = n ∧ ∀ g ∈ G, g.Holds (id : ℤ → ℤ) f := by
  constructor
  · rintro ⟨x,h⟩
    have hu : x.1 ^ 2 = 1 := by rw [sq]; exact congrArg Prod.fst h
    refine ⟨fun i => readReg G x.2 i * x.1, congrArg (fun z : Rows G => z.2.1) h, ?_⟩
    intro g hg
    obtain ⟨i,rfl⟩ := List.mem_iff_get.mp hg
    exact (row_eq G x hu _).mp (congrArg (fun z : Rows G => z.2.2 i) h)
  · rintro ⟨f,hf,h⟩
    let x : Core G := (1, fun i => f i.val)
    have hr (i : ℕ) (hi : i ∈ indices G) : readReg G x.2 i = f i := by
      simp [readReg, hi, x]
    refine ⟨x, Prod.ext rfl (Prod.ext ?_ ?_)⟩
    · change readReg G x.2 0 * 1 = n
      rw [hr 0 (by simp [indices]), mul_one, hf]
    · funext i
      change row G x x (G.get i) = 0
      apply (row_eq G x (by simp [x]) _).mpr
      generalize hg : G.get i = g
      have mem : g ∈ G := hg ▸ List.get_mem G i
      have agree (j : ℕ) (hj : j ∈ gateRegisters g) : readReg G x.2 j * x.1 = f j := by
        have hj' : j ∈ indices G := Finset.mem_insert_of_mem
          (List.mem_toFinset.mpr (List.mem_flatMap.mpr ⟨g, mem, hj⟩))
        rw [hr j hj']
        exact mul_one _
      specialize h g mem
      rcases g with ⟨a,b,c⟩ | ⟨a,b,c⟩ | ⟨a,c⟩
      · simp only [Gate.Holds]
        rw [agree a (by simp [gateRegisters]), agree b (by simp [gateRegisters]),
          agree c (by simp [gateRegisters])]
        exact h
      · simp only [Gate.Holds]
        rw [agree a (by simp [gateRegisters]), agree b (by simp [gateRegisters]),
          agree c (by simp [gateRegisters])]
        exact h
      · simp only [Gate.Holds]
        rw [agree a (by simp [gateRegisters])]
        exact h

private theorem base_left (x y z : Core G) : base G (x+y) z = base G x z + base G y z := by
  refine Prod.ext (add_mul _ _ _) (Prod.ext ?_ ?_)
  · simp only [base, Prod.fst_add, Prod.snd_add, read_add, add_mul]
  · funext i
    change row G (x+y) z (G.get i) = row G x z (G.get i) + row G y z (G.get i)
    rcases G.get i with ⟨a,b,c⟩ | ⟨a,b,c⟩ | ⟨a,c⟩ <;>
      simp only [row, Prod.fst_add, Prod.snd_add, read_add] <;> ring

private theorem base_right (x y z : Core G) : base G x (y+z) = base G x y + base G x z := by
  refine Prod.ext (mul_add _ _ _) (Prod.ext (mul_add _ _ _) ?_)
  funext i
  change row G x (y+z) (G.get i) = row G x y (G.get i) + row G x z (G.get i)
  rcases G.get i with ⟨a,b,c⟩ | ⟨a,b,c⟩ | ⟨a,c⟩ <;>
    simp only [row, Prod.fst_add, Prod.snd_add, read_add] <;> ring

def pair (x y : Space G) : ℤ × Rows G :=
  (x.1.1 * y.1.1 + x.1.2.1 * y.1.2.1 + x.1.2.2.1 * y.1.2.2.1 +
    x.1.2.2.2 * y.1.2.2.2 + 2 * x.2.1 * y.2.1,
    base G x.2.2.1 y.2.2.1 + x.2.1 • y.2.2.2)

private theorem pair_left (x y z : Space G) : pair G (x+y) z = pair G x z + pair G y z := by
  apply Prod.ext
  · simp only [pair, Prod.fst_add, Prod.snd_add]; ring
  · simp only [pair, Prod.fst_add, Prod.snd_add, base_left, add_smul]
    exact add_add_add_comm _ _ _ _

private theorem pair_right (x y z : Space G) : pair G x (y+z) = pair G x y + pair G x z := by
  apply Prod.ext
  · simp only [pair, Prod.fst_add, Prod.snd_add]; ring
  · simp only [pair, Prod.fst_add, Prod.snd_add, base_right, smul_add]
    exact add_add_add_comm _ _ _ _

def form : Space G →ₗ[ℤ] Space G →ₗ[ℤ] (ℤ × Rows G) :=
  (AddMonoidHom.mk'
    (fun x => (AddMonoidHom.mk' (pair G x) (pair_right G x)).toIntLinearMap)
    (fun x y => LinearMap.ext fun z => pair_left G x y z)).toIntLinearMap

theorem first (n : ℤ) :
    (∃ x, form G x x = (1, output G n)) ↔
      ∃ f : ℕ → ℤ, f 0 = n ∧ ∀ g ∈ G, g.Holds (id : ℤ → ℤ) f := by
  rw [← base_iff]
  constructor
  · rintro ⟨x,h⟩
    change pair G x x = _ at h
    have ha := congrArg Prod.fst h
    simp only [pair] at ha
    have hz : x.2.1 = 0 := by
      by_contra hn
      have ht : 0 < x.2.1 ^ 2 := sq_pos_of_ne_zero hn
      have ht' : 1 ≤ x.2.1 ^ 2 := by omega
      linarith [sq_nonneg x.1.1, sq_nonneg x.1.2.1, sq_nonneg x.1.2.2.1, sq_nonneg x.1.2.2.2]
    exact ⟨x.2.2.1, by simpa only [pair, hz, zero_smul, add_zero] using congrArg Prod.snd h⟩
  · rintro ⟨x,h⟩
    refine ⟨((1,0,0,0),0,x,0), Prod.ext rfl ?_⟩
    change base G x x + (0 : ℤ) • (0 : Rows G) = output G n
    simpa using h

theorem full (k : ℤ) (hk : 2 ≤ k) (y : Rows G) :
    ∃ x, form G x x = (k,y) := by
  obtain ⟨a,b,c,d,he⟩ := Nat.sum_four_squares (k-2).toNat
  have hh : (a : ℤ)^2 + (b : ℤ)^2 + (c : ℤ)^2 + (d : ℤ)^2 = k - 2 := by
    rw [← Int.toNat_of_nonneg (show 0 ≤ k - 2 by omega)]
    exact_mod_cast he
  have hz : base G 0 0 = 0 := by
    have e := base_left G 0 0 0
    simpa using (add_left_cancel (a := base G 0 0) (b := base G 0 0) (c := 0)
      (by simpa using e.symm))
  refine ⟨((a,b,c,d),1,0,y), ?_⟩
  change pair G _ _ = _
  apply Prod.ext
  · simp only [pair]
    linarith
  · simp [pair,hz]

end ManinBilinear.FixedImage

namespace ManinBilinear.FixedImage

def v (G : Program) (n : ℕ) : ℤ × Rows G := (1, output G n)

theorem universal_line {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program,
      (∀ k : ℤ, 2 ≤ k → ∀ y : Rows G, ∃ x, form G x x = (k,y)) ∧
      (∀ n : ℕ, (∃ x, form G x x = v G n) ↔ R n) ∧
      (∀ (n : ℕ) (k : ℤ), (∃ x, form G x x = k • v G n) ↔
        0 ≤ k ∧ (k = 1 → R n)) := by
  obtain ⟨G, hG⟩ := FixedMachine.tape h
  have hv (n : ℕ) : (∃ x, form G x x = v G n) ↔ R n :=
    (first G n).trans (hG n).symm
  refine ⟨G,full G,hv,fun n k => ?_⟩
  constructor
  · rintro ⟨x,hx⟩
    constructor
    · have hk : (pair G x x).1 = k := by
        change (form G x x).1 = k
        simp [hx,v]
      simp only [pair] at hk
      linarith [sq_nonneg x.1.1, sq_nonneg x.1.2.1, sq_nonneg x.1.2.2.1,
        sq_nonneg x.1.2.2.2, sq_nonneg x.2.1]
    · rintro rfl
      exact (hv n).mp ⟨x,by simpa using hx⟩
  · rintro ⟨hk,hr⟩
    by_cases h0 : k = 0
    · exact ⟨0,by simp [h0]⟩
    by_cases h1 : k = 1
    · subst k
      simpa using (hv n).mpr (hr rfl)
    · simpa [v] using full G k (by omega) (k • output G n)

theorem degree_line {R : ℕ → Prop} (h : REPred R) :
    ∃ G : Program, ∀ (n : ℕ) (d : ℤ),
      (∃ x, form G x x = d ^ 2 • v G n) ↔ (d ≠ 1 ∧ d ≠ -1) ∨ R n := by
  obtain ⟨G,_,_,hs⟩ := universal_line h
  refine ⟨G,fun n d => ?_⟩
  rw [hs, sq_eq_one_iff]
  have := sq_nonneg d
  tauto

end ManinBilinear.FixedImage
