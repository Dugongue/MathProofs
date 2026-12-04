# Positive tensor networks at 2-norm precision are classical

Jiang et al. (arXiv:2410.05414, §1.2, crediting the question to Z. Landau) ask whether an efficient classical algorithm can reach the same 2-norm precision as a quantum computer for positive tensor networks, or whether positivity still leaves room for quantum advantage. **Answer: there is no room.** At Arad–Landau 2-norm precision, contraction of positive tensor networks is BPP-complete, unconditionally (Theorem 1).

**Known in substance.** The estimator behind Theorem 1 is that of Stroeks, Helsen and Terhal, arXiv:2204.01113 (NJP 24, 103024, 2022): their Lemma 2.3 (Hermitian gates) and Lemma B.1 (non-Hermitian gates) estimate $\langle\psi|G_1\cdots G_L|\psi\rangle$ to additive $\varepsilon$ for $k$-local entrywise-nonnegative $G_l$ with singular values at most 1. That paper predates the question by two years; arXiv:2410.05414 does not cite it, and none of its citers we checked connects the two. Our contribution is the connection, a direct proof for rectangular swallowing operators, a gauge-optimal strengthening, the removal of gauge-trivial signs, an application to Waite's guided-stoquastic conjecture (Theorem 3), and the complete sign × precision table with its status under P = BQP.

## Hypotheses and conventions

- **(L)**: $\mathsf P=\mathsf{BQP}$ for languages.
- **(Pr)**: $\mathsf{PromiseP}=\mathsf{PromiseBQP}$.
- **(S)**: every quantum polynomial-time sampler can be classically sampled.
- **none**: unconditional.

Status: every result in this manuscript is a **written proof, not independently audited**. Tags: **sound**, **gap**, **known**, **open**.

## 0. Results

| # | Result | Hypothesis | Status |
| --- | --- | --- | --- |
| 1 | Positive TN contraction at 2-norm precision $\varepsilon\Delta_2$ is BPP-complete; answers Landau's question | none | Written proof, not independently audited; known in substance (Stroeks–Helsen–Terhal) |
| 1a | Gauge-optimal precision $\varepsilon\Delta_2^{*}$, with $\Delta_2^*=\inf_D\Delta_2(D)$ computable by convex optimisation | none | Written proof, not independently audited |
| 1b | Signed networks that become nonnegative after $\pm1$ edge gauges are in BPP at 2-norm precision; recognition is in P | none | Written proof, not independently audited |
| 3 | Waite's guided stoquastic local Hamiltonian problem is in BPP at relative frustration $\kappa=O(1)$; BPP-complete on Waite's own 6-local family | none | Written proof, not independently audited |
| Table | Sign × precision table for contraction, with status under (L), (Pr), (S) | as stated per cell | Written proof, not independently audited |
| W/P | Guided-Stoq-LH and Pos-TN-2 lie in $\mathsf{BQP}\cap\mathsf{SBP}$; no relativising BQP-hardness | none | Written proof, not independently audited; the Pos-TN-2 part is superseded by Theorem 1 |
| R | Guided Berry phase estimation stays BQP-complete at constant gap with polynomial $B_1$ (literal question of Sakamoto–Fujii) | none | Written proof, not independently audited |

## 1. Setting

Arad–Landau normalisation, as in arXiv:2410.05414, Theorems 26–27.
- $T=T(G,M)$ is a tensor network on a constant-degree $n$-vertex graph with bond dimension $\mathrm{poly}(n)$.
- Fix a swallowing order $v_1,\dots,v_n$. The swallowing operator is $O[v_i]=I\otimes M[v_i]$, where $M[v_i]$ maps the in-edges to the out-edges. $\chi(T)=O[v_n]\cdots O[v_1]$ is a $1\times1$ matrix.
- $\Delta_2=\prod_i\|M[v_i]\|_2$ and $\Delta_1=\prod_i\|M[v_i]\|_1$ (maximum column sum).
- **Pos-TN-2.** Given a positive $T$ (all entries $\ge0$) and $\varepsilon=1/\mathrm{poly}$, output $\hat\chi$ with $\Pr\bigl[|\hat\chi-\chi|\le\varepsilon\Delta_2\bigr]\ge3/4$.

## 2. Theorem 1: Pos-TN-2 is BPP-complete

