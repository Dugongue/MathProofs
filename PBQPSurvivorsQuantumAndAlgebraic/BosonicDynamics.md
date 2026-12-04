# Quadratic bosonic dynamics: transient growth, not spectral stability

The complexity of quadratic bosonic dynamics (Zschetzsche–Mansuroglu–Schuch, arXiv:2603.26561, Problem 1) is governed by transient growth $G$, not spectral stability. This manuscript proves a two-sided bound in $G$ (Theorem I′), characterises bounded growth algebraically (Theorem K), shows that spectrally stable chains sitting at Krein collisions already reach PP, records a no-go for positivity cones (Theorem N), and corrects a remark on the precision convention (Theorem P). One earlier claim, a "sign trichotomy" (Theorem S), is withdrawn in §8.

**What is known.** The algorithmic half of Theorem I′ is Krovi's technique (arXiv:2202.01054, arXiv:2404.07303). The lower half, "unnormalised amplification by $g$ gives postselection at probability $g^{-2}$", is standard linear-ODE folklore and is stated for non-unitary gates by Barch–Lidar (arXiv:2506.03435). The amplifying witness of §3 is the bosonic Kitaev chain of McDonald–Pereg-Barnea–Clerk (arXiv:1805.12557). Theorem K is Sz.-Nagy's similarity theorem and a standard Lyapunov renorming, refined to the symplectic setting. What is new is the statement for ZMS Problem 1: matching upper and lower bounds in the invariant $G$, with legal Hamiltonian witnesses at every growth level.

## Hypotheses and conventions

- **(L)**: $\mathsf P=\mathsf{BQP}$ for languages.
- **(Pr)**: $\mathsf{PromiseP}=\mathsf{PromiseBQP}$.
- **(S)**: every quantum polynomial-time sampler can be classically sampled.
- **none**: unconditional.

Problem 1 is a promise problem with an estimation flavour, so the only hypothesis that moves it is (Pr). Every hardness result below is unconditional and therefore survives (L), (Pr) and (S) unless the named collapse ($\mathsf P=\mathsf{PP}$, $\mathsf{NP}\subseteq\mathsf P$, and so on) also happens.

Status tags: **sound** (proof complete and checked), **gap** (a missing step, named), **known** (with a citation), **open**.

## 0. Results

| # | Result | Hypothesis | Status |
| --- | --- | --- | --- |
| I′ | Problem 1 restricted to growth $G\le g$ is in $\mathsf{BQTIME}(\mathrm{poly}\cdot g^{O(1)})$ and is $\mathsf{PostBQP}_{g^{-\Theta(1)}}$-hard; witnesses: a Hatano–Nelson shear clock and a band-touching clock | none; PromiseP at $g=\mathrm{poly}$ under (Pr) | Independently audited once. Its upper-bound technique and the band-touching clock were also checked in a separate audit of an earlier formulation |
| Chain | Type-I metastable amplifying chains at Krein collisions (diagonalisable, purely imaginary spectrum, bounded for all times) already make Problem 1 PP-complete under Turing reductions | none | Independently audited once |
| Bloch | Translation-invariant families with a positive Krein gap on the Brillouin zone have $G=O(1)$, hence lie in BQP | none | Written proof (sketch), not independently audited; Krein collisions on the zone are a gap |
| K | Bounded growth $\Leftrightarrow$ Bogoliubov-diagonalisable with a polynomially conditioned symplectic transformation; finite-horizon Lyapunov characterisation | none | Independently audited once; core known (Sz.-Nagy; Lyapunov renorming) |
| N | Orthant-preserving symplectic flows: exact characterisation; with $A\ne0$ never positive semidefinite; with free inputs coC=P-hard | none | Independently audited once, with two caveats (§6) |
| P | In the literal absolute-threshold convention, one Karp query from MAJ-SAT to sign-free shear dynamics; the convention is degenerate | none | Independently audited once, with a threshold correction and one consequence withdrawn |
| S | Sign trichotomy | — | **Withdrawn** (§8) |

## 1. The problem

ZMS Problem 1 (arXiv:2603.26561), as transcribed and checked against the source:

- $M=2^m$ modes. $H=\tfrac12 z^{\mathsf T}\mathcal H z$ with $z=(q,p)$ and $\mathcal H=\begin{pmatrix}A&E^{\mathsf T}\\E&C\end{pmatrix}$ real symmetric, $d$-sparse, with entries bounded by $\mathrm{polylog}(M)$ and given by an oracle.
- Heisenberg dynamics: $\dot z=Xz$ with $X=J\mathcal H$ and $J=\begin{pmatrix}0&I\\-I&0\end{pmatrix}$. Write $S(t)=e^{tX}$.
- Inputs: $O(\mathrm{polylog}\,M)$ nonzero initial moments of order at most $R=O(1)$, with free signs, and $N^2=\sum|Z|^2=\mathrm{polylog}(M)$. The moments need not come from a physical state.
- Readout: $\Gamma(I_0;t)=\sum_{\alpha\in I_0}\bigl|\langle\prod z_\alpha(t)\rangle\bigr|^2$ over an efficiently characterisable set $I_0$ of position and momentum monomials.
- $t_f=O(\mathrm{polylog}\,M)=\mathrm{poly}(m)$; thresholds $a>b$ with $a-b=\Omega(1/\mathrm{polylog}\,M)$ and **no upper bound on $a$**. Decide $\Gamma>a$ versus $\Gamma<b$.
- A **family** restricts $\mathcal H$ only. Inputs and $I_0$ stay free. This is how ZMS state their three theorems.

