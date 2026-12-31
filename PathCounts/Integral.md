# Bounded rank-one matrices with an optimal decomposition supplied

The construction below combines [the signed cube](Signed.md) with the sparse slice method of D. Ganz, [Undecidable integral tensor rank with one variable entry, §§5–6](https://hexagonmath.org/pdf/2612.02756v1). Here the rank is fixed in advance. We count normalized matrices with bounded first row and column. We also prove exact multiplication of this count for mixed grouped products.

**Theorem.** For each machine of the signed-cube theorem there is a fixed tensor pencil $T(x)=T_0+xE$ with $T_0$ binary and $E$ a single coordinate tensor supported off $T_0$. For $x\in\mathbb N$ its $r$ slices are independent and an explicit integral decomposition of length $r$ is available. Every line has at most two nonzero entries. All but one slice are simple with at most two ones. The remaining slice has at most three entries. Let $P(x)$ count the accepting paths.

In the integral span of the slices, count the simple matrices $M$ with $M_{00}=1$ whose zeroth row and column are bounded in absolute value by $R(x)=2^{q(\ell(x))}-1$. The count is $1+P(x)$. A specified coordinate equal to one selects exactly the $P(x)$ genuine matrices. For a grouped product, the corresponding count with separate bounds on each one-slot zeroth row and column is the product of the counts. All these matrices occur in optimal decompositions.

## Equations with a known solution

Use the fixed system of quadrics $f_j(x,z)=0$ from §3 of the signed proof, before smoothing. Introduce a flag $s$ and a variable $h$, and impose

$$
s^2=s,\qquad h=sx,\qquad z_i=sz_i,\qquad f_j^h(s,h,z)=0,
$$

where the last notation homogenizes the entire quadric in the original parameter and unknowns to degree two, using $s$ as homogenizer and $h$ as the parameter copy. There is one dummy solution at $s=0$, with $h=z=0$. At $s=1$ the old problem returns. The new values fit the original cube since $x\le R(x)$.

## Encoding the equations

The pivot is $(0,0)$. Use distinct special rows $a,v,w,c$ and columns $b,u,l,d$. Reserve three positions for the slice

$$
D=E_{00}+E_{ab}+xE_{cd}.
$$

At these positions every allowed matrix is a multiple of $D$. We will impose disjoint signed linear equations on other cells, realized with auxiliary zero entries as explained below. On a normalized simple matrix $M=XY^\mathsf{T}$ use $X_0=Y_0=1$, which is canonical by the pivot minors. Impose the following equations on these matrices:

$$
M_{a0}=M_{0u},\quad M_{v0}=M_{0b},\quad
M_{vu}=M_{w0},\quad M_{au}=M_{0l},\quad
M_{al}=M_{wl},\quad M_{wd}=M_{wb}.
$$

Since $X_aY_b=1$, we have $Y_u=X_a$, $X_v=Y_b$, $X_w=1$, and $Y_l=X_a^2$ is a unit. The fifth equation gives $X_a=1$. Thus $X_a,X_v,X_w,Y_b,Y_u,Y_l,Y_d$ all equal one and $X_c=x$.

Give each ordinary variable its own row and column $i$ with the tie $M_{i0}=M_{0i}$. Include variables for the parameter and the constant one, with $M_{i b}=M_{cu}$ and $M_{j b}=M_{vb}$ respectively for their initial labels $i,j$. The other equations are sums of signed terms. Use repeated terms for fixed integer coefficients, and separate copies for every operand occurrence, including both operands in squares. Tie copies of a variable into a chain of equalities starting from its initial label. A linear occurrence of a label $i$ uses one fresh cell among $(i,b),(i,u),(i,l)$, each of value $X_i$. A copy needs at most two chain uses and one term use. An initial label has at most its initial prescription and one chain use. A product uses the cell with the first copy as row and the second as column. This keeps all cell lists disjoint. The number of labels is fixed independently of $x$.

## Realizing the signed equations by binary simple slices

For each signed equation order the listed cells. Insert auxiliary cells between successive listed cells to form a path of distinct cells, consecutive cells sharing a row or a column, with alternating signs matching the prescribed signs up to global reversal. Use fresh auxiliary rows $p,p'$ and column $t$ for a connection as needed.

* Between $(i,j)$ and $(k,l')$ with both columns nonzero insert $(p,j),(p,t),(p',t),(p',l')$.
* With both columns zero use the transpose construction, since both rows are nonzero.
* From $(i,j)$ with $j\ne0$ to $(k,0)$ insert $(p,j),(p,t),(k,t)$. Reverse for the opposite case.

To change parity insert an additional fresh row cell on a vertical step at a nonzero column, or use the transposed operation. All inserted cells involve auxiliary indices and avoid row and column zero. Require $M_{p0}=0$ and $M_{0t}=0$ for every auxiliary row and column. Hence inserted cells vanish on normalized simple matrices.

For each path impose the single alternating sum equation on its cells. Its integral kernel has basis the sums of successive cell units, which are binary simple matrices. Indeed subtract successive multiples to eliminate coordinates starting from one end. The final coordinate vanishes by the relation. This works also for a singleton path whose entry must vanish. Use these bases, $D$, and all remaining free cell units as slices, omitting the prescribed zero cells and all three reserved positions from the free list. Disjoint supports between paths and the unit pivot of $D$ give a split integral inclusion of the slice span. Every position is used in at most two slices, and within a slice every row and column has at most two entries. This proves the line and independence assertions.

The normalized simple matrices in the span now correspond bijectively to the solutions, since all row and column values have been determined and conversely their outer product meets every defining condition. The pivot bounds impose precisely the original bounds on the solved variables. Interior products need not fit that bound. Each such matrix has coefficient one at $D$, so it replaces $D$ in an integral basis of simple matrices. Expressing the original slices in the new basis gives the tensor decomposition. The dummy gives one without knowing any accepting path. The slice flattening over the rationals proves minimality over both the rationals and the integers.

## No additional normalized points in grouped products

Let $XY^\mathsf{T}$ be a normalized simple matrix in the product span, where zero now denotes the tuple of zeros. Freeze all indices outside one slot at zero. The resulting matrix belongs to that slot's span and is a normalized point $xy^\mathsf{T}$ there.

Now freeze the other row indices at an arbitrary tuple $I$ and the other columns at zero. The result $X_{I,\bullet}y^\mathsf{T}$ still lies in the slot span. The auxiliary row values vanish by the zero cells in column zero, and auxiliary column values in $y$ already vanish. Thus the inserted cells still contribute nothing. With $\lambda=X_{I,0}$ the first three special equations force the rows $a,v,w$ to have value $\lambda$. The reserved cell $(c,d)$ forces row $c$ to have value $\lambda x_{\rm par}$ where $x_{\rm par}$ is the parameter of this slot. Each ordinary tie forces $X_{I,i}=\lambda y_i=\lambda x_i$.

Freezing the other columns instead gives the transposed statement. Explicitly $u,b$ are fixed by the first two special equations, $l$ by the fourth, $d$ by the sixth, and the ordinary columns by their ties. Iterating over slots proves that both grouped vectors factor uniquely into the recovered slot vectors. Conversely all products of these vectors work. The individual bounds are read by setting all other indices to zero, so the counts multiply exactly. Tensoring the chosen bases gives optimal decompositions by the same flattening argument. For powers with common radius $R$ one can equivalently bound the full grouped pivot vectors by $R^a$ **and** retain the individual tests. The larger bound alone need not enforce those tests.
