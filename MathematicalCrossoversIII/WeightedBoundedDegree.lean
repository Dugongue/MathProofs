import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring

open scoped BigOperators
open Polynomial

namespace WeightedBoundedDegree

private theorem sum_expand {K : Type*} (p : ℝ[X]) (d : ℕ) (hp : p.natDegree ≤ d)
    (u : Finset K) (z a : K → ℝ) :
    (∑ i ∈ u, a i * p.eval (z i)) =
      ∑ k ∈ Finset.range (d + 1), p.coeff k * ∑ i ∈ u, a i * z i ^ k := by
  simp_rw [Polynomial.eval_eq_sum_range' (Nat.lt_succ_of_le hp), Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  apply Finset.sum_congr rfl
  intro i _
  ring

/-- The monomial moments determine every weighted polynomial sum within the
same degree range. -/
theorem weighted_polynomial_sum {I J : Type*} (s : Finset I) (t : Finset J)
    (x w : I → ℝ) (y v : J → ℝ) (d : ℕ) (p : ℝ[X]) (hp : p.natDegree ≤ d)
    (hmom : ∀ k ≤ d, ∑ i ∈ s, w i * x i ^ k = ∑ j ∈ t, v j * y j ^ k) :
    ∑ i ∈ s, w i * p.eval (x i) = ∑ j ∈ t, v j * p.eval (y j) := by
  calc
    (∑ i ∈ s, w i * p.eval (x i)) =
        ∑ k ∈ Finset.range (d + 1), p.coeff k * ∑ i ∈ s, w i * x i ^ k :=
      sum_expand p d hp s x w
    _ = ∑ k ∈ Finset.range (d + 1), p.coeff k * ∑ j ∈ t, v j * y j ^ k := by
      apply Finset.sum_congr rfl
      intro k hk
      rw [hmom k (Nat.le_of_lt_succ (Finset.mem_range.mp hk))]
    _ = ∑ j ∈ t, v j * p.eval (y j) := (sum_expand p d hp t y v).symm

/-- Matching moments through twice the alphabet size transfer alphabet
membership between finite lists with positive weights on the tested list. -/
theorem support_on_alphabet {I J : Type*} (alphabet : Finset ℝ)
    (s : Finset I) (t : Finset J) (x w : I → ℝ) (y v : J → ℝ)
    (hw : ∀ i ∈ s, 0 < w i) (hy : ∀ j ∈ t, y j ∈ alphabet)
    (hmom : ∀ k ≤ 2 * alphabet.card, ∑ i ∈ s, w i * x i ^ k = ∑ j ∈ t, v j * y j ^ k) :
    ∀ i ∈ s, x i ∈ alphabet := by
  classical
  let q : ℝ[X] := ∏ a ∈ alphabet, (X - C a)
  let p : ℝ[X] := q ^ 2
  have hq : q.natDegree ≤ alphabet.card := by
    dsimp [q]
    exact (Polynomial.natDegree_prod_le _ _).trans (by simp)
  have hp : p.natDegree ≤ 2 * alphabet.card := by
    simpa [p, Polynomial.natDegree_pow, Nat.mul_comm] using Nat.mul_le_mul_left 2 hq
  have heval (z : ℝ) : p.eval z = (∏ a ∈ alphabet, (z - a)) ^ 2 := by
    simp [p, q, Polynomial.eval_prod]
  have heq := weighted_polynomial_sum s t x w y v _ p hp hmom
  simp_rw [heval] at heq
  have hzero : ∑ j ∈ t, v j * (∏ a ∈ alphabet, (y j - a)) ^ 2 = 0 := by
    apply Finset.sum_eq_zero
    intro j hj
    have hroot : (∏ a ∈ alphabet, (y j - a)) = 0 :=
      Finset.prod_eq_zero (hy j hj) (sub_self _)
    simp [hroot]
  rw [hzero] at heq
  intro i hi
  have hterm := (Finset.sum_eq_zero_iff_of_nonneg
    (fun j hj => mul_nonneg (hw j hj).le (sq_nonneg _))).mp heq i hi
  have hprod : (∏ a ∈ alphabet, (x i - a)) = 0 :=
    eq_zero_of_pow_eq_zero ((mul_eq_zero.mp hterm).resolve_left (hw i hi).ne')
  obtain ⟨a, ha, ha'⟩ := Finset.prod_eq_zero_iff.mp hprod
  rwa [sub_eq_zero.mp ha']

end WeightedBoundedDegree

#print axioms WeightedBoundedDegree.weighted_polynomial_sum
#print axioms WeightedBoundedDegree.support_on_alphabet

/-!
# Weighted graphs determined by bounded-degree homomorphism sums

A target is a real symmetric matrix \(A\) on a finite vertex set with positive vertex weights \(\omega_i\). For a finite simple probe \(H\), put
\[
Z_H(A,\omega)=\sum_{\varphi:V(H)\to V(A)}
\prod_{u\in V(H)}\omega_{\varphi(u)}
\prod_{uv\in E(H)} A_{\varphi(u),\varphi(v)}.
\]
Loops in the target are allowed through the diagonal of \(A\). Merging identical rows of \(A\), while adding their vertex weights, preserves every probe sum. This operation is called merging twins.

**Theorem.** Suppose that two targets have entries in the same finite set \(\Lambda\subset\mathbb R\), with \(r=|\Lambda|\ge2\). Let \(n_1,n_2\) be their numbers of vertices after merging twins. For \(d=a(r-1)+b\) with \(0\le b<r-1\), the conditions
\[
d\ge 2r\qquad\text{and}\qquad (b+2)r^a> n_1+n_2
\]
ensure that equality of \(Z_H\) for all simple probes of maximum degree at most \(d\) implies isomorphism of the twin-reduced weighted targets. Isomorphism preserves both the entries of \(A\) and the vertex weights. The result allows negative edge weights. When \(r=2\), the bound simplifies to \(2^{d+1}>n_1+n_2\) with \(d\ge4\).

For every \(r\ge2\) and every \(d\ge2r\), there are nonisomorphic loopless weighted targets on the common alphabet \(\{0,\dots,r-1\}\) with equal sums for every probe of maximum degree at most \(d\), whose combined size after merging twins is
\[
(b+2)r^a + 2\left\lceil\frac{d+1}{r-1}\right\rceil.
\]
Thus the support cutoff in the sufficient bound is attained up to the extra vertices used to distinguish the coordinates of the construction.

## Recovering weighted moments

Write \(D=\operatorname{diag}(\omega_i)\), \(Q=D^{1/2}AD^{1/2}\), \(E=\operatorname{im}Q\), and let \(P\) be the orthogonal projection onto \(E\). Set \(C=Q|_E\) and \(u_i=\omega_i^{-1/2}Pe_i\), where \(e_i\) is the standard coordinate vector. Then \(C\) is invertible on \(E\), the \(u_i\) span \(E\), and
\[
A_{ij}=u_i^\top C u_j,\qquad
T_j=\sum_i\omega_i u_i^{\otimes j},\qquad
T_2=I_E .
\]
The last identity follows by summing the projected coordinate outer products. Vertex tensors \(T_j\) and edge tensors \(C\) contract to the sums for probes whose degrees are at most \(d\), with an isolated vertex contributing \(T_0=\sum_i\omega_i\).

Equality for simple probes also gives equality for multigraph probes with the same degree bound, allowing loops counted twice in the degree. To see this, take the union of the nonzero \(Q\)-eigenvalues of the two targets. Interpolating \(\lambda^{-2}\) on that finite set gives a common polynomial \(f\) with \(Q=Q^3f(Q)\) on both targets, including their kernels. A path with \(\ell\) edges and its internal vertex weights summed out contributes the \((i,j)\)-entry of \(D^{-1/2}Q^\ell D^{-1/2}\) on its endpoints. Replace each edge of a multigraph by the corresponding linear combination of paths of lengths at least three, keeping all path interiors disjoint and retaining the original endpoint weights once. A loop becomes a path returning to the same endpoint. Every resulting probe is simple and satisfies the degree bound.

Choose another polynomial \(g\) with zero constant term and \(g(\lambda)=1\) on the same set of nonzero eigenvalues. Chains of \(C\) with the left binary tensor \(T_2\) realize \(g(C)=I_E\) as a right binary tensor on each effective space. Consequently any complete pairing of the legs of the real tensors \(C,T_1,\dots,T_d\) is a linear combination of original bipartite contractions. Equal-orientation pairings use the binary identity of opposite orientation, and opposite-orientation pairs already contract directly. Closed bipartite contractions are multigraph probe sums in the above convention. Our hypothesis makes all those values agree. The effective dimensions agree, as is seen either by a closed identity contraction or by interpolating multiplicities of nonzero eigenvalues from the simple cycle sums \(\operatorname{tr}(Q^j)\), \(j\ge3\). The real Holant converse therefore identifies the two tuples by an orthogonal isomorphism. This use needs the real version for a common finite domain. [Cai–Young, Theorem 2.2](https://arxiv.org/html/2509.10991v1#S2.SS2)

If \(E\) is zero then \(A=0\), and equality of isolated-vertex sums suffices after merging twins. Otherwise compare the tuples in one common effective space, writing their weighted frames as \((u_i,\omega_i)\) and \((v_j,\eta_j)\). Fix \(v_j\) and let \(L(x)=v_j^\top Cx\). The sum of
\[
\prod_{\lambda\in\Lambda}(L(x)-\lambda)^2
\]
over the \(v\)-frame with weights \(\eta\) is zero, since every \(v_j^\top Cv_k\) is an entry of its target. The polynomial has degree \(2r\), so moments through that degree give the same weighted sum over \(u\). Positivity implies each term vanishes, and therefore all cross entries \(v_j^\top Cu_i\) belong to \(\Lambda\).

The map \(x\mapsto (u_i^\top Cx)_i\) is injective, because \(C\) is invertible and the \(u_i\) span. It maps each frame into a Cartesian power of \(\Lambda\). The pushforwards of the two weighted frame measures have matching moments through degree \(d\), including their masses in degree zero. Their difference has support size at most \(n_1+n_2\). The bound below forces this difference to be zero. Identical frame points are precisely twins, since equal adjacency rows are detected by those same pairings. Hence equality of the measures recovers the merged masses and the common form \(C\) recovers the entries.

## Minimum support in a Cartesian power

Let \(\mu\) be any nonzero signed real measure on a Cartesian power of \(\Lambda\) annihilating all polynomials of total degree at most \(d\). Define \(\Phi(d)\) as the minimum of \(\prod_i s_i\) over lists of integers \(2\le s_i\le r\) with \(\sum_i(s_i-1)\ge d+1\). For \(d<0\) the empty list gives \(\Phi(d)=1\). Then \(\#\operatorname{supp}\mu\ge\Phi(d)\). Induct on the number of coordinates. For \(d<0\) this is immediate, and a one-point nonzero measure cannot annihilate constants. Otherwise take any coordinate using \(s\ge2\) values on the support. A Lagrange selector in that coordinate isolates any nonempty slice by a polynomial of degree \(s-1\). Thus each of the \(s\) slice measures annihilates polynomials of total degree at most \(d-s+1\). Each has support size at least \(\Phi(d-s+1)\) by induction. Appending the single number \(s\) to a feasible list shows \(s\Phi(d-s+1)\ge\Phi(d)\), with the base case covering \(s>d+1\).

To compute \(\Phi(d)\) for \(d\ge0\), take the sum of the \(s_i-1\) to be exactly \(d+1\), since excess can be removed by reducing factors and dropping ones. If two factors satisfy \(2\le u\le v<r\), replacing them by \(u-1,v+1\) decreases their product and leaves that sum unchanged. A minimizing list thus consists of full factors \(r\) and at most one smaller factor. This gives \(\Phi(d)=(b+2)r^a\). The support statement is the minimum-weight bound for the dual of Cartesian evaluation, here stated directly over the reals. The slicing argument supplies the bound without field-size assumptions. [Affine Cartesian codes](https://arxiv.org/abs/1202.0085)

## Examples

Take a minimizing list \(s_1,\dots,s_\ell\), with \(\ell=\lceil(d+1)/(r-1)\rceil\). On the grid \(\prod_i\{0,\ldots,s_i-1\}\), put signed masses
\[
\mu(x)=\prod_{i=1}^\ell(-1)^{x_i}\binom{s_i-1}{x_i}.
\]
Each one-coordinate difference annihilates powers through degree \(s_i-2\). Every monomial of total degree at most \(d=\sum_i(s_i-1)-1\) has such a degree in at least one coordinate, so the product measure annihilates it. All grid masses are nonzero and have total positive mass equal to total negative mass.

Make two bipartite targets, each with a coordinate side \([\ell]\) of unit weights. The other sides are the positive and negative supports of \(\mu\), with vertex weights \(|\mu(x)|\). The edge between \(i\) and \(x\) has weight \(x_i\); within each side all weights are zero. Any connected probe with an edge either has two possible choices of sides if it is bipartite, or has only zero-weight terms otherwise. For a fixed choice, first assign the vertices sent to coordinates. Summation at each remaining vertex is one grid moment, of degree its probe degree. The two target contributions agree by the moment calculation. The isolated-vertex sums also agree, and disjoint unions multiply.

The origin gives a positive-mass isolated vertex on only one side. The coordinate vertices are not isolated and have distinct rows in each target: since \(\ell\ge3\), select a grid point with \(x_i=1\), \(x_j=0\) to distinguish \(i,j\), and toggle a third coordinate if necessary to choose its sign. Distinct grid points have distinct rows. Non-isolated vertices on opposite sides cannot be twins because their nonzero supports lie on opposite sides. These checks prove nonisomorphism after merging twins and give combined size \(\Phi(d)+2\ell\).
-/
