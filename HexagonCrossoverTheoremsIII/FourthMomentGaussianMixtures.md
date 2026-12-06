# Identifiability and exact realization lengths for Gaussian moments through four

Moments through degree four identify a generic \(k\)-component Gaussian mixture with independently varying covariances whenever \(k\ge2\) and
\[
 h=n-k+1\ge3,\qquad (h+1)(h+2)>6(k-1).
\]
The representation has minimum length \(k\) and is unique up to permutation at that length. This holds over \(\mathbb C\) for the algebraic parametrization and generically in the real positive model, with positive weights and positive-definite component covariances. In particular the sufficient dimension is \(k+O(\sqrt{k})\). The written proof gives pointwise recovery conditions, an exact real test for at most two components, and an exact-length family with arbitrarily many components and zero third moment. [Graham, third moments](https://hexagonmath.org/2612.00466v1) · [Graham, fourth-order moment-variety dimensions](https://hexagonmath.org/2612.00437v1)
## 1. Moment coordinates and centered covariances

Use directional moment forms. Subtract the given mixture mean \(\mu\), and denote by \(C,T,K\) the variance, third central moment and fourth cumulant. The central fourth moment is \(K+3C^2\). These coordinates determine all moments through degree four by polarization and translation. A \(k\)-component mixture has normalized weights \(w_j\), mean deviations \(\ell_j\) and symmetric covariance forms \(A_j\). Over \(\mathbb C\), require the weights to be nonzero and use the polynomial Gaussian moment formulas. Over \(\mathbb R\), require positive weights and \(A_j\succ0\).

Define the centered conditional second moments \(B_j=A_j+\ell_j^2-C\). Then the identities are
\[
 \sum_j w_j=1,\qquad \sum_j w_j\ell_j=0,\qquad
 \sum_j w_j B_j=0,
\tag{1}
\]
\[
 T=3\sum_j w_j\ell_j B_j-2\sum_j w_j\ell_j^3,\qquad
 K=3\sum_j w_j B_j^2-2\sum_j w_j\ell_j^4 .
\tag{2}
\]
Indeed, the directional conditional moments in degrees two, three and four are \(A_j+\ell_j^2\), \(3\ell_j A_j+\ell_j^3\) and \(3A_j^2+6A_j\ell_j^2+\ell_j^4\). Substitution gives (1) and (2). The real case follows from Gaussian expectations. The same identities define the complex parametrization.

## 2. An identifiable range for arbitrary component counts

Consider \(k=s+1\) components whose mean deviations span dimension \(s\). Let \(H\) be the common kernel of the mean deviations, and choose a complementary space \(N\) of dimension \(s\). Write inputs as \(x+y\) with \(x\in H\), \(y\in N\). Let \(Q_1,\ldots,Q_s\) be the coefficient quadratics of the part of \(T(x+y)/3\) of bidegree \((2,1)\) in \(x,y\), in fixed normal coordinates \(y_1,\ldots,y_s\). The following conditions suffice for identifiability up to permutation and minimum length \(k\).

1. The only \(h\)-dimensional subspace on which \(T\) vanishes is \(H\), where \(h=n-s\).
2. The linear map \((L_1,\ldots,L_s)\mapsto\sum_i Q_i L_i\) on tuples of linear forms on \(H\) is injective.

Both conditions can be recognized from a candidate \(H\) and the given moments. Every representation with at most \(k\) components has a common kernel of dimension at least \(h\) on which \(T\) vanishes by (2). Condition 1 forces that kernel to be \(H\), since a larger space would contain more than one \(h\)-plane. Thus every such representation has mean span of dimension \(s\) and has exactly \(k\) components, and we can use the same complementary \(N\) in comparing them.

Condition 2 implies linear independence of the \(Q_i\) as well as independence of the products \(Q_iQ_j\) for \(i\le j\). For the products, differentiate any constant-coefficient quadratic relation in the \(Q_i\). Its derivative in any coordinate is a linear syzygy. All the resulting linear coefficients must vanish by condition 2, so each corresponding linear combination of the \(Q_i\) is constant, hence zero by homogeneity. Independence of the \(Q_i\) proves that every coefficient of the initial relation is zero.
Identify each \(\ell_j|_N\) with a column vector \(l_j\) satisfying \(\ell_j(y)=y^{\mathsf T}l_j\). Write
\[
 V=\sum_j w_j l_jl_j^{\mathsf T}.
\]
The augmented vectors \(u_j=(1,l_j)\) form a basis of dimension \(s+1\). The \(\ell_j\) span dimension \(s\), and their dependence \(\sum w_j l_j=0\) is unique up to scale and has coefficient sum \(1\). Consequently the matrix \(\sum_j w_j u_ju_j^{\mathsf T}\) is invertible, and it is the block diagonal matrix with blocks \(1,V\). In particular \(V\) is invertible, including for the complex parametrization.

The map \(b\mapsto\sum_j w_j l_j b_j\) on tuples with \(\sum_j w_j b_j=0\) is an isomorphism onto the normal coefficient space. If its value is \(z\), its inverse is \(b_j=l_j^{\mathsf T}V^{-1}z\), by (1) and the definition of \(V\). Write \(B_j(x,y)\) for the symmetric polarized bilinear form of the quadratic \(B_j\), and put
\[
 Q(x)=\sum_j w_j l_j B_j(x),\qquad
 P(x,y)=\sum_j w_j l_j B_j(x,y),\qquad
 R(y)=\sum_j w_j l_j B_j(y).
\]
The first identity for \(T\) in (2) recovers \(Q\) from bidegree \((2,1)\) as in the statement. Applying the inverse to each of the three tuples of covariance polynomials shows that their quadratic products are expressed with \(V^{-1}\). Comparing bidegrees of \(K\) gives
\[
 \begin{aligned}
 K_{4,0}(x)&=3Q(x)^{\mathsf T}V^{-1}Q(x),\\
 K_{3,1}(x,y)&=12Q(x)^{\mathsf T}V^{-1}P(x,y),\\
 K_{2,2}(x,y)&=6Q(x)^{\mathsf T}V^{-1}R(y)+12P(x,y)^{\mathsf T}V^{-1}P(x,y).
 \end{aligned}
\tag{3}
\]
The pure fourth powers of the means contribute only to bidegree \((0,4)\). Independence of the quadratic products recovers all entries of \(V^{-1}\) from the first identity, including the off-diagonal entries by dividing by two. Condition 2 recovers \(P\) from the second. Independence of the \(Q_i\), which also follows from condition 2, then recovers \(R\) from the third.

Let \(M_3(y)=\sum_j w_j\ell_j(y)^3\). The bidegree \((0,3)\) identity from (2) gives
\[
  M_3(y)=\bigl(3y^{\mathsf T}R(y)-T(y)\bigr)/2 .
\]
The mean, variance and third moment of the discrete mean vectors are therefore \(0,V,M_3\). To recover their simplex, these data give the tensors \(J_2=\sum_j w_j u_j^{\otimes2}\) and \(J_3=\sum_j w_j u_j^{\otimes3}\) on the augmented space. For a linear functional \(f\), let \(J_3(f)\) be contraction in one position. With \(U\) the invertible matrix whose columns are \(u_j\),
\[
   J_3(f)J_2^{-1}=U\,\operatorname{diag}\bigl(f(u_j)\bigr)\,U^{-1}.
\]
Choose \(f\) with distinct values on the \(u_j\). The eigenlines recover the \(u_j\) up to permutation by normalizing the first coordinate to one. Their basis gives the weights from \(\sum w_j u_j=(1,0)\). The inverse of the covariance map recovers \(B_j(x+y)=l_j^{\mathsf T}V^{-1}[Q(x)+2P(x,y)+R(y)]\), and then \(A_j=B_j+C-\ell_j^2\). This proves the assertion.

### Generic applicability

Write \(h=n-s\ge3\) and suppose \((h+1)(h+2)>6s\). Fix a subspace \(H\) of dimension \(h\). For a general cubic vanishing on \(H\), this is its only vanishing subspace of dimension at least \(h\).

To prove uniqueness, let \(H'\ne H\) have dimension \(h\), and \(r=h-\dim(H\cap H')\), with \(1\le r\le\min(s,h)\). The stratum of such \(H'\) has dimension \(r(n-r)\). Indeed, first choose the \((h-r)\)-plane \(H\cap H'\) in \(H\), then the image \(r\)-plane in the quotient \(V/H\), and finally a lift of this image modulo \(H\cap H'\). These choices have dimensions \(r(h-r)\), \(r(s-r)\) and \(r^2\). The restriction of cubics vanishing on \(H\) onto \(H'\) surjects onto the cubics vanishing on \(H\cap H'\). A linear form vanishing on the intersection in \(H'\) extends to one vanishing on \(H\), and arbitrary quadratics extend from \(H'\). Therefore the additional condition of vanishing on \(H'\) imposes
\[
 \binom{h+2}{3}-\binom{h-r+2}{3}
\]
independent linear equations. The number of equations minus \(r(n-r)\), divided by \(r\), is
\[
 \frac{3h^2-3hr+r^2+3r+2-6s}{6}
 \ \ge\ \frac{(h+1)(h+2)-6s}{6}>0.
\]
For the inequality, the numerator before subtracting \(6s\) decreases in \(r\) for \(0\le r\le h\) when \(h\ge3\), and at \(r=h\) it is \((h+1)(h+2)\). The incidence in every stratum consequently has dimension smaller than the full space of cubics vanishing on \(H\). The union of its images is contained in a proper closed subset. If a larger vanishing subspace existed it would contain an \(h\)-plane different from \(H\), so the same conclusion rules it out.

