# Determinant norms on Frobenius cycles of transporters

Fix a finite field \(k=\mathbb F_q\), let \(k_e=\mathbb F_{q^e}\), and let \(F\) be arithmetic Frobenius on \(\bar k\). Let a linear algebraic group \(G\) over \(k\) act algebraically on objects \(x,y\) defined over \(k\). Fix a \(k\)-homomorphism \(\delta:G\to D\) to a torus. For three-tensors take \(G=\prod_i\mathrm{GL}(V_i)\), \(D=\mathbb G_m^3\), and \(\delta\) to be the three determinants. Let \(P\) be the transporter \(x\to y\), and let \(H\) be the reduced stabilizer of \(x\). Reduction preserves all points over fields, and over the perfect base it gives a smooth group. If there is a geometric transporter, the reduced transporter is a right torsor under \(H\) on geometric points. Write \(H^0\) for its identity component and \(\Gamma=H/H^0\) for the finite geometric component group.

The quantity below records how determinant information is distributed over the Frobenius cycles of the transporter components. It gives all norm-determinant tests in all extension degrees, and it retains multiplicities that a yes/no profile loses.

## 1. A finite cover that carries the determinant information

The Lang map \(\lambda:D\to D\), given by \(z\mapsto F(z)z^{-1}\), is a finite étale isogeny with kernel \(D(k)\). For a split torus it is coordinatewise exponentiation by \(q-1\). In general, on the character lattice its determinant is nonzero and prime to the characteristic, since a Frobenius endomorphism of the lattice is \(q\) times an automorphism of finite order. Pull this isogeny back along \(\delta\). The resulting group and transporter are
\[
 \widetilde G=\{(g,z):\lambda(z)=\delta(g)\},\qquad
 \widetilde P=\{(g,z):g\in P,\ \lambda(z)=\delta(g)\}.
\]
The second is a transporter for the action of \(\widetilde G\) through its first coordinate. Both projections are finite étale, and \(D(k)\) acts on the fibers by multiplying the second coordinate. This construction gives an actual geometric cover, independent of frames and choices of transporters. The Lang torsor and its use for multiplicative characters are classical. Here it is applied to the component torsors of tensor and other isomorphism problems. [SGA 4½, Exposé VI](https://grothendiecksga.com/read/sga4.5/en/VI_1.html)

Write \(\widetilde H\) for the preimage of \(H\) and use superscript zero for its identity component. Projection takes \(\widetilde H^0\) onto \(H^0\). Indeed finite étale projection is closed and preserves dimension, and the identity components have the same dimension by geometric translation of components. A proper closed subset of the irreducible \(H^0\) has lower dimension. Identify \(D(k)\) with the central kernel \(\{(1,a):a\in D(k)\}\) and put \(D_0=D(k)\cap\widetilde H^0\).

For every \(e>0\) one has
\[
 N_{k_e/k}\bigl(\delta(H^0(k_e))\bigr)=D_0=\delta(H^0(k)).
 \tag{1}
\]
For the inclusion in \(D_0\), lift \(h\in H^0(k_e)\) geometrically to \((h,z)\in \widetilde H^0\). Then \(F^e(h,z)(h,z)^{-1}=(1,N\delta(h))\), by telescoping \(F(z)z^{-1}=\delta(h)\). Conversely given \(a\in D_0\), solve \(F^e(h,z)(h,z)^{-1}=(1,a)\) in the connected \(\widetilde H^0\) by Lang's theorem. The projection \(h\) is \(k_e\)-rational and the same telescoping shows \(N\delta(h)=a\). The last equality in (1) takes \(e=1\). This proves norm surjectivity onto the base determinant image even when the determinant kernel is disconnected. [Lang, Algebraic Groups Over Finite Fields](https://wstein.org/papers/bib/Lang-Algebraic_Groups_Over_Finite_Fields.pdf)

Set \(M=D(k)/D_0\). The geometric components of the cover over any one geometric component of \(P\) form an \(M\)-torsor. To check this, two lifts over arbitrary points of that component differ, after moving one point to the other by \(\widetilde H^0\), by an element of the central kernel \(D(k)\). Such an element preserves the lift component exactly when it belongs to \(\widetilde H^0\). The analogous component group of \(\widetilde H\) is a central extension of \(\Gamma\) by \(M\).

A geometric component \(\xi\) of \(P\) has a \(k_e\)-point exactly when \(F^e\xi=\xi\). The forward implication is immediate. For the reverse, pick \(u\in\xi(\bar k)\), write \(F^e(u)=uh\) with \(h\in H^0\), and use Lang to solve \(vF^e(v)^{-1}=h\). Then \(uv\in \xi(k_e)\). All the \(k_e\)-points in this component form a right coset of \(H^0(k_e)\). By (1) their determinant norms fill exactly one \(D_0\)-coset. On the \(M\)-torsor of components above \(\xi\), the map \(F^e\) translates by that coset. Indeed above a rational point \(u\) any lift \((u,z)\) goes to \((u,N\delta(u)\,z)\), again by telescoping.

## 2. The weighted cycle formula

For each Frobenius cycle \(C\) of geometric components of \(P\), write \(d_C\) for its length and choose \(u\in\xi(k_{d_C})\) on any component in it. Define its weight
\[
 a_C=[N_{k_{d_C}/k}\delta(u)]\in M .
\]
Changing \(u\) within the component multiplies by an element of \(D_0\), by (1). Moving to another component of the cycle conjugates \(u\) by Frobenius, which leaves the norm unchanged. Thus \(a_C\) is well defined.

For each \(e\), let \(B_e\in\mathbb Z[M]\) count the \(F^e\)-fixed transporter components by their norm class. Write \([a]\) for the basis vector of the group ring, with \([a][b]=[ab]\). Then
\[
 B_e=\sum_{C\colon\,d_C\mid e} d_C [a_C^{\,e/d_C}].
 \tag{2}
\]
Indeed \(F^e\) fixes every member of a cycle of length dividing \(e\), and the norm of a representative from \(k_{d_C}\) over \(k_e/k\) is its smaller norm to the power \(e/d_C\). Formula (1) fills the whole represented \(D_0\)-coset at degree \(e\). When \(P\) is geometrically empty, every count is zero by convention.

In particular the degrees allowing a prescribed norm \(b\in D(k)\) are a finite union of sets
\[
  \{e=d_C r:\ r>0,\ a_C^r=[b]\}.
\]
Each nonempty term is one arithmetic progression in \(r\) modulo \(\operatorname{ord}(a_C)\). For norm one the term is just the divisibility cone \(d_C\operatorname{ord}(a_C)\mid e\). Thus a component can acquire a rational transporter before its determinant norm becomes trivial. The latter delay is measured by its weight order in \(M\).

The full counts recover the weighted cycles. Let \(W_d=\sum_{d_C=d}[a_C]\), and let \(\psi_j\) be the group-ring endomorphism induced by \(a\mapsto a^j\). Since \(\psi_i\psi_j=\psi_{ij}\), ordinary divisor Möbius inversion in (2) gives
\[
  d\,W_d=\sum_{j\mid d}\mu(j)\,\psi_j(B_{d/j}).
  \tag{3}
\]
To see this, expand each \(B_{d/j}\), group terms by a divisor \(r\mid d\), and use \(\sum_{j\mid d/r}\mu(j)=0\) for \(r<d\) and \(1\) for \(r=d\). In particular the right side has nonnegative coefficients divisible by \(d\). Equivalently the coefficient of \(u^e\) in \(u\,\frac{d}{du}\log\) of the following product is \(B_e\).
\[
 \prod_C(1-[a_C]u^{d_C})^{-1}.
\]
Equivalently, for \(b\in D(k)\), the coefficient of \([b]\) in \(B_e\) equals the number of fixed geometric components of \(b^{-1}F^e\) on the cover divided by \(|M|\). Each relevant fiber is an \(M\)-torsor, on which a translation either fixes every component or has no fixed point. This gives the same data as ordinary fixed-point counts on a family of twists of one cover.

## 3. Composition and independent products

The connected group \(D_0\) is the same for all representatives of one geometric orbit defined over \(k\). To verify this, choose any finite extension where two representatives are isomorphic. Their connected stabilizers there are conjugate by a rational transporter, so their determinant images there agree. Apply (1) to both images to obtain equality over \(k\). Thus the finite label group \(M\) can be used throughout one geometric orbit.

Fix \(e\). For composable comparisons \(x\to y\to z\) having \(k_e\)-transporters, multiplication of representatives induces a map from pairs of \(F^e\)-fixed components to \(F^e\)-fixed components of \(P_{xz}\). It is well defined on components because \(H^0_y\) and \(H^0_x\) are conjugate by the first transporter. For any fixed output component and any first component there is exactly one second component lying over the output. To see this, choose a rational representative \(w\) of the output and \(u\) of the first, and take the component of \(wu^{-1}\). This does not depend on the choices. Thus all fibers have cardinality \(|\Gamma_y^{F^e}|\). Norm labels multiply, giving the exact identity
\[
 B_e(x,y)B_e(y,z)=|\Gamma_y^{F^e}|B_e(x,z). \tag{5}
\]
This only requires the three objects to belong to the same ordinary orbit over \(k_e\). In particular the divided measure \(\nu_e=B_e/|\Gamma^{F^e}|\) is a probability measure there, multiplicative under composition by convolution. It is uniform on a coset of the image subgroup of the component norm: each fixed component of \(P_{xy}\) is a translate of a fixed component of \(H_x\), and taking the norm label on the latter is a homomorphism onto that subgroup.

One spectral consequence is immediate. For a complex character \(\chi:M\to\mathbb C^\times\), evaluate \(\nu_e(x,y)\) under \([a]\mapsto\chi(a)\) and set the value to zero where there is no \(k_e\)-transporter. On each ordinary \(k_e\)-orbit the resulting matrix is either zero, when \(\chi\) is nontrivial on the image subgroup, or is positive semidefinite of rank one. In the latter case choose one representative \(r\) and put \(u_x=\chi(\nu_e(r,x))\). It has modulus one by uniformity on the coset. Then (5) gives the \((x,y)\)-entry \(\overline{u_x}u_y\). This provides a consistent phase for each surviving character, with no chosen transporter appearing in its definition.

For independent problems with product transporter and with determinant labels multiplied in the same torus, use the quotient by \(D_{01}D_{02}\). Two source cycles of lengths \(d_1,d_2\) and weights \(a_1,a_2\) give \(\gcd(d_1,d_2)\) product cycles of length \(L=\operatorname{lcm}(d_1,d_2)\), all with weight
\[
 a_1^{L/d_1}a_2^{L/d_2}
\]
in that quotient. This follows by taking the diagonal Frobenius action, choosing representatives rational over \(k_L\), and multiplying their norms. If the labels live in separate tori, use the corresponding pair of weights in the product quotient. These laws give the output data without re-enumerating individual transporters of the product.

## 4. Coprime-degree descent

For any extension degree \(e\) coprime to \(|\Gamma|\), the exact norm relation is
\[
 N_{k_e/k}\delta(P(k_e))
     =\bigl\{\delta(v)^e:v\in P(k)\bigr\}\,D_0 .
 \tag{4}
\]
Proof is needed only for a norm \(b\) attained on \(P(k_e)\). Its full norm fiber is a coset of the kernel of \(N\delta\) on \(H(k_e)\). Project that coset to the geometric component set. The image is a torsor under a subgroup of \(\Gamma\). It is stable under \(F\), and \(F^e\) acts as the identity there. Thus the cyclic group of order \(e\) acts compatibly on a torsor of coprime order. It has a fixed point: choosing an origin presents the action by a cocycle, and its graph and the trivial graph are complements of the normal Hall subgroup in the semidirect product. Schur–Zassenhaus conjugates them by an element of that subgroup, since the cyclic quotient is solvable. The corresponding torsor point is fixed. In our situation its component contains \(v\in P(k)\) by Lang. Choose \(u\) in the original norm fiber on this component. Then \(u=vh\) for \(h\in H^0(k_e)\), and \(b=\delta(v)^eN\delta(h)\). This gives one inclusion by (1). Conversely choose \(h\in H^0(k_e)\) to realize any desired connected norm via (1). When \(e\) is prime, the fixed-point step needs only orbit counting modulo \(e\). 

If \(e\) is also coprime to the exponent of \(D(k)\), the \(e\)-th power automorphism of \(D(k)\) takes the entire base determinant profile bijectively onto the entire extension norm profile. In particular a prescribed base determinant is attainable exactly when its \(e\)-th power occurs as an extension norm. For connected \(H\), (4) holds for every degree \(e\). For instance in quiver-representation isomorphism the stabilizer is the unit group of the endomorphism algebra, a nonempty Zariski-open subset of a linear space and hence connected. On an ordinary positive comparison the norm-one extension degrees are then exactly the multiples of the order of the determinant coset of any one base isomorphism.

## 5. One explicit large extension suffices on arbitrary tensors

For ordinary or signed tensor transporters there is also an elementary version with an explicit, input-computable choice of a single extension degree. Choose a prime \(\ell\nmid|\prod_i\mathrm{GL}_{n_i}(k)|\). Candidate primes above a prescribed polynomial threshold can be screened by modular powers. There is always such a prime of polynomial magnitude in the dense input length, for fixed \(k\): the ambient base group order has \(O(\sum_i n_i^2\log q)\) bits, so only that many distinct prime divisors need excluding, and a polynomial interval supplies more primes. Deterministic trial division up to that bound suffices. A fixed-characteristic deterministic finite-field construction supplies \(k_\ell\). [Shoup, New Algorithms for Finding Irreducible Polynomials over Finite Fields](https://www.shoup.net/papers/detirred.pdf)

Fermat's congruence \(q^\ell\equiv q\bmod\ell\), together with the general-linear order formula, implies that \(\ell\) does not divide the corresponding ambient group order over \(k_\ell\). Each nonempty transporter fiber defined by an exact prescribed base determinant tuple, or by a prescribed norm-determinant tuple, is the coset of a subgroup of that ambient finite group. Its size is coprime to \(\ell\). Frobenius permutes the fiber in cycles of length \(1\) or \(\ell\), so there is a fixed transporter. Conversely every base witness extends. Thus if \(E_T\) is the set of all determinant tuples of transporters over a field \(T\), then
\[
 E_{k_\ell}\cap (k^\times)^3=E_k,\qquad
 N_{k_\ell/k}(E_{k_\ell})=\{a^\ell:a\in E_k\}.
\]
No stabilizer computation is needed. The power map is invertible modulo \(q-1\) since the ambient base order is divisible by \(q-1\) for any positive mode dimension. Ordinary extension-field TI queries in a prospective algorithm compile to ordinary TI over \(k\) by restriction of scalars and marking a common generator of the coefficient field. [Tensor-system compilation](https://arxiv.org/html/2306.03135v2#S4) These results give a single-extension equivalence uniformly above any polynomial degree threshold. The earlier prime-probe result used multiple tests and unknown geometric component sizes.

## 6. An explicit prediction on square tensors

The two extensions tests can diverge by an unbounded factor at powers of two. Take \(k=\mathbb F_3\), \(n=2^t\) with \(t\ge2\), let \(v_1,\ldots,v_n\) be a basis and \(v_0=-\sum_{i=1}^n v_i\), and set \(T=\sum_{i=0}^n v_i^{\otimes3}\). Its geometric stabilizer is its scalar triples of product one times simultaneous simplex permutations. Here is a short justification. Contraction in any mode gives \(\operatorname{diag}(x_1,\ldots,x_n)+x_0{\bf1}{\bf1}^{\mathsf T}\), with \(\sum_i x_i=0\). For \(x_0=0\) the rank is the support size. For \(x_0\ne0\) and support size \(r<n\) of the other coordinates, the rank is \(r+1\), by a principal minor on that support and one unused index. If the support is all \(n\), rank is at least \(n-1\). Thus the projective rank-two lines are exactly the lines \(e_i-e_j\) in the coefficient hyperplane. Two such lines span a third precisely when their index pairs meet. The maximal cliques of size \(n\) in that adjacency graph are the stars, so a projective symmetry permutes the indices. A symmetry fixing each root line is scalar, since it fixes the basis \(e_i-e_0\) and all pairwise differences of that basis. The rank-two contractions also identify the primal two-planes in the other modes for each pair of indices. These planes force the same permutation in all modes. The remaining three scalars have product one. This argument applies over the algebraic closure.

Let \(S\) be obtained from \(T\) by reflections in modes one and two. A fixed ordinary transporter has determinant tuple \((-1,-1,1)\). Every simultaneous simplex permutation contributes the same sign to each mode, and any scalar triple \((u,v,w)\) contributes \((u^n,v^n,w^n)\) with \(uvw=1\). For the absolute signed test over \(k_e\), the product of the three determinants forces the permutation to be even. The other requirements are exactly that \(-1\) be an \(n\)-th power in \(k_e^\times\). For \(n=2^t\) this means \(2^{t+1}\mid3^e-1\). For odd \(e\) the valuation \(v_2(3^e-1)\) is one. For even \(e\) it is \(2+v_2(e)\): factor out the odd part of \(e\), use \(3^2-1=8\), and then each additional squaring adds one because \(3^{2j}\equiv1\bmod8\). Thus the absolute determinant-one comparison holds exactly when \(2^{t-1}\mid e\).

For the norm-one test, all geometric components are fixed by base Frobenius, and the connected determinant image over \(k\) is trivial since \(n\) is even. The two possible degree-one labels are \((-1,-1,1)\) and \((1,1,-1)\). By (2) the degree-\(e\) labels are those tuples raised to the \(e\)-th power. Consequently the norm-one comparison holds exactly when \(2\mid e\), for every \(t\). Ordinary TI accepts in every degree. This separates all three measurements and produces a gap between norm-one and absolute determinant-one acceptance that grows with \(n\).


The same discrepancy occurs for a different group action. Let \(J_n\) be one nilpotent Jordan block and compare it with \(gJ_ng^{-1}\) over \(\mathbb F_3\), where \(g\) has determinant minus one. Its centralizer is the unit group of \(\mathbb F_3[J_n]\). This group is connected, and the determinant of a polynomial unit is the \(n\)-th power of its constant term, because the remainder is nilpotent and strictly triangular. With \(n=2^t\), the determinant coset of the conjugators has nontrivial degree-one norm label, and the weighted-cycle rule again yields the even degrees. An absolute determinant-one conjugator exists precisely when minus one is an \(n\)-th power, so the same \(2^{t-1}\) threshold follows. Here there is just one geometric transporter component, showing that the gap can arise entirely within a connected stabilizer.

## 7. The same construction distinguishes absolute and norm constraints

Write \(\widetilde G^{(d)}\) for the pullback of \(z\mapsto F^d(z)z^{-1}\) along \(\delta\). For \(d\mid e\), let \(N_{e,d}(z)=\prod_{j=0}^{e/d-1}F^{dj}(z)\) on the geometric torus. The telescope
\[
 F^d(N_{e,d}(z))\,N_{e,d}(z)^{-1}=F^e(z)z^{-1}
\]
gives a canonical map
\[
 \widetilde G^{(e)}\longrightarrow\widetilde G^{(d)},\qquad
 (g,z)\longmapsto (g,N_{e,d}(z)).
\]
The maps compose along divisibility chains. The norm on the geometric torus is a finite étale isogeny: on characters, the eigenvalues of the algebraic Frobenius isogeny all have absolute value \(q\), so the relevant finite geometric series is invertible over the rationals, and its determinant is prime to the characteristic because it reduces to the identity there. The map of covers is onto geometrically, with central kernel consisting of \(z\in D(k_e)\) with \(N_{k_e/k_d}(z)=1\).

At degree \(e\), points on the fixed cover \(\widetilde G^{(1)}\) lift exactly when \(N_{k_e/k}\delta(g)=1\). The sufficiency is Hilbert 90 for the finite torus point group, which follows from Lang as in (1), or directly by solving \(F(z)z^{-1}=\delta(g)\) geometrically and using the telescoping relation to see \(F^e(z)=z\). Points on the changing cover \(\widetilde G^{(e)}\) lift exactly when \(\delta(g)=1\), since \(F^e(z)z^{-1}=1\) on its rational points. The same statements apply to the transporter subvarieties. Thus the example in Section 6 compares the fixed cover with the level-\(e\) cover, two functorial constructions that agree at \(e=1\).

The known implication for the original problem is precise. If a polynomial-size ordinary tensor-system construction preserves existence of a base-field transporter for the fixed Lang cover, it proves \(\mathrm{TI}_{\mathrm{SL}}\le_T\mathrm{TI}\) over the base field. The elementary prime test in Section 5 gives another sufficient formulation with one extension of polynomial degree selected uniformly from the ambient dimensions. Testing only uncovered transporters forgets the cycle weights. In the simplex example, the uncovered comparison is positive in every degree and cannot reproduce either of the two other degree profiles.

## Scope

The theory starts from the weights of Frobenius cycles rather than from a chosen determinant-one witness or a yes/no test. Its consequences include the prime test, the finite-cycle formulas, and the explicit divergence of two extension predicates. The uniform reduction from the extension norm predicate to ordinary TI, which would close the original worst-case question, is still open. No efficient general computation of the weighted component data is used or claimed.
