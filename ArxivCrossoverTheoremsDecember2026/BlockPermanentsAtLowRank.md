# Marcus's block-permanent inequality at low rank, and border rank of Nisan–Wigderson projections

## Headline

**Marcus's block-permanent inequality holds, strictly, for every positive semidefinite matrix whose rank is small compared with the number of blocks.** For $k\times k$ blocks it holds once $m\ge e^{(k+1)/(k-1)}k^{1/(2k-2)}(r-1)^{k/(k-1)}$, where $r=\operatorname{rank}A$. For $2\times2$ blocks it holds once $m\ge \tfrac{e^3}{2}(r-1)^2$, and for rank two once $m\ge7$ (Theorem 1). Earlier results settle a fixed small number of blocks (Lieb: $m=2$; Prabha–Pattekar and Tubbenhauer: $m\le4$) or let the block size $k$ grow with $m$ (Tubbenhauer). This is the first regime where the conjecture holds for every $m$ with fixed $k$. I would rank it around 30–45 on our list, not in the top 20: the proof is short, and it does not reach full rank, which is where the conjecture is hard.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For PSD $A$ of order $km$ and rank $r$: $\operatorname{per}A\ge\Lambda_k(m,r)\operatorname{per}G$ with $\Lambda_k(m,r)=\frac{(km+r-1)!}{(r-1)!\,m!\,(k!)^m}e^{-kmH_{r-1}}$. So Marcus (I) holds whenever $\Lambda_k\ge1$, and strictly when $\Lambda_k>1$ and $\operatorname{per}G>0$. | PROVED |
| 2 | Explicit regimes: $\Lambda_2(m,r)\ge1$ if $m\ge\frac{e^3}{2}(r-1)^2$; $\Lambda_2(m,2)=(2m+1)!!\,e^{-2m}>1$ for all $m\ge7$; $\Lambda_k(m,r)\ge1$ if $m\ge e^{\frac{k+1}{k-1}}k^{\frac1{2k-2}}(r-1)^{\frac{k}{k-1}}$. | PROVED |
| 3 | Marcus (I) with $2\times2$ blocks and $\operatorname{rank}A\le2$ holds for every $m\notin\{5,6\}$. | PARTIAL ($m=5,6$ missing; numerically true with large margin) |
| 4 | For every $0/1$ table $S$ and $2(k+1)\le q$, the rank and border rank (over any field) of the table projection $T_S$ of the full-length Nisan–Wigderson polynomial both equal the number of fitting polynomials. Hence, in the Andreev range, computing $\underline{R}(T_S)$ is #P-complete, deciding $\underline{R}(T_S)\le r$ is PP-complete, and deciding $\underline{R}(T_S)\ge1$ (also $\ge2$ when every list contains $0$) is NP-complete. | PROVED (given Dolotov–Gorev, Corollary "Decision and counting") |
| 5 | The common-weight theorem of Asiryan (arXiv 2612.28466, Thm 2) fails for quaternionic symmetry ($J^2=-1$). The paper's own closing orthogonal matrix is left multiplication by the unit quaternion $(1+2i+2j+4k)/5$. It is the transition matrix of a pair of $4\times4$ normal matrices commuting with a quaternionic structure, each spectrum consisting of two nonreal conjugate pairs, and no common weights exist for that pair. | PROVED |
| 6 | Check of the new preprints: the key steps of arXiv 2612.28466 (Lemma 6, the double-transposition block computation, the closing example) and the sharpness computations of arXiv 2612.27459 (Proposition "Sharpness") were checked. No error found. | PROVED (as a check) |

---

## 1. Low-rank Marcus inequality

**Setting.** Let $k,m\ge1$. Let $A\in\mathbb C^{km\times km}$ be Hermitian positive semidefinite of rank $r\ge1$, partitioned into $k\times k$ blocks $A_{ij}$, and put $G=[\operatorname{per}A_{ij}]_{i,j=1}^m$. Marcus's conjecture (Marcus–Minc 1965, Conjecture 9) is (I) $\operatorname{per}A\ge\operatorname{per}G$, together with (II), the equality clause. Write $H_n=\sum_{j=1}^n 1/j$, with $H_0=0$.

