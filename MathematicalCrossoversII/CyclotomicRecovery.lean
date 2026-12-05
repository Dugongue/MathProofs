import Mathlib.Algebra.Field.Defs
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace CyclotomicRecovery

/-- Split a monomial between two boxes, prescribing a positive contribution
at one coordinate in each of the two factors. -/
theorem split_box_with_markers {ι : Type*} [DecidableEq ι]
    (left right degree : ι → ℕ)
    (hbound : ∀ t, degree t ≤ left t + right t)
    {i j : ι} (hleft : 0 < left i) (hright : 0 < right j)
    (hi : 0 < degree i) (hj : 0 < degree j)
    (hmarkers : i ≠ j ∨ 2 ≤ degree i) :
    ∃ a b : ι → ℕ, (∀ t, a t ≤ left t ∧ b t ≤ right t ∧ a t + b t = degree t) ∧
      0 < a i ∧ 0 < b j := by
  let a (t : ι) := if t = j then min (left t) (degree t - 1) else min (left t) (degree t)
  let b (t : ι) := degree t - a t
  refine ⟨a, b, ?_, ?_, ?_⟩
  · intro t
    have hb := hbound t
    by_cases ht : t = j
    · subst t
      simp only [a, b, if_true]
      rw [Nat.min_def]
      split <;> omega
    · simp only [a, b, ht, if_false]
      rw [Nat.min_def]
      split <;> omega
  · by_cases heq : i = j
    · have htwo : 2 ≤ degree i := hmarkers.resolve_left (fun h => h heq)
      subst j
      simp only [a, if_true]
      rw [Nat.min_def]
      split <;> omega
    · simp only [a, heq, if_false]
      rw [Nat.min_def]
      split <;> omega
  · simp only [a, b, if_true]
    rw [Nat.min_def]
    split <;> omega

/-- The inverse oracle returns squaring relative to any chosen nonzero unit,
including in characteristic two. -/
theorem inverse_relative_square {K : Type*} [Field K] (z c : K)
    (hz : z ≠ 0) (hzc : c - z ≠ 0) (hc : c ≠ 0) :
    z - (z⁻¹ + (c - z)⁻¹)⁻¹ = z ^ 2 / c := by
  have hs : z⁻¹ + (c - z)⁻¹ = c / (z * (c - z)) := by
    field_simp [hz, hzc]
    ring
  rw [hs, inv_div]
  field_simp [hc]
  ring

end CyclotomicRecovery

#print axioms CyclotomicRecovery.split_box_with_markers
#print axioms CyclotomicRecovery.inverse_relative_square

/-!
# Field recovery from gauged cyclotomic character matrices

Let \(F\) be a presented field of order \(q=p^d\), let \(k\ge2\) divide \(q-1\), and put \(m=(q-1)/k\). Write \(\chi(z)=z^m\), extended by zero, and \(\mu_k=\chi(F^\times)\). Given a square matrix \(M\) on \(q\) vertices, with diagonal zero and off-diagonal entries in \(\mu_k\), consider its representations
\[
M_{vw}=\alpha_v\beta_w\,\chi(f(v)-f(w))
\]
with \(f\) a bijection to \(F\) and \(\alpha_v,\beta_v\in\mu_k\). The row and column multipliers are independent. If \(p\) is odd, or if \(p=2\) and \(\operatorname{ord}_k(2)=d\), there is a deterministic algorithm deciding if such a representation exists and constructing one, with \(O(dq^4)\) arithmetic operations over \(F\) up to polynomial factors in \(\log q\). In particular the complete array of character values determines finite-field coordinates even after unknown row and column multiplications.

On a positive instance, the number of vertex labelings \(f\) is
\[
q(q-1)d/\operatorname{ord}_k(p).
\]
Each labeling has exactly \(k\) pairs of gauge vectors. Before gauges, the number of permutations preserving every character value is \(q(q-1)d/(k\operatorname{ord}_k(p))\). These claims concern all character values supplied as field elements or as labels with a specified encoding into \(\mu_k\).

## Complementary row codes

On a promised instance work in its unknown coordinates \(x=f(v)\), and let \(C_r\) be the row span of the entrywise \(r\)-th power of the input for \(0<r<k\), over \(F\). Up to coordinate multipliers \(\beta_x^r\), the code is the evaluation of the box \(0\le j_i\le b_i(r)\) on \((x,x^p,\ldots,x^{p^{d-1}})\), where \(b_i(r)\) are the base-\(p\) digits of \(rm\). Indeed in the expansion of \((x-y)^{rm}\) the contributing powers have digits bounded by \(b_i(r)\), by expanding separately at each Frobenius power. The coefficient functions in the row index are nonzero multiples of distinct powers of degree less than \(q\), and are linearly independent as functions. Unknown row scalars merely rescale the generators.

