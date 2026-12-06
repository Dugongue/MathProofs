# Crossover Theorems: Manin $R$-Equivalence Varieties and Symplectic / Pseudo-Holomorphic Curve Geometry

All theorems below are **unconditional** (no Diophantine hypothesis on $\mathbb{Z} \subset \mathbb{Q}$ is needed). Throughout, for a smooth projective variety $Y/\mathbb{Q}$, $J_0$ denotes the integrable complex structure on $Y(\mathbb{C})$. For a closed symplectic manifold $(M,\omega)$, $\mathcal{J}_\tau(M,\omega)$ denotes the contractible Fréchet manifold of smooth $\omega$-tamed almost-complex structures, and $\mathcal{J}(M,\omega)\subset \mathcal{J}_\tau(M,\omega)$ the subspace of $\omega$-compatible ones. A *$J$-holomorphic rational chain* from $x$ to $y$ is a finite sequence of $J$-holomorphic spheres $u_1,\dots,u_r\colon \mathbb{CP}^1\to M$ with $x\in\mathrm{im}(u_1)$, $y\in\mathrm{im}(u_r)$, and $\mathrm{im}(u_k)\cap\mathrm{im}(u_{k+1})\ne\varnothing$ for $1\le k<r$; its *total $\omega$-area* is $\sum_{k=1}^r \int_{\mathbb{CP}^1} u_k^*\omega$.

---

## Theorem 1: Uncomputable Symplectic Energy Thresholds vs. Generic-Almost-Complex Collapse on the Simply Connected Kähler–Einstein Manin Manifold

### Statement

Let $Y/\mathbb{Q}$ be the unconditional smooth projective geometrically simply connected canonically polarized variety of `EightManinClassTheorems/EightManinClassTheorems.md` (Appendix), with rational anchor $a\in Y(\mathbb{Q})$, exceptional fibre $Z\subset Y$, closed embedding $i\colon E^2\hookrightarrow Y$, ambient parameters $a_1>m+1$, $c\ge 1$, $\ell\ge 1$, and smooth proper family $L\subset Y^N\times E^2$ of translates $L_{eP,nP}(\mathbb{C})\cong E(\mathbb{C})^{2d}$ ($e,n\in\mathbb{N}$) realizing a standard effective enumeration $(W_e)_{e\ge 0}$ of all c.e. subsets of $\mathbb{N}$ (Theorem 1 of `EightManinClassTheorems/EightManinClassTheorems.md`). Equip $Y(\mathbb{C})$ with its unique Aubin–Yau Kähler–Einstein symplectic form $\omega_{\mathrm{KE}}$ normalized so that $[\omega_{\mathrm{KE}}]=c_1(K_Y)=-c_1(TY)\in H^2(Y(\mathbb{C});\mathbb{Z})$, and equip $Y(\mathbb{C})^N$ with $\omega_{\mathrm{KE}}^{\oplus N}$. For any $J\in\mathcal{J}_\tau(Y(\mathbb{C})^N,\omega_{\mathrm{KE}}^{\oplus N})$, define the minimal $J$-holomorphic rational-chain energy
$$
\mathcal{E}_J(e,n) \;:=\; \inf\left\{\sum_{k=1}^r \int_{\mathbb{CP}^1} u_k^*\omega_{\mathrm{KE}}^{\oplus N} \;:\; (u_1,\dots,u_r)\text{ is a }J\text{-holomorphic rational chain from }a^N\text{ to }L_{eP,nP}(\mathbb{C})\right\} \in [0,+\infty].
$$
Then:

1. **(Exact energy quantization and c.e.-complete connectivity at $J_0$)** Put $\alpha := ca_1+\ell-m-1\in\mathbb{Z}_{\ge 2}$. Every nonconstant $J_0$-holomorphic sphere in $Y(\mathbb{C})$ meeting $Z(\mathbb{C})$ lies in $Z(\mathbb{C})$ and has $\omega_{\mathrm{KE}}$-area in $\alpha\mathbb{Z}_{\ge 1}$. For all $e,n\in\mathbb{N}$, $\mathcal{E}_{J_0^{\oplus N}}(e,n)\in \alpha\mathbb{Z}_{\ge 0}\cup\{+\infty\}$, and
   $$
   \mathcal{E}_{J_0^{\oplus N}}(e,n) < +\infty \quad\Longleftrightarrow\quad n\in W_e.
   $$
