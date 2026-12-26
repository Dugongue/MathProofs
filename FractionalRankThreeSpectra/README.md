# Fractional minimal rank three with arbitrary attainment sets

For a partial matrix $P$ over a field let $m_l(P)$ be the minimum rank of a completion after replacing each specified scalar $a$ by $aI_l$ and each hole by an independent unrestricted $l$ by $l$ matrix. Its fractional minimal rank is $\inf_{l\ge1}m_l(P)/l$.

**Theorem 1.** For every additive submonoid $S$ of the nonnegative integers there is a finite partial matrix with entries in $\{0,1,*\}$ and a specified identity of order three, such that over every field
$$
m_l(P)=3l+\mathbf 1_{\{l\notin S\}}\qquad(l\ge1).
$$
Thus even with fractional minimal rank three and uncertainty of one unit, every possible additive set of attaining sizes occurs. Additivity of the attaining set with zero adjoined follows by direct sums of completions.

**Theorem 2.** Given such a partial matrix, deciding whether any positive attaining size exists is undecidable over each fixed field, even with the further promise that the attaining sizes are empty or cofinite. The reduction has the same alternative over all fields.

For background see Grossmann and Woerdeman, [Fractional minimal rank](https://arxiv.org/abs/1710.07343), Section 5, and Shitov, [How hard is the tensor rank?](https://rxiv.org/pdf/2107.0049v2.pdf), on polynomial systems, rank-three completion and nonattainment. We use a rank-three encoding in which residuals of bounded rank can all be corrected by one extra dimension. The exact one-unit formula, its uniformity across fields and the decision problem are the focus here.

## 1. From equations to a partial zero-one matrix

Consider a finite system of noncommutative polynomial equations over the integers. Treat every equation as the vanishing of a residual. Suppose in each size $l$ there are assignments for which the rank of each residual is at most $c$, a fixed positive integer. We give a partial matrix $P$ with
$$
3l\le m_l(P)\le 3l+1,
$$
where equality on the left holds precisely in sizes admitting an exact solution.

Use named matrix variables for all intermediate products and sums, using addition to express subtraction and constants $I,0$. These operations can be imposed exactly on any assignment by evaluating the intermediate variables. For each final residual $Z$ introduce fresh variables $D_1,\ldots,D_c$, require $Z=D_1+\cdots+D_c$ by exact sums, and impose separate final tests $D_j=0$. Thus approximations as above can be arranged to satisfy all but the final tests exactly, with each tested matrix of rank at most one. Exact satisfaction of all tests recovers the original system.

### Coordinates

Prescribe the first three rows and columns at their intersection to be $I_3$. At rank $3l$ this forces a completion to have the form
$$
\begin{pmatrix}I_{3l}&V\\ U&UV\end{pmatrix}
$$
by elimination. An additional row means a triple of blocks in $U$ and an additional column means a triple in $V$. Their mutual entry is the ordered row-column product. A scalar zero or one in the description means that block is prescribed using the anchor rows or columns. Other symbols in triples indicate intended values to be enforced by the indicated mutual entries. No other entries are specified.

For each named variable $X$ take the row $(X,X,I)$ with just the last coordinate prescribed. Make its first two coordinates equal by requiring product zero with a common column $(I,-I,0)^{\mathsf T}$, where triples of column blocks are written vertically by convention without transposing individual blocks. The negative block is forced by prescribing the other two blocks and imposing zero product with the constant row $(I,I,0)$.

For each $X$ use columns
$$
A_X=(I,0,-X)^{\mathsf T},\qquad B_X=(0,I,-X)^{\mathsf T},
$$
prescribing the first two coordinates and requiring zero products with the variable row. Thus a fresh row with last coordinate $I$ can have first coordinate $X$ by a zero product with $A_X$, or second coordinate $X$ by a zero product with $B_X$. Use these rules also to impose equality of variables by testing a variable row against another variable's column. Constants $0,I$ can be imposed on a variable by prescribing its first coordinate.

### Gates

* For $X+Y=Z$, use a fresh column $(I,I,-Z)^{\mathsf T}$ with last coordinate forced by a zero product with a fresh row $(Z,0,I)$. Impose its zero product with a fresh row $(X,Y,I)$.
* For $XY=Z$, use a fresh column $(Y,-I,I)^{\mathsf T}$ with last coordinate prescribed. Its zero product with $(0,I,I)$ forces the middle coordinate. Require its product with a fresh row $(I,Y,I)$ to be $I$, fixing its first coordinate. Now require its product with a fresh row $(X,Z,I)$ to be $I$. This reads $XY-Z+I=I$.
* For each final test $D=0$ use a fresh row $(D,0,I)$ and a private constant column $(I,0,0)^{\mathsf T}$, prescribing zero at their intersection.

All fresh row coordinates are imposed by the preceding coordinate rules. Equality constraints, if needed, can always use a fresh row $(X,0,I)$ tested against $A_Y$. Every prescribed entry is zero or one, including in characteristic two. Conversely assigning the displayed blocks from any exact solution satisfies every prescription, proving the criterion at $3l$.

### A single common correction

Use the approximate assignment and form $UV$. Its errors occur only at the private test intersections. For each test the required correction has the form $u_Dv_D^{\mathsf T}$ by the rank-one bound, allowing zero vectors. Stack the $u_D$ in their test rows, zero elsewhere, and concatenate the $v_D^{\mathsf T}$ in their private columns, zero elsewhere. Add the resulting single outer product to $UV$. Its off-diagonal test intersections are unspecified, and its diagonal intersections correct every error. The completed rank is at most $3l+1$, as claimed.


## 2. Realization and undecidability

Suppose first $S$ contains a positive integer. It is finitely generated. Indeed take the least positive element $a$ and the least representative in each residue class modulo $a$ that occurs in $S$. Each element is such a representative plus a nonnegative multiple of $a$. Keep only positive generators $h_1,\ldots,h_q$.

Use variables $E^{(j)}_{ab}$ for a system of matrix units of order $h_j$ for each $j$, allowing a whole system to be zero. Require
$$
E^{(j)}_{ab}E^{(j)}_{cd}=\delta_{bc}E^{(j)}_{ad},
\qquad E^{(j)}_{ab}E^{(i)}_{cd}=0\quad(j\ne i),
\qquad \sum_{j,a}E^{(j)}_{aa}=I .
$$
The diagonal idempotents split the space into a direct sum. Within each system the diagonal images have a common dimension by the inverse maps induced by opposite units. Thus the admissible sizes are precisely $S$, since direct sums of ordinary matrix units realize every allowed dimension. In all other sizes take as many copies of the order $a$ system as fit and pad with zeros. Only the sum equation can fail, with residual rank less than $a$. Section 1 proves the claim.

For $S=\{0\}$ use the relations
$$
A^2=B^3,\qquad TA=BT,\qquad A,B,T,AB-BA\ \text{invertible},
$$
expressing inverses by variables and two product equations. Sections 1 and 2 of [One integral matrix with asymptotic inner rank unattained over every field](../UniversalUnattainedRank/README.md) prove that these have no positive-dimensional solution and admit assignments of error rank at most eight per relation in every multiple of six over every field. Padding with zeros increases the bound by at most five. Section 1 now gives the remaining case.

For Theorem 2 apply the same construction to the polynomial system in Sections 1–3 of [Undecidable attainment with only one unit of rank uncertainty](../UndecidableInnerRankAttainment/README.md). There a finite presentation gives equations admitting solutions in all sufficiently large sizes if the group has a nontrivial finite quotient, and in no positive size otherwise. The same bounds eight and six apply from its complementary corner, so $c=13$ suffices again. The theorem of Bridson and Wilton, [The triviality problem for profinite completions](https://arxiv.org/abs/1401.2273), proves undecidability. Here it is the polynomial system that is used directly, with no dimension multiplier. $\square$

## 3. An ordinary tensor rank consequence

Suppose $P$ has $h$ holes. Define a three-way zero-one tensor $T_l$ by its matrix slices. The first slice is the size-$l$ expansion with holes filled by zeros. Include one further slice for every individual scalar position of the expanded holes, equal to the matrix unit in that position. Then
$$
\operatorname{rank}(T_l)=hl^2+m_l(P).
$$
Indeed any minimum completion is the first slice plus a linear combination of the other slices. Its decomposition into rank-one matrices together with the $hl^2$ units gives the upper bound. Conversely a decomposition of length $r$ expresses all slices in the span of $r$ rank-one matrices. The coefficient rows for the $hl^2$ units are independent. Select that many pivot columns and add a combination of unit slices to the first slice to cancel its coefficients in all pivot columns. This leaves a completion of rank at most $r-hl^2$.

Consequently these explicitly specified families have ordinary tensor ranks exactly
$$
hl^2+3l+\mathbf 1_{\{l\notin S\}} .
$$
Deciding whether the polynomial lower bound is ever reached is undecidable even for the empty-versus-cofinite promise. The family parameter expands the holes into independent scalar positions. These tensors are not asserted to be powers of a single tensor.
