# Robust three-body prediction is PSPACE-complete

Status: Informal, for review.

## Summary

Doron-Arad and Mossel (arXiv:2612.22767) prove that approximating $\lVert x_1(t_\ast)-x_2(t_\ast)\rVert$ for a promised planar rational three-body instance within a factor $2^{|I|^{\delta}}$ is PSPACE-hard. No upper bound of PSPACE type was known for the problem or for their instance family. This note closes the gap for the physically meaningful version. (1) **Membership.** Call an instance *robust* if every trajectory driven by an arbitrary measurable external acceleration of size at most $2^{-p(N)}$ stays collision-free with polynomial clearance and lands on the same side of the distance gap. The gap problem on robust instances is in $\mathrm{SPACE}(O(N+p))$ and in time $2^{O(N+p)}$, for any number of bodies. The proof turns every rounded numerical step into an admissible forcing, so no closeness to the true orbit is needed. (2) **Hardness.** The hard instances of arXiv:2612.22767 are robust with $p=O(N)$. Their tracking argument invokes the equations of motion in ten groups of places, and at each one the error budget already contains an additive term at least $\tilde m_1=H^{-6}$ per unit time, which absorbs any forcing of size $H^{-7}$. Hence **robust three-body prediction is PSPACE-complete**, also at the fixed time $t_\ast=10^9$. (3) **Consequences.** PSPACE-hardness for every fixed $n\ge4$; hardness under small model changes (softening, post-Newtonian corrections, tidal fields); open-set and smoothed hardness at perturbation size $2^{-CN}$; the paper's own instance family lies in linear space. (4) **Gap exponent.** Padding the formula with one vacuous quantifier over a long variable name and using quasi-linear arithmetic circuits gives factor $2^{c\sqrt N/(\log N\,\log\log N\,\log^\ast N)}$, so every $\delta<1/2$. Inside the paper's quadratic-residue encounter grid, $1/2$ is a hard barrier. (5) **EXP and space.** Robust prediction is EXP-hard iff $\mathrm{EXP}=\mathrm{PSPACE}$. Any EXP-hardness proof for the clearance-promised problem therefore needs super-polynomially sensitive instances. The space lower bound $N^{1/8-\varepsilon}$ is reduced to a low-space implementation of the launch-and-time part of the reduction. The formula and grid parts are shown to be in logarithmic space modulo standard threshold-circuit arithmetic.

## Results

$N=|I|$ is the bit length. "Promised" is the paper's Definition def:body. P vs PSPACE and P vs NP are open, and nothing here assumes otherwise.

| # | Statement | Status |
|---|-----------|--------|
| 1 | $\mathrm{RTB}_p$ (robust gap problem, Def. 1.1) is in $\mathrm{SPACE}(O(n_b(N+p)))\cap\mathrm{TIME}(2^{O(N+p)})$ for $n_b$ bodies, $n_b$ fixed or part of the input | PROVED |
| 2 | Forced tracking: for every measurable external acceleration of size $\le H^{-7}$, and every perturbation of masses and initial data of size $\le H^{-7}$, the trajectories of the instances of arXiv:2612.22767 satisfy the conclusions of their Lemmas return-terminal, return-clear, return-distance and est:return | PROVED MODULO the tracking proofs of arXiv:2612.22767 (audit of all ten uses of the equations of motion, §2) |
| 3 | $\mathrm{RTB}_{CN}$ is PSPACE-complete, already for planar three-body instances with $t_\ast=10^9$, speeds $\le5/64$ and separations $<1$ (AU, years) | PROVED MODULO 2 |
| 4a | For each fixed $n\ge4$ the $n$-body gap problem is PSPACE-hard (robustly) | PROVED MODULO 2 |
| 4b | Hardness survives any change of the force law of size $\le2^{-CN}$ on configurations with clearance $2^{-CN}$: Plummer softening, 1PN terms with $c\ge2^{CN}$, Yukawa range $\ge2^{CN}$, external tidal fields | PROVED MODULO 2 |
| 4c | Every rational instance within $2^{-CN}$ (all entries) of a hard instance is promised and has the same answer. A smoothed-polynomial algorithm at perturbation size $2^{-CN}$ would give $\mathrm{PSPACE}\subseteq\mathrm{BPP}$ | PROVED MODULO 2 |
| 4d | The instance family of arXiv:2612.22767 lies in $\mathrm{SPACE}(O(N))$ | PROVED MODULO 2 |
| 5 | Gap factor $2^{c\sqrt N/(\log N\log\log N\log^\ast N)}$ is PSPACE-hard (every $\delta<1/2$), also robustly and at fixed time | PROVED MODULO arXiv:2612.22767 (applied verbatim to a padded formula) and quasi-linear arithmetic circuits |
| 6 | Within the quadratic-residue encounter grid, $\log\alpha>p^2$ and gap exponent $\le p$, so $\delta\le1/2$ for every instantiation | OBSTRUCTION (architecture-relative), PROVED |
| 7 | $\mathrm{RTB}_p$ is EXP-hard iff $\mathrm{EXP}=\mathrm{PSPACE}$. If $\mathrm{EXP}\ne\mathrm{PSPACE}$, no EXP-hardness reduction for the clearance-promised problem has $2^{-r(N)}$-robust outputs for a polynomial $r$ | PROVED |
| 8 | $\mathrm{RTB}_{CN}$ and the gap problem are $\notin\mathrm{SPACE}(N^{1/8-\varepsilon})$ if the launch and time map $T_{\rm return}$ runs in space $N^{o(1)}$. The formula, $\lambda$ and grid maps are in logarithmic space | CONDITIONAL (hypothesis reduced to named numerical subroutines) |
| 9 | The paper's iteration count is $s_b=\log^\ast b$, so its instances have $\Theta(n^4(\log^\ast n)^2)$ bits, not just $O(n^4\log^2n)$ | PROVED (reading of eq. iteration-cutoff) |

