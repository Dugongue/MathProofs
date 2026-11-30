# Smooth affine point problems with local witnesses

These are two computable many-one reductions with explicit descriptions of the rational points. The first is over the rationals with hypersurface degree at most eight. The second is over every fixed global function field, including characteristic two, and uses finite étale hypersurfaces over affine space.

## 1. Degree-eight hypersurfaces with an integral smooth point at every finite prime

**Theorem.** Given an affine polynomial system over \(\mathbb Q\), one can effectively produce a smooth geometrically integral affine hypersurface \(X\) over \(\mathbb Q\), of degree at most eight, whose rational points project bijectively onto the solution set of the original system. The defining equation is integral. Every \(\mathbb Z_p\) has a point at which one fixed partial derivative is exactly \(1\), and a real point has the same property. The local points are supplied by evaluating explicitly given gate polynomials at roots of one fixed polynomial. Thus rational-point existence under this strengthened local promise is computably many-one equivalent to Hilbert's tenth problem over \(\mathbb Q\). The same construction preserves finite rational-point counts and infinitude.

### A selector that preserves the rational witnesses

Take
\[
h(w)=(w^2-13)(w^2-17)(w^2-221).
\]
It has no rational root, since none of \(13,17,221\) is a rational square. It has integral roots at every finite prime. At an odd prime not dividing \(221\), if both \(13\) and \(17\) are nonsquares in the residue field, their product is square, and otherwise a square is already present. Hensel lifts the corresponding nonzero root. At \(13\), \(17\) is the nonzero square \(4\) modulo \(13\). At \(17\), \(13\) is \(8^2\) modulo \(17\). At \(2\), \(17\equiv1\bmod8\) is a square in \(\mathbb Z_2\). The polynomial obviously has real roots. These tests provide a definite choice of factor and a local root. Fix such a choice at each place.

Write the original equations as \(f_i(x)=0\) with integer coefficients. Use a selector \(e\) and add
\[
e^2=e,\qquad (1-e)f_i(x)=0,\qquad e x_j=0,\qquad
e h(w)=0,\qquad (1-e)w=0.
\]
Over \(\mathbb Q\) the selector must be zero and \(w=0\), so projection to \(x\) is a bijection. Over \(\mathbb Z_p\) or \(\mathbb R\), \(e=1,\ x=0,\ h(w)=0\) is a solution. Compile this system into equations \(q_i(u)=0\) of degree at most two by naming additions and multiplications in fixed arithmetic circuits. Gate variables are uniquely determined in every coefficient ring, and the local assignments evaluate to integral gate values at every finite prime. Add a free new variable pinned to zero as one more equation. Put \(G(u)=\sum_i q_i(u)^2\). It is nonconstant, has degree at most four, and its rational zero set is exactly the quadratic system. The chosen local assignments give \(G=0\).

### Smoothing without changing the rational points

Use the smooth projective elliptic curve with affine equation \(y^2=z^3+z\). Its only affine rational point is \((0,0)\), as in the pinned degree-eight proof. Indeed \(z=a/b>0\) in lowest terms would force \(ab(a^2+b^2)\) to be a square. The three factors are pairwise coprime, so \(a=A^2,b=B^2\) and \(A^4+B^4\) is a square. Fermat's descent excludes this. The sign excludes \(z<0\), and \(z=0\) forces \(y=0\). [Pinned rational-point reduction](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/RationalPointDecision/PROOF.md#degree-eight-over-the-rationals)

Define \(X\) by
\[
z^3+z=c^2G(u)^2
\]
for a positive integer \(c\) to be chosen. A rational point maps to \((cG(u),z)\) on that affine curve. Thus every rational point has \(G=z=0\), and every rational solution of the quadratic system gives exactly one such point. At every supplied local assignment, \(z=0\) works and \(\partial(z^3+z-c^2G(u)^2)/\partial z=1\).

