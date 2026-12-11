# The hodge.computer sextic programme: audit, map, and two corollaries — full arguments

Status: informal, not independently audited.

Conventions. Coordinates \(Z=(X_0,X_1,X_2,Y_0,Y_1,Y_2)\) on \(\mathbb P^5\), \(\tau(X,Y)=(X,-Y)\). "Even/odd" = parity of total \(Y\)-degree. \(F\) is a smooth even sextic, \(X=V(F)\), \(H=H^4(X,\mathbb Q)^\tau\). \(\Omega=\iota_\varepsilon(dZ_0\wedge\dots\wedge dZ_5)\), \(\omega_A=A\,\Omega/F^{q+1}\), \(\deg A=6q\). A *certificate* for \((F,q,A)\) is a homogeneous rational field \(v\) of component degree \(6q-5\), denominators coprime to \(F\), with \(F^{q+1}\mid A-q\,dF(v)+F\operatorname{div}v\) in \(\mathbb C[Z]_{(F)}\).

Attribution. Everything in §§1–4 is a check of results of the hodge.computer *sextics* book and *statement* repository and of R. Diamond, arXiv:2603.29157; the theorems are theirs. §5 (single-certificate reduction) is an assembly of their theorems. §6 (rational-singularity no-go and the all-or-nothing principle) is ours, built on their §4.4 criterion. Background results of Griffiths, Deligne, Voisin, Mustaţă–Popa, Kollár–Larsen, Bolognesi–Laterveer and Floccari are cited as used by hodge.computer.

---

## 1. Map of the proved locus

### 1.1 Ambient counts (re-derived)

The \(Y\)-degree-\(j\) part of \(S_6\) has dimension \(\binom{8-j}{2}\binom{j+2}{2}\), so \(\dim S_6^+=28+90+90+28=236\) and \(\dim S_6^-=63+100+63=226\). Even sextics form \(\mathbb P^{235}\); the block group \(GL_3\times GL_3\) has generic projective orbit dimension 17, so the moduli dimension is 218.

For smooth \(F\) the partials form a regular sequence with three even generators \(F_{X_i}\) and three odd generators \(F_{Y_j}\). The Koszul complex gives the Hilbert series \(H(t)=(1+\dots+t^4)^6\) and the \(\tau\)-trace series \(\Theta(t)=\big((1-t^{10})/(1-t^2)\big)^3=(1+t^2+\dots+t^8)^3\), with \(\dim(R_F)^\pm_d=([t^d]H\pm[t^d]\Theta)/2\).

- \([t^6]H=\binom{11}{5}-6\binom65=426\) and \([t^6]\Theta=10\), so \(\dim R_6^-=208\) and \(\dim R_6^+=218\).
- \([t^{12}]H=6188-4752+315=1751\) and \([t^{12}]\Theta=19\), so \(\dim R_{12}^-=866\).

This gives the invariant primitive Hodge numbers \((208,866,208)\); with the ambient class, \(\operatorname{rank}H=1283\). The \(E_1\) table of their §5.2 also checks out: \(\dim R_9^\pm=623\), \(\dim R_{10}^+=762\) and \(\dim R_{16}^-=468\).

### 1.2 Families on which \(H\subset N^1H^4\) is proved (their §4.1 table)

| Family | Mechanism (their chapter) | proj. dim in \(\mathbb P^{235}\) | moduli dim | codim |
|---|---|---:|---:|---:|
| \(G(X,Q_0(Y),Q_1(Y),Q_2(Y))\) and \(X/Y\) mirror | pair correspondence, weighted Fano base, Fano threefold fibres (3C) | 127 | 110 | 108 |
| one extra \(X\)- and one extra \(Y\)-reflection | Fano reflection quotients + genus-4 norm-contact curves (3B) | 111 | 94 | 124 |
| cyclic-six family | deck/exchange descent (4.2) | 91 | 74 | 144 |
| additive \(4+2\) splitting | binary summand theorem (2A, 3B.10) | 60 | 43 | 175 |
| block-sign split \(f(X)+g(Y)\) | Fano elliptic companions + elliptic contraction (3A) | 55 | 38 | 180 |
| paired signs with two exchanges | split-quadric Hodge loci (3D.8) | 53 | 36 | 182 |
| polarized split \(f(X{+}Y)+f(X{-}Y)\), \(f=g_6(z_0,z_1)+z_2^3g_3+az_2^6\) | blow-up decomposition + algebraic Kuga–Satake, Bolognesi–Laterveer (3A.4–3A.6) | 24 | 7 | 211 |

We re-derived these coefficient counts: 158 (one-reflection), 104 (two-reflection), 74 (paired signs + evenness), 56 (split), 12 (order-three). For the two-reflection count, write \(a_1=2i,\ a_2=2j,\ b_1=2k,\ b_2=2l\) with \(i+j+k+l=3\). The count is \(\sum_{i+k\le 3}(2i+1)(2k+1)(4-i-k)=4+18+38+44=104\).