2. **(Uncomputable symplectic area threshold)** For every total computable function $F\colon\mathbb{N}^2\to\mathbb{R}_{>0}$, there exist infinitely many $(e,n)\in\mathbb{N}^2$ with $n\in W_e$ such that $\mathcal{E}_{J_0^{\oplus N}}(e,n)>F(e,n)$.
3. **(Gromov-compactness stability of non-connectivity)** For every $(e,n)$ with $n\notin W_e$ and every energy bound $E>0$, there exists a $C^\infty$-neighborhood $\mathcal{U}(e,n,E)$ of $J_0^{\oplus N}$ in $\mathcal{J}_\tau(Y(\mathbb{C})^N,\omega_{\mathrm{KE}}^{\oplus N})$ such that $\mathcal{E}_J(e,n)>E$ for all $J\in\mathcal{U}(e,n,E)$.
4. **(Generic-$J$ collapse, Gromov–Witten vanishing, and codimension-6 wall)** Let $\mathcal{J}_{\mathrm{sph}}(a)\subset \mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ (resp. $\mathcal{J}_{\mathrm{sph}}^{\le E}(a)$) be the locus of structures admitting a nonconstant $J$-holomorphic sphere through $a$ (resp. of $\omega_{\mathrm{KE}}$-area $\le E$). Then:
   - There exists a Baire comeager subset $\mathcal{J}_{\mathrm{reg}}(a)\subset \mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ (dense in $C^\infty$ near $J_0$) such that for every $J\in\mathcal{J}_{\mathrm{reg}}(a)$, no nonconstant $J$-holomorphic sphere in $(Y(\mathbb{C}),J)$ passes through $a$ (and in fact, none intersects the $4$-dimensional symplectic submanifold $i(E^2)(\mathbb{C})$). Consequently, $[a]_{R,J}=\{a\}$ for all $J\in\mathcal{J}_{\mathrm{reg}}(a)$, and for a comeager set of $J\in\mathcal{J}_\tau(Y(\mathbb{C})^N,\omega_{\mathrm{KE}}^{\oplus N})$, $\mathcal{E}_J(e,n)=+\infty$ for all $(e,n)$ with $e+n\ge 1$.
   - Every genus-zero Gromov–Witten invariant of $(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ with a point insertion vanishes:
     $$
     \mathrm{GW}_{0,k,B}^Y([\mathrm{pt}],\alpha_2,\dots,\alpha_k)=0 \qquad \forall\,B\in H_2(Y(\mathbb{C});\mathbb{Z})\setminus\{0\},\; k\ge 1,\; \alpha_i\in H^*(Y(\mathbb{C});\mathbb{Q}).
     $$
   - For every $E>0$ and every $0\le k\le 4$, $\mathcal{J}_{\mathrm{sph}}^{\le E}(a)$ is closed in $\mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ and $\pi_k\bigl(\mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}_{\mathrm{sph}}^{\le E}(a)\bigr)=0$. Moreover, every smooth map $S^k\to \mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}_{\mathrm{sph}}(a)$ ($0\le k\le 4$) extends to a smooth map $D^{k+1}\to \mathcal{J}_\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}_{\mathrm{sph}}(a)$.
5. **(No-go for Gromov–Witten witnessing in connected symplectic families)** More generally, on any closed symplectic manifold $(M,\omega)$ with a fixed point $a\in M$ and a smooth family $\{L_t\}_{t\in B}$ of closed symplectic submanifolds parameterized by a connected base $B$, if the existence of a $J_0$-holomorphic rational chain from $a$ to $L_t$ is non-constant in $t\in B$ (in particular, undecidable), then $\mathrm{GW}_{0,2,A}^M([\mathrm{pt}],\mathrm{PD}([L_t]))=0$ for every $A\in H_2(M;\mathbb{Z})$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Theorem 1, Section 8, Appendix).
- Aubin (1978) / Yau (1978), existence and uniqueness of Kähler–Einstein metrics for $c_1(K_Y)>0$.
- Chow's theorem / Serre's GAGA; Tarski's quantifier elimination for $\mathrm{ACF}_0$.
- McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology* (2nd ed.), Proposition 2.5.1, Theorem 3.1.5–3.1.6, Proposition 3.4.2, Theorem 5.3.1, Proposition 5.6.6.

### Proof

