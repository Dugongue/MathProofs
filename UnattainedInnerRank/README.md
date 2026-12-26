# A fixed two-by-two matrix whose asymptotic inner rank is never attained in characteristic zero

For a matrix $H$ over a commutative ring write $b_l$ for the least free factorization size of $H^{\oplus l}$.

**Theorem.** There is a single commutative algebra free of rank $43$ over the integers and a single two-by-two matrix over it with the following property. After base change to any field $k$ the algebra is local with residue field $k$ and radical cube zero. For every $l\ge1$,
$$
b_l=\begin{cases}
l+1&\operatorname{char} k=0,\\
l&\operatorname{char} k=p>2\text{ and }p\mid l,\\
l&\operatorname{char} k=2\text{ and }4\mid l,\\
l+1&\text{otherwise}.
\end{cases}
$$

In every characteristic the asymptotic inner rank $\lim_l b_l/l$ is one. In characteristic zero no finite repetition attains it. Over odd prime fields the first attaining repetition is unbounded even though neither the integral multiplication table nor the matrix changes.

The proof uses equality in a two-coordinate factorization bound to impose a double commutator equation. Two further radical coordinates repair a defect at the cost of exactly one additional free coordinate. We include the multiplication table and proof, using the principle of [two-by-two attainment universality](../TwoByTwoAttainmentUniversality/README.md).

## 1. A double commutator and its rank-one approximation

Use $[X,Y]=XY-YX$. We first classify solvability of
$$
[X,[X,Y]]=I_l . \tag{1}
$$

In characteristic zero the trace rules this out. In odd characteristic $p$ trace requires $p\mid l$. For size $p$ use the derivative $X$ on $k[z]/(z^p)$ and multiplication by $z^2/2$ for $Y$. The derivative is well defined and the two commutators give multiplication by $z$ and then the identity. Take direct sums.

In characteristic two the left side is $[X^2,Y]$. Extend to an algebraic closure and put $X$ into Jordan form. The square of a Jordan block of size $m$ splits into two blocks of lengths $\lceil m/2\rceil$ and $\lfloor m/2\rfloor$, omitting length zero, by taking alternate basis vectors. On each such block the diagonal block of $[X^2,Y]$ is a commutator, since $X^2$ is block diagonal. Each length must therefore be even. This forces $4\mid m$, and hence $4\mid l$. Conversely take a size-four nilpotent shift $X$. In the two length-two chains of $X^2$ choose $Y$ to be the reverse shift. Their commutator is the identity in characteristic two. Again take direct sums.

**Approximation lemma.** For every field and every positive $l$ there exist $X,Y$ for which $I_l-[X,[X,Y]]$ has rank one.

*Proof.* Choose a monic separable polynomial $f$ of degree $l$. One can take $z^l-1$ when $l$ is nonzero in $k$ and $z^l-z$ otherwise. Over a splitting field identify $k[z]/(f)$ after extension with the space of functions on the roots $\alpha_1,\ldots,\alpha_l$. Let $X$ be multiplication by $z$ and in the evaluation coordinates set
$$
Y_{ii}=0,\qquad Y_{ij}=-\frac{1}{(\alpha_i-\alpha_j)^2}\quad (i\ne j).
$$
This operator is defined over $k$. Indeed the splitting field is finite Galois, and its automorphisms simultaneously permute the roots and transform the entries by that permutation. The matrix in the monomial basis is therefore fixed entrywise. In evaluation coordinates the double commutator has diagonal zero and every off-diagonal entry equal to $-1$. The defect is the all-ones matrix of rank one, which has the same rank before extension. $\square$

## 2. The integral table

Take free modules $V,W$ of ranks $14,28$ over the integers. Define
$$
R=\mathbb Z\oplus V\oplus W,\qquad
(a,u,c)(b,v,d)=(ab,av+bu,ad+bc+\mu(u,v))
$$
with $\mu$ symmetric bilinear. This is associative since triple products in $V\oplus W$ vanish. After base change the scalar-zero ideal is nilpotent and all elements outside it are units. Every entry of the matrix $H$ will belong to $W$.

