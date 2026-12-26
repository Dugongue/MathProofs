# Every additive submonoid occurs as the attainment set of a two-by-two matrix

For a matrix $H$ over a commutative ring, write $b_l$ for the inner rank of its $l$-fold direct sum, the least $q$ allowing a factorization through a free module of rank $q$. Let $\beta=\lim_{l\to\infty} b_l/l$, which exists by subadditivity. The set of $l$ for which $b_l=l\beta$, together with zero, is closed under addition.

**Theorem 1.** Let $\Gamma\subseteq\mathbb Z_{\ge0}$ be any additive submonoid containing a positive integer. There is a finite free commutative algebra over $\mathbb Z$ with integral multiplication table and a two-by-two matrix $H$ over it with the following properties after base change to **any** field $k$.

* The resulting algebra $R$ is local Artinian with residue field $k$ and maximal ideal $\mathfrak m$ satisfying $\mathfrak m^3=0$, $\mathfrak m^2\ne0$.
* Every entry of $H$ belongs to $\mathfrak m^2$. Its asymptotic inner rank is one.
* For every positive $l$,
$$
\operatorname{irank}_R(H^{\oplus l})=l
\quad\Longleftrightarrow\quad l\in\Gamma .
$$

In particular one fixed matrix size and one fixed radical length suffice for arbitrary numerical semigroups, including ones with long gaps between attaining repetitions. The algebra varies with the semigroup. No field size or characteristic assumptions are needed.

The proof turns equality in a factorization lower bound into matrix equations on the hidden free coordinates. Only symmetric bilinear forms enter the ring multiplication. We use paired copies of variables and symmetric equations whose two off-diagonal blocks encode a product and its reverse.

## 1. A rank lower bound that fixes the factors at equality