## 1. Robust prediction is in linear space

**Definition 1.1.** Let $I$ be an $n_b$-body instance with rational masses $m_i$, planar positions and velocities, and time $t_\ast$. For a measurable $f=(f_i):[0,t_\ast]\to(\mathbb R^2)^{n_b}$, the *forced system* is
$$\ddot x_i=A_i(x)+f_i(t),\qquad A_i(x)=\sum_{j\ne i}m_j\frac{x_j-x_i}{\lVert x_j-x_i\rVert^3},$$
with Carathéodory solutions ($C^1$ positions, absolutely continuous velocities). Write $\lVert f\rVert_\infty=\operatorname{ess\,sup}_t\max_i\lVert f_i(t)\rVert$. A state is *$\kappa$-admissible* if all pair separations are $\ge\kappa$ and all speeds are $\le1/\kappa$. For thresholds $0<a<b$, $I$ is an *$(\varepsilon,\kappa)$-robust NO (YES) instance* if, for every $f$ with $\lVert f\rVert_\infty\le\varepsilon$, the forced solution exists on $[0,t_\ast]$, is $\kappa$-admissible throughout, and has $d_f=\lVert x_1(t_\ast)-x_2(t_\ast)\rVert\le a$ (resp. $\ge b$).

$\mathrm{RTB}_p$: given $(I,a,b)$ with $b\ge2a$ and $a\ge2^{-p(N)}$, under the promise that $I$ is a $(2^{-p},2^{-p})$-robust YES or NO instance, decide which. The case $f=0$ is included, so every promised instance of $\mathrm{RTB}_p$ is a promised instance of the original gap problem.

**Lemma 1.2 (a numerical step is a forcing).** Let $w:[0,h]\to\mathbb R^{4n_b}$ be the unforced solution from $(x_\ast,v_\ast)$, $\kappa$-admissible throughout, with $h\le1$. Let $(x',v')$ satisfy $\lVert x'-w_x(h)\rVert,\lVert v'-w_v(h)\rVert\le\eta\le\kappa/8$. Let $L$ bound the Lipschitz constant of $A$ on $\kappa/2$-admissible configurations. Then there is a forcing $f$ on $[0,h]$ with $\lVert f\rVert_\infty\le\eta(6h^{-2}+4h^{-1}+2L)$ whose forced solution from $(x_\ast,v_\ast)$ reaches $(x',v')$ at time $h$.

*Proof.* Let $e_x=x'-w_x(h)$, $e_v=v'-w_v(h)$, $\tau=s/h$, and let $q(s)=e_x(3\tau^2-2\tau^3)+e_vh(\tau^3-\tau^2)$ be the cubic Hermite polynomial with $q(0)=q'(0)=0$, $q(h)=e_x$, $q'(h)=e_v$. Put $\tilde x=w_x+q$ and $f=q''+A(w_x)-A(w_x+q)$. Then $\ddot{\tilde x}=A(w_x)+q''=A(\tilde x)+f$, and by uniqueness of Carathéodory solutions ($A$ is locally Lipschitz) $\tilde x$ is the forced solution. Here $|q''|\le6\eta/h^2+4\eta/h$ and $|q|\le2\eta$. The segment from $w_x$ to $w_x+q$ stays $\kappa/2$-admissible in position, so $\lVert A(w_x)-A(w_x+q)\rVert\le2L\eta$. ∎

**Theorem 1.3.** For every polynomial $p$, $\mathrm{RTB}_p\in\mathrm{SPACE}(O(n_b(N+p)))\cap\mathrm{TIME}(2^{O(N+p)})$.

*Proof.* Let $\kappa=\varepsilon=2^{-p}$. Masses lie in $[2^{-N},2^N]$ and $|x(0)|,|v(0)|,t_\ast\le2^N$.

*Local analytic control.* At a $\kappa$-admissible state $z$, every separation vector $r$ satisfies $|r|\ge\kappa$. On the complex polydisc of radius $\rho_0=\kappa/8$ around $z$, $(r+w)\cdot(r+w)$ stays within $|r|^2/2$ of $|r|^2$, so the vector field is holomorphic there and bounded by $M_0=2^{c(N+p)}$. By the Cauchy–Kovalevskaya majorant, the unforced solution from $z$ is holomorphic in $|t|<h_0=\rho_0/(cM_0)$ and stays in the polydisc. By Cauchy estimates, the order-3 Taylor polynomial at step $h\le h_0/2$ has error $\le2\rho_0(h/h_0)^4$. Also $L\le2^{c(N+p)}$.