Sector results (only part of \(H\)) include the following.

- Cyclic-seven Klein family: 50 coefficients, \(H^{\tau,\sigma}\) with Hodge numbers \((19,128,19)\).
- Paired-sign and order-three sectors (3D).
- The rank-1073 part of \(H\) for **every** smooth polarized split. The leftover is \(\Lambda^2\) of the primitive \(H^2\) of the K3 double plane \(w^2=f\), with rank 210 and Hodge numbers \((19,172,19)\).

We checked the decomposition \(441+441+190+210=1282\) and its Hodge numbers. The \((3,1)\) parts give \(90+54+45+19=208\) and the \((2,2)\) parts give \(261+333+100+172=866\).

### 1.3 Where Diamond's proved case sits

Diamond (2603.29157) works with \(f(X)-f(Y)\) and \(\iota(X,Y)=i(Y,-X)\). Then \(\iota^2=\mathrm{id}\), with eigenvectors \(U=X+iY\) (eigenvalue \(+1\)) and \(V=X-iY\) (eigenvalue \(-1\)). In \((U,V)\) the involution is \(\tau\), and
\[
f(X)-f(Y)=2^{-6}\big(f(U+V)+f(U-V)\big).
\]
So Diamond's family is the polarized split family. His proved case (Waring rank 3) is the \(GL_3\)-orbit of Fermat, of moduli dimension 0. Fermat has the form \(g_6(z_0,z_1)+az_2^6\), so it lies in the order-three family. Diamond's theorem is therefore contained in the hodge.computer polarized/order-three result, which in turn rests on Bolognesi–Laterveer's algebraicity of Kuga–Satake.

### 1.4 The frontier, stated precisely

- **Open:** \(H\subset N^1\) for the general smooth even sextic. The largest proved family has codimension 108. The union of proved families is a finite union of proper closed subsets, and no deformation statement transports support off them.
- **Their generic criterion (§4.4).** Over any dominant base change, the invariant primitive VHS has no proper nonzero polarizable sub-VHS. Hence one dominating family of divisors carrying one nonzero invariant primitive class supports all of \(H\) generically. Any such family has \(\sum_i h^{2,0}(\widetilde E_i)\ge 208\). The one-reflection variant (161-dimensional locus) needs a residual class, and then \(\sum h^{2,0}\ge126\). The sector alternative extends this to the sectors in their table.
- **Their extension obstructions (§4.6), which are method-specific.**
  - Paired-sign surface fibres: \(p_g\) goes \(20\to2\to0\) under successive quotients, and those symmetric constructions span only 86 of 236 affine dimensions.
  - Natural \(S_3\) cubic cover over \(\mathbb P^2\times\mathbb P^2\): the standard representation has invariants only on non-uniruled quotients (Kollár–Larsen).
  - Voisin-style Fano-extension density map: dimension deficit, e.g. 647 directions against \(h^{2,4}(Y)^\sigma=6503\); weighted Fano fourfold extensions: 40 against 70 and 70 against 196.
  - Complete-intersection surface sections of \(X\): motions minus invariant 2-forms \(<0\) for all degrees \(\le4\).

We spot-checked the 74 count, the \((3,3)\) surface data \(e=36\), \(b_2=34\), \(K^2=0\), \(\chi=3\), and the 883 count. None of these is an obstruction to the conjecture. Each limits one method, and the book says so.

---

## 2. Audit of the certificate equivalence (Diamond, as used)

**Claim.** For a fixed smooth even \(F\) the following are equivalent:
(i) \(H\subset\ker(H^4(X,\mathbb Q)\to H^4(X\setminus Z,\mathbb Q))\) for some divisor \(Z\subset X\);
(ii) for every odd \(A\) of degree 12 (equivalently, for each \(A\) in a basis, e.g. odd monomials) a \(q=2\) certificate exists.

**Verdict: correct.** The ingredients are as follows.

