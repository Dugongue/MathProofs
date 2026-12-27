# The unweighted Frobenius formula on one secant of a rigid orbit

The domain on which one learns the Frobenius formula (F) matters even for rigid inputs. We use its **specific** numerator and denominator with $L=1$, with the source fixed. At $B=I$ these are
$$
Q(w)=\sum_U F_w(U),\qquad P(w)=\sum_U \chi(U)F_w(U),
$$
summed over ternary matrices. Indeed reduction uses $u^3=u$ and the ternary sum on a reduced polynomial extracts the monomial of all squares with the prescribed sign. The factor $F_w$ includes squared determinants and, for each scalar comparison error $d$, the factor $1-d^2$. This polynomial convention applies even at extension-field data where the factors need not be indicators.

**Theorem.** Given a Boolean circuit, one can construct in polynomial size a geometrically rigid ternary source $x$ with linear arrows and pins only, every space of dimension at most four, and an explicit comparison to $y$ with negative determinant on a designated line. The marked points have $B=I$. On the secant
$$
w(t)=x+t(y-x)
$$
the value $P(w(i))/Q(w(i))$, where $i^2=-1$ in $\mathbb F_9$, determines the number of accepting inputs modulo three. The denominator is always nonzero there. The same is true of either polynomial evaluated separately. Both endpoints and their unique comparison are given explicitly. The system uses no external weight variables in the extraction.

Thus even restriction to a single line through two explicitly related orbit points can introduce general modular counting into evaluation. This does not imply a counting reduction to comparison on the orbit.

## Boolean constraints with a designated solution

Use a switch bit $h$. Require that either $h=0$ and all inputs are zero, or $h=1$ and the original circuit accepts. Use a circuit with AND and negation for this test. The first case is one known dummy solution. Require the final output to be true. All internal wires have unique values given the inputs and switch.

For each AND gate $z=x'\wedge y'$ impose exactly one true literal in each of
$$
(z,p,\neg x'),\qquad(z,q,\neg y'),\qquad(p,q,r)
$$
with fresh bits $p,q,r$. Indeed these require $p=x'-z,\ q=y'-z,\ p+q\le1$ as ordinary integers and $r=1-p-q$. They uniquely force the AND value and auxiliaries. Negations can be absorbed into literals. Fixed bits, including the required output, may be enforced individually. Let $d_j$ be the known dummy value of each bit.

Give each bit a line and use a further anchor line, indexed by $0$. Write their invertible ternary multipliers as $s_j,s_0$. Decode the bit by $s_j/s_0=(-1)^{\mathrm{bit}_j+d_j}$. A required fixed bit is already correct on the dummy solution, so impose $s_j=s_0$ by an identity arrow. For each triple choose signs $\epsilon_\ell$ so that $\epsilon_\ell s_{j_\ell}/s_0$ equals $-1$ for a true literal and $1$ for a false one. Then the equation
$$
\sum_{\ell=1}^3\epsilon_\ell s_{j_\ell}-s_0=0
$$
is precisely the exactly-one test. The possible sums of the three divided signs as ordinary integers are $3,1,-1,-3$, and only $1$ reduces to one.

## Realization on the line

For each triple take a separate four-space with basis
$$
v_1=e_1,\quad v_2=e_1+e_2,\quad v_3=e_1+e_3,\quad v_4=e_1+e_4.
$$
Include the three literal lines and the anchor by these four vectors in order, allowing repeated domains. Add eight copies of the pin
$$
\sum_{\ell=1}^3\epsilon_\ell v_\ell-v_4.
$$
Its first coordinate is zero by the dummy solution. Also add eight copies of the unit pin on every line. Finally add two more unit pins on the anchor and one more on the switch. Designate the determinant of the switch line.

This is $x$. Its stabilizer scheme is trivial, since the unit pins fix the lines and the inclusions fix every basis vector in each four-space over any coefficient algebra. Let $y$ be its translate by minus identity everywhere. The arrows stay fixed and every pin is negated. The marking $B=I$ also stays fixed. In characteristic three the line $w(t)$ therefore multiplies every pin by $1+t$ and preserves the arrows.

