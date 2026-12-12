import Mathproof.TensorGeometry.NetworkProgressions
import Mathproof.TensorGeometry.ExtremalPrices

/-!
# Direct sums of triangles of equal volume

Each block has three independent edge labels. The three sites see the
block index and the pairs of labels incident to them. We compare the
equilateral price from OpenAI's *Euclidean geometry in the asymptotic
spectrum of tensors* with actual linear diagonal extraction over any field.

When the product of the three edge dimensions is d in every block, the
equilateral spectral score of B blocks is B d^(2/3). The upper bound here
proves this inequality directly by weighting each site by its missing
edge dimension. The lower construction extracts a common diagonal from
any subset of blocks with a given minimum side.
-/

namespace TensorGeometry.Blocks

open Finset

section
variable {I : Type}

abbrev Site (a b : I → ℕ) := Σ i, Fin (a i) × Fin (b i)

abbrev Term (a b c : I → ℕ) := Σ i, Fin (a i) × Fin (b i) × Fin (c i)

variable {a b c : I → ℕ}

def A (t : Term a b c) : Site a b := ⟨t.1,t.2.1,t.2.2.1⟩
def B (t : Term a b c) : Site b c := ⟨t.1,t.2.2.1,t.2.2.2⟩
def C (t : Term a b c) : Site c a := ⟨t.1,t.2.2.2,t.2.1⟩

def Extract (K : Type) [Field K] [Fintype I] (a b c : I → ℕ)
    (U : Type) [DecidableEq U] : Prop :=
  ∃ (f : Site a b → U → K) (g : Site b c → U → K) (h : Site c a → U → K),
  ∀ i j k, (if i = j ∧ j = k then (1 : K) else 0) =
    ∑ t : Term a b c, f (A t) i * (g (B t) j * h (C t) k)

end

section

variable {I : Type} [Fintype I] {a b c : I → ℕ} {K : Type} [Field K]

private lemma budget {d : ℕ} (hv : ∀ i, a i * b i * c i = d) :
    (∑ x : Site a b, c x.1) = Fintype.card I * d := by
  rw [Fintype.sum_sigma]
  simp only [sum_const, card_univ, Fintype.card_prod, Fintype.card_fin,
    smul_eq_mul, hv]

theorem upper {d : ℕ} (hd : 0 < d) (hv : ∀ i, a i * b i * c i = d)
    {U : Type} [Fintype U] [DecidableEq U] (h : Extract K a b c U) :
    Fintype.card U ^ 3 ≤ Fintype.card I ^ 3 * d ^ 2 := by
  obtain ⟨f,g,k,he⟩ := h
  have hb : ∀ i, b i * c i * a i = d := fun i => by rw [← hv i]; ring
  have hc : ∀ i, c i * a i * b i = d := fun i => by rw [← hv i]; ring
  have hh := SupportPrices.weight_bound
    (A (a := a) (b := b) (c := c)) B C f g k he
    (fun x => c x.1) (fun x => a x.1) (fun x => b x.1)
    (W := Fintype.card I * d) (d := d)
    (budget hv).le (budget hb).le (budget hc).le
    (fun t => by
      change d ≤ c t.1 * (a t.1 * b t.1)
      rw [← mul_assoc, hc])
  exact Nat.le_of_mul_le_mul_right (hh.trans_eq (by ring :
    (Fintype.card I * d)^3 = Fintype.card I ^ 3 * d ^ 2 * d)) hd

omit [Fintype I] in
private lemma unique {s t : Term a b c} (ha : A s = A t) (hb : B s = B t) : s = t := by
  rcases s with ⟨i,x,y,z⟩
  rcases t with ⟨j,u,v,w⟩
  have hij : i = j := congrArg Sigma.fst ha
  subst j
  simp [A, B] at ha hb
  simp [ha.1, ha.2, hb.2]

