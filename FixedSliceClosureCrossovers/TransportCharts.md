# Polynomial chart covers for fixed-slice transporter loci

Fix \(m\). Given Gaussian-rational \(a\times b\times m\) tensors \(X,Y\), one can deterministically construct in polynomial bit time a polynomial-size semialgebraic chart description of the entire slice projection of their ordinary and special-linear transporter spaces over \(\mathbb C\). On every chart, a polynomially described ordinary endpoint transporter is given as an explicit function of the slice parameter. The entire ordinary endpoint fiber is its right coset of the unit group of a fixed explicit endomorphism algebra. The special-linear slice locus is obtained on each chart by polynomial conditions in the same fixed number of variables. This covers singular inputs and all nonclosed orbit types against arbitrary targets.

The construction uses the rank strata from the exact fixed-slice comparison and the constructive ordinary intertwiner obtained at a single algebraic sample. It augments these ingredients with polynomially many bounded-coefficient witnesses that cover every parameter in the ordinary slice projection. [Fixed-slice exact orbit comparison](../FixedSliceSpecialLinearTI/Proof.md) · [Constructive intertwiner](Transporter.md)

## Explicit ordinary strata

For \(R\in\mathrm{GL}_m(\mathbb C)\) define \(Y(R)_i=\sum_j R_{ij}Y_j\). The endpoint Hom space is
\[
 H_R=\{(P,Q):PX_i=Y(R)_iQ\text{ for all }i\}.
\]
The convention for the second change of basis is inverse transpose in the original tensor action. As in the fixed-slice decision proof, the real and imaginary entries of \(R\) are the \(2m^2\) real parameters. Stratify according to the ranks of the coefficient matrices of the forward and reverse Hom equations. On a rank-\(r\) stratum for the forward matrix \(M(R)\), put \(G=M(R)^*M(R)\) and write
\[
 K_r(R)=\sum_{j=0}^{r}(-1)^j e_{r-j}(G)G^j
\]
for the polynomial matrix equal to \(e_r(G)\) times orthogonal projection onto \(H_R\). The corresponding reverse projector gives a polynomial matrix for the trace pairing on opposite Hom spaces. The ordinary isomorphism locus on the stratum is the subset where the crossed trace rank is half the sum of the two fixed endomorphism trace ranks. Indeed, these three ranks are the dot products of indecomposable multiplicity vectors, so this equality is precisely their equality. The rank of every displayed complex matrix is expressed by elementary symmetric coefficients of its Hermitian Gram matrix, with real polynomial equations and inequalities. Include \(|\det R|^2>0\) in these conditions. This explicitly describes each ordinary stratum with polynomially many polynomials of polynomial degree and height.

## A cover of each stratum by bounded polynomial witnesses

Let \(S\) be one of the ordinary strata and suppose its current uncovered locus is nonempty. Real algebraic sampling in the fixed number of variables gives a point \(R_0\) there, represented over a number field of polynomial degree and bit length. Compute one invertible Hom pair at \(R_0\) by the ordinary construction in [Constructive intertwiner](Transporter.md). Since \(K_r(R_0)\) spans \(H_{R_0}\), solve a linear system for a column \(v\) over the sample field such that \(K_r(R_0)v\) is that pair.

Replace the coordinates of \(v\) one at a time by integers from \(\{0,1,\ldots,a+b\}\), preserving invertibility of both blocks at \(R_0\). For a single replacement the product of their determinants is a univariate polynomial of degree at most \(a+b\). It is nonzero at the current coordinate, so at least one of the \(a+b+1\) trial integers works. After all replacements, let \(c\) be the resulting integer column. Interpret \(K_r(R)c\) as a block pair \(U_c(R)=(P_c(R),Q_c(R))\), and put
\[
 d_c(R)=\det P_c(R)\det Q_c(R).
\]
Add the chart \(S\cap\{|d_c(R)|^2>0\}\), carrying the polynomial change \(U_c(R)\). Exclude that chart from the uncovered locus by requiring \(d_c(R)=0\), equivalently its real and imaginary parts both vanish. Then repeat.

Every new \(d_c\) is linearly independent over \(\mathbb Q(i)\) of the preceding ones since they vanish at its sample and it does not. All have a uniform polynomial degree bound, and the space of polynomials of that degree in the fixed number \(2m^2\) of variables has polynomial dimension. This bounds the number of charts. Their Gaussian-rational coefficients have polynomial bit length, uniformly over the samples, because the retained columns consist only of the small integers above. They can be expanded using exact multivariate interpolation in the fixed number of variables. Each sampling call has polynomial bit complexity and stops the construction of this stratum when the uncovered locus is empty. The output of all strata therefore has polynomial size and is obtained deterministically in polynomial bit time.

## Ordinary and signed fibers

On a chart the whole ordinary endpoint fiber at \(R\) is
\[
U_c(R)\operatorname{End}(X)^\times .
\]
Products are componentwise endpoint compositions, and \(\operatorname{End}(X)\) is the fixed explicit algebra of solutions of the self-intertwining equations. Any two invertible intertwiners differ by an automorphism of \(X\), giving both directions of the formula. In the ordinary tensor action the third map is the inverse of the chosen slice change \(R\); this does not affect its determinant-one condition.

Let \(g=\gcd(a,b)\), \(u=b/g\), and \(v=a/g\). Common scalar endpoint changes are source automorphisms. On complex determinant pairs their image is precisely the kernel of the character \(\chi(P,Q)=(\det P)^u/(\det Q)^v\). The image of \(\chi\) on the source automorphism group is either trivial or all of \(\mathbb C^\times\). One distinguishes these options by testing the fixed linear functional \(u\operatorname{tr}(P)-v\operatorname{tr}(Q)\) on \(\operatorname{End}(X)\). If it vanishes, differentiating on each endomorphism line through the identity shows that \(\chi\) is identically one. If it does not, a line gives a nonconstant rational map whose image is cofinite, and the subgroup image of the unit group is then all of \(\mathbb C^\times\).

Thus the special-linear projection is the union of the ordinary charts subject to \(\det R=1\), and, only in the trivial-character case, the additional equation
\[
(\det P_c(R))^u-(\det Q_c(R))^v=0 .
\]
These are polynomial equations in the already fixed number of slice parameters. The full signed endpoint fiber over an accepted point is given by the ordinary coset formula restricted to the two determinant-one equations. At an explicit algebraic slice parameter in the chart, the supplied polynomial pair can be corrected by the constructive scalar and endomorphism-line procedure in [Constructive intertwiner](Transporter.md).

The charts describe complex points using real and imaginary coordinates. The signed locus assertion does not impose rationality of the changes of basis over the input coefficient field. The same construction allows a fixed number of additional modes of fixed sizes by taking their joint changes of basis as the slice variables.
