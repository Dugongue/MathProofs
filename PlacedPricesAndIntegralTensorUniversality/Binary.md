# Every concise binary trilinear form supports integer arithmetic

**Binary theorem.** Let $T$ be an integral trilinear form with all three rational mode ranks two. Prescribing individual entries of an integral restriction is computably enumerable complete. In fact a fixed list of tests realizes any fixed enumerable relation on natural numbers, with just three designated scalar prescriptions per input. The proof works for arbitrary integral lattices in the rational normal form, including a nonsplit matrix pencil.

Use the [frame argument](Foundation.md) to divide out radicals and pin constants. We first reduce to the same equation in all rational types, then handle two separate issues. A rational basis need not be an integral basis. Even after restricting the registers to integers, adding their reciprocals can leave the set of reciprocals of integers.

## A normal form over the ground field

The two-dimensional pencil of matrices has an invertible member over $\mathbb Q$. Otherwise its generators have rank one, and their sum has rank two unless they have a common row or column direction, contradicting conciseness on one side. Identify an invertible member with the identity. Subtract half the trace times the identity from a second generator to get a nonscalar traceless matrix $B$ with $B^2=\delta I$. Take a cyclic basis $v,Bv$, possible since a map preserving every line is scalar. The action of the pencil on the third slot is multiplication in $\mathbb Q[t]/(t^2-\delta)$.

For $\delta\ne0$ identify the dual slot by the constant coefficient of a product, a nondegenerate pairing with diagonal $1,\delta$. The tensor is the constant coefficient of a triple product. For $\delta=0$ take the coefficient of $t$ instead, also nondegenerate, and interchange the two coordinates in all three slots. In both cases we get
$$
T((a,x),(b,y),(c,z))=\alpha abc+\beta(ayz+bxz+cxy),\qquad \beta\ne0.
$$
A further common scalar change of basis within each slot arranges that each coordinate lattice contains $\mathbb Z^2$ and is contained in $H^{-1}\mathbb Z^2$ for a common integer $H\ge1$. Indeed divide the coordinates by a common multiple of the indices needed to place the standard basis in each lattice, adjusting the displayed coefficients. The new $\alpha,\beta$ are integers by evaluation on standard vectors. This step never replaces the actual lattice by a larger domain of moves.

## The register equations

Pin the first coordinate of a variable to 1 by testing it against $(0,1),(0,1)$ with value $\beta$. Write $x$ for its remaining coordinate. Testing two registers against $(0,1)$ reads $\beta(x+y)$. Hence arbitrary fixed shifts and negations are available, and equal copies in any slots can be made by two negations, using a third slot if necessary. Repeated registers in an expression always mean fresh tied copies. Three registers give
$$
\alpha+\beta B(x,y,z),\qquad B(x,y,z)=xy+yz+zx.
$$
Thus any test below of $B$ against an integer is one prescribed entry. There is no addition of observed entries.

* Doubling $x=2y$ is equivalent to $B(x,x,-y)=0$ and $B(x+2,x+2,-y-1)=0$. The residuals are $x(x-2y)$ and $(x+2)(x-2y)$.
* To obtain $x^2$, impose $B(2x+1,1-2x,z)=1$. This says $z=2x^2$. Undo the doubling.
* To force $x$ to be an integer, iterate squaring $l$ times with $2^l>H$. A reduced denominator $b>1$ would give denominator $b^{2^l}>H$. Conversely integer values lift throughout. Require this test on the intended integral registers. Oddness is the relation $x=2y+1$ with integral $y$. Similarly $x\equiv1\pmod4$ uses two doublings and a shift.

In particular the lattice does not supply unintended fractional answers.

## Arithmetic over odd denominators

