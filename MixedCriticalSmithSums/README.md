# Sharing a critical Smith rank defect across opposite orientations

Let $R=k[x,y]/(x,y)^h$ over any field. A matrix is called critical here if it has constant nonzero directional Smith orders $d_i$ with sum $D=h+2$ and its inner rank exceeds their count $\rho$. Directions are tested over the algebraic closure by substituting $x=\alpha t,y=\beta t$ modulo $t^h$. Inner rank means least free factorization size.

By the [critical lifting theorem](../CriticalSmithLifting/README.md), one leading space of such a matrix is constant, and the other has a homogeneous frame consisting of constant directions and a single column or row of degree $D$. Orient the matrix by transposition so the exceptional direction is a column.

**Theorem.** For any two critical matrices $H,J$ oriented in this way, of directional ranks $\rho_H,\rho_J$, and any nonnegative integers $r,s$,
$$
\operatorname{irank}_R\left(H^{\oplus r}\oplus (J^{\mathsf T})^{\oplus s}\right)
=r\rho_H+s\rho_J+\left\lceil\frac{r+s}{D}\right\rceil .
$$

The two orientations can share the same additional rank even though their obstructions occur on opposite sides. This extends the [one-orientation direct-sum law](../CriticalSmithDirectSums/README.md). We use its local obstruction description, and give the details of lifting a common rank-one correction through all higher orders.

## 1. Leading spaces and residual matrices

Work on the charts $(x,y)=(t,tz)$ and $(wt,t)$. On the overlap the radial variables satisfy $t_\infty=z t_0$ and $w=1/z$. Given a matrix as in the theorem, take constant coordinates in each block as follows. For a copy of $H$, its leading column space $U$ consists of constant coordinate directions and one homogeneous column $u(x,y)$ of degree $D$ in the remaining rows, with no common projective zero. Its leading row space $V$ is a constant coordinate space. For a copy of $J^{\mathsf T}$ the roles are reversed, with exceptional row $v(x,y)$. Use direct sums of these spaces for the whole matrix and write $\rho=r\rho_H+s\rho_J$.

We recall the chart facts used below. On either chart the matrix is diagonalizable modulo $t^h$ by invertible polynomial chart operations, with active pivots $t^{d_i}$. Indeed at each least remaining order the leading coefficient has constant rank on the chart, hence unit nonzero Smith factors over the univariate polynomial ring. Isolate its identity block, invert after removing that power of $t$, clear and iterate. The active columns and rows in the inverse operations at $t=0$ give $U,V$. Lift the operations to formal chart series and keep them fixed, blockwise. For any formal lift of the given matrix, in these coordinates write
$$
X=\begin{pmatrix}A&B\\ C&E\end{pmatrix},\qquad
S(X)=E-CA^{-1}B .
$$
Here $A$ is the active $\rho$ by $\rho$ block and differs from its diagonal pivots by order at least $h$. Each of $B,C,E$ has order at least $h$. The inverse $A^{-1}$ has pole order at most $h-1$. Thus $S$ is divisible by $t^h$. The rank of the lift over the chart fraction field is $\rho+\operatorname{rank}S$. Substitution on a chart is injective on formal series over $k[[x,y]]$, hence preserves rational rank.

The coefficient of $S$ at order $h$ can be viewed as an ambient matrix modulo columns in $U$ and rows in $V$. This means taking the tensor product of the two quotient spaces. The two chart coefficients agree in this quotient with transition of degree $h$. We justify this and its higher-order refinement in Section 3.

A compatible pair at degree $n$ is represented by ambient matrices $W_0(z),W_\infty(w)$ whose difference
$$
W_0(z)-z^n W_\infty(1/z)
$$
is a sum of leading column multiples and leading row multiples over $k[z,z^{-1}]$. It lifts to a homogeneous ambient matrix of degree $n$ if these differences can be removed by changing the representatives. A frame of degree $d$ permits removing Laurent coefficients in $k[z]+z^{n-d}k[1/z]$. Thus every compatible pair lifts for $n>h$. At $n=h$ only the exponent $-1$ on exceptional frames can remain unmatched, since $h-D=-2$.

In a block from an $H$ copy to an $H$ copy, project to a constant complementary column index on the input side. The obstruction is the coefficient of $z^{-1}$ multiplying $u(1,z)$ in the difference, after ignoring constant output directions. It is independent of the local choices. The transposed description uses a complementary row index in a $J^{\mathsf T}$ block. As proved in Section 2 of the one-orientation law, constant combinations and rescaling arrange that precisely one complementary index per copy has scalar obstruction one and all others zero. Thus the two same-orientation obstruction matrices on these selected indices are $I_r,I_s$. Off-diagonal blocks of the original data have zero obstruction. These statements apply to the leading Schur coefficients because at order $h$ their change under a correction is just the projected correction. The chart projections in these coordinates have kernels exactly the indicated leading directions.


