# Universal power compressions of a transitive quasinilpotent

**Theorem.** There is a real contraction \(T\) on \(\ell^2\) whose complexification is quasinilpotent and has only the trivial closed invariant subspaces. For every \(m\ge1\) there is a positive rational \(\lambda_m\) with the following property over both \(\mathbb R\) and \(\mathbb C\). For every tuple of contractions \(C_1,\ldots,C_m\) on any separable Hilbert space \(X\), there is a linear isometry \(J:X\to\ell^2\) such that
\[
             J^*T^jJ=\lambda_m C_j \qquad(1\le j\le m).
\]
A single \(J\) works for the tuple. The operator has computable rational finite-matrix approximants in amplification form with certified norm errors. The scales are computable, and for finite rational input tuples the isometry has computable columns.

**Manin consequence.** For this fixed real \(T\), a fixed finite-rank lattice with a computable orthonormal basis \(\Lambda\subset\ell^2(\mathbb R)\), and a fixed positive rational \(\rho\), the problem
\[
 \exists v\in\Lambda:\quad
  \bigl(\langle T^j v,v\rangle\bigr)_{j=1}^m
       =\rho(1,0,\ldots,0,t), \qquad t\in\mathbb N,
\]
is computably enumerable complete. The normalized moment forms on lattice coordinates have integer coefficients. Every input has a witness for these same forms over \(\mathbb Q\), every \(\mathbb Z_p\), and every \(\mathbb Z/N\mathbb Z\). There is also an entirely integral model using one finite Jordan shift and a primitive sublattice, with one fixed consecutive window of powers and the same exact polynomial fibers.

## 1. Turning one finite cyclic block into simultaneous compressions

Let \(S\) be any real rational cyclic nilpotent on \(\mathbb R^d\) of nilpotence index \(d>m\). Work first over \(\mathbb C\), using inner products linear in the first variable. Take a list of complex unit vectors \(v_l\) formed by concatenating finitely many orthonormal bases, such that the rank-one projections onto the \(v_l\) span the real vector space of Hermitian matrices. These vectors can have rational real and imaginary parts. Include the standard basis, and for each coordinate pair include the bases with that pair rotated using the two-by-two unitary matrices with first columns \((3,4)/5\) and \((3,4i)/5\), and second columns \((-4,3)/5\) and \((4i,3)/5\), respectively. The coordinate projections and the first rotated vectors detect every real and imaginary entry of a Hermitian matrix.

Write \(w_{lj}=\langle S^j v_l,v_l\rangle\), \(1\le j\le m\), and let \(w_l\in\mathbb C^m\) have these entries. With uniform rational weights \(p=1/L\) on the list of \(L\) vectors, \(\sum_l p w_l=0\), because each full basis gives the trace of each nilpotent power. The real linear map
\[
 \begin{split}
  \mathbb R^L&\longrightarrow\mathbb R\oplus\mathbb C^m,\\
  \beta&\longmapsto\left(\sum_l\beta_l,\ \sum_l\beta_l w_l\right)
 \end{split}                                                     \tag{1}
\]
is surjective. In fact, a real linear relation on its image has the form \(a+\operatorname{Re}\sum_j z_j w_{lj}=0\) for every \(l\). Averaging gives \(a=0\). The Hermitian part of \(q(S)=\sum_j z_j S^j\) then has zero expectation on all the \(v_l\), so it vanishes. But \(q(S)\) is nilpotent, and a skew-adjoint nilpotent is zero. Independence of the first \(m\) powers follows by applying them to a cyclic vector, so every \(z_j=0\).

Choose a rational right inverse to (1) on \(\{0\}\oplus\mathbb C^m\), viewing the target as a real vector space. Write its rows as \(\operatorname{Re},\operatorname{Im}\) coefficients \(a_{lj},b_{lj}\). For a tuple \(B\) of bounded operators on \(X\), set
\[
 R_l(B)=\sum_{j=1}^m
   \left(a_{lj}\frac{B_j+B_j^*}{2}
         +b_{lj}\frac{B_j-B_j^*}{2i}\right).
\]
These are self-adjoint, \(\sum_l R_l(B)=0\), and \(\sum_l w_{lj}R_l(B)=B_j\). Let \(M_l=\sum_j(|a_{lj}|+|b_{lj}|)\). Use the maximum norm on tuples. Choose \(0<\lambda\in\mathbb Q\) such that \(2\lambda\max_l M_l\le p/2\). On the tuple ball \(\|B\|\le2\), define
\[
     P_l(B)=pI+\lambda R_l(B),\qquad
     J(B)x=\bigoplus_{l=1}^L v_l\otimes P_l(B)^{1/2}x.
\]
These weights are bounded below by \(pI/2\) and sum to \(I\). Thus \(J(B)\) is an isometry. Use \(L\) orthogonal copies of \(X\) in the multiplicity space of the infinite amplification \(\widehat S\) of \(S\) to regard \(J(B)\) as taking values in its Hilbert space. In every copy \(\widehat S\) acts as \(S\) tensored with the identity. Consequently
\[
       J(B)^* \widehat S^j J(B)=\sum_l w_{lj}P_l(B)=\lambda B_j. \tag{2}
\]