private lemma select {U : Type} [DecidableEq U] (pick : U → Term a b c)
    (good : ∀ i j k t, A t = A (pick i) → B t = B (pick j) → C t = C (pick k) →
      i = j ∧ j = k) : Extract K a b c U := by
  classical
  let f (x : Site a b) (i : U) : K := if x = A (pick i) then 1 else 0
  let g (x : Site b c) (i : U) : K := if x = B (pick i) then 1 else 0
  let h (x : Site c a) (i : U) : K := if x = C (pick i) then 1 else 0
  refine ⟨f,g,h,?_⟩
  intro i j k
  have zero (t : Term a b c) (hn : ¬ (i = j ∧ j = k ∧ t = pick i)) :
      f (A t) i * (g (B t) j * h (C t) k) = 0 := by
    by_cases ha : A t = A (pick i)
    · by_cases hb : B t = B (pick j)
      · by_cases hc : C t = C (pick k)
        · obtain ⟨rfl,rfl⟩ := good i j k t ha hb hc
          exact False.elim (hn ⟨rfl,rfl,unique ha hb⟩)
        · simp [h,hc]
      · simp [g,hb]
    · simp [f,ha]
  by_cases he : i = j ∧ j = k
  · obtain ⟨rfl,rfl⟩ := he
    rw [sum_eq_single (pick i)]
    · simp [f,g,h]
    · exact fun t _ ht => zero t (fun hh => ht hh.2.2)
    · simp
  · rw [if_neg he]
    exact (sum_eq_zero fun t _ => zero t (fun hh => he ⟨hh.1,hh.2.1⟩)).symm

theorem lower [DecidableEq I] (P : Finset I) (n : ℕ)
    (hm : ∀ i ∈ P, 2*n+1 ≤ a i ∧ 2*n+1 ≤ b i ∧ 2*n+1 ≤ c i) :
    ∃ S : Finset (Fin (2*n+1)), S.card = rothNumberNat n ∧
      Extract K a b c (P × Fin (2*n+1) × S) := by
  obtain ⟨S,hs,hn,_⟩ := Progressions.optimal.2 n
  let pick (i : P × Fin (2*n+1) × S) : Term a b c :=
    ⟨i.1.val, i.2.1.castLE (hm _ i.1.property).1,
      (i.2.1+i.2.2.val).castLE (hm _ i.1.property).2.1,
      (i.2.1+i.2.2.val+i.2.2.val).castLE (hm _ i.1.property).2.2⟩
  refine ⟨S,hn,select pick ?_⟩
  intro i j k t ha hb hc
  have hi : t.1 = i.1.val := congrArg Sigma.fst ha
  have hj : t.1 = j.1.val := congrArg Sigma.fst hb
  have hk : t.1 = k.1.val := congrArg Sigma.fst hc
  have h₁ := congrArg (fun x : Site a b => x.2.2.val) ha
  have h₂ := congrArg (fun x : Site b c => x.2.1.val) hb
  have h₃ := congrArg (fun x : Site b c => x.2.2.val) hb
  have h₄ := congrArg (fun x : Site c a => x.2.1.val) hc
  have h₅ := congrArg (fun x : Site c a => x.2.2.val) hc
  have h₆ := congrArg (fun x : Site a b => x.2.1.val) ha
  obtain ⟨hij,hjk⟩ := (hs i.2 j.2 k.2).mp
    ⟨Fin.ext (h₁.symm.trans h₂),Fin.ext (h₃.symm.trans h₄),Fin.ext (h₅.symm.trans h₆)⟩
  exact ⟨Prod.ext (Subtype.ext (hi.symm.trans hj)) hij,
    Prod.ext (Subtype.ext (hj.symm.trans hk)) hjk⟩

end

theorem optimal {I : Type} [Fintype I] [DecidableEq I] (K : Type) [Field K]
    (a b c : I → ℕ) (d : ℕ) (hd : 0 < d) (hv : ∀ i, a i * b i * c i = d) :
    (∀ (U : Type) [Fintype U] [DecidableEq U], Extract K a b c U →
      Fintype.card U ^ 3 ≤ Fintype.card I ^ 3 * d ^ 2) ∧
    ∀ (P : Finset I) (n : ℕ), (∀ i ∈ P, 2*n+1 ≤ a i ∧ 2*n+1 ≤ b i ∧ 2*n+1 ≤ c i) →
      ∃ S : Finset (Fin (2*n+1)), S.card = rothNumberNat n ∧
        Extract K a b c (P × Fin (2*n+1) × S) := by
  exact ⟨fun _ _ _ h => upper hd hv h,fun P n h => lower P n h⟩

end TensorGeometry.Blocks
