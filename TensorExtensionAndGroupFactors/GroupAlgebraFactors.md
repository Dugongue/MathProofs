# Commutative tensor factors over arbitrary modular fields

Let \(G\) be a finite \(p\)-group and \(k\) any field of characteristic \(p\).

**Theorem 1.** If \(kG\cong A\otimes_k B\) and \(B\) is commutative, there is a direct product \(G=K\times H\) with \(kK\cong A\) and \(kH\cong B\). This extends the prime-field theorem of García-Lucas, del Río and Sakurai to every field of characteristic \(p\), including imperfect fields. [Prime-field theorem](https://arxiv.org/html/2408.09036v1)

**Theorem 2.** Suppose \(G\) has class at most two and put \(Q=G/(G')^p\). If \(Q\) has at most one nonabelian factor in a directly indecomposable factorization, every tensor factorization \(kG\cong A\otimes_k B\) comes from a direct product as in Theorem 1. In particular, if \(Q\) is directly indecomposable, so are \(G\) and \(kG\) in their respective senses. The condition allows arbitrary derived exponent. In particular it treats a family with derived exponent \(p^2\) and unbounded derived rank.

## 1. Extracting central group elements with prescribed orders

Regard \(A,B\) as commuting subalgebras and write \(E=G/G'\) and \(V=E/pE\). Abelianizing the algebra gives
\[
k[E]\cong A_0\otimes B,\qquad A_0=A/([A,A]_{\mathrm{ideal}}).
\]
Indeed, the commutator ideal of a tensor product is the sum of the two extended commutator ideals. Both factors inherit the augmentation from \(kG\), and its kernels are nilpotent. Carlson–Kovács's theorem for abelian groups shows that \(A_0,B\) are each tensor products of algebras \(k[t]/(t^{m_j})\) with \(m_j\) a positive power of \(p\). Choose the corresponding augmentation-zero generators \(f_j\) in \(k[E]\), marked by side. Their tangent classes form a basis of \(V\otimes_{\mathbb F_p}k\), and \(\prod_j m_j=|E|\). For \(e\in E\), the tangent class of \(e-1\) is the image of \(e\) in \(V\). [Carlson–Kovács, Theorem 2.2](https://archives.maths.anu.edu.au/people/Kovacs/K089.pdf)

For a generator on side \(A_0\), write \(f_j=\sum_e a_e e\). Its \(m_j\)-th power is zero. In the commutative \(k[E]\), the coefficient at each group element of this power is the sum of the \(a_e^{m_j}\) over one fiber of \(e\mapsto e^{m_j}\). Frobenius is injective, so the coefficients themselves sum to zero on every fiber. Subtract a representative \(e_0\) in each nonempty support fiber to write \(f_j\) as a linear combination of differences \(e-e_0\). Its tangent is therefore in the \(k\)-span of the images of \(E[m_j]\) in \(V\), since \(ee_0^{-1}\) has order dividing \(m_j\).

For a generator on side \(B\), take the original element in \(B\subseteq Z(kG)\). Let \(\operatorname{Br}\) keep only the coefficients at \(Z(G)\) in a central group algebra element. This is a unital algebra map to \(k[Z(G)]\). In fact the coefficient at any central \(z\) in a product is a sum over pairs \(g,h\) with \(gh=z\). Conjugation by \(G\) acts on these pairs, and the summands are constant on the orbits since both factors are central. Every nontrivial orbit has size divisible by \(p\). The fixed pairs are exactly the pairs of central elements. This proves multiplicativity. Also the map \(kG\to k[E]\) agrees on \(Z(kG)\) with first applying \(\operatorname{Br}\) and then the group projection. Every noncentral conjugacy class maps to one element of \(E\), with multiplicity divisible by \(p\).

Thus \(\operatorname{Br}(f_j)\) has \(m_j\)-th power zero and maps to the image of \(f_j\) in \(k[E]\). Apply the same fiber calculation in \(k[Z(G)]\). Its tangent in \(k[E]\) is in the span of the images of \(Z(G)[m_j]\) in \(V\). This only uses injectivity of Frobenius.

For each side choose one candidate \(d_j\in E[m_j]\) giving an independent tangent basis over \(\mathbb F_p\). For side \(B\) choose it as the image of \(z_j\in Z(G)[m_j]\). The choices exist by expanding the determinant of the given tangent basis multilinearly in the candidate vectors and taking a nonzero term. The \(d_j\) generate \(E\) because they generate \(E/pE\). The resulting map \(\prod_j C_{m_j}\to E\) is surjective and is an isomorphism by the order identity. Hence \(H=\langle z_j:j\text{ on side }B\rangle\) is isomorphic to \(\prod_{j\text{ on side }B} C_{m_j}\) and maps isomorphically to the corresponding summand of \(E\). Indeed, the map from the cyclic product to \(H\) is surjective by construction and its composite into \(E\) is injective.

The projection \(G\to E\to H\) is a group retraction. Its kernel \(K\) gives \(G=K\times H\) since \(H\) is central. The chosen cyclic orders give \(B\cong kH\). To identify \(A\), use Sakurai's uniqueness of irreducible tensor factorizations of finite-dimensional split local algebras on \(A\otimes B\cong kK\otimes kH\). Here all factors are split local because they are subalgebras with restricted augmentation and nilpotent augmentation ideal. Refining the two products into irreducible tensor factors and removing the common multiset for \(B\cong kH\) gives \(A\cong kK\). This proves Theorem 1. [Sakurai, Theorem A](https://arxiv.org/html/2609.38323v1#S1)

## 2. A quotient that preserves tensor factors

Now let \(G\) have class at most two. Write \(W=G'\le Z(G)\), \(R=kG\), and let \(I\) be its commutator ideal, which is the kernel of \(R\to k[G/W]\). For \(m=p^j\), \(j\ge1\), define \(P_m(R)\) as the ideal generated by the \(m\)-th powers of elements of \(Z(R)\cap I\). Then
\[
P_m(R)=\ker(R\to k[G/W^m]).
\tag{1}
\]
Indeed each \((w-1)^m=w^m-1\) for \(w\in W\) belongs to \(P_m(R)\). For the converse, a noncentral conjugacy class has the form \(gD\), with \(D=[g,G]\) a nontrivial subgroup of \(W\). Its class sum has square zero, since \(D\) is central and its sum has square \(|D|\sum_{d\in D}d=0\). Write \(f\in Z(R)\cap I\) as a sum of its central group-element terms and its noncentral class sums. All summands are algebra-central and the noncentral class sums have zero \(m\)-th powers. The central part maps to zero in \(k[G/W]\), since every noncentral class sum already does. Grouping the central coefficients by their \(W\)-cosets writes this part as a sum of scalar multiples of \(g(w-1)\) with \(g\in Z(G)\), \(w\in W\). Taking its \(m\)-th power puts it in the ideal generated by the \(w^m-1\), proving (1).

For any tensor factorization \(R=A\otimes B\), let \(I_A,I_B\) be the factor commutator ideals. Define \(P_m(A)\) and \(P_m(B)\) by the same intrinsic formula. Then
\[
P_m(R)=P_m(A)\otimes B+A\otimes P_m(B).
\tag{2}
\]
To see this, \(Z(R)=Z(A)\otimes Z(B)\) by expanding against a vector-space basis in each factor. The kernel of the restriction of \(R\to A/I_A\otimes B/I_B\) to this center is
\[
(Z(A)\cap I_A)\otimes Z(B)+Z(A)\otimes(Z(B)\cap I_B).
\]
This follows by tensoring the respective kernel and image splittings over \(k\). Applying Frobenius in the commutative center to a sum of pure tensors in this space gives the inclusion into the right hand side of (2). Conversely \(a\otimes 1\) and \(1\otimes b\) with \(a\in Z(A)\cap I_A,\ b\in Z(B)\cap I_B\) are generators before taking powers. This gives equality and the factorization
\[
k[G/W^m]\cong (A/P_m(A))\otimes (B/P_m(B)).
\tag{3}
\]
Both factors retain their tangent spaces since \(P_m(A)\subseteq I_A^m\subseteq J_A^2\) and likewise for \(B\), where \(J_A\) is the augmentation ideal. A split local algebra with zero tangent has zero augmentation ideal by nilpotence. Thus a trivial quotient factor in (3) came from a trivial factor. Moreover, if \(B/P_m(B)\) is commutative then \(I_B\subseteq P_m(B)\subseteq I_B^m\). The ideal \(I_B\) is nilpotent, so this implies \(I_B=0\).

Set \(m=p\). The derived subgroup of \(Q=G/W^p\) has exponent dividing \(p\), so \(Q\) has central Frattini subgroup. The central-Frattini theorem identifies both factors of (3) as the algebras of direct factors of \(Q\). If at most one directly indecomposable factor of \(Q\) is nonabelian, at least one of these quotient algebras is commutative. Here the number of nonabelian factors is independent of the chosen directly indecomposable factorization by the finite-group Krull–Remak–Schmidt theorem. The same original factor is commutative by nilpotence, and Theorem 1 now applies. If \(Q\) is directly indecomposable, (3) instead forces one original factor to be trivial. The group conclusion follows either from its algebra or from the fact that each nontrivial group factor survives quotienting by the \(p\)-th powers of its derived group. [Central-Frattini theorem](https://github.com/Dugongue/MathProofs/blob/07d2d6823c44193afbe617ffba993a4bafc18426/SimpleQuasigroupsAndCircuitBounds/GroupAlgebraExtension.md)

For example, take odd \(p\), \(V_0=(\mathbb Z/p^2)^r\), \(r\ge4\), and \(W_0=\Lambda^2 V_0\). Give \(V_0\times W_0\) multiplication \((v,z)(v',z')=(v+v',z+z'+\tfrac12 v\wedge v')\). Its derived group is \(W_0\), of exponent \(p^2\). In \(G/W_0^p\) the commutator of tangent vectors in the quotient by the Frattini subgroup is the exterior product over \(\mathbb F_p\). Two nontrivial direct factors would give complementary nonzero tangent summands with zero cross commutators, which the exterior product excludes. This produces examples with \(\binom r2\) derived generators.

## Scope

Theorem 1 settles all factorizations with one commutative factor over arbitrary characteristic-\(p\) fields. Theorem 2 handles the stated quotient criterion for class-two groups. For derived exponent \(p^2\), groups for which \(G/(G')^p\) has several nonabelian directly indecomposable factors can still have both algebra factors noncommutative. Equations (1)–(3) give the first quotient and its compatibility with the decomposition, while a lift of the two nonabelian group factors in that case remains open. These are written proofs.
