# One-value integral pairings: coarser labels and other resources

Throughout, \(B:\mathbb Z^m\times\mathbb Z^n\to\mathbb Z\) is a fixed bilinear map with nonzero Smith entries \(d_1\mid d_2\mid\cdots\mid d_r\), where \(r\) is its rational rank; put \(d_k=0\) for \(k>r\). An instance is a finite bipartite graph whose vertices carry unknown integral vectors (left vertices in \(\mathbb Z^m\), right vertices in \(\mathbb Z^n\)); what an edge prescribes varies from section to section. Integers are written in binary unless stated otherwise. Integral changes of basis on both sides and deletion of radical coordinates preserve feasibility in both directions, so we may and do assume \(B(x,y)=\sum_{l\le r}d_lx_ly_l\) whenever convenient. "The scalar theorem" means Theorem 1 of `OneValueIntegralPairings/Scalar.md` (P for \(r\le1\), NP-complete for \(r=2\), computably enumerable complete for \(r\ge3\), exact labels).

---

## Result 1. Residue labels modulo one fixed modulus: the c.e. phase disappears, and the P/NP line is \(N\mid d_2\)

**Problem** \(\mathrm{PAIR}_N(B)\), for a fixed integer \(N\ge2\). Each edge \(ij\) carries a residue \(c_{ij}\in\mathbb Z/N\); require \(B(u_i,v_j)\equiv c_{ij}\pmod N\).

**Theorem 1.** \(\mathrm{PAIR}_N(B)\) is in deterministic polynomial time if \(N\mid d_2\) (this includes every form of rank at most one, where \(d_2=0\)), and NP-complete under polynomial-time many-one reductions otherwise. In particular for every rank \(r\ge2\) and every \(N\nmid d_2\) the problem is NP-complete; the computably enumerable phase of the scalar theorem disappears for every fixed modulus.

**Status.** PROVED (self-audited).

**What it extends.** The scalar theorem (exact labels) is the limiting case "modulus \(0\)". Theorem 2 of `Scalar.md` (alphabets \(\{0,d\}\), \(\{0,\pm d\}\)) uses residues mod \(q\) inside the integral problem; here residues are the whole observation. `RankTwoCompletionFallout/coloring/ChromaticCompletion.md` treats binary-label ordinary completion over finite rings (projective palettes); it does not classify by Smith entries.

### Proof

**Step 0: a finite CSP, and reduction to prime powers.** Reduction modulo \(N\) is surjective from \(\mathbb Z^m\) onto \((\mathbb Z/N)^m\) and commutes with \(B\). Hence an instance is feasible iff it has a solution with vertex values in \((\mathbb Z/N)^m,(\mathbb Z/N)^n\). Guessing these values is a polynomial certificate, so \(\mathrm{PAIR}_N(B)\in\mathrm{NP}\). By the Chinese remainder theorem applied coordinatewise, \((\mathbb Z/N)^m=\prod_{p^k\|N}(\mathbb Z/p^k)^m\), the pairing splits as the product of its reductions, and an instance is feasible iff it is feasible modulo every \(p^k\|N\). For hardness, if the problem modulo a single \(p^k\|N\) is NP-hard, lift each residue label \(c\bmod p^k\) to the residue mod \(N\) that is \(\equiv c\bmod p^k\) and \(\equiv0\bmod N/p^k\); the components at the other primes are then satisfied by zero vectors. Hence \(\mathrm{PAIR}_N(B)\) is in P iff every \(\mathrm{PAIR}_{p^k}(B)\) is (given the dichotomy below for each \(p^k\)), and NP-complete iff some is NP-complete.