1. **Targets span.** By Griffiths (their residue theorem), residues of \(\omega_A\), \(\deg A=6(q+1)-6\), are exactly \(F^{4-q}H^4_{\rm prim}\). \(\tau^*\Omega=-\Omega\), so odd \(A\) give the invariant part. At \(q=2\) this is \(F^2H^\tau_{\rm prim}=H^{3,1}_\tau\oplus H^{2,2}_\tau\). The \(q=1\) classes are included via \(A\Omega/F^2=(AF)\Omega/F^3\), and \(AF\) is odd of degree 12. There is no invariant \((4,0)\).
2. **Rational versus complex.** \(K=\ker(H^4(X,\mathbb Q)\to H^4(X\setminus Z,\mathbb Q))\) is a \(\mathbb Q\)-subspace, so \(K_{\mathbb C}\) is conjugation-stable. If \(K_{\mathbb C}\supset F^2H_{{\rm prim},\mathbb C}\), then it also contains \(\overline{F^2}\supset H^{1,3}\), hence all of \(H_{\rm prim}\). The ambient class \(h^2\) vanishes off a hyperplane section.
3. **Dependence on \(A\).** Each target may use its own denominator. Certificates are linear in \((A,v)\), so a product of denominators serves a finite basis, giving one divisor.
4. **Denominator condition.** A smooth hypersurface in \(\mathbb P^5\) is irreducible, so "\(F\nmid D\)" is the same as \(\gcd(F,D)=1\). Effective divisors on \(X\) are hypersurface sections: \(\operatorname{Pic}X=\mathbb Z h\) by Lefschetz, and \(H^1(\mathcal O_{\mathbb P^5}(e-6))=0\).
5. **Smoothness** is used essentially, through Griffiths's theorem and the pole-order lemma (exactness of \(df\wedge\) on \(X\)). The criterion as stated is only for smooth \(F\), as it should be.
6. **Sufficiency** is the identity \(\omega_A-d\beta=K_A(v)\,\Omega/F^{q+1}\) with \(\beta=-\iota_v\Omega/F^q\). We verified the two Cartan identities and that the \(\iota_v\mathrm{vol}\) terms cancel.
7. **Necessity** (their prescribed-support theorem, recovering Diamond's Theorems 2.7 and 2.13) works on the affine \(U=\mathbb P^5\setminus V(D)\):
   - the pole-order lemma gives \(\omega_A=d\psi+\omega_1\) with \(\omega_1\) logarithmic;
   - Grothendieck's algebraic de Rham theorem on the affine \(X\cap U\) makes the Poincaré residue \(\rho\) exact;
   - exactness of the residue sequence on \(U\) lifts the primitive;
   - the Euler sequence turns forms into fields.

   Every step checks.

Diamond's own formulation (his Question 3.1) is per-\(F\), with \(q=2\) and "\(\iota\)-anti-invariant \(A\in R_{12}\)". His sign convention differs by the scalar in \(\iota\) and matches "odd" in \(\tau\)-coordinates. The hodge.computer overview phrase "for every smooth even sextic \(F\) …" is the conjunction over \(F\) of this per-\(F\) equivalence. That is accurate.

**Pole bound along the support (their 1⇒3).** If the residue vanishes off \(V(D)\), a certificate with denominator \(D_{\rm red}^q\) exists. We checked the pole-bound lemma.

- On a log resolution \(\pi:\widetilde X\to X\) of \(T=X\cap V(D)\), \(E_1\)-degeneration of the logarithmic Hodge spectral sequence kills \(\tilde c\).
- The map \(\pi_\sharp(\eta)=\pi_*(\pi^*g^a\eta)\otimes g^{-a}\) is well defined because \(a=j-p+1\ge1\) and \(\pi^*g\) vanishes on every component of \(E\), so \(\pi^*g^a\eta\) is smooth.
- \(\pi_\sharp\) commutes with \(\bar\partial\) and intertwines \(\partial\) with \(\nabla\), since the \(\partial g\) terms cancel by the projection formula. It satisfies \(\pi_\sharp\pi^*=\) inclusion.
- The rest is Bott vanishing on \(K^j=\Omega^j(a_j(X+R))/\Omega^j(a_jR)\), with \(a_j\ge1\) and \(e>0\).

This is the Mustaţă–Popa bound \(\mathcal F_k\mathcal O_X(*T)\subset\mathcal O_X((k+1)T)\) in elementary form. Correct. The worked example is also correct: Fermat-split \(F\), \(D=\sum X_i^6\), \(A=X_0^3X_1^3X_2^3Y_0Y_1Y_2\). There \(D\) fails and \(D^2\) works, which shows that at \(q=2\) the power \(D^2\) is genuinely needed.

---

## 3. Audit of the strictification theorem (their §5.3)

**Normal form.** Let \(f\in E[x]\) have degree \(m\), and let \(P\) have degree \(<(q+1)m\). Then a rational current \(u\), regular along \(f\), with \(L_{f,q}(u)-P\in f^{q+1}\mathcal R_f\), exists iff a polynomial current \(r\) with \(\deg_xr_j<qm\) and \(L_{f,q}(r)=P\) exists. Here \(L_{f,q}(u)=q\sum u_j\delta_jf-f\operatorname{div}u\).

*Check.*

- \(L_{f,q}(f^qw)=qf^q\sum w_j\delta_jf-f\big(f^q\operatorname{div}w+qf^{q-1}\sum w_j\delta_jf\big)=-f^{q+1}\operatorname{div}w\).
- \(r\) is the unique remainder of \(u\) modulo \(f^q\), so \(L(r)-P\in f^{q+1}\mathcal R_f\).
- \(E[x]\) is a PID and the inverted elements are coprime to \(f\), so \(f^{q+1}\mid L(r)-P\) in \(E[x]\).
- \(\deg_x(L(r)-P)<(q+1)m\), so \(L(r)-P=0\).

**Homogeneous strictification.** Choose a point \(a\notin V(F)\), so that \(F\) has constant \(x^d\) coefficient. Gauss's lemma keeps \(F,D\) coprime in \(E[x]\), with \(E=\operatorname{Frac}k[z]\). The resultant identity \(DH+FJ=\Delta=\operatorname{Res}_x(F,D)\) gives \(DH_q=\Delta^q-(FJ)^q\). Hence \(r=\operatorname{rem}_{F^q}(NH_q)/\Delta^q\), and the division stays in \(k[z][x]\) because the leading coefficient is a unit. Uniqueness of remainders gives homogeneity. From \(q\,dF(M)-A\Delta^q=F\Delta^q\operatorname{div}r\) (note \(dF(r)\) involves no derivative of \(r\)) and coprimality of \(\Delta\) and \(F\), we get \(\operatorname{div}r=H'/\Delta^q\). The Euler shift then gives \(q\,dF(v)=A\) and \(\operatorname{div}v=0\) with denominator \(\Delta^q\).