## 2. A common lower bound for the two obstructions

Suppose a formal lift has rank $\rho+q$. Its residual matrices $t^{-h}S$ have rank at most $q$, hence their constant terms have rank at most $q$. For the lower bound extend the field to its algebraic closure.

Project the leading residual on each $H$ output copy by the following scalar map. Kill the constant directions, take two linear forms on the remaining coordinates whose values on $u$ have no common projective zero, then take the determinant of the projected $u$ with the projected column. Such forms exist by choosing the second to avoid the finitely many roots of a nonzero first value. Use the same choices in every copy. This map kills $U$ and adds homogeneous degree $D$. In a $J^{\mathsf T}$ output copy keep just the selected constant complementary coordinate. On input copies use the selected constant coordinate for $H$ and the corresponding determinant map on $v$ for $J^{\mathsf T}$.

We obtain a polynomial matrix $F$ of rational rank at most $q$. Its entries have degrees
$$
h+e_i+f_j,\qquad
e_i=\begin{cases}D&i\text{ in the first group},\\0&\text{otherwise},\end{cases}
\qquad
f_j=\begin{cases}0&j\text{ in the first group},\\D&\text{otherwise}.\end{cases}
$$
Indeed the scalar entries glue on the charts with these degrees. On the first diagonal block a single linear functional on forms of degree $h+D=2D-2$ recovers the scalar obstructions entrywise. If the determinant vanishes, the projection of each representative is a polynomial multiple of the projected $u$ on its chart by relative primality. Thus the difference coefficient on $u$ has no unmatched term, so the scalar obstruction is zero. This proves factorization through the determinant as a linear functional, extended to all forms if necessary. The second diagonal block has its own fixed functional by transposition. Their respective values are $I_r,I_s$.

Decompose $F$ into at most $q$ outer products of homogeneous polynomial vectors with degrees $a+e_i$ in output coordinates and $b+f_j$ in input coordinates, where $a+b=h$ for each product. To see this, grade the ambient column module by giving coordinate $i$ basis degree $-e_i$. The columns of $F$ are homogeneous of degrees $h+f_j$. Intersect their rational span with the free polynomial module and take a homogeneous free basis, as in Section 1 of the critical lifting theorem. A basis vector of degree $a$ yields the asserted coefficient row. A negative polynomial degree means a zero entry.

The first obstruction functional on one product gives rank at most $\max(0,b+1)$, by the dimension of the input forms of degree $b$. The second gives at most $\max(0,a+1)$ by the output forms. Each also has rank at most $D$, since on a nonzero diagonal product the two degrees sum to $2D-2$ and the smaller space has dimension at most $D$. As $a+b=D-2$, these two bounds give a **sum** of ranks at most $D$ for every product, including negative $a$ or $b$. Consequently $r+s\le Dq$.

## 3. Lifting low-rank leading residuals

We give the lifting argument needed for the upper bound. Suppose a compatible leading residual differs from the original one by the projection of a degree-$h$ homogeneous ambient correction. Suppose further that it is a sum of $q$ products of compatible quotient columns and rows of degrees $a,b$ with $a+b=h$ and $a,b\ge-1$, allowed to vary between products. Here a quotient column is taken modulo $U$, and a quotient row modulo $V$. Then a formal lift of rank at most $\rho+q$ exists.

