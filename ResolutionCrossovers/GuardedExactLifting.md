# Guarded exact lifting for local tensor certificates

Let \(O\) be the ring of integers in a finite extension of \(\mathbb Q_p\), with uniformizer \(s\) and residue field \(k\). Let \(X/O\) be integral, flat, separated and of finite type. On \(X\) fix nonzero coherent ideals \(J_1,\ldots,J_m\) of equations and \(H_1,\ldots,H_\ell\) whose orders are to be preserved. Let \(U\) be the regular open where \(s\) is a unit and each listed ideal is the unit ideal. For a finite extension \(L/\operatorname{Frac}(O)\), write \(v_L\) for its integer-normalized valuation, \(e=v_L(s)\), and \(v_L(I(P))\) for the order of the pullback of an ideal under \(P\colon\operatorname{Spec} O_L\to X\).

The theorem uses the strict log resolution statement announced in the anonymous *Resolution* release. In the needed case it gives a projective modification of an integral finite-type \(O\)-scheme, isomorphic off a nowhere dense closed boundary containing the singular locus, with regular source and strict normal crossings inverse boundary. A finite-type scheme over \(O\) is excellent and its positive-characteristic residue fields are finitely generated over a finite field, hence F-finite. The exposition identifies the theorem as \(\texttt{strictLogResolutionTheorem}\). The written argument below uses this theorem as an input. The release hosts report a successful compilation and flag the exposition as model-generated. The official source archives were inaccessible during this check, so the Lean declaration and its axiom dependencies remain unconfirmed here. [Announcement](https://www.math.ias.edu/~bhatt/resolutions/index.html) · [Exposition, Section 2](https://www.math.ias.edu/~bhatt/resolutions/overview.pdf#page=17)

## Theorem

There are nonnegative integers \(C_i,D_i\), depending only on \(X\) and these ideals, with the following property. Suppose \(P\) has generic point in \(U\), and for every \(i\) satisfies
\[
 v_L(J_i(P))>
 C_i\Bigl(e+\sum_{\nu=1}^{\ell} v_L(H_\nu(P))\Bigr)+D_i(N-1)
 \qquad(N\ge 1).
\]

1. There exists a finite extension \(L'/\operatorname{Frac}(O)\) with the **same ramification index and residue field** as \(L\) and \(P'\in X(O_{L'})\) such that every \(J_i(P')=0\) and every protected order \(v_{L'}(H_\nu(P'))=v_L(H_\nu(P))\). The two points have the same reduction in \(X(\kappa_L)\).
2. If \(p\nmid e\), one can take \(L'=L\) and \(P'\equiv P\pmod{\mathfrak m_L^N}\). The proof also gives this conclusion whenever the lifted center has a vertical boundary component of multiplicity prime to \(p\).

The constants can be read off a single modification. The theorem applies to any finite list of equation and guard ideals on a fixed input scheme, including determinantal ideals. For the first conclusion \(N=1\) suffices.

## Proof

Blow up \(s\prod_i J_i\prod_\nu H_\nu\). The pullback of the product is invertible, so each factor is invertible. To see this in the local domain at a point, write the product of one factor \(I\) and the product \(G\) of the other factors as \((c)\) for \(c\ne0\). Then \(I(c^{-1}G)=R\). A sum of products giving \(1\) contains a unit summand \(a b\), since the ring is local. For each \(a'\in I\), \(a'b\in R\), so \(a'/a=(a'b)/(ab)\in R\). Thus \(I=(a)\). Resolve the resulting integral scheme with boundary the reduced preimage of \(X\setminus U\). The blowup is an isomorphism over \(U\), so this boundary contains the singular locus of the blowup. Denote the composite by \(Y\to X\) and its strict normal crossings boundary by \(D\). The pulled-back ideals remain invertible.

Index the components of \(D\) through a point \(y\) by \(j=1,\ldots,r\), with local equations \(x_j\) in a regular system of parameters. Let \(a_j,B_{\nu j},A_{ij}\) be the nonnegative orders along these components of \(s,H_\nu,J_i\), respectively, and write \(b_j=a_j+\sum_\nu B_{\nu j}\). The local ring is factorial, so the generators of these ideals are units times the monomials with the indicated orders. Call a component available for setting its parameter to zero if \(b_j=0\). Such a component is horizontal and appears in none of the protected ideals.

The original point lifts uniquely to \(Y(O_L)\), by properness and the isomorphism over \(U\). Its closed point has residue coordinates in \(k'=\kappa_L\). Equivalently, pass to the unramified extension \(O'/O\) with residue field \(k'\), which embeds in \(O_L\), and use the \(k'\)-rational center on the base-changed model. The base change is étale. The boundary in the local ring remains given by the pulled-back regular parameters, and the multiplicities are unchanged. At this center put \(w_j=v_L(x_j(P))\), positive and finite. Then
\[
 e+\sum_\nu v_L(H_\nu(P))=\sum_j b_jw_j,
 \qquad v_L(J_i(P))=\sum_j A_{ij}w_j.
\]
One may take \(C_i\) to be the maximum \(A_{ij}\) among components with \(b_j>0\), and \(D_i\) the sum of \(A_{ij}\) over all components with \(b_j=0\) on \(Y\). Empty maxima are zero. For a sharper version at a known center one may use any \(C_i\) with \(A_{ij}\le C_i b_j\) on charged components and use the sum of the free \(A_{ij}\) only at that center.

