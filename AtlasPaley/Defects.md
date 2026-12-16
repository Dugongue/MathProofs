# Determinant rank defects throughout characteristic three

This supplement extends the degree-$h$ quadratic quotient calculation in [The first determinant rank defect beyond the MDS range in characteristic three](Codes.md). The answer in all later dimensions is the cohomology of one explicit operator whose cube is zero. Its entries use only additions of labels and the linear dependencies among the columns. No enumeration of minors is needed to define the operator.

## Formula

Work over a field of characteristic three. Take integers $h\ge1$ and even $e\ge2$, and put

$$
\ell=h+e,\qquad b=\ell+1,\qquad N\ge 2h+e+3.
$$

Let $w_i$ for $i\in X=\{1,\ldots,N\}$ form an arc of rank $\ell$ in $W$, and put $R=\ker(F^X\to W)$ under $e_i\mapsto w_i$. Define $M$ as in the main proof. A row is a $b$-set $I$ with a chosen nonzero dependence $c_I$ supported there. The entry in column $(D,U)$ for $|D|=b+1$ and $U\subset D$ of size $e$ is $\prod_{i\in U}c_I(i)$ if $I\subset D$, and zero otherwise.

For $i\in X$ let $l_i\in R^*$ be coordinate $i$ restricted to $R$. Write $F[\binom Xm]$ for the space with basis the $m$-subsets $H$ of $X$. Define

$$
\begin{aligned}
V_x&=\operatorname{Sym}^x R^*\otimes F\left[\binom X{h-x}\right]\qquad(0\le x\le h),\\
\partial(f\otimes H)&=\sum_{i\in H} l_i f\otimes (H\setminus\{i\}).
\end{aligned}
$$

Put $V_x=0$ elsewhere. We have $\partial^3=0$ because each triple of deletions occurs six times.

**Theorem.** If $h\le e$, then $M$ has full row rank. If $h>e$, set

$$
u=\left\lfloor\frac{h-e-1}{2}\right\rfloor,\qquad
t=h-e-2u\in\{1,2\}.
$$

Then

$$
\dim\ker M^{\mathsf T}
=\dim V_u-\operatorname{rank}(\partial^t\vert_{V_u})
-\operatorname{rank}(\partial^{3-t}\vert_{V_{u-3+t}}).
$$

The right side is the dimension of $\ker(\partial^t\vert_{V_u})/\partial^{3-t}V_{u-3+t}$. At $h=e+1$ it gives exactly the degree-$h$ quadratic quotient in the main theorem.

