# A binary rank-two completion pattern with exponentially many exceptional fibers

A single free entry in a partially specified matrix can carry a large finite scheme. The pattern below uses only zeros and ones. Its rank-two completions are parametrized without ambiguity by the roots of unity of order dividing $2^s$ or $2^s-1$, according to one endpoint condition. The second choice gives exponentially many distinct exceptional parameters even in characteristic two.

The construction combines the anchored arithmetic of binary matrix completion with the repeated-squaring family from the [specialization argument](Specialization.md). It also controls proof complexity in the original matrix coordinates. Including **all** three-by-three minors and **all** free entries still leaves a linear lower bound on static refutation degree, while dynamic Polynomial Calculus needs degree at most two.

## The pattern

Fix $s\ge2$. Take a square matrix of order $3s+3$ with a specified identity block $I_2$ at the upper left. Denote each remaining row by its first two entries and each remaining column by its first two entries. A numerical coordinate in the following display is a prescribed entry. Each letter stands for a separate free entry.

| Row | Coordinates | Column | Coordinates |
|---|---|---|---|
| $H$ | $(1,1)$ | $W$ | $(1,w)$ |
| $R_i$ | $(x_i,1)$ | $U_i$ | $(u_i,0)$ |
| $D_i$ | $(d_i,e_i)$ | $V_i$ | $(0,v_i)$ |
| $B_i$ | $(a_i,b_i)$ | $C_i$ | $(1,c_i)$ |

Here $0\le i<s$. Write $PQ$ for the matrix entry in row $P$ and column $Q$. Specify
$$
HW=0,\qquad
R_iU_i=D_iU_i=D_iV_i=B_iV_i=1,\qquad
D_iW=R_iC_i=B_iC_i=0.
$$
Set $B_i U_{i+1}=1$ for $0\le i<s-1$. Choose one endpoint.

* **Fixed endpoint.** Specify $a_{s-1}=1$ and set $N=2^s$.
* **Cyclic endpoint.** Specify $B_{s-1}U_0=1$ and set $N=2^s-1$.

Every other entry remains independently free. Mark the entry $x_0$. Its fiber at $t$ is imposed by the additional equation $x_0-t=0$. We retain $x_0$ as an unknown in this equation.

## Exact parametrization over rings

**Proposition.** Over any commutative ring with identity, the completions satisfying all three-by-three minors are naturally in bijection with $z$ satisfying $z^N=1$, via $z=x_0$. In particular the coordinate ring over the integers is $\mathbb Z[z]/(z^N-1)$.

**Proof.** The minor using both anchor rows, both anchor columns and one additional row and column sets their entry equal to their coordinate dot product. Conversely those equalities give a factorization through two coordinates, so all three-by-three minors vanish by determinant expansion. Over fields the identity block ensures rank exactly two.

The specified products give $w=-1$ and $x_i u_i=d_i u_i=1$. Thus $x_i$ is a unit, $u_i=x_i^{-1}$, and $d_i=x_i$. The equation $D_iW=0$ gives $e_i=x_i$. Now $e_i v_i=b_i v_i=1$ forces $v_i=x_i^{-1}$ and $b_i=x_i$. Finally $R_iC_i=0$ gives $c_i=-x_i$, and $B_i C_i=0$ gives $a_i=x_i^2$. The links imply $a_i=x_{i+1}$ up to the last step. Consequently $x_i=z^{2^i}$. The fixed endpoint gives $z^{2^s}=1$. The cyclic endpoint gives $z^{2^s}=z$, equivalent to $z^{2^s-1}=1$ since $z$ is a unit.

Conversely these formulas specify every coordinate from $z$, with $z^{-1}=z^{N-1}$. Dot products then specify all remaining entries. These polynomial constructions are mutually inverse over the universal rings as well. $\square$

Over an algebraically closed field of characteristic prime to $N$ there are exactly $N$ distinct marked values, each with a unique completion. In characteristic two the fixed endpoint has coordinate ring $F[z]/((z-1)^{2^s})$, while the cyclic endpoint has $2^s-1$ distinct geometric points. Both conclusions follow directly from the defining polynomial and its derivative.

## Two proof systems for the same fibers

Substitute the numerical pins throughout. Use either of the following axiom lists, in each case including the marked equation $x_0-t=0$.

1. **Coordinate equations.** Use only the free coordinates in the display. At each specified intersection of a nonanchor row and column equate their dot product to the specified value.
2. **Full minor equations.** Use all free entries as variables and all three-by-three minors as axioms. Each coordinate equation occurs up to sign as a minor using the anchor block.

Polynomial Calculus (PC) uses linear combinations over the coefficient field and multiplication of a previously derived line by one variable. Degree is measured on the lines used, so unused higher-degree axioms impose no cost. A static Nullstellensatz certificate is an identity $1=\sum_f A_f f$ in the listed axioms, of degree $\max_{A_f\ne0}\deg(A_f f)$. We count monomials of multipliers after collecting terms.

**Theorem.** For either endpoint over any field $F$, the following statements hold.

* In both lists, degree-two PC refutes every fiber with $t^N\ne1$, using $O(s)$ lines. The generic answer over $F(t)$ therefore changes exactly at the geometric roots of $t^N=1$.
* Over $F(t)$ the minimum static degree for either list is $\Theta(s)$. More precisely let $h=\lceil s/2\rceil$ for the fixed endpoint and $h=\lfloor s/2\rfloor$ for the cyclic endpoint. The coordinate lower bound is $1+h$, the full minor lower bound is $1+\lceil h/2\rceil$, and both upper bounds are $s+3$.
* In the coordinate list the multiplier of the marked equation needs at least $N$ monomials at every static degree. In the full minor list, if that multiplier has degree $d$ and $M$ monomials then $M2^d\ge N$.

