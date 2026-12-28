# Fixed numbers of matrix slices over every finite field

Fix $m\ge3$. A source consists of $m$ independent uniform draws from the indicated matrix or form space over $\mathbf F_q$. The word independent here refers to the sampling law. All groups act on labeled modes. We allow special-linear changes on the slice coordinates, together with independent special-linear row and column changes for rectangles or a single special-linear change of variables for forms.

**Theorem 1.** For the following families there is an invariant, deterministically recognizable open set of sources on which comparison with every target and the exact count of rational transporters are deterministic polynomial-time in the dimensions and $\log q$. Recovery of a transporter when one exists is deterministic polynomial-time for polynomially bounded characteristic. Use the usual explicit finite-field representation.

* Square matrices of side $a$, or symmetric bilinear, alternating or quadratic forms on $a$ variables, with failure probability $q^{-\Omega_m(a)}$.
* Rectangles with sides $a\le b$ and $mab-a^2-b^2\ge\epsilon a^2$ for fixed $\epsilon>0$, with failure probability $q^{-\Omega_{m,\epsilon}(a)}$.

The bounds hold for all sufficiently large $a$, uniformly in $q$, including fixed small fields. In the rectangular statement any fixed limiting ratio strictly between $1$ and $(m+\sqrt{m^2-4})/2$ is allowed. The square case is included directly. For complementary formats the same exponential density holds conditional on full slice rank. Without conditioning add $O(q^{-(m+1)})$ to the failure bound.

The proof uses no enumerative degree or marked-point hypothesis. In particular it treats every fixed slice count from three onward in the listed families. The running-time exponents can depend on $m$. This gives no polynomial bound for unbounded slice count.

## 1. The open conditions

For a list $M(x)=\sum x_i M_i$ require that the only strict pairs $XM_i=M_iY$ are common scalars. Also require that the stabilizer of the tensor line in the product of the projective linear groups have zero Lie algebra. Use the independent groups for rectangles and the congruence and slice groups for forms. For quadratics in characteristic two apply both tests to the alternating polar list. In odd characteristic use the corresponding symmetric list. For either quadratic case test the actual quadratic identity during comparison.

The Lie test means that every tuple of infinitesimal matrices sending the tensor to a scalar multiple of itself by the sum of the mode actions consists entirely of scalar matrices. In a congruence mode the action is $M\mapsto XM+MX^{\mathsf T}$. Matrices modulo scalars model the Lie algebra of the projective group in all characteristics; no traceless complement is assumed. These tests are linear, commute with field extension and define invariant opens. They imply independent slices, since otherwise a nonscalar matrix on the slice mode can annihilate the tensor. For rectangles the Lie test already implies the strict test by using opposite actions on the two sides.

Zero tangent space implies that the geometric projective stabilizer is finite, since the identity is isolated and translation applies to all its points. Hence the projective comparison to any target is empty or finite. We use the stronger linear criterion because it admits both a recognition test and a uniform probability estimate.

## 2. Counting possible infinitesimal matrices

For an $n$ by $n$ matrix modulo addition of scalars let $g$ be the largest geometric eigenspace dimension, $r=n-g$, and $A_X$ the sum of squares of all Jordan column lengths, listed separately for each eigenvalue. Write $D_X=n^2-A_X$. Since the column lengths sum to $n$ and the largest is $g$, we have
$$
nr\le D_X\le 2nr .
$$

For fixed $r,D_X$ with $r>0$, the number of rational matrices modulo scalar addition is at most $q^{D_X+8r}$. To prove this, the commuting algebra has dimension $A_X$ by summing the minima of paired Jordan block lengths. On rational primary cyclic summands its quotient by the radical is the product of full matrix algebras over the residue fields, one per distinct elementary divisor $f^j$, of size given by its multiplicity. Indeed reducing equal-length blocks modulo $f$ gives these factors. Compositions going through a different length vanish in the corresponding residue, and the kernel is nilpotent: in a long sequence of block maps, each increase in length forces a positive $f$-power, as does each equal-length step in the kernel; strictly decreasing runs have bounded length. Distinct primaries do not mix. Thus the unit proportion is bounded below by $1/4$ per type, since $\prod_{i\ge1}(1-2^{-i})>1/4$ by separating the first two factors and bounding the tail below by one minus its sum.

