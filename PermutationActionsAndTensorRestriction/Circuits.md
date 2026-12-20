# The exact permanental ranks of real Cauchy matrices with prescribed columns

## 1. Statement

Fix arbitrary distinct real numbers $b_1,\ldots,b_m$, and let $a_1,\ldots,a_n$ vary over distinct real numbers avoiding them. Both sizes are positive. Put
$$
 C_{ij}=\frac{1}{b_j-a_i}.
$$
The permanental rank is the largest order of a square submatrix with nonzero permanent.

**Theorem.** The possible permanental ranks are precisely the integers $r$ with
$$
 1\le r\le\min(n,m),\qquad (n-r)(m-r)\le r.
$$
Every matrix here is totally nonsingular. In the square case the largest possible deficiency is
$$
 \left\lfloor\frac{\sqrt{4n+1}-1}{2}\right\rfloor.
$$
The same conclusions hold over every real closed field and every algebraically closed field of characteristic zero or greater than $n$. Over those algebraically closed fields each nonempty rank-$r$ stratum for prescribed columns is pure of dimension $n-(n-r)(m-r)$.

For example a $12\times12$ real Cauchy matrix can have permanental rank nine with any prescribed columns, while eight is impossible. In width $2n-2$ and $n\ge2$ the possible minimum is $n-1$. Thus for $n\ge4$ the interval of counterexamples to [Yang Yu, Conjecture A6.2](https://www.preprints.org/manuscript/202603.0035) includes every width from $\lceil3n/2\rceil$ to $2n-2$, with arbitrary prescribed real columns.

The main issue in attaining the bound is to produce a polynomial with **all roots real and simple** inside a space with prescribed first-derivative conditions. A real space of polynomials alone need not have such a member. We construct an auxiliary flag by an interlacing extremum of the master function used in the [Mukhin–Tarasov–Varchenko proof of the Shapiro conjecture](https://annals.math.princeton.edu/wp-content/uploads/annals-v170-n2-p11-p.pdf), then take complementary Wronskians. We give the construction in full.

## 2. Translating the rank problem

Any square Cauchy submatrix $T$ of order $k$ is invertible. Indeed a linear combination of the rows that vanishes gives a rational function with numerator of degree less than $k$ and $k$ distinct zeros. It is identically zero, and taking residues gives zero coefficients.

We recall Borchardt's identity
$$
 \det(T^{\circ 2})=\det(T)\operatorname{per}(T),
$$
where the square is entrywise. For completeness, vary the last column parameter $z$. The determinant times $\prod_i(z-a_i)$ has degree at most $k-1$ and vanishes at the $k-1$ fixed column parameters. By invertibility elsewhere this is a nonzero polynomial with precisely those simple zeros. The quotient $\det(T^{\circ 2})/\det(T)$ therefore has removable singularities there and tends to zero at infinity. At $a_i$ it has at most a simple pole, with residue given by the corresponding quotient for the smaller matrix deleting row $i$ and the last column, by expansion along that column. Induction starting at order one identifies these residues with the subpermanents, exactly as in the permanent expansion. This proves the identity, hence
$$
 \operatorname{prk}(C)=\operatorname{rank}(C^{\circ 2}).
$$

Let $A(z)=\prod_i(z-a_i)$. Over the real or complex numbers, the space
$$
 U_A=\{H: \deg H\le n,\ (H/A)'(b_j)=0\ \text{for all }j\}
$$
has dimension $1+n-r$. Indeed $H/A$ has arbitrary constant part and arbitrary simple-pole coefficients at the $a_i$. The derivatives impose precisely the left-kernel equations for $C^{\circ2}$ on those coefficients.

For $d=n-r$ take the Wronskian of a basis of $U_A$, with rows of derivative orders $0,\ldots,d$. The basis may have distinct degrees, proving nonvanishing since the leading coefficient is a nonzero factor times a Vandermonde determinant in these degrees. Its degree is at most $(d+1)(n-d)$ by using the $d+1$ largest possible degrees and subtracting $d(d+1)/2$. At every $b_j$, a basis adapted to vanishing has orders at least $0,2,3,\ldots,d+1$ because $A$ does not vanish there and any member vanishing there has zero derivative too. The Wronskian thus vanishes to order at least $d$, by expanding the determinant. Consequently
$$
 md\le (d+1)(n-d),
$$
the claimed necessary inequality.

## 3. An interlacing extremum

For the converse take $d=n-r\ge1$, writing
$$
 m=(d+1)q+t,\qquad 0\le t\le d.
$$
First construct $n_0=m+d-q$ rows. Sort the prescribed columns and partition them consecutively into $q$ blocks of length $d+1$ and one last block of length $t$ if $t>0$. Call these points level $d+1$. In each block insert one point of level $d$ strictly between each consecutive pair. Continue downwards by strict interlacing, stopping when the level in that block contains just one point. Denote by $X_i$ the union at level $i$, set $X_0=\varnothing$, and write
$$
 l_i=|X_i|=iq+\max(0,i-d-1+t),\qquad
 y_i(z)=\prod_{x\in X_i}(z-x).
$$

We claim the arrays can be chosen so that all the rational functions
$$
 R_i=\frac{y_{i-1}y_{i+1}}{y_i^2},\qquad 1\le i\le d,
$$
have zero residues at every finite pole. Maximize
$$
 \Phi=\frac{\displaystyle\prod_{i=1}^d\prod_{x\in X_i,\ u\in X_{i+1}}|x-u|}
 {\displaystyle\prod_{i=1}^d\prod_{\{x,u\}\subset X_i}|x-u|^2},
$$
using unordered distinct pairs in the denominator. On the interior this is strictly positive. Its logarithmic derivative in $x\in X_i$ vanishes exactly when
$$
 \sum_{u\in X_{i-1}\cup X_{i+1}}^{*}\frac{1}{x-u}
 =2\sum_{u\in X_i\setminus\{x\}}\frac{1}{x-u},
$$
where the star counts each level separately. This is precisely the zero-residue condition, by differentiating the numerator divided by $(y_i(z)/(z-x))^2$ at $x$.

Here is the boundary justification, including nested collisions. For any sequence of interior arrays approaching a boundary point, pass to a subsequence with fixed ordering of all the points and fixed ordering of the successive gaps by size. Ties between nonadjacent levels may be avoided by arbitrarily small interior perturbations preserving the limit and changing each value of $\Phi$ by a factor tending to one. Every distance is comparable, up to a constant depending only on the format, to the largest gap it spans. Thus $\Phi$ is comparable to a monomial in the gaps, by assigning each pair's exponent to that largest gap, breaking ties consistently.

Let $g_1\le\cdots\le g_k$ be the gaps tending to zero. For $j\le k$ the sum $E_j$ of their first $j$ exponents is the sum of all internal pair exponents in the clusters formed by joining points across just those $j$ gaps. Each cluster lies in one block and contains at most one fixed column, since the closed spans of the blocks are disjoint and the columns distinct. If it contains $h_i$ points of level $i$, the internal exponent is
$$
 \sum_{i=1}^d h_i(h_{i+1}-h_i+1).
$$
Each term is nonnegative since consecutive levels alternate in the block. Moreover a cluster containing a pair from adjacent levels has strictly positive exponent. Indeed $h_1\le1$ and adjacent counts differ by at most one, so vanishing of every term forces every positive count to be one and the next count to be zero. At a boundary some interlacing inequality is an equality. Thus $E_k>0$ and all $E_j\ge0$. The shrinking-gap contribution
$$
 g_k^{E_k}\prod_{j<k}(g_j/g_{j+1})^{E_j}
$$
tends to zero. This proves continuous extension by zero to the boundary. The closed array domain is compact, giving the desired interior maximum. If the array has no moving points, the conditions are empty.

## 4. Integrating the flag and taking complementary minors

For $1\le j\le d+1$ put $I_j=1$ and successively choose primitives
$$
 I_i=\int R_i I_{i+1}\,dz,\qquad i=j-1,\ldots,1,
 \qquad f_j=y_1 I_1.
$$
Here the $I_i$ are chosen separately for each $j$. All primitives can be taken rational with at most simple poles, confined to the zeros of $y_i$. Indeed by descending induction the factor $y_{i+1}$ cancels any poles of $I_{i+1}$. At a root of $y_i$ the latter is regular by strict interlacing and its derivative is zero. This is immediate if it is constant, and otherwise follows from $I_{i+1}'=y_i y_{i+2}I_{i+2}/y_{i+1}^2$ since $y_{i+2}I_{i+2}$ is regular. Thus multiplying by $I_{i+1}$ preserves the vanishing of the residue of $R_i$. Partial fractions prove the induction. In particular the $f_j$ are real polynomials.

Put $e_j=l_j-l_{j-1}$, so $e_j=q$ for $j\le d+1-t$ and $q+1$ subsequently. At infinity $R_i$ has growth exponent $e_{i+1}-e_i\ge0$. Integration therefore gives
$$
 \deg f_j=e_j+j-1.
$$
The Wronskians satisfy
$$
 \operatorname{Wr}(f_1,\ldots,f_j)
 =y_1^j R_1^{j-1}R_2^{j-2}\cdots R_{j-1}=y_j.
$$
Indeed removing the common multiplier from a Wronskian uses triangular row operations and contributes the corresponding power. After this removal the first function is one, so expansion discards it and differentiates the others. Repeat and telescope.

For each $j$ let $H_j$ be the Wronskian of all $d$ functions except $f_j$. Their degrees are distinct by the leading Vandermonde calculation. The highest degree occurs for $H_1$ and is $n_0=dq+d+t$, while $H_{d+1}=y_d$. At a column $b$ the full Wronskian vanishes. The rows of derivatives of orders $0,\ldots,d-1$ are independent there since $y_d(b)\ne0$. The derivative row of order $d$ is therefore a linear combination of them. Differentiating any complementary determinant replaces its last row by this order-$d$ row, all other terms vanishing by repetitions. Hence
$$
 H_j'(b)=\lambda_b H_j(b)\quad\text{for every }j
$$
with the same scalar $\lambda_b$.

## 5. Producing the real poles

Write $L=\deg y_d$. The degrees of $H_j$ relative to $L$ are $0,\ldots,D$, where $D=n_0-L$, with the following convention. For $t=0$ we have $D=d$ and no gap. For $t>0$ we have $D=d+1$ with precisely the term of degree $t$ missing, by the formula for $\deg f_j$.

Choose a real polynomial $P$ of degree $D$ with $D$ distinct nonzero real roots and constant coefficient one, with its degree-$t$ coefficient zero when $t>0$. Without the gap this is immediate. With the gap take a product of $D-1$ factors $1+c_i z$ with distinct positive $c_i$, writing the coefficients as $p_i$, and multiply by $1-(p_t/p_{t-1})z$. All its roots are simple and the added root is positive.

Write $P(z)=\sum_s c'_s z^s$ and denote by $B_s$ the monic complementary polynomial of degree $L+s$ for each available exponent. Thus $B_0=y_d$. For large real $M$ put
$$
 A_M(z)=\sum_s c'_s M^{-s}B_s(z).
$$
On bounded intervals this converges to $y_d$ with its $L$ distinct real roots away from all columns. Meanwhile $M^{-L}A_M(Mz)$ converges to $z^L P(z)$. The $D$ simple nonzero real roots of $P$ give $D$ additional distinct real roots escaping to infinity, by sign changes. Hence $A_M$ has $n_0$ distinct real roots disjoint from all $b_j$.

Use these roots as row parameters. By §4 the complementary polynomials span a $(d+1)$-dimensional subspace of $U_{A_M}$, so the deficiency is at least $d$. For any deficiency $d'$ the bound in §2 is equivalent to
$$
 n_0\ge m+d'-\lfloor m/(d'+1)\rfloor.
$$
The right side is strictly increasing in $d'$, and equality holds at $d$. Thus the rank is exactly $n_0-d=m-q$.

Finally the inequality in the theorem gives $n\ge n_0$. Add $n-n_0$ rows, each increasing the rank of the entrywise square by one. This is possible until the desired rank $r\le m$ because the rows $((b_j-a)^{-2})_j$ span the entire space even after finitely many parameters $a$ are excluded, by independence of the rational functions with distinct poles. The same spanning argument starting from no rows proves the case $d=0$. The real closed field assertion follows by transfer for each fixed format.

## 6. Algebraically closed fields

Fix an algebraically closed field $K$ of characteristic zero or greater than $n$. The Wronskian argument in §2 works unchanged since the degrees between zero and $n$ are distinct in $K$. Keep $n_0,d$ as above. We seek a subspace $U\subset K[z]_{\le n_0}$ of dimension $d+1$ for which the two functionals of value and first derivative have joint rank at most one on $U$ at each column. Impose also the degree bounds of §5, meaning that the ordered degrees of a basis in echelon form are at most the corresponding ordered degrees of the complementary polynomials there.

These conditions are closed in the product of the affine column space and the Grassmannian, all defined over $\mathbb Z$. The degree bounds use lower bounds on dimensions of intersections with coordinate subspaces. The image in affine space over $\operatorname{Spec}\mathbb Z$ is closed by projectivity. It is the entire space because §§3–5 provide solutions over the reals for all distinct real columns, a set whose images are dense even in this integral model. Indeed an integer polynomial vanishing at all those points is zero. Every geometric fibre thus has a solution over its algebraically closed ground field.

For distinct columns the resulting space could a priori have base points. But the unused Wronskian weight is $(d+1)(n_0-d)-md=t$. The degree gap in §5 lowers the sum of the largest $d+1$ allowed degrees by exactly $t$. Thus the Wronskian has degree at most $md$. At each column the rank condition implies vanishing weight at least $d$ and a base point there would give at least $d+1$. A common zero elsewhere likewise adds positive weight. Hence there are no affine base points and the degree pattern is exact.

A general member now has full degree with simple roots, avoiding all columns. Indeed the simultaneous value and derivative conditions at an arbitrary point are independent except at finitely many points, by the nonzero Wronskian. The incidence of members with a repeated root therefore has dimension strictly less than the space of members, since each exceptional point still imposes at least one equation. Choose such a general member as denominator. The rest of §5 applies unchanged. $\square$

## 7. Dimension of the rank strata

Fix the distinct columns in the field $K$ of §6 and a realizable rank $r$. Write $d=n-r$ and $N=(d+1)(n-d)$. We now use the Grassmannian of $(d+1)$-planes in the polynomials of degree at most $n$, without imposing degree gaps. Its dimension is $N$. Taking the projective Wronskian defines a finite morphism to the projective space of polynomials of degree at most $N$. Indeed the Wronskian coefficients are linear in Plücker coordinates and have no common zero by §2. The morphism pulls the hyperplane bundle back to the ample Plücker bundle, so a positive-dimensional projective fibre is impossible.

Impose joint rank at most one of value and derivative at the $m$ columns. Every component has dimension at most $N-md$, since the Wronskian is divisible by $\prod_j(z-b_j)^d$ as in §6, and the resulting projective linear space has dimension $N-md$. On the open set where value is a nonzero functional at every column, equality holds for every component. Indeed in a local basis and at each column, the derivative must be proportional to the value. Dividing by one nonzero value gives just $d$ equations per column. The dimension bound for a locus cut out by $md$ equations gives the reverse inequality.

Over that open set choose a projective member $[A]$ of the plane, adding $d$ dimensions. Require $A$ to have degree $n$, only simple roots, and no zero at any column. In addition require $\dim U_A=d+1$. These are open restrictions since $U_A$ always contains the plane and is given by linear equations with coefficients depending on $A$. The resulting incidence is nonempty by the rank theorem and pure of dimension $N-md+d$. Forgetting the plane identifies this incidence with the rank-$r$ locus of denominators. Indeed the plane must be $U_A$, which depends regularly on the coefficients on this constant-rank locus by Gaussian elimination. Ordering the distinct roots is a finite étale cover, preserving the local dimensions. Thus the desired dimension is
$$
 N-md+d=n-(n-r)(m-r).
$$
In particular the codimension agrees with the one for ordinary rank in the space of unrestricted rectangular matrices, despite the prescription of every column parameter. $\square$
