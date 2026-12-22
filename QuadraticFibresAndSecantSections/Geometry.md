# Simultaneous derivative schemes on smoothable apolar families and universal octic sections

All schemes are over $\mathbb C$. A secant cone has its reduced structure. Border rank always means membership in that cone, with no restriction on the decompositions. Ordinary tensor border rank allows the factors to vary independently, whereas border Waring rank uses powers.

We construct forms with independently prescribed derivative matrices, up to constant pivots and zeros, while keeping every apolar algebra smoothable. A consequence is that **every affine scheme of finite type is an affine-linear section of an octic Veronese secant cone**, with the identical scheme cut out on the same slice by the ordinary eight-factor Segre secant cone and by middle flattening minors. The slice uses concise forms. The forms have a common fourth-power factor.

Related background on smoothability and ranks includes [Flavi, Jelisiejew and Michałek](https://arxiv.org/abs/2408.02754) and [Flavi, Obcowska and Seynnaeve](https://arxiv.org/abs/2606.23814). We give the needed arguments below. The main device is a family of nested linear subspaces attached to subsets of a set of letters.

## 1. A smoothing theorem for nested spaces

Let $X$ be a finite alphabet and $V$ another disjoint alphabet. Identify $V$ also with the vector space of linear forms in its letters. Write $x_S$ for the squarefree product on $S\subseteq X$. Let $\Delta$ be a nonempty downward closed collection of subsets of $X$. Assign spaces $E_S\subseteq V$ such that $E_S\supseteq E_T$ if $S\subseteq T$ in $\Delta$. Consider the differential module

$$
 W=\bigoplus_{S\in\Delta}x_S(\mathbb C\oplus E_S).
$$

**Theorem 1.** Both the algebra of constant-coefficient differential operators modulo those annihilating $W$ and its trivial extension by its dual are smoothable. The subspaces need not admit a common coordinate basis.

**Proof.** Write $u_i$ for the differential variables corresponding to $X$ and $v$ for elements of the dual $V^*$. The algebra $B$ in question has relations

$$
 u_i^2=0,\quad vv'=0,\quad u_S=0\ (S\notin\Delta),\quad
 u_S v=0\ (S\in\Delta,\ v\in E_S^\perp).
$$

Here $u_S$ is the corresponding product. Indeed the relations annihilate $W$ by nesting, and the remaining classes are independent by constant-term pairing with $W$.

Replace $u_i^2=0$ by $u_i^2=t u_i$ over $\mathbb C[t]$. This family is free with module basis obtained by choosing at each face the scalar and a basis of $V^*/E_S^\perp$. Reduction gives spanning. At any $t\ne0$ evaluate the anchors at $t\,1_T$ for all $T\in\Delta$, and project the vector letters to $E_T^*$ in a local square-zero extension $\mathbb C\oplus E_T^*$. The relations hold since $S\subseteq T$ implies $E_S^\perp\subseteq E_T^\perp$. The combined map to the product of these algebras is triangular in face size, with diagonal $t^{|T|}$ times identity. This proves independence on all nonzero fibres, hence over the parameter ring.

Every local algebra $\mathbb C\oplus U$ with $U^2=0$ smooths by deforming a basis $e_i$ to $e_i^2=s e_i$, retaining zero cross products. For $s\ne0$ the $e_i/s$ and their complementary idempotent split it. Products of such smoothings give smoothability of every nonzero fibre. In a fixed basis, smoothability is membership in the closed set of multiplication tables obtained as limits of split algebras of that dimension. Hence $B$ is smoothable.

For any multiplication table $A$ the trivial extension has law

$$
 (b,f)(c,g)=(bc,bg+cf),\qquad (bg)(a)=g(ba)
$$

on $A\oplus A^*$. Its entries depend polynomially on the table. For a split algebra this gives a product of dual numbers, which is smoothable by the preceding construction. By closedness this works for every smoothable $A$. For a specified affine embedding, lift the generating tuple as fixed vectors along the tables. The same finite list of monomials spanning at the special tuple still spans on an open neighborhood by a nonzero minor. This gives the embedded assertion as well.

## 2. Exactly isolated ranks with smoothable fibres

For a homogeneous form $F$ let $C_j(F)$ be its matrix of derivatives of order $j$, with outputs in monomial coordinates. Equivalence means invertible row and column operations, ignoring zero padding. In particular it preserves the determinantal ideals. Put $R=\mathbb C[t_1,\ldots,t_q]$.

**Theorem 2.** Given $D\ge4$ and a nonempty finite list of polynomial matrices $M_k$ of positive sizes over $R$ at distinct orders $2\le k\le D/2$, there is a homogeneous squarefree form $F$ of degree $D$, affine linear in the parameters, with the following properties.

* Every geometric fibre is concise and absolutely irreducible with smoothable apolar algebra.
* At order $j$ the matrix is equivalent over $R$ to a constant identity block plus $M_j$ if listed and $M_{D-j}^T$ if listed, with both blocks present at the center when listed there. The description allows interchanging row and column conventions consistently. Thus all minor ideals are prescribed simultaneously after the stated shifts and sums, including under nonflat base change.
* The parameter map can be taken to be an affine-linear embedding. Parameters can occur repeatedly. For fixed $D$ the number of variables and monomials is polynomial in the sizes of the linearized matrices.

**Proof.** Replace each matrix by an affine-linear one stably equivalent to it. To linearize a product $ab$ in entry $(i,j)$ for a chosen monomial summand $ab$ replace $M$ by

$$
 \begin{pmatrix}M-ab e_i e_j^T&a e_i\\-b e_j^T&1\end{pmatrix}.
$$

The Schur complement is $M$. Splitting monomials decreases the sum of their excess degrees above one. If necessary append blocks $\left(\begin{smallmatrix}1&t_i\\0&1\end{smallmatrix}\right)$ to the first matrix to force injectivity. These are constant pivots up to operations. Call the resulting affine matrices $L_k$.

For each $m\times n$ matrix $L=L_k$ take separate alphabets. Use $D-2$ anchor letters $T$, a subset $P\subset T$ of size $k-1$, and new anchor sets $T',T_p$ of size $D-2$ meeting $T$ in $P,P\setminus\{p\}$ respectively, for $p\in P$. All letters outside $T$ in these sets are unique to their set. Here $P$ is nonempty and proper. Use vector letters $Y_1,\ldots,Y_m,V_1,\ldots,V_n$. Make a list of degree $D-1$ forms

$$
 x_T(Y_i+\sum_j L_{ij}V_j),\qquad
 x_{T'}Y_i,\qquad
 x_{T_p}V_j
$$

for all indicated indices. Combine lists and take $F=\sum_G y_G G$, with a separate fresh label for each list position. The coefficients of $L$ can be read off directly. The list is linearly independent at every specialization by the distinct anchor sets and the pivot letters $Y_i$.

At a geometric point, the span $W$ of the list and all its derivatives is as in Theorem 1. The faces are subsets of any displayed anchor set. The space $E_S$ is the sum of all coefficient spaces of linear forms attached to anchor sets containing $S$. Scalar terms are obtained by differentiating a vector letter with coefficient one. This includes the empty face, at which all vector letters are present.

Over the polynomial ring, keep track of **matrices** of generators, before taking their spans. Consider the matrix whose rows are the monomials of degree $j$ in anchor and vector letters and whose columns record derivatives of degree remaining $j$ of the separate list members. Derivatives here are by individual monomial operators. A nonzero column is either a scalar multiple of one anchor monomial or a vector form times one anchor monomial. Thus different faces give disjoint matrix blocks, and the scalar part always has a unit pivot per represented face. For vector blocks the following cases exhaust the possibilities.

1. Outside subsets of $T$ only constant coordinate rows or columns occur.
2. For $S\subseteq T$ not contained in $P$, only the graph vectors $Y_i+\sum_j L_{ij}V_j$ occur. They have a unit pivot for each $i$.
3. For $S\subsetneq P$, both the entire $Y$ and the entire $V$ coordinate spaces occur, using $T'$ and any $T_p$ with $p\notin S$. All graph vectors clear.
4. At $S=P$ the graph vectors and the $Y$ coordinates occur, and no individual $V$ coordinates are supplied by auxiliary sets. Clearing the $Y$ coordinates leaves precisely $L$ up to transpose.

The empty face can be shared across lists but is entirely constant after clearing. Only the fourth case carries a variable block and it occurs in degree $k$. Write $H_j$ for this matrix with its convention chosen as rows indexed by the separate derivatives and columns by degree-$j$ monomials, so its variable block is $L$.

In $C_j(F)$ differentiation using one label gives $H_{D-j}$ and differentiation using no labels gives $H_j^T$, with the output labels distinguishing the two blocks. This follows by splitting squarefree supports into complementary sets. More precisely, for no labels the row is indexed by a degree-$j$ monomial and the column by a label and a degree-$(D-1-j)$ monomial. For one label these roles are reversed at complementary degree. Using the transpose convention for $C_j$ gives the asserted formula. Repeated derivatives and two-label derivatives give zeros. At the center both copies occur independently.

At a geometric point the nonlabel operators in the apolar algebra of $F$ give exactly $B$ from Theorem 1, since distinct labels cannot cancel. The one-label ideal has square zero and pairs perfectly with $B$ by applying products to $F$ and taking constant terms. Indeed every nonzero derivative of either kind has a coefficient detected by further differentiation of the other kind. The pairing respects multiplication, so this algebra is $B\oplus B^*$ as in Theorem 1.

The first derivatives in labels are independent by list independence. Those in the remaining variables are independent by the full degree-one part of $W$, with outputs of different label degree from the first group. This proves conciseness. In a factorization of a multilinear homogeneous form the factors have disjoint variable sets and are homogeneous, by degrees in each variable and by extreme total degrees. A label of $x_{T'}Y_i$ occurs just once, so a factor not containing that label must be a monomial. But no letter divides all terms. In each block the intersection of $T'$ and all $T_p$ is empty, and the pure labeled terms use distinct vector letters across the two types. Thus the factor is constant.

## 3. Octics with universal secant sections

**Theorem 3.** For every closed subscheme $Z\subseteq\mathbb A^q_{\mathbb C}$ there exist an affine-linear embedding $t\mapsto H(t)$ into the space of degree-eight forms and an integer $r$ such that the pullbacks of the following ideals are all exactly $I(Z)$.

* The ideal of order-$(r+1)$ minors of the middle catalecticant.
* The ideal of the reduced border Waring rank at most $r$ cone.
* The ideal of the reduced ordinary tensor border rank at most $r$ cone in eight independent slots, using symmetric polarization.

Every form in the family is concise. The two border ranks and the middle rank coincide pointwise, with value $r$ on the geometric points of $Z$ and $r+2$ elsewhere. The construction is polynomial in the length of an explicit list of monomials with exponents written in unary, counting scalar arithmetic.

**Proof.** First take the quartic construction of Theorem 2 with a single generic $m\times n$ matrix $L$ at order two and set $H=z^4 F$ for a new letter $z$. The middle derivative map splits by the number of $z$ differentiations into all five maps $C_j(F)$, up to nonzero scalar factors and zeros. It has rank

$$
 h+2\operatorname{rank} L=\dim A_F,
$$

where $A_F$ is the apolar algebra and $h$ is the total number of identity pivots for the generic construction before specializing the entries. Here the dimension equality uses the grading of the differential quotient. The middle flattening of the polarized tensor has the same rank since multiplication of four slots onto a symmetric power is surjective on each side and the pairing is differential evaluation up to a scalar. This proves both lower bounds. Conciseness follows by separating the $z$ derivative from the others by degree in $z$.

For the upper bound take the linear functional $\lambda$ on $A_F$ given by differential evaluation on $F$ at zero. For coordinate variables $a_i$ and their differential classes $d_i$ the polynomial

$$
 \lambda\left((z\,1+\sum_i a_i d_i)^8\right)
  =\binom84 4!\,z^4F(a)
$$

uses only degree four. As the algebra smooths, fix $\lambda$ and the vectors $d_i$ in a basis and use the unit in each fibre. The unit varies regularly locally, since its multiplication equations determine it uniquely by a full-column-rank linear system at the given unital table. At split tables the expression is a linear combination of $\dim A_F$ eighth powers. Closedness yields the desired upper bound.

Now choose a nonempty row $M$ of polynomial generators of $I(Z)$, using a zero polynomial if necessary. Linearize and enforce injectivity as in Theorem 2, so $L(t)$ is equivalent to $I_c\oplus M(t)$ for some $c$. Take the generic construction above in this linearized size and substitute $L(t)$ for the generic matrix. Set $r=h+2c$. The middle matrix after substitution is equivalent to $I_r\oplus M\oplus M^T$ with zero padding, so its $(r+1)$-minor ideal is exactly the ideal of the entries of $M$. These minors vanish on the ordinary secant cone upon using the symmetric middle restriction (each minor extends up to a scalar as a combination of ordinary flattening minors by choosing linear sections of the symmetric quotient). The ordinary equations restrict to equations of the Waring secant cone.

For the reverse inclusion work first in the ambient generic matrix entries. Every pulled-back Waring equation vanishes on matrices of rank at most $c$ by the pointwise upper bound. On any chart with an invertible $c$-minor, that rank condition is cut out by the entries of its Schur complement, with reduced quotient since it simply solves for the opposite block. These entries are ratios of $(c+1)$-minors by the chosen minor. For $c=0$ use all matrix entries directly. The charts cover the parameter space after substitution since the $c$-minors generate the unit ideal by stable equivalence. On each chart every Waring equation therefore pulls back into $I_{c+1}(L(t))=I(Z)$, including for nonreduced $Z$. This proves all three ideal equalities. The count follows since each linearization step removes one unit of excess degree and all anchor sizes here are two.

For instance a single parameter can have scheme length $b$ at zero by taking $M=(t^b)$. The two numerical ranks agree off zero for all choices of exponent after subtracting their offsets, while the sections retain the entire length. The construction controls **sections** with varying ambient size and threshold. It does not yield pointwise computational hardness of border Waring rank at fixed degree.
