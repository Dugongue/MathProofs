# The minimal Waring realization fiber of the homogenized \(A_n\) singularity

For every \(n\ge2\), we determine all minimal Waring realizations of \(z^{n+1}-s^{n-1}xy\). The unordered realization space modulo rescaling is a smooth irreducible open subset of affine space of dimension \(2n-2\). The ordered fiber modulo rescaling is smooth, with \(30\) irreducible components for \(n=2\) and \((2n+1)\binom{2n}{n}/2\) components for \(n\ge3\). Its differential rank is \(6n+6\) everywhere. This answers the minimal-width \(A_n\) portion of Akkol, Softa, Şengezer and Tosun's Problem 64. We also prove a general criterion forcing disjoint pure powers to occur as summands in every minimal Waring decomposition. [December 4 arXiv announcement, Problem 64 and Theorem 31](https://arxiv.org/html/2612.06174v1)

Work over a field \(k\) of characteristic zero or characteristic greater than the degree \(d\). A Waring realization is an expression \(F=\sum_i\lambda_i\ell_i^d\) with \(\lambda_i\in k\). We discuss geometric fibers over an algebraic closure. Each summand has the rescaling \((\lambda,\ell)\mapsto(c^{-d}\lambda,c\ell)\), with \(c\ne0\). At minimum width every coefficient and form is nonzero, and the projective directions are distinct, since equal directions can be collected into one summand. In the dual polynomial ring, an uppercase variable acts by differentiation in its lowercase counterpart. The ideal \(F^\perp\) is the annihilator of \(F\) under this action. If a set \(P\) is the support of a Waring realization, then its homogeneous ideal \(I(P)\) is contained in \(F^\perp\). Indeed, for a differential form of degree \(e\le d\), application to \(\ell^d\) is its evaluation on the coefficients of \(\ell\) times \(\ell^{d-e}\) and a falling factorial.

## A criterion for forced pure-power summands

Let \(G\) be a homogeneous degree-\(d\) form, \(d\ge3\), that is concise in its variables, meaning its first partial derivatives are linearly independent. Suppose its Waring rank is \(r\) and some nonzero linear differential operator \(X\) attains the apolar lower bound
\[
r=\dim_k T/\big((G^\perp:X)+(X)\big),
\]
where \(T\) is the dual polynomial ring in the variables of \(G\). Then for every \(t\ge1\) and every nonzero \(c_1,\ldots,c_t\), the form \(F=G+\sum_{j=1}^t c_j z_j^d\) in the enlarged variables has rank \(r+t\). In every rank-\((r+t)\) realization its summands on the new variables are exactly the \(t\) listed pure powers. The other summands give a minimal realization of \(G\).

Choose coordinates \(x,y_1,\ldots,y_m\) on the original variables so that \(X=\partial_x\), and write \(R=T[Z_1,\ldots,Z_t]\). For any realization support \(P\) of size at most \(r+t\), let \(P_0=P\cap\{X=0\}\), \(P_1=P\setminus P_0\), and \(k_0=|P_0|\). The ideal of \(P_1\) is \(I(P):X\), so
\[
A=R/(I(P_1)+(X))\ \longrightarrow\
B=R/((F^\perp:X)+(X))
\]
is a graded surjection. Multiplication by \(X\) is injective on the homogeneous coordinate ring of \(P_1\), since it vanishes at none of its points. Subtracting consecutive Hilbert-function values therefore gives \(\dim A=|P_1|\). Also \(X\cdot F=X\cdot G\), so \((F^\perp:X)=(G^\perp:X)R+(Z_1,\ldots,Z_t)\) and \(\dim B=r\). In particular \(k_0\le t\).

