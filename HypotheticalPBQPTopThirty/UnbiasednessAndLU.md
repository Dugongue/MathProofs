# Certifying unbiasedness and local-unitary equivalence under a hypothetical P = BQP

**Status.** Written proofs, not independently audited. Statements marked "(cited from memory, not re-checked)" rely on literature that was not re-read for this manuscript.

**Hypotheses.** (L) $\mathsf P=\mathsf{BQP}$ for languages; (Pr) $\mathsf{PromiseP}=\mathsf{PromiseBQP}$; (S) classical sampling of quantum output distributions. Verdict tags: SOUND, GAP, OPEN.

**Portfolio entries.** Result #7 in the MathProofs top-thirty list ([spectral unbiasedness implies all algebraic cycle identities](../DesignolleExtensions/SpectralHeredity.md)), result #16 ([sharp selected-sum bounds](../DesignolleExtensions/SelectedSumBounds.md)), result #25 ([Bell certification of unbiased relations](../DesignolleExtensions/BellRelations.md)) and result #27 ([bipartite equiangular tight frames](../ETFAllDimensionsAllPurities.lean)). Theorem A also uses the selected-sum corollary in [TopThirtyExtensions/SelectedSums.md](../TopThirtyExtensions/SelectedSums.md).

**Why a succinct model.** Results #7, #16, #25 and #27 are finite-dimensional structure theorems. P = BQP can act on them only when the dimension is exponential and the objects are given by circuits. Every theorem below is therefore about circuit-described measurement tuples or circuit-prepared states.

## 0. Results

| Item | Statement | Hypotheses | Status |
| --- | --- | --- | --- |
| A | Certifying unbiasedness of circuit tuples has three precision regimes. Normalised defect: DQC1-complete, so PromiseP under (Pr). Operator-norm gap: coQMA-complete, untouched by (Pr). Exact spectral or exact norm: $\mathsf{C_=P}$-complete, so in $\mathsf P$ iff $\mathsf P=\mathsf{PP}$, which (L) does not imply relative to an oracle. | unconditional + (L)/(Pr) | SOUND (cited inputs, §1.7) |
| B | LU-equivalence across access models. Circuit bipartite with one polynomial-dimensional party: PromiseBQP-complete (PromiseP under (Pr)). Both parties exponential: QSZK-hard. Circuit tripartite with two small parties: in PromiseQCMA, NP-hard and BQP-hard; PromiseNP-complete under (Pr). | unconditional + (Pr) | SOUND, except membership for B(ii) (OPEN; PSPACE upper bound) |
| A4 | Exact Bell-table certification of circuit strategies certifies support relations; in $\mathsf{C_=P}$. | unconditional | GAP (hardness of the support version) |
| §4 | Post-quantum assumptions, certified randomness, pseudorandom states | (L)/(Pr) | folklore or GAP; logged, not claimed |

## 1. Theorem A: three precision regimes for certifying unbiased measurements

### 1.1 Model

Fix a gate set with amplitudes in $\mathbb Z[i,1/\sqrt2]$; for definiteness $\lbrace H,S,\text{Toffoli}\rbrace$. Generalised Toffoli gates $C^\ell X$ are allowed and are classical. Let $n=2^\nu$, $r=2^\rho$, $d=nr=2^w$. A *circuit tuple* is a list of $k$ circuits $U_1,\dots,U_k$ on $w$ qubits. It defines projective measurements
$$P_{a\mid j}=U_j(\lvert a\rangle\langle a\rvert\otimes I_r)U_j^\dagger,\qquad a\in\lbrace0,1\rbrace^\nu,$$
so all outcome ranks equal $r$ automatically. Selected sums are $S_\sigma=\sum_jP_{\sigma(j)\mid j}$. Following result #7, $\lambda_{k,n}$ is the largest root of $\mu_{k,n}$. $k$ is given in unary.

