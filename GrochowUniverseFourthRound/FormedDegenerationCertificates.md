# Effective algebraic degeneration certificates for real formed arrows

**Theorem.** Use the real polynomial-family setting with semisimple vertex cosquares and an endpoint-closed target \(Y\). On every positive directed containment instance, a deterministic polynomial bit-time algorithm produces a polynomial-size exact degeneration certificate. Its verification uses polynomial-time Laurent-jet arithmetic and real rank-and-signature comparison, without repeating the cylindrical decomposition used to find it. The certificate specifies an actual real algebraic family of original endpoint isometries and an allowed real parameter arc whose transformed input tends to a representative of the endpoint orbit of \(Y\).

The endpoint matrices in the resulting algebraic family are represented by rational matrix operations and a uniquely specified algebraic square-root germ at each vertex. This format bounds the description size without requiring one explicit primitive element for the entries of all square roots. The limit can be stored as matrices over a real number field with their presented bilinear forms. [Directed membership algorithm](https://github.com/Dugongue/MathProofs/blob/5409632f9331d39116d1ec6f932b763780d17710/GrochowUniverseThirdRound/DirectedRealClosedTarget.md) [Real framed limits](https://github.com/Dugongue/MathProofs/blob/5409632f9331d39116d1ec6f932b763780d17710/GrochowUniverseSecondRound/RealFormedArcLimits.md)

## 1. The exact finite data

Take an accepting real algebraic parameter arc \(\theta(\epsilon)\) from the directed algorithm. Record the chosen real algebraic branches by their bivariate equations and isolating initial Puiseux jets, together with the common ramification \(\epsilon=t^e\). The jet length that distinguishes all branches and checks the parameter conditions is polynomial by the annihilating-polynomial valuation bound in the directed proof. The number of parameter coordinates is fixed. Their branch coefficient fields therefore have a common explicitly presented real number field \(E\) of polynomial degree and description length. These data are produced in polynomial bit time by bounded-dimensional algebraic sampling and the finite Newton–Puiseux algorithm. [Chistov, polynomial-time computation of algebraic series](https://www.mathnet.ru/php/archive.phtml?jrnid=znsl&option_lang=eng&paperid=4537&wshow=paper)

The bounded stable-lattice and midpoint construction gives, at each vertex, a Laurent polynomial basis \(P_v(s)\) over \(E\), where \(t=s^2\). For this basis
\[
 B_v(s)=P_v(s)^\mathsf T B_v P_v(s)
\]
is integral and unimodular, and the matrices of the chosen arrow arc in the \(P_v(s)\)-bases are integral. The latter is initially established for the truncated arrow polynomials. It holds for the original algebraic arc by the bound on conjugating the truncation error. To construct the basis of the midpoint lattice, use its finite jets between the known lower and upper exponents. Choose columns successively whose first nonzero coordinate is a pure monomial of minimal valuation, eliminating earlier coordinates. This is a triangular Laurent basis and each column is obtained by one rational linear system on the fixed finite jet description. The numbers of columns and jet coefficients are polynomial and their bit heights are bounded by minors of matrices of polynomial size. Record these basis matrices and the residue matrices \(Z_{0,a}\) of the transformed arrows. Put \(B_v^0=B_v(0)\).

Finally apply the rational self-dual grading to \(Z_0\), with all computations over \(E\) in its specified real embedding. It produces a rational direct-sum basis \(R_v\) at each vertex, integer weights \(w_{v,i}\) of polynomial magnitude, and the Laurent isometries
\[
       L_v(\tau)=R_v\,\operatorname{diag}(\tau^{w_{v,i}})\,R_v^{-1}
\]
of \(B_v^0\). The residue of \(L_{h(a)}(\tau) Z_{0,a}L_{t(a)}(\tau)^{-1}\) as \(\tau\to0^+\) is the graded tuple \(Z\). The real rank-and-signature criterion certifies that \((Z,(B_v^0)_v)\) is isometric to \((Y,(B_v)_v)\). All entries of the basis and of the grade remain in \(E\) with polynomial bit bounds, because the radical flags, retractions, Witt complements and projections are obtained by bounded-depth exact linear algebra. [Rational self-dual grading](https://github.com/Dugongue/MathProofs/blob/5409632f9331d39116d1ec6f932b763780d17710/GrochowUniverseAdvances/RealFormedOrbitClosures.md) [Real rank-and-signature isometry](https://github.com/Dugongue/MathProofs/blob/5409632f9331d39116d1ec6f932b763780d17710/GrochowUniverseAdvances/RealFormedSliceIsomorphism.md)

## 2. Rational normalization of the cosquare

For clarity omit the vertex subscript temporarily. The cosquare of \(B(s)\) is \(H(s)=P(s)^{-1}HP(s)\), with \(H=B^{-1}B^\mathsf T\). It is analytic at zero because \(B(s)\) is unimodular. Let \(f\in\mathbb Q[x]\) be the squarefree minimal polynomial of \(H\). It annihilates \(H(s)\) and \(H(0)\). Compute \(r\in\mathbb Q[x]\) with \(rf'\equiv1\bmod f\). The bivariate polynomial
\[
           e(x,y)=r(x)\frac{f(x)-f(y)}{x-y}
\]
equals one on identical roots of \(f\) and zero on distinct roots of \(f\). If \(e=\sum e_{ij}x^i y^j\), define the rational matrix
\[
                 T(s)=\sum_{i,j}e_{ij}\,H(s)^i H(0)^j .
\]
In a splitting field this expression is the sum of products of the corresponding spectral projectors of \(H(s)\) and \(H(0)\). Thus \(H(s)T(s)=T(s)H(0)\), and \(T(0)=I\). The expression itself is evaluated over \(E(s)\). Computing \(f,r\), forming \(T\), and bounding the rational function coefficients all have polynomial bit complexity by exact polynomial gcds, matrix powers and determinant bounds over the presented number field.

Let \(B_1(s)=T(s)^\mathsf T B(s)T(s)\) and \(D(s)=(B^0)^{-1}B_1(s)\). The cosquare of \(B_1(s)\) is the fixed \(H(0)\). The identities \(B_1(s)^\mathsf T=B_1(s)H(0)\) and \((B^0)^\mathsf T=B^0H(0)\) imply that \(D(s)\) is self-adjoint for \(B^0\), and \(D(0)=I\). The principal inverse square root is the real analytic germ \(C(s)\) at \(I\) specified by
\[
                         C(s)^2D(s)=I,\qquad C(0)=I.
\]
It is given by the convergent binomial series and is self-adjoint. The equation describes a real algebraic germ. Indeed in a sufficiently small matrix norm neighborhood the solution is unique: every candidate commutes with \(D(s)\) and therefore with the binomial solution, so the difference of the squares factors and the sum of two sufficiently near-identity candidates is invertible. The equation together with that neighborhood gives a semialgebraic graph with a unique output for each \(s\). Equivalently the matrix implicit function theorem applies, since the derivative in the square-root matrix at \(s=0,C=I\) is multiplication by two. This block is specified using polynomially many equations quadratic in the unknown matrix entries, with polynomial-size rational data in the scalar parameter. Its congruence identity is \(C(s)^\mathsf T B_1(s) C(s)=B^0\).

Write \(U_v(s)=P_v(s)T_v(s)C_v(s)\), so \(U_v(s)^\mathsf T B_v U_v(s)=B_v^0\). One can choose a positive rational \(s_*\) of polynomial bit length at which all of these rational functions and inverse-square-root branches are defined. To see this, cancel the powers of \(s\) in each rational denominator before considering its behavior at zero. All remaining denominators have nonzero constant term, whose modulus has a lower bound \(2^{-\operatorname{poly}}\) by exact real algebraic isolation. The coefficient norms of all rational functions are bounded above by \(2^{\operatorname{poly}}\). These bounds give a positive rational \(s_*\) of the form \(2^{-M}\), with \(M\) polynomial, such that all \(T_v(s)\) are invertible and all \(\|D_v(s)-I\|<1/4\) on \(0\le s\le s_*\). Here any submultiplicative matrix norm bounded by the sum of entry moduli suffices. Each \(P_v(s)\) is invertible on the positive punctured neighborhood by its monomial determinant. The same binomial branch then evaluates at \(s_*\) and fixes the meaning of the constant \(U_v(s_*)\).

## 3. A single isometric arc realizing the certificate

Let \(w=\max_{v,i}|w_{v,i}|\) and choose \(m=2w+1\). For positive \(\tau\) sufficiently small use the parameter \(\theta(\tau^{2em})\) and endpoint matrices
\[
           g_v(\tau)=U_v(s_*)\,L_v(\tau)\,U_v(\tau^m)^{-1}.
\]
Each is an isometry of the original \(B_v\), by the two congruence identities for \(U_v\) and the \(B_v^0\)-isometry of \(L_v\). The original algebraic arrow germ in \(U_v(s)\)-coordinates is analytic at zero and has residue \(Z_0\). This follows from the finite Laurent integrality checks for the \(P_v\)-framing and the analytic near-identity corrections. Its difference from \(Z_0\) is \(O(s)\). Substituting \(s=\tau^m\) and applying the grade to this error gives \(O(\tau^{m-2w})=O(\tau)\), because entries of the grade and its inverse have pole orders at most \(w\). Thus the single family of actual isometries satisfies
\[
 g_{h(a)}(\tau) A_a\bigl(\theta(\tau^{2em})\bigr)\,g_{t(a)}(\tau)^{-1}
        \longrightarrow U_{h(a)}(s_*)Z_a U_{t(a)}(s_*)^{-1}.
\]
The limit has the original forms and lies in the real endpoint orbit of \(Y\). All powers used in the word description have polynomial magnitude. The displayed equations provide a polynomial-size exact description even if many algebraic square-root entries would have to be adjoined to represent the entire family over a single explicit primitive field.

## 4. Polynomial-time verification

The certificate can be checked directly:

1. Verify the prescribed real algebraic parameter branches and their eventual membership in the specified parameter set. For a polynomial in the fixed number of branch coordinates, the characteristic polynomial in the tensor product of their algebraic coordinate fields bounds the first nonzero valuation by a polynomial. Computing jets through that bound verifies both exact identities and signs.
2. Verify that the Laurent basis matrices are invertible, that the forms \(P_v^\mathsf T B_vP_v\) are integral and have nonsingular residues, and that the transformed arrow germs in those bases have no negative coefficients. The pole and denominator orders of the Laurent matrix inverses are polynomially bounded by their determinants and adjugates. Hence a polynomial number of coefficients of the input germs determines these checks and their residues \(Z_0\). The cosquare normalization then applies with the input squarefree cosquare polynomial.
3. In the proposed grading bases, check invertibility and check that every nonzero bilinear entry joins weights of sum zero. For each transformed arrow, check that every nonzero block has nonnegative weight difference and compute its weight-zero part \(Z\). Check real isometry of the resulting residue tuple to \(Y\) using the three trace ranks and signatures.

Each step uses polynomially many operations over explicitly presented fields of polynomial bit size. The verification is independent of the cell decomposition that found the parameter arc. Soundness follows from the actual isometric family in §3 and the final rank-and-signature equality. Completeness follows by extracting these data from any accepting cell of the known directed algorithm.

## 5. Exact-target arcs can require a large coefficient field

For every \(n\) there is a rational positive instance with a single \(2n\)-dimensional vertex and a single loop for which every endpoint isometry to the exact target has entries generating a field of degree at least \(2^n\) over \(\mathbb Q\). The same lower bound applies to a single coefficient field for any convergent algebraic Laurent–Puiseux endpoint arc reaching the exact target.

Use the orthogonal sum of \(n\) rational hyperbolic planes with bases \(e_i,f_i\), where \(B(e_i,f_i)=B(f_i,e_i)=1\) and both vectors are isotropic. For distinct primes \(p_i\), use the source and target eigenvectors
\[
 u_i^\pm=e_i\pm\tfrac12 f_i,\qquad
 v_i^\pm=e_i\pm\tfrac{p_i}{2} f_i.
\]
The norms of these vectors are \(\pm1\) and \(\pm p_i\), respectively, and the two vectors in each plane are perpendicular. Give the \(2n\) eigenvector labels mutually distinct rational eigenvalues, matching the source and target at each label. The resulting two self-adjoint loop matrices are rational and have simple spectrum. They are isometric over \(\mathbb R\). An isometry transporting the source loop to the target must map \(u_i^\pm\) to \(c_i^\pm v_i^\pm\), where \((c_i^\pm)^2=1/p_i\). Its entry field contains these \(c_i^\pm\) by rational coordinate extraction, hence contains every \(\sqrt{p_i}\). The independent prime square classes give a multiquadratic extension of degree \(2^n\). The rational input length is polynomial in \(n\), for example by taking the first \(n\) primes.

For an algebraic isometric arc to the exact target, let \(Z(s)\) be its moving conjugate of the source. The polynomial projector onto each fixed simple eigenvalue of \(Z(s)\) converges to the corresponding projector of the target. Project the corresponding \(v_i^\pm\) with that moving projector. The result converges to \(v_i^\pm\) and gives a nonisotropic basis on the moving eigenline near zero. The isometric image of \(u_i^\pm\) on that moving line has bounded coefficient in this basis, since its norm is fixed and the square norm of the basis tends to \(\pm p_i\ne0\). Thus every entry of the isometry arc is bounded. If the entries are Laurent–Puiseux series over a common field \(E\), their constant coefficients give a limit matrix over \(E\). It preserves the original form and transports the source to the exact target. Consequently \([E : \mathbb Q]\ge2^n\) as before. This explains the distinction between a polynomial-size exact germ description and the degree of a field containing all exact-target coefficients.

The proofs are informal. They construct a bounded-size algebraic description of a realizing arc and a polynomial-time checker for its finite data. Publication priority for this exact certificate format and field-degree example is unverified.
