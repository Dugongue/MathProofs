# Matrix multiplication near the output-count lower bound

Let $A$ have shape $m\times d$ and $B$ shape $d\times n$, with positive dimensions. Count nonscalar multiplications in an exact division-free scalar straight-line program over $\mathbb Z$ or $\mathbb Q$. Let $r$ be their cap and $s$ the temporary register cap. The entries of $A,B$ are read-only, outputs are write-only copies from registers, and constant scaling and addition are free in the product count. The five numbers may be binary. Height refers to the largest absolute entry of a primitive integer affine row before a paid multiplication.

**Exact boundary.** If $d\ge2$ and $r\le mn+d-1$, feasibility is equivalent to $m=n=1$, $r=d$ and $s\ge2$. In every feasible case there is a trace of height one at both original budgets. More generally, if any dimension is one, every feasible tuple has a height-one trace.

**Fixed excess.** For any feasible tuple with $d\ge2$, put $k=r-mn$. Then
$$d-1\le k,\qquad m\le 2dk,\qquad n\le 2dk.$$
For each fixed $K\ge0$, the full language with $r-mn\le K$ is decidable, even with unbounded register caps, and admits a constant height bound depending on $K$ and the ring. The latter conclusion is nonuniform in $K$. The statements below do not decide the unrestricted language.

## The space of output Hessians

All lower-bound arguments take place over $\mathbb Q$. A correct integer program gives the same formal polynomial identities there, by polynomial identity on the integer grid. For a polynomial $u$, denote its degree-zero, degree-one and degree-two homogeneous parts by $u_0,u_1,u_2$. At a paid gate with operands $u,v$, the quadratic part is
$$(uv)_2=u_0v_2+v_0u_2+u_1v_1.$$
Consequently every quadratic output belongs to the span $W$ of at most $r$ quadratics, one product of two linear forms per paid gate. This follows by induction through the actual program and holds for mixed operands, higher-degree intermediates, cancellations and arbitrary register reuse. The induction gives a necessary identity without changing the program or asserting a converse.

For $C\in\mathbb Q^{m\times n}$ write
$$Y_C=\sum_{a,b} C_{ab}(AB)_{ab}.$$
These forms comprise an $mn$-dimensional subspace $Y\subseteq W$, since the coefficient of $A_{a1}B_{1b}$ is $C_{ab}$. Grouping variables by the inner index shows that the Hessian of $Y_C$ has $d$ diagonal blocks of the form
$$\begin{pmatrix}0&C\\C^\mathsf{T}&0\end{pmatrix}.$$
Thus its rank is $2d\,\operatorname{rank}C$. A product of two linear forms has Hessian rank at most two.

Write $j=\dim W-mn$. Choose products $E_1,\ldots,E_j$ from the gate list whose cosets form a basis of $W/Y$. Extend them to a basis of $W$ using $mn$ more gate products $P_i$. Subtract from each $P_i$ its unique representative in $\operatorname{span}\{E_t\}$ modulo $Y$. This gives a basis of $Y$ of the form
$$Y_{C_i}=P_i-\sum_{t=1}^j a_{it}E_t.$$
In particular the $C_i$ form a basis of the full coefficient-matrix space. Each $Y_{C_i}$ has Hessian rank at most $2(j+1)$, giving $d-1\le j\le k$.

## Rigidity at equality

Suppose $d\ge2$ and $k=d-1$. Then $j=d-1$, every $C_i$ has rank one, and each Hessian on the right of the basis identity must contribute its full rank two. Indeed, the rank on the left is at least $2d$, the sum of the $d$ individual rank bounds. In particular all $a_{it}$ are nonzero. The image of the sum is contained in the sum of the images, and their dimensions force equality. Hence every $\operatorname{im}H(E_t)$ lies in $\operatorname{im}H(Y_{C_i})$ for every $i$.

The images of the $E_t$ have a nonzero projection on the $A$ coordinates and also on the $B$ coordinates, possibly witnessed by different $t$. For example, if the $A$ projection were zero for every $t$, Hessian symmetry and homogeneity would make all the $E_t$ polynomials in $B$ alone. In $P_i=Y_{C_i}+\sum_t a_{it}E_t$ the pure $A$ quadratic part would then vanish. Writing $P_i$ as a product of two linear forms shows one factor has zero $A$ part, since the polynomial ring is a domain. Its mixed coefficient matrix would have rank at most one. But the mixed coefficient matrix of $Y_{C_i}$ has rank $d\operatorname{rank}C_i=d\ge2$. Interchanging $A,B$ gives the other projection.