### Dynamic proof

From $x_i=\lambda$ with $\lambda\ne0$, the unit equation first gives $u_i=\lambda^{-1}$, then $d_i=\lambda$, $e_i=\lambda$, $v_i=\lambda^{-1}$ and $b_i=\lambda$. The remaining two equations give $c_i=-\lambda$ and $a_i=\lambda^2$. Each use of a known value in a quadratic product is a legal degree-two step by multiplying its linear equation by the other variable and subtracting. The next link determines $u_{i+1}=\lambda^{-2}$, hence $x_{i+1}=\lambda^2$. At the last step the fixed pin or the cyclic unit pairing contradicts $t^N\ne1$. If $t=0$, the first unit equation already contradicts the marked equation. All steps use a bounded number of lines per index. At a root the displayed completion rules out any refutation.

### Static lower bounds with all the unused entries available

Put $K=F(t)$ and substitute the universal completion into the polynomial ring of either list, with values in $K[z]/(z^N-1)$. All axioms vanish except the marked equation, whose value is $z-t$. Its multiplier must therefore map to
$$
(z-t)^{-1}=\frac{\sum_{j=0}^{N-1}t^{N-1-j}z^j}{1-t^N}.
$$
All $N$ basis coefficients are nonzero. This calculation also holds when the quotient has nilpotents.

Each free coordinate maps to a signed monomial with exponent $0$ or $\pm 2^i$ for some $0\le i\le s$, by the explicit formulas above. Each additional free matrix entry maps to a sum of at most two products of two such monomials. Thus a coordinate monomial contributes at most one residue. A full matrix monomial of degree $d$ contributes at most $2^d$ residues, each a sum of at most $2d$ signed powers of two modulo $N$. This proves the support bounds.

For the degree bounds, in the fixed case count runs of consecutive ones in the ordinary $s$-bit residue. In the cyclic case count runs around the circle of $s$ bits, using the all-zero word for zero and excluding the all-ones word. Adding or subtracting a single power of two increases the count by at most one. Indeed a carry clears a consecutive string of ones starting at the chosen bit and sets the next zero. Clearing the string can leave only the preceding part of that run, and the new one creates at most one run. For a borrow, a string of zeros becomes ones and the following one is cleared. For a nonempty string the cleared one was at the beginning of its run, and for an empty string clearing a single one splits at most one run. At the ordinary boundary discard overflow, or fill the borrowed-through high zeros with ones on underflow. For cyclic digits the same argument wraps around since $2^s\equiv1$ modulo $2^s-1$. A borrow from the all-zero word gives one circular run, and any all-ones result becomes zero.

Alternating bits attain $h$ runs, using isolated ones with a separating zero across the boundary in the cyclic case. This residue must occur in the inverse. It requires at least $h$ signed powers starting from zero. The multiplier thus has degree at least $h$ in coordinates or $\lceil h/2\rceil$ in the full matrix. The marked equation adds one degree.

### Static upper bound

Write $x_s$ as shorthand for the constant $1$ in the fixed case and for $x_0$ in the cyclic case. Each relation $x_i^2-x_{i+1}$ has a degree-at-most-four static derivation from the coordinate equations. To see this, two equations $pu=qu=1$ yield $p-q$ by the identity
$$
q(pu-1)-p(qu-1)=p-q.
$$
This gives $d_i=x_i$, $b_i=e_i$ and the link $a_i=x_{i+1}$ when a link is used. From $w=-1$ and $D_iW=0$ get $d_i=e_i$. Therefore $b_i=x_i$ at degree at most three. Substituting $c_i=-x_i$ and $b_i=x_i$ in $a_i+b_i c_i=0$ uses at most one more degree.

For the fixed endpoint, lift the displayed inverse to a polynomial $A$ by replacing each $z^j$ by its squarefree binary monomial in $x_0,\ldots,x_{s-1}$. In $(x_0-t)A-1$, carry squares via $x_i^2\mapsto x_{i+1}$. The replacements never increase degree, and the remainder vanishes since the reduced monomials map to distinct residues. Each replacement of a quadratic has a multiplying monomial of degree at most $s-1$. Substituting the degree-four derivations costs at most $s+3$.

For the cyclic endpoint the recurrence alone gives $x_0^{2^s}=x_0$ and allows the extra solution $x_0=0$ before imposing the unit equations. Use $G(z)=z^{2^s}-z$ and work for this upper bound in $K[z]/(G)$. An inverse of $z-t$ there is
$$
-\frac{G(z)-G(t)}{(z-t)G(t)}.
$$
This is a polynomial in $z$ of degree at most $2^s-1$. Lift by binary digits as above. All square replacements now decrease total degree, including $x_{s-1}^2\mapsto x_0$. The $2^s$ squarefree monomials map to the distinct basis powers $1,z,\ldots,z^{2^s-1}$ in this larger quotient, so the remainder again vanishes. The same $s+3$ bound follows. Since the full minor list contains the coordinate equations up to sign, both upper bounds hold there too. $\square$

The monomial count for full minors is a tradeoff. An unrestricted degree multiplier may use auxiliary entries that expand into many terms. The unconditional exponential count above concerns the coordinate list alone.