For linear MDS codes put $q=3^f$, $4\le k\le(q+1)/2$, $N=q+2$, $h=k-3$ and $e=q-2k+5$. These parameters give $\ell=N-k$. An arc of rank $k$ on $N$ labels would, by [Chen, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2612.20692v1), give positive defect for its Gale dual. The full-row-rank clause recovers the characteristic-three range of [Fan, Theorem 1.1](https://arxiv.org/pdf/2610.03740). In the next three ranks the obstruction is as follows.

| Rank $k$ | $h-e$ | Space in which nonzero cohomology is required |
| --- | --- | --- |
| $q/3+3$ | 1 | $\ker(\partial\vert_{V_0})$ |
| $q/3+4$ | 4 | $\ker(\partial^2\vert_{V_1})/\partial V_0$ |
| $q/3+5$ | 7 | $\ker(\partial\vert_{V_3})/\partial^2 V_1$ |

Only ranks in the stated range are intended. This calculation gives an exact criterion for the determinant obstruction. Its nonvanishing is necessary for the hypothetical finite-field arc. A proof excluding such arcs throughout the remaining range is still needed.

## First reduction

Keep the conventions for unsigned incidence $d$, Boolean cohomology $H^t_j$, and bounded double complexes from the main proof. Put

$$
a=h-1-e/2,\qquad Q(I)=\bigwedge^e(W/W_I).
$$

The first double complex gives $\ker M^{\mathsf T}\simeq H^2_a(Q)$ exactly as before. Here are the parameter checks. The sum over $|I|=b_j$ still uses $b_{2i}=b+3i$, $b_{2i+1}=b+1+3i$. A surviving support $T$ of size $z$ on a diagonal $j+v\in\{0,-1\}$ must satisfy

$$
z<2b+1+3j-N\le e-3v.
$$

The support columns are independent and the positive residual divided degree kills the graded term. Thus the total cohomology in degrees $-1,0$ still vanishes. The only two vertical cohomology rows are $0$ and $e$. The unique differential into $(0,0)$ has source $(-e-1,e)$ with subset degree $b-3e/2-2=a$ and step two. It is an isomorphism for the same reasons as in the main proof. Squarefree tests still detect a divided tensor in the binary circuit space since $b+1\ge e+1$. If $a<0$ the source vanishes.

## Locating the terms in the second resolution

Assume $a\ge0$. Use the second resolution of the main proof, with

$$
C^x(I)=\operatorname{Sym}^x R^*\otimes\bigwedge^{N-h+x}F^{X\setminus I},
\quad
\delta(f\otimes y)=\sum_{i\notin I}l_i f\otimes(e_i\wedge y).
$$

The horizontal positions $j$ have subset degrees $a_{2i}=a+3i$, $a_{2i+1}=a+2+3i$ and differential $d^{s_j}$ for $s_j=a_{j+1}-a_j$. The signed vertical differential is $(-1)^j\delta$. The vertical-first calculation in total degree zero gives precisely $H^2_a(Q)$ up to a choice of volume on $R$, since $a+2\le\ell$ and $N-h-\dim R=e$.

Take horizontal cohomology first. An exterior monomial omitting the $m=h-x$ labels $H$ gives a copy of the Boolean system on $H$. By the Boolean calculation, a line survives precisely when the integer

$$
g=2a_j+s_j-m=h-e+3j+x
$$

is $1$ or $2$. For such a position the direct sum of lines with their polynomial coefficients is $V_x$. On total degree $i=j+x$ the integer is $h-e+3i-2x$. If $h\le e$ nothing survives on the zero diagonal. Otherwise there is exactly one position on the zero diagonal, with $x=u$ and $g=t$.

A differential on page $r$ in this order raises $x$ by $r$ and changes $j$ by $1-r$. Thus it changes $g$ by $3-2r$. Only the first two pages can contribute. The first differential goes from $g=1$ to $g=2$. The second goes from $g=2$ to $g=1$. We show next that these maps are $\partial$ and the map induced by $\partial^2$, up to nonzero scalars.

## Computing both differentials

Order the omitted labels $H$ increasingly, and call their Boolean variables $y_1,\ldots,y_m$ in this order. Write

$$
p_m=\prod_{j=1}^{\lfloor m/2\rfloor}(y_{2j-1}-y_{2j}).
$$

At $g=1$ use the representative $p_m$. At $g=2$ use $p_m$ for even $m$ and $p_m y_m$ for odd $m$. These follow from the singleton and two-term summands of the Boolean calculation, including the empty product. All lines transform by sign under permutations of the labels. Use increasing order for each exterior monomial and rescale each line by $(-1)^{\sum_{i\in H}i}$.

**First differential.** For $g=1$, setting $y_m=0$ sends the given representative to the representative at $g=2$ on the remaining labels, for either parity. If $i$ is at position $v$ in $H$, the scalar for deleting it is $(-1)^{m-v}$. The exterior sign is $(-1)^{i-v}$ and the line rescaling contributes $(-1)^i$. Hence only the common sign $(-1)^m$ and the total-complex sign remain, giving $\partial$ up to a unit.

**Second differential.** Suppose $g=2$. The restriction of a horizontal cycle to one fewer label at the same $j$ has integer $3$, so it is a horizontal boundary. For each omitted label $i$, choose a lift $b_i$ one horizontal step back, meaning

$$
d^{3-s_j} b_i=\operatorname{res}_i p,
$$

where $p$ is the representative just specified and $\operatorname{res}_i$ sets the variable of label $i$ to zero. Different lifts differ by a cycle where the integer is $2+1-3=0$, hence by a boundary. For labels $i<l$ the second differential uses the class of

$$
\operatorname{res}_l b_i-\operatorname{res}_i b_l
$$

times $l_i l_l$, the exterior sign for inserting $i$ then $l$, and a common sign from the total complex. The difference occurs because exterior insertions anticommute. This is the usual two-step computation of the differential, first lifting the vertical image through a horizontal boundary and then applying the vertical map again. The difference is a cycle since the restrictions commute. Its class is independent of the lifts. It also vanishes on a change of $p$ by a horizontal boundary, since the restrictions of the primitive then provide compatible lifts.

First take the last two positions $m-1,m$ as $i,l$. If $m$ is even, the term of the representative involving these positions is $y_{m-1}-y_m$ and the lifting operator is $d$. We may take lifts $-p_{m-2},p_{m-2}$ respectively because the sum of the earlier variables kills $p_{m-2}$. The difference gives $-2p_{m-2}$.

If $m$ is odd and at least three, the final three positions give $(y_{m-2}-y_{m-1})y_m$, and the lifting operator is $d^2$. The lifts are $p_{m-3}/2,0$ because the two unpaired variables after the first deletion contribute twice their product. The result is $p_{m-3}/2$, the target representative times $1/2$ on the remaining odd number of labels. For $m<2$ the two-deletion map is zero.

For positions $v<w$ of $i,l$, moving them to the end in order contributes $(-1)^{2m-1-v-w}$ by the sign action on the source and unchanged order on the target. The exterior sign for the two insertions is $(-1)^{i-v+l-w+1}$. Their product is canceled by the rescaling $(-1)^{i+l}$. Thus all unordered pairs have the same nonzero scalar, either $-2$ or $1/2$ up to a common sign. Summing over pairs gives a unit multiple of $\partial^2$ since $\partial^2$ counts each pair twice.

The source of the second differential is the quotient by the first image, and its target is the kernel of the next first differential. The formula respects both, as $\partial^3=0$. At $t=1$ the outgoing map is the first differential and the incoming map is the second. At $t=2$ the order is reversed. In either case the surviving quotient at the sole position of total degree zero is exactly the one stated in the theorem.

## Verification

The exact check in the supplement works in characteristic three. For each Boolean size from one to nine it solves every required horizontal lifting equation by elimination, computes the class of every two-step difference modulo explicit boundaries, and checks the exterior and rescaling signs on nonconsecutive labels. It tests 45 single deletions and 120 double deletions. The general result follows from the preceding argument for arbitrary size.

An independent end-to-end check uses $h=4$, $e=2$ and the first thirteen encoded field elements of the main paper as parameters of a normal rational curve in rank six over $\mathbb F_{81}$. Here $u=0$ and $t=2$. Direct circuit elimination gives nullity $10$ on $1716$ unknowns. The quadratic deletion operator gives the same nullity on $715$ unknowns. For a subset $A$ of seven parameters the circuit entries are $1/\prod_{j\in A\setminus\{i\}}(i-j)$, interpreting each index by its field element. The same interpolation rule on all thirteen parameters gives the dual columns as the degree-zero through degree-six evaluations times nonzero weights. These weights may be discarded in the operator calculation since scaling each $l_i$ is absorbed by a diagonal change of basis using products over subsets. The circuit calculation uses the three squarefree products on any three distinct coordinate restrictions in the two-dimensional dependence space.

[Back to overview](README.md)
