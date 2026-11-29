# Affine descent fails for inseparable quadratic extensions

The question asks whether two polynomial quotients over a maximal subfield of a UFD become isomorphic over the fraction field only when they were already isomorphic over the subfield. The answer is negative in characteristic \(2\), even for monic polynomials of degree \(2\) and a discrete valuation ring. [Master Gang's MathOverflow question](https://mathoverflow.net/questions/507808/descent-of-isomorphisms-between-quotients-of-polynomial-algebras)

Let \(s,x,y\) be algebraically independent over \(\mathbb F_2\), and put
\[
 K=\mathbb F_2(s,x,y),\qquad
 R=\mathbb F_2(s,y)[x]_{(x)},\qquad
 t=y^2+s x^2,\qquad
 S=\mathbb F_2(s,t).
\]
The ring \(R\) is the localization of the principal ideal domain \(\mathbb F_2(s,y)[x]\) at its principal prime \((x)\). It is a discrete valuation ring and a UFD with fraction field \(K\). Write \(\rho:R\to\kappa=\mathbb F_2(s,y)\) for its residue map, which specializes \(x\) to \(0\).

Every nonzero polynomial in \(s,t\) maps under specialization to the corresponding nonzero polynomial in the algebraically independent elements \(s,y^2\). In particular \(s,t\) are algebraically independent and every such polynomial is a unit of \(R\). Hence \(S\) is a subfield of \(R\), and \(\rho(S)=\mathbb F_2(s,y^2)\).

The degree \([\kappa:\rho(S)]\) is \(2\). In fact \(y\) is a root of \(U^2-y^2\) over \(\rho(S)\), and in the rational function field \(\mathbb F_2(s,Y)\) the element \(Y\) has no square root, as its partial derivative with respect to \(Y\) is \(1\). Replacing \(Y\) by \(y^2\) proves the claim. If \(T\) is a subfield of \(R\) containing \(S\), then \(\rho\) is injective on \(T\), since its restriction is a unital homomorphism from a field. If \(T\) properly contains \(S\), the image \(\rho(T)\) properly contains \(\rho(S)\) and must equal \(\kappa\), since the degree is prime. Choose \(u\in T\) with \(\rho(u)=y\). Injectivity gives \(u^2=t\). But no element of \(K\) squares to \(t\). The derivation \(\partial/\partial s\) on \(K\) kills every square and sends \(t\) to \(x^2\ne0\). Thus \(S\) is maximal.

Take \(f(U)=U^2-s\) and \(g(U)=U^2-t\). Both are irreducible over \(K\), since \(\partial s/\partial s=1\) and \(\partial t/\partial s=x^2\), and a quadratic over a field is reducible exactly when it has a root. They are therefore irreducible over \(S\). In \(K[U]/(f)\), if \(\alpha\) is the image of \(U\), then \((y+x\alpha)^2=t\). The image \(y+x\alpha\) generates the same extension, since \(x\ne0\). Sending the image of \(U\) in \(K[U]/(g)\) to \(y+x\alpha\) gives the required \(K\)-algebra isomorphism.

Over \(S\), the quotient by \(f\) is \(S(\sqrt{s})=\mathbb F_2(\sqrt{s},t)\), a rational function field in two algebraically independent variables. To see their independence, \(t\) is transcendental over \(\mathbb F_2(s)\) and adjoining \(\sqrt{s}\) to \(\mathbb F_2(s)\) is algebraic. The derivation \(\partial/\partial t\) of this rational function field kills every square, while it sends \(t\) to \(1\). Consequently the quotient by \(f\) has no root of \(g\), so no \(S\)-algebra isomorphism exists.

The construction separates algebraic closure of the base in a fraction field from preservation of algebraic constants after a purely inseparable base change. The same argument works in prime characteristic \(p\), with \(t=y^p+s x^p\) and the polynomials \(U^p-s,U^p-t\); the degree-\(p\) polynomials without roots are irreducible because their only root over an algebraic closure is repeated, and a proper monic factor \((U-\alpha)^j\), \(1\le j<p\), would have the coefficient \(-j\alpha\) in the ground field.

## Relation to MacLane's example

The fraction field in the counterexample is the classical MacLane example of a field extension in which the base is relatively algebraically closed while the extension is inseparable. Indeed, \(X=-x/y\) and \(Y=1/y\) satisfy \(sX^p+tY^p=1\) and recover \(x,y\) rationally. The choice of the valuation at \(x=0\) and the two quotient fields gives the counterexample to the descent question. [Brian Conrad, *Alterations*, Exercise 1.6.4](https://math.stanford.edu/~conrad/249BW17Page/handouts/249B_2017.pdf)

## Descent for separable polynomials

Let \(R\) be an integrally closed domain with fraction field \(K\), and let \(S\) be a maximal subfield of \(R\). If \(f,g\in S[U]\) are irreducible and separable, then a \(K\)-algebra isomorphism of their scalar extensions implies an \(S\)-algebra isomorphism of their original quotient fields.

In fact, \(S\) is relatively algebraically closed in \(K\). For any \(a\in K\) algebraic over \(S\), every element of \(S(a)\) is algebraic over \(S\) and thus integral over \(R\), since a monic polynomial over \(S\) is also monic over \(R\). Integral closedness gives \(S(a)\subseteq R\), and maximality gives \(a\in S\).

Choose a common finite Galois splitting field \(L/S\) for \(f,g\) inside an algebraic closure of \(K\). Then \(L\cap K=S\). The finite Galois extension \(KL/K\) has a restriction homomorphism into \(\operatorname{Gal}(L/S)\). It is injective because \(K\) and \(L\) generate \(KL\). The fixed field in \(L\) of its image is \(L\cap K=S\), so Galois correspondence makes restriction an isomorphism. In particular, if \(a\) and \(b\) are chosen roots of \(f\) and \(g\) in \(L\), the stabilizers of \(a,b\) correspond under restriction. Their fixed fields are \(S(a),S(b)\) over \(S\) and \(K(a),K(b)\) over \(K\). Conjugacy of these stabilizers over \(K\), equivalent to isomorphism of \(K(a)\) and \(K(b)\) over \(K\), therefore implies conjugacy and the resulting isomorphism over \(S\).
