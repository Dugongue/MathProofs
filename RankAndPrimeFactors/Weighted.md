# A weighted bound on diagonal blocks

Let $A=\bigoplus_i A_i$ and $B=\bigoplus_i B_i$ over $\mathbb Q$. Consider a finite list of matrices $xy^t$ each having a nonzero off-diagonal block. On their span let $L$ be the projection to all off-diagonal blocks, or any linear map whose kernel consists of block diagonal matrices. Write $k=\operatorname{rank} L$, $C=\ker L$ and $C_i$ for the projection of $C$ to block $i$. Write $u_i,v_i$ for the dimensions of the collective column and row spans of $C_i$. An active block has $C_i\ne0$. A thick block has both $u_i,v_i\ge2$.

**Lemma.** If $a$ blocks are active and $t$ of these are thick, then

$$
a+t\le 2k.
$$

## Choosing the measured basis

Choose $k$ list members whose images under $L$ form a basis. Among such choices maximize $\dim X+\dim Y$, where $X,Y$ span their left and right factors. From each list member subtract the combination $H$ of chosen members with the same image, obtaining

$$
D=xy^t-H=\bigoplus_i D_i,\qquad H\in X\otimes Y .
$$

These residuals span $C$. Set $P_i=X\cap A_i$, $Q_i=Y\cap B_i$ and $s_i=\dim P_i+\dim Q_i$. Extend local vectors by zero. For any functional $\lambda$ on $B_i$, the column $D_i\lambda$ differs from $\lambda(y_i)x$ by a vector in $X$. A row obtained using $\mu$ on $A_i$ differs from $\mu(x_i)y$ by a vector in $Y$.

We use three consequences.

1. If $y_j\ne0$ with $j\ne i$, each column of $D_i$ is the $i$th component of a vector of $X$ supported on $\{i,j\}$. Subtract $\lambda(y_i)$ times a column at $j$ obtained using a functional taking value one on $y_j$. The transpose gives the row assertion if $x_j\ne0$.
2. Suppose $x\notin X$, $y\notin Y$. If $x_j\ne0$ but $y_j=0$, then $x_j\in P_j$. Indeed the columns of $D_j$ lie in $P_j$. For any functional $\mu$ vanishing on $P_j$, the row is zero, forcing $\mu(x_j)=0$ since $y\notin Y$. Transpose for $y_j\ne0$, $x_j=0$.
3. At $s_j=0$, a nonzero $D_j$ forces $x\notin X$, $y\notin Y$, $x_j,y_j\ne0$. Its column and row lines are spanned by $x_j,y_j$ respectively. For instance every functional vanishing on $x_j$ gives a row in $Q_j=0$. Conversely if $x\notin X$, $y\notin Y$ and either factor is present at such a $j$, both factors are present by consequence 2 and $D_j\ne0$ by contraction.

## A simultaneous rank estimate

For a set $U$ write $X[U]=X\cap\bigoplus_{i\in U}A_i$ and similarly for $Y$. Take any family of residuals for which $x\notin X$ and $y\notin Y$. Suppose their matrices $H$ are block diagonal across a cut $U,U^c$. They need not be block diagonal within $U$. If their restrictions to $U$ span $d$ dimensions, then

$$
\dim X[U]\ge d,\qquad \dim Y[U]\ge d.
$$

Indeed every chosen member used with a nonzero coefficient in any of these $H$ is essential on **both** sides. Replacing it by the corresponding $xy^t$ preserves the measured basis. Neither span dimension can decrease, and a redundant left or right factor would give a strict increase. Thus the union of used members has independent left factors and independent right factors.

Take a rational linear combination $H_*$ of the family with every used coefficient nonzero, avoiding finitely many proper hyperplanes. Then $\ker H_*\subseteq\ker H$ and $\operatorname{im} H\subseteq\operatorname{im}H_*$ for every member, viewing matrices as maps from $B^*$ to $A$. The operators on $\operatorname{im}H_*$ sending $H_*z$ to $Hz$ are diagonal in the basis of used left factors. Since all matrices split across the cut, these operators preserve the image of the $U$ block of $H_*$. Their restrictions there are simultaneously diagonalizable. To see this, group coordinates with identical tuples of eigenvalues. Projection to each group is a polynomial in the operators, obtained by multiplying linear factors that separate this tuple from each other tuple, then normalizing. Thus the invariant subspace splits into the corresponding eigenspaces.

The restricted operators span $d$ dimensions because precomposing with the surjection from the $U$ part of $B^*$ gives exactly the restricted matrices. A space of diagonal operators of dimension $d$ needs at least $d$ coordinates. Thus the $U$ block of $H_*$ has rank at least $d$. Its columns and rows belong to $X[U]$ and $Y[U]$, as required.

## Accounting for the positive indices

Call an index positive when $s_i>0$ and zero otherwise. As we add an index $i$ to a prefix $U$, the increment in $\dim X[U]$ equals the dimension of the projection of $X[U\cup\{i\}]$ onto $A_i$. In particular it includes $P_i$ and all columns available by consequence 1 with an earlier partner. Use the analogous count for rows. The required contribution is two for a thick index, one for any other active index and zero otherwise.

First add all positive indices except thick indices with $s_i=1$. The local spaces alone give the required contribution. For each remaining positive $i$ fix a residual with a column of $D_i$ outside $P_i$ and a row outside $Q_i$. Choose outside the one-dimensional space on its side, since the other space is zero. Necessarily $x\notin X$, $y\notin Y$, $x_i,y_i\ne0$. Its partners are all $j\ne i$ with $x_j$ or $y_j$ nonzero. Some partner exists by mixedness.