**Verdict: correct.** The new support is \(V(\Delta)\cap X=\pi^{-1}\pi(V(D)\cap X)\) for the finite projection \(\pi:X\to\mathbb P^4\) from \(a\). This is a *cone* containing the original support, of degree \(\le 6qe\) on the denominator side. Enlarging a support never destroys vanishing. So strictification is lossless for the existence question but not for support economy, and the book says so.

---

## 4. Audit of the generic criterion (their §4.4) and specialization (their §1)

**Theorem (their §4.4).** Over a dominant finite-type base change of the smooth even-sextic family, a polarizable sub-VHS of the invariant primitive VHS with nonzero \((3,1)\) part is everything.

**Linear algebra at Fermat.** \(R=\mathbb C[Z]/(Z_i^5)\), \(V=R_6^-\) (208), \(G=R_6^+\) (218), \(W=R_{12}^-\) (866).

- Distinct monomials of a fixed degree with exponents \(\le4\) have distinct \(\mu_6^6\)-characters, since exponent differences lie in \([-4,4]\). So the Hodge metric is diagonal and \(M_g^\dagger M_g\) is diagonal, with \((u,u)\)-entry nonzero iff \(u+a\le(4,\dots,4)\).
- Distinct zero patterns give monomial projectors by interpolation. A common product with the anchor \((1,\dots,1)\) gives all matrix units, so the algebra is \(\operatorname{End}(V)\).
- The sub-VHS \(U\) and \(U^\perp\) are both Higgs-stable, so \(M_h^\dagger M_g\) preserves \(U^{3,1}\).

We did not re-execute the finite combinatorial checks (signature distinctness, anchor connectivity, \(G\cdot V=W\)). They are integer set computations printed in full in the book.

**Geometric step.** The non-vanishing of a determinant of matrix-unit words is an open condition near Fermat. A dominant map is submersive over a Zariski-dense open set, which meets that neighbourhood. Hodge numbers of \(U\) are locally constant. This is fine.

