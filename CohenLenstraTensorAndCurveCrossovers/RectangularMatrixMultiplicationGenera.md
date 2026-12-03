# Integral genera of rectangular matrix-multiplication tensors

Let \(K\) be a number field, \(R=\mathcal O_K\), and let \(a,b,c\) be positive integers. An isomorphism of ordered bilinear tensors uses separate linear maps on the two inputs and the output. Write \(G=\operatorname{Cl}(R)\) additively and \(d=\gcd(a,b,c)\).

The integral genus of
\[
R^{a\times b}\times R^{b\times c}\longrightarrow R^{a\times c},
\qquad (X,Y)\longmapsto XY
\]
is the set of integral tensors on free abelian groups that become isomorphic to it over \(\mathbb Q\) and over every \(\mathbb Z_\ell\), modulo integral isomorphism. This genus is in bijection with
\[
\left(G^3/\{(at,bt,ct):t\in G\}\right)/\operatorname{Aut}_{\mathbb Q}(K).
\]
The automorphisms of \(K\) act componentwise on ideal classes. The group in parentheses is \(\operatorname{Aut}_{\mathbb Q}(K)\)-equivariantly isomorphic to \(G^2\oplus G/dG\). In particular, any two triples of matrix sizes with the same greatest common divisor give equal genus cardinalities.

## Rational and local autotopisms

Let \(E\) be a finite product of fields over a field \(F\), and work with the multiplication on \(A=E^{a\times b}\), \(B=E^{b\times c}\), and \(C=E^{a\times c}\). Its centroid consists of triples of \(F\)-linear endomorphisms \((p,q,r)\) satisfying \(p(X)Y=Xq(Y)=r(XY)\). It is exactly \(E\) acting by common scalar multiplication.

Write \(E_{ij}(x)\) for an elementary matrix with indicated entry \(x\). Testing \(p(E_{ij}(x))\) against elementary matrices with first index different from \(j\) forces its support into column \(j\). The same mismatched tests force \(q(E_{jk}(y))\) into row \(j\). For matched indices, \(p(E_{ij}(x))E_{jk}(1)=E_{ij}(x)q(E_{jk}(1))\) forces the remaining support of \(p\) into entry \(ij\). Using \(x=1\) and arbitrary \(y\) forces the remaining support of \(q\) into entry \(jk\). The equality \(p(E_{ij}(x))E_{jk}(y)=r(E_{ik}(xy))\) then forces \(r(E_{ik}(z))\) into entry \(ik\), since every \(z\) can be written as \(x\cdot1\). The three entry functions satisfy \(s_{ij}(x)y=xt_{jk}(y)=w_{ik}(xy)\). Taking \(x=y=1\) shows the common value is independent of all indices. Taking \(x=1\) or \(y=1\) shows that all three functions multiply by that value.

An \(F\)-linear autotopism is a triple of invertible maps \((f,g,h)\) satisfying \(h(XY)=f(X)g(Y)\). Conjugation induces an automorphism of the centroid, hence a common \(\sigma\in\operatorname{Aut}_F(E)\). Composing with the inverse entrywise action of \(\sigma\) makes the maps \(E\)-linear. Such maps preserve the summands defined by the primitive idempotents, so it suffices to classify the \(E\)-linear autotopisms for a field \(E\).

The pairs of \(E\)-linear maps \((u,v)\) with \((uX)Y=v(XY)\) are precisely left multiplication by the same \(L\in E^{a\times a}\) on \(A,C\). Mismatched elementary matrices force \(u(E_{ij}(1))\) into column \(j\). Matched tests identify this column with column \(k\) of \(v(E_{ik}(1))\) for each \(k\), so it depends on \(i\) alone. These vectors are the columns of \(L\). In the same way, the pairs satisfying \(X(uY)=v(XY)\) are right multiplication by the same matrix in \(E^{c\times c}\) on \(B,C\).

Conjugation by any autotopism induces automorphisms of those two split full matrix algebras. Each automorphism \(\phi\) of \(E^{s\times s}\) is inner. To see this, take nonzero \(w\) in the image of \(\phi(E_{11}(1))\) on \(E^s\). The vectors \(w_i=\phi(E_{i1}(1))w\) are independent because applying \(\phi(E_{1j}(1))\) to a linear relation extracts its \(j\)-th coefficient times \(w\). In the resulting basis the \(\phi(E_{ij}(1))\) are the usual matrix units. Right multiplication uses the opposite algebra, which is also split by transpose.