If $g>n/2$ the unique dominant eigenvalue is rational. Shift it to zero. Shortening every zero-primary block by one gives a rational similarity type of size $r$ which recovers the original by lengthening and padding to $g$ zero-primary blocks. There are at most $r+1$ elementary-divisor types before shortening. Otherwise use size $n\le2r$. Invariant factor lists of total degree $k$ number at most $2^k q^k$ by compositions and monic coefficients. Thus type counting costs at most $q^{4r}$, the unit loss at most $q^{4r}$, and each class before that loss has size at most $q^{D_X}$. This proves the estimate. For $r=0$ there is one scalar class.

For a sum of operators in two modes the maximum eigenspace dimension is at most $\sqrt{A_X A_Y}$. Indeed the matrix equation pairs blocks at eigenvalues $\lambda,\rho-\lambda$ and counts their minimum lengths. The sum is a dot product of paired Jordan columns, bounded by Cauchy–Schwarz. Adjoining an operator on a space of dimension $m$ multiplies an eigenspace cap by at most $m$ by the same minimum-length formula. Conversely a nonscalar operator there alone gives a cap of at most $m-1$ times the other dimension, even when combined with the other operator.

## 3. Rectangles and reflection

First let $a\le b\le ma/2$. A Lie failure gives rational $X,Y,Z$ modulo scalars, not all scalar, and a rational eigenvalue for the sum of the three actions. Rational witnesses suffice by linearity. The last matrix and eigenvalue cost at most $q^{m^2+1}$ choices. Put $x=D_X/a^2,y=D_Y/b^2$. By Section 2 the eigenspace codimension less $D_X+D_Y$ is at least
$$
mab(1-\sqrt{(1-x)(1-y)})-a^2x-b^2y
\ \ge\ \tfrac12 a^2x+\tfrac{mab}{8}(x-y)^2.
$$
Indeed the arithmetic mean less the geometric mean of $1-x,1-y$ is at least $(x-y)^2/8$, and $mab/2-b^2\ge0$.

If $X$ is nonscalar and $r_Y\le a/64$, the first term alone leaves $\Omega(a)$ after subtracting $8(r_X+r_Y)$ since $a^2x\ge ar_X$. If $r_Y>a/64$, then $y>1/(32m)$, so either $x\ge y/2$ or $|x-y|\ge y/2$ and the estimate leaves $\Omega_m(a^2)$ before the linear loss. If $X$ is scalar and $Z$ nonscalar the codimension is at least $ab$. For $y<1/(4m)$ one has $D_Y\le ab/8$; otherwise use the square term. If $X,Z$ are scalar and $Y$ nonscalar then the $b$-mode support is proper. This costs probability at most $\sum_{i=0}^{b-1}q^{i-ma}$ by the flattening rank formula. Summing over polynomially many integer parameters proves the exponential bound.

### Beyond the middle range

Represent a tensor of full $b$-mode rank as an injection of a $b$-space into the tensor product of the other two spaces. Its image is a uniform $b$-subspace. Infinitesimal projective symmetries correspond exactly to projective pairs on the other spaces preserving this image infinitesimally. Indeed for each such pair its restricted operator on the image uniquely determines the remaining operator modulo scalars by the line equation. Passing to the annihilator preserves the test by negative transpose and replaces $b$ by $b'=ma-b$ in the dual product. Uniform subspaces go to uniform annihilators; choosing a uniform ordered basis there gives the uniform reflected tensor conditioned on full rank.

If $b>ma/2$ make this reflection, reordering the sides if needed. The positive quantity $H=mab-a^2-b^2$ is unchanged. At every stage the smaller side $u$ satisfies $H\le (m^2/4-1)u^2$ by completing the square. Thus both sides and the complementary dimension at every reflection are at least a positive constant times the initial $a$. If $b'\ge a$ the middle range is reached. Otherwise the new maximum is $a<2b/m$. The initial ratio is less than $m$, so the number of steps is bounded in terms of $m,\epsilon$. The full-rank failure probabilities at all steps are exponentially small in the initial $a$ by the same flattening estimate. Passing to conditional probabilities divides by factors $1-q^{-\Omega_{m,\epsilon}(a)}$ at most a bounded number of times. This proves the claim. Reflection is used only for the density proof; no orientation information is discarded in the actual comparison.

