import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open scoped BigOperators

namespace FractionalCoverWidth

variable {R C K : Type*} [Fintype R] [Fintype K]

/-- A weighted version of the binary Plotkin bound, using directed discrepancies. -/
theorem plotkin
    (w : K → ℝ) (x : R → K → ℝ)
    (hw : ∀ t, 0 ≤ w t)
    (hx : ∀ i t, x i t = 0 ∨ x i t = 1)
    (hsep : ∀ i j, i ≠ j → 1 ≤ ∑ t, w t * x i t * (1 - x j t)) :
    (Fintype.card R : ℝ) * ((Fintype.card R : ℝ) - 1) ≤
      (∑ t, w t) * (Fintype.card R : ℝ) ^ 2 / 4 := by
  classical
  let N : ℝ := Fintype.card R
  let term (i j : R) (t : K) := w t * x i t * (1 - x j t)
  have hd (i : R) : ∑ t, term i i t = 0 := by
    apply Finset.sum_eq_zero
    intro t _
    rcases hx i t with h | h <;> simp [term, h]
  have hl :
      ∑ i : R, ∑ j : R, (1 - (if i = j then (1 : ℝ) else 0)) ≤
        ∑ i, ∑ j, ∑ t, term i j t := by
    apply Finset.sum_le_sum
    intro i _
    apply Finset.sum_le_sum
    intro j _
    by_cases h : i = j
    · subst j
      simp [hd]
    · simpa [h, term] using hsep i j h
  have hleft :
      (∑ i : R, ∑ j : R, (1 - (if i = j then (1 : ℝ) else 0))) = N * (N - 1) := by
    simp [Finset.sum_sub_distrib, N]
    ring
  have hreorder : (∑ i, ∑ j, ∑ t, term i j t) = ∑ t, ∑ i, ∑ j, term i j t := by
    calc
      _ = ∑ i : R, ∑ t : K, ∑ j : R, term i j t :=
        Finset.sum_congr rfl (fun _ _ => Finset.sum_comm)
      _ = _ := Finset.sum_comm
  rw [hleft, hreorder] at hl
  calc
    N * (N - 1) ≤ ∑ t, ∑ i, ∑ j, term i j t := hl
    _ ≤ ∑ t, w t * (N ^ 2 / 4) := by
      apply Finset.sum_le_sum
      intro t _
      have hinner (i : R) :
          (∑ j : R, term i j t) = w t * x i t * (N - ∑ j : R, x j t) := by
        simp only [term]
        rw [← Finset.mul_sum, Finset.sum_sub_distrib]
        simp [N, nsmul_eq_mul]
      simp_rw [hinner, mul_assoc]
      rw [← Finset.mul_sum, ← Finset.sum_mul]
      have hquad : (∑ i, x i t) * (N - ∑ i, x i t) ≤ N ^ 2 / 4 := by
        nlinarith only [sq_nonneg (N - 2 * ∑ i, x i t)]
      exact mul_le_mul_of_nonneg_left hquad (hw t)
    _ = (∑ t, w t) * N ^ 2 / 4 := by rw [← Finset.sum_mul]; ring

/-- A family of pairwise incomparable rows in a weighted rectangle cover
satisfies the fractional biclique-cover width bound. The row type can be any
subfamily of rows because each witness column is specified separately. -/
theorem incomparable_rows
    (A : R → C → Bool) (rows : K → R → Bool) (cols : K → C → Bool)
    (w : K → ℝ) (hw : ∀ t, 0 ≤ w t)
    (hrect : ∀ t i c, rows t i = true → cols t c = true → A i c = true)
    (hcover : ∀ i c, A i c = true →
      1 ≤ ∑ t, if rows t i && cols t c then w t else 0)
    (hincomp : ∀ i j, i ≠ j → ∃ c, A i c = true ∧ A j c = false) :
    (Fintype.card R : ℝ) * ((Fintype.card R : ℝ) - 1) ≤
      (∑ t, w t) * (Fintype.card R : ℝ) ^ 2 / 4 := by
  classical
  let x (i : R) (t : K) : ℝ := if rows t i then 1 else 0
  apply plotkin w x hw (by intro i t; unfold x; split <;> simp)
  intro i j hij
  obtain ⟨c, hc₁, hc₀⟩ := hincomp i j hij
  refine (hcover i c hc₁).trans (Finset.sum_le_sum ?_)
  intro t _
  cases hi : rows t i <;> cases hj : rows t j <;> cases hc : cols t c <;>
    simp [x, hi, hj, hw]
  have hbad : false = true := hc₀.symm.trans (hrect t j c hj hc)
  cases hbad