Suppose \(k_0<t\). In the span of \(Z_1,\ldots,Z_t\), let \(E\) be the space of linear forms vanishing on \(P_0\). It has dimension at least \(t-k_0\) and maps injectively to \(\ker(A_1\to B_1)\). To see injectivity, if \(\Theta\in E\) is zero in \(A_1\) then \(\Theta-bX\) vanishes on \(P_1\) for a scalar \(b\). It vanishes on \(P_0\) as well, so annihilates \(F\). Conciseness of \(F\) gives \(\Theta=bX\), hence \(\Theta=0\). On the other hand \(\dim A-\dim B=|P|-k_0-r\le t-k_0\). All the dimension difference must therefore occur in degree one. For every \(\Theta=\sum_j b_j Z_j\in E\) and every \(j\), the degree-two element \(\Theta Z_j\) is zero in \(B\) and hence in \(A\). Thus \(\Theta Z_j-X L_j\) belongs to \(I(P_1)\) for some linear \(L_j\). It also vanishes on \(P_0\). Multiplying by \(Z_j^{d-2}\) gives an element of \(I(P)\), which applied to \(F\) yields \(d!\,c_j b_j=0\). Here the term with \(X\) annihilates both sides of the disjoint sum because it also contains \(Z_j^{d-2}\). Thus \(E=0\), a contradiction.