Specify each coordinate of $W$ by a symmetric form giving that component of $\mu$ and a two-by-two target giving the corresponding component of $H$. For distinct basis symbols $i,j$ of $V$ write
$$
B_{ij}(u,v)=u_i v_j+u_j v_i,\qquad B_i(u,v)=u_i v_i.
$$
Use symbols $e,f$, five pairs $x_T,y_T$ indexed by the variable names $T=C,X,Y,P,Q$, and two more symbols $z_1,z_2$. The first three forms and targets are
$$
(B_e+B_f,I_2),\quad (B_e,E_{11}),\quad (B_{ef},E_{12}+E_{21}).
$$
Here $E_{ij}$ are matrix units. For each of the five names include three forms with zero targets
$$
B_{e x_T},\qquad B_{f y_T},\qquad B_{f x_T}+B_{e y_T}.
$$
For $j=1,2$ include $B_{e z_j},B_{f z_j}$ with zero targets.

The remaining six forms are described by the following ordered quadratic expressions and target scalars:
$$
\begin{array}{c|c}
C^2&1\\
XC-CX&0\\
YC-CY&0\\
X^2-PC&0\\
XY+YX-QC&0\\
2(PY+YP)-(XQ+QX)&1
\end{array}
$$
For each row replace every ordered monomial $ST$ by $B_{x_S y_T}$, keeping the integer coefficients. With target scalar $d$ use matrix target $-d(E_{12}+E_{21})$. In the final row only, add $B_{z_1}+B_{z_2}$ to the form. This specifies all $3+15+4+6=28$ coordinates. The first form witnesses that the radical square is nonzero.


## 3. Exact equality at width $l$

Permute the $l$-copy matrix so each target is its tensor product with $I_l$. Suppose it factors as $AB$ through $q$ free coordinates. Write $A_0,B_0$ for the scalar parts of the two factors, of ranks $a,b$, and $A_i,B_i'$ for their respective coefficient matrices at symbols $i$ of $V$. Then
$$
A_0 B_0=0,\qquad A_0 B_i'+A_i B_0=0.
$$
Restrict the first target equation to $\ker B_0$ and project modulo $\operatorname{im} A_0$. Contributions involving a scalar part disappear. The projected identity has rank at least $2l-a-b$. Each of the two remaining products for $e,f$ factors through $\ker A_0/\operatorname{im}B_0$ by the second displayed identity. Thus
$$
2l-a-b\le2(q-a-b),\qquad q\ge l+(a+b)/2.
$$

At $q=l$ both scalar parts are zero. The first target says $G=(A_e\ A_f)$ is invertible with inverse the vertical stack of $B_e',B_f'$. The other two initial targets require $G$ to commute with $E_{11}\otimes I_l$ and $(E_{12}+E_{21})\otimes I_l$. It is therefore block diagonal with identical blocks. Change the hidden basis to obtain
$$
A_e=\binom I0,\quad A_f=\binom 0I,\qquad
B_e'=(I\ 0),\quad B_f'=(0\ I).
$$
For each variable name $T$ its three zero equations then give
$$
A_{x_T}=\binom T0,\quad B_{x_T}'=(-T\ 0),\qquad
A_{y_T}=\binom 0T,\quad B_{y_T}'=(0\ {-T})
$$
for some $l$ by $l$ matrix $T$. Indeed the first two force the respective supports and opposite signs, and the third equates the two remaining matrices. The two zero equations on each $z_j$ force both of its coefficient matrices to vanish.

The form corresponding to $ST$ now has upper-right block $-ST$ and lower-left block $-TS$. Hence each row of the table imposes the displayed equation and its word reversal. In particular $C^2=I$ and $C$ commutes with $X,Y$. We have $P=X^2C$, $Q=(XY+YX)C$. The final equation is precisely
$$
[X,[X,Y]]C=I.
$$
Replacing $Y$ by $YC$ solves (1). Conversely from any solution of (1) take $C=I$, $P=X^2$, $Q=XY+YX$. All equations and their reversals hold. The displayed factors, with scalar and $W$ parts zero, give a width-$l$ factorization. This proves exact equivalence.

## 4. The single extra coordinate

Use the approximation lemma with $C=I$, $P=X^2$, $Q=XY+YX$. All but the last target are exact. The discrepancy in that target is a matrix of rank at most two because both off-diagonal blocks are copies, up to sign, of the rank-one defect and the diagonal blocks are zero.

Append a single hidden coordinate, extending all existing factors by zero in it. Write the required correction as $u_1 v_1+u_2 v_2$, a sum of two column-row products over $k$. In the new coordinate alone place $u_j$ in the coefficient of $z_j$ on the left and $v_j$ in its coefficient on the right. Every mixed term with $e,f$ vanishes since those coefficients use only the old coordinates. The added terms $B_{z_1}+B_{z_2}$ contribute exactly the required correction and affect no other target.

Thus $l\le b_l\le l+1$ always. Section 3 and the complete dimension test of Section 1 give the stated formula. $\square$
