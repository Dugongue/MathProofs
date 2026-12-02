# Invariant halfspaces and unitary equivalence in one UHF generator class

Let \(H\) be the incomplete tensor product of qubits with the reference \(e_0=(1,0)\) at each site. Its orthonormal basis is indexed by finite binary supports. Let \(\mathcal A\subset B(H)\) be the concrete dyadic UHF algebra, the norm closure of finite-prefix matrices amplified by identity. A norm name gives rational complex prefix matrices to error \(2^{-j}\) on input \(j\).

**Theorem.** There is a computable homeomorphism \(F:2^{\mathbb N}\to\mathcal A\) onto a computably compact image, with computable inverse on the image, with the following properties.

1. Every \(F(b)\) generates \(\mathcal A\) as a unital \(C^*\)-algebra, is invertible with \(\|F(b)-I\|=1/4\) and \(\|F(b)^{-1}\|\le4/3\), and has spectrum \(\{1\}\). Both \(F(b)\) and \(F(b)^*\) have empty point spectrum. The reducing commutant of every output consists of scalars.
2. If \(b\) has infinitely many \(1\)'s, \(F(b)\) has only the trivial closed invariant subspaces. If \(b\) is eventually zero, its closed hyperinvariant subspaces contain a chain order-isomorphic to Cantor space in lexicographic order, whose members all have infinite dimension and codimension.
3. The strong operator closure of the polynomial algebra in \(F(b)\) contains a nonzero compact operator precisely when \(b\) is eventually zero.
4. All outputs are approximately unitarily equivalent by unitaries in \(\mathcal A\), and their \(*\)-polynomial norms agree. Exact unitary equivalence in \(B(H)\) holds precisely when the two streams differ in finitely many places.

Thus absence of a nontrivial closed invariant subspace, absence of a nontrivial closed hyperinvariant subspace, and absence of a nonzero compact operator in the strong polynomial closure are all \(\Pi^0_2\)-complete on this compact family under continuous reductions and under index reductions for computable norm names promised in the image. Both alternatives are dense in the image. Exact unitary equivalence on the family realizes eventual equality \(E_0\), and admits no Borel complete invariant with values in a standard Borel space.

## 1. Relocating the two marked slots

A cyclic nilpotent block \(t\) on \(K\), of dimension \(d\ge2\), has a cyclic basis \(e,te,\ldots,t^{d-1}e\). Write \(I(t)=t^2\mathbb C[t]\) and let \(I_1(t)\) be its operator-norm unit ball. For \(A=p_A(t)t^2\in I_1(t)\), use the unique \(p_A(z)=\sum_{i=0}^{d-3}c_i z^i\). Choose a rational \(L(t)\ge1\) bounding \(\sum(i+1)|c_i|\). For algebraic \(t,e\), this is effective by applying \(A\) to \(e\) and bounding the coefficient-vector norm by \(\|e\|\) times the norm of the inverse cyclic-basis matrix. Telescoping powers of contractions \(B,C\) gives
\[
 \|p_A(B)B^2-p_A(C)C^2\|\le2L(t)\|B-C\|,\quad
 \|p_A(B)-p_A(C)\|\le L(t)\|B-C\|,\quad
 \|p_A(B)\|\le L(t).
\tag{1}
\]

Given rational \(\tau>0\) with \(\|t\|+\tau\le1\), take a power-of-two \(D\ge2(d+1)+1\) and multipliers
\[
 u_1=-1,\quad u_{D-2}=1,\quad u_0=u_{D-1}=0,\quad
 |u_j|\le\tau \ (j\notin\{1,D-2\}),\qquad
 \prod_j(1-u_jz)\equiv1\bmod z^d.
\tag{2}
\]
The paper's multiplier proof yields the two large multipliers and a finite list of small ones. Pad with zeros to the indicated form and dyadic count. The order does not affect the congruence. The small multipliers come from inverse roots of the rational truncation of \((1-z^2)^{-1/\nu}\), for an integer \(\nu\ge d\tau^{-d}\), so can be chosen algebraically and effectively. [Anthropic, *A counterexample to the invariant subspace problem on \(\ell^2\)*, §§2–3](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf).

