# Verification of the sparse construction used for the rank arguments

This appendix supplies the details of the representation used in [the specialization theorem](Rank.md) and [the universal family](UniversalRank.md). The arithmetic switch, anchor, slice paths and parity argument are from [Undecidable integral tensor rank with one variable entry, Sections 4–7](https://hexagonmath.org/pdf/2612.02756v1). We explain them for a polynomial parameter and an optional second external input. The additional polynomial basis argument is in [OneExtra](OneExtra.md).

## Arithmetic

Start with an integer polynomial $f(e,m,x)$, omitting $e$ when unnecessary. Store each internal variable $x_i$ as $X_i$ and three more coordinates satisfying

$$
 B_i^2+C_i^2+D_i^2=8+7X_i^2.
$$

For any integer $x_i$ take $X_i=2x_i$ and twice a three-square representation of $2+7x_i^2$. This number is 1, 2 or 6 modulo 8, so Legendre's three-square theorem applies. Conversely any rational solution has all four coordinates in $2\mathbb Z_{(2)}$. Indeed three rational squares with sum integral at 2 have roots integral at 2, since clearing a minimal positive power of 2 would give a sum of three squares divisible by four with an odd root. Such a sum of integral-at-2 squares cannot be 7 modulo 8. If $x=X_i/2$ is not integral at 2, dividing $2+7x^2$ by $x^2$ would give exactly that forbidden residue. Now apply the root assertion to the three halved coordinates.

Introduce $H,Y,U,V,W$ with

$$
 H^2=2H,\qquad U^2+V^2+W^2=-17Y^2+16HY-2H^2.
$$

At $H=0$ the rational solution is zero. At $H=2$ put $z=Y/2$. The sum of the three halved squares is $L(z)=-17z^2+16z-2$. The same division by $z^2$ excludes negative 2-adic valuation. Thus all stored switch coordinates are again in $2\mathbb Z_{(2)}$. An integral solution would require integral $z$, impossible since $L(z)<0$ outside $(0,1)$. Require

$$
 (2-H)\,2^h f(e,m,X/2)=0
$$

with $h$ large enough to make this an integer polynomial. Integral solutions recover exactly the original witnesses and every original witness lifts.

For odd $p$ the alternative $H=2$ exists over $\mathbb Z[1/p]$. At 3 and 5 take $(Y,U,V,W)=(2,4,6,0)/p$. Otherwise set $c=(p-1)/2$. Then $4p^2 L(c/p)=7p^2+2p-17>0$, and $p^2 L(c/p)$ is 2, 5 or 6 modulo 8. Represent it by three squares and multiply their roots by $2/p$, taking $Y=2c/p$. Choose the internal $X_i$ zero with triples $(2,2,0)$. This solution works identically in both parameters.

## Encoding simple matrices

Use matrix indices with a distinguished 0 on both sides. Start the slice list with $E_{00}+mE_{ab}$ and require $M_{ab}=mM_{00}$. The six anchor equalities are

$$
 M_{a0}=M_{0u},\quad M_{0b}=M_{v0},\quad M_{w0}=M_{vu},
 \quad M_{vb}=M_{wb},\quad M_{d0}=M_{au},\quad M_{0f}=M_{du}.
$$

Here the column label $f$ is unrelated to the polynomial. For a simple matrix $xy^t$ normalized at $M_{00}=1$, normalize $x_0=y_0=1$. Over the rationals at $m\ne0$ one gets $x_v=y_b$, $x_w=x_v y_u=m$ and $x_v=x_w$ by cancellation of $y_b$. Thus $x_v=x_w=y_b=m$ and $x_a=x_d=y_u=y_f=1$. The displayed assignment also works at zero and over arbitrary rings.

Give each wire of a fixed arithmetic circuit a fresh row and column $\ell$ tied by $M_{\ell0}=M_{0\ell}$. Its common value can be read linearly in the cells $(\ell,u),(\ell,f),(a,\ell),(d,\ell)$. Read the external parameter and unit from $(v,f),(d,f)$ and tie them to their wires. For a second external input $e$ reserve $(\ell,u)$ of its own input wire and include $eE_{\ell u}$ in the exceptional slice, requiring $M_{\ell u}=eM_{00}$. Never use this reserved cell again. A multiplication uses the intersection of the two operand wires. Give each occurrence a distinct copy, including both operands of a square. Connect copies in chains, so each ordinary wire needs at most a defining occurrence, one next copy and one use, alongside its index-zero tie. This leaves enough linear cells. Each sum, difference, copy or zero test uses fresh linear cells. Consequently the remaining signed cell equations use distinct cells with coefficients $\pm1$.

Choose $K\ge2$ at least the total degree of every wire in the stored variables and external inputs. Append powers of $Y$ through $K$ and terminal copies $i,j,j'$ of $Y^K,Y^K,Y^{K-1}$, never using these copies as operands. Their two free cells $(i,j),(i,j')$ give $Y^{2K},Y^{2K-1}$. This does not raise the degree bound.