**Estimator (singular-vector Doob transform).**
1. A path is $b_0\to b_1\to\cdots\to b_n$, where $b_i$ is a configuration of the open edges after step $i$; $b_0$ and $b_n$ are empty.
2. For a nonnegative block $M$ (rows = out-configurations, columns = in-configurations), split its support into connected components $c$ of the bipartite row/column graph.
3. On each component let $\sigma_c$ be the top singular value, $v_c>0$ the Perron right singular vector and $u_c=M_cv_c/\sigma_c>0$. Then $M_cv_c=\sigma_cu_c$, $M_c^{\mathsf T}u_c=\sigma_cv_c$ and $\sigma_c\le\|M\|_2$. Positivity: $M_c^{\mathsf T}M_c$ is irreducible on the component's columns, so $v_c>0$ by Perron–Frobenius, and every row of $c$ has a positive entry, so $u_c>0$.
4. For $O=I\otimes M$ the spectator part of $b$ is copied and only the local part moves. From local column $j$ in component $c$, move to local row $i$ with probability
$$P(i\mid j)=\frac{M(i,j)\,u_c(i)}{\sigma_c\,v_c(j)} .$$
This is normalised because $\sum_iM(i,j)u_c(i)=(M^{\mathsf T}u_c)(j)=\sigma_cv_c(j)$. The step weight is $M(i,j)/P(i\mid j)=\sigma_cv_c(j)/u_c(i)$. If column $j$ is zero the path dies with weight 0.
5. $R$ is the product of the step weights. The first step is a vector: $\sigma=\|M_1\|$, $u=M_1/\sigma$, which is $\ell_2$-sampling.

**Unbiasedness.** Every path with $\prod M>0$ has positive probability, so $\mathbb E[R]=\sum_{\text{paths}}\prod M=\chi$.

**Second moment.** $\mathbb E[R^2]=\sum_{\text{paths}}\prod_lQ_l(b_l,b_{l-1})$ with $Q_l(b_l,b_{l-1})=M_l(b_l,b_{l-1})\,\sigma_cv_c(b_{l-1})/u_c(b_l)$. Put $W_0=1$ and $W_l(b_l)=\sum_{b_{l-1}}Q_l(b_l,b_{l-1})W_{l-1}(b_{l-1})$. For fixed $b_l$, every $b_{l-1}$ with $M_l(b_l,b_{l-1})>0$ lies in the component of $b_l$, so
$$\sum_{b_{l-1}}Q_l(b_l,b_{l-1})=\sigma_c\frac{(M_cv_c)(b_l)}{u_c(b_l)}=\sigma_c^2\le\|M_l\|^2 .$$
Hence $W_l\le\prod_{i\le l}\|M_i\|^2$ pointwise and $\mathbb E[R^2]=W_n\le\Delta_2^2$. ∎

**Algorithm.** Chebyshev with $4/\varepsilon^2$ samples gives error at most $\varepsilon\Delta_2$ with probability at least $3/4$. Each sample costs $n$ local steps on polynomial-size blocks.

**Numerics.** Take $v$ to be a $2^{-\mathrm{poly}}$-accurate Perron vector of $M_c^{\mathsf T}M_c$ and set $u:=M_cv$ exactly. Importance sampling stays unbiased for any full-support proposal. The column-sum identity becomes $(MM^{\mathsf T}u)(b)/u(b)\le\sigma_c^2(1+\eta)$ by Collatz–Wielandt continuity, with $\eta\le1/(4n)$ at polynomially many bits, so the variance bound loses only a factor $e^{1/2}$.

**BPP-hardness** is known (arXiv:2410.05414, App. C: reversible circuits, $|+\rangle$ inputs, an accept projector, all norms 1).

**Check.** The exact second moment, computed by the transfer recursion on 6 to 8 qubits with 40 to 60 random nonnegative two-qubit gates (dense, near-permutation and 35%-sparse reducible) and random product boundaries, satisfies $\mathbb E[R^2]\le1$ in all 18 instances, with equality for irreducible norm-1 gates; Monte Carlo means agree with $\chi$ within one to two standard errors. The proof uses no computation.

### Corollaries