Geometric integrality holds for every \(c\ne0\). A reducible cubic in \(z\) over \(\overline{\mathbb Q}(u)\) would have a root there. That would give a nonconstant rational map from affine space to the projective elliptic curve, since its \(y\)-coordinate \(cG(u)\) is nonconstant. Restricting to a general line gives a nonconstant rational map from the projective line. It extends to a morphism to the proper curve and contradicts Riemann–Hurwitz. So the monic polynomial is irreducible over the geometric rational function field, and its quotient ring injects into that field extension by the monic polynomial basis.

At a singular point, \(3z^2+1=0\), the value of \(z^3+z\) is nonzero, and \(G\ne0,\nabla G=0\). In characteristic zero \(G\) has finitely many critical values. On each irreducible component of its critical locus, the differential of the restriction is zero in the component's function field, hence the restriction is constant. Each nonzero critical value gives only finitely many bad \(c\). An effective search over positive integers with the Jacobian-ideal test therefore finds a smooth \(X\). Its degree is at most eight. Conversely any such hypersurface is itself a polynomial system, yielding the reverse decision reduction. All constructions concern computability. No efficiency bound for the Jacobian search is used.

The construction also works for a fixed polynomial family with parameter \(T\). Compile in the spatial variables over \(\mathbb Z[T]\), and choose one integer \(c\) outside the finite bad set over the algebraic closure of \(\mathbb Q(T)\). The equations defining the relative singular locus then have empty geometric generic fiber, so a nonzero polynomial in \(T\) vanishes at every exceptional parameter by elimination. Restrict to its complement. At every integer parameter in that open set the same local rules give integral \(p\)-adic points. Consequently under a Diophantine definition of \(\mathbb Z\) in \(\mathbb Q\), one fixed family of degree-eight affine hypersurfaces satisfying these local promises encodes halting on integer parameters. Apply DPRM to a padded universal relation so that every input has infinitely many parameter encodings, and search those encodings for one outside the finite exceptional set. This conditional family claim uses the same integer-definability premise as the pinned projective family. [Pinned projective result and arithmetic premise](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md)

## 2. Positive characteristic with finite étale projection to affine space

**Theorem.** Fix any global function field \(k\) of characteristic \(p>0\). Rational-point existence for arbitrary affine systems over \(k\) is computably many-one equivalent to the same problem for smooth geometrically integral affine hypersurfaces admitting their displayed finite étale projection of degree \(p\) onto affine space. The reduction can require an adelic point. Its map on \(k\)-points has exactly \(p\) outputs over every input witness and no others. In particular it preserves the distinction between empty, finite nonempty, and infinite point sets. Constants in the reduction may depend on the fixed field \(k\).

### One fixed nonisotrivial Artin–Schreier curve

Choose a transcendental \(t\in k\) over \(\mathbf F_p\). For odd \(p\) put \(\ell=2p+2,\ r=3\). For \(p=2\) put \(\ell=11,\ r=4\). Let \(C_t\) be the smooth projective model of
\[
z^p-z=F_t(y),\qquad F_t(y)=y^\ell+t y^{\ell-r}.
\]
The polynomial is geometrically irreducible over the rational function field in \(y\). In characteristic \(p\) an Artin–Schreier polynomial is either irreducible or has a root in the field, since its roots form a torsor for the additive group of \(\mathbf F_p\) and the splitting-field action is a subgroup of that group of prime order. A rational expression \(w^p-w\) with a pole has pole order divisible by \(p\), whereas \(F_t\) has pole order \(\ell\) prime to \(p\). The affine projection to the \(y\)-line is étale since the derivative in \(z\) is \(-1\).

The sole branch point of the projective projection is infinity. There the ramification index is \(p\), because \(p\,v(z)=\ell\,v(y)\) in a normalized valuation above infinity. Hence \(v(y)=-p,\ v(z)=-\ell\). Choose \(1\le b<p\) with \(b\ell\equiv-1\bmod p\) and \(a=(1+b\ell)/p\). The element \(y^{-a}z^b\) has valuation \(1\). For every nonidentity translation \(z\mapsto z+c\) the difference of its image and itself has valuation \(1+\ell\), since the leading surviving coefficient in \((z+c)^b-z^b\) is \(bc\ne0\). The lower ramification groups therefore give different exponent \((p-1)(\ell+1)\). Riemann–Hurwitz gives genus \((p-1)(\ell-1)/2>(p-1)^2\).

