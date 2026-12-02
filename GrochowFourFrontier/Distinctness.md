# Exact distinctness tensor ranks at order p plus three

Let \(D_{n,d}\) be the order-\(d\) tensor with each side indexed by \([n]\), whose entries are one when the \(d\) labels are distinct and zero otherwise. Let \(\operatorname{gr}\) be the codimension over an algebraic closure of the zero-contraction locus in the first \(d-1\) modes. Geometric border partition rank takes the Zariski closure of the sets of bounded partition rank over that closure.

**Theorem.** Let \(p\) be any odd prime and put \(m=p+2\),
\(C=\sum_{i=0}^{p-1}\binom mi\), and \(L=\sum_{i=1}^{p}\binom mi\). Over every field of characteristic \(p\), for \(n\ge C+L-2\),
\[
\operatorname{gr}(D_{n,p+3})=\underline{\operatorname{pr}}(D_{n,p+3})=\operatorname{pr}(D_{n,p+3})=C-1.
\]
An explicit partition decomposition with at most \(C-1\) terms works over the given field in all side dimensions. In particular, in characteristic three and \(n\ge39\),
\[
\operatorname{gr}(D_{n,6})=\underline{\operatorname{pr}}(D_{n,6})=\operatorname{pr}(D_{n,6})=15.
\]
For a finite field of characteristic three and order \(q\), the limiting bias as \(n\to\infty\) is
\[
\frac{6q^5-15q^3+15q^2-5q}{q^{20}},
\]
and the convergence is exponential for each fixed \(q\).

The proof establishes a codimension bound for principal hafnian loci in every characteristic different from two. The odd-size near-maximal hafnians attain the bound and form a complete intersection.

## Squarefree contraction coordinates

Put \(m=p+2\), let \(U=[m]\), and work in the commutative squarefree algebra \(R=k[y_1,\ldots,y_m]/(y_1^2,\ldots,y_m^2)\). Write \(y_I=\prod_{i\in I}y_i\). If \(v_j\in k^m\) is the \(j\)-th column of the first \(m\) arguments, set
\[
S=\prod_{j=1}^n(1+\textstyle\sum_i v_{j,i}y_i)=\sum_{I\subseteq U}S_Iy_I.
\]
The coefficient \(S_I\) is the distinctness form on the modes in \(I\), with \(S_\varnothing=1\). The contraction in the last mode, paired with \(x\in k^n\), is
\[
D_{n,m+1}=\sum_{\substack{B\subseteq U\\|B|\le p-1}}
     (-1)^{|B|}|B|!\,S_{U\setminus B}\!
     \left(\sum_j x_j\prod_{i\in B} v_{j,i}\right).
\tag{1}
\]
At a given coordinate \(j\) of the last mode, the factor for column \(j\) is removed from \(S\). Expanding its inverse gives (1), because \(p!\) vanishes. Each displayed summand separates the modes \(U\setminus B\) from \(B\) and the last mode.