In the extraction at $t=i$, the arrows have ternary entries, so they enforce the exact line identifications and prescribe the four-space matrices in the displayed bases. All invertible tuples thus obtained have squared determinants one. Each triple pin contributes a ternary test on its first coordinate exactly imposing the indicated equation. On every other coordinate the source entry is $\pm1$ and the candidate image multiplies it by the relevant line sign. The corresponding factor, also for any unit pin, is
$$
p=1-i^2=-1\quad(s=1),\qquad q=1-(2+i)^2=1-i\quad(s=-1).
$$
Both are nonzero and their eighth powers are one. All groups of eight pins thus give exactly the required tests and no weights.

Only the three extra pins remain. Put $r=q/p=-1+i$, so $r^2=i$ and $r^4=-1$. Each satisfying Boolean assignment occurs once for each anchor sign. On the dummy assignment the switch sign equals the anchor sign. On the accepting assignments it is opposite. Writing $N$ for the accepting count in $\mathbb F_3$, this gives
$$
\begin{aligned}
Q(w(i))/p^3&=1+r^3+(r+r^2)N,\\
P(w(i))/p^3&=1-r^3+(r^2-r)N .
\end{aligned}
$$
The ratio $(r+r^2)/(1+r^3)=1-i$ lies outside the ground field, so the denominator never vanishes. The determinant of the displayed coefficient matrix is $2(r^5-r)\ne0$. This proves the theorem, including recovery from the ratio. Both slopes are nonzero.

## Consequences for interpolation

Any procedure giving polynomially many Taylor coefficients of this rational function at the source, through the sum of the available numerator and denominator degree bounds, suffices for the same counting task. Indeed $Q(x)=1$. Solve linearly for a matching fraction with constant denominator coefficient one and the given degree bounds. Cross multiplication gives a polynomial of degree at most the sum of the bounds vanishing to higher order, hence zero. Cancel common factors before evaluation. Even the full univariate Taylor problem at an explicitly known source can therefore be much stronger than evaluation on the orbit.

The example concerns transverse information. The arrow entries remain fixed and the pin direction is nonzero, while the tangent map to the Frobenius markings alone at identity is $A\mapsto -A$. Thus the line direction is outside the marked orbit tangent space. At $t=i$ the point is off the marked geometric orbit because $B=I$ forces a translating matrix to be ternary.

In fact the visible tables stay on the **unmarked** geometric orbit for every $t\ne-1$, via $(1+t)I$ everywhere. Replacing the fixed markings by $(1+t)^2 I$ gives a curve on the marked orbit with the same endpoints on which the ratio is simply $1+t$. The proof gives no obstruction to learning different formulas agreeing only on the orbit.

### The same secant inside one residue class

Lift the first secant formulas at $B=I$ to integer polynomials by using the same ternary representatives, lifting entries of the endpoints before interpolating and summing over the same representative grid. This is the plain sum, or equivalently the [corrected top coefficient](twentyone-arithmetic.md) without the sharpening powers. Its reduction modulo three is the secant polynomial above.

Let $D$ bound the degree of one such polynomial. Even access only at integer points $t=3^h j$ for $0\le j\le D$ suffices to recover its reduction, given precision $3^L$ with
$$
L>hD+v_3(D!).
$$
Indeed each Lagrange denominator divides $3^{hD}D!$ up to sign. Multiply the interpolation by this common denominator and divide out its three-part only after lifting to the stated precision. This determines the coefficients modulo three. Thus for any positive polynomially bounded $h$ the same counting reduction uses only tables congruent to the source modulo $3^h$ under this lift. It concerns the specified polynomial lift in a neighborhood of the source. It does not apply to the sharpened indicator that depends solely on residues.

## A straight tangent and curves of arbitrary finite contact

There is a second construction for the rigid denominator $Q$ and the rigid **matrix entry** readout. Evaluation at a single point of the straight tangent line already suffices for the same counting task. The direction comes from a square-zero shear. The visible tables stay on the unmarked orbit. The markings agree with the true translated markings through order two at the source. One can also use a polynomial curve of nonzero velocity with arbitrary prescribed finite contact at two known marked orbit points.