For a real \(X\) and real \(B\), first apply this formula to their complexifications. Send a real \(x\) to the ordered pair of real and imaginary parts of \(J(B)x\), placed in two orthogonal groups of amplification copies. This is a real isometry. Pairing with \(\widehat S^j\) on real inputs takes the real part of the original pairing, so (2) holds over \(\mathbb R\) as well.

There is a computable rational Lipschitz bound \(K\) for \(J(B)\) on the ball. Indeed write \(P_l(B)^{1/2}=\sqrt p(I+D_l(B))^{1/2}\), where \(D_l=(\lambda/p)R_l\) has norm at most \(1/2\). The binomial series converges in operator norm. Its coefficients have modulus at most one, and the difference of the \(q\)-th powers of two operators in this smaller ball is bounded by \(q(1/2)^{q-1}\) times their distance. The sum of these bounds over \(q\ge1\) is \(4\). One may take \(K=(4\lambda/p)\sum_l M_l\) using the triangle inequality and \(\sqrt p\le1\). Realification on real inputs preserves the same bound.

Now let \(U\) be any contraction on the amplification space with \(\|U-\widehat S\|\le\eta\). The error map on the tuple ball is
\[
 E_U(B)_j=\lambda^{-1}J(B)^*(U^j-\widehat S^j)J(B).
\]
Since \(U,\widehat S\) are contractions, \(\|U^j-\widehat S^j\|\le j\eta\) by telescoping. Hence \(\|E_U(B)\|\le m\eta/\lambda\), and the error map has Lipschitz constant at most \(2m\eta K/\lambda\) by subtracting the two products and using the isometries. If
\[
                    \eta\le \frac{\lambda}{8m(1+K)},           \tag{3}
\]
then for any target \(C\) of norm at most one the map \(B\mapsto C-E_U(B)\) sends the closed radius-two ball to itself and is a contraction of Lipschitz constant at most \(1/4\). Iteration from zero yields a tuple \(B\) whose isometry satisfies \(J(B)^*U^jJ(B)=\lambda C_j\). The argument works in bounded operator norm for arbitrary separable \(X\). For finite dimensional \(X\), computable data and computable operator-norm error bounds make each iteration and its limit effective. Matrix square roots here can be evaluated by the same convergent series.

## 2. One tower for all powers

Use the paper's Reach–Split tower with real rational matrices. Here are the finite construction and effectivity details needed for the extra estimates.

