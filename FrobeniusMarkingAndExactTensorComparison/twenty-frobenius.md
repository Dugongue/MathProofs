# A polynomial-degree separating equation for every fixed ternary sign after Frobenius marking

Let $k=\mathbb F_3$. Let $G=\prod_i\mathrm{GL}_{n_i}$ act on based diagrams of vectors, linear maps and bilinear maps, with repeated spaces allowed. Let $x$ be the source and let $\chi$ be a product of designated determinants, counting each at most once. Assume every $k$-automorphism of $x$ has $\chi=1$. Put
$$
a=\sum_i n_i^2,\qquad b=\sum_i n_i,\qquad
c=\sum_{e} \dim(\text{output of } e),
$$
where $e$ ranges over one vector equation per pin, per basis vector of a linear input or per pair of basis vectors of bilinear inputs. Thus $c=c_0+c_1+c_2$ counts scalar entries in the pin, linear and bilinear tables, respectively.

Add on each space a map to its third symmetric power, defined by sending the given basis vectors to their cubes and extending **linearly**. The pure cubes span a $G$-stable space with action $g_i^{[3]}$ (entrywise cubing). In its basis the extra datum at a translate by $g$ is
$$
B_i=g_i^{[3]}g_i^{-1}.
$$
Write $\tilde x=(x,I)$ for the enlarged point. These data are also ordinary diagrams using symmetric products through degree three with their spanning multiplication arrows. The statement on degrees uses the representation with the symmetric powers induced, so only the original general linear factors move independently. On ternary comparisons the extra data make no change.

**Theorem.** There are polynomials $P,Q$ over $k$ in the enlarged data, of degree at most
$$
b+2c_0+3c_1+4c_2+\lfloor\deg(\chi)/2\rfloor ,
$$
with $Q(\tilde x)\ne0$ and
$$
P(g\tilde x)=\chi(g) Q(g\tilde x)\qquad(g\in G(\bar k)).
$$
Consequently $P-zQ$ vanishes on the augmented orbit and is nonzero at $(\tilde x,-1)$. For rigid comparisons the same construction recovers every matrix entry of the inverse orbit map by polynomials of polynomially bounded degree divided by a common nonvanishing denominator.

The formulas below are uniform coefficient extractions. Their existence does **not** give polynomial-size circuits for the extracted coefficients. We also show how to detect both signs by a randomized nonvanishing test on the weighted extractions, even when three divides the stabilizer order.

## A delta polynomial in a moving frame

Introduce an unknown matrix $U_i$ per vertex. For every column $u$ of $U_i$ impose
$$
u^{[3]}=B_i u. \tag{1}
$$
At $B_i=g_i^{[3]}g_i^{-1}$ the solutions are exactly $g_i k^{n_i}$. They include zero. For any solution $d$ the polynomial
$$
\Delta_{B_i}(d)=\det\big(B_i-\operatorname{diag}(d_1^2,\ldots,d_{n_i}^2)\big)
$$
is $\det B_i$ if $d=0$ and zero otherwise. Indeed a nonzero $d$ is a kernel vector. The difference of any two solutions is again a solution. This supplies a low-degree indicator without recovering the moving frame.

Reduce polynomials in the $a$ entries $u_j$ of all matrices by replacing each cube by its right side in (1). The replacements strictly decrease degree in the unknowns. They give a unique remainder with exponents at most two. For example the monic relations have relatively prime leading monomials in a degree order on the unknowns. Equivalently the two possible first reductions on distinct cubes have the common next expansion obtained by replacing both. No division in the data is required and reduction commutes with specialization.

For a polynomial $F$ define
$$
\mathcal L_B(F)=(-1)^a
\left[\prod_{j=1}^a u_j^2\right]\operatorname{rem}_B F,\qquad
C(B)=\prod_i (\det B_i)^{n_i}.
$$
At the stated $B$ one has the summation identity
$$
\mathcal L_B(F)=C(B)^{-1}\sum_{U\ \text{satisfying (1)}} F(U). \tag{2}
$$

Indeed for a point $U^0$ take the product of the polynomials $\Delta_{B_i}(u-u^0)$ over all columns. Its value is $C(B)$ there and zero at all other points. It already has individual degrees at most two, with coefficient $(-1)^a$ at the indicated monomial. These polynomials form a basis, since there are $3^a$ points and $3^a$ reduced monomials. Interpolation gives (2).

## Enforcing the visible tables

Let $w$ be the unmarked part of the target data. For each input column or pair of columns form the comparison error $d_e$ in its output space. For example a bilinear arrow $X_i\times X_j\to X_l$ gives the error
$$
w_e(U_i v,U_j v')-U_l x_e(v,v')
$$
on the indicated basis pair. Use $w_e-U_l x_e$ for a pin. At $w=gx$ every solution of (1) has the form $U_i=g_i M_i$ for ternary matrices $M_i$, and $d_e$ is $g_l$ times a ternary vector, including when some $M_i$ is singular. Hence the indicator applies separately to **every** error.

