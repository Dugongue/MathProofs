# One invariant-subspace counterexample for every finite tensor power

Let \(H=\ell^2(\mathbb N,\mathbb C)\) and let \(J\) be coordinate conjugation. Write \(X^{\mathsf t}=JX^*J\). For \(r\ge 1\), the operator \(X_j\) on \(H^{\otimes r}\) acts by \(X\) in factor \(j\) and by the identity elsewhere.

**Theorem 1.** There is a quasinilpotent contraction \(T\in B(H)\) with this property. For every \(r\ge 1\), independently choose \(X_j\in\{T,T^*,T^{\mathsf t},JTJ\}\) in each factor. For all nonzero \(v,w\in H^{\otimes r}\), some monomial \(q(z)=\prod_{j=1}^r z_j^{a_j}\), with every \(a_j\ge 2\), satisfies
\[
 \langle q(X_1,\ldots,X_r)v,w\rangle\ne 0.
\]
Consequently the commuting tuple has only the zero and full common closed invariant subspaces. The statement quantifies over arbitrary, possibly entangled, vectors.

The proof uses the finite cyclic nilpotent blocks in Claude's *A counterexample to the invariant subspace problem on \(\ell^2\)*, §§2–4, and supplies a multivariate Reach lemma and an auxiliary-space Split estimate. The tensor limit and corollaries have written proofs. The key algebraic Reach statement, including the size bound and the permissible shift in every coordinate, passed Lean 4.33.0 and a fresh import and transitive axiom audit in `TensorReach.lean`. The coefficient convolution identity also passed 1,920 exact regression trials over three finite fields. The upstream Lean theorem covers the single-operator existence result. [Pinned upstream paper and formalization](https://github.com/anthropics/formal-math/tree/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces)

## Finite blocks and multivariate Reach

A block \((K,t)\) of dimension \(d\) has a cyclic basis \(e,te,\ldots,t^{d-1}e\) with \(t^d=0\). Put \(I(t)=t^2\mathbb C[t]\). Anthropic's Lemma 3.1 produces multipliers with endpoints \(-1,1\) and truncated product \(1\bmod z^d\). Inserting any further zeros between the endpoints leaves the product and bound unchanged. The proof of Lemma 3.2 therefore constructs a step \((K^D,S)\) with arbitrarily large \(D\), with \(Q=dD\), \(\|S-t\otimes1\|\le\tau\), and with
\[
 \operatorname{ran}S^h\perp K_-,\qquad K_+\subseteq\ker S^h
                       =\operatorname{ran}S^{Q-h},\qquad h=d^2.
\]
Here \(K_-\) and \(K_+\) are the first and last slots. Indeed, the paper's operator \(y=\varepsilon^{-1}S^d\) acts by \(-t\) in the first slot and by \(t\) on vectors supported in the last slot. Use complex conjugations that preserve both endpoint slots. Replacing \(S\) by its adjoint or transpose swaps the two endpoint roles in the display, since \(\operatorname{ran}(S^*)^h=(\ker S^h)^\perp\) and \(\ker(S^*)^h=(\operatorname{ran}S^h)^\perp\). Entrywise conjugation keeps their roles. All these replacements remain cyclic nilpotent matrices of dimension \(Q\).