Let \(c_I(S)\) be the unique coordinates in \(S=\prod_{\varnothing\ne I\subseteq U}(1+c_I y_I)\). The triangular coordinate change and its inverse are integral polynomials. The following integral coefficient identity follows from the finite logarithm over the rationals:
\[
c_I(S)=\sum_{\pi\text{ partition of }I}
             (-1)^{|\pi|-1}(|\pi|-1)!\prod_{J\in\pi} S_J.
\tag{2}
\]
Indeed, \(\log(1+c_Iy_I)=c_Iy_I\), and every partition into \(a\) blocks appears in \(a!\) orders in the \(a\)-th power. Since both sides are integral polynomials, the identity holds in every characteristic. In the column product, it gives
\(c_I=(-1)^{|I|-1}(|I|-1)!\sum_j\prod_{i\in I}v_{j,i}\), so all \(c_I\) of size greater than \(p\) vanish. [Moment-map stabilization and partition-rank comparison](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseFifthRound/DistinctnessRanksAllCharacteristics.md) · [Partition indicators](https://arxiv.org/abs/2208.06932)

## The hafnian equations at order \(p+3\)

For an even vertex set \(J\), write \(\operatorname{Haf}_J(w)=\sum_M\prod_{\{i,j\}\in M}w_{ij}\), with the sum over all perfect matchings on \(J\). For a unit of degree at most two,
\(T=1+\sum_i a_i y_i+\sum_{i<j}b_{ij}y_iy_j\), set
\[
w_{ij}=b_{ij}-\tfrac12 a_i a_j,\qquad r=(p+1)/2.
\]
For \(|J|=p+1\), the coefficient identity is
\[
c_J(T)=-\frac1{(r-1)!}\operatorname{Haf}_J(w).
\tag{3}
\]
To see this, a partial matching with \(j\) edges describes a term with \(j\) coefficients \(b_{ij}\) and the \(a_i\) of all unmatched vertices. Equation (2) assigns coefficient zero at \(j=0\). For \(1\le j\le r\), Wilson's theorem gives coefficient \(-1/(j-1)!\), since \((p-j)!\equiv(-1)^j/(j-1)!\). In the hafnian, the coefficient of the same monomial is \((2(r-j)-1)!!(-1/2)^{r-j}\), with \((-1)!!=1\). At \(j=0\) it is zero because the double factorial contains \(p\). Between successive \(j\ge1\) the ratio is \(1/j\) modulo \(p\). At \(j=r\) the coefficient is one, proving (3).

For the whole set \(U\), (2) assigns zero to partial matchings with \(j=0,1\) and coefficient \(-1/(j-2)!\) for \(j\ge2\). In \(\sum_{i\in U}a_i c_{U\setminus\{i\}}(T)\), a matching with \(j\) edges is repeated \(m-2j\) times, once per unmatched vertex. Using the coefficients just computed gives
\[
c_U(T)+\tfrac12\sum_{i\in U}a_i c_{U\setminus\{i\}}(T)=0.
\tag{4}
\]

The moment variety \(Z\) imposing \(F_S\equiv0\) in the stabilization theorem is precisely the set with \(S_I=0\) for \(|I|\ge3\). These points are the units \(T\) above with \(c_I=0\) for \(|I|>p\). Equations (3)–(4) and the triangular translation from \(b\) to \(w\) give
\[
Z\simeq \mathbb A^m\times \mathcal H_m,\qquad
\mathcal H_m=\{w\mid \operatorname{Haf}_{U\setminus\{i\}}(w)=0\quad(i\in U)\}.
\]
The maps in both directions are polynomial by the triangular unit coordinates. Put \(L=\sum_{i=1}^p\binom mi\) and \(h=\operatorname{codim}_{\mathbb A^{\binom m2}}\mathcal H_m\). The stabilized geometric rank is
\[
 L-m-\binom m2+h=C-1-m+h.
\tag{5}
\]
In particular, if the \(m\) hafnian equations have codimension \(m\), the rank in (5) equals \(C-1\).

For the upper bound, subtract (4) for the degree-two truncation of \(S\) from the corresponding expression in \(S\), which is zero because all its \(c_I\) of sizes \(p+1,p+2\) vanish. The difference has the summand \(S_U\) with coefficient one. All other summands are products on complementary modes containing a factor \(S_J\) with \(3\le |J|<m\), by (2). Thus \(S_U\) is a sum of terms each divisible by such a factor, with the remaining factors multilinear in the complementary modes. In (1), replace \(S_U\sum_jx_j\) by that expression and group each term with the summand indexed by \(B=U\setminus J\). The factorial there is nonzero and \(1\le |B|\le p-1\). This absorbs the empty-set summand into the other cuts, giving \(\operatorname{pr}\le C-1\) over the input field.

## The near-maximal hafnians form a complete intersection

The dimension step holds in every characteristic different from two. For integers \(h\ge1\) and \(N=2h+d\) with \(d\ge1\), let \(\mathcal H_{N,h}\) be the locus where all principal hafnians on \(2h\) vertices vanish, in the space of the \(\binom N2\) undirected edge weights. Then
\[
\operatorname{codim}\mathcal H_{N,h}
 \ \ge\ N+\frac{(d+2)(d-1)}2.
\tag{6}
\]
In particular, when \(d=1\), the \(N\) equations obtained by deleting one vertex have height \(N\). The pivot and leading-form step below is adapted from the dimension argument for rectangular permanents. [Xie, Sections 2–3](https://arxiv.org/html/2609.27320)

For \(h=1\), the equations are all edge coordinates, and (6) is equality. Suppose \(h\ge2\) and work over an algebraic closure. On a chart with \(w_{12}\ne0\), rescale vertex 1 to normalize \(w_{12}=1\). That rescaling multiplies each hafnian involving vertex 1 by a nonzero scalar. This expresses the original chart as \(\mathbb G_m\) times the normalized chart. Write \(W\) for the remaining edges on \(J=\{3,\ldots,N\}\) and \(u_i=w_{1i},v_i=w_{2i}\). For \(A\subseteq J\) of size \(2h-2\), the equation on \(\{1,2\}\cup A\) is
\[
 P_A=\operatorname{Haf}_{A}(W)
       +\sum_{\substack{i,j\in A\\i\ne j}}u_i v_j\operatorname{Haf}_{A\setminus\{i,j\}}(W).
\]
For \(B\subseteq J\) of size \(2h-1\), the equation on \(\{1\}\cup B\) is
\(U_B=\sum_{i\in B}u_i\operatorname{Haf}_{B\setminus\{i\}}(W)\).
The polynomial \(\sum_{k\in B}u_kP_{B\setminus\{k\}}-U_B\) is \(2F_B\), where
\[
F_B=\sum_{\substack{i<j,\ k\in B\setminus\{i,j\}\\i,j\in B}}
 \operatorname{Haf}_{B\setminus\{i,j,k\}}(W)\,u_i u_j v_k .
\tag{7}
\]
It belongs to the chart ideal, as does \(G_B=F_B(v,u)\), by the other pivot vertex.

Assign weight 3 to entries of \(W\) and weight 1 to \(u,v\), and take highest weighted parts. The initial ideal contains the leading forms \(\operatorname{Haf}_A(W)\) of all \(P_A\), as well as all \(F_B,G_B\) themselves because they are weighted homogeneous. The weighted initial quotient has the same dimension as the chart quotient. Indeed the positive weight filtration has the same finite-dimensional filtered pieces as its associated graded algebra after summing through each cutoff, so their growth degrees, and hence Krull dimensions, agree. It suffices to bound the dimension of the locus defined by these displayed initial equations.

This locus projects into \(\mathcal H_{N-2,h-1}\) in the \(W\)-coordinates. Consider a fixed \(W\) where some hafnian of size \(2h-4\) is nonzero, using \(\operatorname{Haf}_{\varnothing}=1\). Extend that subset by three vertices to choose \(B\), which is possible because \(|J|\ge2h-1\). Then \(F_B\) is nonzero. Regard it as a linear polynomial in \(v\), with coefficients in the \(u\)'s. If its \(v_k\)-coefficient is nonzero, that coefficient omits \(u_k\). If its \(v_k\)-coefficient is zero, all hafnian coefficients indexed by a triple containing \(k\) vanish, since the distinct monomials \(u_i u_j\) in that coefficient cannot cancel. In that case all coefficients of \(F_B\) omit \(u_k\). Consequently any common divisor of the coefficients is independent of every \(u_k\). Their gcd is one, so \(F_B\) is irreducible by Gauss's lemma. The same holds for \(G_B\), and their bidegrees \((2,1)\), \((1,2)\) differ. Their joint zero set has codimension two in the border variables. Thus the codimension over this stratum is at least the lower bound for \(\mathcal H_{N-2,h-1}\) plus two, which is the right side of (6).

Over the exceptional stratum all hafnians of size \(2h-4\) vanish. When \(h=2\) this stratum is empty. Otherwise its codimension in the \(W\)-space is bounded by induction for \((N-2,h-2)\), for which \(d\) is replaced by \(d+2\). This gives
\[
(N-2)+\frac{(d+4)(d+1)}2
   \ \ge\ N+\frac{(d+2)(d-1)}2
\]
even if the entire border fiber is allowed. This proves (6) on the normalized chart and therefore on the original chart. The edge charts cover all nonzero points. The origin alone cannot invalidate the codimension estimate. For \(d=1\) there are exactly \(N\) equations, so the height theorem gives the matching upper bound and the homogeneous ideal is a complete intersection.

For \(m=p+2\), the locus \(\mathcal H_m\) appearing in (5) is \(\mathcal H_{m,(p+1)/2}\). It has \(d=1\), so \(h\) in (5), which denotes the codimension there, equals \(m\). The rank comparison and the explicit decomposition therefore give all three ranks \(C-1\). The stabilization estimate is
\[
n\ge (C-1)+L-1=C+L-2,
\]
since \(L\ge C\). [Moment-map stabilization and its rank comparison](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseFifthRound/DistinctnessRanksAllCharacteristics.md)

## The five-vertex chart

Now let \(p=3\), \(m=5\). On the open chart \(t=w_{12}\ne0\), put \(u_i=w_{1i}\), \(v_i=w_{2i}\) for \(i=3,4,5\). The three equations on sets \(\{1,2,i,j\}\) give
\[
t\,w_{ij}=-(u_iv_j+u_jv_i)\qquad(3\le i<j\le5).
\]
After substitution, the two remaining equations reduce to
\[
u_3u_4v_5+u_3u_5v_4+u_4u_5v_3=0,\qquad
v_3v_4u_5+v_3v_5u_4+v_4v_5u_3=0,
\tag{8}
\]
since the common prefactor is \(-2/t\ne0\). The first polynomial is primitive and linear in \(v_3,v_4,v_5\) over \(k[u_3,u_4,u_5]\). The three coefficients have gcd one, so Gauss's lemma implies irreducibility, including over an algebraic closure. The second polynomial is irreducible by exchanging \(u,v\). They have different bidegrees, hence have no common factor. Their common zero set in six variables has dimension four, by the principal ideal theorem and absence of a height-one prime containing both. Including \(t\) gives dimension five on this chart. By symmetry, the ten edge charts cover every point other than the origin, so \(\dim\mathcal H_5=5\) and \(h=5\).

Here \(L=25\), \(C=16\) and \(\operatorname{codim}Z=15\). The prior stabilization bound applies when \(n\ge15+\max(16,25)-1=39\). The resulting geometric rank 15 lower-bounds geometric border partition rank by semicontinuity, which in turn lower-bounds partition rank. The decomposition just proved gives the other inequality. [Geometric rank](https://arxiv.org/abs/2002.09472) · [Stabilization threshold and rank comparison](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/GrochowUniverseFifthRound/DistinctnessRanksAllCharacteristics.md)

## Point count in characteristic three

To count \(\mathcal H_5(\mathbb F_q)\), condition on the number \(k\) of nonzero edges at vertex 1. With \(k=0\), the remaining four vertices give one equation consisting of a dot product of two three-vectors. This contributes \(q^3+(q^3-1)q^2\). For \(k>0\), choose the support and take one distinguished nonzero edge as the chart pivot. There are \(\binom4k(q-1)^k\) possible first rows. After rescaling the other vertices, the \(u\)-vector of (8) has \(k-1\) ones and zeros elsewhere. The number of admissible \(v\) is
\[
q^3,\quad q(2q-1),\quad q^2,\quad q
\qquad(k=1,2,3,4).
\]
For \(k=2\) the only equation says that the product of the two coordinates opposite the lone nonzero \(u\) is zero. For \(k=3\) the first equation sets the coordinate outside its support to zero, which suffices for the second. For \(k=4\) the first equation is the vanishing sum of the three coordinates. Substituting in the second gives the negative of a square in the two free coordinates, forcing all three to be equal in characteristic three. The chart then determines the remaining entries uniquely. Summing the five contributions gives
\[
\#\mathcal H_5(\mathbb F_q)=6q^5-15q^3+15q^2-5q.
\]
The moment distribution converges exponentially to uniform on \(\mathbb F_q^{25}\). The other zero contractions have exponentially small probability by the fixed-polynomial incidence estimate in the stabilization proof. Because \(\#Z=q^5\#\mathcal H_5\), this proves the stated limiting bias.

The rank theorem is a written mathematical proof. The companion checks test the coefficients and the chart calculation separately.