Set
$$
F=\prod_i \det(U_i)^2 \ \prod_e \Delta_{B_{\mathrm{out}(e)}}(d_e).
$$
Its only nonzero contributions are at invertible solutions comparing $x$ to $w$. These are precisely $U=g h$ for $h\in H=\operatorname{Aut}_k(x)$. The nonzero value is independent of $h$, namely
$$
C_1(B)=\prod_i\det B_i\ \prod_e\det B_{\mathrm{out}(e)},
$$
because $\det(g_i M_i)^2=\det B_i$ for an invertible ternary $M_i$.

Choose
$$
L(U)=\prod_{j=1}^a (1-(u_j-I_j)^2)
$$
with $I_j$ the entries of the identity tuple. Put
$$
Q=\mathcal L_B(LF),\qquad P=\mathcal L_B(LF\chi(U)).
$$
Equation (2) proves the character identity since every $h\in H$ has positive sign. At $\tilde x$ the factor $L$ selects precisely the identity, so $Q(\tilde x)=1$ even when $3\mid |H|$. For rigid comparisons take $L=1$ instead. Then $Q=C_1(B)/C(B)$ everywhere on the orbit and replacing $\chi(U)$ by a single entry gives the corresponding entry of $g$ after division by $Q$. This uses only **rational** rigidity of the initial diagram.

Give every unknown entry weight $1/2$ and every variable data entry (including $B$) weight one, with the source fixed. Cube replacements preserve this weight exactly. A pin error has weight at most one, a linear error at most $3/2$, and a bilinear error at most two. Thus the determinant indicators together cost at most $2c_0+3c_1+4c_2$. Invertibility costs $b$ and the weight $L$ costs $a$. Extraction removes $a$. This gives $\deg Q\le b+2c_0+3c_1+4c_2$ and the asserted numerator bound by adding half the degree of $\chi$ and rounding down. With $L=1$ subtract $a$ from the bounds. In particular with trivial rational stabilizer $Q$ is a unit at every translated point and inserting a single matrix entry costs only half a unit before rounding.

As a separate consequence, if $3\nmid |H|$ then
$$
a\le b+c_0+c_1+2c_2 .
$$
Indeed at $w=x,B=I$ the extraction on $F$ alone equals $|H|\bmod 3$. The degree in the unknowns alone is at most twice the right side, since now all table entries are fixed. Reduction cannot increase it and nonvanishing requires degree at least $2a$. This condition applies also with a nontrivial sign on $H$, since no sign factor was used.

The [circuit sign test](twenty-geometry.md) would apply to $P/Q$ on this enlarged orbit if suitable short circuits for the output polynomials were available. A low total degree alone gives no such bound in a growing number of variables. Nor does an equation on a high-codimension orbit automatically give a low-degree separating projection onto a hypersurface.

## What would suffice without the fixed-sign promise

At a ternary target take $B=I$ and introduce independent parameters $z_{j,\alpha}$, $\alpha\in k$. In place of $L$ use
$$
L_z(U)=\prod_{j=1}^a \left(\sum_{\alpha\in k} z_{j,\alpha}(1-(u_j-\alpha)^2)\right).
$$
Multiply $F$ by the desired sign filters. For determinant products $\chi_l$ and signs $\eta_l$, use
$$
\prod_l \frac{1+\eta_l\chi_l(U)}{2}
$$
where division by two is taken in the ground field. On invertible ternary matrices this is the joint indicator. Formula (2) now gives exactly
$$
\sum_{\substack{U: \,x\to w\\ \chi_l(U)=\eta_l\ \forall l}}
\prod_j z_{j,U_j}.
$$
Distinct comparisons contribute distinct monomials, with no cancellation. Nonvanishing as a polynomial is exactly the signed existence test, even if three divides every nonempty fiber size. If the indicated coefficient could be evaluated efficiently at arbitrary extension-field parameter values, the polynomial root bound over a field of size at least $3\max(1,a)$ would give a bounded-error decision by random specialization. For a rigid feasible comparison, even **unweighted** evaluation with one matrix entry inserted would already read that entry deterministically.

The extraction acts on a product with a polynomial-size circuit. Its reduced monomial space, however, has dimension $3^a$. A direct table implementation is exponential. The formula gives an explicit remaining coefficient problem and no general fast solver for it.

## Why the two earlier lower bounds do not settle this approach

The [growing rigid example](twenty-obstruction.md) forces exponential separating degree on the original geometric data. The present polynomial uses additional moving coordinates $B_i$. In particular scaling a tower vertex by $tI$ now contributes $t^2 I$ on its Frobenius datum. Those entries are no longer linear in the independent successive tower ratios used in the lower bound. The augmented polynomial therefore does not specialize to a separating equation of the same degree on the old orbit.

The other lower bound concerns low-degree deductions in the transporter variables. This construction uses products involving all constraints and extracts a single coefficient of degree $2a$ in the unknowns after reduction. Even though the resulting polynomial in the data has polynomial degree, it does not give a bounded-degree derivation of any entry assignment. The different roles of the data and the unknowns are essential.