Composing with an autotopism \((X,Y,Z)\mapsto(PX,YS^{-1},PZS^{-1})\) removes these inner actions. Now the first map commutes with all left multiplications, so it is \(X\mapsto XQ^{-1}\). The second map commutes with all right multiplications, so it is \(Y\mapsto DY\). Indeed, commuting with diagonal matrix units makes each row or each column an invariant summand, and commuting with the other matrix units makes all the row maps or all the column maps identical. The third map commutes with both algebras, so it is \(Z\mapsto sZ\), for \(s\ne0\). Substitution and testing elementary matrices give \(Q^{-1}D=sI_b\). Absorbing \(s\) into \(S^{-1}\) proves that the original autotopism has the form
\[
f(X)=P\sigma(X)Q^{-1},\qquad
g(Y)=Q\sigma(Y)S^{-1},\qquad
h(Z)=P\sigma(Z)S^{-1}.
\]
Conversely, these formulas preserve multiplication.

## Integral lattices and global isomorphism

For full \(R\)-lattices \(U\subset K^a,\ V\subset K^b,\ W\subset K^c\), form
\[
\operatorname{Hom}_R(V,U)\times\operatorname{Hom}_R(W,V)
\longrightarrow\operatorname{Hom}_R(W,U)
\]
by composition. Each module is free of finite rank over \(\mathbb Z\), and each tensor lies in the genus because the coordinate lattices span their spaces over \(K\) and become free over every localization at a prime of \(R\).

Conversely, use a rational isomorphism to place a tensor in the genus on three full \(\mathbb Z\)-lattices inside the three rational matrix spaces. For each rational prime \(\ell\), let \(E=K\otimes\mathbb Q_\ell\) and \(R_\ell=R\otimes\mathbb Z_\ell\). These are products of the completions \(K_{\mathfrak p}\) and their valuation rings for \(\mathfrak p\mid\ell\). A local identification with the standard tensor extends to a \(\mathbb Q_\ell\)-linear autotopism. The simultaneous entrywise automorphism \(\sigma\) preserves \(R_\ell\), as \(R_\ell\) is the integral closure of \(\mathbb Z_\ell\) in \(E\). This also covers permutations of isomorphic local field factors. Hence the three given matrix lattices at \(\ell\) are the three Hom spaces from \(P_\ell R_\ell^a,Q_\ell R_\ell^b,S_\ell R_\ell^c\). At almost all primes they are standard, and the standard coordinate lattices can be chosen.

These families patch to full lattices \(U,V,W\). Indeed a nonzero integer \(m\) puts all chosen local lattices of each corresponding rank \(u\) between \(mR_\ell^u\) and \(m^{-1}R_\ell^u\). Their submodules of \(m^{-1}R_\ell^u/mR_\ell^u\) assemble into a submodule of \(m^{-1}R^u/mR^u\) by primary decomposition of this finite module. Take its inverse image in \(m^{-1}R^u\). Forming Hom commutes with completion for these finite projective \(R\)-modules. Consequently the resulting Hom lattices agree with the original matrix lattices, as their completions match at every prime.

Suppose two coordinate triples give integrally isomorphic tensors. Absorb the rational base changes \(P,Q,S\) and the common \(\sigma\) into the first triple. The three embedded Hom lattices are now equal. At a prime \(\mathfrak p\) with uniformizer \(\pi\), use elementary divisors to express the second pair of lattices in suitable bases of the first pair, with diagonal powers \(\pi^{u_i},\pi^{v_j}\). Their Hom lattice has coordinate bounds \(u_i-v_j\). Equality with the original Hom lattice, whose coordinate bounds are zero, forces all \(u_i=v_j\). The same comparison for the other input pair gives one common local exponent across all three lattices. Outside finitely many primes the exponent is zero. Thus the second triple is \(JU,JV,JW\) for one fractional ideal \(J\). A common fractional-ideal twist also preserves the three Hom lattices, as one can check at each prime.

