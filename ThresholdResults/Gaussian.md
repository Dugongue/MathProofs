# The fourth-moment identification threshold for Gaussian mixtures

This is an informal argument over the complex numbers. We combine the [fourth-moment reflection](../FourthMomentsNeverIdentifyNPlusTwoGaussians/README.md) and the [Jacobian induction](../TransferTheorems/Moments.md) with a reconstruction from the **differential of a recovered subspace**. All finite checks are specified below.

For mixtures of $k$ Gaussians in $n$ variables with unrestricted symmetric covariances, nonzero weights and total weight one, the largest $k$ generically identifiable up to permutation from all raw moments through degree four is

$$
k_4(n)=
\begin{cases}
n & 1\le n\le5,\\
n+1 & n\ge6.
\end{cases}
$$

Every smaller positive $k$ works as well. At $k=n+2$ for every $n\ge7$, the generic fibre modulo permutation consists of **exactly two** mixtures, exchanged by the covariance reflection. These are algebraic generic statements. They do not count positive real solutions.

## 1. Recovering the weighted second moment of component data

Use generating variables $x=(x_1,\ldots,x_n)$ and write $R_j$ for homogeneous forms of degree $j$ and $R_{\le j}$ for forms of degree at most $j$, allowing inhomogeneous terms. Put

$$
E_i=\exp(L_i+C_i),\quad L_i=\mu_i^t x,\quad C_i=x^t\Sigma_i x/2,\quad
Q_i=C_i+L_i^2/2,\quad Z_i=1+L_i+Q_i.
$$

The data are $f=[\sum_i w_i E_i]_{\le4}$. Temporarily allow arbitrary weights and retain the constant coefficient. This just takes the cone over the normalized problem, since division by the total weight is possible on a dense open set.

**Reconstruction lemma.** Suppose generically the spaces $[E_i R_{\le2}]_{\le4}$ form a direct sum $W$, and

$$
J(W)=\{Z\in R_{\le2}: R_2 Z\subset W\}=\operatorname{span}(Z_i).
$$

Assume $R_2$ is not contained in $J(W)$. Then $f$ determines the tensor $\sum_i w_i Z_i\otimes Z_i$ rationally.

**Proof.** Differentiating in weights, means and covariances gives precisely $W$. At a generic point this is the tangent space of the image closure by generic smoothness in characteristic zero. It is computable rationally from the point, for instance by differentiating generators of the image ideal on the smooth locus. The linear kernel defining $J$ likewise gives a rational map to a Grassmannian on a constant-rank open set. Directness implies the $Z_i$ are independent by multiplying a relation by a nonzero quadric.

Choose $q\in R_2$ outside $J$. For $Z=\sum a_i Z_i$ the tangent vector $qZ$ is realized by varying $C_i$ at speed $a_i q/w_i$ and fixing means and weights. Thus for $Z'=\sum b_i Z_i$ the Grassmannian differential, evaluated as a map from $J$ to $R_{\le2}/J$, satisfies