**Theorem 1.** With this notation,
$$\operatorname{per}A\ \ge\ \Lambda_k(m,r)\,\operatorname{per}G,\qquad
\Lambda_k(m,r)=\frac{(km+r-1)!}{(r-1)!\,m!\,(k!)^m}\,e^{-km H_{r-1}} .$$
In particular (I) holds whenever $\Lambda_k(m,r)\ge1$. If $\Lambda_k(m,r)>1$ and every $A_{ii}$ is positive definite, then $\operatorname{per}A>\operatorname{per}G$.

**Inputs.**
- (F1) The Fischer product on polynomials in $r$ variables is $\langle f,g\rangle=\mathbb E[f(Z)\overline{g(Z)}]$, where $Z$ is a standard complex Gaussian vector in $\mathbb C^r$ with $\mathbb E|Z_i|^2=1$. For vectors $u_1,\dots,u_n,w_1,\dots,w_n\in\mathbb C^r$ and $\ell_u(z)=\sum u_iz_i$, we have $\langle\prod\ell_{u_i},\prod\ell_{w_j}\rangle=\operatorname{per}[\langle u_i,w_j\rangle]$. These are Lemma 2.1(c) and Lemma "Permanent formula" of Prabha–Pattekar, arXiv 2612.27459, and both are classical.
- (F2) A PSD matrix $B$ of order $n$ satisfies $\operatorname{per}B\le n!\prod_iB_{ii}$. Indeed $|B_{ij}|\le\sqrt{B_{ii}B_{jj}}$, so every permutation term has modulus at most $\prod_iB_{ii}$.

**Proof.** Write $A=VV^*$ with $V\in\mathbb C^{km\times r}$, and let $v_t\in\mathbb C^r$ be its rows, so $A_{st}=\langle v_s,v_t\rangle$. Let block $i$ consist of the rows $t\in B_i$, with $|B_i|=k$, and put $p_i=\prod_{t\in B_i}\ell_{v_t}$. By (F1), $\operatorname{per}A=\|\prod_t\ell_{v_t}\|^2$ and $G_{ij}=\operatorname{per}A_{ij}=\langle p_i,p_j\rangle$. So $G$ is a Gram matrix, hence PSD, and $\operatorname{per}G\ge0$.

*Lower bound for $\operatorname{per}A$.* Write $N=km$ and $Z=|Z|\,U$. Here $|Z|^2$ has the Gamma$(r,1)$ law, $U$ is uniform on the unit sphere $S\subset\mathbb C^r$, and the two are independent. Then
$$\operatorname{per}A=\mathbb E|Z|^{2N}\int_S\prod_t|\ell_{v_t}(u)|^2\,d\sigma(u)=\frac{(N+r-1)!}{(r-1)!}\int_S\exp\Big(\sum_t\log|\ell_{v_t}(u)|^2\Big)d\sigma(u).$$
If some $v_t=0$, then $A_{tt}=0$. Then $G_{ii}=0$ for the block $i$ containing $t$, row $i$ of the PSD matrix $G$ vanishes, $\operatorname{per}G=0$, and the theorem is trivial. Otherwise apply Jensen's inequality to $\exp$:
$$\int_S\exp\Big(\sum_t\log|\ell_{v_t}|^2\Big)d\sigma\ \ge\ \exp\Big(\sum_t\int_S\log|\ell_{v_t}|^2d\sigma\Big).$$
By unitary invariance, $\int_S\log|\ell_v|^2d\sigma=\log|v|^2+\mathbb E\log|U_1|^2$. The variable $|U_1|^2$ has the Beta$(1,r-1)$ law, so $\mathbb E\log|U_1|^2=\psi(1)-\psi(r)=-H_{r-1}$. This is $0$ for $r=1$, where $|U_1|=1$. Hence
$$\operatorname{per}A\ \ge\ \frac{(N+r-1)!}{(r-1)!}\,e^{-NH_{r-1}}\prod_t A_{tt}. \tag{1.1}$$

*Upper bound for $\operatorname{per}G$.* By (F2) applied to $G$ and then to each $A_{ii}$,
$$\operatorname{per}G\le m!\prod_iG_{ii}=m!\prod_i\operatorname{per}A_{ii}\le m!\,(k!)^m\prod_tA_{tt}. \tag{1.2}$$
Combining (1.1) and (1.2) proves the inequality.