It follows that \(|P_0|=t,\ |P_1|=r\), and \(A=B\). The identities \(Z_j=0\) in \(B_1\) now give \(Z_j-\alpha_j X\in I(P_1)\) for scalars \(\alpha_j\). With \(x'=x+\sum_j\alpha_j z_j\), the sum supported on \(P_1\) is a polynomial \(G_1(x',y)\). The terms supported on \(P_0\) have forms \(L_i(y,z)\) independent of \(x\). Thus
\[
G\left(x'-\sum_j\alpha_j z_j,y\right)+\sum_j c_jz_j^d
=G_1(x',y)+\sum_{i=1}^t\lambda_i L_i(y,z)^d.
\]
If \(\partial_x^2G\ne0\), taking \(\partial_{x'}\partial_{z_j}\) gives \(\alpha_j=0\) for every \(j\). If \(\partial_x^2G=0\), then \(G=xH(y)+K(y)\). In both cases setting \(x'=0,y=0\) gives \(\sum c_jz_j^d=\sum_i\lambda_i L_i(0,z)^d\). This Fermat form is concise, so the \(t\) projected linear forms are a basis. The determinant of its Hessian in that basis is a nonzero scalar times \(\prod_i L_i(0,z)^{d-2}\). In the coordinate basis it is a nonzero scalar times \(\prod_j z_j^{d-2}\). Unique factorization now identifies the projected forms with scalar multiples of distinct \(z_j\).

The coefficient of \(z_j^{d-1}\) linear in \(y\) on the left is zero in either case. Comparing it on the right forces all \(y\)-parts of the \(L_i\) to vanish. Thus these terms are the listed \(c_jz_j^d\). In the remaining case \(G=xH(y)+K(y)\), conciseness gives \(H\ne0\), and comparing terms of degree one in \(z_j\) now forces \(\alpha_j=0\) as well. This proves the splitting and the rank formula, since a realization with \(r+t\) terms is obtained by adjoining the pure powers to a minimal realization of \(G\).

For a monomial, choosing \(X\) from a variable of least positive exponent makes the dimension in the hypothesis the product of one plus the exponents of the other variables. Over an algebraically closed field of the stated characteristic, this equals the monomial rank. For the upper bound normalize the coefficient of \(x\) to one and average powers over independent roots of unity of orders one plus the remaining exponents, with Fourier weights matching the target exponents. Within degree \(d\), a distinct surviving exponent profile would increase some exponent by at least its period and can only decrease the exponent of \(x\), which is smaller than every period. This is impossible. The apolar bound proves the reverse inequality. Carlini, Catalisano and Oneto's Waring-locus direct-sum conjecture is already known in characteristic zero for two coprime monomials when one has an exponent one, and for sums of their other listed special forms. The criterion above uses a single colon equality for the whole original form and allows any number of disjoint pure powers. [Carlini–Catalisano–Geramita, monomial rank](https://arxiv.org/abs/1112.3474) · [Carlini–Catalisano–Oneto, Conjecture 3 and Theorems 4.6 and 5.1](https://arxiv.org/pdf/1605.00384)

## Explicit parameter space for \(A_n\)

Put \(d=n+1\), \(G=-s^{n-1}xy\) and \(F=z^d+G\). The colon quotient is \(k[Y,S]/(Y^2,S^n)\), of length \(2n\). A realization of \(G\) of that length is constructed below. The criterion therefore forces the unique pure \(z\) summand, and all other directions have \(X\ne0\).

The support \(D\) of the remaining \(2n\) directions lies in the plane \(Z=0\). Its homogeneous ideal in \(k[X,Y,S]\) satisfies
\[
I(D)\subset (X^2,Y^2,S^n),\qquad I(D)+(X)=(X,Y^2,S^n).
\]
The equality follows from the same colon length argument: every point is off \(X=0\) and the surjection from its Artin reduction has equal length. Lifting \(Y^2\) gives \(q=Y^2+\beta X^2\in I(D)\), because the terms \(XY\) and \(XS\) are forbidden by apolarity. Lifting \(S^n\) gives \(S^n+X L\in I(D)\), where \(L\) is in \((X,Y^2)\) by apolarity. Reducing modulo \(q\) gives
\[
g=S^n+X^2 H(X,Y,S),\quad \deg H=n-2,\quad \deg_Y H\le1.
\]
The variety of \(q,g\) is entirely in \(X\ne0\), and its coordinate algebra there has dimension \(2n\) because both equations are monic successively in \(Y,S\). Since it contains \(D\), a set of \(2n\) distinct points, the two equations define \(D\) as a scheme. In particular \(\beta\ne0\). The parameter \(\beta\) is recovered from the first equation, and \(H\) is recovered from the two monic branch polynomials, so the representation is unique.

Conversely choose \(\beta\ne0\), write \(a^2=-\beta\), and write
\[
H(1,Y,S)=H_0(S)+YH_1(S),\qquad
\deg H_0\le n-2,\quad \deg H_1\le n-3.
\]
Require the two monic polynomials \(P_\pm(T)=T^n+H_0(T)\pm aH_1(T)\) to have simple roots. They have zero \(T^{n-1}\) coefficient and share the same \(T^{n-2}\) coefficient \(e_2\). For either root set, Lagrange interpolation gives
\[
\sum_{P_\pm(u)=0}\frac{u^j}{P_\pm'(u)}
=
\begin{cases}
0&0\le j<n-1,\\
1&j=n-1,\\
0&j=n,\\
-e_2&j=n+1.
\end{cases}
\]
Indeed the sum is the \(T^{n-1}\) coefficient of the remainder of \(T^j\) modulo the monic polynomial \(P_\pm\). Consequently the difference of the two sums
\[
\sum_{P_+(u)=0}\frac{(x+ay+us)^d}{P_+'(u)}
-
\sum_{P_-(v)=0}\frac{(x-ay+vs)^d}{P_-'(v)}
\]
is \(4a\binom{d}{2}s^{n-1}xy\). All coefficients are nonzero and the \(2n\) directions are distinct. Multiplying by \(-1/(4a\binom{d}{2})\) gives \(G\). Choosing \(a=1\) and the same list of \(n\) distinct centered rational nodes on both branches gives a rational realization of minimum width. This construction also works over any field of characteristic greater than \(d\), because the prime field has enough nodes and one may center them by subtracting their mean.

The unordered support parameters \((\beta,H)\) fill the nonempty open subset of \(\mathbb A^{2n-2}\) where \(\beta\ne0\) and both branch discriminants are nonzero. The pair of discriminants has a product invariant under \(a\mapsto-a\), so this is an open condition in these parameters. The coefficients are unique, since the \(d\)-th powers of the support directions and \(z^d\) are independent. For the planar directions, the Hilbert function of the complete intersection of degrees \(2,n\) is \(2n\) in degrees \(n,n+1\). This follows by counting monomials in these degrees with the two generators and their relation of degree \(n+2\). The independence of the powers is the dual evaluation statement in degree \(n+1\). [Buczyńska–Buczyński–Teitler, minimal Waring decompositions of monomials](https://arxiv.org/abs/1201.2922)

## Global differential rank and components

Work first with ordered realizations modulo rescaling by setting the \(Z\)-coordinate of the pure direction to one and the \(X\)-coordinate of all others to one. Choose the pure direction's slot and an unordered division of the other slots into two groups of size \(n\), fixing one group to name the \(+a\) branch. This choice is locally constant on the fiber: the pure direction condition and the equalities defining each partition of the \(Y/X\)-coordinates are closed conditions, and these choices are a finite disjoint cover. In this part of the fiber the parameters are \(a\ne0\) and two ordered lists \(u,v\) satisfying
\[
\sum_i u_i=\sum_i v_i=0,\qquad
\sum_i u_i^2=\sum_i v_i^2,
\]
with distinct coordinates within each list. The last equation equates the second symmetric coefficients by Newton's identity. The quadratic form on each centered list is nondegenerate, since the all-ones vector has square \(n\ne0\). For \(n\ge3\) the resulting quadric has rank \(2n-2\ge4\), hence is irreducible, and its only singular point is the origin, excluded by distinctness. For \(n=2\) the quadric is two lines meeting only at the excluded origin. Each piece is nonempty by using the same set of distinct centered nodes twice. This gives the component counts above at the level of reduced parameters.

To check the scheme, at an exact realization the differential image of the coefficient map is \(\sum_{\ell}\ell^{d-1}k[s,x,y,z]_1\). The same image applies after rescaling normalization, since variation of the output coefficient supplies the missing radial direction. The pure \(z\) contributes four directions with \(z\)-degree at least \(d-1\ge2\). The planar forms contribute \(2n\) directions with \(z\)-degree one, by the Hilbert function in degree \(n\), and a planar tangent span of dimension \(H_{2D}(d)\), the degree-\(d\) Hilbert function of the planar double points supported on \(D\). The last equality follows by duality: annihilating \(\ell^{d-1}k[s,x,y]_1\) requires a dual polynomial and all first derivatives to vanish at the point \([\ell]\).

Every degree-\((n+1)\) polynomial vanishing doubly at \(D\) vanishes identically on each support line, since its restriction has \(n\) double zeros and \(n+1<2n\). Divide by \(q\). This leaves a degree-\((n-1)\) form vanishing simply on \(D\), since each line is simple at every marked point. By the ideal \((q,g)\), the residual is divisible by \(q\) once more. Conversely every multiple of \(q^2\) vanishes doubly. Therefore
\[
H_{2D}(n+1)=\binom{n+3}{2}-\binom{n-1}{2}=4n+2
\]
with the second binomial interpreted as zero at \(n=2\). The differential rank is \(4+2n+4n+2=6n+6\) at every minimal realization. The normalization has \(4(2n+1)\) parameter dimensions, so its fiber has tangent dimension \(2n-2\), equal to the dimension of the explicitly parametrized reduced locus. The local rings are thus regular and the geometric fiber is smooth. The root normalization makes the unnormalized ordered fiber a product with a torus of dimension \(2n+1\) on each component. Passing to unordered supports recovers the affine open above from the symmetric coefficients of the branch polynomials. [Akkol–Softa–Şengezer–Tosun, differential on the distinguished stratum](https://arxiv.org/html/2612.06174v1#S4)

Over \(\mathbb R\), the continuous parameters are \(a\ne0\), the common positive length of the centered lists, and their two directions on the unit sphere. Each strict ordering of a centered list cuts out a spherical chamber diffeomorphic to \(\mathbb R^{n-2}\), by intersecting the pointed order cone with an affine hyperplane transverse to its rays and using radial normalization. The sign of \(a\), both strict orderings and the choice of slots are discrete. Hence the ordered real fiber modulo rescaling has \((2n+1)!\) connected components, each diffeomorphic to \(\mathbb R^{2n-2}\). The unordered real fiber is a single such component after choosing \(a>0\) and sorting both lists. The construction realizes the same minimum width over \(\mathbb Q,\mathbb R,\mathbb C\).

## One term above minimum width

For \(n\ge3\), every realization of \(F=z^d-s^{n-1}xy\) of length \(2n+2\) with nonzero coefficients and distinct projective directions still splits as the term \(z^d\) and a planar realization of \(-s^{n-1}xy\) of length \(2n+1\). Thus, up to the choice of the pure \(z\) slot, the distinct-direction stratum at this width reduces to the next-width ternary monomial problem.

Let \(P_0,P_1,A,B\) be defined as in the colon argument, with \(X=\partial_x\). We still have \(\dim B=2n\) and hence \(|P_0|\le2\). If \(P_0\) is empty, each of \(Z,Z^2,Z^3\) gives a nonzero class in \(\ker(A\to B)\). In fact \(Z^j=0\) in \(A\) would give \(Z^j-XL\in I(P)\) for \(L\) of degree \(j-1\). Multiplying by \(Z^{d-j}\) yields an operator whose application to \(F\) is \(d!\), as \(1\le j\le3<d\). This contradicts apolarity. The three independent graded classes exceed the allowed dimension difference \(2\). Thus \(P_0\) has at least one point.

If \(Z=0\) in \(A_1\), every direction in \(P_1\) is in the span of \(s,y,x+\alpha z\) for some \(\alpha\). This covers the case \(|P_0|=2\), where \(A=B\). Differentiate in \(z\) holding \(x'=x+\alpha z\) fixed. The \(|P_0|\) powers, whose forms have no \(x\), give a sum of at most two powers for \(d z^{d-1}+\alpha s^{d-2}y\). If \(\alpha\ne0\), setting \(z=0\) gives the binary monomial of degree \(d-1\) and rank \(n\ge3\), a contradiction. Hence \(\alpha=0\). The derivative in \(z\) is then the pure power \(d z^{d-1}\). If both of two distinct forms contributed to this derivative, their sum with nonzero coefficients would be concise in their two-dimensional span, since their first derivatives there would be independent. Thus exactly one form contributes, and unique factorization forces it to be \(z\) up to scalar. Its original power term is \(z^d\). All others are planar.

It remains to treat \(|P_0|=1\) and \(Z\ne0\) in \(A_1\). The length difference of one between \(A\) and \(B\) occurs in degree one, so \(Z^2-XL\in I(P_1)\) for a linear form \(L\). Apply this operator to the decomposition, calling the one term on \(P_0\) \(\lambda\ell_0^d\). Its value on \(F\) is \(d(d-1)z^{d-2}\) plus a polynomial in \(s,y\). Its value on the one remaining term is \(d(d-1)\lambda z_0^2\ell_0^{d-2}\), where \(z_0\) is the coefficient of \(z\) in \(\ell_0\). Comparison in degree \(d-2\) gives \(z_0\ne0\), and the coefficients of \(z^{d-3}s,z^{d-3}y\) force \(\ell_0\) to be a scalar multiple of \(z\). Here \(d\ge4\) ensures those are mixed monomials. The original term is again \(z^d\). Applying \(Z^2-XL\) to the remaining monomial \(-s^{n-1}xy\) now gives \(L\in\operatorname{span}(X,Z)\), since its derivatives in \(s,y\) after applying \(X\) are independent.

Normalize all directions in \(P_1\) to \(X=1\). Their \(Z\)-coordinates are roots of the same monic quadratic. If they all have the same value \(b\), the operator \(Z-bX\) annihilates their sum \(G\), and \(X\cdot G\ne0\) gives \(b=0\). Otherwise both roots occur. If one root \(b\) is nonzero, differentiating by \(Z-bX\) expresses the nonzero multiple \(-b\,X\cdot G\) using only the group at the other root. That binary monomial has rank \(n\). In fact this group requires at least \(n+1\) terms because every direction in it has \(X=1\). A minimal realization of a form in a proper linear subspace can only use directions in that subspace: projection onto it that kills any particular outside direction would otherwise shorten the realization. If both roots are nonzero, the two groups would require at least \(2n+2\) terms, exceeding \(|P_1|=2n+1\). If the other root is zero, the zero group uses at least \(n+1\) terms and the nonzero group at most \(n\). Applying \(Z\) to \(G\) would then give a nontrivial linear dependence between at most \(n\) distinct powers of degree \(d-1=n\), which is impossible. Indeed, for each direction one can separate it from all the others by a product of at most \(n-1\) linear differential forms, then raise the degree to \(n\) by multiplying by powers of one form nonzero at that direction. This leaves the case where all directions are planar and completes the reduction.
