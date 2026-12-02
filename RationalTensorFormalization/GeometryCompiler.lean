import Assembly
import GeometryComputabilitySearch

namespace RationalTensorComputability
open RationalTensorGeometry.Raw RationalCode Primrec

def geometryWidth (n m l : ℕ) : ℕ := n + m + l

def variableCount (width : ℕ) : ℕ := 6 * (width * width)

def entryAddress (width tag i j : ℕ) : ℕ := j + width * i + width * width * tag

def constantPolynomial (q : RationalCode) : RawPolynomial := [([], q)]

def variablePolynomial (width tag i j : ℕ) : RawPolynomial :=
  [((List.range (variableCount width)).map fun v =>
      if v = entryAddress width tag i j then 1 else 0, one)]

def sumPolynomials (n : ℕ) (f : ℕ → RawPolynomial) : RawPolynomial :=
  (List.range n).flatMap f

def tensorPolynomial (width n m l : ℕ) (T U : RawTensor) (i j k : ℕ) : RawPolynomial :=
  let N := variableCount width
  let q := tensorEntry U i j k
  constantPolynomial (q.2.1, q.1, q.2.2) ++
    sumPolynomials n fun a => sumPolynomials m fun b => sumPolynomials l fun c =>
      multiply N
        (multiply N (variablePolynomial width 0 i a) (variablePolynomial width 2 j b))
        (multiply N (variablePolynomial width 4 k c) (constantPolynomial (tensorEntry T a b c)))

def inversePolynomial (width n tag i j : ℕ) : RawPolynomial :=
  let N := variableCount width
  (if i = j then constantPolynomial (0, 1, 0) else []) ++
    sumPolynomials n fun k =>
      multiply N (variablePolynomial width tag i k) (variablePolynomial width (tag + 1) k j)

def tensorPolynomials (width n m l : ℕ) (T U : RawTensor) : List RawPolynomial :=
  (List.range n).flatMap fun i => (List.range m).flatMap fun j =>
    (List.range l).map fun k => tensorPolynomial width n m l T U i j k

def inversePolynomials (width n tag : ℕ) : List RawPolynomial :=
  (List.range n).flatMap fun i => (List.range n).map fun j => inversePolynomial width n tag i j

def tensorGeometryCode : RawInput → RawSystem
  | (n, m, l, T, U) =>
    let width := geometryWidth n m l
    (variableCount width, tensorPolynomials width n m l T U ++
      inversePolynomials width n 0 ++ inversePolynomials width m 2 ++ inversePolynomials width l 4)

private theorem prim_variableCount {α : Type} [Primcodable α] {f : α → ℕ} (hf : Primrec f) :
    Primrec (fun x => variableCount (f x)) :=
  nat_mul.comp (const 6) (nat_mul.comp hf hf)

private theorem prim_constantPolynomial {α : Type} [Primcodable α]
    {f : α → RationalCode} (hf : Primrec f) : Primrec (fun x => constantPolynomial (f x)) :=
  list_cons.comp ((const []).pair hf) (const [])

private theorem prim_variablePolynomial {α : Type} [Primcodable α]
    {w t i j : α → ℕ} (hw : Primrec w) (ht : Primrec t) (hi : Primrec i) (hj : Primrec j) :
    Primrec (fun x => variablePolynomial (w x) (t x) (i x) (j x)) := by
  have addr : Primrec (fun x => entryAddress (w x) (t x) (i x) (j x)) :=
    nat_add.comp (nat_add.comp hj (nat_mul.comp hw hi)) (nat_mul.comp (nat_mul.comp hw hw) ht)
  have test : Primrec₂ (fun x v => if v = entryAddress (w x) (t x) (i x) (j x) then 1 else 0) :=
    (Primrec.ite (Primrec.eq.comp snd (addr.comp fst)) (const 1) (const 0)).to₂
  exact list_cons.comp
    ((list_map (list_range.comp (prim_variableCount hw)) test).pair (const one)) (const [])

private theorem prim_sumPolynomials {α : Type} [Primcodable α]
    {n : α → ℕ} {f : α → ℕ → RawPolynomial} (hn : Primrec n) (hf : Primrec₂ f) :
    Primrec (fun x => sumPolynomials (n x) (f x)) :=
  list_flatMap (list_range.comp hn) hf

