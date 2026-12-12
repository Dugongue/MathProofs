# Diophantine completeness for a single weight dilation of multiple zeta series

Let $A_n$ be the integral span of the numerical multiple zeta values of weight $n$ and $A_0=\mathbb Z$. Put $A_{n,\mathbb Q}=\mathbb Q A_n$. Use the entire part of the weight completion
$$
\mathcal A_R=\left\{(a_n)_{n\ge0}:\ a_n\in A_{n,R},\
\sum_{n\ge0}a_n X^n\text{ converges on }\mathbb C\right\},
\qquad R=\mathbb Z,\mathbb Q,
$$
with $A_{n,\mathbb Z}=A_n$. Multiplication is convolution. For a fixed integer $q\ge2$ the weight dilation $\psi_q$ multiplies weight $n$ by $q^n$. In the series notation it substitutes $qX$ for $X$.

**Conditional written theorem.** Assume OpenAI's [numerical Hoffman basis theorem across weights](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Algebraic-independence-of-odd-zeta-values-December-11-2026/build/main.tex#L121-L156) and [Hirose's reduction, Theorem 4](https://arxiv.org/pdf/2610.23719#page=2). Then the following existential equation problems are $\Sigma^1_1$-complete.

1. Over $\mathcal A_{\mathbb Q}$ use $\psi_q$ for **any** $q\ge2$ and name one nonzero homogeneous rational multiple zeta combination $Z$ of positive weight.
2. Over $\mathcal A_{\mathbb Z}$ use $\psi_q$ for any $q\ge2$ and name just the fixed series
$$
C=\sum_{j\ge0}(-1)^j\frac{\zeta(3)^{2j}}{(2j)!},
$$
where the term indexed by $j$ is in weight $6j$.

One fixed system with an integer input suffices in each case. No differentiation, coefficient operations or inequalities occur. Without any named positive-weight data the positive existential sentences with the same dilation agree exactly with those in the coefficient ring $R$ with the identity operator, by the weight-zero projection and constant inclusion.

The lower bound combines [the real-sequence construction for polynomial difference equations](https://hexagonmath.org/pdf/2612.00734v1#page=86) with interpolation in a single homogeneous direction. The numerical basis assumption identifies the weight decomposition inside the numerical algebra, and with confluence reduction supplies effective arithmetic for the upper bounds.

## Sequence input

We recall the property needed from the cited construction. There is a fixed finite system of integer polynomial equations in real sequences and their one-step shifts, with an integer input $e$, whose solvability is $\Sigma^1_1$-complete. The index set can be $\mathbb N$.

Here is the mechanism. Take an integer polynomial witness for the immediate-successor predicate in a recursive tree, with nonnegative node codes and auxiliary nonnegative integer witnesses. Use real sequences with a bit marking the boundaries of successive blocks. At each boundary check the polynomial on a tuple of values and load them into nonnegative registers. On each step into a nonboundary position keep the values fixed, decrement every nonzero register by one and leave zeros fixed. Require total register value at least one before each such step. On entering a boundary require every preceding register to be zero and equate the new first node code with the previous second one. These are polynomial constraints. A decrement bit $b$ satisfies $b^2=b$ and $(1-b)r=0$ for its current register $r$. Nonnegativity at the next step prevents a decrement from zero. Conditions are multiplied by the appropriate marker bit or its complement, and nonnegativity is expressed by a square.

The total cannot decrease forever, so boundaries occur infinitely often. Between boundaries the loaded entries must have been nonnegative integers, because they reach zero by unit decrements. The checked node pairs therefore yield an infinite branch. Conversely any branch supplies the values and finite countdowns, starting at a boundary. The polynomial encoding of the recursive predicate is fixed by MRDP.

## Rational homogeneous input

Write $Z=aX^h$ with $a$ real and nonzero, $h>0$, and $d=q^h$. With $T_d$ the Chebyshev polynomial of the first kind, impose
$$
\psi_q U=T_d(U),\qquad
U=1-\tfrac12 Z^2+Z^3 V .
$$
The unique possible $U$ is $\cos Z$. This is a solution with $V$ entire and rational in its Taylor coefficients as a series in $Z$. For uniqueness the constant and all coefficients through degree $2h$ in $X$ are fixed by the second equation. In every higher degree $n$ the first equation determines the coefficient by multiplication by $q^n-T_d'(1)=q^n-d^2\ne0$, with all other terms determined in lower degrees.

## An integral sampler for every dilation

In the integral case write $Z=\zeta(3)X^3$ as an auxiliary notation and $d=q^3$. The named series is $U=C=\cos Z$. It belongs to the integral completion because $\zeta(3)^j/j!$ is an integral combination of weight-$3j$ multiple zeta values. Indeed shuffle $j$ identical admissible iterated integral words. Relabelling the copies acts freely on the interleavings, so each output multiplicity is divisible by $j!$.

In both cases choose $m$ the product of two distinct odd primes not dividing $d$. Let $\Phi_m$ be the cyclotomic polynomial and write
$$
\Phi_m(Y)=Y^{\varphi(m)/2}P_m(Y+Y^{-1}),\qquad P_m\in\mathbb Z[T].
$$
This follows from reciprocity and the integral recursion for $Y^j+Y^{-j}$. Moreover $P_m(2)=\Phi_m(1)=1$, directly by the cyclotomic formula for a product of two primes. Take $M=P_m(2U)$.

As a function of the one variable $Z$, the zeros of $M$ are precisely the simple real zeros
$$
D=\{2\pi k/m\mid k\in\mathbb Z,\ \gcd(k,m)=1\}.
$$
Indeed substitution of $Y=\exp(iZ)$ gives the primitive roots of unity, all simple, and the exponential has nonzero derivative. The set is stable under $Z\mapsto dZ$ and excludes zero. Every point has a unique representation $d^j z_0$ with $j\ge0$ and $z_0\in D$ whose numerator $k_0$ is not divisible by $d$. The shift thus acts as a union of one-sided infinite chains. The cyclotomic choice also keeps $M(0)=1$ for every $q$, which matters for integral division.

## From sequences to equations

In the fixed sequence system replace every shift by $\psi_q$ and impose each resulting equation modulo $M$ using an extra unknown quotient. In any solution, choose a point on a chain in $D$ where $z_0/a>0$, using $a=\zeta(3)$ in the integral case. Pick $x_0>0$ with $a x_0^h=z_0$, using $h=3$ there. Evaluation at $x_0,qx_0,q^2x_0,\ldots$ produces real sequences satisfying the original equations. This direction works without assuming the unknown functions depend only on $Z$.

Conversely take any solution in real sequences. For each sequence assign its $j$th value at every $d^j z_0\in D$. There is an entire function $g(Z)$ real on the line with these values by interpolation on a discrete set. For instance use cardinal functions $M(Z)/(M'(\xi)(Z-\xi))$ and multiply each by a sufficiently large power of $Z/\xi$ to make the weighted series normally convergent on compact disks. This preserves the values since zero is excluded.

The interpolant can be taken with integer derivatives at zero. Divide $g$ by $M$ formally and subtract a nearest integer from each derivative coefficient. The bounded remainders form an entire Hurwitz expansion $b$ with real coefficients. Then $F=g-Mb$ retains the prescribed values and has integer derivatives, because $M$ does and $g/M-b$ does. Consequently $F(Z)$ lies in the required weight completion in both cases, by the divided power observation for the integral case.

The equations now vanish at every member of $D$ as functions of $Z$, so each left side divided by $M$ is entire. It has integer derivatives since its numerator does and $M(0)=1$, using the integral binomial recursion for division of exponential generating series. Thus the auxiliary quotients also belong to the required ring. This proves hardness.

## Coding the upper bound

Each weight space has a computable finite list of generators, for example all admissible words in that weight. The [Hoffman coordinate reduction](../LogarithmicWeightZetaCircuitIdentity/README.md) computes their exact rational coordinates and all products. For $R=\mathbb Z$ one may simply use possibly redundant lists of integer combinations as codes, testing equality by those coordinates.

Numerical values of the coefficients are computable reals uniformly in the codes. For instance a convergent nested zeta sum with largest index $k$ has tail bounded by the tail of $(1+\log k)^r/k^2$ for a computable fixed depth $r$ of that sum, by dropping the ordering on the inner indices. Hence infinite radius is an arithmetical condition on a sequence of codes, by testing exponential coefficient bounds at every integer radius. Dilation, convolution and equality are arithmetical. Existential solvability is therefore in $\Sigma^1_1$.
