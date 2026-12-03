# Integral genera of matrix multiplication tensors

Let \(K\) be a number field, \(R=\mathcal O_K\), \(C=\operatorname{Cl}(R)\), and \(n\ge 1\). A multiplication tensor is regarded as a bilinear map with two labelled inputs and one labelled output. An isomorphism of tensors consists of three independent changes of basis satisfying \(f(x)g(y)=h(xy)\) when both maps are multiplications. The integral genus here consists of the integral isomorphism classes in the rational orbit that have the same orbit over \(\mathbb Z_\ell\) at every rational prime \(\ell\). All tensors in the genus have three sides of dimension \([K : \mathbb Q]n^2\).

**Theorem 1.** The integral genus of the multiplication tensor of \(M_n(R)\) is parametrized by

\[
\left(C^3/\{(nt,nt,nt):t\in C\}\right)/\operatorname{Aut}_{\mathbb Q}(K).
\]

Here the last quotient means simultaneous action on the three coordinates. Before taking that quotient, the parameter group is \(C^2\times C/nC\), with coordinates \((c_0-c_1,c_1-c_2,c_1\bmod nC)\). The classes admitting a unital associative multiplication representative are precisely the image of the diagonal triples. Their parameter set is \((C/nC)/\operatorname{Aut}_{\mathbb Q}(K)\).

**Theorem 2.** If \(K\) is quadratic, the rational-orbit requirement in Theorem 1 follows from the finite local conditions together with the real local condition. The finite local conditions alone suffice for imaginary quadratic \(K\) and also for real quadratic \(K\) with odd \(n\). In these cases, testing over every finite ring \(\mathbb Z/m\mathbb Z\) is sufficient to place an arbitrary integral tensor of the required format in precisely the genus of Theorem 1.

## 1. Rational changes of basis

For associative unital rings \(A,B\), let additive bijections \(f,g,h:A\to B\) satisfy \(f(x)g(y)=h(xy)\). With \(a=f(1)\) and \(b=g(1)\), evaluations at the identity give \(a g(y)=h(y)=f(y)b\). Consequently left multiplication by \(a\) and right multiplication by \(b\) are bijections, so both elements are units. The map \(\phi(x)=a^{-1}h(x)b^{-1}\) is an additive bijection and satisfies \(\phi(x)\phi(y)=\phi(xy)\) by substitution. Thus \(f=a\phi\), \(g=\phi b\), and \(h=a\phi b\).

Apply this over \(\mathbb Q\) to \(A=B=M_n(K)\). A \(\mathbb Q\)-algebra automorphism restricts to some \(\sigma\in\operatorname{Aut}_{\mathbb Q}(K)\) on the center. After composing with entrywise \(\sigma^{-1}\), it is inner by Skolem–Noether. The three maps are therefore exactly

\[
X\mapsto S_0\sigma(X)S_1^{-1},\qquad Y\mapsto S_1\sigma(Y)S_2^{-1},\qquad Z\mapsto S_0\sigma(Z)S_2^{-1}
\]

for \(S_i\in\operatorname{GL}_n(K)\). This also holds over \(\mathbb Q_\ell\) with \(K\otimes\mathbb Q_\ell\) in place of \(K\). Indeed an automorphism permutes the central field factors up to field isomorphism, and Skolem–Noether applies in each factor after removing this action. The center automorphism preserves \(R\otimes\mathbb Z_\ell\), the integral closure of \(\mathbb Z_\ell\) in that product.

## 2. From one tensor to three projective lattices

For full \(R\)-lattices \(P_i\subset K^n\), write \(H_{ij}=\operatorname{Hom}_R(P_j,P_i)\subset M_n(K)\). Composition defines the integral tensor \(H_{01}\times H_{12}\to H_{02}\). It is rationally isomorphic to matrix multiplication. Locally, choose bases for each \(P_i\) over the product of discrete valuation rings \(R\otimes\mathbb Z_\ell\). These bases give three local tensor isomorphisms by composition and hence put the tensor in the stated genus.

Conversely, use a rational tensor isomorphism to transport an integral tensor in the genus to three full \(\mathbb Z\)-lattices \(L_{01},L_{12},L_{02}\subset M_n(K)\) on which the map is multiplication. The local tensor equivalences, after extension to \(\mathbb Q_\ell\), are the three rational maps just classified. Their images of the standard matrix lattice are \(\operatorname{Hom}(P_{j,\ell},P_{i,\ell})\) for \(P_{i,\ell}=S_{i,\ell}(R\otimes\mathbb Z_\ell)^n\). At almost all primes we may take these to be the standard lattices, because the three \(L_{ij}\) coincide locally with \(M_n(R)\) there.