For finite free coordinate spaces $V,W$ and a symmetric bilinear map $\mu:V\times V\to W$, make an algebra
$$
R=k\oplus V\oplus W,\qquad
(a,v,w)(b,v',w')=(ab,av'+bv,aw'+bw+\mu(v,v')).
$$
The unit is $(1,0,0)$. Products of two elements of $V\oplus W$ belong to $W$, which annihilates $V\oplus W$, proving associativity by multilinearity. Elements with nonzero scalar part are invertible by the finite geometric series. This gives the required local structure. We specify $\mu$ by a list of symmetric coefficient matrices on a fixed basis of $V$, one matrix per coordinate of $W$. At the same time specify a two-by-two scalar matrix in each $W$ coordinate of $H$. All scalar and $V$ coordinates of $H$ are zero. The construction works verbatim as an integral multiplication table when the coefficients are integral.

Two basis symbols of $V$ are $e,f$. For basis symbols $u,v$ write $[u]$ for the bilinear coordinate $x_u y_u$ and, when $u\ne v$, write $[u,v]$ for $x_u y_v+x_v y_u$. Use the following first three coordinates with their indicated targets, where $E_{ij}$ are matrix units of size two.
$$
\begin{array}{c|c}
\text{bilinear coordinate}&\text{target}\\ \hline
[e]+[f]&I_2\\
[e]&E_{11}\\
[e,f]&E_{12}+E_{21}
\end{array}
$$
In particular $\mathfrak m^2\ne0$.

Permute the rows and columns of $H^{\oplus l}$ so each target matrix becomes its tensor product with $I_l$. Suppose it factors as $AB$ through $R^q$. Let $A_0,B_0$ be the scalar parts, $A_u,B_u$ the coefficients at symbols of $V$, and $a,b$ the ranks of $A_0,B_0$. Then
$$
A_0B_0=0,\qquad A_0B_u+A_uB_0=0 .
$$
Restrict the first target equation to $\ker B_0$ and project the output modulo $\operatorname{im}A_0$. All terms involving a scalar part disappear. For $u=e,f$, $B_u$ sends $\ker B_0$ into $\ker A_0$, and $A_u$ sends $\operatorname{im}B_0$ into $\operatorname{im}A_0$. Each resulting product $A_uB_u$ therefore factors through the space $\ker A_0/\operatorname{im}B_0$ of dimension $q-a-b$. The restricted and projected identity has rank at least $2l-a-b$. Consequently
$$
2l-a-b\le2(q-a-b),\qquad q\ge l+(a+b)/2. \tag{1}
$$

At equality $q=l$ both scalar parts vanish. Every bilinear coordinate now gives exactly the sum of the corresponding matrix products $A_uB_v$. The first equation says that $G=(A_e\ A_f)$ is invertible with inverse the vertical stack of $B_e,B_f$. The next two equations make $G$ commute with $E_{11}\otimes I_l$ and $(E_{12}+E_{21})\otimes I_l$. Thus $G=\operatorname{diag}(T,T)$ for some invertible $T$. Changing basis in the hidden coordinates, we may assume
$$
A_e=\binom I0,\quad A_f=\binom 0I,\qquad
B_e=(I\ 0),\quad B_f=(0\ I),
$$
where all identities have size $l$.


## 2. Encoding paired product equations

For each matrix variable $X_i$ add two distinct symbols $x_i,y_i$ to $V$ and three further bilinear coordinates with zero targets:
$$
[e,x_i],\qquad [f,y_i],\qquad [f,x_i]+[e,y_i].
$$
At width $l$ the first equation forces $A_{x_i}$ to have only its first block nonzero and $B_{x_i}$ to have only its first block nonzero, with opposite coefficients. The second does the same in the other position. The last equates the two variables. Explicitly
$$
A_{x_i}=\binom{X_i}{0},\quad B_{x_i}=(-X_i\ 0),\qquad
A_{y_i}=\binom{0}{X_i},\quad B_{y_i}=(0\ {-X_i}).
$$

Thus $[f,x_i]$ gives the matrix with upper right block $X_i$, lower left block $-X_i$ and zero diagonal. Any homogeneous linear relation on the $X_i$ can be imposed by a linear combination of these coordinates, with target zero. Also
$$
[x_i,y_j]\quad\text{gives}\quad
\begin{pmatrix}0&-X_i X_j\\ -X_j X_i&0\end{pmatrix}.
$$
This applies also to $i=j$, since the two symbols are distinct. In particular no division by two occurs.

**Lemma.** For any finite list of homogeneous linear relations and paired relations
$$
\sum_{i,j}c_{ij} X_i X_j=d I,\qquad
\sum_{i,j}c_{ij} X_j X_i=d I,
$$
with integral coefficients, one can arrange that the rank in (1) equals $l$ exactly when the relations have a solution in $l$ by $l$ matrices over $k$.

Indeed for each pair add a coordinate $\sum c_{ij}[x_i,y_j]$ with target $-d(E_{12}+E_{21})$. The preceding argument proves necessity. Conversely assign the displayed factors to each symbol, use the normalized $e,f$ coordinates and take all scalar and $W$ coordinates of the factors zero. The relations give the required product. This proves the lemma.

## 3. Prescribing dimensions

Every additive submonoid of the nonnegative integers containing a positive member is finitely generated. For instance take its least positive member and the least member of each occupied residue class modulo it. Write a finite positive generating list as $d_1,\ldots,d_m$.

We now specify a system from the lemma. Use one variable $J$ and variables $P_{i,a}$ for $1\le i\le m$, $1\le a\le d_i$. Write $P_p$ for a variable with combined index $p=(i,a)$. Require
$$
J^2=I,\qquad
\sum_p P_p=J,\qquad
P_p^2=P_p J=J P_p,\qquad
P_pP_q=P_qP_p=0\quad(p\ne q).
$$
Each quadratic requirement is paired with its reverse. For each $i$ and $2\le a\le d_i$ put $p=(i,1)$, $q=(i,a)$ and introduce a new variable $T$ for that pair, with
$$
T^2=P_pJ+P_qJ,\qquad
T^2=JP_p+JP_q,\qquad
P_p T=T P_q,\qquad T P_p=P_q T.
$$
These also have the required paired form.

In any solution the operators $E_p=JP_p$ are pairwise orthogonal idempotents summing to the identity. Indeed $J$ commutes with all $P_p$, and $E_p^2=P_p^2=E_p$. Thus their images give a direct sum decomposition of $k^l$. We claim that the images within a fixed group $i$ have equal dimensions. The image of $P_p$ equals that of $E_p$ because $J$ preserves it and is invertible. The last two equations for $T$ send the image of $P_p$ into the image of $P_q$ and vice versa. On their sum $T^2=E_p+E_q$ is the identity, so these two restrictions are inverse isomorphisms. Writing the common dimension in group $i$ as $n_i$ gives
$$
l=\sum_i d_i n_i .
$$
This argument uses no eigenspace decomposition of an involution and remains valid in characteristic two.

Conversely for any such expression of $l$ use a direct sum with $d_i$ summands of dimension $n_i$ for each $i$. Take $J=I$, take the $P_p$ to be the coordinate projections, and let each $T$ exchange the designated two summands by inverse isomorphisms and vanish elsewhere. Zero-dimensional summands are allowed. This gives a solution.

## 4. The limiting rank

For this integral algebra and matrix the lemma shows $b_l=l$ precisely on the positive members of $\Gamma$, and (1) gives $b_l\ge l$ everywhere. Choose any positive $d\in\Gamma$ and write $l=ad+r$ with $0\le r<d$. Direct sums of width-$d$ factorizations and trivial width-two factorizations give
$$
l\le b_l\le ad+2r=l+r.
$$
Hence $\beta=1$ in every characteristic, as required. $\square$

For example with generators $6,9,20$, the average reaches one exactly at the positive sums of those three sizes. With the single generator $d$ it reaches one exactly at multiples of $d$, although the matrix always has just two rows and two columns before repetition.

The ring structure is essential to the claim. This construction varies the symmetric multiplication map into the square of the radical. For a different regime in which the ring is a truncated polynomial plane and the matrices have prescribed local data, see [the interval classification](../CriticalAttainmentClassification/README.md).