*Parameters.* Let $T=2^{\lceil C(N+p)\rceil}$ and $h=t_\ast/T$, and set $\eta=\varepsilon h^2/(12+2L)$, so Lemma 1.2 gives forcing $\le\varepsilon$. For $C$ large, $2\rho_0(h/h_0)^4\le\eta/2$, since this needs only $h\le2^{-O(N+p)}$.

*Algorithm.* Set $z_0=$ the initial state. For $j<T$, let $z_{j+1}$ be the order-3 Taylor step from $z_j$, with all arithmetic rounded to a dyadic grid of mesh $\le\eta/4$. Finally compute $y\approx\lVert x_1-x_2\rVert$ at $z_T$ within $\eta$, and answer YES iff $y\ge(a+b)/2$.

*Correctness.* Induction claim: $z_j$ is the time-$jh$ state of a forced solution with $\lVert f\rVert_\infty\le\varepsilon$. This is trivial for $j=0$. Assume it for $j$ and extend that forcing by $0$ after $jh$. By the promise, the resulting forced solution, which after $jh$ is the unforced solution $w$ from $z_j$, is $\kappa$-admissible on $[jh,t_\ast]$. So $z_j$ is admissible, the Taylor bound applies, and $|z_{j+1}-w(h)|\le\eta$. Lemma 1.2 extends the forcing to $[jh,(j+1)h]$ with size $\le\varepsilon$, which proves the claim for $j+1$. At $j=T$, $z_T$ ends a forced solution, so the promise gives $d\le a$ or $d\ge b$. Since $b-a\ge a\ge2^{-p}>2\eta$, the midpoint test is correct.

*Resources.* Coordinates have magnitude $\le2^{O(N+p)}$ and are stored to $O(N+p)$ bits. The order-3 coefficients $A(x)$, $DA(x)v$ and $D^2A(x)[v,v]+DA(x)A(x)$ are closed-form expressions in $|r|^{-3},|r|^{-5},|r|^{-7}$, computable with one square root and $O(n_b^2)$ multiplications and divisions in linear space. The counter needs $O(N+p)$ bits. So the space is $O(n_b(N+p))$ and the time is $T\cdot\mathrm{poly}=2^{O(N+p)}$. ∎

*Remarks.* (i) No closeness of the pseudo-orbit to the true orbit is used, only that each computed state lies on *some* admissible forced trajectory. This is weaker than the shadowing-type robustness ($\mathrm{ROB}_p$) of the companion package ThreeBodyPredictionBetweenPSPACEAndEXP, and it is what the physical tracking argument actually delivers (Section 2). (ii) With $n_b$ part of the input, Theorem 1.3 is the robust counterpart of Reif–Tate's PSPACE-hardness for growing $n$: robust $n$-body prediction is in PSPACE for every $n_b\le N$.

## 2. Forced tracking for the instances of arXiv:2612.22767

Notation from arXiv:2612.22767: $n=n(\Phi)$, the grid $(\alpha,\beta,\gamma)$, $b=\lceil\log_2\alpha\rceil$, $\xi=2^{-bs_b}$, $H=2^{bs_b^2}$, $h,d,W,\mu$ from their eq. return-launch, and $P=\xi^{-C}$ with a fresh absolute $C$ at each use. Their quantifier convention is "$\forall C_1,\dots\ \exists C,n_0$". Masses are $\tilde m_3=1$, $\tilde m_1=H^{-6}$, $\tilde m_2=\mu+O(H^{-6})$ with $\mu\ge H^{-5}$, and $M=\tilde m_1+\tilde m_2$. Relative coordinates are $X_i=\tilde x_i-\tilde x_3$ and $g(x)=x/\lVert x\rVert^3$.

**Theorem 2.1 (forced tracking).** Let $f$ be measurable with $\lVert f\rVert_\infty\le H^{-7}$, and let the masses and the initial data be perturbed by at most $H^{-7}$ in every entry. Then the solution of the forced system exists on $[0,t_\ast]$, and it satisfies the conclusions of Lemmas cl:return-terminal, cl:return-clear and cl:return-distance of arXiv:2612.22767, with the same constants. In particular, after their rescaling by $s$, $V(\Phi)=0\Rightarrow d\le8\cdot2^{-2n}$ and $V(\Phi)=1\Rightarrow d\ge26\cdot2^{3n}$. All separations are $\ge H^{-C_0}$ and all speeds are $\le H^{C_0}$ on $[0,t_\ast]$, for an absolute $C_0$. The same holds for the fixed-time instances of their Lemma physical-instances.