For strictness, a PSD matrix has permanent at least the product of its diagonal entries (Marcus 1963). So positive definite $A_{ii}$ give $G_{ii}=\operatorname{per}A_{ii}>0$ and $\operatorname{per}G\ge\prod G_{ii}>0$. Then $\Lambda>1$ gives $\operatorname{per}A>\operatorname{per}G$. $\square$

**Remark.** In the regime $\Lambda_k>1$, statement (II) holds vacuously: no equality case with positive definite diagonal blocks exists. This is consistent, because a block-diagonal $A$ with positive definite blocks has rank $km$, far outside the regime.

**Corollary 2 (explicit regimes).** (a) Let $k=2$ and $r\ge2$. If $m\ge\frac{e^3}{2}(r-1)^2\approx10.04\,(r-1)^2$, then $\Lambda_2(m,r)\ge1$, so (I) holds.
(b) Let $k=2$ and $r=2$. Then $\Lambda_2(m,2)=(2m+1)!!\,e^{-2m}$, which is $1.6855\ldots$ at $m=7$ and increasing from there on. So (I) holds strictly for all $m\ge7$ whenever $\operatorname{per}G>0$.
(c) Let $k\ge2$ and $r\ge2$. If $m\ge e^{(k+1)/(k-1)}\,k^{1/(2k-2)}\,(r-1)^{k/(k-1)}$, then $\Lambda_k(m,r)\ge1$. For $r=1$, $\Lambda_k(m,1)=\frac{(km)!}{m!(k!)^m}\ge1$ always.

**Proof.** We use $(km+r-1)!/(r-1)!\ge(km)!$ and the Stirling bounds $n!\ge(n/e)^n$ and $n!\le e\sqrt n\,(n/e)^n$, valid for $n\ge1$.

(a) The ratio $(2m)!/(2^mm!)$ is at least $\frac{2\sqrt\pi}{e}(2m/e)^m\ge(2m/e)^m$. So it suffices that $2m/e\ge e^{2H_{r-1}}$. Since $H_{r-1}\le1+\ln(r-1)$, this follows from $m\ge\frac{e^3}{2}(r-1)^2$.

(b) For $r=2$, $(2m+1)!/(m!\,2^m)=(2m+1)!!$. The successive ratio $\Lambda_2(m+1,2)/\Lambda_2(m,2)=(2m+3)/e^2$ exceeds $1$ for $m\ge3$, and $\Lambda_2(7,2)=2027025/e^{14}>1$.

(c) The bounds give
$$M=\frac{(km)!}{m!(k!)^m}\ \ge\ \frac{(km/e)^{km}}{(e\sqrt k)^m(k/e)^{km}\cdot e\sqrt m\,(m/e)^m}=\frac{m^{(k-1)m}}{k^{m/2}\,e\sqrt m}.$$
So $\Lambda_k\ge1$ follows from $(k-1)m\ln m\ge\frac m2\ln k+1+\frac12\ln m+kmH_{r-1}$. Since $1+\frac12\ln m\le m$ for $m\ge1$, it suffices that $(k-1)\ln m\ge1+\frac12\ln k+kH_{r-1}$. With $H_{r-1}\le1+\ln(r-1)$, this follows from the displayed bound. $\square$

**Corollary 3 (rank at most two, $2\times2$ blocks), PARTIAL.** Marcus (I) holds for every PSD $A$ of rank $\le2$ with $2\times2$ blocks when $m\in\{1,2,3,4\}$ or $m\ge7$. The sources are:
- $m=1$: trivial.
- $m=2$: Lieb's theorem.
- $m=3$: Prabha–Pattekar, arXiv 2612.27459, Thm A, a proof by hand.
- $m=4$: the same paper, Thm C, which is computer-assisted. It is also announced by Tubbenhauer, arXiv 2611.22058.
- $m\ge7$: Corollary 2(b).

**Missing step:** $m=5,6$. Here $\Lambda_2(5,2)=0.472$ and $\Lambda_2(6,2)=0.830$, so the two losses in (1.1) and (1.2) must be traded against each other. They occur at opposite configurations: (1.1) is nearly tight for well-spread atoms and (1.2) for parallel ones. The case $m=6$ for all ranks is announced by Petkov (Hexagon 2612.01617).

