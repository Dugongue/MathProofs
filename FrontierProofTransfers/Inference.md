# Recovering Markov principal minors from one stationary occupation-count law

Let \(P\) be an irreducible stochastic matrix on \(d\) labeled states, with stationary probability row \(\pi\). Start the chain in stationarity and retain the histogram of visits in \(N\) consecutive observations, without their order. The datum is the entire exact law of this one histogram, including its probabilities, rather than a single sampled histogram.

Pemmasani asks in §5 how many visits are needed for one such law to determine the principal minors. His count transform identifies what is determined from the laws at all horizons. His supplementary files record a generic reconstruction route and lower-dimensional calculations. The following results give a linear horizon bound valid throughout the strictly positive holding class and a matching-order lower bound within that class. For the paper's \(P=I+hQ\), strict holding means \(h\max_i(-Q_{ii})<1\). A value of \(h\) meeting this strict inequality can always be chosen if an upper bound on the exit rates is available. [Pemmasani, §5](https://arxiv.org/html/2611.14587v2#S5), [Count-horizon ancillary file](https://arxiv.org/src/2611.14587v2/anc/lean/PaperC/C2/CountHorizon.lean)

**Theorem 1.** Suppose \(P_{ii}>0\) for every state. If \(d\ge3\), the stationary count law at any one \(N\ge3(d-1)\) determines all principal minors of \(P\) and the count laws at every horizon. If \(d=2\), \(N=2\) already determines \(P\). There is no assumption that any off-diagonal transition be positive beyond irreducibility.

**Theorem 2.** For each \(d\ge6\), two irreducible \(d\)-state chains with positive holding and the same stationary distribution have distinct principal minors but identical stationary count laws at every \(N\le\lfloor d/2\rfloor\).

**Theorem 3.** For \(d\ge3\), if at most one state has zero holding probability, the same reconstruction holds at any \(N\ge\max\{8,3(d-1)\}\).

Thus the correct worst-case growth order is linear both with strict holding and with at most one zero holding probability. The exact optimal constant and chains with multiple zero holding probabilities remain open here.

## 1. The rational series and the data

Write the count-law generating polynomial as
\[
H_N(z)=\mathbb E_\pi\prod_{i=1}^{d}z_i^{n_i(N)}
      =\pi Z(PZ)^{N-1}\mathbf 1,\qquad Z=\operatorname{diag}z.
\]
The datum determines \(\pi_i=\mathbb E[n_i(N)]/N>0\) by stationarity. For any \(N\ge2\), the probability that all \(N\) visits are to \(i\) is \(\pi_iP_{ii}^{N-1}\), so it determines all \(P_{ii}\). In particular if an irreducible competitor with the same law were allowed zero holding, that competitor must still have the prescribed positive holding. For \(d=2\), this already recovers the two off-diagonal entries by the row sums.