private theorem prim_product {α : Type} [Primcodable α]
    {N : α → ℕ} {p q : α → RawPolynomial}
    (hN : Primrec N) (hp : Primrec p) (hq : Primrec q) :
    Primrec (fun x => multiply (N x) (p x) (q x)) :=
  prim_multiply.comp (hN.pair (hp.pair hq))

private theorem prim_inversePolynomial {α : Type} [Primcodable α]
    {w n t i j : α → ℕ} (hw : Primrec w) (hn : Primrec n) (ht : Primrec t)
    (hi : Primrec i) (hj : Primrec j) :
    Primrec (fun x => inversePolynomial (w x) (n x) (t x) (i x) (j x)) := by
  refine list_append.comp (Primrec.ite (Primrec.eq.comp hi hj)
    (const (constantPolynomial (0, 1, 0))) (const [])) ?_
  have inner : Primrec (fun s : α × ℕ => multiply (variableCount (w s.1))
      (variablePolynomial (w s.1) (t s.1) (i s.1) s.2)
      (variablePolynomial (w s.1) (t s.1 + 1) s.2 (j s.1))) :=
    prim_product (prim_variableCount (hw.comp fst))
      (prim_variablePolynomial (hw.comp fst) (ht.comp fst) (hi.comp fst) snd)
      (prim_variablePolynomial (hw.comp fst) (nat_add.comp (ht.comp fst) (const 1)) snd (hj.comp fst))
  exact prim_sumPolynomials hn inner.to₂