## A split basis

For each signed equation arrange its cells in a list. Insert extra cells so neighbors share a **nonzero** row or column and signs alternate to give the required original signs. Use fresh slack indices, setting $M_{s0}=M_{0t}=0$ for slack rows $s$ and columns $t$. For consecutive cells with nonzero columns $j,k$ insert $(s,j),(s,t),(s',t),(s',k)$ with fresh indices. For two zero columns transpose this rule. For a nonzero column $j$ followed by a zero column in row $i$ insert $(s,j),(s,t),(i,t)$. Reverse for the other case. Change parity when needed by inserting one further fresh slack row on a vertical step or a fresh slack column on a horizontal step. These cells are distinct even when the original columns agree. On normalized simple matrices the inserted entries vanish. Reserve one additional unused slack row and column with the same zero conditions.

Use the exceptional slice, all unconstrained free units, and the sum of each pair of neighboring units on each path. All but the exceptional slice are simple. These form a basis of the imposed linear space over every coefficient ring. The pivot reads the exceptional coefficient. Free cells read their own coefficients. On a path of length $l$ with entries $m_i$, the edge coefficients follow successively by $c_0=0,c_i=m_i-c_{i-1}$ for $i<l$, and the last coordinate is exactly the alternating constraint (zero for a singleton). In particular the coordinate map extends to a left inverse independent of the parameters. The reserved slack lines have free cells against every nonzero opposite index.

## Recovery at the bound

At $m\ne0$ the normalized simple matrices in this span recover exactly the circuit solutions over the rationals, and likewise over the integers. Holding one normalized factor fixed, every compatible other factor is a scalar multiple of its original value. Indeed for a left factor with zeroth coordinate $c$ the slack zeros eliminate its slack coordinates. The exceptional relation forces its $a$ coordinate to be $c$, the anchors give $v=w=mc,d=c$, and all wire ties force the remaining entries. For a right factor with zeroth coordinate $c$ one obtains $b=mc,u=f=c$ and the same wire conclusion.

In a grouped product of such spaces normalize at the tuple of zero indices. Freezing other slots at zero gives normalized simple matrices in each slot. Now allow arbitrary other row indices while keeping the other columns zero. The fixed right factor in the chosen slot forces the left vector to be its normalized one multiplied by its zeroth coordinate. Repeating in every slot factors the whole left vector, and the transpose argument factors the right one. This proves slot recovery when each external $m$ is nonzero.

Finally each normalized rational matrix is integral at 2 with residues fixed by the external inputs, by the arithmetic argument and polynomial circuit evaluation. This persists under products. At minimum length equal to the split flattening rank the matrix factors form an integral basis. A nonzero even pivot would give a zero column modulo 2, and two odd pivots would give identical columns there. Thus one column has nonzero pivot, necessarily a sign by primitivity. Its normalized integral entries recover the witnesses, with each output read as half a stored entry. This proves the recovery used in the height arguments. In the forward direction a normalized simple solution replaces the exceptional slice by a triangular basis change, also over polynomial rings.