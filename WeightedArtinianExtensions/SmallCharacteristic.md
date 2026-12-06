# Negative derivations in small characteristic

Throughout, \(k\) is a field of characteristic \(p>0\), weights are positive integers, and the relation ideal is homogeneous and primary to the homogeneous maximal ideal. A negative derivation is a sum of derivations of strictly negative weights. All assertions concern ordinary \(k\)-linear derivations.

## A classification for two relations in weights \((q,1)\)

**Theorem 1.** Let \(q\ge2\) and \(0<d\le e\). An Artinian quotient of \(k[x,y]\), with variable weights \((q,1)\) and two relations of degrees \(d,e\), exists precisely when \(q\) divides at least one of \(d,e\). For such pairs put \(L=de/q\).

* If \(p\mid L\), some such quotient has a negative derivation.
* If \(p\nmid L\), some such quotient has a negative derivation precisely when
\[
d<e,\qquad q\mid e,\qquad d=pq u+a,\qquad u\ge1,\quad 1\le a<q.
\]
In this case the maximum dimension of the negative derivations for this degree type is \(q-a\). In every other case of length prime to \(p\), every such quotient has vanishing negative derivations.

**Proof.** At least one equation has a nonzero pure power of \(x\), as is seen by restricting to \(y=0\). Conversely one can use pure powers in separate variables whenever \(q\) divides a relation degree. Two equations defining an Artinian plane quotient form a regular sequence. From the two successive multiplication exact sequences its Hilbert series is
\[
\frac{(1-t^d)(1-t^e)}{(1-t^q)(1-t)}.
\]
Its dimension is \(L\). If \(p\mid L\), take the pure powers just described. Their exponents have product \(L\). The partial derivative in a coordinate whose exponent is divisible by \(p\) descends, sending that coordinate to 1.

Suppose \(p\nmid L\). A derivation of the quotient cannot send an element to a nonzero scalar \(c\), since the commutator of the derivation with multiplication by that element would be \(c\) times the identity. Its trace would be \(cL\ne0\). Consequently any nonzero negative homogeneous component lifts, up to a scalar, to \(D=y^r\partial_x\) for some \(1\le r<q\), with \(y^r\) nonzero in the quotient. In each such weight the vector space of candidates has dimension one.

Write \(f,g\) for the equations in order of increasing degree. As \(Df\) is below the minimum relation degree it is zero in the polynomial ring. Thus \(f_x=0\) and every \(x\)-exponent of \(f\) is divisible by \(p\). If \(f\) contains a pure \(x\) power, then \(q\mid d\) and \(p\mid d/q\), contradicting \(p\nmid L=(d/q)e\). Hence \(g\) has a pure \(x^{e/q}\) term. We have \(q\mid e\) and \(p\nmid e/q\), so \(g_x\) is nonzero modulo \(y\). In particular \(d=e\) is impossible because it would also give \(Dg=0\).

Write \(f=y^a H\) where \(y\nmid H\), with \(a\ge1\). Since \(Dg\) has degree less than \(e\), preservation gives \(f\mid y^r g_x\). The \(y\)-order yields \(a\le r\). The term of \(f\) of lowest \(y\)-order has the form \(c x^{pu}y^a\), hence \(d=pqu+a\). If \(u=0\), then \(f\) is a scalar multiple of \(y^a\) since \(a\) was the lowest \(y\)-order. This would kill the image \(y^r\). Thus \(u\ge1\). The restriction \(a<q\) makes this decomposition unique and bounds the total dimension by \(q-a\).

Conversely choose
\[
 f=x^{pu}y^a,\qquad g=x^{e/q}+y^e .
\]
Their only common zero over an algebraic closure is the origin. Since \(e>d\), the integer \(e/q\) exceeds \(pu\). For every \(a\le r<q\), \(y^r\partial_x\) kills \(f\) and sends \(g\) to a multiple of \(f\). Its value on \(x\) survives by degree, and the \(q-a\) derivations have distinct weights. This proves the theorem.

## Unequal weights without a weight-one coordinate

