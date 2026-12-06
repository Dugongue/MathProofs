# Prescribed variable weights and level quotients

All algebras in this note are commutative, connected, positively graded over a field \(k\) of characteristic zero. A negative derivation decreases weight by a fixed positive integer. In a finite-dimensional such algebra the positive ideal is nilpotent. A derivation cannot take a nilpotent element \(z\) to a nonzero scalar: differentiating the least vanishing power \(z^N=0\) would give \(N z^{N-1}D(z)=0\), contradicting minimality.

## An exact two-variable theorem

Give \(x,y\) respective weights \(a>b\), put \(T=\lfloor(a-1)/b\rfloor\), and prescribe a multiset of \(m\) weights for a minimal homogeneous generating set of an Artinian ideal in \(k[x,y]\). There is no restriction on the minimum relation weight. A quotient with a nonzero negative derivation exists **if and only if** \(m\ge3\), all its prescribed degrees are distinct, and their decreasing arrangement \(d_0>\cdots>d_r\), \(r=m-1\), satisfies the following arithmetic test. For \(0\le i<r\) set
\[
 g_i=d_i-d_{i+1},\qquad \alpha_i=\lceil g_i/a\rceil,\qquad
 \beta_i=(a\alpha_i-g_i)/b .
\]
Every \(\beta_i\) must be an integer between \(1\) and \(T\), and \(d_r=b\sum_{i<r}\beta_i\).

When the test succeeds there is exactly one such ideal having a negative derivation in the specified coordinates. Its minimal generators and its entire negative derivation space are
\[
 x^{\,\sum_{j=i}^{r-1}\alpha_j}y^{\,\sum_{j=0}^{i-1}\beta_j}
 \quad(0\le i\le r),\qquad
 \operatorname{Der}_{<0}(A)
 =\bigoplus_{\max_i\beta_i\le t\le\min(T,\sum_i\beta_i-1)}
 k\,y^t\partial_x .
\]
Here the notation on the right means the induced derivation of the quotient. The Lie algebra in the display is abelian.

**Why the ideal is monomial.** A homogeneous negative derivation vanishes on \(y\). Its value on \(x\), if nonzero, is a scalar multiple of \(y^t\) for \(1\le t\le T\), since a positive-weight polynomial of weight less than \(a\) can only involve \(y\). Rescale to lift it to \(D=y^t\partial_x\) on the polynomial ring. Its defining ideal \(I\) satisfies \(D(I)\subset I\).

Take a nonzero homogeneous \(f\in I\) with largest \(x\)-exponent \(u\), leading monomial \(x^u y^v\). Every possible lower monomial has the form \(x^{u-h}y^{v+ha/b}\) for \(1\le h\le u\) with \(ha/b\) integral. For every such \(h\), the element
\[
 y^{ha/b-ht}D^h f\in I
\]
has precisely this leading monomial up to nonzero scalar. Indeed \(bt<a\), and the falling factorial of \(u\) of length \(h\) is nonzero. The displayed elements have strictly smaller \(x\)-exponents than \(u\) and the same weighted degree as \(f\). In order of increasing \(h\), subtract multiples to eliminate every lower monomial while preserving the leading term. Thus \(x^u y^v\in I\). Repeating on the homogeneous tail shows every monomial of \(f\) belongs to \(I\). This proves monomiality of the original ideal.

**Why the gaps determine the ideal.** The minimal monomial generators of an Artinian monomial ideal in two variables form a staircase \(x^{u_i}y^{v_i}\), with \(u_0>\cdots>u_r=0\) and \(0=v_0<\cdots<v_r\). For \(i<r\), the derivative of this generator is a nonzero multiple of \(x^{u_i-1}y^{v_i+t}\). Among generators with \(x\)-exponent at most \(u_i-1\), the least \(y\)-exponent is \(v_{i+1}\). Stability is therefore equivalent to \(v_{i+1}-v_i\le t\) for all \(i\). The derivation descends nontrivially exactly when \(t<v_r\). For two minimal generators these requirements contradict each other. An Artinian ideal of positive colength in two variables cannot have fewer than two minimal generators, since it contains a power of each variable.

