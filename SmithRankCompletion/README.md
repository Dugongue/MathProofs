# Constant directional rank with a nonadditive free rank gap

Let $k$ be any field, $h\ge5$, and $R=k[x,y]/(x,y)^h$. Inner rank is the least size of a factorization through a free module over $R$. On every projective direction substitute $x=\alpha t$, $y=\beta t$ over the algebraic closure and read the nonzero Smith entries modulo $t^h$.

**Theorem 1.** Put
$$
H=\begin{pmatrix}
x^3&y^3&x^2y^2\\
0&x^{h-1}&0\\
-y^{h-1}&0&0
\end{pmatrix}.
$$
On every direction $H$ has precisely two nonzero Smith entries, of orders $3$ and $h-1$. For every positive integer $r$,
$$
\operatorname{irank}_R(H^{\oplus r})
=2r+\left\lceil\frac{r}{h+2}\right\rceil. \tag{1}
$$
In particular the ordinary inner rank of one copy is three. The asymptotic inner rank per copy is $2+1/(h+2)$, strictly between the constant directional rank and the one-copy cost. The defect over the directional lower bound grows without bound.

The sum of the two orders for a single copy is $h+2$. Thus the sufficient threshold $h+1$ in [directional Smith lifting](../DirectionalSmithLifting/README.md) is sharp. The proof gives a more general exact reduction of inner rank to completing a consecutive interval of coefficients of a homogeneous polynomial matrix.

## 1. Inner rank by formal lifts

We use the following two-variable fact. The inner rank of any matrix over $R$ is the least fraction-field rank among its lifts to $P=k[[x,y]]$. One inequality follows by lifting both factors of a factorization over $R$. Conversely, for a formal matrix of rank $q$ intersect its rational column space with the ambient free $P$-module to get $F$. If $xu=yv$ with $u,v\in F$, then $u/y=v/x$ lies in $F$ by coordinate divisibility and membership in the rational space. Hence $F/yF$ is torsion-free over $k[[x]]$, therefore free. The module $F$ is finite since $P$ is Noetherian. Lifts of a basis generate $F$ by Nakayama's lemma and are independent by dividing any nonzero relation by the least power of $y$ and reducing. Thus $F$ is free of rank $q$. Expressing the columns in its basis and reducing modulo $(x,y)^h$ proves the fact.

## 2. A general coefficient completion formula

Choose integers $3\le a<b=h-1$ and positive sizes $r,s$. Set $D=a+b$ and $N=D+h$. Let $C$ be an $r$ by $s$ matrix of homogeneous polynomials of degree $a+1$. Consider
$$
M(C)=
\begin{pmatrix}
x^a I_r&y^a I_r&C\\
0&x^b I_r&0\\
-y^b I_r&0&0
\end{pmatrix}
\quad\text{over }R.
$$
Let $q(C)$ be the least rank over $k(x,y)$ of a homogeneous degree-$N$ polynomial matrix $F$ of size $r$ by $s$ satisfying
$$
F\equiv x^b y^b C\pmod{(x^D,y^D)}. \tag{2}
$$
In this degree the condition prescribes precisely the coefficients of $x^i y^{N-i}$ with $h+1\le i\le D-1$. Every assignment of matrices to this interval occurs for a choice of $C$, since subtracting $b$ from the exponents gives the allowed monomials of degree $a+1$.

**Theorem 2.** Every direction has $r$ nonzero Smith entries of order $a$ and $r$ of order $b$, and
$$
\operatorname{irank}_R M(C)=2r+q(C). \tag{3}
$$

*Directional data.* On a direction with $\alpha\ne0$, use the first upper block as pivot at order $a$. Clearing its row produces a block in the last column below it of order at least $b+1=h$, hence zero. The remaining second block column has the invertible scalar $\alpha^b$ times $t^b I_r$ in its middle block. This gives the indicated list. At $\alpha=0$ use the other upper block and the last row block in the first column instead.