**(1a) Gauge-optimal precision.** $\chi$ is invariant under positive diagonal edge gauges $D_e$, and the estimator applies to any gauged network, so BPP achieves $\varepsilon\Delta_2^*$ with $\Delta_2^*=\inf_D\prod\|M^D\|_2\le\Delta_2$. Since $\log\sigma_{\max}(DME^{-1})=\tfrac12\log\rho(E^{-1}M^{\mathsf T}D^2ME^{-1})$ and the entries $\sum_kM_{ki}M_{kj}e^{2x_k-y_i-y_j}$ are log-convex in the log-gauges, $\rho$ is log-convex (Kingman). So $\log\Delta_2(D)$ is convex, and a near-optimal gauge in a polynomial box is found by the ellipsoid method. The same holds for $\Delta_1^*$ (log-sum-exp). The Arad–Landau normalisation is not gauge-tight; positivity buys classical access to the gauge-optimal 2-norm precision.

**(1b) Gauge-removable signs.** Suppose that after diagonal $\pm1$ edge gauges (and a global sign per tensor) every tensor is nonnegative. Then 2-norm contraction is in BPP. Recognition is a linear system over $\mathbb F_2$: $\mathrm{sgn}\,M_v(i)=c_v+\sum_{e\ni v}g_e(i_e)$ for every nonzero entry, of polynomial size, hence in P. The same works for $U(1)$ gauges with rational phases (Smith normal form). So BQP-hardness at 2-norm precision (Arad–Landau) needs non-trivial $\mathbb Z_2$ (or $U(1)$) flux, consistent with the picture of arXiv:2607.18596.

**(1c) Why locality matters.** With *global* sparse nonnegative factors given by an oracle, each factor's Perron vector is global and not locally computable. The relativised hardness of §4 lives exactly there. Locality of each factor is what makes the Doob transform free.

**Remark: gauged 1-norm is strictly weaker.** Take two tensors $\psi=K/\|K\|_F$ ($\mathbb C\to\mathbb C^2\otimes\mathbb C^2$) and $\psi^{\mathsf T}$, with $K=\begin{pmatrix}2&1\\1&2\end{pmatrix}$. Then $\chi=\Delta_2=1$. For product gauges $g_1\otimes g_2$, $\Delta_1(D)=\bigl(\sum g_1g_2\psi\bigr)\max\bigl(\psi/(g_1g_2)\bigr)\ge\sum\psi^2=1$, with equality iff $\psi\propto g_1g_2$ on its support, impossible since $\det K\ne0$ with all entries positive. So $\inf_D\Delta_1=c>1$ ($c=1.2$ at $D=1$; a small numerical search found nothing lower, not proved optimal). Over $n$ disjoint copies $\Delta_1^*=c^n$, so Theorem 27 of arXiv:2410.05414 cannot reach Landau precision even after gauge optimisation; the singular-vector proposal is needed.

## 3. Theorem 3: Waite's guided stoquastic problem at small relative frustration

Waite (arXiv:2509.25829) conjectures that the guided local Hamiltonian problem for stoquastic Hamiltonians is complete for a class strictly between BPP and BQP.

**Setting.**
- $H=\sum_{i=1}^mh_i$ with $k$-local stoquastic terms in the given decomposition.
- $e_{\mathrm{FF}}:=\sum_i\lambda_{\min}(h_i)$ is the frustration-free baseline; $\lambda_0(H)\ge e_{\mathrm{FF}}$. Put $a'=a-e_{\mathrm{FF}}$, $b'=b-e_{\mathrm{FF}}$.
- The guide $\varphi$ is a Waite semi-classical (encoded) subset state, or any state with sampling access and computable amplitude ratios, with $|\langle\varphi|\psi_0\rangle|^2\ge\delta$.

**Theorem 3.** If some $\tau\le\mathrm{poly}(n)$ satisfies $\delta e^{-\tau a'}-e^{-\tau b'}\ge1/\mathrm{poly}$, the instance is decided in BPP. In particular this holds whenever $a'\log(4/\delta)\le C(b'-a')\log n$; take $\tau=\log(4/\delta)/(b'-a')$, so the gap is at least $\tfrac34\delta n^{-C}$. With $\delta=1/\mathrm{poly}$ this is relative frustration $\kappa:=a'/(b'-a')=O(1)$; with $\delta=\Omega(1)$ it is $\kappa=O(\log n)$.