Let $R=\mathbb Z_{(2)}$ be the subring of rationals with odd reduced denominator. We explain the computability input explicitly. By [Bhargava and Burungale, Theorem A](https://arxiv.org/pdf/2611.16130#page=2) integers are Diophantine in the rationals. By the Davis–Putnam–Robinson–Matiyasevich theorem every enumerable relation on natural inputs consequently has an existential polynomial definition over $\mathbb Q$ on those inputs.

One cannot simply require all of its witnesses to lie in $R$. Use [Poonen, Lemma 7.1](https://arxiv.org/pdf/0712.1782#page=7) over $\mathbb Q$ in dimension one. Fix a projective variety and a morphism to the projective line whose image on rational points is exactly the affine rational line. Use fixed bihomogeneous equations for its graph in a product of projective spaces. Replace each rational witness by a pair $(x:y)$ and a graph witness. Homogenize the original equations with respect to each pair, clearing denominators in coefficients. For each projective block $u$ include a Bézout equation $\sum_i v_i u_i=1$. Every rational projective point has primitive integral representatives, so such witnesses exist over $R$. Conversely over $R$ the equations yield rational projective points and the graph condition guarantees $y\ne0$. Input naturals can be left affine. This gives a fixed system over $R$ for each fixed enumerable relation. Convert to addition and multiplication gates with constants 0 and 1, using subtraction via addition.

## Realizing that ring by weighted averages

Use a reciprocal $q=1/n$ for an odd integer register $n$. These are interpreted values, not additional sorts. Equality is equality of denominators and $q^2$ is available by the square register. The relation
$$
\frac{1/a+1/b}{2}=1/c
$$
on odd registers is exactly $B(2a,2b,-c)=0$. Write $\operatorname{avg}(q,r)$ for an auxiliary reciprocal constrained by this equation. Its existence is required. We prove below that all needed averages exist simultaneously in the forward construction.

Take a shared base $q_0$ and represent a ring value $x_i$ by
$$
x_i=(q_i/q_0-1)/8.
$$
This expression always defines a rational number, but need not belong to $R$ on arbitrary assignments. To enforce membership require the denominator of **every principal register** $q_i$ and $q_0$ to be 1 modulo 8, using three doublings and a shift. The quotient is now 1 modulo 8 in $R$.

Zero is $q_i=q_0$. One is $q_i=9q_0$. To triple a reciprocal $1/m$ into $1/n$, impose $B(m,2m,-2n)=0$, which says $1/m+1/(2m)=1/(2n)$, hence $m=3n$. Use it twice with an odd intermediate denominator, without the principal-register congruence on this intermediate.

Encode addition by
$$
\operatorname{avg}(q_i,q_j)=\operatorname{avg}(q_k,q_0).
$$
For each required pair introduce $q_{ij}$ by that same equation, with output $q_{ij}$ constrained like a principal register. Then
$$
2(q_i-q_0)(q_j-q_0)=q_{ij}^2-q_i^2-q_j^2+q_0^2.
$$
Consequently $x_ix_j=x_k$ is the equality of the following two sums, with $q_1$ the register for the constant one:
$$
q_{ij}^2+q_k^2+q_1^2+q_0^2
=
q_{k1}^2+q_i^2+q_j^2+q_0^2 .
$$
Use balanced averages of four on each side. The correspondence follows by cancellation and $q_1-q_0=8q_0$. This proves soundness.

For completeness fix a solution over $R$. Write $u_i=1+8x_i$, include $u_0=1$, and use $u_{ij}=u_i+u_j-1$. All are 1 modulo 8 in $R$. The pair averages of these values used in addition are 1 modulo 4. The squared values are 1 modulo 8 and their intermediate pair and four-term averages are 1 modulo 4 and 2 respectively. Thus all these numbers have odd nonzero numerator and denominator when reduced. Choose an odd integer $D\equiv1\bmod8$ divisible by all these finitely many numerators and by 9. Such a multiple exists by invertibility modulo 8. Set $q_i=u_i/D$. Every required linear average is a reciprocal of an odd integer after division by $D$, and every required quadratic average after division by $D^2$. Principal denominators are 1 modulo 8. The tripling intermediate is $3/D$. This is the simultaneous lifting argument. It does not assume reciprocal integers are closed under averaging.

## A fixed template for numerical parameters

For a natural input $k$ set $n=1+8k$ and $N=n^2$. Write $s$ for the denominator of $q_0$ and $t$ for the denominator of the input reciprocal. Create $a=s+N$, $b=-s+N$ and $2c=t^2-N$ by the linear shift tests. Exactly three sums are prescribed as $N$ or $-N$, up to the fixed weight $\beta$. The integer $c$ exists because $t,N$ are odd. Now
$$
B(a,b,c)=N(N+2c)-s^2=Nt^2-s^2.
$$
Set this to zero. Since $s,t,n$ are 1 modulo 8, $s=nt$ is the only possible sign. Hence $q_i/q_0=n$ and the represented input is exactly $k$. The lifting proof above already supplies these denominators. Other values in the observation pattern are fixed. Multivariate inputs repeat this construction, sharing the base.

All placements of inputs to tests can be effected by copying. Conversely enumerating integer coordinates semidecides realization. This proves the binary theorem. It also gives the matching level of the arithmetical hierarchy for each fixed alternating prefix ending existentially if moves choose natural parameters with the stated three-cell convention. Such a convention is an explicit restriction on the game.

## Strengthening the family to have local solutions everywhere

In the fixed ring system over $R$ **before** conversion to gates, multiply each equation residual by the common factor $z^2-17$, using a fresh unknown $z$. Include the graph and normalization equations among the masked residuals. There is no rational root, so this changes no $R$ answers. It permits a solution over $\mathbb Z_2$ for every input because 17 is a square there (an odd unit congruent to 1 modulo 8). Assign arbitrary integral values to the other free witnesses and evaluate the gate circuit. This local construction needs no graph lifting over local fields.

In the 2-adic integers take $q_0=1$ and $q_i=1+8x_i$ for these gate values. All principal denominators are units congruent to 1 modulo 8. Pair and four-term averages needed above are units by exactly the same congruences. The tripling intermediates are units as well. Take their inverses for the denominator registers. The parameter registers have $s=1$, $t=1/n$. All required halves of even quantities, including $(t^2-N)/2$, exist in $\mathbb Z_2$. The integrality tests use only iterated squares and exact doublings.

In every $\mathbb Z_p$ with $p$ odd, and also over $\mathbb Q$ and $\mathbb R$, there is an even simpler formal assignment. Set **all reciprocal denominator registers to zero**, including base, squares, averages, tripling intermediates and parameters. In these rings a register constrained by $x=8y+1$ or $x=2y+1$ may equal zero. All homogeneous cleared average and tripling equations hold. For the marked input set $a=b=N$, $c=-N/2$, so $B(a,b,c)=0$. The shift, doubling and square auxiliaries take the values specified by their defining arithmetic identities. There is no inverse constraint on the denominators in the raw tensor equations. This explains why the zero assignment works locally away from 2 but is unavailable over the integers.

The forward normal-form coordinates have fixed integral lifts in the original lattices on the standard basis, hence all of these local choices lift by linearity, taking identity frames. Taking one solution in each $\mathbb Z_p$ gives compatible solutions modulo all positive integers by the Chinese remainder theorem. This proves completeness even on the indicated locally soluble family.

## Formalized identities

The following Lean lemma verifies only the algebra behind doubling, squaring and the parameter equation.

```lean
import Mathlib.Tactic.Ring
import Mathlib.Data.Rat.Lemmas
theorem binaryGates (x y z n s t : ℚ) :
    (x*x + x*(-y) + x*(-y) = 0 ∧
     (x+2)*(x+2) + (x+2)*(-(y+1)) + (x+2)*(-(y+1)) = 0 ↔ x = 2*y) ∧
    ((2*x+1)*(1-2*x) + (2*x+1)*z + (1-2*x)*z = 1 ↔ z = 2*x*x) ∧
    ((s+n)*(-s+n) + (s+n)*t + (-s+n)*t = n*(n+2*t)-s*s) := by
  constructor
  · constructor
    · rintro ⟨h,k⟩
      apply sub_eq_zero.mp
      calc
        x - 2*y = ((x+2)*(x+2) + (x+2)*(-(y+1)) + (x+2)*(-(y+1)) -
          (x*x + x*(-y) + x*(-y))) / 2 := by ring
        _ = 0 := by rw [h, k]; ring
    · rintro rfl
      constructor <;> ring
  · constructor
    · constructor
      · intro h
        calc
          z = ((2*x+1)*(1-2*x) + (2*x+1)*z + (1-2*x)*z - 1) / 2 + 2*x*x := by ring
          _ = _ := by rw [h]; ring
      · rintro rfl
        ring
    · ring
```