*Proof.* With forcing, the relative equation (their eq. relative-force) becomes
$$\ddot X_i+g(X_i)=(-1)^i\tilde m_{3-i}g(X_1-X_2)-\tilde m_ig(X_i)-\tilde m_{3-i}g(X_{3-i})+\varphi_i,\qquad\lVert\varphi_i\rVert\le\varepsilon_0:=2H^{-7}+PH^{-7},$$
where $\varphi_i=f_i-f_3$, plus the mass perturbation $\delta m\cdot g(\cdot)$, which is $\le PH^{-7}$ on the region where their segment bounds give $\lVert X_i\rVert\ge h^2/20$ and $\lVert X_1-X_2\rVert\ge1/P$ away from passages. Since $\varepsilon_0\le\tilde m_1\le M\le2\mu$, it suffices to check that at every use of the equations of motion the paper's bound contains an additive term that dominates $\varepsilon_0$ times the relevant window length. The source invokes the dynamics only through eq. motion, eq. relative-force and its restatement eq. retrograde-force, and through derivatives along the actual trajectory computed from them. The table lists every such invocation, grouped. All other steps concern Kepler flows ($y_i$, $Y_i$, $\phi_\tau$), orbital elements as functions of a state, or arithmetic of the reduction, which does not depend on $f$.

| Use in arXiv:2612.22767 | Paper's bound | Forced addition | Absorbed because |
|---|---|---|---|
| U1. $[0,a_0]$: first-opposition tracking and eq. launch-invariant | $\lVert\ddot X_i+g(X_i)\rVert\le PM$ | $+\varepsilon_0$ | $\varepsilon_0\le M$ |
| U2. Passage lemma cl:orb-passage, eq. stopped-passage-force | $\le PM(1+\lVert Y_1-Y_2\rVert^{-2})$ | $+\varepsilon_0$ | $\varepsilon_0\le M$; then Claim stopped-state and the stopping argument are unchanged |
| U3. Passage lemma, identity before eq. orb-impulse | error $P(1+\lvert\log\lvert D\rvert\rvert)(M+M^2/D^2)$ | $+\int\nabla_vf\cdot\varphi_i\le P\varepsilon_0(s_{\rm out}-s_{\rm in})\le P\varepsilon_0$ | the $PM$ term |
| U4. eq. local-force and Claim half-energy | $P(\lvert\kappa-1-\tilde m_i\rvert+\tilde m_{3-i}(1+\cdots))$ | $+\varepsilon_0$ | $\tilde m_{3-i}\ge\tilde m_1=H^{-6}\ge\varepsilon_0$ |
| U5. eq. prefix-force (Lemma cl:orb-prefix) | $\int_0^{a_q}\lVert\ddot X_i+g\rVert\le PM(1+\sum_j(1+\lvert D_j\rvert^{-1}))\le PH^{-2}$ | $+\varepsilon_0a_q\le\varepsilon_0PBH$ | $\le PH^{-5}$ |
| U6. Claim restart-states, scaled eq. after scaled-exit-time, eq. restart-scaled-energy, the $J$-set work bound (Lemma cl:passage-increment-error) | $PM$; $64M(1+(\eta+\lvert\tau\rvert)^{-2})$; $\int_J\lvert\dot E\rvert\le PM$ | scaled forcing $h^4\varepsilon_0$; work $\le P\varepsilon_0$ | $\le M$ terms already present |
| U7. eq. retrograde-force (Lemmas energy-moments, phase-taylor-integral, retrograde); there $h_X=\dot F-\nu(E)+w\nu'(E(0))\dot E$ is defined through derivatives, so the forcing enters it pointwise as $\le P\varepsilon_0(1+t_0)$ | $\sum_j\lvert E_i(a_{j+1})-E_i(a_j)\rvert\le P\tilde m_{3-i}H$; $\int\lvert\dot F_2-\nu_2\rvert\le P\tilde m_1H^2$ | $\le P\varepsilon_0a_q\le PH^{-5}$ | $\tilde m_1H=H^{-5}$ |
| U8. eq. phase-work-pointwise (Lemmas cl:orb-phase, cl:far-phase-error) | $\lvert\dot E\rvert\le P\mu(1+(\lvert D_j\rvert+\lvert t-\tau_j\rvert)^{-2})$ | $+P\varepsilon_0$ | $\varepsilon_0\le\mu$; the weighted phase integral gains $\le t_0^2P\varepsilon_0\le PH^{-5}$, below their $PH^{-18/5}$ |
| U9. eq. physical-momentum (Lemma physical-instances) | $\lVert\dot{\tilde x}_3\rVert\le8M/h$ | $+3\varepsilon_0t_\ast\le H^{-4}$ | $\le1/h$ still |
| U10. Claim collision-continuation | maximal solutions | same for bounded measurable forcing | Carathéodory theory |

Perturbing the initial data by $\delta\le H^{-7}$ adds $\delta$ to their rounding error $\sqrt2H^{-6}$ in Claim initial-state and eq. rounded-launch-energy, and $P\delta\le PH^{-7}$ to Claim first-ray-values (budget $PH^{-4}$). Perturbing the masses by $\le H^{-7}$ is the forcing $\delta m_jg(\cdot)$ in the U-rows (including $\lvert\kappa-1-\tilde m_i\rvert$ in U4), plus relative changes $\le H^{-1}$ in $\tilde m_1,\tilde m_2,M$. These enter the paper only through the bounds $\tilde m_1\le H^{-6}$, $\lvert M-\mu\rvert\le2\mu/H$, which survive with $2$ in place of $1$.

