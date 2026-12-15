# A binary rank-two completion scheme that is a field of exponential degree

**Theorem.** For every $k\ge1$, a square partial matrix of order $6k+7$ with only zero and one pins has, over $\mathbb F_2$, rank-at-most-two completion scheme

$$
\operatorname{Spec}\mathbb F_{2^{2\cdot3^k}}.
$$

Thus its completions over $\mathbb F_{2^d}$ exist precisely for multiples of $2\cdot3^k$. At each such degree it has exactly $2\cdot3^k$ completions. Each has rank two and a single marked entry determines the entire matrix.

At a parameter value for the marked entry with no completion, dynamic Polynomial Calculus refutes in degree at most two. At the generic value the static degree is $\Theta(k)$ even with every three-by-three minor and every unused matrix entry available. In the smaller system of coordinate equations the static multiplier of the marked equation requires at least $3^k$ monomials.

The construction combines the [binary completion pattern](Completion.md) with the power tests from [the extension-degree theorem](Degrees.md). It forces a primitive cube root internally, so the pins require no field constants beyond zero and one.

## A multiplication circuit with unique completions

Use the top left identity block $I_2$. Describe all further rows and columns by their two anchor coordinates. Each letter in an anchor position denotes its own free entry. Use one row $H=(1,1)$ and two columns $W=(1,w)$ and $J=(1,1)$. Pin the intersection $HW=0$. For every wire $i$ use

| Row | Coordinates | Column | Coordinates |
| --- | --- | --- | --- |
| $R_i$ | $(x_i,1)$ | $U_i$ | $(u_i,0)$ |
| $D_i$ | $(d_i,e_i)$ | $V_i$ | $(0,v_i)$ |
| | | $C_i$ | $(1,c_i)$ |

Pin the entries

$$
R_iU_i=D_iU_i=D_iV_i=1,\qquad D_i W=R_i C_i=0.
$$

For each gate $x_i x_j=x_\ell$ introduce a fresh row $B=(a,b)$, pinning

$$
B V_i=1,\qquad B C_j=0,\qquad B U_\ell=1.
$$

All unmentioned intersections are free. Symbols such as $B V_i$ denote single matrix entries. After imposing the anchor minors they equal the indicated dot products.

Indeed vanishing of the minors through the two anchors forces each intersection to equal its dot product, and then the matrix factors through two coordinates. Hence all minors vanish. Over any commutative ring the pins force

$$
w=-1,\quad d_i=e_i=x_i,\quad u_i=v_i=x_i^{-1},\quad c_i=-x_i.
$$

This follows successively from the common unit equations with $U_i$, the equation with $W$ and the equations with $V_i,C_i$. The new row has $b=x_i$ and $a=x_i x_j=x_\ell$. In particular all gate rows are uniquely determined.

Mark $x_0=z$. Use $k$ stages, each squaring the current wire and multiplying the square by that same current wire. The output is $y=z^{3^k}$. Finally add one more row $B=(a,b)$ with $B V_y=1$, $B C_y=0$ and $B J=1$, where subscripts refer to the output wire. This says $b=y$, $a=y^2$ and $y^2+y=1$. Work henceforth in characteristic two.

There are $2k+1$ wires, $2k$ gate rows and one final row. The rectangle has $6k+6$ rows and $6k+7$ columns. Add one row with both anchor coordinates pinned to zero to make it square. This gives order $6k+7$.

## The field and its points

Put $D=3^k$. The coordinate algebra is exactly

$$
\mathbb F_2[z]/(G),\qquad G=z^{2D}+z^D+1.
$$

The displayed equations eliminate every entry. Conversely $z$ is a unit in the quotient since $z^{3D}=1$, so the construction recovers all entries polynomially and satisfies every minor. These mutually inverse assignments prove the algebra assertion even before passing to points.

The roots of $G$ are precisely the primitive $3^{k+1}$-st roots of unity. They are distinct since $z^{3D}-1$ is separable. The Frobenius orbit length of any such root is the least $d$ with $3^{k+1}\mid 2^d-1$. This $d$ must be even. For $d=2m$, binomial expansion gives $v_3(4^m-1)=1+v_3(m)$. Thus the orbit length is $2D$, the entire degree of $G$. This proves irreducibility and all the point counts.