Shorten \(C_r\) at a chosen vertex \(a\) by requiring coordinate value zero and retaining that coordinate. Take the span of all componentwise products of one shortened word from \(C_r\) and one from \(C_{k-r}\). The complementary exponents \((k-r)m=q-1-rm\) have digits \(p-1-b_i(r)\), and the coordinate multipliers cancel because \(\beta_x^k=1\). In translated variables \(Z_i=X_i-a^{p^i}\) the shortened boxes consist of all their nonconstant monomials. Every product therefore belongs to the full degree-\((p-1)\)-in-each-variable box and has total degree at least two in the \(Z_i\).

Sum these product spaces over the at most \(d\) values in the orbit of a chosen \(r\) under multiplication by \(p\) modulo \(k\). Denote the resulting space by \(J_a\). The following point shows that \(J_a\) contains every translated monomial of total degree at least two in the full box. The digit rotation claim follows because multiplication by \(p\) modulo \(p^d-1\) rotates digits, and \(p(rm)\equiv (pr\bmod k)m\) modulo \(p^d-1\).

When \(p\) is odd take \(r=\lfloor k/2\rfloor\). The leading digit of \(rm\) is \(\lfloor pr/k\rfloor\), since the fraction \(r/k=(rm)/(p^d-1)\) has a purely repeating base-\(p\) expansion with digit block given by \(rm\), including its leading zeros. Because \(1/3\le r/k\le1/2\), this digit lies in \([1,p-2]\). For any full-box monomial of total degree at least two, choose a coordinate of positive degree and rotate this interior digit into it. Both boxes then have positive capacity there. If this coordinate has degree at least two, require a positive contribution on both sides there. If its degree is one, choose another positive coordinate, allocate a contribution there to a side of positive capacity, and allocate the degree-one position to the other side.

In characteristic two take \(r=1\). Its binary digit word has full rotational period \(d\), because a shift by \(j\) fixes \(m\) exactly when \(k\mid 2^j-1\). A monomial in the full box is squarefree. Choose two coordinates of positive degree. Some rotation gives them different digits, since otherwise their nonzero displacement would be a period of the entire word. Allocate their units of degree to opposite boxes.

All the prescribed allocations extend to all the degrees of the monomial. At a coordinate with total degree \(s\) and capacities \(b,c\) summing to \(p-1\), the allowable first-factor degrees are the integers between \(\max(0,s-c)\) and \(\min(s,b)\). Requiring one unit in a side of positive capacity preserves a choice when \(s\ge1\). Requiring one in each preserves a choice when \(s\ge2\) and both capacities are positive. Hence the two complementary factors can both be nonconstant and their exponents sum to the monomial's degrees.

## Coordinates and multiplication

The full box evaluates isomorphically onto \(F^q\), because its monomials evaluate to distinct powers \(x^j\) with \(0\le j<q\). The preceding calculation identifies \(J_a\) as the kernel of evaluation and all first partial derivatives at \((a,a^p,\ldots,a^{p^{d-1}})\). The polynomial that evaluates as the coordinate indicator of \(b\) is
\[
L_b(X)=1-\prod_{i=0}^{d-1}(X_i-b^{p^i})^{p-1}.
\]
Its \(i\)-th derivative at \(a\ne b\) is \((a-b)^{-p^i}\), using \((a-b)^{q-1}=1\), and at \(a=b\) the derivative vanishes since \(d(p-1)\ge2\) in all the stated cases. Thus \(J_a^\perp\cap\{w:w_a=0\}\) is the span over \(F\) of the \(d\) Frobenius rows of the inverse difference. Intersect it with \(\mathbb F_p^q\) by linear algebra in the coefficient basis of \(F\). A basis of the resulting space, read by columns, gives
\[
R_a(a)=0,\qquad R_a(x)=A_a((x-a)^{-1})\quad (x\ne a)
\]
for a prime-field-linear isomorphism \(A_a\). Indeed the prime-field coordinate rows of the inverse differences transform to the \(d\) Frobenius rows by the invertible Moore matrix of a field basis. Invertibility follows because a nonzero \(p\)-linearized polynomial of degree at most \(p^{d-1}\) cannot vanish on a whole field of order \(q\). The prime-field rows are independent as the inverse differences run through the entire field, and simple row elimination over the prime field extends to elimination over \(F\).