On \(K^D\) put \(x=t\otimes I_D\) and \((yv)_j=u_jtv_j+\tau v_{j-1}\), with \(v_{-1}=0\). The operators \(x,y\) commute. The factor \(y-u_jx\) carries the slots at or after \(j\) into those strictly after \(j\), so their product is zero. Expanding the product gives \(y^D=0\) by (2) and \(x^d=0\). The \(dD\) vectors \(g_{ij}=x^iy^j[e]_0\), \(i<d,j<D\), form a basis. Their span contains the first slot and is stable under \(x,y\). If it contains slot \(j\), applying \(y-u_jx\) gives slot \(j+1\). Define \(Rg_{d-1,j}=g_{0,j+1}\) and \(Rg_{ij}=0\) for \(i<d-1\), with \(g_{0,D}=0\). For rational \(\varepsilon>0\) such that \(\varepsilon\|R\|\le\tau\), set \(S=x+\varepsilon R\). The action of \(S\) follows a single chain in this basis, with factor \(\varepsilon\) at each wrap. Thus \(S\) is cyclic nilpotent, and
\[
 S^d=\varepsilon y,\qquad\|S-x\|\le\tau,\qquad\|S\|\le1.
\tag{3}
\]

**Reach.** Put \(a=1,\ b=D-2,\ V^-=\sqrt2\,\operatorname{pr}_a,\ V^+=\sqrt2\,\operatorname{pr}_b\). A component in the first two slots of \(y^{d+1}v\) has undergone at most one shift, so every term has at least \(d\) factors \(t\) and vanishes. Similarly \(y^{d+1}\) kills inputs supported on the last two slots. With \(p=d(d+1), q=dD\), the range of \(S^p\) therefore vanishes in slots \(0,1\), and slot \(b\) lies in \(\ker S^p=\operatorname{ran}S^{q-p}\). If \(V^-v\ne0\), the first nonzero cyclic coordinate of \(v\) has index \(k<p\), and \(I(S)v=\operatorname{ran}S^{k+2}\) by factoring its leading power and an invertible polynomial. Since \(q-p\ge p+d\), this range contains slot \(b\). With \(V^+w\ne0\), send \(v\) to the vector supported there with value \(w_b\), then divide the polynomial operator by its norm. The maximal real pairing over \(I_1(S)\) is strictly positive. The maximum is continuous in \(v,w\) by the uniform norm bound. On the compact set \(\|v\|,\|w\|\le2,\ \|V^-v\|,\|V^+w\|\ge1/2\), it therefore has a positive lower bound \(\mu\le1\). One can find a rational \(\mu\) by testing positive dyadics using real closed fields. Split complex variables into real and imaginary parts and express the operator-norm bound by \(\forall z,\ \|Az\|^2\le\|z\|^2\). [Tarski, *A Decision Method for Elementary Algebra and Geometry*](https://doi.org/10.2307/jj.8501420).

**Split.** Let \(E_-,E_+\) be the projections onto \(a,b\) and \(Z=x(E_+-E_-)\). Then \(\|y-Z\|\le2\tau\) and \(\|y\|,\|Z\|\le1\). The expressions \(W_\pm=(y^2\pm Sy)/2\) belong to \(I(S)\) by (3). Since \((Z^2\pm xZ)/2=x^2E_\pm\), their deviations from \(x^2E_\pm\) are at most \((4+3)\tau/2\). For \(A_\pm\in I_1(t)\), put \(G_0=\sum_\pm p_{A_\pm}(S)W_\pm\). By (1), its distance from the block operator \(A_-\) on \(a\), \(A_+\) on \(b\), and zero elsewhere, is at most \(9L(t)\tau\). Dividing by \(1+12L(t)\tau\) produces \(G\in I_1(S)\) with distance at most \(24L(t)\tau\) from that operator.

**Range and kernel.** Every \(g_{ij}\) except \(g_{00}\) has first-slot component in \(\operatorname{ran} t\). It vanishes when \(j\ge1\) since \(u_0=0\), and equals \(t^i e\) otherwise. Counting the \(dD-1\) basis vectors spanning the range of \(S\) gives
\[
 \operatorname{ran}S=\{v:v_0\in\operatorname{ran}t\}.
\tag{4}
\]
The kernel is spanned by \(g_{d-1,D-1}\). Starting with \([t^{d-1}e]_0\), each application of \(y\) is just the shift times \(\tau\), since \(t^d=0\). Thus \(\ker S\) is supported in the last slot. Both marked slots belong to \(\operatorname{ran}S\cap\operatorname{ran}S^*\).

## 2. A common tower and two reference choices

Start with \(K_0=\mathbb C^2\), \(t_0e_0=e_1/4,\ t_0e_1=0\). Iterate Section 1 to obtain \(t_{n+1}\) on \(K_{n+1}=K_n\otimes\mathbb C^{D_n}\), with \(d_n=\dim K_n\). Group the physical qubits into the corresponding factors. At the transition to level \(n+1\), bit \(0\) uses the reference \(\eta_0=f_a\) in the raw slots and bit \(1\) uses \(\eta_1=(f_a+f_b)/\sqrt2\). Take algebraic unitaries \(U_0,U_1\) from the physical slot factor to the raw slots mapping the physical reference to these vectors, with \(U_1=R_{ab}U_0\) for a Hadamard on the two marked slots. Denote by \(X_{b,n}\) the finite \(t_n\) conjugated to the physical basis by the prefix product of those unitaries and amplified on \(H\). The norm is independent of the stream. Because each slot change commutes with \(t_n\otimes I_D\), (3) gives \(\|X_{b,n+1}-X_{b,n}\|\le\tau_{n+1}\).

Let \(C_n\ge1\) be a rational upper bound on the norms of the Moore–Penrose inverses of \(t_n^j\), for \(1\le j<d_n\), computable from their positive algebraic singular values. The adjoints have the same nonzero singular values. Put \(m_n=\min(1,\mu_1,\ldots,\mu_n)\), where \(m_0=1\) and \(\mu_n\) is the Reach constant of the step to level \(n\). Choose a rational \(r_n\le1/16\) to bound the rest of the norm changes, with
\[
 r_n\le r_{n-1}/2\ (n\ge1),\qquad
 d_n r_n\le2^{-nd_n},\qquad
 2L(t_n)r_n\le2^{-n-3}m_n,\qquad C_n r_n\le2^{-n}.
\tag{5}
\]
Choose the next step size \(\tau_{n+1}\) with
\[
 \tau_{n+1}\le r_n/2,\qquad
 24L(t_n)\tau_{n+1}\le2^{-n-4}m_n,\qquad
 d_n C_n\tau_{n+1}\le2^{-n-5},\qquad
 4d_n L(t_n)\tau_{n+1}\le2^{-n-5}\min_{i\le n}C_i^{-1}.
\tag{6}
\]

There are two more restrictions on \(r_n\), chosen after finding \(t_n\) and before choosing \(\tau_{n+1}\). The cyclic nilpotent \(t_n\) generates the full \(M_{d_n}(\mathbb C)\) as a unital \(*\)-algebra. A proper reducing decomposition would split it into two nilpotents and make its kernel have dimension at least two. A finite-dimensional unital \(*\)-algebra with scalar commutant is the full matrix algebra. For each physical basis induced by a prefix of length \(n\), compute \(*\)-polynomial expressions for the full level-\(n\) matrix units in the corresponding physical \(t_n\). This is a finite word-spanning search and algebraic linear solve. Choose rational \(J_n\ge1\) so each of those polynomials differs on contractions by at most \(J_n\) times the norm distance of the inputs, using the sum of absolute coefficients times word lengths as a bound. Require \(d_nJ_n r_n\le2^{-n}\).

The sibling centers at level \(n\ge1\) have a common positive norm separation, the distance between \(t_n\) and its conjugate by \(I\otimes R_{ab}\). If the distance were zero this nonscalar unitary would commute with a cyclic nilpotent. Its commutant consists of its polynomials since a commuting map is determined by its value on a cyclic vector. A polynomial in a nilpotent has singleton spectrum, so any unitary member is scalar. Compute a positive rational lower bound \(\delta_n\) on the distance and require \(r_n\le\delta_n/16\). All these restrictions have strictly positive computable bounds and the choices are input-independent.

The limit \(T_b=\lim_n X_{b,n}\) exists with \(\|T_b-X_{b,n}\|\le r_n\). The finite and limit norms lie in \([3/16,5/16]\), so the contraction hypothesis of the finite steps always holds. From \(X_{b,n}^{d_n}=0\) and (5), telescoping yields \(\|T_b^{d_n}\|\le2^{-nd_n}\), hence \(\sigma(T_b)=\{0\}\). The physical level \(n-1\) is in the range of the level-\(n\) block and its adjoint, by the marked-slot conclusion in Section 1. Any vector \(v\) in a fixed physical prefix has preimages under \(X_{b,n}\) and \(X_{b,n}^*\) of norms at most \(C_n\|v\|\) for all sufficiently large \(n\). Evaluating \(T_b,T_b^*\) on those preimages approximates \(v\) to error \(2^{-n}\|v\|\). Thus both operators have dense range, implying both have zero kernel. Quasinilpotence gives empty point spectra.

The amplification of a fixed prefix matrix unit is a sum of at most \(d_n\) of the level-\(n\) matrix units. The corresponding \(*\)-polynomials evaluated on \(T_b\) approximate it to error \(d_nJ_n r_n\le2^{-n}\). Thus \(C^*(T_b)=\mathcal A\), with the unital convention. An operator commuting with this algebra commutes with the finite products of local vacuum projections, whose strong limit projects onto the vacuum. It acts scalarly on that vector, and the local action of the vacuum spans a dense space, so the operator is scalar.

The norms of \(T_b\) agree by equality of the finite-center norms. Define \(F(b)=I+T_b/(4\|T_b\|)\) using the common computable scale. This preserves all invariant subspaces and the generated unital algebra, and has the stated spectrum and inverse bound by the Neumann series. A norm name is obtained by evaluating a long enough prefix and rounding its algebraic entries with a Frobenius-norm error bound. From a norm name of \(F(b)\) in the image, recover a norm name of \(T_b\) using the common scale. At level \(n\), given the previous bits, test in parallel whether the distance to either child center is below \(\delta_n/4\). For the correct child the distance is at most \(r_n\), and for the other it is at least \(\delta_n-r_n\), so exactly one strict comparison succeeds. The finite center nets have a uniform computable mesh \(r_n\to0\), and replacing each center by the limit on its zero-completed prefix gives an internal net of mesh \(2r_n\). This proves the effective compact embedding.

## 3. Infinitely many blended references

For bit \(1\) use the two equiprobable fibers \(V^\pm\) from the finite Reach assertion. They both restrict to the identity on the old core, and the average squared norm of their action on any vector is at most the squared norm of that vector. For bit \(0\), the deterministic fiber \(\operatorname{pr}_a\) has the same properties. At a deterministic step, lifting an operator \(A\) from the old core puts \(A\) on slot \(a\) and zero elsewhere. At a blended step, lifting by the two fibers and averaging cancels the factors \(\sqrt2\) and gives the two-slot direct sum. Both are covered by Split.

For unit \(\xi,\zeta\in H\), choose a transition \(n\) with bit \(1\) such that the level-\(n-1\) projections \(a_0,b_0\) of \(\xi,\zeta\) are within \(1/8\) of them. Let \(v,w\) be their level-\(N\) projections for \(N\ge n\). Choose the random composite \(V^u\) of fibers from level \(N\) down to level \(n\). The local squared-norm estimates and the identity restrictions give
\[
 \mathbb E_u\|V^uv-a_0\|^2\le1/64,\qquad
 \mathbb E_u\|V^uw-b_0\|^2\le1/64.
\]
At least half the probability has both errors at most \(1/4\). There \(\|V^uv\|,\|V^uw\|\le5/4\), and their rescaled Reach-slot norms are at least \(7/8-\sqrt2/4>1/2\). Obtain \(A_u\in I_1(t_n)\) with real pairing at least \(\mu_n\) and choose \(A_u=0\) on the other fibers. The average \(C=\mathbb E_u(V^u)^*A_u V^u\) has real pairing at least \(\mu_n/2\) against \(v,w\).

Apply Split successively up to level \(N\). The carried error is at most the maximum of the child errors, since the lifts are direct sums, and each new cost is at most \(24L(t_{j-1})\tau_j\). By (6) the total is at most \(2^{-n-3}\mu_n\). Some \(A_N=q_N(t_N)\in I_1(t_N)\) is within that distance of \(C\). Evaluating \(q_N\) on \(T_b\) adds at most \(2^{-N-3}\mu_n\) by (1) and (5). Replacing \(v,w\) by \(\xi,\zeta\) in the norm-one-or-smaller amplification of \(A_N\) adds an error tending to zero. For large \(N\) this gives \(\operatorname{Re}\langle q_N(T_b)\xi,\zeta\rangle>0\). A nonzero proper closed invariant subspace would supply a unit vector in it and another perpendicular to it, contradicting this conclusion.

## 4. Eventually deterministic references

Assume all bits after level \(N\) are \(0\), with \(d_N\ge8\). For integers \(k_n\) with \(1\le k_n\le d_n-4\), \(n\ge N\), let \(M(k)\) consist of \(v\in H\) satisfying
\[
 \operatorname{dist}(v,\operatorname{ran}t_n^{k_n})\longrightarrow0,
\tag{7}
\]
where the ranges are regarded as subspaces of the physical finite cores. The triangle inequality and uniform \(1\)-Lipschitz property of distance to each range make this a closed linear subspace. It is invariant under \(T_b\): if \(v_n\) in the respective ranges converges to \(v\), then \(t_n v_n\) lies in the same ranges and converges to \(T_bv\) by norm approximation.

Choose \(k_N=1\), and for an arbitrary stream \(c\) set
\[
 k_{n+1}=d_n(k_n+1)+c_n\lfloor d_n/2\rfloor .
\tag{8}
\]
The bound \(D_n\ge2(d_n+1)+1\) ensures \(1\le k_{n+1}\le d_{n+1}-4\). Also \(k_{n+1}+2\le d_n(k_n+2)\), since \(d_n\ge8\).

Under the slot-\(a=1\) inclusion, a vector orthogonal to \(\operatorname{ran}t_n^{k_n}\) stays exactly orthogonal to \(\operatorname{ran}t_{n+1}^{k_{n+1}}\). Indeed the slot-1 component of \(y^{k_n+1}v\) lies in \(\operatorname{ran}t_n^{k_n}\), since every term has at most one shift. By (3) this holds for \(t_{n+1}^{d_n(k_n+1)}\), whose range contains the requested range.

For \(x\in\operatorname{ran}t_n^{k_n+2}\), let \(j=k_n+2\) and choose \(z\) with \(t_n^jz=x,\ \|z\|\le C_n\|x\|\). The diagonal part \(Y_0\) of \(y\) is a contraction, \(\|y-Y_0\|\le\tau_{n+1}\), and \(u_1=-1\). Thus
\[
 \|(-1)^j y^j[z]_a-[x]_a\|\le j\tau_{n+1}\|z\|\le2^{-n-5}\|x\|.
\]
The first vector lies in \(\operatorname{ran}t_{n+1}^{d_nj}\subseteq\operatorname{ran}t_{n+1}^{k_{n+1}+2}\). Starting from a unit seed at any level \(m\ge N\) in the deeper range, iterate this construction. The norms stay below \(\prod_{n\ge m}(1+2^{-n-5})<2\), so the sequence converges within \(1/8\) of its unit seed. Its limit lies in \(M(k)\) and is nonzero. A nonzero separator at level \(m\) for \(\operatorname{ran}t_m^{k_m}\) propagates as an exact separator for \(M(k)\), so the subspace is proper.

For two choices in (8), at their first difference the larger exponent exceeds the smaller by at least \(4\). This order and gap persist, since the new gap is at least \(d_n\) times the old gap minus \(\lfloor d_n/2\rfloor\). The larger-exponent subspace is therefore contained in the smaller-exponent one. At the first differing level choose a unit \(v\) in the lower deeper range at exponent \(k_{\rm small}+2\), orthogonal to the larger range. Such a vector exists by nesting and the cyclic range dimensions. Propagate it in the lower deeper ranges to get a limit within \(1/8\) of it. The original \(v\) is an exact separator for the larger-exponent subspace, so the limit proves strict inclusion. Complementing all choice bits reverses the exponent order, giving lexicographic inclusion order. Since both \(T_b,T_b^*\) have empty point spectrum, no nonzero proper closed invariant subspace has finite dimension or finite codimension. An invariant finite-dimensional subspace would contain an eigenvector, and a finite-codimensional one would yield an invariant finite-dimensional orthogonal complement for the adjoint. All the constructed subspaces are halfspaces.

## 5. Compact polynomial limits and hyperinvariant halfspaces

The tail in which every reference is slot \(a\) admits a deeper version of Split. At a step from \(t\) to \(S\), let \(2\le m<d\) and \(A=t^m p_A(t)\) have norm at most one, with the polynomial chosen of degree \(<d-m\). Its coefficient sum, weighted by the coefficient index plus one, is bounded by \(L(t)\): dividing a word of degree at least \(m\) by \(z^m\) can only decrease those weights relative to division by \(z^2\). Define
\[
 W=(-1)^m(y^m-Sy^{m-1})/2 .
\]
On the two marked slots \((-1)^m(Z^m-xZ^{m-1})/2=x^mE_-\), and away from them both terms vanish. Since \(\|y-Z\|\le2\tau\), telescoping gives \(\|W-x^mE_-\|\le(2m-1/2)\tau\). The polynomial operator \(p_A(S)W\) is therefore within \(2dL(t)\tau\) of \(A\) on slot \(a\) and zero elsewhere, by (1) and \(\|S-x\|\le\tau\). Dividing by \(1+2dL(t)\tau\) gives an operator of norm at most one at distance at most \(4dL(t)\tau\) from the same lift. By \(S^d=\varepsilon y\), this new operator lies in \(S^{d(m-1)+1}\mathbb C[S]\).

Fix a sequence \(k\) from (8). At a stage \(n\ge N\) start the deeper lifting with \(m=k_n+3\le d_n-1\). The propagated order satisfies
\[
 d_n(m-1)+1=d_n(k_n+2)+1\ge k_{n+1}+3 ,
\]
since \(d_n\ge8\). Thus from any \(A_n\in t_n^{k_n+3}\mathbb C[t_n]\) of norm at most one we get successive lifted \(A_j\in t_j^{k_j+3}\mathbb C[t_j]\) of norm at most one for all \(j\ge n\). Zero-extend each to \(H\) through its finite core. The lift onto slot \(a\) is exactly the prior zero extension viewed in the next core, because every subsequent reference is that slot. The zero-extended operators are therefore norm-Cauchy by (6) and converge to a compact operator \(K\). Its distance from the zero extension of the starting \(A_n\) is at most \(2^{-n-4}/C_n\). Each zero-extended range lies in the corresponding stage range for \(M(k)\), so \(K(H)\subseteq M(k)\).

The same \(K\) belongs to the strong operator closure of polynomials in \(T_b\). Write \(A_j=q_j(t_j)\) using the degree-\(<d_j\) polynomial in \(I(t_j)\). The amplification of \(A_j\) agrees with its zero extension on the level-\(j\) core. Since both sequences are uniformly bounded, their difference converges strongly to zero. By (1) and (5), replacing the amplification \(q_j(X_{b,j})\) by \(q_j(T_b)\) adds a norm error tending to zero. Hence \(q_j(T_b)\to K\) strongly. This also holds for polynomials in \(F(b)\), by its nonzero affine relation to \(T_b\). Every operator commuting with \(F(b)\) commutes with every such strong limit.

Let \(N(k)\) be the closed linear span of the ranges of all compact strong polynomial limits whose ranges are contained in \(M(k)\). Each such range is invariant under the full commutant, so \(N(k)\) is hyperinvariant. It is proper because \(M(k)\) is proper. To see that it is nonzero, start the construction at any \(n\ge N\) with \(A_n=t_n^{k_n+3}\) and a unit \(v\) in its range. A preimage \(z\) has norm at most \(C_n\), so \(\|Kz-v\|\le2^{-n-4}<1\). For two choices in (8), at the first differing level \(n\) the exponent gap is at least \(4\), allowing such a unit \(v\) in the lower range at order \(k_{\rm small}+3\) orthogonal to the higher range. The earlier separator argument makes \(v\) orthogonal to the higher \(M(k)\) and hence to the higher \(N(k)\). The constructed \(Kz\) belongs to the lower \(N(k)\) and is within \(2^{-n-4}\) of \(v\), proving strict inclusion. This gives the asserted hyperinvariant chain. Its members have infinite dimension and codimension by the empty point spectra of both the operator and its adjoint.

On an infinitely blended branch the operator has no nontrivial closed invariant subspace. Any nonzero compact operator in the strong polynomial closure would commute with it. The commutant of a nonzero compact operator on an infinite-dimensional complex Hilbert space has a common nontrivial closed invariant subspace by Lomonosov's theorem. Thus such a compact operator is impossible on this branch. [Lomonosov, *Invariant subspaces for the family of operators which commute with a completely continuous operator*](https://doi.org/10.1007/BF01080698).

## 6. Unitary equivalence and canonization

The product of local changes \(U_{c_j}^*U_{b_j}\) defines an automorphism \(\alpha_{b,c}\) of \(\mathcal A\), by consistent conjugation on the finite prefixes and norm completion. It carries \(T_b\) to \(T_c\) and \(F(b)\) to \(F(c)\), and is the unique such automorphism because \(F(b)\) generates \(\mathcal A\). Finite truncations implement conjugacy of the corresponding finite centers by unitaries in \(\mathcal A\). The norm distance between the conjugated \(T_b\) and \(T_c\) is at most \(2r_n\) at truncation level \(n\), proving approximate unitary equivalence. Equality of all \(*\)-polynomial norms also follows from \(\alpha_{b,c}\).

If the streams differ in only finitely many places, a finite product implements the automorphism exactly. Otherwise, any hypothetical Hilbert-space unitary conjugating the two generators would implement \(\alpha_{b,c}\) on all of \(\mathcal A\). It would send the vacuum to a unit vector fixed by each transformed local vacuum projection. At each differing slot factor the transformed and original reference vectors have overlap \(1/\sqrt2\), by the two raw reference choices. The finite products of the transformed projections tend strongly to zero. They do so on all elementary tensors of finite support by multiplication of the tail overlaps, then on all of \(H\) by the uniform contraction bound. This contradicts the existence of that unit vector. Exact unitary equivalence on the image is also \(\Sigma^0_2\)-complete under continuous and promised-index reductions. Its upper bound is eventual equality of the decoded streams, and the lower bound compares a stream to the all-zero stream.

For completeness, a Borel map invariant under eventual equality into a standard Borel space is constant on a comeager set. A Borel subset of Cantor space invariant under finite flips is meager or comeager. If nonmeager, it is comeager on some cylinder, then on all cylinders of that depth by finite flips. Pull back a countable Borel family separating the possible values of the invariant. On a common comeager set all pullbacks have constant membership, hence the map takes one value. Eventual-equality classes are countable, so this cannot be a complete invariant. [Harrington, Kechris, and Louveau, *A Glimm–Effros dichotomy for Borel equivalence relations*](https://doi.org/10.1090/S0894-0347-1990-1057041-5).

The invariant-subspace distinction is the infinite-ones predicate \(\forall n\exists j\ge n,\ b_j=1\). Both sides occur in every cylinder. For continuous completeness, given a \(G_\delta=\bigcap_i O_i\), at stage \(n\) count the longest initial segment of length at most \(n\) whose open-set memberships have already been witnessed by an observed cylinder of length at most \(n\) from the respective open-set lists. This is monotone and unbounded precisely on the \(G_\delta\). Output \(1\) whenever it increases. For index completeness use the analogous counter for the longest verified initial segment of inputs on which a given program halts. The norm-name program is produced uniformly and is total regardless of the simulated program. Decoding from valid names promised in the family gives the arithmetic upper bound.

## Scope and prior work

The relocated markings extend the finite Reach and Split calculation and give disjoint supports for the range and kernel defects. Varying the reference choices then changes the hyperinvariant lattice from trivial to containing a continuum chain and supplies a compact strong polynomial limit, inside one fixed generated algebra and approximate unitary class. Product-type automorphisms and nonsmooth equivalence of product representations of UHF algebras have independent precedents. The result here is under the simultaneous generator, spectral, and invariant-lattice conditions in the theorem. [Anthropic, §§2–5](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf). [Bratteli, Jorgensen, and Price, *Endomorphisms of \(B(H)\)*](https://arxiv.org/abs/funct-an/9408001). [Conti, *Automorphisms of the UHF algebra that do not extend to the Cuntz algebra*](https://arxiv.org/abs/1003.1815).

The no-canonization conclusion connects to the Grochow portfolio's rank 9, and the exact effective distinction in operator norm connects to rank 12. The proof is a written mathematical proof. The new results have no Lean verification in this package. [MathProofs Top 30 proof audit](https://github.com/Dugongue/MathProofs/blob/main/Top30InformalProofs/README.md).