**Theorem 2.** Normalize two unequal weights to coprime integers \(q>b>0\), with \(\mathrm{wt}(x)=q\), \(\mathrm{wt}(y)=b\). Fix \(0<d\le e\) such that \(L=de/(qb)\) is an integer and \(p\nmid bL\). A plane Artinian quotient with these equation degrees admits a negative derivation for some choice of equations if and only if
\[
 d<e,\qquad q\mid e,\qquad b\mid d\ \text{or}\ b\mid e,\qquad
 d=pqu+ba,\quad u\ge1,\quad 1\le a\le R=\left\lfloor\frac{q-1}{b}\right\rfloor .
\]
The maximum dimension in the affirmative case is \(R-a+1\).

**Proof.** The Hilbert series as above, with \(1-t^b\) replacing \(1-t\), gives dimension \(L\). The same trace argument excludes scalar coordinate images. Homogeneity forces \(D(y)=0,\ D(x)=c y^r\) for \(1\le r\le R\). The lower relation satisfies \(f_x=0\). A pure \(x\) term in \(f\) would force \(p\mid d/q\), contrary to \(bL=(d/q)e\) being prime to \(p\). Thus \(y\mid f\), and the other relation \(g\) contains a pure \(x^{B}\) term, where \(B=e/q\) is prime to \(p\) since \(bL=dB\). Equal degrees would also give \(g_x=0\), so \(d<e\). Some equation must have a pure \(y\) term; hence \(b\mid d\) or \(b\mid e\). Now \(g_x\) has \(y\)-order zero, and the same divisibility \(f\mid y^r g_x\) forces \(a=\operatorname{ord}_y(f)\le r\). Its lowest term again gives \(d=pqu+ba\) with \(u\ge1\). Since \(ba<q\) the decomposition is unique.

If \(b\mid e\), use \(f=x^{pu}y^a,\ g=x^B+y^{e/b}\). If \(b\nmid e\), then \(b\mid d\) implies \(b\mid u\) because \(p,q\) are prime to \(b\). Let
\[
 H=x^{pu}+y^{qpu/b},\qquad f=y^a H,\qquad
 g=x^{B-pu}H+x^{pJ}y^{q(B-pJ)/b},
\]
where \(0\le J<b\) satisfies \(pJ\equiv B\bmod b\). Such \(J\) exists since \(p\nmid b\). We have \(B>pu\ge pb>pJ\) and \(g(x,0)=x^B\). On \(H=0\) away from the origin both \(x\) and \(y\) are nonzero, and the last monomial in \(g\) is nonzero. Thus the equations define an Artinian quotient. Here \(H_x=0\), and \(g_x\) is a multiple of \(H\), giving \(f\mid y^r g_x\) for \(r\ge a\). In both constructions \(y^r\) survives for \(a\le r\le R\) by degree. This attains the upper bound.

## A flat family with a jump of prescribed size

For any prime \(p\), choose \(N\) a positive multiple of \(p\), \(q\ge2\) and \(1\le a<q\) with \(p\nmid a\). In variable weights \((q,1)\), consider the family over the affine line
\[
 f=x^Ny^a,\qquad
 g_t=x^{N+1}+txy^{qN}+y^{q(N+1)} .
\]
Every fibre is an Artinian complete intersection of length \((N+1)(qN+a)\), prime to \(p\). Indeed \(f=0\) is supported on the two axes and \(g_t\) cuts each axis only at the origin, over every extension field. The displayed Hilbert series is therefore the same for every fibre. Each graded piece is a finite module over the principal ideal domain \(k[t]\). Its dimension over the fraction field equals its fibre dimension at every irreducible polynomial by the same regular sequence argument over residue fields. The elementary divisor theorem thus makes every graded piece free, proving flatness.

The trace argument in Theorem 1 forces any negative homogeneous derivation to have the form \(y^r\partial_x\) up to scalar, with \(1\le r<q\). It kills \(f\). For the second relation it requires
\[
 x^Ny^a\mid y^r(x^N+t y^{qN}).
\]
For \(t\ne0\) this is impossible. At \(t=0\) it holds exactly for \(a\le r<q\). Those images survive by degree, so the special fibre has negative dimension \(q-a\), and all nonzero fibres have dimension zero. Taking \(a=1\) and increasing \(q\) allows arbitrarily large jumps; increasing \(N\) makes the minimum relation degree arbitrarily large. If \(p\nmid q\), both relation degrees and both variable weights are prime to \(p\).

## Equal relation degrees and translation rank

