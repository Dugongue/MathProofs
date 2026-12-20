# A sparse integer tensor with two private inputs

We give the implementation of [the exchange theorem](Exchange.md). The arithmetic switch, matrix anchor, path construction and parity recovery adapt [Undecidable integral tensor rank with one variable entry, Sections 4–7](https://hexagonmath.org/pdf/2612.02756v1). The changes important here are the asymmetric input coordinates, additional constant row and column, and a gate arrangement that isolates all private dependence on the easy branch.

## Stored variables

The public register $e$ is an external integer. For each internal integer unknown $q$ (including $s,u,v,w$) use four coordinates $Q,B,C,D'$ with

$$
 B^2+C^2+{D'}^2=8+7Q^2 .
$$

Every integer lifts with $Q=2q$. Indeed $2+7q^2$ is 1, 2 or 6 modulo 8, so use twice a three-square representation by Legendre's theorem. Conversely at every rational solution the four coordinates lie in $2\mathbb Z_{(2)}$, where denominators in $\mathbb Z_{(2)}$ are odd. A sum of three rational squares integral at 2 has all roots integral at 2, since clearing a minimal positive power of 2 would give a sum divisible by four with an odd root. Such a sum cannot be 7 modulo 8. If $q=Q/2$ were nonintegral at 2, dividing the halved equation by $q^2$ would give that impossible residue. The assertion follows by applying the root statement to the halved coordinates.

Introduce a switch with coordinates $h,Y,B',C',D''$ satisfying

$$
 h^2=2h,\qquad {B'}^2+{C'}^2+{D''}^2=-17Y^2+16hY-2h^2 .
$$

If $h=0$ all five vanish over the rationals. At $h=2$, dividing by four gives $L(z)=-17z^2+16z-2$ for $z=Y/2$. Dividing again by $z^2$ excludes negative 2-adic valuation as above. All coordinates again belong to $2\mathbb Z_{(2)}$. For integral coordinates $z$ would be an integer, impossible since $L$ is negative outside $(0,1)$. Thus $h=0$ integrally.

Over $\mathbb Z[1/p]$ for odd $p$ one can instead set $h=2$. At 3 and 5 take $(Y,B',C',D'')=(2,4,6,0)/p$. For $p\ge7$ put $c=(p-1)/2$. The integer $p^2 L(c/p)=(7p^2+2p-17)/4$ is positive and congruent to 2, 5 or 6 modulo 8. Use $Y=2c/p$ and twice the three roots of a three-square representation divided by $p$.

Multiply each arithmetic residual of the exchange theorem by $2-h$ after clearing the fixed denominators from halved variables. Leave the stored-variable quadratics and switch constraints alone. Write the two private residuals before switch multiplication as $U-(2-S_0)x$ and $V-(2-S_0)y$, where $S_0,U,V$ store $s,u,v$. No other computation uses $x,y$. Integral correctness follows above. For the alternative switch always set $s=1,u=v=0,w=0$, with fixed integral lifts. All ordinary circuit wire values are then independent of $x,y$, even though the inactive branch need not be a certificate for $e$.

## Coordinates and circuits

We describe linear conditions on a matrix $M$. Prescribe the six cells other than the pivot of
$$
 D=E_{00}+E_{ab}+E_{Zb}+E_{0H}+xE_{Lb}+yE_{0R}+eE_{0J}
$$
to equal the respective coefficients times $M_{00}$. Row labels and column labels are separate. The anchor equations on fresh labels are

$$
 M_{a0}=M_{0u_0},\quad M_{0b}=M_{v_00},\quad M_{w_00}=M_{v_0u_0},\quad
 M_{v_0 b}=M_{w_0 b},\quad M_{d0}=M_{a u_0},\quad M_{0f}=M_{d u_0}.
$$

Here $v_0,w_0$ denote individual row labels. For a normalized simple matrix $\alpha\beta^t$ with both zeroth coordinates 1, $\alpha_a\beta_b=1$, $\beta_{u_0}=\alpha_a$, $\alpha_{v_0}=\beta_b$ and $\alpha_{w_0}=1$. The fourth equation now gives $\alpha_{v_0}=1$. Consequently all anchor coordinates equal 1. This also forces $\alpha_Z=\beta_H=1$, $\alpha_L=x,\beta_R=y,\beta_J=e$.

Give each ordinary wire a fresh row and column $\ell$ tied by $M_{\ell0}=M_{0\ell}$. Its value is available at four linear cells $(\ell,u_0),(\ell,f),(a,\ell),(d,\ell)$. Supply the unit and public input via $M_{df}$ and $M_{aJ}$. Use sums, differences, copies, products and zero tests. A product uses the intersection of its two operand wires, with just two exceptions. The private products use $(L,\ell)$ and $(\ell',R)$ with fresh copies of $2-S_0$. The private labels have no opposite copies. Neither $Z$ nor $H$ occurs in any gate.

Use a chain of copies from each defining wire, one distinct copy per operand occurrence. Even squares use different copies. A wire needs at most one linear cell for its definition, one for a next copy and one for a use, apart from its zeroth tie. This ensures disjoint supports for the signed equations. For later use choose $K\ge2$ bounding the degrees of all circuit wires in the stored and switch variables, treating external inputs as coefficients. Append powers of $Y$ through $K$ and terminal copies $i,j,j'$ carrying $Y^K,Y^K,Y^{K-1}$, respectively. Never use them as operands. Cells $(i,j),(i,j')$ remain free.

## Converting constraints into slices

Within each signed equation join successive cells by fresh slack cells so neighboring cells share a nonzero row or column, with alternating signs giving the desired equation. For successive nonzero columns $j_1,j_2$ insert $(s,j_1),(s,t),(s',t),(s',j_2)$ with fresh slack indices. If both columns are zero transpose this rule. For a nonzero column $j_1$ followed by column zero in row $i_2$, insert $(s,j_1),(s,t),(i_2,t)$. Reverse for the other direction. To adjust parity insert an extra slack row along a vertical step or a slack column along a horizontal step. Impose zeros at $(s,0),(0,t)$ for every slack row and column. Reserve an additional such row and column used in no path. On normalized simple matrices every slack factor coordinate is zero.

Use $D$, every free cell unit and the two-cell sum for each consecutive edge in each path as slices. Each slice after $D$ is simple. These form a split basis over any commutative ring. The pivot reads the coefficient of $D$. Free cells give their own coefficients. For a path with entries $m_l$ the edge coefficients are obtained by $c_0=0,c_l=m_l-c_{l-1}$ up to the penultimate position. The last position is exactly the alternating constraint. This also shows that the left inverse is independent of the input. In particular a normalized solution replaces $D$ by a simple matrix by a triangular basis change.

## The recovery lemma

Over the rationals, holding one factor of a normalized simple solution fixed forces the other factor up to a multiple. In detail, if $z\beta^t$ belongs to the span, the slack equations kill the slack entries of $z$. The exceptional cells force $z_a=z_Z=z_0$ and $z_L=x z_0$. The anchor equations then give the remaining left anchors equal to $z_0$. Every tied wire is determined by its zeroth tie. The same argument for $\alpha z^t$ uses the exceptional cells to fix $z_b,z_H,z_R,z_J$, then the anchors and ties. Thus the one-sided private variables introduce no extra freedom.

In a grouped product normalize at the all-zero pivot. Freezing all but one slot at zero gives the normalized single-slot solutions. Keeping the other column indices zero but allowing the other row indices to vary, the preceding uniqueness forces each left vector in the chosen slot to be its normalized one times its zeroth coordinate. Iterate to factor the full left vector into slot vectors. Transposing gives the right factorization.

Every normalized rational solution is integral at 2 with its residue determined by the external inputs. Indeed all stored coordinates and switch coordinates are even at 2, all wire values are polynomial in them and the external integers, and the slack coordinates vanish. Grouped normalized solutions inherit the same property by factorization.

At width equal to the number of slices, an integral spanning list is an integral basis. The matrix of vectorized slices factors through the announced outer products by a square coefficient matrix. Applying the integral left inverse gives a left inverse of that square matrix, making it unimodular. A nonzero even pivot in the resulting basis would make its entire column zero modulo 2 by normalization. Two odd pivots would produce equal columns modulo 2. Consequently exactly one pivot is nonzero and its value is a sign because the pivot functional is primitive. Its two factors normalize integrally. The stored output coordinates on both sides, read with all other indices zero in products, give the original integer variables after division by two.