Choose distinct anchors \(a,b\). From the paired vertex data \(R_a(x)-R_a(b)\mapsto R_b(x)-R_b(a)\), exchange the two output values corresponding to \(x=a,b\). This produces a bijection \(I\) between the prime-field vector spaces that sends zero to zero and acts as \(I(A_a(z))=A_b(-t^{-2}z^{-1})\) for \(z\ne0\), where \(t=b-a\). In fact at other \(x\), writing \(y=x-a\) and \(z=y^{-1}-t^{-1}\), one has \((y-t)^{-1}+t^{-1}=-t^{-2}z^{-1}\). The two corrected endpoints give the same formula with the extended inverse at zero.

For any \(e=A_a(c)\ne0\), set \(S_e(0)=0\), \(S_e(e)=e\), and elsewhere set
\[
S_e(u)=u-I^{-1}\big(I(u)+I(e-u)\big).
\]
The field identity \(z-(z^{-1}+(c-z)^{-1})^{-1}=z^2/c\) gives \(S_e(A_a(z))=A_a(z^2/c)\). With a fixed choice of \(e\) used as the multiplicative identity, this supplies squaring in the normalized coordinates \(A_a(z)\mapsto z/c\). In odd characteristic polarization gives multiplication. In characteristic two let \(x\) be the unique square root of \(u\) under the squaring map \(S_e\). For \(v\ne0\), the map \(S_v(e)\) gives the normalized reciprocal of \(v\), so \(S_{S_v(e)}(x)\) is \(uv\); set \(u0=0\). Thus the field is computed directly from the two shortened-code constructions.

Check the recovered field table and the two coordinate bijections. Identify the recovered field with the supplied \(F\), trying all \(d\) isomorphisms. For example find a root of a defining irreducible polynomial and use its Frobenius conjugates. In each model take the recovered vertex label to be the inverse of \(R_a(x)\), with zero at \(a\). On a true instance these labels differ from the hidden coordinates by an affine semilinear map, and one of the \(d\) isomorphisms makes this map affine over \(F\). Its multiplicative character factor can be absorbed in the row multipliers. For each choice test if the ratios \(M_{vw}/\chi(f(v)-f(w))\) factor as \(\alpha_v\beta_w\) over the off-diagonal pairs. Choose one factor on the connected bipartite graph of these pairs, propagate the forced values, and check every edge. This supplies a verified representation or rejects.

For each of the \(O(d)\) character powers, computing row spans and shortening costs \(O(q^3)\) arithmetic operations. At each anchor a pair of bases gives at most \(q^2\) products of length \(q\); maintaining an echelon basis as those products arrive costs \(O(q^4)\) for that pair. Testing the field tables and the candidate arrays fits the same total bound.

## Exact counts

Transport the anchors, the bases of the prime-field spaces, and the chosen unit through any permutation of the vertices that preserves the character array up to independent gauges. The product spaces used above are insensitive to these gauges and natural under the same permutation on both indices. Therefore the reconstruction produces the same abstract field and labeling up to the input permutation. Comparing each reconstruction to the standard coordinates shows that the vertex permutation has the form \(\pi(x)=a x^{p^j}+b\).

Its ratio to the original matrix is \(\chi(a)\rho(x-y)\) where \(\rho(z)=\chi(z)^{p^j-1}\). Compare two different rows of any gauge factorization. As the common off-diagonal column \(y\) varies, \((x-y)/(x'-y)\) runs through \(F\setminus\{0,1\}\), and \(\rho\) on this set must be constant. For \(q\ge4\) choose \(s\notin\{0,1,-1\}\); then \(s^2\notin\{0,1\}\), so the constant is both \(\rho(s)\) and \(\rho(s)^2\) and must be one. For \(q=3\), \(j=0\) already. Thus \(k\mid p^j-1\), and that condition also suffices because the ratio then has only the constant factor \(\chi(a)\). The \(q\) translations, \(q-1\) nonzero multipliers, and \(d/\operatorname{ord}_k(p)\) allowed field automorphisms give the claimed count. Connectivity in the gauge factorization gives exactly \(k\) gauge pairs for each labeling. If the gauges must both be identically one, \(a\) is restricted to \(\ker\chi\).

The ordinary color-preserving automorphism formula is classical, including beyond the recovery hypotheses here. The extension treats unknown row and column multipliers and reconstructs field operations in the stated characteristic range. [Lenstra's proof of McConnel's theorem](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1990a/art.pdf)

The companion Lean file verifies the complementary-box splitting step and the inverse-relative-square identity. The field reconstruction and count above are written proofs.
-/
