# A canonically polarized envelope with one exceptional Albanese fibre

Let \(Z\subset\mathbb P^m_{\mathbb Q}\) be nonempty, reduced and geometrically connected of positive dimension, with a rational point. For each integer \(r\), let \(Z_r\) be the locally closed stratum of \(Z_{\overline{\mathbb Q}}\) where the spatial Jacobian of the ideal of \(Z\) has rank \(r\). Its embedding dimension there is \(m-r\). Put
\[
D(Z)=\max\left(2,\ \dim Z+1,\
  \max_{Z_r\ne\varnothing}\{m-r+\dim Z_r\}\right).
\]

**Theorem.** For every \(D\ge D(Z)\) there is a smooth projective geometrically integral canonically polarized \(D\)-fold \(Y/\mathbb Q\) with a closed embedding of \(Z\). There is a normal projective geometrically integral \(D\)-fold \(S\), with one singular point \(s\) and one rational point, and a projective resolution \(h:Y\to S\) which is an isomorphism away from \(s\) and has \(h^{-1}(s)=Z\) scheme-theoretically. The variety \(S\) has no geometric rational curves. Every nonconstant rational curve in \(Y\), over every extension field, lies in \(Z\).

The variety \(Y\) has maximal Albanese dimension and precisely one positive-dimensional geometric Albanese fibre, which is \(Z\) with its given reduced scheme. For a fixed positive-genus singleton curve \(C/\mathbb Q\) and an integer \(N\),
\[
\operatorname{Alb}(Y)\cong \operatorname{Jac}(C)^N,\qquad
 \pi_1(Y(\mathbb C))\cong\prod_{i=1}^N\pi_1(C(\mathbb C)).
\]
Every rational point of \(Y\) belongs to \(Z\). For every \(K/\mathbb Q\), the restriction of \(R\)-equivalence from \(Y(K)\) to \(Z(K)\) equals \(R\)-equivalence on \(Z(K)\). The geometric points of positive-degree genus-zero stable-map spaces also have source image in \(Z\).

The uniform bound \(\max(2,m+\dim Z)\) suffices. Any embedding into a smooth variety requires dimension at least \(\max_r(m-r)\). The sharper displayed bound is sufficient.

## Constructing the isolated fibre

Choose \(C/\mathbb Q\) of positive genus with \(C(\mathbb Q)=\{p\}\) using Poonen's construction, which starts from a curve of genus at least two. Fix \(a>m+1\) such that the degree-\(a\) forms in the ideal sheaf generate it. Choose a generating list and append zero forms until the number \(c\) of equations exceeds \(m+D\). Put \(N=c-m+D\), \(B=C^N\), \(b_0=p^N\), \(V=\mathbb P^m\times B\), and \(F=\mathbb P^m\times\{b_0\}\). With \(H\) very ample on \(B\), take \(b\) large and use \(L=\mathcal O(a)\boxtimes H^b\). Prescribe the restrictions on \(F\) of the \(c\) sections of \(L\) to be the chosen equations. [Poonen, Theorem 1.1 and its construction](https://arxiv.org/pdf/0902.3965#page=2)

Base jet interpolation with \(H^b\) independently prescribes the normal first derivatives along \(F\), with arbitrary spatial coefficients in \(H^0(\mathbb P^m,\mathcal O(a))\). On \(Z_r\), the spatial Jacobian has rank \(r\). The remaining condition for smoothness is surjectivity of a \((c-r)\)-by-\(N\) matrix given by the normal derivatives in the quotient by the spatial image. At each geometric point these entries range over the full matrix space by evaluation of degree-\(a\) forms. The rank-failure codimension is
\[
N-(c-r)+1=D-(m-r)+1>\dim Z_r.
\]
For each stratum the bad incidence has smaller dimension than the parameter space. Choose rational normal jets outside the closures of those incidences. They make the zero locus smooth at every geometric point over \(b_0\).