## 4. Congruence lists

Put $n=a$ and let $W$ be the symmetric or alternating space. For fixed $X$ consider
$$
XM\pm MX^{\mathsf T}=\rho M,\qquad M\in W .
$$
The minus sign may be interpreted as an equation in the full matrix space. Each solution space has dimension at most $(A_X+n)/2$. In Jordan coordinates (changing $M$ by congruence), paired off-diagonal blocks contribute at most half of their full-space count because one determines the transpose partner. Each diagonal block contributes at most its length by the same intertwiner equation. The full-space count is at most $A_X$ for either sign by column pairing. Thus the codimension in $W$ is at least $D_X/2-n$.

For $0<r\le n/12$ shift the dominant eigenvalue to zero, adjusting $\rho$ as necessary. At least $n-2r$ singleton zero blocks occur, because shortening the zero-primary blocks leaves total dimension $r$. Split off all $s$ such singletons. On the remaining $n-s$ coordinates the zero eigenspace has dimension $n-s-r$. At $\rho=0$ the mixed blocks therefore lose $sr$ dimensions, and at $\rho\ne0$ the singleton square vanishes, losing at least $\binom s2\ge sr$ for large $n$. Thus the uniform codimension is at least $(n-2r)r$ in this range.

For the projective Lie test the plus operator on $W$ is combined with $Z$ on the slice space. The codimension estimates multiply by $m$. For $r\le n/12$ the excess over $D_X+8r$ is at least
$$
[m(n-2r)-2n-8]r=\Omega_m(nr).
$$
For $r>n/12$ it is at least $(m/2-1)D_X-mn-8r=\Omega_m(n^2)$. Scalar $X$ and nonscalar $Z$ cost at least $\dim W$ in codimension. Section 2 and a union bound give the desired probability.

For strict pairs transpose $XM_i=M_iY$ to get $M_iX^{\mathsf T}=Y^{\mathsf T}M_i$. The plus operator for $X-Y^{\mathsf T}$ annihilates every slice. After the Lie test this forces $X-Y^{\mathsf T}=\lambda I$. Hence $XM_i-M_i X^{\mathsf T}=-\lambda M_i$ for every $i$. Apply the same two estimates independently to the $m$ slices, now with a common scalar and no $Z$. This excludes nonscalar $X$ with exponentially small error and then $Y$ is scalar as well. The proof includes characteristic two. Uniform quadratics at two have uniform alternating polar matrices by surjectivity of polarization onto alternating forms.

## 5. A polynomial number of kernel charts

The remaining argument gives the algorithm on the open set. It uses fixed-variable polynomial elimination but must first eliminate the many entries of the large matrices without an exponential list of minors.

Reject a target failing the same invariant tests. Use a projective slice transformation $P$, normalizing the first nonzero entry to one and requiring invertibility. For a quadratic comparison use the polar matrices here. With source $M$ and target $N$, form the linear system
$$
H(P)(A,Y)= A M(Px)-N(x)Y=0
$$
coefficientwise. It has $D=a^2+b^2$ columns and $R=mab$ rows, with $a=b$ for forms. An invertible pair implies kernel dimension one by composing with its inverse and using strict scalarity. If $R<D-1$ no such pair exists.

Use a $(D-1)$ by $R$ polynomial matrix $T(t)$ with entries $t^{ij}$, both indices starting at one. Form the column of signed maximal cofactors of $T(t)H(P)$ and expand it as $\sum_j t^j v_j(P)$. There are polynomially many coefficients since the degree in $t$ is at most $RD^2$, and their degrees in $P$ are at most $D-1$. All polynomials are constructible by polynomial-size arithmetic on dense coefficient lists in a fixed number of variables, for example using division-free determinants.

