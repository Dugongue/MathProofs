# Deflection gates, the solvable gate law and the robust PSPACE ceiling

Status: Informal, for review.

Doron-Arad and Mossel (arXiv:2612.22767) prove that approximating $\lVert x_1(t_\ast)-x_2(t_\ast)\rVert$ for a promised planar rational three-body instance within a factor $2^{|I|^{\delta}}$ is PSPACE-hard. Their logic runs on *gravitational deflections*. Two light bodies orbit a heavy one, and each selected close encounter applies a nonlinear shear $(a,b)\mapsto(a,b+1/a)$ or $(a,b)\mapsto(a-1/b,b)$ to two orbital gaps. Linearised at a common fixed point, the shears become two unipotent matrices $U,L\in SL_2(\mathbb Z[1/6])$, and the formula is compiled into a succinctly described word in $U^{\pm1},L^{\pm1}$ of exponential length whose product is $I$ or $U$ (their Lemmas `lm:letters`, `lm:word`, `th:word`). This note isolates that gate layer and compares it with other dynamics. (1) *Robust prediction has a PSPACE ceiling.* For any succinctly given sequence of Lipschitz maps at polynomial resolution, $\eta$-pseudo-orbit reachability is in PSPACE. For a fixed autonomous system at a fixed noise level it is decidable in time $O(\log T)$, even when the exact system is Turing-universal. The paper's planar gate layer attains the ceiling: robust reachability is already PSPACE-complete for sequences of area-preserving planar shears. (2) *Solvable gate law.* A composable AND gadget with a fixed bit encoding $\{1,u\}$ exists in a group only if the normal closure of $u$ is perfect. So there is none in solvable groups and none in free groups. Consequently the deflection mechanism cannot operate in Liouville-integrable regions, in polygonal billiards or for three point vortices, and the paper's group $\langle U,L\rangle$ is not free. (3) *Succinct linearised words.* The succinct word problem is PSPACE-complete for $\langle U,L\rangle$, in PSPACE for every finitely generated subgroup of $GL_k(\mathbb Z[1/N])$, and C$_=$P-complete for infinite finitely generated torsion-free nilpotent groups. Under linearised compilation, integrable and nilpotent monodromy therefore reaches only counting classes. (4) *Transfers.* Mutual repulsion gives the same gate layer up to the isometry $(a,b)\mapsto(-b,-a)$. The two-body problem is in P. Conjectures cover Coulomb three-charge systems, fixed $n\ge4$, the circular restricted problem (worst case), four vortices and dispersing billiards.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Robust ceiling.** $\eta$-robust reachability (Def. 1.1) for a succinctly given sequence of $T\le 2^{\mathrm{poly}}$ maps $F_j:[-R,R]^d\to[-R,R]^d$ with Lipschitz constant $\Lambda$ is in PSPACE whenever $d$, $\log R$, $\log\Lambda$ and $\log(1/\eta)$ are polynomial. It is decidable in time $2^{O(d\log(R(\Lambda+1)/\eta))}\cdot\mathrm{poly}$ and space $O(d\log(R(\Lambda+1)/\eta)\cdot\log T)$. | PROVED |
| A′ | **Fixed systems are robustly easy.** For one fixed autonomous Lipschitz map (or time-$h$ map of a fixed flow) at a fixed noise level $\eta>0$, robust reachability at binary time $T$ is decidable in time $O(|x_0|+\log T)$. This holds even for Turing-universal systems (generalized shifts, universal potential wells, Turing-complete Euler flows and billiards). | PROVED |
| A″ | **Resolution law.** For autonomous families, robust prediction is in P whenever $d\log(R(\Lambda+1)/\eta)=O(\log n)$. So robust PSPACE-hardness (resp. NP-hardness) needs resolution $d\log(R\Lambda/\eta)=\omega(\log n)$ unless P = PSPACE (resp. P = NP). | PROVED |
| B | **The deflection layer attains the ceiling.** Robust reachability is PSPACE-complete already for succinct sequences of planar area-preserving maps, namely the paper's translations and shears $(a,b)\mapsto(a,b+1/a)$, $(a,b)\mapsto(a-1/b,b)$, at $\eta=\tfrac32 2^{-14n}$. | PROVED MODULO Lemmas lm:letters, lm:word, th:word of arXiv:2612.22767 |
| C | **Solvable gate law.** Let $G$ be a group and $u\ne1$. If a word $W(X,Y)$ with constants from $G$ satisfies $W(1,1)=W(u,1)=W(1,u)=1$ and $W(u,u)=u$, then $u\in[N,N]$ for $N=\langle\!\langle u\rangle\!\rangle$, so $N$ is perfect. Hence no solvable group and no free group has a composable AND gadget for any encoding $\{e_0,e_1\}$. Every such word acts affinely on $\{0,1\}$-bits modulo $[N,N]$. | PROVED |
| C′ | **Mechanism obstructions.** The linearised return maps along orbits generate an abelian group in Liouville-integrable regions (action–angle coordinates), including the three-vortex problem, and a solvable (upper-triangular) group in polygonal billiards. So the paper's linearised deflection logic cannot run there. These are obstructions to the *mechanism*, not complexity lower bounds; branching logic at discontinuities is unaffected. | PROVED (OBSTRUCTION) |
| C″ | The paper's group $\Gamma=\langle U,L\rangle\le SL_2(\mathbb Z[1/6])$ is not free. Its AND gadget gives $U\in[N,N]$. | PROVED (consistency with classical non-freeness results) |
| D | **Succinct word problems.** For circuit-succinct words: $\Gamma$ is PSPACE-complete; every finitely generated subgroup of $GL_k(\mathbb Z[1/N])$ is in PSPACE; $\mathbb Z^r$ ($r\ge1$) and every infinite finitely generated torsion-free nilpotent group are C$_=$P-complete. | PROVED (hardness for $\Gamma$ MODULO Lemma lm:word) |
| D′ | Finitely generated solvable linear groups have succinct word problem in the counting hierarchy CH. | CONJECTURE |
| E | **Repulsion.** With the mutual attraction of bodies 1, 2 replaced by repulsion (shears and drifts change sign), the abstract gate layer is conjugate to the paper's by the linear $\ell^\infty$-isometry $\psi(a,b)=(-b,-a)$, with the two encounter types exchanged. So Lemmas lm:letters–th:word and Theorem B hold verbatim. | PROVED (abstract layer) |
| E′ | The planar Coulomb problem with two light like charges orbiting a heavy opposite charge is PSPACE-hard in the sense of Theorem 1 of arXiv:2612.22767. | CONJECTURE |
| F | **Two bodies.** For the two-body problem, a $2$-approximation (indeed $1+2^{-p}$) of $\lVert x_1(t)-x_2(t)\rVert$ is computable in time poly$(|I|,p)$. | PROVED (standard) |
| G | **Transfers.** PSPACE-hardness for each fixed $n\ge4$; for the planar circular restricted problem in the worst case with the mass ratio as input (contrast: Kawamura–Thies–Ziegler, average-case P); for four point vortices; and for dispersing (Sinai) billiards with rational scatterers. | CONJECTURE |
| H | The encounter selection of the paper (integer points of $(3k+1)^2+\alpha\ell=\beta$) is a Manders–Adleman-type bounded quadratic-residue set. It serves as a succinct index into an exponentially long word. | Observation |