Use the same Boolean constraints. Now the variables $c_j,c_0$ will at first range over all of $\mathbb F_3$. Retain the homogeneous linear triple tests and fixed-bit identifications, with $c$ in place of $s$. For each variable including the anchor add two private variables $u_j,z_j$ and one row
$$
c_j+u_j+z_j=0 .
$$
All rows have coefficient sum zero in the ground field.

Double each line to a two-space. Double the four-space construction for each triple, and use its three-space version doubled for each private row. Concretely, for a row of length $l$ with coefficients $\beta_a=\pm1$, put $v_1=e_1$ and $v_a=e_1+e_a$ for $2\le a\le l$. Use doubled inclusions to $k^l\oplus k^l$ and 80 copies of the pin $(0,\sum_a \beta_a v_a)$. Double the fixed-bit identification arrows. On every doubled space include the operator $D(b,d)=(d,0)$ as an arrow. Use 80 copies of the pin $(0,1)$ on every doubled line, including the private ones. Give the private lines 40 additional copies each and the anchor and switch two and one additional copies respectively. This source is geometrically rigid. On a doubled line the unit pin and its image by $D$ give a basis, and the doubled inclusions span every row space.

Use the straight line on which the visible data are translated by $I+tD$ and the markings are $B(t)=I-tD$ on each space. All arrows are constant and the pins are linear in $t$. The true markings of $I+tD$ are $I+(t^3-t)D$, proving the second-order contact.

Choose a root $\delta$ of $p(X)=X^4+X^3-X+1$ in $\mathbb F_{81}$. The polynomial has no root in $\mathbb F_3$ and no quadratic factor. Indeed, a degree-two element has order four or eight. In the first case the polynomial evaluates to $X-1$ and in the second to $X^3-X$, both nonzero there. Thus $\delta$ has degree four. The norms of $\delta,\delta-1,\delta+1$ down to $\mathbb F_3$ are $p(0)=1$, $p(1)=-1$ and $p(-1)=-1$ respectively.

Choose $\gamma^3=-\delta$ in the same field and put $t_*=\gamma+\delta$. Since $\gamma^3-\gamma=-t_*$, the moving frame $G=I+\gamma D$ gives the chosen markings at $t_*$. All their determinants are one. By the summation identity of the Frobenius formula, sum over $U=GM$ for ternary tuples $M$. Squared determinants enforce invertibility. The unchanged arrows impose exactly their ternary equations on $M$, since $G$ commutes with them and every arrow error lies in the corresponding moving frame.

Commutation with $D$ gives $M=\left(\begin{smallmatrix}A&C\\0&A\end{smallmatrix}\right)$. The indicator $\Delta_B$ is the product of $1-d_j^2$ on the coordinates of each error $d$, since $B$ is triangular with diagonal one. The lower coordinates of the line pins force $A=1$ on those lines and hence $A=I$ on row spaces by inclusion. The upper right blocks on lines are now arbitrary ternary scalars $c$, subject to the identifications, and on each row $C v_a=c_a v_a$. For a pin $(0,v)$ the upper error becomes
$$
((t_*-\gamma)I-C)v=(\delta I-C)v .
$$
Thus the first coordinate of each row pin imposes exactly its homogeneous equation. All other upper coordinates use the factor $w(c)=1-(\delta-c)^2$, including for line pins. This is nonzero at every ternary $c$, so 80 copies remove these factors. Since $w(0)=-(\delta-1)(\delta+1)$ and $w(\pm1)=-\delta(\delta\pm1)$, taking norms gives $w(0)^{40}=1$ and $w(\pm1)^{40}=-1$.

