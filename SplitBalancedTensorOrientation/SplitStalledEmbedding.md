# A linear-size balanced embedding with split rank divisors

Fix a finite field \(k=\mathbb F_q\), \(q>2\), and put \(m=q-1\). A bimap transporter has determinant tuple \((d_1,d_2,d_3)\); the covariant tensor convention inverts its first two entries. Use dense inputs throughout.

**Theorem.** For every character \(\chi:(k^\times)^3\to k^\times\), an arbitrary bimap comparison reduces deterministically to one balanced concise multiplication-tensor comparison with these properties.

- An ordinary transporter exists precisely when the original ordinary transporter exists. A special-linear transporter exists precisely when some original transporter has \(\chi(d_1,d_2,d_3)=1\).
- The side is linear in the sum of the original mode dimensions, with a constant for the fixed field, and is divisible by \(q-1\). The two input-label square determinants are each products of two distinct rational linear factors of known, different multiplicities. The output-label square determinant vanishes identically.
- Every strict stabilizer has all determinants one, in every orientation. Nevertheless every orientation has a single surviving indecomposable strict type of dimension linear in the balanced side after cancellation of transpose-dual types and reduction of multiplicities modulo any \(e>1\) dividing \(q-1\).

These properties hold after raw changes of basis as properties of the respective pencils. A constant conjunction of queries on this restricted family already suffices for unrestricted \(\mathrm{TI}_{\mathrm{SL}}(k)\). Thus a deterministic same-field many-one reduction to ordinary TI for this family would imply the unrestricted reverse reduction by the known ordinary conjunction compiler. The example shows that the nonlinear determinant factors in the earlier balanced embedding were dispensable for this implication. The remaining difficulty persists with two readily located linear factors and trivial strict determinant groups. [Prior local character compiler, Sections 1–4](https://github.com/Dugongue/MathProofs/blob/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/TISLTwoWorlds/CubeZeroAndExtensions.md) · [Tensor conjunction](https://github.com/Dugongue/MathProofs/tree/9e2aa9c29aacef459deeff10f3b9ce33216a9f16/TensorDeterminantConjunction) · [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)

## 1. Retain the character with a local matrix of products

Use the established fixed-field character compiler in the preceding source. For raw \(T\) it produces a normalized multiplication table of a commutative unital local scalar-residue algebra \(C_T\), of side \(N_0\) linear in the original three sides. Its radical \(J\) has \(J^3=0\), \(\operatorname{Ann}_J(J)=J^2\), and \(\dim J^2\equiv1\), \(\dim J/J^2\equiv-2\pmod m\). In particular \(m\mid N_0\) and the norm of every regular unit on the vector space is one. The established compiler proves the exact set equality
\[
 \{\det\phi:\phi:C_T\overset{\sim}{\longrightarrow} C_{T'}\}
  = \{\chi(\det g): g:T\overset{\sim}{\longrightarrow}T'\}.
\]
The compiler's explicit trace-edge construction puts at least four independent marker lines in \(J^2\), so this core is non-Frobenius. In particular its socle has dimension at least two. The size and every algebra parameter in this theorem refer to the actual fixed-field case of that compiler, which has no added symmetric-power roles for field descent.

## 2. A noncommutative local factor with determinant-one automorphisms

Choose any \(\zeta\in k^\times\setminus\{1\}\), and set \(L=2m(N_0+1)\). Define the local algebra
\[
 E_L=k\langle x,y,z\rangle/(x^2,y^2,z^L,\ yx-\zeta xy,\ zx-xz,\ zy-yz).
\]
An explicit basis is \(x^i y^j z^h\) with \(0\le i,j\le1\) and \(0\le h<L\). Indeed the multiplication is the ordinary truncated exponent sum with scalar \(\zeta^{ji'}\) on a product with second exponents \((i',j',h')\), and zero if an exponent exceeds its range. This table is associative by bilinearity of the exponent in the scalar, including the vanishing relations. The positive-degree ideal is nilpotent with quotient \(k\), hence is the radical. Its powers are exactly the filtrations by total degree, since every basis monomial is a product of its degree-many generators. The algebra is noncommutative because \(yx=\zeta xy\) and \(xy\ne0\).

The socle degree is \(s=L+1\), which is odd, and the highest layer is spanned by \(w=xyz^{L-1}\). Complementary monomials pair to nonzero multiples of \(w\). For a fixed monomial it is the only monomial of complementary degree that pairs nontrivially. The pairing between degree \(i\) and degree \(s-i\) is therefore nonsingular. In particular the top-coefficient functional on the full algebra is Frobenius, so \((a,b)\mapsto [w](ab)\) is nondegenerate.

Every algebra automorphism preserves the radical and its powers. Let \(c\in k^\times\) be its multiplier on the top layer. On one pair of complementary grades of dimension \(h_i\), multiplicativity gives determinant product \(c^{h_i}\), by taking the determinant of the nonsingular pairing equation. There is no middle grade since \(s\) is odd. The total determinant is \(c^{\dim E_L/2}=c^{2L}=1\). Also every left or right regular unit determinant is one: multiplication has scalar body \(\ell(a) I\) plus a nilpotent operator, with \(\ell(a)\) the residue. The dimension \(4L\) is divisible by \(m\).

Set \(B_T=C_T\times E_L\). The two local factors cannot be interchanged by an algebra isomorphism because only one is commutative. There is no central-component ambiguity, since a local ring has exactly the trivial central idempotents. Therefore the determinant set for algebra isomorphism of \(B_T,B_{T'}\) is exactly the one for the cores. The unit determinants remain one. Every ordinary multiplication-tensor isotopy of unital associative algebras has the form \((L_a\phi,R_b\phi,L_aR_b\phi)\) for an algebra isomorphism \(\phi\) and units \(a,b\), as follows by evaluating the isotopy at each input unit and substituting. Thus the determinants in bimap coordinates of every such isotopy of the product tables are \((d,d,d)\) for an attainable algebra determinant \(d\). This proves the comparison and strict-stabilizer claims: fixing any single mode forces \(d=1\). The tensor is concise by the unit, and its balanced side is \(N=N_0+4L\), linear as claimed. For zero sides or mismatched input formats use fixed positive or negative pairs of the same construction.

## 3. Both linear divisors and a large strict transpose remainder

On either input-label orientation, the two determinant factors of the product tensor are the residue linear forms \(\ell_{C_T}\) and \(\ell_{E_L}\) with respective multiplicities \(N_0\) and \(4L\). In a local scalar-residue algebra the determinant of left or right multiplication by \(a\) is \(\ell(a)^{\dim A}\), since the difference from scalar multiplication is nilpotent. These two factors are independent, and \(N_0<4L\). In the output-label orientation, for every functional on the core, choose a nonzero element of its socle in the kernel of that functional. Multiplication by it sends the other argument into its span. Hence the core output slice, and therefore the product slice, is singular. The argument works over the algebraic closure, which shows the formal determinant vanishes.

For the strict module contributed by \(E_L\), in an input-label orientation the slice at the unit identifies the two vertex spaces. The resulting family is its full left or right regular action. Its commuting algebra is the opposite regular algebra, which is local, so the strict module is indecomposable. It is not isomorphic to its termwise transpose with the labels fixed: an intertwiner after normalizing at the unit would conjugate a noncommutative regular representation to its termwise transpose. Conjugation preserves the multiplication order and transpose reverses it, which would force the represented elements to commute. The same reasoning works for an antirepresentation by reversing the initial convention.

In the output-label orientation use the Frobenius functional \(\lambda_0=[w]\) on \(E_L\). Every label is uniquely \(b\mapsto\lambda_0(ab)\) for some \(a\in E_L\), by nonsingularity. Its slice is therefore \((b,c)\mapsto\lambda_0(abc)\). The slice at \(a=1\) is invertible, and normalizing with it gives the left regular action \(a\mapsto L_a\). After transposition the normalized family is conjugate to \(a\mapsto L_a^{\mathsf T}\). Hence it is the same indecomposability and nonisomorphism test. These arguments are applied within the spectator summand, whose identity label need not give an invertible slice on the entire product. A strict type from \(C_T\) has every label slice on the spectator label space zero, so it cannot be a dual match. The regular strict type of \(E_L\) occurs once. Reducing this multiplicity modulo any \(e>1\) leaves one copy of dimension \(4L\) in each matrix role.

Consequently in this family ordinary recognition, splitting the rank divisor, and checking strict determinant triviality all leave an unrestricted character problem. More specifically the divisor normals span only a two-dimensional space, and the retained transpose module is of linear size even when the strict determinant corrections are completely known.

## 4. Identical formal determinants and entire slice-rank functions

There are ordinary-YES, SL-NO pairs in the structural region with exactly the same formal slice determinant polynomials and the same slice ranks at **every** vector in **each** of the three label spaces, even over the algebraic closure. Their strict stabilizer determinant groups are all trivial as well.

To construct them, first take the core for a nonzero one-dimensional bimap, with the input character \(d_1d_2/d_3\). That character is one on every ordinary automorphism of the one-dimensional multiplication. Hence all algebra automorphism determinants of the core, and of its product \(B=C\times E_L\), are one. Use any admissible even multiple \(L\) of \(m\) of the construction with \(4L>\dim C\). Varying \(L\) gives growing balanced size. Write \(C=k1\oplus X\oplus Z\) in a displayed choice of complements, where \(Z=J^2\) is the socle and \(X\) maps isomorphically to \(J/J^2\).

Choose \(d\in k^\times\setminus\{1\}\). On the first and second raw input spaces let \(F,H\) each scale one coordinate of \(Z\) by \(d\), fixing everything else. On the output space let \(G\) scale a coordinate of \(X\) by \(d\). Apply this ordinary basis twist to the multiplication:
\[
 B'(a,b)=G B(F^{-1}a,H^{-1}b).
\]
The twist has bimap determinant tuple \((d,d,d)\). All automorphisms of the multiplication tensor have determinant tuple \((1,1,1)\) by the normalization formula and the two unit determinant computations. Thus every transporter to the twisted tensor has tuple \((d,d,d)\), which excludes special-linear equivalence.

For an input-label pencil the two outside determinant factors of the twist cancel because \(\det F=\det H=\det G\). The label twist preserves both residue coordinates, so the two formal polynomials agree exactly. Both output-label polynomials vanish. To see the exact rank statement in either input direction, split the label into its core and spectator coordinates. The spectator coordinate is unchanged. In the core a label with nonzero residue gives full rank. A label in \(J\setminus J^2\) gives rank
\[
 1+\operatorname{rank}(L_a|_J)
\]
for left multiplication, because its image from the unit is outside \(J^2\), whereas every product with \(J\) lies in \(J^2\). Scaling one coordinate of \(J^2\) adds a socle element to the label and leaves \(L_a|_J\) intact. On \(J^2\) itself the rank is one for a nonzero label and zero for zero. The right multiplication argument is identical because the core is commutative. The outside matrix maps on slices are invertible and preserve ranks.

An output-label core slice for \(\lambda\) has block form
\[
 \begin{pmatrix}
 \lambda(1)&\lambda_X^{\mathsf T}&\lambda_Z^{\mathsf T}\\
 \lambda_X&M_{\lambda_Z}&0\\
 \lambda_Z&0&0
 \end{pmatrix}.
\]
If \(\lambda_Z\ne0\), choose a direction \(z\in Z\) paired nontrivially with the unit. That invertible two-dimensional block contributes rank two, and eliminating it leaves the rank of \(M_{\lambda_Z}\). The complement correction vanishes because every outside pairing with that chosen \(z\) is zero. If \(\lambda_Z=0\), the rank is two if \(\lambda_X\ne0\), otherwise it is determined by whether \(\lambda(1)\) is nonzero. The output twist preserves \(\lambda_Z\), \(\lambda(1)\), and whether \(\lambda_X=0\), so it preserves these ranks. This computation is valid after any extension. Thus a rule using just these rank and determinant polynomials, even together with the strict determinant images and an ordinary YES answer, cannot decide the orientation on the balanced class. The example does not restrict methods that use the actual tensor equations or finer coupled data.

## 5. From the character tests to full special-linear comparison

For an ordinary-equivalent input pair its determinant set is a coset \(dH\) of the source stabilizer determinant subgroup. If \(1\notin dH\), a character of the finite quotient by \(H\) separates its class from one. Hence the original pair has a determinant-one transporter if and only if every character has some transporter on which it is one. The trivial character includes the ordinary comparison. Enumerating the \(m^3\) characters at fixed \(k\) gives the promised constant conjunction. This is a reduction to the structural region above and an explicit sufficient route from a full compiler on that region to the unrestricted reverse reduction.

## Lean proof of the complementary-grade determinant identity

```lean
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace SplitStalledEmbedding

/-- Two complementary grades in a perfect pairing have coupled determinants. -/
theorem paired_grade_determinants {K I : Type*} [Field K] [Fintype I] [DecidableEq I]
    (P Q J : Matrix I I K) (c : K) (hJ : J.det ≠ 0)
    (h : P.transpose * J * Q = c • J) :
    P.det * Q.det = c ^ Fintype.card I := by
  have hd := congrArg Matrix.det h
  simp only [Matrix.det_mul, Matrix.det_transpose, Matrix.det_smul] at hd
  apply mul_right_cancel₀ hJ
  simpa only [mul_right_comm P.det J.det Q.det] using hd

end SplitStalledEmbedding
```