Sections below give the proofs. Section 6 lists open questions, Section 7 credits.

---

## 0. The gate layer of arXiv:2612.22767, as used here

We recall only what is used, with the paper's labels.

* $\theta\in(1,11/10)$ solves $6(\theta-1)(\theta+1)^3=\theta^2$. For $y\in\{\theta,1/\theta\}$, the *block* $\mathcal T_y$ is the composite of five planar maps: translation by $(1-t)(1,1)$; the shear $S_b:(a,b)\mapsto(a,b+1/a)$; translation by $(1/t-2+2t)(1,1)$; the shear $S_a:(a,b)\mapsto(a-1/b,b)$; translation by $(1-t)(1,1)$, where $t=(1+y)^{-1/2}$.
* Lemma lm:letters: $\mathcal T_y$ and $\mathcal T^{(2)}_y=\mathcal T_y\circ\mathcal T_{1/y}$ fix $\bar z=(-1,1)$. In the basis $((1,\theta),(\theta,1))$, $D\mathcal T^{(2)}_{1/\theta}(\bar z)=U=\begin{pmatrix}1&1/6\\0&1\end{pmatrix}$ and $D\mathcal T^{(2)}_{\theta}(\bar z)=L=\begin{pmatrix}1&0\\-1/6&1\end{pmatrix}$.
* Lemma lm:word: from a closed QBF $\Phi$ ($n=n(\Phi)$) one computes in polynomial time $m<2^n$ and an $O(n^2)$-gate NAND circuit $i\mapsto b_i$ with $[L_1\cdots L_m]=U^{V(\Phi)}$ ($L_j=b_{m+1-j}$, letter $\mathtt0\mapsto U$, $\mathtt1\mapsto L$). Every prefix product has norm $\le17\cdot10^{(n-3)/12}$. The AND gadget is the commutator $C(X,Y)=PQP^{-1}Q^{-1}$ with $P=A(X)L^{-2}$, $Q=B(Y)L^{-4}$, $A(X)=L^{-1}X^{-8}L^3X^3$, $B(Y)=L^{-2}Y^{-3}L^6Y$. NOT is $X\mapsto UX^{-1}$, and OR is $XY\,C(X,Y)^{-1}$.
* Lemma th:word: let $T_1,\dots,T_{10m}$ be the $10m$ elementary steps of the blocks selected by the bits. For *every* perturbation sequence with $\lVert\epsilon_j\rVert_\infty\le3\cdot2^{-14n}$, the recursion $z_0=(-1,1-2^{-7n})+\epsilon_0$, $z_j=T_j(z_{j-1})+\epsilon_j$ is defined and stays within $2^{-6n}$ of $\bar z_j$. Moreover
$$\Bigl\lVert z_{10m}-\bigl(\bar z-2^{-7n}DT_{[1,m]}(\bar z)(0,1)^\top\bigr)\Bigr\rVert_\infty\le 2^{7-n/7}2^{-12n}.$$
* Lemma lm:terminal: the first coordinate of $DT_{[1,m]}(\bar z)(0,1)^\top$ is $-V(\Phi)(1+1/\theta)^2$.