Since $z(t)=S(t)z(0)$ is an operator identity, order-$r$ moments evolve exactly by $S(t)^{\otimes r}$, with operator ordering preserved.

ZMS prove: $A,C\succeq0$, $E=0$ is BQP-complete (Thm 1); $A=C$, $E^{+}=0$ is BQP-complete (Thm 2); allowing squeezing gives PostBQP-hardness (Thm 3); and Problem 1 is in PostBQP $=$ PP (App. D). They leave open whether every extension beyond the BQP-complete subclasses already jumps to PostBQP, or whether families of intermediate complexity exist.

**The invariant.** For a fixed polynomial time ceiling $T=T(m)$,
$$G_T(\mathcal H)=\sup_{0\le s\le T}\|e^{sJ\mathcal H}\|,\qquad \mathcal F_g=\{\mathcal H:\ G_{T(m)}(\mathcal H)\le g(m)\}.$$
$\mathcal F_g$ is defined through $\mathcal H$ alone. Because $S$ is symplectic, $S^{-1}=-JS^{\mathsf T}J$, so $\|S(-s)\|=\|S(s)\|$.

## 2. The growth sandwich

**Theorem I′.** For every $g(m)$,
$$\mathsf{PostBQP}_{\mathrm{poly}\cdot g^{-2}}\ \le_T\ \text{Problem 1}|_{\mathcal F_g}\ \in\ \mathsf{BQTIME}\bigl(\mathrm{poly}(m)\cdot g^{3R}\bigr).$$
Here $\mathsf{PostBQP}_{\eta}$ is PostBQP restricted to postselection probability at least $\eta$. The hardness instances have $G=g\cdot\mathrm{poly}^{\pm1}$: growth matches budget.

### 2.1 Upper bound (sound; technique known: Krovi)

1. The order-$r$ moment tensor obeys $\dot Z_r=A_rZ_r$ with $A_r=\sum_i 1\otimes\cdots\otimes X\otimes\cdots\otimes1$. $A_r$ is $(r\cdot d)$-sparse, $\|A_r\|\le r\|X\|$, and $C(A_r):=\sup_s\|e^{sA_r}\|=\sup_s\|S(s)^{\otimes r}\|\le G^r$.
2. Krovi's history-state linear system (arXiv:2202.01054) has condition number $\kappa_L=O(T\|A_R\|\cdot C(A_R))$ up to constants; its cost is polynomial in $C(A_R)$, $T\|A_R\|$, sparsity and $\log$ of the dimension. The dimension is $(2M)^R$, so $\log$ of it is $\mathrm{poly}(m)$.
3. Normalisation is not needed. QSVT gives a block-encoding of $L^{-1}/\alpha$ with a known $\alpha=O(\kappa_L)$. The probability that the time register lies in the final block and the index lies in $I_0$ is $p\,\Gamma/(\alpha^2N^2)\pm2^{-\mathrm{poly}}$ with a known prefactor.
4. $\Gamma\le\|S^{\otimes R}\|^2N^2\le G^{2R}N^2$. If $a>G^{2R}N^2$, answer NO. Otherwise amplitude estimation separates $a$ from $b$ at cost $O\bigl(\alpha N\sqrt a/(\sqrt p\,(a-b))\bigr)\le\mathrm{poly}\cdot G^{2R}$ calls, each of cost $\mathrm{poly}\cdot G^{R}$.
5. Total $\mathrm{poly}(m)\cdot G^{3R}$ (crude, not optimised).

*Gap (minor).* The discretisation error must be below $(a-b)/(\alpha^2N^2)$. In Krovi's scheme this costs only polylogarithmic factors, but it is not written out here. Krovi's theorem numbering was not re-read by the audit; the cost structure ($\propto C(A)\cdot T\|A\|$) matches the published abstract.

### 2.2 Lower bound: the Hatano–Nelson shear clock (sound)

Let $U=U_{L_c}\cdots U_1$ be a PostBQP circuit on $n$ qubits with real orthogonal gates, postselection qubit $P$, output qubit $Q$, and $\gamma^2=\Pr[P=1]\ge2^{-\mathrm{poly}}$. Pad with identities to $N\ge L_c$ steps, $N$ odd. Fix $r>1$.

*Construction.* Modes are $(l,x)$ with $l=0,\dots,N$. Put
$$Y=\sum_{l=0}^{N-1}\Bigl(r\,|l{+}1\rangle\langle l|\otimes U_{l+1}\;-\;r^{-1}\,|l\rangle\langle l{+}1|\otimes U_{l+1}^{\mathsf T}\Bigr),$$
and take the shear Hamiltonian $H=\sum_{j,k}W_{jk}(q_jp_k+p_kq_j)/2$ with $W=Y^{\mathsf T}$. Hamilton's equations give $\dot q=Yq$ and $\dot p=-Y^{\mathsf T}p$. This is ZMS Eq. (5) with $A=C=0$ and $E=W$; entries are at most $r$ times gate entries, and the sparsity is that of the gates. The instance is legal.