$$
(dJ_f(qZ))(Z')=\left(\sum_i a_i b_i/w_i\right)[q].
$$

Indeed lift $Z'$ by keeping its coefficients in the moving basis fixed and differentiate modulo $J$. The identity for $J$ holds on an open neighbourhood in parameter space, so it holds along this first-order variation. Taking the scalar coefficient of the nonzero class $[q]$ gives a nondegenerate bilinear form on $J$. Its inverse tensor is the claimed sum. This uses the image variety determined by the model, with no choice of a recovered decomposition.

### Verification of the hypotheses

The hypotheses hold generically for $2\le n\le5,\ k\le n$, for $n=6,\ k\le7$, and for $n\ge7,\ k\le n+2$.

Here are finite seed checks and the induction. Put $D=\binom{n+2}{2}$. For the last seed also form the cubic space

$$
B=\langle x_jQ_i,\ L_i^3\rangle_{i,j}.
$$

We need its listed $k(n+1)$ generators independent and $\{l\in R_1:R_2 l\subset B\}=0$.

| $n$ | $k$ | $\dim W$ | rank testing $J$ | $\dim B$ | rank testing linear forms |
|---:|---:|---:|---:|---:|---:|
| 2 | 2 | 12 | 4 | | |
| 3 | 3 | 30 | 7 | | |
| 4 | 4 | 60 | 11 | | |
| 5 | 5 | 105 | 16 | | |
| 6 | 7 | 196 | 21 | | |
| 7 | 9 | 324 | 27 | 72 | 7 |

**Reproduction.** For each row restart $s=43$. A draw updates $s$ to the least residue of $s^3+11s+7$ modulo 10007 and returns $s$ modulo 1009. Fill an $(n+2)\times n$ array and then an $(n+2)\times n\times n$ array in row-major order, even when $k<n+2$. Use their first $k$ rows for coefficients of $L_i$ and matrices $M_i$ giving $C_i=x^t M_i x$. All remaining computations are modulo 1009 in ordinary monomial coefficients. Order monomials by degree then lexicographically by nondecreasing lists of variable indices.

~~~text
For each i form E = sum of (L_i+C_i)^j / j! for j from 0 to 4, truncated at 4.
For W stack the truncated products E times all monomials of degree at most 2.
For B stack the listed cubics in the homogeneous cubic basis.
For either space take the nonzero rows V of reduced row echelon form,
with pivot column list I. Their count gives the space dimension.
For each degree-two monomial t, form a matrix P with rows the coefficient
vectors of t times each test monomial (degree at most 2 for W, exactly 1 for B).
Horizontally concatenate the matrices P - P[:,I] V over all t.
The rank of this concatenation is the test rank.
~~~

These ranks certify the open conditions over characteristic zero. The full row ranks lift by minors, and on the pivot chart the test ranks lift by clearing the invertible pivot denominators. For $J$ the kernel already contains the $k$ independent jets, so rank $D-k$ suffices. Fewer components inherit the test by deleting summands. Indeed their kernel lies in the old span and multiplication by any fixed nonzero quadric, followed by directness, forces the deleted coefficients to vanish. The projection of the generic jet span onto constants and linears has rank $\min(k,n+1)$, so it cannot contain all quadrics in the stated ranges.

**Induction.** For $n\ge7$ pass from $k=n+2$ to $k+1$ components in $n+1$ variables. The auxiliary cubic conditions propagate by taking the new quadric $y^2$ and new linear form $y+l(x)$, with $l^2$ outside the span of the old $Q_i$. Such a square exists since squares span the quadrics. Comparing the coefficient of $y$ in a dependence forces the new cube and the products $yQ_i$ to have zero coefficients. Remaining new terms are distinct monomials divisible by $y^2$. For the linear test write the candidate as $l_0(x)+u y$ and multiply by every old quadric $t(x)$. Comparing coefficients of $y$ gives $ut$ in the span of the old $Q_i$ and $l^2$, a proper subspace, so $u=0$. With this coefficient zero, independence of the old quadrics together with $l^2$ forces the coefficient of the new cube to vanish in each representation. Now setting $y=0$ shows $t l_0$ belongs to the old cubic space for every $t$, hence $l_0=0$.

For the tangent and jet tests choose old data satisfying all conditions simultaneously by openness, and use a different specialization for the new exponential, namely $e^y$. An element of the new tangent space has the form

$$
\left[\sum_i E_i(A_i+yB_i+y^2 c_i)+e^y(A+yB_0+y^2 c)\right]_{\le4},
$$

with coefficient degrees at most two, one and zero respectively. Write $B_i=b_i+M_i'$ with $M_i'$ homogeneous linear. Its coefficient of $y$ in $x$-degree three is

$$
\sum_i (M_i'+b_i L_i)Q_i-\tfrac13\sum_i b_i L_i^3.
$$

For a jet $Z=Z_0(x)+yZ_1(x)+y^2 z$ in the new kernel, represent $tZ$ this way for every quadratic monomial $t$ in the old variables. The auxiliary linear test forces the linear part of $Z_1$ to vanish. Write $Z_1=u$. Independence of the cubics now forces all $B_i=0$ in each representation.

Comparing coefficients of $y,y^3,y^4$ gives $A+B_0=ut$ and

$$
[A/6+B_0/2+c]_{\le1}=0,\qquad [A/24+B_0/6+c/2]_0=0.
$$

Substitution gives $c=0$, $B_0=0$, $A=ut$. The coefficient of $y^2$ implies $(z-u/2)t$ lies in the old jet span for every $t$, so $z=u/2$. The constant coefficient in $y$ gives $t(Z_0-u)\in W$ for all $t$. Hence $Z$ belongs to the old span plus the line generated by $1+y+y^2/2$, as needed. For a zero tangent relation the same coefficient argument with zero target kills the new coefficients and all $B_i$. Independence of the old jets kills the $c_i$, then old directness kills the $A_i$. This proves directness too. The two specializations prove nonempty open conditions, which intersect in the irreducible parameter space. This completes the induction.

## 2. The exact identification threshold

The inverse tensor of Section 1 gives all weighted products of coefficients of jets. In particular it gives the weighted second moments of the means and the polynomials $\sum w_i L_i Q_i$ and $\sum w_i Q_i^2$. The homogeneous parts of $f$ in degrees three and four are

$$
\sum_i w_i (L_i Q_i-L_i^3/3),\qquad
\sum_i w_i (Q_i^2/2-L_i^4/12).
$$

Consequently the moments of the discrete distribution of means through degree four are known, including all mixed moments by coefficient extraction.

For $k\le n+1$ the augmented means $v_i=(1,\mu_i)$ are generically independent. Contracting the known tensor $\sum w_i v_i^{\otimes3}$ in one slot gives precisely the space spanned by the $v_i v_i^t$. In a basis extending the $v_i$, the only rank-one lines in that space are the indicated squares, by diagonal rank. Normalize the vectors at coordinate zero, recover weights by linear independence, and recover each $Q_i$ from $\sum w_i v_i\otimes Q_i$ by a left inverse. Subtracting $L_i^2/2$ gives the covariances. This is generic uniqueness modulo permutation, equivalently birationality on the unordered model in characteristic zero. The case of one component is immediate from mean and covariance.

For $k\ge n+2$ reflect the component vectors of quadratic coefficients across the span of the constant and mean columns in the pairing $\langle a,b\rangle=\sum w_i a_i b_i$. That span is generically nondegenerate, as witnessed by positive real weights and affinely spanning means. Reflection preserves the weighted products above and changes generic quadrics while keeping the distinct means fixed. Thus it supplies a different mixture, as in the cited reflection theorem. For $n\le4$, already at $k=n+1$ the parameter dimension $kD-1$ exceeds $\binom{n+4}{4}-1$.

**The square case in dimension five.** Here $k=6$ gives equality of dimensions. We exhibit two regular preimages, so the generic degree modulo permutations is at least two. Take equal weights, the first five $L_i=x_i$ and $L_6=-\sum_{i=1}^5 x_i$. Let $K$ be a skew six by six matrix of linear forms with zero row sums. Put

$$
C_i=-L_i^2/6+\sum_j K_{ij} L_j.
$$

The first moment is zero. The cubic part of the mixture vanishes by skew symmetry since $Q_i=L_i^2/3+\sum_j K_{ij}L_j$. Negating all means with unchanged covariances therefore preserves every moment through four. The mean sets differ.

Here is a full-rank certificate. Start $s=43$, update $s=16807s\bmod 2147483647$ before each draw and use $s\bmod1009$. Fill the coefficients of $K_{ij}$ for $1\le i<j\le5$ in lexicographic pair order and then variable order within each pair. Complete by skew symmetry and choose the sixth column to force zero row sums in the first five rows. The sixth sum then vanishes too. The same $W$ elimination as above gives 126 pivots in 126 columns over the field of order 1009. The reflected point has the same rank by the invertible sign change in generating variables. Both are regular also after normalization since the zeroth coordinate is total weight. The complex inverse function theorem gives two inverse branches on a common open neighbourhood with parameter neighbourhoods disjoint even after permutations. This neighbourhood meets the generic locus, proving failure of generic uniqueness. Together these arguments prove the threshold in every dimension.

## 3. Exactly two unordered mixtures at the next component count

Take $n\ge7$ and $k=n+2$. By Section 1 we know the fourth tensor of the augmented means. Its middle flattening has image spanned by $v_i v_i^t$ since the squares are generically independent and the weights nonzero. Indeed after a change of basis and projective rescaling the first $n+1$ vectors are the coordinate vectors and the last is the all-ones vector, by general position.

In this basis a rank-one symmetric matrix in the span has all off-diagonal entries equal. If the common value is zero it lies on a coordinate square line. Otherwise writing the matrix as $vv^t$ shows that all coordinates are equal by comparing products with a third index. Thus exactly the original lines occur. Every competing mixture with $k$ terms must span this same flattening image because its rank is $k$. Normalization and the second moment recover the means and weights up to a common relabeling.

It remains to count the quadratic lifts. Write $V$ for the matrix with columns $v_i$ and $D_w$ for the diagonal weight matrix. The known mixed products fix $V D_w Q$ where $Q$ is the column of quadratic forms. Its kernel in component space is a line spanned by $h$ with $\langle h,h\rangle\ne0$ generically. All alternatives have the form $Q+hR$ for a single quadratic form $R$. The known weighted sum of squares gives

$$
R(2\langle h,Q\rangle+\langle h,h\rangle R)=0.
$$

The polynomial ring is a domain. Thus only the original tuple and its reflection occur, and they are distinct generically. To justify use of the reconstruction on a generic fibre, the direct tangent test makes the parametrization generically finite. The image of any proper exceptional parameter locus has smaller dimension, so a general image point avoids it. In particular no additional nongeneric preimages are lost. The two lifts therefore give the exact generic degree after quotient by permutations.
