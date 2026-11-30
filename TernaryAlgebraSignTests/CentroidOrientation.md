# Relative determinant from free modules over the intrinsic centroid

Work over \(F=\mathbb F_3\). The inputs are explicit ordered multiplication tables of even-dimensional commutative unital local \(F\)-algebras with scalar residue and radical \(J\) satisfying \(J^3=0\). Write \(E\) for odd self-automorphism existence. Write \(R\) for the promise comparison of relative determinant \(+1\) on ordinary-isomorphic pairs having only even automorphisms. No ordinary witness is supplied.

## The raw class and its exact tests

Put \(V=J/J^2\), \(W=J^2\), and let \(\mu:V\times V\to W\) be the full symmetric multiplication bimap. A nonzero common radical of \(\mu\) yields an odd self-automorphism immediately: negate one line of this radical in \(V\), fix a complement and \(W\), and lift through any vector-space section of \(J\to V\). Thus on the \(R\) promise the common radical is zero.

Assume it is zero. Compute the centroid by linear equations:
\[
\mathcal D=\{(p,q):\mu(px,y)=\mu(x,py)=q\mu(x,y)\}.
\]
This is a finite commutative \(F\)-algebra. Indeed for two centroid operators \(p,p'\) on \(V\), one has
\(\mu(pp'x,y)=q\mu(x,p'y)=\mu(px,p'y)=\mu(p'px,y)\);
nondegeneracy gives \(pp'=p'p\). Surjectivity onto \(W\) gives the same commutation on \(W\). Multiplying the defining relations proves closure. Its central primitive idempotents decompose \((V,W,\mu)\) into independent components \((V_i,W_i,\mu_i)\). Cross terms vanish by the two centroid identities for an idempotent. Let \(D_i\) be the corresponding local centroid factor. Every ordinary algebra isomorphism preserves this decomposition as an unordered set and induces ring isomorphisms between matched \(D_i\).

Use the following raw sufficient class, with a possible fixed extra component described below. Require each non-extra component to have \(V_i\) free of rank \(a_i\) and \(W_i\) free of rank one over \(D_i\). Write \(K_i=D_i/\mathfrak m_i\), \(f_i=[K_i:F]\), and \(L_i=\dim_{K_i}D_i\) for the length, using the unique coefficient field in the local factor. Each non-extra component must satisfy one of these two explicit tests:

- The maximal ideal of \(D_i\) is principal. Then \(D_i\simeq K_i[t]/t^{L_i}\), including the field case \(L_i=1\).
- The length \(L_i\) is even and the free input rank \(a_i\) is odd. This case permits arbitrary finite commutative local centroid rings.

The allowed extra component is the scalar-multiple class of the full symmetric square \(\mathbb F_3^2\times\mathbb F_3^2\to\operatorname{Sym}^2(\mathbb F_3^2)\). More directly, its two raw dimensions are 2 and 3 and its induced linear map on the symmetric square is invertible. These conditions recognize it. It has scalar centroid and odd total bimap dimension five. The two determinant contributions of a self-map are \(\det g\) and \(\det\operatorname{Sym}^2g=(\det g)^3\), hence every self-map has even total determinant. With more than one such component, exchanging two isomorphic copies via a map and its inverse gives determinant \((-1)^5=-1\). A single such component allows even-dimensional inputs when all other bimap components have even total dimension.

**Theorem.** On the raw class above, \(E\) is in deterministic polynomial time. The promised \(R\) comparison has a deterministic polynomial-time endpoint label and therefore compiles to a fixed ordinary YES or NO instance on its promise. On arbitrary pairs in the raw class, the same label test combined with one ordinary isomorphism guard gives the even-isomorphism decision. If every non-extra factor is principal, the ordinary guard itself is in deterministic polynomial time.

For a principal factor with a nonsingular symmetric Gram matrix \(B_i\) over \(D_i\), let \(d_i=\det(\bar B_i)\in K_i^\times\). The exact criterion for its contribution to be sign-rigid is
\[
\begin{cases}
L_i\equiv0\pmod4\ \text{or }a_i\text{ odd},&L_i\text{ even},\\
L_i\equiv1\pmod4,\quad f_i\text{ even},\quad a_i\equiv2\pmod4,\quad d_i\text{ nonsquare},&L_i\text{ odd}.
\end{cases}
\]
All components accepted by the even-length odd-rank test are sign-rigid. Overall \(E\) is true precisely if one of the non-extra components fails the displayed local criterion, or at least two extra components occur.

## Raw recognition and reduction to local Gram matrices

A vector-space section \(V\to J\) writes the algebra as \(F1\oplus V\oplus W\), with all other radical products zero. Every bimap transporter extends by fixing the unit; any shear \(V\to W\) gives an additional lift and has determinant one. Thus the algebra orientation equals the determinant on \(V\oplus W\).

Compute the radical and the primitive idempotents of the centroid by deterministic finite-algebra algorithms at the fixed base field. One can also compute the nilpotent radical of a finite commutative algebra as the kernel of \(z\mapsto z^{3^u}\) once \(3^u\) exceeds the algebra dimension. Primitive idempotents of its reduced quotient lift uniquely by raising any representative to that same power. For \(K=D/\mathfrak m\) of order \(q=3^f\), the coefficient field inside \(D\) consists of roots of \(z^q=z\). An element of \(K\) lifts there by raising any representative to \(q^u\) for sufficiently large \(u\); the difference of representatives is nilpotent, and \((z^q-z)^{q^u}=0\) shows the required fixed-point condition. This gives a computable \(F\)-basis of the coefficient field. Standard deterministic algorithms at fixed \(F\) suffice for the centroid operations. [Chistov, Ivanyos and Karpinski](https://theory.cs.uni-bonn.de/marek/publications/85169-cs.pdf)

Check freeness of a finite \(D\)-module by lifting a \(K\)-basis modulo \(\mathfrak m\), expanding the trial \(D\)-basis against any \(F\)-basis of \(D\), and testing that the expansion is a basis. The lifts generate by nilpotence, so a free module passes. The principal-ideal test is \(\dim_K\mathfrak m/\mathfrak m^2\le1\). If that dimension is one, any generator \(t\) modulo \(\mathfrak m^2\) generates \(\mathfrak m\) by nilpotence, and the powers \(1,t,\ldots,t^{L-1}\) are a \(K\)-basis by the nilpotence index and the unit leading coefficient of any shortest proposed relation. An arbitrary basis choice is allowed and its raw orientation will be calibrated below.

Choose free module bases and identify \(\mu_i\) with \(x^T B_i y\) in \(D_i\). Nondegeneracy makes \(B_i\) invertible. If the reduction modulo \(\mathfrak m_i\) had a kernel vector, lift one with a unit coordinate and multiply it by a nonzero element of \(\operatorname{Ann}_{D_i}(\mathfrak m_i)\), obtaining a nonzero vector killed by \(B_i\). Gram–Schmidt works over these rings since \(2\) is invertible: a nonsingular symmetric pairing has a unit diagonal value after trying sums of basis vectors, and the corresponding line splits orthogonally. Each diagonal unit can be replaced by its coefficient-field representative of the same residue because squaring is bijective on the odd-order group \(1+\mathfrak m_i\). Thus \(B_i\) is congruent to a constant nonsingular form over \(K_i\). Over a finite field of odd order, its rank and square discriminant classify congruence. For example, after rescaling diagonal entries to \(1\) or one fixed nonsquare \(u\), pairs \(u,u\) can be changed to \(1,1\), since \(x^2+y^2=u\) has a solution by intersecting two subsets of size \((q+1)/2\). Similarity allows an arbitrary output scalar, so the square discriminant remains an invariant precisely for even free rank. Deterministic finite-field identifications use [Lenstra](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf).

## The exact character on one component

A component transporter consists of a centroid ring isomorphism \(\sigma:D\to D'\), followed by \(D'\)-linear maps with input matrix \(P\) and output scalar \(w\), satisfying
\[
P^T B' P=w\,\sigma(B).
\]
Let \(N:K'^\times\to F^\times\) be the norm. It is the quadratic character since the target is \(\mathbb F_3^\times\). Write \(\det_F\sigma\) in the chosen \(F\)-bases of the rings. The combined ground-field determinant is
\[
 N(\det\bar P\cdot\bar w)^{L}(\det_F\sigma)^{a+1}.
\]
Indeed the linear parts are measured on each graded layer of the maximal-ideal filtration. Each copy of the residue field sees the corresponding residue matrix, whose ground-field determinant is the norm of its residue-field determinant. There are \(L\) copies counted with multiplicity across the layers. The semilinear pullback \(\sigma\) acts on each of the \(a+1\) free coordinates, giving the second factor. This establishes the even-length odd-rank case without any restriction on the ring automorphism group. For even \(L\) and even \(a\), it shows that the determinant is exactly the sign of \(\sigma\).

For the principal case use power bases \(1,t,\ldots,t^{L-1}\) with the same model of \(K\) at matched endpoints. A ring isomorphism acts by residue Frobenius \(x\mapsto x^{3^j}\) and maps \(t\) to \(s t+\) higher terms, with \(s\in K^\times\). For \(L=1\) take the exponent of \(s\) as zero. Its determinant is
\[
  \det_F\sigma=(-1)^{j(f-1)L}N(s)^{L(L-1)/2}.
\]
The determinant of one Frobenius on \(K\) is \((-1)^{f-1}\), seen by its cyclic permutation of a normal basis. The map on the \(t^i\) layer acts as Frobenius followed by multiplication by \(s^i\).

If \(L\) is even, the linear-part norm disappears. Frobenius contributes \(+1\), and the \(s\)-factor can be negative exactly when \(L\equiv2\pmod4\) and \(a\) is even. Such a choice gives an actual self-map since the form can be made constant and \(t\) can then be scaled without modifying it. Otherwise every relative map of matching blocks has sign \(+1\) in the power bases.

If \(L\) is odd and \(a\) odd, multiplying each input coordinate by a nonsquare unit \(v\) and the output by \(v^2\) gives an odd self-map. If \(L\equiv3\pmod4\) and \(a\) is even, nonsquare scaling of \(t\) gives an odd self-map. For the remaining odd-length case with \(a\) even, odd \(f\) gives an odd ordinary orthogonal reflection on any nonsingular diagonal line. Now suppose \(L\equiv1\pmod4\), \(a,f\) are both even. For a square \(z\in K^\times\), put \(\rho(z)=N(u)\) for either square root \(u\). This is well-defined because \(N(-1)=1\), and it can be evaluated directly as \(z^{(q-1)/4}\). With \(d,d'\) the two residue discriminants, the ground-field sign from the determinant congruence equation is
\[
  N(\bar w)^{a/2+1}\,\rho\big(d^{3^j}/d'\big)\,(-1)^j.
\]
The square argument is defined because \(a\) is even and similarity preserves the square discriminant class. If \(a\equiv0\pmod4\), a nonsquare \(\bar w\) gives an odd self-map. That choice is realized because scaling an even-rank form preserves its congruence class. When \(a\equiv2\pmod4\), the \(w\)-factor disappears. Since
\(\rho(d^{3^j-1})=N(d)^{(3^j-1)/2}=N(d)^j\),
the Frobenius contribution is \(+1\) for all \(j\) precisely when \(d\) is nonsquare. If \(d\) is square, the \(j=1\) ring automorphism extends by congruence of the constant transformed form and gives odd sign. Hence the stated criterion is exact and every failure gives an actual odd witness. In the rigid case every relative map has sign \(\rho(d/d')\) in the common power-basis model.

## Witness-free endpoint assembly

All the rigid non-extra blocks have even total dimension over \(F\). In the odd-length case this follows from even \(f\); in the even-length case it is automatic. Therefore any block permutation contributes determinant \(+1\) if at most one extra block is present. For each residue field degree choose a common abstract model on the two inputs and a common nonsquare representative \(d_f\) in the degrees that need it. Finding a nonsquare is deterministic polynomial time at fixed characteristic. For example construct the field arithmetic, factor \(q-1\) only at two, and repeatedly take square roots of \(-1\) until reaching maximal two-power order. Each quadratic known to split can be solved by taking gcds against the three values of successive trace-dual coordinates. An element with maximal two-power order is a nonsquare.

Choose free module bases on each endpoint and expand them over the chosen ring bases, ordered by components, with \(1\) first. For the extra component use a basis of its two-dimensional input and the induced symmetric-square basis on its output. Let \(\Delta(C)\in\{+1,-1\}\) be the determinant of this adapted basis in the raw input coordinates. Multiplication within \(J\) is independent of chosen lifts of \(V\), and changing these lifts has determinant one. Let
\[
 \varepsilon(C)=\Delta(C)\prod_{\substack{i\text{ principal}\\ L_i\text{ odd}}}
            \rho_i(d_i/d_{f_i}),
\]
where the product is evaluated only in the all-even case. For a matching ordinary pair the remaining local characters, including the extra component, are \(+1\) in their adapted bases. Since the chosen representative depends only on field degree and the odd rigid blocks have nonsquare discriminant, the product of their characters is the quotient of the two endpoint products. The raw relative determinant is precisely \(\varepsilon(C')/\varepsilon(C)\). This holds for every ordinary isomorphism, with arbitrary matching of isomorphic factors. Consequently the rule can output fixed ordinary NO on label mismatch and the ordinary comparison on label match. If the signed test is taken without rigidity promise, any ordinarily isomorphic pair having an odd self-map admits both signs and only the ordinary guard is needed. An explicit same-field ordinary algebra-isomorphism compiler follows from [Grochow and Qiao](https://arxiv.org/abs/1907.00309).

In the all-principal case no ordinary oracle is needed: compare the multisets of \((L_i,f_i,a_i)\), recording the residue square discriminant for even \(a_i\), and compare the number of extra blocks. Necessity follows from centroid module and form classification; sufficiency follows from matching centroid ring models and the congruence or similarity results above. This finishes both tests on the raw class.

## Exact transfer to and from a narrow centroid format

Let \(D\) be any even-dimensional commutative local \(F\)-algebra, of even length over its residue field. Take the local cube-zero algebra whose bimap is the dot product \(D^a\times D^a\to D\) plus one copy of the extra symmetric-square component above. The dot-product component has centroid exactly \(D\). For a centroid operator \((p,q)\), evaluating on distinct coordinate unit vectors forces \(p(e_i)\) to have no other coordinate, and comparing \(\mu(e_i,z e_i)\) forces \(q(z)=q(1)z\). Nondegeneracy then gives \(p=q(1)I\). The extra component has centroid \(F\): evaluating the balance identity on the two distinct basis vectors makes the two off-diagonal matrix entries vanish and the diagonals agree. Both components are intrinsic and distinguishable by their output rank over the corresponding centroid factor.

If \(a\) is odd, the dot-product component has even sign for every semilinear map, and the extra component is sign-rigid. Ordinary isomorphism of the produced algebras is still exactly ordinary isomorphism of the original rings \(D\), by centroid invariance and the coordinatewise lift of every ring isomorphism. In particular this solved orientation family can contain ordinary TI-complete comparisons, by feeding in the even-dimensional scalar-residue rings from the existing [weighted-character construction](https://github.com/Dugongue/MathProofs/tree/main/TernaryTensorReductionTheorems), which have even length. One may let \(a\) grow while keeping it odd.

If \(a=2\), the combined sign of a transporter on the dot-product component is instead exactly \(\det_F\sigma\) for the induced centroid isomorphism, as \(L\) is even. Taking consistent raw coordinate frames for the two copies of \(D\) in the input and its one copy in the output makes this exact in the original ring bases. Every centroid isomorphism extends coordinatewise, and the extra component has fixed reference bases giving determinant \(+1\) for every map. Thus both unrestricted tests in the question on even-dimensional scalar-residue local cube-zero \(D\) reduce exactly to the special two-component format with one free input rank-two centroid component and the fixed extra piece. This identifies where the full determinant can remain in otherwise small relative dimensions: an even-length centroid of arbitrary embedding dimension can carry the whole remaining sign. It gives no general algorithm for that centroid case.

These are informal proofs. Publication priority for their combination is unverified.
