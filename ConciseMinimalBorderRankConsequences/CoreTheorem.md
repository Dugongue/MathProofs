# Minimal border rank of concise square-zero tensors: the core theorem in its strongest form

> Informal written proofs for review; not independently audited, not formalised. Abbreviations: **CU** is the repository package [ConciseUniversality](../ConciseUniversality/); **2P** is the package [MinimalBorderRankOfConciseTensorsIsNPHard](../MinimalBorderRankOfConciseTensorsIsNPHard/) (its Theorem 3.2 is called **H4**); **HI** is the hardness input, the NP-hardness of minimal border rank on concise square-zero tensors proved in CU (Hardness.md) and independently in 2P. "The earlier package" is 2P. Both are unaudited, so every result stated modulo them inherits that status.

## Conventions

$K$ is a field, $\bar K$ an algebraic closure, $O=K[[\varepsilon]]$, $F=K((\varepsilon))$. Tensors live in $K^n\otimes M\otimes M^*$ with $M=K^n$; the first factor indexes slices, so $T=\sum_j f_j\otimes T_j$ with $T_j\in\operatorname{End}(M)$.

- **$K$-border rank** (algebraic definition, as in Bürgisser–Clausen–Shokrollahi Ch. 15 and 20): $T$ has $K$-border rank at most $n$ if for some $h\ge0$ there are $a_i,b_i,c_i$ with coordinates in $K[\varepsilon]$ such that $\sum_{i=1}^n a_i\otimes b_i\otimes c_i=\varepsilon^hT+O(\varepsilon^{h+1})$. The least such $h$ is the **approximation degree**. Over an algebraically closed field, $K$-border rank $\le n$ is the same as membership in the Zariski closure $V_n$ of the rank-$\le n$ locus. This is classical; I did not re-read the source statement. Over $\mathbb C$ the Zariski and Euclidean closures agree.
- **cMBR$_K$**: given a concise tensor in $K^n\otimes K^n\otimes K^n$ from the class below, decide whether its $K$-border rank is $n$. **cMBR$_{K,h}$**: decide whether it has $K$-border rank $n$ with approximation degree at most $h$ (with $h$ fixed, or given in unary).
- **The square-zero class** (from the earlier package MinimalBorderRankOfConciseTensorsIsNPHard). Fix $a+b=n=r+1$, $M=M_0\oplus M_1$ with $\dim M_0=a$ and $\dim M_1=b$. For $R\in\operatorname{Hom}(M_0,M_1)$ let $\iota(R)$ be $R$ placed in the lower-left block. For $\tau=(\tau_1,\dots,\tau_r)$ independent in $\operatorname{Hom}(K^{N_0},K^{N_1})$, with $N_0\le a$ and $N_1\le b$ embedded by zero padding, put
  $$T_\tau=f_0\otimes \mathrm{Id}_M+\sum_{k=1}^r f_k\otimes\iota(\tau_k).$$
  $T_\tau$ is concise and $1_A$-generic, and its nonidentity slices multiply to zero pairwise and with themselves. Write $U_0=\operatorname{span}(\tau_k)$. $\tau$ is called concise if $\bigcap_k\ker\tau_k=0$ and $\sum_k\operatorname{im}\tau_k=K^{N_1}$; restricting to the support always achieves this. This class is exactly the one of ConciseUniversality: identity slice plus a basis of pairwise-annihilating matrices supported in a corner. Everything below also applies to the rank-one-basis subclass.
- **Circuit**: $r+1$ rank-one matrices $R_0,\dots,R_r$ spanning an $r$-dimensional space whose unique relation up to scale has every coefficient nonzero. Rescaled, $\sum_kR_k=0$. $C_{r+1}(L)$ denotes the set of $r$-spaces over a field $L$ spanned by circuits.
- **H2N**: projective feasibility of homogeneous integer forms, degrees in unary. **HN**: affine feasibility. **APS**: approximate polynomial satisfiability. Reductions are deterministic polynomial-time many-one in the bit model unless stated otherwise.
- "The lift lemma" means the following statement from the repository package ConciseUniversality, Corner.md (Lemma 3 together with "a binary lift for bounded support"), used in Hardness.md §1. Its extension-theorem form is checked line by line in AffineVersusProjective.md of the earlier package. Let $A$ be a matrix space with a basis $M_1,\dots,M_s$. There are explicit integer rank-one matrices $B_{j,f}$, with $j\le s$ and $f\le 2\ell^2$ (and $\ell=5p$ for a prime $p>2H$, $p\ne5$, where $H$ is the row size of $A$), in a larger square block of side $O(H+\ell s)$, such that:
  - (L1) the $B_{j,f}$ are independent and $\sum_fJ_fB_{j,f}=M_j\oplus0$ with signs $J_f=\pm1$;
  - (L2) $W=\operatorname{span}(B_{j,f})$ meets the original block in exactly $A$, and the projective rank-one scheme of $W$ is that of $A$ disjoint union the $2\ell^2s$ points $B_{j,f}$, each reduced and isolated;
  - (L3) everything holds over every field, with integer entries, in polynomial size.

  This is an unrefereed repository package. I read its statement and proof.

## 1. Verdict table