Away from \(F\), variations of each equation in \(H^0(V,L I_F^2)\) supply arbitrary first jets. Take the square of a section of \(H\) that vanishes at \(b_0\) and is nonzero at the point's base coordinate. Multiplying by sections of \(\mathcal O(a)\boxtimes H^{b-2}\) supplies the jets because that remaining bundle separates first jets. The same variations separate values at two distinct spatial points over a common base point outside \(b_0\), by independent evaluations of \(\mathcal O(a)\) at the two points.

At a fixed point off \(F\), failure of smoothness imposes \(c\) zero values and a rank failure of codimension \(m+N-c+1\) on the derivative matrix. The combined codimension exceeds the dimension of the point parameter. Two different spatial points over the same base point outside \(b_0\) require \(2c\) vanishing values, against a point-pair parameter space of dimension \(N+2m<2c\). Requiring a given spatial tangent direction at a point of the zero locus to survive imposes \(2c\) conditions, against a point-and-direction space of dimension \(N+2m-1\). The closures of all three bad incidence images are proper. The resulting open parameter space has a rational point. The incidences and admissible section tuples are checkable by polynomial elimination.

Thus \(Y\) is a smooth complete intersection of dimension \(D\) with scheme-theoretic fibre \(Z\) above \(b_0\). Kodaira vanishing and Serre duality give \(H^q(V_{\overline{\mathbb Q}},L^{-j})=0\) for \(q<\dim V\) and \(j>0\). In the Koszul resolution the inverse powers only contribute in total degrees at least \(\dim V-c=D>0\). It follows that \(H^0(Y_{\overline{\mathbb Q}},\mathcal O)=\overline{\mathbb Q}\), so smoothness and geometric connectedness give geometric integrality. Adjunction gives ample \(K_Y\), since \(ca-m-1>0\) on the spatial factor and \(K_B\otimes H^{bc}\) is ample on the product of positive-genus curves. Restricting \(\mathcal O(1)\boxtimes H\) to \(Y\) preserves the given spatial embedding and the degrees of all lines in \(Z\).

## Normality and the exact contraction