Summing the additional weights over a private pair therefore gives
$$
\sum_{u\in k} w(u)^{40} w(-u-c)^{40}
=\begin{cases}0&c=0,\\-1&c\ne0.\end{cases}
$$
Indeed three equal unit contributions sum to zero at zero, and elsewhere the three terms are $-1,-1,1$. This forces all main scalars to be signs in the sum, with a known common factor $(-1)$ per private pair. Subtracting $\gamma$ from the upper right entry of the switch comparison gives exactly its scalar $c$. Write $P_{12}$ for the numerator for this entry, $m$ for the number of private pairs, $K=(-1)^m w(1)^3$ and $r=w(-1)/w(1)=(\delta-1)/(\delta+1)$. Summing over the anchor signs gives
$$
Q/K=1+r^3+(r+r^2)N,\qquad
(P_{12}-\gamma Q)/K=1-r^3+(r^2-r)N .
$$
The invertible fractional linear change from $\delta$ to $r$ preserves degree four over the ground field. Thus the cubic giving $Q/K$ cannot vanish, and its slope in $N$ is nonzero. The determinant $2(r^5-r)$ is nonzero since every fourth root of unity lies in $\mathbb F_9$. Consequently the denominator and the entry ratio separately determine the count.

The point $t_*$ also has degree four. If it belonged to $\mathbb F_9$, then $\gamma^9-\gamma=-t_*^3-t_*$ would belong to $\mathbb F_3$. Applying ninth powers and adding would give $0=\gamma^{81}-\gamma=2(\gamma^9-\gamma)$, impossible since $\delta=-\gamma^3$ has degree four.

Finally, for any prescribed order $d\ge1$ use the same visible data and choose markings
$$
I+\big(t^3-t+f(t)\big)D
$$
where $f$ vanishes through order $d$ at zero and one and takes value $-t_*^3$ at $t_*$. Such a ternary polynomial of degree at most $2d+5$ exists by the coprime moduli $t^{d+1},(t-1)^{d+1}$ and the degree-four minimal polynomial of $t_*$. This gives the same hard evaluation and the asserted contact at both rational endpoints. The pins have nonzero velocity. The curve leaves the marked orbit, so this still gives no hardness implication for exact orbit evaluation.

## A formal polynomial consequence

In a separate variation keep the eightfold groups at the indicated extension-field targets and omit the three extra pins. Instead use an additional unchanged unit pin on the anchor, forcing $s_0=1$. For each original input bit $j$ add one unit pin with target
$$
a_j=\frac{1+X_j}{1-X_j}.
$$
The two scalar factors for $s_j=1,-1$ are $-a_j(a_j+1)$ and $-a_j(a_j-1)$. Their ratio, second to first, is $X_j$. Since the dummy inputs are zero, the resulting unweighted canonical formulas are
$$
Q=K(1+Z),\qquad P=K(1-Z),\qquad
K=\prod_j -a_j(a_j+1),\qquad
Z=\sum_{\text{accepting inputs }b}\prod_{j:b_j=1} X_j.
$$
All identities hold in the rational function field. For the circuit testing one selected entry per row and per column of a square Boolean array, $Z$ is the permanent of the variable matrix. Thus a small circuit for these particular ambient formulas, even just their rational quotient, would give a small rational circuit for the permanent. For the quotient use $Z=(1-P/Q)/(1+P/Q)$.

Here is the specialization detail for arbitrary rational circuits, whose intermediate denominators could vanish on the entire substituted family. Work nonuniformly over the algebraic closure. Choose a constant point where every division is legal and the true denominator is nonzero. Use a line parameter $u$ going from that point at zero to the substituted data at one. Expand the circuit in $u$ through order twice a polynomial degree bound for its true numerator and denominator. Each inverse series uses its nonzero constant term and successive linear recurrences. Reconstruct a fraction by linear equations over the rational function field in the $X_j$ as above, using a nonzero maximal minor and hence polynomial circuit size. Remove all factors $u-1$ of the reconstructed denominator before evaluating. Their multiplicity can be chosen nonuniformly, and cross multiplication shows they divide the reconstructed numerator since the true denominator is nonzero at one in the function field. Finally remove divisions in the permanent circuit by expanding along a line from a regular constant center to the variable matrix and truncating through the matrix dimension, the degree of the permanent. This implication makes no assumption about permanent circuit lower bounds.

For these sources genuine rigid comparison is elementary from the original unit pins and inclusions. The difficulty isolated here belongs to the specified ambient extension of the orbit formula.