*Analysis.*
- Let $V_l=U_l\cdots U_1$ and $O=\sum_l|l\rangle\langle l|\otimes V_l$. Then $O^{\mathsf T}YO=Y_{\mathrm{ch}}\otimes1$ with $Y_{\mathrm{ch}}=r\,\mathsf S-r^{-1}\mathsf S^{\mathsf T}$, where $\mathsf S$ is the clock shift.
- With $D=\mathrm{diag}(r^l)$ we have $D\mathsf SD^{-1}=r\mathsf S$, so $Y_{\mathrm{ch}}=DKD^{-1}$ with $K=\mathsf S-\mathsf S^{\mathsf T}$ real antisymmetric.
- Hence, with input $q_{(0,0)}(0)=1$,
$$q_{(N,x)}(t)=c_N(t)\,(U\psi_0)_x,\qquad c_N(t)=r^N\,(e^{tK})_{N,0},$$
exactly.

*Readouts.* $I_0=\{(N,x):x_P=1\}$ gives $\Gamma_{\mathrm{den}}=c_N^2\gamma^2$. Adding $x_Q=1$ gives $\Gamma_{\mathrm{num}}$, and $\Gamma_{\mathrm{num}}/\Gamma_{\mathrm{den}}=\Pr[Q=1\mid P=1]$ **exactly**.

*Front.* $\max_{s\le N}|(e^{sK})_{N,0}|=\Theta(N^{-1/3})$, attained near $s\approx N/2$. This is the Bessel front $J_N(2s)$ of the infinite chain; on the finite chain it was checked numerically for $N$ up to 256 (values of $N^{1/3}\max$ between 2.0 and 2.6). Any bound $|c_N|\ge r^NN^{-O(1)}$ at a polynomial time suffices.

*Thresholds.* Choose $N$ with $r^{2N}N^{-2/3}\gamma^2\ge1$. Use $a_j=1.01^{j+1}$, $b_j=1.01^{j}$, so $a_j-b_j\ge0.0099$ (legal; unbounded $a$ is allowed). A linear scan over $j$, with polynomially many steps, locates each readout within a factor $1.01^2$, so the ratio is known within $1.041$, which separates $2/3$ from $1/3$. This also avoids the factor-4 ratio error of a factor-2 doubling search, without amplifying the PostBQP gap.

*Time.* $t\approx N/2\le T(m)$ after padding with dummy qubits so that $m^{c_0}\ge N$.

*Growth equals budget.* Both the $q$- and the $p$-blocks are $D^{\pm1}$-conjugates of orthogonal flows, so $\|S(s)\|\le\kappa(D)=r^N$ for **all** $s\in\mathbb R$. Also $\|S(N/2)\|\ge|c_N|=r^N\Theta(N^{-1/3})$. So $G=r^N\cdot N^{-\Theta(1)}$, and the reduction needs $\gamma^2\ge G^{-2}N^{2/3}$. For a target $g$, set $r=g^{1/N}$ (so $r\le2$ once $N\ge\log_2g$). The instances lie in $\mathcal F_g$, and **$\mathcal F_g$ is $\mathsf{PostBQP}_{\mathrm{poly}\cdot g^{-2}}$-hard under Turing reductions.** Since the bound holds for all $s$, the instances need no dependence on $T$.

### 2.3 Second witness: the band-touching clock (sound)

This repairs the budget of ZMS's own construction (App. B), which is correct but budget-inefficient.