These local module lattices patch to \(P_i\subset K^n\). Explicitly, choose a positive integer \(N\) such that each local lattice lies between \(NR_\ell^n\) and \(N^{-1}R_\ell^n\), where \(R_\ell=R\otimes\mathbb Z_\ell\). The prescribed subgroups of the local quotients determine one subgroup of \(N^{-1}R^n/NR^n\) by its primary decomposition. Its inverse image is the required \(R\)-lattice. Localization commutes with Hom here by finite projectivity. Two integral lattices that agree in every completion are equal, by the same argument with a common denominator. Hence \(L_{ij}=\operatorname{Hom}_R(P_j,P_i)\).

## 3. Uniqueness and the class-group quotient

Suppose two triples of lattices have identical three Hom lattices in the same matrix spaces. Work at one prime of \(R\), with discrete valuation ring \(D\). Change bases on the first triple to make it \((D^n,D^n,D^n)\). If \(Q_i\) denote the second triple, equality of any relevant Hom lattice with \(M_n(D)\) recovers its left and right multiplier orders as \(\operatorname{End}_D(Q_i)\) and \(\operatorname{End}_D(Q_j)\). To see this, choose bases of \(Q_i,Q_j\) and use that the left and right multipliers of \(M_n(D)\) inside the fraction-field matrix algebra are \(M_n(D)\), by evaluation at the identity matrix. The recovered orders are therefore all \(M_n(D)\). A full lattice stable under all matrix units has the form \(a_iD^n\). Indeed the diagonal units decompose it into coordinate ideals, and the off-diagonal units make those ideals equal. The three Hom equalities give \(a_iD=a_jD\) for adjacent indices. Thus at each prime the lattices differ by one common ideal power. Almost all these powers vanish. They patch to a single fractional ideal \(J\), and globally \(Q_i=JP_i\) for all \(i\).

Any tensor isomorphism extends rationally and has the form in §1, so the only ambiguities in the triple are independent rational changes of basis on \(K^n\), a common fractional ideal twist, and one common field automorphism. Each of these operations conversely gives equivalent tensors, since \(\operatorname{Hom}(JP_j,JP_i)=\operatorname{Hom}(P_j,P_i)\). The Steinitz classification identifies rank-\(n\) lattices up to \(R\)-module isomorphism by \(c_i=[\bigwedge_R^n P_i]\in C\). Independent changes of basis implement these isomorphisms, and twisting by \(J\) adds \(n[J]\) to each coordinate. This proves the first formula.

The composition tensor of a diagonal triple is a unital multiplication. Conversely, suppose a genus member is represented by a unital associative ring \(S\) that is free as an abelian group. By §1 its rational algebra identifies with \(M_n(K)\), and its completions identify as rings with \(M_n(R_\ell)\). In the rational algebra, the local ring isomorphisms express \(S_\ell\) as \(\operatorname{End}(P_\ell)\) for local lattices \(P_\ell\). Patch these as in §2 to obtain \(S=\operatorname{End}_R(P)\). This proves the diagonal statement.

## 4. Recovering the rational orbit from local data