First apply the degree-$h$ correction. The two residuals in the chart coordinates transform on the overlap by invertible series matrices on the left and right. For precision in this assertion, write $X'=P X Q$ for the change from one chart to the other, after the radial substitution. Decompose $X$ into its rank-$\rho$ part with the same $A,B,C$ and bottom right block $CA^{-1}B$, plus the insertion of $S$ in the bottom right. Apply $P,Q$ and clear the off-diagonal blocks of the transformed rank-$\rho$ part by lower and upper block shears. The transformed active block $A_0$ is still a pivot block up to terms of order $h$, so these shears are regular and identity modulo $t$. The result has the form
$$
\begin{pmatrix} A_0&0\\0&0\end{pmatrix}
+\binom{L_1}{L_2}S\begin{pmatrix}R_1&R_2\end{pmatrix}.
$$
The shears do not change the Schur complement. Thus
$$
S(X')=L_2 S
\left(I-R_1(A_0+L_1 S R_1)^{-1}L_1 S\right)R_2. \tag{4}
$$
The middle parenthesis is identity modulo $t$. The reductions of $L_2,R_2$ are the invertible changes on leading quotients because the original chart operations identify the same leading subspaces. Formula (4) proves the stated transition rule, including the leading-order assertion in Section 1.

Write (4) as $S(X')=L S(X) R'$ with the indicated invertible factors. For normalized residuals $t^{-h}S$ include also the radial change of degree $h$. Split this degree between the column and row of each target product according to $a,b$, using the same left and right factors. These transitions reduce to the prescribed leading quotient transitions.

Inductively assume the normalized residual agrees with the sum of products through degree $j-1$ and the factors obey their transitions through that degree, for $j\ge1$. First extend the factors to degree $j$. On the overlap the discrepancy in a column at that order is a Laurent quotient vector. Lift it to an ambient Laurent vector and split it into the two polynomial charts using
$$
k[z,z^{-1}]=k[z]+z^{a+j}k[1/z],
$$
valid since $a+j\ge-1$. The row case uses $b+j$. Thus the factors can be made compatible through degree $j$. The remaining order-$j$ difference of the normalized residual and their sum is now a compatible quotient matrix of degree $h+j$, since lower differences vanish. By Section 1 it lifts to an ambient homogeneous correction at that degree.

Such a correction changes the Schur coefficient at order $h+j$ only by its leading projection. It does not disturb the factor transitions through order $j$. Indeed in (4) and in the clearing shears each occurrence of a pivot inverse in a nonconstant correction is paired with an off-diagonal block or residual of order at least $h$. Changing the matrix at order $h+j$ changes these products only at order at least $j+1$, since inverse poles have order at most $h-1$. For an inverse itself use $A^{-1}-B^{-1}=A^{-1}(B-A)B^{-1}$ before multiplying by the corresponding high-order block. This proves the induction. Passing to formal series gives rank at most $q$ in the Schur complement and proves the lifting assertion.


## 4. A mixed group of at most $D$ copies

Partition the copies into groups of at most $D$. Within one group let $p$ copies have type $H$ and $l$ copies have type $J^{\mathsf T}$. Choose $a,b\ge-1$ with
$$
a+b=h,\qquad p\le b+1,\qquad l\le a+1.
$$
This is possible since $p+l\le D$. We construct one product in the leading quotient, zero off the group. Index each type separately starting at zero.

For its column of degree $a$, use on $H$ output $i$ the quotient class with representatives $g_0,g_\infty$ satisfying
$$
g_0(z)-z^a g_\infty(1/z)=z^{-i-1}u(1,z).
$$
Choose $g_0$ to be the nonnegative powers on the right. This is possible for $a\ge-1$. On $J^{\mathsf T}$ output $j$ use the single selected constant direction multiplied by $x^{a-j}y^j$. For the row of degree $b$, use on $H$ input $i$ the selected direction times $x^{b-i}y^i$, and on $J^{\mathsf T}$ input $j$ representatives satisfying
$$
f_0(z)-z^b f_\infty(1/z)=z^{-j-1}v(1,z),
$$
again using the nonnegative powers for $f_0$.

On the two diagonal types these products have exactly the required identity obstructions, by taking the coefficient of $z^{-1}$ in $z^{i'-i-1}$ or $z^{j'-j-1}$. On the block of constant output and constant input the product already consists of global forms. The only remaining check is the block with exceptional column $u$ and exceptional row $v$. Write $u=u(1,z)$, $v=v(1,z)$. Its mismatch is
$$
u z^{-i-1} f_0+z^a g_\infty(1/z)z^{-j-1}v.
$$
The unmatched coefficient on $u$ is the coefficient of $v$ at $z^{i+j+1}$, and the unmatched coefficient on $v$ is minus the coefficient of $u$ at that same power. Subtract $u z^{-i-j-2} v$ from the first term and add it to the second. This leaves the mismatch unchanged while canceling both unmatched coefficients. All remaining Laurent powers split between the two charts. Thus this cross block is also the projection of a global homogeneous correction.

Summing over groups now gives leading data differing from the original only by the projection of a global degree-$h$ correction. Section 3 gives rank at most $\rho+\lceil(r+s)/D\rceil$. Minimum fraction-field lift rank equals inner rank by the two-variable argument of the one-orientation law. Together with Section 2 this proves the theorem. $\square$
