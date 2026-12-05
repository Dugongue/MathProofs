# Primitive integral affine rows for matrix multiplication

Let $D$ be $\mathbb Z$ or $\mathbb Q$. A tuple $(m,d,n,r,s)$ asks for a division-free program that computes the ordinary matrix product on every input using at most $r$ nonscalar multiplications and $s$ scalar registers. The inputs are read-only, the outputs are write-only copies, and addition and constant scaling are free in the multiplication count. An affine row means the effective transformation on the incoming registers, all raw inputs and the constant $1$, after combining all the free arithmetic before one paid product. Include the constant coefficient when taking the gcd of a row.

**Normalization theorem.** Every feasible tuple over either domain has a program at its original two budgets in which every nonzero affine row before a paid product is integral with coordinate gcd one. Over $\mathbb Q$ this confines rational operations, when needed, to reversible output readouts. Over $\mathbb Z$ the entire program stays integral. This gives a denominator bound of one for the multiplication blocks. The proof gives no tuple-dependent magnitude bound on their primitive integer coordinates.

**Proof.** Remove the output copies temporarily and keep the product labels, source labels and overwritten register at every event. Keep a new register $w_i$ for each old register $v_i$ with the invariant $v_i=c_iw_i$. These $c_i$ are compile-time bookkeeping and occupy no live registers. Start all registers at zero with $c_i=1$. At every cut the scales are nonzero. In the integral case they are integers.

In each row of the next old affine block substitute $c_iw_i$ for $v_i$. For a nonzero resulting row $a$, factor $a=c u$, where $u$ is primitive integral. Over the integers take the gcd of the absolute coordinates. Over the rationals first multiply by a common positive denominator, then divide the integer vector by its content, keeping the quotient of content by denominator as $c$. A zero row uses $c=1$ and $u=0$. Apply all the new rows $u$ simultaneously. Their outputs satisfy the same scaling invariant immediately before the old product. Multiply the corresponding new operands into the same destination. The new scale of its result is the product of their scales, with scale one for any raw operand. Carry the other register scales forward. Nonzero scaling preserves nonconstancy, including when the two operands coincide or the product overwrites a source.

For clarity, each simultaneous integral affine block can be executed in $s$ registers. Smith normal form factors its square state matrix into unimodular transformations and a diagonal scaling. Unimodular transformations use swaps, signs and additions of integer multiples of another row. Repeated additions implement the latter in place. A swap uses three additive operations. Apply the diagonal scaling and add the affine contributions from raw inputs in place. This works even when the matrix is singular.

To restore outputs, each output written between two original products is an affine combination of the state just after the preceding product and the raw inputs. The invariant gives such an expression in the new state over the same domain. For $Y=(AB)_{ij}$ the monomial $A_{i1}B_{1j}$ has coefficient one. If $Y=\sum b_h w_h+\ell$ with $\ell$ affine in the inputs, comparison at this monomial gives $\sum b_h p_h=1$ for integral register coefficients $p_h$. Over $\mathbb Z$, the row $b$ therefore extends to a unimodular basis. Over $\mathbb Q$, it extends to an invertible basis. Apply the basis change, add $\ell$, copy $Y$, and undo the operations. The effective transformation of the surviving state is the identity. Perform this for each output at its cut. The next multiplication block keeps its primitive coefficients.

**Equivalent form of rational feasibility.** A rational program at caps $(r,s)$ exists if and only if there is a wholly integral program at those same caps with output entries $h_{ij}(AB)_{ij}$ for some positive integers $h_{ij}$. The multipliers may differ. To prove the forward direction, use the primitive integral trace above. At an output cut with register state $w$, take the least $h>0$ such that $hY=bw+\ell$ has integral coefficients. Clearing one rational expression shows existence. If $g>1$ divides every coordinate of $b$, comparison at the private monomial gives $g\mid h$. Then every coefficient of $\ell=hY-bw$ is also divisible by $g$. Division gives a smaller positive multiplier, a contradiction. Thus $b$ is primitive and the integral readout of $hY$ is reversible even at full register occupancy. In the reverse direction, over $\mathbb Q$ divide an output register by its multiplier just before copying and multiply it back immediately afterward. No additional register or paid multiplication is used. For a fixed trace the least $h$ is the order of the output coefficient vector in the quotient by the lattice of available generators, computable by Smith normal form whenever this order is finite.

**What remains.** For the rational problem, a total computable bound on the sizes of these primitive integer rows is equivalent to a total computable bound on the original rational heights. The implication from primitive to rational is immediate. Conversely a height bound on the original rows allows finite enumeration of their product traces and exact output membership tests. For each yes-instance, take a successful trace and run the normalization. On a no-instance return one. The same equivalence holds over the integers. Thus one may search over the same primitive integral rows in both domains. The exact output tests use rational span or integer span respectively.

A two-term dot product illustrates the surviving freedom. For any positive integer $H$,
$$x_1y_1+x_2y_2=(x_1+Hx_2)y_1+x_2(y_2-Hy_1).$$
Both affine forms are primitive and the two products can be formed and summed in two registers. Each of these traces can have arbitrarily large coordinates, whereas $H=0$ gives a trace of height one for the same tuple. An a priori bound must select one sufficiently small trace for each feasible tuple. It need not bound all traces. Neither this example nor the normalization decides whether such a selection admits a total computable height bound.

The rational row factorization is the accompanying Lean theorem. Budget preservation, output restoration, and the equivalence with independently scaled integral outputs have written proofs above.

## Rational row factorization in Lean

```lean
import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.RingTheory.Localization.FractionRing
import Mathlib.RingTheory.Localization.Integer
import Mathlib.Tactic.FieldSimp

namespace MatrixProductRows

theorem rational_row {n : ℕ} (f : Fin n → ℚ) (hn : ∃ i, f i ≠ 0) :
    ∃ (c : ℚ) (u : Fin n → ℤ), c ≠ 0 ∧ Finset.univ.gcd u = 1 ∧
      ∀ i, f i = c * (u i : ℚ) := by
  classical
  obtain ⟨i, hi⟩ := hn
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors ℤ) f
  choose a ha using hb
  have hbz : (b : ℤ) ≠ 0 := mem_nonZeroDivisors_iff_ne_zero.mp b.property
  have hbq : ((b : ℤ) : ℚ) ≠ 0 := by exact_mod_cast hbz
  obtain ⟨u, hu, hprim⟩ := Finset.extract_gcd (s := Finset.univ) a ⟨i, Finset.mem_univ i⟩
  let c := ((Finset.univ.gcd a : ℤ) : ℚ) / ((b : ℤ) : ℚ)
  have repr (j : Fin n) : f j = c * (u j : ℚ) := by
    have h : (a j : ℚ) = ((b : ℤ) : ℚ) * f j := by
      simpa [zsmul_eq_mul] using ha j
    rw [hu j (Finset.mem_univ j), Int.cast_mul] at h
    dsimp [c]
    field_simp [hbq]
    simpa [mul_comm, mul_left_comm, mul_assoc] using h.symm
  refine ⟨c, u, ?_, hprim, repr⟩
  intro hc
  exact hi (by simpa [hc] using repr i)

end MatrixProductRows
```