For the remaining proof use normalized variables \(x_i=\pi_i z_i\), with \(X=\operatorname{diag}x\), and \(R=P\operatorname{diag}(\pi)^{-1}\). Set
\[
\Phi(x)=\sum_{n\ge1}H_n(x_1/\pi_1,\dots,x_d/\pi_d)
 = x^{\mathsf T}(I-RX)^{-1}\mathbf 1=\frac{a(x)}{q(x)}.
\]
Here \(q(x)=\det(I-RX)\) is multiaffine with constant term one, and
\[
a(x)=q(x)-\det\!\bigl(I-(R+\mathbf 1\mathbf 1^{\mathsf T})X\bigr)
\]
is multiaffine with constant term zero by the determinant lemma. These are identities of formal power series about zero. Both polynomials restricted to a face \(F\) by setting the other \(x_i\) to zero have the same formulas with \(R_F\). Write \(q_F,a_F\) for them. In particular \(q_{\{i\}}=1-c_i x_i\), \(a_{\{i\}}=x_i\), and \(c_i=P_{ii}/\pi_i>0\). The available datum is \([\Phi]_N\), its homogeneous component of degree \(N\). This form of the rational series is the discrete count transform of Pemmasani, written with normalized variables and a determinant numerator. [Pemmasani, Lemma 4.1](https://arxiv.org/html/2611.14587v2#S4.SS1)

## 2. A support step for \(N\ge3|F|\)

Suppose \(r=|F|\ge2\) and \(q,a\) are already known on all proper subfaces of \(F\). Compare two candidates on \(F\), writing \(q,a\) and \(q',a'\) for their restricted polynomials. Each agrees on the proper subfaces. Multiaffineness gives
\[
q'=q+\alpha Y,\qquad a'=a+\beta Y,\qquad Y=\prod_{i\in F}x_i.
\]
Put \(L=N-r\). Equality of the degree-\(N\) observations implies
\[
\left[\frac{\beta}{q'}-\frac{\alpha a}{qq'}\right]_L=0
\]
after taking the difference of the two ratios and canceling \(Y\). If \(\alpha=0\), a pure monomial \(x_i^L\) forces \(\beta=0\), since its coefficient in \(1/q'\) equals \(c_i^L>0\). Otherwise the same monomials give
\[
\frac{\beta}{\alpha}=\frac L{c_i}\quad(i\in F),
\]
since \([x_i^L]\,a/(qq')=L c_i^{L-1}\). Thus all \(c_i\) on \(F\) have a common value \(c>0\) whenever the candidates have distinct denominator coefficients.

Write \(\mathcal E=\sum_{i\in F} x_i\partial_{x_i}\) for the Euler operator. On every proper subface \(G\subsetneq F\) the equality of observations and \(q_G'=q_G\) give
\[
\left[\frac{a_G+(\mathcal E q_G)/c}{q_G^2}\right]_L=0.
\]
Indeed \(\mathcal E(1/q_G)=-(\mathcal E q_G)/q_G^2\), so \([\mathcal E(1/q_G)]_L=L[1/q_G]_L\). We claim \(a_G=-(\mathcal E q_G)/c\) for all such proper \(G\). Starting from the empty support, assume the claim on proper subfaces of \(G\). The numerator of the displayed expression is multiaffine and vanishes on all those subfaces, so has form \(\gamma\prod_{j\in G}x_j\). Choose any \(i\in G\), and use its coefficient at \((\prod_{j\in G}x_j)x_i^{L-|G|}\), which is defined since \(N\ge3r\). The coefficient is
\[
\gamma[x_i^{L-|G|}](1-cx_i)^{-2}.
\]
The bracket is strictly positive. This forces \(\gamma=0\) and carries out the induction on proper subfaces.

Let \(q_0\) be the known polynomial of the terms from proper supports, and write \(q=q_0+\lambda Y\). The Euler relation on the proper subfaces writes the numerator as
\[
a=-\frac{\mathcal E q}{c}+\delta Y.
\]
The analogous representation holds for the primed candidate with the same \(q_0,c\). Put \(U=Y/q_0\). Formal logarithms give the identity
\[
[\Phi]_N=-\frac N c[\log q_0]_N
 +\sum_{j\ge1}(-1)^{j-1}
       \left(\delta\lambda^{j-1}-\frac{N}{cj}\lambda^j\right)[U^j]_N.
\]
Indeed \(\Phi=-(1/c)\mathcal E\log q+\delta U/(1+\lambda U)\) and \(q=q_0(1+\lambda U)\). Every monomial of \(U^j\) has all \(F\)-exponents at least \(j\). At \(Y^j x_i^{N-jr}\), which exists for \(j\le3\), the coefficient of \([U^j]_N\) is \([x_i^{N-jr}](1-cx_i)^{-j}>0\). Because \(r\ge2\), some coordinate still has exponent exactly \(j\), so terms in \(U^{j+1}\) and higher cannot contribute. This determines successively the three scalars in parentheses at \(j=1,2,3\).

Set \(g=N/c>0\). The first scalar \(C_1=\delta-g\lambda\) determines \(\delta\) given \(\lambda\). The next two scalars are \(C_1\lambda+g\lambda^2/2\) and \(C_1\lambda^2+2g\lambda^3/3\). If two different real \(\lambda,\lambda'\) give the same second scalar then \(C_1=-g(\lambda+\lambda')/2\). On substituting this into the difference of the third scalars, divided by \(\lambda-\lambda'\), one obtains
\[
\frac g6\bigl((\lambda+\lambda')^2-4\lambda\lambda'\bigr).
\]
This is strictly positive for distinct real \(\lambda,\lambda'\). Thus the third scalar disambiguates the quadratic and the candidates must agree, contradicting \(\alpha\ne0\). This proves the support step.

## 3. Completing the reconstruction

The stationary law and all singleton polynomials are already known. Apply §2 to each proper support, in order of size. The largest proper support has size \(d-1\), so \(N\ge3(d-1)\) suffices. At the full support write \(q'=q+\alpha\prod_i x_i\), \(a'=a+\beta\prod_i x_i\). Because \(P\) and \(P'\) are stochastic, along \(x=t\pi^{\mathsf T}\) each series equals \(\sum_{n\ge1}t^n=t/(1-t)\). The difference gives
\[
\beta-\alpha\,\frac t{1-t}=0
\]
as a formal identity after canceling \(t^d\prod_i\pi_i\). Hence \(\alpha=\beta=0\).

This argument also supplies an exact algebraic inverse. At each proper support the coefficient equations linear in the two unknown top coefficients can be obtained by comparing the monomials with minimum \(F\)-exponent one in \(a/q\). If the \(c_i\) are unequal, two pure monomials after canceling the factor \(Y\) give independent linear equations. If they are equal, a nonzero defect \(a_G+(\mathcal E q_G)/c\) on a smallest proper support gives the second independent linear equation by the coefficient in §2. The pure monomials give the first. When every such defect vanishes the formal logarithm calculation gives the quadratic and the cubic disambiguation. One can instead solve the polynomial coefficient constraints for all unknown transition entries in the stochastic model with exact real data. The theorem guarantees that the reported invariants are the same for every solution. No runtime or statistical sample-complexity claim is made.

The coefficients of \(q=\det(I-RX)\) reveal the principal minors of \(R\), and multiplying by the known products of the \(\pi_i\) gives those of \(P\). If \(P=I+hQ\), a diagonal shift and scaling recover the principal minors of \(-Q\) from those of \(P\). The entire series \(a/q\) gives the count laws at every horizon. Pemmasani's count transform then also yields the continuous occupation-law information for fixed known \(h\). [Pemmasani, Lemma 4.1](https://arxiv.org/html/2611.14587v2#S4.SS1)

## 4. A linear lower bound with positive holding

Take two disjoint triangles. Join different endpoint vertices of each triangle to different endpoint vertices of the other by two internally disjoint paths of lengths \(p,q\ge1\), with no further edges. There are \(d=p+q+4\) vertices. Set \(p=\lfloor(d-4)/2\rfloor\), \(q=d-4-p\). Give every edge the same symmetric positive transition weight \(w\), for instance \(w=1/16\). At each triangle add a nonzero circulation of magnitude \(s_j\in(0,w)\), by adding \(s_j\) to each edge along its oriented cycle and subtracting it in the reverse direction. Diagonal entries make rows sum to one. Since a circulation contributes zero to every row and to every column sum, the stationary law remains uniform. All existing edges have positive weights in both directions, and all holding probabilities are positive, since the maximum degree is three. Let \(P'\) reverse only the first triangle's circulation.

The graph distance between the two triangles is at least \(p\). Any word with a transition along a triangle edge in both triangles has at least \(p+2\) transitions and at least \(p+3\) visits. Thus for a horizon of at most \(p+2=\lfloor d/2\rfloor\), no positive-probability word uses a triangle edge in both triangles. Match each word that uses a triangle edge in the first triangle to its reversal, and keep the other words fixed. This is an involution preserving the count vector and the set of allowed words. On the reversed words the symmetric connector and loop transitions are unaltered under reversal. The entries on the first triangle are transposed by passage from \(P\) to \(P'\); the second triangle contributes no oriented transition to these words. Uniform starting probabilities then identify the probabilities of matched words. On the other words all used entries are unchanged. This proves equality of the stationary count laws at each indicated horizon.

Delete the third vertex of each triangle, retaining their connector endpoints. The induced off-diagonal support of the remaining principal submatrix is a simple cycle of length \(p+q+2\). Its determinant expansion uses fixed vertices, two-cycles, and the two orientations of the full cycle. The diagonal and the edge pair products are unchanged by the circulation reversal. Choose the orientations of both triangle circulations to agree with one traversal of the long cycle on the retained triangle edges. The sum of the two full-cycle products changes from
\[
w^{p+q}\bigl((w+s_1)(w+s_2)+(w-s_1)(w-s_2)\bigr)
\]
to the same expression with \(s_1\) replaced by \(-s_1\). The difference is \(4s_1s_2 w^{p+q}\ne0\). Thus that principal minor changes. The same argument works after subtracting the identity from both matrices and scaling by \(1/h\), so it also separates the corresponding generator minors.

## 5. One zero holding probability

The singleton polynomials are still determined by §1. Every support of size at least two is either strictly positive holding or mixed, with one zero holding coordinate. Thus it is enough to add the two mixed support steps.

**Mixed supports of size at least three.** Compare the candidates as in §2. If \(\alpha\ne0\), a positive-holding node gives \(\beta/\alpha=L/c\) for its normalized holding \(c>0\). Take the proper pair subface containing that node and the zero-holding node. In variables \(x,y\), its common denominator and numerator have forms
\[
q_G=1-cx-pxy,\qquad a_G=x+y+(s-c)xy,
\]
with \(s=R_{ij}+R_{ji}\ge0\) and \(p=R_{ij}R_{ji}\ge0\). The same Euler identity gives \([ (y+bxy)/q_G^2 ]_L=0\) with \(b=s-c-2p/c\). Its coefficient of \(x^{L-1}y\) is \(Lc^{L-1}+b(L-1)c^{L-2}\), so \(b=-Lc/(L-1)\). Expand \(q_G^{-2}\) in \(y\) to see that the coefficient of \(x^{L-2}y^2\) is
\[
p c^{L-3}(L-2)\frac{L+1}{L-1}
\]
after this substitution. With \(L\ge3\) it forces \(p=0\). Then \(b=s-c\ge-c\), contrary to its required value. Thus \(\alpha=0\), and \(\beta=0\) follows from the pure monomial at the positive-holding node.

**Mixed pair.** Scale both variables by the positive \(c\) and multiply the series by \(c\), so its normalized form is
\[
\frac{x+y+(s-1)xy}{1-x-pxy},\qquad s,p\ge0 .
\]
Here \(p,s\) are now the previous product and sum divided by \(c^2,c\), respectively. The coefficient \(C\) of \(x^{N-1}y\) is \(s+(N-2)p\). Expand the series as a geometric series in \(y\), using \(q=(1-x)-pxy\). For \(1\le j\le4\), divide the coefficient of \(x^{N-j}y^j\) by \(\binom{N-j-1}{j-1}\), which is nonzero for \(N\ge8\). The result is
\[
p^{j-1}\left(C+\frac{j-1}{N-2j+1}
                    -\frac{N(j-1)}{j}\,p\right).
\]
For detail, the contributions from the numerator terms \(y,(s-1)xy,x\) before dividing by the stated binomial are \(p^{j-1}\binom{N-j}{j-1}\), \(p^{j-1}(s-1)\binom{N-j-1}{j-1}\), and \(p^j\binom{N-j-1}{j}\), respectively. These give the displayed formula after substituting for \(s\).

If \(p\ne p'\) give the same coefficients, set \(S=p+p'>0\), \(T=pp'\), \(D_0=2/(N-5)-1/(N-3)\), and \(E_0=3/(N-7)-1/(N-3)\). Equality at \(j=2,3\), after division by \(p-p'\), successively gives
\[
C+\frac1{N-3}=\frac{NS}{2},\qquad
T=\frac{S^2}{4}-\frac{3D_0 S}{2N}.
\]
Equality at \(j=4\) would therefore give
\[
0=\left(\frac{NS}{2}+E_0\right)(S^2-T)
   -\frac{3N}{4}(S^3-2ST)
 =\frac34(E_0-2D_0)S^2+\frac{3D_0 E_0}{2N}S .
\]
This is impossible. In fact \(D_0,E_0>0\) and \(E_0-2D_0=3/(N-7)-4/(N-5)+1/(N-3)>0\), whose numerator over the common positive denominator is \(4(N-3)+8\). The equality therefore fixes \(p\), and \(C\) then fixes \(s\). This completes the mixed pair step, and induction and the full-support stationarity argument from §3 complete Theorem 3.

These are written proofs for population laws with exact probabilities.
