# Alternating forms with undecidable stable length over a fixed Gorenstein algebra

For an alternating matrix $A$ over a commutative ring, let $\lambda(A)$ be the least number of terms in an expression
$$
A=\sum_i (u_i v_i^{\mathsf T}-v_i u_i^{\mathsf T}).
$$
Equivalently it is the length in decomposable bivectors in the exterior square of a free module. Write $\rho(A)$ for ordinary inner rank, the least width of a matrix factorization. One has $\rho(A)\le 2\lambda(A)$.

**Theorem.** There is a fixed integral commutative algebra free of finite rank whose extension to every field is a standard graded Artinian Gorenstein algebra with Hilbert function $(1,d,d,1)$ for a fixed $d$. From any finite group presentation one can form a positive integer $t$ and an alternating matrix $A$ of order $4t$ over this algebra, with homogeneous entries of degree two and an absolute bound on the number of nonzero entries per row. For all fields, including characteristic two, and every $l\ge1$,
$$
\rho(A^{\oplus l})=2tl+\epsilon_l,\qquad
\lambda(A^{\oplus l})=tl+\epsilon_l,\qquad
\epsilon_l\in\{0,1\}.
$$
If the group has no nontrivial finite quotient, $\epsilon_l=1$ always. If it has such a quotient then $\epsilon_l=0$ eventually, with a threshold independent of the field.

Thus finite attainment of stable exterior length is undecidable over one fixed finite commutative Gorenstein ring, even with a known limit and the promise of eventual equality or permanent excess one. So is attainment of stable inner rank for alternating matrices under the same restrictions. Every matrix here satisfies $A^2=0$.

The main issue is that alternating dilation allows a factorization to mix a matrix with its transpose. We impose three matrix-unit parameters that rule out such mixing in all characteristics.

## 1. Input from polynomial equations

We use Sections 1, 2 and 4 of [Undecidable attainment over one fixed finite commutative local ring](../FixedRingUndecidableAttainment/README.md). We recall their precise combined output. There is a fixed list of paired homogeneous quadratic equations
$$
\sum a_{ij}X_i X_j=0,\qquad \sum a_{ij}X_j X_i=0, \tag{1}
$$
together with prescriptions for a fixed subset of variables. The presentation gives an integer $s$ and prescribed integral matrices $C_i$ of order $s$. At repetition $l$, variables have order $sl$ and each prescription reads $X_i=C_i\otimes I_l$. Over every field the following hold.

* Exact solutions never exist for groups with no nontrivial finite quotient, and exist for every sufficiently large $l$ otherwise, with a field-independent threshold.
* There are always assignments respecting the prescriptions with every quadratic residual of rank at most an absolute positive constant $r$.
* Every $C_i$ is a partial permutation matrix.

Indeed the gate construction there uses permutations and diagonal projections, then prescribed exchanges, projections, an identity, and matrices supported on two opposite blocks carrying a parameter and its transpose. These are all partial permutations. The error bound follows from the fixed number of inexact relations in the complementary corner and the compression to one copy per gate.

## 2. Multiplicity and transpose separation

Replace each prescription by $I_2\otimes C_i$, and prescribe three more variables at
$$
E_{11}\otimes I_s,\qquad E_{12}\otimes I_s,\qquad E_{21}\otimes I_s.
$$
Require each original variable to commute with all three new variables. These are again paired homogeneous equations. Write $t=2s$ and denote the new prescribed matrices by $D_i$, now of order $t$. At repetition $l$ tensor with $I_l$ throughout. The enlarged system has the same exact solvability, since the common centralizer of the three units consists of the matrices $I_2\otimes X$. The approximate assignments lift by duplication with residual rank at most $2r$.

Consider also the doubled prescriptions
$$
\begin{pmatrix}D_i&0\\0&-D_i^{\mathsf T}\end{pmatrix}\otimes I_l. \tag{2}
$$
Retain the same equations in this doubled order. Every original variable must now be block diagonal for the two sectors of (2). In fact an off-diagonal block $L$ intertwines the three matrix units with their negative transposes, suppressing the common multiplicity. For the block from the second sector to the first,
$$
E_{11}L=-LE_{11},\quad E_{12}L=-LE_{21},\quad E_{21}L=-LE_{12}.
$$
The first forces the two off-diagonal blocks of $L$ to vanish even in characteristic two. The other two kill the two diagonal blocks separately. The reverse direction follows by interchanging the two off-diagonal units in these equations. Thus restriction to the first sector recovers the enlarged system.

Conversely any solution of the enlarged system extends to the doubled system by adjoining the negative transposes of its variables. Each reversed equation in (1) gives the transpose needed for the other sector, since both signs cancel. The same construction on approximate solutions gives a residual rank bound of $4r$.


## 3. Ordinary rank and exterior length

Apply the algebra construction of Section 3 of [the fixed ring proof](../FixedRingUndecidableAttainment/README.md) to the enlarged list with prescriptions $D_i$. Use $8r$ private correction symbols per equation pair. We detail the features of the construction that matter here.