*Proof.*
1. $\tilde h_i=h_i-\lambda_{\min}(h_i)\succeq0$ has off-diagonal entries $\le0$, so $G_i(s)=e^{-s\tilde h_i}$ is entrywise nonnegative with $\|G_i(s)\|=1$.
2. The symmetric Trotter sweep $S=\prod_iG_i(\tau/2r)\cdot\prod_i^{\mathrm{rev}}G_i(\tau/2r)$ satisfies $\|S^r-e^{-\tau\tilde H}\|\le\mathrm{poly}(m)\tau^2/r$ with $\tilde H=H-e_{\mathrm{FF}}$.
3. $F=\langle\varphi|S^r|\varphi\rangle$ is estimated to $\pm\varepsilon$ by Theorem 1 (or by Stroeks–Helsen–Terhal Lemma 2.3), since all factors are local, nonnegative and of norm 1. Semi-classical encoded subset states are sampleable (Waite Prop. 2) and their amplitudes are polynomial sums, hence computable. Complex $\varphi$ is handled through $\mathrm{Re}\,R$.
4. YES: $\langle\varphi|e^{-\tau\tilde H}|\varphi\rangle\ge\delta e^{-\tau a'}$. NO: $\langle\varphi|e^{-\tau\tilde H}|\varphi\rangle\le e^{-\tau b'}$. Choose $r$ and $\varepsilon$ so that the errors are below a quarter of the gap. ∎