Let \(\alpha_i=u_i-u_{i+1}\) and \(\beta_i=v_{i+1}-v_i\). The difference of the corresponding relation degrees is \(a\alpha_i-b\beta_i>0\); moreover \(0<b\beta_i<a\). Thus the degrees strictly decrease along the staircase, and division recovers \(\alpha_i,\beta_i\) by the displayed formulas. The last relation is the pure power \(y^{\sum\beta_i}\). Conversely, the arithmetic test constructs the displayed staircase whose tail degree is \(d_r\) and whose consecutive degree differences are the prescribed gaps. If \(r\ge2\), its total vertical increment exceeds its largest single increment. Consequently \(t=\max_i\beta_i\) yields a nonzero derivation. Derivations for distinct \(t\) have distinct weights and commute, proving the dimension formula and uniqueness.

**Fixed-weight sharpness.** A negative derivation forces
\[
 d_{\min}\le(m-1)b\left\lfloor\frac{a-1}{b}\right\rfloor .
\]
For \(m\ge3\), equality occurs exactly when every increment \(\beta_i=T\). Every choice of positive \(\alpha_i\) then gives an equality ideal; \((x,y^T)^{m-1}\) is one example. For weights \((8,3)\) and three relations the sharp minimum is \(12\), attained by \((x^2,xy^2,y^4)\) and its weight \(-2\) derivation \(y^2\partial_x\). For weights \((8,3)\) and the smaller profile \((16,11,6)\), the two increments are both 1. The ideal is \((x^2,xy,y^2)\), and only \(y\partial_x\) survives. If the two variable weights coincide, all homogeneous negative derivations vanish because no positive image of smaller weight exists.

## An exact multiplicity test for level algebras

A finite-dimensional connected algebra \(A\) is *level for its weight grading* if its socle \(\operatorname{ann}_A(A_{>0})\) is concentrated in its top nonzero weight \(N\). Every connected graded Artinian Gorenstein algebra is level. The following statement prescribes a minimal set of algebra generators and allows arbitrary homogeneous relations.

**Theorem.** Fix two positive weights \(a>b\) with multiplicities \(r,\ell\ge1\) among the indecomposables \(A_{>0}/(A_{>0})^2\). Every finite-dimensional level algebra of this type has zero negative derivations exactly when \(\min(r,\ell)=1\). If \(r,\ell\ge2\), there are Gorenstein examples of this type with a derivation of weight \(b-a\).