For a zero partner $j$ both factors there are nonzero. Consequence 1 gives two relations supported on $\{i,j\}$, one in $X$ and one in $Y$. Their components at $i$ are outside $P_i,Q_i$ respectively, and their components at $j$ span the column and row lines of $D_j$. We call this pair of lines linked if **some** residual with nonzero block at $j$ has left factor supported only at $j$ and the same column line, or right factor supported only at $j$ and the same row line. The test uses the entire list of residuals. Each such residual has partners outside $j$, all positive by consequence 2.

Repeat any applicable operation below until none applies.

* If $i$ has an earlier positive partner, add $i$. It contributes at least two by consequence 1. If a remaining positive partner $l$ has both factors present, add $l$ first and $i$ next. They contribute at least one and three respectively.
* If a linked pair at $j$ has a linking residual with an earlier positive partner $h$, add $i$. Indeed in the case of a common column line the linking residual gives a vector of $X$ on $\{j,h\}$ with that line at $j$, by consequence 1. Subtract a multiple from the relation on $\{i,j\}$ to keep the component at $i$ while cancelling at $j$. This gives one dimension beyond the local one. A common row line works in $Y$.
* If a zero partner $j$ has an unlinked pair or has already received a record, add $i$ using the following rule. At each such $j$ retain records of pairs of relations from earlier indices. If either component at $j$ lies in the span of earlier recorded components on its side, subtract that combination of earlier relations. The component at $i$ is unchanged, providing one dimension beyond the local one. Otherwise record both relations at $j$, counting just the local dimension at $i$ and charging one further dimension to $j$. Each new record is independent of all earlier ones on each side at $j$. In particular the first record at each index is unlinked.

## When the operations stop

Let $S$ be the remaining positive indices and $J$ all their zero partners. No member of $J$ has a record. At each $j\in J$ choose one linking residual for one of these partnerships. All its partners belong to $S$ by the stopping rule. All positive partners of any $i\in S$ are in $S$ and have only one factor present for that residual.

Consider the $H$ matrices for the fixed residuals at $i\in S$ and the chosen linking residuals at $j\in J$. They split across the cut $U=S\cup J$ because the factors of their respective $xy^t$ are supported on $U$ and $D$ is block diagonal. We show that their restrictions to $U$ are independent by testing off-diagonal blocks.

For $i\in S$, its two factor components lie outside $P_i,Q_i$. Indeed, if $Q_i=0$, every functional vanishing on $x_i$ gives a zero row by the row congruence. Thus all columns of $D_i$ lie in the line of $x_i$, and the chosen column is outside $P_i$. Also $y_i\ne0$. Transpose for $P_i=0$.

If $i$ has a partner $l$ with $y_l\ne0$, test the off-diagonal block $(i,l)$ by projecting the left side modulo $P_i$. The result for its own $H$ is nonzero. For every other member of the family the left component at $i$ is zero or belongs to $P_i$ by consequence 2, since $i$ can only be a partner with one factor present. This test therefore isolates the specified member. If $i$ has no such partner, transpose the test at a partner with $x_l\ne0$.

After these tests only the linking residuals remain. Each has a nonzero off-diagonal block between its own $j$ and $S$ and none meeting any other index of $J$. This proves independence. The simultaneous rank estimate gives $\dim X[U]+\dim Y[U]\ge2|U|$. Add $U$ as a batch. Its supported subspaces are disjoint from the previously counted ones.

## The remaining zero indices

Order the remaining zero indices uniformly at random, holding the preceding choices fixed. A zero index with $q\ge2$ records contributes at least $2q\ge2+q$, paying its own requirement and all charges. One record gives two dimensions and suffices unless the index is thick.

Consider a thick index $j$ with exactly one record. Its pair of lines is unlinked. Choose a residual at $j$ with column outside the recorded column line. If it has a partner $l$ with $y_l\ne0$, this column becomes available with probability at least one half. Otherwise its right factor is supported only at $j$. Its row line then differs from the recorded one by the unlinked condition, and is available with certainty because all partners have positive index by consequence 2. This latter case already pays the missing dimension. The transposed argument applies to a residual with row outside the recorded row line. Thus either one extra dimension is certain or there is a column outside the record and a row outside the record each available with probability at least one half by consequence 1. Either way the expected increment is at least three.

At an active index without records choose a nonzero residual block. If both factors have partners, its column and row lines are each available with probability at least one half by consequence 1. If one factor is supported only at this index, any partner already appeared by consequence 2 and one direction is certain. The expected increment is at least one.

At a thick index without records choose two nonzero residual blocks with distinct column lines and distinct row lines. Starting from one, either another differs on both sides, or one can pair a member differing only on the left with one differing only on the right. The two expected contributions add because the directions on each side are independent. This gives at least two.

Summing the expected increments including all charges gives $a+t\le\dim X+\dim Y\le2k$, as claimed.

The list inequality is sharp. In two scalar blocks take the outer squares of $e_1+e_2$ and $e_1-e_2$. Their off-diagonal images span one dimension and the kernel has both blocks active. Repeat this list on a second independent coordinate in each block. The off-diagonal rank becomes two and both blocks are thick. These examples concern the list inequality alone.