*Equivalent form used for the numerics.* For rank $\le2$, (I) is equivalent to the following. For every product $F=L_1\cdots L_m$ of linear forms on $\mathbb C^3$, $(2m-1)!!\,\|\pi_{\rm harm}F\|^2\ge\|F\|^2$, where $\pi_{\rm harm}$ is the Fischer-orthogonal projection onto harmonic polynomials for $w_1^2+w_2^2+w_3^2$. This holds because multiplication $\operatorname{Sym}^m(\operatorname{Sym}^2\mathbb C^2)\to\operatorname{Sym}^{2m}\mathbb C^2$ is $\mathrm{SU}(2)$-equivariant: it kills all non-top isotypic components and is $\sqrt{(2m-1)!!}$ times an isometry on the top one. The scalar is fixed by $q_i=z_1^2$.

## 2. Border rank of table projections of the full-length Nisan–Wigderson polynomial

**Setting.** Follow Dolotov–Gorev, arXiv 2612.29353. Let $K=\mathbb F_q$ and $0\le k<q$. A table is a family $S=(S_x)_{x\in K}$ of subsets of $K$. A polynomial $f\in K[z]$ with $\deg f\le k$ *fits* if $f(x)\in S_x$ for all $x$. Let $\mathcal F(S)$ be the set of fitting polynomials. Fix any coefficient field $\mathbb L$, and let $\{e_y\}_{y\in K}$ be the standard basis of $\mathbb L^K$. Define the order-$q$ tensor
$$T_S=\sum_{f\in\mathcal F(S)}\ \bigotimes_{x\in K}e_{f(x)}\ \in(\mathbb L^K)^{\otimes q}.$$
This is the set-multilinear polynomial obtained from $\mathrm{NW}_{q,k}$ (their definition of the full-length NW polynomial) by the $0/1$ projection $X_{x,y}\mapsto[y\in S_x]X_{x,y}$. Write $R$ for tensor rank and $\underline R$ for geometric border rank over $\overline{\mathbb L}$, meaning Zariski closure of the rank-$\le r$ locus.

**Theorem 4.** If $2(k+1)\le q$, then $\underline R(T_S)=R(T_S)=|\mathcal F(S)|$ for every table $S$ and every field $\mathbb L$.

**Proof.** The bound $R\le|\mathcal F(S)|$ holds by definition, and $\underline R\le R$. For the lower bound, choose $P\subset K$ with $|P|=k+1$. Then $|K\setminus P|\ge k+1$. Flatten $T_S$ into a matrix with rows indexed by $K^P$ and columns by $K^{K\setminus P}$:
$$\mathrm{Fl}(T_S)=\sum_{f\in\mathcal F(S)}e_{f|_P}\otimes e_{f|_{K\setminus P}}.$$
A polynomial of degree $\le k$ is determined by its values on any $k+1$ points (Lagrange interpolation). So $f\mapsto f|_P$ and $f\mapsto f|_{K\setminus P}$ are both injective on $\mathcal F(S)$. Hence $\mathrm{Fl}(T_S)$ is a partial permutation matrix with $|\mathcal F(S)|$ ones, and its rank is $|\mathcal F(S)|$. Flattening is linear and sends a rank-one tensor to a rank-one matrix. So every tensor of rank $<|\mathcal F(S)|$ lies in the Zariski-closed set where all $|\mathcal F(S)|$-minors of the flattening vanish. That set therefore contains the closure, and $\underline R(T_S)\ge|\mathcal F(S)|$. $\square$

**Corollary 5.** Let $k(q)$ satisfy the hypotheses of Dolotov–Gorev, Corollary "Decision and counting": $k(q)$ is computable in time polynomial in $q$ and $\mathrm D(q)\le k(q)\le q/3$. Here $\mathrm D(q)=\max\{d:4d^2\log_2q<q\}$. Take the table as a $q\times q$ bit matrix together with $r$ in binary. Then:
- (a) computing $\underline R(T_S)$, or equivalently $R(T_S)$, is #P-complete under parsimonious reductions;
- (b) deciding $\underline R(T_S)\le r$ is PP-complete, and so is deciding $\underline R(T_S)\ge r$;
- (c) deciding $\underline R(T_S)\ge1$ is NP-complete;
- (d) restricted to tables in which every list contains $0$, deciding $\underline R(T_S)\ge2$ is NP-complete.

All four hold over every coefficient field $\mathbb L$, with $q$ prime, or with $q$ a power of a fixed prime.