There is also a variable-field version. Given $h\in\mathbb F_q^\times$ with $q$ a power of two, use the same gates to compute $y=z^{q-1}$ by binary powering and pin the output coordinate to $h$ in place of the final row test. The input is the output when $q=2$. Pad on the shorter side by zero anchor coordinates. The resulting square has order $O(\log q)$, with at most one pin outside zero and one. It has a completion over $\mathbb F_{q^d}$ exactly when $h^{(q^d-1)/(q-1)}=1$ by cyclicity. Since the exponent is congruent to $d$ modulo $q-1$, the least degree is $\operatorname{ord}(h)$. This is an order reduction for a specific family, with no claim of a general algorithm for matrix completion.

## Proof complexity of the marked fibers

Use the two systems in [the completion construction](Completion.md). The coordinate system imposes the indicated dot products at pinned intersections. The full system uses all three-by-three minors after substituting the pins, including every remaining entry as a variable. Add $z-t=0$ in either case, keeping $z$ as a variable. Every coordinate equation is an anchor minor up to sign.

For $t=0$ the input unit equation immediately contradicts the marked equation. For nonzero $t$ propagate the wire values. A known scalar value of one factor in a product can be substituted using a single multiplication of a linear line by the other variable followed by subtraction. At each gate the known input values give $b$ and $a$, then $u_\ell$ and $x_\ell$, all at degree at most two. The final row gives a contradiction exactly when $G(t)\ne0$. This takes $O(k)$ lines.

For the static lower bound, extend coefficients from $\mathbb F_2(t)$ to $\mathbb F_4(t)$ and take a primitive cube root $\omega$. Substitute the universal completion in

$$
\mathbb F_4(t)[z]/(z^D-\omega).
$$

All axioms except the marked equation vanish. Its multiplier must represent

$$
(z-t)^{-1}=\frac{\sum_{j=0}^{D-1}t^{D-1-j}z^j}{\omega-t^D}.
$$

Every coordinate is zero or a scalar times a monomial with exponent $0$, $\pm 3^i$ or $\pm 2\cdot3^i$, allowing scalar factors from the terminal wire. Thus a coordinate monomial contributes at most one residue, proving the $D$-term lower bound. Each unused intersection is a sum of at most two products of two coordinates.

The residue $(D-1)/2$ needs at least $k$ signed powers of three modulo $D$. To see this, combine equal opposite signs, replace two equal signed powers by one of the opposite sign and one carry of the original sign, and discard carries beyond position $k-1$. Processing positions in increasing order never increases the term count and gives the unique balanced ternary representation modulo $D$. Uniqueness follows by reduction modulo three and induction. The chosen residue has all $k$ digits equal to one. A full matrix monomial of degree $d$ contributes only residues representable by at most $4d$ signed powers. Hence the multiplier degree is at least $\lceil k/4\rceil$ even for the full system.

For the upper bound, each gate relation is a static consequence of bounded degree. Two equations $pu=qu=1$ give $p-q$ by $q(pu-1)-p(qu-1)$. This identifies the row coordinates with their wire values using the pins, with at most one additional multiplication for the product. Eliminating a square wire by multiplying its relation by the current input gives each stage relation $X_i^3-X_{i+1}$ at bounded degree, where $X_i=z^{3^i}$ denotes the value of the corresponding wire. The last row similarly gives $X_k^2+X_k+1$.

In $\mathbb F_2(t)[z]/(G)$ lift the inverse of $z-t$ of degree below $2D$ to monomials in $X_0,\ldots,X_k$ using ordinary ternary digits with last digit at most one. Each monomial has degree at most $2k+1$. Multiply by $X_0-t$, subtract one and reduce by the stage relations and the terminal quadratic. Degree never increases. The remainder vanishes since the reduced monomials map to the distinct basis powers $1,z,\ldots,z^{2D-1}$. Recording these reductions and substituting the bounded-degree static consequences gives degree $2k+O(1)$, as required.