The projection \(\pi:Y\to B\) off \(b_0\) is proper, universally injective and unramified. The pair incidence excluded two distinct geometric points in a fibre. The tangent incidence excluded every nonzero fibre tangent at a geometric point. Universal injectivity and the unramified condition follow from these geometric tests. Proper, unramified and universally injective morphisms are closed immersions. [Stacks Project, Tag 04XV](https://stacks.math.columbia.edu/tag/04XV)

Factor the proper map as \(Y\xrightarrow h S\xrightarrow i B\) by Stein factorization. The finite morphism \(i\) factors through the integral scheme-theoretic image of \(\pi\). On an affine open in \(B\) meeting the image, the corresponding ring of \(S\) is the ring of regular functions on an open of the normal integral \(Y\). That ring is integrally closed in its fraction field. Any rational function integral over it belongs to every local ring of the open, by normality, and is therefore regular throughout. Since \(\pi\) is a closed immersion off \(b_0\) and \(\dim Y>\dim Z\), \(S\) is the finite birational normalization of the image. The same reasoning over an algebraic closure gives geometric normality and integrality. The map \(h\) is an isomorphism off the special fibre.

The connectedness of the geometric \(\pi\)-fibre at \(b_0\) implies that \(i^{-1}(b_0)\) has exactly one geometric point, since the map \(h\) is surjective with geometrically connected fibres, and \(i\) is finite. That point \(s\) is rational in characteristic zero. The extra ideal on \(Z\) imposed by taking the \(h\)-fibre over \(s\) is nilpotent, since the Artinian \(i\)-fibre over \(b_0\) has support \(\{s\}\). The ideal vanishes by reducedness, proving \(h^{-1}(s)=Z\) as schemes. [Stacks Project, Tag 03H2](https://stacks.math.columbia.edu/tag/03H2)

The variety \(S\) is projective because it is finite over \(B\), and \(S(\mathbb Q)=\{s\}\) because \(B(\mathbb Q)=\{b_0\}\). It is smooth away from \(s\) by comparison with \(Y\). If smooth at \(s\), the determinant of \(dh\) would give a nonzero effective exceptional divisor \(K_Y-h^*K_S\). The Jacobian determinant vanishes on the positive-dimensional fibre and is generically a unit, so its vanishing has a divisor on the regular source. Since \(K_Y\) is ample, the exceptional divisor would be \(h\)-nef. The negativity lemma excludes a nonzero effective exceptional nef divisor. Thus \(s\) is singular. [Kollár and Mori, negativity lemma](https://doi.org/10.1017/CBO9780511662560)

Every geometric rational curve maps constantly to \(B\) by positive genus of its factors. It maps constantly to \(S\) because \(i\) is finite. For maps to \(Y\), nonconstancy forces the image to lie over \(b_0\), since elsewhere the fibres have at most one geometric point. The map then factors through the fibre \(Z\). A positive-degree genus-zero stable map has its nonconstant components in \(Z\), and its constant components there too by connectedness and agreement at the nodes. This last argument applies to geometric moduli points and makes no assertion about infinitesimal families.

## The Albanese map and fundamental group

The defining sections span a linear system on \(V\) with base scheme \(Y\), and their differentials are independent along \(Y\). Choose a general ordered basis of the span. The successive zero loci of its initial segments are smooth along \(Y\) by the independence of the differentials. Away from \(Y\) the span is base-point-free. Successive Bertini applications make the initial segments define smooth ample sections off \(Y\) as well. The final dimension \(D\ge2\) gives connected sections by ample connectedness, or by the same Koszul and Kodaira argument for each initial segment. Each inclusion of a smooth ample section of dimension at least two induces an isomorphism on complex fundamental groups and on integral \(H^1\) by Lefschetz. Iterating gives
\[
\pi_1(Y(\mathbb C))\cong\pi_1(V(\mathbb C))
    \cong \prod_{i=1}^N\pi_1(C(\mathbb C)),\qquad
H^1(V(\mathbb C);\mathbb Z)\cong H^1(Y(\mathbb C);\mathbb Z).
\]
[Lefschetz theorem for ample sections](https://people.math.harvard.edu/~mpopa/571/chapter1.pdf)

The \(H^1\) isomorphism preserves Hodge structures by functoriality. It makes pullback on \(\operatorname{Pic}^0\) an isomorphism over \(\mathbb C\), and hence over \(\mathbb Q\). Duality identifies \(\operatorname{Alb}(Y)\) over \(\mathbb Q\) with \(\operatorname{Alb}(V)=\operatorname{Jac}(C)^N\). Choose a base point in \(Z(\mathbb Q)\). Under this identification the Albanese map is \(\pi\) followed by the product of Abel–Jacobi embeddings based at \(p\). These are closed immersions for curves of positive genus. The unique positive-dimensional Albanese fibre is therefore scheme-theoretically \(Z\), and the Albanese image has dimension \(D\). Its Stein factor is the normal contraction just constructed.

For the universal arithmetic graph, the reduced union of the two relative cones is geometrically connected: every geometric cone point lies on a ruling to its apex and the two cones share a nonempty equator. Its apex supplies a rational base point. All its prescribed equivalence classes and local ruling chains therefore occur in one fibre of the Albanese map of a canonically polarized variety of maximal Albanese dimension. Universality over \(\mathbb Q\) retains the arithmetic hypothesis that supplies the polynomially existential graph. The envelope and contraction apply to every reduced geometrically connected projective input of the stated kind.

## Abelian fundamental group and arithmetic covers

One may take \(C\) to be the singleton elliptic curve
\[
y^2+y=x^3+x^2-12x-21 .
\]
With this choice \(\operatorname{Alb}(Y)=B=C^N\), the only rational point of the Albanese variety is its identity, and \(\pi_1(Y(\mathbb C))=\mathbb Z^{2N}\). This is the curve 67.a1 in the LMFDB. Here is a direct check of its singleton property using the analytic-rank-zero theorem. Its integral equation has discriminant \(-67\) and \(c_6=14408\), so it has conductor 67 and split multiplicative reduction there: \(-c_6\equiv-3\equiv8^2\bmod67\). The global root number is \(+1\). The counts in characteristics 2 and 17 are \(1\) and \(15\), respectively. In characteristic two there are no affine points, and in characteristic 17 precisely \(x=0,1,3,6,8,13,16\) have solutions, two for each \(x\). The prime-to-residue-characteristic injections at these good primes show that the rational torsion is trivial.

Let \(\rho=\exp(-2\pi/\sqrt{67})<1/2\). By modularity and the positive sign in the weight-two functional equation, splitting the Mellin integral at \(1/\sqrt{67}\) gives
\[
L(C,1)=2\sum_{n\ge1}(a_n/n)\rho^n .
\]
The first two terms of the inner sum are \(\rho+\rho^2\), since \(a_1=1\) and \(a_2=2\) by the point count. The Hasse bound and multiplicativity give \(|a_n|/n\le\tau(n)/\sqrt n\le2\), where the final bound pairs divisors. The absolute tail after the second term is at most \(2\rho^3/(1-\rho)<2\rho^2<\rho+\rho^2\). Hence the central value is positive. The analytic-rank-zero theorem for modular elliptic curves gives Mordell–Weil rank zero, proving \(C(\mathbb Q)=\{O\}\). [LMFDB entry and invariants](https://www.lmfdb.org/EllipticCurve/Q/67/a/1) · [Gross–Zagier–Kolyvagin analytic rank implication](https://annals.math.princeton.edu/wp-content/uploads/annals-v191-n2-p01-s.pdf#page=2)

For either choice of singleton curve, \(\pi\) induces an isomorphism on geometric étale fundamental groups by the complex comparison theorem and the topological isomorphism above. For the arithmetic étale fundamental groups, compare the exact sequences over \(\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)\) using the chosen rational point of \(Z\) and its image \(b_0\). The map on geometric kernels is an isomorphism and the map on the common Galois quotient is the identity, so the map on the arithmetic fundamental groups is an isomorphism. The resulting pullback equivalence of finite étale covers of \(B\) and \(Y\) includes disconnected covers. In particular every finite étale cover of \(Y\) restricts over \(Z\) to the product of \(Z\) with a finite étale scheme over the ground field, obtained by taking the corresponding cover's fibre over \(b_0\). [Stacks Project, exact sequence of fundamental groups](https://stacks.math.columbia.edu/tag/0BTX)

## Topology of the contraction and numerical curve classes

Over \(\mathbb C\), the underlying topological space of \(S\) is the quotient of \(Y\) collapsing \(Z\) to one point. This follows from the description of all fibres and the compact-to-Hausdorff quotient criterion. The projective pair is triangulable as a compact semialgebraic pair. Its closed inclusion is therefore a cofibration, and van Kampen gives
\[
\pi_1(S(\mathbb C))=\pi_1(Y(\mathbb C))/
   \langle\!\langle \operatorname{im}\pi_1(Z(\mathbb C))\rangle\!\rangle .
\]
The image of \(\pi_1(Z(\mathbb C))\) here is trivial: \(\pi_1(Y(\mathbb C))\to\pi_1(B(\mathbb C))\) is an isomorphism and \(Z\to B\) is constant. Thus \(S,Y,B\) have identical fundamental groups via the displayed maps. The same comparison and arithmetic exact sequence as for \(Y\) show that every finite étale cover of \(S\) comes from \(B\).

If \(D\ge3\), the iterated Lefschetz isomorphisms in degrees one and two respect the Hodge filtrations. The exponential sequences identify \(\operatorname{Pic}(Y_{\mathbb C})\) with \(\operatorname{Pic}(V_{\mathbb C})=\mathbb Z[\mathcal O(1)]\oplus\operatorname{Pic}(B_{\mathbb C})\), by the projective bundle formula for the last equality. Every contracted curve lies in \(Z\), so the second summand pairs with it by zero and the first by its positive spatial degree. The numerical classes of all contracted curves are therefore positive multiples of one class, and their relative numerical space has rank one.