Fix \(r\) with \(Q-2>2r(h-1)\), and let \(S_j\) be any of the four choices in the separate factors. Let \(v\) have nonzero projection to the tensor product of its source slots (first for \(S\) and its conjugate, last for adjoint and transpose). Let \(w\) have nonzero projection to the tensor product of the corresponding target slots. For each choice fix a cyclic basis \(b_{j,a}=S_j^ae_j\), \(0\le a<Q\). In its tensor product basis \(b_\alpha=\bigotimes_j b_{j,\alpha_j}\), write \(v=\sum_\alpha v_\alpha b_\alpha\) and set
\[
 f(z)=\sum_\alpha v_\alpha z^\alpha,qquad
 g(z)=\sum_\beta \langle b_\beta,w\rangle z^{\mathbf Q-\mathbf 1-\beta}.
\]
The first projection annihilates any basis term with some \(\alpha_j\ge h\). Thus a coefficient in the box \(0\le\alpha_j<h\) survives. The target slot lies in the span of the basis with exponents at least \(Q-h\), and the target projection is nonzero. Consequently \(g\) also has a nonzero coefficient in that box. The least degrees of \(f\) and \(g\) are each at most \(r(h-1)\). Their lowest homogeneous parts have nonzero product in the polynomial ring, so some coefficient of \(fg\) of total degree at most \(2r(h-1)\) is nonzero. Write its exponent as \(\mathbf Q-\mathbf1-\gamma\). Each \(\gamma_j\ge 2\). The convolution formula, together with \(S_j^Q=0\), gives exactly
\[
 [z^{\mathbf Q-\mathbf1-\gamma}]fg
     =\sum_{\alpha+\gamma<\mathbf Q}v_\alpha\langle b_{\alpha+\gamma},w\rangle
     =\left\langle\Bigl(\bigotimes_j S_j^{\gamma_j}\Bigr)v,w\right\rangle .
\]

