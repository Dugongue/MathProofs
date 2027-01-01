# One extra equation suffices for the Geometric IPS simulation question

[Grochow and Pitassi, Question B.4](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=51) asks about polynomial simulation on Boolean systems. We reduce this question over each field to systems with just one equation besides the Boolean axioms. The ordinary proof in these instances can always be taken linear in the placeholders. We also give an equivalent circuit condition on multiples of norms, and a sufficient factorization condition for simulation.

Work over a field $K$ with division-free arithmetic circuits of binary fan-in, counting input nodes. Fix either $b(t)=t^2-t$ or $b(t)=t^2-1$ throughout, writing $b(x)$ coordinatewise. For an equation list $F(x)$ including $b(x)$ an ordinary IPS proof is a polynomial $C(x,z)$ with

$$
C(x,0)=0,\qquad C(x,F(x))=1.
$$

A geometric proof is a polynomial $G(z)$ with $G(0)=1$ and $G(F(x))=0$. All identities are formal. Size means circuit size without a degree cap.

## Three equivalent statements

For indeterminates $Y,z$ and a polynomial $H(x,z)$ with $H(x,0)=1$, let

$$
N_H(Y,z)=\det(m_H),\qquad
m_H\text{ multiplication by }H\text{ on }
K[Y,z][x]/(b(x_i)-Y_i)_i .
$$

The algebra is free on the squarefree monomials by repeated division by monic quadratics. In particular the determinant is over the base polynomial ring and $N_H(Y,0)=1$.

**Theorem.** The following assertions are equivalent, with polynomial overhead in each implication.

1. Every Boolean system having an IPS proof of size $s$ has a geometric proof of size polynomial in $s$.
2. For every circuit of size $s$ for $H(x,z)$ as above, the system in original variables $x,u$ with equations
   $$
   b(x)=0,\qquad b(u)=0,\qquad H(x,b(u))=0
   $$
   has a geometric proof of size polynomial in $s$.
3. For every such $H$, the polynomial $N_H(Y,z)$ has a multiple $P(Y,z)$ with $P(0,0)=1$ computed by a circuit of size polynomial in $s$.

Unused variables may be omitted. In assertion 3 adding an unused $x$ squares the norm, so if prescribed arities include unused variables, count those inputs as well. No circuit for the quotient in assertion 3 is required.

**From 1 to 2.** With placeholders $Y,Z,W$ in the displayed order, an IPS proof is
$$
W+1-H(x,Z).
$$
There is also a small proof linear in placeholders. Write $1-H(x,z)=\sum_j z_j A_j(x,z)$ by propagating differences from evaluation at $z=0$ through the circuit. For a product use $ab-a_0b_0=(a-a_0)b+a_0(b-b_0)$, where the index zero denotes that evaluation. Sharing gives size $O(s(1+|z|))$. Use $W+\sum_j Z_j A_j(x,b(u))$.

**From 2 to 3.** A geometric proof $G(Y,Z,W)$ gives the identity
$$
G(b(x),z,H(x,z))=0,
$$
because substitution $z=b(u)$ is injective over $K[x]$ by the distinct leading monomials. Hence $G(b(x),z,0)$ is divisible by $H(x,z)$. Passing to the free algebra above, $G(Y,z,0)$ is a scalar multiple of the identity as a multiplication operator and its representing element is divisible by $H$. Multiplicativity of determinants yields
$$
N_H(Y,z)\mid G(Y,z,0)^{2^{|x|}}.
$$
Repeated squaring costs only $|x|$ gates, and the right side takes value one at the origin. This argument works even for inseparable quadratics.

**From 3 to 1.** Take $H=1-C$ and keep just the original variables and placeholders actually used by $C$. For each retained $x_i$, let $z_{j(i)}$ be the placeholder of its Boolean equation, restoring it if necessary. Write $B(z)$ for this sublist. Then
$$
G(z)=P(B(z),z)
$$
is a geometric proof. Indeed the adjugate identity for $m_H$ applied to the basis vector of $1$ gives $N_H=H A$ in the free algebra. Set $Y=b(x)$ to obtain divisibility in $K[x,z]$. Thus $P(b(x),F(x))=0$ since $H(x,F(x))=0$. Normalization is immediate. At most $s$ extra placeholders were needed.

In fact the reduction from 2 to 1 just substitutes $G(B(z),z,0)$ in the proof of 2 for $H=1-C$. In particular, for each individual hard system every small ordinary proof produces a one-extra-equation system at least as hard geometrically, up to input relabeling and constants. This reduction permits an arbitrary circuit for the extra equation. It does not establish simulation on all Boolean systems.

## A factorization sufficient for small geometric proofs

Suppose the residual $1-C(x,z)$ has a factorization
$$
1-C(x,z)=\prod_{j=1}^m H_j(x_{S_j},z)
$$
given by circuits of total size $s'$, with each $S_j$ of size at most $w$. The sets may overlap arbitrarily. Then the system has a geometric proof of size $(s'+1)^{O(1)}2^{O(w)}$, regardless of the formal degrees. It suffices more generally that the product vanish upon $z=F(x)$ and that each $H_j(x,0)$ be a nonzero constant. In the displayed case the constants condition follows since the only polynomial units are nonzero constants.

Normalize those constants to one. For each factor use just the Boolean algebra on its own $S_j$ over $K[Y_{S_j},z]$. Form the product of the local determinants and substitute $Y=B(z)$. At the origin each determinant is one. After substitution of the equations, each determinant is divisible by its corresponding specialized factor by the adjugate identity, so their product vanishes.

For the size bound, represent multiplication by each input variable by its matrix in the squarefree basis, using $b(x_i)=Y_i$ to reduce squares. Circuit evaluation on these commuting matrices gives the multiplication matrix, with polynomial overhead in its order $2^{|S_j|}$. Determinants have division-free circuits polynomial in the order over every field. For instance, recursively compute the characteristic polynomial of a trailing block $D$. For a matrix with top row $(a,r)$ and first column $(a,c)^t$, the full characteristic polynomial is the polynomial part at infinity of
$$
\det(tI-D)\left(t-a-\sum_{i\ge0}(rD^i c)t^{-i-1}\right).
$$
This follows by block elimination over the rational function field. Only powers below the order of $D$ can contribute, so the coefficients require only additions and multiplications. There is one recursive call per order.

Thus logarithmic dependence on the original variables **per factor** suffices, even if the proof collectively depends on all of them. In fact the polynomial ring has no zero divisors, so at least one specialized factor vanishes identically. Its determinant alone suffices if that factor is known. The product construction requires no choice of such a factor and no degree bound on the input equations.
