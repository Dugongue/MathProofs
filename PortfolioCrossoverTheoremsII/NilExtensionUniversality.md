# Stable universality for marked extensions into one Nil three-manifold

**Theorem 1.** Let \(S\to\mathbb A^1_{\mathbb Z}\) be any affine family of finite presentation. There is a compact connected orientable hyperbolic three-manifold \(C\) with connected totally geodesic boundary of genus two and a family of boundary prescriptions into the fixed Euler-number-one Nil three-manifold's group functor. For every commutative ring \(R\) and every \(\tau\in R\), the relative extension functor is naturally
\[
\mathrm{SL}_2(R)\times S_\tau(R)\times R^{2+3b}.
\]
Here \(b\) is the number of alternating constraints in the chosen arithmetic circuit presentation, as specified below. The product holds as schemes over the whole parameter line, including over rings with torsion and nilpotents. Over \(\mathbb Z\) the only varying part of the boundary map winds one fixed central loop on one fixed annulus.

In particular, for a field \(k\) and \(k\)-rational points above \(x\in S_\tau(k)\), every completed local ring of the relative scheme is isomorphic to \(\widehat{\mathcal O}_{S_\tau,x}[[t_1,\ldots,t_{5+3b}]]\). Smoothness, geometric integrality and their stability in families are inherited whenever they hold for \(S\). For every finite field \(\mathbb F_q\), the exact relative extension count into the finite Heisenberg group is
\[
q^{3+3b}(q^2-1)\,|S_\tau(\mathbb F_q)|.
\]
For a single scheme without a parameter there is also a closed hyperbolic source with a single embedded marked loop realizing this same product into the same Nil target.

## 1. The arithmetic plane