Fix \(i\). If every free component with \(A_{ij}>0\) has \(w_j<N\), then the charged terms in its error order are bounded by \(C_i\sum_j b_jw_j\), and the free terms are bounded by \(D_i(N-1)\). The hypothesis therefore gives a free component with \(A_{ij}>0\) and \(w_j\ge N\). Choose one for each \(i\) and let \(T\) be their union. Setting \(x_j=0\) for \(j\in T\) makes every equation ideal vanish. The chosen coordinates occur in neither \(s\) nor any protected ideal. The finite-sum implication is also the statement of the [Lean theorem](UnprotectedContact.lean).

To realize the substitution, let \(R\) be the local ring of \(Y_{O'}\) at the \(k'\)-rational center and extend the \(x_j\) to parameters \(x_1,\ldots,x_d\). The completed local ring has presentation
\[
 \widehat R=O'[[x_1,\ldots,x_d]]/
       \left(s-u(x)\prod_{j\le r}x_j^{a_j}\right),
 \qquad u(0)\notin \mathfrak m_{O'}.
\]
The continuous map from the power series ring onto \(\widehat R\) is surjective by the common residue field and the chosen generators of its maximal ideal. The displayed relation, with a unit \(u\) lifted to the source, has a nonzero \(s\)-coefficient in the cotangent space. Its quotient is a regular local domain of dimension \(d\). The surjection from that domain onto the \(d\)-dimensional completion of \(R\) is an isomorphism.

For the first conclusion, send the chosen coordinates to zero, each remaining boundary coordinate to \(Z^{w_j}\), and each remaining nonboundary coordinate to zero. The resulting relation is \(s-U(Z)Z^e=0\) with \(U\) a unit. The quotient \(O'[[Z]]/(s-U(Z)Z^e)\) is a complete regular local domain of dimension one by the same cotangent computation, with maximal ideal generated by \(Z\) and residue \(k'\). Modulo \(s\) it has basis \(1,Z,\ldots,Z^{e-1}\) over \(k'\). Completeness for the \(Z\)-adic topology, which agrees with its \(s\)-adic topology, lifts this to a finite \(O'\)-module generating set. Its fraction field \(L'\) has residue \(k'\) and \(v_{L'}(s)=e\). The constructed local map gives the asserted point, with every protected order unchanged.

For the second conclusion, choose an index \(j_0\) with \(p\nmid a_{j_0}\). Such an index exists if \(p\nmid e\), since \(e=\sum_j a_jw_j\). Write \(\varpi\) for a uniformizer of \(L\). Keep all parameter values of the original point except set \(x_j=0\) for \(j\in T\), and write \(x_{j_0}=\varpi^{w_{j_0}}z\). Divide the equation for \(s\) by \(\varpi^e\) to obtain an equation for \(z\). Modulo \(\varpi\) its right side is a nonzero constant times \(z^{a_{j_0}}\), with nonzero derivative at the residue of the original unit \(z_0\). The changed coordinates differ from their old values by elements of \(\mathfrak m_L^N\). Thus \(z_0\) satisfies the divided relation modulo \(\mathfrak m_L^N\). Hensel's lemma gives a root \(z\equiv z_0\pmod{\mathfrak m_L^N}\). This is a continuous local map to \(O_L\) with the same \(N\)-jet as \(P\) and identical orders at every retained boundary parameter. The asserted conclusions follow on \(X\).

## Tensor isomorphism and bilinear product budgets

For two integral tensors \(S,T\) of the same format, use \(X\) equal to affine space of tuples of factor matrices. Let \(J\) be generated by the entries of \((A_1\otimes\cdots\otimes A_d)S-T\), and let the protected ideals be the determinantal ideals of the \(A_i\) whose orders are specified, including their determinants. The hypotheses require each protected ideal to have finite order. If the determinants are nonzero, sufficiently precise approximate transporters with these fixed orders give an exact transporter with the same orders. In a fixed tame field one also retains the prescribed matrix jet. A matrix's Smith exponents are recovered by subtracting consecutive orders of its minor ideals. In particular, unit determinant guards preserve membership in \(\mathrm{GL}_{n_i}(O_L)\).

For the product-budget problem, take \(S=\sum_{j=1}^r e_j\otimes e_j\otimes e_j\). The columns of the factor matrices then give \(r\) rank-one summands, and \(J=0\) gives an exact decomposition of \(T\) with at most \(r\) terms. The same conclusion with no protected ideals applies once the observed error order exceeds \(C e+D(N-1)\). If the target error ideal is zero as an ideal on the parameter scheme, the exact conclusion is already satisfied. These statements concern a fixed target, prime and parameter space. They provide neither a dimension-only bound on \(C,D\) nor descent of such a decomposition to a global or unramified ground field.

## Sharp local example and comparison

At the crossing \(xy=0\), take \(J=(xy)\) and protect \(H=(x)\). On this chart one may use the exact bound
\[
 v_L(xy)>v_L(x)+(N-1).
\]
Here \(v_L(x)\) alone pays for the charged parameter, and only the parameter \(y\) contributes to the precision term. The construction sets \(y=0\) and keeps \(x\). At equality with \(N\ge2\), take \(v_L(y)=N-1\) and \(x\ne0\). The order guard excludes setting \(x=0\), and the \(N\)-jet excludes setting \(y=0\). The strict inequality is sharp for this data.

Greenberg's approximation theorem provides linear approximation bounds over a fixed Henselian DVR. The result here specifies the dependence on both ramification and observable orders through explicit boundary multiplicities, and it preserves all protected orders and the requested jet simultaneously in the tame case. Creutz and Viray use normal-crossings multiplicities to recover degrees of points. The order guards and the equation-cutting argument use the horizontal components as well. [Greenberg](https://numdam.org/item/PMIHES_1966__31__59_0/) · [Creutz and Viray](https://arxiv.org/abs/2306.01267)