The Steinitz classification says that a projective \(R\)-module of fixed positive rank is determined up to isomorphism by its determinant ideal class. Such an isomorphism of full lattices extends to a \(K\)-linear isomorphism. The common twist by \(J\) changes the determinant classes by \((a[J],b[J],c[J])\). This proves the quotient. The Euclidean algorithm gives an element of \(\operatorname{GL}_3(\mathbb Z)\) sending \((a,b,c)\) to \((d,0,0)\). Its action on \(G^3\) commutes with the field automorphisms and proves the claimed decomposition.

## Classification from completed tensors alone

If rational equivalence is omitted from the definition and only equivalence over \(\mathbb R\) and all \(\mathbb Z_\ell\) is specified, the resulting set of ordinary integral classes is the disjoint union
\[
\bigsqcup_{K'}\left(\operatorname{Cl}(\mathcal O_{K'})^3/
  \{(at,bt,ct):t\in\operatorname{Cl}(\mathcal O_{K'})\}\right)/
  \operatorname{Aut}_{\mathbb Q}(K').
\]
Here \(K'\) ranges over the \(\mathbb Q\)-isomorphism classes of number fields with \(K'\otimes_{\mathbb Q}\mathbb Q_v\cong K\otimes_{\mathbb Q}\mathbb Q_v\) for every rational place \(v\). In particular the completed and rationally specified genera coincide when \(K\) is quadratic.

To prove this, let \(T\) be a tensor with the stated completed forms and let \(E\) be its rational centroid. The centroid is cut out by linear equations in the three endomorphism spaces, so it commutes with extension of scalars. It follows that \(E\) is a finite étale \(\mathbb Q\)-algebra, and its localizations at every place have the same type as \(K\). Its Dedekind zeta function is the product over its number field factors. Every finite Euler factor agrees with that of \(K\) from the local isomorphism. Since the zeta function of a number field has a simple pole at one, \(E\) has one field factor. Write \(K'=E\).

By the centroid equations, \(T\) is bilinear over \(K'\). At every place of \(K'\) it is the standard rectangular multiplication tensor, now on vector spaces over that completion. Indeed the rational or real local isomorphism carries centroid idempotents to centroid idempotents, and on each completed field factor any induced change in scalar field is absorbed by entrywise action on the standard multiplication tensor.

View \(T\) over \(K'\) as a form of rectangular multiplication. Local equivalence implies equivalence over an algebraic closure of \(K'\). Existence of invertible isomorphism matrices is expressed by polynomial equations, using an inverse for their determinant product. A local point ensures the defining ideal is proper, so the Nullstellensatz gives a geometric point. The factor-preserving autotopism group \(H\) of the standard tensor over an algebraic closure is the image of \(\operatorname{GL}_a\times\operatorname{GL}_b\times\operatorname{GL}_c\) from the base-change formulas above. Its kernel is the group of common scalar triples. For example, \(PX=XQ\) on every \(a\times b\) matrix forces \(P,Q\) to be scalar matrices with a common scalar, and the second input forces the same of \(S\). The group of automorphisms and the exact sequence are equivariant for field automorphisms.

Choosing a geometric isomorphism gives a descent cocycle in \(H\). Its triviality means \(T\) is isomorphic over \(K'\) to the standard tensor. The central exact sequence
\[
1\longrightarrow\mathbb G_m\longrightarrow
\operatorname{GL}_a\times\operatorname{GL}_b\times\operatorname{GL}_c
\longrightarrow H\longrightarrow1
\]
sends its class to a Brauer class of \(K'\). The kernel of this connecting map is trivial by Hilbert's Theorem 90 for the three general linear groups. The Brauer class is locally zero at every place because the tensor has the standard completed form. The Brauer–Hasse–Noether theorem makes it zero over \(K'\). Therefore the tensor has the standard \(K'\)-model over \(\mathbb Q\). Applying the rationally specified classification to that model proves the formula. Distinct centroid fields give distinct integral classes.

For a quadratic field, the ratio of the two rational square classes for \(K\) and \(K'\) is a square at every finite place and positive at the real place. It has even valuation everywhere and is consequently a square in \(\mathbb Q\). For arbitrary \(K\), the constraint on all local field algebras is retained in the classification.
## Quadratic fields and torsion moments

For quadratic \(K\), let \(h=|G|\), \(r=|G[2]|\), and \(N_d(K)\) be the genus cardinality for shapes of greatest common divisor \(d\). Conjugation inverts every ideal class, since \(J\bar J\) is principal. Burnside's lemma gives
\[
2N_d(K)=h^2|G[d]|+r^2|(G/dG)[2]|.
\]
For odd \(d\) the last factor is \(1\). Set \(R_d(K)=N_d(K)/N_1(K)\) and \(s=|G[d]|\). Then
\[
R_d(K)=\frac{s+(r/h)^2}{1+(r/h)^2},
\qquad 0\le s-R_d(K)\le \frac{r^2}{h},
\qquad \frac{s-1}{2}\le R_d(K)-1\le s-1.
\]
The middle inequality uses \(s\le h\). For an odd prime \(p\), the condition \(p\mid h\) gives \(s\ge p\) and \(h/r\ge p\), so \(R_p(K)\ge(p^3+1)/(p^2+1)\).

For imaginary quadratic \(K\) of fundamental discriminant \(D\), quadratic genus theory gives \(r\le 2^{\omega(|D|)}\), and Siegel's class-number lower bound gives \(h\gg_\epsilon |D|^{1/2-\epsilon}\). Thus \(r^2/h=o(1)\). Taking averages in the preceding comparison, Pagano's \(5\)-torsion theorem gives the limit \(2\) for the mean of \(R_5\) over imaginary quadratic fields ordered by \(|D|\). Davenport–Heilbronn gives the same for \(R_3\).

For either signature, Pagano's bound on the second moment of \(s=|G[3]|\) bounds the second moment of \(R_3\). The first-moment asymptotics for \(s\) are \(2\) in the imaginary family and \(4/3\) in the real family. The inequality \(R_3-1\ge (s-1)/2\) and Cauchy–Schwarz then show that a positive lower proportion in either family have \(R_3>1\), and hence \(R_3\ge14/5\) by the prime-specific bound. For the imaginary \(5\)-torsion family, \(R_5>1\) implies \(s-1\ge4\). Since the mean of \(s-1\) tends to \(1\), the lower proportion with \(R_5=1\) is at least \(3/4\).

## Forms with three free coordinate modules over the ring of integers

Keep the forms in the integral genus for which all three Hom modules are free over \(R\). This condition is intrinsic because \(R\) is recovered as the integral centroid of the Hom lattices. In detail, its rational centroid is \(K\). Each \(\lambda\in R\) acts on the three lattices. If \(\lambda\in K\) preserves the lattices, testing on the standard free local Hom modules shows \(\lambda\in R_\ell\) at every rational prime, hence \(\lambda\in R\).

Put \(v=(a,b,c)\) and \(x=([\det U],[\det V],[\det W])\in G^3\). The determinant classes of the three Hom modules are the coordinates, up to sign and order, of \(v\wedge x\) in \((\bigwedge^2\mathbb Z^3)\otimes G\). For example the determinant class of \(U\otimes V^\vee\) is \(b[\det U]-a[\det V]\) by the determinant formula for tensor products of projective modules of fixed rank. The Steinitz classification now gives the parameter group \(\ker(v\wedge-)/vG\) for the three-free-coordinate forms with \(R\)-linear isomorphisms. Changing integral coordinates to send \(v\) to \((d,0,0)\) transports the kernel and image by covariance of the exterior product. The kernel becomes \(G\oplus G[d]^2\) and the image is \(dG\) in its first factor, so the parameter group is \(G/dG\oplus G[d]^2\). The isomorphism is \(\operatorname{Aut}_{\mathbb Q}(K)\)-equivariant. The \(R\)-linear count is therefore \(|G[d]|^3\), since multiplication by \(d\) on a finite abelian group has kernel and cokernel of the same size.

In ordinary integral equivalence, take the quotient by \(\operatorname{Aut}_{\mathbb Q}(K)\) as for the full genus. For quadratic \(K\) and odd \(d\), inversion fixes just the identity in this parameter group because it is killed by \(d\). If \(B_d(K)\) is the resulting ordinary count, then
\[
B_d(K)=\frac{|G[d]|^3+1}{2}.
\]
Pagano's \(5\)-torsion theorem gives limiting mean \(2\) for \((2B_5(K)-1)^{1/3}\) over imaginary quadratic fields. The second-moment theorem for \(3\)-torsion bounds the mean of \((2B_3(K)-1)^{2/3}\) for either signature. A positive lower proportion of fields of either signature have at least \(14\) distinct classes in this three-free-coordinate genus. In the imaginary family the lower proportion with \(B_5(K)=1\) is at least \(3/4\).

## Prescribed local quadratic algebras

Fix one signature and a finite set of rational primes, and choose an étale quadratic algebra at each prescribed prime. Among quadratic fields of this signature with the given completions, a positive lower proportion have at least \(14\) distinct classes in the three-free-coordinate genus for \(d=3\). For each of those fields the classes are all equivalent modulo every integer and over \(\mathbb Q\).

The family has \(\gg X\) fields of absolute discriminant at most \(X\). To see this, choose squarefree radicands in a fixed congruence class where the prescribed local square classes are constant. At odd primes this fixes the valuation in \(\{0,1\}\) and the unit square class, and at \(2\) it fixes the valuation in \(\{0,1\}\) and odd part modulo \(8\). The Chinese remainder theorem gives these conditions simultaneously with no forced square factor. The squarefree count in the progression has a positive linear main term by Möbius inversion. For squarefree radicands the field discriminant differs from the radicand by a factor of at most \(4\).

Bhargava–Varma's Corollary 4 gives the conditional mean \(\mu=2\) in the imaginary family and \(\mu=4/3\) in the real family for \(s=|\operatorname{Cl}(K)[3]|\). Pagano's global second-moment bounds imply a bounded conditional second moment because this family has cardinality \(\gg X\). Cauchy–Schwarz yields
\[
\Pr_X(s>1)\ge\frac{(\mathbb E_X(s-1))^2}{\mathbb E_X((s-1)^2)}.
\]
The numerator tends to \((\mu-1)^2>0\) and the denominator stays bounded. For each such field, \(s\ge3\) gives \(B_3=(s^3+1)/2\ge14\). In these same families the mean of \((2B_3-1)^{1/3}\) tends to \(\mu\) and the mean of \((2B_3-1)^{2/3}\) stays bounded.

## References

- The factor-preserving matrix-multiplication isotropy is classical. [V. P. Burichenko, The isotropy group of the matrix multiplication tensor, Proposition 5](https://arxiv.org/abs/2210.16565).
- Bhargava's parameterization of projective \(2\times2\times2\) cubes via balanced ideal triples is the related rank-one case. [M. Bhargava, Higher composition laws I](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p03.pdf).
- The type of a single maximal order in a split matrix algebra is the related unital problem. [R. Coulangeon and G. Nebe, Maximal finite subgroups and minimal classes, §2](https://arxiv.org/abs/1304.2597).
- The moment inputs and Davenport–Heilbronn first moments are stated in §1 of the two preprints. [C. Pagano, The average 5-torsion in class groups of imaginary quadratic fields](https://github.com/google-deepmind/superhuman/blob/cec5818b73529a492d37c2cdc09e45d21dd368a0/cohen_lenstra/average_5_torsion.pdf). [C. Pagano, The second moment of the 3-torsion in class groups of quadratic fields is bounded](https://github.com/google-deepmind/superhuman/blob/cec5818b73529a492d37c2cdc09e45d21dd368a0/cohen_lenstra/second_moment_3_torsion.pdf).
- The conditional mean for quadratic fields satisfying finitely many prescribed local algebras is Corollary 4. [M. Bhargava and I. Varma, The mean number of 3-torsion elements in the class groups and ideal groups of quadratic orders](https://arxiv.org/abs/1401.5875).
- The rational descent uses the central connecting map for nonabelian Galois cohomology, Hilbert 90 and the injective part of Brauer–Hasse–Noether. [J. S. Milne, Class Field Theory](https://www.jmilne.org/math/CourseNotes/CFTc.pdf).