Normalize a nonzero monomial by its operator norm and rotate its phase. This supplies a strictly positive pairing using a contraction from \(\bigotimes_j I(S_j)\). Write \(V^\pm=\sqrt2\,\pi_\pm\) for the scaled endpoint projections, where the projections take values in \(K\) and the designation of source and target follows each choice. The maximum real pairing over the unit ball of \(\bigotimes_j I(S_j)\) is continuous in \((v,w)\), with difference bounded by \(\|v-v'\|\|w\|+\|v'\|\|w-w'\|\). It has a strictly positive minimum over the compact set specified by \(\|v\|,\|w\|\le2\) and \(\|(\bigotimes_j V_j^{\mathrm{src}})v\|,\|(\bigotimes_j V_j^{\mathrm{tgt}})w\|\ge1/2\). The set is nonempty because the diagonal endpoint embedding of \(K\) is a right inverse of each \(V^\pm\). Call the minimum \(\mu\), capped at 1 if necessary.

## Split with auxiliary tensor factors

Use the step notation \(x=t\otimes1\) and \(E_\pm\) for the endpoint projections acting on \(K^D\). Lemma 3.2 constructs \(W_\pm\in I(S)\) with \(\|W_\pm-x^2E_\pm\|\le(9/2)\tau\). Let \(c_i:I(t)\to\mathbb C\) be the coefficient functional in the basis \(t^{i+2}\), \(0\le i\le d-3\), and write \(\ell_i=\|c_i\|\). If \(d\le2\), use an empty basis and empty sums. For an auxiliary finite-dimensional Hilbert space \(L\) and \(A\in I(t)\otimes B(L)\), write \(A=\sum_i t^{i+2}\otimes A_i\). Then \(\|A_i\|\le\ell_i\|A\|\): for unit \(u,v\in L\), apply \(c_i\) to the compression of \(A\) with \(u\) on the input and \(v\) on the output. The compression has norm at most \(\|A\|\).

For two such operators \(A_-,A_+\), define
\[
 F_0(A_-,A_+)=\sum_{s\in\{-,+\},i}S^iW_s\otimes A_{s,i}.
\]
The exact endpoint placement \(B(A_-,A_+)\) has those two blocks and zeros in all other slots. In the formula for \(F_0\) it replaces \(S^iW_s\) by \(x^{i+2}E_s\). Since \(S,x\) are contractions and \(\|S^i-x^i\|\le i\tau\), each difference of these factors has norm at most \((9/2+i)\tau\). Put \(b(t)=\max(1,2\sum_i(9/2+i)\ell_i)\). This proves
\[
 \|F_0-B\|\le b(t)\tau
\]
as maps from pairs with the maximum norm, for every auxiliary \(L\). Since \(\|B\|\le1\), the map \(F=F_0/(1+b(t)\tau)\) is contractive and \(\|F-B\|\le 2b(t)\tau\). If a factor uses an adjoint, transpose or conjugate, apply the same operation to the scalar operator basis elements in the formulas and estimates. Adjoint and transpose reverse the factor order, which does not change the product \(S^iW_s\) because \(W_s\) is a polynomial in \(S\). The transformed coefficient functionals have the same norms.

Now start with \(2^r\) contractions from \(\bigotimes_j I(t_j)\). Each is labelled by a length-\(r\) string of endpoint choices. Group by the first coordinate and use \(F\) there, treating all other factors as auxiliary. Repeat one coordinate at a time. The output lies in \(\bigotimes_j I(S_j)\) because the coefficient functional only acts in the chosen factor. The exact-placement version using \(B\) in each step yields the orthogonal direct sum of all input operators in the corresponding endpoint slots, with zeros elsewhere. All intermediate maps are contractive for the maximum norm on the remaining arrays. Telescoping the difference of the two compositions gives an error at most \(2r b(t)\tau\).

## One tower for every tensor order

Start with \(K_0=\mathbb C, T_0=0\) and \(\tau_0=1\). At step \(m\), embed \(K_{m-1}\) in \(K_m=K_{m-1}^{D_m}\) by \(a\mapsto([a]_-+[a]_+)/\sqrt2\). Choose coordinate conjugations on the slots recursively from the conjugation on \(K_0\). The embeddings respect conjugation, so the induced conjugation on the completion is ordinary coordinate conjugation in a real orthonormal basis. The construction uses the original complex multipliers and operators, with a subsequent option to conjugate or transpose each factor.

Before choosing \(D_m,T_m\), impose the following restrictions on \(\tau_m\). Let \(n=m-1\), and for \(1\le r\le n\) put
\[
 d_{n,r}=\sum_{\alpha}\left(\prod_{j=1}^r \ell_{\alpha_j}\right)
                                  \sum_{j=1}^r(\alpha_j+2),
\]
where \(\ell_i\) comes from \(I(T_n)\). Set
\[
 c_m=\max\bigl(1,\ \max_{1\le r\le n}2r b(T_n),\ 
                        \max_{1\le r\le n}2d_{n,r}\bigr).
\]
Ignore empty maxima. The Reach minima \(\mu_{k,r,\omega}\) for all earlier steps \(1\le r\le k<m\) and all choices of orientations \(\omega\) are already defined. Let \(M_m\) be their minimum together with 1. Choose \(0<\tau_m\le\tau_{m-1}/2\) with \(c_m\tau_m\le 2^{-m-2}M_m\) and
\[
 2\,\dim(K_{m-1})\,\tau_m\le 2^{-(m-1)\dim(K_{m-1})}.
\]
Both restrictions use finite positive bounds. The step hypothesis \(\|T_{m-1}\|+\tau_m\le1\) follows from the geometric bound on the perturbations. Choose \(D_m\) large enough that \(Q_m-2>2m(d^2-1)\), where \(d=\dim(K_{m-1})\). The finite Reach argument supplies minima \(\mu_{m,r,\omega}>0\) for all \(r\le m\). Put \(\eta_m=c_m\tau_m\). Once \(\mu=\mu_{n,r,\omega}\) is fixed, the tail satisfies \(\sum_{m>n}\eta_m\le \mu/4\).

As in §4 of the paper, every block operator extends to the completion by repeated orthogonal amplification. The extensions \(\widehat T_n\) converge in norm to a contraction \(T\) with \(\|T-\widehat T_n\|\le2\tau_{n+1}\). The extensions are isometric, preserve products and adjoints, and intertwine the coordinate conjugations. The completion is separable and infinite-dimensional. With \(Q_n=\dim(K_n)\), \(\widehat T_n^{Q_n}=0\) and
\[
 \|T^{Q_n}\|\le2Q_n\tau_{n+1}\le2^{-nQ_n}.
\]
The spectral-radius formula gives quasinilpotence.

## The tensor pairing at the limit

Fix an order \(r\), orientation \(\omega\) and unit vectors \(\xi,\zeta\). Let \(P_j\) be the orthogonal projection onto \(K_j\). Put \(\epsilon=2^{-r/2}/4\). Choose \(n\ge r\) with \(a=P_{n-1}^{\otimes r}\xi\) and \(b=P_{n-1}^{\otimes r}\zeta\) within \(\epsilon/4\) of the originals. For \(N\ge n\), let \(v=P_N^{\otimes r}\xi\), \(w=P_N^{\otimes r}\zeta\). These vectors satisfy \(\|v-a\|,\|w-b\|\le\epsilon/4\).

For each layer use the \(2^r\) maps \(\bigotimes_j V^{s_j}\), with independent uniform endpoint choices. Their average of \(V^*V\) is the tensor product of the endpoint projections \(E_-+E_+\), hence at most the identity. A composition \(V^s\) from layer \(N\) to \(n\) therefore satisfies \(\mathbb E_s\|V^s u\|^2\le\|u\|^2\). These compositions fix \(a,b\). The probability of \(\|V^s v-a\|\ge\epsilon\) is at most \(1/16\), and likewise for \(w,b\). On the good branches, \(V^s v,V^s w\) have norms at most 2. Their respective designated layer-\(n\) endpoint images have norms at least \(3/4-2^{r/2}\epsilon=1/2\), since the designated maps fix \(a,b\), and \(\|a\|,\|b\|\ge3/4\).

Write \(\mu=\mu_{n,r,\omega}\). For each good branch choose a contraction \(A_s\in\bigotimes_j I((T_n)_j)\) whose real pairing with the two branch vectors is at least \(\mu\), where each \((T_n)_j\) uses its prescribed orientation. Set \(A_s=0\) on the other branches. Then
\[
 C=\mathbb E_s (V^s)^*A_sV^s,qquad
 \operatorname{Re}\langle Cv,w\rangle\ge\mu/2.
\]
This average is the orthogonal endpoint placement because the factor \(\sqrt2\) in each \(V^\pm\) cancels its weight in the average. Applying the auxiliary-space Split argument to each successive layer gives a contraction \(A\in\bigotimes_j I((T_N)_j)\) with \(\|A-C\|\le\sum_{n<m\le N}\eta_m\). Indeed, induction first approximates each outer endpoint block using the smaller-layer statement, where the errors combine by maximum, and then replaces their exact placement at cost at most \(2r b(T_{m-1})\tau_m\).

Write \(A=q((T_N)_1,\dots,(T_N)_r)\) with exponents \(\alpha_j+2\) in the basis used above. By successive applications of the coefficient slice estimate, each coefficient has modulus at most \(\prod_j\ell_{\alpha_j}\). Evaluating each tensor factor at its limit rather than at its extended finite-stage block changes the operator by at most its exponent times \(2\tau_{N+1}\), since all the factors are contractions. Telescoping across the tensor factors and summing coefficients shows
\[
 \|q(X_1,\ldots,X_r)-\widehat A\|
        \le 2\tau_{N+1}d_{N,r}\le\eta_{N+1}.
\]
Here \(\widehat A\) is the tensorwise amplification of the block operator, equivalently the above polynomial in the amplified blocks. It has norm at most 1 and restricts to \(A\) on \(K_N^{\otimes r}\). Consequently
\[
 \operatorname{Re}\langle q(X_1,\ldots,X_r)\xi,\zeta\rangle
 \ge \mu/2-\sum_{m>n}\eta_m-\|\xi-v\|-\|\zeta-w\|.
\]
The first two terms give at least \(\mu/4\) and the projection errors tend to zero as \(N\to\infty\). Thus the polynomial pairing is nonzero for some \(N\). At least one of its monomials pairs nontrivially. Rescaling \(\xi,\zeta\) proves the general assertion. A nontrivial common closed invariant space would supply a nonzero vector in it and another in its orthogonal complement, contradicting this pairing. ∎

## Exact minimum rank after every partial transpose

**Corollary 2.** Let \(\mathcal A_r\) be the algebra of polynomials in the coordinate copies of \(T\). Say that a finite-rank operator has finite local support when it is supported, at both input and output, in a tensor product of finite-dimensional local subspaces. Local supports may be enlarged to be invariant under the coordinate conjugations. For every nonzero such \(F\) with \(\operatorname{Tr}(AF)=0\) for all \(A\in\mathcal A_r\), and every set \(\Gamma\) of factors,
\[
 \operatorname{rank}(F^\Gamma)\ge2,
\]
where \(\Gamma\) indicates partial transpose in the chosen factors. One \(F\) attains equality for all \(\Gamma\) simultaneously.

To prove the lower bound, suppose \(F^\Gamma\) has rank one and write it as \(v w^*\) with nonzero \(v,w\). For a monomial \(A\in\mathcal A_r\), the finite-dimensional trace pairing gives \(\operatorname{Tr}(AF)=\operatorname{Tr}(A^\Gamma F^\Gamma)=\langle A^\Gamma v,w\rangle\). To apply the pairing one can first compress \(A\) to the finite local supports, which commute with the relevant conjugations. Theorem 1 with transpose in exactly those factors gives a monomial with a nonzero pairing. This contradicts annihilation.

For sharpness, pick nonzero \(x,y\in H\). Theorem 1 in one factor implies that \(x,Tx\) are independent and that \(y,T^*y\) are independent, since an eigenvector for either gives a closed invariant space. Then \(R=(Tx)y^*-x(T^*y)^*\) has rank two. It annihilates every polynomial in \(T\) under the trace because these polynomials commute with \(T\). Take \(F=R\otimes R_2\otimes\cdots\otimes R_r\) for arbitrary nonzero rank-one \(R_j\). Trace factorization gives annihilation, and ordinary transpose in each factor preserves its rank. Every partial transpose of \(F\) therefore has rank two. ∎

This is an exact partial-transpose rank calculation for the annihilator of a coordinate polynomial algebra. It uses the rank test for transitive spaces recorded by Davidson, Marcoux and Radjavi and the partial-transpose perspective in Grochow portfolio entry 2. Their finite-dimensional tensor result, Theorem 3.2, requires additional transitivity and low-rank spanning hypotheses. Section 3 also exhibits failures of tensor transitivity for unrestricted transitive linear spaces. The proof here is specific to the block construction and supplies all finite tensor orders and all mixed choices. Portfolio entry 2's growth exponent concerns a separate finite-dimensional family. [Davidson–Marcoux–Radjavi](https://arxiv.org/abs/0706.2449) · [Grochow portfolio](https://github.com/Dugongue/MathProofs/blob/main/PortfolioTop30/Handoff20261127.md)

## One polynomial acting in all factors

**Corollary 3.** On each of \(\operatorname{Sym}^r H\) and \(\bigwedge^r H\) separately, for all nonzero \(v,w\) some one-variable polynomial \(p\in z^2\mathbb C[z]\) satisfies
\[
 \langle p(T)^{\otimes r}v,w\rangle\ne0.
\]
In particular the diagonal polynomial family has only zero and full closed invariant subspaces on each of those spaces.

Take a separating monomial \(A_1\otimes\cdots\otimes A_r\) from Theorem 1 with every \(A_j=T^{a_j}\). Permuting its factors preserves its pairing with \(v,w\): both vectors transform by the trivial character on the symmetric power and by the sign character on the exterior power. The coefficient of \(s_1\cdots s_r\) in \(\langle(\sum_j s_jA_j)^{\otimes r}v,w\rangle\) is \(r!\) times the original pairing. It is nonzero, so some tuple of scalars gives the required polynomial \(p(z)=\sum_j s_jz^{a_j}\). Each \(p(T)^{\otimes r}\) preserves both spaces. ∎

The representation-theoretic link is to testing in the symmetry sectors of tensor powers, which also organize orthogonal tensor invariants in portfolio entry 10. The diagonal-family conclusion is independent of the finite-dimensional circuit lower bound in that entry.

## Explicit product probes from crossing the endpoint slots

**Theorem 4.** The tower for Theorem 1 can be chosen so that the following explicit probes work at every level. Let \(M=K_{n-1}^{\otimes r}\), \(n\ge r\), and put \(d=\dim K_{n-1}\), \(m=d^r\). Write \(D_n\) for the number of slots at the step to \(K_n\) and define
\[
 p_s(z)=\sum_{k=-(d-1)}^{d-1} s^{k+d-1} z^{d(D_n-1)+k},
 \qquad A_s=\bigotimes_{j=1}^r p_{s^{d^{j-1}}}(T).
\]
Use \(s=1,2,\ldots,2m-1\). Every nonzero operator \(F\) on \(M\) having rank one after any partial transpose has \(\operatorname{Tr}(A_s F)\ne0\) for at least one of these probes. All polynomials have integer coefficients and factor degree at most \(Q_n-1\). The number \(2m-1\) is optimal even among arbitrary linear probes on \(B(M)\).

To see the exact compressed action at the finite step, use the cyclic basis \(b_i=t^i e\), \(0\le i<d\), on \(K_{n-1}\). Set \(a_k=d(D_n-1)+k\) and write \(S=T_n\). We have \(a_k\ge d^2\), and \(a_k\ge2\), by \(D_n\ge2d+1\). Therefore \(S^{a_k}\) has zero first-slot output and kills the last-slot input, by the finite endpoint range and kernel statements. On first-slot input \([b_i]_0=S^i[e]_0\), the output is \(S^{a_k+i}[e]_0\). If \(i+k<0\), its cyclic expansion is a scalar multiple of \(x^\ell y^{D_n-2}[e]_0\), with \(0\le\ell<d\). This cannot reach the last slot because \(y\) increases the slot index by at most one. If \(i+k\ge d\), the output vanishes by nilpotence. If \(0\le i+k<d\), the output is \(\varepsilon^{D_n-1}x^{i+k}y^{D_n-1}[e]_0\). The only contributions to its last slot use the forward slot shift at every step, and their combined value is \((\varepsilon\tau)^{D_n-1}b_{i+k}\), where \(\tau\) is the forward shift weight of the complex step. The same computation holds for a real paired step with its positive forward shift weight in place of \(\tau\).

Compression through the diagonal embedding multiplies the first-input to last-output block by \(1/2\), by the two endpoint weights \(1/\sqrt2\). With unequal positive weights this factor is their product. Thus, in the cyclic basis, the compressed \(p_s(S)\) has entries \(c s^\ell s^{d-1-i}\) in row \(\ell\), column \(i\), where \(c=(\varepsilon\tau)^{D_n-1}/2\ne0\). This is a rank-one dyad. If \(L\) is the invertible change from the cyclic basis to a fixed real orthonormal basis for the conjugation, the dyad in orthonormal coordinates is
\[
 c (L u(s))(v(s)^{\mathsf t}L^{-1}),\qquad
 u(s)_\ell=s^\ell,\quad v(s)_i=s^{d-1-i}.
\]
Transposing it gives \(c(L^{-\mathsf t}v(s))(u(s)^{\mathsf t}L^{\mathsf t})\). In either orientation the output vector polynomial has powers \(0,\ldots,d-1\) with coefficients forming a basis. The input covector polynomial has the same property with a dual-space basis.

Take the tensor products using the substitutions \(s^{d^{j-1}}\). In any partial-transpose orientation, each of the resulting vector and covector polynomials has degrees \(0,\ldots,m-1\), with coefficient bases, by uniqueness of the base-\(d\) digit expansion when \(d>1\). For \(d=1\) each is a nonzero constant. Hence the pairing with two nonzero vectors is \(c^r\) times a product of two nonzero scalar polynomials with total degree at most \(2m-2\). It cannot vanish at all of the \(2m-1\) distinct prescribed integers. This proves simultaneous detection for the finite compression.

For each finite list, the maximum absolute pairing over the list has positive minimum on the compact set of pairs of unit vectors in \(M\), in each transpose orientation. At the next stage strengthen the choice of \(\tau_{n+1}\) to preserve all these minima for \(1\le r\le n\). In detail, for each probe polynomial \(q\) in the \(r\) coordinate variables, the factorwise contraction estimate bounds the difference
\[
 \left\|q(T_1,\ldots,T_r)-q\bigl((\widehat T_n)_1,\ldots,(\widehat T_n)_r\bigr)\right\|
 \le 2\tau_{n+1}\sum_\alpha |[z^\alpha]q|\sum_j\alpha_j.
\]
The same bound holds with any subset of factors transposed. All coefficient sums and finite margins depend on the completed stage \(n\), so a sufficiently small positive \(\tau_{n+1}\) gives an error less than half of each margin while satisfying the previously imposed bounds. The trace identity for a rank-one partial transpose now proves the assertion for the limit operator. The lower bound is proved below. ∎

## The optimal number of finite-rank tests

**Theorem 5.** Write \(M=K_{n-1}^{\otimes r}\), where \(n\ge r\), and put \(m=\dim M\). There is a nonempty Zariski-open set of lists of \(2m-1\) tensor product probes
\[
 A_i=\bigotimes_{j=1}^r p_{ij}(T),\qquad
 p_{ij}\in\operatorname{span}\{z^2,z^3,\ldots,z^{Q_n-1}\},
\]
whose trace tests \(F\mapsto\operatorname{Tr}(A_i F)\) jointly detect every nonzero \(F\in B(M)\) having rank one after at least one partial transpose. Fewer tests cannot detect all those operators, even if the tests are arbitrary linear functionals on \(B(M)\).

First fix a set \(\Gamma\) of transpose factors and nonzero \(v,w\in M\). Normalize both vectors. Their source and target endpoint images at layer \(n\) have unit norm because each scaled endpoint projection fixes \(K_{n-1}\). Finite Reach, with transpose in \(\Gamma\), therefore gives a unit-ball operator in the finite tensor ideal with real pairing at least \(\mu_{n,r,\Gamma}\). Its polynomial has factor degrees at most \(Q_n-1\). The transfer estimate from the limit proof at \(N=n\) costs at most \(\eta_{n+1}\le\mu_{n,r,\Gamma}/4\); there are zero projection errors. Some monomial in this polynomial therefore separates \(v,w\). The single-probe family \(A=\bigotimes_j p_j(T)\) can realize that monomial, so for every such pair there is an \(A\) with \(\langle A^\Gamma v,w\rangle\ne0\).

Let \(U\) be the affine space parametrizing the coefficients of the \(r\) univariate polynomials in one probe. For each \(\Gamma\), let \(Z_\Gamma\subset \mathbb P(B(M))\) consist of lines spanned by operators whose partial transpose in \(\Gamma\) has rank one. Partial transpose is an invertible linear transformation of \(B(M)\), so \(Z_\Gamma\) is a projective Segre variety of dimension \(2m-2\). For every \([F]\in Z_\Gamma\) the single-probe equation \(\operatorname{Tr}(A F)=0\) is a nonzero polynomial equation on \(U\), by the preceding separation and the trace pairing identity. Its zero set has dimension at most \(\dim U-1\).

With \(k\) independent probe-parameter slots, the incidence of \([F]\in Z_\Gamma\) with all \(k\) equations vanishing has dimension at most \(2m-2+k(\dim U-1)\), by the fibre dimension bound. Its projection to \(U^k\) is closed because \(Z_\Gamma\) is projective. For \(k=2m-1\), the dimension bound is less than \(k\dim U\). Taking the union of the finitely many projected incidences still gives a proper closed set in the irreducible affine space \(U^k\). Its complement is the claimed generic set of probes. These are Zariski-open conditions on complex coefficient parameters even though the construction of the fixed matrix coefficients used Hilbert norms.

For the lower bound, \(k\le2m-2\) homogeneous linear conditions on \(B(M)\) cannot cut the projective rank-one variety to the empty set. This follows from the projective dimension theorem, since the Segre variety has dimension \(2m-2\). For \(m=1\), zero tests already fail on the single nonzero projective class. Thus the lower bound applies with \(\Gamma\) empty and proves optimality for the simultaneous problem. ∎

The factor-degree bound comes from a specified tower layer. The number of probes scales linearly in the dimension of the whole supporting tensor space, and the probes are constrained to be products of univariate polynomials of a single operator. The result combines the portfolio's partial-transpose rank perspective with generic algebraic certificate selection. The ambient linear-probe lower bound is the classical Segre argument, also recorded via transitivity in Davidson–Marcoux–Radjavi, Theorem 1.2. [Davidson–Marcoux–Radjavi](https://arxiv.org/abs/0706.2449)
