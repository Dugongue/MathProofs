import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.Algebra.Polynomial.Degree.Domain
import Mathlib.Tactic.Ring

/-!
# Quadratic precision is necessary for reconstructing two-step algebras

Fix a prime power \(q\). Algebras are finite-dimensional commutative associative \(\mathbb F_q\)-algebras, with no unit stipulated, in which all triple products vanish. Let \(k_q(d)\) be the least integer \(k\) for which equality, modulo \(q^k\), of the homomorphism counts on all such probes forces two targets of dimensions at most \(d\) to be isomorphic. Then
\[
 k_q(d)=\Theta(d^2).
\]
More precisely, for every sufficiently large \(n\) and every \(a\ge0\), there are two nonisomorphic targets of dimension \(d=2n+2+a\) whose counts agree modulo \(q^{n(a+2)}\) on all probes. Their exact counts agree on every probe \(X\) with \(\dim(X/X^2)<n\). In odd characteristic the first number of probe generators distinguishing them exactly is \(n\).

## The target pair

Let \(K=\mathbb F_{q^n}\) and choose \(\alpha,\beta\in K\) of degree \(n\) over \(\mathbb F_q\), with \(\beta\) outside the \(\operatorname{PGL}_2(\mathbb F_q)\)-orbit of the Frobenius orbit of \(\alpha\). For all sufficiently large \(n\) this is possible. Indeed the number of elements of degree \(n\) is at least \(q^n-\sum_{j=1}^{\lfloor n/2\rfloor}q^j\), whereas one combined orbit has at most \(n|\operatorname{PGL}_2(\mathbb F_q)|\) elements.

