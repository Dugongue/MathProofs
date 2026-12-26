# One integral matrix with asymptotic inner rank unattained over every field

**Theorem 1.** There exist a commutative algebra free of finite rank over the integers and a two-by-two matrix $H$ over it such that, after base change to **any** field $k$, the algebra $R$ is Artinian local with residue field $k$, its maximal ideal has cube zero, and
$$
\operatorname{irank}_R(H^{\oplus l})=l+1\qquad(l\ge1).
$$
Thus the asymptotic inner rank is one but is never attained. This includes a fixed matrix over a finite commutative ring, by taking $k$ to be the binary field.

Here inner rank means minimum width of a free matrix factorization. We give the integral construction by finite lists of equations. A general translation is useful in its own right.

**Theorem 2.** Given any finite system of noncommutative polynomial equations with integer coefficients, one can construct an integral algebra and a two-by-two matrix as above with inner rank at least $l$ on $l$ copies over every field. Equality holds exactly if $l=3n$ and the system has a solution in matrices of size $n$ over that field. If the system admits uniformly bounded rank errors in every size divisible by a fixed integer, the construction can be made to give rank at most $l+1$ everywhere. Here the error bound and the integer must be uniform in the fields under consideration.

The proof combines a paired-equation construction with a three-block representation of directed products. For Theorem 1 we use a relation from the Baumslag–Solitar group with parameters two and three. For context on its finite-dimensional commutation consequence for unitaries see Tobias Fritz, [On infinite-dimensional state spaces](https://arxiv.org/abs/1202.3817). We need arbitrary invertible matrices over arbitrary fields and a bounded rank error model. Both arguments are given below.

## 1. A system with no exact solutions in positive dimension

Use invertible matrices $A,B,T$ satisfying
$$
A^2=B^3,\qquad TA=BT,\qquad AB-BA\ \text{invertible}. \tag{1}
$$
Invertibility is imposed by including a two-sided inverse variable and both product equations. Thus this is a finite system of polynomial equations.

Suppose an exact solution exists and extend the field to an algebraic closure. The eigenvalues of $A$ and $B$ agree with multiplicities, since they are similar. There is a permutation $\sigma$ of their common eigenvalue list such that $\lambda_i^2=\lambda_{\sigma(i)}^3$. On a cycle of length $m$ this gives $\lambda_i^{3^m-2^m}=1$. Every eigenvalue has order prime to six.

In positive characteristic the matrices therefore have finite order, by Jordan form and the finite prime-power order of unipotent matrices. Let $d$ be their common order. Equality of the orders of $A^2$ and $B^3$ gives $\gcd(d,2)=\gcd(d,3)$, so both equal one. Both matrices are powers of $A^2=B^3$ and commute.

In characteristic zero $A$ is a polynomial in $A^2$. Indeed the distinct eigenvalues have distinct squares and the map $z\mapsto z^2$ has nonzero derivative at each. At a root $\lambda$ the element $z^2-\lambda^2$ generates the maximal ideal modulo $(z-\lambda)^n$, so its powers through degree $n-1$ form a basis there. Choose a polynomial in the square variable representing $z$ on each such truncated block and combine by the Chinese remainder theorem at the distinct squares, taking $n$ at least the largest block size. Since $B$ commutes with $A^2$, this again gives commutation. Either case contradicts the last requirement of (1).

## 2. Bounded errors in all dimensions divisible by six

For $m\ge1$ use permutation matrices on the $6m$ basis labels
$$
(i,j,x)\in\mathbb Z/2\times\mathbb Z/3\times\mathbb Z/m.
$$
Let $A$ flip $i$, adding $i$ to $x$ using representatives zero and one. Let $B$ increment $j$ and add $b_{ij}$ to $x$, where the two rows of the integer table $b$ are
$$
(1,1,-1),\qquad (0,0,1).
$$
Then $A^2=B^3$ is translation by one on the last coordinate. The cycles of $A$ are three cycles of length $2m$ and those of $B$ are two cycles of length $3m$. Join the cycles in each permutation into a single cycle by changing one outgoing edge on each original cycle. The resulting permutations are conjugate, so a permutation matrix $T$ gives $\operatorname{rank}(TA-BT)\le5$.

The permutations $AB$ and $BA$ agree on the first two coordinates. Their shifts differ on the six fibers by $1,1,-2$ and the negatives of these integers. Hence $(BA)^{-1}AB$ is a union of at most eight cycles, because translation by a nonzero integer $u$ modulo $m$ has at most $|u|$ cycles. The kernel of a permutation minus identity consists of the functions constant on each cycle over any field. Therefore $AB-BA$ has nullity at most eight.

Choose a partial inverse of $AB-BA$ by inverting it from a complement of its kernel onto its image and taking zero on a complement of the image. Both inverse equations have errors of rank at most eight. All other inverse variables can be exact. This gives the required uniform approximation to (1).


## 3. From directed products to equations stable under reversal

We prove the translation of Theorem 2. Introduce intermediate variables for products so the original system consists of homogeneous linear combinations of named variables, product equations $XY=Z$, and a distinguished variable required to be identity. Include that variable in the linear combinations for constant terms. In an approximate solution the product variables can be evaluated exactly and only final linear relations have errors.

First construct a system in three times the original dimension whose equations are closed under reversing the order in each quadratic monomial. Take three orthogonal idempotents $P_1,P_2,P_3$ with sum $I$, requiring all off-diagonal products zero. A variable $U$ assigned to a pair $i<j$ must satisfy
$$
P_iU=UP_j,\qquad UP_i=P_jU,\qquad P_kU=UP_k=0
$$
for the remaining index $k$. Thus in the direct sum given by the three images of the projections it has only the $ij$ and $ji$ blocks.

Take two such variables $S_{12},S_{23}$ with squares $P_1+P_2$ and $P_2+P_3$ respectively. Their two blocks are inverse isomorphisms between the indicated summands. All three summands have equal dimension $n$, and bases can be chosen so these two exchanges have identity blocks. Put
$$
S_{13}=S_{12}S_{23}+S_{23}S_{12}.
$$
For each original variable introduce copies $X_{12},X_{23},X_{13}$ supported as above. Impose
$$
X_{12}S_{23}+S_{23}X_{12}=X_{13},
\qquad
S_{12}X_{23}+X_{23}S_{12}=X_{13}.
$$
The upper blocks of its three copies are identical and likewise the lower blocks. For the identity variable set all three copies to the respective $S_{ij}$. For linear relations use the $13$ copies. For $XY=Z$ impose
$$
X_{12}Y_{23}+Y_{23}X_{12}=Z_{13}.
$$
Its upper block reads $XY=Z$ in the upper blocks. The lower block reads the reversed relation in the lower blocks. Thus any solution gives an original solution. Conversely put the original matrices in the upper blocks and their transposes in the lower blocks to obtain all equations. This also converts rank errors bounded by $c$ in the original system into errors at most $2c$, since the only inexact relations may be taken to be the last linear ones.

For use below homogenize with a central variable $J$, imposing $J^2=I$ and $JX=XJ$ on every other variable. Replace each linear monomial in the system by $XJ$ and leave scalar multiples of $I$ unchanged. Take each resulting quadratic equation and its word reversal. This does not change existence. Given a homogeneous solution, the matrices $XJ$ satisfy the previous equations, since $(XJ)(YJ)=XY$. Conversely take $J=I$. Reversals are automatic in this direction by the symmetric relations or the explicitly paired requirements above. We have obtained a finite system of pairs
$$
\sum c_{ij}X_iX_j=dI,\qquad \sum c_{ij}X_jX_i=dI. \tag{2}
$$
It is solvable in dimension $l$ exactly if $l=3n$ and the original system is solvable in dimension $n$.

If approximations of rank error at most $c$ exist in dimensions divisible by $a$, use $J=I$ on those three-block constructions in dimensions divisible by $3a$. For an arbitrary $l$ take the largest such multiple at most $l$, allowing an empty block, and pad each variable by zero on the remaining coordinates. Each equation in (2) has error rank at most $2c+3a$. This bound is independent of $l$.

## 4. A commutative local algebra for the paired equations

We include the algebra construction for completeness. Take free integral coordinate spaces $V,W$ and the algebra
$$
\mathbb Z\oplus V\oplus W,\qquad
(a,u,c)(b,v,d)=(ab,av+bu,ad+bc+\mu(u,v))
$$
for a symmetric bilinear map $\mu:V\times V\to W$. Products of three elements of $V\oplus W$ vanish, giving associativity. After base change this ideal is the radical with quotient $k$. The target matrix has only $W$ components.

A coordinate of $W$ is specified by a symmetric form and a scalar two-by-two target. For distinct basis symbols $i,j$ of $V$ denote by $B_{ij}$ the form $u_i v_j+u_j v_i$ and by $B_i$ the form $u_i v_i$. Use two symbols $e,f$ and add the three form-target pairs
$$
(B_e+B_f,I_2),\qquad (B_e,E_{11}),\qquad
(B_{ef},E_{12}+E_{21}).
$$
For every variable $X_i$ of (2) use two additional symbols $x_i,y_i$ and the three zero-target forms
$$
B_{e x_i},\qquad B_{f y_i},\qquad B_{f x_i}+B_{e y_i}.
$$
For each pair (2) add the coordinate
$$
\left(\sum c_{ij} B_{x_i y_j},-d(E_{12}+E_{21})\right).
$$
We allow additional symbols in these last coordinates as described in Section 5.

Suppose the repeated target factors through $q$ coordinates. Group the rows and columns by the two original positions so every target becomes its tensor product with $I_l$. Denote the factors by $F,G$, with scalar parts $F_0,G_0$ and symbol coefficients $F_i,G_i$. The zero scalar and $V$ parts require
$$
F_0G_0=0,\qquad F_0G_i+F_iG_0=0.
$$
If the scalar ranks are $a_0,b_0$, restrict the first target to $\ker G_0$ and project modulo $\operatorname{im}F_0$. Its rank is at least $2l-a_0-b_0$. Terms involving the scalar parts disappear. Each of the two products on $e,f$ now factors through $\ker F_0/\operatorname{im}G_0$ by the displayed identities, so
$$
2l-a_0-b_0\le2(q-a_0-b_0).
$$
In particular $q\ge l$, and equality forces both scalar parts zero.

At equality $(F_e\ F_f)$ is invertible with inverse the stack of $G_e,G_f$. The other two initial equations make it commute with the first block projection and with the block exchange. It is therefore block diagonal with identical blocks. Changing the hidden basis gives
$$
F_e=\binom I0,\qquad F_f=\binom 0I,\qquad
G_e=(I\ 0),\qquad G_f=(0\ I).
$$
The three zero-target equations per variable give exactly
$$
F_{x_i}=\binom{X_i}{0},\quad G_{x_i}=(-X_i\ 0),\qquad
F_{y_i}=\binom{0}{X_i},\quad G_{y_i}=(0\ {-X_i}).
$$
Indeed the first two force the respective supports and signs and the third identifies the remaining blocks. The upper-right and lower-left blocks for $B_{x_i y_j}$ are then $-X_i X_j$ and $-X_j X_i$. This proves equivalence at width $l$ with (2), since conversely these assignments give a factorization with all scalar and $W$ parts zero.


## 5. One additional free coordinate repairs all bounded errors

Suppose (2) has rank errors at most $C$ per equation in every positive dimension. For each equation pair use $2C$ fresh symbols $z$ in $V$, disjoint between pairs. Add $B_{ez},B_{fz}$ with target zero for each such symbol. In the coordinate for that pair alone add the sum of the forms $B_z$ on its fresh symbols. At width $l$ each such symbol must have both coefficient matrices zero, by the two new equations and the normalized $e,f$ coordinates. Thus the equality criterion is unchanged.

At width $l+1$ place the approximate solution in the first $l$ hidden coordinates as above. Its error at each paired coordinate has rank at most $2C$ since there are two off-diagonal blocks. Express the required correction as a sum of $2C$ column-row products, padding by zeros. For each summand place its two vectors as the two factor coefficients of its own fresh symbol on the final hidden coordinate alone. All mixed terms with $e,f$ vanish by disjoint support. Each $B_z$ supplies the specified column-row product, and the corrections for different coordinates are independent. This proves the width bound in Theorem 2, using $C=2c+3a$ from Section 3. All lists are finite with integer coefficients.

Apply this result to (1). Sections 1 and 2 allow $a=6$, $c=8$, uniformly over every field, while no exact positive-dimensional solution exists. Thus every repeated inner rank is strictly larger than $l$ and at most $l+1$. This proves Theorem 1. $\square$

The argument also realizes the zero submonoid as the set of attaining repetitions with zero adjoined. Together with [two-by-two attainment universality](../TwoByTwoAttainmentUniversality/README.md), it follows that **every** additive submonoid of the nonnegative integers occurs over every field, using a commutative local algebra with radical cube zero, a two-by-two matrix and asymptotic inner rank one.
