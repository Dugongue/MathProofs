# Four extra unknowns suffice over every imaginary quadratic order

**Theorem.** A finite system of integer polynomial equations and nonvanishing conditions in $r\ge1$ integer unknowns reduces to one integer polynomial equation in $r+4$ unknowns over any imaginary quadratic order. The output polynomial is the same for all the orders. Its solutions project exactly onto the original integer solutions. Each original solution lifts using ordinary integer witnesses.

By [Sun and Xie, Theorem 1.1, formula (1.2)](https://hexagonmath.org/pdf/2612.00568v1), **nine unknowns suffice** to represent every computably enumerable subset of the naturals uniformly over these orders, including the Gaussian and Eisenstein integers. The count uses their recent five-integer theorem as an external input. Independently, Sun's ten-variable representation with a nonvanishing condition as in [Ding and Li, equation (3)](https://arxiv.org/html/2606.12776v1#S2) gives undecidability with fourteen unknowns.

This written proof adapts the rationality and nonvanishing constructions of [Matiyasevich and Sun](https://doi.org/10.1016/j.jnt.2026.05.009) and [Ding and Li](https://arxiv.org/abs/2606.12776), also formalized by [Google DeepMind in Formal Papers](https://github.com/google-deepmind/formal-papers-2026/tree/41c3a8d0187d967746747c0cb5b239bd5424ce8d/arxiv/2606.12776). The savings come from using one Pell solution to test two real coordinates, then using the same quotient to force nonvanishing. Only the auxiliary congruence at the end was checked in Lean here. No priority claim is made.

## Compressing the tuple to two tests

Work inside the full ring of integers of $K=\mathbb Q(\sqrt{-D})$, with $D>0$ squarefree. Every nonzero algebraic integer there has absolute value at least one, and twice its imaginary part divided by $\sqrt D$ is an integer. The real algebraic integers of $K$ are precisely $\mathbb Z$.

For a tuple $z$ of algebraic integers put

$$
q=8\prod_{j=1}^r(3z_j+1),\qquad
U=q^r,\qquad W=q^{r+1}+\sum_{j=1}^r z_j q^{r-j}.
$$

Then $U,W$ are both integers exactly when every $z_j$ is an integer. Indeed $|q|\ge8$ and $|z_j|\le |q|/16$ because $|3z_j+1|\ge2|z_j|$ for nonzero entries. If $U,W$ are real then $W/U=q+\sum z_j/q^j$ is real. The sum has magnitude at most $1/14$, whereas a nonzero imaginary part of $q$ has magnitude at least $1/2$. Hence $q$ is real. Proceed through the digits in order, subtracting preceding real terms and multiplying by $q^j$. The tail after $z_j$ again has magnitude at most $1/14$, so each digit is real.

Write $H$ for the product of all expressions required to be nonzero, taking the empty product to be one. Add exactly four unknowns $V,X,M,L$. The other letters below abbreviate polynomials.

$$
A=32 H (3U+1)^2(3W+1)^2,\quad Y=AV,\quad
T=2XY(U+YW-XM),\quad Q(M)=(2M+1)(3M+1).
$$

Retain the original equations and impose

$$
X^2-3Y^2=1,\qquad (Q(M)-YL)^2=Y^2(1+3T^2).
$$

Repeatedly combining two zero tests $f,g$ as $f^3+2g^3=0$ gives one equation because the irreducible cubic $t^3+2$ has no root in a quadratic field.

## Every solution has the required integer coordinates

First, all algebraic integers $x,y$ of $K$ solving $x^2-3y^2=1$ belong to $\mathbb Z$. Indeed $\lambda=x+\sqrt3 y$ has inverse $x-\sqrt3 y$. The complex number

$$
\lambda/\overline{\lambda}=|x|^2-3|y|^2+\sqrt3 (y\bar x-x\bar y)
$$

has modulus one. Its imaginary part is a multiple of $\sqrt{3D}$ by an integer, since $y\bar x$ is integral. Thus $\lambda$ is real or purely imaginary. In the latter case so is its inverse, hence both $x,y$ are purely imaginary. Purely imaginary integers of $K$ lie in $\sqrt{-D}\,\mathbb Z$ by the quadratic integer basis. This forces $D=1$ and then the impossible congruence $-a^2\equiv1\bmod 3$ with $x=ia$. In the real case the assertion follows by adding and subtracting $\lambda$ and its inverse.

The polynomial $Q$ has no integral root, so $Y\ne0$, whence $H,V\ne0$. The first Pell equation gives $X,Y\in\mathbb Z$ with $X\ne0$. The element $(Q(M)-YL)/Y$ is integral in the full ring since its square is integral. Applying the same Pell argument to it and $T$ gives $T\in\mathbb Z$.

Write $b,c$ for twice the imaginary parts of $U,W$ divided by $\sqrt D$. The reality of $T$ implies $X\mid b+Yc$. Since $3Y^2\equiv-1\bmod X$, we have $X\mid 3b^2+c^2$. But

$$
3b^2+c^2\le16\max(|U|^2,|W|^2)<|A|\le|Y|<|X|.
$$

Here the strict bound follows from $|H|\ge1$ and $|3u+1|\ge\max(1,2|u|)$ for integral $u$. Thus $b=c=0$, proving integrality of the entire tuple.

## Lifting every integer solution

Given an original integer solution with $H\ne0$, choose a positive even power of $2+\sqrt3$ equal to $X+Y\sqrt3$ and congruent to one modulo $|A|$ in $\mathbb Z[\sqrt3]$. This exists by finiteness of the unit group modulo $|A|$. Then $V=Y/A$ is integral, $X$ is odd, $Y$ is positive even, and $\gcd(X,Y)=1$.

Set $a=X^2+3Y^2$, $b=2XY$. For $k\ge1$ expand

$$
(a+b\sqrt3)^k=p_k+b r_k\sqrt3 .
$$

The binomial expansion gives $r_k\equiv k a^{k-1}\bmod b^2$. Since $a=1+6Y^2=2X^2-1$ this yields

$$
r_k\equiv k\pmod Y,\qquad r_k\equiv(-1)^{k-1}k\pmod X .
$$

Choose an integer $m$ such that $Y\mid Q(m)$. Solve $3m+1\equiv0$ on the two-primary part and $2m+1\equiv0$ on the odd part. Write $B=U+YW$. Require $k\equiv B-Xm\bmod Y$. This fixes the parity of $k$, hence a sign $\sigma=(-1)^{k-1}$. Also require $k\equiv\sigma B\bmod X$. The Chinese remainder theorem gives a positive such $k$.

Now $M=(B-r_k)/X$ is an integer congruent to $m$ modulo $Y$, so $L=Q(M)/Y-p_k$ is integral. Then $T=b r_k$, and $p_k^2-3T^2=1$ by the norm. This proves the lift, which works in every order.

Apply the construction to the five-integer representation of any computably enumerable set, leaving its input parameter free. Taking a complete set proves hardness, while enumeration of tuples in any fixed order gives the matching upper bound. The same polynomial works over every unital subring of an imaginary quadratic integer ring.

## Checked congruence

The recurrence follows from multiplying by $a+b\sqrt3$. This auxiliary proof uses only the axiom of propositional extensionality in its Lean dependency report.

~~~lean
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

theorem pell_pair_reduction (a b : ℤ) (p r : ℕ → ℤ)
    (hp : p 0 = 1) (hr : r 0 = 0)
    (hP : ∀ k, p (k+1) = a * p k + 3 * b^2 * r k)
    (hR : ∀ k, r (k+1) = p k + a * r k)
    (k : ℕ) :
    b^2 ∣ p k - a^k ∧ b^2 ∣ r (k+1) - (k+1 : ℤ) * a^k := by
  induction k with
  | zero =>
    simp [hp, hr, hR]
  | succ k ih =>
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := ih
    have h : p (k+1) - a^(k+1) = b^2 * (a * u + 3 * r k) := by
      rw [hP k, pow_succ, show p k = b^2 * u + a^k from sub_eq_iff_eq_add.mp hu]
      ring
    refine ⟨⟨_, h⟩, ⟨a*u + 3*r k + a*v, ?_⟩⟩
    rw [hR (k+1), sub_eq_iff_eq_add.mp h, sub_eq_iff_eq_add.mp hv, pow_succ, Nat.cast_succ]
    ring
~~~
