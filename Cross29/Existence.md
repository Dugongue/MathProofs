# Existence of any Lyapunov stable equilibrium is analytically complete for homogeneous quadratic fields

**Theorem 1.** Given an integer homogeneous quadratic vector field, the existence of a Lyapunov stable equilibrium anywhere in real space is lightface $\Sigma^1_1$-complete. Hardness holds in one fixed dimension. The origin is unstable in every instance of the reduction. For ordinary polynomial fields of degree at most two the same result holds even if the equilibrium set is exactly one fixed coordinate line.

**Theorem 2.** For ordinary fields of degree at most two, deciding stability at zero is $\Pi^0_3$-complete even when zero is the **unique** equilibrium and the linearization there has no eigenvalue with positive real part. Hardness holds with a fixed homogeneous quadratic part and linear part affine in one integer parameter.

Theorem 1 tests the whole field. There is no designated test segment in the input and no auxiliary constraint in the existence quantifier. Neither theorem decides stability at the origin for homogeneous quadratic fields.

## 1. Removing undesired equilibria

Consider a polynomial system with frozen real coordinates $x$ (possibly none) and transverse variables $u=(u_1,\ldots,u_m)$,
$$
 \dot x=0,\qquad \dot u=f(x,u),\qquad f(x,0)=0.
$$
Replace each $u_j$ by two complex variables $z_j^+,z_j^-$ regarded as four reals. Define
$$
 u_j=|z_j^+|^2-|z_j^-|^2,\quad
 S_j=|z_j^+|^2+|z_j^-|^2,\qquad
 \dot z_j^\pm=\left(\mathrm i\ \pm \tfrac12 f_j(x,u)\prod_{k\ne j} S_k\right)z_j^\pm .
$$
There are no equilibria except $z=0$, since all coefficients in parentheses have imaginary part one. The linearization in transverse variables at zero is rotation. The products $P_j=|z_j^+|^2 |z_j^-|^2$ are constant and
$$
 \dot u_j=\left(\prod_k S_k\right) f_j(x,u),\qquad
 S_j^2=u_j^2+4P_j .
$$
Hence Lyapunov stability at each $(x_*,0)$ is preserved in both directions. A small initial state gives small projected initial data and products, and small projected orbits keep the whole state small by the identity. The projected motion follows the original system with nonnegative speed (possibly stopped). Bounded continuation suffices. Conversely one can lift any small initial tuple with all products positive and arbitrarily small by setting the squared moduli to $(\sqrt{u_j^2+4P_j}\pm u_j)/2$. On a finite escaping segment the speed is bounded below by $\prod_j 2\sqrt{P_j}>0$ and the lift stays bounded until the segment is completed. Thus a fixed projected escape implies a fixed ambient escape. No property of solutions at large distance is needed.

## 2. Degree reduction and control of the equilibrium set

Use the triangular lift in [Resonance, §3](Resonance.md) before its final homogenization, covering a compact set of desired base equilibria by the tube in that proof. It works with any finite number of frozen coordinates occurring to combined degree at most one in each term. We record the details relevant to global equilibrium control. Lift the nonfrozen monomials and their products with one frozen variable, as there, and express the original velocity by a linear form in all coordinates. At equilibrium that linear form vanishes. The added equations with damping $K>0$ then force each added coordinate to be its true product by increasing degree. Hence there are **no extra equilibria anywhere**. The extra coordinates vanish along the indicated line, since every lifted monomial includes a transverse coordinate.

On the compact set, the defect estimates and backward comparison of that proof preserve stability. Outside it, instability still transfers from the invariant graph. In defect coordinates the linearization at a graph equilibrium has the original diagonal block and a triangular block with diagonal $-K$. We may always include extra monomials to have at least one damped coordinate.

A bounded external parameter $p$ occurring affinely can be treated as one frozen coordinate and then fixed to a constant in the resulting system. The proof of stability transfer still holds with $p$ held fixed: both the projected trajectory and the backward comparison have the very same value of $p$. In particular the homogeneous quadratic part of the inhomogeneous system is independent of $p$ and its linear part is affine in $p$. The constant term vanishes since no pure frozen product occurs. All coefficients can be taken rational. The common damping integer can be chosen effectively, for example by bounding derivatives of a cutoff by coefficient sums on a box with a unit margin. Alternatively it is a single fixed integer for the entire reduction.

## 3. Existence on the entire space

Take the version $\lambda=\chi$ of [Escape, §5](Escape.md) before degree reduction. Fix a code by setting $p=1/(i+1)$ externally. Keep $x$ free. The sampling proof works with $p$ fixed because the estimates hold for all nearby data and the escaping samples use exactly that value. In particular there is a computable family of codes $i$ for which the existence of a stable point on the unit test segment is $\Sigma^1_1$-complete, by the tree construction there. The polynomial system is affine in the pair $(p,x)$.

Append two independent transverse real variables with equations
$$
 \dot v=-xv,\qquad \dot w=(x-1)w .
$$
For $0<x<1$ these do not change stability. For $x$ outside $[0,1]$ there is an unstable direction. At the endpoints a perturbation of the frozen $x$ also produces escape. To avoid losing any intended witness, put the entire tree code set inside $[1/3,2/3]$ by a fixed affine contraction of the Cantor construction. This is still an effective countable intersection of open sets. Thus existence anywhere on the line now has exactly the desired truth value.

Apply Section 1 with $x$ frozen and all other dynamic coordinates transverse, including both guards. The parameter is external. Dependence on $(p,x)$ stays affine. Apply Section 2 with uniform tube over $0\le p,x\le1$. The resulting field $F$ has only the equilibrium line, and existence somewhere on it is precisely the tree question. Rational coefficients can be cleared by a positive integer time scaling.

For the homogeneous result introduce $h$ with zero derivative, homogenize $F$ to degree two at $h$, and append one scalar with
$$
 \dot q=q(q-h).
$$
At $h>0$, division of the old coordinates by $h$ gives the old dynamics with speed multiplied by $h$. Stability is preserved at $q=0$ since for nearby positive $h$ sufficiently small $|q|$ cannot increase. Conversely instability of the old system carries over in the fixed slice, at either scalar equilibrium. At $h<0$ the old flow is reversed and the damped block from Section 2 supplies an eigenvalue with positive real part at every candidate. Such an eigenvalue implies instability by the linearization theorem. At $h=0$ necessarily $q=0$ at equilibrium, and $\dot q=q^2$ in that slice proves instability. This includes the origin. Multiplying the entire field by a positive integer clears denominators.

For membership in $\Sigma^1_1$ quantify a real vector given by a fast Cauchy name. Equilibrium is arithmetical in that name, as is stability by the rational ball test in [Escape, §1](Escape.md). This proves Theorem 1.

## 4. A unique equilibrium

Instead take the system of [Third, §§2–3](Third.md) after denominator clearing, with $p=1/(i+1)$ external and no free parameter coordinate. Stability at zero still encodes the given $\Pi^0_3$-complete set since the positive estimates apply on the fixed slice and the negative witnesses used that slice. Apply Sections 1 and 2. There is only the origin, with the stated spectrum. Write the result as $Q(y)+(A+pB)y$. The spatial substitution $y=z/(i+1)$ followed by multiplying the velocity by $i+1$ gives
$$
 Q(z)+((i+1)A+B)z .
$$
A common positive integer factor makes every coefficient integral. The general upper bound is the escape test of Third, §4. This proves Theorem 2.