All other parts of the paper (the encounter grid, the physical tracking estimates, the fixed-time rescaling and the average case) are not used, except in remarks.

---

## 1. Robust prediction: a PSPACE ceiling (Theorems A, A′, A″)

**Definition 1.1 (robust reachability, RR$_\eta$).** A *succinct map sequence* is a polynomial-time procedure that, given $j\le T$ (binary), a dyadic point $x\in K=[-R,R]^d$ and $q$ in unary, outputs a dyadic $\tilde F_j(x)$ with $\lVert\tilde F_j(x)-F_j(x)\rVert_\infty\le2^{-q}$. Here $F_j:K\to K$ is $\Lambda$-Lipschitz in $\ell^\infty$. An *$\eta$-pseudo-orbit* from $x_0$ is a sequence $x_0,x_1,\dots,x_T$ in $K$ with $\lVert x_j-F_j(x_{j-1})\rVert_\infty\le\eta$. Given the sequence, a dyadic $x_0$, a box $B$ and $\eta$, the promise problem RR$_\eta$ asks to separate

* YES: some $\eta$-pseudo-orbit from $x_0$ has $x_T\in B$;
* NO: no $2\eta$-pseudo-orbit from $x_0$ has $x_T\in B^{+\eta}$ (the closed $\eta$-neighbourhood).

Every exact orbit is an $\eta$-pseudo-orbit. RR therefore asks for the prediction of a system subject to bounded adversarial noise. Its promise gap is in the noise level and in the target, not in the trajectory.

**Theorem A.** RR$_\eta$ is decidable in space $O\bigl(d\log(2R(\Lambda+1)/\eta)\cdot\log T+\mathrm{poly}\bigr)$, and also in time $T\cdot(2R(\Lambda+1)/\eta)^{O(d)}\cdot\mathrm{poly}$. In particular it is in PSPACE when $d,\log R,\log\Lambda,\log(1/\eta),\log T$ are polynomial in the input length.

