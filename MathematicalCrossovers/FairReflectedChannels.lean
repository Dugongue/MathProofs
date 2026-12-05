import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace RandomGhStructure

noncomputable section

def quadratic {X : Type*} [Fintype X] (C : X → X → ℝ) (z : X → ℝ) : ℝ :=
  ∑ i, ∑ j, z i * C i j * z j

def Positive {X : Type*} [Fintype X] (C : X → X → ℝ) : Prop :=
  ∀ z, 0 ≤ quadratic C z

/-- A fair binary coupling acts on a symmetric binary test with entries u, v, w. -/
def fairTransfer {X : Type*} (C : X → X → ℝ) (u v w : ℝ) (i j : X) :=
  (u + 2 * v + w) / 4 + (u - 2 * v + w) / 4 * C i j

theorem quadratic_affine {X : Type*} [Fintype X] (C : X → X → ℝ)
    (z : X → ℝ) (a b : ℝ) :
    quadratic (fun i j => a + b * C i j) z =
      a * (∑ i, z i) ^ 2 + b * quadratic C z := by
  calc
    _ = ∑ i, ∑ j, (a * z i * z j + b * (z i * C i j * z j)) := by
      unfold quadratic
      congr 1
      funext i
      congr 1
      funext j
      ring
    _ = _ := by
      simp only [Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [show (∑ i, a * z i * ∑ j, z j) = a * (∑ i, z i) ^ 2 by
        rw [← Finset.sum_mul, ← Finset.mul_sum]
        ring]
      rfl

theorem fairTransfer_preserves_iff {X : Type*} [Fintype X] (C : X → X → ℝ) :
    (∀ u v w : ℝ, (∀ r s : ℝ, 0 ≤ u * r ^ 2 + 2 * v * r * s + w * s ^ 2) →
      Positive (fairTransfer C u v w)) ↔ Positive C := by
  constructor
  · intro h
    have hspin := h 1 (-1) 1 (by intro r s; nlinarith [sq_nonneg (r - s)])
    have heq : fairTransfer C 1 (-1) 1 = C := by
      funext i j
      norm_num [fairTransfer]
    rwa [heq] at hspin
  · intro h u v w huv z
    have h₁ : 0 ≤ (u + 2 * v + w) / 4 := by linarith [huv 1 1]
    have h₂ : 0 ≤ (u - 2 * v + w) / 4 := by linarith [huv 1 (-1)]
    change 0 ≤ quadratic (fun i j => (u + 2 * v + w) / 4 +
      (u - 2 * v + w) / 4 * C i j) z
    rw [quadratic_affine]
    exact add_nonneg (mul_nonneg h₁ (sq_nonneg _)) (mul_nonneg h₂ (h z))

def triangleCorrelation (i j : Fin 3) : ℝ :=
  if i = j then 1 else -(1 / 2)

theorem triangleCorrelation_positive : Positive triangleCorrelation := by
  intro z
  simp only [quadratic, Fin.sum_univ_three, triangleCorrelation]
  norm_num [Fin.ext_iff]
  nlinarith [sq_nonneg (z 0 - z 1), sq_nonneg (z 0 - z 2), sq_nonneg (z 1 - z 2)]

theorem triangle_spin_bound (u v w : ℝ)
    (hu : |u| ≤ 1) (hv : |v| ≤ 1) (hw : |w| ≤ 1) :
    -1 ≤ u * v + u * w + v * w := by
  obtain ⟨hul, huu⟩ := abs_le.mp hu
  obtain ⟨hvl, hvu⟩ := abs_le.mp hv
  obtain ⟨hwl, hwu⟩ := abs_le.mp hw
  have h₁ : 0 ≤ (1 + u) * (1 + v) * (1 + w) :=
    mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
  have h₂ : 0 ≤ (1 - u) * (1 - v) * (1 - w) :=
    mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
  nlinarith only [h₁, h₂]

def synchronizedCorrelation {I X : Type*} [Fintype I]
    (p : I → ℝ) (r : I → X → ℝ) (x y : X) :=
  ∑ k, p k * (r k x * r k y)

theorem synchronized_triangle_bound {I : Type*} [Fintype I]
    (p : I → ℝ) (r : I → Fin 3 → ℝ) (hp : ∀ k, 0 ≤ p k)
    (hweight : ∑ k, p k = 1) (hr : ∀ k i, |r k i| ≤ 1) :
    -1 ≤ synchronizedCorrelation p r 0 1 + synchronizedCorrelation p r 0 2 +
      synchronizedCorrelation p r 1 2 := by
  have h := Finset.sum_le_sum (s := Finset.univ) fun k _ =>
    mul_le_mul_of_nonneg_left
      (triangle_spin_bound (r k 0) (r k 1) (r k 2) (hr k 0) (hr k 1) (hr k 2)) (hp k)
  simpa only [mul_add, Finset.sum_add_distrib, mul_neg, mul_one, Finset.sum_neg_distrib,
    hweight, synchronizedCorrelation] using h

theorem synchronized_triangle_distance {I : Type*} [Fintype I]
    (p : I → ℝ) (r : I → Fin 3 → ℝ) (hp : ∀ k, 0 ≤ p k)
    (hweight : ∑ k, p k = 1) (hr : ∀ k i, |r k i| ≤ 1) :
    ∃ i j, i ≠ j ∧ (1 / 6 : ℝ) ≤
      |synchronizedCorrelation p r i j - triangleCorrelation i j| := by
  by_contra! h
  have h01 := (abs_lt.mp (h 0 1 (by decide))).2
  have h02 := (abs_lt.mp (h 0 2 (by decide))).2
  have h12 := (abs_lt.mp (h 1 2 (by decide))).2
  norm_num [triangleCorrelation, Fin.ext_iff] at h01 h02 h12
  linarith [synchronized_triangle_bound p r hp hweight hr]

def triangleResponses (k i : Fin 3) : ℝ := if k = i then -1 else 1

theorem synchronized_triangle_distance_sharp :
    ∀ i j, |synchronizedCorrelation (fun _ : Fin 3 => 1 / 3) triangleResponses i j -
      triangleCorrelation i j| ≤ (1 / 6 : ℝ) := by
  intro i j
  fin_cases i <;> fin_cases j
  all_goals
    simp (disch := decide) only [synchronizedCorrelation, triangleResponses,
      triangleCorrelation, Fin.sum_univ_three, if_pos, if_neg]
    norm_num

end

#print axioms fairTransfer_preserves_iff
#print axioms triangleCorrelation_positive
#print axioms synchronized_triangle_distance
#print axioms synchronized_triangle_distance_sharp

end RandomGhStructure

/-!
# Masking reflection positivity in a fair binary channel

For a finite input set \(X\), a symmetric array \(C\) with entries in \([-1,1]\) defines a reflection-symmetric kernel to spins \(a,b\in\{-1,1\}\) by \((1+abC_{xy})/4\). Both individual outputs are conditionally fair. A symmetric binary test with diagonal entries \(u,w\) and off-diagonal \(v\) maps to \((u+2v+w)\mathbf{1}\mathbf{1}^{\mathsf T}/4+(u-2v+w)C/4\). Positive semidefiniteness of the test implies nonnegativity of both scalars by evaluating on \((1,1)\) and \((1,-1)\). Testing the spin product \(ab\), whose matrix is positive semidefinite, gives the converse. Thus preservation of the whole reflection-positive cone is exactly \(C\succeq0\).

On three inputs let \(E_{ii}=1\) and \(E_{ij}=-1/2\) for \(i\ne j\). Its quadratic form is half the sum of squared pairwise differences. A synchronized mixture has correlations \(D_{ij}=\mathbb E[r_ir_j]\) with \(r_i\in[-1,1]\). The identity \(2(1+r_0r_1+r_0r_2+r_1r_2)=\prod_i(1+r_i)+\prod_i(1-r_i)\) gives \(\sum_{i<j} D_{ij}\ge-1\). Hence \(E\) is at correlation sup distance at least \(1/6\) from any synchronized mixture. This is attained by uniformly choosing the six sign vectors that are neither all plus nor all minus. The three-vertex separation uses the classical cut polytope and elliptope. [Laurent and Poljak](https://www.sciencedirect.com/science/article/pii/002437959500271R)

Fix \(2/3<t<1\), \(n\ge1\), and \(X=(\mathbb Z/3)^n\). Let \(\pi(x)=\sum_i x_i\) in \(\mathbb Z/3\). The channels with correlations \(0\), \(tE_{\pi(x),\pi(y)}\), and \(-tE_{\pi(x),\pi(y)}\) are strictly positive and have identical lower coordinate observations. Indeed averaging one input coordinate with all others fixed makes \(\pi\) uniform, and each row and column of \(E\) sums to zero. The zero channel is synchronized. The positive channel preserves the cone since pulling back along \(\pi\) preserves positive semidefiniteness. It is at correlation sup distance at least \(t/2-1/3\) from the synchronized mixtures, by restricting to one input in each of the three fibers. The bound \(t/2-1/3\) is attained. Uniformly permute the three coordinates of \((1,-1,\sqrt{3t-2})\), then multiply all three by a random common sign. This gives diagonal \(t\), off-diagonal \(-1/3\), and zero mean in every coordinate. Using the same response on every element of a given fiber of \(\pi\) gives a synchronized approximation on \(X\) with that distance. For \(0\le t\le2/3\), multiplying the mixture weight of the \(t=2/3\) construction by \(3t/2\) and assigning the remaining mass to the zero response realizes \(tE\) exactly. Thus the exact correlation sup distance is \(\max(0,t/2-1/3)\) for all \(0\le t\le1\). The negative channel fails the cone criterion because its correlation has negative diagonal.

Equivalently \(E_{\pi(x),\pi(y)}=\operatorname{Re}(\chi(x)\overline{\chi(y)})\) with \(\chi(x)=\exp(2\pi i \pi(x)/3)\). For an arbitrary linear observation \(L\) on either input over \(\mathbb F_3\), uniform averaging over a fiber kills this correlation on every fiber exactly when \(\pi\) does not lie in the row space of \(L\). If the restriction to \(\ker L\) is nonzero, each value of \(\pi\) occurs equally often in that fiber. If the restriction is zero, the correlation remains unchanged. This includes dropping any basis coordinate, and applies to the \(\mathbb F_3^{28}\) group of normalized maximum-defect phases of the Fourier square on a 9-element vector space, with coordinates in its monomial basis.
-/