Let \(T:U\times V\to W\) be any rational bilinear map with the stated finite local isomorphisms. Each of the two slice determinants is a nonzero polynomial, since both have invertible slices over a completion. Over the infinite field \(\mathbb Q\) we can therefore choose \(x\in U\) and \(y\in V\) such that \(L_x=T(x,-)\) and \(R_y=T(-,y)\) are invertible. Define a product on \(W\) by \(u*v=T(R_y^{-1}u,L_x^{-1}v)\), with identity \(e=T(x,y)\). Over any place where \(T\) is isomorphic to matrix multiplication, write \(x',y'\) for the images of the chosen slices. They are invertible matrices, since their multiplication operators are invertible. In the output coordinates the new product is \(u(e')^{-1}v\), where \(e'=x'y'\). It is isomorphic to ordinary multiplication. Associativity consequently holds over \(\mathbb Q\), and the rational algebra \(A=(W,*)\) has the prescribed local matrix algebras.

The center of \(A\) commutes with extension of scalars, being the solution of linear equations. It has dimension two, and at a finite prime where \(K\) is a field it is also a field. Such a prime exists because a rational nonsquare is a nonsquare in some \(\mathbb Q_\ell\): odd valuations detect every square class except \(-1\), which is a nonsquare at 3. At that place \(A\) is simple, so it is simple over \(\mathbb Q\). Its center \(K'\) is a quadratic field. Writing \(K=\mathbb Q(\sqrt d)\) and \(K'=\mathbb Q(\sqrt{d'})\), local center equivalence at every finite prime says that \(d/d'\) is locally a square everywhere at finite places. The same square-class test gives \(K'=K\) up to rational isomorphism.

The resulting central simple \(K\)-algebra \(A\) has degree \(n\) and splits at every finite place. If the real condition is given it also splits at every infinite place. If \(K\) is imaginary quadratic all infinite completions are complex and split automatically. If \(n\) is odd the real completions split, since a nonsplit real central simple algebra has even degree. Brauer–Hasse–Noether now gives \(A\cong M_n(K)\) and therefore rational tensor equivalence.

A local integral equivalence gives equivalence over each prime power. Conversely, solutions modulo every power of a prime give nested nonempty closed subsets of the compact product of the three \(\operatorname{GL}(\mathbb Z_\ell)\) groups: lift any invertible matrix modulo \(\ell^k\), and require the tensor equality modulo \(\ell^k\). Their intersection gives a local integral equivalence. The Chinese remainder theorem gives the equivalent formulation in terms of every \(m\).

## 5. Quadratic counts and the DeepMind transfer

For quadratic \(K\), field conjugation acts on \(C\) by inversion, since \(I\bar I\) is principal for every fractional ideal. Put \(h=|C|\), \(a=|C[2]|\), \(b_n=|C[n]|\), and \(e_n=|(C/nC)[2]|\). The two genus sizes, for the full and unital loci respectively, are

\[
G_n(K)=\frac{h^2b_n+a^2e_n}{2},\qquad U_n(K)=\frac{b_n+e_n}{2}.
\]

These are Burnside counts. Here \(|C/nC|=|C[n]|\) by the kernel and image formula for multiplication by \(n\). For odd \(n\), \(e_n=1\), and the congruence genus alone already gives these counts. The full genus sequence determines the class group of a quadratic field as an abstract finite abelian group. Indeed the unital sequence first gives \(a=U_2\) and then directly gives \(|C[n]|\) at every prime power. Using only the full sequence, first compute \(a\) and \(h\): \(G_2=a G_1\) and \(h^2=2G_1-a^2\). In general \(e_n=1\) for odd \(n\) and \(e_n=a\) for even \(n\), as follows by decomposing the finite abelian group into cyclic prime-power factors. The displayed formula then recovers \(|C[p^k]|\) at every prime power, which determines the group.

Taking the two Pagano preprint theorems as arithmetic inputs gives the following consequences.

- Over imaginary quadratic fields ordered by absolute discriminant, the average number of ordinary integral unital classes in this congruence genus, in dimensions \(50\times 50\times 50\), tends to \(3/2\).
- Over the same family the average ratio of the full dimension-50 genus to the corresponding dimension-2 genus tends to \(2\). For fixed odd \(n\), \(0\le b_n-G_n/G_1=(b_n-1)a^2/(h^2+a^2)\le a^2/h\). In the imaginary family this tends to zero by quadratic genus theory \(a\le 2^{\omega(D)}\) and Siegel's class-number lower bound \(h\gg_\epsilon |D|^{1/2-\epsilon}\). Therefore for \(n=5\) the genus ratio has the same limiting mean as the 5-torsion.
- Over each sign of quadratic discriminant, the 18-dimensional unital genus sizes and the ratios \(G_3/G_1\) have bounded second moments. This follows from \(U_3\le b_3\), \(G_3/G_1\le b_3\), and Pagano's bound. The preprint's positive-proportion consequence for \(3\mid h\) implies a positive proportion with at least two unital classes and a strict increase in full genus size from \(n=1\) to \(n=3\).

## Sources and scope

The diagonal classification with the center fixed is the classical type-number calculation for split maximal orders. The theorem above uses three independent lattice coordinates and classifies the full tensor genus. Bhargava's ideal triples describe the closest classical quadratic construction at \(n=1\). The arithmetic-statistics transfers use the two current preprints as inputs. The exact tensor classification itself is unconditional and has a written proof. The accompanying [Lean file](UnitalIsotopy.lean) verifies the unital isotopy normal form from §1.

- [Coulangeon and Nebe, *Maximal finite subgroups and minimal classes*, Section 2](https://arxiv.org/abs/1304.2597)
- [Bhargava, *Higher composition laws I*](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p03.pdf)
- [Milne, *Algebraic Number Theory*](https://www.math.mcgill.ca/~darmon/courses/19-20/cft/refs/milne.pdf)
- [Voight, *Quaternion Algebras*, global and local Brauer groups](https://doi.org/10.1007/978-3-030-56694-4_14)
- [Pagano, *The average 5-torsion in class groups of imaginary quadratic fields*, Theorem 1.1](https://github.com/google-deepmind/superhuman/blob/cec5818b73529a492d37c2cdc09e45d21dd368a0/cohen_lenstra/average_5_torsion.pdf)
- [Pagano, *The second moment of the 3-torsion in class groups of quadratic fields is bounded*, Theorem 1.1 and Corollary 1.2](https://github.com/google-deepmind/superhuman/blob/cec5818b73529a492d37c2cdc09e45d21dd368a0/cohen_lenstra/second_moment_3_torsion.pdf)