At every specialization with $\operatorname{rank}H=D-1$, select any independent $D-1$ columns for the proof. For these columns choose the row basis greedily in decreasing index order. It is componentwise largest when the indices of each basis are sorted increasingly, since the greedy choice contains a basis of every terminal row segment within its selected rows. In the Cauchy–Binet expansion of the compressed minor, a basis with indices $j_1<\cdots<j_{D-1}$ contributes top degree $\sum_i i j_i$ in its $T$-minor. This term occurs uniquely by strict rearrangement. The greedy basis alone attains the largest such degree, with nonzero original minor as coefficient up to sign. Thus the compressed matrix has rank $D-1$ over the rational function field even in small characteristic. Its kernel is the original kernel after scalar extension. Every coefficient vector therefore belongs to that kernel and at least one is nonzero.

Use one chart for each possible first nonzero coefficient vector: require all preceding vectors zero, $H(P)v_j(P)=0$, and both matrices $(A_0,Y_0)$ of that coefficient invertible. These last conditions also rule out every wrong-rank specialization. For rectangles put $B_0=Y_0^{-\mathsf T}$. Then $A_0M(Px)B_0^{\mathsf T}=N(x)$. For forms impose
$$
A_0 M(Px) A_0^{\mathsf T}=\mu N(x),\qquad \mu\ne0.
$$
For quadratics require the full equality $Q_{\rm source}(Px)(A_0^{\mathsf T}v)=\mu Q_{\rm target}(x)(v)$, including the square coefficients in characteristic two. This implies the polar equation. Such a scalar is uniquely determined by a fixed nonzero target coefficient. Every genuine comparison satisfies these checks by the uniqueness of the kernel line.

The charts have a fixed number of variables: the entries of $P$, at most one scalar $\mu$, and inverse variables for the product of the nonvanishing tests. Their degrees and numbers of equations are polynomial in the dimensions for fixed $m$. Every geometric point is the projection of an ordinary projective comparison. The latter is finite by Section 1, using the polar comparison as an upper bound in characteristic two. All auxiliary variables are unique regular functions of the normalized $P$ on each chart. Thus the chart algebras are zero dimensional when nonempty, with no reducedness assumption needed.

## 6. From finite charts to rational counts

In fixed variable count the Gröbner basis degree and ideal membership bounds give polynomial field cost to obtain the finite chart algebras and multiplication tables. One may compute bounded-degree ideal intersections by linear algebra on monomial multiples using the membership bound, at a degree sufficient for a degree-compatible basis. The dimension of each finite algebra is polynomial by Bézout. Impose $P_{ij}^q-P_{ij}=0$ by repeated squaring **inside** each finite algebra and quotienting by the generated ideal. The result is reduced and split over the base field: the entries now generate a quotient of the algebra of functions on the finite grid, and localization at the nonvanishing tests and adjoining the determined scalar add no extra elements. Its rank counts rational projectivities without multiplicity. The first-entry and first-cofactor conventions make different charts disjoint on solutions.

For rectangles the remaining scalar equations for $A=\alpha A_0$, $B=\beta B_0$, $C^{\mathsf T}=(\alpha\beta)^{-1}P$ are
$$
\alpha^a=(\det A_0)^{-1},\quad \beta^b=(\det B_0)^{-1},\quad
(\alpha\beta)^m=\det P .
$$
For forms the equations for $A=\lambda A_0$, $C^{\mathsf T}=\mu^{-1}\lambda^{-2}P$ are
$$
\lambda^a=(\det A_0)^{-1},\qquad \lambda^{2m}=\mu^{-m}\det P .
$$
The coefficient choices in the charts were rational, so all rational lifts and only those lifts arise by these base-field scalars. Smith reduction on the fixed-size integer exponent matrix makes the equations independent powers and unit consistency checks. Its row and column operations are invertible monomial substitutions. For $z^e=w$ the cyclic-group criterion is $w^{(q-1)/g}=1$, $g=\gcd(e,q-1)$, giving $g$ solutions on success. The positive Smith entries are polynomially bounded by the minors. All tests can be performed in the split algebras by quotienting by the required equalities. Multiply surviving ranks by the common product of the $g$ values and sum. This is the exact count of rational triples or pairs. Positivity decides equivalence.