The coefficients \(Q_1,\ldots,Q_s\) of a general cubic in the ideal of \(H\) are general quadratics on \(H\). Hochster and Laksov's theorem on linear syzygies of general forms implies the injectivity in condition 2 because \(sh\le\binom{h+2}{3}\). These generic conditions occur for arbitrary fixed affinely independent mean vectors and nonzero normalized weights. In fact, for any cubic \(T\) vanishing on \(H\), write \(T+2M_3=3\sum_i y_iD_i\) with \(D_i\) quadratics on the full space. The covariance choice \(A_j=C-\ell_j^2+l_j^{\mathsf T}V^{-1}D\) satisfies (1) and gives this \(T\) by (2). Over \(\mathbb C\), \(C\) is arbitrary. For fixed real positive weights and means, a common sufficiently large positive definite \(C\) makes these covariance choices positive definite. The resulting nonempty Zariski open conditions on mixture parameters hold generically in the real positive model, and the uniqueness statement there also follows by complexifying the data. [Hochster–Laksov, Theorem 1](https://doi.org/10.1080/00927872.1987.10487449)

The stronger pointwise hypothesis from a thick quadratic pencil also certifies uniqueness of \(H\). If every nonzero combination of the first-normal quadratics \(Q_i\) has rank greater than \(2s\), a distinct vanishing \(h\)-plane \(H'\) would supply \(x_0+y\in H'\) with \(y\ne0\). Evaluating \(T(x+x_0+y)\) on \(x\in H\cap H'\), the leading quadratic term is \(3\sum_i y_iQ_i(x)\). It must vanish on a subspace of \(H\) of codimension at most \(s\), which would give rank at most \(2s\). Thus the high-rank pencil is an explicit sufficient test for condition 1. Taking the \(Q_i\) nonsingular on disjoint blocks of dimension \(2s+1\) provides examples satisfying it and condition 2.
Blomenhofer's homogeneous quartic calculation finds tangential relations from the second-moment forms; the bidegrees of the cubic and quartic together yield (3). Graham's recent fourth-order theorem addresses dimensions, while the sufficient conditions here give pointwise parameter recovery. [Blomenhofer, Section 4.1](https://ir.cwi.nl/pub/33276/33276.pdf#page=17) · [Graham, order-four dimensions](https://hexagonmath.org/2612.00437v1)

## 3. Exact order-four length at zero third moment

Let \(V=\bigoplus_{i=1}^r V_i\) with \(r\ge1\), \(\dim V_i\ge3r\), and let \(q_i\) be a nonsingular quadratic form on \(V_i\), extended to depend on that block alone. Let \(G\) be a nonsingular quadratic form in \(r\) variables. Over \(\mathbb C\), for arbitrary \(\mu,C\) the prescription
\[
 T=0,\qquad K=G(q_1,\ldots,q_r)
\tag{4}
\]
has minimum length \(r+1\). Every minimal representation has all its means equal to \(\mu\). Over \(\mathbb R\) the same result holds with \(G(z)=\sum_i z_i^2\), each \(q_i\) positive definite on its block, arbitrary real \(\mu\), and \(C\succ0\), using positive weights and positive-definite component covariances.

For the lower bound, suppose a representation uses \(k\le r+1\) components. Let \(t\) be the dimension spanned by its mean deviations and \(H\) their common kernel, so \(t\le k-1\le r\). Evaluating the derivative of \(T=0\) at \(x\in H\) in an arbitrary direction \(y\) gives, by (2),
\[
 \sum_j w_j\ell_j(y) B_j(x)=0.
\]
Together with the mean-zero relation \(\sum_j w_jB_j|_H=0\), these are \(t+1\) independent linear relations on the list of quadratic forms \(B_j|_H\). Their coefficient vectors have rank \(t+1\): the vectors \((w_j\ell_j(y))_j\) span dimension \(t\) and have coordinate sum zero, and \((w_j)_j\) has coordinate sum one. The span of the restricted quadratics has dimension at most \(k-1-t\). On their common zero locus the gradient of \(K|_H=3\sum_j w_j(B_j|_H)^2\) vanishes. The affine dimension theorem puts the codimension of this singular locus at most \(k-1-t\).

The singular locus of the form in (4) restricted to \(H\) has codimension at least \(r\). To see this, first consider its subset with all \(q_i=0\). For each \(i\), the subspace \(V_i\cap H\) has codimension at most \(t\) in \(V_i\). The restriction of \(q_i\) to it is nonzero because a totally isotropic subspace of a nonsingular symmetric form has dimension at most half the ambient dimension. Fixing a complementary coordinate to \(\bigoplus_i(V_i\cap H)\) in \(H\), the equations \(q_i=0\) are separately nonconstant quadratics in disjoint blocks. Every fiber of the simultaneous zero set loses at least \(r\) dimensions. At any other singular point of \(K|_H\), some \(\partial_iG(q_1,\ldots,q_r)\ne0\). Testing the derivative of \(K|_H\) on \(V_i\cap H\) forces the \(i\)-th component of that point into the \(q_i\)-orthogonal complement of \(V_i\cap H\), of dimension at most \(t\). The projection of \(H\) to \(V_i\) has dimension at least \(\dim V_i-t\). Thus each such locus has codimension at least \(\dim V_i-2t\ge r\) in \(H\). This proves the required codimension bound over \(\mathbb C\) and hence also the lower bound for real representations by complexification. It gives \(k\ge r+t+1\).

For the complex upper bound, diagonalize \(G\) to write \(K=\sum_{i=1}^r q_i'^2\) with \(q_i'\) linear combinations of the original forms. In \(\mathbb R^{r+1}\) choose \(r\) orthonormal columns spanning the coordinate-sum-zero subspace, and let \(a_{ji}\) be their entries multiplied by \(\sqrt{(r+1)/3}\). Use all means equal to \(\mu\), weight \(1/(r+1)\) for each, and covariance \(A_j=C+\sum_i a_{ji}q_i'\). Equation (2) gives \(K\) and (1) gives \(C\).

For the positive real upper bound, take \(0<w<1/r\) and a random vector \(U\) in \(\mathbb R^r\) equal to each coordinate basis vector with probability \(w\) and zero with probability \(1-rw\). Let \(J\) be the all-ones \(r\times r\) matrix and \(\gamma=(1-rw)^{-1/2}\). Set
\[
 Z=\frac{I+(\gamma-1)J/r}{\sqrt{3w}}\,
      (U-w\boldsymbol 1).
\]
Its mean is zero and its covariance is \(I/3\), by diagonalizing \(wI-w^2J\) on the all-ones direction and its orthogonal complement. The value when \(U=0\) is \(-\gamma\sqrt{w/3}\,\boldsymbol1\). The other values add an entrywise nonnegative column of the multiplier. Thus the \(r+1\) conditional covariance forms \(C+\sum_i Z_iq_i\) are all positive definite once \(w\) is small enough: the baseline \(C-\gamma\sqrt{w/3}\sum_i q_i\) tends to \(C\), and all increments are positive semidefinite. Their weighted mean is \(C\) and (2) gives \(K=\sum_i q_i^2\) with identical means.

## 4. Exact real test for at most two components

For this section whiten \(C\succ0\) to the identity \(I\). A unit linear form \(v\) is measured in the whitened coordinates.

If \(T\ne0\) and is not a pure cube, list its real linear factors up to scale and choose a unit representative \(v\) for each. If there are none, length at most two is impossible. For each \(v\), set \(Q=T/v\). Test whether
\[
 K=aQ^2+bv^2Q+cv^4,\qquad
 a>0,\qquad c=-\frac{b^2}{8a}-\frac{2}{9a^2}.
 \tag{5}
\]
Since \(Q\) is not proportional to \(v^2\), these three coefficients are unique when they exist. Indeed, dividing a putative relation by \(v^4\) would make the nonconstant rational function \(Q/v^2\) algebraic over the constant field. Define
\[
 t=\sqrt{9b^2/16+4/(3a)},\qquad h=3b/(4t),\qquad
 \alpha=(1-h)/2,\qquad\beta=(1+h)/2,\qquad p=\alpha\beta ,
\]
\[
 D=\frac{Q/(pt)-h t^2 v^2}{3},\qquad
 A_1=I-pt^2v^2+\beta D,\qquad A_2=I-pt^2v^2-\alpha D .
 \tag{6}
\]
The exact test is that some factor passes (5) and both \(A_1,A_2\) in (6) are positive definite. In that case the representation is unique up to exchanging the components, with weights \(\alpha,\beta\) and centered means \(\beta tv,-\alpha tv\).

To prove this, in any two-component representation write the two centered means as \(\beta L,-\alpha L\), their covariance difference as \(D\), and \(h=\beta-\alpha\). Then direct use of the Gaussian moments gives
\[
 T=pL(hL^2+3D),\qquad
 K=p\bigl[(1-6p)L^4+6hL^2D+3D^2\bigr].
 \tag{7}
\]
In fact the raw average covariance is \(\bar A=\alpha A_1+\beta A_2=I-pL^2\), and the mixture fourth moment before subtracting \(3I^2\) is \(p(1-3p)L^4+6pL^2(\bar A+hD)+3(\bar A^2+pD^2)\). Since \(T\ne0\), \(L=t v\) for some factor and \(t>0\) after ordering the components. Substituting the first equation of (7) into the second gives
\[
 a=\frac1{3pt^2},\quad b=\frac{4ht}{3},\quad
 c=-\frac23p(1-p)t^4 .
\]
Using \(h^2=1-4p\) eliminates \(p,h,t\) and gives exactly (5) and the reconstruction (6). Conversely, (5) ensures that (6) yields nonzero positive weights and satisfies (7), and positive definiteness gives the required mixture.

Two distinct projective factors cannot pass. In the formula for the first factor \(v\), the quadratic \(Q\) is divisible by the second factor \(v'\). Restriction to \(v'=0\) makes \(K=cv^4\), strictly negative wherever \(v\ne0\). In the formula for \(v'\), the same restriction makes \(K=a'(T/v')^2\ge0\). Thus the factor is unique. Reversing the sign of its representative exchanges the two components.

If \(T=qv^3\) with unit \(v\) and \(q\ne0\), length at most two holds exactly when \(K=\kappa v^4\) and \(\kappa>q^2-2\). Equation (7) forces the pure fourth power. The moment inequality in the \(v\) direction follows by taking the expectation of \((X^2-qX-1)^2\) under mean zero and variance one. For a positive-variance Gaussian mixture its expectation is strictly positive, yielding \(3+\kappa>q^2+1\). Conversely, choose the unique \(r\in(0,1)\) with \(q^2/r-2r^2=\kappa\). A centered two-point distribution with variance \(r\) and third moment \(q\) has fourth moment \(r^2+q^2/r\). Explicitly take \(t=\sqrt{4r+(q/r)^2}\), \(h=q/(rt)\) and weights and means \(\alpha,\beta,\beta t,-\alpha t\) as above. With these means along \(v\) and common covariance \(I-rv^2\), the two-component Gaussian mixture has the required moments.

If \(T=0\), length at most two holds precisely in one of the following cases.

- \(K=3Z^2\) for a real quadratic \(Z\) whose positive extreme eigenvalue and magnitude of the negative extreme eigenvalue, each truncated below at zero, have product less than one. This includes \(K=0\).
- \(K=-\kappa v^4\) for a unit \(v\) and \(0<\kappa<2\).

For identical means, (7) gives \(K=3pD^2=3Z^2\), where \(Z=\sqrt pD\). With \(r=\sqrt{\beta/\alpha}>0\), the two covariance forms are \(I+rZ\) and \(I-Z/r\). A positive \(r\) making both positive definite exists exactly under the eigenvalue condition. For distinct means, \(T=0\) in (7) forces \(D=-hL^2/3\) and \(K=-2p(1-p)L^4/3\). The strict fourth-moment inequality above gives \(\kappa<2\), using \(q=0\). Conversely, choose equal weights, means \(\pm\sqrt{u}\,v\) and covariance \(I-uv^2\), with \(u=\sqrt{\kappa/2}\in(0,1)\). This gives \(K=-2u^2v^4\) as required. A single component occurs exactly for \(T=K=0\).

### A sharp third-order amplitude

The same parametrization identifies a sharp threshold for Graham's example family. For \(C=I\) on \(\mathbb R^3\) and \(T=cxyz\), with \(c\ne0\), the minimum positive Gaussian length through degree three is two for \(|c|<6\) and three for \(|c|\ge6\).

For a candidate unit factor \(v\), let \(T=vQ\) and put \(u=\alpha t\), \(w=\beta t\) for the difference \(t v\) of centered means. Equation (7) and the covariance equation show that positive definiteness is equivalent to
\[
 -3u I+uw(2u+w)v^2\prec Q\prec 3w I-uw(u+2w)v^2 .
\tag{8}
\]
Conversely any positive \(u,w\) in (8) determine a feasible mixture by setting \(t=u+w,\alpha=u/t,\beta=w/t\) and using the covariance formula (6). For \(T=cxyz\) each factor is a coordinate. On its perpendicular plane the other two coordinates give a quadratic \(Q\) of eigenvalues \(\pm |c|/2\), so (8) requires both \(u,w>|c|/6\). In the \(v\) direction it requires \(w(2u+w)<3\) and \(u(u+2w)<3\). These are possible exactly when \(|c|<6\), by choosing \(u=w\) between \(|c|/6\) and one. For larger amplitudes the rank-one cubic still admits three components by Graham's positive realization theorem. [Graham, Theorem 3](https://hexagonmath.org/pdf/2612.00466v1#page=4)

The accompanying Lean file checks the scalar centered-fourth identity, the elimination in (7), and the coefficient equation in (5). The general recovery and length theorems are written proofs.

## Appendix. The equality case of the generic fourth-moment recovery threshold

Let \(s=k-1\), \(h=n-s\ge3\). The generic-identifiability theorem through order four extends to
\[
 (h+1)(h+2)=6s.
\]
At equality, a general cubic with the prescribed mean kernel may vanish on additional \(h\)-planes. The fourth cumulant separates the correct plane from all such alternatives. We use the centered moment coordinates and reconstruction from the main theorem.

### Finitely many cubic candidates

Fix a subspace \(H\) of dimension \(h\) and a complement \(N\) of dimension \(s\). For a distinct \(h\)-plane \(H'\), set \(r=h-\dim(H\cap H')\). The stratum dimension and cubic restriction surjectivity in the strict-threshold proof apply without change. The difference between the number of vanishing conditions and the stratum dimension is
\[
 \frac r6\bigl(3h^2-3hr+r^2+3r+2-6s\bigr).
\]
It is positive for \(r<h\), since the polynomial in \(r\) strictly decreases up to \(h\) and its value at \(h\) is zero. For \(r=h\) it is zero. Thus for generic \(T\) vanishing on \(H\) there are finitely many \(h\)-planes on which \(T\) vanishes, and every alternative \(H'\ne H\) meets \(H\) only at zero. For the last stratum, an incidence of dimension at most the base has finite fibers over a nonempty open set whenever it dominates the base, and otherwise generic fibers are empty. The complete incidence is algebraic in the Grassmannian, so zero-dimensional fibers have finitely many points. There can be no larger vanishing linear space, since every such space contains infinitely many \(h\)-planes.

### Testing the quartic on an alternative plane

An alternative \(H'\) can come from an at-most-\(k\) representation only if it is the common kernel of exactly \(s\) independent mean deviations. A smaller span would give a larger vanishing subspace. Let \(Q'_1,\ldots,Q'_s\) be the coefficient quadratics of the first normal bidegree of \(T/3\) on \(H'\). The space they span is independent of the chosen complement and basis of normal coordinates, because \(T\) vanishes on \(H'\). The moment identity in bidegree \((4,0)\) gives the necessary membership
\[
 K|_{H'}\in \mathcal W_{H'}:=\operatorname{span}\{Q'_iQ'_j:i\le j\}.
 \tag{A.1}
\]
We use this only in proving the sufficient generic recovery theorem.

At equality one has \(s>h\), since \(s-h=(h-1)(h-2)/6\). Also
\[
 \dim\mathcal W_{H'}\le\frac{s(s+1)}2<\binom{h+3}{4}.
 \tag{A.2}
\]
Indeed, substituting \(s=(h+1)(h+2)/6\) makes the strict inequality equivalent to \(h(h+3)>2(s+1)\), which holds for \(h\ge3\).

Choose affinely independent centered means with covariance \(V\) on the \(s\) normal coordinates. With normalized nonzero weights, all invertible symmetric \(V\) occur over \(\mathbb C\) by changing a fixed centered simplex by a linear isomorphism. Over \(\mathbb R\), the positive simplex gives all positive-definite \(V\) in the same way. Fix \(T\) as above. For a given alternative, let \(Y\subseteq N\) be the projection of \(H'\), of dimension \(h\). Its annihilator in the dual of \(N\) is nonzero. Choose \(V\) generically so that for each of the finitely many alternatives there is an \(\eta\) in that annihilator with \(\eta^{\mathsf T}V^{-1}\eta\ne0\). This only excludes a proper algebraic condition for each alternative, since for any nonzero fixed \(\eta\) some invertible symmetric form takes a nonzero value on \(\eta\).

Write \(y\) for the normal coordinates on the full space and \(D=\sum_j w_j l_jB_j\) for the vector of quadratics from the true means. It ranges over the affine fiber
\[
 3y^{\mathsf T}D=T+2M_3,\qquad K=3D^{\mathsf T}V^{-1}D-2M_4 ,
\tag{A.3}
\]
where the mean moments \(M_a=\sum_j w_j\ell_j^a\) are fixed. This parametrization follows from the same covariance reconstruction as in the main theorem and allows any such \(D\). For a normal coefficient vector \(\xi\) and a linear form \(L\) on the full input space, change \(D\) by \(zE\), where
\[
 E=\eta(\xi^{\mathsf T}y)L-\xi(\eta^{\mathsf T}y)L .
\]
Here \(z\) is a scalar parameter. The dot product \(y^{\mathsf T}E\) vanishes, so the cubic remains fixed. On \(H'\), the change becomes \(z\eta(\xi^{\mathsf T}y)L\), because \(\eta\) annihilates \(Y\). The coefficient of \(z^2\) in the restricted fourth cumulant is
\[
 3(\eta^{\mathsf T}V^{-1}\eta)\,((\xi^{\mathsf T}y)|_{H'})^2(L|_{H'})^2 .
\]
The restrictions of the normal linear forms span the dual of \(H'\), since its projection to \(N\) is injective. The displayed quartics span all quartics on \(H'\) as \(\xi,L\) vary: they include nonzero multiples of every fourth power of a linear form, and such fourth powers span in characteristic zero. Equation (A.2) then ensures that for each alternative the membership (A.1) is a proper algebraic condition on the affine fiber of \(D\) in (A.3). A generic \(D\) excludes all alternatives simultaneously.

The genericity assertion can be made over the complex parameters. The good cubic locus contains a nonempty Zariski open, with the above finite alternative fibers. For each such cubic, the excluded covariance and quartic-fiber conditions lie in proper algebraic subsets of their respective parameter spaces. The set of excluded parameters is constructible: the auxiliary planes lie in a Grassmannian, and (A.1) is equality of two matrix ranks. Applying the fiber dimension bound before projecting these incidences shows that the closure of the bad locus has smaller dimension than the full parameter space. The positive real mixtures form a nonempty Euclidean open subset of real parameters and are Zariski dense in the complex parametrization, so the same generic conclusion holds there.

Finally Hochster–Laksov gives independence of the linear multiples of the \(Q_i\) on the true \(H\), since \(sh=\binom{h+2}{3}\) at equality. The reconstruction on the uniquely surviving plane proceeds as in the strict-threshold proof and identifies the weights, means and covariances up to permutation. A representation with fewer components would have a larger vanishing plane, already ruled out. [Hochster–Laksov, Theorem 1](https://doi.org/10.1080/00927872.1987.10487449)