At this genus the degree-\(p\) map to the projective line is unique up to a change of coordinate. In fact if the second rational function did not lie in the field of the first, the two would generate the curve's function field, by the primality of the degree. The combined map would be birational onto a curve of bidegree \((p,p)\) on the product of two projective lines. That curve has arithmetic genus \((p-1)^2\), at least the genus of its normalization, a contradiction. If the second function lies in the first rational function field, equality of degrees makes its change of coordinate fractional linear.

If \(C_t\) were isotrivial it would be isomorphic over \(\bar k\) to \(C_{t+1}\). Indeed the automorphism \(t\mapsto t+1\) of \(\overline{\mathbf F}_p(t)\) extends to the algebraic closure \(\bar k\), and fixes every model over \(\overline{\mathbf F}_p\). Uniqueness of the projection and its sole branch point show that such an isomorphism would act on the base via \(y\mapsto\alpha y+\beta\). On the Artin–Schreier generator the corresponding substitution is \(z\mapsto h z+w(y)\), where \(h\in\mathbf F_p^\times\) and \(w\in\bar k(y)\). To see this, conjugate the cyclic deck generator \(z\mapsto z+1\); the difference between the image of the new generator and \(h z\) is invariant under the deck group. Hence
\[
F_{t+1}(\alpha y+\beta)-hF_t(y)=w(y)^p-w(y).
\]
A finite pole of \(w\) would survive on the right and is impossible, so \(w\) is polynomial. The degree bound gives \(\deg w\le \ell/p\) unless it is constant. The leading coefficient gives \(\alpha^\ell=h\), hence \(\alpha\in\overline{\mathbf F}_p\). For odd \(p\), compare the \(y^{\ell-1}\)-coefficient. This exponent is prime to \(p\) and greater than \(\ell/p\), so the right side contributes zero. The coefficient \(\ell\alpha^{\ell-1}\beta\) forces \(\beta=0\). For \(p=2\), the \(y^9\)-coefficient is \(\binom{11}{2}\alpha^9\beta^2\), and the same absence on the right forces \(\beta=0\). At \(y^{\ell-r}\), which is also prime to \(p\) and greater than \(\ell/p\), the equality now says \((t+1)\alpha^{\ell-r}=ht\), impossible for a transcendental \(t\) and constant nonzero coefficients. This proves nonisotriviality.

The function-field Mordell theorem of Samuel gives finiteness of \(C_t(k)\). Let \(m=2\) for odd \(p\) and \(m=3\) for \(p=2\). There are infinitely many classes in \(k^\times/(k^\times)^m\), since one can choose an element of valuation one at a new finite place outside the supports of finitely many candidate classes. Choose \(c\in k^\times\) outside the finitely many classes of nonzero affine \(y\)-coordinates of \(C_t(k)\). This one constant is fixed for the field \(k\).

### Base change that retains every input witness

A system \(f_i(x)=0\) can be compressed to one polynomial \(f\) with the same \(k\)-zeros. Choose a separable extension of degree equal to the number of equations and take the norm of the linear combination of the \(f_i\) in an extension basis. Such extensions can be found by lifting an irreducible polynomial from a finite residue field. For an empty system take \(f=0\).

Fix a finite place of \(k\) and choose a quadratic field \(L/k\) unramified and inert there by lifting a separable irreducible quadratic over the residue field. In a basis \(1,\theta\) write \(N(a,b)=N_{L/k}(a+b\theta)\). Take \(\pi\in k\) of valuation one at that place. The form
\[
Q(a,b,d,e)=N(a,b)-\pi N(d,e)
\]
is anisotropic, since nonzero norms from the unramified quadratic extension have even valuation. This argument includes characteristic two. Write \(G(x,u)=Q(f(x),u_1,u_2,u_3)\). Its \(k\)-zeros are exactly the original solutions with \(u=0\).