**One moving generator.** Suppose \(A=B[x]\), where \(B\) is a graded subalgebra fixed by a homogeneous negative derivation \(D\), and \(p=D(x)\) belongs to \(B\). For \(b'\in B\) and \(j\ge0\),
\[
 p b'x^j=D(b'x^{j+1})/(j+1).
\]
It follows that \(pA\subset\operatorname{im} D\). Every nonzero homogeneous ideal of an Artinian level algebra has a nonzero component in weight \(N\): choose its highest nonzero homogeneous piece, which the positive ideal annihilates. But \((\operatorname{im}D)_N=0\), so \(p=0\). The analogous one-moving-generator observation is familiar in the positively elliptic case as the \(k-1\) lemma. The argument here uses only the location of the socle. [Kennard and Wu, Lemma 1.5](https://arxiv.org/pdf/2104.04086#page=3)

Every negative derivation fixes all the weight-\(b\) generators. If \(r=1\), the image of the sole weight-\(a\) generator belongs to the fixed algebra generated in weight \(b\), and the preceding argument applies. If \(\ell=1\), call the light generator \(y\). All weight-\(a\) generator images are scalar multiples of the same \(y^t\) for a fixed shift, or all vanish. A change of basis among the heavy generators fixes all but at most one. The image of that last generator belongs to \(k[y]\), and again the argument applies.

**Gorenstein realization.** Take vector spaces \(X,Y\) each of dimension two in weights \(a,b\) and a generator \(z\) of a one-dimensional vector space of weight \(a+b\). On the vector space \(k\oplus X\oplus Y\oplus kz\), use 1 as identity. With bases \(x_1,x_2\) and \(y_1,y_2\), give the radical the following nonzero products and their commutative reversals:
\[
 x_1y_2=z,\qquad x_2y_1=-z .
\]
All triple products in the radical vanish, so multiplication is associative. The cross pairing is perfect, hence the socle is exactly \(kz\). The map \(D(x_i)=y_i\), \(D(y_i)=D(z)=0\), is a derivation: on \(x_1x_2\) the two Leibniz terms cancel, on \(x_i^2\) they vanish, and the other products give zero on both sides. Tensor with a copy of \(k[u]/(u^2)\) in the desired weight for each additional generator, extending \(D\) by zero. The operation adds one indecomposable, preserves the nonzero derivation by specialization at \(u=0\), and replaces the socle by \(\operatorname{soc}(A)u\). Indeed multiplication by \(u\) forces the constant part of a socle element to vanish, after which annihilation by \(A_{>0}\) is exactly the previous socle condition. This proves the claimed sharpness. The example allows general Gorenstein ideals; its construction uses more relations than a complete intersection.

**More negative directions.** For any \(r=\ell=h\), use the same three-step algebra with \(X\) of dimension \(h\), \(Y=X^*\), and product \(x y=y(x)z\). Every negative derivation is determined by \(L:X\to X^*\). Indeed it kills \(Y\), its only possible nonzero images of \(X\) have weight \(b\), and then it kills \(z\) by the relation \(z=xy\) for some \(y(x)=1\). The Leibniz rule on \(xx'=0\) says \(L(x)(x')+L(x')(x)=0\). Conversely every alternating form on \(X\) gives a derivation. Thus the full negative Lie algebra is abelian of dimension \(\binom h2\), all in weight \(b-a\).

**A shiftwise dimension bound.** Fix a two-weight level algebra with \(r\) heavy generators. For a fixed shift \(s>0\) let \(V=A_{a-s}\) have dimension \(v\), using zero for negative weights. A derivation injects into \(\operatorname{Hom}(k^r,V)\) by recording its images on the heavy generators. A nonzero rank-one image would allow a change of heavy basis fixing all but one. Because \(a-s<a\), the remaining image belongs to the algebra of the fixed light generators. The one-moving-generator argument rules this out. For \(v\ge1\) it follows that
\[
 \dim_k\operatorname{Der}_{-s}(A)\le(r-1)(v-1).
\]
Indeed one may extend scalars to an algebraic closure: levelness and the derivation space commute with extension, being determined by linear kernel equations between finite-dimensional spaces. The rank-one projective matrices form the Segre variety of dimension \(r+v-2\) in \(\mathbb P^{rv-1}\). A projective linear subspace disjoint from it has dimension strictly less than \(rv-1-(r+v-2)\), by the projective dimension theorem. Passing back to vector dimensions gives the inequality. If \(v=0\) the derivation space is zero.


## The dimension of the leading-coefficient image

Let \(P=k[x_1,\ldots,x_n]\) have weights \(w_j\le W\) and let \(I=(f_1,\ldots,f_m)\) be homogeneous of finite positive colength with relation weights \(d_i>0\). Fix a nonzero induced derivation of weight \(-s<0\). Choose a lift \(D=\sum p_j\partial_{x_j}\) preserving \(I\), taking \(p_j=0\) for zero coordinate images, and choosing homogeneous representatives of positive weight for nonzero images. This is possible by the nilpotent-to-scalar observation above. Form the polynomial substitution \(\Phi=\exp(tD)\). The series is finite on each polynomial since \(D\) lowers positive weights, and the iterated Leibniz rule makes \(\Phi\) multiplicative. Put \(b_j=\deg_t\Phi(x_j)\) and \(\lambda=\max_j b_j/w_j>0\). The highest nonzero iterate \(D^{b_j}x_j\) still lies in the positive ideal because \(D\) preserves that ideal. In particular \(s\lambda<1\).

Define a tuple of polynomials
\[
 c_j=
 \begin{cases}
 D^{b_j}x_j/b_j! & b_j/w_j=\lambda,\\
 0 & b_j/w_j<\lambda .
 \end{cases}
\]
Over an algebraic closure of \(k\), let \(Z\) be the Zariski closure of the image of \(c=(c_1,\ldots,c_n)\) on affine \(n\)-space, and write \(\kappa=\dim Z\). Its coordinate ring is the subalgebra generated by the \(c_j\). Each nonzero \(c_j\) is homogeneous of positive weight \((1-s\lambda)w_j\), so \(0\in Z\), and some \(c_j\) is nonconstant, so \(\kappa\ge1\). The image closure is irreducible. Extending scalars preserves finite colength and preserves nonzero polynomials and homogeneous coordinate images.

**Orbit bound.** Every such derivation satisfies
\[
 d_{\min}\ \le\ (m-\kappa)(1/\lambda-s).
\]
At least \(\kappa\) specified relation indices attain the maximal possible orbit degree, counting indices even if relation weights repeat.

**Proof.** For every nonzero homogeneous \(g\in P_d\), monomial substitution bounds \(\deg_t\Phi(g)\le\lambda d\). Equality holds precisely when \(g(c)\ne0\): to reach degree \(\lambda d\) all variables in a contributing monomial must maximize \(b_j/w_j\), and their highest coefficients give \(g(c)\). If \(\lambda d\) is not integral, no monomial can attain it and \(g(c)=0\). In particular \(g(c)\ne0\) means exactly that \(g\) restricts nontrivially to \(Z\).

Write \(a_i=\deg_t\Phi(f_i)\) and \(e_i=d_i-a_i/\lambda\). The indices of zero defect \(e_i=0\) thus give all the nonzero restrictions \(f_i|_Z\). Their common zero locus in \(Z\) is the origin, since their ideal has the same zero locus on \(Z\) as \(I\), and the common zero locus of \(I\) in the entire affine space is the origin. In an irreducible affine variety of dimension \(\kappa\) over an algebraically closed field a closed point has codimension \(\kappa\); the height theorem therefore gives at least \(\kappa\) zero-defect indices.

Choose a zero-defect relation of *smallest weight*. Whenever \(a_i>0\), expand \(Df_i=\sum h_{ij}f_j\) with homogeneous coefficients of weights \(d_i-s-d_j\). Because \(\partial_t\Phi(f_i)=\Phi(Df_i)\) has degree \(a_i-1\) in characteristic zero, some summand satisfies
\[
 a_i-1\le \lambda(d_i-s-d_j)+a_j,\qquad
 e_j\le e_i+1/\lambda-s .
\]
Every chosen step strictly reduces relation weight. No second zero-defect relation can occur after the chosen start by its minimal weight among zero-defect relations. At most \(m-\kappa\) steps are available. At the endpoint \(a_j=0\), so \(e_j=d_j\ge d_{\min}\), proving the assertion.

## Level vanishing in the entire band

**Theorem.** Suppose \(W\ge2,\ m\ge2\) and
\[
 d_{\min}>\max\big\{(m-2)(W-1),(m-1)(W-2)\big\}.
\]
Every Artinian quotient with these data has its entire negative derivation Lie algebra abelian and concentrated in weight \(-1\). Each nonzero member fixes all variables of weights below \(W\) and, after a linear change among the weight-\(W\) variables, fixes all but one of those as well. If the quotient is level, **every negative derivation vanishes**.

**Proof.** For a maximizing coordinate we have \(1/\lambda=w_j/b_j\) with integral \(b_j\ge1\). Either \(1/\lambda=W\), or \(1/\lambda\le W-1\): for \(w_j<W\) this follows immediately, while for \(b_j\ge2\) it follows from \(W/2\le W-1\). The orbit bound forces \(1/\lambda=W\) and \(s=1\), since otherwise \(1/\lambda-s\le W-2\) and \(\kappa\ge1\). It also forces \(\kappa=1\), since \(\kappa\ge2\) would give \(d_{\min}\le(m-2)(W-1)\).

All variables of weight less than \(W\) have \(b_j=0\), and every moving variable of weight \(W\) has \(b_j=1\). Thus \(D\) fixes the subalgebra of lower variables. Its values on the top variables \(X_1,\ldots,X_r\) are forms \(p_1,\ldots,p_r\) in the lower variables of the common weight \(W-1\). These forms, with zero coordinates on the lower variables, are exactly \(c\). Consequently \(Z\) is an ordinary affine cone in the vector space of the top variables: weighted rescaling of the lower input by \(\tau\) multiplies all the outputs by \(\tau^{W-1}\), and the algebraic closure contains all roots. A one-dimensional irreducible ordinary cone is a line. Indeed it contains a nonzero point and therefore its full line through that point and the origin; this closed irreducible subset already has the dimension of the cone. All \(p_i\) are consequently proportional over the algebraic closure, hence also linearly span a space of dimension one over \(k\), by extension of scalars for a finite coefficient matrix. A linear change over \(k\) fixes all but one top generator. Any two negative derivations commute, since they vanish on lower variables and their values on every top generator belong to the lower algebra. Levelness now gives vanishing by the one-moving-generator argument.

In particular this rules out negative derivations in all level quotients on *every* one of the previously possible degree profiles at the sharp general bound and at deficits \(0\le h<\min(m-1,W-1)\) below it. For \(W=5\), \(m=4\), every level quotient with \(d_{\min}\ge10\) is rigid. The nonlevel examples at degree 11 and degree 12 remain valid. In cohomological half-degrees the same improved bound applies to every rational positively elliptic fibre, whose cohomology is an Artinian complete intersection and hence Gorenstein. Meier's criterion then gives rational Serre collapse for fibrations over simply connected bases. [Meier, Theorem A](https://doi.org/10.1007/BF01450686)

**A two-weight strengthening away from the band.** For a level algebra with any positive numbers of variables at precisely two weights \(a>b\), a negative derivation of weight \(-s\) always fixes the light variables. Its images on the heavy variables are homogeneous forms of weight \(a-s\) in the light variables and have orbit length one whenever nonzero. Thus \(\lambda=1/a\). As in the preceding argument the resulting image closure is an ordinary cone, and dimension one forces a one-moving-generator presentation, impossible by levelness. Therefore
\[
 d_{\min}\le (m-2)(a-s)
\]
is necessary for any nonzero component; the strict reverse inequality is a sufficient vanishing test. Such a shift also requires \(a-s\) to be a positive multiple of \(b\). In particular \(d_{\min}>(m-2)b\lfloor(a-1)/b\rfloor\) gives universal vanishing for this fixed pair of weights.


## Simultaneous normal form and consecutive degrees

**Simultaneous normal form.** Under the strict band inequality in the preceding theorem, one linear change of the weight-\(W\) variables over \(k\) makes *every* negative derivation fix the same set of generators except possibly one top variable \(x\).

**Proof.** If the negative derivation space is zero, the assertion that every generator is fixed is immediate. Otherwise choose a basis \(D_1,\ldots,D_h\). The preceding proof shows that all have weight \(-1\) and fix the lower generators. Give the weight-\(W\) variables names \(X_1,\ldots,X_r\), and denote the lower variables collectively by \(Y\). Lift each \(D_jX_i\) to a homogeneous polynomial \(p_{ji}(Y)\) of weight \(W-1\), and lift \(D_j\) by zero on \(Y\). Each lift preserves \(I\), since its reduction on \(P/I\) is the given derivation.

Introduce independent parameters \(T_1,\ldots,T_h\) and let \(K=k(T_1,\ldots,T_h)\). Over \(K\) form \(D=\sum_j T_jD_j\). Its top coordinate images are
\[
 P_i(T,Y)=\sum_j T_jp_{ji}(Y).
\]
This generic derivation is nonzero, has \(D^2X_i=0\), and fixes \(Y\). Its orbit substitution sends \(X_i\) to \(X_i+tP_i(T,Y)\). Hence a relation \(f\) has zero orbit defect over \(K\) precisely when \(f(P(T,Y),0)\) is a nonzero polynomial in \(T,Y\).

Over the algebraic closure of the **original** field \(k\), take the closure \(Z'\) of the image of \((T,Y)\mapsto P(T,Y)\) in top coordinate space. It is irreducible and is an ordinary cone by weighted scaling of \(Y\). A polynomial \(f(X,0)\) restricts nontrivially to \(Z'\) exactly when the substitution in the previous paragraph is nonzero. Artinianness implies that all the \(f_i(X,0)\) have the origin as their only common zero. Thus at least \(\dim Z'\) of the relations are zero-defect relations for the generic derivation over \(K\), by the height theorem over \(\bar k\). Apply the same smallest-weight zero-defect descent over \(K\). Every step increases the defect by at most \(W-1\), and there are at most \(m-\dim Z'\) steps. The strict inequality \(d_{\min}>(m-2)(W-1)\) forces \(\dim Z'=1\). This nonzero irreducible ordinary cone is a line.

All coefficient vectors of the vector polynomial \(P\) therefore belong to one line over \(\bar k\): any linear form killing the line kills \(P\) identically. The coefficient vectors have entries in \(k\), so one nonzero coefficient vector spans all of them already over \(k\). Write it as \(\gamma\in k^r\). Every coefficient of every \(D_j(X_1,\ldots,X_r)\) belongs to \(k\gamma\), by comparison of the terms linear in each \(T_j\). Thus every linear combination of top generators whose coefficient functional annihilates \(\gamma\) is fixed by every \(D_j\). Choosing one complementary coordinate proves the assertion.

**The consecutive boundary profile.** Suppose \(W\ge2\), \(m\ge3\), and the relation weights are exactly
\[
 d_i=W(m-1)-i,\qquad 0\le i\le m-1 .
\]
For any nonrigid Artinian realization the number of polynomial variables in the presentation is at most two. Therefore every realization on three or more variables is rigid, with no level hypothesis. Two variables attain the threshold via \((x,y^{W-1})^{m-1}\), with weights \(W,1\) and \(D=y^{W-1}\partial_x\).

**Proof.** Here \(d_{\min}=(m-1)(W-1)\). Choose a nonzero negative derivation and the one-coordinate lift \(D=p(Y)\partial_x\) provided by the preceding construction; in particular \(Dg\in(p)\) for every \(g\in P\). In the defect descent, each step increases the defect by at most \(W-1\). The initial defect is zero and the terminal defect is at least \(d_{\min}\). Consequently there must be all \(m-1\) steps, in order from \(f_0\) through \(f_{m-1}\). In the homogeneous expansion of \(Df_i\), the chosen term for the step to \(f_{i+1}\) has nonzero scalar coefficient, since \(d_i-1=d_{i+1}\). All other coefficients multiply relations \(f_j\) with \(j>i+1\), since relation weights are distinct. At \(i=m-2\) it follows that \(f_{m-1}\in(p)\). Descending induction on \(i\) in these expansions then gives \(f_1,\ldots,f_{m-1}\in(p)\). Hence \(I\subset(p,f_0)\). Both \(p\) and \(f_0\) have positive weight, so \((p,f_0)\) is proper. Since \(I\) has finite colength, its overideal \((p,f_0)\) also has finite colength and has height \(n\) in \(k[x_1,\ldots,x_n]\). The two-generator height bound gives \(n\le2\). In the stated example, the generator weights drop by one at each step and \(D(x)=y^{W-1}\) survives because \(m-1\ge2\).
