# Integral lattice isometry and exact spin-factor tensor transport

These are hand proofs. The first crosses the Complexity Lens lattice encodings with determinant-resolved tensor transport. The second classifies a distinct family of shear witnesses in characteristic two. The multiplication tensor of a spin factor is used in its ordinary three-leg tensor action. For bilinear laws \(m,m'\) we write a transporter as a triple \((A,B,C)\) of invertible maps satisfying \(m'(A u,B v)=C m(u,v)\). This convention is equivalent to the usual tensor convention by taking inverse transposes on the two input legs. Prescribing determinant one is the same in either convention.

## 1. Every integral lattice isometry has four explicit tensor lifts

Let \(L\) have positive-definite integer symmetric form \(b\). Put \(V_b=\mathbb Z\oplus L\) and define
\[
m_b((a,x),(c,y))=(ac+b(x,y),\,ay+cx).
\]
The distinguished element \(e=(1,0)\) is a unit. Write \(F_g(a,x)=(a,gx)\) for an isometry \(g:L\to L'\).

**Theorem.** For rank \(n\ge2\), the transporters of \(m_b\) and \(m_{b'}\) over \(\mathbb Z\) are exactly
\[
(A,B,C)=(\epsilon F_g,\eta F_g,\epsilon\eta F_g),
\qquad
\epsilon,\eta\in\{1,-1\},
\]
with every \(g\) an integral isometry of the original lattices. The correspondence is unique in all three parameters, and the choice \(\epsilon=\eta=1\) respects composition. Product of the three determinant signs is \(\det g\). For each \(g\) of determinant one, exactly one lift has all determinants one when \(n\) is even, and exactly four do when \(n\) is odd. A negative \(g\) has no such lift. Construction and lifting are polynomial in the binary Gram input length, and all these statements hold irrespective of the shortest shell or discriminant.

**Proof.** Over the rationals the matrix of \(v\mapsto m_b((a,x),v)\) is
\[
\begin{pmatrix}a&b(x,-)\\x&aI_n\end{pmatrix}.
\]
The determinant is \(a^{n-1}(a^2-b(x,x))\), by eliminating the lower-right block when \(a\ne0\) and then using polynomial identity. Its quadratic factor has rank \(n+1\ge3\), hence is irreducible over \(\mathbb Q\). Indeed, the symmetric matrix of a product of two linear forms has rank at most two. The unique linear factor is therefore \(a\). A tensor transporter carries this determinant polynomial to a nonzero scalar multiple under \(A\): if \(D_z\) denotes left multiplication by \(z\), then \(D'_{A z} B=C D_z\). It therefore preserves \(a=0\). Write \(A(a,x)=(p a,\,a u+Gx)\); unimodularity gives \(p=\pm1\) and \(G\in\operatorname{GL}_n(\mathbb Z)\). Cancelling the common \(a^{n-1}\) in the determinant relation gives
\[
p^2a^2-b'(a u+Gx,a u+Gx)=k(a^2-b(x,x))
\]
for a scalar \(k\). The mixed term gives \(b'(u,Gx)=0\) for every \(x\), and nondegeneracy gives \(u=0\). Setting \(x=0\) gives \(k=p^2\). Thus \(G/p\) is an integral isometry. The same argument in the second input gives \(B=\eta F_h\). Evaluating the transporter equation with either input equal to \(e\) yields \(C=\eta A=\epsilon B\), forcing \(h=g\). Conversely the displayed triples satisfy the transporter equation directly.

Put \(N=n+1\). In the ordered bases induced by the input lattice bases, the determinants are
\[
(\epsilon^N\det g,\ \eta^N\det g,\ (\epsilon\eta)^N\det g).
\]
Their product is \(\det g\), and the asserted multiplicities follow from the parity of \(N\). All coefficients of the tensor are entries of \(b\), zeros or ones. Reading and applying the normalized lower-right block gives the stated recovery.

**Rank boundary.** Rank zero is the scalar product on \(\mathbb Z\), with four sign lifts over its unique lattice isometry. For rank one \(b=[d]\), \(m_b\) is the product of a quadratic order and may have additional unit witnesses. To extend the exact reduction, encode \(d\) by a rank-three Gram matrix with all diagonals \(2d+20\) and three pairwise distinct off-diagonal entries \(1,2,3\). The absolute row sum of off-diagonal entries is at most five, so the shortest shell is precisely the signed basis. Its length determines \(d\). The three weights fix each axis and force a common sign on all of them. The resulting isometries are \(\pm I_3\) at equal \(d\) and none otherwise, with the sign of the spin input isometry equal to that of the original rank-one isometry. Use the rank-three theorem on this Gram input.

**Marked graphs.** For simple colored graphs of a common order \(n\ge2\), use the previous signed-basis Gram construction, adding one anchor for odd \(n\) and two for even \(n\) so the resulting lattice rank is even. Give off-diagonal weights \(3\) and \(2\) to original edges and nonedges, and weights \(1,4,5\) to the anchor incidences exactly as in the earlier construction. Take even diagonal \(M\) and add \(2\chi(i)\) on original vertices, where \(0\le\chi(i)\le c\) is their common palette. With \(d\) the resulting rank, take \(M>10(d-1)+2c\). Bounding the off-diagonal quadratic part by \(5(d-1)\lVert x\rVert^2\) shows that precisely the signed axes have squared norm at most \(M+2c\). The anchor labels and diagonals recover ordinary and marked vertices. Every lattice isometry is one of the two global sign lifts \(\pm P_\pi\) of a unique color-preserving graph isomorphism \(\pi\), and both have determinant \(\operatorname{sgn}(\pi)\) because \(d\) is even. The tensor of this Gram lattice has eight integral tensor witnesses per graph isomorphism. Exactly two are determinant-one triples over an even graph isomorphism, and there are zero over an odd graph isomorphism. Prescribed vertex pins can be given fresh colors. This gives exact ordinary and even graph transport on an explicit family of integral tensors, with additional structure beyond the existing signed-basis lattice reduction. [Previous signed-basis lattice encoding](../ComplexityLensQuantumLatticeTransfers/Graphs.md)

The characteristic-zero calculation also works over any field of odd characteristic for a nondegenerate symmetric form of rank at least two. The scalars \(\epsilon,\eta\) then range over all nonzero field elements. If \(\delta=\det g\) in the prescribed bases, all three determinants are one precisely when \(\delta=1\) and \(\epsilon^N=\eta^N=1\). Indeed their third entry divided by the product of the first two is \(\delta^{-1}\). Over a field of order \(q\) this gives \(\gcd(q-1,N)^2\) determinant-one lifts over each \(g\) with \(\delta=1\), with the integral parity formula recovered over \(\mathbb F_3\).


## 2. Characteristic two has an exact shear classification and closed determinant-one counts

Let \(k\) be a field of characteristic two and \(b,b'\) nondegenerate symmetric bilinear forms of common rank \(n\ge2\). Define their spin-factor tensors by the same formula. For a linear isomorphism \(G\), call \(\mu\in k^\times\) its multiplier if \(b'(Gx,Gy)=\mu b(x,y)\).

**Theorem.** All spin-factor tensor transporters are uniquely given by \(p,q\in k^\times\), \(u\) in the target form space, and a linear isomorphism \(G\) of multiplier \(\mu=1+b'(u,u)\ne0\). For both source variables written as \((a,x)\), their formulas are
\[
\begin{aligned}
A(a,x)&=p(a,a u+Gx),\\
B(a,x)&=q(a,a u+Gx),\\
C(a,x)&=pq(\mu a+b'(Gx,u),Gx).
\end{aligned}
\]
Over a finite field \(k\) of order \(Q\) there is a canonical projection to the form isometry transporter, sending \(G\) to \(H=G/\sqrt\mu\). Put \(N=n+1\) and \(h=\gcd(Q-1,N)\). The following counts are per form isometry \(H\).

| Form type | All tensor lifts | Determinant-one lifts |
| --- | ---: | ---: |
| Alternating | \((Q-1)^2Q^n\) | \(Q^n h^2\) if \(\det H=1\), otherwise zero |
| Nonalternating | \((Q-1)^2(Q^n-Q^{n-1})\) | \(Q^{n-1}h^2\gcd((Q-1)/h,n-2)\) if \((\det H)^{-1}\in((k^\times)^N)^{n-2}\), otherwise zero |

The condition in the last column is automatic on isometric inputs whose Gram determinants have been normalized to the same value. The explicit shears are genuinely new witnesses compared with the odd-characteristic formula.

**Proof.** As above, \(D_{(a,x)}\) has rank at most two for \(a=0\). For \(a\ne0\), its lower-right block is invertible and has rank \(n\). When \(n\ge3\), the intrinsic rank-at-most-two locus is exactly the hyperplane \(a=0\). For \(n=2\), use the determinant \(a(a^2+b(x,x))\). In characteristic two, the second factor either is irreducible or is the square of a linear form. Indeed a product of independent linear forms would have a mixed term in coordinates using those two forms, whereas a sum of squares has none in every linear coordinate system. In the alternating case the determinant is \(a^3\). Otherwise \(a\) is the unique monic linear factor of odd multiplicity up to scalar. Thus contraction rank or the determinant factorization recovers the hyperplane in all stated ranks.

Write \(A(a,x)=(pa,a U+G_0x)\) and \(B(a,x)=(qa,a V+H_0x)\). Inserting pure vectors into both legs gives \(C(b(x,y),0)=(b'(G_0x,H_0y),0)\). Since \(b\) is nonzero, \(C\) preserves the scalar line. Applying the transporter to \((e,e)\) gives \(pV+qU=0\), hence \(U/p=V/q=u\) in the given characteristic. Applying it to \((e,(0,x))\) and \(((0,x),e)\) gives \(pH_0=qG_0\), so \(G=G_0/p=H_0/q\). These identities also give the full formula for \(C\), with scalar coefficient \(pq(1+b'(u,u))\). Its invertibility requires \(\mu\ne0\). Comparing the two-pure-vector equation now gives precisely the multiplier condition. Conversely expansion of the displayed formulas shows that the two vector shears on the \(ac\) term cancel and that the scalar term agrees by the multiplier condition. This proves sufficiency and uniqueness over every field in the stated characteristic.

In a finite field of characteristic two, the square map on \(k\) is bijective. Set \(s=\sqrt\mu\). Hence \(G=sH\) is equivalent to an exact form isometry \(H\). For alternating \(b'\), every \(u\) gives \(s=1\). Otherwise \(u\mapsto\sqrt{b'(u,u)}\) is a nonzero linear functional, by bilinearity, symmetry and unique square roots. For each nonzero \(s\) there are exactly \(Q^{n-1}\) vectors with \(1+b'(u,u)=s^2\). This proves the ordinary lift counts.

Writing \(\delta=\det H\), the three determinants are \(p^N s^n\delta,\ q^N s^n\delta,\ (pq)^N s^{n+2}\delta\). If they are all one, then \(s^{n-2}=\delta^{-1}\) and \(p^N=q^N=s^{-2}\); conversely these equations suffice. The order \(Q-1\) is odd, so \(s^{-2}\) is an \(N\)th power exactly when \(s\) is. The \(N\)th power subgroup has order \((Q-1)/h\). On that cyclic group, the map \(s\mapsto s^{n-2}\) has fibers of size \(\gcd((Q-1)/h,n-2)\) at every point of its image, with \(\gcd(m,0)=m\). For each admissible \(s\) there are \(h\) choices of each of \(p\) and \(q\). In the alternating case \(s=1\) gives the stated condition \(\delta=1\). Finally, \(\delta^2=\det b/\det b'\), so equal Gram determinants force \(\delta=1\) in characteristic two. This proves the table.

## 3. Polynomial recognition from a hidden integral basis

**Theorem.** For a positive integral spin-factor tensor of lattice rank \(n\ge2\), given with independent hidden unimodular bases on all three legs, one can recover an integral Gram lattice and an explicit spin-factor presentation in deterministic polynomial bit time. The same algorithm rejects every input outside the image up to integral isotopy. Thus ordinary integral tensor isomorphism restricted to this recognizable family and positive-definite integral lattice isometry are polynomial-time equivalent, with the four-element witness fiber from the first theorem. This is a two-way statement for raw tensors even when the rank is unbounded. The claim concerns ordinary tensor isomorphism. The oriented correspondence of Section 1 uses ordered spin-factor presentations.

**Recover the two intrinsic hyperplanes.** Let \(m:U\times V\to W\) be the input law and let \(N=n+1\) be the three common ranks. Consider first \(D_z=m(z,-)\), from \(V\) to \(W\). Under the promise, its determinant is a nonzero scalar multiple of \(\lambda(z)^{n-1}Q_0(z)\), where \(\lambda\) is the scalar coordinate in some spin presentation and \(Q_0\) is the real Lorentz form \(a^2-b(x,x)\) in that presentation. For \(n\ge3\), some coordinate vector \(z\) has \(D_z\) of rank greater than two since the hyperplane \(\lambda=0\) does not contain the coordinate basis. Choose such a vector. If \(D_z\) is singular, choose any coordinate vector \(y\) independent of \(z\) and find a small integer \(t\) making \(D_{z+t y}\) invertible. To justify existence in this pencil, the linear factor is nonzero at \(t=0\) and \(Q_0(z+t y)\) cannot vanish identically for independent \(z,y\). Otherwise two independent nonzero Lorentz-null vectors would be Lorentz-orthogonal. In spin coordinates that would give \(a_z a_y=b(x_z,x_y)\) with \(|a_i|^2=b(x_i,x_i)>0\), and equality in Cauchy–Schwarz would make the vectors proportional. Testing \(N+1\) distinct \(t\) values suffices for the degree-\(N\) determinant polynomial. Call the resulting invertible-contraction vector \(z_0\).

For each coordinate vector \(y\) independent of \(z_0\), form the univariate polynomial \(d_y(t)=\det D_{z_0+t y}\) by interpolation. If \(\lambda(y)\ne0\), the unique finite parameter for which the contraction has rank at most two is \(-\lambda(z_0)/\lambda(y)\). At that parameter the quadratic factor is nonzero. The vector \(z_0+t y\) is nonzero by independence and its zero scalar coordinate makes \(Q_0\) negative. The root has multiplicity precisely \(n-1\). Compute the gcd of the polynomial and its first \(n-2\) derivatives. The gcd has degree at most two, since the linear factor can contribute one root and the quadratic factor can contribute at most one further root, which is possible only at \(n=3\). Test its rational roots by contraction rank. Record \(-1/t\) for the unique root with rank at most two, or zero when no such root exists. This records \(\lambda(y)/\lambda(z_0)\) in either case. A proportional \(y\) gives the ratio directly. Clear denominators and divide out the coefficient gcd to recover a primitive integral defining functional, up to sign. Run the same procedure on the second leg.

For \(n=2\), find \(z_0\) with nonzero determinant by testing the coordinate grid \(\{0,1,2,3\}^3\). A degree-three polynomial vanishing at the whole grid would be zero by repeated univariate interpolation. For each independent \(y\), try zero and \(-1/t\) at every rational root of the cubic \(d_y(t)\) as possibilities for the ratio. Thus only a constant number of triples of possibilities occur. For each linear functional from these choices, keep it only if nonzero and if the determinant vanishes identically on its kernel. The latter test uses a constant-size grid in a rational basis of the kernel. On a true input there is exactly one possible hyperplane, since any linear equation of such a hyperplane divides the determinant, whose unique rational linear factor was proved in Section 1. Rational roots in these tests require only polynomial bit time. For cubics, for instance, clear denominators, use rational root isolation, and reconstruct each isolated root by continued fractions after refining its interval below \(1/(2D^2)\) for \(D\) the absolute leading coefficient, a bound for rational root denominators. Exact substitution tests the reconstructed candidate. For arbitrary input the algorithm rejects inconsistent root and rank patterns. On promised inputs none of these rejections occurs.

**Normalize the multiplication on the recovered integral modules.** Let \(H_U,H_V\) be the integral kernels and choose integral representatives \(e_U,e_V\) of scalar value one, using primitivity. The rational span of \(m(H_U,H_V)\) must be a line. Let \(z\) be a primitive integral generator of its saturation and put \(K=W/\mathbb Z z\). The two maps
\[
H_U\longrightarrow K,\quad x\longmapsto m(x,e_V)\bmod z,\qquad
H_V\longrightarrow K,\quad y\longmapsto m(e_U,y)\bmod z
\]
must be unimodular. These are necessary under a hidden spin presentation because the inputs \(e_U,e_V\) have original scalar coordinates \(\pm1\). Compute and verify these conditions by integer normal forms. Identify both input kernels with \(K\) via these maps. Choose a basis of \(K\) and an integral section into \(W\). By bilinearity the law in the resulting bases has the form
\[
m((a,x),(c,y))=
(kac+a f(y)+c g(x)+b_0(x,y),\; dac+a y+c x)
\]
for an integer \(k\), a vector \(d\) in \(K\), integral linear functionals \(f,g\), and a bilinear integral form \(b_0\). Require \(b_0\) to be symmetric and nondegenerate. Any genuine integral spin presentation has this property, since both quotient identifications agree with its vector coordinates up to independent overall signs.

Replace \(e_U,e_V\) by \(e_U+u,e_V+v\), and change the output section by adding \(\psi(x)z\) on the vector \(x\). The new quotient on the pair of unit slots vanishes exactly when \(v=-d-u\). The two new mixed scalar terms vanish exactly when
\[
\psi=f+b_0(u,-)=g+b_0(-,v),
\]
or equivalently \(2b_0(u,-)=g-f-b_0(d,-)\). The latter equation has a unique rational solution by nondegeneracy. Require it to be integral. The remaining scalar on the unit pair is \(k'=k+f(v)+g(u)+b_0(u,v)\). Require \(k'\in\{1,-1\}\) and require \(b_0/k'\) to be positive definite. Replace \(z\) by \(k'z\) and use the shifted inputs and section. This yields the spin tensor for \(b_0/k'\) in explicit unimodular bases.

To see that these checks accept every true spin tensor, note that each original scalar coordinate has primitive kernel. After fixing primitive defining functionals, any original unit representatives rescaled to have scalar values one differ from the chosen representatives by integral shifts. Any original compatible vector section differs from the chosen section by an integral linear functional into \(\mathbb Z z\). Those original choices solve exactly the displayed equations and make the unit-pair coefficient \(\pm1\). Thus the computed unique shifts give that same normalization. Conversely an accepted presentation can be verified directly on pairs of basis vectors, proving that rejection excludes precisely the tensors outside the promised image. Polynomial bit bounds follow from polynomial-degree determinant interpolation on polynomial-size integers, exact rational polynomial gcds and linear algebra, and integral normal forms on the resulting polynomial-bit matrices.

For an oriented query on two raw inputs, the extracted bases give a known sign offset in each of the three legs, namely the ratio of its source and target basis determinants. Transport with prescribed signs is therefore equivalent to achieving the correspondingly adjusted sign triple on the recovered spin laws. At even lattice rank this requires a lattice isometry with the product of the three adjusted signs, and there is exactly one lift per such isometry. At odd lattice rank the adjusted signs must all agree, and there are exactly four lifts per lattice isometry with that common sign.

## Relationship to the existing proof portfolio

The existing graph construction distinguishes the rank and the orientation of the shortest signed basis. The lattice-to-tensor step here starts from arbitrary positive-definite integral Gram input, including lattices without an exposed or small generating shell. The known code-to-lattice encoder composes with it in the other direction to transfer any supplied ordinary lattice witness onward to an integral tensor certificate, with the four explicit tensor lifts per lattice witness. The earlier exact graph construction also works integrally and realizes its special-linear transporters as a constant scheme. The graph application here combines the previous lattice and tensor routes using a spin tensor of the signed-basis Gram lattice. The new starting point is arbitrary positive integral Gram data, with recovery from an arbitrary hidden tensor basis. The supplement in characteristic two describes actual shear fibers, including determinant-one counts over arbitrary finite fields of characteristic two. These comparisons describe the pinned portfolio. Priority beyond that portfolio is unverified. [Code-to-lattice encoder](../NonprimeCodeToLattice/PROOF.md) · [Exact integral graph tensor transport](../ExactTensorTransporters/Integral.md) · [Top-30 register](../PortfolioTop30/Handoff20261127.md)

## 4. Perfectness is the exact field criterion in odd rank

**Corollary.** Fix an odd rank \(n\ge3\) and a field \(k\) of characteristic two. Spin-factor tensor equivalence reflects bilinear isometry for every pair of nondegenerate symmetric forms of rank \(n\) over \(k\) if and only if \(k\) is perfect.

If \(k\) is perfect, every multiplier \(\mu\) in Section 2 has a square root in \(k^\times\), and \(G/\sqrt\mu\) gives the required isometry. For the converse, if \(k\) is imperfect choose a nonsquare \(a\in k^\times\), and let \(b'\) have diagonal \((a+1,1,\ldots,1)\). This is nondegenerate since \(a\ne1\). Set \(b=a^{-1}b'\) and choose \(u=e_1\), \(G=I\). The multiplier is \(\mu=a=1+b'(u,u)\), so Section 2 gives a tensor isomorphism. A form isometry would have determinant with square \(a^{-n}\), which is impossible for nonsquare \(a\) and odd \(n\). This supplies the counterexample over every imperfect field in the stated characteristic.
