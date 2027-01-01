# Extracting a determinant from rational proofs of matrix inversion

[Grochow and Pitassi, Question A.12](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=50) asks for a logarithmic-depth reduction of a determinant to a rational certificate, numerator or denominator for the inversion principle. We give such a reduction over every infinite field when the certificate is unchanged by translations of $Y$ in a sufficiently large matrix subspace. A second reduction requires this condition only of the numerator, allowing completely unrestricted dependence of the denominator on $Y$.

Work with just one entry $(i,j)$ of the conclusion $YX-I$. Write $Q$ for the matrix of placeholders for $XY-I$. Use [Definition A.2](https://www.cs.utoronto.ca/~toni/Papers/jacm-gp.pdf#page=46) and write the certificate $C(X,Y,Q)$ in reduced form $P/D$. In particular

$$
P(X,Y,XY-I)=D(X,Y,XY-I)(YX-I)_{ij},
\qquad D(X,X^{-1},0)\ne0
\tag{1}
$$

as formal identities, the second in the rational function field in $X$. Indeed the solution variety $XY=I$ is the graph of inversion on $\mathrm{GL}_n$, which is irreducible, and the denominator must be nonzero generically there. These two properties suffice for the argument.

For subspaces $U$ of column vectors and $V$ of row vectors in dimension $n$, let $U\otimes V$ denote the span of the matrices $uv$ with $u\in U$, $v\in V$. A rational function $R$ here is invariant under these translations if

$$
R(X,Y+B,Q)=R(X,Y,Q)\qquad(B\in U\otimes V).
$$

The identity extends to formal coefficients of $B$ in any basis by clearing denominators and using infinitude of the field.

**Theorem.** Suppose $\dim U,\dim V\ge k$ and the $i$-th coordinate is nonzero on some member of $U$. For any $m\ge2$ with $4m^3+1\le k$ the following conclusions hold.

1. If $C$ is invariant under the indicated translations, $\det_m$ is obtained by one call to $C$ on affine linear forms, followed by scalar multiplication. The denominator remains nonzero as a formal polynomial. There is no degree restriction.
2. If $P$ is invariant under the indicated translations and $\deg_X P\le d$, then $\det_m$ reduces to $P$ alone by at most $d+1$ parallel calls on affine linear forms and a linear combination. No degree bound on $D$ is required.

The reductions are nonuniform. For $k\ge n^\delta$ with constant $\delta>0$ one can take $m=n^{\Omega(1)}$. For polynomial $d$ in part 2, both reductions have polynomial size and depth $O(\log n)$ with binary arithmetic gates and one layer of oracle calls. The statement for a rational oracle concerns the reduced rational function, so a substitution is permissible when its reduced denominator stays nonzero.

Here are some immediate cases, applying to $C$ or to $P$ as appropriate.

* If the dependence on $Y$ is through $r$ arbitrary fixed linear forms, one can take $k=\lfloor n/(r+1)\rfloor$. Choose any $k$-dimensional $U$ containing the $i$-th unit vector. Requiring every form to vanish on $uv$ for $u$ in a basis of $U$ imposes at most $rk$ linear conditions on $v$, leaving dimension at least $k$. This covers $r\le n^{1-\epsilon}$ for fixed $\epsilon>0$.
* If at least $k$ columns of $Y$ are unused, take all column vectors for $U$ and the row vectors supported on those columns for $V$. More generally any unused rectangle of $k$ rows and $k$ columns with row $i$ among the rows works.
* By transposing the identity and interchanging $X,Y$, one obtains the corresponding results for translations in $X$ with the condition on column $j$. In part 2 use $\deg_Y P$ then.

## 1. A nilpotent matrix with zero constant part

We first exhibit a strictly upper triangular matrix $N=N(A)$ of order $h\le4m^3$ with homogeneous linear entries in an $m$ by $m$ matrix $A$, and a constant column $b$ of length $h$, such that

$$
N(0)=0,\qquad N e_1=0,\qquad e_1^t(I-N)^{-1}b=\det A.
\tag{2}
$$

The inverse is a finite polynomial sum. We include the construction to control what happens at $A=0$.

For an auxiliary indeterminate $t$, let $w_a(t)$ be the weight generating series of nonempty walks starting and ending at $a$ and having all intermediate vertices strictly above $a$. Give an edge $u\to v$ weight $tA_{uv}$. Thus for $J=\{a+1,\ldots,m\}$,

$$
w_a(t)=tA_{aa}+t^2 A_{a,J}(I-tA_{J,J})^{-1}A_{J,a}.
$$

The Schur complement in the trailing principal block starting at $a$ gives

$$
\det(I-tA)=\prod_{a=1}^m (1-w_a(t)).
$$

All inverses exist over formal power series. Taking the coefficient of $t^m$ and multiplying by $(-1)^m$ gives $\det A$.

Realize this coefficient by paths in an acyclic graph. Boundary states $(a,s)$ record the next factor $a$ and the number $s$ of edges already used, with $1\le a\le m+1$ and $0\le s\le m$. From $(a,s)$ skip the current factor with weight one to $(a+1,s)$, or start a walk at $a$. Each walk edge increases $s$ by one, using $A_{uv}$ as label and negating just its first edge label. A return to $a$, including a loop, goes to the next boundary. Intermediate states $(a,s,u)$ with $u>a$ record the current vertex. No transition exceeding $m$ edges is allowed. Thus paths from $(1,0)$ to $(m+1,m)$ give exactly the required coefficient. Multiply labels leaving the source by $(-1)^m$ for the final sign. The graph is acyclic by factor and length. There are at most $(m+1)^2+m^2(m+1)\le4m^3$ states.

In a topological order with source first and sink last, let $M(A)$ be the strictly upper triangular matrix of edge labels, summing any parallel labels. Then $e_1^t(I-M)^{-1}e_h=\det A$ by the path sum. Set

$$
J_0=I-M(0),\qquad N=J_0^{-1}(M-M(0)),\qquad b=J_0^{-1}e_h .
$$

The factorization $I-M=J_0(I-N)$ proves (2). This normalization removes all constant edges from $N$ and preserves strict upper triangularity.

## 2. A specialization of the inversion identity

Choose an $n$ by $h$ constant matrix $B$ of full column rank with columns in $U$ and

$$
e_i^t B=e_1^t.
$$

We can arrange that $e_j$ is either the first column of $B$ or outside its column space. Indeed if $i=j$ and $e_j\in U$ use $e_j$ first and complete by vectors with zero $i$-th coordinate. If $i\ne j$ and $e_j\in U$, choose the $h-1$ vectors of zero $i$-th coordinate to span a space missing $e_j$, possible since $\dim U\ge h+1$. In all other cases $e_j$ is already outside $U$.

Choose an invertible constant $X_0$ with $D(X_0,X_0^{-1},0)\ne0$ such that $VX_0$ restricts onto the full dual of

$$
L=\operatorname{span}(\operatorname{im} B,e_j).
$$

Indeed the latter rank requirement is a nonempty open condition since $\dim V\ge h+1\ge\dim L$ and right multiplication by invertible matrices can move $V$ to any subspace of its dimension. The denominator condition is also nonempty open by (1). Their intersection has a point over the infinite ground field, by nonvanishing of a product of nonzero polynomials after clearing determinants. Put $Y_0=X_0^{-1}$.

Choose an $h$ by $n$ matrix $R$ with rows in $VX_0$, satisfying

$$
RB=I_h,\qquad
Re_j=\begin{cases}
e_1 &\text{if }e_j\text{ is the first column of }B,\\
0 &\text{otherwise}.
\end{cases}
$$

The prescriptions on $L$ are consistent by construction. Also choose $v\in V$ with $vX_0e_j=1$. For a scalar $\lambda$ put

$$
X=X_0(I-BNR),\qquad Q=\lambda X_0 B b v .
\tag{3}
$$

These are the actual inputs to the oracle along with the constant $Y_0$.

For the proof only, introduce

$$
Y_* = X^{-1}(I+Q),\qquad T=(I-N)^{-1}-I .
$$

Since $RB=I_h$, multiplication shows

$$
X^{-1}=(I+BTR)Y_0,\qquad
Y_*-Y_0=BTR Y_0+\lambda B(I-N)^{-1}b v.
\tag{4}
$$

Both expressions are polynomial in $A$. The difference in (4) belongs to $U\otimes V$ with polynomial coefficients, since $RY_0$ has rows in $V$ and $B$ has columns in $U$. Also $NRe_j=0$, so $Xe_j=X_0e_j$. Consequently

$$
\begin{aligned}
(Y_*X-I)_{ij}
 &= e_i^t X^{-1}QXe_j\\
 &=\lambda e_1^t(I-N)^{-1}b\,vX_0e_j
 =\lambda\det A .
\end{aligned}
\tag{5}
$$

Choose $\lambda\ne0$ so that both $D(X,Y_*,Q)$ and $D(X,Y_0,Q)$ are nonzero at $A=0$. Indeed at $A=0,\lambda=0$ both values equal $D(X_0,Y_0,0)\ne0$. Avoid the finitely many roots of the two resulting polynomials in $\lambda$. This is where the zero constant part in (2) is useful.

## 3. Extracting the answer

Since $XY_*-I=Q$, identities (1) and (5) give

$$
P(X,Y_*,Q)=\lambda\det(A)\,D(X,Y_*,Q).
\tag{6}
$$

If $C$ is invariant, translation by (4) gives

$$
C(X,Y_0,Q)=C(X,Y_*,Q)=\lambda\det A.
$$

Both reduced denominators are nonzero by the preceding choice. All the inputs in (3) are affine linear in $A$, proving part 1.

If only $P$ is invariant, set $S(A)=D(X,Y_*,Q)$. Equation (6) becomes

$$
P(X,Y_0,Q)=\lambda\det(A)\, S(A),\qquad S(0)\ne0 .
$$

Here $S$ is a polynomial by (4). Replace $A$ by $tA$ in (3) and take the coefficient of $t^m$. Homogeneity of the determinant gives $\lambda S(0)\det A$. The oracle output as a polynomial in $t$ has degree at most $d$ because just its $X$ input varies. Hence $d+1$ evaluations at distinct field constants and ordinary univariate interpolation recover this coefficient by a linear combination. Divide by the fixed nonzero scalar $\lambda S(0)$, absorbed into the interpolation constants. There is no oracle call for $D$. All constants in the reduction may depend on the certificate.

Balanced sums implement the affine substitutions and the final linear combination at the claimed depth. For a general certificate both $C$ and $P$ may depend on the whole of each matrix without the stated translation invariance. The argument does not settle Question A.12 in that case.