- ZMS App. B: Feynman–Kitaev clock tensored with the circuit; $A=$ clock Jacobi matrix $\otimes$ gates, $C=1$, $E^{+}=-\lambda|L{+}2\rangle\langle L{+}2|\otimes|1_P\rangle\langle1_P|$. In the rotated basis the $q$-dynamics is $\cos(\sqrt X\,t)$ with $X=X_0\otimes|0_P\rangle\langle0_P|+X_1\otimes|1_P\rangle\langle1_P|$.
- ZMS take $X_0=\mathrm{tridiag}(-1,4,-1)$ (band $[2,6]$). The bound state then sits $\Theta(1)$ below the band and decays like $e^{-\kappa l}$ with $\cosh\kappa=2$, $\kappa\approx1.317$, so the overlap is $e^{-1.317L}$. ZMS compensate with $t_f=cL$; this is correct for PP-hardness but spends $\Theta(L)$ of growth.
- **Fix.** Take $X_0=\mathrm{tridiag}(-1,2,-1)$ (band $[0,4]$; still a legal positive semidefinite Laplacian clock) and tune $\lambda$ so that $\lambda_{\min}(X_1)=-1/L^2$. The bound state is $\varphi_l\propto\sinh(\kappa l)$ with $2-2\cosh\kappa=-1/L^2$, so $\kappa\approx1/L$ and $|\varphi(1)\varphi(L{+}1)|=\Theta(L^{-2})$ ($\varphi(1)\sim\kappa/\sqrt L$, $\varphi(L{+}1)\sim1/\sqrt L$; checked numerically up to $L=800$).
- **Exact factorisation.** The $\langle1_P|$ projection kills the $X_0$ branch exactly, so the readout at clock $L{+}1$ is $\gamma\,h(t)\,\psi_1$ with $h(t)=\langle L{+}1|\cos(\sqrt{X_1}\,t)|1\rangle$, a polynomial-size Jacobi quantity. (This is nearly explicit in ZMS (B19)–(B22).) Ratios of two readouts are exact postselected probabilities.
- At $t=\beta L$, by Cauchy–Schwarz on the oscillating modes, $|h(t)|\ge\cosh(\beta)\,\Theta(L^{-2})-1$.
- Growth: in the rotated basis the generator is sector-diagonal and, after the shear $p'=p+Eq$, decouples into oscillators. Modes with $\nu>0$ have norm at most $1+t+\sqrt\nu$; the mode $\nu=\mu<0$ has norm at most $(1+L)e^{t/L}$. Hence $\log G=t/L\pm O(\log m)$: growth again matches budget.
- Result: $\mathsf{PostBQP}_{e^{-\Theta(\beta)}}$-hardness at $\log G=\Theta(\beta)$, for every polynomial-size circuit (not only circuits of length $O(\beta)$). The requirement $\gamma^2L^{-4}e^{2c'\beta}\ge1/\mathrm{polylog}$ means the budget is really $\Theta(\beta+\log m)$, which is harmless.

### 2.4 Consequences

- **$g=\mathrm{poly}$: BQP-complete.** $\mathcal F_{\mathrm{poly}}$ contains the ZMS Thm 2 family ($G=1$) and every $\mathcal H\succeq0$ (Lemma 1(a) below: $G\le1+Th$). Under (Pr) it is in PromiseP.
- **$g=2^{\mathrm{poly}}$: PP-complete** under Turing reductions; membership is ZMS App. D (known).
- **$g=2^{\log^km}$, $k>1$.**
  - Hardness: $\mathsf{NP}[\log^km]\subseteq\mathsf{PostBQP}_{2^{-\log^km-2}}$ (guess the witness bits; postselect on "valid witness, or a dummy flag of weight $2^{-\log^km-2}$ that outputs NO"). So $\mathcal F_g$ is $\mathsf{NP}[\Theta(\log^km)]$-hard.
  - Upper bound: $\mathcal F_g\subseteq\mathsf{BQTIME}(2^{O(\log^km)})$.
  - (A1$_k$) If 3SAT $\notin\mathsf{BQTIME}(2^{O(v^{1/k})})$ then $\mathcal F_g\notin\mathsf{BQP}$, by padding.
  - (A2) If $\mathsf{PP}\not\subseteq\mathsf{BQTIME}(2^{\mathrm{polylog}})$ then $\mathcal F_g$ is not PP-hard under polynomial-time Turing reductions.
  - Hierarchy: $\mathcal F_{2^{\log^{k+1}}}\le_T\mathcal F_{2^{\log^k}}$ would put 3SAT in $\mathsf{BQTIME}(2^{O(v^{k/(k+1)})})$. Under (A1) the levels are pairwise inequivalent, giving infinitely many intermediate levels.
  - Under (Pr), read deterministic time for quantum time in (A1$_k$) and (A2); the padding argument is unchanged.
- **Naturality** is contestable. $\mathcal F_g$ is a promise on a physical invariant, not a Ladner padding, but it is a sliding scale rather than a structural class of terms. The Hatano–Nelson family $\{r=2^{\beta/N}\}$ is a syntactic sub-family with the same sandwich.

### 2.5 Corollaries: positive semidefinite and weakly unstable Hamiltonians (independently audited once)

Write $h=\|\mathcal H\|$ and $\delta=\max(0,-\lambda_{\min}(\mathcal H))$.

**Lemma 1.**
- (a) If $\mathcal H\succeq0$ then $\|z(t)-z(0)\|\le t\,h\,\|z(0)\|$. *Proof.* $\dot z=J\mathcal H^{1/2}(\mathcal H^{1/2}z)$ and $\|\mathcal H^{1/2}z(s)\|^2=z^{\mathsf T}\mathcal Hz$ is conserved and at most $h\|z_0\|^2$, so $\|\dot z\|\le h\|z_0\|$; integrate. No invertibility is needed.
- (b) If $\mathcal H\succeq-\delta$, put $K=\mathcal H+(\delta+\varepsilon)I\succeq\varepsilon I$ and $y=K^{1/2}z$. Then $\dot y=G_ay+G_by$ with $G_a=K^{1/2}JK^{1/2}$ antisymmetric and $G_b=-(\delta+\varepsilon)K^{1/2}JK^{-1/2}$, $\|G_b\|\le(\delta+\varepsilon)\sqrt{(h+\delta+\varepsilon)/\varepsilon}$. Hence $\|S(t)\|\le\sqrt{\kappa(K)}\,e^{t\|G_b\|}$. With $\varepsilon=\max(\delta,\,1/(t^2(h+1)))$ this is $\mathrm{poly}\cdot e^{2\beta}$ for $\beta=t\sqrt{\delta(h+2\delta)}$. (The choice $\varepsilon=\delta$ alone fails for exponentially small $\delta>0$.)

Consequences:
- The family of all positive semidefinite quadratic Hamiltonians, with arbitrary squeezing and $q$–$p$ mixing, is BQP-complete. It strictly extends ZMS Thm 1 and is incomparable with Thm 2. It is **known in substance**: Williamson's normal form and the energy map $y=\sqrt Q\,z$ of arXiv:2404.07303 §2 handle positive definite $Q$; Lemma 1(a) adds the singular case and every legal readout.
- The $\delta$-budget family is in $\mathsf{BQTIME}(\mathrm{poly}\cdot e^{O(\beta)})$, and the band-touching clock makes it $\mathsf{PostBQP}_{e^{-\Theta(\beta)}}$-hard.
- $\delta$ is a **sufficient proxy, not the invariant.** $-\mathcal H$ for $\mathcal H\succ0$ has $\delta=h$ but bounded dynamics (the time reversal of a stable flow), and ZMS Thm 2 already contains Hamiltonians unbounded below. The boundary of classical or BQP simulability is $\log G=\Theta(\log m)$, not $\beta=\Theta(\log m)$.

## 3. Type-I metastable amplifying chains at Krein collisions reach PP

**Theorem (chain).** Let $\mathcal F_{\mathrm{stab}}=\{\mathcal H:\ J\mathcal H\text{ diagonalisable with purely imaginary spectrum}\}$, the per-instance, finite-size, open-boundary notion of dynamical stability. Then Problem 1 restricted to $\mathcal F_{\mathrm{stab}}$ is PostBQP $=$ PP-complete under Turing reductions. So per-instance spectral stability does not bound the complexity of Problem 1; transient growth does.

*Proof.* The Hatano–Nelson clock of §2.2 has $X=\mathrm{diag}(Y,-Y^{\mathsf T})$ with $Y=O(DKD^{-1}\otimes1)O^{\mathsf T}$ and $-Y^{\mathsf T}=O(D^{-1}KD\otimes1)O^{\mathsf T}$. Since $K$ is real antisymmetric, $X$ is similar to an antisymmetric matrix: it is diagonalisable with spectrum in $i\mathbb R$, the eigenvalues being $2i\cos(\pi k/(N+2))$ (path-graph spectrum; no zero mode for $N$ odd). It is bounded for all $t$ by $r^N$. So it lies in $\mathcal F_{\mathrm{stab}}$, and §2.2 gives PP-hardness. Membership is ZMS App. D. ∎

*Krein structure.* The shear decouples $q$ and $p$, and vectors $(v,0)$ have $\bar z^{\mathsf T}Jz=0$. Every eigenspace is therefore Krein-indefinite: every eigenvalue is a Krein collision. The instances are stable but not strongly stable. Numerically, adding $\tfrac{\mu}{2}\sum(q^2+p^2)$ with $\mu=0.05$ makes growth blow up, while $\mu=3$ removes the amplification, as the Krein–Gelfand–Lidskii theory predicts.

*What this does and does not say about the stability proposal of Ughrelidze–Flynn–Cobanera–Viola.* In the conclusions of arXiv:2605.04153, Ughrelidze, Flynn, Cobanera and Viola suggest, as a hedged remark rather than a stated conjecture, that dynamical stability may underlie the BQP side of ZMS, with the onset of dynamical instability driving the transition into PostBQP. Three readings are possible.
- (a) **Per instance, qualitative**: each finite generator is diagonalisable with imaginary spectrum. The theorem above shows that this reading fails, unless $\mathsf{BQP}=\mathsf{PP}$.
- (b) **Uniform in system size**: $\sup_{\mathcal F}\sup_t\|e^{tX}\|\le\mathrm{poly}$. This reading holds: it is the case $g=\mathrm{poly}$ of Theorem I′. The witness above has $G=2^{\mathrm{poly}}$ and is not in this class.
- (c) **The authors' own setting**: translation-invariant systems with bi-infinite boundary conditions and the Bloch matrix $g(k)$. There the Hatano–Nelson chain is dynamically **unstable**: its Bloch matrix $re^{ik}-r^{-1}e^{-ik}$ has real part $(r-r^{-1})\cos k\ne0$, and an independent computation measures Bloch growth rate $r-r^{-1}$. Within this reading the remark survives (see §4).

The witness is open-boundary stable and Bloch unstable: the non-Hermitian skin effect. The same authors call this **Type I dynamical metastability** in arXiv:2405.08873 (PRA 110, 032207), and attribute its anomalous transient amplification to non-normality. The witness also sits at Krein collisions, i.e. exactly on the stability phase boundary that the remark calls the onset of instability. So the honest statement is the one above: the per-instance finite-size reading fails; the Bloch and uniform readings hold; and the controlling invariant is the transient growth $G$, i.e. the pseudospectral non-normality that arXiv:2405.08873 already identifies as the source of amplification.

*Prior art.* The open Hatano–Nelson shear is the bosonic Kitaev chain of McDonald, Pereg-Barnea and Clerk (arXiv:1805.12557, PRX 8, 041031): dynamically stable with open boundaries, with $x$ and $p$ quadratures amplified in opposite directions; it has been realised experimentally. The new ingredient is attaching Feynman–Kitaev gates to it, the same gate-on-clock idea as ZMS App. B. Barch–Lidar (arXiv:2506.03435) prove that renormalised non-unitary gates give PostBQP in the gate model; the theorem above is the Hamiltonian, unnormalised, stable-spectrum instance of that principle. An–Liu–Wang–Zhao (arXiv:2211.05246) give lower bounds for linear-ODE solvers from non-normality, closest in spirit but not phrased as PostBQP-hardness. No prior statement of PP-hardness for a spectrally stable family was found; the physics community already knows that open-boundary stability does not control transient amplification.

**Instability without hardness.** Conversely, instability alone does not produce PostBQP. $\{\mathcal H\succeq0\}$ contains exceptional-point instances ($p^2/2$: linear growth, non-diagonalisable) yet is BQP-complete. Clocks with $\lambda_{\min}=-1/T^2$ are exponentially unstable but have $G=\mathrm{poly}$ on the horizon, so they are in BQP. The onset of super-polynomial **growth** is what produces PostBQP.

## 4. The Bloch reading (written proof, sketch; not independently audited)

For translation-invariant quadratic bosonic Hamiltonians with a positive Krein gap on the compact Brillouin zone, Krein–Gelfand–Lidskii (strong stability is open in the Hamiltonian matrices) gives strong stability on a neighbourhood of each $k$. Compactness then gives $\sup_k\sup_t\|e^{-ig(k)t}\|\le C(H)$, independent of system size, so $G=O(1)$ and the family is in BQP by Theorem I′.

*Gap.* Krein collisions on the Brillouin zone: Krein–Gelfand–Lidskii gives no local uniformity there.

## 5. Characterisation of bounded growth (Theorem K)

**(K∞).** If $\sup_{t\in\mathbb R}\|e^{tJ\mathcal H}\|\le g$, there is a symplectic $T$ with $\kappa(T)\le g^4$ such that $T^{\mathsf T}\mathcal HT$ is passive, i.e. in Bogoliubov normal form $\sum_k\nu_k(q_k^2+p_k^2)/2$, where the signs of $\nu_k$ are the Krein signatures. Conversely, $\kappa(T)\le c$ implies $\sup_t\|e^{tJ\mathcal H}\|\le c$. So "uniformly bounded growth" means "Bogoliubov-diagonalisable with a polynomially conditioned transformation".

*Proof.*
1. The closure of $\{S(t)\}$ is a compact abelian group. Let $Q=\int S^{\mathsf T}S\,d\mu$ be its Haar average. Then $S(t)^{\mathsf T}QS(t)=Q$, and $g^{-2}\preceq Q\preceq g^2$ (using $\|S^{-1}\|=\|S\|$), so $\kappa(Q)\le g^4$. This is Sz.-Nagy's similarity theorem (1947).
2. Invariance gives $X^{\mathsf T}Q+QX=0$, so $Y=Q^{1/2}XQ^{-1/2}$ is antisymmetric.
3. $X^{\mathsf T}J+JX=0$ because $X=J\mathcal H$. With $J'=Q^{-1/2}JQ^{-1/2}$ this gives $Y^{\mathsf T}J'+J'Y=Q^{-1/2}(X^{\mathsf T}J+JX)Q^{-1/2}=0$, hence $[Y,J']=0$.
4. Polar decomposition $J'=|J'|U$: $U$ is an orthogonal complex structure, and both $U$ and $|J'|^{1/2}$ commute with $Y$. Put $w=|J'|^{1/2}y$; the symplectic form becomes $U$. Take $u=O^{\mathsf T}w$ with $U=OJO^{\mathsf T}$.
5. In the $u$-coordinates the generator is antisymmetric and commutes with $J$, i.e. passive. Diagonalising it as a Hermitian matrix on $\mathbb C^M$ gives $\sum_k\nu_k(q_k^2+p_k^2)/2$.
6. The map $z\mapsto u$ has norm at most $\|Q\|^{1/2}\|J'\|^{1/2}\le\kappa(Q)^{1/2}$, and likewise its inverse, so $\kappa(T)\le\kappa(Q)\le g^4$.
7. Converse: the passive flow is orthogonal, so $G\le\kappa(T)$. ∎