**Proof.** For $q\ge6$, $k\le q/3$ gives $2(k+1)\le q$. So Theorem 4 applies to every table in range, and $\underline R(T_S)=|\mathcal F(S)|$.

Membership: $|\mathcal F(S)|$ is a #P function (guess $k+1$ coefficients and check every row), so "$|\mathcal F(S)|\ge r$" is in PP. PP is closed under complement, which covers "$\le r$".

Hardness: Dolotov–Gorev, Corollary "Decision and counting" give deterministic parsimonious reductions from #SAT and many-one reductions from SAT. The nonzero variant in (d) uses their tables in which every list contains $0$. There the zero polynomial always fits, and a nonzero one fits iff the instance is satisfiable. Composing with Theorem 4 and with the PP-completeness of $\{(\varphi,r):\#\varphi\ge r\}$ gives (a)–(d). $\square$

**Comparison with the repository note GeometryForecasts (Border).** That note proves NP-hardness of complex border rank for explicitly listed order-three tensors, with no upper bound. Corollary 5 gives a matching upper and lower bound (PP) for a natural succinct family: projections of a VNP-complete polynomial. The price is the input model, which gives tensors of order $q$ presented by a table.

## 3. Common weights fail under quaternionic symmetry

**Setting.** Follow Asiryan, arXiv 2612.28466. For a unitary $U$ of order $4$, put $Q_U(I,J)=|\det U[I,J]|^2$. Let $P_{I,J}(\sigma)=\mathbf 1[\sigma(I)=J]$ on $S_4$, and let $\ell_U$ be the functional with $\ell_U(P_{I,J})=Q_U(I,J)$. *Common weights* means $\ell_U=\sum_\sigma\lambda_\sigma e_\sigma$ with $\lambda_\sigma\ge0$. Their Theorem 2 proves common weights for real normal pairs with a nonreal eigenvalue. The proof uses an antiunitary symmetry with $J^2=+1$, namely complex conjugation.

**Proposition 6.** Identify $\mathbb R^4$ with the quaternions $\mathbb H$ via the basis $(1,i,j,k)\leftrightarrow(e_1,e_2,e_3,e_4)$. Let $U$ be the matrix of left multiplication by $q=\frac15(1+2i+2j+4k)$:
$$U=\tfrac15\begin{pmatrix}1&-2&-2&-4\\2&1&-4&2\\2&4&1&-2\\4&-2&2&1\end{pmatrix}.$$
This is the matrix of the closing example of arXiv 2612.28466. Let $a_1,a_2,b_1,b_2\in\mathbb C\setminus\mathbb R$ be such that $a_1,a_2,\bar a_1,\bar a_2$ are distinct and $b_1,b_2,\bar b_1,\bar b_2$ are distinct. Put
$$A=\operatorname{diag}(a_1,a_2,\bar a_1,\bar a_2),\qquad B=U\operatorname{diag}(b_1,b_2,\bar b_1,\bar b_2)U^{\mathsf T}.$$
Then:
- (i) $A$ and $B$ are normal and commute with the antiunitary map $J(v)=W\bar v$, where $W$ is the matrix of right multiplication by $j$, and $J^2=-1$;
- (ii) for every choice of orthonormal eigenbases, the transition matrix has the squared minors of $U$, and $\ell_U$ is not a convex combination of evaluations, so no common weights exist;
- (iii) consequently the pair $(A,B)$ is not simultaneously unitarily similar to a pair of real matrices, even though each spectrum consists of two nonreal conjugate pairs.

So the conjugation hypothesis in Asiryan's Theorem 2 cannot be replaced by an arbitrary antiunitary symmetry: with $J^2=-1$ the conclusion fails, and fails at the paper's own example.

**Proof.** (i) Right multiplication by $j$ sends $1\mapsto j$, $i\mapsto k$, $j\mapsto-1$ and $k\mapsto-i$. So $W$ is the real orthogonal matrix with $We_1=e_3$, $We_2=e_4$, $We_3=-e_1$, $We_4=-e_2$, and $W^2=-I$. By associativity $L_qR_j=R_jL_q$, so $UW=WU$. Hence $JUv=W\overline{Uv}=WU\bar v=UW\bar v=UJv$, and $J^2v=W\overline{W\bar v}=W^2v=-v$. Next, $JAe_1=W(\bar a_1e_1)=\bar a_1e_3=Ae_3=AJe_1$, and the other three basis vectors are checked in the same way, so $JA=AJ$. The same computation gives $J D_b=D_bJ$ for $D_b=\operatorname{diag}(b_1,b_2,\bar b_1,\bar b_2)$. Since $U$ commutes with $J$ and is real orthogonal, $JB=BJ$. Both $A$ and $B$ are unitarily diagonalizable, hence normal.

