# Universal rank-two witnesses in the binary Tensor Game

A certificate for a short binary cube decomposition can contain a four-column block with a common marker vector. We ask which data planes can occur in such a block. On the family constructed here, even when one shortest decomposition is supplied, counting the possible planes with a specified normalization is #P-complete under polynomial-time metric reductions. The count concerns distinct planes, irrespective of how often they occur or how many completions they admit.

The construction combines a matrix construction proved below, with the four marker choices and Theorem 6.1 of [Obozov et al., *NP-hardness of T+CNOT circuit optimisation and the binary Tensor Game*](https://hexagonmath.org/2612.02107v1). The latter paper cites [Ganz, *Complex Tensor Border Rank Is NP-Hard*](https://hexagonmath.org/2612.02001v1). We use the algebraic lower bound of Obozov et al. as an input throughout.

## Statement

Let $Z$ be any affine scheme given by finitely many arithmetic circuit equations over $\mathbb F_2$. In polynomial time we construct a binary signature tensor $S$ with $d$ independent alternating marker slices spanning $U$, and two specified data indices $p,q$. Entries involving two or more markers vanish. Put $\tau(L)=L_{pq}$. Then

1. The subscheme of $U$ defined by $\tau=1$ and the four-index Pfaffians is isomorphic to $Z\times\mathbb A^2$. Fixing the two extra coordinates to zero gives precisely $Z$.
2. The minimum number of symmetric binary cubes is at least $4d$. Any binary point of $Z$ gives a decomposition of that length. Equality implies $Z$ has a point over some extension field.
3. Every binary point of the entire chart in part 1 occurs as the alternating matrix of a four-column block in a shortest decomposition. Conversely, every such block at length $4d$ with $\tau=1$ gives a point of the chart. No partition of the remaining columns is required.

The Pfaffians specify the decomposable alternating locus scheme-theoretically on this chart. Using all order-three minors in their place is unnecessary. We distinguish field extensions in part 2 because the lower-bound theorem produces an extension-field basis.

## A matrix space with a prescribed chart

Introduce a wire for each variable and gate. Write equations for addition, multiplication, constants and output tests, so that the extra wires are uniquely determined over any commutative $\mathbb F_2$-algebra. Use two copies of the coordinates $0,u$ and the wires, one for rows and one for columns. On the ordinary submatrix indexed by $u$ and the wires, take linear forms $B_h$ as follows.

* Include $M_{lu}+M_{ul}$ for each wire $l$.
* For each gate or test, move all terms to one side and replace $1,x_l,x_lx_k$ by $M_{uu},M_{lu},M_{lk}$ respectively.

Give every form a fresh slack index $h$ on both sides. Define $W$ by the equations

$$
 M_{u0}=M_{0u}=M_{00},\qquad
 M_{h0}=M_{0h}=0,\qquad M_{hh}=B_h(M).
$$

Write $D=E_{00}+E_{u0}+E_{0u}$ and $W_0=\ker(M_{00}|_W)$. A basis of $W_0$ consists of all free coordinate units outside the ordinary submatrix, excluding the pivot, forced entries and slack diagonals, together with

$$
 (e_l+p_{lk})(e_k+p_{lk})^t,\qquad
 p_{lk}=\sum_{h \mid [M_{lk}]B_h=1} e_h
$$

for every ordinary pair $l,k$. The vectors in the two factors use their respective index sets. These matrices satisfy the equations. Eliminate ordinary entries first, after which the slack diagonals vanish and only free units remain. This proves the basis assertion over every base algebra. Adjoining $D$ gives a basis of $W$.

The rank-one chart at $M_{00}=1$ has $M=xy^t$ uniquely, with $x_0=y_0=1$, by the minors through the pivot. The two unit coordinates are one, all slack coordinates vanish and the wire coordinates coincide. The slack diagonal equations give exactly the circuit. Conversely every solution gives this matrix. The operations are polynomial even on rings with nilpotents.

## Four choices and the entire Pfaffian chart

Embed a rectangular matrix as the alternating matrix with off-diagonal blocks $M,M^t$ and zero diagonal blocks. Denote this embedding by $J$. Write $p,q$ for the row and column copies of zero. Enlarge the data space by four coordinates with unit vectors $a_0,a_1,b_0,b_1$. Write $r\wedge s=rs^t+sr^t$.

Take a list $H$ consisting of the embedded basis of $W_0$ and the coordinate wedges between a nonpivot old row and a $b$ coordinate or a nonpivot old column and an $a$ coordinate. These are independent decomposable matrices. Adjoin the four matrices

$$
 Q_{ij}=J(D)+a_i\wedge b_j+a_i\wedge e_q+e_p\wedge b_j,\qquad i,j\in\{0,1\}.
$$

This is an independent list spanning $U$, as the four tag entries read off its last four coefficients. Use this list as the $d$ marker slices. If private entries are needed, change the marker basis by Gaussian elimination to obtain an identity minor. The invertible binary change affects only the marker components of cube vectors, preserving every data plane and length. It also preserves the vanishing entries with multiple markers.

On $\tau=1$, the Pfaffians through $p,q$ give $L=r\wedge s$ with $r=L_{*,q}$ and $s=L_{*,p}$. Conversely this expression kills every four-index Pfaffian. The old coordinates of $r,s$ lie on the row and column sides respectively and give the preceding normalized pair $x,y$. Write $c_{ij}$ for the coefficients of the four $Q_{ij}$. They sum to one by the pivot condition. Reading columns $q,p$ gives

$$
 r=x+\sum_i A_i a_i,\quad s=y+\sum_j F_j b_j,\quad
 A_i=\sum_j c_{ij},\quad F_j=\sum_i c_{ij}.
$$

Reading the tag entries now forces $c_{ij}=A_iF_j$. Conversely choose $A_1,F_1$ arbitrarily, and set $A_0=1+A_1,F_0=1+F_1$. With these coefficients the indicated wedge belongs to $U$ because its difference from $\sum c_{ij}Q_{ij}$ belongs to the span of $H$. These inverse polynomial formulas prove part 1. The pivot-to-tag entries in $Q_{ij}$ remove a possible rescaling ambiguity.

## Completing a selected plane

For a common nonzero marker vector $\eta$ and data vectors $t,r,s$, a block consists of the four columns

$$
 (\eta,t+\alpha r+\beta s),\qquad \alpha,\beta\in\mathbb F_2.
$$

Its cubes contribute $\eta_\mu(r\wedge s)$ at marker $\mu$ and zero on entries with two or more markers. Denote the data contribution by $C(t;r,s)$. Summation over the two bits gives

$$
 C(t;r,s)+C(0;r,s)=\Delta(r\wedge s,t),\qquad
 \Delta(L,t)_{ijk}=L_{ij}t_k+L_{jk}t_i+L_{ki}t_j.
$$

The expression $\Delta(r\wedge s,t)$ is symmetric in the three vectors. For each $P\in H$ fix the displayed coordinate or outer-product factorization $P=r_P\wedge s_P$. With $a=a_0+a_1$, $b=b_0+b_1$, prescribe the data part of $S$ to be

$$
 \sum_{P\in H} C(0;r_P,s_P)+C(e_p+e_q+a_0+b_0;a,b).
$$

This specifies a signature tensor even for an empty scheme. Its data part is a sum of binary cubes and its mixed repeated-index conditions hold by alternation.

Given a binary solution, replace all four $Q_{ij}$ by $L_{ij}=(x+a_i)\wedge(y+b_j)$. Their differences from the original slices are in the span of $H$. This basis change gives one block per basis element by taking as marker components the coefficients of that element in the original slices. The coefficients form an invertible matrix. Initially use zero translations. In the four distinguished blocks, terms involving only $x+a_i$ or only $y+b_j$ cancel in pairs. Their total data contribution is therefore $C(x+y+a_0+b_0;a,b)$.

The excess is $\Delta(a\wedge b,h)$ for $h=x+y+e_p+e_q$. Split $h=h_R+h_C$ into row and column parts. Neither has a pivot component. Thus

$$
 \Delta(a\wedge b,h)=\Delta(h_R\wedge b,a)+\Delta(h_C\wedge a,b).
$$

Expand both wedges in the coordinate part of $H$. Translate each contributing block by $a$ for the first expansion or $b$ for the second. This cancels the excess, completing the decomposition. Every binary pair of tag parameters selects one of the four distinguished blocks.

Theorem 6.1 of Obozov et al. gives the lower bound and, at equality, a rank-two basis over some extension. Since $\tau$ is nonzero on $U$, at least one basis element has nonzero pivot. Scaling it to one gives the required point. For the converse in part 3, suppose a block occurs anywhere among $4d$ columns. Delete its columns. The residual tensor still vanishes on multiple markers and has alternating marker slices. If these remained independent, the same lower bound after changing marker basis would require at least $4d$ residual columns. Hence a nonzero combination vanishes after deletion. Before deletion that combination was nonzero, so it equals the block wedge over the binary field. This proves membership in $U$ without any structure theorem on the other columns.

## Counting with an optimum supplied

For a Boolean formula $f$ on $n$ bits, use equations $z^2=z$ on the input bits and a selector bit $s$. Impose $s(1+f)=0$ and $(1+s)z=0$ for every original bit. Use the usual Boolean arithmetic circuit over the binary field. There is one default solution with $s=0$, and the remaining solutions are the satisfying assignments with $s=1$. Gate wires have unique values. The default supplies an explicit shortest decomposition.

On the constructed family, count distinct planes occurring in a block of some shortest decomposition with $\tau=1$ and $A_1=F_1=0$. A binary plane has a unique nonzero exterior square, since every invertible binary two-by-two matrix has determinant one. The plane and its wedge determine each other. By parts 1 and 3 the count is exactly $1+\#\mathrm{SAT}(f)$. Membership in #P on this family follows by guessing the matrix entries once and testing the linear equations and Pfaffians. Equivalently this polynomial witness test defines a total #P function agreeing with the count on the promised inputs. Removing the two tag conditions multiplies the count by four. This proves the claimed metric hardness. It leaves open the count of full shortest decompositions.

Omitting the default branch gives the direct decision reduction since a bit satisfying $z^2=z$ in any extension field is still binary. For circuits without Boolean equations the chart retains infinitesimal information, for example $z^m=0$ gives a factor of length $m$ at zero, while the binary point count stays one.