| # | Claim | Status | Rests on | New relative to ConciseUniversality (CU) and the earlier package MinimalBorderRankOfConciseTensorsIsNPHard (2P)? |
|---|---|---|---|---|
| 1 | **Degree-2 sufficiency.** If $U_0\in C_{r+1}(K)$ (an exact circuit over $K$, $\tau$ concise, $N_0+N_1\le r+1$), then $T_\tau$ has $K$-border rank $n$ with an explicit approximation of degree 2 over $K$, for every field $K$ | PROVED | §2.1, self-contained | partly: 2P has the two-parameter limit over $\mathbb C$, and CU Lemma 1 has degree 2 after a closure step. The single explicit polynomial curve, the degree bound and the arbitrary field are new |
| 2 | **Necessity over any field.** If $T_\tau$ has $K$-border rank $n$, there is a circuit over $F=K((\varepsilon))$ whose saturated lattice reduces to $U_0$ | PROVED | §2.2 | partly: 2P proves it over $\mathbb C$ with Euclidean limits |
| 3 | **Exact criterion in every characteristic.** Over algebraically closed $K$: $T_\tau\in V_n$ iff $U_0\in\overline{C_{r+1}}$ (Zariski) | PROVED-MODULO | 1, 2, and the classical curve characterisation of $V_n$ | partly: 2P is over $\mathbb C$ |
| 4 | **Collision lemma in every characteristic.** If $r\ge2$ and the rank-one scheme of $\mathbb P(U_0)$ consists of at most $r$ reduced isolated points, then $T_\tau\notin V_n$ | PROVED | 2, §2.3 | partly: 2P Prop 2.4 is over $\mathbb C$. The observation that it replaces the Hilbert-function test for one copy is new |
| 5 | **Simplest gadget, exact circuits.** A NAE-3SAT system of quadrics $z_v^2=z_0^2$, $(\pm z_{v_1}\pm z_{v_2}\pm z_{v_3})^2=z_0^2$, whose projective zeros all have every coordinate $\pm1$, gives one integer tensor per instance. Over every field of characteristic $\ne2$, yes-instances have an exact circuit over the prime field, hence approximation degree 2; no-instances are outside $V_n(\bar K)$ | PROVED-MODULO | lift lemma (CU), 1, 4 | yes in form: no Veronese step, no column trick, no randomness, no generic-basis closure, no Hilbert test. NP-hardness over $\bar K$ itself is not new (CU) |
| 6 | **Finite fields.** For every field $K$ of characteristic $\ne2$, including every $\mathbb F_q$ with $q$ odd: cMBR$_K$ (algebraic definition) is NP-hard; for every fixed $h\ge2$, cMBR$_{\mathbb F_q,h}$ is **NP-complete** | PROVED-MODULO | 5 | yes |
| 7 | **Degree-bounded problem over $\mathbb Q$.** For every fixed $h\ge2$ (or $h$ in unary), cMBR$_{\mathbb C,h}$ on rational input is NP-hard and lies in HN. Hence it lies in AM under GRH, by Koiran's theorem (not re-read) | PROVED-MODULO | 5 and Koiran's theorem | yes |
| 8 | **Deterministic H2N-hardness** of cMBR over every algebraically closed field | PROVED-MODULO | CU Hardness §1 combined with the Veronese and quadric steps (item A1 of AffineVersusProjective.md in the earlier package) | **no**: already in CU §1; this supersedes 2P's randomised Cor. 3.3 |
| 9 | **H2N-hardness of the degree-bounded problem** cMBR$_{h(\cdot)}$ with $h$ polynomial | PARTIAL | sketch §3.2 (cyclic change of variables along a curve); degree bookkeeping not completed | yes if completed |
| 10 | **Upper bound** cMBR$_{\mathbb C}\le$ APS; hence in PSPACE and in the counting hierarchy | PROVED-MODULO | trivial reduction; the APS upper bounds are preprints | no |
| 11 | **Section theorem to single-instance HN-hardness** by any reduction continuous in the input coefficients | KILLED | item C1 of AffineVersusProjective.md in the earlier package: the yes-set of cMBR is closed per format | no (inherited); applied here |
| 12 | The same continuity obstruction **does not apply** to cMBR$_h$, whose yes-set is constructible and not closed in general | PROVED (observation) | §3.3 | yes |
| 13 | Exact class of cMBR: complete for H2N? HN-hard? | OPEN | between H2N and APS; see §3 | — |
| 14 | **(d)** Is the approximation degree polynomially bounded on the class? (If yes, cMBR $\in$ HN.) | OPEN | exact circuits give 2 (claim 1). Ganesh–Koiran–Oliveira's polynomial bounds never apply here (§4) | partly: the reduction to circuit approach and the non-applicability are new |
| 15 | Distance bound for no-instances | PARTIAL | for the NAE gadget the quadric part has a $1/\mathrm{poly}$ gap (§5); the lift part is open | yes for the proved part |
| 16 | Characteristic 2 over the prime field $\mathbb F_2$ (algebraic definition) | OPEN | the all-nonzero-coordinate trick fails, since $\mathbb F_2$ has one nonzero element. Over $\mathbb F_{4^k}$ use 3-colouring with colours $1,\omega,\omega^2$ (§2.4) | — |

## 2. Results and proofs

### 2.1 Claim 1: an exact circuit gives an explicit degree-2 approximation, over any field