For a rational cyclic nilpotent \(t\) of size \(d\), with rational cyclic vector \(e\), write \(x\) for its repetition on \(D\) slots. Given a rational tolerance \(0<\tau\le1\) with \(\|t\|+\tau\le1\), take the two extremal diagonal tags \(-t,t\) and small rational companion blocks between them. Choose rational \(0<\delta\le\tau/2\). For \(b=d-1\), let \(g(z)=1+\sum_{j=1}^b c_jz^j\) be the truncation below degree \(d\) of \((1-z^2)^{-1/\nu}\), with \(\nu\) a positive integer. Choose \(\nu\) so large that \(\sum_j |c_j|\delta^{-j}\le1\). This is effective since each nonconstant coefficient is rational and tends to zero as \(\nu\to\infty\). In each of \(\nu\) blocks of \(b\) slots, over the commutative scalar ring \(\mathbb Q[X]/(X^d)\) acting by \(t\), put subdiagonal \(\delta\) and last-column entry \(-c_j\delta^{1-j}X^j\) in row \(b-j\), numbering from zero. Omit these blocks if \(b=0\). The characteristic polynomial of one block in the variable \(u\) is \(u^b+\sum_j c_jX^j u^{b-j}\) by last-column expansion. Place zero slots to ensure \(D\ge2d+1\), and join the blocks and endpoint singletons by subdiagonal \(\delta\). Call the full operator \(y\). Its characteristic polynomial over the scalar ring is \(u^D\) by \((1-z^2)g(z)^\nu\equiv1\bmod z^d\), so \(y^D=0\). The last-column corrections have norm at most \(\delta\), and the shift between all successive slots has norm \(\delta\). Thus
\[
       \|y-x(E_+-E_-)\|\le2\delta\le\tau .
\]
Here \(E_-,E_+\) are the first and last slot projections. Also \(x,y\) commute. The vectors \(g_{ij}=x^iy^j[e]_0\), \(0\le i<d,\ 0\le j<D\), are a basis, as they have zero components past slot \(j\) and component \(\delta^j t^i e\) at slot \(j\). Advance \(i\) within each \(j\)-group by \(x\), and wrap \(g_{d-1,j}\) to \(\epsilon g_{0,j+1}\) with the last wrap zero. This defines the rational \(S=x+\epsilon R\), where \(R\) is independent of positive rational \(\epsilon\). Choose \(\epsilon\) so \(\epsilon\|R\|\le\tau\), using a rational upper bound. Then \(S^{i+dj}[e]_0=\epsilon^j g_{ij}\) and \(S^d=\epsilon y\).

These are the identities used in Lemma 3.2 of the paper. For Reach, the first row and last column of \(y\) come from \(-t,t\) and give respectively \(\pi_0 S^{d^2}=0\) and \(S^{d^2}\iota_{D-1}=0\). Since \(S\) is cyclic nilpotent, its chain of ranges shows that \(S^2\mathbb C[S]v\) contains the last slot whenever \(v_0\ne0\). Indeed the cyclic order of \(v\) is less than \(d^2\), and \(d^2+1\le dD-d^2\). This proves a positive pairing for each pair with the specified nonzero endpoint components. Norm normalization and compactness give a uniform positive Reach constant on the bounded pairs from the paper. For Split, the same interpolation \(W_\pm=(y^2\pm Sy)/2\) lies in \(S^2\mathbb C[S]\) and approximates \(x^2E_\pm\); the estimates of Lemma 3.2(c) use only the displayed bounds on \(y,S\) and \(S^d=\epsilon y\). They yield split error at most \(24L(t)\tau\). A rational upper bound on \(L(t)\) is obtained by bounding the entries of the inverse Krylov matrix of \(t,e\). A positive rational lower bound on Reach is found by testing successively smaller positive dyadics using real-closed-field quantifier elimination on the real and imaginary entries. The contraction condition on a matrix \(A\) can be stated using positive semidefiniteness of \(I-A^*A\), expressed by principal minors. The test terminates by the positive uniform bound. [Claude and Anthropic, Lemmas 3.1–3.2](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf).

Embed an old space in the next by \(b\mapsto \alpha_-[b]_0+\alpha_+[b]_{D-1}\) with \((\alpha_-,\alpha_+)=(20/29,21/29)\). The projections \(V_\pm v=v_\pm/\alpha_\pm\), with weights \(\alpha_\pm^2\), fix the embedded space and satisfy the squared-norm average inequality and weighted block-sum identity used in the paper. In the Reach proof the good-fiber lower bound becomes \(7/8-(29/20)/4=41/80>1/2\). Thus the paper's averaging, recursive splitting, and limit estimate hold with these rational weights. Explicitly, choose the tolerances \(\tau_{n+1}\le\tau_n/2\) and \(24L(T_n)\tau_{n+1}\le 2^{-n-3}\min(1,\mu_1,\ldots,\mu_n)\) as in the paper, with \(\mu_i\) verified lower bounds. The two bad-fiber probabilities are at most \(1/4\) each, giving an averaged pairing \(\ge\mu_n/2\). Splitting and polynomial evaluation in the limit cost at most \(\mu_n/4\) together. Truncation error tends to zero, so a pair of perpendicular vectors from a proposed proper invariant subspace and its orthogonal complement has a nonzero polynomial pairing, a contradiction.