*Upper bound.* Every $F$ in (2) is of the form
$$
F=x^b y^b C-y^D B_2+x^D B_3
$$
where $B_2,B_3$ are homogeneous of degree $h$. Use these as the two lower blocks of the last column of a lift of $M(C)$. Over the fraction field the first $2r$ columns are independent. Their annihilator is spanned by the rows of
$$
\begin{pmatrix}x^b y^b I_r&-y^D I_r&x^D I_r\end{pmatrix}.
$$
The rank of the lift is therefore exactly $2r+\operatorname{rank} F$, proving the upper bound.

*Lower bound.* Allow every entry of a formal lift to change arbitrarily at degrees at least $h$. To compare orders substitute $x=t$, $y=zt$ over $k(z)[[t]]$. The substitution is injective on formal series and so preserves fraction-field rank. Use the first two block rows and first two block columns as a pivot rectangle $A$. It is invertible over $k(z)((t))$ since after dividing its two block rows by $t^a,t^b$ its reduction is upper triangular with identity diagonal blocks.

Write the remaining blocks as
$$
\begin{pmatrix} A&B\\ E&G\end{pmatrix}.
$$
The Schur complement $G-EA^{-1}B$ has size $r$ by $s$. For each entry multiply by $\det A$ to get the corresponding bordered determinant. We show that its first possible coefficient, at order $rD+h$, is the corresponding entry of $F(1,z)$ for some $F$ satisfying (2).



Divide the upper $r$ rows of this bordered matrix by $t^a$ and the other $r+1$ rows by $t^b$. Every entry in the last column is divisible by $t$. At order one after these divisions, only the constant terms in the first $2r$ columns and the linear terms in the last column matter. In the first two block columns the constant matrix is
$$
\begin{pmatrix}
I_r&z^a I_r\\
0&I_r\\
-z^b I_r&0
\end{pmatrix}
$$
restricted to the selected rows. The linear coefficients of the last block column are $C(1,z),B_2(1,z),B_3(1,z)$, where the last two come from the homogeneous degree-$h$ terms of the arbitrary corrections. Corrections to the upper last block have order at least $h-a\ge2$ after division. Taking the bordered determinant thus gives the entry of
$$
z^b C(1,z)-z^D B_2(1,z)+B_3(1,z).
$$
Restoring the row powers gives order $rD+b+1=rD+h$ as claimed.

Since $\det A$ has leading term $t^{rD}$, dividing the Schur complement by $t^h$ gives a power series matrix with constant term $F(1,z)$. Its fraction-field rank is at least the rank of that constant term, which is the rank of $F$ by homogeneity. Thus every lift costs at least $2r+q(C)$. This proves (3). $\square$

## 3. A single prescribed coefficient

Now take $a=3$, $s=r$, $C=x^2y^2 I_r$. Up to row and column permutations this is $H^{\oplus r}$. Write $m=h+1$. Then $D=m+1$ and $N=2m$, so exactly one coefficient is prescribed in (2). It is the coefficient of $x^m y^m$, required to be $I_r$.

For any completion $F$, let $q$ be its rank and take the univariate matrix $F(z,1)$. The image of its columns over $k[[z]]$ is a free module of rank $q$, as a finite submodule of a free module over a discrete valuation ring. After reduction modulo $z^{m+1}$ the resulting column span has $k$-dimension at most $(m+1)q$. The coefficient of $z^m$ applied to the original columns gives the $r$ independent columns of $I_r$. Consequently $q\ge\lceil r/(m+1)\rceil$.

Conversely partition the coordinates into consecutive groups of size at most $m+1$. On a group of size $l$ take the rank-one polynomial block
$$
\left(x^i y^{m-i}\right)_{0\le i<l}
\left(x^{m-j}y^j\right)_{0\le j<l}^{\mathsf T},
$$
where both lists before transposition are columns. Its middle coefficient is the identity since $m+i-j=m$ exactly for $i=j$. Use these blocks diagonally with zeros elsewhere. Their total rank attains the lower bound. Equation (3) now gives (1). $\square$

The direct sums in (1) have identical local Smith orders on every direction. The additional rank records a global polynomial constraint on their simultaneous lifts. Its exact value depends on how many independent columns can be recovered from one coefficient of a low-rank polynomial matrix.