Let \(H(R)=R^3\) with \((p,q,z)(p',q',z')=(p+p',q+q',z+z'+pq')\). Its integral group is the fundamental group of the stated Nil manifold. Expand the input into arithmetic circuit equations, with one wire for every input or intermediate scalar and a wire \(T\) for the parameter. The intermediate wires are unique because each satisfies a gate equation monic linear in its output. Let \(m\) be the number of wires, and \(W\) the free lattice with coordinate labels \(a,b_0,P_i,Q_i\) for \(1\le i\le m\). For cohomology rows \(u,v\) set
\[
D_{hk}=u_h v_k-u_k v_h .
\]
An alternating determinant expression \(\beta\) in these coordinates is equivalently an integral alternating form on \(W\), evaluated at \(u,v\).

Include the following three forms for every wire:
\[
D_{aP_i},\qquad D_{Q_i b_0},\qquad D_{P_i b_0}-D_{a Q_i}.
\tag{1}
\]
When the two anchor columns \(a,b_0\) are the standard basis vectors these force \(P_i=(s_i,0)\) and \(Q_i=(0,s_i)\). Addition is \(D_{P_i b_0}+D_{P_j b_0}-D_{P_k b_0}=0\). Multiplication is \(D_{P_iQ_j}-D_{P_k b_0}=0\). Constants use \(D_{P_i b_0}-cD_{a b_0}=0\), and a final wire required to be zero uses \(D_{P_i b_0}=0\). The list \(\beta_1,\ldots,\beta_b\) consists of (1) and these gate or output tests. We will prescribe \(D_{a b_0}=1\) and \(D_{P_T b_0}=\tau\). Every assignment of normalized \(W\)-coordinates satisfying the arithmetic tests and the parameter test is uniquely the list of wires for one point of \(S_\tau(R)\).

## 2. The hyperbolic realization and the auxiliary variables

Put \(V=W\oplus\bigoplus_{j=1}^b\mathbb Z r_j\) and use the alternating triple form
\[
\mu=\sum_{j=1}^b\beta_j\wedge r_j^*.
\]
Sullivan's realization theorem gives a closed oriented \(3\)-manifold \(P\) with torsion-free \(H_1\), with \(H^1\) identified with \(V\) and with this triple cup form. Choose based loops \(g_h\) in \(P\) with homology classes dual to the coordinate labels. Embed a based two-loop bouquet representing \([g_a,g_{b_0}]\) and \([g_{P_T},g_{b_0}]\), using general position for a graph in dimension three. Take a handlebody neighborhood and its complementary exterior. Prescribe the boundary map through the handlebody retraction with these two generators sent to central elements \(1,\tau\) of \(H(R)\). A central element here means \((0,0,z)\) with the indicated coordinate \(z\). Since the boundary surjects on the handlebody fundamental group, the fundamental group pushout shows that based extensions from the exterior are exactly the based homomorphisms from \(\pi_1P\) sending the two words to the specified values. Asphericity identifies these with the corresponding strict relative homotopy classes. More explicitly, for a connected marked subspace and fixed basepoint, based mapping components to a classifying space are weakly contractible. Taking the restriction fibre gives the stated identification with homomorphisms satisfying the marked restriction.

Apply the relative hyperbolic perfect-kernel replacement to the exterior. This keeps the boundary and the marking fixed, makes the genus-two boundary totally geodesic, and replaces the fundamental group by one surjecting onto the old group with perfect kernel. Every homomorphism to the two-step nilpotent \(H(R)\) kills the kernel. This step therefore preserves the entire relative functor. The marking on the second bouquet generator can be realized by a winding map along its handle annulus, with all other prescribed values fixed. [Sullivan, realization of triple cup products](https://www.math.stonybrook.edu/~dennis/publications/PDF/DS-pub-0019.pdf) · [Relative hyperbolic replacement and genus-two construction](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/OverallProofCrossovers/Topology.md)

The two horizontal coordinates of a homomorphism to \(H(R)\) are additive characters \(u,v\). Their lift obstruction is \(u\smile v\) in group cohomology with coefficients in the additive group of \(R\), because \(pq'\) is the extension cocycle. The map from group cohomology \(H^2(\pi_1P;R)\) to \(H^2(P;R)\) is injective by constructing a classifying space from \(P\) by adding cells of dimension at least three. Since \(H_1(P;\mathbb Z)\) is free, the pairing of cup products in degree two against degree-one classes identifies this obstruction with \(\mu(u,v,-)=0\) over every commutative \(R\), by integral duality and base change. Commutators in \(H(R)\) are central and their central coordinate is precisely the horizontal determinant. Hence the marked conditions are the anchor and parameter determinants stated in Section 1.

Extract the anchor matrix \(F\in\mathrm{SL}_2(R)\) and normalize every horizontal column by \(F^{-1}\), an operation polynomial on \(\mathrm{SL}_2\). The normalization preserves determinants and the vanishing of the triple form. Evaluating \(\mu(u,v,-)\) at each \(r_j\) gives precisely \(\beta_j(u_W,v_W)=0\), hence the arithmetic coordinates are exactly the normalized wire values of \(x\in S_\tau(R)\). For normalized \(\alpha_j=u_{r_j}\), \(\eta_j=v_{r_j}\), the residual equations are
\[
\sum_{j=1}^b
  \bigl(\alpha_j\beta_j(v_W,w)-\eta_j\beta_j(u_W,w)\bigr)=0
  \quad (w\in W).
\tag{2}
\]

## 3. Exact elimination over every ring

Each individual functional \(\beta_j(v_W,-)\) and \(\beta_j(u_W,-)\) annihilates the two rows \(u_W,v_W\), since \(\beta_j(u_W,v_W)=0\) and the forms are alternating. The common annihilator of the two normalized rows has the following explicit basis over \(R\):
\[
\ell_{P_i}(w)=w_{P_i}-s_iw_a,\qquad
\ell_{Q_i}(w)=w_{Q_i}-s_iw_{b_0}
\quad (1\le i\le m).
\tag{3}
\]
The nonanchor coordinates of these basis vectors are the standard basis, and evaluation on \(u_W,v_W\) fixes the two anchor coefficients uniquely. This argument uses no division or reduction.

For the form \(D_{aP_i}\) in (1), the coefficient of \(\eta_j\) in (2) is exactly \(-\ell_{P_i}\). For the form \(D_{Q_i b_0}\), the coefficient of \(\alpha_j\) is exactly \(-\ell_{Q_i}\). Select those \(2m\) variables. All other terms of (2) lie in the span of (3), so each chosen variable is uniquely determined by the coefficient of the corresponding basis functional in the remaining sum. Those coefficients are polynomial in \(x\) and linear in the \(2b-2m\) unchosen variables. Therefore the horizontal point scheme is globally
\(\mathrm{SL}_2\times S\times\mathbb A^{2b-2m}\) over the parameter line. The pivots have unit coefficients over every base ring, so this gives the scheme isomorphism, not just a description over algebraically closed fields.

For fixed horizontal data with vanishing obstruction, all central lifts form a torsor under additive characters of \(H_1(P;\mathbb Z)\). The marked words are commutators, so all central twists leave both marks unchanged. A section exists naturally over the horizontal scheme: use the universal horizontal assignment over its affine coordinate ring. The same obstruction calculation over that ring supplies a universal lift. Specialization gives the functorial section, and differences from it supply the free additive characters. Their rank is \(\mathrm{rank}(H_1(P;\mathbb Z))=2+2m+b\). Together with the \(2b-2m\) horizontal free variables, this is the claimed affine factor of dimension \(2+3b\).

The local-ring conclusion now follows because the smooth factor \(\mathrm{SL}_2\times\mathbb A^{2+3b}\) has relative dimension \(5+3b\). Over \(\mathbb F_q\), the number of determinant-one frames is \(q(q^2-1)\), by choosing a nonzero first column and then taking one of the \(q\) solutions for the second column. This proves the count formula.

For the closed-source version omit the parameter probe and use only the commutator word for the determinant-one frame. Represent it by one based embedded loop. Apply the closed perfect-kernel hyperbolic replacement by filling an excellent concordant-to-unknot knot in \(P\). Choose the surgery knot disjoint from the marked loop by general position, preserving excellence under an isotopy, and keep its framing and concordance as in the replacement theorem. The filling map is the identity on the exterior of the surgery knot, including the marked loop. This keeps all marked homomorphism functors to solvable groups unchanged, and the calculation of the affine factor is the same. [Closed perfect-kernel transfer](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/KapovichMillsonManin/DerivedHyperbolicTransfer.md)

## 4. Undecidability within smooth geometrically integral relative schemes

**Theorem 2.** One fixed hyperbolic source with connected totally geodesic genus-two boundary and the same fixed Nil three-manifold has an integral extension problem which is c.e.-complete, with only one boundary winding varying. Every fibre of the relative representation scheme over \(\mathbb Q\) is smooth and geometrically integral. For every integer winding its scheme has a \(\mathbb Z_p\)-point for every prime \(p\) and a real point.

To see this, use one fixed integral universal Diophantine polynomial \(P(n,\mathbf x)\) whose integral solvability has c.e.-complete index set for \(n\ge0\). Here is the smooth family to which Theorem 1 is applied. Put
\[
h(u)=(u^2-13)(u^2-17)(u^2-221),\qquad
F=h(u)(u^2+P(n,\mathbf x)^2).
\]
On the elliptic curve \(Y^2=X^3+X\), use the function \(t=Y/(X+1)\), which has a simple pole at infinity. Its affine graph is given by the monic cubic \(P_0(t,X)=X^3+X-t^2(X+1)^2\). If \(\Delta(t)\) is its discriminant, \(\Delta(0)=-4\). The polynomial
\[
Q(t,z)=4^3\Delta(t)^3P_0\!\left(t,z+\tfrac14+\Delta(t)^{-1}\right)
\]
has integer coefficients and gives the finite étale curve graph over \(D(\Delta)\) in characteristic zero. Its residue at \(\Delta=0\) is \(4^3\). Its only rational point is \(t=z=0\). In fact \(Y^2=X^3+X\) has only the affine rational point \((0,0)\) by Fermat's descent ruling out \(a^4+b^4=c^2\) with \(a,b>0\): if \(X=a_0/b_0>0\) in lowest terms, the pairwise relatively prime factors \(a_0,b_0,a_0^2+b_0^2\) would each be squares. A negative \(X\) cannot occur.

Use the family \(S\) cut out by \(Q(F,z)=0\) over the parameter \(n\). Over \(\mathbb Q\) it is finite étale over the smooth relative affine open \(D(\Delta(F))\). Each geometric fibre is integral because \(F\) is monic of degree eight in \(u\). Indeed after base change to the fraction field of the graph curve with \(\mathbf x\) adjoined, the reversed polynomial \(t^{-1}U^8(F(U^{-1})-t)\) is Eisenstein for the Gauss valuation from the simple pole of \(t\). Its constant coefficient has valuation one, its leading coefficient is a unit, and all intervening coefficients lie in the valuation ideal. The monic quotient in \(u\) injects into the fraction-field quotient, which is a domain. This works over every algebraically closed characteristic-zero field and every specialization of \(n\).

At rational points the curve forces \(F=z=0\), then \(h\) has no rational root and the sum of squares forces \(u=0,P=0\). This condition preserves the integral trace exactly. Every \(\mathbb Z_p\) has a root of \(h\): at odd primes outside \(13,17\) use the square class of one of the three radicands and Hensel lifting, at \(13\) use \(17\equiv4\), at \(17\) use \(13\equiv8^2\), and at \(2\) use \(17\equiv1\bmod8\). With such a root for \(u\) and \(z=0\) there is a local point for every parameter, independently of \(P\). The real case is immediate from the positive radicands. Applying Theorem 1 proves all the asserted geometric and arithmetic properties, including the c.e.-complete winding problem.

## Relation to prior work

Kapovich and Millson obtain universality of local singularity types of three-manifold representations in \(\mathrm{PO}(3)\) and its complexification. The earlier portfolio result for the fixed Nil target described an auxiliary kernel scheme depending on the circuit point. Here the compulsory anchor equations furnish a global pivot basis, yielding a single product over the entire input scheme, in every characteristic and on nilpotent bases. The smooth arithmetic consequence crosses the fixed hyperbolic extension result with one-added-coordinate smoothing. The result concerns based relative extension classes with fixed marking, rather than a quotient of unmarked representations. [Kapovich–Millson, *On representation varieties of 3-manifold groups*](https://msp.org/gt/2017/21-4/gt-v21-n4-p01-p.pdf) · [Earlier arithmetic smoothing](https://github.com/Dugongue/MathProofs/blob/b8547eb24f4fb6f09ecaed7b2ca71dff52d17a8c/OverallProofCrossovers/Arithmetic.md)