For \(\gamma\in\{\alpha,\beta\}\), put \(A_\gamma=K^2\oplus W\oplus Z\) as a vector space over \(\mathbb F_q\), where \(W=\mathbb F_q^2\) and \(Z=\mathbb F_q^a\). Let \(W\oplus Z\) annihilate every element. The product of \((x,y),(x',y')\in K^2\) is
\[
  \big(\operatorname{Tr}(xy'+x'y),\operatorname{Tr}(\gamma(xy'+x'y))\big)\in W,
\]
where the trace is from \(K\) to \(\mathbb F_q\). This product is commutative and every triple product vanishes. The trace pairing is nondegenerate, so the first coordinate alone shows that the annihilator is \(W\oplus Z\). The two trace functionals on \(K\) used above are independent because \(\gamma\notin\mathbb F_q\); choosing \(x=1,y=0,x'=0\) therefore shows that \(A_\gamma^2=W\).

An algebra isomorphism induces an invertible change of basis on the quotient by the annihilator and an invertible change of the two coordinates of \(A_\gamma^2\). The resulting two-dimensional pencils of symmetric bilinear forms on \(K^2\) must be congruent after that change of the pencil coordinates. In a fixed basis of \(K\), the pencil for \(A_\gamma\) is a block matrix with zero diagonal blocks and trace form \((u,v)\mapsto\operatorname{Tr}((s+t\gamma)uv)\) on the off-diagonal blocks. Its determinant is a nonzero constant times \(\operatorname{Norm}_{K/\mathbb F_q}(s+t\gamma)^2\). In particular its projective zero set consists of the points \([-\gamma^{q^j}:1]\), for \(0\le j<n\). Congruence only scales the determinant by a nonzero constant, and changing the pencil coordinates acts projectively on its roots. The choices of \(\alpha,\beta\) make congruence impossible.

## What low-generator probes can detect

Write \(U=X/X^2\), \(u=\dim U\), and let \(L\) be the kernel of the surjective multiplication map \(\operatorname{Sym}^2U\to X^2\). Choose a splitting of \(X\to U\) as vector spaces. A homomorphism into \(A_\gamma\) has to map \(X^2\) into \(W\). Its assignments of \(U\) into the quotient \(K^2\) determine that part of the homomorphism uniquely, provided the assigned products vanish on \(L\). For each such assignment there are independently \(q^{u(a+2)}\) choices of the annihilator coordinates of \(U\). Thus
\[
 |\operatorname{Hom}(X,A_\gamma)|=q^{u(a+2)}N_\gamma,
\]
where \(N_\gamma\) counts assignments of \(u\) pairs \((x_i,y_i)\in K^2\) satisfying the two trace equations for each basis relation of \(L\).

Let \(\lambda=\dim L\). Impose all those relations using orthogonality of a nontrivial additive character of \(\mathbb F_q\), then expand the \(2\lambda\) sums over \(\mathbb F_q\). Each choice of the dual coefficients gives a pair of \(u\times u\) matrices \(C,D\) over \(\mathbb F_q\). The term before the common normalization \(q^{-2\lambda}\) is
\[
 \sum_{\boldsymbol{x},\boldsymbol{y}\in K^u}
 \psi\!\left(\operatorname{Tr}(\boldsymbol{x}^{\mathsf T}(C+\gamma D)\boldsymbol{y})\right)
 =
 q^{n(2u-\operatorname{rank}_K(C+\gamma D))}.
\]
For fixed \(\boldsymbol y\), the inner character sum over \(\boldsymbol x\) is zero unless \((C+\gamma D)\boldsymbol y=0\), when it is \(q^{nu}\). The available matrices \(C,D\) and their indexing by dual coefficients do not depend on \(\gamma\).

If \(u<n\), each minor of \(C+zD\) is a polynomial in \(z\) of degree at most \(u<n\). A nonzero polynomial of that degree vanishes at neither \(\alpha\) nor \(\beta\). Thus every pair of corresponding ranks agrees, and so do the two exact homomorphism counts. If \(u\ge n\), both counts are divisible by \(q^{n(a+2)}\) by the independent annihilator factor. This establishes the simultaneous congruence on every probe.

## An exact witness at \(n\) generators in odd characteristic

Assume \(q\) is odd. For \(u=n\) the map from quadratic relations in \(\operatorname{Sym}^2 U\) to the symmetric matrices occurring in the character exponent is a linear isomorphism. An off-diagonal monomial \(e_i e_j\) gives the two entries \(ij,ji\) of the matrix, and a diagonal monomial gives \(2\) in its diagonal entry.

Use the fixed trace Gram matrix \(G\) of \(K\), and let \(T_\alpha\) denote multiplication by \(\alpha\). Choose the relations \(L\) corresponding to the span of \(C=-GT_\alpha\) and \(D=G\), both symmetric. Take the probe \(X=U\oplus(\operatorname{Sym}^2 U/L)\) with its tautological multiplication and with the second summand annihilating everything. Its quotient by \(X^2\) has dimension \(n\). The character sums run over all ordered pairs \(C',D'\) in \(\operatorname{span}(C,D)\).

For \(\gamma=\beta\), every nonzero pair \((C',D')\) yields rank \(n\) for \(C'+\beta D'\). In fact if the \(2\times2\) coefficient matrix of the pair is singular, the nonzero result is a scalar multiple of a pencil member at an \(\mathbb F_q\)-point, where the pencil is invertible. If it is nonsingular, the projective parameter is a fractional linear transformation of \(\beta\) over \(\mathbb F_q\), and cannot be a root of the characteristic polynomial of \(T_\alpha\). The degree of \(\beta\) also ensures that a coefficient vanishes only when its two \(\mathbb F_q\) components vanish, so the zero pair is the only pair whose entire coefficient vector could be zero. For \(\gamma=\alpha\), the pair \(C,D\) gives the singular matrix \(G(\alpha I-T_\alpha)\). No other nonzero pair can have rank greater than \(n\), and the zero pair contributes equally for both targets. All corresponding character sums for \(\alpha\) are therefore at least those for \(\beta\), with strict inequality for this pair. This gives a separating probe at \(n\).

## Comparison with the reconstruction upper bound

For dimensions at most \(d\), equality of counts modulo \(q^k\) for all probes of dimension at most \(d\) implies equality of injective homomorphism counts for these probes. Induct on source dimension, using
\[
 |\operatorname{Hom}(X,A)|=\sum_{I\lhd X}|\operatorname{Inj}(X/I,A)|
\]
and subtracting all the terms with \(I\ne 0\). If \(A,B\) are nonisomorphic and \(A\) has at least the dimension of \(B\), then \(\operatorname{Inj}(A,B)=\varnothing\) and \(|\operatorname{Inj}(A,A)|=|\operatorname{Aut}(A)|\). The latter divides \(|\operatorname{GL}_{\dim A}(\mathbb F_q)|\) by the subgroup theorem. In characteristic \(p\) with \(q=p^f\), the valuation of this general linear group order is \(f\dim(A)(\dim(A)-1)/2\), by counting ordered bases. Taking \(k=1+d(d-1)/2\) detects the difference and proves the upper bound.

For the lower bound take \(n=\lfloor d/4\rfloor\) and \(a=d-2n-2\) for sufficiently large \(d\). Then \(k_q(d)\ge n(d-2n)+1=d^2/8-O(1)\). The argument applies also in characteristic two; the exact first-generator assertion above uses odd characteristic. The pencil computes which ranks are available to the probe, and the annihilator enlarges the precision required once a probe has enough generators. A linear precision bound is therefore impossible.


## The stronger cutoff in characteristic two

In characteristic two the product of any element with itself is zero in these targets. The relation matrices \(C,D\) in the character argument are alternating: the diagonal monomials contribute zero and each off-diagonal monomial contributes two symmetric entries. The rank of an alternating matrix is the largest order of a nonsingular principal submatrix. Indeed a nonzero entry gives an invertible principal \(2\times2\) block; take its alternating Schur complement and use induction, adjoining the pivot block to each resulting principal minor. Nonsingularity of an alternating principal matrix of order \(2j\) is detected by its Pfaffian, since the determinant is the square of the Pfaffian, including by reduction to characteristic two. Each principal Pfaffian of \(C+zD\) has degree at most \(\lfloor u/2\rfloor\). Consequently the ranks agree for all probes with \(u<2n\), and the divisibility argument gives equality modulo \(q^{2n(a+2)}\) on all probes. This raises the lower bound to \(d^2/4-O(1)\) in characteristic two.

There is an exact distinguishing probe at \(u=2n\). Use the relation matrices with off-diagonal blocks \(C=-GT_\alpha\) and \(D=G\) from the odd-characteristic witness, replacing each symmetric matrix \(E\) by its alternating block matrix \(\begin{pmatrix}0&E\\E&0\end{pmatrix}\). These are in the image of the relation-matrix map because every alternating matrix is realized by off-diagonal monomials. The zero pair again agrees, every nonzero pair has full rank for \(\beta\), and the specified pair has strictly lower rank for \(\alpha\); the block construction doubles the corresponding pencil ranks. The same strict comparison of positive character sums proves the claim.
-/

/-!
# Polynomial comparison after removing the annihilator factor

Over a fixed finite field of odd characteristic, fix a bound \(b\) on \(\dim A^2\). Comparing
\[
\frac{C_A(X)}{q^{\dim(X/X^2)\dim\operatorname{Ann} A}}\pmod p
\]
on every probe \(X\) is in deterministic polynomial time for targets in this class. In particular, this answers the bounded-annihilator version over \(\mathbb F_3\), since \(A^2\subseteq\operatorname{Ann} A\). The algorithm instead works on square relations and can use output width \(b\) as a parameter, with running time \(q^{O(b^2)}\operatorname{poly}(L)\) for fixed \(q\). This addresses the normalized comparison, even though evaluating an individual normalized count can be modular-counting complete.

### A uniquely determined relation object

Write \(Q=(V,K)\) for a vector space with \(K\le\operatorname{Sym}^2 V\). A map \(F:Q\to Q'\) is linear and satisfies \(\operatorname{Sym}^2 F(K)\subseteq K'\). The output space is \(W=\operatorname{Sym}^2 V/K\); its dimension is the output width. Such an object is available as a source by taking the algebra \(V\oplus W\), with \(W\) annihilating everything and products on \(V\) given by the quotient map. For the normalized target \(A\), take \(V=A/\operatorname{Ann} A\) and \(K=\ker\mu_A\). For a probe use \(V_X=X/X^2\) and \(K_X=\ker(\operatorname{Sym}^2 V_X\to X^2)\). Each relation map determines its action on \(X^2\) uniquely by taking products. The remaining choices are arbitrary lifts of the map on \(V_X\) through \(A\to A/\operatorname{Ann} A\), giving exactly the divided-out factor.

An order-\(p\) automorphism \(g\) of \(Q\) acts on incoming maps by postcomposition. The surviving count modulo \(p\) is the fixed-map count, which is the count into
\[
\left(V^g,\ K\cap\operatorname{Sym}^2 V^g\right).
\]
Restriction weakly decreases output width and strictly decreases dimension. Iterating produces a relation object whose automorphism group has order prime to \(p\).

Any two objects of order-prime-to-\(p\) automorphism groups with the same incoming counts modulo \(p\) are isomorphic. To prove this, partition linear maps by their kernel \(J\le V\) and give \(V/J\) the relation subspace \(\operatorname{Sym}^2\pi(K)\), with \(\pi:V\to V/J\). Subtract all nonzero-kernel terms by induction on dimension to recover the number of injective relation maps modulo \(p\). A self injection is automatically an automorphism, because its map on the relation subspace is an inclusion of equal dimension. The self injection count is therefore nonzero modulo \(p\), forcing injective maps both ways between any two objects with the same counts. Their dimensions and relation dimensions coincide, so either injection is an isomorphism. This proves uniqueness of the terminal relation object, and shows that comparing terminal objects suffices. This fixed-space argument is the linear counterpart of the graph operation that replaces a target by the fixed points of an automorphism of order \(p\).

### Computing the reduction at bounded output width

Represent \(Q\) by its symmetric product \(\mu:V\times V\to W\), which spans \(W\). If the tuple has nonzero common radical \(R\), adding an arbitrary map from the input space to \(R\) freely preserves its relation-map conditions. Then every nonzero source has count zero modulo \(p\), and \(Q\) has the profile of the one-dimensional zero-product relation object. That object has automorphism group \(\mathbb F_q^\times\), of order prime to \(p\). The zero vector-space relation object has one incoming map from each source, so it has a different profile. In particular an original algebra whose entire product is zero has zero normalized target space and constant normalized count one. From now on assume the common radical is zero.

The automorphism group \(G\) acts on \(W\). Its kernel \(H\) consists of those transformations on \(V\) that preserve every component of \(\mu\). If \(p\) divides \(|H|\), an order-\(p\) element \(g\in H\) exists. The restriction to \(V^g\) then has a nonzero common radical. Indeed \(V^g\cap\operatorname{im}(g-1)\ne0\) by nontrivial unipotence. For \(x\in V^g\) and any \(y\in V\), all component forms \(B_i\) satisfy \(B_i((g-1)y,x)=0\), since \(B_i\) is preserved by \(g\). Thus in this case the original profile is already the invisible one just described.

One can test \(p\mid |H|\) without computing \(H\) by enumeration. Find the adjoint algebra
\[
E=\{(s,t)\in\operatorname{End}V\times(\operatorname{End}V)^{\mathrm{op}}:
          B_i(sx,y)=B_i(x,ty)\text{ for every }i,x,y\}.
\]
Linear equations compute its basis and multiplication, and \((s,t)^*=(t,s)\) is its involution. The simultaneous isometry group \(H\) is \(U(E,*)\), by \(g\mapsto(g,g^{-1})\). Write \(J\) for the Jacobson radical. Reduction to \(E/J\) gives a surjection on these unitary groups. For a lift \(x\) of a unitary element, \(x^*x\) lies in \(1+J\). Its order is a power of the odd prime \(p\), so take an inverse square root within its own cyclic subgroup and multiply \(x\) on the right by it. This produces a unitary lift. The kernel is in bijection with \(J^-=\{z\in J:z^*=-z\}\) via \(z\mapsto(1-z)(1+z)^{-1}\), with inverse \(u\mapsto(1-u)(1+u)^{-1}\). Therefore \(p\) divides \(|H|\) precisely when \(J^-\ne0\) or the semisimple unitary group has order divisible by \(p\).

Computing the radical, the simple factors of \(E/J\), and their involution types uses the effective adjoint-algebra decomposition for simultaneous isometries over finite fields. A pair of exchanged factors gives a general linear group, and a single stable factor gives an orthogonal, symplectic, or unitary group. The classical order formulas detect their characteristic-prime divisibility from the factor types and dimensions. In positive dimension, the general linear and unitary types have nontrivial characteristic-prime part exactly in degrees at least two, the orthogonal type exactly in dimensions at least three, and the symplectic type always. Theorem 18 gives deterministic polynomial time when the characteristic is fixed, including forward and inverse access to the split quotient. Proposition 21 determines the field involution and its matrix form and hence the classical type. [Ivanyos–Qiao, Theorem 18 and Proposition 21](https://arxiv.org/abs/1708.03495)

If \(H\) is of order prime to \(p\), enumerate \(\operatorname{GL}(W)\). For each \(h\), check whether the pencil \((B_i)\) is simultaneously congruent to its recombination by \(h\) and recover a congruence if so. The constructive simultaneous-isometry algorithm for ordered tuples is deterministic polynomial time for fixed characteristic (Ivanyos–Qiao, Theorem 7(1)), so enumeration costs \(q^{O(b^2)}\) times a polynomial. If the image group has an element \(h\) of order \(p\), use its lift \(g\). A prime-to-\(p\) exponent divisible by all \(q^i-1\) for \(1\le i\le\dim V\) kills every semisimple eigenvalue. Raising \(g\) to that exponent yields a nonidentity \(p\)-element, whose order is \(p\) since its \(p\)-th power belongs to \(H\). Restrict to its fixed space and repeat the procedure. When there is no such \(h\), \(G\) itself has order prime to \(p\), so the current object is terminal. There are at most \(\dim V\) strict dimension decreases. Compare the terminal objects by the same enumeration and simultaneous congruence test. This completes the algorithm.
-/

/-!
# Tensor isomorphism from relative homotopy counts in dimension three

Fix an odd prime \(p\). For every finite commutative \(\mathbb F_p\)-algebra \(A\) with zero triple products, there is a polynomial-size simply connected finite simplicial target \(Y_A\) with a fixed \(S^2\) prescription. On this family the following are equivalent: algebra isomorphism, equivalence of marked 3-types, and equality of relative homotopy counts on every marked source of dimension at most three. The last problem is TI-complete on this family of explicit simplicial targets. For equal-dimensional algebras, all counts agree through dimension two. Existence through dimension three is polynomial-time and independent of the algebra, including its dimension.

## The target and its count

Let \(R=\mathbb F_p1\oplus A\) be the unitalization, let \(d=\dim R\), and let \(W_A\) be the homotopy fibre of \(K(R,2)\to K(R,4)\) representing \(z\mapsto\mu_*(z\smile z)\), with \(\mu\) the multiplication of \(R\). Coefficients in \(K(R,i)\) use the additive group. Mark the class \(1\) on \(S^2\); its upper lift is unique up to homotopy over that lower class.

Every lower class extending the mark lifts on a source of dimension at most three, since the relative obstruction in degree four vanishes. The lower class exists precisely when \(H^2(X;\mathbb F_p)\to H^2(S^2;\mathbb F_p)\) is onto, by tensoring the restriction map with \(R\). In dimension at most two the cylinder also sees only lower classes; a linear isomorphism of equal-dimensional coefficient spaces taking unit to unit identifies these counts.

Over a fixed representative of a lower class \(z\), the lifts up to homotopy over that representative form a torsor on \(H^3(X,S^2;R)\). Lower relative loops, with classes \(u\in H^1(X,S^2;R)\), translate it by \(2\mu_*(z\smile u)\), the coefficient of the circle generator \(t\) in the obstruction of \(z+ut\). This absolute product determines the relative class since degree-two restriction to \(S^2\) is onto whenever a lower class exists. Thus \(H^3(X,S^2;R)\to H^3(X;R)\) is then an isomorphism. Orbits give the relative homotopy count. The count in dimension three is in \(\#P\) from the explicit presentation: guess the coordinate vector of a lower affine class and a vector in a linear complement to the image of its loop action.

## A matrix compiler in dimension three

Wedge a 2-sphere per label, the 2-sphere marked by the unit, and one circle per matrix column. For a term \(c z_i\) in column \(j\) of a desired row, use \(c\) times the top attaching map of \(S^2_i\times S^1_j\). Attach one 3-cell per row along the sum of those maps. All cellular boundaries are zero, so the lower labels and loop coefficients are free and the top group has one copy of \(R\) per row. The pairing on a product cell multiplies the sphere and circle labels. On a combined cell the pairing is their signed sum, by adding the characteristic relative homotopy classes of the product cells and applying the relative Hurewicz map. The result is the loop matrix specified by the row, up to the invertible factor \(2\). If the matrix \(M(z)\) has \(r\) rows, a label assignment contributes \(p^{dr-\operatorname{rank}_{\mathbb F_p}M(z)}\).

For bounded row length use fixed simplicial templates, including patterns with coincident slots, with each attaching map approximated simplicially by subdividing its domain. A dimension-preserving cylinder is the order complex of the disjoint union of the two face posets with added relations \(q\le s\) if \(q\) is in the image face of \(s\). Its ends are the barycentric subdivisions, its retraction to the bottom fixes the bottom, and a mixed chain has dimension at most one more than the dimension of the attaching domain. Cone the top and glue all the templates along the bottom wedge. This gives a polynomial-size simplicial source and retains the marked triangulation.

## Recovering an algebra count from one count in dimension three

For an algebra probe \(P\) with basis \(b_1,\ldots,b_m\) and structure constants \(c_{ij\ell}\), maps \(P\to A\) are exactly assignments in \(R\) satisfying \(x_i x_j=\sum_\ell c_{ij\ell} x_\ell\). This equation makes the map multiplicative into \(R\), and its image belongs to \(A\) because each basis element is nilpotent. Make a block
\[
 \begin{pmatrix}1&x_j\\x_i&\sum_\ell c_{ij\ell}x_\ell\end{pmatrix}
\]
for each equation. Bound the row length by using running-sum auxiliary labels, checking each auxiliary equation by a block with unit and that linear difference on its diagonal. All auxiliary labels are uniquely determined in a valid assignment. Over \(R\) invertible row and column operations take the original block to the diagonal with \(1\) and the discrepancy. Multiplication by a nonzero element has positive field rank since it sends \(1\) to that element. Each block therefore has nullity at most \(d\), with equality exactly when its equation holds.

Let \(s\) be the number of blocks and \(m'\) the number of free labels including auxiliaries. Repeat the matrix \(t=dm'+1\) times with the same labels and independent rows and columns. The resulting count \(C\) satisfies
\[
 \left\lfloor C/p^{tds}\right\rfloor=|\operatorname{Hom}(P,A)|.
\]
Valid assignments contribute \(p^{tds}\) each. Invalid assignments contribute in total at most \(p^{dm'+t(ds-1)}<p^{tds}\). The compiler and divisor have polynomial bit complexity.

An algebra isomorphism induces a marked type equivalence and hence equality on all probes. Conversely equality on the marked wedge of two 2-spheres forces equal \(d\). At equal \(d\) the compiler has the same source and divisor, which implies equality on all algebra homomorphism counts. Kernel-quotient induction gives equality on all injective counts, and testing the larger target as a probe gives isomorphism.


## Polynomial-size simplicial targets and their inverse encoding

Take a wedge \(M\) of \(d\) copies of the Moore space obtained from a 2-sphere by a degree \(p\) 3-cell. Its second homotopy group is the additive space \(R\), and \(H_3(M;\mathbb Z)=H_4(M;\mathbb Z)=0\). Whitehead's exact sequence gives \(\pi_3(M)=\Gamma(R)\), the universal quadratic group. For odd \(p\), this is an \(\mathbb F_p\)-space with basis given by the Hopf maps into the individual basis spheres and the cross Whitehead products between distinct basis spheres. This follows from \(\Gamma(\mathbb Z/p)=\mathbb Z/p\) and the direct-sum formula with cross term the tensor product.

The map \(M\to K(R,2)\) determined by the basis lifts to \(W_A\) by dimension. Its map on \(\pi_3\) sends the Hopf generator indexed by \(i\) to \(e_i^2\) and the cross Whitehead generator indexed by \(i,j\) to \(2 e_i e_j\), with coherent orientations. To see the values, use the obstruction on the Hopf cell of \(\mathbb{CP}^2\) and on the top product cell of \(S^2\times S^2\). Since the first basis element is \(1\), the map is onto. Attach one 4-cell for each basis vector of its kernel, along the corresponding signed sum of the fixed Hopf and Whitehead maps. The lift extends over these cells, giving a comparison map \(Y_A\to W_A\) inducing isomorphisms on \(\pi_i\) for \(i\le3\) and surjecting on \(\pi_4\), which is zero in \(W_A\). The comparison preserves all marked relative counts in dimension at most three. There are \(O(d^2)\) cells, each using at most \(O(d^2)\) bounded-coefficient terms for fixed \(p\). A signed sum is realized by pinching one sphere onto a wedge with one fixed template per summand, with size linear in the number of terms. The mapping cylinders and cones described above give a polynomial-size simplicial model with a fixed triangulation of the unit sphere, and the unit sphere itself supplies the mark. [Whitehead's exact sequence](https://pi.math.cornell.edu/~hatcher/AT/ATch5.pdf)

Conversely \(R\) can be recovered in polynomial time from the finite simplicial target with its mark on this family, without a stored multiplication table. Compute
\[
 J=\ker\!\left(\operatorname{Sym}^2 H^2(Y_A;\mathbb F_p)\xrightarrow{\smile}H^4(Y_A;\mathbb F_p)\right).
\]
The map \(Y_A\to W_A\) is 4-connected, so it induces an isomorphism in degree two and an injection on degree-four cohomology. Thus this kernel is the same as for \(W_A\). The symmetric cup monomials identify \(\operatorname{Sym}^2 H^2(K(R,2);\mathbb F_p)\) with \(H^4(K(R,2);\mathbb F_p)\). This can be seen from \(H_3(K(R,2);\mathbb Z)=0,\ H_4(K(R,2);\mathbb Z)=\Gamma(R)\): evaluation on the Hopf and cross generators is the cup-square and polarization pairing. In the Serre spectral sequence for \(W_A\to K(R,2)\), the only differential into that degree-four base group is the transgression from \(H^3(K(R,3);\mathbb F_p)=R^*\). It is the map sending each functional to its composite with the cup-square invariant. Therefore \(J\) is the space of quadratic forms \(x\mapsto f(x^2)\) for \(f\in R^*\).

Use \(V=H^2(Y_A;\mathbb F_p)^*\) and the element \(e\) in \(V\) determined by restriction to the marked sphere. For \(x,y\in V\), let \(b(x,y)\in J^*\) send each quadratic form to its polarized value at \(x,y\), divided by \(2\). Evaluation \(b(e,-)\) is an isomorphism, since under the given comparison it is multiplication by the unit. Hence \((b(e,-))^{-1}b(x,y)\) recovers the multiplication on \(V\). Cup products, kernels, and this inverse are computed by linear algebra on the supplied simplicial complex. Recover \(A\) as the nilpotent ideal, for example as the kernel of \(x\mapsto x^p\), a linear map because \(p\ge3\) and the ring is commutative. This yields reductions both ways between comparison for the explicit family and algebra isomorphism. [TI-completeness of the algebra class, Grochow and Qiao, Corollary 8.5](https://arxiv.org/html/1907.00309#S8)

## An unscaled count in dimension four

For the full 3-type \(W_A\), start with the wedge of 2-spheres for labels and the unit mark. Attach one 4-cell per multiplicative equation along \([\iota_i,\iota_j]-\sum_\ell c_{ij\ell}[\iota_0,\iota_\ell]\). Evaluation of the obstruction is twice the equation, by the product-cell pairing, including diagonal terms obtained by folding the axes. The pair has no cohomology in degrees one and three, so each valid lower class gives exactly one relative homotopy class. This can use the same bounded templates and auxiliary rows. A finite approximation sufficiently connected to preserve four-dimensional counts realizes these unscaled probes. Accordingly the modular precision statements for the algebra counts apply verbatim on this distinguished family of four-dimensional probes. The three-dimensional compiler above certifies exact comparison by division.
-/

/-!
# Quadratic precision loss on all three-dimensional topological probes

For every fixed odd prime \(p\) there are pairs of inequivalent marked 3-types with \(\pi_2\) of dimension \(d\) over \(\mathbb F_p\) whose exact relative counts differ on some three-dimensional source, yet agree modulo \(p^{d^2/16-O(d)}\) on every such source. Both types are realized by polynomial-size finite simply connected simplicial targets with one marked \(S^2\).

Use trace-pencil algebras \(A_\gamma\) for degree-\(n\) parameters \(\gamma=\alpha,\beta\) in different projective Frobenius orbits, with no spare annihilator directions. Thus \(A_\gamma=V\oplus W\), where \(V=\mathbb F_{p^n}^2\), \(W=\mathbb F_p^2\), and multiplication uses the two hyperbolic trace forms. Unitalize to \(R_\gamma=\mathbb F_p1\oplus V\oplus W\), form the marked cup-square 3-type \(W_{A_\gamma}\), and take its product with \(K(\mathbb F_p^a,2)\), marked zero in the extra factor. Exact counts still distinguish the pair: the added count on every source permitting a lower class is a known common positive factor, and the three-dimensional reconstruction theorem supplies a separating source with nonzero count. In particular the marked 3-types are inequivalent. The extra factor admits a polynomial-size finite approximation through dimension three by the same Moore-space construction with all generators of the third homotopy group killed. A triangulated product of the two finite approximations has polynomial size, since there are just two factors of fixed dimension.

For a marked pair \((X,S^2)\) of dimension at most three, if no lower class extends then both counts are zero. Otherwise put \(L=H^2(X,S^2;\mathbb F_p)\), \(E=H^1(X,S^2;\mathbb F_p)\), \(C=H^3(X,S^2;\mathbb F_p)\), and \(\ell=\dim L\). Use the natural identifications of \(L\) with the kernel of degree-two restriction and of \(E,C\) with their respective absolute groups. The relative count for the active factor equals the number of pairs of a lower class \(z\) and a lower loop \(u\) with \(zu=0\) in \(C\otimes R_\gamma\), multiplied by the common rational factor
\[
 p^{\dim(R_\gamma)(\dim C-\dim E)} .
\]
Indeed for a fixed \(z\), the loop action has orbit count equal to the size of its cokernel, which is the size of the kernel times the ratio of codomain and domain sizes. The spare factor further multiplies the count by \(p^{a\ell}\).

We show the active pair counts are exactly equal if \(2\ell<n\). Decompose \(z=(z_0,z_V,z_W)\) and \(u=(u_0,u_V,u_W)\) according to the scalar, \(V\) and \(W\) summands. The scalar components range over the same sets for either target, and must first satisfy \(z_0u_0=0\). Fix such components and write \(S:E\to C\) for cup with \(z_0\) and \(P:L\to C\) for cup with \(u_0\). The \(V\)-component equation is \(S u_V+P z_V=0\), applying these linear maps on the source cohomology indices. Consequently \(z_V\) has free \(V\) labels indexed by a basis of \(T=P^{-1}(\operatorname{im}S)\le L\), and \(u_V\) is a fixed linear function of those labels plus independent \(V\) labels indexed by \(\ker S\).

The \(W\)-component equation is \(S u_W+P z_W+\mu_{\gamma*}(z_V\smile u_V)=0\). Eliminating \(z_W,u_W\) gives the condition that the last term vanishes after projection to \(C/(\operatorname{im}S+\operatorname{im}P)\), with the same constant number of \(W\)-assignments per solution. Each of the remaining trace quadratic expressions involves a \(z_V\) label in every product. Expand these conditions by additive characters as in the trace-pencil calculation. Every character sum has exponent given by a bilinear form with coefficient matrix \(B+\gamma D\) over \(\mathbb F_{p^n}\). In the free-label basis its submatrix on pairs of indices from the extra \(\ker S\) labels is zero, because no product involves two of these extra labels. Its rank is at most \(2\dim T\le2\ell\): columns of extra labels have images supported in the first \(\dim T\) rows, and the first \(\dim T\) columns add at most \(\dim T\) more dimensions. Thus when \(2\ell<n\), the ranks only depend on minors with degree less than \(n\). Those minors vanish at one of \(\alpha,\beta\) exactly when they vanish at both. The standard character sum evaluated using the rank is identical for the two targets. Summing over the scalar choices establishes equality of the active counts.

When \(2\ell\ge n\), the spare factor makes both counts multiples of \(p^{a\lceil n/2\rceil}\). The two cases cover all three-dimensional probes. With \(d=2n+3+a\), take \(n=\lfloor d/4\rfloor\) and \(a=d-2n-3\) for large \(d\). This gives the stated quadratic lower bound for precision on arbitrary probes. It concerns three-dimensional sources only.
-/

/-!
# Sharp prime-power complexity profiles for topological lift counts

The graph profile separates exact counting from modular counting. The nilpotent-algebra profile makes every fixed characteristic precision tractable while higher precision retains structure. Both phenomena occur together in marked homotopy extension. The mechanism is the rank defect of the loop translation action. On explicit sources this rank defect evaluates an entire Boolean formula, so a single oracle value gives the satisfying-assignment count.

## Statement

Fix a finite field of order \(Q=p^e\), with characteristic \(p\), and a source dimension \(D\ge3\). There is a finite simply connected target \(Y\) whose marked extension problem in total source dimension at most \(D\) has the following profile.

1. Existence is in P. Exact relative homotopy-counting is in FP below dimension \(D\). At \(D\) it is \(\#\mathrm P\)-complete under polynomial-time metric reductions and AP-equivalent to \(\#\mathrm{SAT}\). The hardness reductions have a fixed marked subcomplex and fixed mark, with positive counts on their query instances.
2. For any output prime \(\ell\) and any fixed precision \(k\ge1\), put \(a_\ell=v_\ell(Q-1)\). Computing the count modulo \(\ell^k\) is in FP when \(k\le a_\ell\). Otherwise it is equivalent under polynomial-time metric reductions to computing \(\#\mathrm{SAT}\bmod \ell^{k-a_\ell}\). In particular this gives the full modular precision when \(\ell=p\).
3. A second target with the same decision, exact-counting and approximation conclusions has the same modular behavior at all \(\ell\ne p\), but computing the count modulo \(p^k\) is in FP for every fixed \(k\). It is even fixed-parameter tractable in \(k\). A supplied characteristic precision of polynomial bit length of the modulus suffices to recover exact \(\#\mathrm P\)-hard counts.

The finite target can be chosen for any finite ceiling needed to compare these counts with higher-dimensional existence answers. The upper bounds above apply to arbitrary marks; the same chosen target works for every precision. The assertions distinguish algorithmic upper bounds and reduction equivalences without assuming separation of complexity classes.

## Fibre and count formula

Choose degrees \((u,v)=(2,2)\) for \(D=3\), \((3,2)\) for \(D=4\), and \((2,D-1)\) for \(D\ge5\). Thus \(u,v\ge2\) and \(u+v=D+1\). Use the homotopy fibre \(W\) of the cup product
\[
 K(\mathbb F_Q,u)_x\times K(\mathbb F_Q,v)_y
 \xrightarrow{xy} K(\mathbb F_Q,D+1).
\]
The fibre over the lower product is \(K(\mathbb F_Q,D)\). Standard simplicial cocycle models for the lower coordinates and a nullhomotopy cochain for their product give a simply connected model of \(W\) with finitely many simplices in each degree. Take a high enough finite skeleton and a homotopy-equivalent finite polyhedron. The comparison has the connectivity to preserve prescribed-boundary existence and relative homotopy classes on the source and its cylinder through the chosen ceiling. Choose all fixed markings on one finite subdivision.

For a pair \((X,A)\) and its mark, the lower-coordinate extension problem consists of two ordinary cohomology restriction tests with fixed boundary representatives. These are affine linear equations in normalized cochains over \(\mathbb F_Q\). If infeasible the count is zero. Otherwise the lower relative homotopy classes form a torsor parametrized by \(H^u(X,A;\mathbb F_Q)\oplus H^v(X,A;\mathbb F_Q)\). Let \(n\) denote its dimension, counting the two summands separately even when \(u=v\). Every such lower class lifts on a source of dimension at most \(D\), since the relative obstruction group has degree \(D+1\).

Fix a lower class \(\alpha=(x,y)\). The upper classes over one lower representative form a torsor on \(H^D(X,A;\mathbb F_Q)\). Lower loops translate this torsor by the image of a linear map
\[
 L_\alpha:H^{u-1}(X,A;\mathbb F_Q)\oplus H^{v-1}(X,A;\mathbb F_Q)
 \longrightarrow H^D(X,A;\mathbb F_Q).
\]
Writing a loop over a circle as \(x+\xi t,\ y+\eta t\), with \(t\) the circle generator, its translation is
\[
 L_\alpha(\xi,\eta)=(-1)^v \xi\smile\bar y+\bar x\smile\eta,
\]
where the bars denote the absolute lower cohomology classes. This follows by taking the coefficient of \(t\) in the cup product, or by slanting the relative obstruction difference on the loop cylinder. The attached mark stays fixed. The relative difference formula follows from the universal pair for coordinate addition: restriction to the zero loop coordinate is split by projection and the discrepancy there is zero, so its relative class is determined by the displayed absolute expansion.

Put \(r(\alpha)=\dim H^D(X,A;\mathbb F_Q)-\operatorname{rank}L_\alpha\). The relative homotopy classes are the translation orbits, giving the integer count
\[
 C(X,A)=\sum_{\alpha} Q^{r(\alpha)}. \tag{1}
\]
Below dimension \(D\) the upper group is zero and the count is \(Q^n\) when feasible. The linear feasibility tests also decide existence in dimension \(D\). Formula (1) is in \(\#\mathrm P\): guess the lower affine coordinates in a deterministic cohomology basis and then a unique field tuple of length \(r(\alpha)\). Computing each rank uses only cup products and linear algebra. A canonical fixed binary representation of each field element gives one accepting branch for each tuple.

For feasible lower data, define the integer
\[
 T(X,A)=\frac{C(X,A)-Q^n}{Q-1}
       =\sum_\alpha\sum_{j=0}^{r(\alpha)-1}Q^j. \tag{2}
\]
With value zero on infeasible data this is also in \(\#\mathrm P\), using an additional guess of \(j\) and then a tuple of length \(j\). Thus \(C\equiv Q^n\pmod{\ell^k}\) when \(k\le a_\ell\). For \(k>a_\ell\), computing \(T\bmod\ell^{k-a_\ell}\) suffices and reduces to \(\#\mathrm{SAT}\bmod\ell^{k-a_\ell}\) by a parsimonious verifier encoding. All algebraic computations are in the ordinary bit model.

## Realizing an affine loop matrix

In fixed dimension \(D\), a homotopy pushout construction realizes the corank of a square matrix of affine-linear expressions. Its coefficients need only be in the prime subfield.

For \(D\ge4\) start with a wedge of \(u\)-spheres for the field variables and the one marked constant sphere with label \(x=1\). Use \((v-1)\)-spheres, one per column. For a term given by the pairing of one label with one column, use the top attaching map of \(S^u\times S^{v-1}\) into these two wedge axes, with its integer coefficient. For one row, attach a \(D\)-cell along the signed sum of all these attaching maps, including constants via the marked sphere. Every attaching map is zero on homology. For example each product top cell has zero cellular boundary, and the summands preserve this after mapping its axes into the wedge. Consequently the row cells give independent classes in relative top homology, and cup evaluation on the new cell is the signed sum of those on the product cells. For the sum, map its characteristic relative disk to the sum of the relative characteristic disks in the comparison complex that has one product cell for each term. The induced relative homology map has the same coefficients by relative Hurewicz naturality. The degrees chosen for \(D\ge4\) mean all lower \(y\)-classes and \(x\)-loop classes vanish on these sources. The column spheres supply exactly the \(y\)-loop coordinates. Slant evaluation therefore gives the prescribed matrix as \(L_\alpha\), with a fixed independent field label on each variable sphere and no other variable lower labels.

For \(D=3\), every unmarked label sphere \(S^2_i\) carries two lower field coordinates \(a_i,b_i\). Use two fixed marked \(S^2\) anchors \(A_x,A_y\) with respective pairs \((1,0)\) and \((0,1)\). A loop sphere \(S^1\) carries two loop coordinates \(\xi,\eta\), and pairing it with label \((a_i,b_i)\) contributes \(a_i\eta+b_i\xi\). For each desired column \(j\), introduce two loop spheres \(U_j,V_j\) and three fixed rows
\[
 \xi(U_j)=0,\qquad \eta(V_j)=0,\qquad \eta(U_j)-\xi(V_j)=0.
\]
These are made by pairing the indicated columns with anchors, with a signed sum for the last row. On the kernel of these three independent rows the surviving coordinate is \(z_j=\eta(U_j)=\xi(V_j)\). Pairing a variable sphere with \(U_j\) or \(V_j\) then reads \(a_i z_j\) or \(b_i z_j\), respectively. The remaining rows realize any required affine-linear matrix in the \(2n_0\) label coordinates, where \(n_0\) is the number of variable spheres. Appending those rows to the independent constraint rows produces a square operator with the same corank as the specified square matrix: the constraints eliminate three of four loop coordinates per column, and the remaining block is the prescribed operator on their common kernel. All homology and cup calculations use the same relative characteristic cell argument, including the product of a 2-sphere and a circle.

In either case this starts with fixed sphere triangulations and uses only fixed product attaching templates and signed pinches. The matrices used below can be taken with boundedly many nonzero terms per row. Hence a finite set of local templates yields a polynomial-size simplicial realization in dimension at most \(D\), preserving the marked sphere or wedge. The mapping-cylinder step can be carried out by taking the order complex of the face posets of the attaching sphere and its target wedge, with mixed relations from a bottom face to any top face whose image contains it. The resulting model has the two subdivisions as subcomplexes, retracts to the bottom up to homotopy relative to it, and homotopes the top inclusion to the attaching map. A mixed chain has length at most one more than the maximum length of a face chain in the attaching sphere. Coning its top therefore preserves the dimension bound. Gluing these fixed local attachments at their wedge targets preserves the fixed triangulation after a common initial subdivision.

## A single-query arithmetic reduction

Take a Boolean CNF with \(n_0\) variables. Over \(\mathbb F_Q\), on a label \(a_i\) the expression \(1-(a_i(a_i-1))^{Q-1}\) is \(1\) on the Boolean values and \(0\) otherwise. In dimension 3 also use \(1-b_i^{Q-1}\) to force \(b_i=0\). On Boolean assignments the clause expression \(1-\prod_j(1-\ell_j)\) is its indicator, with a literal \(\ell_j\) equal to \(a_i\) or \(1-a_i\). Multiplying the guards and clause expressions gives a polynomial-size arithmetic formula \(f\) that is 1 exactly on the satisfying assignments with all guards met, and zero everywhere else. Constants and coefficients in the formula are \(0,1,-1\). The guards also prove that the number of lower tuples with \(f=1\) equals the original number \(S\) of satisfying assignments, without any extra multiplicity even over a field extension.

Represent \(f\) by a directed acyclic arithmetic branching program with source \(s\), sink \(t\), and affine-linear edge labels. Represent a sum by parallel branches and multiplication by concatenation, inserting new vertices and unit links as needed to keep bounded outdegree. If \(B\) is its weighted adjacency matrix in topological order, then the \((s,t)\) entry of \((I-B)^{-1}\) is the sum of the path weights, which is \(f\). Consequently the affine-linear matrix
\[
 M=\begin{pmatrix}I-B&e_t\\ e_s^\top&1\end{pmatrix}
\]
has invertible top-left block and Schur complement \(1-f\). Its corank is exactly 1 when \(f=1\) and 0 otherwise. Using the matrix realization once gives
\[
 C=Q^n+(Q-1)S,
\]
where \(n=n_0\) when \(D\ge4\) and \(n=2n_0\) when \(D=3\). This proves exact metric hardness. For \(k>a_\ell\), a residue of \(C\) modulo \(\ell^k\) determines \(S\) modulo \(\ell^{k-a_\ell}\): subtract the known baseline, divide out \(\ell^{a_\ell}\), and invert the unit part of \(Q-1\). This provides the claimed lower bound at every precision. The upper bound in (2) matches it exactly.

More generally, for a modulus \(M\ge2\) let \(g=\gcd(M,Q-1)\). The count modulo \(M\) is metric equivalent to \(\#\mathrm{SAT}\bmod (M/g)\), with the latter read as the zero function when \(M/g=1\). In fact \(Q-1=g u\) with \(u\) invertible modulo \(M/g\). Thus the known baseline and the residue of \(T\) in (2) reconstruct \(C\bmod M\), while the single-query lower bound recovers \(S\bmod (M/g)\) by subtracting the baseline, dividing by \(g\), and multiplying by \(u^{-1}\). This works uniformly when \(M\) itself is given in binary.

For approximation use \(h\) independent copies of the same matrix block with fresh loop spheres and rows and the same label spheres. The corank becomes \(h\) on the satisfying assignments, giving
\[
 C=Q^n+(Q^h-1)S.
\]
Choose \(h=O(n+\log(1/\varepsilon))\) so that \(Q^n/(Q^h-1)\le\varepsilon/16\). An approximation to \(C\) with error factors \(e^{\pm\varepsilon/4}\), divided by \(Q^h-1\), falls below \(1/2\) for the zero case and otherwise lies within factors \(e^{\pm\varepsilon}\) of \(S\), for \(0<\varepsilon\le1\). This is an AP-reduction with positive oracle queries. The reverse reduction follows from the \(\#\mathrm P\) membership by the same unique-auxiliary-value Boolean encoding. In particular an FPRAS would give one for \(\#\mathrm{SAT}\).

## Optional characteristic suppression

Take the product of \(W\) with one unused \(K(\mathbb F_Q,j)\) for each distinct lower degree \(j\) appearing in \(\{u,v\}\), with independent marks. Again use a high finite model when forming the target. Put \(m=\sum_{j\in\{u,v\}}\dim H^j(X,A;\mathbb F_Q)\), summing once per degree. Test the spare lower coordinates by linear feasibility. They multiply the count in (1) by \(Q^m\) when they extend, and otherwise give zero.

When computing modulo \(p^k\), if \(em\ge k\) the answer is zero. In the remaining case the number of active lower coordinates is \(Q^{n}\) with \(n\le2m<2k/e\), so exhaustive enumeration in (1) followed by modular arithmetic is fixed-parameter tractable in \(k\) for the fixed target. Exact and AP-hardness still hold by dividing out the known positive factor. At \(\ell\ne p\) the same factor is modularly invertible. The precision theorem persists there, including the metric upper bound from (2). A supplied precision \(k>e(n+m+\dim H^D(X,A;\mathbb F_Q))\) makes the characteristic output equal to the entire nonnegative count. Since these dimensions are bounded by the input size, the choice yields a polynomial-length modulus and gives \(\#\mathrm P\)-hardness of variable characteristic precision. This is the same kind of fixed-precision versus variable-precision transition as in the nilpotent-algebra result, now with ordinary geometric lift classes.

## Exact first distinguishing dimensions for modular observations

For \(D\ge5\) the unshielded hardness theorem also holds for a target with two marks that have a tunable first distinguishing dimension. Add a spare \(K(\mathbb F_Q,v)_{y'}\) to the lower product, still using only \(xy\). Its count factor is 1 on all hardness sources above, since \(H^v(X,A)=0\). Choose \(A=S^u\vee S^v\), with \(x=1\) on the first sphere and the pair \((y,y')=(1,0)\) or \((0,1)\) on the second. The hardness reduction uses this first fixed mark by adjoining the marked \(S^v\) as a wedge summand, which does not alter its relative label, loop, or top groups.

Swapping \(y,y'\) matches the lower marked problems. In dimensions below \(D\), this proves equality of both exact counts and existence answers. In dimension \(D\), all lower classes lift, their numbers \(Q^n\) agree, and the rank defect formula proves congruence of the full counts modulo \(Q-1\) on every source. For a counting witness use \(X=(S^v\times S^{u-1})\vee S^u\) with the marked axes prescribed. The restrictions to \(A\) in both lower degrees are isomorphisms, and the relative groups in those degrees vanish. The upper group is one-dimensional, and \(x\) is supported on the wedge sphere. Its product with a positive-degree loop class vanishes. In the first mark, the loop on \(S^{u-1}\) multiplies \(y\) to the top generator, so the count is 1. In the second mark \(y=0\), so the count is \(Q\).

In dimension \(D+1\) take \(S^u\times S^v\) with both axes marked. The projected lower class is unique for either mark, and there are no upper torsor degrees because \(H^D(X,A)=0\). The first mark has nonzero product obstruction and gives zero extensions. The second mark has zero product and gives one extension. Thus for any integer modulus \(m_0\ge2\), the least distinguishing dimension is \(D\) if \(m_0\nmid Q-1\) and \(D+1\) if \(m_0\mid Q-1\). Existence first distinguishes in dimension \(D+1\), and exact counting first distinguishes in dimension \(D\).

The construction takes the first-counting-dimension cup product and loop action already used in the Manin counting and approximation proofs. The added ingredients are whole-formula corank realization, the exact prime-power precision quotient, and the independent additive stages that suppress characteristic observations. These written arguments supply an explicit fixed family; they do not assume a general modular dichotomy for all lift problems.
-/

/-!
# Exact graph homomorphism observation profiles

All graphs here are finite, simple and undirected. A target is fixed for each computational complexity claim. Write \(\operatorname{hom}(F,H)\) for the number of homomorphisms \(F\to H\). Fixing a source-size bound means restricting the observations, while a computational complexity statement refers to the function on all source graphs.

## Every bounded modular observation table at fixed odd girth

Fix \(D\ge1\), \(m\ge2\), and \(g\in\{3,5,7,\ldots\}\cup\{\infty\}\), with bipartite graphs assigned odd girth \(\infty\). For a connected graph \(F\), let \(N_F(H)\) be the number of vertex subsets inducing a graph isomorphic to \(F\), and put \(a_F=|\operatorname{Aut}(F)|\). Observe \(\operatorname{hom}(G,H)\bmod m\) for every graph \(G\) on at most \(D\) vertices. On connected targets of odd girth exactly \(g\), this table is equivalent to the tuple
\[
\bigl(a_FN_F(H)\bmod m\bigr)_{F},
\]
where \(F\) runs through connected isomorphism types on at most \(D\) vertices with odd girth at least \(g\). Every choice of coordinates in the respective ideals \(a_F(\mathbb Z/m)\) occurs independently, even when the target must be rigid and have an edge. Thus the exact number of possible tables is
\[
\prod_{\substack{[F]\text{ connected},\ |V(F)|\le D\\g_{\mathrm{odd}}(F)\ge g}}
\frac{m}{\gcd(m,a_F)}.
\]
At fixed \(p^k\), the coordinate for \(F\) carries exactly \(\max(0,k-v_p(a_F))\) independent \(p\)-adic digits.

To prove the change of coordinates, partition a homomorphism by its kernel. A partition with any edge inside a part gives no map into a loopless target. For all other partitions \(\pi\), the quotient \(G/\pi\) is simple after removing duplicated edges, and its injective homomorphisms are precisely the maps having kernel \(\pi\). The discrete partition gives the term \(\operatorname{inj}(G,H)\) with coefficient one. All other terms have fewer vertices, so the transformation is invertible over the integers without any division. Next separate injective maps by the graph their image induces on the labelled source vertices. This changes injective counts to induced injective counts by summing over labelled supergraphs on the same vertex set, again triangular with diagonal one. Both transformations stay within connected sources when their input source is connected. The induced injective count is \(a_FN_F(H)\). Counts on disconnected inputs are products of the counts for their connected components. Any \(F\) with odd girth less than \(g\) has \(N_F(H)=0\) since its shortest odd cycle would be a short odd cycle in \(H\).

For realization, use the connected graphs \(K\) in the displayed index set as potential components. The matrix \(N_F(K)\) is integral unitriangular in size order, with the identity within each fixed size, since \(|V(F)|=|V(K)|\) leaves only the full vertex subset. Solve \(N_F(H)\) at any prescribed residues by choosing nonnegative component multiplicities representing the modular solution. Add \(m\) disjoint copies of \(C_g\) if \(g<\infty\), or \(m\) disjoint edges otherwise, to realize exactly the required odd girth and guarantee edges. This does not change any of the connected homomorphism counts modulo \(m\).

Connect consecutive old components by a bundle of \(m\) equal-length paths with pairwise disjoint new interiors, between one chosen vertex per component. Take all paths of even length \(L>\max(D,g)\) for finite \(g\), and of even length \(L>D\) otherwise. An injective map from a connected probe of at most \(D\) vertices cannot meet two old components. A connected image entirely in new interiors lies in one path interior and has \(m\) choices of a path in any bundle. An image meeting the old core and new paths meets only initial segments of paths incident to an old anchor. For a fixed map of the core portion and a fixed set of probe vertices occupying the initial segments, the assignments of those segments to actual paths in each bundle are independent. If \(s>0\) distinct paths in a bundle are used, there are \((m)_s=m(m-1)\cdots(m-s+1)\) choices. Every new contribution is divisible by \(m\). Connecting therefore preserves all truncated injective counts, hence the homomorphism table. Any new simple cycle traverses a complete long connector, so a finite odd girth is unchanged. In the bipartite case color each component with its anchor in the same part and extend the coloring along the even paths.

The triangular kernel and edge inversions are standard finite homomorphism reconstruction identities. The realization adds exact odd girth, connectedness and, by the next construction, rigidity. [Bulatov–Kazeminia, indistinguishability and Möbius inversion](https://arxiv.org/abs/2106.04086)

## A rigidity construction that preserves every decision answer

For any connected loopless \(H_0\) with an edge, and any \(D,m\), attach \(B\ge3\) pendant paths to every old vertex, where \(m\mid B\). Take all lengths greater than \(D+2\), congruent to one another modulo \(m\), and globally distinct. Denote the resulting graph by \(R\). The old vertices are identifiable as the vertices of degree at least three. Their distinct multisets of path lengths distinguish them from one another. An automorphism fixing them also fixes every pendant path pointwise, so \(R\) is rigid.

The same injective counting argument as for the connectors works for images touching the core. Images entirely in a pendant interior have counts congruent over all the paths attached to a given vertex. Indeed a connected injective probe into a path is either the single vertex, with count the number of path-interior vertices, or a path on \(t\ge2\) vertices, with count twice the number of length-\(t\) intervals, or gives zero. The length congruence suffices. Thus \(R\) has the same bounded observation table as \(H_0\). It has the same odd girth since the attachments add no cycles. The inclusion \(H_0\to R\) has a homomorphism retraction obtained by alternating each pendant path along any old edge at its anchor. Therefore \(G\to R\) and \(G\to H_0\) are equivalent on all inputs.

The rigid graph \(R\) has a pendant induced four-vertex path and is neither complete bipartite nor an isolated vertex. Dyer–Greenhill makes exact counting \(\#P\)-complete. Bulatov–Kazeminia makes counting modulo \(p\) \(\#_pP\)-complete for every prime \(p\). The construction can make this happen even if \(H_0=K_2\), which has an exact polynomial-time counting algorithm. [Dyer–Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf) · [Bulatov–Kazeminia, Theorem 1.4](https://arxiv.org/abs/2106.04086)

Fix a finite set \(S\) of primes coprime to the observation modulus \(m\), and choose \(q=\prod_{p\in S}p^{\varphi(m)}\). Replace every vertex of \(R\) by \(q\) independent identical twins, and every edge by the corresponding complete bipartite graph. For every \(G\), the new exact count is \(q^{|V(G)|}\operatorname{hom}(G,R)\). Projection and the choice of one twin per vertex preserve every decision answer. Since \(q\equiv1\pmod m\), the bounded table remains unchanged. Exact counting and relative approximation are equivalent to those for \(R\) by the known positive scaling factor. For \(p\notin S\) the same factor is a unit modulo every \(p^k\). For \(p\in S\) and each fixed \(k\), the residue vanishes as soon as \(|V(G)|\ge k\), and the bounded smaller cases can be counted directly. Thus an arbitrary finite set of unobserved primes can be suppressed without altering any decision answer, bounded observed residue, or approximation problem.

## Every finite profile of first hard prime-power precisions

Let \(b_p\in\{0,1,2,\ldots,\infty\}\) for each prime \(p\), with \(b_p=0\) except at finitely many primes. Choose either a connected bipartite target or a connected nonbipartite target. In either case there is such a simple fixed target \(H\) for which counting \(G\to H\) modulo \(p^k\), for each fixed \(p,k\ge1\), is in polynomial time when \(k\le b_p\) and is \(\#_{p^k}P\)-complete under polynomial-time Turing reductions when \(k>b_p\). Exact counting is \(\#P\)-complete in both cases. Existence is in P in the bipartite case and NP-complete in the nonbipartite case.

### Rigid cores and modular orbit sizes

Choose a tree with one degree-three vertex, with arms of lengths 1, 2 and 5. It is rigid since the center is unique and the arms have distinct lengths. Its complement on nine vertices is rigid, has minimum degree at least five, is 2-connected, and has a triangle on the three leaves of the tree. The connectivity claims follow because deleting any one vertex leaves eight vertices of minimum degree at least four, so no two components can coexist. Form \(K_0\) by subdividing every edge of this complement into a path of length two for the bipartite construction, or length three for the nonbipartite construction. In both cases \(K_0\) is 2-connected, has minimum degree at least two and contains no four-cycle. Its vertices of degree at least three are exactly the original vertices. An automorphism restricts to one of the complement tree, and fixing its endpoints pointwise fixes every subdivided edge. Thus \(K_0\) is rigid. In the length-three case the triangle gives an odd cycle.

Set \(M=\prod_{0<b_p<\infty}p^{b_p}\) and \(P=\prod_{p\mid M}p\). At each vertex \(z\) of \(K_0\), add \(r_z\) leaves, choosing \(r_z\ge0\) with
\[
\deg_{K_0}(z)+r_z\equiv1\pmod P.
\]
Denote the result by \(K\). Every old vertex remains a nonleaf, and every old vertex originally has degree at least two, even after arbitrary deletion of the added leaves. Hence the old core stays identifiable by its nonleaves. At any prime \(p\), remove batches of \(p\) leaves at the same vertex by taking fixed points of the corresponding leaf permutation. This preserves counts modulo \(p\), and leaves a graph whose entire automorphism group consists of independent permutations of fewer than \(p\) leaves at each vertex. It is \(p\)-rigid, connected and contains \(K_0\) as an induced subgraph. The induced subgraph \(K_0\) has a cycle and has no four-cycle, so it excludes a complete bipartite target. Therefore \(K\) has a complete modular counting problem at every prime by the graph dichotomy.

Choose any one anchor \(a\in K_0\). For \(u,t\ge1\), let \(H_{u,t}\) have \(u\) separate copies of \(K\) and an independent set of \(t\) central vertices, each adjacent to the anchor in every copy and to no other vertices. Start with \(H_{M,P}\). This graph is connected, with the asserted bipartiteness, and contains the subdivided rigid core as an induced subgraph. Rotation of the \(M\) copies fixes the central set pointwise, acts freely on all other vertices, and induces orbits of size \(M\) on all homomorphisms with an image outside the center. The maps into the center alone number \(P^{|V(G)|}\) for edgeless \(G\), and zero otherwise. This proves the easy residues through precision \(v_p(M)\) for each \(p\mid M\).

### Hardness exactly above the prescribed exponent

Fix \(p\mid M\), and first consider a connected source \(G\) with at least one edge. Build \(G^+\) by adding one fresh leaf at every vertex. The count of added-leaf fillings over a map \(f:G\to H_{M,P}\) is \(\prod_{z\in V(G)}\deg(f(z))\), invariant under arm rotations. Every orbit of such base maps has size \(M\), since an edge cannot map wholly into the independent center. If \(f\) uses any central vertex, its filling count is divisible by \(p\), as central degrees are \(M\). Otherwise all image degrees are congruent to 1 modulo \(p\), including the padded anchors whose extra degree is \(P\). A map avoiding the center must land in one arm by connectedness. There are \(M\operatorname{hom}(G,K)\) such maps, giving \(\operatorname{hom}(G,K)\) orbits. Thus
\[
\frac{\operatorname{hom}(G^+,H_{M,P})}{M}\equiv\operatorname{hom}(G,K)\pmod p.
\]
Given the residue modulo \(p^{v_p(M)+1}\), divide out \(p^{v_p(M)}\) and multiply by the inverse of the coprime part of \(M\) modulo \(p\). This computes the complete counting problem for \(K\) modulo \(p\). We can take products over connected components for a disconnected source, and handle isolated vertices explicitly.

Now suppose \(p\nmid M\). First take fixed points of automorphisms rotating \(p\) arms at a time, giving \(u=M\bmod p>0\) arms, then similarly retain \(t=P\bmod p>0\) central twins, then reduce the pendant-leaf multiplicities modulo \(p\). If \(u=1\), the remaining center vertices are additional leaves at the anchor. Reduce those jointly with the anchor's pendant leaves. The nonleaf core \(K_0\) is then rigid and every residual leaf permutation group has degree less than \(p\). If \(u\ge2,\ t=1\), the center is the only vertex of degree at least two outside all cycles: each core vertex lies in a cycle and each central edge is a bridge. Every automorphism fixes the center, permutes its arms and identifies their anchors. If \(u,t\ge2\), all four-cycles lie in the central \(K_{u,t}\), because a simple cycle that uses an arm's internal edges cannot go outside that arm through its unique anchor. Among vertices lying on four-cycles, the anchors are exactly those having an outside neighbor. The other vertices on four-cycles are the center. Thus every automorphism preserves the sets of anchors and central vertices and permutes the arms. In both cases with \(u\ge2\), once the arms and central vertices are fixed, the remaining permutations are only those of pendant leaves since \(K_0\) is rigid. The resulting automorphism group has order prime to \(p\), as it is built from symmetric groups on sets of sizes less than \(p\). The connected reduced target retains an induced \(K_0\) and is not complete bipartite. The graph modular dichotomy gives hardness modulo \(p\).

For fixed \(p,k\), a \(\#_pP\) oracle computes every \(\#_{p^k}P\) function. For a polynomial-time witness relation with \(N\) accepted witnesses, the base-\(p\) digit at position \(j\) equals \(\binom{N}{p^j}\bmod p\) by Lucas's congruence. Guess an increasing list of \(p^j\) distinct accepted witnesses to count this binomial modulo \(p\). With \(j<k\) fixed, this is a polynomial-time witness relation. Together with reduction of a residue modulo \(p^k\) to its first digit, this proves functional completeness at every higher precision in the stated ranges.

Finally blow up all vertices uniformly by \(q=\prod_{b_p=\infty}p\). The factor \(q^{|V(G)|}\) kills every fixed precision at these primes on all sufficiently large inputs and is a unit at every other prime. Decision, bipartiteness and exact hardness are preserved. For a finite collection of profiles in either branch, use the same \(K_0\) throughout. Every resulting target has the same existence language on all graphs since \(K_0\) embeds, and there is a retraction obtained by identifying equal positions in all arms, sending centers to a fixed neighbor of the anchor, and each pendant leaf to a fixed neighbor of its base vertex. This also works after the blow-up via projection. [Hell–Nešetřil](https://doi.org/10.1016/0095-8956(90)90132-J) · [Dyer–Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf) · [Bulatov–Kazeminia](https://arxiv.org/abs/2106.04086)

For any fixed connected target on the exact hard branch, only primes dividing the order of its automorphism group can have structural exceptions to counting completeness modulo \(p\). Completeness at \(p\) implies completeness at all \(p^k\) by the digit reduction. The construction realizes every finitely supported prescription having a polynomial-time initial segment and a complete final segment at each prime, in either decision branch. The general classification of arbitrary fixed targets at higher powers is a separate question.
-/

/-!
# Sharp modular visibility for two-step algebras

Fix a finite field \(\mathbb F_q\), with \(q=p^a\). All algebras below are finite-dimensional commutative \(\mathbb F_q\)-algebras without a unit, with \(A^3=0\). A homomorphism is an \(\mathbb F_q\)-linear multiplicative map. Write
\[
C_A(X)=|\operatorname{Hom}(X,A)|.
\]
At precision \(p^k\), call a nonzero target visible if \(C_A(X)\not\equiv0\pmod{p^k}\) for some nonzero source \(X\). The zero source always has count one and never distinguishes targets.

## Sharp visibility bound and its endpoint

Put \(m=\lfloor(k-1)/a\rfloor\). Every nonzero target of dimension strictly greater than \(3m\) in odd characteristic, or strictly greater than \(2m\) in characteristic two, is invisible. For \(m\ge1\), each bound is attained. At the maximal visible dimension, every possible observable count is determined by the single square-zero line probe. In odd prime characteristic its one potentially nonzero digit is a Hasse–Witt coefficient. This yields exactly three possible profiles at the maximal dimension over \(\mathbb F_3\). In characteristic two there are exactly two possible profiles at the maximal dimension.

### Divisibility from the linear directions and equations

Choose a complement \(U\) to \(X^2\) in \(X\). Let \(u=\dim U\), and write \(v=\dim\operatorname{Ann}(A)\), \(r=\dim A-v\), \(w=\dim A^2\). These satisfy \(u,v\ge1\) for nonzero algebras and \(w\le v\). Multiplication is encoded by a surjection
\(\mu_X: \operatorname{Sym}^2 U\to X^2\) and a map
\(\mu_A: \operatorname{Sym}^2(A/\operatorname{Ann} A)\to A^2\).
The product on \(A\) depends only on the cosets modulo the annihilator.

A homomorphism restricts on \(U\) to an arbitrary lift of a linear map \(F:U\to A/\operatorname{Ann} A\), subject to
\[
\mu_A\operatorname{Sym}^2(F)|_{\ker\mu_X}=0.
\]
Indeed this condition is exactly that the product map descend along \(\mu_X\) to the required map \(X^2\to A^2\), which is unique if it exists. The resulting map on \(X\) is automatically multiplicative involving arguments in \(X^2\), since \(X^2\) and \(A^2\) annihilate their entire algebras. There are \(q^{uv}\) lifts on \(U\) for every such \(F\). Thus \(C_A(X)=q^{uv} N\), where \(N\) is the number of solutions of a homogeneous quadratic system in \(ur\) scalar variables. There are at most \(w\binom{u+1}{2}\) quadratic equations.

By Ax–Katz the count \(N\) is divisible by
\[
q^{\max\{0,\ \lceil(ur-wu(u+1))/2\rceil\}}.
\]
The bound also holds if the list is empty, since then \(N=q^{ur}\), and zero equations can be discarded. Consequently a nonzero residue requires \(uv\le m\) and
\[
ur-wu(u+1)\le2(m-uv).
\]
Setting \(d=r+v\) gives
\[
d \le \frac{2m}{u}+wu+w-v
    \le \frac{2m}{u}+vu
    \le m+\frac{2m}{u}
    \le 3m.
\]
When the characteristic is two and \(u\ge2\), the penultimate expression is at most \(2m\). For \(u=1\) there are two source types. When the generator has nonzero square, every element of \(A\) is a possible image and the count is \(q^d\). When its square is zero, the condition on \(F\) is a semilinear equation of rank \(s\le w\) because cross terms cancel in a square. The count is \(q^{d-s}\). Visibility in this case requires \(d\le m+s\le 2m\), since \(v\le m\). This proves both bounds. [Ax–Katz divisibility](https://www.math.mcgill.ca/goren/SeminarOnCohomology/Katz.pdf)

In odd characteristic take \(r=2m\) variables partitioned into \(m\) pairs and use product quadrics \(x_i y_i\) with one independent output direction for every pair. Polarization defines the symmetric product, the output lies in the annihilator, and the common bilinear radical on the \(2m\) variables is zero. Thus \(v=w=m\). The square-zero line has count \(q^m(2q-1)^m\), with \((2q-1)^m\) a \(p\)-adic unit. In characteristic two take basis \(e_i,w_i\) for \(1\le i\le m\) with \(e_i^2=w_i\) and all distinct products zero. Its square-zero line has count \(q^m\). These examples achieve the asserted bounds.

### What the last observable dimension measures

In odd characteristic and dimension \(3m\), with \(m\ge1\), all inequalities in the dimension bound must be equalities for a visible count. It follows that \(u=1\), \(v=w=m\), and \(r=2m\). A one-generated source with nonzero square has count \(q^{3m}\), invisible at the given precision. This leaves only the square-zero line. Its count is \(q^m N_0\), where \(N_0\) counts common zeros of the \(m\) product quadrics \(Q_1,\ldots,Q_m\) on \(\mathbb F_q^{2m}\).

Over the prime field, the last digit \(N_0\bmod p\) is
\[
(-1)^m [x_1^{p-1}\cdots x_{2m}^{p-1}]
     (Q_1\cdots Q_m)^{p-1}.
\]
To see this, sum \(\prod_j(1-Q_j(x)^{p-1})\) over all \(x\). A monomial survives only if each variable has positive exponent divisible by \(p-1\). Its degree must therefore be at least \(2m(p-1)\). Equality forces the displayed monomial, contributed by the full product. Every coordinate sum gives \(-1\), so the combined sign is \((-1)^m\). Over \(\mathbb F_q\), the same formula with \(q-1\) gives \(N_0\bmod p\) in \(\mathbb F_q\). At higher \(p\)-power precision the complete profile at this dimension is still a single \(N_0\) residue, modulo \(p^{k-am}\).

For \(\mathbb F_3\) there are exactly three profiles at dimension \(3m\) and precision \(3^{m+1}\). A square-zero target realizes zero. Split pairs \(x_i y_i\) give \(N_0=(-1)^m\bmod3\). Replace one split pair by an anisotropic nondegenerate binary form, for which the only zero in the plane is the origin. Its contribution switches from \(-1\) to \(1\bmod3\), giving the other nonzero digit. Both binary forms are nondegenerate, so the target dimensions and annihilator ranks are unchanged.

For an arithmetic-geometric interpretation over the prime field, suppose the quadrics are a regular sequence and \(m\ge2\). Their projective complete intersection \(S\subset\mathbb P^{2m-1}\) has dimension \(m-1\). The top coherent group \(H^{m-1}(S,\mathcal O_S)\) is one-dimensional. Its Frobenius scalar is the displayed coefficient without the factor \((-1)^m\). Indeed the Koszul resolution identifies this group with \(H^{2m-1}(\mathbb P^{2m-1},\mathcal O(-2m))\), whose Čech generator is \(1/(x_1\cdots x_{2m})\). To lift Frobenius to the resolution, send a coefficient \(f\) in the Koszul summand indexed by \(I\) to \(f^p\prod_{i\in I}Q_i^{p-1}\). Multiplication by a defining equation before or after this operation gives the same differential. On the top summand the image of the generator is therefore \((\prod_iQ_i^{p-1})/(x_1\cdots x_{2m})^p\). A monomial contributes to the top Čech class exactly when all its denominator exponents are positive, forcing the specified coefficient by total degree. The intermediate twists have no coherent cohomology, giving the claimed identification. Consequently visibility at the maximal dimension is equivalent to nonvanishing of the top Hasse–Witt operator on this geometric subclass. The coefficient description of Hasse–Witt is classical. The counting interpretation follows from the sharp dimension result here. [Hasse–Witt for complete intersections](https://grothendiecksga.com/read/sga7/en/21-1.html)

In characteristic two and dimension \(2m>0\), only the square-zero line can give a nonzero residue. In fact the dimension inequality forces \(u\le2\). If \(u=2\) can give visibility, it must be an equality case, with \(v=w=m/2>0\) and \(r=3m/2\). All \(3w\) quadratic equations permitted by the crude bound must be present, since using even one fewer would increase the Ax–Katz exponent by at least one. Thus \(\ker\mu_X=\operatorname{Sym}^2 U\), meaning the source is the two-dimensional square-zero algebra. Its equations include \(2w\) diagonal square equations, each equivalent to a linear equation by taking inverse Frobenius. Replacing them by linear equations lowers the total degree bound by at least \(2w\), increasing the guaranteed valuation above \(m\). This excludes \(u=2\). For \(u=1\), the free-square source counts \(q^{2m}\), which vanishes. The square-zero line counts \(q^{2m-s}\), where \(s\le w\le v\le m\). Its residue is nonzero precisely if \(s=w=v=m\), and then is \(q^m\). The square-block construction realizes it. A square-zero target gives the other, invisible profile.

## Exact prime-by-prime profile for a fixed two-dimensional target

Let \(T\) have basis \(e,w\) and \(e^2=w\), with all other products zero. Write \(X=(U\oplus W,\mu_X)\) and \(u=\dim U\). Define \(P_T(X)\) as the number of nonzero scalar-solution lines of the homogeneous quadratic system obtained above. Equivalently, first quotient homomorphisms by the annihilator translations, discard the zero scalar solution, and quotient by simultaneous nonzero scalar multiplication. This gives
\[
C_T(X)=q^u\bigl(1+(q-1)P_T(X)\bigr).
\]
In fact the same scalar symmetry gives \(C_A(X)\equiv q^{uv}\pmod{q-1}\) for every two-step target, since all nonzero maps \(F\) are in free orbits of size \(q-1\).

The projective count is a \(\#\mathrm P\) function for fixed \(q\). Guess the scalar solution after normalizing its first nonzero entry to 1. This gives one certificate for each line. There is a parsimonious reduction from Boolean circuit satisfiability. Introduce one vector-space variable \(x_i\) for each circuit wire and an anchor \(t\). Impose homogeneous equations
\[
x_i(x_i-t)=0,\qquad
x_i x_j-x_o t=0\quad(\mathrm{AND}),\qquad
x_i t+x_o t-t^2=0\quad(\mathrm{NOT}),\qquad
x_{\mathrm{out}}t=t^2 .
\]
For \(t=0\) all wires vanish. For \(t\ne0\), rescale to \(t=1\) and obtain one scalar-solution line per satisfying input. To realize the quadratic equations as an algebra, let \(U\) have the named variables as basis slots. For each quadratic equation take its coefficient vector in \(\operatorname{Sym}^2 U\). Let \(K\) be their span and let \(X=U\oplus(\operatorname{Sym}^2U/K)\), with products given by the quotient on \(U\) and zero on the second summand. Evaluating a coefficient vector on a scalar assignment is exactly the constraint \(\mu_T\operatorname{Sym}^2F|_K=0\). The structure constants have polynomial size by linear algebra. This application of homogeneous quadratic arithmetic is compatible with the marked-sphere Whitehead construction, which uses the unit slot to select the nonzero affine chart.

It follows that \(P_T\) is parsimoniously \(\#\mathrm P\)-complete and has the corresponding parsimonious completeness modulo every fixed prime power. Raw exact counting is \(\#\mathrm P\)-complete under arithmetic reductions, and approximation is approximation-preserving equivalent to \(\#\mathrm{SAT}\). For the hardness direction divide out the known factor \(q^u\). Distinguish the count 1 from a count at least \(q\) using relative error strictly below \(1/3\). On positive Boolean counts, subtract 1 and divide by \(q-1\), losing at most a factor \(q/(q-1)\) in relative accuracy. For the upper direction encode the test of multiplicativity of a guessed map by a Boolean circuit and enforce each internal gate value with a unique extension to auxiliary bits.

At any fixed characteristic precision \(p^k\), raw counting is polynomial time, since \(u>\lfloor(k-1)/a\rfloor\) already makes it vanish, and the remaining scalar system has bounded dimension. For a different prime \(\ell\), let \(b=\nu_\ell(q-1)\). Below or at precision \(\ell^b\), the raw count is \(q^u\bmod\ell^k\). At precision \(\ell^k\) with \(k>b\), the raw residue is equivalent under polynomial-time arithmetic postprocessing to \(P_T(X)\bmod\ell^{k-b}\): remove the unit \(q^u\), subtract 1 and divide by \(\ell^b\), then invert the residual unit of \(q-1\). The reverse postprocessing uses the displayed count identity. Thus the structural tractable prime branches are exactly \(p\) and the prime divisors of \(q-1\), and the remaining branches realize the complete modular counting problem. Over \(\mathbb F_3\) these exceptional primes are 2 and 3. At varying characteristic precision \(p^{au+j}\) one can recover \(P_T(X)\bmod p^j\) in the same manner after dividing out the visible factor \(q^u\).

## Finite comparison and reconstruction weights

For any two targets \(A,A'\), equality of the full profiles modulo \(p^k\) is equivalent to the following explicit congruences, one for each source algebra \(S\) of dimension at most \(\max(\dim A,\dim A')\):
\[
\#\{U\le A:U\cong S\}\equiv
\#\{U\le A':U\cong S\}
\pmod {p^{\max(0,k-\nu_p|\operatorname{Aut}(S)|)}} .
\]
Here \(U\) is a subalgebra. Indeed partition maps \(X\to A\) by their ideal kernels \(I\), so \(C_A(X)=\sum_{I\triangleleft X}\operatorname{Inj}(X/I,A)\). This triangular system is inverted by subtraction in increasing dimension, which is valid modulo any integer. Moreover, the number of injections from \(S\) equals \(|\operatorname{Aut}(S)|\) times the displayed subalgebra count. Removing the unit part of that factor gives the indicated precision. Any injection from a higher-dimensional source is impossible, explaining the finite bound. The exact truncated comparison is thus a structural weighted variant of the injective homomorphism argument in Lovász reconstruction. [Categorical homomorphism reconstruction](https://arxiv.org/abs/2105.03274)

Equality at precision \(1+a\binom d2\) recovers isomorphism on targets of dimension at most \(d\) over \(q=p^a\). Indeed each automorphism group is a subgroup of the general linear group and has \(p\)-valuation at most \(a\binom d2\). Compare self probes and use injectivity in both directions to obtain the isomorphism. This provides the previously known upper threshold for the tensor-isomorphism comparison. The sharp visibility examples give linear lower bounds for the uniform reconstruction precision. At dimension \(3m\) in odd characteristic, respectively \(2m\) in characteristic two, a split-block target and a square-zero target of the same dimension have the same profile through precision \(p^{am}\), and their first differing digit is at \(p^{am+1}\).

For fixed \(q\), comparison and single-count evaluation are fixed-parameter tractable in \(k\). Above the visibility bound replace a target by an abstract token for the common invisible profile. Each remaining explicit target has \(O(k)\) dimensions. For a visible source \(u\le m\), and \(\dim X^2\le\binom{u+1}{2}\). To compare complete profiles it suffices to enumerate source multiplication tables through the maximum remaining target dimension, by the kernel argument above plus the observation that invisible targets have the same profile as a square-zero algebra of dimension \(m+1\). This gives a \(q^{O(k^3)}\operatorname{poly}(L)\) algorithm for binary input length \(L\) and fixed field. Single-count evaluation follows by direct enumeration of the normalized maps \(F\). The quadratic bound on sufficient reconstruction precision does not assert that all its digits are necessary.
-/

namespace ObservationCrossover

/-- Small probe minors cannot vanish at elements of sufficiently large degree. -/
theorem small_polynomial_ne_zero {F K : Type*} [Field F] [Field K] [Algebra F K]
    (a : K) (P : Polynomial F) (hP : P ≠ 0)
    (hdegree : P.natDegree < (minpoly F a).natDegree) :
    Polynomial.aeval a P ≠ 0 := by
  intro h
  exact (Nat.not_le_of_lt hdegree)
    (Polynomial.natDegree_le_of_dvd (minpoly.dvd F a h) hP)

/-- A unit pivot translates the matrix kernel into the Schur complement kernel. -/
theorem schur_kernel {R : Type*} [CommRing R] (x y z u v : R) :
    (u + y * v = 0 ∧ x * u + z * v = 0) ↔
      (u = -(y * v) ∧ (z - x * y) * v = 0) := by
  have identity : x * (-(y * v)) + z * v = (z - x * y) * v := by ring
  constructor
  · rintro ⟨h, h'⟩
    have hu : u = -(y * v) := eq_neg_of_add_eq_zero_left h
    exact ⟨hu, by simpa only [hu, identity] using h'⟩
  · rintro ⟨rfl, h⟩
    exact ⟨neg_add_cancel _, identity.trans h⟩

/-- The independent annihilator coordinates erase all probes beyond the stipulated size. -/
theorem invisible_above {q v n u a b : ℕ} (hn : n ≤ u) :
    q ^ (n * v) ∣ q ^ (u * v) * a ∧
      q ^ (n * v) ∣ q ^ (u * v) * b := by
  have h : q ^ (n * v) ∣ q ^ (u * v) :=
    pow_dvd_pow q (Nat.mul_le_mul_right v hn)
  exact ⟨h.trans (dvd_mul_right _ _), h.trans (dvd_mul_right _ _)⟩

/-- A strict bound on the smaller contributions makes the leading count an exact digit. -/
theorem decode_count (base digit remainder : ℕ)
    (hbase : 0 < base) (hrem : remainder < base) :
    (base * digit + remainder) / base = digit := by
  rw [Nat.add_comm, Nat.add_mul_div_left _ _ hbase, Nat.div_eq_of_lt hrem, Nat.zero_add]

end ObservationCrossover
