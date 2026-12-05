# A three-term coefficient equation in seven-product matrix multiplication

For the ordinary tuple $(m,d,n,r,s)=(2,2,2,7,10)$ there is a fixed passing product-and-output event pattern whose full correctness locus is not definable by a conjunction of monomial and binomial equations in its original affine coefficients. The pattern has an integer solution, and a polynomially restricted family inside it has solutions over the reals and every ring of $p$-adic integers but no rational solution. This distinguishes three assertions about an ordinary tuple, one pattern, and a coefficient restriction on that pattern.

## The pattern and the two parameters

Use parameters $u,v$ and the matrices
\[
U=\begin{pmatrix}1&1\\u&v\end{pmatrix},\qquad
V=\begin{pmatrix}v&-1\\-u&1\end{pmatrix}.
\]
Their product is $(v-u)I$. Apply Strassen's seven products to $A'=AU$ and $B'=VB$. The outputs are $(v-u)AB$, so correctness for all inputs is equivalent to $v-u=1$. For necessity take $A=B=I$. The seven-product formulas are Strassen's. [Strassen, *Gaussian Elimination is not Optimal*](https://doi.org/10.1007/BF02165411)

It matters how the parameters enter the native affine coefficients. Write the rows of $A$ as $(a,b),(c,d)$ and the rows of $B$ as $(e,f),(g,h)$. Reserve four registers for the first column of $A'$ and the first row of $B'$, four for output accumulators and two for the product operands. The four stored quantities are
\[
P=a+ub,\quad Q=c+ud,\quad K=ve-g,\quad L=vf-h .
\]
Use the following operand pairs in order. Every row explicitly uses only raw entries and previously stored registers.
\[
\begin{array}{c|ll}
i&\text{left operand}&\text{right operand}\\ \hline
1&a+ub+c+vd&ve-g-uf+h\\
2&Q+c+vd&K\\
3&P&L+uf-h\\
4&c+vd&-ue+g-K\\
5&P+a+vb&-uf+h\\
6&Q-P&K+L\\
7&a+vb-c-vd&-ue+g-uf+h
\end{array}
\]
The first affine block initializes the four stored values and the four zero accumulators while forming the first operands directly from raw inputs. Multiply the two scratch registers into the first. Each subsequent affine block adds the previous product into the appropriate accumulators with the signs below and forms the next operands. After the seventh product, finish the accumulators and copy them to the outputs. If $M_i$ denotes product $i$, the four accumulator sums in row order are
\[
M_1+M_4-M_5+M_7,\qquad M_3+M_5,\qquad M_2+M_4,\qquad M_1-M_2+M_3+M_6 .
\]
Thus every coefficient of every affine block in this restriction is $0,\pm1,\pm u$ or $\pm v$. No additional product or register is required. For execution by elementary instructions, update the accumulators before reusing the product scratch register. Build each operand by additions, subtractions and constant scalings. Over $\mathbb Z$, adding an integer multiple needs only repeated addition. Over $\mathbb Q$, a fractional multiple of a raw input can be incorporated by rescaling the accumulating register before and after the addition.

## Why the whole pattern has no binomial description in the native coordinates

If its correctness equations had an equivalent binomial presentation in those coordinates, the substitution just displayed would yield a system of binomials, monomials and zero equations defining $v-u=1$. Substituting a signed variable, zero or a constant into a monomial cannot create a sum. But every binomial holding at $(1,2)$ and $(3,4)$ also holds at $(9,8)$. In fact any scalar monomial $M$ satisfies
\[
 M(9,8)M(1,2)=M(3,4)^2.
\]
For two equal monomial evaluations at the first two points, cancel their common nonzero first evaluation to get equality at the third. If this evaluation is zero its scalar coefficient is zero, since both coordinates are nonzero, and the same holds on the other side. Both test points satisfy $v-u=1$ and the third satisfies $v-u=-1$. All three points are integral, so the same argument excludes a binomial description even if equality of zero sets is required only on integer coefficients.

## An affine cubic with local witnesses at the same budgets

Restrict the two parameters further by $u=3x^3+3$ and $v=-5z^3$. Correctness now means
\[
 3x^3+4+5z^3=0 .
\]
A rational solution would give the projective point $[x:1:z]$ on Selmer's cubic $3X^3+4Y^3+5Z^3=0$. Selmer proved it has no rational point. [Selmer, *The Diophantine equation* $ax^3+by^3+cz^3=0$](https://doi.org/10.1007/BF02395746)

The affine equation itself has solutions in every $\mathbb Z_p$. For $p=2$, fix $z=1$ and lift $x=1$ modulo $2$. For $p=5,7$, fix $z=0$ and lift $x=3,1$, respectively. Each is a simple root in the indicated variable. At $3$ set $x=0$ and $z=1+3t$. After division by $9$ the equation becomes $1+5t+15t^2+15t^3=0$, with simple root $t=1$ modulo $3$. At every $p\ge11$ the smooth projective cubic has at least $p+1-2\sqrt p>3$ points by the Hasse–Weil bound. At most three points have $Y=0$. An affine point therefore exists and is smooth, so it lifts over $\mathbb Z_p$. For the real solution take $z=0$ and the real cube root of $-4/3$ for $x$. [Hasse bound for a smooth plane cubic](https://helper.ipam.ucla.edu/publications/ccgtut/ccgtut_11787.pdf#page=86)

The unrestricted pattern already has the integer witness $(u,v)=(1,2)$. The cubic restriction ties coefficients by additional equations. Neither the dimensions nor the budgets impose those ties. Moreover the line $v-u=1$ itself admits the polynomial reconstruction $v=u+1$. The native-coordinate obstruction therefore leaves open binomialization by polynomial change of variables and the existence of some passing binomial presentation for each locally passing tuple. No tuple with a local-to-global failure follows from this construction.

Lean checks the seven output products over every commutative ring and the impossibility of defining the line by any indexed conjunction of rational binomials. The register allocation, pullback to the full pattern and arithmetic argument are proved above.

```lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp

namespace MatrixTrinomialSlice

def outputs {R : Type*} [CommRing R] (u v a b c d e f g h : R) : List R :=
  let p := a + u*b
  let q := c + u*d
  let k := v*e - g
  let l := v*f - h
  let m1 := (a + u*b + c + v*d) * (v*e - g - u*f + h)
  let m2 := (q + c + v*d) * k
  let m3 := p * (l + u*f - h)
  let m4 := (c + v*d) * (-(u*e) + g - k)
  let m5 := (p + a + v*b) * (-(u*f) + h)
  let m6 := (q - p) * (k + l)
  let m7 := (a + v*b - c - v*d) * (-(u*e) + g - u*f + h)
  [m1 + m4 - m5 + m7, m3 + m5, m2 + m4, m1 - m2 + m3 + m6]

theorem seven_products {R : Type*} [CommRing R] (u v a b c d e f g h : R) :
    outputs u v a b c d e f g h =
      [(v-u)*(a*e+b*g), (v-u)*(a*f+b*h),
       (v-u)*(c*e+d*g), (v-u)*(c*f+d*h)] := by
  simp only [outputs, List.cons.injEq, and_true]
  repeat' apply And.intro
  all_goals ring

private theorem mono_relation (a : ℚ) (i j : ℕ) :
    (a * 9^i * 8^j) * (a * 1^i * 2^j) = (a * 3^i * 4^j)^2 := by
  have h9 : (9:ℚ)^i = (3^i)^2 := by rw [← pow_mul, Nat.mul_comm i 2, pow_mul]; norm_num
  have h8 : (8:ℚ)^j * 2^j = (4^j)^2 := by
    rw [← mul_pow, ← pow_mul, Nat.mul_comm j 2, pow_mul]; norm_num
  simp only [one_pow, mul_one]
  rw [h9]
  calc
    _ = a^2 * (3^i)^2 * ((8:ℚ)^j * 2^j) := by ring
    _ = _ := by rw [h8]; ring

theorem affine_line_not_binomial (ι : Type*) (a b : ι → ℚ)
    (i j k l : ι → ℕ) :
    ¬ (∀ x y : ℚ, y - x = 1 ↔
      ∀ t, a t * x ^ i t * y ^ j t = b t * x ^ k t * y ^ l t) := by
  intro h
  have A := (h 1 2).mp (by norm_num)
  have B := (h 3 4).mp (by norm_num)
  have bad : (8:ℚ) - 9 = 1 := (h 9 8).mpr (by
    intro t
    by_cases ha : a t = 0
    · have hb : b t = 0 := by simpa [ha] using (A t).symm
      simp [ha, hb]
    · apply mul_right_cancel₀ (show a t * 1 ^ i t * 2 ^ j t ≠ 0 by simp [ha])
      calc
        _ = (a t * 3 ^ i t * 4 ^ j t)^2 := mono_relation _ _ _
        _ = (b t * 3 ^ k t * 4 ^ l t)^2 := by rw [B t]
        _ = _ := by rw [A t]; exact (mono_relation _ _ _).symm)
  norm_num at bad

end MatrixTrinomialSlice
```