/-- With cost below four, an incomparable row family has bounded size. -/
theorem incomparable_rows_card_le
    (A : R → C → Bool) (rows : K → R → Bool) (cols : K → C → Bool)
    (w : K → ℝ) (hw : ∀ t, 0 ≤ w t)
    (hrect : ∀ t i c, rows t i = true → cols t c = true → A i c = true)
    (hcover : ∀ i c, A i c = true →
      1 ≤ ∑ t, if rows t i && cols t c then w t else 0)
    (hincomp : ∀ i j, i ≠ j → ∃ c, A i c = true ∧ A j c = false)
    (hcost : ∑ t, w t < 4) :
    (Fintype.card R : ℝ) ≤ 4 / (4 - ∑ t, w t) := by
  have hden : 0 < 4 - ∑ t, w t := sub_pos.mpr hcost
  apply (le_div_iff₀ hden).2
  have hwid := incomparable_rows A rows cols w hw hrect hcover hincomp
  let t : ℝ := Fintype.card R
  change t * (4 - ∑ k, w k) ≤ 4
  change t * (t - 1) ≤ (∑ k, w k) * t ^ 2 / 4 at hwid
  have ht : 0 ≤ t := Nat.cast_nonneg _
  obtain he | hp := ht.eq_or_lt
  · simp [← he]
  · apply le_of_not_gt
    intro h
    have hmul := mul_lt_mul_of_pos_left h hp
    nlinarith only [hmul, hwid]

end FractionalCoverWidth

#print axioms FractionalCoverWidth.plotkin
#print axioms FractionalCoverWidth.incomparable_rows
#print axioms FractionalCoverWidth.incomparable_rows_card_le

/-!
# Fractional biclique covers below four have small reduced matrices

Let \(A\) be a finite binary matrix with a fractional cover by all-one rectangles of total weight \(c<4\). After deleting zero rows and columns and keeping one representative of each distinct row and column, each dimension is at most
\[
\lfloor c\rfloor\left\lfloor\frac{4}{4-c}\right\rfloor .
\]
Each dimension is also at most \(\lfloor4/(4-c)\rfloor+31\), so the best possible leading constant as \(c\) approaches four is exactly four. When \(c<3\), the known isolation-number classification improves the bound to three. Thus for every fixed \(\epsilon>0\), the assumption \(\mathrm{bc}_f(A)\le 4-\epsilon\) gives a polynomial-time algorithm for computing exactly the fractional and integral biclique cover and partition numbers. The threshold four and the order \(1/\epsilon\) are attained by crown matrices.

For each row \(r\) and each column \(j\), let \(X_r\) and \(Y_j\) be the sets of rectangles containing that row or column, respectively. Give a collection of rectangles the measure equal to the sum of its weights. A one at \((r,j)\) gives measure at least one to \(X_r\cap Y_j\), and a zero gives \(X_r\cap Y_j=\varnothing\). In particular, a column in row \(r\)'s support and outside row \(s\)'s support forces \(\mu(X_r\setminus X_s)\ge 1\).

Order the distinct nonzero row supports by inclusion. A strictly increasing chain of \(h\) supports has an entry in its first member and one new entry at each later member. These \(h\) entries form a fooling set: the column of a later entry has a zero in the row of each earlier entry. A rectangle contains at most one of the selected entries, so \(h\le c\).