**Theorem 1.** Let $K$ be any field and $\tau$ concise with $N_0\le a$, $N_1\le b$, $a+b=n=r+1$. Suppose $U_0$ is spanned by a circuit $R_k=\gamma_k\beta_k^{\mathsf T}$, $k=0,\dots,r$, with $\sum_kR_k=0$, $\beta_k\in K^{N_0}$, $\gamma_k\in K^{N_1}$. Then there are $c_k(s)\in K[s]^n$, $w_k(s)\in K[s]^n$ and $z_k(s)\in K[s]^n$ of degree at most 2 with
$$\sum_{k=0}^r c_k(s)\otimes w_k(s)\otimes z_k(s)=s^2\,T_\tau+O(s^3).$$
In particular $T_\tau$ has $K$-border rank $n$ with approximation degree at most 2.

*Proof.* Let $\hat B$ ($N_0\times n$) and $\hat\Gamma$ ($N_1\times n$) have columns $\beta_k$ and $\gamma_k$. Then $\hat B\hat\Gamma^{\mathsf T}=(\sum_kR_k)^{\mathsf T}=0$, so $\operatorname{row}\hat B\perp\operatorname{row}\hat\Gamma$ for the standard bilinear form on $K^n$. Conciseness of $\tau$ and the fact that the $R_k$ span $U_0$ give $\operatorname{rank}\hat B=N_0$ and $\operatorname{rank}\hat\Gamma=N_1$.

Choose $X$ with $\operatorname{row}\hat B\subseteq X\subseteq(\operatorname{row}\hat\Gamma)^\perp$ and $\dim X=a$. This is possible since $N_0\le a\le n-N_1$. Put $Y=X^\perp$, so $\dim Y=b$ and $Y\supseteq\operatorname{row}\hat\Gamma$; double orthogonals behave as usual over every field. Let $H$ ($(a-N_0)\times n$) and $G$ ($(b-N_1)\times n$) complete bases of $X$ and $Y$. Put
$$\Phi=\begin{pmatrix}\hat B\\ H\end{pmatrix}^{\mathsf T}\ (n\times a),\qquad \Psi=\begin{pmatrix}\hat\Gamma\\ G\end{pmatrix}\ (b\times n),\qquad \hat B_s^{\mathsf T}=\Phi\,\mathrm{diag}(I,sI),\qquad \hat\Gamma_s=\mathrm{diag}(I,sI)\,\Psi .$$
The columns of $\hat B_s$ and $\hat\Gamma_s$ are the padded vectors $\beta_k^{(s)}\in K[s]^a=M_0^*$ and $\gamma_k^{(s)}\in K[s]^b=M_1$. Their reductions at $s=0$ are $\beta_k\oplus0$ and $\gamma_k\oplus0$.

Fix a projection $P\in K^{n\times n}$ onto $X$. Then $I-P$ kills $X$, so its rows lie in $X^\perp=Y$. Choose a left inverse $\Phi^+$ of $\Phi$ and a right inverse $\Psi^+$ of $\Psi$, both constant. Put
$$\hat X=\mathrm{diag}(I,s^{-1}I)\,\Phi^+P,\qquad \hat Q=(I-P)\Psi^+\mathrm{diag}(I,s^{-1}I).$$
Then $\hat B_s^{\mathsf T}\hat X=\Phi\Phi^+P=P$, since $\Phi\Phi^+$ is the identity on $X=\operatorname{col}\Phi$. Also $\hat Q\hat\Gamma_s=(I-P)\Psi^+\Psi=I-P$, since $\Psi^+\Psi$ fixes every row vector in $Y=\operatorname{row}\Psi$. Hence
$$\beta^{(s)}_i(x_j)+q_i(\gamma^{(s)}_j)=\delta_{ij},$$
with $x_j$ the columns of $\hat X$ and $q_i$ the rows of $\hat Q$, whose entries lie in $K+Ks^{-1}$.

Put $w_k=(s^2x_k,\ \gamma^{(s)}_k)\in M_0\oplus M_1$ and $z_k=(\beta^{(s)}_k,\ s^2q_k)\in M_0^*\oplus M_1^*$. These are polynomial in $s$ of degree at most 2, and $z_i(w_j)=s^2\delta_{ij}$. Hence $\sum_kw_kz_k^{\mathsf T}=s^2\,\mathrm{Id}_M$ (square matrices with $Z^{\mathsf T}W=s^2I$). In block form,
$$w_kz_k^{\mathsf T}=\begin{pmatrix}s^2x_k\beta_k^{(s)\mathsf T}&s^4x_kq_k^{\mathsf T}\\ \gamma_k^{(s)}\beta_k^{(s)\mathsf T}&s^2\gamma_k^{(s)}q_k^{\mathsf T}\end{pmatrix}=\iota(R_k)+O(s).$$
The $R_k$ with $k\ge1$ are independent and span $U_0$. Write $\tau_i=\sum_{k=1}^ra_{ik}R_k$, set $a_{i0}=0$, and put $c_k(s)=f_0+s^2\sum_ia_{ik}f_i$. Then
$$\sum_kc_k\otimes w_k\otimes z_k=f_0\otimes s^2\mathrm{Id}+s^2\sum_if_i\otimes\Big(\sum_ka_{ik}w_kz_k^{\mathsf T}\Big)=s^2T_\tau+O(s^3).$$
Conciseness of $T_\tau$ gives border rank exactly $n$. $\square$

The construction specialises the earlier package MinimalBorderRankOfConciseTensorsIsNPHard's two-parameter limit ($\sigma\to0$, then $s\to0$) to the single curve $\sigma=s^2$, with explicit left and right inverses in place of a limit. It uses no topology.

### 2.2 Claim 2: necessity over an arbitrary field