The bound $g^4$ is probably not tight; only $\kappa(T)\ge G$ is forced.

**(K$_T$), finite horizon.** If $G_T\le g$, then $Q=\int_0^Te^{-2as}S(s)^{\mathsf T}S(s)\,ds$ with $a=\ln g/T$ satisfies $\kappa(Q)\le g^4$ and
$$X^{\mathsf T}Q+QX\preceq\frac{2\ln g}{T}\,Q.$$
Conversely, any such $Q$ gives $G_T\le\sqrt{\kappa(Q)}\cdot g$.

*Proof.* For $v'=Xv$,
$$v^{\mathsf T}(X^{\mathsf T}Q+QX)v=\int_0^Te^{-2as}\tfrac{d}{ds}\|S(s)v\|^2ds=e^{-2aT}\|S(T)v\|^2-\|v\|^2+2a\,v^{\mathsf T}Qv\le2a\,v^{\mathsf T}Qv,$$
using $\|S(T)\|\le g=e^{aT}$. Since $\|S(-s)\|=\|S(s)\|\le g$, the smallest singular value of $S(s)$ is at least $g^{-1}$, so the upper and lower bounds on $Q$ carry the same integral factor and $\kappa(Q)\le g^4$. The converse is $\|S(t)\|\le\sqrt{\kappa(Q)}\,e^{at}$. ∎