In an antichain of \(t\) row supports, every ordered pair of distinct rows has a distinguishing column. Thus the sum of the measures of the \(t(t-1)\) directed differences is at least \(t(t-1)\). A rectangle whose row set contains \(b\) members of the antichain contributes its weight exactly \(b(t-b)\) times to this sum. Consequently
\[
t(t-1)\le c\lfloor t^2/4\rfloor\le ct^2/4.
\]
For \(t>0\) this gives \(t\le 4/(4-c)\). For \(c<3\) the first inequality excludes any antichain of size three by taking that subfamily. Layer the row supports by the maximum chain length ending at each support. There are at most \(\lfloor c\rfloor\) layers, all antichains. This proves the row bound, and transposition proves the column bound.

## Sharp leading constant

Assume the matrix is nonzero, and discard zero columns and rows. Enlarge each rectangle's row set upwards in the poset of supports. When a new row has support containing that of an old row, it has a one in every column of the rectangle, so this changes neither validity nor weight. The rectangle-membership sets of comparable rows are now nested, and a strict comparison increases their mass by at least one. Every row has mass at least one. Except for a possible all-one row, every row has mass at most \(c-1\): a zero column in that row has a one elsewhere, so its column-membership set has mass at least one and is disjoint from the row-membership set.

The rows with masses in \((c/2-1/2,c/2+1/2)\) are therefore an antichain of size at most \(\lfloor4/(4-c)\rfloor\). After putting the possible all-one row aside, each of the two outside bands is an antichain as well. Indeed each has width at most \(\max(0,c/2-3/2)<1\) inside \([1,c-1]\).

For such a band of \(t>0\) rows, let \(b_Q\) be the number of band rows in rectangle \(Q\), with weight \(w_Q\), and put \(\bar\mu=t^{-1}\sum_Q w_Qb_Q\). The directed-difference calculation and weighted Cauchy–Schwarz give
\[
t(t-1)\le\sum_Q w_Q b_Q(t-b_Q)
 \le t^2\bar\mu(1-\bar\mu/c)
 \le t^2(c/4-1/(4c)),
\]
where \(|\bar\mu-c/2|\ge1/2\) for either band. Hence \(t\le4/(4-c+1/c)<16\). The two bands and the possible all-one row add at most 31 to the central bound. Within each column the same argument applies after transposing the matrix.

## The known range below three

The characterization by isolation number of Boolean ranks one and two gives a sharper bound when \(c<3\) ([Isolation number of matrices over semirings, 2018](https://articles.math.cas.cz/10.21136/CMJ.2018.0068-17)). A fractional cover of cost below three excludes a three-element fooling set, so the integral cover uses at most two rectangles. Its nonzero row supports are the column sets of the two rectangles and their union. The conclusion \(\mathrm{bc}_f(A)\in\{0,1,2\}\) follows because one and two rectangle covers attain those integral costs, and witnesses of the corresponding sizes certify their optimality.

Restricting rectangles to a reduced matrix and extending them across twin rows and twin columns preserve all four optimum values. For the fractional values, solve their rational linear programs on the reduced matrix. For the integral values, enumerate families of its all-one rectangles. The number of possible rectangles is at most \(2^{24/\epsilon}\), independent of the original size. For a claim about a promised bound on \(\mathrm{bc}_f\), a kernel larger than the proven limit certifies that the promise fails, and a smaller kernel allows checking the promise directly by the cover linear program.

For the sharpness statement, take the crown matrix \(J_m-I_m\) for \(m\ge2\). Its \(m(m-1)\) ones must be covered, and an all-one rectangle has disjoint row and column index sets, so it contains at most \(\lfloor m^2/4\rfloor\) entries. All balanced rectangles \(S\times([m]\setminus S)\) with \(|S|=\lfloor m/2\rfloor\) cover each ordered pair of distinct indices equally often. Giving them all the same weight to achieve coverage one yields both an optimal cover and an optimal fractional partition, of cost \(m(m-1)/\lfloor m^2/4\rfloor\). For even \(m\) the cost is \(4-4/m\), and the matrix has \(m\) distinct nonzero rows and columns.

The computational result and sharp threshold follow from the proved inequalities. The formal companion proves the weighted directed-difference estimate with \(t^2/4\) in place of \(\lfloor t^2/4\rfloor\), which suffices for the general dimension estimate. The proof uses the counting method of the binary Plotkin bound and the fractional rectangle-cover formulation.
-/