**Step 1: normal form modulo \(p^k\).** Write \(d_l=p^{f_l}w_l\) with \(p\nmid w_l\) for \(l\le r\). Modulo \(p^k\), \(w_l\) is a unit, so replacing the left coordinate \(x_l\) by \(w_lx_l\) (an automorphism of \((\mathbb Z/p^k)^m\)) gives
\[
B\equiv\sum_{l:\,f_l<k}p^{f_l}x_ly_l\pmod{p^k},\qquad f_1\le f_2\le\cdots .
\]
If \(f_1\ge k\) the form is \(0\) and the instance is feasible iff all labels are \(0\). Otherwise every value of \(B\) is divisible by \(p^{f_1}\): reject any label not divisible by \(p^{f_1}\), and use \(p^{f_1}a\equiv p^{f_1}b\pmod{p^k}\iff a\equiv b\pmod{p^{k'}}\), \(k'=k-f_1\). The problem becomes
\[
B'(x,y)=\sum_l p^{e_l}x_ly_l\equiv c'\pmod{p^{k'}},\qquad e_l=f_l-f_1,\ e_1=0,
\]
where only coordinates with \(e_l<k'\) matter. Note that \(p^k\mid d_2\) iff \(f_2\ge k\) (or \(r\le1\)) iff \(B'\equiv x_1y_1\pmod{p^{k'}}\). Thus the global condition \(N\mid d_2\) holds iff, for every \(p^k\|N\), the normalised form is the single product \(x_1y_1\).

**Step 2: the P side.** If \(B'\equiv x_1y_1\), the instance is a rank-one system \(x_iy_j\equiv c_{ij}\pmod{p^{k'}}\) in integers \(x_i,y_j\). This is the special case of Theorem 2 below with all moduli equal to \(p^{k'}\) and the coprime base \(\{p\}\); Theorem 2 decides it in deterministic polynomial time. (A self-contained account for this special case is the algorithm in the proof of Theorem 2 read with \(b=p\).)

**Step 3: the NP-hard side.** Assume \(e_2<k'\) (equivalently \(p^k\nmid d_2\)). We reduce graph \(K\)-colourability for a fixed \(K\ge3\), which is NP-complete for every fixed \(K\ge3\) (Garey–Johnson–Stockmeyer, *Some simplified NP-complete graph problems*, 1976, for \(K=3\); for larger \(K\) adjoin a \((K-3)\)-clique joined to every vertex). In each construction there is one left vertex \(r_v\) per graph vertex and one fresh right vertex per graph edge; all graphs below are bipartite by construction. Write \(t_0=\#\{l:e_l=0\}\).

*Case A: \(t_0\ge2\).* Put \(K=(p^{t_0}-1)/(p-1)=|\mathbb P^{t_0-1}(\mathbb F_p)|\ge p+1\ge3\). For each graph vertex \(v\) add a private right vertex \(w_v\) with label \(1\) on \(r_vw_v\). For each graph edge \(uv\) (either orientation) add a right vertex \(z\) with labels \(1\) on \(r_uz\) and \(0\) on \(r_vz\).

Soundness. Reduce a solution modulo \(p\) and keep only the coordinates with \(e_l=0\): write \(\bar r_v\in\mathbb F_p^{t_0}\). The terms with \(e_l\ge1\) vanish mod \(p\), so the private edge gives \(\bar r_v\cdot\bar w_v=1\), hence \(\bar r_v\ne0\). For an edge, \(\bar z\cdot\bar r_u=1\) and \(\bar z\cdot\bar r_v=0\) exclude \(\bar r_u\in\mathbb F_p\bar r_v\). So \(v\mapsto[\bar r_v]\in\mathbb P^{t_0-1}(\mathbb F_p)\) is a proper \(K\)-colouring.

Completeness. Identify the \(K\) colours with the normalised representatives \(\rho\in\{0,\dots,p-1\}^{t_0}\) of projective points (first nonzero coordinate \(1\)), placed in the \(e_l=0\) coordinates, all other coordinates \(0\). If \(\rho\) has its leading \(1\) in coordinate \(l\), take \(w_v=e_l\); then \(B'(r_v,w_v)=1\) exactly. For an edge with distinct colours \(\rho_u,\rho_v\), the two vectors are independent mod \(p\), so some \(2\times2\) minor of the \(2\times t_0\) matrix \(\binom{\rho_u}{\rho_v}\) is a unit mod \(p\), hence mod \(p^{k'}\); solve the two linear equations \(B'(r_u,z)\equiv1\), \(B'(r_v,z)\equiv0\) with \(z\) supported on those two coordinates (coefficient \(p^{0}=1\) there) by the adjugate. This is a solution.

*Case B: \(t_0=1\), so \(1\le e:=e_2<k'\).* Let \(t=\#\{l:e_l=e\}\ge1\). Add one global right vertex \(g\) with label \(1\) on every edge \(r_vg\).

*Subcase B1: \(p^t\ge3\).* Put \(K=p^t\). For each graph edge \(uv\) add \(z\) with labels \(p^e\) on \(r_uz\) and \(0\) on \(r_vz\).

Soundness. Let \(\Delta=r_u-r_v\). Then \(B'(\Delta,g)\equiv0\) and \(B'(\Delta,z)\equiv p^e\pmod{p^{k'}}\). From the first, \(\Delta_1g_1\equiv-\sum_{l\ge2}p^{e_l}\Delta_lg_l\); since \(B'(r_u,g)\equiv1\) forces \(g_1\) to be a unit (all other terms are divisible by \(p\)), \(\Delta_1\) lies in the ideal \(\mathfrak a=(p^{e_l}\Delta_l:l\ge2)\) of \(\mathbb Z/p^{k'}\). Hence \(p^e\equiv B'(\Delta,z)\in\mathfrak a\). Now \(\mathfrak a=(p^{\mu})\) with \(\mu=\min_{l\ge2}(e_l+v_p(\Delta_l))\) (capped at \(k'\)), and \(p^e\in\mathfrak a\) iff \(\mu\le e\) iff some \(l\) with \(e_l=e\) has \(p\nmid\Delta_l\) (all \(e_l\ge e\) for \(l\ge2\), and \(e<k'\)). Therefore the colour \(\chi(v)=(r_{v,l}\bmod p)_{e_l=e}\in\mathbb F_p^t\) is proper.

Completeness. Given a proper colouring by \(\mathbb F_p^t\), let \(r_v\) have first coordinate \(1\), entries in \(\{0,\dots,p-1\}\) representing \(\chi(v)\) in the \(e_l=e\) coordinates, and \(0\) elsewhere; take \(g=e_1\). For an edge, pick \(l\) with \(e_l=e\) and \(\Delta_l\) a unit; set \(z_l\equiv\Delta_l^{-1}\pmod{p^{k'-e}}\), all other \(z_{l'}=0\) for \(l'\ge2\), and \(z_1\equiv-p^{e}r_{v,l}z_l\). Then \(B'(r_v,z)\equiv0\) and \(B'(r_u,z)\equiv p^e\Delta_lz_l\equiv p^e\).

*Subcase B2: \(p=2\), \(t=1\), \(k'-e\ge2\).* Let \(G=\bigoplus_{e_l=e}\mathbb Z/4\oplus\bigoplus_{e_l=e+1}\mathbb Z/2\) (one \(\mathbb Z/4\) and possibly some \(\mathbb Z/2\)); \(K=|G|\ge4\). Use the same construction with label \(2^{e+1}\) in place of \(p^e\). Exactly as in B1, \(2^{e+1}\in\mathfrak a=(2^\mu)\) iff \(\mu\le e+1\) iff (some \(e_l=e\) with \(v_2(\Delta_l)\le1\)) or (some \(e_l=e+1\) with \(\Delta_l\) odd) iff the image of \(\Delta\) in \(G\) is nonzero (here \(e+1<k'\) is used). The colour is the image of \(r_v\) in \(G\). Completeness: give \(r_v\) first coordinate \(1\), representatives in \(\{0,1,2,3\}\) or \(\{0,1\}\) of its colour in the coordinates with \(e_l=e\) or \(e_l=e+1\), and \(0\) elsewhere; \(g=e_1\). For an edge choose a coordinate \(l\) with \(e_l+v_2(\Delta_l)\le e+1\). Since \(e+1<k'\), the congruence \(2^{e_l}\Delta_lz_l\equiv2^{e+1}\pmod{2^{k'}}\) is solvable; set the other \(z_{l'}=0\) (\(l'\ge2\)) and \(z_1\equiv-2^{e_l}r_{v,l}z_l\).

*Subcase B3: \(p=2\), \(t=1\), \(k'=e+1\).* Now \(B'\equiv x_1y_1+2^{k'-1}x_2y_2\pmod{2^{k'}}\) with \(k'\ge2\) (every other \(e_l\ge k'\)). Put \(\varepsilon=1+2^{k'-1}\); it is a unit of order exactly \(2\) mod \(2^{k'}\) since \(2k'-2\ge k'\). Drop \(g\). For each graph edge \(uv\) add \(z\) with label \(1\) on \(r_uz\) and \(\varepsilon\) on \(r_vz\). We claim feasibility iff the graph is \(4\)-colourable.

Every \(r_v\) on an edge has odd first coordinate (its labels are odd and the second term is even); likewise every \(z\). Write \(\alpha_v=r_{v,1}\), \(b_v=r_{v,2}\bmod2\), \(\beta=z_1\), \(e_z=z_2\bmod2\). Since \(\alpha\beta\) is odd, \(2^{k'-1}r_{v,2}z_2\equiv2^{k'-1}b_ve_z\equiv\alpha\beta\,2^{k'-1}b_ve_z\), so
\[
B'(r_v,z)\equiv\alpha_v\beta\,\varepsilon^{b_ve_z}\pmod{2^{k'}} .
\]
The edge gives \(\alpha_u\beta\varepsilon^{b_ue}=1\) and \(\alpha_v\beta\varepsilon^{b_ve}=\varepsilon\), so \(\alpha_v/\alpha_u=\varepsilon^{1+(b_u+b_v)e}\in\{1,\varepsilon\}\). Fix a root in each connected component and write \(\alpha_v=\alpha_{\rm root}\varepsilon^{a_v}\), \(a_v\in\mathbb F_2\) (well defined because all ratios along edges lie in the subgroup \(\{1,\varepsilon\}\)). The edge condition is \(a_u+a_v=1+(b_u+b_v)e\) for some \(e\in\mathbb F_2\), which holds iff \((a_u,b_u)\ne(a_v,b_v)\): if \(b_u\ne b_v\) choose \(e\) freely; if \(b_u=b_v\) it says \(a_u\ne a_v\). So \(v\mapsto(a_v,b_v)\) is a proper 4-colouring. Conversely, from a 4-colouring by \(\mathbb F_2^2\) set \(r_v=(\varepsilon^{a_v},b_v,0,\dots)\) (integer representatives, \(b_v\in\{0,1\}\)), and for an edge choose \(e\in\{0,1\}\) with \(a_u+a_v\equiv1+(b_u+b_v)e\), \(z=(\varepsilon^{a_u}\varepsilon^{b_ue},e,0,\dots)\) (using \(\varepsilon^{-1}=\varepsilon\)); the displayed formula gives labels \(1\) and \(\varepsilon\). For \(k'=2\) this is the signed-unit gadget of `Scalar.md` (\(\varepsilon=-1\)).

Cases A, B1, B2, B3 exhaust \(e_2<k'\). Each construction is linear-size, uses a fixed finite alphabet of residues, and depends only on \(B,N\). Multiplying the labels by \(p^{f_1}\) and lifting by Step 0 gives instances of \(\mathrm{PAIR}_N(B)\). \(\square\)

**Corollary (phase diagram row).** For fixed \(N\): rank \(\le1\) P; rank \(\ge2\) P exactly when \(N\mid d_2\), else NP-complete; no rank is undecidable. For example \(B=\mathrm{diag}(1,2,6)\) (c.e.-complete with exact labels) is in P modulo \(2\) and NP-complete modulo \(3\) and \(4\).

**Why new.** Searched the package and `RankTwoCompletionFallout`, `RankTwoAndRingUniversality`, `ManinAIFrontiers/completion` for modular labels; the finite-ring statements there concern ordinary binary completion and a calibration count, not a Smith-entry criterion. The criterion \(N\mid d_2\) does not follow from Bulatov–Zhuk without the explicit analysis.

**Weakest step.** Subcase B2 soundness relies on the ideal computation \(\mathfrak a=(2^\mu)\) in \(\mathbb Z/2^{k'}\) together with \(\Delta_1\in\mathfrak a\); both were rechecked by hand on \(\mathrm{diag}(1,2)\bmod 8\) (\(e=1,k'=3\): colours \(\mathbb Z/4\), label \(4\), condition \(r_{u,2}\not\equiv r_{v,2}\bmod4\)).

---

## Result 2. Per-edge moduli: rank one is in P without factoring, rank two is NP-complete

**Problem** \(\mathrm{PAIR}_{\bmod}(B)\). Each edge carries a pair \((c_{ij},n_{ij})\) of binary integers with \(n_{ij}\ge1\); require \(B(u_i,v_j)\equiv c_{ij}\pmod{n_{ij}}\).

**Theorem 2.** For \(r\le1\), \(\mathrm{PAIR}_{\bmod}(B)\) is in deterministic polynomial time. For \(r\ge2\) it is NP-complete. For every \(r\) it is in NP, with witnesses of total bit length at most \((m+n)\cdot\#V\cdot\sum_e\log_2n_e\).

**Status.** PROVED (self-audited).

**What it extends.** The rank-one algorithm of `Scalar.md` (exact labels) and Result 1. The moduli are part of the input and are never factored: the algorithm uses a coprime base, as the dual-number algorithm of `OneValueIntegralPairings/Pencils.md` does for valuations.

### Proof

**Upper bound for every rank.** Let \(L=\operatorname{lcm}_en_e\); \(\log_2L\le\sum_e\log_2n_e\). Each constraint depends only on vertex values modulo \(L\), so a solution reduced mod \(L\) is a certificate checkable in polynomial time.

**Hardness for \(r\ge2\).** Since \(d_2\ne0\), fix a prime \(p\nmid d_2\). By Theorem 1, \(\mathrm{PAIR}_p(B)\) is NP-hard; it is the special case \(n_e=p\).

**Rank zero** is a direct check (\(c_e\equiv0\bmod n_e\)). **Rank one.** After basis change \(B=d\,x_1y_1\) plus radical coordinates, which are irrelevant. With \(g_e=\gcd(d,n_e)\): \(dxy\equiv c_e\pmod{n_e}\) iff \(g_e\mid c_e\) and \(xy\equiv(c_e/g_e)(d/g_e)^{-1}\pmod{n_e/g_e}\); compute the inverse by extended Euclid. So assume constraints \(x_iy_j\equiv c_e\pmod{n_e}\), \(0\le c_e<n_e\).

*Coprime base.* Compute a coprime base \(\mathcal B\) for the finite multiset of all \(n_e\) and all nonzero \(c_e\): pairwise coprime integers \(b>1\) such that each of these numbers is a product of powers of elements of \(\mathcal B\). This takes polynomial time (Bernstein, *Factoring into coprimes in essentially linear time*, J. Algorithms 54 (2005); read in source for the statement only). Write \(n_e=\prod_bb^{k_{e,b}}\) and, for \(c_e\ne0\), \(c_e=\prod_bb^{v_b(c_e)}\). By CRT on vertex values, the instance is feasible iff for each \(b\in\mathcal B\) the system
\[
S_b:\qquad x_iy_j\equiv c_e\pmod{b^{k_{e,b}}}\quad(\text{edges with }k_{e,b}\ge1)
\]
is feasible, and solutions for the different \(b\) can be glued (values modulo \(\prod_bb^{K_b}\)). Fix \(b\). Call edge \(e\) *zero at \(b\)* if \(c_e=0\) or \(v_b(c_e)\ge k_{e,b}\); otherwise put \(t_e=v_b(c_e)<k_e:=k_{e,b}\), \(m_e=k_e-t_e\ge1\), \(\gamma_e=c_e/b^{t_e}\), an integer coprime to \(b\).

*Local analysis at one prime \(p\mid b\).* Let \(c=v_p(b)\ge1\). The system \(S_b\) taken mod \(p\)-powers reads \(x_iy_j\equiv c_e\pmod{p^{ck_e}}\), and \(v_p(c_e)=ct_e\) for nonzero-at-\(b\) edges. Write a nonzero \(p\)-adic integer as \(x=p^a\alpha\), \(\alpha\in\mathbb Z_p^\times\). For a nonzero-at-\(b\) edge, \(x_iy_j\equiv c_e\pmod{p^{ck_e}}\) holds iff \(a_i+a_j=ct_e\) and \(\alpha_i\alpha_j\equiv\delta_e\pmod{p^{cm_e}}\), where \(\delta_e=c_e/p^{ct_e}=\gamma_e\pi^{t_e}\) and \(\pi=b/p^c\in\mathbb Z_p^\times\) (if \(a_i+a_j\ne ct_e<ck_e\), the difference has valuation \(\min(a_i+a_j,ct_e)<ck_e\)). For a zero-at-\(b\) edge the condition is \(a_i+a_j\ge ck_e\) (valuation \(\infty\) for the value \(0\)). Thus the \(p\)-local problem splits into a *valuation part* \(V_p\) and a *unit part* \(U_p\) with no shared unknowns:
- \(V_p\): integers \(a_v\ge0\) or \(a_v=\infty\); \(a_i+a_j=ct_e\) on nonzero edges, \(a_i+a_j\ge ck_e\) on zero edges.
- \(U_p\): \(\alpha_i\alpha_j\equiv\delta_e\pmod{p^{cm_e}}\) on nonzero edges.

Once some integer solution \((a_v)\) of the unscaled valuation system \(V_b\) below is fixed (so \(a_i+a_j=t_e\) on nonzero edges), the substitution \(\alpha_v\mapsto\alpha_v\pi^{a_v}\) is a bijection between solutions of \(U_p\) with right sides \(\gamma_e\) and with right sides \(\delta_e=\gamma_e\pi^{a_i+a_j}\). So in \(U_p\) we may use \(\gamma_e\) in place of \(\delta_e\) whenever \(V_b\) is feasible; and in the gluing step below the unit part of \(b^{a_v}\alpha_v\) at \(p\) is exactly \(\pi^{a_v}\alpha_v\).

*The valuation part is independent of \(p\mid b\).* Vertices touching no nonzero-at-\(b\) edge may be given value \(0\) (\(a=\infty\)), which satisfies all their (zero) edges; do so. Every other vertex has finite valuation. In each component \(C\) of the nonzero-edge graph choose a root on the left; then \(a_v=\sigma_C\pm o_v\) with offsets \(o_v\) forced by the equalities (reject on an inconsistent cycle; this is independent of \(c\) after dividing by \(c\)). The remaining conditions are \(a_v\ge0\) and, for zero edges between finite vertices, \(a_i+a_j\ge ck_e\): all are difference constraints \(\sigma_C-\sigma_{C'}\ge w\) or bounds \(\pm\sigma_C\ge w\) with integer \(w\), and all \(w\) for prime \(p\) equal \(c\) times those for the "unscaled" system (data \(t_e,k_e\)). A system of integer difference constraints is feasible iff the constraint graph has no positive cycle (Bellman–Ford, which also returns integer potentials); this criterion is invariant under multiplying all weights by \(c>0\). Hence \(V_p\) is feasible iff the unscaled system \(V_b\) is, and from an integer solution \(\sigma\) of \(V_b\) we get \(a_v^{(p)}=c\,a_v\) for every \(p\mid b\) simultaneously. \(V_b\) is solved in polynomial time.

*The unit part for all \(p\mid b\) at once.* By CRT, \(\{U_p\}_{p\mid b}\) is equivalent to
\[
U_b:\qquad\alpha_i\alpha_j\equiv\gamma_e\pmod{b^{m_e}},\qquad\alpha_v\in(\mathbb Z/b^{M})^\times,\ M=\max m_e .
\]
For \(m\ge0\) let \(H_m=\ker\big((\mathbb Z/b^M)^\times\to(\mathbb Z/b^m)^\times\big)\); these form a chain \(H_0\supseteq H_1\supseteq\cdots\). Algorithm: in each nonzero-edge component take a spanning tree \(T\) of maximum total weight for the weights \(m_e\) (Kruskal). Put \(\alpha_{\rm root}=1\) and propagate exactly along \(T\): \(\alpha_{\rm other}=\gamma_e\alpha_{\rm known}^{-1}\bmod b^M\). Accept iff every non-tree edge \(e=ij\) satisfies \(\alpha_i\alpha_j\equiv\gamma_e\pmod{b^{m_e}}\).

Correctness. If the test passes we have a solution. Conversely let \(\alpha^*\) be any solution and \(e=ij\) a non-tree edge (\(i\) left, \(j\) right). By the cycle property of maximum spanning trees every edge on the tree path \(i=w_0,w_1,\dots,w_{2s+1}=j\) has weight \(\ge m_e\). Along the path, \(\alpha^*_{w_0}\alpha^*_{w_1}=\gamma_1h_1\), \(\alpha^*_{w_2}\alpha^*_{w_1}=\gamma_2h_2\), …, with \(h_l\in H_{m_l}\subseteq H_{m_e}\); eliminating the interior vertices gives \(\alpha^*_i\alpha^*_j=\gamma_1\gamma_2^{-1}\gamma_3\cdots\gamma_{2s+1}\cdot h\) with \(h\in H_{m_e}\) (the group is abelian). The tree assignment satisfies the same identity with \(h=1\). So \(\alpha_i\alpha_j\equiv\alpha_i^*\alpha_j^*\equiv\gamma_e\pmod{b^{m_e}}\), and the test passes. Note that rescaling all left \(\alpha\) by \(\lambda\) and right by \(\lambda^{-1}\) does not change \(\alpha_i\alpha_j\), so the choice \(\alpha_{\rm root}=1\) loses nothing.

*Gluing.* For each \(b\) set \(K_b=1+\max_e k_{e,b}+\max_va_v\) and \(x_v\equiv b^{a_v}\alpha_v\pmod{b^{K_b}}\) (or \(x_v\equiv0\) for value-\(0\) vertices); choose the integer \(x_v\) by CRT over \(\mathcal B\). For \(p\mid b\), \(v_p(x_v)=v_p(b)a_v\) because \(a_v<K_b\), and the unit part of \(x_v\) at \(p\) is \(\alpha_v\) modulo the required precision. Hence each \(S_b\) holds and so does every original constraint modulo \(n_e=\prod_bb^{k_{e,b}}\). Conversely a solution of the instance gives, for each \(b\) and each \(p\mid b\), feasible \(V_p,U_p\), hence feasible \(V_b,U_b\). All numbers have polynomial bit length, and the number of base elements, components and edges is polynomial. \(\square\)

**Remark.** The algorithm never computes a discrete logarithm or factors a modulus; composite base elements are handled because label and modulus valuations are proportional at all primes of \(b\), and the unit test is a single computation modulo \(b^{m_e}\).

**Why new.** No statement on per-edge moduli in the package or the overlapping packages. The maximum-spanning-tree test for coset constraints along a chain of subgroups is elementary; I found no stated source and claim no novelty for that lemma itself.

**Weakest step.** The claim that zero-at-\(b\) edges impose only the valuation inequality at every \(p\mid b\) with the same scaled bound: it uses that \(c_e\equiv0\) mod \(b^{k_{e,b}}\) iff \(c_e=0\) or \(v_b(c_e)\ge k_{e,b}\), which holds because \(c_e\) is a product of base powers.

---

## Result 3. Absolute-value labels: rank two stays NP-complete; signs matter only through the cycle space

**Problem** \(\mathrm{PAIR}_{|\cdot|}(B)\). Each edge carries \(c_{ij}\ge0\); require \(|B(u_i,v_j)|=c_{ij}\).

**Theorem 3.** (a) *Cycle-space lemma.* Let \(G_{\ne}\) be the subgraph of edges with \(c_e>0\). An absolute-value instance is feasible iff for some class \(\omega\in H^1(G_{\ne};\mathbb F_2)\) the exact instance with labels \(\varepsilon_ec_e\) is feasible, where \(\varepsilon\in\{\pm1\}^{E(G_{\ne})}\) is any representative of \(\omega\) (zero labels unchanged). In particular, if \(G_{\ne}\) is a forest, the absolute-value instance is equivalent to the exact instance with labels \(c_e\); and in general it is a disjunction of \(2^{\beta_1(G_{\ne})}\) exact instances.
(b) For \(r\le1\) the problem is in P. For \(r=2\) it is NP-complete. For \(r\ge3\) it is NP-hard and computably enumerable.

**Status.** (a), and (b) for \(r\le2\) and the stated bounds for \(r\ge3\): PROVED. Whether \(r\ge3\) is computably enumerable complete is OPEN here.

### Proof

(a) Negating the vector at one vertex preserves every absolute value. Given a solution of the absolute instance, put \(\varepsilon_e=\operatorname{sign}B(u_i,v_j)\) on \(G_{\ne}\); the assignment solves the exact instance with labels \(\varepsilon_ec_e\). Negating the vertex set \(S\) multiplies \(\varepsilon\) by the coboundary \(\delta\mathbf 1_S\). Hence the feasibility of the exact instance depends only on the class of \(\varepsilon\) modulo coboundaries, which is \(H^1(G_{\ne};\mathbb F_2)\), of size \(2^{\beta_1}\). Conversely any exact solution for any \(\varepsilon\) is an absolute solution. For a forest, \(H^1=0\).

(b) Rank \(\le1\): replacing a solution by coordinatewise absolute values in the normal form \(d_1x_1y_1\) gives a solution of the exact instance with labels \(c_e\), and conversely; the exact rank-one algorithm of `Scalar.md` decides it.

Upper bounds: guessing \(\varepsilon\) reduces to the exact problem, which is in NP for \(r=2\) (scalar theorem, with polynomial-bit witnesses) and computably enumerable for all \(r\).

Hardness for every \(r\ge2\): we check that the 4-colouring reduction of `Scalar.md` (section "Rank two with arbitrary integer labels", hardness paragraph) is sound for absolute labels, the forward direction being trivial since an exact solution is an absolute solution. Take Smith coordinates \(D=\operatorname{diag}(d_1,\dots,d_r)\), \(d=d_1\), \(q=d_2/d\).
1. *Frame.* Frame rows \(a_1..a_r\) and columns \(b_1..b_r\) with \(|B(a_i,b_j)|=|D_{ij}|\). Then the table is \(DS\) with \(S\) a diagonal sign matrix; negating the \(b_j\) with \(S_{jj}=-1\) gives exactly \(D\), and the frame argument of `Scalar.md` (\(A^TDC=D\Rightarrow\det A\det C=1\)) moves the frame to the standard basis. For \(r\ge3\) impose the exact zero tests \(B(\cdot,b_l)=0\), \(B(a_l,\cdot)=0\) (\(l\ge3\)) on every gadget vertex; zero is the same under absolute values.
2. *Rows.* \(|B(r_i,b_2)|=dq\) gives \(r_{i,2}=\pm1\); negate \(r_i\) so \(r_i=(x_i,1,0,\dots)\).
3. *Palette.* A private column \(w_i\) with \(B(a_2,w_i)=0\) and \(|B(r_i,w_i)|=2d\) gives \(w_{i,2}=0\), \(|x_iw_{i,1}|=2\), so \(x_i\in\{\pm1,\pm2\}\).
4. *Edges.* A column \(z\) with \(|B(r_i,z)|=H\) and \(B(r_j,z)=0\) (\(H=12dq\)): from the second, \(dx_jz_1+dqz_2=0\), so \(B(r_i,z)=d(x_i-x_j)z_1\); nonzero forces \(x_i\ne x_j\).
So feasibility implies 4-colourability, and the forward solution of `Scalar.md` is an absolute solution. \(\square\)

**Why new.** No absolute-value labels in the package or overlapping packages (searched for "absolute value"). The cycle-space lemma is elementary.

**Weakest step.** The open case \(r\ge3\): Shitov's matrix has cycles of nonzero entries, and part (a) shows the encoding then only certifies a sign-twisted system.

---

## Result 4. Sign labels: integrality is invisible for strict signs, invisible at rank two even with zeros, and visible from rank three

**Problem** \(\mathrm{PAIR}_{\rm sgn}(B)\). Each edge carries \(s_{ij}\in\{-,0,+\}\); require \(\operatorname{sign}B(u_i,v_j)=s_{ij}\). A *strict* instance uses only \(\pm\).

**Theorem 4.** (a) A strict instance is feasible over the integers iff it is feasible with real vectors, iff the partial sign matrix it defines has real sign-rank at most \(r\). The answer depends only on the rank \(r\), not on the Smith entries or on \(m,n\).
(b) For \(r\le2\) the same equivalence holds for instances with zero labels.
(c) For every \(r\ge3\) there is a fully observed instance with zero labels that is feasible over the reals and infeasible over the integers.

Consequences: \(r=1\) is in P (cycle sign balance); for \(r\ge3\) strict instances are NP-hard and the zero-label version over the integers is a rational-realizability problem. The complexity of partial (non-fully-observed) strict instances at \(r=2\) is not settled here.

**Status.** (a), (b) PROVED. (c) KNOWN in substance (Kopparty–Rao, via the cited minimum-rank separation); the padding to all \(r\ge3\) is PROVED here.

### Proof

Over \(\mathbb Q\) write \(B(x,y)=(Px)\cdot(Qy)\) with \(P\in\mathbb Q^{r\times m}\), \(Q\in\mathbb Q^{r\times n}\) of rank \(r\) (rank factorisation of the Gram matrix). \(P\) maps \(\mathbb Z^m\) into \(\mathbb Q^r\), \(\mathbb Q^m\) onto \(\mathbb Q^r\), and \(\mathbb R^m\) onto \(\mathbb R^r\). Multiplying one vertex vector by a positive integer preserves the signs of all its edges. Hence integral feasibility \(\iff\) rational feasibility for the dot product on \(\mathbb Q^r\times\mathbb Q^r\), and real feasibility \(\iff\) real sign-rank \(\le r\).

(a) The strict conditions define an open subset of \((\mathbb R^r)^{V}\); if nonempty it contains a rational point.

(b) \(r=2\), real solution given. Vertices with only zero labels may be set to \(0\); all others are nonzero. Let \(J\) be rotation by \(90^\circ\). In \(\mathbb R^2\), \(u\cdot v=0\) with \(u,v\ne0\) means \(v\in\mathbb RJu\). On a connected component \(C\) of the zero-edge graph among nonzero vertices fix a vertex direction \(w_C\) (unit vector at angle \(\theta_C\)); then every vertex of \(C\) is \(\lambda_vJ^{k_v}w_C\) with \(\lambda_v\ne0\), \(k_v\in\{0,1\}\) determined by \(C\). For each nonzero label the sign of \(\lambda_i\lambda_j\,(J^{k_i}w_C)\cdot(J^{k_j}w_{C'})\) is prescribed. Fix the signs of the \(\lambda_v\) as in the given solution and take \(|\lambda_v|=1\). Each prescribed strict sign is then an open condition on \((\theta_C)\in(\mathbb R/2\pi)^{\#C}\) (within one component the value is the constant \(\pm\lambda_i\lambda_j\cos((k_j-k_i)\pi/2)\)), so the set of admissible angle tuples is open and nonempty. Directions of nonzero rational vectors are dense in the circle, and \(J\) preserves rationality, so a rational solution exists.

(c) Kopparty and Rao exhibit a sign pattern \(S\) with entries in \(\{-,0,+\}\) (fully specified) with \(\operatorname{minrank}_{\mathbb R}(S)=3<\operatorname{minrank}_{\mathbb Q}(S)\) (as cited in Bhangale–Kopparty, *The complexity of computing the minimum rank of a sign pattern matrix*, arXiv:1503.04486, introduction; not read in the original). For \(r\ge3\) take \(S\oplus I_{r-3}\) with prescribed zeros in the off-diagonal blocks and \(+\) on the diagonal of \(I_{r-3}\). Any realisation is block diagonal, so its rank is the sum of the block ranks; hence the real minimum rank is \(r\) and the rational minimum rank exceeds \(r\). By the first paragraph this instance (complete bipartite graph) is real-feasible and integer-infeasible for every form of rank \(r\).

Consequences. \(r=1\): \(\operatorname{sign}(x_i)\operatorname{sign}(y_j)=s_{ij}\) with zero labels forcing a zero endpoint; mark vertices on \(\pm\) edges nonzero, reject a \(0\) edge between two of them, set the rest to \(0\), and test sign balance on cycles of \(\pm\) edges. For strict \(r\ge3\), NP-hardness follows from Bhangale–Kopparty's NP-hardness for full strict sign patterns of minimum rank \(\le3\) (as summarised in the \(\exists\mathbb R\) compendium, arXiv:2407.18006) together with the padding above; their \(\exists\mathbb R\)-completeness for patterns with zeros applies to the real version only. \(\square\)

**Why new.** (a) and (b) are elementary transfers not stated in the package; `ManinImmersionSignRank/SignRank.md` treats topological bounds for real sign-rank, not integrality. (c) is a direct consequence of the cited separation.

**Weakest step.** The citation in (c) was taken from a secondary summary; the padding argument is independent of it.

---

## Result 5. Counting solutions: divisor counting at rank one, #P-hardness at rank two, uncomputable from rank three

Let \(\mathrm{Aut}(B)\) be the group of pairs \((A,C)\) of automorphisms of the radical quotient lattices with \(B(Ax,Cy)=B(x,y)\); it acts on solutions (vertex values in the radical quotients) diagonally. Let \(\#I\in\mathbb N\cup\{\infty\}\) be the number of orbits of solutions of an exact instance \(I\).

**Theorem 5.** (a) For \(r=1\), the function \(I\mapsto\#I\) is polynomial-time Turing equivalent to the divisor-count function \(n\mapsto d(n)\); whether \(\#I=\infty\) is decided in polynomial time. (b) For \(r=2\), computing \(\#I\) is #P-hard under parsimonious reductions, already on instances with finitely many orbits and a fixed alphabet. (c) For \(r\ge3\), \(I\mapsto\#I\) is not computable, and \(\{I:\#I=1\}\) is co-c.e.-hard.

By Shallit–Shamir (*Number-theoretic functions which are equivalent to number of divisors*, Inform. Process. Lett. 20 (1985)), computing \(d(n)\) is polynomial-time equivalent to computing the multiset of exponents in the prime factorisation of \(n\) (statement taken from the abstract). So rank-one counting sits exactly at this factoring-type level.

**Status.** PROVED (self-audited); (c) is close to the uniqueness statements already in the corpus and is included for the phase diagram.

### Proof

(a) Normal form \(B=d_1x_1y_1\) on \(\mathbb Z\times\mathbb Z\); \(\mathrm{Aut}(B)=\{\pm(1,1)\}\). Reject labels not divisible by \(d_1\) and divide. Call a vertex active if it meets a nonzero label. If some zero edge joins two active vertices, \(\#I=0\). If some inactive vertex has no active neighbour, \(\#I=\infty\) unless \(\#I=0\): set it to any integer and all other inactive vertices to \(0\). Otherwise every inactive vertex is forced to \(0\). In a component \(C\) of the nonzero-edge graph with left root value \(t\), the tree propagation of `Scalar.md` gives \(x_i=\alpha_it\), \(y_j=\beta_j/t\) with rationals fixed by the data; check all edges (else \(\#I=0\)). Integrality holds iff \(L_C\mid t\) (lcm of denominators of \(\alpha_i\)) and every \(\beta_j\in\mathbb Z\) with \(t\mid G_C=\gcd_j\beta_j\). The number of admissible \(t\) is \(2d(G_C/L_C)\) if all \(\beta_j\in\mathbb Z\) and \(L_C\mid G_C\), else \(0\). Components are independent and \(-1\) acts freely, so with \(c\ge1\) components \(\#I=\tfrac12\prod_C2d(G_C/L_C)\). (If there is no active vertex, every vertex is inactive without active neighbour, so \(\#I=\infty\) unless the instance has no vertices.) This uses one oracle call per component. Conversely, the single-edge instance \(B(u,v)=d_1n\) has \(\#I=d(n)\).

(b) Use the reduction of `Scalar.md` (hardness paragraph of the rank-two section) from an arbitrary graph \(G\), with one edge column per edge of \(G\) in a fixed orientation. Frame vertices are pinned up to \(\mathrm{Aut}(B)\), and an element of \(\mathrm{Aut}(B)\) fixing a frame is the identity because the frame vertices form bases; so each orbit contains exactly one solution with the frame at the standard basis. In such a solution \(r_i=(x_i,1)\) with \(x_i\in\{-2,-1,1,2\}\), \(w_i=(2/x_i,0)\) is determined, and each edge column \(z\) is the unique solution of two independent linear equations (\(x_i\ne x_j\)). Conversely each proper colouring with these four labelled colours yields exactly one such solution. So \(\#I\) equals the chromatic polynomial \(P(G,4)\), whose evaluation is #P-hard (Jaeger–Vertigan–Welsh, *On the computational complexity of the Jones and Tutte polynomials*, Math. Proc. Cambridge Philos. Soc. 108 (1990)). The alphabet is the fixed set used there.

(c) Given an integer polynomial system \(F(\xi)=0\), consider \(F^\sharp\): \(y^2-y=0\), \((1-y)\xi_k=0\) for all \(k\), \(yF_l(\xi)=0\) for all \(l\). Its integer roots are \((y,\xi)=(0,0)\) and \((1,\xi)\) with \(F(\xi)=0\). Apply the rank-three construction of `Scalar.md` to \(F^\sharp\). By Shitov's Lemma 11, as used there, in every solution with the frame normalised all vertex values are \(\mathcal U(\xi)\)-determined by a unique integral root, and every root yields one such solution; as in (b) orbits correspond to normalised solutions. Hence \(\#I=1+\#\{\xi:F(\xi)=0\}\), so \(\#I=1\) iff \(F\) has no integer root. By the DPRM theorem this set is co-c.e.-complete, and the counting function is uncomputable. \(\square\)

**Weakest step.** In (c), the claim that a normalised solution is determined by \(\xi\) uses that every vertex of Shitov's matrix is pinned by Lemma 11, including blank rows and columns; this is how `Scalar.md` uses the lemma.

---

## Result 6. Forests: always feasible exactly when \(r\ge2\) and \(d_1=d_2\)

**Theorem 6.** Call \(B\) *forest-trivial* if every exact instance on a forest whose labels are all divisible by \(d_1\) is feasible. Then \(B\) is forest-trivial iff \(r\ge2\) and \(d_2=d_1\). If \(r=1\), or \(r\ge2\) and \(q=d_2/d_1>1\), there is an infeasible instance on a path with three edges and labels in \(\{d_1,2d_1,0\}\). For \(q>1\) every forest instance whose normalised rank-one reduction modulo \(q\) is infeasible is infeasible.

**Status.** PROVED.

### Proof

Divisibility by \(d_1\) is necessary for any edge, since every value of \(B\) lies in \(d_1\mathbb Z\). Normalise labels by \(d_1\).

*Sufficiency.* With \(d_1=d_2\) the normalised form restricted to the first two coordinates of both sides is the dot product \(x_1y_1+x_2y_2\). Assign vectors supported on these two coordinates, primitive in \(\mathbb Z^2\). Root each tree anywhere with value \(e_1\). If a vertex has assigned primitive \(p\) and a child carries normalised label \(c\), complete \(p^{T}\) to the first row of some \(M\in\mathrm{SL}_2(\mathbb Z)\) and set the child to \(M^{-1}(c,1)^{T}\); it is primitive and \(p\cdot M^{-1}(c,1)^T=(MM^{-1}(c,1)^T)_1=c\). The argument is the same on both sides because the dot product is symmetric. Each edge is the parent edge of exactly one vertex, so all edges hold.

*Rank one.* Path \(x_1-y-x_2-y_2\) with normalised labels \(1,2,1\): \(x_1y=1\) forces \(y=\pm1\), so \(x_2=\pm2\), and \(x_2y_2=1\) is impossible.

*Rank \(\ge2\), \(q>1\).* Every \(d_l\) with \(l\ge2\) is divisible by \(d_2\), so the normalised form is \(\equiv x_1y_1\pmod q\). Any solution therefore solves the rank-one system modulo \(q\), proving the last sentence. On the path \(x-w-r-w'\) with normalised labels \(1,0,1\) the first and last labels make \(w_1\) and \(r_1\) units mod \(q\), contradicting \(r_1w_1\equiv0\pmod q\). \(\square\)

**Remarks.** Combined with the fixed-mask theorem of `OneValueIntegralPairings/HighRank.md` (computably enumerable completeness on one fixed mask with one varying label), forms with \(r\ge3\) and \(d_1=d_2\) are trivial on forests yet c.e.-complete on a fixed finite graph. So the least cyclomatic number at which c.e.-completeness appears is a finite constant \(\ge1\) for these forms; its value is not determined here. Whether the mod-\(q\) condition is also sufficient on forests for \(q>1\) is left open.

**Why new.** Not stated in the package; the infeasible paths are the minimal examples.

**Weakest step.** None of substance; the open sufficiency question for \(q>1\) is not claimed.

---

## Phase diagram (rank against label type)

| Label type | \(r\le1\) | \(r=2\) | \(r\ge3\) |
|---|---|---|---|
| exact (scalar theorem) | P | NP-complete | c.e.-complete |
| residue mod fixed \(N\) (Result 1) | P | P if \(N\mid d_2\), else NP-complete | P if \(N\mid d_2\), else NP-complete |
| residue mod per-edge \(n_e\) (Result 2) | P | NP-complete | NP-complete |
| absolute value (Result 3) | P | NP-complete | NP-hard, c.e.; completeness open |
| strict sign (Result 4) | P | open (partial masks) | NP-hard, in \(\exists\mathbb R\); same as real |
| sign with zeros (Result 4) | P | same as real | differs from real |
| number of orbits (Result 5) | \(\equiv_T d(n)\) | #P-hard | uncomputable |
| forests, exact labels (Result 6) | not trivial | trivial iff \(d_1=d_2\) | trivial iff \(d_1=d_2\) |

