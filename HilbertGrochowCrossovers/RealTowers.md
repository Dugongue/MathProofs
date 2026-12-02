# Real quasinilpotent operators with no closed invariant subspace

Fix real Euclidean spaces of dimensions at least two, each with a distinguished unit vector. Complete their incomplete tensor product with these reference vectors to obtain a real Hilbert space \(H\). The local matrix algebra at a level acts on the initial factors and as the identity afterward. Write \(\mathcal N_{\mathrm{loc}}\) for the norm closure of the nilpotents in the union of these local algebras.

**Theorem.** For every \(B\in\mathcal N_{\mathrm{loc}}\) and every \(\delta>0\) there is a real \(T\in\mathcal N_{\mathrm{loc}}\) with \(\|T-B\|<\delta\) whose complexification has spectrum \(\{0\}\) and no nonzero proper closed invariant subspace. The real operator \(T\) has no such real subspace either. Given any prescribed positive sequence \(a_j\), one may require \(\|T^{q_j}\|\le a_j\) along strictly increasing integers \(q_j\). This includes the real dyadic local matrix algebra in its product representation.

The construction adapts Lemmas 3.1–3.2 and Sections 4–5 of [Claude (Anthropic), *A counterexample to the invariant subspace problem on ℓ²*](https://github.com/anthropics/formal-math/blob/6bb031d7ecd6f25331359cd20e5d4333f389da9b/isp-hilbert-spaces/paper.pdf). Conjugate-paired multipliers descend to real \(2\times2\) blocks. This uses the real-coordinate descent also used by the orthogonal tensor markers in [Grochow rank 10](../Top30InformalProofs/10/orthogonal-invariants.md).

## Sharp asymptotic for the multiplier count

Let \(d\ge3\), let \(0<\rho\le1\), and put \(m=2\lfloor(d-1)/2\rfloor\). Among multisets with fixed endpoints \(-1,1\), interior values of modulus at most \(\rho\), and \(\prod_u(1-uz)\equiv1\bmod z^d\), the minimum interior count is
\[
 2\rho^{-m}+O_d(\rho^{-m+2})\qquad(\rho\downarrow0).
\]
The same asymptotic holds under conjugation symmetry. For \(d=1,2\) the product condition needs no interior values. Any number of zeros may be inserted.

Newton's identities identify the product condition with vanishing of the first \(d-1\) power sums. The endpoints contribute \(2\) at moment \(m\), so \(N\rho^m\ge2\) for \(N\) interior values. For the upper bound, cancel the even moments in order \(k=2,4,\ldots,m\). Let \(R_k\) be the negative of the \(k\)-th moment of the endpoints and the interior values already chosen. If it vanishes, add nothing. Otherwise take \(b_k=\lceil |R_k|/(k\rho^k)\rceil\) copies of the packet of all \(k\) roots of \(R_k/(k b_k)\). A packet contributes zero to lower moments and \(R_k/b_k\) at moment \(k\). Its entries have modulus at most \(\rho\), and are closed under conjugation and negation because \(R_k\) is real and \(k\) even. Inductively \(O_d(\rho^{-k})\) entries are added at \(k\), since earlier packets contribute at most \(\sum_{h<k}O_d(\rho^{k-h})=O_d(\rho^2)\) to moment \(k\). Thus \(R_m=-2+O_d(\rho^2)\), and rounding \(b_m\) costs at most \(m\) extra entries. Lower packets cost \(O_d(\rho^{-m+2})\) altogether.

## A real lift of the finite construction

Let \(t\) be a regular nilpotent on a real Euclidean space \(K\) of dimension \(d\), with real cyclic vector \(e\). Let \(\tau>0\) with \(\|t\|+\tau\le1\). Set \(\rho=\tau/4\) and use the multipliers above. Group the nonreal values into conjugate pairs, with the real endpoints in singleton groups at the two ends. Pad with real zero singletons so that the slot count \(D\ge2d+1\). Every larger \(D\) is allowed.

Let \(x\) act as \(t\) in every slot of \(K^D\). Define \(y\) by the following group diagonal blocks and add the entry \(\rho I_K\) from the last slot of each group to the first of the next. A real singleton \(u\) has diagonal block \(ut\). Use the following block for a conjugate pair \(u,\bar u\).
\[
 C_u=\begin{pmatrix}0&-|u|^2t^2/\rho\\ \rho I_K &2\operatorname{Re}(u)t\end{pmatrix}.
\]
All entries commute with \(t\). Direct multiplication gives \(C_u^2-2\operatorname{Re}(u)x C_u+|u|^2x^2=0\), using the restriction of \(x\) to the pair. The singleton factor is linear. For each group, the corresponding monic factor in \(y,x\) sends the tail starting at that group into the tail starting at the next group, since its action on the group's quotient is zero. Their product annihilates the space. The factors commute, and the expanded product equals \(y^D\) by \(x^d=0\) and the multiplier identity. Thus \(y^D=0\).

With \(E_-,E_+\) the projections onto the first and last slots, put \(Z=x(E_+-E_-)\). The subdiagonal of \(y-Z\) has norm \(\rho\). The additional diagonal has norm at most \(2\rho\). The backward shift has norm at most \(\rho\), because it is supported on disjoint neighboring pairs, \(|u|\le\rho\), and \(\|t\|\le1\). Therefore \(\|y-Z\|\le\tau\) and \(\|y\|\le2\). The first slot of \(yv\) is \(-tv_0\), and \(y\) acts on the last slot by \(t\) with no leakage.

The \(dD\) vectors \(g_{ij}=x^i y^j[e]_0\), \(0\le i<d\), \(0\le j<D\), form a real basis. Their span is stable under \(x,y\) and contains the first slot. Acting by \(y\) on a single-slot vector gives \(\rho\) times that vector in the next slot, with all other components in the current or earlier slots. Subtraction and induction give every slot. Let \(R\) send \(g_{d-1,j}\) to \(g_{0,j+1}\) and kill the other basis vectors, with \(g_{0,D}=0\). For \(\varepsilon>0\) small enough that \(\varepsilon\|R\|\le\tau\), the operator \(S=x+\varepsilon R\) is regular nilpotent, \(S^d=\varepsilon y\), and \(\|S-x\|\le\tau\). In the ordered basis \(g_{ij}\), \(S\) is the single weighted shift with transition weights \(1,\varepsilon\).

## Reach and Split

Work now on the complexification, which preserves all the real matrix norms above. Define \(V_-v=\sqrt2\,v_0\), \(V_+v=\sqrt2\,v_{D-1}\), and \(I_1(S)=\{A\in S^2\mathbb C[S]:\|A\|\le1\}\).

**Reach.** If \(\|v\|,\|w\|\le2\) and \(\|V_-v\|,\|V_+w\|\ge1/2\), some \(A\in I_1(S)\) has \(\operatorname{Re}\langle Av,w\rangle\ge\mu\), for a step-dependent \(\mu>0\). The first slot of \(\operatorname{ran}S^{d^2}\) is zero and the last slot is in \(\ker S^{d^2}=\operatorname{ran}S^{dD-d^2}\), by the endpoint actions of \(y\). If the first nonzero coefficient of \(v\) in the cyclic basis is at \(k\), then \(S^2\mathbb C[S]v=\operatorname{ran}S^{k+2}\) by extracting \(S^k\) and inverting the remaining polynomial in the truncated ring. Here \(k<d^2\) and \(k+2\le dD-d^2\). Consequently some \(A_0\) sends \(v\) to the last-slot component of \(w\). Dividing by \(\|A_0\|\) gives a positive real matrix coefficient. Maximizing over \(I_1(S)\) gives a continuous function of \(v,w\), by the common Lipschitz bound, with positive minimum on the compact qualifying set.

**Split.** For \(A_\pm\in I_1(t)\), write \(A_\pm=p_\pm(t)t^2\) with a coefficient list truncated at degree \(d-3\). Choose \(L\ge1\) bounding \(\sum_i(i+1)|[z^i]p_\pm|\), by the injective coefficient map in the finite-dimensional ideal. Use \(p_\pm=0\) for the zero ideal. Set \(W_\pm=(y^2\pm Sy)/2\in S^2\mathbb C[S]\). Since \(Z^2\pm xZ=2x^2E_\pm\), and the errors in the two numerator terms are at most \(3\tau\) and \(2\tau\), we have \(\|W_\pm-x^2E_\pm\|\le5\tau/2\). Telescoping powers gives \(\|p_\pm(S)\|\le L\) and \(\|p_\pm(S)-p_\pm(x)\|\le L\tau\). Hence \(G_0=\sum_\pm p_\pm(S)W_\pm\) is within \(7L\tau\) of the block diagonal operator with just the end entries \(A_-,A_+\). Dividing \(G_0\) by \(1+7L\tau\) gives \(G\in I_1(S)\) with error at most \(14L\tau\), which also gives the paper's \(24L\tau\) bound.

## Assembly and density

Choose a real local nilpotent within \(\delta/3\) of \(B\). In a real Jordan basis add arbitrarily small nonzero bridges between consecutive Jordan chains to get a real regular nilpotent seed within a further \(\delta/3\). Divide the seed and the remaining error budget by a scalar \(C\) larger than the seed norm so the scaled seed \(t_0\) is strictly contractive. Each stage groups sufficiently many succeeding reference factors to get an allowed dimension \(D\). A real orthogonal change on this group sends the distinguished unit vector to \((e_0+e_{D-1})/\sqrt2\). The amplification remains the given local inclusion, and the Hilbert embedding is the endpoint diagonal. The chosen levels are cofinal and have dense union.

Choose \(\tau_1\) so \(2\tau_1\) fits the contraction and scaled approximation budgets. Write \(t_n\) for the finite operators and \(q_n=\dim K_n\). At step \(n+1\), take \(\tau_{n+1}\le\tau_n/2\) small enough that, with \(\gamma_{n+1}=24L_n\tau_{n+1}\),
\[
 \gamma_{n+1}\le 2^{-n-3}\min(1,\mu_1,\ldots,\mu_n),\qquad
 2q_n\tau_{n+1}\le\min(2^{-n q_n},a_n/C^{q_n})\quad(n\ge1).
\]
The first inequality at \(n=0\) uses just the bound \(1\) in the minimum. The local amplifications \(\widehat t_n\) converge to a contraction \(U\) with \(\|U-\widehat t_n\|\le2\tau_{n+1}\). The power telescope and \(\widehat t_n^{q_n}=0\) give \(\|U^{q_n}\|\le2q_n\tau_{n+1}\). The spectral radius formula gives zero spectral radius on the complexification. Scaling \(T=CU\) supplies the distance and \(a_n\) bounds.

For complex unit vectors \(\xi,\zeta\), choose \(n\ge1\) so their projections \(a,b\) onto \(K_{n-1}\) differ from them by at most \(1/8\). Project onto \(K_N\), \(N\ge n\), to get \(v,w\). The composite endpoint maps \(V^s:K_N\to K_n\) over uniform signs \(s\) fix \(a,b\) and satisfy \(\mathbb E_s\|V^s z\|^2\le\|z\|^2\). At least half the sign strings make both \(V^s v,V^s w\) differ from \(a,b\) by less than \(1/4\), by the squared norm bound and the union bound. Their norms are at most \(5/4\) and the needed end components are at least \(7/8-\sqrt2/4>1/2\). Choose Reach witnesses \(A_s\) for those signs and zero for the others. The operator \(C_N=\mathbb E_s(V^s)^* A_s V^s\) has real matrix coefficient on \(v,w\) at least \(\mu_n/2\).

Grouping by the last sign writes \(C_N\) as an endpoint block diagonal operator. Recursively replace the two endpoint operators by elements of the preceding ideal unit ball and apply Split. The block diagonal norm is the maximum of the norms. This gives \(A_N\in I_1(t_N)\) within \(\sum_{m=n+1}^N\gamma_m\) of \(C_N\). Write \(A_N=p(t_N)t_N^2\), \(q(z)=p(z)z^2\). The coefficient bound gives \(\|q(U)-\widehat A_N\|\le4L_N\tau_{N+1}\le\gamma_{N+1}\). Since \(\sum_{m>n}\gamma_m\le\mu_n/4\), the real coefficient of \(q(U)\) on \(\xi,\zeta\) is at least \(\mu_n/4-\|\xi-v\|-\|\zeta-w\|>0\) for large \(N\). Choosing \(\xi\) in a putative invariant subspace and \(\zeta\) in its orthogonal complement gives a contradiction. Any nonzero proper closed invariant real subspace would complexify to a nonzero proper closed invariant complex subspace. This proves the theorem.

## Scope and prior work

Read constructed a quasinilpotent operator without nontrivial invariant subspaces on \(\ell^1\). OpenAI's September 2026 result constructs a norm-quasinilpotent operator with transitive commutant on complex Hilbert space. Here the invariant-subspace conclusion concerns the algebra of one operator. The additions are the real finite descent, the simultaneous real and complex conclusion and relative approximation by these examples, with power bounds. [Read, *Quasinilpotent operators and the invariant subspace problem*](https://doi.org/10.1112/S0024610797005486) · [OpenAI, *Backward intertwiners and a transitive commutant*](https://github.com/openai/math/tree/main/preprints/Backward-intertwiners-and-a-transitive-commutant-September-27-2026) · [Skoufranis, *Normal limits of nilpotent operators in C*-algebras*](https://arxiv.org/abs/1205.3537)