(ii) $V_A=I$ and $V_B=U$ are orthonormal eigenbases. The eigenvalues are distinct, so any other orthonormal eigenbases differ by unimodular column scalings, which leave all $Q_U(I,J)$ unchanged. Exact arithmetic (Enumeration-only data, item E1) gives
$$t:=\sum_iQ_U(\{i\},\{i\})=\tfrac{4}{25},\qquad c:=Q_U(12,13)+Q_U(12,24)-Q_U(13,12)-Q_U(13,34)=-\tfrac{128}{625}.$$
Each of these is a sum of squares of integers over $25$ or $625$, so a hand check is short. Take $f=\tfrac12\big(\sum_iP_{\{i\},\{i\}}+P_{12,13}+P_{12,24}-P_{13,12}-P_{13,34}\big)$, the function $f_{\mathrm{id},1}$ of that paper. On $S_4$ it equals $\tfrac12(\#\mathrm{Fix}(\sigma)+\chi(\sigma))$, where $\chi$ is $\pm1$ only on $3$-cycles, and those have exactly one fixed point. So $f\ge0$ pointwise. Then $\ell_U(f)=\tfrac12(t+c)=-\tfrac{14}{625}<0$, while every nonnegative combination of evaluations is $\ge0$ on $f$.

(iii) If $(A,B)$ were simultaneously unitarily similar to a real pair, Asiryan's Theorem 2 would give common weights for conjugation-compatible eigenbases of that real pair. Transported back, those are orthonormal eigenbases of $(A,B)$, and they share the $Q$-values of $U$ by (ii). This contradicts (ii). $\square$

**Remark.** For this pair, the determinant inclusion itself still holds: each spectrum, being symmetric about the real axis with four points, lies on a circle, so Drury's circle theorem applies. Only the stronger common-weight property fails. The numerical survey (item E3) shows the same for random structured $U$: common weights fail for a positive proportion of quaternionic-type unitaries but never for conjugation-type ones.

## 4. Checks of the new preprints

- **Asiryan, arXiv 2612.28466.** I checked by hand the following, and found no error:
  - the conjugation relation $u_{\tau_A i,\tau_B j}=\overline{u_{ij}}$;
  - the three rank cases of Lemma 6, including the minors $\bar\lambda(|x_{11}|^2+|x_{12}|^2)$ and $-\lambda\det X$, and $m=p(1-p)$, $n=q(1-q)$, $t/2=pq+(1-p)(1-q)$;
  - the inequality $|m-n|\le t/2$.

  The closing numbers $t=4/25$, $c=-128/625$ and $h_{\mathrm{id},1}=7/625$ were confirmed exactly (E1). In a sample of $2\times10^5$ random conjugation-type unitaries, the maximum of all 48 obstruction parameters was $\le10^{-12}$ (E3), consistent with Theorem 2.
- **Prabha–Pattekar, arXiv 2612.27459.** Proposition "Sharpness" was recomputed and is correct: (a) $T_0=2$, $T_1=4$, $\operatorname{per}G=4$; (b) $72+48-144=-24$, and the threshold is $\theta\ge d/4$. The paper asks whether the rank conditions can be removed from $\|q_1\cdots q_m\|^2\ge\operatorname{per}\operatorname{Gram}(q_i)$. A local search over arbitrary complex quadrics (E2) found no counterexample for $m=3$, $d\le5$. The infimum of the normalized gap is $0$, attained by decoupled configurations.
- **Dolotov–Gorev, arXiv 2612.29353** and **arXiv 2612.27922.** Only the statements used above (Corollary "Decision and counting" and the definitions) were checked. No conflict with our files was found.

## What is new relative to the sources

1. Theorem 1: the first all-$m$ case of Marcus's conjecture at fixed block size, in the regime of low rank. It is not in arXiv 2612.27459 (which covers $m\le4$), nor in the works it cites (Tubbenhauer: $m\le4$ or $k\gg m$; Petkov: $m=6$; Yu, Lavi: $m\le5$ special cases).
2. Corollary 2: explicit thresholds, and rank two for all $m\ge7$, with strict inequality.
3. Corollary 3: assembles the rank-two case for all $m\ne5,6$.
4. Theorem 4 and Corollary 5: the border rank of NW table projections equals the number of fitting polynomials, giving an exact complexity classification (#P / PP / NP) for this border-rank problem. Dolotov–Gorev treat only decision and counting, and the repository note GeometryForecasts (Border) only NP-hardness for explicit tensors.
5. Proposition 6: Asiryan's counterexample matrix is quaternionic. This identifies $J^2=+1$ as the essential hypothesis and gives quaternionic normal pairs without common weights.

## Enumeration-only data

All programs are in this folder (C++, `g++ -O2 -std=c++17`, each run under two minutes).

- **E1** (`mdo_check.cpp`): exact integer arithmetic for the matrix $U$ of Proposition 6. It confirms orthogonality, $t=100/625$, $c=-128/625$ and $h_{\mathrm{id},1}=28/2500=7/625$.
- **E2** (`gen_search.cpp`): local minimization of $(\|q_1\cdots q_m\|^2-\operatorname{per}\operatorname{Gram})/\|q_1\cdots q_m\|^2$ over arbitrary complex quadrics. For $m=3$ and $d=3,4,5$ the minimum found is $\approx3\times10^{-5}$ to $2\times10^{-4}$, approaching $0$ from above; none was negative. For binary quadrics ($d=2$) the minima found are $0$ at $m=2$, $0.5173$ at $m=3$, $0.808$ at $m=4$ and $0.939$ at $m=5$.
- **E3** (`symp_weights.cpp`): over $2\times10^5$ random unitaries of each type, the maximum over 48 labels of $h_{\pi,\varepsilon}$ was:

  | Unitary type | Maximum of $h_{\pi,\varepsilon}$ |
  |---|---|
  | Quaternionic | $+3.3\times10^{-2}$ |
  | Conjugation | $-1.1\times10^{-12}$ |
  | Arbitrary | $+2.7\times10^{-2}$ |

- **E4** (`lowrank_marcus.cpp`): minima of $\operatorname{per}A/\operatorname{per}G$ found by local search, against the proven bound $\Lambda$:

  | $m$ | $r$ | Minimum found | $\Lambda$ |
  |---|---|---|---|
  | 3 | 2 | 2.071797 | 0.260 |
  | 4 | 2 | 5.2215 | 0.317 |
  | 5 | 2 | 16.296 | 0.472 |
  | 6 | 2 | 59.71 | 0.830 |
  | 7 | 2 | 451.0 | 1.686 |
  | 4 | 3 | 2.0728 | 0.029 |

  The value at $(m,r)=(3,2)$ agrees with $9-4\sqrt3=2.0717968\ldots$ to six digits.

## Open questions

1. Prove $\operatorname{per}A\ge\operatorname{per}G$ for rank-two PSD $A$ with $m=5$ and $m=6$ blocks of size $2$. Equivalently, prove $(2m-1)!!\,\|\pi_{\rm harm}(L_1\cdots L_m)\|^2\ge\|L_1\cdots L_m\|^2$ on $\mathbb C^3$ for $m=5,6$.
2. Is the optimal constant $\inf\operatorname{per}A/\operatorname{per}G$ over rank-two PSD matrices with three $2\times2$ blocks exactly $9-4\sqrt3$ (E4)?
3. Can the exponent in Theorem 1's regime be improved from $m\gtrsim r^{k/(k-1)}$ to $m\gtrsim r$ for $k=2$, by replacing Jensen's inequality with a bound sensitive to how spread out the atoms are?
4. Is $\|q_1\cdots q_m\|^2\ge\operatorname{per}\operatorname{Gram}(q_1,\dots,q_m)$ true for all complex quadrics (question in the remark following Corollary "Four blocks" of arXiv 2612.27459)? No counterexample was found for $m=3$ (E2).
5. Is geometric border rank NP-hard over $\overline{\mathbb F}_p$ for each fixed $p$? The gadget of GeometryForecasts (Border) admits extra rank-one points from cliques of size $\equiv2\pmod p$: for every quadratic test vanishing on edges, the clique-size polynomial $c(1-\binom w2)+(2-w)a(S)$ vanishes when $w\equiv2$. So a new gadget is needed.