*Proof.* Put $\delta=\eta/(\Lambda+1)$. Partition $K$ into closed cubes ("cells") of side $\delta$, giving $N=(2R/\delta)^d$ cells. Each cell has a description of $d\log(2R/\delta)$ bits. For $1\le j\le T$, draw an edge $c\to_j c'$ if
$$\operatorname{dist}_\infty\bigl(\tilde F_j(\mathrm{ctr}\,c),\,c'\bigr)\le\eta+\Lambda\delta/2+\delta/4,$$
with $\tilde F_j$ computed to precision $\delta/4$. The edge test runs in polynomial time. Accept iff there is a path $c_0\to_1c_1\to_2\cdots\to_Tc_T$ with $x_0\in c_0$ and $c_T\cap B\ne\emptyset$.

*YES ⇒ accept.* Take an $\eta$-pseudo-orbit $(x_j)$ with $x_T\in B$, and let $c_j\ni x_j$. Then $\lVert F_j(x_{j-1})-F_j(\mathrm{ctr}\,c_{j-1})\rVert\le\Lambda\delta/2$ and $\lVert x_j-F_j(x_{j-1})\rVert\le\eta$, so $\operatorname{dist}(\tilde F_j(\mathrm{ctr}\,c_{j-1}),c_j)\le\eta+\Lambda\delta/2+\delta/4$. Every edge is present, and $c_T\ni x_T\in B$.

*Accept ⇒ not NO.* Given an accepting path, set $y_0=x_0$. Inductively, the edge $c_{j-1}\to_jc_j$ provides $y_j\in c_j$ with $\lVert y_j-\tilde F_j(\mathrm{ctr}\,c_{j-1})\rVert\le\eta+\Lambda\delta/2+\delta/4$. Since $y_{j-1}\in c_{j-1}$, $\lVert\tilde F_j(\mathrm{ctr}\,c_{j-1})-F_j(y_{j-1})\rVert\le\Lambda\delta/2+\delta/4$. Hence
$$\lVert y_j-F_j(y_{j-1})\rVert\le\eta+\Lambda\delta+\delta/2\le\eta+(\Lambda+1)\delta=2\eta .$$
So $(y_j)$ is a $2\eta$-pseudo-orbit, and $y_T\in c_T$ lies within $\delta\le\eta$ of $B$. The instance is therefore not a NO instance.

*Complexity.* Path existence with exactly $T$ time-labelled steps is decided by Savitch recursion: $\mathrm{Reach}(c,j_1,c',j_2)$ guesses the cell at time $\lfloor(j_1+j_2)/2\rfloor$. The recursion depth is $\lceil\log_2T\rceil$, and each frame stores two cells and two times. Dynamic programming over $j$ gives the time bound. $\square$

**Theorem A′ (fixed systems).** Let $F:K\to K$ be one fixed Lipschitz map, for example the time-$h$ map of a fixed Lipschitz flow, approximable to any fixed precision. Let $\eta>0$ be fixed. Then RR$_\eta$ for $F_j\equiv F$, with input $(x_0,T)$ and $T$ in binary, is decidable in time $O(|x_0|+\log T)$.

*Proof.* $N$ is now a constant. Precompute the $N\times N$ Boolean edge matrix $A$, which is the same for every $j$. Locate $c_0$ in time $O(|x_0|)$, compute $A^T$ by repeated squaring in $O(N^3\log T)$ operations, and test the cells meeting $B$. $\square$

*Remark.* Moore's generalized shifts embedded in piecewise-affine maps of the square or in smooth flows, Tao's universal potential wells, the Turing-complete Euler flows of Cardona–Miranda–Peralta-Salas–Presas and the Turing-complete billiards of Miranda–Ramos are fixed systems whose *exact* prediction can be undecidable or, with binary time, EXP-complete (see the companion package ThreeBodyPredictionWithOnlyTimeAsInput). Theorem A′ shows that all of this universality lives below every fixed noise level: at resolution $\eta$ such a system is a finite automaton with $(R(\Lambda+1)/\eta)^{O(d)}$ states.

**Theorem A″ (resolution law).** For autonomous families $F=F_I$ given with $d,R,\Lambda,\eta$, robust prediction is in time $(2R(\Lambda+1)/\eta)^{O(d)}\cdot\mathrm{poly}(|I|)\cdot\log T$. Hence it is in P when $d\log(R(\Lambda+1)/\eta)=O(\log|I|)$. A PSPACE-hardness (resp. NP-hardness) proof for robust prediction must use resolution $d\log(R(\Lambda+1)/\eta)=\omega(\log|I|)$, unless P = PSPACE (resp. P = NP). *Proof.* As for A′, with $N$ polynomial. $\square$

The time horizon is never the obstruction, since $\log T$ enters linearly. Only the resolution budget $d\log(R\Lambda/\eta)$ can carry hardness. This is the dynamical form of the principle that a measurement yields at most its resolution.

---

## 2. The deflection layer attains the ceiling (Theorem B)

**Theorem B.** RR$_\eta$ is PSPACE-hard already for $d=2$, for succinct sequences of the paper's steps (translations along $(1,1)$ and the shears $S_a,S_b$, all area-preserving), with $\eta=\frac32\cdot2^{-14n}$ and $T=10m<10\cdot2^n$. With Theorem A, this robust problem is PSPACE-complete.

*Proof.* Given $\Phi$, compute $m$ and the bit circuit of Lemma lm:word. Step $j$ is $T_j$ from Lemma th:word, determined by $b_{\lceil j/10\rceil}$ and $j\bmod10$. Its constants $\sqrt{1+\theta^{\pm1}}$ are computable to any precision in polynomial time, so the sequence is succinct. The shears are only defined for $|a|,|b|\ge1/4$. Outside the box $\bar z_{j-1}+[-1/8,1/8]^2$ we replace $T_j$ by any $17$-Lipschitz extension into a large box $K$. Lemma th:word shows that every perturbed sequence with $\lVert\epsilon_j\rVert\le3\cdot2^{-14n}$ stays within $2^{-6n}<1/8$ of $\bar z_j$, so the extension is never visited by a $2\eta$-pseudo-orbit. On these boxes the maps are $17$-Lipschitz, because the shear derivative has entries at most $1/a^2\le(16/9)^2$.

Let $x_0=(-1,1-2^{-7n})$, $P_v=\bar z-2^{-7n}D_v(0,1)^\top$ with $D_v=DT_{[1,m]}(\bar z)$ for $V(\Phi)=v$, and $B=P_1+[-2^{-11n},2^{-11n}]^2$. Since $2\eta=3\cdot2^{-14n}$, Lemma th:word applies to all $2\eta$-pseudo-orbits. They end within $2^{7-n/7}2^{-12n}$ of $P_{V(\Phi)}$. By Lemma lm:terminal the first coordinates of $P_1$ and $P_0$ differ by $(1+1/\theta)^22^{-7n}>3\cdot2^{-7n}$.
If $V(\Phi)=1$, the exact orbit ends in $B$: YES.
If $V(\Phi)=0$, every $2\eta$-pseudo-orbit ends at distance $>3\cdot2^{-7n}-2^{-11n}-2^{-12n}>\eta$ from $B$: NO.
TQBF is thus reduced to RR$_\eta$. $\square$

*Remarks.* (i) Theorem B is the abstract-layer version of the robustness conjecture for the paper's physical instances (Conjecture D′ of the companion package ThreeBodyPredictionBetweenPSPACEAndEXP). That conjecture would follow if the physical tracking estimates of arXiv:2612.22767 tolerated per-orbit perturbations of size $2^{-\mathrm{poly}}$. Their error budgets are additive across encounters, which is evidence for it.
(ii) The norm bound $17\cdot10^{(n-3)/12}$ on prefix products in Lemma lm:word is what makes the layer robust. Linear amplification is $2^{O(n)}$, so noise at scale $2^{-14n}$ cannot overtake the signal at $2^{-7n}$. Theorem A shows that more amplification would not raise the robust complexity above PSPACE. A dynamical reduction that reaches EXP must therefore use non-robust (exponential-precision) information, as generalized shifts do.

---

## 3. The solvable gate law (Theorems C, C′, C″)

A *gadget* is a word $W(X_1,\dots,X_k)$ in variables and their inverses with constants from a group $G$. An *encoding* is a pair $e_0\ne e_1$ in $G$. A gadget *computes* $f:\{0,1\}^k\to\{0,1\}$ if $W(e_{x_1},\dots,e_{x_k})=e_{f(x)}$. *Composable* means that inputs and outputs use the same encoding. This is the recursive compilation of arXiv:2612.22767, with $e_0=I$ and $e_1=U$, and of Barrington's theorem.

**Lemma 3.1 (normalisation).** WLOG $e_0=1$. *Proof.* Put $u=e_0^{-1}e_1$ and $W'(X)=e_0^{-1}W(e_0X_1,\dots,e_0X_k)$. Then $W'$ is again a gadget and computes $f$ for the encoding $\{1,u\}$. $\square$

**Lemma 3.2 (conjugate expansion).** Write $W=c_0Z_1^{\varepsilon_1}c_1Z_2^{\varepsilon_2}\cdots Z_r^{\varepsilon_r}c_r$ with variables $Z_i$ and constants $c_i$, and put $d_i=c_0c_1\cdots c_{i-1}$. Then, in any group,
$$W=\Bigl(\prod_{i=1}^r d_iZ_i^{\varepsilon_i}d_i^{-1}\Bigr)\,d_{r+1}.$$
*Proof.* Insert $d_i^{-1}d_i$ between consecutive factors. $\square$

**Theorem C.** Let $u\ne1$ and let a gadget $W(X,Y)$ compute AND for the encoding $\{1,u\}$. Then $u\in[N,N]$ with $N=\langle\!\langle u\rangle\!\rangle_G$, and $N$ is perfect.

*Proof.* $[N,N]$ is characteristic in $N\trianglelefteq G$, so it is normal in $G$. Work in $\bar G=G/[N,N]$, where $\bar N$ is abelian and normal. For $X,Y\in\bar N$, Lemma 3.2 gives $W(X,Y)=\varphi(X)\psi(Y)d$. Here $\varphi(X)=\prod_{i:Z_i=X}d_iX^{\varepsilon_i}d_i^{-1}$, and $\psi$ is defined likewise. Each factor is an automorphism of the abelian group $\bar N$ applied to $X^{\pm1}$, so $\varphi$ and $\psi$ are homomorphisms $\bar N\to\bar N$. From $W(1,1)=1$ we get $d=1$, from $W(\bar u,1)=1$ we get $\varphi(\bar u)=1$, and from $W(1,\bar u)=1$ we get $\psi(\bar u)=1$. Hence $\bar u=W(\bar u,\bar u)=1$, so $u\in[N,N]$. Since $[N,N]$ is normal in $G$, $N=\langle\!\langle u\rangle\!\rangle\le[N,N]\le N$. $\square$

**Corollaries.**
1. *Solvable groups.* If $G$ is solvable and $N$ is perfect, then $N=N^{(k)}\le G^{(k)}=1$. So no solvable group has a composable AND gadget, for any encoding (Lemma 3.1). NOT, $X\mapsto uX^{-1}$, exists in every group. The same computation shows that every composable gadget in a solvable group computes, modulo $[N,N]$, a function of the form $x\mapsto d\prod_i a_i^{x_i}$, i.e. an affine one.
2. *Free groups.* A nontrivial normal subgroup of a free group is free and nontrivial, hence not perfect. So free groups have no composable AND gadget either.
3. *Theorem C″.* In $\Gamma=\langle U,L\rangle$, the paper's identity $[C(X,Y)]=U^{xy}$ is a composable AND gadget with constants in $\Gamma$. So $U\in[N,N]$ and $\Gamma$ is not free. Conjugating by $\mathrm{diag}(6^{1/2},6^{-1/2})$ turns the generators into the parabolic pair $\begin{pmatrix}1&1\\0&1\end{pmatrix},\begin{pmatrix}1&0\\-1/36&1\end{pmatrix}$, for which non-freeness is classical (Lyndon–Ullman-type results for rational parameters). The gate law gives a one-line, logic-based proof.

*Scope.* Theorem C concerns *composable gadgets with a fixed encoding*. It says nothing about general group programs (Barrington–Thérien), where each instruction picks one of two arbitrary elements and the output test is arbitrary. Whether AND has polynomial-length programs over finite solvable groups is a well-known open problem.

**Theorem C′ (mechanism obstructions).** In the paper's method, the logic is carried by derivatives of the block (return) maps at a common reference point, and the readout is a linear functional of their product. Theorem C applies to the group these derivatives generate:

* *Liouville-integrable regions.* On an open set with action–angle coordinates $(I,\varphi)\in D\times\mathbb T^k$ and $H=h(I)$, the flow is $\varphi\mapsto\varphi+t\,\omega(I)$, so
$$D\Phi_t(I,\varphi)=\begin{pmatrix}\mathrm{Id}&0\\t\,D\omega(I)&\mathrm{Id}\end{pmatrix}.$$
Along one orbit $I$ is fixed, so all these matrices lie in one abelian group, and changing coordinates at a common reference point conjugates them by a single matrix. By Corollary 1 no composable AND can be compiled. This covers the decoupled Kepler proxy of the paper (bodies 1, 2 orbiting body 3 independently). In the paper the noncommuting shears $U,L$ come *only* from the mutual 1–2 deflection. It also covers the three-vortex problem, which is integrable for all circulations (Gröbli; Novikov; Aref), on regions foliated by compact regular tori.
* *Polygonal billiards.* In boundary coordinates $(s,\theta)$, the outgoing angle depends only on $\theta$ ($\theta'=\pm\theta+$const). So every derivative of the billiard map is upper triangular, $\begin{pmatrix}\ast&\ast\\0&\pm1\end{pmatrix}$, and the derivative group lies in a solvable Borel subgroup.

These are obstructions to linearised deflection logic, not lower or upper complexity bounds. Systems with discontinuities (polygon vertices, generalized shifts) can compute by *branching*, as the ray-tracing hardness results of Reif–Tygar–Yoshida and the Turing-complete billiards of Miranda–Ramos do. Section 4 says what linearised compilation in a solvable group can reach.

---

## 4. Succinct word problems (Theorems D, D′)

A *circuit-succinct word* over a finite generating set $S^{\pm1}$ of $G$ is a pair $(m,\mathcal C)$, where $m\le2^{\mathrm{poly}}$ is in binary and $\mathcal C$ is a Boolean circuit mapping $i<m$ to the $i$-th letter. SWP$(G)$ asks whether the product $[w]$ equals $1$. This is the problem that the linearised layer of a deflection construction poses.

**Theorem D.**
1. SWP$(\Gamma)$ is PSPACE-complete. Hardness already holds for positive words with the promise $[w]\in\{I,U\}$.
2. For every finitely generated $G\le GL_k(\mathbb Z[1/N])$, SWP$(G)\in$ PSPACE.
3. SWP$(\mathbb Z^r)$ ($r\ge1$) is C$_=$P-complete, and so is SWP$(G)$ for every infinite finitely generated torsion-free nilpotent $G$.

*Proof.* (2) Choose $c$ with $N^cs\in M_k(\mathbb Z)$ for all $s\in S^{\pm1}$, and let $C_0$ bound their entries. Then $M=N^{cm}([w]-I)$ is an integer matrix with entries of absolute value at most $(kC_0)^m+N^{cm}$. If $M\ne0$, a nonzero entry has fewer than $\log_2((kC_0)^m+N^{cm})=O(m)$ prime divisors. Every generator is invertible modulo each prime $p\nmid N$. The algorithm enumerates the first $O(m)$ primes not dividing $N$ (each has $O(\log m)$ bits, tested by trial division in polynomial space). For each such $p$ it streams $i=0,\dots,m-1$, evaluates $\mathcal C(i)$ and keeps the running product in $GL_k(\mathbb F_p)$. It accepts iff every product is $I$. The space used is polynomial.
(1) $\Gamma\le SL_2(\mathbb Z[1/6])$, so membership follows from (2). For hardness, Lemma lm:word gives a positive succinct word with $[w]=U^{V(\Phi)}$, so $[w]=I\iff\Phi$ is false. This is coTQBF, which is PSPACE-hard.
(3) For $\mathbb Z^r$, each coordinate of $[w]$ is $\#\{i:\text{letter }+e_k\}-\#\{i:\text{letter }-e_k\}$, a GapP function. $[w]=0$ iff $\sum_k(\cdot)^2=0$, and GapP is closed under products and sums, so SWP$(\mathbb Z^r)\in$ C$_=$P. For hardness, given a circuit $\varphi$ on $k$ inputs, the word whose $i$-th letter is $a$ if $\varphi(i)$ and $a^{-1}$ otherwise has $[w]=a^{2\#\varphi-2^k}$, and "$\#\varphi=2^{k-1}$" is C$_=$P-complete. The fixed words representing $a$ in any generating set keep this a polynomial-time reduction. For nilpotent $G$, Mal'cev's theorem embeds $G$ into $UT_k(\mathbb Z)$, and inverses of the generators are again unitriangular and integral. With $M_t=I+N_t$, $N_t$ strictly upper triangular,
$$\prod_{t=1}^m(I+N_t)=\sum_{s=0}^{k-1}\ \sum_{t_1<\cdots<t_s}N_{t_1}\cdots N_{t_s},$$
since products of $k$ strictly upper triangular matrices vanish. Each entry is therefore a sum over $s$-tuples of polynomial-bit indices, with $s\le k-1$ fixed, of a polynomial-time computable bounded integer: a GapP function. As before $[w]=I$ is a C$_=$P predicate. Hardness holds because $G\supseteq\mathbb Z$. $\square$

**Reading.** Under linearised compilation, an integrable (abelian) or nilpotent monodromy group only gives questions in C$_=$P $\subseteq$ PP. The paper's non-solvable $\Gamma$ gives PSPACE. Unless C$_=$P = PSPACE, which is open but would be very surprising, the passage from integrable to non-integrable dynamics is exactly the passage from counting to alternation in the linearised layer.

**Conjecture D′.** For every finitely generated solvable $G\le GL_k(\mathbb Q)$, SWP$(G)$ lies in the counting hierarchy. *Evidence.* For $\mathrm{Aff}(\mathbb Z[1/2])$ the product is $(2^{a_m},\sum_t\varepsilon_t2^{a_t})$, where the $a_t$ are prefix sums (GapP) of exponential size. Testing the translation part modulo a prime $p$ needs $a_t\bmod(p-1)$ inside a further sum over $t$, which is a $\#\mathrm P^{\#\mathrm P}$-type computation. Randomising over primes also needs closure of the relevant level of CH under the BP-operator, which we have not checked beyond PP. Turning this into a proof for all solvable linear groups (Mal'cev–Kolchin triangularisation) is routine in outline but not written out here.

---

## 5. Transfers to other systems (Theorems E, E′, F, G, H)

**Theorem E (repulsive gate layer).** Let $S_b^-(a,b)=(a,b-1/a)$ and $S_a^-(a,b)=(a+1/b,b)$, the shears with the sign of the 1–2 interaction reversed, and let all drifts change sign: translation by $-c(1,1)$ replaces $+c(1,1)$. With the linear map $\psi(a,b)=(-b,-a)$, an isometry of $\ell^\infty$ with $\psi(-1,1)=(-1,1)$,
$$\psi S_b\psi^{-1}=S_a^-,\qquad\psi S_a\psi^{-1}=S_b^-,\qquad\psi\,\tau_{c(1,1)}\,\psi^{-1}=\tau_{-c(1,1)} .$$
Hence $\psi\mathcal T_y\psi^{-1}$ is the repulsive block with the two encounter types exchanged (the $a$-update before the $b$-update, i.e. the sign pattern of the grid offsets $k_i$ flipped). Lemmas lm:letters, lm:word, th:word and Theorem B hold verbatim for the repulsive layer, with the same fixed point and the same norms.

*Proof.* Direct substitution. $\psi^{-1}=\psi$, and $S_b(\psi(a,b))=S_b(-b,-a)=(-b,-a-1/b)$, so $\psi S_b\psi(a,b)=(a+1/b,b)=S_a^-(a,b)$. Symmetrically $\psi S_a\psi(a,b)=\psi(-b+1/a,-a)=(a,b-1/a)=S_b^-(a,b)$, and $\psi(\psi(z)+c(1,1))=z-c(1,1)$. Conjugating by a linear isometry preserves fixed points (here $\psi(\bar z)=\bar z$), $\ell^\infty$-norms of derivative products, domains up to relabelling, and the quadratic Taylor bounds. $\square$

*Physical reading (Conjecture E′).* In the paper both the shears and the drifts come from the mutual 1–2 interaction at first order (the drifts are the accumulated weak pulls during non-selected passes). Reversing that interaction while keeping attraction to body 3 is the planar Coulomb problem with charges $q_1q_2>0$ and $q_1q_3,q_2q_3<0$. Theorem E shows that its first-order gate layer is the paper's up to $\psi$. The physical tracking estimates are needed to conclude PSPACE-hardness, so this part is a conjecture. Note that three charges cannot reproduce pure attraction ($q_iq_j=-m_im_j$ for all pairs forces $q_2q_3=m_2m_3m_1^2/q_1^2>0$), so the repulsive pair is unavoidable for Coulomb systems.

**Theorem F (two bodies are easy).** Given rational masses, positions, velocities and $t$ for two bodies, with the promise that there is no collision on $[0,t]$, a $(1+2^{-p})$-approximation of $r(t)=\lVert x_1(t)-x_2(t)\rVert$ is computable in time poly$(|I|,p)$.

*Proof sketch (standard).* The relative motion is a Kepler problem with $\mu=m_1+m_2$. Compute to $\mathrm{poly}(|I|,p)$ bits the energy $E$, the angular momentum $h=r_0\times v_0$ (rational) and the eccentricity. If $h\ne0$, then $|h|\ge2^{-\mathrm{poly}}$, so the pericentre $q=h^2/(\mu(1+e))\ge2^{-\mathrm{poly}}$. Elliptic case: reduce the mean anomaly $M_0+\sqrt{\mu/a^3}\,t$ modulo $2\pi$ using $\pi$ and the mean motion to $p+\log t+O(|I|)$ bits, then solve $\mathcal E-e\sin\mathcal E=M$ by bisection (the left side is strictly increasing), and set $r=a(1-e\cos\mathcal E)\ge q$. The hyperbolic and parabolic cases use $e\sinh H-H=M$ with $|H|=O(\log M)$, or Barker's cubic. If $h=0$ the motion is radial: invert the radial Kepler equation on the collision-free interval. Because $r\ge q\ge2^{-\mathrm{poly}}$, absolute precision $2^{-p-\mathrm{poly}}$ gives relative precision $2^{-p}$. $\square$

So, with Theorem 1 of arXiv:2612.22767, P versus PSPACE-hard for $n=2$ versus $n=3$, and by Theorem C′ the jump comes from the non-integrable mutual deflection.

**Conjectures G.**
1. *Fixed $n\ge4$.* Add $n-3$ bodies of mass $2^{-\mathrm{poly}}$ at distance $2^{\mathrm{poly}}$. Their tidal accelerations on bodies 1–3 are $2^{-\mathrm{poly}}$ over the whole (rescaled) time window. PSPACE-hardness follows if the paper's tracking estimates absorb a uniform force perturbation of that size, which is the same robustness as Conjecture D′ of the companion package. (For $n$ part of the input, hardness is immediate.)
2. *Circular restricted problem, worst case.* With a single light body there is no second gap, but encounters with the secondary produce Kepler-map shears, and the Poincaré map is a 2-D area-preserving twist map. Its derivative group along orbits is in $SL_2(\mathbb R)$ and can be non-solvable. Conjecture: with the mass ratio as input, the planar circular restricted problem is PSPACE-hard in the worst case. Kawamura–Thies–Ziegler prove it polynomial-time *on average*, which would make this a genuine average/worst-case gap.
3. *Four point vortices.* Three vortices are integrable (Theorem C′). Two weak vortices circling a strong one have periodic "eclipses" whose mutual effect is constrained by conservation of angular impulse $\sum\Gamma_ir_i^2$, which is the integrable obstruction. A fourth vortex breaks it (non-integrability: Ziglin; Koiller–Carvalho). Conjecture: prediction for four vortices with circulations as input is PSPACE-hard.
4. *Dispersing billiards.* With convex rational (circular) scatterers the derivative group is hyperbolic and non-solvable. Conjecture: robust prediction in planar Sinai billiards with input scatterers is PSPACE-complete. This is a smooth-mechanism counterpart of branching constructions.

**Observation H (encounter selection).** Lemma `cl:grid-integer-output` of arXiv:2612.22767 selects the encounters as $\{k:(3k+1)^2\le\beta,\ (3k+1)^2\equiv\beta\pmod\alpha\}$. The weights are built from $\pm1$ sign vectors of a NAND circuit, which is the shape of the Manders–Adleman NP-complete bounded quadratic-residue problem. Here the set is used not for hardness but as a *succinct pointer*: the dynamics needs no stored state to find the $i$-th instruction of an exponentially long word, because only grid eclipses come close enough to deflect. In a fixed-object reading, the hard part is carried by the exponentially long but polynomially described word (Theorem D), and the quadratic-residue index is the cheapest way to make a periodic system visit it in order.

---

## 6. Open questions

1. **Physical robustness.** Are the three-body instances of arXiv:2612.22767 robust to per-orbit perturbations of size $2^{-\mathrm{poly}}$? If so, robust three-body prediction is PSPACE-complete, and Theorem A says that is the ceiling.
2. **Converse gate law.** Does every group in which some $u\ne1$ has perfect normal closure admit a composable AND gadget? Is SWP PSPACE-complete for every finitely generated linear group that is not virtually solvable (Tits alternative)? In particular, for $F_2$, which by Theorem C has no fixed-encoding gadget?
3. **Solvable linear groups.** Prove Conjecture D′ (SWP in CH), or find a solvable linear group with PSPACE-hard SWP. The latter would separate "solvable monodromy" from "counting" in dynamics.
4. **Smooth logic without non-solvable linearisation.** Can a smooth flow with no discontinuities be PSPACE-hard to predict robustly while every linearised return group along its orbits is solvable, e.g. through nonlinear KAM effects? Theorem C′ rules out only the linearised mechanism.
5. **Physical transfers.** Conjectures E′ and G1–G4.
6. **Gate parameter versus mass ratio.** The shear parameter $1/6$ (through $\theta$) is fixed, while the mass ratio $m_3/m_1\ge2^{|\Phi|}$ is used for the tracking estimates. Can bounded mass ratios support the same gate layer with larger per-encounter errors, compensated by the norm bounds of Lemma lm:word?

---

## 7. Credits

* I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026). The main theorem, the encounter grid, the gate layer (Lemmas lm:letters, lm:word, th:word, lm:terminal) and the fixed-time and average-case results are theirs. This note uses their lemmas as cited results.
* D. A. Barrington, bounded-width branching programs and NC¹ (1989). D. A. Barrington and D. Thérien, programs over finite monoids (1988). U. Hertrampf, C. Lautemann, T. Schwentick, H. Vollmer and K. W. Wagner, leaf languages and polynomial-time bit reductions (1993). These are the background for succinct word problems and group programs.
* A. I. Mal'cev, embedding of finitely generated torsion-free nilpotent groups into $UT_k(\mathbb Z)$. J. Tits, the Tits alternative. R. C. Lyndon and J. L. Ullman, groups generated by two parabolic linear fractional transformations (1969).
* K. Manders and L. Adleman, NP-complete decision problems for binary quadratics (1978).
* C. Moore, *Unpredictability and undecidability in dynamical systems*, PRL 64 (1990). T. Tao, *On the universality of potential well dynamics* (2017). R. Cardona, E. Miranda, D. Peralta-Salas and F. Presas, Turing-complete Euler flows (2021). E. Miranda and I. Ramos, *Two-dimensional billiards are Turing complete* (2026). J. Reif, J. D. Tygar and A. Yoshida, the computability and complexity of optical ray tracing (1990). J. Reif and S. Tate, *The complexity of N-body simulation* (1993). E. Fredkin and T. Toffoli, *Conservative logic* (1982).
* A. Kawamura, H. Thies and M. Ziegler, *Average-case polynomial-time computability of Hamiltonian dynamics*, MFCS 2018.
* W. Gröbli (1877), E. A. Novikov (1975) and H. Aref (1979) on the integrability of three point vortices. S. L. Ziglin (1980) and J. Koiller and S. P. Carvalho (1989) on the non-integrability of four.
* Companion packages in this repository from the same crossover: ThreeBodyPredictionWithOnlyTimeAsInput, ThreeBodyPredictionBetweenPSPACEAndEXP, ArithmeticPlacementOfThreeBodyQuestions.