This is a dimension-free, polynomially tight Lyapunov characterisation; Lemma 1(b) is the special case $Q=\mathcal H+\max(\delta,1/(T^2(h+1)))\,I$. It is **known in substance** (Lyapunov renorming, Kreiss-type constructions); the symplectic packaging is routine. The classical fact "same-signature Krein-definite $\Leftrightarrow\pm\mathcal H\succ0$" then gives $G_T\le1+Th$ and BQP.

Numerical checks: for $(K_\infty)$, $\kappa(Q)/g^4\le0.055$; for $(K_T)$, on 40 random indefinite $\mathcal H$, $\kappa(Q)/g^4\le0.48$ and the measured Lyapunov rate never exceeds the bound (ratio at most 1.0000).

## 6. Positive-cone no-go (Theorem N)

**Theorem N.**
1. $X=J\mathcal H=\begin{pmatrix}E&C\\-A&-E^{\mathsf T}\end{pmatrix}$ is Metzler (so that $e^{tX}\ge0$ entrywise) if and only if $E$ is diagonal, $C\ge0$ and $A\le0$ entrywise.
2. Every such $\mathcal H$ with $A\ne0$ is not positive semidefinite. If some $A_{jj}<0$, then $e_j$ is a negative direction. Otherwise some $A_{jk}<0$ with $j\ne k$ and zero diagonal, and $e_j+e_k$ is a negative direction.
3. With free signed inputs, the family is coC=P-hard. *Gadget:* with $E=0$, let $-A$ couple $(2k,u)$ to $(2k{+}1,v)$ for each edge $u\to v$ of a layered DAG, and let $C$ couple $(2k{+}1,v)$ to $(2k{+}2,v)$. Then $\ddot q=C(-A)q$, and $C(-A)$ maps even layer $2k$ to $2k+2$ only, so it is forward and nilpotent. With $p_0=0$ and inputs $q_{r_1}=+1$, $q_{r_2}=-1$,
$$q_{\mathrm{top}}(t)=\frac{t^{2L}}{(2L)!}\bigl(\#\mathrm{paths}(r_1)-\#\mathrm{paths}(r_2)\bigr).$$
With $a=1$, $b=1/2$ this decides $\#f\ne\#g$. In the ratio convention, a multiplicative estimate of $|\mathrm{GapP}|$ also yields PP-hardness under Turing reductions by the standard shift trick.

So orthant-preserving symplectic families with $A\ne0$ are unstable and, with free inputs, counting-hard: positivity of the flow cannot produce an intermediate family. Theorem I′ explains why.

*Caveats from the audit.*
- "Always unstable" holds only for $A\ne0$. $A=E=0$ gives $\mathcal H=\mathrm{diag}(0,C)\succeq0$ (free motion, linear growth), which is cone-preserving and stable.
- The no-go covers the **positive orthant only**. Lorentz cones and symplectically invariant cones were not tested, so "positivity cones cannot give an intermediate family" in general is not claimed.
- The hardness step is known in spirit: it is the signed-input argument of §8.

Checked numerically on 30 of 30 instances.

## 7. The precision convention (Theorem P, as corrected)

Problem 1 as written bounds only $a-b$, not $a$.

**Theorem P.** In this literal convention, Problem 1 restricted to sign-free shear Hamiltonians $H_W=\sum W_{jk}(q_jp_k+p_kq_j)/2$ with $W$ a 0/1 adjacency matrix, a single nonnegative initial moment and a single position readout is PP-hard under one Karp query.

*Proof.* Given a Boolean formula $f$ on $m'=m-2$ variables, build the layered DAG: tree nodes are prefixes $x_1\dots x_d$ with edges to both one-bit extensions; a leaf $x$ has an edge to collector node $x$ iff $f(x)=1$; collectors merge pairwise up a binary tree. Every root-to-top path has length $L=2m'+1$, there are $\#f$ of them, and degrees are at most 3. $W$ is nilpotent, so $q_{\mathrm{top}}(t)=(t^L/L!)\,\#f\,q_{\mathrm{root}}(0)$. Take $q_{\mathrm{root}}(0)=1$, $t=L$, $c=L^L/L!$ (exact rational with polynomially many bits), so $\Gamma=c^2(\#f)^2$. Set
$$a'=c^2(2^{m'-1})^2-\tfrac12,\qquad b=c^2(2^{m'-1}-1)^2 .$$
Then $\Gamma>a'$ iff $\#f\ge2^{m'-1}$, and $\Gamma\le b$ otherwise; $a'-b\ge\tfrac12$. This decides MAJ-SAT. All Problem 1 constraints hold: entries in $\{0,1\}$, sparsity 3, one moment of size 1, $t_f=O(\log M)$, one readout. ∎

The correction: the original thresholds used $a=c^2(2^{m'-1})^2$, but at $\#f=2^{m'-1}$ exactly $\Gamma=a$, which is not $>a$. Replacing $a$ by $a'=a-\tfrac12$ fixes this.

*What it shows.* Problem 1 with unbounded absolute thresholds is degenerate: exponentially amplified nonnegative readouts with absolute precision already encode exact counting. ZMS's own reduction queries thresholds up to $2^{O(L)}$, so this is within their encoding.

*What it does not show (withdrawn consequence).* It was claimed that "the jump is triggered by absolute precision, not by postselection or signs". This is **wrong**. ZMS's Turing reduction uses only a doubling search with $a_j/b_j=2$, a constant-factor multiplicative estimate, so it survives in the ratio convention, where Theorem P fails because MAJ-SAT needs ratio $1+2^{-\Omega(m)}$. Inside $\{\mathcal H\succeq0\}$, $\Gamma\le\mathrm{poly}$ by Lemma 1(a), so absolute $1/\mathrm{polylog}$ precision is relative $1/\mathrm{poly}$ precision and the degeneracy disappears.

## 8. Withdrawn: Theorem S (sign trichotomy)

An earlier version claimed that the sign pattern of the position-sector generator of shear dynamics decides the level (orthogonal: BQP; cooperative/Metzler: NP-hard but in $\mathsf{BPP^{NP}}$; signed: C=P-hard), and that this answers the ZMS question. **An independent audit refuted it as an answer.** The cooperative level is a property of *instances* (Metzler $W$, nonnegative position-only inputs, position-only readout), not of a *Hamiltonian family*:
- **Signed inputs.** With $W$ Metzler and inputs $q_{r_1}=+1$, $q_{r_2}=-1$ feeding two counting trees into a common collector, $q_{\mathrm{top}}(L)=(L^L/L!)(\#f-\#g)$, so the family is coC=P-hard.
- **Momentum readout.** $p(t)=e^{-tW}p(0)$ carries the sign $(-1)^{\text{path length}}$. A single nonnegative moment $p_{\mathrm{root}}=1$ with momentum readout gives $p_{\mathrm{top}}=(-1)^L((L+1)^L/L!)(\#f-\#g)$, again coC=P-hard. "Metzler" is not even a symplectically meaningful property: the swap $(q,p)\mapsto(p,-q)$ maps $H_W$ to $H_{-W^{\mathsf T}}$.

What survives is an instance-level dichotomy: Metzler instances with nonnegative position inputs and position readout are NP-hard and in $\mathsf{PromiseBPP^{NP}}$ (Stockmeyer approximate counting on a truncated nonnegative series), and are not C=P-hard unless the polynomial hierarchy collapses to its third level (Toda–Ogiwara and Sipser–Gács–Lautemann). The technique is known: the Metzler flow is imaginary-time evolution of a stoquastic matrix. Both refutations were checked numerically on 108 instances with no failure.

## 9. Remark: fermions (known)

Unitary quadratic fermionic dynamics has Majorana propagators in the compact group $SO(2M)$, so $G\equiv1$ and every family is in BQP (Jozsa–Kraus–Miyake–Watrous; matchgates). The transition needs the non-compact group $Sp(2M,\mathbb R)$. Imaginary-time free fermions reproduce the sandwich with budget $\tau\cdot\max(0,-\lambda_{\min}(h))$.

## 10. Checks

C++ was used only for checks, never as a proof step. The constructions were built from $\mathcal H$ and simulated in the full $2M$-dimensional phase space.
- Growth sandwich, chain and Theorem K: 176 tests, 0 failures, including readout ratios equal to the postselected probability to relative error $4\times10^{-13}$ (12 runs), the growth ratio $G/r^N$ bounded up to $t=50N$, the front values, and the Theorem K conditioning ratios.
- Independent audit of the same results, with separate code: 62 tests, 0 failures (antisymmetric similarity to residual $8\times10^{-16}$; readout ratios to $10^{-12}$ in 12 of 12 runs; Bloch growth rate $r-r^{-1}$ of the periodic chain).
- Lemma 1 and the band-touching clock: 82 tests, 0 failures; Theorem N: 30 of 30.
- Independent audit of Lemma 1, the band-touching clock and Theorem N: 169 tests, 0 failures (18 full phase-space runs with relative error at most $3.4\times10^{-13}$).
- Independent audit of Theorem P and the refutation of Theorem S: 108 tests, 0 failures, worst relative error $2\times10^{-11}$.

## 11. Open questions

1. **Strongly stable, mixed signature.** For Krein-definite families of mixed signature with Krein gap $\Delta_K\ge1/\mathrm{poly}$ and polynomial entries, is $G_T\le\mathrm{poly}(h/\Delta_K,T)$? A single two-mode squeezer suggests $G\lesssim h/\Delta_K$; cascades might multiply this. Either answer settles the robust form of the stability proposal (OPEN).
2. **Exponents.** Can the exponent $3R$ in the upper bound be brought to match the hardness exponent 2 (OPEN)?
3. **Syntactic intermediate families.** Is there an efficiently checkable syntactic family with intermediate $G$ other than the Hatano–Nelson one (OPEN)?
4. **Krein collisions on the Brillouin zone** in the Bloch reading (GAP).
5. **Karp versus Turing.** With a single readout in the ratio convention one gets SBQP-type hardness; Karp PP-hardness is open.
6. **Other cones** for Theorem N (OPEN).
7. **Discretisation error** in the upper bound, and a formal image-sum proof of the front bound on the finite chain (GAP, minor).

## References

- M. Zschetzsche, R. Mansuroglu, N. Schuch, [arXiv:2603.26561](https://arxiv.org/abs/2603.26561): Problem 1, Theorems 1–3, Apps. B–D, and the open question on intermediate families.
- Ughrelidze, Flynn, Cobanera, Viola, [arXiv:2605.04153](https://arxiv.org/abs/2605.04153) (the stability remark in the conclusions; dynamical stability and Krein collisions) and [arXiv:2405.08873](https://arxiv.org/abs/2405.08873) (Type I and Type II dynamical metastability).
- A. McDonald, T. Pereg-Barnea, A. A. Clerk, *Phase-dependent chiral transport and effective non-Hermitian dynamics in a bosonic Kitaev–Majorana chain*, [arXiv:1805.12557](https://arxiv.org/abs/1805.12557), PRX 8, 041031 (2018).
- H. Krovi, [arXiv:2202.01054](https://arxiv.org/abs/2202.01054) (linear ODE algorithms with cost governed by $\|e^{At}\|$) and [arXiv:2404.07303](https://arxiv.org/abs/2404.07303) (energy map for positive definite quadratic Hamiltonians, §2; use of $C(A)$, §3.3).
- Barch, Lidar, [arXiv:2506.03435](https://arxiv.org/abs/2506.03435): renormalised non-unitary gates give PostBQP.
- Barthe et al., [arXiv:2407.06290](https://arxiv.org/abs/2407.06290): Gaussian circuits on exponentially many modes; squeezing as imaginary time via postselection.
- D. An, J.-P. Liu, D. Wang, Q. Zhao, [arXiv:2211.05246](https://arxiv.org/abs/2211.05246).
- S. Aaronson, PostBQP $=$ PP, [arXiv:quant-ph/0412187](https://arxiv.org/abs/quant-ph/0412187).
- B. Sz.-Nagy (1947), similarity of uniformly bounded groups to unitary ones; M. G. Krein, I. M. Gelfand, V. B. Lidskii, strong stability of Hamiltonian systems (cited from memory).
- R. Jozsa, B. Kraus, A. Miyake, J. Watrous, matchgates and space-bounded quantum computation (cited from memory).