**Theorem 2.** Let $K$ be any field. Suppose $\sum_{i=1}^na_i\otimes b_i\otimes c_i=\varepsilon^hT_\tau+O(\varepsilon^{h+1})$ over $K[\varepsilon]$. Then there are rank-one $R_0,\dots,R_r\in F^{N_1\times N_0}$ forming a circuit with $\sum R_k=0$, such that the saturated lattice $\Lambda=S\cap O^{N_1\times N_0}$ of $S=\operatorname{span}_FR_k$ reduces modulo $\varepsilon$ to $U_0$.

*Proof.* $T(\varepsilon):=\varepsilon^{-h}\sum a_i\otimes b_i\otimes c_i$ has entries in $O$ and reduces to $T_\tau$. Its slices $S_j(\varepsilon)$ reduce to the independent $\mathrm{Id},\iota(\tau_j)$. So they are $F$-independent, and their $O$-span $L$ satisfies $L\cap\varepsilon\operatorname{End}(O^n)=\varepsilon L$; that is, its reduction is injective with image $E=\operatorname{span}(\mathrm{Id},\iota(U_0))$. Each $S_j(\varepsilon)$ lies in $\operatorname{span}_F(b_ic_i^{\mathsf T})$, which has dimension at most $n$, so $E(\varepsilon):=\operatorname{span}_FS_j=\operatorname{span}_F(b_ic_i^{\mathsf T})$. The slice $D=S_0(\varepsilon)$ is $\equiv\mathrm{Id}$, so it lies in $\mathrm{GL}_n(O)$. Write $D=\hat B\Lambda\hat C^{\mathsf T}$ with $\hat B,\hat C$ the matrices of the $b_i,c_i$ and $\Lambda$ diagonal. Invertibility of $D$ makes all three invertible over $F$. Hence $E'(\varepsilon):=E(\varepsilon)D^{-1}=\hat B\,\mathrm{Diag}\,\hat B^{-1}$, whose lattice $LD^{-1}$ again reduces to $E\cdot\mathrm{Id}=E$.

The idempotents $e_k=\hat BE_{kk}\hat B^{-1}$ have rank one and sum to $\mathrm{Id}$. Let $\kappa$ be the $K$-linear compression of $\operatorname{End}(M)$ to the corner $\operatorname{Hom}(K^{N_0},K^{N_1})$ holding $U_0$. Then $\kappa(\mathrm{Id})=0$ and $\kappa\iota(\tau_j)=\tau_j$. Put $R_k=\kappa(e_k)$, which has rank at most one, and $\sum_kR_k=0$.