**Theorem 3.** Over characteristic \(p\), every weighted Artinian quotient whose equations all have degree \(d\) prime to \(p\) has zero negative derivations. This holds with an arbitrary number of variables and an arbitrary number of equations. When \(p\mid d\), a nonrigid example exists already in weights one for any prescribed positive number of equations, by using a separate degree-\(d\) pure power in each variable.

**Proof.** A negative derivation lifts to a homogeneous polynomial derivation \(D\) preserving the ideal. Degree forces \(Df_i=0\) for all defining equations. Extend the ground field to an algebraic closure. In the span of the equations choose \(n\) combinations \(g_1,\dots,g_n\) whose ideal is primary to the origin, where \(n\) is the number of variables. Inductively avoid the finitely many minimal primes of positive-dimensional components of each previous intersection. No such prime contains the full span since the original ideal is primary to the origin. Thus the \(g_i\) form a homogeneous system of parameters. The polynomial ring \(P\) is finite over \(S=k[g_1,\ldots,g_n]\): lifts of a homogeneous basis modulo the parameters generate by induction on degree. Comparing dimensions gives algebraic independence of the parameters. They form a regular sequence in \(P\), so the Hilbert series of the finite quotient gives length \(d^n/\prod_i w_i\). The basis lifts also give a free basis over \(S\), since the Hilbert series of the resulting graded free module agrees with that of \(P\). Hence this length is the function-field degree \([\operatorname{Frac}P \mathbin{:} \operatorname{Frac}S]\). It is an integer prime to \(p\) because its numerator is. The extension is separable, so a derivation killing the parameters kills the entire function field. Therefore \(D=0\).

The separability proof also gives a mixed-degree sufficient condition for vanishing at a specified shift \(s>0\). Suppose all relation degrees are prime to \(p\) and each difference \(d_i-s-d_j\) is outside the nonnegative semigroup generated by the variable weights. Then every relation is killed by the lift. Replace each \(f_i\) by its power of degree \(\operatorname{lcm}_i d_i\) and repeat the parameter argument. For example, weights \((7,4)\) and relation degrees \((92,91)\) force vanishing in characteristic 3. The only shifts that can move a coordinate are 3, 4 and 7, all greater than the spread 1. The degree type occurs for the pure powers \(x^{13},y^{23}\).

**Theorem 4.** In standard grading the maximum possible dimension of the space of negative derivations for a prescribed relation multiset is exactly the number of occurrences divisible by \(p\), when the number of variables may vary. In particular standard-graded universal vanishing is equivalent to the absence of a \(p\)-divisible relation degree.

**Proof.** Every negative homogeneous derivation has shift one and lifts to a constant vector field. If the dimension of this space is \(r\), a linear change of coordinates identifies a basis of lifts with \(\partial_1,\ldots,\partial_r\). Let \(C=k[x_1^p,\ldots,x_r^p,x_{r+1},\ldots,x_n]\). Each polynomial is uniquely a sum \(\sum_{\alpha}x^\alpha h_\alpha\) with \(h_\alpha\in C\), where only the first \(r\) coordinates occur in \(\alpha\) and \(0\le\alpha_i<p\). The ideal \(I\) is preserved by the Euler operators \(x_i\partial_i\) for \(i\le r\). Their simultaneous eigenspaces are the individual summands. Polynomial interpolation in the operators projects onto each summand because the \(p\) residues in \(k\) are distinct. Hence if the sum belongs to \(I\), each summand does. Applying \(\partial^\alpha\) and dividing by \(\prod\alpha_i!\) shows \(h_\alpha\in I\cap C\). Thus \(I=(I\cap C)P\).

Since \(P\) is free over \(C\) with this monomial basis, a minimal homogeneous generating set of \(I\cap C\) extends to a minimal homogeneous set of \(I\). Indeed their graded spaces of generators agree after tensoring with the common residue field. On setting \(x_{r+1}=\cdots=x_n=0\) in \(C\), the resulting ideal is primary to the origin in \(k[x_1^p,\ldots,x_r^p]\). This follows also from the fact that each \(x_i^p\) is nilpotent modulo \(I\cap C\). Only equations of degrees divisible by \(p\) survive there. Height gives at least \(r\) such minimal generators, and any homogeneous generating list has at least these multiplicities. For equality take one variable and pure power per degree in the multiset. Exactly the coordinates whose exponents are divisible by \(p\) admit constant partial derivatives on this quotient.