For polynomially bounded characteristic extract entries of a surviving $P$ by splitting on trace coordinates against a dual basis over the prime field, retaining any nonzero branch. Each bit or prime-field coordinate is recovered by testing the possible prime-field values. For scalar roots use the same procedure in the algebra of the gcd of $Z^e-w$ and $Z^q-Z$, the latter polynomial taken modulo the former by powering. Undo the monomial changes. All complexity statements use standard polynomial arithmetic and linear algebra over explicitly presented finite fields.

## 7. Complementary slice dimensions

Let the slice space have dimension $s$. A fixed volume sends a decomposable $m$-vector to an $(s-m)$-vector in the dual by exterior contraction. The first special groups preserve volume: on rectangles the determinant is $(\det A)^b(\det B)^a$ and on symmetric and alternating matrices the exponents are $a+1$ and $a-1$, by elementary and diagonal generators. Use the dual representation, in particular pairing symmetric matrices with quadratics by evaluation on $vv^{\mathsf T}$ in characteristic two. Alternating forms use the dual exterior power representation.

Full-rank lists modulo determinant-one slice changes correspond exactly to nonzero decomposable exterior vectors. The first transformation determines the slice change uniquely and the exterior equality ensures its determinant is one. Complementation thus preserves counts and recovers the missing map by linear algebra. A basis of the annihilator and one volume adjustment suffice, with no large exterior array. Uniform full-rank lists induce uniform nonzero decomposable vectors by equal fiber sizes. Conditioning the original small list on full rank preserves the exponential estimate. A complementary random list itself fails full rank with probability at most $\sum_{i=0}^{s-m-1} q^{i-s}=O(q^{-(m+1)})$, giving the separate unconditional bound.

### Allowing a fixed amount of rank loss

For each fixed $t\ge0$ there is also a partial algorithm for the complementary format with unconditional failure at most
$
O\big(q^{-(t+1)(m+t+1)}\big)+q^{-\Omega_{m,t,\epsilon}(a)}
$
with the margin parameter omitted for forms. Thus the constant tail at fixed field can be made arbitrarily small by a choice of fixed polynomial degree. This assertion does not take $t$ growing with $a$.

Indeed let $l=s-m$ and suppose the slice map from an $l$-space has kernel dimension $j$ with $1\le j\le t$. Reject a target of different rank. Compare the annihilators of the images, of dimension $m+j$, using the preceding algorithm on the dual representation with this new fixed slice count. The first-mode constraints remain special, but the small slice change is now **ordinary**. The open tests are unchanged and the determinant equation for the slice change is simply omitted from the scalar system. For each acceptable first transformation the small slice map is unique. On the original domain, in bases adapted to the two kernels a compatible change has a prescribed invertible quotient map, an arbitrary off-diagonal block and a kernel map with one prescribed nonzero determinant. Thus each accepted first transformation has exactly
$
q^{j(l-j)}|\mathrm{SL}_j(q)|
$
special lifts on the original slices. A lift is recovered by one diagonal adjustment. The larger small slice count preserves the rectangular margin and the uniform annihilator has the same open-set probability as a random full-rank small list, since the Lie and strict tests are invariant under ordinary slice changes.

Finally a kernel of dimension at least $j_0=t+1$ contains a $j_0$-plane. Each fixed plane lies in the kernel with probability $q^{-s j_0}$, and the number of planes is at most $4q^{j_0(l-j_0)}$ by the product formula. This proves the tail bound.

## Background and scope

The comparison builds on *Comparison of linear systems at the critical rank codimension*, *The leading cause of failure of tensor rigidity*, and the distinction between projected and actual lift counts in *Signed transport, minimal cut groups and restricted observations*. The latter distinction explains the scalar multiplicities in Section 6. For elimination and degree bounds see T. W. Dubé, *The structure of polynomial ideals and Gröbner bases*, G. Hermann, *Die Frage der endlich vielen Schritte in der Theorie der Polynomideale*, and J. Heintz, *Definability and fast quantifier elimination in algebraically closed fields*. The theorem is an average-source result with a recognized open set. No priority claim or practical running-time estimate is made.