Factor $C_i=u_i v_i^\mathsf{T}$. The $A$ projection of $\operatorname{im}H(Y_{C_i})$ consists of $d$ slots, each in the line spanned by $u_i$. Its $B$ projection consists of $d$ slots in the line spanned by $v_i$. A common vector having a nonzero $A$ projection therefore fixes the line of every $u_i$ by any one nonzero slot. A common vector having a nonzero $B$ projection fixes the line of every $v_i$. All $C_i$ are now scalar multiples of one matrix. Since they form a basis, $mn=1$.

For a dot product, the same Hessian bound requires $d$ paid products. Two registers suffice by summing the coordinate products, using only zero and unit affine coefficients. With one register, a degree-two register polynomial always has a quadratic part which is a scalar times one product of two linear forms. To check the invariant, adding an affine raw value preserves the quadratic part of a degree-two register, while adding a register to itself only scales it. An addition to an intermediate of higher degree either retains that degree or cancels the register entirely. In a nonzero multiplication of degree two the factors have degrees $1,1$ or $0,2$ in either order. These cases prove the invariant inductively. A length-$d$ dot product has Hessian rank $2d>2$. A zero-register program cannot emit an output. This proves the exact boundary.

For $d=1$ the $mn$ independent output monomials require $r\ge mn$, and one register attains that count. For $m=1$ or $n=1$ the matrix-vector lower bound of Winograd gives $r\ge mdn$, also allowing commutative arithmetic. Each row or column dot product can be accumulated in two registers for $d\ge2$. Specialization to a single dot product enforces $s\ge2$. Thus the height-one assertion holds everywhere on these three families. [Winograd, *The Algebraic Complexity of Functions*, Corollary 2](https://www.mathunion.org/fileadmin/ICM/Proceedings/ICM1970.3/ICM1970.3.ocr.pdf#page=292)

## A larger region with a computable height bound

For every feasible tuple, let $p=\min(m,n)$. Then
$$r\ \ge\ mn+(d-1)p.$$
In particular the constant height bound one works for **every feasible tuple** with $d\ge2$ and $r<mn+2(d-1)$. The full feasibility test in this region is to reject when both outer dimensions exceed one and otherwise use the matrix-vector test above.

Here is a direct proof for arbitrary gate products. Form the symbolic $m\times n$ matrix $C(\lambda)=\sum_i\lambda_i C_i$. At least one of its $p$ by $p$ minors is a nonzero polynomial, because the $C_i$ span every matrix. That determinant is homogeneous of degree $p$. Pick a monomial with nonzero coefficient and retain only the variables appearing in it, at most $p$ variables. Setting all other variables to zero preserves the coefficient of the chosen monomial. Over the infinite field $\mathbb Q$, some assignment to the retained variables makes the determinant nonzero. The resulting matrix $C$ has rank $p$ and is a linear combination of at most $p$ of the $C_i$.

The corresponding $Y_C$ is a combination of at most $p$ of the $P_i$ and the $j$ surplus products $E_t$. Its Hessian has rank $2dp$, and each product contributes rank at most two. Hence $dp\le p+j$, proving the inequality. This is a lower bound for the original mixed straight-line programs; no assumption that their gates separate the two matrices enters the argument.

## Bounding the outer dimensions at fixed excess

Each of the $2j$ linear factors in the $E_t$ has an $A$ part with an $m\times d$ coefficient matrix. All their columns together span a space of dimension at most $2jd$. If $m>2jd$, choose a nonzero $u\in\mathbb Q^m$ orthogonal to every such column. Substitute $A=u x^\mathsf{T}$ with new variables $x\in\mathbb Q^d$, leaving $B$ free. All the $E_t$ become polynomials in $B$ alone.

Under this substitution $Y_{C_i}=x^\mathsf{T}B(C_i^\mathsf{T}u)$. It has mixed coefficient rank $d$ whenever $C_i^\mathsf{T}u\ne0$, because $B\mapsto B(C_i^\mathsf{T}u)$ maps onto $\mathbb Q^d$. At least one $i$ has this property since the $C_i$ span every coefficient matrix and $u\ne0$. On the other hand, the specialized $P_i$ has zero pure $x$ quadratic part. One of its factors thus has zero $x$ part and its mixed rank is at most one. Subtracting the $B$-only terms leaves this mixed rank unchanged, contradicting $d\ge2$. Hence $m\le2jd$. Transposition gives $n\le2jd$, proving the bounds.

For fixed $K$, these inequalities leave only finitely many shapes with $d\ge2$ and excess at most $K$. There are also only finitely many potentially feasible product caps per such shape. For each shape and such cap with any feasible width, choose one program at its least feasible width. It serves all larger width caps at the same product cap. Taking the maximum of the finitely many chosen primitive trace heights and one gives a constant for this slice. Primitive integer traces exist over both domains: inductively represent each old register as a scalar multiple of its replacement, factor each substituted affine row into a scale times a primitive integral row, and multiply the scales when two operands are multiplied. A required output can be restored at its cut by a reversible coordinate change. Its private coefficient one makes the integral decoding row primitive, so it extends to a unimodular matrix. Over the rationals a nonzero decoding row extends to an invertible matrix. In-place elementary operations implement these changes without extra registers. Zero rows can be kept zero. For $d=1$ the explicit test and height-one construction already apply. A finite lookup table therefore decides each fixed-excess slice. This proof supplies neither the finite table nor a uniform method of computing these constants from $K$.

**Consequence for a halting reduction.** A many-one reduction to feasibility cannot have its entire image in a bounded-excess slice, because that slice is decidable. More strongly, the excess on its feasible images with $d\ge2$ must be unbounded: if all such yes-images had excess at most $K$, test $d=1$ directly, reject larger excess for $d\ge2$, and use the fixed-$K$ table otherwise. This leaves reductions with unbounded excess and the full tuple-dependent height question unresolved.

The same nonuniform decidability holds with the more permissive promise $r\le mn+d-1+H$ for any fixed nonnegative $H$. Thin shapes are decided explicitly. In the remaining shapes $p\ge2$, so the determinant bound forces $2(d-1)\le r-mn\le d-1+H$, and therefore $d-1\le H$ and $r-mn\le2H$. The fixed-excess proof then applies. In particular, for a many-one halting reduction to the full problem, the quantity $r-(mn+d-1)$ must be unbounded on its feasible images with all three dimensions at least two. If these images obeyed a fixed bound, one could decide the source language by testing all thin images directly, rejecting genuine matrix images outside the bound, and using the fixed-bound table on the rest.

The accompanying Lean theorem verifies the common-direction factorization at the end of the equality argument. The circuit, Hessian, dimension and computability results have written proofs above.

## Common directions in Lean

```lean
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace MatrixProductBoundary

theorem common_directions {K I A B J : Type*} [Field K]
    (f : I → A → K) (g : I → B → K) (x : J → A → K) (y : J → B → K)
    (p q : I → J → K)
    (hx : ∀ i j a, x j a = p i j * f i a)
    (hy : ∀ i j b, y j b = q i j * g i b)
    (nx : ∃ j a, x j a ≠ 0) (ny : ∃ j b, y j b ≠ 0) :
    ∃ (M : A → B → K) (c : I → K), ∀ i a b, f i a * g i b = c i * M a b := by
  obtain ⟨j, a₀, hx₀⟩ := nx
  obtain ⟨k, b₀, hy₀⟩ := ny
  have hp (i : I) : p i j ≠ 0 := by
    intro h
    exact hx₀ (by simp [hx i j a₀, h])
  have hq (i : I) : q i k ≠ 0 := by
    intro h
    exact hy₀ (by simp [hy i k b₀, h])
  refine ⟨fun a b => x j a * y k b, fun i => (p i j * q i k)⁻¹, ?_⟩
  intro i a b
  change f i a * g i b = (p i j * q i k)⁻¹ * (x j a * y k b)
  rw [hx i j a, hy i k b]
  field_simp [hp i, hq i] <;> ring

end MatrixProductBoundary
```