In each row the forced bound has the paper's form with $P$ replaced by $2P$, so every downstream claim holds with a larger absolute constant $C$ in $P=\xi^{-C}$. That is exactly what their quantifier convention allows. The bootstrap/stopping arguments (eq. prefix-stop, eq. passage-stopping-sup, eq. scaled-exit-time) only use these bounds and continuity, which forced solutions have. The quantities computed by the reduction (grid, launch, $t_\ast$, $s$) do not depend on $f$. Clearance and speeds: Lemma cl:return-clear and eq. passage-state give $\lVert X_i\rVert\ge h^2/20-PH^{-2}$ and $\lVert X_1-X_2\rVert\ge\min(1,\lvert D_j\rvert)/(2P)\ge W\xi2^{-12n-2}/P$, with $W\ge H^{-3}h^{-2}/40$ and $h,\xi\ge H^{-1}$, while eq. prefix-state and eq. physical-third-speed give speeds $\le5/h$. ∎

*Scaling.* By their Claim newton-rescaling, $y(t)=ax(bt)$ solves the forced system with forcing $ab^2f(bt)$. For $(a,b)=(s,1)$ with $s\ge H^{-6}$ (from eq. output-length with $\tilde m_2\le1$, $B<2H$, $\gamma<H$, $\xi\ge H^{-1}$ and $2^{9n}<H^{1/2}$), the final instance tolerates forcing and data perturbations $\ge H^{-13}$; data perturbations scale by $s$ and $s^3$ in the same way. For the fixed-time rescaling $(10^9/(16H^3),t_\ast/10^9)$ with $t_\ast\ge H$ (their $t_0/(BH)=2\pi+o(1)$), the tolerance is $\ge H^{-9}$. Since $m_3/m_1=H^6$ is a ratio of two entries, $N\ge6\log_2H$, so $H^{-13}\ge2^{-3N}$ and $H^{-C_0}\ge2^{-C_0N/6}$.

## 3. PSPACE-completeness and consequences

**Theorem 3.1.** There is an absolute $C$ such that $\mathrm{RTB}_{CN}$ is PSPACE-complete. Hardness holds for planar three-body instances with $t_\ast=10^9$, separations $<1$ AU and speeds $\le5/64$ AU/yr, and with gap $b/a\ge2^{N^{1/2-o(1)}}$ (Theorem 4.1).

*Proof.* Membership is Theorem 1.3. For hardness, map $\Phi$ to the instance of arXiv:2612.22767 with $a=8\cdot2^{-2n}$ and $b=26\cdot2^{3n}$, or with $(16r\,2^{-2n},26r\,2^{3n})$ at fixed time. By Theorem 2.1 and the scaling paragraph, it is a $(2^{-CN},2^{-CN})$-robust instance of the correct type, and $a\ge2^{-N}$. ∎

This settles, in the verdict form, the robustness conjecture D′ of the companion package ThreeBodyPredictionBetweenPSPACEAndEXP, and open question 1 of DeflectionGatesSolvableGateLawAndRobustPSPACECeiling. The physical layer attains the robust PSPACE ceiling, as its abstract gate layer already does.

**Corollary 3.2 (fixed $n\ge4$).** For each fixed $n\ge4$, the $n$-body gap problem (promised, planar, rational) is PSPACE-hard, robustly.

*Proof.* Work in the unrescaled frame, where $\lVert X_i\rVert\le3$ and $t_\ast\le H^2$. Add bodies $4,\dots,n$ of mass $1$ at rest at mutual distances $\ge R=H^{6}$ and at distance $\ge R$ from the triple. Over $[0,t_\ast]$ every added body moves by $\le t_\ast^2n/R^2\le H^{-7}$, so nothing collides. The added bodies exert on bodies $1,2,3$ accelerations whose differences, which are the only terms entering $\ddot X_i$, are tidal: $\le2(n-3)\lVert X_i\rVert/R^3\cdot O(1)\le H^{-17}$. Theorem 2.1 applies, and the rescalings act on all bodies alike. ∎

**Corollary 3.3 (model robustness).** Let $A'$ be any (possibly velocity-dependent) force law with $\lVert A'(x,v)-A(x)\rVert\le2^{-CN}$ on $2^{-CN}$-admissible states. Examples: Plummer softening with length $\le2^{-CN}$; first post-Newtonian terms with $c\ge2^{CN}$; a Yukawa factor with range $\ge2^{CN}$; a uniform or tidal external field of size $\le2^{-CN}$. Then the gap problem for $A'$ on the same instances is PSPACE-hard.

*Proof.* Let $t_1$ be the first time the $A'$-trajectory leaves the admissible set. On $[0,t_1)$ it is a forced Newtonian trajectory with $f=A'-A$, so by Theorem 2.1 it is $2^{-C_0N/6}$-admissible with margin on $[0,t_\ast]$, and $t_1>t_\ast$. ∎