**Corollary 3a (BPP-completeness on Waite's family).** Waite's 6-local reduction (as read from arXiv:2509.25829) uses $H_{\mathrm{prop}}(t)$ blocks $\begin{pmatrix}1&-R^{\mathsf T}\\-R&1\end{pmatrix}$ with $R$ a reversible gate (positive semidefinite, $\lambda_{\min}=0$), diagonal projectors $H_{\mathrm{in}}$, $H_{\mathrm{clock}}$, $(I-X)/2$ on $|+\rangle$ ancillas, and a projector $H_{\mathrm{out}}$. So $e_{\mathrm{FF}}=0$. After BPP amplification YES has $a\le2^{-\mathrm{poly}}$ and NO has $b=\Omega(1/K^3)$, so $\kappa\approx0$. The guided stoquastic 6-local problem restricted to $\kappa=O(1)$ is therefore BPP-complete, and any intermediate class must come from instances with relative frustration $\gg\log n$.

*Gap / open.* Waite's 2-local and lattice versions go through perturbative gadgets, which create large negative $\lambda_{\min}(h_i)$, so $\kappa$ blows up. Whether another decomposition restores small $\kappa$ is open.

*On Waite's dismissal of arXiv:2204.01113.* Waite cites it but sets it aside because its spectral-estimation theorem needs $O(1)$ eigenstates and a spacing bound. The decision problem needs neither: one imaginary-time signal value suffices.

**Precision ladder for nonnegative imaginary-time quantities.**

| Frustration measured against | Classical? |
| --- | --- |
| best product gauge, column sums ("1-norm frustration") | BPP (arXiv:2410.05414 Thm 27; diffusion Monte Carlo) |
| each term's own minimum, $\sum_i\lambda_{\min}(h_i)$ ("2-norm frustration") | **BPP** (Theorems 1 and 3) |
| true $\lambda_0$, $\kappa$ unbounded | $\mathsf{BQP}\cap\mathsf{StoqMA}\subseteq\mathsf{BQP}\cap\mathsf{SBP}$; open versus BPP (Waite) |

Jarret–Jordan–Lackey (arXiv:1607.03389) described the $\ell_1$-versus-$\ell_2$ obstruction to diffusion Monte Carlo heuristically. Theorem 1 shows that $\ell_2$ is reachable whenever every factor is local; the remaining obstruction is frustration invisible to the local terms.

## 4. Relativised side

- **(4a) Known.** In the samples-only guide model (Hamoudi–Le Borgne–Teganahally Sridhara, arXiv:2602.23183, Thm 4.3), an oracle analogue of Pos-TN-2 (estimate $\langle\mathrm{in}|A^{2k}|\mathrm{in}\rangle$ for sparse nonnegative $A$ with $\|A\|\le1$, $|\mathrm{in}\rangle$ given by samples only) needs $2^{\Omega(\sqrt n)}$ classical queries but is in $\mathsf{BQP}^O$. With $A=A_G/(n+2)$ and $2k=\lceil\sqrt n\rceil$: YES $\to1$, NO $\le e^{-1+o(1)}$.
- **(4b) Correction.** With *membership* access to the guide support, the instance of arXiv:2602.23183 is decided with 1 sample, 1 adjacency query and at most $2n$ membership queries: an expander vertex has $n$ expander neighbours in $G_n$ but $n-\sqrt n$ in $F_n$. So that result does not speak to Waite's model, whose guides are explicit polynomial-size subset states; the paper itself frames its result as showing the necessity of amplitude access.
- **(4c) Known, with a gap.** For Waite's model the relevant oracle result is Hastings' start-vertex construction (2021, Table 1): graphs with $\psi(s)\ge1/\mathrm{poly}$ and gap $1/\mathrm{poly}$, with a superpolynomial classical lower bound in a modified query model. Hastings' transfer to the original model uses a $2^N$-fold random cover under which $|s\rangle$ becomes a fibre state with hidden labels; amplitude access then means fibre membership, which is exactly the "recognise return to start" information his §4 shows can be fatal. Whether the lower bound survives explicit guide access in the original model was not checked (OPEN).
- **(4d) Consistency.** Hastings-type instances have superpolynomially large $\kappa$ in the Laplacian-plus-leaf-potential decomposition, so Theorem 3 does not contradict (4c).

## 5. The sign × precision table

Problem: estimate or decide $\chi(T)$ for constant-degree networks with polynomial bond dimension.

| Precision \ sign | Positive | Signed (real or complex) |
| --- | --- | --- |
| additive $\varepsilon\Delta_1$ (1-norm) | BPP-complete. Known (arXiv:2410.05414 Thm 27) | BPP-complete: Thm 27's path sampler with $\lvert M\rvert$-proposals and sign tracking; weights at most $\prod\|M\|_1$. **Sign-blind** |
| additive $\varepsilon\Delta_2$ (2-norm, Arad–Landau) | **BPP-complete** (Theorem 1; known in substance, arXiv:2204.01113). Also $\varepsilon\Delta_2^*$ | BQP-complete. Known (Arad–Landau). BPP if sign-gauge-trivial (1b) |
| postselected: ratio of two networks, denominator $\ge2^{-\mathrm{poly}}$ | $\mathsf{PostBPP}=\mathsf{BPP_{path}}$-complete (sketch: 1-norm samplers give both probabilities; coin-mix and postselect; hardness via 0/1 projector tensors) | PostBQP $=$ PP-complete. Known (Aaronson plus the Arad–Landau embedding) |
| multiplicative $(1\pm1/\mathrm{poly})$ | NP-hard (zero test is a CSP); in $\mathsf{FBPP^{NP}}$ (Stockmeyer); StoqMA-hard at exponentially close factors. Known (arXiv:2410.05414 Thm 31) | C=P-hard (zero test; #P-hard under Turing reductions) |
| exact | #P-complete | GapP-complete |

**Status of each cell under P = BQP.** Read P = BQP as (Pr) for promise and estimation problems and as (L) where only languages are involved.

| Cell | Under (L) only | Under (Pr) | Under (S) |
| --- | --- | --- | --- |
| positive, 1-norm | BPP-complete; P = BPP for languages, no promise change | **FP / PromiseP** (deterministic estimation) | unchanged |
| signed, 1-norm | as above | **FP / PromiseP** | unchanged |
| positive, 2-norm (Landau) | BPP-complete **unconditionally** (Theorem 1) | **FP / PromiseP** | unchanged; sampling variant open |
| signed, 2-norm | BQP-complete; promise version unchanged | **FP / PromiseP**; equals the positive cell | sampling variant classical by assumption |
| positive, postselected | $\mathsf{BPP_{path}}$-complete | still $\mathsf{BPP_{path}}$-complete; contains $\mathsf{P^{NP[\log]}}$, so not in P unless P = NP | unchanged |
| signed, postselected | PP-complete | still PP-complete | unchanged |
| positive, multiplicative | NP-hard, in $\mathsf{FBPP^{NP}}$ | NP-hard (not in P unless P = NP); $\mathsf{FBPP^{NP}}\subseteq\mathsf{FP^{NP}}$-type only with relativised derandomisation (open) | unchanged |
| signed, multiplicative | C=P-hard | C=P-hard | unchanged |
| positive, exact | #P-complete | #P-complete | unchanged |
| signed, exact | GapP-complete | GapP-complete | unchanged |
| Waite guided stoquastic, $\kappa=O(1)$ | BPP-complete (Theorem 3) | **PromiseP** | — |
| Waite guided stoquastic, general $\kappa$ | in $\mathsf{BQP}\cap\mathsf{SBP}$ | **PromiseP**: the conjectured "BPP ⊊ X ⊊ BQP" collapses, since X = P | — |

**Effect of P = BQP.**
- **(L)**: no cell changes. All cells are promise or estimation problems.
- **(Pr)**: the signed 2-norm cell drops to FP; the positive 2-norm and both 1-norm cells become FP (deterministic estimation by binary search over thresholds); all other rows are unchanged. So (Pr) is equivalent, for this table, to "signed 2-norm contraction reduces to positive 2-norm contraction". This is trivial; the substantive statement is unconditional: **at 2-norm precision the sign is the entire quantum resource.**
- **(S)**: affects only sampling variants (sample $b\propto\varphi_n(b)^2$). For positive networks this is open; Theorem 1 gives values, not samples.

The postselected, multiplicative and exact rows survive P = BQP with their NP, PP and #P barriers intact. Landau's question needs no hypothesis at all.

## 6. Earlier observations: the $\mathsf{BQP}\cap\mathsf{SBP}$ upper bounds (partly superseded)

Before Theorem 1, the following upper bounds were proved. They are recorded because the Guided-Stoq-LH part still stands.

**Setting.** Guided-Stoq-LH (Waite Def. 6): $k$-local stoquastic $H$ with $\|H\|\le1$, thresholds $b-a\ge1/\mathrm{poly}$, a semi-classical encoded subset-state guide $u$ with $|\langle u|\psi_0\rangle|\ge\delta=1/\mathrm{poly}$. Pos-TN-2 in its decision form: $\mathrm{val}\ge a\Delta$ versus $\mathrm{val}\le b\Delta$.

- **(a)** Guided-Stoq-LH $\in\mathsf{PromiseBQP}\cap\mathsf{PromiseStoqMA}\subseteq\mathsf{PromiseBQP}\cap\mathsf{PromiseSBP}$. BQP: phase estimation from $u$. StoqMA: drop the guide (Bravyi–DiVincenzo–Oliveira–Terhal, quant-ph/0606140); $\mathsf{StoqMA}\subseteq\mathsf{SBP}$ (Bravyi–Bessen–Terhal, cited from memory). Direct proof without StoqMA: replace $u$ by $|u|$ (since $\psi_0\ge0$, $\langle|u|,\psi_0\rangle\ge|\langle u,\psi_0\rangle|$); with $G=(cI-H)/c'\ge0$ entrywise and $k$ even, YES gives $S_k=\langle|u||G^k||u|\rangle\ge\delta^2\alpha^k$ and NO gives $S_k\le\beta^k$, with $\alpha/\beta\ge1+(b-a)/(2c)$. $S_k$ is a nonnegative sum of polynomial-time terms, so "$\ge2T$ versus $\le T$" is in SBP.
- **(b)** Pos-TN-2 $\in\mathsf{PromiseBQP}\cap\mathsf{PromiseSBP}$ (via $k$-fold tensor powers and a #P sum). **Superseded** by Theorem 1: Pos-TN-2 is in BPP. In particular Pos-TN-2 is neither NP-hard nor SBP-hard unless those classes collapse into BPP.
- **(c)** Neither problem is PromiseBQP-hard unless $\mathsf{BQP}\subseteq\mathsf{SBP}\subseteq\mathsf{AM}\subseteq\Pi_2$, which fails relative to the Raz–Tal oracle; so no relativising BQP-hardness proof exists. Neither is NP-hard unless $\mathsf{NP}\subseteq\mathsf{BQP}$.
- **(d) Superseded.** It was claimed that arXiv:2602.23183 settles the relativised form of Waite's conjecture. §4(b) shows that its hardness holds only in a samples-only guide model; the relevant relativised question for Waite's model is §4(c), which is open.
- **Evidence that pointed the right way.** The doubled positive encoding $\tilde A=\begin{pmatrix}A_+&A_-\\A_-&A_+\end{pmatrix}$ has $\|\tilde A\|_2=\max(\|A\|,\||A|\|)$, and for an orthogonal gate $\||U|\|=1$ iff $U$ is a signed permutation. So every non-permutation gate costs a factor $\||U|\|>1$; small rotations cost $1+\theta$, forcing $\sum\theta=O(\log n)$, a regime that $\ell_1$ path sampling already handles.

## 7. Theorem R: Berry phase at constant gap (literal question only)

Sakamoto and Fujii (arXiv:2609.37199) show that guided estimation of a quantised (0 or π) Berry phase is BQP-complete at inverse-polynomial gap and classical at constant gap with bounded $B_1$. They ask about constant spectral gap with $B_1$ allowed to grow polynomially, even at constant precision and with an accurate guide.

**Theorem R.** Guided Berry phase estimation (their Problem 1) remains BQP-complete with spectral gap $\Delta_{\min}\ge1$, $B_1,B_2=\mathrm{poly}(n)$, 5-local terms of norm at most 1, guide overlap $1-1/\mathrm{poly}$, and constant precision quantised to $0/\pi$.

*Proof.* Take an instance $H(\theta)=\sum_ih_i(\theta)$ of their Theorem 1 with gap $\Delta=1/\mathrm{poly}$, $B_1,B_2=O(1)$ and guide $|c\rangle$. Put $K=\lceil1/\Delta\rceil$ and $H'(\theta)=\sum_i\sum_{c=1}^{K}h_i(\theta)/(\Delta K)=H(\theta)/\Delta$: a list of $mK$ terms, each of norm at most $1/(\Delta K)\le1$, with the same supports and smoothness. Eigenvectors are unchanged, so the ground-state projector loop, the Berry phase, the symmetry and the guide overlap are identical. The gap becomes at least 1, and $B_1'=B_1/\Delta$, $B_2'=B_2/\Delta$ are polynomial. BQP containment holds because the quantum algorithm they cite needs only $1/\Delta$, $B_1$, $B_2$ polynomial. ∎ The same rescaling applies to their 2D-lattice Theorem 2, with geometry preserved but per-site strength $J$ growing polynomially.

*Meaning.* The invariant parameters are the dimensionless ratios $B_1/\Delta$ and $J/\Delta$; their classical algorithm costs $(Ms)^K$ with $K=O(B_1/\Delta+\log1/\varepsilon)$. Theorem R answers the literal question by a rescaling. The intended version, $J/\Delta=O(1)$ with $B_1/\Delta=\mathrm{poly}$ (bounded per-site strength), remains OPEN and is tied to constant-gap adiabatic universality, as the authors note. No upward rescaling of this kind appears in arXiv:2609.37199, 2609.25929 or 2509.13423.

## 8. Open questions

1. Waite's conjecture at large relative frustration $\kappa$, unrelativised (OPEN).
2. Hastings' start-vertex hardness under explicit, amplitude-access guides in the original query model (OPEN).
3. Classical *sampling* from positive networks at 2-norm precision (OPEN).
4. Small-$\kappa$ decompositions for Waite's 2-local and lattice families (OPEN).
5. Optimality of the gauged 1-norm constant $c$ in the remark of §2 (not proved).
6. The intended Berry-phase question: bounded per-site strength $J/\Delta=O(1)$ with $B_1/\Delta=\mathrm{poly}$ (OPEN).

## References

- Jiang et al., [arXiv:2410.05414](https://arxiv.org/abs/2410.05414): Landau's question (§1.2), Theorems 26, 27, 31, App. C.
- A. Stroeks, J. Helsen, B. Terhal, [arXiv:2204.01113](https://arxiv.org/abs/2204.01113), NJP 24, 103024 (2022): Lemma 2.3 and Lemma B.1.
- I. Arad, Z. Landau, quantum computation and the evaluation of tensor networks (2-norm normalisation; cited from memory).
- Waite, guided stoquastic local Hamiltonians, [arXiv:2509.25829](https://arxiv.org/abs/2509.25829).
- Hamoudi, Le Borgne, Teganahally Sridhara, [arXiv:2602.23183](https://arxiv.org/abs/2602.23183).
- M. B. Hastings, the power of adiabatic quantum computation with no sign problem (2021); A. Gilyén, M. B. Hastings, U. Vazirani (2021).
- M. Jarret, S. Jordan, B. Lackey, [arXiv:1607.03389](https://arxiv.org/abs/1607.03389).
- S. Bravyi, D. DiVincenzo, R. Oliveira, B. Terhal, [arXiv:quant-ph/0606140](https://arxiv.org/abs/quant-ph/0606140); S. Bravyi, A. Bessen, B. Terhal (2006), StoqMA in SBP (cited from memory).
- R. Raz, A. Tal, oracle separation of BQP and PH (cited from memory).
- [arXiv:2607.18596](https://arxiv.org/abs/2607.18596) (sign flux picture).
- Sakamoto, Fujii, [arXiv:2609.37199](https://arxiv.org/abs/2609.37199).