## A complete existence test for arbitrary plane weights

If the two original weights have a common divisor, divide the variable and equation weights by it. A nonzero homogeneous derivation has shift divisible by the same divisor. Equal normalized weights are covered by Theorem 4, and normalized weights \((q,1)\) by Theorem 1. The following covers the remaining weights, including primes dividing either weight or the algebra length.

For positive weights \(Q,B\), let \(\mathcal A(Q,B;d,e)\) mean that both degrees belong to the semigroup generated by \(Q,B\), at least one is divisible by \(Q\), and at least one is divisible by \(B\). This tests existence of a plane Artinian quotient of these degrees. Necessity follows from the two coordinate axes and availability of monomials. For sufficiency use two pure powers when the two axes can be assigned to distinct equations. Otherwise one degree is divisible by both weights. In this degree take the sum of the two pure powers, and in the other degree take any monomial. Their only common zero over an algebraic closure is the origin.

**Theorem 5.** Fix \(q>b>1\) coprime. For \(0<d\le e\), some Artinian quotient in weights \((q,b)\) with the two indicated equations has a negative derivation in characteristic \(p\) if and only if at least one of the following three tests holds.
   
1. \(\mathcal A(pq,b;d,e)\).
2. \(\mathcal A(q,pb;d,e)\).
3. We have \(d<e,\ q\mid e,\ p\nmid b(e/q)\), and \(b\) divides at least one of \(d,e\). There are integers \(u\ge1\) and \(1\le a\le\lfloor(q-1)/b\rfloor\) such that \(d=pqu+ba\).

The first two tests are exact for existence of a quotient carrying \(\partial_x\) or \(\partial_y\), respectively. The third gives a realization with \(y^a\partial_x\).

**Proof.** A \(\partial_x\)-stable ideal is extended from \(k[x^p,y]\). Indeed decompose a polynomial into the \(p\) components \(x^i h_i(x^p,y)\). Projection using \(x\partial_x\) and application of \(\partial_x^i/i!\) establish the assertion as in Theorem 4. The homogeneous minimal relation degrees agree under extension by freeness and reduction to the residue field. The contraction of an Artinian defining ideal is Artinian, since the subring quotient injects into the finite quotient. Conversely, extending an Artinian ideal from this polynomial subring again gives an Artinian quotient by finite freeness, with the same minimal relation degrees, and admits \(\partial_x\). The argument for \(\partial_y\) is identical.

Let a negative homogeneous derivation of an Artinian plane quotient be given. Its image of \(y\) can only be zero or a scalar. In the latter case the shift is \(b\). Then the image of \(x\) has weight \(q-b<q\), which is not a multiple of \(b\) because \(\gcd(q,b)=1\) and \(b>1\). This gives a nonzero multiple of \(\partial_y\). For zero image of \(y\), the remaining possibilities are multiples of \(\partial_x\) and \(D=y^r\partial_x\) for \(1\le r\le\lfloor(q-1)/b\rfloor\).

Consider the latter case and order the equations \(f,g\) by degree. Then \(f_x=0\). For equal degrees also \(g_x=0\), yielding the first test. Hence assume \(d<e\). If \(y\nmid f\), divisibility \(f\mid y^rg_x\) gives \(f\mid g_x\), and \(\partial_x\) itself descends, again giving the first test. Otherwise write \(f=y^a H,\ y\nmid H\), with \(a\ge1\). The pure \(x\) term required on the axis must be in \(g\), giving \(q\mid e\) and \(B=e/q\).

If \(p\mid B\), then \(e\) is divisible by \(pq\). Both equation degrees are in the semigroup generated by \(pq,b\): for \(f\) this follows from \(f_x=0\), and for \(g\) it follows from its pure \(x^B\) term. Some degree is divisible by \(b\) as required by the other axis. Thus \(\mathcal A(pq,b;d,e)\) holds.