The ring is $R=k\oplus V\oplus W$ with $V^2\subset W$ and $W(V+W)=0$, defined by integral multiplication forms. The target $H$ of order $2t$ has entries in $W$. Its first three coordinate matrices are identity, the first block projection and block exchange. Its only further nonzero coordinates are
$$
\begin{pmatrix}0&D_i\\-D_i&0\end{pmatrix} \tag{3}
$$
for the prescribed variables. For any prescriptions of order $u$ the same construction gives a target of order $2u$ over the same ring. Its inner rank is at least $u$, with equality precisely for solvable equations in order $u$. If the prescriptions are exact and the quadratic errors have rank at most $4r$, its inner rank is at most $u+1$. These assertions follow from the factor normalization in that section. The first three coordinates force the two standard inclusions at width $u$, the variable coordinates read off the two products in (1), and the $8r$ private symbols correct the two residual blocks of combined rank at most $8r$ at width $u+1$. No special structure of the prescribed matrices is needed for this argument. Direct sums correspond to tensoring the prescriptions with identity.

Now take
$$
A=\begin{pmatrix}0&H\\-H^{\mathsf T}&0\end{pmatrix}.
$$
By row and column permutations and row signs it has the same inner rank as $H\oplus H^{\mathsf T}$. The first three coordinates of $H$ are symmetric and transposing (3) replaces $D_i$ by $-D_i^{\mathsf T}$. Hence grouping the two first blocks and the two second blocks shows that $H\oplus H^{\mathsf T}$ is precisely the target for (2) before tensoring with $I_l$. This observation applies at every repetition.

Therefore $\rho(A^{\oplus l})$ is $2tl$ or $2tl+1$, with equality at the lower value exactly for solvable enlarged equations by Section 2. The same criterion makes $\rho(H^{\oplus l})$ equal to $tl$ or $tl+1$, respectively. Finally,
$$
\left\lceil\frac{\rho(A^{\oplus l})}{2}\right\rceil
\le\lambda(A^{\oplus l})\le \rho(H^{\oplus l}).
$$
The upper bound extends the two vectors of each column-row term for $H^{\oplus l}$ by zero into opposite halves. Both bounds coincide. Sparsity follows because each displayed coordinate of $H$ is a signed partial permutation and the number of coordinates is fixed.

## 4. Passing to a graded Gorenstein ring

We verify the grading assertions explicitly. In the construction of $R$, write $B_i(v,w)=v_iw_i$ and $B_{ij}(v,w)=v_iw_j+v_jw_i$ for distinct symbols. The multiplication forms are
$$
B_e+B_f,\quad B_e,\quad B_{ef},
$$
$$
B_{e x_i},\quad B_{f y_i},\quad
B_{f x_i}+B_{e y_i},\quad
B_{f x_i}\ \text{for prescribed variables only in this last position},
$$
and for each pair (1) with private symbols $z$,
$$
\sum a_{ij}B_{x_i y_j}+\sum_z B_z,\qquad B_{ez},\ B_{fz}\ \text{for each such }z.
$$
These forms are linearly independent over every field. A private diagonal coefficient detects each equation form, the cross terms with a private symbol detect its two support forms, and $B_{e y_i}$ distinguishes the sum from the separate prescription form. The remaining independence follows from distinct coefficients and the $f$ diagonal. Hence multiplication spans $W$. The forms have zero common radical, since the first two diagonal constraints detect $e,f$ and the individual cross terms involving $e$ or $f$ detect all remaining symbols.

Take the trivial extension $S=R\oplus R^*$ by the linear dual, with product
$$
(a,\phi)(b,\psi)=(ab,a\psi+b\phi),\qquad (a\psi)(x)=\psi(ax).
$$
This construction commutes with base change from the integral free model. Give $R$ degrees zero through two and the dual of $R_i$ degree $3-i$. The pairing extracting the dual value at $1$ from a product is perfect, since it evaluates to $\psi(a)+\phi(b)$. The positive-degree ideal is the maximal ideal and its annihilator is exactly degree three. Indeed every nonzero lower-degree homogeneous component pairs nontrivially with some positive-degree element in complementary degree. This proves the Gorenstein assertion.

The degree-one part $V\oplus W^*$ generates $S$. Products of $V$ span $W$, and products $VW^*$ span $V^*$ since their annihilator in $V$ is the common radical of the multiplication forms. Finally $WW^*$ spans the top degree. Thus the Hilbert function is $(1,d,d,1)$ for $d=\dim V+\dim W$.

Both rank and exterior length of matrices from $R$ are unchanged, by inclusion and projection along the square-zero dual ideal. Since the entries lie in degree two, the matrix squares to zero. This proves the theorem. Undecidability follows from the finite quotient theorem of Bridson and Wilton, [The triviality problem for profinite completions](https://arxiv.org/abs/1401.2273). $\square$