**Corollary 3.4 (open sets; smoothed hardness).** Every rational instance whose masses, positions and velocities are within $2^{-CN}$ of a hard instance is promised and has the same answer. Suppose an algorithm, for every instance, answers correctly with probability $\ge2/3$ when the input entries are perturbed independently and uniformly on a $2^{-C'N}$-grid within radius $\sigma=2^{-CN}$. Then $\mathrm{PSPACE}\subseteq\mathrm{BPP}$. *Proof.* Theorem 2.1 with data perturbations. Run the algorithm on the reduction's instance with fresh noise. ∎

So smoothed analysis cannot rescue three-body prediction below perturbation size $2^{-\Theta(N)}$. With polynomial padding of the encoding, the same holds at $\sigma=2^{-N^{a}}$ for every fixed $a>0$. Whether $\sigma=1/\mathrm{poly}(N)$ makes the problem easy, in the spirit of the average-case results of Kawamura–Thies–Ziegler for the restricted problem, is open.

**Corollary 3.5.** The instance family of arXiv:2612.22767 (both encodings) is decidable in $\mathrm{SPACE}(O(N))$ and time $2^{O(N)}$. So the paper's Theorem 1 is tight on its own instances: PSPACE-hard and in PSPACE.

## 4. The gap exponent: every $\delta<1/2$, and why not more with this grid

**Theorem 4.1.** Outputting a $2^{\psi(N)}$-approximation, with $\psi(N)=c\sqrt N/(\log N\,\log\log N\,\log^\ast N)$, is PSPACE-hard on promised (and on robust) planar three-body instances, also with $t_\ast=10^9$. Hence every $\delta<1/2$ works in Theorem 1 of arXiv:2612.22767.

*Proof.* Let $s=|\Phi|$, take $K\ge\max(s^2,n_0)$, and put $\Phi_K=\exists X_J\,\Phi$ with $J=2^{\lceil K/2\rceil}$ (a vacuous quantifier; if the grammar of their Definition def:qbf requires the variable to occur, use $\exists X_J\,(\Phi\land(X_J\lor\neg X_J))$, which changes only the constants). Then $V(\Phi_K)=V(\Phi)$ and $K\le n(\Phi_K)\le K+s+10$, because the index $J$ costs $\approx2\log_2J$ bits in their encoding. Apply the construction of arXiv:2612.22767 verbatim to $\Phi_K$, with $n=n(\Phi_K)$. It is stated and proved for every closed formula. The only change is to replace their Lemma bit-arithmetic, which uses $O(d^2)$-gate circuits for $xy$, $\lfloor x/y\rfloor$ and $\lfloor\sqrt x\rfloor$, by $O(d\log d\log\log d)$-gate circuits: Schönhage–Strassen multiplication, and Newton iteration for division and square root at cost $O(M(d))$. These are uniformly constructible in polynomial time. Every later use of that lemma needs only the existence of polynomial-size circuits.

Count gates in their Lemma cl:grid-circuit. The data width is $p=35n+\lceil\log_2(6(m+1))\rceil=\Theta(K)$. The $H_i$-circuit (a shift by $L=2^{2p-21n}$, one division by $m+1$, one square root, selections) uses $O(K\log K\log\log K)$ gates. The word circuit of their Lemma lm:word uses $O(\#\text{nodes}\cdot\log m)=O(s^2)\le O(K)$ gates, because $\Phi_K$ has $s+1$ nodes and $m<2^{O(s)}$. So $g=O(K\log K\log\log K)$. In their Claim cl:grid-modulus, $\log_2D\le p+2g+O(\log g)$ and $\log_2\alpha\le4(r+\log_2D+1)^2=O(K^2\log^2K(\log\log K)^2)$. With $\log_2H=bs_b^2$, $s_b\le\log^\ast b+1$ (Section 5) and their Lemma launch-encoding, $N=O(K^2\log^2K(\log\log K)^2(\log^\ast K)^2)$. Their Lemma est:return (quantitative form) gives $d\le8\cdot2^{-2n}$ versus $d\ge26\cdot2^{3n}$ with $n\ge K$. As in the companion package (Theorem A there), every factor $\le2^{2K}$ separates the two cases. Inverting the bound on $N$ gives $K\ge2\psi(N)$. Robustness and fixed time follow from Sections 2–3, since Theorem 2.1 used nothing about the size of the grid. ∎

**Obstruction 4.2 (the $1/2$ barrier of the quadratic-residue grid).** In their Lemma cl:grid-integer-output, $\alpha=\prod_{j=1}^{v+g+1}Q_j$ with every $Q_j>3D$ (eq. grid-reciprocal) and $D>2^{p+1}$. The circuit has $v\ge p+2$ wires. So $\log_2\alpha>(p+1)^2$, and $N\ge\log_2H\ge\log_2\alpha>p^2$. The terminal separation of Lemma lm:terminal is a signal of size $2^{-7n}$ cancelled down to a residual that must dominate the per-step clock errors. Those errors are genuinely present and not merely bounds: the realised clock values $\omega(\ell_i-\ell_0)$ are fixed by the $p$-bit data $H_i$ through $|\sigma(i)\cdot c/(3\gamma)-(H_i+1/2)2^{-p}|<2^{-p-1}$. That is a quantisation with spacing $\asymp(m+1)2^{21n-p}$ in clock units (eq. grid-normalized-root, eq. grid-order-error), while the targets $\zeta_i$ are irrational combinations of $\sqrt{1+\theta^{\pm1}}$. So the certified gap exponent is at most $p-28n\le p$. Therefore any instantiation of this architecture certifies a gap of at most $2^{\sqrt N}$, that is, $\delta\le1/2$. To go beyond, one needs an encounter-selection mechanism whose arithmetic precision is linear, not quadratic, in the number of sign variables. Theorem 2.1 shows that the dynamical tracking error ($\sqrt\xi=2^{-\Omega(N/(\log^\ast N)^2)}$) is not the bottleneck.

## 5. Encoding length: $s_b=\log^\ast b$

In arXiv:2612.22767, $s_b$ counts iterations of $v\mapsto\lceil\log_2v\rceil$ from $b$ to $1$. Their eq. iteration-cutoff states $s_b\le j+1\iff b\le\exp_2^{\circ(j+1)}(1)$, so $s_b=\log^\ast b$ up to $\pm1$. Their bound uses only $s_b\le\lceil\log_2b\rceil$. Hence $\log_2H=bs_b^2=\Theta(n^4(\log^\ast n)^2)$ in the original construction, and the exponent of Theorem A of the companion package ThreeBodyPredictionBetweenPSPACEAndEXP improves to $c\,N^{1/4}/\log^\ast N$. The quantitative form needs $s_b$ larger than fixed constants, which requires $n_0$ of tower size. This affects only the threshold $n_0$, which the paper leaves unspecified beyond $n_0\ge3120$.

## 6. EXP-hardness: a dichotomy

Let $\mathrm{QPROM}_q$ be the clearance-promised problem of the companion package (separations $\ge2^{-q(N)}$ on $[0,t_\ast]$), which is in EXP there.

**Theorem 6.1.** (i) $\mathrm{RTB}_p$ is EXP-hard under polynomial-time many-one reductions iff $\mathrm{EXP}=\mathrm{PSPACE}$. (ii) If $\mathrm{EXP}\ne\mathrm{PSPACE}$ and $R$ is a polynomial-time reduction from an EXP-complete language to the gap problem on $\mathrm{QPROM}_q$, then for every polynomial $r$ some output of $R$ is not a $(2^{-r},2^{-r})$-robust instance.

*Proof.* (i) Theorem 1.3 and Theorem 3.1. (ii) Otherwise $R$ reduces the language to $\mathrm{RTB}_r\in\mathrm{PSPACE}$. ∎

So an EXP-hard three-body family must store information in super-polynomially many bits of the state, with sensitivity $2^{-N^{\omega(1)}}$, as Moore's generalized shifts do for piecewise-affine maps, where binary-time prediction is EXP-complete. The paper's deflection mechanism and every tracking proof of its kind (a priori bounds with polynomial slack) cannot do this. Three-body dynamics has horseshoes (Alekseev, Moser), but no controllable generalized-shift embedding with rational data is known. Whether $\mathrm{QPROM}_{O(N)}$ is EXP-complete is open.

## 7. Space: the $N^{1/8-\varepsilon}$ bound reduced to the launch map

TQBF $\notin\mathrm{SPACE}(m^{1/2-\varepsilon})$ by the space hierarchy theorem and the $O(S^2\log S)$-size formulas for space-$S$ machines. The composed reduction has $N=\tilde O(m^4)$. So if it is computable in space $m^{\sigma}$ with $\sigma<1/2$ (bits recomputed on demand), the gap problem and $\mathrm{RTB}_{CN}$ are $\notin\mathrm{SPACE}(N^{1/8-\varepsilon})$ unconditionally. With Theorem 1.3 this places the space complexity of robust prediction between $N^{1/8-\varepsilon}$ and $O(N)$.

**Proposition 7.1.** The parts $\Phi\mapsto(n,m,\text{word circuit})$, $\lambda$ and $T_{\rm grid}$ of arXiv:2612.22767 are computable in logarithmic space, after two harmless changes.

*Proof sketch.* Word lengths are sums over root-to-leaf paths of products of bounded multiplicities, so they are iterated addition and multiplication. The circuit is produced by a logspace traversal. $\lambda$ needs $\lceil2^{7n}(1+1/\theta)^2\rceil$: approximate the fixed algebraic number to $7n+O(1)$ bits in uniform $\mathrm{TC}^0$ (Jeřábek's root finding), then fix the last unit with their exact sign test eq. lambda-search. **Change 1:** this replaces their $7n$-step bisection. The nine constants $A_c$ are found the same way. Primes up to $O(g\log g)$ come from trial division. Each $Q_j$ is the smallest power of $q_j$ exceeding $3(v+g+1)Dq_j^{-1}$. **Change 2:** drop their sequential step 2, since eq. grid-reciprocal already holds after step 1. Then $\alpha=\prod Q_j$, $c_j$, $\gamma$ and $\beta$ use iterated multiplication and division, which is in $\mathrm{TC}^0\subseteq\mathrm L$ (Hesse–Allender–Barrington). The wire values $\sigma(i)$ for a given $i$ are intermediate values of explicit division and square-root recurrences. Each is a fixed arithmetic expression in $i$ and in prefixes of the final quotient or root, so it is in $\mathrm{TC}^0$. ∎

**Open hypothesis.** $T_{\rm return}$ is computable in space $N^{o(1)}$. Its ingredients are: the root $h$ of a degree-6 polynomial with large coefficients (uniform $\mathrm{TC}^0$, Jeřábek); the Kepler data of their Lemma rounded-launch, which needs Kepler-equation inversion near $e\approx1$ (Newton iteration from a certified start, in $\mathrm{NC}$, if a start with quadratic convergence is supplied); and the time $t_\ast$ of Lemma cl:orb-time, which needs panel quadrature of polynomially many pieces, real roots of polynomial-degree polynomials (NC by Ben-Or–Feig–Kozen–Tiwari and Neff), and fixed-dimension elimination (NC). Each piece has an NC algorithm in the literature, and robustness (Theorem 2.1) means only $2^{-CN}$ accuracy is needed. Writing out uniform circuits that meet the paper's exact accuracy bookkeeping has not been done here. Hence item 8 is CONDITIONAL.

## Open questions

1. Is the $2^{N^{1-\varepsilon}}$-gap problem PSPACE-hard, even robustly? Obstruction 4.2 says a different encounter-selection mechanism is needed, with linear-precision arithmetic.
2. Is $\mathrm{QPROM}_{O(N)}$ (clearance promise only) EXP-hard? By Theorem 6.1 this needs super-polynomially sensitive three-body families, for example a controllable generalized-shift embedding in a horseshoe.
3. Complete the NC implementation of $T_{\rm return}$. This would make $\notin\mathrm{SPACE}(N^{1/8-\varepsilon})$ unconditional.
4. Shadowing form: do pseudo-orbits of the hard instances stay $2^{-\mathrm{poly}}$-close to the true orbit? A first-order estimate suggests yes. The linearised loop gain per selected encounter (gap to kick energy to phase to gap) is $2^{O(b)}/(\xi H^2)\ll1$, so the variational growth is that of Kepler shear times the bounded gate products. This is not needed for Theorem 3.1.
5. Smoothed complexity at $\sigma=1/\mathrm{poly}(N)$: easy or hard?
6. Bounded mass ratio: Theorem 2.1 uses $\varepsilon_0\le\tilde m_1=H^{-6}$. Is there a robust hard family with $m_3/m_1\le\mathrm{poly}(N)$?

## Notes on the companion packages

- ThreeBodyPredictionBetweenPSPACEAndEXP, fact (L4): the quoted per-step error "$O(\rho+2^{-2n^2})$ over at most $4\cdot2^{k_0n}$ encounter steps" comes from a commented-out, superseded draft in the arXiv source (lines marked `%`). In the live text, the bookkeeping is Lemma th:word with per-step tolerance $\lVert\epsilon_j\rVert_\infty\le3\cdot2^{-14n}$ and Claim terminal-step. The conclusion drawn there (additive, non-compounding errors) is unaffected.
- The same package, Conjecture D′, is proved here in the verdict form (Theorem 3.1). The shadowing form remains open question 4 above.

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026): the reduction, the encounter grid, the tracking lemmas (cl:orb-passage, cl:orb-prefix, lm:between-cuts, cl:orb-work, cl:orb-phase, cl:return-terminal, cl:return-clear, cl:return-distance), Lemma physical-instances and Theorem 1. Every hardness statement here uses their construction.
- J. Reif and S. Tate, *The complexity of N-body simulation* (ICALP 1993): PSPACE-hardness for growing $n$.
- A. Schönhage and V. Strassen (1971), integer multiplication; H. Alt (1979), square rooting as hard as multiplication; I. Wegener, *The Complexity of Boolean Functions* (1987): quasi-linear arithmetic circuits.
- W. Hesse, E. Allender and D. A. M. Barrington (2002): division and iterated multiplication in uniform $\mathrm{TC}^0$. E. Jeřábek, *Root finding with threshold circuits*, TCS 462 (2012). M. Ben-Or, E. Feig, D. Kozen and P. Tiwari (1988); C. A. Neff (1994): polynomial roots in NC.
- C. Moore, *Unpredictability and undecidability in dynamical systems* (PRL 1990): generalized shifts. V. M. Alekseev; J. Moser, *Stable and Random Motions* (1973): symbolic dynamics in the three-body problem.
- A. Kawamura, H. Thies and M. Ziegler: average-case polynomial-time prediction for the restricted problem. D. Spielman and S.-H. Teng: smoothed analysis.
- Space hierarchy theorem; the TQBF reduction as in Sipser's textbook. Cauchy–Kovalevskaya majorants and Cauchy estimates, as in Müller (1987) and Pouly–Graça (TCS 2016).
- Companion packages: ThreeBodyPredictionBetweenPSPACEAndEXP, DeflectionGatesSolvableGateLawAndRobustPSPACECeiling.