It remains to consider \(p\nmid B\). The \(y\)-order of \(g_x\) is zero. From \(f\mid y^rg_x\) obtain \(a\le r\) and \(H\mid g_x\). The lowest \(y\)-term of \(f\) gives \(d=pqu+ba\); \(u\ge1\) because \(f\) proportional to \(y^a\) kills \(D(x)\). In particular \(H\) is nonconstant. If \(p\mid b\), every \(x\)-exponent of \(g\) is congruent to \(B\bmod b\) by homogeneity, and therefore \(xg_x=B g\) in \(k[x,y]\). It would follow that \(H\mid g\), in conflict with coprimality of the two equations. We have proved necessity of test 3. Its sufficiency uses the two explicit constructions in the proof of Theorem 2: they require only \(p\nmid b\), \(B>pu\), the stated degree conditions, and \(a\le\lfloor(q-1)/b\rfloor\). This proves all three cases.


## The infinitesimal automorphism group of the pencil

Keep the pencil above, with parameter \(T\). Put \(s=p^{v_p(N)}\), so \(s\) is the largest power of \(p\) dividing \(N\). Over any \(k[T]\)-algebra \(R\), consider the automorphisms of the base-changed algebra that send each generator to itself plus terms of strictly smaller original weight. This describes a subgroup functor, equivalently the automorphisms of the increasing weight filtration inducing the identity on its associated graded algebra.

**Theorem 6.** This group scheme over \(k[T]\) is
\[
 \operatorname{Spec} k[T,c_a,\ldots,c_{q-1}]
       /\big(c_r^s,\ T c_r\ \mid\ a\le r<q\big),
\]
with addition in every coordinate. On the open locus where the parameter is invertible it is the trivial group scheme. At zero it is \((\alpha_s)^{q-a}\), where \(\alpha_s\) is the kernel of \(z\mapsto z^s\) on the additive group. In particular the number of infinitesimal translation directions and their Frobenius height can be prescribed independently by varying \(q,a,N\).

**Proof.** All fibres, and the family itself, are finite free of rank \(L=(N+1)(qN+a)\) over the base, by the flatness argument above. Write the image of \(y\) as \(y+c\), \(c\in R\). Invariance of the trace of the multiplication endomorphism gives \(c L=0\), so \(c=0\). The image of \(x\) has the form \(x+U(y)\) with \(U=\sum_{r=0}^{q-1}c_r y^r\). The coefficients are unique because both relations have degree above \(q\).

The polynomial \(f(x+U,y)-f(x,y)\) has weight strictly below the lowest relation degree. Hence preservation forces it to vanish already in \(R[x,y]\). Expanding \((x^s+U^s)^{N/s}\), the coefficient of \(x^{N-s}\) in the change of \(f\) is \((N/s)y^a U^s\). The scalar \(N/s\) is invertible, so \(U^s=0\), equivalent to \(c_r^s=0\) for every \(r\). This condition also suffices for preservation of \(f\). The change in the second equation now equals \(x^N U+T U y^{qN}\), of weight below its degree, and must belong to the monomial ideal \((x^N y^a)\). Comparing its terms with \(x\)-exponents \(N\) and zero shows that \(c_r=0\) for \(r<a\) and \(T c_r=0\) for all the other coefficients. Conversely these equations suffice. Replacing \(U\) by \(-U\) gives the inverse; composition adds coefficients. This calculation works over an arbitrary base algebra including one with nilpotents.

There is a corresponding obstruction even for higher derivations that do not respect the weight filtration. In the special fibre denote its algebra by \(A\). Every nonzero \(D=P(y)\partial_x\) with \(P\) in the span of \(y^a,\ldots,y^{q-1}\) integrates by shear to \(A[\epsilon]/(\epsilon^s)\): send \(x\) to \(x+\epsilon P(y)\) and fix \(y\). There is no \(k\)-algebra homomorphism to \(A[\epsilon]/(\epsilon^{s+1})\) reducing to the identity and having first-order term \(D\). Indeed the coefficient of \(\epsilon^s\) in the image of \(f\), modulo \((x^N)\), must be \((N/s)x^{N-s}y^aP(y)^s\), independently of all higher corrections. In \(A/(x^N)=k[x,y]/(x^N,y^{q(N+1)})\) this is nonzero because \(P\ne0\), \(N-s<N\) and \(a+(q-1)s<q(N+1)\). Thus \(s-1\) is the exact maximum order of Hasse–Schmidt integration for any such first-order direction, where order \(j\) means expansion modulo \(\epsilon^{j+1}\).


All results above have written proofs.