Let \(T_n\) have dimension \(d_n\), with \(T_0=0\) on a line and \(\tau_0\le1/2\). The dimension grows by a factor at least three. Let \(\widehat T_n\) be its usual infinite amplification on the completion of this tower. Indeed after any fixed level the Hilbert completion is the tensor product of that level with the completion of the finite tensor products of later multiplicity spaces, embedded using the fixed unit vectors \((\alpha_-,0,\ldots,0,\alpha_+)\). The multiplicity Hilbert space is separable and infinite-dimensional. All approximants are contractions and \(\|\widehat T_{n+1}-\widehat T_n\|\le\tau_{n+1}\), so \(\|T-\widehat T_n\|\le2\tau_{n+1}\). Impose the following additional restrictions at each \(n\ge1\):
\[
 2d_n\tau_{n+1}\le(n+1)^{-d_n},\qquad
 2\tau_{n+1}\le2^{-n},\qquad
 2\tau_{n+1}\le\frac{\lambda_n}{8n(1+K_n)}.
\]
The last restriction uses Section 1 at \(S=T_n\), \(m=n\), since \(d_n>n\). All upper bounds are positive and are known before choosing \(\tau_{n+1}\). They strengthen the original budgets. Because \(\widehat T_n^{d_n}=0\), the first condition gives \(\|T^{d_n}\|^{1/d_n}\le1/(n+1)\), proving quasinilpotence. A rational orthogonal rotation on each multiplicity space makes the incoming embedding the standard first-copy inclusion, so the rational stage matrices can be amplified in one effective coordinate presentation. The displayed bounds then give the promised computability of \(T\), the scales, and the finite-dimensional compressions. Applying Section 1 at every \(n\) proves the main theorem. Transitivity of the complexification also gives transitivity over \(\mathbb R\) by complexifying a closed real invariant subspace.