private theorem prim_tensorPolynomial {α : Type} [Primcodable α]
    {w n m l i j k : α → ℕ} {T U : α → RawTensor}
    (hw : Primrec w) (hn : Primrec n) (hm : Primrec m) (hl : Primrec l)
    (hT : Primrec T) (hU : Primrec U) (hi : Primrec i) (hj : Primrec j) (hk : Primrec k) :
    Primrec (fun x => tensorPolynomial (w x) (n x) (m x) (l x) (T x) (U x) (i x) (j x) (k x)) := by
  have q := prim_tensorEntry hU hi hj hk
  refine list_append.comp (prim_constantPolynomial
    ((fst.comp (snd.comp q)).pair ((fst.comp q).pair (snd.comp (snd.comp q))))) ?_
  refine prim_sumPolynomials hn (prim_sumPolynomials (hm.comp fst)
    (prim_sumPolynomials (hl.comp (fst.comp fst)) ?_))
  let src : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.1) := fst.comp (fst.comp fst)
  let a : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.2) := snd.comp (fst.comp fst)
  let b : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.2) := snd.comp fst
  have w' := hw.comp src
  have hN := prim_variableCount w'
  exact prim_product hN
    (prim_product hN
      (prim_variablePolynomial w' (const 0) (hi.comp src) a)
      (prim_variablePolynomial w' (const 2) (hj.comp src) b))
    (prim_product hN
      (prim_variablePolynomial w' (const 4) (hk.comp src) snd)
      (prim_constantPolynomial (prim_tensorEntry (hT.comp src) a b snd)))

private theorem prim_inversePolynomials {α : Type} [Primcodable α] {w n t : α → ℕ}
    (hw : Primrec w) (hn : Primrec n) (ht : Primrec t) :
    Primrec (fun x => inversePolynomials (w x) (n x) (t x)) := by
  let src : Primrec (fun s : (α × ℕ) × ℕ => s.1.1) := fst.comp fst
  have inner : Primrec₂ (fun s : α × ℕ => fun j =>
      inversePolynomial (w s.1) (n s.1) (t s.1) s.2 j) :=
    (prim_inversePolynomial (hw.comp src) (hn.comp src) (ht.comp src) (snd.comp fst) snd).to₂
  exact list_flatMap (list_range.comp hn) (list_map (list_range.comp (hn.comp fst)) inner).to₂

private theorem prim_tensorPolynomials {α : Type} [Primcodable α]
    {w n m l : α → ℕ} {T U : α → RawTensor}
    (hw : Primrec w) (hn : Primrec n) (hm : Primrec m) (hl : Primrec l)
    (hT : Primrec T) (hU : Primrec U) :
    Primrec (fun x => tensorPolynomials (w x) (n x) (m x) (l x) (T x) (U x)) := by
  let src : Primrec (fun s : ((α × ℕ) × ℕ) × ℕ => s.1.1.1) := fst.comp (fst.comp fst)
  have inner : Primrec₂ (fun s : (α × ℕ) × ℕ => fun k =>
      tensorPolynomial (w s.1.1) (n s.1.1) (m s.1.1) (l s.1.1)
        (T s.1.1) (U s.1.1) s.1.2 s.2 k) :=
    (prim_tensorPolynomial (hw.comp src) (hn.comp src) (hm.comp src) (hl.comp src)
      (hT.comp src) (hU.comp src) (snd.comp (fst.comp fst)) (snd.comp fst) snd).to₂
  exact list_flatMap (list_range.comp hn) (list_flatMap (list_range.comp (hm.comp fst))
    (list_map (list_range.comp (hl.comp (fst.comp fst))) inner).to₂).to₂

theorem prim_tensorGeometryCode : Primrec tensorGeometryCode := by
  let n : Primrec (fun x : RawInput => x.1) := fst
  let m : Primrec (fun x : RawInput => x.2.1) := fst.comp snd
  let l : Primrec (fun x : RawInput => x.2.2.1) := fst.comp (snd.comp snd)
  let T : Primrec (fun x : RawInput => x.2.2.2.1) := fst.comp (snd.comp (snd.comp snd))
  let U : Primrec (fun x : RawInput => x.2.2.2.2) := snd.comp (snd.comp (snd.comp snd))
  have w : Primrec (fun x : RawInput => geometryWidth x.1 x.2.1 x.2.2.1) :=
    nat_add.comp (nat_add.comp n m) l
  exact (prim_variableCount w).pair
    (list_append.comp
      (list_append.comp
        (list_append.comp (prim_tensorPolynomials w n m l T U)
          (prim_inversePolynomials w n (const 0)))
        (prim_inversePolynomials w m (const 2)))
      (prim_inversePolynomials w l (const 4)))

open scoped BigOperators

private def entryIndex {w : ℕ} (tag : Fin 6) (i j : Fin w) : Fin (variableCount w) :=
  finProdFinEquiv (tag, finProdFinEquiv (i, j))

private theorem entryIndex_val {w : ℕ} (tag : Fin 6) (i j : Fin w) :
    (entryIndex tag i j).val = entryAddress w tag i j := rfl

private def matrixAt {w n : ℕ} (hn : n ≤ w) {K : Type*} (x : Fin (variableCount w) → K)
    (tag : Fin 6) : RationalTensorTI.Square n K :=
  Matrix.of fun i j => x (entryIndex tag (Fin.castLE hn i) (Fin.castLE hn j))

private theorem valueNeg (q : RationalCode) : value (q.2.1, q.1, q.2.2) = -value q := by
  simp only [value]
  ring

private theorem constantPolynomial_eq {w : ℕ} (q : RationalCode) :
    toPolynomial w (constantPolynomial q) = MvPolynomial.C (value q) := by
  have h : toExponent w [] = 0 := by
    ext i
    simp [coe_exponent, List.getD]
  rw [constantPolynomial, toPolynomial_cons, toPolynomial_nil, add_zero, h]
  rfl

private theorem variablePolynomial_eq {w : ℕ} (tag : Fin 6) (i j : Fin w) :
    toPolynomial (variableCount w) (variablePolynomial w tag i j) = MvPolynomial.X (entryIndex tag i j) := by
  have he :
      toExponent (variableCount w)
        ((List.range (variableCount w)).map (fun v => if v = entryAddress w tag i j then 1 else 0)) =
        Finsupp.single (entryIndex tag i j) 1 := by
    ext k
    simp only [coe_exponent, List.getD, List.getElem?_map, List.getElem?_range, k.isLt,
      Option.map_some, Option.getD_some, Finsupp.single_apply]
    rw [← entryIndex_val]
    by_cases h : k = entryIndex tag i j
    · subst k
      simp
    · have hc : k.val ≠ (entryIndex tag i j).val := fun e => h (Fin.ext e)
      simp [hc, Ne.symm h]
  rw [variablePolynomial, toPolynomial_cons, toPolynomial_nil, add_zero, he, value_one]
  rfl

private theorem toPolynomial_sumPolynomials (N n : ℕ) (p : ℕ → RawPolynomial) :
    toPolynomial N (sumPolynomials n p) = ∑ i : Fin n, toPolynomial N (p i) := by
  induction n with
  | zero => simp [sumPolynomials]
  | succ n ih =>
    rw [Fin.sum_univ_castSucc, sumPolynomials, List.range_succ, List.flatMap_append,
      toPolynomial_append]
    change toPolynomial N (sumPolynomials n p) + _ = _
    rw [ih]
    simp

set_option maxHeartbeats 1000000 in
private theorem evalTensorPolynomial {w n m l : ℕ}
    (hn : n ≤ w) (hm : m ≤ w) (hl : l ≤ w)
    {K : Type*} [Field K] [Algebra ℚ K] (x : Fin (variableCount w) → K) (T U : RawTensor)
    (i : Fin n) (j : Fin m) (k : Fin l) :
    MvPolynomial.aeval x (toPolynomial (variableCount w) (tensorPolynomial w n m l T U i j k)) =
      RationalTensorTI.action (matrixAt hn x 0) (matrixAt hm x 2) (matrixAt hl x 4)
        (RationalTensorTI.baseChange (decodeTensor n m l T)) i j k -
      RationalTensorTI.baseChange (decodeTensor n m l U) i j k := by
  simp only [tensorPolynomial, toPolynomial_append, constantPolynomial_eq, valueNeg,
    map_add, map_neg, MvPolynomial.aeval_C, toPolynomial_sumPolynomials, map_sum,
    toPolynomial_multiply, map_mul]
  have h0 (a : Fin n) : toPolynomial (variableCount w) (variablePolynomial w 0 i a) =
      MvPolynomial.X (entryIndex (0 : Fin 6) (Fin.castLE hn i) (Fin.castLE hn a)) :=
    variablePolynomial_eq (0 : Fin 6) (Fin.castLE hn i) (Fin.castLE hn a)
  have h2 (b : Fin m) : toPolynomial (variableCount w) (variablePolynomial w 2 j b) =
      MvPolynomial.X (entryIndex (2 : Fin 6) (Fin.castLE hm j) (Fin.castLE hm b)) :=
    variablePolynomial_eq (2 : Fin 6) (Fin.castLE hm j) (Fin.castLE hm b)
  have h4 (c : Fin l) : toPolynomial (variableCount w) (variablePolynomial w 4 k c) =
      MvPolynomial.X (entryIndex (4 : Fin 6) (Fin.castLE hl k) (Fin.castLE hl c)) :=
    variablePolynomial_eq (4 : Fin 6) (Fin.castLE hl k) (Fin.castLE hl c)
  simp_rw [h0, h2, h4, MvPolynomial.aeval_X]
  simp only [RationalTensorTI.action, RationalTensorTI.baseChange, decodeTensor, matrixAt,
    Matrix.of_apply, sub_eq_add_neg, add_comm]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  apply Finset.sum_congr rfl
  intro c _
  ring

private theorem evalInversePolynomial {w n : ℕ} (hn : n ≤ w)
    {K : Type*} [Field K] [Algebra ℚ K] (x : Fin (variableCount w) → K) (tag next : Fin 6)
    (ht : next.val = tag.val + 1) (i j : Fin n) :
    MvPolynomial.aeval x (toPolynomial (variableCount w) (inversePolynomial w n tag i j)) =
      (matrixAt hn x tag * matrixAt hn x next) i j - (1 : RationalTensorTI.Square n K) i j := by
  simp only [inversePolynomial, ← ht, toPolynomial_append, map_add, toPolynomial_sumPolynomials,
    map_sum, toPolynomial_multiply, map_mul]
  have hraw (t : Fin 6) (a b : Fin n) :
      toPolynomial (variableCount w) (variablePolynomial w t a b) =
        MvPolynomial.X (entryIndex t (Fin.castLE hn a) (Fin.castLE hn b)) :=
    variablePolynomial_eq t (Fin.castLE hn a) (Fin.castLE hn b)
  simp_rw [hraw, MvPolynomial.aeval_X]
  rw [Matrix.mul_apply, Matrix.one_apply, sub_eq_add_neg, add_comm]
  congr 1
  by_cases h : i = j
  · subst j
    simp [constantPolynomial_eq, value]
  · have hv : i.val ≠ j.val := fun e => h (Fin.ext e)
    simp [hv, h]

private theorem all_tensorPolynomials_iff {w n m l : ℕ} {T U : RawTensor}
    (p : RawPolynomial → Prop) :
    (∀ E ∈ tensorPolynomials w n m l T U, p E) ↔
      ∀ (i : Fin n) (j : Fin m) (k : Fin l), p (tensorPolynomial w n m l T U i j k) := by
  simp only [tensorPolynomials, List.mem_flatMap, List.mem_range, List.mem_map]
  constructor
  · intro h i j k
    exact h _ ⟨i.val, i.isLt, j.val, j.isLt, k.val, k.isLt, rfl⟩
  · rintro h _ ⟨i, hi, j, hj, k, hk, rfl⟩
    exact h ⟨i, hi⟩ ⟨j, hj⟩ ⟨k, hk⟩

private theorem all_inversePolynomials_iff {w n tag : ℕ} (p : RawPolynomial → Prop) :
    (∀ E ∈ inversePolynomials w n tag, p E) ↔
      ∀ (i j : Fin n), p (inversePolynomial w n tag i j) := by
  simp only [inversePolynomials, List.mem_flatMap, List.mem_range, List.mem_map]
  constructor
  · intro h i j
    exact h _ ⟨i.val, i.isLt, j.val, j.isLt, rfl⟩
  · rintro h _ ⟨i, hi, j, hj, rfl⟩
    exact h ⟨i, hi⟩ ⟨j, hj⟩

private theorem all_append_iff {α : Type} (p : α → Prop) (l r : List α) :
    (∀ a ∈ l ++ r, p a) ↔ (∀ a ∈ l, p a) ∧ (∀ a ∈ r, p a) := by
  simp only [List.mem_append]
  exact ⟨fun h => ⟨fun a ha => h a (Or.inl ha), fun a ha => h a (Or.inr ha)⟩,
    fun ⟨h, k⟩ a ha => ha.elim (h a) (k a)⟩

private theorem det_ne_zero_of_rightInv {K : Type*} [Field K] {n : ℕ}
    {A B : RationalTensorTI.Square n K} (h : A * B = 1) : A.det ≠ 0 := by
  intro he
  have t := congrArg Matrix.det h
  rw [Matrix.det_mul, he, zero_mul, Matrix.det_one] at t
  exact zero_ne_one t

private def padded {K : Type*} [Zero K] {w n : ℕ}
    (A : RationalTensorTI.Square n K) (i j : Fin w) : K :=
  if h : i.val < n ∧ j.val < n then A ⟨i.val, h.1⟩ ⟨j.val, h.2⟩ else 0

private theorem padded_castLE {K : Type*} [Zero K] {w n : ℕ}
    (A : RationalTensorTI.Square n K) (h : n ≤ w) (i j : Fin n) :
    padded A (Fin.castLE h i) (Fin.castLE h j) = A i j := by
  simp [padded, i.isLt, j.isLt]

private theorem geometricCode_satisfies_iff {K : Type*} [Field K] [Algebra ℚ K]
    (n m l : ℕ) (T U : RawTensor) :
    (∃ x : Fin (tensorGeometryCode (n,m,l,T,U)).1 → K,
      ∀ E ∈ (tensorGeometryCode (n,m,l,T,U)).2,
        MvPolynomial.aeval x (toPolynomial (tensorGeometryCode (n,m,l,T,U)).1 E) = 0) ↔
      RationalTensorTI.Isomorphic
        (RationalTensorTI.baseChange (K := K) (decodeTensor n m l T))
        (RationalTensorTI.baseChange (K := K) (decodeTensor n m l U)) := by
  let w := geometryWidth n m l
  have hn : n ≤ w := by dsimp [w, geometryWidth]; omega
  have hm : m ≤ w := by dsimp [w, geometryWidth]; omega
  have hl : l ≤ w := by dsimp [w, geometryWidth]; omega
  change (∃ x : Fin (variableCount w) → K, ∀ E ∈ tensorPolynomials w n m l T U ++
    inversePolynomials w n 0 ++ inversePolynomials w m 2 ++ inversePolynomials w l 4,
      MvPolynomial.aeval x (toPolynomial (variableCount w) E) = 0) ↔ _
  have ia (x : Fin (variableCount w) → K) (i j : Fin n) :
      MvPolynomial.aeval x (toPolynomial (variableCount w) (inversePolynomial w n 0 i j)) =
        (matrixAt hn x 0 * matrixAt hn x 1) i j - (1 : RationalTensorTI.Square n K) i j :=
    evalInversePolynomial hn x (0 : Fin 6) (1 : Fin 6) rfl i j
  have ib (x : Fin (variableCount w) → K) (i j : Fin m) :
      MvPolynomial.aeval x (toPolynomial (variableCount w) (inversePolynomial w m 2 i j)) =
        (matrixAt hm x 2 * matrixAt hm x 3) i j - (1 : RationalTensorTI.Square m K) i j :=
    evalInversePolynomial hm x (2 : Fin 6) (3 : Fin 6) rfl i j
  have ic (x : Fin (variableCount w) → K) (i j : Fin l) :
      MvPolynomial.aeval x (toPolynomial (variableCount w) (inversePolynomial w l 4 i j)) =
        (matrixAt hl x 4 * matrixAt hl x 5) i j - (1 : RationalTensorTI.Square l K) i j :=
    evalInversePolynomial hl x (4 : Fin 6) (5 : Fin 6) rfl i j
  simp_rw [all_append_iff, all_tensorPolynomials_iff, all_inversePolynomials_iff,
    evalTensorPolynomial hn hm hl, ia, ib, ic, sub_eq_zero]
  constructor
  · rintro ⟨x, ⟨⟨⟨ha, hi⟩, hj⟩, hk⟩⟩
    exact ⟨matrixAt hn x 0, matrixAt hm x 2, matrixAt hl x 4,
      det_ne_zero_of_rightInv (Matrix.ext hi), det_ne_zero_of_rightInv (Matrix.ext hj),
      det_ne_zero_of_rightInv (Matrix.ext hk), funext fun i => funext fun j => funext (ha i j)⟩
  · rw [RationalTensorTI.isomorphic_iff_unit_matrices]
    rintro ⟨A, B, C, h⟩
    let blocks : Fin 6 → (Fin w → Fin w → K) :=
      ![padded A.val, padded A.inv, padded B.val, padded B.inv, padded C.val, padded C.inv]
    let x : Fin (variableCount w) → K := fun z =>
      let p := finProdFinEquiv.symm z
      let q := finProdFinEquiv.symm p.2
      blocks p.1 q.1 q.2
    have hx (tag : Fin 6) (i j : Fin w) : x (entryIndex tag i j) = blocks tag i j := by
      simp only [x, entryIndex, Equiv.symm_apply_apply]
    have h0 : matrixAt hn x 0 = A.val := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    have h1 : matrixAt hn x 1 = A.inv := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    have h2 : matrixAt hm x 2 = B.val := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    have h3 : matrixAt hm x 3 = B.inv := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    have h4 : matrixAt hl x 4 = C.val := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    have h5 : matrixAt hl x 5 = C.inv := by ext i j; simp [matrixAt, hx, blocks, padded_castLE]
    exact ⟨x, by rw [h0,h1,h2,h3,h4,h5]; simp [h]⟩

theorem geometricCode_iff (x : RawInput) :
    RationalTensorGeometry.Raw.geometricSolvable (tensorGeometryCode x) ↔
      match x with
      | (n,m,l,T,U) => RationalTensorTI.Isomorphic
        (RationalTensorTI.baseChange (K := AlgebraicClosure ℚ) (decodeTensor n m l T))
        (RationalTensorTI.baseChange (K := AlgebraicClosure ℚ) (decodeTensor n m l U)) := by
  rcases x with ⟨n,m,l,T,U⟩
  rw [RationalTensorGeometry.Raw.geometricSolvable, RationalTensorGeometry.GeometricSolvable]
  apply Iff.trans ?_ (geometricCode_satisfies_iff n m l T U)
  apply exists_congr
  intro s
  constructor
  · intro h E hE
    obtain ⟨i, rfl⟩ := List.get_of_mem hE
    exact h i
  · intro h i
    exact h _ (List.get_mem _ _)

/-- Geometric nonisomorphism of arbitrary encoded rational tensors has a verified
semidecision algorithm uniform in all three dimensions. -/
theorem re_geometricRefutation : REPred geometricRefutation := by
  have h : REPred (fun x : RawInput =>
      ¬ RationalTensorGeometry.Raw.geometricSolvable (tensorGeometryCode x)) :=
    re_not_geometricSolvable.comp prim_tensorGeometryCode.to_comp
  apply h.of_eq
  intro x
  rcases x with ⟨n,m,l,T,U⟩
  rw [geometricCode_iff, geometricRefutation_iff]

/-- Only the uniform search for nontrivial stabilizer cocycles remains in the
reduction to a total rational decision procedure. -/
theorem rational_tensor_isomorphism_computable_of_arithmetic_search
    (h : REPred arithmeticObstruction) : ComputablePred rationalTensorIsomorphism :=
  rational_tensor_isomorphism_computable_of_obstruction_searches re_geometricRefutation h

end RationalTensorComputability