$S=\kappa(E')$ is spanned by $n$ vectors with a relation, so $\dim_FS\le r$. The $O$-module $\kappa(LD^{-1})\subseteq S\cap O^N$ reduces onto $\kappa(E)=U_0$, which has dimension $r$, so $\dim_FS\ge r$. Hence $\dim S=r$, and the relation space of $(R_0,\dots,R_r)$ is $F(1,\dots,1)$. So every $R_k$ is nonzero (a zero $R_k$ would give the relation $e_k$) and any $r$ of them are independent: this is a circuit. Finally, $\kappa(LD^{-1})\subseteq\Lambda$, both reductions have dimension $r$, and so the reduction of $\Lambda$ is $U_0$. $\square$

**Corollary 3 (exact criterion in every characteristic).** For $K$ algebraically closed and $\tau$ concise, $T_\tau\in V_n$ if and only if $U_0$ lies in the Zariski closure of $C_{r+1}(K)$ in the Grassmannian.

*Proof.* (⇒) Theorem 2 gives an $F$-point of $C_{r+1}$, a constructible set defined over $K$, specialising to $U_0$, so $U_0$ is in its closure.

(⇐) The concise $r$-spaces form an open set $G^\circ$ containing $U_0$, so $U_0\in\overline{C_{r+1}\cap G^\circ}$. Points of $C_{r+1}\cap G^\circ$ satisfy $T_S\in V_n$ by Theorem 1. The circuit vectors of a concise circuit space span both sides, which is what Theorem 1 uses. $V_n$ is invariant under the action on the slice factor, so the condition does not depend on the basis. On a Grassmannian chart a basis varies regularly, so $\{S\in G^\circ:T_S\in V_n\}$ is closed in $G^\circ$. Hence $U_0$ lies in it. $\square$

### 2.3 Claim 4: collision lemma, all characteristics

**Theorem 4.** Let $K$ be algebraically closed and $r\ge2$. Suppose the scheme $\Sigma=\mathbb P(U_0)\cap\mathrm{Seg}$ (cut out by the linear equations of $U_0$ and the $2\times2$ minors) is finite, with at most $r$ points, each reduced (Zariski tangent space zero). Then $T_\tau\notin V_n$.

*Proof.* Suppose not, and take $R_k$, $S$ and $\Lambda$ as in Theorem 2, after replacing $K[[\varepsilon]]$ by the valuation ring of a Puiseux field if Corollary 3 is used instead. Scale each $R_k$ to be primitive in $O^N$. Its reduction $P_k$ is nonzero, lies in $U_0$ (because $R_k\in\Lambda$) and has rank at most one, so $[P_k]\in\Sigma$.

By pigeonhole, $[P_k]=[P_l]$ for some $k\ne l$. Fix a pivot entry $(\alpha,\beta)$ with $P_k[\alpha,\beta]\ne0$ and normalise both $R_k$ and $R_l$ by unit multiples to have pivot entry exactly $1$. They become $x_ky_k^{\mathsf T}$ and $x_ly_l^{\mathsf T}$ with $(x)_\alpha=(y)_\beta=1$, and both reduce to the same $P=\bar x\bar y^{\mathsf T}$. Since $r\ge2$, circuit members are pairwise independent, so
$$D=x_ly_l^{\mathsf T}-x_ky_k^{\mathsf T}=\delta x\,y_l^{\mathsf T}+x_k\,\delta y^{\mathsf T}\ne0 .$$
Let $v$ be the least valuation among the entries of $\delta x,\delta y$ and reduce $\varepsilon^{-v}D$. This gives $u=\overline{\delta x}\,\bar y^{\mathsf T}+\bar x\,\overline{\delta y}^{\mathsf T}$, which lies in the affine tangent space $\hat T_P$ of the rank-$\le1$ cone. Here $\overline{\delta x}_\alpha=\overline{\delta y}_\beta=0$. Column $\beta$ of $u$ is $\overline{\delta x}$ and row $\alpha$ is $\overline{\delta y}^{\mathsf T}$, not both zero, so $u\ne0$. And $u[\alpha,\beta]=0\ne P[\alpha,\beta]$, so $u\notin KP$.

$\Lambda$ is saturated, so $\varepsilon^{-v}D\in\Lambda$ and $u\in U_0$. Thus $(U_0\cap\hat T_P)/KP\ne0$. This quotient is the Zariski tangent space of $\Sigma$ at $[P]$, contradicting reducedness. $\square$

*Consequence for the proof route.* For one copy, the no-direction needs only Theorem 2 and Theorem 4. The Hilbert-function test of CU Lemma 2 (or item A4 of AffineVersusProjective.md in the earlier package) is needed only for grouped powers and for border cactus rank.

### 2.4 Claims 5–7: the NAE gadget, finite fields, degree-bounded problems

**Construction.** Take a NAE-3SAT instance: variables $V$, clauses $C$, each clause made of three literals on distinct variables. Coordinates are $z=(z_0,(z_v)_{v\in V})$, $d=|V|+1$. The quadrics are
$$Q_v=z_v^2-z_0^2\quad(v\in V),\qquad Q_c=(\sigma_1z_{v_1}+\sigma_2z_{v_2}+\sigma_3z_{v_3})^2-z_0^2\quad(c\in C),$$
with $\sigma_i=\pm1$ for the literal signs. For symmetric $S\in K^{d\times d}$ let $L_j(S)$ replace each monomial $z_iz_h$ of $Q_j$ by $S_{ih}$, and put
$$A=\{\operatorname{diag}(S,L_1(S),\dots,L_f(S)):S=S^{\mathsf T}\},\qquad f=|V|+|C|.$$
Its basis $G_{ih}$, for $i\le h$, consists of the images of $E_{ii}$ and $E_{ih}+E_{hi}$. Apply the lift lemma to every $G_{ih}$, with $H=d+f$, giving $m=2\ell^2\binom{d+1}2$ rank-one matrices $B_{j,f}$ spanning $W$. Restrict to the support of $W$ if $W$ is not concise there, and output $T=T_\tau$ for a basis $\tau$ of $W$, with $r=m$ and $n=m+1$. The format condition $N_0+N_1\le r+1$ holds because each matrix side is $O(H+\ell s)$ while $m=2\ell^2s$ and $\ell>10H$, as in CU Hardness §1. All entries are integers and the size is polynomial.

**Rank-one points of $A$ (any field).** A rank-one element of $A$ has exactly one nonzero diagonal block. If $S=0$ all blocks vanish, so $S\ne0$ has rank one and every $L_j(S)=0$. A symmetric rank-one matrix $uv^{\mathsf T}$ has $v\parallel u$ in every characteristic, so $S=c\,zz^{\mathsf T}$, and then $L_j(S)=cQ_j(z)=0$. Conversely, every projective zero gives the rank-one element $\operatorname{diag}(zz^{\mathsf T},0)$.

**Zeros (characteristic $\ne2$).** If $z_0=0$, then $z_v^2=0$ for all $v$ and $z=0$. So normalise $z_0=1$; then $z_v=\pm1$. Three signs sum to $\pm1$ or $\pm3$, and $(\pm3)^2=9\ne1$ unless the characteristic divides 8. So the zeros over $\bar K$ are exactly the NAE assignments, and every coordinate of every zero is $\pm1$.

**Theorem 5.** Let $K$ be a field of characteristic $\ne2$.

- If the instance is NAE-satisfiable, take the assignment $z\in\{\pm1\}^{d}$ and put $P=\operatorname{diag}(zz^{\mathsf T},0)=\sum_{i\le h}z_iz_hG_{ih}$, with every coefficient $\pm1$. By (L1),
  $$P-\sum_{i\le h}z_iz_h\sum_fJ_fB_{(ih),f}=0$$
  is a relation with full support among $m+1$ rank-one matrices spanning $W$ (the $B$'s span $W\supseteq A$), and it is unique because the $B$'s are independent. So $W\in C_{m+1}$ over the prime field. Theorem 1 gives an explicit approximation of degree 2 over the prime field.
- If it is not satisfiable, then over $\bar K$ the space $A$ has no rank-one point. By (L2) the rank-one scheme of $\mathbb P(W)$ consists of $m=r$ reduced isolated points, and Theorem 4 gives $T\notin V_n(\bar K)$, hence also $K$-border rank $>n$.

**Consequences.**

- (a) cMBR$_{\bar K}$ and cMBR$_K$ are NP-hard for every $K$ of characteristic $\ne2$, including $\mathbb Q$, $\mathbb R$ and every $\mathbb F_q$ with $q$ odd. One integer tensor serves all such characteristics at once: the instance is defined over $\mathbb Z$ and reduced modulo $p$. On the output instances the $K$-answer, the $\bar K$-answer and the degree-2 answer coincide.
- (b) For each fixed $h\ge2$ (or $h$ in unary), cMBR$_{K,h}$ is NP-hard by the same reduction. Over $\mathbb F_q$ it lies in NP: a witness is the list of coefficients of $a_i,b_i,c_i$ truncated at degree $h$, with $3n^2(h+1)$ field elements. Higher terms do not affect the coefficients of $\varepsilon^{\le h}$. So **cMBR$_{\mathbb F_q,h}$ is NP-complete**.
- (c) Over $\mathbb C$ with rational input, cMBR$_{\mathbb C,h}$ lies in HN: the unknowns are those coefficients, and the equations say that the coefficients of $\varepsilon^0,\dots,\varepsilon^{h-1}$ vanish and the coefficient of $\varepsilon^h$ equals $T$. Under GRH, HN is in AM (Koiran 1996; statement known, not re-read here). So the degree-bounded concise problem is NP-hard and in AM under GRH. Without the degree bound, membership in HN is exactly open question (d).
- (d) Characteristic 2. Over $\mathbb F_{2^k}$ with $k$ even, use 3-colouring with colours $1,\omega,\omega^2\in\mathbb F_4$. The equations are $P_c(z_v)=0$ with $P_c(x)=x^3-z_0^3$, so $z_v\in\{1,\omega,\omega^2\}$ after normalising $z_0$, and for each edge the divided difference $(P_c(z_v)-P_c(z_w))/(z_v-z_w)=z_v^2+z_vz_w+z_w^2=0$. This vanishes at $(c_i,c_j)$ for $i\ne j$ and equals $P_c'(c_i)=3c_i^2\ne0$ on the diagonal, using three distinct roots and characteristic $\ne3$. Apply the Veronese step to quadrics as in item A1 of AffineVersusProjective.md in the earlier package; all coordinates of zeros are still nonzero, so the same argument applies. Over $\mathbb F_2$ itself every all-nonzero vector is $(1,\dots,1)$, so this route fails (row 16).

### 2.5 What the paper's proof needs (question (b))

The minimal self-contained route for the one-copy theorem in every characteristic $\ne2$:

1. **Square-zero embedding.** $T_\tau$ is concise and $1_A$-generic, with commuting square-zero slices (2P Lemma 2.1).
2. **Theorem 1** (exact circuit gives degree 2) for completeness of yes-instances.
3. **Theorem 2 with Theorem 4** for soundness of no-instances.
4. **The lift lemma**, CU's $\mathbb Z/5$ configuration with the dual rows $U,V$, including the bounded-support version. This is the only gadget-specific heavy step. Its rôle is to turn a basis of $A$ into rank-one generators that add only reduced isolated points.
5. **The NAE quadrics.** These avoid the Veronese step, the column trick, the binary-coefficient conversion, the generic-basis closure and any randomness, because every zero has all coordinates $\pm1$.

**Not needed** for one copy: the Hilbert-function test (CU Lemma 2 / item A4 of AffineVersusProjective.md in the earlier package), the extension theorem's $K$-part (the identity-adjusted basis), and the corner lemma's full-row-rank perturbation (replaced by Theorem 1's padding $H,G$).

**Needed for the stronger statements:** the Hilbert test and product rule are needed for grouped powers and border cactus rank. The generic-basis closure of CU §1 is needed for H2N-hardness, because zeros may have vanishing coordinates.

I did not find a gadget smaller than the 50-point configuration. Two candidates fail:

- Squares of points on a rational normal curve span a Hankel space with a whole curve of rank-one points.
- Generic points give no relation once the number of points is at most the dimension of $\mathrm{Sym}^2$, and the whole $\mathrm{Sym}^2$ once it is larger.

A smaller configuration needs a proper subspace of $\mathrm{Sym}^2$ whose rank-one locus is exactly a set of reduced points carrying a unique full-support relation, together with a $J$-nondegenerate complement of dimension at least $2H$. This is the precise requirement.

## 3. The complexity class (question (a))

### 3.1 Position

- **Lower bound.** Deterministic H2N $\le_m$ cMBR$_{\bar K}$ for every algebraically closed $K$. This is CU Hardness §1, which I read, applied to the space $A$ of §2.4 built from arbitrary homogeneous quadrics (item A1 of AffineVersusProjective.md in the earlier package reduces any degrees in unary to quadrics). Its yes-direction is a closure over bases: for a generic basis of $A$ a rank-one point has full-support coordinates, and the set of bases giving border rank $n$ is closed. It supersedes 2P's randomised Cor. 3.3. **Not new.**
- **Upper bound.** cMBR$_{\mathbb C}\le_m$ APS, since $T\in V_n$ iff $0\in\overline{\{\sum_{i\le n}a_i\otimes b_i\otimes c_i-T\}}$, and constructible sets have equal Zariski and Euclidean closures. Hence cMBR lies in PSPACE and in the counting hierarchy, both through preprint results on APS (flagged). **Not new.**
- **Degree-bounded problem.** NP $\le$ cMBR$_{h}$ $\le$ HN for fixed $h\ge2$ (Theorem 5(c)). With $h$ polynomial and the PARTIAL claim 9, H2N $\le$ cMBR$_{\mathrm{poly}}$ $\le$ HN. This is exactly the H2N-versus-HN gap of Grenet–Koiran–Portier.

### 3.2 Claim 9 (PARTIAL): H2N-hardness with polynomial degree

Let $C$ be the cyclic shift on $K^{d}$ and $R(\varepsilon)=\sum_{k<d}\varepsilon^kC^k$. Then $(I-\varepsilon C)R(\varepsilon)=(1-\varepsilon^d)I$. For any nonzero $p$, every coordinate of $R(\varepsilon)p$ is a nonzero polynomial in $\varepsilon$ of degree $<d$. So the system $G_\varepsilon(z)=F((I-\varepsilon C)z)$, which is polynomial in $\varepsilon$, has a zero with all coordinates nonzero for all small $\varepsilon\ne0$ whenever $F$ has a zero, and has no zero for any $\varepsilon$ if $F$ has none. Feeding $G_\varepsilon$ into §2.4 gives exact circuits for $\varepsilon\ne0$, whose coefficients have $\varepsilon$-valuation at most $2(d-1)$. Theorem 1 then gives degree 2 in $s$, with inverses of $\varepsilon$-valuation polynomially bounded.

Substituting $s=\varepsilon^{K}$ for suitable polynomial $K$ should give a single polynomial approximation of $T_{G_0}$ of polynomial degree. What is missing is careful bookkeeping of the $\varepsilon$-poles of $\Phi^+$ and $\Psi^+$ and of the dependence of $X,Y$ on $\varepsilon$. Not completed.

### 3.3 The section theorem and single instances (claims 11, 12)

CU's affine section theorem realises any ideal $I\subseteq K[t]$ as the exact pullback of the border locus along an affine-linear family $T(t)$. For a single instance, the reduction must fix $t$ or quantify over it.

- Fixing $t$ to input coefficients is continuous. By item C1 of AffineVersusProjective.md in the earlier package (witness $ux-1$), no such composition reduces HN, or any source whose yes-set is not closed per format, to cMBR. **Killed.**
- Quantifying projectively over $t$ is what the H2N reduction already does (the projective rank-one section). That yields H2N-hardness and nothing more.

For cMBR$_h$ the obstruction disappears. Its yes-set is the image of the polynomial map from coefficient tuples satisfying the $\varepsilon^{<h}$-vanishing equations, which is constructible but not closed in general. So a reduction HN $\to$ cMBR$_h$ that is continuous in the coefficients is not ruled out. This is the most promising route to a problem that is complete for HN.

### 3.4 Is cMBR complete for H2N?

That needs cMBR $\le$ H2N, that is, deciding $U_0\in\overline{C_{r+1}}$ by projective feasibility. The natural projective model is the closure of the incidence $\{(S,[R_0],\dots,[R_r])\}$ in $G(r,N)\times\mathrm{Seg}^{r+1}$. Its fibre over $U_0$ is nonempty iff the answer is yes, but its equations require saturation. The incidence $\{(S,[R_k]):R_k\in S\}$ is too big: it contains all collisions, and Theorem 4 shows that collisions at reduced points are forbidden. So no H2N-membership proof follows from the obvious model. Open.

## 4. Degeneration order (question (d))

- Exact circuits give approximation degree $\le2$ (Theorem 1). Conversely, Theorem 2 extracts a circuit over $K((\varepsilon))$ from any approximation, so the order of $T_\tau$ is controlled by the order of approach of circuit spans to $U_0$.
- **Ganesh–Koiran–Oliveira** (arXiv 2608.10179, preprint; read abstract, introduction and the statements of Thm 1.6, Thm 1.7, Prop 4.1, Thm 4.2). Their polynomial bounds need three slices or a 1-regular $T_2T_1^{-1}$; they quote the general bound of Lehmkuhl–Lickteig as exponential. In the square-zero class every $\lambda\mathrm{Id}+\iota(R)$ has the single eigenvalue $\lambda$ with eigenspace of dimension at least $\max(a,b)\ge n/2$. So no slice ratio is 1-regular for $n\ge3$, and their theorems never apply. Moreover no Motzkin–Taussky analogue exists for $r\ge3$ commuting matrices.
- Repo package QuantitativeTensorDegenerationII/SplitConductor (read). For the *binding* (algebra) case the diagonal-source order equals a minimal split-conductor exponent; for $k[x]/(x^n)$ it is $n-1$. This is linear and polynomial. The analogue for our module class would be a minimal conductor of a "split circuit lattice". It is not developed.
- **Consequence if bounded:** a polynomial bound $h(n)$ on the class gives cMBR $=$ cMBR$_{h(n)}\in$ HN, hence in AM under GRH. Status OPEN.
- **Candidate high-order instances.** Use projective quadrics $z_{i+1}z_0=z_i^2$ ($i<k$), $z_k^2=0$. Their scheme is one curvilinear point of length $2^k$ (there are no points at infinity: $z_0=0$ forces every $z_i=0$). Fed into §2.4, the rank-one scheme of $W$ is $m$ reduced points plus this fat point, with total length $\ge r+1$, so neither the Hilbert test nor Theorem 4 decides it. Its only $K$-point has a single nonzero coordinate, so there is no exact circuit. Whether such $T$ lie in $V_n$, and if so with what order, is the most concrete test of (d).

## 5. Distances and gaps (question (c))

- **Gap.** In CU's instances border rank is exactly $n$ or $n+1$, and the negative case stays above $n^a$ at every grouped power. A multiplicative gap $(1+\delta)n$ on the concise class is not known. Direct sums do not obviously amplify, since $\underline R(T^{\oplus k})>kn$ only gives $kn+1$ a priori. OPEN.
- **Distance, quadric part (PROVED, NAE gadget).** Suppose $|Q_j(z)|\le\delta$ for all $j$ on the unit sphere. From $|z_v|^2\le|z_0|^2+\delta$ we get $|z_0|^2\ge(1-|V|\delta)/(1+|V|)$. Normalising $w=z/z_0$ gives $|w_v^2-1|\le\delta'$ with $\delta'=O(|V|\delta)$, so $w_v$ is within $O(\delta')$ of $\pm1$. Every clause with all-equal rounded signs then has $|(\sum\sigma w)^2-1|\ge8-O(\delta')$. Hence for an unsatisfiable instance $\min_{\|z\|=1}\max_j|Q_j(z)|\ge c/|V|$, an explicit polynomial gap. Converting this into $\operatorname{dist}(T,V_n)\ge1/\mathrm{poly}$ needs a quantitative version of Theorem 4, which is a lower bound on the smallest singular value of the tangent-intersection maps at the $m$ lifted points of the integer configuration. Not done. If done, it would make *numerical* minimal border rank to polynomial accuracy NP-hard.
- **Finite fields and positive characteristic:** covered by Theorems 1, 2 and 4 and Theorem 5 (claims 1–6).

## 6. Kills and obstructions

1. **HN-hardness by composing the section theorem with a coefficient-continuous map:** killed by item C1 of AffineVersusProjective.md in the earlier package. The yes-set of cMBR is closed per format and the witness is $ux-1$.
2. **Polynomial order via Ganesh–Koiran–Oliveira:** inapplicable. The class has no 1-regular slice ratio (§4).
3. **"Finite reduced rank-one locus ⇒ exact circuit among its points":** does not follow. Theorem 4 only forbids collisions. The limit points $P_k$ need not span $U_0$, because combinations of tangent vectors at *distinct* points can lie in $U_0$ even when each point has zero tangent. So a finite reduced locus with $\ge r+1$ points is not decided by the obvious combinatorial test.
4. **The all-nonzero-coordinate trick over $\mathbb F_2$:** fails, because $(1,\dots,1)$ is the only all-nonzero vector.
5. **Smaller lift gadgets:** rational-normal-curve squares and generic squares fail (§2.5).

## 7. Prior art

- **Read in full:** CU README, Hardness.md, Concise.md, Corner.md, SingleOrbit.md and OneEntry.md (statements and proofs); 2P and its companion note AffineVersusProjective.md.
- **Read:** repo packages ConciseTensorDegenerationDepth/Proof.md (depth chains; unrelated to order), MinimalBorderRankPC/README.md (PC degree, cube-zero algebras; contains a padding lemma making algebras smoothable, relevant to AlgebrasAndHilbertSchemes.md), QuantitativeTensorDegenerationII/SplitConductor.md (statement and proof skimmed).
- **READMEs only:** QuantitativeTensorDegeneration (sparse binary tensors needing $2^{\Omega(N)}$ poles for an orbit-pair degeneration, not border rank of our class), QuantitativeTensorDegenerationII, TensorDegenerationDistanceAndIsomorphism.
- **Grep of the package list** for border, concise, degeneration, commuting, order and finite: no package states Theorems 1, 2, 4 or 5, degree-2 witnesses, or a finite-field border-rank hardness.
- **Ganesh–Koiran–Oliveira**, "Polynomial bounds on degeneration order from commutativity properties of tensor slices", arXiv 2608.10179 (preprint): statements read as listed in §4.
- **Web search** for finite-field border rank found Yang, arXiv 2411.14676 (depth-first search for rank and border rank over finite fields via $F[x]/(x^H)$; snippet only, not read). No hardness result for border rank over finite fields was found.
- **Not read:** Lehmkuhl–Lickteig 1989 (quoted via Ganesh–Koiran–Oliveira), Koiran 1996 (HN in AM under GRH; used as a known statement), and the BCS Chapter 20 statement of the curve characterisation of border rank over algebraically closed fields.
- **arXiv search:** the export API returned empty responses this session, so ids were confirmed by web search and by the local copies.

## 8. Open questions, most promising first

1. **HN-hardness of cMBR$_h$ (degree-bounded).** It lies in HN and is NP-hard. Its yes-set is not closed, so the continuity obstruction does not apply. HN-completeness would give the paper a clean exact class.
2. **Polynomial bound on approximation degree on the square-zero class.** If true, cMBR $\in$ HN (AM under GRH), placing a border-rank problem in the polynomial hierarchy. If false, the fat-point instances of §4 are the natural witnesses, and the result would be the first super-polynomial order lower bound inside a minimal-border-rank class.
3. **Complete claim 9** (H2N-hardness with polynomial degree): bookkeeping only. It makes the degree-bounded problem H2N-hard and in HN.
4. **Quantitative collision lemma.** It gives NP-hardness of numerical minimal border rank at $1/\mathrm{poly}$ accuracy.
5. **$\mathbb F_2$ and $\mathbb F_{2^{\mathrm{odd}}}$:** hardness of $\mathbb F_2$-border rank on the class.
6. **cMBR $\le$ H2N?** A positive answer makes the concise problem complete for projective feasibility, the strongest possible core statement.