**Existence and normalization of $\omega_{\mathrm{KE}}$.** By the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`, $Y/\mathbb{Q}$ is smooth projective with ample canonical bundle $K_Y=(\mathcal{O}_{\mathbb{P}^m}(\alpha)\boxtimes (K_D\otimes H^{\otimes c}\otimes H_0^{\otimes\ell}))|_Y$, where $\alpha=ca_1+\ell-m-1\ge 2$. By Aubin–Yau, $Y(\mathbb{C})$ carries a unique Kähler–Einstein form $\omega_{\mathrm{KE}}$ with $[\omega_{\mathrm{KE}}]=c_1(K_Y)=-c_1(TY)\in H^2(Y(\mathbb{C});\mathbb{Z})$.

**Proof of (1).** By Chow's theorem and GAGA, every $J_0$-holomorphic map $u\colon\mathbb{CP}^1\to Y(\mathbb{C})$ is an algebraic morphism $\mathbb{P}^1_{\mathbb{C}}\to Y_{\mathbb{C}}$. If $u$ is nonconstant and meets $Z(\mathbb{C})=Y(\mathbb{C})\cap(\mathbb{P}^m\times\{p\})$, its composition with the projection $Y\to D$ is a morphism $\mathbb{P}^1_{\mathbb{C}}\to D_{\mathbb{C}}$ passing through $p$, which must be constant by the Appendix of `EightManinClassTheorems/EightManinClassTheorems.md`. Hence $u$ factors through $Z(\mathbb{C})\subset \mathbb{P}^m\times\{p\}$, so the second factor of $K_Y$ pulls back trivially to $\mathbb{CP}^1$, giving
$$
\int_{\mathbb{CP}^1} u^*\omega_{\mathrm{KE}} = c_1(K_Y)\cdot [u] = \alpha\cdot \deg_{\mathbb{P}^m}(u) \in \alpha\mathbb{Z}_{\ge 1}.
$$
Similarly, a $J_0^{\oplus N}$-holomorphic rational chain in $Y(\mathbb{C})^N$ is an algebraic rational chain over $\mathbb{C}$ in $Y^N$, and each nonconstant coordinate component starting in $Z(\mathbb{C})$ has $\omega_{\mathrm{KE}}$-area in $\alpha\mathbb{Z}_{\ge 1}$. Thus $\mathcal{E}_{J_0^{\oplus N}}(e,n)\in \alpha\mathbb{Z}_{\ge 0}\cup\{+\infty\}$, and $\mathcal{E}_{J_0^{\oplus N}}(e,n)<+\infty$ iff $L_{eP,nP}(\mathbb{C})\cap [a^N]_{R,Y^N(\mathbb{C})}\ne\varnothing$, which holds iff $n\in W_e$ by Theorem 1 of `EightManinClassTheorems/EightManinClassTheorems.md`.

**Proof of (2).** Fix any $(e,n)\in\mathbb{N}^2$ and any integer $M\ge 0$. Any $J_0^{\oplus N}$-holomorphic rational chain from $a^N$ to $L_{eP,nP}(\mathbb{C})$ of total $\omega_{\mathrm{KE}}^{\oplus N}$-area $\le M$ may be purged of constant components; every remaining component starts in $Z(\mathbb{C})^N$ (by induction along the chain from $a^N\in Z(\mathbb{C})^N$) and therefore has $\omega_{\mathrm{KE}}^{\oplus N}$-area at least $\alpha\ge 2$. Hence there are at most $\lfloor M/\alpha\rfloor$ nonconstant components, each algebraic of $\mathcal{O}_{\mathbb{P}^m}(1)$-degree at most $\lfloor M/\alpha\rfloor$ in every coordinate of $Y^N$. Because $Y^N$, $a^N$, and $L_{eP,nP}$ are defined over $\mathbb{Q}$ by equations computable from $(e,n)$, the existence of such a chain over $\mathbb{C}$ is expressible by a single existential first-order sentence in the language of rings. By Tarski's quantifier elimination for $\mathrm{ACF}_0$, the predicate "$\mathcal{E}_{J_0^{\oplus N}}(e,n)\le M$" is uniformly decidable in $(e,n,M)$. If a total computable function $F\colon\mathbb{N}^2\to\mathbb{R}_{>0}$ satisfied $\mathcal{E}_{J_0^{\oplus N}}(e,n)\le F(e,n)$ for all but finitely many $(e,n)$ with $n\in W_e$, then testing $\mathcal{E}_{J_0^{\oplus N}}(e,n)\le \lfloor F(e,n)\rfloor$ (with a finite lookup table for exceptions) would decide $\{(e,n):n\in W_e\}$, contradicting the undecidability of the halting set.

**Proof of (3).** Suppose $n\notin W_e$ and $E>0$, and suppose for contradiction that there exist $J_\nu\to J_0^{\oplus N}$ in $C^\infty$ and $J_\nu$-holomorphic rational chains $(u_{\nu,1},\dots,u_{\nu,r_\nu})$ from $a^N$ to $L_{eP,nP}(\mathbb{C})$ of total $\omega_{\mathrm{KE}}^{\oplus N}$-area $\le E$. Because $Y(\mathbb{C})^N$ is closed and $J_\nu\to J_0^{\oplus N}$ in $C^\infty$, there exists a uniform lower bound $\hbar>0$ on the $\omega_{\mathrm{KE}}^{\oplus N}$-area of any nonconstant $J_\nu$-holomorphic sphere (Gromov monotonicity). Discarding constant components gives $1\le r_\nu\le \lfloor E/\hbar\rfloor$. Gluing the spheres sequentially at their junction points gives a sequence of connected genus-zero $J_\nu$-holomorphic stable maps $v_\nu\colon \Sigma_\nu\to Y(\mathbb{C})^N$ with two marked points $z_1,z_2$ satisfying $v_\nu(z_1)=a^N$, $v_\nu(z_2)\in L_{eP,nP}(\mathbb{C})$, and total area $\le E$. By Gromov's compactness theorem and compactness of $L_{eP,nP}(\mathbb{C})$, a subsequence converges in the Gromov topology to a genus-zero $J_0^{\oplus N}$-holomorphic stable map $v_\infty\colon\Sigma_\infty\to Y(\mathbb{C})^N$ with $v_\infty(z_1)=a^N$ and $v_\infty(z_2)\in L_{eP,nP}(\mathbb{C})$. The irreducible components of $\Sigma_\infty$ along the unique path in its dual tree from $z_1$ to $z_2$ form a $J_0^{\oplus N}$-holomorphic rational chain from $a^N$ to $L_{eP,nP}(\mathbb{C})$, contradicting $\mathcal{E}_{J_0^{\oplus N}}(e,n)=+\infty$.

**Proof of (4).** Let $B\in H_2(Y(\mathbb{C});\mathbb{Z})$ satisfy $\omega_{\mathrm{KE}}(B)>0$. Since $[\omega_{\mathrm{KE}}]=-c_1(TY)$ and $c_1(TY)\cdot B\in\mathbb{Z}$, we have $c_1(TY)\cdot B = -\omega_{\mathrm{KE}}(B) \le -1$. Let $\mathcal{J}^\ell:=\mathcal{J}_\tau^\ell(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ ($\ell\ge 2$) and let $\mathcal{M}_{0,1}^*(Y,B;\mathcal{J}^\ell)$ be the universal moduli space of simple $J$-holomorphic spheres in class $B$ with one marked point $z_1\in\mathbb{CP}^1$. At $(u,z_1,J)$, the linearized operator $L_0\colon W^{1,p}_{z_1}(u^*TY)\oplus T_J\mathcal{J}^\ell \to L^p(\Lambda^{0,1}\otimes u^*TY)$ is surjective: if $\eta\in L^q$ annihilates $\mathrm{im}(L_0)$, then $D_u^*\eta=0$ on $\mathbb{CP}^1\setminus\{z_1\}$, so $\eta$ is smooth there; varying $Y\in T_J\mathcal{J}^\ell$ supported near $u(z_0)$ for an injective point $z_0\in U_{\mathrm{inj}}(u)\setminus\{z_1\}$ forces $\eta\equiv 0$ on $U_{\mathrm{inj}}(u)\setminus\{z_1\}$, hence $\eta\equiv 0$ on $\mathbb{CP}^1\setminus\{z_1\}$ by Aronszajn unique continuation. Thus $\mathrm{ev}_1$ is a submersion.

For any smooth submanifold $Q\subset Y(\mathbb{C})$ of real dimension $q$, $\mathrm{ev}_1^{-1}(Q)\to\mathcal{J}^\ell$ is Fredholm of real index $2c_1(TY)\cdot B - 4 + q$:
- for $Q=\{a\}$ ($q=0$), $\mathrm{ind}\le -6<0$;
- for $Q=i(E^2)(\mathbb{C})$ ($q=4$), $\mathrm{ind}\le -2<0$.

By Sard–Smale, Taubes' $C^\infty$ argument, and factoring every nonconstant $J$-holomorphic sphere through a simple one, intersecting over all $B$ with $\omega_{\mathrm{KE}}(B)>0$ yields a Baire comeager set $\mathcal{J}_{\mathrm{reg}}(a)$ for which no nonconstant $J$-holomorphic sphere meets $i(E^2)(\mathbb{C})$ (in particular $a$). Thus $[a]_{R,J}=\{a\}$, and similarly on $Y(\mathbb{C})^N$ we get $\mathcal{E}_J(e,n)=+\infty$ for all $e+n\ge 1$.

For Gromov–Witten vanishing, for any $J\in\mathcal{J}_{\mathrm{reg}}(a)$ and $B\ne 0$, if $(u,\Sigma,z_1,\dots,z_k)\in \overline{\mathcal{M}}_{0,k}(Y,B;J)$ satisfied $u(z_1)=a$, following the shortest dual-tree path from the component of $z_1$ to the nearest nonconstant component yields a nonconstant $J$-holomorphic sphere through $a$, contradiction. Hence $\mathrm{ev}_1(\overline{\mathcal{M}}_{0,k}(Y,B;J))\subset Y(\mathbb{C})\setminus\{a\}$, so $\mathrm{ev}_1^*([\mathrm{pt}])=0$ and $\mathrm{GW}_{0,k,B}^Y([\mathrm{pt}],\alpha_2,\dots,\alpha_k)=0$.

For the wall codimension, $\mathcal{J}_{\mathrm{sph}}^{\le E}(a)$ is closed by Gromov compactness and the dual-tree path extraction. For $0\le k\le 4$, parametric transversality on $D^{k+1}$ rel $\partial D^{k+1}$ gives Fredholm index $2c_1(TY)\cdot B - 4 + (k+1) \le -6 + 5 = -1 < 0$, yielding smooth null-homotopy in $\mathcal{J}_\tau\setminus\mathcal{J}_{\mathrm{sph}}(a)$ and $\pi_k(\mathcal{J}_\tau\setminus\mathcal{J}_{\mathrm{sph}}^{\le E}(a))=0$.

**Proof of (5).** Since $B$ is connected, $\mathrm{GW}_{0,2,A}^M([\mathrm{pt}],\mathrm{PD}([L_t]))$ is independent of $t\in B$. If nonzero for some $A$, then $\overline{\mathcal{M}}_{0,2}(M,A;J_0)\times_{\mathrm{ev}}(\{a\}\times L_t)\ne\varnothing$ for all $t\in B$, contradicting non-constancy. $\blacksquare$

### Why New

Establishes an exact quantitative **Kähler-vs.-symplectic dichotomy** on a simply connected Kähler–Einstein manifold: at $J_0$ the minimal symplectic area $\mathcal{E}_{J_0^{\oplus N}}(e,n)$ grows faster than every computable function on the halting set while non-connectivity at bounded energy is $C^\infty$-open, yet generic perturbations arbitrarily $C^\infty$-close to $J_0$ collapse $[a]_{R,J}$ to $\{a\}$ across a wall of real codimension $\ge 6$ and kill all point-constrained genus-zero Gromov–Witten invariants.

### Weakest Step

Gromov–Witten vanishing in (4) invokes the standard support property of the symplectic virtual fundamental class ($\mathrm{ev}_1^*([\mathrm{pt}])=0$ whenever $\mathrm{ev}_1(\overline{\mathcal{M}}_{0,k}(Y,B;J))\subset Y(\mathbb{C})\setminus\{a\}$).

---

## Theorem 2: Real Symplectic Fragility of $\Sigma^1_1$-Complete Real Rational-Chain Closures

### Statement

Let $(Y(\mathbb{C}),\omega_{\mathrm{KE}},J_0)$ and $L_{eP,q}\subset Y^N$ be as in Theorem 1, let $\tau\colon Y(\mathbb{C})\to Y(\mathbb{C})$ be complex conjugation, and let $\mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}}):=\{J\in\mathcal{J}(Y(\mathbb{C}),\omega_{\mathrm{KE}}):\tau^*J=-J\}$. A *real $J$-holomorphic sphere* is a $J$-holomorphic map $u\colon(\mathbb{CP}^1,c)\to (Y(\mathbb{C}),\tau)$ with $u\circ c=\tau\circ u$ ($c(z)=\bar z$). Let $\mathcal{J}^\tau_{\mathrm{sph}}(a)\subset \mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ (resp. $\mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a)$) be the locus of structures admitting *any* nonconstant $J$-holomorphic sphere—$\tau$-invariant or not—passing through $a$ (resp. of $\omega_{\mathrm{KE}}$-area $\le E$). Then:

1. **(Real Kähler–Einstein geometry)** $\tau$ is an anti-symplectic involution ($\tau^*\omega_{\mathrm{KE}}=-\omega_{\mathrm{KE}}$) whose fixed locus $Y(\mathbb{R})=\mathrm{Fix}(\tau)$ is a nonempty closed Lagrangian submanifold of $(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ containing $a$. For every $e\in\mathbb{N}$ and $q\in E(\mathbb{R})$, $L_{eP,q}(\mathbb{R})\subset Y(\mathbb{R})^N$ is a closed isotropic $2d$-torus in $(Y(\mathbb{C})^N,\omega_{\mathrm{KE}}^{\oplus N})$ which is Lagrangian inside $L_{eP,q}(\mathbb{C})$.
2. **($\Sigma^1_1$-complete real rational-chain closure at $J_0$)** Two points of $Y(\mathbb{R})$ are joined by a finite chain of real $J_0$-holomorphic spheres (whose real loci meet sequentially in $Y(\mathbb{R})$) if and only if they are Manin $R$-equivalent over $\mathbb{R}$. Setting
   $$
   \mathcal{R}_{J_0}(e) \;:=\; \bigl\{q\in E(\mathbb{R}) : \text{there is a finite chain of real }J_0^{\oplus N}\text{-holomorphic spheres from }a^N\text{ to }L_{eP,q}(\mathbb{R})\bigr\},
   $$
   the set $\bigl\{e\in\mathbb{N} : \overline{\mathcal{R}_{J_0}(e)}^{\,E(\mathbb{R})}\text{ is uncountable}\bigr\}$ is $\Sigma^1_1$-complete under computable many-one reductions.
3. **(Real generic-$J$ collapse and codimension-$3$ wall)**
   - There exists a Baire comeager subset $\mathcal{J}^\tau_{\mathrm{reg}}(a)\subset \mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ (dense in $C^\infty$ near $J_0$) disjoint from $\mathcal{J}^\tau_{\mathrm{sph}}(a)$; in particular, for every $J\in\mathcal{J}^\tau_{\mathrm{reg}}(a)$, no nonconstant $J$-holomorphic sphere (real, antipodal, or non-invariant) passes through $a$, so $[a]_{R,J}^{\mathbb{R}}=\{a\}$.
   - For every $E>0$ and $k\in\{0,1\}$, $\mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a)$ is closed in $\mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ and $\pi_k\bigl(\mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a)\bigr)=0$. Moreover, every smooth map $S^k\to \mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}^\tau_{\mathrm{sph}}(a)$ ($k\in\{0,1\}$) extends to a smooth map $D^{k+1}\to \mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})\setminus \mathcal{J}^\tau_{\mathrm{sph}}(a)$.

### Sources Combined

- `EightManinClassTheorems/EightManinClassTheorems.md` (Section 6, Appendix).
- Aubin–Yau uniqueness of Kähler–Einstein metrics; Chow/GAGA and $\mathrm{Gal}(\mathbb{C}/\mathbb{R})$-descent.
- Real pseudo-holomorphic curve transversality and finite intersection of distinct simple $J$-holomorphic spheres (McDuff–Salamon, Proposition 2.4.7).

### Proof

**Proof of (1).** Since $Y$ and $K_Y$ are defined over $\mathbb{Q}\subset\mathbb{R}$, $\tau^*J_0=-J_0$ and $\tau^*c_1(K_Y)=-c_1(K_Y)$. Thus $-\tau^*\omega_{\mathrm{KE}}$ is a Kähler–Einstein form in $c_1(K_Y)$, so $-\tau^*\omega_{\mathrm{KE}}=\omega_{\mathrm{KE}}$ by Aubin–Yau uniqueness. Hence $Y(\mathbb{R})=\mathrm{Fix}(\tau)$ is a closed Lagrangian submanifold containing $a$, and each $L_{eP,q}(\mathbb{R})\cong (S^1)^{2d}$ is Lagrangian in $L_{eP,q}(\mathbb{C})$ and isotropic in $Y(\mathbb{C})^N$.

**Proof of (2).** By Chow/GAGA and Galois descent, real $J_0$-holomorphic spheres biject with $\mathbb{R}$-morphisms $\mathbb{P}^1_{\mathbb{R}}\to Y_{\mathbb{R}}$, so real $J_0$-holomorphic rational-chain equivalence coincides with Manin $R$-equivalence over $\mathbb{R}$. By Section 6 of `EightManinClassTheorems/EightManinClassTheorems.md`, $\mathcal{R}_{J_0}(e)=\{nP:n\in W_e\}$ and its $2$-to-$1$ affine $x$-coordinate image $H_e=\{x(nP):n\ge 1,\;n\in W_e\}$ has $\Sigma^1_1$-complete uncountability of $\overline{H_e}^{\,\mathbb{R}}$; hence the same holds for $\overline{\mathcal{R}_{J_0}(e)}^{\,E(\mathbb{R})}$.

**Proof of (3).** Factor any nonconstant $J$-holomorphic sphere $u$ through $a$ as $u=v\circ\phi$ with $v$ simple passing through $a$. There are two cases for $v$:
- **$\tau$-invariant simple $v$:** $\tau(\mathrm{im}(v))=\mathrm{im}(v)$ implies $\tau\circ v=v\circ\tilde\sigma$ with $\tilde\sigma\in\{c,\sigma_0\}$ ($\sigma_0(z)=-1/\bar z$) up to $\mathrm{PSL}_2(\mathbb{C})$. For $z_0\in\mathbb{CP}^1$ with $v(z_0)=a$, the linearized evaluation operator $L_0^\tau\colon W^{1,p}_{z_0}(v^*TY)^\tau\oplus T_J\mathcal{J}^{\tau,\ell}\to L^p(\Lambda^{0,1}\otimes v^*TY)^\tau$ is surjective: any $\eta$ annihilating $\mathrm{im}(L_0^\tau)$ satisfies $D_v^*\eta=0$ on $\mathbb{CP}^1\setminus\{z_0,\tilde\sigma(z_0)\}$, and varying $Y=\tilde Y-\tau^*\tilde Y$ supported on $B_*\sqcup\tau(B_*)$ around $v(z_*)$ for $z_*\in U_{\mathrm{inj}}(v)\setminus(\mathrm{Fix}(\tilde\sigma)\cup\{z_0,\tilde\sigma(z_0)\})$ forces $\eta\equiv 0$. The Fredholm index is $c_1(TY)\cdot B - 2 \le -3$ (when $\tilde\sigma=c$, $z_0\in\mathbb{RP}^1$) and $-\dim_{\mathbb{C}}Y + c_1(TY)\cdot B - 1 \le -9$ (when $z_0\notin\mathrm{Fix}(\tilde\sigma)$).
- **Non-invariant simple $v$:** $\mathrm{im}(v)\ne\tau(\mathrm{im}(v))$, so the distinct simple $J$-holomorphic spheres $v$ and $\tau\circ v$ intersect in at most finitely many points (McDuff–Salamon, Proposition 2.4.7). Hence $\{z\in U_{\mathrm{inj}}(v):v(z)\notin\tau(\mathrm{im}(v))\}$ is open and dense in $\mathbb{CP}^1$, so variations $Y=\tilde Y-\tau^*\tilde Y$ supported near $v(z_*)$ away from $\tau(\mathrm{im}(v))$ are unconstrained on $v$, making $\mathrm{ev}_1$ a submersion with Fredholm index $2c_1(TY)\cdot B - 4 \le -6 < 0$.

By Sard–Smale and Taubes' $C^\infty$ argument, a comeager set $\mathcal{J}^\tau_{\mathrm{reg}}(a)\subset \mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$ is disjoint from $\mathcal{J}^\tau_{\mathrm{sph}}(a)$. By Gromov compactness (noting that a Gromov limit of spheres through $a$ of area $\in [1,E]$ always contains a nonconstant sphere component—invariant or conjugate-paired—through $a$ of area $\le E$), $\mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a)$ is closed in the contractible space $\mathcal{J}^\tau(Y(\mathbb{C}),\omega_{\mathrm{KE}})$. For $k\in\{0,1\}$, parametric transversality on $D^{k+1}$ gives worst-case index $\max(-3,-6)+(k+1)\le -1<0$, proving both $\pi_k(\mathcal{J}^\tau\setminus\mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a))=0$ and smooth null-homotopy in $\mathcal{J}^\tau\setminus\mathcal{J}^\tau_{\mathrm{sph}}(a)$. $\blacksquare$

### Why New

Connects the $\Sigma^1_1$-complete real Manin $R$-equivalence closure of `EightManinClassTheorems/EightManinClassTheorems.md` to real symplectic geometry, handling all three sphere types ($\sigma=c$, $\sigma=\sigma_0$, and conjugate non-invariant pairs) to prove a codimension-$3$ real fragility wall around $J_0$.

### Weakest Step

Invokes McDuff–Salamon (Proposition 2.4.7) for finiteness of intersections of two distinct simple $J$-holomorphic spheres in the non-invariant case.

---

## Theorem 3: Total Sphere-Freeness, High-Codimension Wall Structure, and Complete Gromov–Witten Vanishing on the Isolated-Fibre Manin Variety

### Statement

Let $Y/\mathbb{Q}$ be the smooth projective canonically polarized variety of `UniversalManinREquivalence/UniversalRChains.md` (Section 3, applying to any of its variants), of complex dimension $D_0=\dim_{\mathbb{C}}Y\ge m+\dim Z\ge 3$, cut out in $V=\mathbb{P}^m\times B_*$ ($B_*=C^N$, $g(C)\ge 1$) by $c>m+D_0$ sections of $\mathcal{O}_{\mathbb{P}^m}(a_0)\boxtimes H^b$ with $a_0>m+1$. Equip $Y(\mathbb{C})$ with the exact Fubini–Study Kähler form $\omega\in c_1\bigl((\mathcal{O}_{\mathbb{P}^m}(1)\boxtimes H)|_Y\bigr)$. Put
$$
K_0 \;:=\; 2(ca_0-m-1-D_0+3) - 2 \;\ge\; 40.
$$
Then:

1. **(Topological spherical proportionality)** For every spherical homology class $B\in\mathrm{im}\bigl(\pi_2(Y(\mathbb{C}))\to H_2(Y(\mathbb{C});\mathbb{Z})\bigr)$, $\pi_*B=0$ in $H_2(B_*(\mathbb{C});\mathbb{Z})$, and consequently $\omega(B)\in\mathbb{Z}$ and $c_1(TY)\cdot B = -(ca_0-m-1)\,\omega(B)$. For every $J\in\mathcal{J}_\tau(Y(\mathbb{C}),\omega)$ and every nonconstant $J$-holomorphic sphere $u$, $\int_{\mathbb{CP}^1} u^*\omega\in\mathbb{Z}_{\ge 1}$ and $c_1(TY)\cdot [u]\le -(ca_0-m-1)<-D_0$.
2. **(Total generic-$J$ sphere-freeness and complete genus-zero Gromov–Witten vanishing)** There exists a Baire comeager subset $\mathcal{J}_{\mathrm{reg}}\subset\mathcal{J}_\tau(Y(\mathbb{C}),\omega)$ (dense in $C^\infty$ near $J_0$) such that for every $J\in\mathcal{J}_{\mathrm{reg}}$, $\overline{\mathcal{M}}_{0,k}(Y,B;J)=\varnothing$ for all $B\in H_2(Y(\mathbb{C});\mathbb{Z})\setminus\{0\}$ and all $k\ge 0$. Consequently,
   $$
   \mathrm{GW}_{0,k,B}^Y(\alpha_1,\dots,\alpha_k)=0 \qquad \forall\,B\ne 0,\;\forall\,k\ge 0,\;\forall\,\alpha_1,\dots,\alpha_k\in H^*(Y(\mathbb{C});\mathbb{Q}).
   $$
3. **(High-codimension wall topology)** For every $0\le k\le K_0$ and every $E>0$, $\mathcal{J}_{\mathrm{sph}}^{\le E}(Y,\omega)$ is closed in $\mathcal{J}_\tau(Y(\mathbb{C}),\omega)$ and $\pi_k\bigl(\mathcal{J}_\tau(Y(\mathbb{C}),\omega)\setminus \mathcal{J}_{\mathrm{sph}}^{\le E}(Y,\omega)\bigr) = 0$. Moreover, every smooth map $S^k\to \mathcal{J}_\tau(Y(\mathbb{C}),\omega)\setminus \mathcal{J}_{\mathrm{sph}}(Y,\omega)$ ($0\le k\le K_0$) extends smoothly to $D^{k+1}$ avoiding $\mathcal{J}_{\mathrm{sph}}(Y,\omega)$.

### Sources Combined

- `UniversalManinREquivalence/UniversalRChains.md` (Sections 2–4).
- McDuff–Salamon, *J-holomorphic Curves and Symplectic Topology* (2nd ed.), Proposition 2.5.1, Theorem 3.1.5–3.1.6, Theorem 5.3.1.

### Proof

Since $m\ge 2$, $D_0\ge 3$, $a_0\ge m+2$, and $c\ge m+D_0+1$, we have $ca_0-m-1-D_0\ge m^2+2m+mD_0+D_0+1\ge 18$, so $K_0\ge 40$.

Since $g(C)\ge 1$, $\pi_2(B_*(\mathbb{C}))=\pi_2(C(\mathbb{C}))^N=0$, so every spherical class $B$ satisfies $\pi_*B=0$. Adjunction gives $K_Y=(\mathcal{O}_{\mathbb{P}^m}(ca_0-m-1)\boxtimes(K_{B_*}\otimes H^{\otimes cb}))|_Y$, while $[\omega]=c_1(\mathcal{O}_{\mathbb{P}^m}(1)\boxtimes H)|_Y$. Pairing with $B$ kills the $B_*$-factors, yielding $\omega(B)\in\mathbb{Z}$ and $c_1(TY)\cdot B=-(ca_0-m-1)\omega(B)$, proving (1).

For every spherical $B$ with $\omega(B)>0$, $\mathrm{vdim}_{\mathbb{R}}\mathcal{M}_{0,0}^*(Y,B;J)=2(D_0+c_1(TY)\cdot B-3)\le -(K_0+2)<0$. Standard transversality gives a comeager $\mathcal{J}_{\mathrm{reg}}$ with no nonconstant $J$-holomorphic spheres at all, hence $\overline{\mathcal{M}}_{0,k}(Y,B;J)=\varnothing$ for all $B\ne 0$ and $\mathrm{GW}_{0,k,B}^Y\equiv 0$, proving (2). For $0\le k\le K_0$, parametric transversality on $D^{k+1}$ has index $\le -(K_0+2)+(K_0+1)=-1<0$, and Gromov compactness closes $\mathcal{J}_{\mathrm{sph}}^{\le E}(Y,\omega)$, proving (3). $\blacksquare$

### Why New

On the isolated-fibre Manin variety of `UniversalManinREquivalence/UniversalRChains.md`, asphericity of $B_*=C^N$ forces exact topological spherical proportionality for the repo's exact Fubini–Study form $\omega$, yielding *total* generic-$J$ sphere-freeness (no point constraint needed), literal emptiness of all $B\ne 0$ moduli spaces, complete vanishing of all genus-zero Gromov–Witten invariants, and wall codimension $K_0\ge 40$.

### Weakest Step

None; every step is completely self-contained from $\pi_2(C^N)=0$, adjunction, and standard $J$-holomorphic transversality.

---

## Candidates Examined and Killed

| Candidate | Why Examined | Reason Killed |
| --- | --- | --- |
| **K1:** Undecidability of complex/real $J_0$-holomorphic rational-chain connectivity on the `UniversalManinREquivalence/UniversalRChains.md` variety $Y$ | Natural first attempt to import `UniversalRChains.md` directly into symplectic geometry | **False over $\mathbb{C}$ and $\mathbb{R}$.** The witness scheme $W$ includes $\operatorname{Spec}\mathbb{Q}(\sqrt{2})\times A^2$, so $W(\mathbb{R})$ and $W(\mathbb{C})$ surject onto $A(\mathbb{R})^2$ and $A(\mathbb{C})^2$; every pair is joined by a 4-line chain of area $4$. |
| **K2:** Generic-$\omega_A$-tamed collapse of all $J$-holomorphic spheres on the `EightManinClassTheorems/EightManinClassTheorems.md` variety $Y$ | Attempt to use the repo's Fubini–Study form $\omega_A$ without point constraints | **Blocked.** $\omega_A$ is not proportional to $c_1(K_Y)$, and even for $\omega_{\mathrm{KE}}$, spherical classes with $c_1(K_Y)\cdot B=1$ give $\mathrm{vdim}_{\mathbb{R}}\mathcal{M}_{0,0}^*>0$. Fixed in Theorem 1 via $\omega_{\mathrm{KE}}$ + point constraint $\mathrm{ev}_1=a$. |
| **K3:** Closing $\mathcal{J}^{\tau,\le E}_{\mathrm{sph}}(a)$ using *only* $\tau$-invariant spheres | First draft of Theorem 2(3) | **Blocked by conjugate bubbling.** A sequence of $\tau$-invariant spheres through $a$ can bubble into a conjugate pair $C\cup\tau(C)$ of non-invariant spheres meeting at $a$. Fixed in Theorem 2(3) by excluding non-invariant simple spheres through $a$ as well. |
