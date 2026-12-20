# Split slices and unique recovery

We implement the [arithmetic system](Arithmetic.md). Use distinct row labels $L_j$ and column labels $R_j$ for Alice's and Bob's inputs. Use column labels $J_j$ for the fixed list of public entries $c_j$ (code, test parameters, activation bit and auxiliary prime). Write $f_i$ for coordinate vectors. The first slice is
$$
 D=f_0(f_0+f_H+\sum_j y_j f_{R_j}+\sum_j c_j f_{J_j})^t
 +(f_a+f_Z+\sum_j x_j f_{L_j}) f_b^t.
$$
This already splits as two separated simple matrices. Require every indicated position other than $(0,0)$ to equal its coefficient times the pivot $M_{00}$ in a matrix $M$. Positions remain prescribed at zero values of the parameters too. In this section normalization means a simple matrix with pivot one, factored with both initial coordinates one. The anchor equations on fresh labels are

$$
 M_{a0}=M_{0u_0},\quad M_{0b}=M_{v_0,0},\quad M_{w_0,0}=M_{v_0u_0},\quad
 M_{v_0 b}=M_{w_0 b},\quad M_{d0}=M_{a u_0},\quad M_{0f}=M_{d u_0}.
$$

Here $v_0,w_0$ denote individual row labels. For a normalized simple matrix $\alpha\beta^t$ with both zeroth coordinates 1, $\alpha_a\beta_b=1$, $\beta_{u_0}=\alpha_a$, $\alpha_{v_0}=\beta_b$ and $\alpha_{w_0}=1$. The fourth equation now gives $\alpha_{v_0}=1$. Consequently all anchor coordinates equal 1. This also forces $\alpha_Z=\beta_H=1$, $\alpha_{L_j}=x_j,\beta_{R_j}=y_j,\beta_{J_j}=c_j$.

Give each ordinary wire a fresh row and column $\ell$ tied by $M_{\ell0}=M_{0\ell}$. Its value is available at four linear cells $(\ell,u_0),(\ell,f),(a,\ell),(d,\ell)$. Supply the unit and public entries via $M_{df}$ and $M_{aJ_j}$. Use sums, differences, copies, products and zero tests. A product uses the intersection of two operand wires. For the equations on the two output vectors use one signed equation per component as above. Use cells $(L_j,\ell)$ and $(\ell',R_j)$ for the corresponding products with stored matrix entries, with distinct operand copies. Private labels have no opposite copies. Neither $Z$ nor $H$ occurs in any gate.

Use a chain of copies from each defining wire, one distinct copy per operand occurrence. Even squares use different copies. A wire needs at most one linear cell for its definition, one for a next copy and one for a use, apart from its zeroth tie. Thus the signed equations have disjoint supports. Take $K\ge2$ bounding the total degree of all computed wires in the stored variables, with external parameters as coefficients. Append powers of $qT_1$ and $qT_2$ through $K$ and terminal copies $i,j,j'$ carrying $(qT_1)^K,(qT_1)^K,(qT_2)^K$, respectively. Never use those copies as operands. Cells $(i,j),(i,j')$ remain free.

## Converting constraints into slices

Within each signed equation join successive cells by fresh slack cells so neighboring cells share a nonzero row or column, with alternating signs giving the desired equation. For successive nonzero columns $j_1,j_2$ insert $(s,j_1),(s,t),(s',t),(s',j_2)$ with fresh slack indices. If both columns are zero transpose this rule. For a nonzero column $j_1$ followed by column zero in row $i_2$, insert $(s,j_1),(s,t),(i_2,t)$. Reverse for the other direction. To adjust parity insert an extra slack row along a vertical step or a slack column along a horizontal step. Impose zeros at $(s,0),(0,t)$ for every slack row and column. Reserve an additional such row and column used in no path. On normalized simple matrices every slack factor coordinate is zero.

Use $D$, every free cell unit and the two-cell sum for each consecutive edge in each path as slices. Each slice after $D$ is simple. These form a split basis over any commutative ring. The pivot reads the coefficient of $D$. Free cells give their own coefficients. For a path with entries $m_l$ the edge coefficients are obtained by $c_0=0,c_l=m_l-c_{l-1}$ up to the penultimate position. The last position is exactly the alternating constraint. This also shows that the left inverse is independent of the input. In particular a normalized solution replaces $D$ by a simple matrix by a triangular basis change.

## The recovery lemma

Over the rationals, holding one factor of a normalized simple solution fixed forces the other factor up to a multiple. In detail, if $z\beta^t$ belongs to the span, the slack equations kill the slack entries of $z$. The exceptional cells force $z_a=z_Z=z_0$ and $z_{L_j}=x_j z_0$. The anchor equations then give the remaining left anchors equal to $z_0$. Every tied wire is determined by its zeroth tie. The same argument for $\alpha z^t$ uses the exceptional cells to fix $z_b,z_H,z_{R_j},z_{J_j}$, then the anchors and ties. Thus the one-sided private variables introduce no extra freedom.

In a grouped product normalize at the all-zero pivot. Freezing all but one slot at zero gives the normalized single-slot solutions. Keeping the other column indices zero but allowing the other row indices to vary, the preceding uniqueness forces each left vector in the chosen slot to be its normalized one times its zeroth coordinate. Iterate to factor the full left vector into slot vectors. Transposing gives the right factorization.

At fixed inputs every normalized rational matrix in the span is integral at $q$ with residue depending only on those inputs. All stored coordinates vanish modulo $q$, all other wire values are polynomials in them and the external integers, and slack coordinates vanish. Grouped products with common $q$ inherit the same property by the factorization.

At width equal to the number of grouped slices over $D_U$ a successful list is a basis. Indeed the matrix of vectorized slices factors through the announced outer products by a square coefficient matrix. Applying the split left inverse gives a left inverse of that square matrix, making it invertible. Consequently the announced columns belong to the span and are linearly independent even after reduction modulo any noninverted prime.

Suppose $q\notin U$. A nonzero pivot divisible by $q$ gives an entire column vanishing modulo $q$ by normalization. Two pivots nonzero modulo $q$ give proportional columns modulo $q$. Thus exactly one pivot is nonzero since some column must supply the pivot of the first slice. It is a unit of $D_U$ because the pivots generate the unit ideal. Both zeroth coordinates of this pair are units. Divide each factor by its own zeroth coordinate. Reading off a slot by fixing the other indices at zero recovers all tied stored values, with the same results from either factor. By the arithmetic tests, when $U\subseteq S$ this recovers admissible matrices $A,B$ and outputs $Ax,By$.

Conversely on a chosen admissible pair use fixed witnesses for it, and choose the witnesses for each shared output as a function of that output. The intended normalized factors then have constant tied coordinates for fixed shared products. The only remaining private dependence is through the $L_j$ and $R_j$ coordinates themselves.
