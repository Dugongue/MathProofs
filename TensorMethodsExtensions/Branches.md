# A sharp pole count for scalar return tests on Fuchsian systems

Consider a linear system on the Riemann sphere in the explicit form

$$Y'=\left(\sum_{p\in S}\frac{A_p}{z-p}\right)Y.$$

Take algebraic coefficients, basepoint, initial vector and linear output functional. The basepoint is finite and regular. Assume rational eigenvalues for every residue, including $-\sum A_p$ at infinity. For an open unit disk centered at a Gaussian integer, ask whether some loop in the punctured plane returns a scalar output inside it.

**One finite pole is decidable. Two finite poles suffice for computably enumerable completeness.** In the second statement the poles are 0 and 1. The system, initial data, functional and real part of the center are fixed. The hard instance has rational residue matrices, initial data, basepoint and observation coefficients. Its monodromy group has an abelian subgroup of finite index. Infinity is allowed as a third singular point. This counts poles of the system, not of a scalar differential equation obtained by elimination.

## One pole

Write $\tau=2\pi i$. The return matrix is $\exp(\tau m A_p)$ for arbitrary integer winding $m$. In Jordan form with a common denominator $D$ of the rational eigenvalues, the scalar value on each residue class $m\bmod D$ is a polynomial in $m$ over $\overline{\mathbb Q}[\tau]$. Indeed the exponential of the diagonal part is a root of unity fixed by that class, and the nilpotent exponential truncates.

Squared distance from the center minus one gives another polynomial in $m$ with real coefficients computable in $\overline{\mathbb Q}[\pi]$. Zero coefficients are recognizable by transcendence of $\pi$, and signs of nonzero coefficients by successive approximation. A constant polynomial is immediate. Otherwise compute a rational upper bound for $1+\max_{j<d}|a_j/a_d|$, where $a_j$ are its coefficients and $d$ its degree. Beyond this bound the leading term controls the sign on both tails. Test the remaining finitely many integers of that class. This decides strict inclusion, including boundary cases.

## Two poles

Use the fixed polynomial $P$ from the [unit-disk construction](../TensorMethodsApplications/Branches.md), in $s$ variables. Choose $d=2^{s-1}$, and write $t^d=z$. Start at $z=2^d$ with $t=2$. Use the $s$ monic factors $f_j$ in the rational factorization

$$t^d-1=(t-1)\prod_{j=0}^{s-2}(t^{2^j}+1).$$

Take the zero initial branches

$$L_j(t)=\log\frac{f_j(t)}{f_j(2)},\qquad
E(t)=\frac1d\sum_{h=0}^{d-1}(t/2)^h.$$

Use the scalar output $E(t)P(L(t))$. Lifting a based loop gives endpoint $2\xi$ for a $d$th root of unity $\xi$. The factor $E$ is zero on every other sheet and one on the initial sheet. On the initial sheet all logarithms have returned with integer multiples of $\tau$, and every vector of multiples occurs. In fact, take independent small based loops around one root of each $f_j$ upstairs avoiding zero and all other roots, then project them by $t\mapsto t^d$. All roots are simple and no two factors share one. Thus the returned set is the original set with at most one extra value, zero. The fixed real coordinate of the testing disks is the nearest integer to $(2\pi)^4$, so zero is irrelevant. The same reduction proves hardness and the original enumeration gives membership.

## Realizing the system

Use coordinates $t^hL^\alpha$ for $0\le h<d$ and all multi-indices $|\alpha|\le4$. Initial data are rational. Differentiation of $t^h$ contributes $h/(d z)$ times the coordinate. Differentiation of one logarithm multiplies the lower-degree monomial by

$$\frac{t f_j'(t)}{d z f_j(t)}
=\frac{t f_j'(t)\big((t^d-1)/f_j(t)\big)}{d z(z-1)}.$$

The numerator is an integer polynomial of degree at most $d$. After multiplying by $t^h$, reduce powers via $t^d=z$. At most one power of $z$ enters the numerator, so partial fractions give exactly the displayed system. In order of total log degree, the residue matrices are triangular with diagonal entries $h/d$ at zero, zero at one and $-h/d$ at infinity. The output is a fixed linear combination of these coordinates.

To see the assertion about the full monodromy, work on each of the $d$ sheets. For each constant vector $v$ indexed by the monomials, translate it by the logarithms using the matrix $T(L)$ defined by the binomial expansion of $(X+L)^\alpha$ in the basis $X^\beta$. The columns with entries $t^h(T(L)v)_\alpha$ solve the same system, since differentiating a translated monomial lowers its degree with the same coefficients. Using a basis of $v$ on each sheet gives a fundamental matrix. At the basepoint use logs initialized to zero separately on each sheet for these columns. Independence follows from the Vandermonde matrix of the $d$ distinct values of $t$ and $T(0)=I$. Loops preserving the sheets act blockwise by translations, which commute. This subgroup has index at most $d$ because sheet changes are cyclic.

**Scope.** This uses elementary cyclic covering and logarithmic continuation to constrain the [Diophantine orbit method](https://hexagonmath.org/pdf/2612.00876v1#page=18). The proof concerns reachability by arbitrary loops, with a fixed scalar observation. No claim about single-path evaluation or unrestricted one-pole spectra is needed. A targeted search for Fuchsian monodromy reachability did not establish priority.