**Their sector alternative (strict-growth lemma)** is a cleaner, metric-free version. We checked:
- the lemma: pivot sets give \(N(P(W))\subset P(W')\) because multiplication by a monomial is strictly increasing in lex order on the reduced basis;
- the matching plus strong-connectivity certificate: a set \(S\) with \(N(S)=\mu(S)\) has no outgoing arrow;
- the closed-condition argument moving from \(F_0\) to a Zariski-open set \(\mathcal O\).

All correct.

**Consequences (correct).**
1. A generic certificate (over \(\overline{k(\mathbb P^{235})}\)) for one target with nonzero class gives support of all of \(H\) generically.
2. Strictness of morphisms of Hodge structures gives \(\sum_i h^{2,0}(\widetilde E_i)\ge208\) for the resolved components of any generically supporting divisor family.
3. A nonzero sub-VHS must have nonzero \((3,1)\) part. Otherwise \(U^\perp\supset V\) forces \(U^\perp\) to be everything. So *every* nonzero sub-VHS is everything. We use this in §6.

**Specialization (their §1, "Specialization theorem" and corollary).** A certificate over \(k(B)\) gives a certificate at every \(b\in B(k)\) with \(V(F_b)\) smooth. The proof has two parts.
- Pole reduction with \(G=\partial_nF\) gives \(\omega_A=d\psi+a_0\Omega/F\) uniformly in the family. The pole-order lemma on the generic member makes the Poincaré residue \(\rho\) exact.
- A DVR/Hensel argument shows that exactness of \(r\,dx_1\wedge\cdots\wedge dx_m\) over \(\operatorname{Frac}\) specializes to the residue field, taking the \(\pi^0\)-coefficient of the primitive.

We checked the logic. It is correct. **So "general smooth even sextic" and "every smooth even sextic" are equivalent forms of the conjecture.** Their corollary also gives the converse: a certificate at a complex point lying on no proper closed subvariety defined over \(k\) yields a certificate over \(k(B)\).

---

## 5. Single-certificate reduction (assembly of their results)

**Proposition 5.1.** Let \(A_0=X_0X_1X_2Y_0Y_1Y_2\) (odd, degree 6, every exponent \(\le4\)). The following are equivalent.

(a) \(H^4(X,\mathbb Q)^\tau\subset N^1H^4(X,\mathbb Q)\) for every smooth even sextic \(X\).

(b) The universal even sextic over \(K=\mathbb Q(c_1,\dots,c_{235})\) (affine chart of \(\mathbb P^{235}\)) admits a \(q=1\) certificate for \(A_0\) over \(\overline K\).

(c) For one complex even sextic \(F^\ast\) whose chart coefficients are algebraically independent over \(\mathbb Q\), the triple \((F^\ast,1,A_0)\) has a certificate over \(\mathbb C\).

The same holds with \(A_0\) replaced by any odd sextic that is nonzero in the Fermat Jacobian ring.

*Proof.*
- (a)⇒(c): Diamond's equivalence at \(F^\ast\), case \(q=1\); a support of \(H\) supports \(\operatorname{Res}\omega_{A_0}\), and the prescribed-support theorem gives the certificate.
- (c)⇒(b): coefficient descent (their §1). The fixed-denominator system is linear over the field generated by the data, and evaluation at \(F^\ast\) embeds \(K\) into \(\mathbb C\). By their specialization corollary's last statement, a certificate at such a point gives one over \(\overline K\).
- (b)⇒(a): \([A_0]\ne0\) in the Fermat Jacobian ring, since its exponents are \(\le4\). Non-vanishing in \(R_F\) is an open condition, so \(\operatorname{Res}\omega_{A_0}\) is a nonzero invariant \((3,1)\) class at the geometric generic point.
  - The certificate's finitely many coefficients spread over a dominant finite-type base. By the §4.4 theorem, all of \(H\) is supported generically. By their Chapter 1 conversion, every odd target of degree 12 has a certificate over \(\overline K\), and normalized trace descent gives certificates over \(K\).
  - By the specialization corollary, every smooth member has certificates for all targets. By Diamond's equivalence, (a) holds. ∎

*Remark.* The book contains each step but does not state the chain (a)⇔(c) as one proposition. It means the whole conjecture for this family is equivalent to **one exact identity at one transcendental point, for one fixed target, at pole order one**. The open problem therefore has the shape \(\Sigma^0_1\) over \(\overline{\mathbb Q}(c)\): search over denominators \(D\) of growing degree, with exact linear algebra for each \(D\). The degree of \(D\) is unbounded a priori.

---

## 6. New corollaries: all-or-nothing, and rational singularities cannot support

Throughout, *Q-generic* means that the chart coefficients of \(F\) are algebraically independent over \(\mathbb Q\). Such \(F\) are very general: they avoid every proper subvariety defined over \(\overline{\mathbb Q}\).

**Lemma 6.1 (spreading).** Let \(F\) be Q-generic and let \(Z\subset X_F\) be a divisor. There is an irreducible variety \(C\) over \(\overline{\mathbb Q}\), a dominant morphism \(C\to\mathbb P^{235}_{\rm sm}\), and a flat family of divisors \(\mathcal Z\to C\) in the universal sextic, such that \(Z=\mathcal Z_{c}\) for a point \(c\) not lying on any proper closed subset of \(C\) defined over \(\overline{\mathbb Q}\).

*Proof.* \([Z]\) is a point of the relative Hilbert scheme of divisors, which has countably many components of finite type over \(\overline{\mathbb Q}\). Let \(C\) be the \(\overline{\mathbb Q}\)-Zariski closure of \([Z]\), which is irreducible. Its image in \(\mathbb P^{235}\) is constructible, defined over \(\overline{\mathbb Q}\), and contains the Q-generic \(F\), so it is dense. By construction \([Z]\) lies on no proper \(\overline{\mathbb Q}\)-closed subset of \(C\). ∎

**Theorem 6.2 (all-or-nothing).** Let \(F\) be Q-generic and \(Z\subset X\) a divisor. If \(Z\) supports one nonzero class of \(H_{\rm prim}\), then \(Z\) supports all of \(H\).

*Proof.*
1. Take \(C,\mathcal Z\) as in Lemma 6.1. Stratify \(C\) over \(\overline{\mathbb Q}\) so that, on the open stratum \(C^\circ\), the resolved components of \(\mathcal Z\) form smooth projective families. Then \(c\in C^\circ\).
2. On \(C^\circ\) the Gysin maps \(\bigoplus_iH^2(\widetilde{\mathcal E}_{i,t})\to H^4(X_t)\) are morphisms of VHS. Their image meets the invariant primitive local system in a polarizable \(\mathbb Q\)-sub-VHS \(U\). Its rank is constant because the map is locally constant on a smooth family.
3. By Deligne, \(\ker(H^4(X)\to H^4(X\setminus Z))\) equals the Gysin image from a resolution of \(Z\). This uses the weight filtration on \(H_4^{BM}(Z)\) and purity of \(H^4(X)\).
4. By hypothesis \(U_c\ne0\). By §4 consequence 3, \(U\) is the whole invariant primitive VHS over the dominant \(C^\circ\). In particular \(U_c=H_{\rm prim}\). The class \(h^2\) is supported on any \(Z\), since every component is an ample hypersurface section. ∎

**Lemma 6.3.** Let \(E\subset X\) be an irreducible divisor on a smooth sextic fourfold, and \(\widetilde E\to E\) a resolution. If \(E\) is normal with rational singularities, then \(h^{2,0}(\widetilde E)=0\). More generally:
- If \(E\) is normal, then \(h^{2,0}(\widetilde E)\le h^1(E,R^1\pi_*\mathcal O_{\widetilde E})+h^0(E,R^2\pi_*\mathcal O_{\widetilde E})\).
- If \(E\) is not normal, with normalization \(\nu:E^\nu\to E\) and \(\mathcal Q=\nu_*\mathcal O_{E^\nu}/\mathcal O_E\), then \(h^{2,0}(\widetilde E)\le h^2(\mathcal Q)+h^1(R^1\pi^\nu_*\mathcal O)+h^0(R^2\pi^\nu_*\mathcal O)\), where \(\pi^\nu\) resolves \(E^\nu\).

*Proof.*
1. \(E\in|\mathcal O_X(e)|\) with \(e>0\), since \(\operatorname{Pic}X=\mathbb Zh\). From \(0\to\mathcal O_X(-e)\to\mathcal O_X\to\mathcal O_E\to0\) we get \(H^2(\mathcal O_X)\to H^2(\mathcal O_E)\to H^3(\mathcal O_X(-e))\).
   - \(H^2(\mathcal O_X)=0\), because Lefschetz gives \(H^2(X)=H^2(\mathbb P^5)\).
   - \(H^3(\mathcal O_X(-e))=0\) by Kodaira vanishing, since \(3<\dim X\).
   - Hence \(H^2(\mathcal O_E)=0\).
2. Hodge symmetry on \(\widetilde E\) gives \(h^{2,0}=h^{0,2}=h^2(\mathcal O_{\widetilde E})\).
3. For normal \(E\), \(\pi_*\mathcal O_{\widetilde E}=\mathcal O_E\). The Leray spectral sequence has \(E_2^{2,0}=H^2(\mathcal O_E)=0\), so \(h^2(\mathcal O_{\widetilde E})\le h^1(R^1\pi_*\mathcal O)+h^0(R^2\pi_*\mathcal O)\).
4. Rational singularities mean \(R^{>0}\pi_*\mathcal O=0\), which gives the first statement.
5. In the non-normal case, the exact sequence \(0=H^2(\mathcal O_E)\to H^2(\mathcal O_{E^\nu})\to H^2(\mathcal Q)\) bounds \(h^2(\mathcal O_{E^\nu})\). Then apply step 3 to \(E^\nu\). ∎

**Theorem 6.4 (rational singularities cannot support).** Let \(F\) be Q-generic and \(Z=\bigcup_iE_i\subset X\) a reduced divisor. If \(Z\) supports a nonzero class of \(H_{\rm prim}\), then
\[
\sum_i\Big[h^2(\mathcal Q_i)+h^1(R^1\pi_{i*}\mathcal O)+h^0(R^2\pi_{i*}\mathcal O)\Big]\ \ge\ 208,
\]
where the terms are as in Lemma 6.3, computed after normalization. In particular:
- a divisor all of whose components are normal with rational singularities (smooth, nodal, canonical, klt, …) supports no nonzero invariant primitive class;
- for a nonzero odd target \(A\), no certificate exists at any \(q\) with denominator a power of \(D\) when every component of \(X\cap V(D)\) is normal with rational singularities.

*Proof.* By Theorem 6.2, \(Z\) supports all of \(H\). Strictness of the morphism of Hodge structures \(\bigoplus_iH^2(\widetilde E_i)(-1)\to H^4(X)\to H_{\rm prim}\) (projection) gives surjectivity on the \((2,0)\to(3,1)\) pieces. Hence \(\sum_ih^{2,0}(\widetilde E_i)\ge208\). Apply Lemma 6.3. For the certificate form, a certificate with denominator \(D^m\) makes the residue vanish off \(V(D)\). ∎

**Sanity checks.**
- *Smooth section.* For a smooth hypersurface section \(E\), Lefschetz gives \(H^2(E)=\mathbb Q\). The Gysin image is \(\mathbb Q h^2\), which is non-primitive, consistent with Theorem 6.4.
- *Fermat split, \(D=\sum X_i^6\) (special, not generic).* Here \(X\cap V(D)\) is the join of the two Fermat plane sextics \(C_X\) and \(C_Y\). Along each curve it is locally a cone over the other plane sextic, of genus 10. These are non-rational singularities along curves, so \(h^1(R^1\pi_*\mathcal O)\neq0\). The join is resolved by a \(\mathbb P^1\)-bundle over \(C_X\times C_Y\), with \(h^{2,0}=100\). Fermat is special, so the 208 bound does not apply there. The example shows the mechanism by which supports acquire 2-forms: irrational singularities along curves, or non-normal surfaces.
- *One-reflection residual sector.* The same argument with their one-reflection corollary gives budget \(\ge126\) for a Q-generic member of the one-reflection locus carrying a nonzero residual class.

**What this does not say.** It gives no upper bound on degrees and does not decide the conjecture. It is a filter on denominators for exact search at generic points. Any successful \(D\) must cut \(X\) in a divisor whose singularities are irrational (or non-normal) in total "size" at least 208, measured by the cohomology of \(R^{1,2}\pi_*\mathcal O\) and of the conductor quotient.

---

## 7. Audit of the Lean statement and its paper equivalence (statement repository)

We read `Statement.lean`, the relevant definitions in `ProjectiveVariety.lean` and `HolomorphicDeRham.lean` (the `HolForm` structure, `coneTangentSpace`), and `EQUIVALENCE.md`. We did not build the Lean code.

**Definitions as they are in the source.**

- `SmoothProjectiveVariety N d`: a Zariski-closed set (zero locus of homogeneous polynomials) such that at every cone point there are \(N-d\) homogeneous polynomials vanishing on all of \(X\), cutting out the cone set-theoretically on an analytic neighbourhood, with independent differentials.
- `zariskiDim Z = topologicalKrullDim` of \(Z\) with the induced Zariski topology. The codimension condition is `zariskiDim Z + c ≤ d` in `WithBot ℕ∞`.
- Betti groups are Hom-groups \(\operatorname{Hom}_{D(\mathrm{Sh}(X^{an},\mathrm{Ab}))}(\mathbb Z_U,A_X[k])\).
- `hodgeFiltration k p` is \(\iota_*^{-1}(\operatorname{im}\mathbb H^k(\sigma_{\ge p}\Omega^\bullet_{hol})\to\mathbb H^k(\Omega^\bullet_{hol}))\). Holomorphic forms are basic forms on the punctured cone: horizontal, \(\mathbb C^\times\)-invariant with vectors scaled (we checked the `invariant` field scales the arguments), and locally restrictions of ambient holomorphic forms.
- `hodgeComponent k p q` \(=F^p\cap\overline{F^q}\).
- `HasHodgeConiveau k c H`: \(H_{\mathbb C}=\sum_{p\ge c,\ k-p\ge c}(H_{\mathbb C}\cap H^{p,k-p})\).
- `HasGeometricConiveau`: there is a Zariski-closed \(Z\subseteq X\) with `zariskiDim Z + c ≤ d` and \(H\subseteq\ker(\text{restriction to }X\setminus Z)\).
- GHC: `HasHodgeConiveau → HasGeometricConiveau` for all \(N,d,X,k,c,H\).
- Ordinary HC: \(\alpha\) with complexification in `hodgeComponent (2p) p p` is killed by restriction to the complement of some \(Z\) of codim \(\ge p\).

**Point-by-point.**

1. **Hodge coniveau and the "amended" condition.** For a rational sub-HS, \(H_{\mathbb C}\cap H^{p,q}=0\) for \(p<c\) implies the same for \(q<c\) by conjugation. So the Lean condition is exactly "rational sub-HS with \(H_{\mathbb C}\subset F^c\)". Grothendieck's amended GHC says \(N^c\) is the *largest* such sub-HS. The Lean form "every such \(H\subset N^c\)" is equivalent because \(N^c\) is itself a sub-HS contained in \(F^c\), by Deligne. That needs Gysin images from resolutions of codimension-\(c'\ge c\) components, twisted by \((-c')\). **Minor gap:** EQUIVALENCE.md Claim 6.2 does not state this reverse inclusion, which is needed for "largest". It is a standard unconditional theorem, so the truth value is unaffected.
2. **Rational versus complex.** `complexify H` is the \(\mathbb C\)-span of the image. It equals \(H\otimes\mathbb C\) because \(H^k(X,\mathbb Q)\otimes\mathbb C\cong H^k(X,\mathbb C)\) (universal coefficients, finite CW). Correct.
3. **Hodge filtration.** The preimage definition gives \(F^p\) because \(\iota_*\) is an isomorphism (holomorphic Poincaré lemma). On compact Kähler manifolds the image of the truncated hypercohomology is \(F^p\), by harmonic projection and bidegree preservation of \(\Delta\). Correct. The Lean code itself cannot prove \(F^p=0\) for \(p>d\) without a quasi-isomorphism hypothesis, as the sanity file acknowledges. That is irrelevant to truth value.
4. **\(k=2p\), \(c=p\).** `hodgeComponent (2p) p p` \(=F^p\cap\overline{F^p}=H^{p,p}\), and \(\mathbb Q\alpha\) has Hodge coniveau \(p\) iff \(\alpha\in H^{p,p}\). The Lean derivation of Ordinary HC from GHC is the trivial specialization. The paper proof that the excision form equals the cycle-class form is correct:
   - remove \(Z'=Z''\cup\operatorname{Sing}W_i\cup(W_i\cap W_j)\), of real codimension \(\ge2p+2\), so \(H^{2p}(X)\hookrightarrow H^{2p}(X\setminus Z')\);
   - apply Thom/Gysin for the smooth closed \(W_i\setminus Z'\), using \(H^0(W_i\setminus Z')=\mathbb Q\) since irreducible minus closed is connected.
5. **Empty \(Z\) and codimension conventions.**
   - \(Z=\emptyset\): Krull dimension is \(\bot\), and \(\bot+c\le d\) always, but the restriction is then the identity, so the condition reads \(H=0\). Correct.
   - \(c=0\): \(Z=X\) is allowed and \(N^0=H^k\). Correct.
   - \(2c>k\): the empty sum forces \(H=0\). Correct.
   - Mixed-dimension \(Z\): Krull dimension is the maximum over components. Correct.
   - Krull dimension of \(\mathbb C\)-points with the induced Zariski topology equals the algebraic dimension (Jacobson property). Correct.
6. **Varieties covered.** Lean varieties are pure-dimensional, possibly disconnected. GHC for connected varieties implies it for disjoint unions, because \(H\subset p_1H\oplus p_2H\) and each projection is a sub-HS of coniveau \(\ge c\). Every smooth projective variety embeds. Equivalent.
7. **Minor gap in Claim 1.1 (⇒).** The polynomials \(F_j=z_i^{e_j}g_j(z/z_i)\) need not vanish on a connected component of \(X\) contained in \(\{z_i=0\}\). The claimed "\(F_j\in I\)" fails when \(X\) is disconnected. The fix is to multiply each \(F_j\) by a form that vanishes on the other components and not at \(x\); the differential at \(z\) only scales. Truth value unaffected.
8. **Imprecise remark in Claim 6.2.** The Gysin description is stated as \(H^{k-2c}(\widetilde Z)(-c)\) for \(\widetilde Z\) mapping to subvarieties of codimension \(\ge c\). The twist must match \(\dim\widetilde Z=d-c\). Either take \(\widetilde Z\) of dimension \(d-c\) (not necessarily birational to its image), or use \((-c')\) for codimension-\(c'\) components. The remark is not used in the proof.

**Verdict.** `GeneralizedHodgeConjecture` has the truth value of Grothendieck's amended GHC (for all smooth projective complex varieties), and `OrdinaryHodgeConjecture` has the truth value of the Hodge conjecture. The gaps are items 1, 7 and 8, all minor and repairable. None changes a truth value.

---

## 8. What we did not check

- The geometric details of chapters 3B (genus-4 norm-contact curves, two-prime \(p\)-curvature), 3D (Hodge loci of surface sections) and the cyclic-six/seven descents.
- The finite computations (Python enumerations, Lean certificates for about 85 instances).

We read the 3A split theorem, the 3A.4–3A.6 polarized/Kuga–Satake argument and the 3C quadratic-net theorem in full, and found no error. Spot checks:
- the pair identity \(A^tA=(n-2)I+J\) and its \(K\)-torsor lift;
- uniruled fourfolds having \(H^4=N^1H^4\);
- the elliptic contraction support count;
- the weak-Lefschetz/adjoint step in the Kuga–Satake criterion.
