# Signed isomorphism of local Gorenstein rings over F3

Let \(F=\mathbb F_3\). An input is a multiplication table of a commutative unital local \(F\)-algebra \(D\) in an ordered \(F\)-basis, with maximal ideal \(\mathfrak m\), residue coefficient field \(K\), and length \(L=\dim_K D\). Write \(f=[K:F]\) and \(S=\operatorname{Ann}_D(\mathfrak m)\) for the socle. The ring is Gorenstein if \(\dim_K S=1\). Assume \(L\) is even. For two inputs, the signed isomorphism question asks for a ring isomorphism with a specified determinant \(\eta\in\{+1,-1\}\) in the input bases. The special case \(D'=D,\eta=-1\) gives the odd-automorphism test. The case \(\eta=+1\) gives the relative orientation test on the promise of ordinary isomorphism and all-even automorphisms.

The following classes admit deterministic polynomial-time many-one reductions of this signed question to ordinary ternary tensor isomorphism over \(F\).

1. All local Gorenstein rings of even residue degree.
2. Local Gorenstein rings of arbitrary residue degree with \(\mathfrak m^4=0\).
3. Local Gorenstein rings of arbitrary residue degree with a polynomial-time computable characteristic square-zero ideal \(I\) for which \(\dim_F(\operatorname{Ann}(I)/I)=O(\log n)\), where \(n\) is the input size. An allowed intrinsic choice is a specified power of \(\mathfrak m\). This includes all Gorenstein rings with symmetric radical Hilbert function and odd socle degree.

These reductions work with raw multiplication tables. They use named systems of linear and bilinear maps between finite-dimensional \(F\)-spaces, interpreted as tensors of order at most three. Each system has a bounded number of tensors and is converted into one ordinary ternary tensor comparison by the [Grochow–Qiao–Tang–Zhang tensor-system compiler](https://arxiv.org/html/2306.03135v2#S4). Mismatched intrinsic dimensions or any preliminary answer independent of the oracle can be sent to fixed ordinary YES or NO instances.

## Preparation and determinant conventions

The radical is the kernel of \(x\mapsto x^{3^a}\) once \(3^a\) exceeds \(\dim_F D\). This map is \(F\)-linear. Compute radical powers and annihilators by multiplication and linear algebra. The coefficient field \(K\) is the set of roots in \(D\) of \(x^{3^f}=x\), also the kernel of a linear map after subtracting \(x\). To see that it maps bijectively to the residue field, lift a residue element to \(x\) and raise \(x\) to \(3^{fa}\) for sufficiently large \(a\). The equality \((x^{3^f}-x)^{3^{fa}}=0\) proves that this lift is a root. Distinct roots cannot differ by a nonzero nilpotent. Work in the same finite-field model at both endpoints, using deterministic finite-field identifications. [Lenstra, Finding isomorphisms between finite fields](https://pub.math.leidenuniv.nl/~lenstrahw/PUBLICATIONS/1991b/art.pdf)

Use the norm \(N(z)=N_{K/F}(z)\in\{+1,-1\}\), which also gives the quadratic character of \(z\). A nonsquare can be found deterministically in polynomial time. If \(2^a\) is the largest power of two dividing \(3^f-1\), start with \(-1\) and take a square root \(a-1\) times. At each step before order \(2^a\), the current element is a square and every root doubles its order. The final element is a nonsquare. To split a known split quadratic \(p(X)\), compute its gcd with \(\operatorname{Tr}_{K/F}(uX)-c\) modulo \(p\) for each \(c\in F\) and each member \(u\) of a trace-dual coordinate basis. Some coordinate separates the two roots, giving a linear gcd.

For a ring isomorphism \(\sigma:D\to D'\), write \(\tau=\sigma|_K\). In chosen \(K\)-bases its action on a \(K\)-space is a coordinate matrix followed on the right by coordinatewise \(\tau\). In the common finite-field model the ground-field determinant of this action is the norm of the matrix determinant times the ground-field determinant of \(\tau\) raised to the \(K\)-dimension. In particular the latter factor vanishes from the sign on \(D\) because \(L\) is even. All uses of adapted bases include a raw adjustment \(\Delta(D')/\Delta(D)\), where \(\Delta(D)\) is the determinant of the expanded adapted \(F\)-basis in the input \(F\)-basis. To ask for the raw sign \(\eta\), ask for
\[
\varepsilon=\eta\,\Delta(D)/\Delta(D')
\]
in those adapted bases.

## Even residue degree

Choose any generator \(\omega\) of \(S\) and a \(K\)-linear functional \(\lambda:D\to K\) with \(\lambda(\omega)=1\). Every nonzero ideal \(A\) contains \(S\), since for the largest \(j\) with \(\mathfrak m^j A\ne0\), this nonzero ideal is contained in \(S\). It follows that the pairing \(B(x,y)=\lambda(xy)\) is nondegenerate. Its radical would be an ideal on which \(\lambda\) vanishes. Let \(d\in K^\times\) be its Gram determinant in the chosen \(K\)-basis of \(D\). Define \(\omega',\lambda',d'\) at the second endpoint.

Write \(\sigma(\omega)=s\omega'\). The pairing identifies \(D\) with its \(K\)-dual, so there is a unique \(u\in D\) for which \(\lambda'\sigma=\tau\circ\lambda(u\,\cdot)\). Evaluating on \(\omega\) gives \(\tau(\bar u)=s\), so \(u\) is a unit. Multiplication by \(u\) induces the scalar \(\bar u\) on every radical quotient. Its determinant over \(K\) is \(\bar u^L\). Taking the determinant in \(B'(\sigma x,\sigma y)=\tau\lambda(uxy)\) gives
\[
(\det_K P)^2d'=s^L\tau(d),
\]
where \(P\) is the matrix of the linear part of \(\sigma\). The sign sought is \(N(\det_K P)\). Suppose \(f\) is even, so \(-1\) is a square in \(K'\). Choose \(v\in K'^\times\) with \(N(v)=\varepsilon\). The two square roots of a nonzero square have the same norm. Hence the required sign is equivalent to
\[
s^L\tau(d)/(d'v^2)\in(K'^\times)^4.
\]
The exponent \(L\) can be replaced by \(\ell=L\bmod 4\), which is either zero or two.

Here is the explicit constant-size tensor system. Include ring multiplication, the coefficient field and socle inclusions, and all needed scalar actions, so the induced action on the field is \(\tau\) and the induced action on the socle has scalar \(s\). If \(\ell=0\), use \(Z=K\) with frame \(z=1\). If \(\ell=2\), attach the \(K\)-line \(Z=S\otimes_K S\) via its bilinear product, with frame \(z=\omega\otimes\omega\). Its action has scalar \(s^\ell\) in the respective frames, including the \(\ell=0\) case. Add \(K\)-lines \(U,U_2\) and maps \(U\times U\to U_2\), \(U_2\times U_2\to Z\) with endpoint coefficients \(1,d\) at the source and \(1,d'v^2\) at the target. All scalar actions are part of the system. If \(a\) is the scalar of the map on \(U\), the first bilinear map forces the scalar on \(U_2\) to be \(a^2\). The second forces \(a^4=s^\ell\tau(d)/(d'v^2)\). Conversely, any fourth root gives the two line maps and extends \(\sigma\) to an isomorphism of systems. Thus the comparison is exact.

## Annihilator cancellation

Let \(I\) be an intrinsic square-zero ideal and put \(J=\operatorname{Ann}(I)\), \(M=J/I\), and \(i=\dim_K I\). The pairing \(B\) above identifies \(J\) with the orthogonal complement of \(I\). Indeed, if \(B(x,I)=0\), then \(\lambda\) vanishes on the ideal \(xI\), which must be zero. In particular \(I\subset J\) and \(D/J\) pairs perfectly with \(I\). At each endpoint choose a basis of \(I\), a basis of \(D/J\) dual to it in this pairing, and any basis of \(M\). Lift these bases and expand the resulting adapted basis of \(D\) over \(F\).

Let \(P_I,P_Q\) denote the two coordinate matrices of the semilinear maps on \(I,D/J\), respectively. The identity \(B'(\sigma x,\sigma y)=\tau\lambda(uxy)\) shows that
\[
\det_K P_I\det_K P_Q=s^i.
\]
In fact the pairing matrices on these dual bases are identities, and multiplication by \(u\) on \(I\) has determinant \(\bar u^i\) by the radical filtration of the \(D\)-module \(I\). The two residual semilinear field actions cancel over \(F\), because the two \(K\)-dimensions are equal. Thus the sign of the whole transporter in the adapted bases is exactly
\[
\det_F(\sigma|_M)\,N(s)^i.
\]
The identity is valid for every ring isomorphism, with no choice of an isomorphism needed to evaluate the endpoint frames.

If \(\dim_F M=O(\log n)\), attach the exterior algebra \(\Lambda_F M\) using its multiplication and its distinguished degree-one inclusion. Its explicitly represented size is polynomial. Let \(E=\bigwedge_F^{\dim M}M\) and attach its inclusion in the exterior algebra. The ring isomorphism induces the unique action on the exterior algebra, which is generated as a unital algebra by \(M\). In dimension zero use the unit line for \(E\). When \(i\) is even, marking a chosen volume of \(E\) at the source and \(\varepsilon\) times that volume at the target gives the required sign. When \(i\) is odd, use the following additional roles.

Attach the algebra \(C=F^2\) with its two primitive idempotents \(e_+,e_-\). Map them to \(w,-w\) in \(E\), where \(w\) is the chosen volume. The idempotents are permuted by multiplication of their labels by \(\delta=\det_F(\sigma|_M)\). Attach \(T=K\oplus K\) with its component projections implemented by the two idempotent actions of \(C\), and common scalar actions by \(K\). Attach the bilinear map from \(T\times T\) to \(S\) given by the sum of the diagonal coordinate products with coefficients \(c_+\omega,c_-\omega\). Choose the norms of \(c_+,c_-\) to be \(+1,-1\), respectively, at the source. At the target choose the norms to be \(\varepsilon,-\varepsilon\) in that order. A map on \(T\) extending the required tag permutation consists of two nonzero scalar maps with the common semilinear part \(\tau\). For a source label \(\xi\in\{+1,-1\}\), the scalar must be a square root of \(s\tau(c_\xi)/c'_{\delta\xi}\). These two square roots exist exactly when \(N(s)=\varepsilon\delta\). This is the desired sign. The quotient \(M\) is attached to \(D\) using an inclusion of \(J\) and a projection onto \(M\). The construction uses polynomial dimensions and a constant number of roles.

For the stated Hilbert-function application, suppose \(h\) is the last nonzero radical degree and \(h=2k-1\). The ideal \(I=\mathfrak m^k\) has square zero and length \(L/2\), by symmetry of the radical Hilbert function. Its annihilator has the same length and contains \(I\), so \(M=0\). In particular this works for standard graded Gorenstein rings of odd socle degree, whose Hilbert-function symmetry follows from the perfect products between complementary degrees.

## Loewy length at most four

Even residue degree is already covered. Suppose \(f\) is odd. If \(\mathfrak m^2=0\), the non-field Gorenstein ring is \(K[t]/(t^2)\). It has an odd map given by scaling \(t\) by a nonsquare, so both signs exist on every ordinarily isomorphic pair. The field itself has length one.

Otherwise take \(I=\mathfrak m^2\) and \(J=\operatorname{Ann}(I)\). We have \(I^2=0\), \(S\subset I\), and \(J\subset\mathfrak m\). Since \(J\,\mathfrak m^2=0\), a product of an element of \(J\) and an element of \(\mathfrak m\) lies in \(S\). Multiplication on \(M=J/I\), with values in \(S\), is therefore a nondegenerate symmetric form. Nondegeneracy follows from the annihilator cancellation calculation, which shows that the radical of \(B|_J\) is exactly \(I\).

If \(M=0\), use the annihilator test. Otherwise choose a complement \(U\) of \(I\) in \(J\) over \(K\). Choose a complement \(V\) of \(J\) in \(\mathfrak m\), shifting each basis vector by its unique suitable vector in \(U\) to obtain \(UV=0\). The shift exists by the perfect \(S\)-valued pairing on \(U\). In the decomposition \(D=K\oplus U\oplus V\oplus I\), every isometry of that pairing extends by fixing the other summands. To check this, use \(U^2\subset S\subset I\), \(UI=UV=0\), and \(\mathfrak m^2=I\). An orthogonal reflection on a nonsingular \(K\)-line in \(U\) has ground-field determinant \(N(-1)=-1\), as \(f\) is odd. It yields an actual odd automorphism. On these inputs the signed comparison is exactly the ordinary one, since composing with that automorphism supplies the other sign. This finishes the stated Loewy-length class.

These are written proofs. Publication priority has not been determined.