Moreover \(G\) has geometrically integral generic fiber. Over an algebraic closure of \(k(T)\) with \(T\) an independent indeterminate, the norm \(N(u_2,u_3)\) splits into two independent linear forms. Changing those two coordinates and absorbing \(\pi\), the equation \(G=T\) becomes
\[
v_2v_3=N(f(x),u_1)-T.
\]
The right side is nonzero, for instance its \(u_1^2\)-coefficient is \(N_{L/k}(\theta)\ne0\). The displayed equation is irreducible, since it is linear in \(v_3\) with relatively prime coefficient \(v_2\) and constant term in the polynomial ring on all remaining variables. Its principal ideal is prime over the geometric coefficient field. This proves geometric integrality of the generic fiber.

Use the hypersurface
\[
Y : \quad z^p-z=F_t(c\,G(x,u)^m).
\]
Its projection to the \((x,u)\)-coordinates is finite locally free of degree \(p\) by the monic equation, and étale by the derivative \(-1\). It is geometrically integral. Over \(\bar k(T)\), \(F_t(cT^m)\) has pole order \(m\ell\), prime to \(p\), so its Artin–Schreier polynomial is irreducible. The extension to \(\bar k(x,u)\) along \(T=G(x,u)\) remains a field because the generic fiber is geometrically integral. The full affine quotient injects into this fraction-field extension by its monic basis.

At a \(k\)-point of \(Y\), the value \(y=cG^m\) is an affine coordinate of a \(k\)-point of \(C_t\). The choice of \(c\) forces \(G=0\). Anisotropy then gives \(f(x)=0,\ u=0\). The choices of \(z\) are exactly the \(p\) elements of \(\mathbf F_p\), and conversely all of them work over every input witness. Because \(c,L,\pi,t\) can be hardcoded for the fixed \(k\), the construction is computable many-one. No uniform determination of the missing power class from an arbitrary presentation of \(k\) is claimed.

### Adding an adelic witness without changing the point counts

Fix a smooth geometrically integral projective curve over \(k\) that is everywhere locally soluble and has no \(k\)-point, as supplied by Poonen's curves over global fields. A fixed nonempty affine open \(W\) still has points at every completion, since near any smooth point the local points are nonisolated and the deleted set is finite. Its integral affine model has integral points at all but finitely many places. For sufficiently large residue fields this follows from the point bound for a smooth geometrically integral curve, omission of finitely many boundary points, and Hensel lifting. [Poonen's local-global counterexamples over global fields](https://arxiv.org/abs/0902.3965)

Choose affine equations for \(W\). Adjoin a selector \(e\) with \(e^2=e\). At \(e=0\) impose the input equations and pin all inactive \(W\)-coordinates to zero. At \(e=1\) impose the equations of \(W\) and pin all inactive input coordinates to zero. These are polynomial equations obtained by multiplying branch equations by \(e\) or \(1-e\). Over \(k\) this augmented system has precisely the original rational witnesses with zero padding. At every completion choose the \(W\)-branch. After norm compression the local witnesses still vanish on \(f\), so setting \(u=z=0\) gives local witnesses for \(Y\). The chosen witnesses are integral at all but finitely many places and hence adelic. The exact \(p\)-to-one map on \(k\)-points is unchanged.

The pinned affine theorem treats number fields and uses characteristic-zero critical values. The projective-product theorem allows a local promise in a different ambient space. Here the finite étale projection gives smoothness, and the norm equation with split geometric variables guarantees integrality independently of specializations or derivative failures in the input. [Pinned affine result](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/RationalPointDecision/PROOF.md) · [Pinned projective-product result](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/HeadlineResearchProofs/ArithmeticProjectiveHypersurfaceFamily.md)

Both proofs are written mathematical arguments.