Problems:
- **SPEC-UM($k$):** is the characteristic polynomial of every $S_\sigma$ equal to $\mu_{k,n}(z)^r$? (Condition 1 of result #7.)
- **NORM-UM($k$):** is $\max_\sigma\lVert S_\sigma\rVert\le\lambda_{k,n}$?
- **APPROX-UM$_{a,b}$($k$):** with $\Delta:=\sum_{2\le\lvert J\rvert\le k}\frac1d\,\mathbb E_\sigma\mathrm{Tr}(D_J^2)$ the normalised total squared cycle defect of result #7: YES if $\Delta\le a$, NO if $\Delta\ge b$, with $b-a\ge1/\mathrm{poly}$.
- **GAPNORM-UM$_\varepsilon$($k$):** YES if $\max_\sigma\lVert S_\sigma\rVert\le\lambda+\varepsilon$; NO if $\max_\sigma\lVert S_\sigma\rVert\ge\lambda+2\varepsilon$, with $\varepsilon\ge1/\mathrm{poly}$.

A priori, SPEC-UM asks for equality of characteristic polynomials of $n^k$ exponential-size succinct matrices; the natural upper bound is PSPACE ($\mathsf{NC}^2$ linear algebra in dimension $2^w$ with entries computable in polynomial space). NORM-UM is an exact universally quantified operator-norm bound, of exact-precision QMA type.

### 1.2 Lemma A0 (normal form for $n=2$; SOUND, self-contained)

For $n=2$ write $A_j=P_{0\mid j}-P_{1\mid j}$: Hermitian unitaries, traceless since the ranks are equal. Then for every $k\ge2$:
$$\text{SPEC-UM}\iff\text{NORM-UM}\iff\text{the }A_j\text{ pairwise anticommute}.$$

*Proof.* $S_s=k/2+\frac12\sum_js_jA_j$ for sign vectors $s$. $\mu_{k,2}(z)=z^2-kz+k(k-1)/4$ (from $p_k$ with $(2)_u=0$ for $u\ge3$), with roots $k/2\pm\sqrt k/2$, so $\lambda_{k,2}=(k+\sqrt k)/2$.

If the $A_j$ anticommute then $(\sum s_jA_j)^2=kI$ and $\sum s_jA_j$ is traceless, so each $S_s$ has eigenvalues $k/2\pm\sqrt k/2$, each with multiplicity $r$. This is SPEC-UM, hence NORM-UM.

Conversely, $\mathbb E_s(\sum s_jA_j)^2=kI$. NORM-UM says each $(\sum s_jA_j)^2\le kI$; an average of operators $\le kI$ that equals $kI$ forces each to equal $kI$. So $\sum_{i<j}s_is_j\lbrace A_i,A_j\rbrace=0$ for all $s$. Multiplying by $s_is_j$ and averaging isolates $\lbrace A_i,A_j\rbrace=0$. SPEC-UM ⇒ NORM-UM is trivial. ∎

### 1.3 Theorem A1 (exact regime; SOUND)

**Statement.** SPEC-UM($k$) is $\mathsf{C_=P}$-complete for every $k\ge2$. NORM-UM($k$) is $\mathsf{C_=P}$-complete for $n=2$ and every $k$, and for $k=4$ and every $n$. (Inputs: result #7 for SPEC membership at $k\ge4$; result #16 and the selected-sum corollary for NORM at $k=4$, $n>2$.)

**Membership of SPEC-UM in $\mathsf{C_=P}$.** By result #7 (condition 1 ⟺ condition 3), SPEC-UM holds iff for $m=2,\dots,k$
$$\mathbb E_\sigma\mathrm{Tr}(S_\sigma^{2m})=\beta_m:=r\sum_{\mu_{k,n}(\rho)=0}\rho^{2m}.$$
$\beta_m$ is rational with $\mathrm{poly}(k,\log n)$ bits: the nonzero roots are the roots of $p_k(z)=\sum_u(-1)^u\binom ku(n)_un^{-u}z^{k-u}$, and Newton's identities give the power sums. Pad all $U_j$ to the same Hadamard count $h$ (insert $HH$ pairs; $S$ and Toffoli add no $\sqrt2$ factor). Each matrix entry $\langle x\vert U\vert z\rangle$ equals $2^{-h/2}g(x,z)$ with $\mathrm{Re}\,g,\mathrm{Im}\,g\in\mathsf{GapP}$ (sum over Hadamard paths). Hence $\langle x\vert P_{a\mid j}\vert y\rangle=2^{-h}\sum_{z:\,z_{\mathrm{out}}=a}g_j(x,z)\overline{g_j(y,z)}$, and
$$F_m:=n^k2^{2mh}\,\mathbb E_\sigma\mathrm{Tr}(S_\sigma^{2m})=\sum_\sigma\sum_{j\in[k]^{2m}}\sum_{\text{indices}}(\text{products of }4m\text{ GapP values})$$
is a Gaussian-integer GapP function: sums over exponentially many polynomially checkable index tuples of products of polynomially many GapP functions stay in GapP. SPEC-UM holds iff $\sum_{m=2}^k\lvert D_mF_m-N_m\rvert^2=0$, with $D_m,N_m\in\mathsf{FP}$ clearing the denominators of $n^k2^{2mh}\beta_m$. The left side is GapP, so the test is $\mathsf{C_=P}$. ∎

Without result #7 one has only the algebraic definition, which is also $\mathsf{C_=P}$; the content is that the *spectral* definition collapses to it. For $k\le3$ this is Designolle–Farkas's theorem ([arXiv:2609.20728](https://arxiv.org/abs/2609.20728)); for $k\ge4$ it is result #7.

**Membership of NORM-UM.** For $n=2$, Lemma A0 reduces it to SPEC-UM. For $k=4$ and any $n$: result #16 says $\max_\sigma\lVert S_\sigma\rVert\ge\lambda_{4,n}$ always, with equality forcing every triple to be algebraically 3-fold unbiased (hence pairwise unbiased, hence of equal ranks). The [selected-sum corollary](../TopThirtyExtensions/SelectedSums.md) (a Gauss–Radau consequence of identity (1) of result #7) says: for a tuple whose proper subtuples are unbiased, $\max_\sigma\lVert S_\sigma\rVert\ge\lambda$, with equality iff the tuple is 4-fold unbiased. So NORM-UM(4) ⟺ 4-UM ⟺ SPEC-UM(4) $\in\mathsf{C_=P}$.

**Hardness ($n=2$, every $k\ge2$).** Source problem: ZERO-ACC $=\lbrace H/\text{Toffoli circuits }C\text{ with acceptance probability exactly }0\rbrace$, which is $\mathsf{C_=P}$-complete ($\mathsf{coNQP}=\mathsf{C_=P}$; Fenner–Green–Homer–Pruim, Yamakami–Yao, cited from memory, not re-checked). The acceptance probability is $\sum_y\lvert g(y)\rvert^2/2^h$, a GapP numerator.

1. *Ancilla-free identity gadget.* Let $C$ act on $m$ qubits from $\lvert0^m\rangle$, and let $C'$ be $C$ followed by the AND of its output with a fresh $\lvert+\rangle$ qubit inside the register. Then $p'=p/2\le1/2$, and $p'=0\iff p=0$. Put $A_0=I-2\lvert0^m\rangle\langle0^m\rvert$ (an $X$-conjugated multi-controlled $Z$) and $B=C'^\dagger(I-2\Pi_{\mathrm{acc}})C'$, both Hermitian involutions, and $V:=A_0BA_0B$.

   *Claim: $V=I\iff p=0$.* $V=I\iff A_0B=BA_0\iff B$ commutes with the rank-one projector $\lvert0\rangle\langle0\rvert\iff B\lvert0\rangle=c\lvert0\rangle$ with $c=\pm1$. Since $B\lvert0\rangle=\lvert0\rangle-2C'^\dagger\Pi_{\mathrm{acc}}C'\lvert0\rangle$, this means $C'^\dagger\Pi_{\mathrm{acc}}C'\lvert0\rangle=\frac{1-c}2\lvert0\rangle$, so $p'=\langle0\vert C'^\dagger\Pi_{\mathrm{acc}}C'\vert0\rangle\in\lbrace0,1\rbrace$; $p'\le1/2$ leaves $p'=0$. Conversely $p'=0$ gives $\Pi_{\mathrm{acc}}C'\lvert0\rangle=0$, so $B\lvert0\rangle=\lvert0\rangle$. ∎

   Controlled-$V$ needs no controlled $C'$: controlled-$(C'^\dagger ZC')=C'^\dagger(cZ)C'$.
2. *Anticommutation gadget.* On $A$ (1 qubit) $\otimes$ $c$ (1 qubit) $\otimes$ $B'$ ($m$ qubits), let $U=\begin{pmatrix}0&I\\-V&0\end{pmatrix}$ in the $c$-block form. Concretely $U=Z_cX_c(\lvert0\rangle\langle0\rvert_c\otimes V+\lvert1\rangle\langle1\rvert_c\otimes I)$, so $U\lvert0,x\rangle=-\lvert1\rangle V\lvert x\rangle$ and $U\lvert1,x\rangle=\lvert0,x\rangle$. Let $cU=\lvert0\rangle\langle0\rvert_A\otimes I+\lvert1\rangle\langle1\rvert_A\otimes U$, and
   - $A_1=X_A\otimes I$, with measurement circuit $U_1=H_A$;
   - $A_2=cU(X_A\otimes I)cU^\dagger=\lvert1\rangle\langle0\rvert\otimes U+\lvert0\rangle\langle1\rvert\otimes U^\dagger$, with circuit $U_2=cU\cdot H_A$.

   Then $\lbrace A_1,A_2\rbrace=I_A\otimes(U+U^\dagger)$ and $U+U^\dagger=\begin{pmatrix}0&I-V^\dagger\\I-V&0\end{pmatrix}$. So $A_1,A_2$ anticommute $\iff V=I\iff p=0$.
3. *Padding to $k$ settings.* Adjoin a register $E$ carrying $k-1$ mutually anticommuting Hermitian unitary Pauli strings $\gamma_1,\dots,\gamma_{k-1}$ (Jordan–Wigner, $\lceil(k-1)/2\rceil$ qubits; each diagonalised by a Clifford circuit $C_i$). Set $A'_1=A_1\otimes\gamma_1$, $A'_2=A_2\otimes\gamma_1$, and $A'_j=I\otimes\gamma_{j-1}$ for $j\ge3$. All are traceless Hermitian unitaries; $\lbrace A'_1,A'_2\rbrace=\lbrace A_1,A_2\rbrace\otimes I$; every other pair anticommutes identically. The measurement circuit for $A\otimes\gamma$ is $(U\otimes C_i)$ followed by a CNOT writing the parity onto the outcome qubit.

By Lemma A0 the tuple is SPEC-UM ⟺ NORM-UM ⟺ $p=0$. ∎

*Machine checks.* A C++ simulation of the anticommutation gadget gave zero defect at $V=I$ and nonzero defect at $V=-I$, at a near-identity $V$ and at three Haar-random $V$; it also reproduced identity (1) of result #7 (moment excess $=2\,\mathbb E\,\mathrm{Tr}D^2$) to $10^{-14}$ in 6 cases. A second simulation of the full identity gadget $V=A_0BA_0B$ on $m=3$ (+2) qubits gave $\lVert V-I\rVert_F^2=5\times10^{-29}$ at $p=0$, $8.0$ at $p=1$ (so the $\lvert+\rangle$-AND step is needed), $7.38$ for a Haar-random $C$, and $1.6\times10^{-5}$ at $p=10^{-6}$ (about $16p$). So the gadget detects exactly $p=0$.

**Consequences under the hypotheses.**
- Under (L) or (Pr): SPEC-UM $\in\mathsf P\iff\mathsf{C_=P}=\mathsf P\iff\mathsf{PP}=\mathsf P$. (⇐ is trivial. ⇒: $\mathsf{C_=P}=\mathsf P$ gives $\mathsf{NQP}=\mathsf{coC_=P}=\mathsf P\supseteq\mathsf{NP}$, and $\mathsf{PP}\subseteq\mathsf{NP}^{\mathsf{PP}}=\mathsf{NP}^{\mathsf{C_=P}}$ (Torán, cited from memory, not re-checked) $=\mathsf{NP}=\mathsf P$.) SOUND.
- Relativised: Fortnow–Rogers give an oracle with $\mathsf P=\mathsf{BQP}$ and an infinite polynomial hierarchy, hence $\mathsf P\neq\mathsf{PP}$ (cited from memory, not re-checked). The reduction relativises, so relative to that oracle SPEC-UM $\notin\mathsf P$. **So (L) does not make exact unbiasedness certification classical.**

### 1.4 Theorem A2 (normalised regime)

**Statement.** APPROX-UM is DQC1-complete at $n=2$ (any $k$) and in DQC1 for fixed $k$ and any $n$; hence in PromiseP under (Pr). SOUND at $n=2$; GAP for general $n$ (the expansion is not written out).

*Membership, $n=2$.* $\Delta=\sum_{i<j}\frac1d\lVert\lbrace A_i,A_j\rbrace\rVert_F^2$ and $\frac1d\mathrm{Tr}(\lbrace A,B\rbrace^2)=2+2\,\mathrm{Re}\,\mathrm{Tr}(ABAB)/d$. $ABAB$ with $A=UZ_{\mathrm{out}}U^\dagger$ is a unitary with a circuit; its normalised trace is estimated to $\pm1/\mathrm{poly}$ with one clean qubit (controlled-$Z$ only, since $UU^\dagger$ pairs need no control). Summing $\binom k2$ estimates gives $\Delta\pm1/\mathrm{poly}$.

*General $n$, fixed $k$.* $\mathrm{Tr}(D_J^2)$ expands into $k$-dependently many normalised traces of products of projectors. Writing $P=(I-R)/2$ with $R=I-2P$ a reflection gives normalised traces of unitaries with bounded total coefficient weight; sampling $\sigma$ and the term gives an unbiased bounded estimator. GAP: the coefficient bookkeeping is not written.

*Hardness.* In the gadget of §1.3, $\Delta=\frac1d\lVert I_A\otimes(U+U^\dagger)\rVert_F^2=2(1-\tau)$ with $\tau=\mathrm{Re}\,\mathrm{Tr}\,V/2^m$. Additive $1/\mathrm{poly}$ estimation of $\tau$ for a circuit $V$ is DQC1-complete (Knill–Laflamme; Shepherd; cited from memory, not re-checked), and thresholds can be moved by direct sums with $\pm I$. Here $V$ is an arbitrary circuit, not the gadget $A_0BA_0B$, so step 1 is skipped. ∎

Under (Pr): $\mathsf{PromiseDQC1}\subseteq\mathsf{PromiseBQP}=\mathsf{PromiseP}$, so a deterministic polynomial-time algorithm estimates $\Delta$ to $1/\mathrm{poly}$ from the circuit descriptions. Under (L) alone this holds only per generator family that obeys the gap on all inputs (as in [Network.md](../HypotheticalPBQPCrossovers/Network.md) §3).

*Where result #7 enters.* When all identities of order $<m$ hold exactly, identity (1) of result #7 says that the measured moment excess equals $m$ times the order-$m$ normalised defect. So the DQC1 procedure can estimate only the averaged moments $\mathbb E\,\mathrm{Tr}S^{2m}/d$, without knowing which cycles to form, and result #7 converts the result into the defect. **OPEN:** without exact lower orders a robust version of (1) would be needed. The error terms vanish on the lower-identity variety, but no norm bound on them is proved.

### 1.5 Theorem A3 (operator-norm gap regime)

**Statement.** GAPNORM-UM$_\varepsilon$ is coQMA-complete at $k=2$, $n=2$; that is, certifying non-unbiasedness is QMA-complete. SOUND, modulo the exact thresholds of the cited QMA-complete problem.

*Membership (any $k$, $n$).* NO side: a witness $(\sigma,\psi)$ with $\langle\psi\vert S_\sigma\vert\psi\rangle\ge\lambda+2\varepsilon$. Measuring $P_{\sigma(j)\mid j}$ for uniformly random $j$ estimates $\langle\psi\vert S_\sigma\vert\psi\rangle/k$ without bias. This puts the complement in QMA; YES instances have every $\langle\psi\vert S_\sigma\vert\psi\rangle\le\lambda+\varepsilon$.

*Hardness.* Gadget with arbitrary $V$: $(A_1+sA_2)^2=2I+s\,I\otimes(U+U^\dagger)$, and $U+U^\dagger$ has eigenvalues $\pm$ the singular values of $I-V$. So $\max_s\lVert S_s\rVert=1+\frac12\sqrt{2+\lVert I-V\rVert_{\mathrm{op}}}$ (and $\lambda_{2,2}=1+1/\sqrt2$ at $V=I$). Deciding $\lVert I-V\rVert_{\mathrm{op}}\le\delta$ versus $\ge\beta$ is the non-identity check problem (Janzing–Wocjan–Beth, QMA-complete, cited from memory, not re-checked). Their version is "up to a global phase", which is removed by $V\mapsto V\otimes\bar V$: this is close to $I$ iff $V$ is close to a phase. ∎

(Pr) does not collapse QMA, so the operator-norm certificate stays QMA-hard under P = BQP.

### 1.6 The precision ladder

| Version | Class | Under (Pr) | Under (L) |
| --- | --- | --- | --- |
| normalised defect $\Delta$ ($1/\mathrm{poly}$ gap) | DQC1-complete | PromiseP | P per gap-respecting generator |
| operator-norm gap $\varepsilon$ | (co)QMA-complete | unchanged | unchanged |
| exact SPEC / NORM | $\mathsf{C_=P}$-complete | P iff P = PP | P iff P = PP; fails relative to an oracle |

Role of result #7: SPEC is a characteristic-polynomial condition and would sit in PSPACE a priori; result #7 lowers it to finitely many GapP equalities. Role of result #16: at $k=4$ the exact norm threshold $\lambda_{4,n}$ is the *minimum possible* value of $\max_\sigma\lVert S_\sigma\rVert$, and equality is rigid, so a universally quantified norm bound becomes $\mathsf{C_=P}$ instead of exact-precision QMA. A3 shows that this rigidity is lost as soon as $\varepsilon>0$ is allowed.

### 1.7 Gap list for Theorem A

1. Results #7 (spectral ⇒ algebraic) and #16 (rigidity at $k=4$) are written, partly Lean-checked results; A1 inherits their status.
2. $\mathsf{C_=P}$-completeness of ZERO-ACC for $H$/Toffoli circuits, Torán's $\mathsf{NP}^{\mathsf{PP}}=\mathsf{NP}^{\mathsf{C_=P}}$, Knill–Laflamme/Shepherd DQC1-completeness, and Janzing–Wocjan–Beth: cited from memory, not re-checked.
3. **OPEN:** NORM-UM hardness for each fixed $n>2$ (rather than over all $n$). Tensoring with a fixed $k$-UM does not preserve the cycle constants $(s-1)!/n^{s-1}$.
4. **GAP:** A2 membership for general $n$; the coefficient bookkeeping is unwritten (routine).

## 2. Theorem B: LU-equivalence across access models

**Definitions.** For pure $\psi,\varphi$ on the same local spaces, $F_{LU}(\psi,\varphi)=\max\lvert\langle\varphi\vert(U_1\otimes\dots\otimes U_l)\vert\psi\rangle\rvert^2$ over local unitaries. CIRC-LU$_{\alpha,\beta}$: given circuits preparing $\psi,\varphi$ from $\lvert0\dots0\rangle$, with the qubits partitioned among parties, decide YES if $F_{LU}\ge\alpha$ and NO if $F_{LU}\le\beta$.

### 2.1 Lemma B0 (bipartite formula; known, von Neumann trace inequality)

For bipartite pure states, $F_{LU}(\psi,\varphi)=A(\lambda^\downarrow(\rho_A^\psi),\lambda^\downarrow(\rho_A^\varphi))^2$, with $A(a,b)=\sum_i\sqrt{a_ib_i}$ and both spectra sorted and zero-padded. Equivalently $\max_UF(U\rho U^\dagger,\sigma)=A(\lambda^\downarrow\rho,\lambda^\downarrow\sigma)^2$.

### 2.2 Lemma B1 (splitting kills sorted affinity after tensor powers; SOUND)

For any probability vector $p$ on $D$ atoms, $t\ge1$ and $0<\delta<1/4$,
$$A\big(p^{\otimes t},(p\otimes u_2)^{\otimes t}\big)\le2^{-t(1/2-2\delta)}+2\sqrt{V/(\delta^2t)},\qquad V=\mathrm{Var}_p(\log_21/p)\le(\log_2D+3)^2.$$

*Proof.* Let $a=p^{\otimes t}$ and $b=p^{\otimes t}\otimes u_{2^t}$. Sorted affinity is the maximum over bijections $\pi$ of $\sum\sqrt{a_ib_{\pi i}}$ (rearrangement). With $H$ the entropy, let $T_a=\lbrace\lvert\log(1/a_x)-tH\rvert\le\delta t\rbrace$ and $T_b=T_a\times[2^t]$ (the $b$-atoms have log-mass shifted by $t$). Chebyshev gives $a(T_a^c),\,b(T_b^c)\le V/(\delta^2t)$. Pairs with $i\notin T_a$ contribute at most $\sqrt{a(T_a^c)}$ by Cauchy–Schwarz, and pairs with $\pi i\notin T_b$ contribute at most $\sqrt{b(T_b^c)}$. For the remaining pairs, $a_i\le2^{-t(H-\delta)}$ and $b\le2^{-t(H+1-\delta)}$, and their number is at most $\lvert T_a\rvert\le2^{t(H+\delta)}$. Their total is at most $2^{t(H+\delta)}2^{-t(2H+1-2\delta)/2}=2^{-t/2+2t\delta}$.

Variance bound: $f(u)=u\ln^2(1/u)$ is concave on $(0,1/e]$. At most two atoms exceed $1/e$, each with $f\le1/e$. Jensen on the rest gives at most $s\ln^2(m/s)\le(\ln D+2/e)^2$, so $\mathbb E\ln^2(1/p)\le(\ln D+2)^2$. ∎

*Numerics.* A C++ computation shows that one copy is not enough: for the Zipf law on $2^{20}$ atoms the $t=1$ value is $A^2=0.946$. Tensor powers do decay, consistent with the lemma.

### 2.3 Theorem B(ii): both parties large is QSZK-hard (SOUND)

**Statement.** CIRC-LU$_{1-2^{-q},\eta}$ for bipartite states with both parties of $\mathrm{poly}(n)$ qubits is QSZK-hard, for any $\eta\ge1/\mathrm{poly}$.

*Reduction from quantum state distinguishability* (Watrous, [arXiv:quant-ph/0202111](https://arxiv.org/abs/quant-ph/0202111), Theorems 1 and 6: $(\alpha,\beta)$-QSD is QSZK-complete for $\beta<\alpha^2$, and polarisation gives $(1-2^{-p},2^{-p})$). QSZK is closed under complement (Corollary 8 there), so the direction of the reduction is immaterial. Input: circuits $Q_0,Q_1$ purifying $n$-qubit $\rho_0,\rho_1$ with $\lVert\rho_0-\rho_1\rVert_{\mathrm{tr}}\ge1-2^{-p}$ (far) or $\le2^{-p}$ (close).

Put $\omega=(\rho_0+\rho_1)/2$ and $\omega'=\frac12(\rho_0\otimes\lvert0\rangle\langle0\rvert+\rho_1\otimes\lvert1\rangle\langle1\rvert)$. Both are $A$-marginals of polynomial-size pure states: prepare a $\lvert+\rangle$ coin, controlled on it prepare the purification of $\rho_{\mathrm{coin}}$, give the system to $A$ and the coin and purifier to $B$. For $\omega'$, additionally CNOT the coin into an $A$-flag qubit; for $\omega$ the $A$-flag stays $\lvert0\rangle$. Take $t$ copies: $\Psi,\Phi$ have $A$-marginals $(\omega\otimes\lvert0\rangle\langle0\rvert)^{\otimes t}$ and $\omega'^{\otimes t}$. Pad $B$ to equal size.
- *Far ⇒ LU-YES.* Helstrom gives $\Pi$ with $\mathrm{Tr}\,\Pi\rho_0,\ \mathrm{Tr}(I-\Pi)\rho_1\ge1-2^{-p}$. For $V=\Pi\otimes I+(I-\Pi)\otimes X$ on system $\otimes$ flag, gentle measurement gives $\lVert V(\omega\otimes\lvert0\rangle\langle0\rvert)V^\dagger-\omega'\rVert_1\le5\cdot2^{-p/2}$, hence at most $5t\,2^{-p/2}$ on $t$ copies. Lemma B0 with $U_A=V^{\otimes t}$ and Fuchs–van de Graaf give $F_{LU}\ge1-5t2^{-p/2}$.
- *Close ⇒ LU-NO.* $\lVert\omega-\rho_0\rVert_1\le2^{-p}$ and $\lVert\omega'-\rho_0\otimes I/2\rVert_1\le2^{-p}$. Mirsky/Lidskii ($\lVert\lambda^\downarrow X-\lambda^\downarrow Y\rVert_1\le\lVert X-Y\rVert_1$) and $\lvert A(a,b)-A(a',b)\rvert\le\sqrt{\lVert a-a'\rVert_1}$ reduce this to Lemma B1 with $p=\mathrm{spec}\,\rho_0$ and $D=2^n$: $\sqrt{F_{LU}}\le\eta'+2^{-t/4}+2\sqrt{t2^{-p}}$. Choose $t=\lceil256(n+3)^2/\eta'^2\rceil$ and $p=\mathrm{poly}$ with $t2^{-p/2}$ negligible. ∎

*Upper bound:* PSPACE (exact spectra of $2^{O(n)}$-dimensional reduced states in polynomial space); SOUND. **OPEN:** membership in QSZK. Copy-based twirling fails, since high-entropy spectra (uniform on $2^n$ versus $2^{n-1}$ atoms) are indistinguishable from polynomially many copies; the circuit itself has to be used.

*Novelty check.* Gharibian–Huang–Landau–Shin ([arXiv:1308.5788](https://arxiv.org/abs/1308.5788), product-state problems), Bostanci–Metger–Yuen ([arXiv:2509.05257](https://arxiv.org/abs/2509.05257)) and Bostanci et al. ([arXiv:2306.13073](https://arxiv.org/abs/2306.13073), one-sided Uhlmann, which is fidelity, i.e. QSD) do not contain the two-sided LU problem. One further arXiv search found nothing more. Risk: moderate.

### 2.4 Theorem B(i): one small party is PromiseBQP-complete (SOUND)

**Statement.** CIRC-LU with one party of $O(\log n)$ qubits is PromiseBQP-complete, hence in PromiseP under (Pr).

*Membership.* Tomography of the small marginal $\rho_B$ (dimension $K=\mathrm{poly}$) from $\mathrm{poly}(K/\varepsilon)$ copies, then classical computation of $A(\lambda^\downarrow,\lambda^\downarrow)^2$ (Lemma B0).

*Hardness.* Run the amplified BQP circuit, apply a controlled-$H$ from the output qubit to a fresh qubit $a$, and CNOT $a\to b$. Give $b$ alone to party $B$ and everything else to $A$. Then $\rho_b=(p/2)I+(1-p)\lvert0\rangle\langle0\rvert$, with spectrum $(1-p/2,p/2)$. Compare with $\varphi=\lvert0\dots0\rangle_A\otimes\text{Bell}$, whose $\rho_b=I/2$. Then $F_{LU}=\big(\sqrt{(1-p/2)/2}+\sqrt{p/4}\big)^2$, which is close to 1 for $p\approx1$ and close to $1/2$ for $p\approx0$. ∎

**Dichotomy:** (Pr) collapses circuit LU exactly when one party is small; with two large parties the problem stays QSZK-hard.

### 2.5 Theorem B(iii): tripartite with two small parties (SOUND, modulo a cited NP-hardness)

**Statement.** For tripartite states with two parties of $O(\log n)$ qubits, CIRC-LU is in PromiseQCMA, NP-hard and PromiseBQP-hard; under (Pr) it is PromiseNP-complete.

For $\psi_{ABC}$ with $B,C$ small, the $A$-support has dimension at most $\dim(BC)=K^2$ (polynomial). Uhlmann gives $F_{LU}(\psi,\varphi)=\max_{U_B,U_C}F\big((U_B\otimes U_C)\rho_{BC}(U_B\otimes U_C)^\dagger,\rho'_{BC}\big)$.

*Membership in QCMA.* The witness is an $\varepsilon$-net description of $(U_B,U_C)$ ($\mathrm{poly}(K)$ bits). The verifier tomographs $\rho_{BC}$ and $\rho'_{BC}$ ($K^2$ dimensions) and computes the fidelity. The objective is Lipschitz in $(U_B,U_C)$, so a $1/\mathrm{poly}$ gap survives the net. Under (Pr), $\mathsf{PromiseQCMA}=\mathsf{PromiseNP}$: the verifier's acceptance probability on $(x,w)$ is a PromiseBQP estimation problem, which (Pr) replaces by a deterministic polynomial-time test with the same promise gap.

*NP-hardness.* Already for explicit states (prepared by $\mathrm{poly}(K)$-size circuits) with $\varphi=\lvert000\rangle$: $F_{LU}=\max_{a,b,c}\lvert\langle abc\vert\psi\rangle\rvert^2$, the squared injective norm. Deciding it to $1/\mathrm{poly}$ additive accuracy at thresholds bounded away from 1 is NP-hard (Gharibian 2010, strong NP-hardness of the best separable state, via $\rho_{AB}=\mathrm{Tr}_C\psi$; cited from memory, not re-checked).

*BQP-hardness.* Theorem B(i) with a dummy third party.

So under (Pr) this circuit problem is exactly PromiseNP-complete: P = BQP turns a QCMA problem into an NP-complete one, but no further.

### 2.6 The access-model table

Exact LU-equivalence of explicit tripartite states is TOCI-complete (tensor orbit closure intersection), by an earlier written result of this project that is not re-proved here.

| Model | Complexity | Effect of (L)/(Pr) |
| --- | --- | --- |
| explicit tripartite, exact | TOCI-complete; in AM ∩ coAM assuming GRH | none (no quantum algorithm for TOCI is known) |
| explicit tripartite, $1/\mathrm{poly}$-approximate (thresholds below 1) | NP-complete | none |
| circuit, one small party | PromiseBQP-complete | PromiseP |
| circuit, tripartite, two small parties | in QCMA; NP-hard; BQP-hard | PromiseNP-complete |
| circuit, bipartite, both large | QSZK-hard, in PSPACE | none unless QSZK ⊆ BQP |
| copies only | information-theoretic sample bounds; computationally, pseudoentanglement and pseudorandom states | none (see §4) |

The inversion in the first two rows (approximate harder than exact) holds because exact LU is orbit *equality*, while the approximate version contains the injective norm. The reductions between LU and SLOCC equivalence are unaffected by (L)/(Pr).

**Exact circuit LU (bipartite).** "Schmidt spectra exactly equal" is $\mathsf{C_=P}$-hard (the B(i) construction gives spectrum $(1-p/2,p/2)$ against $(1,0)$, equal iff $p=0$) and lies in PSPACE. **OPEN:** membership in $\mathsf{C_=P}$. Exact spectral equality a priori needs exponentially many power sums. This is the LU analogue of the SPEC-UM question that result #7 resolves for unbiased tuples.

## 3. Corollary A4 (result #25): exact Bell-table certification (GAP)

For a circuit-described strategy (a state-preparation circuit plus measurement circuits), "the correlation equals the ideal table of result #25 exactly" is a conjunction of GapP equalities, hence in $\mathsf{C_=P}$. Result #25 turns an exact table into the exact anchored $k$-UM identities on the reduced-state support. So "the circuit's measurements obey the $k$-UM relations on the support of its state" has a $\mathsf{C_=P}$ certificate. With a $1/\mathrm{poly}$-approximate table, (Pr) estimates every entry deterministically, and the $\varepsilon^{1/4}$ bound of result #25 turns that into a deterministic state-norm certificate of approximate relations.

**GAP:** $\mathsf{C_=P}$-hardness of the support version. The §1.3 gadget runs on the maximally mixed state; it would need the maximally entangled honest state with the second party's transposed circuit, which looks routine but is unwritten. The approximate part is near-trivial, since the residuals $\lVert R\psi\rVert$ are directly BQP-estimable.

## 4. Pseudorandomness, randomness and self-testing (logged, not claimed)

- Kretschmer ([arXiv:2103.09320](https://arxiv.org/abs/2103.09320)) gives a quantum oracle with $\mathsf{PromiseBQP}=\mathsf{PromiseQMA}$ and pseudorandom states and unitaries; pseudorandom states imply $\mathsf{BQP}\neq\mathsf{PP}$. The mechanism is the distinction between classical and quantum inputs, which applies verbatim to (L)/(Pr): P = BQP constrains classical-input problems only. Kretschmer–Qian–Sinha–Tal ([arXiv:2212.00879](https://arxiv.org/abs/2212.00879)) give a classical oracle with $\mathsf P=\mathsf{NP}$ and single-copy pseudorandom states. Neither gives P = BQP.
- **Observation (GAP: needs the Aaronson–Ambainis conjecture; likely folklore).** Relative to $O=R\oplus\mathsf{PSPACE}$ with $R$ random, the Aaronson–Ambainis conjecture implies $\mathsf{BQP}^O=\mathsf P^O$. Binary-phase states keyed by $R$ are multi-copy pseudorandom against polynomial-query adversaries regardless of the PSPACE part. So (L) together with pseudorandom states is consistent relative to an oracle, conditionally on that conjecture. There is no contradiction with Kretschmer: $\mathsf{PP}^O\neq\mathsf{BQP}^O$. The promise version is unchecked.
- (Pr) replaces every quantum distinguisher with classical inputs (LWE decision, PRF games) by a classical one, up to $1/\mathrm{poly}$ advantage (estimate the acceptance probability by (Pr) at a random threshold). So post-quantum hardness of LWE becomes classical hardness of LWE. Computational self-tests (Metger–Vidick, [arXiv:2001.09161](https://arxiv.org/abs/2001.09161)) and the certified randomness of Brakerski–Christiano–Mahadev–Vazirani–Vidick ([arXiv:1804.00640](https://arxiv.org/abs/1804.00640)) therefore survive under the classical LWE assumption (folklore). Factoring-based trapdoor claw-free functions (Rabin-based proofs of quantumness) are spoofed under (L): the classical prover factors $N$ and then knows both preimages (folklore).
- Aaronson–Hung certified randomness ([arXiv:2303.01625](https://arxiv.org/abs/2303.01625), §1): soundness assumes a long-list quantum supremacy verification problem lies outside $\mathsf{QCAMTIME}(2^B)/q(2^Bn^{O(1)})$. Under (Pr), $\mathsf{QCAM}=\mathsf{AM}$ (SOUND: estimate each verifier acceptance probability to $1/\mathrm{poly}$ deterministically by binary search over promise thresholds, then accept iff the estimate is $\ge1/2$). But quantum advice is not a classical input, so (Pr) does not touch the quantum-advice assumption, and the honest server's sampling needs (S). The protocol is not refuted by (L)/(Pr).
- Device-independent randomness from Bell tests (including any test in the style of result #25) is information-theoretic, and untouched.

## 5. Items the hypothesis does not move

- **Result #27** (bipartite equiangular tight-frame states at every marginal purity): a finite-dimensional existence theorem with no natural succinct version. Purity is a degree-2 LU invariant, BQP-estimable, so under (Pr) it is trivially classical.
- **The Schmidt-rank-8 dimension witness of result #25:** finite, no complexity content.
- **Result #16 alone under (Pr):** its approximate content is either DQC1 (A2) or QMA (A3); only the exact rigidity (A1) is a real crossover. Merged into Theorem A.
- **Explicit TOCI or LU:** no quantum algorithm for TOCI or tensor isomorphism is known, so (L) does not make them easier.
- **Descriptions versus copies for unbiasedness:** A2 is classical from descriptions under (Pr), and testing $\Delta$ needs the circuits rather than copies, so there is no exponential gap of the kind studied in [Network.md](../HypotheticalPBQPCrossovers/Network.md).

**Consistency.** Theorem A1's "P iff P = PP" says nothing about, and is consistent with, assumptions such as ETH being false or GRH. Theorem B(ii) uses only QSZK.
