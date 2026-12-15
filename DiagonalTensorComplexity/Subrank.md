# Hardness of border subrank for three-way tensors

*Written proof for review. No formal verification or priority claim.*

## 1. Distinguishing exact success from failure in the closure

For a field $k$, let $\Delta_r=\sum_{i=1}^r e_i\otimes e_i\otimes e_i$. The subrank $Q_k(T)$ is the largest $r$ for which linear maps on the three factors send $T$ to $\Delta_r$. Over an algebraically closed field let $\underline Q_k(T)$ use membership in the Zariski closure of the images under such maps. Over $\mathbb C$ this agrees with taking Euclidean limits because the image is constructible. Equivalently, one can use the orbit closure with $\Delta_r$ padded by zeros when $r$ fits all three dimensions. Projection proves one direction and inclusion followed by density of invertible endomorphisms proves the other.

The subrank complexity question appears in [Wigderson and Zuiddam, Example 2.20](https://www.math.ias.edu/~avi/PUBLICATIONS/Wigderson_Zuiddam_Final_2025.pdf). For background on degeneration to diagonal tensors see [Biaggi, Chang, Draisma and Rupniewski, Border subrank via a generalised Hilbert–Mumford criterion](https://arxiv.org/abs/2402.10674). The reduction below uses the two copies and selector idea from [Ganz, Complex Tensor Border Rank Is NP-Hard, Chapter 3](https://hexagonmath.org/pdf/2612.02001v1). Its target reverses the direction of degeneration. The key requirement here is to rule out even a single nonzero rank-one matrix in the negative slice space.

**Theorem 1.** There is a deterministic polynomial-time reduction from graph three-colorability to binary tensors of format $n\times n\times M$ symmetric in the first two factors. Each tensor has full flattening ranks $n,n,M$ over every field. The following conclusions hold simultaneously.

* On a positive instance $Q_k(T)=n$ over every field.
* On a negative instance $\underline Q_k(T)<n$ over every algebraically closed field, in all characteristics.

Consequently deciding border subrank at least $n$ is NP-hard over $\mathbb C$ and over the algebraic closure of each fixed prime field. Even the promise distinguishing an exact diagonal restriction of size $n$ from the impossibility of its degeneration is NP-hard. The same construction gives NP-hardness of ordinary subrank over every fixed field. No multiplicative approximation gap is claimed.

## 2. A rank-one obstruction to full border subrank

Let $W\subseteq\operatorname{Sym}_n(k)$ be the span of the matrix slices of $T$ obtained by contraction on the third leg. Write $E_i=e_i e_i^{\mathsf{T}}$. Exact subrank $n$ holds if $W$ contains the outer squares of a basis of $k^n$. Indeed select those slices by the third map, then use the inverse basis matrix on both remaining modes. Conversely, if $A M_i B^{\mathsf{T}}=E_i$ with $M_i\in W$, then $A,B$ are invertible by summing over $i$. Each $M_i$ is rank one. Symmetry makes it a nonzero scalar times the square of its first factor, and those factors form a basis.

**Lemma 2.** Over an algebraically closed field, $\underline Q_k(T)=n$ implies that $W$ contains a nonzero rank-one matrix. The same implication holds over an infinite field for degeneration by Laurent series with coefficients in that field, with the rank-one matrix defined over the field itself.

**Proof.** First obtain a valuation ring $R$ with fraction field $F$, maximal ideal $\mathfrak m$ and residue field $L$ containing $k$, together with matrices

$$
S_i=A M_i B^{\mathsf{T}}\equiv E_i\pmod{\mathfrak m},
\qquad S_i\in R^{n\times n},\quad M_i\in W_F .
$$

In the algebraically closed case use independent indeterminates for $A,B$ and the coefficients of the $M_i$ in a basis of $W$. The closure of the resulting image is irreducible and its coordinate ring embeds in the rational function field of the indeterminates. Its local ring at the target therefore embeds in an algebraic closure $F$ of that function field. By [Stacks Project, Lemma 10.50.2](https://stacks.math.columbia.edu/tag/00IA), take a valuation ring of $F$ dominating this local ring. The displayed congruences hold by domination. In the Laurent case take $R=k[[t]]$, $F=k((t))$, $L=k$ using the approximating matrices themselves.

Write $S=\sum_i S_i$ and $M=\sum_i M_i$. As $S$ reduces to the identity, $S$ is invertible over $R$ and $A,B,M$ are invertible over $F$. Set

$$
N_i=S_i S^{-1}=A M_i M^{-1} A^{-1},\qquad N=\sum_i d_i N_i
$$

with distinct $d_i\in k$. The reduction of $N$ is diagonal with entries $d_i$. Its eigenvalues $\lambda_i$ lie in $R$ and can be numbered to reduce to $d_i$. In the algebraically closed fraction field this follows by integrality of the roots and reduction of the factored characteristic polynomial. In the Laurent case each simple root lifts by successively correcting one coefficient, since its derivative is a unit. An eigenbasis matrix $U$ congruent to the identity is obtained by applying the projectors

$$
\prod_{j\ne i}\frac{N-\lambda_j I}{\lambda_i-\lambda_j}
$$

to $e_i$ for each column $i$. The denominators are units.

Put $X=A^{-1}U$ and $H=X^{-1}M X^{-{\mathsf{T}}}$, using inverse transpose. Both $H$ and $\operatorname{diag}(\lambda_i)H=X^{-1}(\sum_i d_i M_i)X^{-{\mathsf{T}}}$ are symmetric. Distinctness forces $H=\operatorname{diag}(c_1,\ldots,c_n)$ with all $c_j\ne0$. The matrices

$$
K_i=X^{-1}M_i X^{-{\mathsf{T}}}=(U^{-1}N_iU)H
$$

are symmetric. An off-diagonal entry $(K_i)_{j\ell}$ lies in both $c_\ell\mathfrak m$ and $c_j\mathfrak m$, while $(K_i)_{jj}/c_j\equiv [i=j]$ modulo $\mathfrak m$. Here symmetry controls the error from both sides, even if the basis becomes singular upon reduction.

Write column $j$ of $X$ as $s_j x_j$ with $x_j$ integral and containing a unit, by removing a coordinate of least valuation. Choose $i$ minimizing $v(c_i s_i^2)$ and set $\delta=c_i s_i^2$. For $j\ne\ell$ the square of $s_j s_\ell(K_i)_{j\ell}/\delta$ belongs to

$$
\frac{(c_j s_j^2)(c_\ell s_\ell^2)}{\delta^2}\mathfrak m^2
\ \subseteq\ \mathfrak m .
$$

Thus the entry itself has strictly positive valuation. The diagonal coefficients $s_j^2(K_i)_{jj}/\delta$ are integral and reduce to $[i=j]$. It follows that $M_i/\delta=X K_i X^{\mathsf{T}}/\delta$ is integral and reduces to $\bar x_i\bar x_i^{\mathsf{T}}\ne0$. This reduction lies in $W_L$ because the defining linear equations over $k$ persist. If $L=k$ this suffices. If $k$ is algebraically closed, the equations for an outer square in $W$ with one nonzero vector coordinate normalized to one have an $L$-point, hence a $k$-point by the Nullstellensatz. $\square$

For real Euclidean limits the lemma also holds with real output. Take $S_i\to E_i$ and use the same normalization. The separated real simple eigenvalues persist over the reals, with $U\to I$. Scale the columns of $X$ to real unit vectors and choose $i$ maximizing $|c_i s_i^2|$. The off-diagonal entries after division by $\delta$ tend to zero by the product of the two error bounds above. Passing to a subsequence fixes $i$ and gives a limit unit vector, with outer square in $W$.

## 3. The coloring construction

Let $G$ be a nonempty simple graph on $m$ vertices. Take $n=6m+2$ coordinates

$$
a,\ b,\ u_{ic},\ v_{ic}\qquad (1\le i\le m,\ 1\le c\le3)
$$

and abbreviate $t=a+b$. For a quadratic monomial $xy$ let $[xy]$ mean the single entry of a symmetric matrix indexed by $x,y$, extended linearly to quadratics. In particular $[xy]$ is never doubled, including in characteristic two. Define $W$ by requiring the following quadratics to give zero under this operation.

* $ab$, and $y^2-ty$ for each ordinary coordinate $y$ in either copy.
* $u_{ic}u_{id}$ and $v_{ic}v_{id}$ for different colors $c,d$ at the same vertex.
* $u_{ic}u_{jc}$ and $v_{ic}v_{jc}$ for each edge $ij$ and color $c$.
* $a\sum_c u_{ic}-a^2$ and $b\sum_c v_{ic}-b^2$ for each $i$.

For a nonzero square $xx^{\mathsf{T}}$ in $W$ these are actual quadratic equations in the coordinates of $x$. If both selectors vanish all ordinary coordinates square to zero. Thus precisely one selector is nonzero and we can scale it to one. Every ordinary coordinate is zero or one. In the selected copy each vertex uses at most one color by the same-vertex products and at least one by the sum equation. Adjacent vertices use different colors. Hence a negative instance has no nonzero symmetric rank-one matrix in $W$ over any extension field. Every symmetric rank-one matrix is a scalar times an outer square, so Lemma 2 applies.

Conversely fix a coloring. Use $a=1,b=0$ with $u$ the coloring indicators. In the inactive copy take either all zeros or any single coordinate equal to one with the rest zero. Every resulting vector gives a square in $W$. Subtracting the baseline vector from the other vectors gives every $v$ coordinate direction in the span of the vectors. Exchanging the copies gives all $u$ directions. The two baselines then give the selector directions as well. These $n$ vectors therefore form a basis, proving exact success over every field.

**Producing binary slices.** Take as one parameter block $[a^2]$ and all $[a u_{ic}]$. Their only requirements within the block are equal sums $[a^2]$ at the vertices. A basis is the vector with common sum one and color one chosen at each vertex, together with each single change from color one to color two or three. Subtraction of the baseline gives a basis of the zero-sum subspace over any field. The block $[b^2],[b v_{ic}]$ is identical in form. All $[a v_{ic}]$ and $[b u_{ic}]$ are free, as are all permitted off-diagonal ordinary pairs. Use one coordinate vector for each. Fill the ordinary diagonals by $[y^2]=[ay]+[by]$. No basis vector uses both summands for any $y$, so every resulting slice is binary. The remaining entries are prescribed zeros.

This is a basis in every characteristic. The third flattening has full rank. The common left kernel of the slices is zero because individual cross-copy pairs force all ordinary coordinates of a kernel vector to vanish. Then the individual $[a v_{ic}]$ and $[b u_{ic}]$ directions force the two remaining coordinates to vanish. Symmetry handles the second flattening. There are at most $n(n+1)/2$ slices, all explicitly specified in polynomial time. The classical NP-hardness of [graph three-colorability](https://www.sciencedirect.com/science/article/pii/0304397576900591) now proves Theorem 1. $\square$

## 4. Real limits and rational Laurent series

In this section the coefficient field $k$ is $\mathbb R$ or $\mathbb Q$. All constructed tensors have rational entries. For a Laurent degeneration take linear maps over $k((t))$ whose resulting tensor is integral over $k[[t]]$ and reduces to the target. Keeping rational coefficients throughout is essential for the statement over $\mathbb Q$.

**Theorem 3.** The problem of deciding whether a family of rational homogeneous quadratics has a common nonzero $k$-point reduces in polynomial time to distinguishing exact subrank $n$ from failure of Laurent degeneration to $\Delta_n$. Over $\mathbb R$ the negative case also excludes Euclidean degeneration. We obtain two consequences.

* Real Euclidean border subrank and real Laurent border subrank are each hard for the existential theory of the reals. For the promise of exact success versus failure even in the respective limit, an existential certificate for exact success suffices.
* Rational Laurent border subrank is at least as hard as Hilbert's tenth problem over $\mathbb Q$ under computable reductions.

**Reduction.** Discard redundant equations by rational linear algebra, leaving linearly independent quadratics $q_1,\ldots,q_s$ on $k^d$ with $d\ge1$. Use coordinates $a,b$, vectors $X,Y\in k^d$, vectors $w,v\in k^s$ and three vectors $U,V,Z\in k^4$. Set $c=a+b$, $q=(q_1,\ldots,q_s)$ and $\|X\|^2=\sum_i X_i^2$ with the same convention for the other vectors. Specify a symmetric matrix space by applying the bracket operation from §3 to these homogeneous equations below.

$$
ab=0,\qquad q(X)=c w,\qquad q(Y)=c v,\qquad a w=0,\qquad b v=0,
$$

$$
\|X\|^2-a^2=\|U\|^2,\qquad
\|Y\|^2-b^2=\|V\|^2,\qquad
16c^2-\|X\|^2-\|Y\|^2-\|w\|^2-\|v\|^2=\|Z\|^2.
$$

Take a basis as the slices, with $n$ the total number of coordinates. Rational elimination has polynomial bit complexity here by the determinant bounds on minors. If necessary one can pad the list of slices by zeros to have at least $n$ of them.

On a nonzero solution, $c=0$ is impossible by the last equation, $ab=0$ and the other norm equations. Exactly one of $a,b$ is nonzero. If $a\ne0$ then $w=0$ and $q(X)=0$ with $\|X\|^2\ge a^2>0$. The other case gives $Y$. Thus when the input has no nonzero solution, Lemma 2 rules out full subrank even in the indicated limits.

Conversely scale a nonzero solution by a rational number to obtain a vector $x$ with $1<\|x\|^2<4$. Set $a=1,b=0,X=x,w=0$, take $Y$ in a sufficiently small punctured ball about zero and put $v=q(Y)$. All three required squared norms of $U,V,Z$ are strictly positive. They can be realized over $k$. In the rational case every positive rational $p/q$ with positive integer numerator and denominator is a sum of four rational squares, by applying Lagrange's four-square theorem to $pq$ and dividing the coordinates by $q$.

The span of the solution vectors contains every direction in each slack block $U,V,Z$ by permuting coordinates within that block and changing a single sign. Remove these components from the vectors using linear combinations. We may also take $Y=0$ with $V=0$. Subtracting this baseline shows that the span contains the vectors $(Y,q(Y))$ in the $Y,v$ block for every sufficiently small $Y$. These span the whole block. A linear functional vanishing there gives a polynomial with linear part in $Y$ and quadratic part a linear combination of the $q_j$. It vanishes on a ball of $k$-points, so is identically zero, by density in the real ball for $k=\mathbb Q$. Independence of the quadratics gives the claim. Interchanging the two copies supplies all $X,w$ directions. Both selector directions follow by removing the known components from the two baselines. This proves exact full subrank.

**Complexity consequences.** Over the reals, nontrivial homogeneous quadratic feasibility is complete for the existential theory of the reals by [Schaefer, Cardinal and Miltzow, entry A6](https://arxiv.org/pdf/2407.18006). The positive witnesses in the promise problem are the entries of three linear maps satisfying polynomial equations. We make no upper-bound claim for unpromised border subrank. Here the existential theory of the reals can equivalently be expressed in the ordered field language or by polynomial equations with auxiliary real variables, using squares for nonnegativity and inverses for nonvanishing.

Over the rationals use Robinson's reduction to existence of a nontrivial zero of a homogeneous polynomial, as discussed in [Poonen, Remark 1.2(c)](https://arxiv.org/pdf/0712.1782). For clarity, homogeneous feasibility reduces effectively to homogeneous quadratics. For a form of positive degree $D$, introduce coordinates $z_\alpha$ for all degree-$D$ monomials. Impose $z_\alpha z_\beta=z_\gamma z_\eta$ whenever $\alpha+\beta=\gamma+\eta$, and impose the original form as a linear equation in the $z_\alpha$ multiplied by every $z_\beta$. A nonzero solution has some $z_{D e_i}\ne0$ because $z_\alpha^D=\prod_i z_{D e_i}^{\alpha_i}$. This identity follows by exchanging individual labels between pairs of monomials until all equal labels are grouped. Normalize $z_{D e_i}=1$. The same exchanges with pure $i$ monomials give $z_\alpha=\prod_j z_{(D-1)e_i+e_j}^{\alpha_j}$, yielding an actual rational zero. The converse takes all the monomials of any nonzero rational zero. Constant polynomials are handled directly. This last conversion is only asserted to be computable. No assumption on the decidability of Hilbert's tenth problem over $\mathbb Q$ is needed. $\square$

## 5. Exact subrank on binary tensors

**Theorem 4.** For every fixed field $k$, deciding $Q_k(T)=n$ on binary tensors of format $n\times n\times M$ symmetric in the first two modes and concise in all modes is polynomial-time equivalent to the existential theory of $k$ in the language of rings with integer constants. The reduction to tensors is independent of the field.

The upper bound simply asserts the existence of entries of three linear maps giving $\Delta_n$. For the reverse direction, put an existential sentence in arithmetic gate form with constants zero and one, copies, additions, products and equality constraints. Here are details to specify the encoding. For each atomic equality with difference $f$ one can use a truth variable $b$ satisfying $b^2=b$, $bf=0$ and $f h=1-b$ with a fresh variable $h$. These equations force $b$ to encode the truth of $f=0$ over every field. Use $1-b$ for negation and products for conjunction, and force the final truth value to be one. Negatives are made by addition to zero. Binary constants are produced by doubling and addition on their digits, and each intermediate result gets a distinct variable. These operations require only polynomial size.

Let $I$ index the resulting scalar variables, including named constants. Give each individual occurrence in each addition or multiplication gate a fresh copy variable tied by equality to the intended scalar, including a separate copy for the output. Include one extra unconstrained scalar variable. Let $o$ denote the named one, distinct from all fresh copies. Use $n=1+2|I|$ coordinates after all copies are included, writing them as $t,u_i,v_i$ for $i\in I$. Define the slice space $W$ by applying the bracket operation from §3 to the following equations.

* Impose $t u_i=t v_i$ for every $i$, and $t u_i=t u_j$ for each equality between scalars. Set $t u_o=t^2$ and set $t u_i=0$ for the named zero.
* For a product gate $z=xy$ with fresh copies $i,j,\ell$ of $x,y,z$ respectively impose $u_i v_j=t u_\ell$.
* For an addition gate with the same naming convention impose $u_i v_o+u_j v_o=u_\ell v_o$.

A square with $t\ne0$ may be scaled to $t=1$ and then its coordinates give exactly a satisfying assignment. Conversely every assignment gives such a square. The $2|I|$ individual coordinate vectors away from $t$ always give squares in $W$. Thus the squares supply a basis of vector directions precisely when some satisfying assignment exists. The exact criterion of §2 proves the reduction.

To see that the slice list can be chosen binary, consider the unordered matrix entries. Except for the addition equations, all affected entries are grouped by equality or forced to vanish. Use one binary indicator for each group not forced to vanish, including each unused singleton. The three entries of each addition equation are private to that equation because all gate positions use fresh copies and the second index $v_o$ is never a product input copy. The space of triples $(x,y,x+y)$ has basis $(1,0,1),(0,1,1)$ in every characteristic. Combining these disjoint blocks gives a polynomially constructible binary basis. The third flattening is injective on its dual domain by independence. The individual squares away from $t$ show that the first two modes can have no common kernel direction except possibly the $t$ coordinate. The extra scalar variable has its own pair $u_i,v_i$ subject only to $t u_i=t v_i$. This always supplies a slice with a nonzero $t$ row and does not affect satisfiability. Symmetry gives the same statement for the column mode. $\square$

This construction deliberately leaves many outer squares at $t=0$. The rank-one obstruction of Lemma 2 by itself would give no negative conclusion for this encoding. The selector constraints in §§3–4 are what allow hardness to survive degeneration.
