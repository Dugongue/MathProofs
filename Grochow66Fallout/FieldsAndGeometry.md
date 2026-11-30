# Finite-field circuit degrees and affine and projective geometry

We use ordinary algebraic circuits over a field \(k\) with polynomial oracle gates. An oracle gate evaluates its polynomial on the formal polynomial inputs at that gate. For the circuit-degree comparison \(f\le_c g\), a polynomial-size circuit with oracle \(g_{m(n)}\), at one index \(m(n)=n^{\Theta(1)}\), computes \(f_n\) at every sufficiently large index. The forward reductions below use \(m(n)=n\). The exclusion arguments allow multiple polynomially bounded indices, so they also apply to this definition. Families have polynomially bounded degree and arity. We compare families nonzero at all sufficiently large indices, or families nonzero at infinitely many indices if that support convention is used. [Grochow, Question 6.6](https://bulletin.eatcs.org/index.php/beatcs/article/download/607/626#page=17)

## Scaled recovery of a graph factor over the ground field

Let \(P(X,Z)\) be a nonzero polynomial of degree at most \(d\) in \(X,Z\), with coefficients in \(k[T]\) of degree at most \(B\). Suppose \(Z-f(X)\), with \(f\in k[X]\) and \(\deg f\le d\), divides \(P\) over \(k(T)[X,Z]\). There is a polynomial-size \(k\)-circuit with \(P\)-oracle gates that computes
\[
M(T)f(X)^Q,
\qquad
0\ne M\in k[T],
\]
where \(\deg M\) and the circuit size are polynomial in \(d,B\) and the arity. In characteristic zero \(Q=1\). In characteristic \(p>0\) one may take \(Q=p^{v_p(m)}\), where \(m\le d\) is the exact factor multiplicity. Every oracle query uses only polynomial substitutions in \(k[T,X]\), and the parameter \(T\) is a single output variable. In particular this gives ordinary ground-field reductions even over the smallest finite fields. If \(f\) is constant, a scalar circuit already suffices, so assume it is nonconstant.

First we reduce to a simple graph root. In characteristic zero, apply the \((m-1)\)-st formal derivative in \(Z\). In characteristic \(p\), put \(a=m/Q\) and separate the coefficients of \(P\) into residue classes,
\[
P(X,Z)=\sum_{r<Q}Z^r P_r(X,Z^Q).
\]
Writing \(Z=f+U\) replaces \(Z^Q\) by \(f^Q+U^Q\). Over \(k(T,X)\) the coefficient change from \((f+U)^r\), \(0\le r<Q\), to \(U^r\) is invertible triangular. Exact divisibility by \(U^{Qa}\) implies that each \(P_r(X,W)\) has multiplicity at least \(a\) at \(W=f^Q\), and some has exactly \(a\). Its Hasse derivative of order \(a-1\) has a simple root there since \(p\nmid a\). In both characteristics this produces an equation \(S(X,W)=0\) having the simple root \(f^Q\), formed by a fixed linear transformation of the coefficients of \(P\) in \(Z\).

Choose an anchor \(\alpha(T)\) with each coordinate among \(1,T,\ldots,T^E\) at which \(\partial_WS(X,f(X)^Q)\) is nonzero. A grid of size exceeding the degree in \(X\) of the derivative after substitution guarantees such a tuple over \(k(T)\), so \(E\) is polynomial in \(d\). Put \(\beta(T)=f(\alpha(T))^Q\). These are polynomial-degree univariate scalar polynomials in \(T\). As the target is a nonuniform circuit reduction, their coefficients may be used as field constants.

Take the coefficients of \(P(\alpha+t(X-\alpha),Z)\) in \(t,Z\) by bivariate interpolation, each grid being \(1,T,\ldots,T^d\). Each sampled value is a permitted oracle evaluation on polynomial inputs. The Vandermonde determinants have degree \(O(d^3)\) in \(T\). Multiply by their product \(\Delta(T)\) to use polynomial interpolation weights, whose degrees are also \(O(d^3)\). Now perform the residue split and derivative, or the ordinary derivative in characteristic zero, and the binomial shift at \(W=\beta\). We have computed coefficients \(p_{ab}(X,T)\) of
\[
\Delta(T)S(\alpha+t(X-\alpha),\beta+u)
  =\sum_{a,b}p_{ab}(X,T)t^a u^b
\]
by a polynomial-size circuit over \(k\). All these coefficients have polynomial \(T\)-degree by the degree bounds on \(P,\alpha,\beta\) and the sampling nodes. Here \(p_{00}=0\) and \(A(T)=p_{01}\ne 0\). In particular \(A\) is independent of \(X\) and may be supplied by its polynomially many scalar coefficients.

Write the actual root expansion as
\[
f(\alpha+t(X-\alpha))^Q=\beta+\sum_{i=1}^{D} c_i t^i,\qquad D=Q\deg f.
\]
A recurrence computes scaled coefficients \(v_i=A^{2i-1}c_i\) by ordinary \(k\)-arithmetic. At step \(i\) it is
\[
v_i =
-\sum_{\substack{(a,b)\ne(0,0),(0,1)\\a\le i}}
p_{ab}\, A^{2a+b-2}
[t^{i-a}]\left(\sum_{\ell<i}v_\ell t^\ell\right)^b .
\]
For each contributing product of \(b\) root-series coefficients, the indices sum to \(i-a\). Replacing \(c_\ell\) by \(v_\ell/A^{2\ell-1}\) gives the displayed exponent after multiplication by \(A^{2i-2}\). That exponent is nonnegative in each included term. The coefficient operator here is a computation on the known finite arrays \(v_\ell\), implemented by truncated convolution, so it never extracts coefficients from an oracle. Induction proves the recurrence. Evaluate at \(t=1\), aligning the scale factors, to obtain
\[
M(T)\beta(T)+\sum_{i=1}^D A^{2(D-i)}v_i=M(T) f(X)^Q,\qquad M=A^{2D-1}.
\]
This also bounds the degree of the output multiplier polynomially. Every black-box argument is a polynomial in the ground-field circuit variables.

## No minimal circuit degree over finite fields

Take the independent multilinear rows \(g_{i,n}(X)\) from the coefficient counting argument. Over a fixed finite field \(k\), it suffices to exclude circuits of size at most \(2^{cn}\) that compute the target row as a function on the Boolean cube using other rows, with coefficients in any extension of degree at most \(2^{cn}\). This follows by choosing each row independently and uniformly with \(0,1\) coefficients. Condition on all other rows. There are at most \(|k|^{O(s^3+s^2\log s)}\) circuits allowing oracle indices and extension degrees at most \(s=2^{cn}\), by counting topology and scalar slots. Each circuit computes at most one of the \(2^{2^n}\) target rows as a function on the cube. Choose a small absolute \(c>0\) and sum the excluded probabilities over all sufficiently large \(n\) and \(i\le n\). The companion counting result also supplies a single row choice for all fields of a fixed characteristic. [Independence proof](Independence.md)

Use disjoint blocks and set
\[
f_{j,n}=t_j^{n^j}+\sum_{i=j}^n u_{j,i}g_{i,n}(X_j),\qquad
b_{j,n}=z_j-f_{j,n},\qquad I_n=(b_{1,n},\ldots,b_{n,n}).
\]
The quotient is a polynomial ring, so the ideal is smooth and geometrically prime. There are \(O(n^2)\) ambient variables. Fix an eligible family \(h_n\in I_n\) of degree at most \(n^L\) for fixed \(L\ge 1\) at large \(n\).

At a nonzero index, substitute the graph equations in increasing block order until one first kills \(h_n\). The intermediate polynomial before the killing substitution has a graph factor \(b_{j,n}\) in that block. Substitutions in disjoint blocks preserve the upper bound on its degree in block \(j\), so \(n^j\le\deg h_n\) and \(j\le L\). Since the preceding blocks had exponents at most \(n^j\), the intermediate polynomial has degree bounded by a polynomial in \(n\). Specialize all other blocks over \(k(T)\) at a monomial grid of polynomial cardinality, keeping a nonzero coefficient of the intermediate polynomial in block \(j\). In earlier substituted blocks, use the exact graph values at the chosen monomial coordinates. These values are polynomials in \(T\) of polynomial degree. We have obtained a direct \(h_n\)-oracle call for a nonzero polynomial in block \(j\) with the factor \(b_{j,n}\), all its oracle inputs lying in a polynomial ring over \(k\).

By scaled recovery we obtain \(M_n(T)f_{j,n}^Q\). Set row selectors through \(L\) to zero and the marker variable \(t_j\) to zero. Rename the other graph inputs to the corresponding coordinates of block \(L+1\) and insert its explicit marker power. This yields, using only \(k\)-arithmetic,
\[
k_n=M_n(T)b_{L+1,n}^Q\in I_n.
\]
Here the formal parameter \(T\) may be any ambient variable outside block \(L+1\). It plays no role in that block's graph equation. This is just a choice of a free argument in the output circuit, even if the original coordinate of the same name was specialized or was used in block \(j\) of the oracle input. At zero indices choose zero if required by the support convention. The new family has bounded arity and polynomially bounded degree, and \(k\le_c h\).

If \(h\le_c k\), use the first-killing specialization and recovery again after substituting the proposed reduction. Work over a finite extension of polynomially bounded degree, large enough for nonzero specializations and interpolation. One may choose a scalar for \(T\) at which the recovered multiplier is nonzero. Set selectors to isolate row \(j\le L\), then recover its values by applying the inverse of the appropriate Frobenius over this finite extension. Its exponent has polynomial bit length. Oracle calls to any \(k_m\) are simulated solely with rows of indices \(i>L\), the explicit marker powers and the scalar coefficients of the polynomial-degree multipliers \(M_m\). Fixed exceptional oracle indices can be hardwired. This constructs a small circuit for the chosen row from other rows, forbidden at every sufficiently large nonzero index by independence. Therefore \(k<_c h\), proving that no minimal degree exists. The same proof applies over infinite fields, using the corresponding independence exclusion for Frobenius-root gates when needed.

## Homogeneous no-minimal ideals of rational projective varieties

Over every field there is a standard-graded geometrically prime ideal family defining rational projective varieties, with a dense smooth affine chart, and with no minimal circuit degree among its eligible families.

For the affine graph ideal \(I\) above, let \(J\) be its projective closure ideal. If the affine coordinates are \(x_1,\ldots,x_N\) and the homogeneous coordinate is \(H\), one may define \(J\) as the kernel of the map sending \(X_i\) to \(H\bar x_i\) and \(H\) to \(H\) in \((k[x]/I)[H,H^{-1}]\). The target is a Laurent extension of a polynomial ring. The same identity after any field extension, or direct flat base change of this map, gives geometric primality. The standard affine chart \(H=1\) is the original graph affine space. In particular the projective variety is rational. Its other charts may be singular.

Let \(h(X,H)\ne0\) be a bounded-degree member. Write \(h=\sum_d h_d\) by total degree. Each \(h_d\in J\), so \(h_d(x,1)\in I\). A nonzero \(h_d\) remains nonzero after this substitution, since it is homogeneous. Choose \(\alpha(T)\) among polynomially many distinct powers of \(T\) such that \(h(\alpha(T)x,\alpha(T))\ne0\). Thus we have a nonzero affine graph ideal member over \(k(T)\), of degree in \(x\) at most \(\deg h\), plus a base-field oracle realization with polynomial-degree coefficients in \(T\). Use the same first-killing substitution and scaled recovery, all substitutions into \(h\) remaining polynomials, to compute an affine descendant \(C(x,T)=M(T)b_{L+1}(x)^Q\). The scalar variable \(T\) is an output coordinate outside the selected graph block and is kept separate from \(H\).

Take \(D=\deg b_{L+1}^Q\). Interpolate the values \(C(\lambda x,T)\) at \(\lambda=1,T,\ldots,T^D\) to get its homogeneous pieces in \(x\) with a common cleared Vandermonde determinant \(\Delta'(T)\). Multiply the piece of degree \(i\) by \(H^{D-i}\) and sum. This gives the formal oracle output
\[
\Delta'(T)M(T)\left(b_{L+1}^{\rm hom}\right)^Q .
\]
It is a polynomially bounded member of \(J\), since \(b_{L+1}^{\rm hom}\in J\). It is nonzero at each index used. Its oracle circuit only calls \(h_n\) at its own index and never substitutes a rational function into the oracle. Any reverse reduction would again give a forbidden row recovery. Indeed, its oracle calls to this descendant can be simulated from upper rows. Over an infinite comparison field or a finite extension of polynomial degree, all required homogeneous pieces of each oracle row are obtained by ordinary interpolation in a scaling parameter; the multiplier polynomials have polynomial degree and can be hardwired. The resulting simulation and graph recovery obey the same strictness proof as above. This proves the homogeneous assertion.

## Toric embeddings have a least degree

Let \(I_n\) be the kernel of any monomial map from a polynomial ring into a Laurent polynomial ring, with a polynomially bounded number of input variables. If \(I\) contains an eligible nonzero family, then it has a least circuit degree, represented by binomials. This gives a sufficient scope where the existence question for least degrees has a positive answer. [Eisenbud and Sturmfels, binomial and toric ideals](https://arxiv.org/abs/alg-geom/9401001)

Choose \(h_n\ne0\) of polynomial degree in the kernel at each sufficiently large index. Group its monomials by their image exponent vector in the Laurent ring. Each group's coefficient sum is zero. Some group is nonempty and so has two distinct monomials, \(x^\alpha,x^\beta\), with the same image. Their difference is a nonzero member of \(I_n\) of degree at most \(\deg h_n\). These chosen binomials have polynomial-size arithmetic circuits and therefore reduce to every family by ignoring the oracle. The same conclusion holds for a family of monomial maps in new coordinates related to the original ones by polynomial-degree polynomial-size changes of coordinates in both directions: substitution transports p-bounded membership and preserves small circuits. This applies in particular to affine-linear coordinate changes.

## All divisibility profiles under finite scalar extension

Fix \(q=p^a\). For a pair of \(p\)-bounded families \(A,B\) over \(\mathbb F_q\) with \(A\le_c B\), define its strictness profile as the set of \(d\ge 1\) for which \(A<_c B\) over \(\mathbb F_{q^d}\). The possible profiles are exactly the downward-closed subsets of the positive integers ordered by divisibility. The realizing pairs use a smooth principal graph generator and a univariate multiplier.

Downward closure is necessary because every ground-field reduction remains valid after scalar extension. In particular, if \(d\mid e\) and \(B\le_c A\) over \(\mathbb F_{q^d}\), that reverse reduction persists over \(\mathbb F_{q^e}\).

For sufficiency use the hard principal graph generators \(B_n=z-g_n(X_1,\ldots,X_n)\) from the finite-field jet argument. We may use a single choice of \(0,1\) coefficients for \(g_n\) over all fields of characteristic \(p\) that are finite. Indeed, at index \(n\), let \(D_n=2^{\lfloor\sqrt n\rfloor}\) and count the forbidden nonzero truncated circuit outputs simultaneously over \(\mathbb F_{p^e}\) for \(1\le e\le D_n\). The number of circuit gates and the permitted degree of each low-arity oracle polynomial are at most \(D_n\). Its arity is at most \(n^{1/4}+2\), hence the monomial count is at most \((D_n+1)^{n^{1/4}+2}=2^{O(n^{3/4})}\). Describing all gates, oracle polynomials and field constants over all the indicated fields takes at most \(p^{2^{O(n^{3/4})}}\) choices. Multiplying by \(D_n\) to count the possible truncation orders and again by \(D_n\) to count the graph factors of each nonzero output preserves that bound. This is less than \(2^{2^n}\), the number of candidate \(0,1\) multilinear rows, for all sufficiently large \(n\). Every fixed extension eventually falls within the field-degree bound. [Principal finite-field jet proof](Orders.md)

Now let \(S\) be any downward-closed subset under divisibility, and set
\[
P_{S,n}(T)=\prod_{\substack{r\in S\\q^r\le n}}(T^{q^r}-T),\qquad A_n=B_nP_{S,n}(T)^{n^{16}}.
\]
The product may be empty. Its degree is \(O_q(n)\), so both families have polynomially bounded degree. A circuit with one \(B_n\)-oracle gate computes \(A_n\) by repeated squaring and multiplication, including the finitely many selected factors at index \(n\) as nonuniform data.

If \(d\in S\), then for large oracle indices \(m\) the factor \(T^{q^d}-T\) occurs and \(P_{S,m}\) vanishes at every scalar of \(\mathbb F_{q^d}\). For a hypothetical reverse reduction of \(B_n\) over that field, truncate its circuit modulo the ideal of monomials of total degree greater than \(n\). An oracle gate with index \(m\ge n^{1/4}\) vanishes in this truncation: its substituted \(T\)-argument has a scalar constant term, so the multiplier begins in degree at least \(m^{16}>n\). Low-index gates have arity at most \(n^{1/4}+2\) and polynomially bounded degree, below \(D_n\) for all sufficiently large \(n\). The hypothesized reverse reduction would therefore produce the nonzero \(B_n\) by one of the forbidden truncated circuits. Thus \(d\) belongs to the strictness profile.

If \(d\notin S\), no \(r\in S\) is divisible by \(d\). Pick an element \(\alpha\) generating \(\mathbb F_{q^d}\) over \(\mathbb F_q\). Then \(\alpha^{q^r}\ne\alpha\) for every \(r\in S\). Evaluating \(A_n\) at \(T=\alpha\) and multiplying by the inverse of the nonzero scalar \(P_{S,n}(\alpha)^{n^{16}}\) computes \(B_n\) in one oracle call. This gives equivalence and proves the characterization.

In particular, take the set of strict extension degrees to be all positive integers. The pair remains strict over every finite extension, yet over any infinite extension its degrees coincide. At each index one may specialize the univariate multiplier to a nonroot in the infinite field. Equivalence over the algebraic closure therefore need not occur over any one finite extension.
