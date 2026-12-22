# Sparse moment recovery for Gaussian mixtures

Work over $\mathbb C$ with $k$ components in $n$ variables, nonzero weights $w_j$ summing to one, means $\mu_j$ and symmetric covariance matrices $\Sigma_j$. Write $m(P)$ for the raw moment of a polynomial $P$ defined by the generating function

$$
m(\exp(t^T X))=\sum_j w_j\exp(t^T\mu_j+t^T\Sigma_jt/2).
$$

Recovery means generic rational recovery up to permutation, equivalently generation of the invariant function field $K$ of the ordered parameters. Its transcendence degree is $D=k\binom{n+2}{2}-1$. These informal arguments build on the exponential-tilting method of P. V. Kramarenko-Byrd, [The sharp 3k-moment threshold](https://doi.org/10.5281/zenodo.24432966), and the [fourth-moment covariance reflection](../FourthMomentsNeverIdentifyNPlusTwoGaussians/README.md), Theorem 1. No priority claim is made.

## 1. A directional recovery bound from any moment defect

Fix $r\ge2$ and any nonzero linear form $Y$ on the observations. Let $d$ be $D$ minus the generic Jacobian rank of the moments through order $r$. Then the following moments generate $K$:

$$
m(X^\alpha Y^j),\qquad |\alpha|\le r,\quad 0\le j\le d+1.
$$

In particular only one fixed direction is needed for all differentiations beyond the starting order.

**Proof.** Take $Y=X_1$ by a coordinate change. Define a derivation $\delta$ by

$$
\delta w_i=w_i(\mu_{i1}-m(Y)),\quad
\delta\mu_i=\Sigma_i e_1,\quad \delta\Sigma_i=0.
$$

It respects normalization and permutations. Differentiating the generating function gives $\delta m(P)=m(YP)-m(Y)m(P)$. If $K_j$ is the field of the displayed data up to index $j$, then $K_{j+1}=K_j(\delta K_j)$.

If this extension is algebraic, differentiating the minimal polynomial of each generator over $K_j$ shows its derivative lies in $K_{j+1}$, since the polynomial derivative in that generator is nonzero by separability. Thus $K_{j+1}$ is stable and all subsequent fields coincide. The starting transcendence degree is $D-d$ by the characteristic-zero Jacobian criterion. At least one of the first $d+1$ steps is algebraic.

It remains to justify that the infinite strip recovers the parameters. The series $m(\exp(tY))$ determines the distinct generic pairs $(\mu_{i1},\Sigma_{i11})$ and weights. Indeed exponentials of distinct linear-quadratic polynomials without constant terms are independent over polynomials. Along a complex ray avoiding ties in the real parts of distinct quadratic coefficients and then distinct linear coefficients, divide by the fastest exponential. Its polynomial coefficient would tend to zero, impossible for a nonzero polynomial. Formal identities here are entire identities.

The series $m(X_a\exp(tY))$ now determine the polynomial multipliers $\mu_{ia}+t\Sigma_{ia1}$ after factoring out weights. For $m(X_a X_b\exp(tY))$ the multipliers are the products of these linear polynomials plus $\Sigma_{iab}$. This recovers all parameters up to simultaneous permutation. Since the infinite strip has stabilized at finite order, the resulting generically injective map on the quotient is birational in characteristic zero.

## 2. Exact fourth-order finiteness threshold in every dimension at least seven

For every $n\ge7$, the moments through degree four are generically finite on the normalized Gaussian mixture model exactly for $k\le n+2$. This fills the intervening dimensions in the [previous fourth-order table](../FourthMomentsNeverIdentifyNPlusTwoGaussians/README.md). We use a single base dimension and a separate cubic independence induction.

**The tangent test.** Temporarily take independent unnormalized weights and include the moment of order zero. Write $x$ for the generating variables,

$$
E_i(x)=\exp(L_i(x)+C_i(x)),\qquad
L_i=\mu_i^T x,\quad C_i=x^T\Sigma_i x/2,\quad
Q_i=C_i+L_i^2/2.
$$

The linear forms $L_i$ and quadrics $Q_i$ can be prescribed independently. At nonzero weights full column rank means precisely that

$$
\left[\sum_i E_i(x) A_i(x)\right]_{\le4}=0,\quad \deg A_i\le2
\quad\Longrightarrow\quad A_i=0\ \text{for every }i.
$$

Indeed weight, mean and covariance derivatives multiply the corresponding exponential by a basis of the polynomials of degree at most two, up to invertible column scalings. Brackets truncate by total degree.

**Auxiliary independence.** For $k=n+2$ and generic data in $n\ge7$ variables the following cubics are linearly independent:

$$
x_j Q_i\quad (1\le j\le n,\ 1\le i\le k),\qquad L_i^3\quad(1\le i\le k).
$$

The base check is below. To pass to $n+1$, retain the old forms and add $Q_{k+1}=y^2$, $L_{k+1}=y+L(x)$ in a new variable $y$. Choose $L^2$ outside the span of the old quadrics, possible since squares span all quadrics and $\binom{n+1}{2}>n+2$. In a relation, the coefficient of $y$ is a combination of the independent old quadrics and three times the coefficient of the new cube times $L^2$. It forces the new cube coefficient and all coefficients of $yQ_i$ for old $i$ to vanish. The remaining new products are the distinct monomials $x_j y^2,y^3$, independent of the old cubics. This specialization proves the generic assertion by openness.

**Jacobian induction.** Suppose the tangent test holds generically at $n,k=n+2$. Choose data satisfying both open conditions simultaneously, possible by irreducibility. Keep the old exponentials independent of $y$ and add just $E_{k+1}=\exp(y)$. Write a tangent relation in $n+1$ variables as

$$
\left[\sum_{i=1}^k E_i(x)(A_i+y B_i+y^2 c_i)
+e^y(A+y B+y^2 c)\right]_{\le4}=0,
$$

where the three coefficient types have degrees at most two, one and zero in $x$. The coefficient of $y$ in degree three in $x$ comes only from the old terms. Write $B_i=b_i+M_i$ with $M_i$ linear homogeneous. Since the cubic part of $E_i$ is $L_i Q_i-L_i^3/3$, this coefficient is

$$
\sum_i (M_i+b_i L_i)Q_i-\tfrac13\sum_i b_i L_i^3=0.
$$

Auxiliary independence forces every $B_i=0$. The full coefficient of $y$ now gives $A+B=0$, so $A$ is at most linear. The coefficient of $y^3$ gives $A/6+B/2+c=0$, hence $A=3c$ is constant. The coefficient of $y^4$ gives $A/24+B/6+c/2=A/24=0$. Thus all new coefficients vanish. The coefficient of $y^2$ in degree two in $x$ gives $\sum_i c_i Q_i=0$, so all $c_i=0$. Finally the old tangent test kills every $A_i$. This proves full rank in the next dimension. Specializing to a zero covariance is legitimate for testing a polynomial minor.

Deleting components preserves independence. Normalize weights as in the check below. In the opposite direction, for $k\ge n+3$ use the weighted pairing of Section 3. The orthogonal complement of the constant and mean columns has dimension at least two and is generically nondegenerate. Its orthogonal group fixes those columns and acts on the raw second-moment quadrics while preserving the first four moments by the formulas below. In an orthonormal two-plane a generic vector of coefficients has a nonconstant orbit under rotations, yielding a positive-dimensional family even modulo permutations. This proves the exact finiteness threshold.

**Two reproducible base checks.** Both are in dimension seven with nine components. For the auxiliary test start with $s_0=43$ and $s_{i+1}=(s_i^3+11s_i+7)\bmod 10007$ using least nonnegative residues. From $s_1$ fill the nine linear forms by rows, then the nine quadrics by rows using lexicographic monomials $x_a x_b$ with $a\le b$ and no extra off-diagonal multiplier. Form the coefficient matrix in lexicographic cubic monomials with nondecreasing indices. For each component take the seven products in variable order followed by the cube of its linear form. Elimination modulo 1009 as below gives 72 pivots in 84 rows.


For the tangent test restart the sequence. Use unnormalized weights all one, including the zeroth moment as output. Start $s_0=43$ and take $s_{i+1}$ to be the least nonnegative residue of $s_i^3+11s_i+7$ modulo 10007. Starting at $s_1$, fill a $k\times n$ mean array and then a $k\times n\times n$ array $B$ in row-major order. Set $\Sigma_i=B_i+B_i^T$. Perform the following elimination modulo 1009. Indices $a,b$ are sorted lists with repetitions, ordered by length then lexicographically. Use list subtraction with multiplicities.

~~~text
For component i set E_i(empty) = 1.
For a = (j, tail) of length at most 4 set
  E_i(a) = mean[i,j] E_i(tail)
         + sum over positions l of tail of
           Sigma_i[j,tail[l]] E_i(tail with position l removed).
For each row a of length 0 to 4 and column (b,i) with length(b) <= 2:
  if b is not contained in a set entry to zero
  otherwise start c = a, f = 1
    for each j in b:
      multiply f by the multiplicity of j in c
      remove one occurrence of j from c
    set entry to f E_i(c)
For each column in order (b first, i second):
  move first unused row with nonzero entry there to the next pivot position
  divide that row by its pivot and eliminate the column below
~~~

The pivot count is 324 in 330 rows, exhausting the columns. The recurrence follows from differentiating the Gaussian generating function. The columns are weight, mean and covariance derivatives, with diagonal covariance derivatives doubled. Thus full rank lifts to characteristic zero. Rescaling all weights to sum one preserves full rank and restricting to the normalization hyperplane removes one dimension, since the discarded zeroth moment is the total weight.

## 3. A single fifth moment resolves the fourth-order ambiguity

For every $n\ge7$ and $k=n+2$, moments through degree four together with $m(Y^5)$ for any one fixed nonzero linear form $Y$ recover the generic mixture. Degree four alone fails. The exact generic threshold is therefore five.

**Proof.** Write $F$ for the fourth-order field. The extension $K/F$ is finite separable. Section 1 implies that all fifth moments together generate $K$ over $F$. Any two distinct embeddings over $F$ therefore differ on some fifth moment. Evaluating the difference on $m((v^T X)^5)$ gives a nonzero polynomial in $v$ by the multinomial expansion. There are only finitely many embedding pairs, so some complex $v$ separates all embeddings. Its one scalar moment generates $K$ over $F$. Invertible coordinate changes act transitively on nonzero forms and preserve the fourth-order field, proving the claim for every fixed direction.

For the lower bound, use the weighted bilinear pairing $\langle u,v\rangle=\sum_i w_i u_i v_i$. Generically the span of the constant and mean columns is nondegenerate of dimension $n+1$, as witnessed by positive weights and real affinely spanning means. Reflect the vector of raw second moment quadrics $S_i(x)=x^T\Sigma_i x+(\mu_i^T x)^2$ across this span. The reflection fixes means and weights and determines new covariances by subtraction. With $a_i=\mu_i^T x$, moments two through four are weighted sums respectively of $S_i$, $3a_i S_i-2a_i^3$ and $3S_i^2-2a_i^4$. These sums are invariant. Generic quadrics change and distinct means rule out a relabeling.

## 4. A sparse design with one more scalar than the parameter dimension

For every $n,k$, take any coordinate basis $Y,X_2,\ldots,X_n$. The following $D+1$ scalar moments suffice:

* $m(Y^j)$ for $1\le j\le3k$.
* $m(X_aY^j)$ for $2\le a\le n$ and $0\le j<2k$.
* $m(X_a X_b Y^j)$ for $2\le a\le b\le n$ and $0\le j<k$.

For $k\ge2$ deleting the last pure moment $m(Y^{3k})$ destroys generic recovery, using the univariate lower bound of Kramarenko-Byrd cited above.

**Proof.** First consider the univariate marginal. Before normalization, the Jacobian of moments zero through $3k-1$ at zero variances and distinct means acts on test polynomials by evaluation and first and second derivatives at the means, up to nonzero column factors. These functionals are independent because a polynomial of degree below $3k$ vanishing to order three at all $k$ points is zero. Normalization gives zero defect at $3k-1$. Section 1 with that starting order gives recovery through $3k$.

Choose any ordering of the recovered components. Write $A_i(t)=w_i\exp(\mu_{i1}t+\Sigma_{i11}t^2/2)$ in the chosen coordinates. For each $a\ge2$ the second group of observations gives the first $2k$ Taylor coefficients of

$$
\sum_i A_i(t)(\mu_{ia}+t\Sigma_{ia1}).
$$

The linear system is generically invertible by the same polynomial argument with double zeros at zero variances. For each pair $a,b\ge2$, subtract the now known coefficients of $\sum_i A_i(t)(\mu_{ia}+t\Sigma_{ia1})(\mu_{ib}+t\Sigma_{ib1})$ from the third group after conversion to Taylor coefficients. The remainder gives the first $k$ coefficients of $\sum_i A_i(t)\Sigma_{iab}$, an invertible system generically by simple zeros. The solutions respect permutation. The count is $3k+2k(n-1)+kn(n-1)/2=D+1$.

Finally the same two invertible steps work for arbitrary values of the mixed observations above any generic univariate parameter tuple. Consequently the mixed observations are free additional coordinates over the univariate model. Every generic univariate rival matching through $3k-1$ lifts to a distinct rival for the reduced design. More explicitly the univariate map is generically finite and dominant by the first Jacobian calculation, so exceptional tuples where a linear system fails map into a proper closed subset after taking closure. The univariate lower bound therefore applies without imposing any extra genericity assumption on a chosen rival.

