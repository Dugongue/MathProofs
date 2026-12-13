# One computable entire coefficient suffices for analytic completeness

**Theorem.** There is a computable $F\in\mathcal O(\mathbb C^2)$ such that solvability of finite polynomial systems over $\mathbb Z[F]$ in $\mathcal O(\mathbb C^2)$ is $\Sigma^1_1$-complete under computable many-one reductions. The only named element beyond the integers is $F$. Neither coordinate is named. The same function works in every higher finite dimension by ignoring the extra variables.

The count of named elements is sharp. With integer coefficients alone, evaluation at any point and the inclusion of constants reduce solvability exactly to the decidable problem over $\mathbb C$. The function below is specially constructed. The argument leaves open the exact complexity when only coordinate polynomials are named.

The starting point is the two-direction interpolation method in [Polynomial equations at the top of the analytical hierarchy, Section 4](https://hexagonmath.org/pdf/2612.00734v1). Two changes remove the coordinates. A multiplicative label $2^n$ identifies each line and its successor. To recognize integers on one line we use an auxiliary unit that repeats each positive integer along an entire arithmetic progression.

## Packing units into one function

Write $q(z)=\exp(2\pi i z)$, $r(z)=\exp((\log 2)z)$ and $s(z)=\exp(h(z))$, where

$$
 h(z)=\sum_{n\in\mathbb Z,\ n\ne0}\log(1+v_2(n))
 \left(\frac{\sin(\pi(z-n))}{\pi(z-n)}\right)^2 .
$$

Here $v_2(n)$ is the exponent of two in $|n|$, and the removable value of the quotient is one. Thus $s(0)=1$ and $s(n)=1+v_2(n)$ for $n\ne0$. On $|z|\le R$ and $|n|>2R$ the summands are bounded by $4e^{2\pi R}\log(1+|n|)/n^2$. This gives effective local uniform convergence and computable Taylor coefficients. In particular $h$ is nonaffine, since it vanishes at every odd integer but not at two.

Let $A_1,\ldots,A_6$ be $q,r,s$ evaluated first at $z_1$ and then at $z_2$. Set

$$
 F=\sum_{i=1}^6(A_i+iA_i^2),
$$

where the multiplier $i$ is the positive integer index. The six functions are uniquely recovered by requiring unknown units $U_i$ to satisfy $F=\sum_i(U_i+iU_i^2)$. Units are imposed by adjoining multiplicative inverses.

Indeed [Borel's exponential independence theorem](https://doi.org/10.4153/CJM-1976-094-9) says that pairwise nonproportional nowhere-vanishing entire functions are linearly independent over the complex constants. The several-variable version follows by restriction to a complex line on which every ratio remains nonconstant. Choose a point where all ratio differentials are nonzero and a direction avoiding their kernels.

The twelve displayed summands on the known side lie in twelve distinct proportionality classes. This follows by comparing exponents up to additive constants, since $h$ is nonaffine and the two nonzero linear slopes have nonreal ratio. In the equality each of the twelve classes must receive a term on the unknown side. Thus each receives exactly one, with equal coefficient after proportionality. Among the twelve classes the only ordered pairs related by squaring are $[A_j],[A_j^2]$, by the same exponent comparison. Therefore $U_i=A_j$ and $iU_i^2=jA_j^2$, forcing $i=j$. This permits free use of the six units below.

## Positive integers on one complex line

Work temporarily over $\mathcal O(\mathbb C)$ with $q,r,s$. The condition that $a$ be constant is imposed by requiring $b^2=a^3+1$. Any map from $\mathbb C$ to this affine elliptic curve is constant because its lift to the universal cover of the projective curve omits a whole lattice, by the little Picard theorem. Conversely every constant works.

For a constant $a$, require a unit $U$, constants $b_0,b_1$ with $b_0-b_1$ invertible, and the four conditions

$$
 U-b_j\in(q-1,r-2^j)\quad(j=0,1),\qquad
 (U-1)\mid(q-1),\qquad (U-1)\mid(s-a).
$$

Ideal memberships mean ordinary equations with unknown multipliers. Evaluation at zero and one forces $U(0)\ne U(1)$. By Picard the nonconstant unit takes the value one somewhere. At any such point $q=1$ and $s=a$, so $a$ is a positive integer.

Conversely for $a=j+1$ with $j\ge0$ use

$$
 U(z)=\exp\left(2\pi i\,\frac{z-2^j}{2^{j+1}}\right).
$$

The zeros of $U-1$ are simple and exactly the integers of valuation $j$, giving both divisions. Its values at zero and one are distinct. To check the ideal conditions with $b_j=U(j)$ for the two evaluation indices, recall that an entire function vanishing at $i\in\{0,1\}$ lies in $(q-1,r-2^i)$. Interpolate its values at all other integers divided by $2^n-2^i$ by an entire function, subtract the corresponding multiple of $r-2^i$, and divide the remainder by $q-1$. Interpolation here and below is the classical entire interpolation theorem on a closed discrete subset of the plane.

Taking differences of positive integers defines the integers, and allowing zero alongside positive integers defines the naturals. Disjunctions of systems over a domain can be implemented by a selector $e$ with $e^2=e$, multiplying the two sets of equations by $e$ and $1-e$ respectively.

## Coupling successive lines

Write $q_i,r_i,s_i$ for the functions of $z_i$. Use the one-variable conditions in $q_1,r_1,s_1$ modulo $q_2-1$ to encode a sequence of natural numbers on the horizontal lines $z_2=n$, $n\in\mathbb Z$. Explicitly, replace each equation $H=0$ by $H=(q_2-1)V$ with a fresh unknown $V$. Restriction proves soundness. All sequences are possible, including all auxiliary witnesses simultaneously. Indeed an arbitrary family of entire functions on these disjoint lines extends to $\mathbb C^2$ by the extension theorem for closed analytic subsets of Stein space. The resulting equations hold modulo $q_2-1$ by local division at its simple zeros. Interchanging the coordinates gives vertical sequences.

The quotient by $(q_1-1,q_2-1)$ is the full ring of complex functions on $\mathbb Z^2$. Surjectivity follows by the same extension theorem. For the kernel, restrict a function vanishing on the grid to each horizontal line, divide there by $q_1-1$, extend the quotients and subtract their multiple of $q_1-1$. The remainder is divisible by $q_2-1$.

In particular, for $j=0,1$ the ideal

$$
 I_j=(q_1-1,q_2-1,r_1-2^j r_2)
$$

tests vanishing at all $(n+j,n)$ exactly. Indeed on the grid the last generator vanishes precisely there and one can divide pointwise elsewhere.

Use the standard $\Sigma^1_1$-complete set of indices of ill-founded primitive recursive trees on $\mathbb N$, with the empty node included. Code nodes by positive integers with the empty node coded by one. Add a state zero and allow transitions $0\to0$, $0\to1$ and all immediate tree extensions, with no others. By the Davis–Putnam–Robinson–Matiyasevich theorem there is a fixed polynomial $P(e,a,b,\mathbf w)$ whose vanishing for some tuple of natural numbers $\mathbf w$ expresses this transition relation for tree index $e$.

Take horizontal natural sequences $H,\mathbf W$ and a vertical natural sequence $V$. Impose

$$
 H-V\in I_0,\qquad P(e,H,V,\mathbf W)\in I_1,\qquad
 H-1\in(q_1-1,q_2-1,r_1-1,r_2-1).
$$

The last ideal tests the grid origin by pointwise division, as before. Thus both sequences read the same states, state one occurs at index zero, and every successor step is legal. The nonnegative indices give an infinite branch. Conversely a branch gives the nonnegative states, with zero states at negative indices. Choose the transition witnesses independently and extend the sequences as above. This proves hardness by finite systems with fixed format.

For the upper bound, existentially quantify arrays of fast Cauchy names for Taylor coefficients. Absolute convergence on every integral polydisc is arithmetical in the arrays, by requiring bounded finite partial sums of the absolute majorant on each such polydisc. Multiplication uses finite convolution per coefficient, and equality is arithmetical. The input coefficient $F$ is computable, so no oracle is needed. This proves analytic completeness. In extra dimensions restriction to the first coordinate plane and pullback by projection preserve solvability in both directions.

*Verification status.* Written proof using the stated classical results. No formal verification is claimed.