The finite-stage ingredient is the joint scalar numerical range around zero. Müller and Tomilov prove exact compression statements for powers under polynomial-hull hypotheses, in particular their Theorem 1.3. Here the spectrum is \(\{0\}\), the compressed tuple is arbitrary, and the proof gives a norm-stable correction with an effective finite-dimensional realization. [Müller and Tomilov, *Joint numerical ranges and compressions of powers of operators*](https://arxiv.org/abs/1711.07931).

## 3. Exact Manin fibers in the power moments

Take a fixed integral polynomial \(F(t,z)\) representing a halting-complete predicate on \(t\ge0\). The natural-number form of the Matiyasevich theorem gives the integer form by expressing each natural witness as a sum of four squares. With two fresh variables put \(G=(2a-1)(3b-1)F\). Over \(\mathbb Z\), \(G=0\) is equivalent to \(F=0\) in the original variables, since both mask factors are nonzero integers. Over \(\mathbb Z[1/2]\) or \(\mathbb Z[1/3]\) there is an explicit solution for every \(t\), with \((a,b)=(1/2,0)\) or \((0,1/3)\), respectively, and arbitrary original free witnesses. [Matiyasevich, *The Diophantineness of Enumerable Sets*](https://www.mathnet.ru/eng/dan35274) · [Manin, *Rational homotopy type and computability*, Sections 7–8](https://arxiv.org/html/2007.10632v3#S7).

Compile \(G\) by addition, multiplication, and constant gates with one variable \(x_i\) for each wire and one variable \(x_0\) for normalization. Use degree-two homogeneous equations for the gates. They have left sides
\[
  (x_i+x_j-x_k)x_0,\qquad x_i x_j-x_kx_0,\qquad
  (x_i-cx_0)x_0 ,
\]
respectively. Include \(x_{\rm out}x_0=0\) for the output, \(x_0^2=1\), and \(x_{\rm par}x_0=t\) for the parameter. The tuple of left sides is a fixed integer quadratic map \(Q\) with target \(q(t)=(1,0,\ldots,0,t)\). Over every commutative ring \(A\), the equation \(x_0^2=1\) lets one recover the gate values as \(z_i=x_0x_i\), including the correct input \(t\). Conversely, given a circuit witness and any \(x_0\) with \(x_0^2=1\), take \(x_i=x_0z_i\). Gate computations are unique given the free values. These polynomial bijections identify the whole fiber functor of \(Q=q(t)\) with the product of the solution functor of \(G(t,z,a,b)=0\) and the group scheme \(\mu_2\). Fixing \(x_0=1\) removes the extra factor. This works even over nonreduced rings. The line \(q(t)\) is primitive in the integral output coordinates.

Write \(Q_j(x)=x^{\mathsf T}A_j x\) with symmetric rational matrices, using half a cross coefficient in each of the two symmetric positions. Take an integer \(b\ge\max(1,\|A_1\|,\ldots,\|A_m\|)\). Apply the theorem to \(C_j=A_j/b\) on the real coordinate space of the circuit, and put \(\Lambda=J(\mathbb Z^k)\), where \(k\) is the number of variables including \(x_0\). The vectors \(Je_i\) are computable and orthonormal. For every real \(x\),
\[
      (\langle T^j Jx,Jx\rangle)_{j=1}^m=(\lambda_m/b)\,Q(x).
\]
Hence testing the exact moment vector with \(v\) in the fixed lattice is precisely the fixed integral Diophantine problem. Yes instances can be enumerated by evaluating \(Q\) on integer vectors. The two localized witnesses produce a witness over every \(\mathbb Z_p\), and reduction with the Chinese remainder theorem produces one over \(\mathbb Z/N\mathbb Z\) for each \(N\ge1\). These local assertions concern the integer polynomial forms in the lattice coordinates. The corresponding rational witness also gives a real Hilbert-space witness. The locally solvable family has no recursive bound on the shortest integral witness norm in terms of the input, since such a bound would make membership decidable by finite enumeration in the displayed orthonormal lattice basis.

**The Lens sphere-marking fibers.** The same \(T\) also realizes the fixed Lens sphere-marking family whose quadrics are \(F_i(x)=0\) and whose varying linear normalization is \(\ell_n(x)=(1+n^2)a-2nt+u=1\). Use one fixed tuple of quadratic moment forms
\[
       F_i(x),\qquad z^2,\qquad za,\qquad zt,\qquad zu
\]
with a fresh anchor \(z\). In normalized moment coordinates impose \(F_i=0\), \(z^2=1\) and \((1+n^2)(za)-2n(zt)+zu=1\). Only the coefficients of this last equation vary. The map \((z,x)\mapsto(z,zx)\) identifies this fiber over every commutative ring with \(\mu_2\) times the exact Lens fiber, because the \(F_i\) are homogeneous of degree two. On the chart \(z=1\) it is the Lens fiber itself. Thus one fixed lattice inside the same transitive operator carries the sphere-marking retraction predicate through its power moments, including its local witnesses. [Lens sphere-marking theorem](https://github.com/Dugongue/MathProofs/blob/44110b0e0bc95ec2ce866497f604f62d771d1d14/ComplexityLensIntegralLocalGlobal/Topology.md).


## 4. An integral finite model of the same fibers

For any \(m\)-tuple of homogeneous integer quadratics, list their monomials as \((r_l,i_l,j_l,c_l)\), \(0\le l<L\), where \(0\le r_l<m\) is the output index and the corresponding term is \(c_l x_{i_l}x_{j_l}\). Include one extra zero term with \(i_l=i\) for each input variable \(x_i\). Let \(d=mL,\ h=2d\), and let \(S\) be the unit Jordan shift on \(\mathbb Z^{3d}\) in its standard coordinate basis. This is the zero-multiplier cyclic wrap with three slots. Place \(x_{i_l}\) at coordinate \(ml\) and \(c_l x_{j_l}\) at coordinate \(h+ml+r_l\), and set other coordinates to zero. Denote the resulting linear injection by \(\Phi\). Coordinate projection at the extra zero terms on the input side gives an integral left inverse, so the image is a primitive direct summand.

For \(0\le r<m\), \(v^{\mathsf T}S^{h+r}v\) can pair only a first-slot coordinate with a last-slot coordinate. A pair from positions \(l,l'\) contributes only when \(m(l'-l)+r_{l'}=r\), which forces \(l=l'\) and \(r_l=r\) because both output indices lie in \([0,m-1]\). Thus
\[
   (\Phi(x)^{\mathsf T}S^{h+r}\Phi(x))_{r=0}^{m-1}=Q(x)
\]
as polynomial identities over \(\mathbb Z\). In this finite model the powers themselves provide a contiguous window of aperiodic autocorrelations, with no linear combinations of moments. Its coordinates and base changes are literal over every commutative ring. This gives the integral version of every fiber in Section 3 as well as arbitrary fixed quadratic systems.

The results above are deductive written proofs. The new operator-compression and Diophantine statements have no independent Lean verification here. The preceding endpoint computation for independent inputs gives a polynomial-multiplication tensor; the construction above uses the same shift geometry with a single input vector and a consecutive window. Priority for the new statements is provisional.
