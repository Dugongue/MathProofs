# Three-Body Prediction between PSPACE and EXP

Status: Informal, for review.

## Summary

Doron-Arad and Mossel (arXiv:2612.22767) prove that approximating the distance between two of three Newtonian bodies at a prescribed time, within a factor $2^{|I|^{\delta}}$, is PSPACE-hard ($\delta = 1/5$ in their proof). This note places the problem from the other side and sharpens the hardness side. (1) The hardness exponent improves, from their own lemmas and with no new dynamics, to any $\delta < 1/4$. More precisely, the factor is $2^{c\,|I|^{1/4}/\sqrt{\log |I|}}$, and the two-sided absolute version improves in the same way. (2) Under a quantitative non-collision promise (pairwise separations $\ge 2^{-p(|I|)}$), the problem is in EXP. The paper's own hard instances satisfy this promise with $p$ linear, so the promised problem lies between PSPACE-hard and EXP. (3) A "Taylor budget" dichotomy: with a polynomial budget the problem is in P, and with a quasi-polynomial budget it is in quasi-polynomial time. Hardness therefore lives only at exponential dynamical length. (4) A shadowing-robust version is in PSPACE. We conjecture, with evidence from the paper's additive error bookkeeping, that the hard instances are robust, which would make the robust version PSPACE-complete. (5) For the problem as literally stated (qualitative collision-freeness only), no upper bound is known. Any upper bound is controlled by a purely dynamical quantity, a near-collision Liouville function $\Sigma(N)$, and any algorithm's running time is bounded below by it through output length. (6) Fine-grained: the refutation of ETH voids the natural $2^{\Omega(|I|^{1/4}/\mathrm{polylog})}$ conditional lower bound. The quantified analogue (linear-size QBF-ETH), which that refutation does not touch, restores it. (7) An unconditional space lower bound $\notin \mathrm{SPACE}(|I|^{1/8-\varepsilon})$ holds, conditional only on a low-space implementation of the paper's reduction. (8) A Gurevich-type obstruction: three-body prediction on any flat (for example uniform-bit) distribution is not complete for distributional PSPACE unless $\mathrm{ESPACE} \subseteq \mathrm{EXP}$. The paper's hard distribution is necessarily non-flat.

## Results

| # | Statement | Status |
|---|-----------|--------|
| A | Gap factor $\rho(N) = 2^{2(N/C)^{1/4}/\sqrt{1+\log_2 N}}$ is PSPACE-hard; hence every $\delta<1/4$. Two-sided: distinguishing $d<2^{-\rho'}$ from $d>2^{\rho'}$ with the same exponent; fixed $t_\ast=10^9$ too | PROVED MODULO Lemma est:return / Lemma physical-instances of arXiv:2612.22767 |
| B | Under the promise "separations $\ge 2^{-p(N)}$ on $[0,t_\ast]$", a 2-approximation is computable in time $2^{O(N+p(N))}$; the gap problem is in EXP | PROVED (standard Cauchy–Taylor estimates) |
| B′ | The paper's hard instances satisfy this promise with $p = O(N)$; so the hardness of Thm 1 holds inside an EXP-solvable promise problem | PROVED MODULO inspection of the paper's clearance bounds |
| C | Taylor-budget dichotomy: with budget $T\le \mathrm{poly}(N)$ (resp. $2^{\mathrm{polylog} N}$) the problem is in P (resp. quasi-P). Hence PSPACE-hard instances must have $\log T \ge N^{\Omega(1)}$ unless $\mathrm{PSPACE}\subseteq\mathrm{QP}$ | PROVED |
| D | The shadowing-robust promise version $\mathrm{ROB}_p$ is in PSPACE | PROVED |
| D′ | The paper's instances are robust for a polynomial $p$, so $\mathrm{ROB}$-gap is PSPACE-complete | CONJECTURE (evidence given) |
| E | Literal problem: running time $\ge \Lambda(N)-N^{\delta}$ (output length), and time $2^{O(N+\Sigma(N))}$ suffices, with $\Lambda \le O(N+\Sigma)$; bounding $\Sigma(N)$ is open | PROVED (both directions); bound on $\Sigma$ OPEN |
| F | If the reduction runs in space $m^{\sigma}$ with $\sigma<1/2$, then the gap problem $\notin\mathrm{SPACE}(N^{1/8-\varepsilon})$ unconditionally | PROVED MODULO low-space implementability (not verified) |
| G | Under ETH the gap problem would need $2^{\Omega(N^{1/4}/\log^{3/2}N)}$ time; ETH is false, so this route is void. Under linear-size QBF-ETH (untouched by the ETH refutation) the same bound holds; under Weak ETH, $2^{N^{1/4-\varepsilon}}$ | PROVED (conditional transfers, hypotheses labelled) |
| H | A flat distribution on promised instances cannot be DistPSPACE-complete under dominating reductions unless $\mathrm{ESPACE}\subseteq\mathrm{EXP}$ | PROVED (Gurevich-style argument) |

Throughout, $N = |I|$ is the bit length of the instance and $d(I)=\|x_1(t_\ast)-x_2(t_\ast)\|_2$. "Promised" means collision-free on $[0,t_\ast]$ as in Definition def:body of arXiv:2612.22767. P vs PSPACE and P vs NP are open, and nothing here assumes otherwise.

## The facts used from arXiv:2612.22767

- (L1) Lemma est:return. For a closed quantified Boolean formula $\Phi$ with $n=n(\Phi)=\max(|\Phi|,n_0)$, a polynomial-time map produces a promised instance $I$ of $O(n^4\log_2^2(2n))$ bits. If $\Phi$ is false then $d(I)\le 8\cdot 2^{-2n}$, and if $\Phi$ is true then $d(I)\ge 26\cdot 2^{3n}$ (constants $c_0=8$, $c_1=26$ from their Appendix).
- (L2) Lemma physical-instances. The same with $t_\ast=10^9$ fixed, a threshold $r=2^j$, gap $D/r<16\cdot2^{-2n}$ versus $D/r\ge 26\cdot 2^{3n}$, separations $<1$ and speeds $\le 5/64$, and $m_3/m_1\ge 2^{|\Phi|}$.
- (L3) In the instances, $\log_2 H>21n$ and every entry has $O(\log H)$ bits, so $N=\Theta(\log H)$ up to the constant number of entries. The positions satisfy $\|X_i\|\le 3$ and the speeds $\|\dot X_i\|\le 4/h$. The horizon is $t_\ast<H^2$, and terminal passages keep clearance $|D_j|\ge W\xi\,2^{-12n-1}$ (their Lemma return-clear), with $h,W,\xi$ all of the form $H^{-O(1)}$.
- (L4) Their tracking argument adds per-step absolute errors $O(\rho+2^{-2n^2})$ over at most $4\cdot2^{k_0 n}$ encounter steps (correction: this per-step quote comes from commented-out, superseded text of the source; the live bookkeeping is Lemma th:word with tolerance $3\cdot2^{-14n}$ plus Claim terminal-step, and the conclusion drawn here still holds), and their grid recurrence tolerates perturbations $\|\epsilon_j\|_\infty\le 3\cdot 2^{-14n}$ at each step (their Lemma terminal and its perturbed recurrence).

## A. The hardness exponent is $1/4$, not $1/5$

**Theorem A.** There is a constant $C$ with the following property. Put $\psi(N)=(N/C)^{1/4}/\sqrt{1+\log_2 N}$. Then outputting a $2^{2\psi(N)}$-approximation to $d(I)$ for promised instances is PSPACE-hard. In particular, every $\delta<1/4$ works in the paper's Theorem 1. It is also PSPACE-hard to distinguish $d(I)<2^{-2\psi(N)}$ from $d(I)>2^{2\psi(N)}$. Both statements hold with $t_\ast=10^9$ fixed.

*Proof.* By (L1), $N\le C n^4\log_2^2(2n)$. Since $m_3/m_1\ge 2^n$, some entry has at least $n$ bits, so $N\ge n$ and $\log_2(2n)\le 1+\log_2 N$. Therefore $N^{1/4}\le C^{1/4}n\sqrt{\log_2(2n)}$, that is, $\psi(N)\le n$. Let $\rho=2^{2\psi(N)}\le 2^{2n}$ and let $y$ be any $\rho$-approximation. If $\Phi$ is false, $y\le\rho\cdot 8\cdot 2^{-2n}\le 8$. If $\Phi$ is true, $y\ge 26\cdot 2^{3n}/\rho\ge 26\cdot 2^{n}>8$. So $[y>8]=V(\Phi)$, and the threshold $8$ is rational, as the paper's definition of hardness allows. Since $2^{N^{\delta}}\le 2^{2\psi(N)}$ for $\delta<1/4$ and all large $N$, with finitely many small cases hard-wired, every $\delta<1/4$ works.

Two-sided version. Newtonian scaling $x\mapsto sx$, $v\mapsto sv$, $m\mapsto s^3m$ with $t$ unchanged maps solutions to solutions. Take $s=2^{-\lceil n/2\rceil-3}$. False formulas give $d\le 8\cdot2^{-2n}s\le 2^{-5n/2}$, and true formulas give $d\ge 26\cdot 2^{3n}s\ge 26\cdot 2^{5n/2-4}>2^{5n/2}$. Rescaling adds $O(n)$ bits to each of the constant number of entries, so after enlarging $C$ we still have $2\psi(N)\le 2n<5n/2$. The fixed-time statement uses (L2) in the same way. If $\Phi$ is false, $y\le 2^{2n}D<16r$. If $\Phi$ is true, $y\ge 2^{-2n}D\ge 26\cdot2^{n}r>16r$. So the rational threshold $16r$ decides. ∎

*Remark (what limits the exponent).* The exponent is (gap exponent $\approx 5n$) divided by (bits $N\approx\log H\approx n^4\log^2 n$). The precision parameter $\log H$ is the bottleneck. Pushing $\delta$ towards $1$ needs a construction whose working precision is $n^{1+o(1)}$ bits while still separating outcomes by $2^{\Omega(n)}$. Under the promise of Section B with $p=O(N)$, any factor $\rho\ge 2^{O(N)}$ is trivial: output $1$ after rescaling by the known range. So under that promise the hardness threshold lies between $2^{N^{1/4-o(1)}}$ and $2^{O(N)}$. Where it sits exactly is open.

## B. An EXP upper bound under a quantitative non-collision promise

**Definition.** For a polynomial $p$, $\mathrm{QPROM}_p$ is the three-body problem restricted to instances with $\min_{i<j}\|x_i(t)-x_j(t)\|\ge 2^{-p(N)}$ for all $t\in[0,t_\ast]$.

**Theorem B.** For $\mathrm{QPROM}_p$, a rational $y$ with $d/2\le y\le 2d$ (indeed $|y-d|\le 2^{-p-1}$) is computable in time $2^{O(N+p(N))}$. Hence every gap version is in EXP.

*Proof.* Every rational in $I$ has at most $N$ bits, so the masses lie in $[2^{-N},2^N]$, the initial data have norm at most $2^N$, and $t_\ast\le 2^N$.

*A priori bounds.* The energy $E=\sum_i m_i|v_i|^2/2-\sum_{i<j}m_im_j/|x_i-x_j|$ is conserved, and $E\le K(0)\le 2^{O(N)}$. Along the solution $U(t)=\sum m_im_j/|x_i-x_j|\le 3\cdot2^{2N+p}$, so the kinetic energy $K=E+U\le 2^{O(N)+p}$. This gives $|v_i(t)|\le V:=2^{O(N)+p}$ and $|x_i(t)|\le R:=2^N+t_\ast V$.

*Analyticity.* Write $z=(x,v)\in\mathbb R^{12}$ and $\dot z=F(z)$. Let $\sigma=2^{-p-4}$. For a complex perturbation $w$ of a separation vector $r$ with $|r|\ge 2^{-p}$ and $|w|\le 2\sigma$, we have $|(r+w)\cdot(r+w)-|r|^2|\le |r|^2/2$. So $((r+w)\cdot(r+w))^{-3/2}$ is analytic, with modulus at most $2^{3(p+1)}$. Hence $F$ is analytic on the complex polydisc $P(z,2\sigma)$ around every point $z$ of the true trajectory, with $|F|\le M:=2^{O(N)+3p}$ there.

*One step.* By the Cauchy–Kovalevskaya majorant estimate, for every $z'$ within $\sigma$ of the trajectory the solution from $z'$ is analytic in $|t|<h_0:=\sigma/(c M)$ (with $c$ absolute) and stays in $P(z,2\sigma)$. The Cauchy estimates then give: the order-$k$ Taylor polynomial at step $h=h_0/2$ has error $\le 4\sigma 2^{-k}$, and the time-$h$ flow map $\varphi_h$ has $\|D\varphi_h\|\le\Lambda_0$ (an absolute constant) on the $\sigma$-neighbourhood.

*Global error.* Use $T=\lceil t_\ast/h\rceil=2^{O(N+p)}$ steps of equal length $t_\ast/T$. If each computed step (truncation plus rounding) errs by at most $\varepsilon$, then by induction the computed point stays within $2\varepsilon\Lambda_0^{T}$ of the true trajectory, provided this is $\le\sigma$. Take $\varepsilon=2^{-p-5}\Lambda_0^{-T}$, that is, $b=O(T+p)=2^{O(N+p)}$ bits of precision and order $k=b+O(1)$.

*Cost.* Each step computes $k$ Taylor coefficients by the standard power-series recurrences: products, and $u\mapsto u^{-3/2}$ via $u\,(u^{-3/2})'=-\tfrac32 u^{-3/2}u'$. That is $O(k^2)$ operations on $b$-bit numbers per step, for a total of $T\cdot\mathrm{poly}(k,b)=2^{O(N+p)}$. Finally $|y-d|\le 2^{-p-1}\le d/2$, because $d\ge 2^{-p}$ by the promise. ∎

*Remarks.* (i) The precision $b$ is exponential because the worst-case amplification $\Lambda_0^T$ is doubly exponential. That is why this argument gives EXP and not PSPACE. (ii) The argument is the standard one behind Müller's and Pouly–Graça's complexity bounds for analytic and polynomial ODEs (time polynomial in the length of the solution curve). We have written it out so that it applies directly to the singular Newtonian field.

**Theorem B′.** The instances produced by the reduction of arXiv:2612.22767 satisfy $\mathrm{QPROM}_p$ with $p=O(N)$. Hence the gap problem of Theorem 1, and of Theorem A, is PSPACE-hard and in EXP on one and the same promise.

*Proof (modulo inspection).* By (L3) all separations on $[0,t_\ast]$ are at least $\min(W\xi\,2^{-12n-1},\ \text{body-3 pericentre}\asymp h^2)$, which is $H^{-O(1)}=2^{-O(N)}$. The fixed-time rescaling of (L2) multiplies lengths by $a=10^9/(16H^3)=2^{-O(N)}$. ∎

## C. The Taylor-budget dichotomy

Let $T(I)$ be the step count of the proof of Theorem B, computed from the data and $p$. The proof gives running time $\mathrm{poly}(N,p,T)$, because precision, order and step count are all $O(T+p+N)$.

**Theorem C.**
1. Instances given with $T(I)\le q(N)$ for a polynomial $q$: in P.
2. With $T(I)\le 2^{(\log N)^k}$: in $\mathrm{DTIME}(2^{\mathrm{polylog}N})$.
3. Hence, if Theorem 1 held for instances with quasi-polynomial Taylor budget, then $\mathrm{PSPACE}\subseteq\mathrm{QP}$. PSPACE-hardness therefore forces $\log T(I)\ge N^{\Omega(1)}$ on hard families, unless that collapse occurs.

*Proof.* Immediate from the cost bound. Note $T\ge t_\ast M/\sigma\ge 2^{p}$, so $p\le\log T$. ∎

This matches the paper's construction. Body 1 makes exponentially many revolutions and there are up to $4\cdot2^{k_0n}$ encounter steps, so $\log T=\Theta(n)$ up to polynomial factors. The fixed-time corollary does not change this: rescaling to $t_\ast=10^9$ moves the length into $M/\sigma$. The threshold is sharp in shape. Polynomial dynamical length is easy, quasi-polynomial is not PSPACE-hard unless $\mathrm{PSPACE}\subseteq\mathrm{QP}$, and exponential length is where the paper's hardness lives.

## D. A PSPACE version and a completeness conjecture

**Definition.** Fix a polynomial $p$, and let $h=t_\ast/T$ and $\varepsilon$-steps be as in Theorem B with $\eta=2^{-p(N)}$. An $\eta$-pseudo-orbit is a sequence $\tilde z_0=z(0)$ with $|\tilde z_{j+1}-\varphi_h(\tilde z_j)|\le\eta$. The instance is *$p$-robust* if every $\eta$-pseudo-orbit satisfies $|\tilde z_j-z(jh)|\le\min(\sigma,2^{-p-2})$ for all $j\le T$. $\mathrm{ROB}_p$ is the problem restricted to $p$-robust instances of $\mathrm{QPROM}_p$.

**Theorem D.** Every gap version of $\mathrm{ROB}_p$ is in PSPACE.

*Proof.* Iterate $\tilde z_{j+1}=\mathrm{round}(\mathrm{Taylor}_k(\tilde z_j))$ with order $k=O(p)$ and $O(N+p)$-bit rounding, so each step errs by at most $\eta$. This is legitimate because $\tilde z_j$ stays within $\sigma$ of the trajectory, by robustness and induction, so the analyticity bounds of Theorem B apply. The state $\tilde z_j$ needs $\mathrm{poly}(N)$ bits (magnitudes $\le 2^{\mathrm{poly}}$, precision $2^{-\mathrm{poly}}$), and the counter $j\le T=2^{\mathrm{poly}}$ needs $\mathrm{poly}$ bits. At the end, $|y-d|\le 2^{-p-1}$. ∎

**Conjecture D′.** There is a polynomial $p$ such that the instances of arXiv:2612.22767 are $p$-robust. Consequently the gap problem for $\mathrm{ROB}_p$ is PSPACE-complete.

*Update.* The follow-up package RobustThreeBodyPredictionIsPSPACEComplete proves a "same answer" form of this conjecture (robustness to forcing, mass and initial-data perturbations of size $2^{-O(N)}$, giving PSPACE-completeness of robust prediction), modulo the paper's tracking proofs. The shadowing form stated here remains open. That package also sharpens Theorem A to $N^{1/4}/\log^* N$ and the exponent to $\delta<1/2$.

*Evidence.* (L4): the paper's tracking analysis is error-correcting at the level of encounters. Per-step errors add, not multiply, over exponentially many steps. The grid recurrence tolerates perturbations of size $3\cdot2^{-14n}$ at every step, so any pseudo-orbit error that stays below $2^{-\mathrm{poly}(n)}$ at encounters is absorbed. Two things remain to check. First, the Kepler shear between encounters turns an energy error $e$ into a phase error growing linearly in time, so after $2^{O(n)}$ revolutions the accumulated error is at most $2^{O(n)}\cdot T\eta$; this is absorbed if $p$ exceeds the time exponent. Second, the near-encounter $1/r^3$ dynamics, with clearance $2^{-O(N)}$, must amplify by at most $2^{\mathrm{poly}}$ per encounter. If both hold, Theorem D and the paper's Theorem 1 combine to give PSPACE-completeness. This is the precise sense in which "the three-body problem is PSPACE-complete" can be true.

## E. The literal problem: upper bounds hinge on a near-collision Liouville function

For the problem as stated in arXiv:2612.22767 (qualitative promise only), define over promised instances with $|I|\le N$:
$$\Sigma(N)=\max\log_2\frac{1}{\min_{t\le t_\ast,i<j}|x_i(t)-x_j(t)|},\qquad \Lambda(N)=\max|\log_2 d(I)|.$$
Both are finite maxima over finitely many instances. $\Lambda$ is approximable from below by enumerating certified collision-free instances, and is not known to be computable.

**Theorem E.**
1. Any algorithm for the $2^{N^{\delta}}$-approximation runs in time at least $\Lambda(N)-N^{\delta}-1$ on some input of size $N$, because a binary rational within factor $2^{N^\delta}$ of $2^{\pm\Lambda}$ has at least that many bits.
2. $\Lambda(N)\le O(N+\Sigma(N))$, and the problem is solvable in time $2^{O(N+\Sigma(N))}$ (Theorem B with $p=\Sigma$; the algorithm needs any computable upper bound for $\Sigma$).

*Proof.* Item 1 is the output-length count. For item 2, $d\ge$ the minimum separation, so $\log(1/d)\le\Sigma$. Also $d\le 2R=2^{O(N+\Sigma)}$ by the a priori bounds of Theorem B with $p=\Sigma$. ∎

So the literal problem is in EXP if $\Sigma(N)$ is polynomially bounded, and it is not in FEXP if $\Lambda(N)\ge 2^{N^{\omega(1)}}$ infinitely often. Whether rational three-body data of $N$ bits can come within $2^{-2^{N}}$ of collision, or closer, without colliding is a purely dynamical, Liouville-type question. It is open. Chaotic amplification over horizons $t_\ast=2^{N}$ makes $\Sigma(N)=2^{\Theta(N)}$ plausible. Section B shows that hardness does not need any of this: the hard instances have $\Sigma=O(N)$.

## F. An unconditional space lower bound, modulo the reduction's space

**Lemma F1 (standard).** $\mathrm{TQBF}\notin\mathrm{SPACE}(m^{1/2-\varepsilon})$ for every $\varepsilon>0$.

*Proof.* The textbook reduction maps a language decided in space $S$ to formulas of size $O(S^2\log S)$, computable in logarithmic space: recursion depth $O(S)$ on reachability, with $O(S)$ new symbols per level. If TQBF were in $\mathrm{SPACE}(m^{1/2-\varepsilon})$, then $\mathrm{SPACE}(n^k)\subseteq\mathrm{SPACE}(n^{k(1-2\varepsilon)+o(1)})$, contradicting the space hierarchy theorem. ∎

**Theorem F.** Suppose the composed map $\Phi\mapsto I$ of arXiv:2612.22767 is computable in space $O(m^{\sigma})$ with $\sigma<1/2$, where $m=|\Phi|$. Then for every $\varepsilon>0$, the gap problem of Theorem A is not in $\mathrm{SPACE}(N^{1/8-\varepsilon})$. This is unconditional: no assumption on P vs PSPACE.

*Proof.* Compose, recomputing bits of $I$ on demand. TQBF then lies in $\mathrm{SPACE}(m^{\sigma}+(Cm^4\log^2m)^{1/8-\varepsilon})=\mathrm{SPACE}(m^{\max(\sigma,1/2-4\varepsilon)+o(1)})$, contradicting Lemma F1. ∎

*Status of the hypothesis.* The reduction performs arithmetic on $\mathrm{poly}(n)$-bit numbers: floors, square roots, and $\sin,\cos,\arctan$ to polynomial precision. Iterated multiplication and division are in uniform $\mathrm{TC}^0\subseteq\mathrm L$ (Hesse–Allender–Barrington), and series evaluation is iterated addition. So a logarithmic-space implementation is plausible. We have not checked every step of the paper's maps $T_{\rm grid}$ and $T_{\rm return}$.

## G. Fine-grained consequences after the refutation of ETH

**Transfer.** A time-$\tau(N)$ algorithm for the gap problem decides TQBF on formulas of $m$ bits in time $\mathrm{poly}(m)+\tau(Cm^4\log_2^2m)$.

A 3-CNF with $v$ variables and $O(v)$ clauses has $m=O(v\log v)$, so $N=O(v^4\log^6v)$.
- Under ETH, this would give: no $2^{o(N^{1/4}/\log^{3/2}N)}$ algorithm. ETH is false: deterministic #$k$-SAT runs in time $2^{O(n\log\log n/\sqrt{\log n})}$ (OpenAI, October 2026; accepted in arXiv:2611.02650). So this conditional bound is void, and no lower bound better than $2^{N^{1/4}\cdot o(1)}$ can be routed through SAT alone.
- Weak ETH (no $2^{v^{1-\varepsilon}}$ algorithm for 3-SAT) is not refuted. It gives no $2^{N^{1/4-\varepsilon}}$ algorithm.
- *Linear-size QBF-ETH* says that closed QBF with a 3-CNF matrix of $O(v)$ clauses needs $2^{\Omega(v)}$ time. This is implied by ETH but strictly weaker as a hypothesis: SAT is the purely existential special case. The SAT algorithm refuting ETH says nothing about alternation. Under this hypothesis the gap problem needs $2^{\Omega(N^{1/4}/\log^{3/2}N)}$ time, so the fine-grained lower bound survives the refutation of ETH by passing through quantifiers.

Upper side: Theorems B′ and C give time $2^{O(N)}$ on the paper's instance family, since $p=O(N)$ and $\log T=O(N)$. So on that family the exact exponent lies between $N^{1/4-o(1)}$ (under linear-size QBF-ETH) and $O(N)$.

## H. Flat distributions are not complete (Gurevich-type obstruction)

The paper's Corollary cor:average pushes a code-based distribution (Sudan–Trevisan–Vadhan; Trevisan–Vadhan) through the reduction. Nothing three-body-specific enters, and the resulting distribution is supported on a set of exponentially small uniform measure. One cannot do better with a natural distribution unless a collapse occurs.

**Theorem H.** Let $\mu$ be a flat distribution on promised instances of $\mathrm{QPROM}_p$ ($\mu(I)\le 2^{-|I|^{\varepsilon}}$), for example uniform bits conditioned on the promise, provided the promise has non-negligible density. If every distributional problem $(L,\nu)$ with $L\in\mathrm{PSPACE}$ and $\nu$ polynomial-time samplable reduces to the gap problem on $(\cdot,\mu)$ by a polynomial-time reduction $f$ with Levin domination ($\nu(f^{-1}(I))\le\mathrm{poly}\cdot\mu(I)$), then $\mathrm{ESPACE}\subseteq\mathrm{EXP}$.

*Proof.* Take $A\in\mathrm{DSPACE}(2^{O(n)})$ and its padding $L=\{x01^{2^{|x|}}\}\in\mathrm{PSPACE}$, with $\nu$ giving the padded string for $x$ probability $\asymp 2^{-|x|}|x|^{-2}=1/\mathrm{poly}(\ell)$, where $\ell$ is the padded length. Domination gives $\mu(f(y))\ge 1/\mathrm{poly}(\ell)$, and flatness then forces $|f(y)|\le O(\log\ell)^{1/\varepsilon}=\mathrm{poly}(|x|)$. To decide $x\in A$, compute $f(y)$ in time $\mathrm{poly}(\ell)=2^{O(|x|)}$, then solve the gap problem on an instance of size $\mathrm{poly}(|x|)$ in time $2^{\mathrm{poly}(|x|)}$ by Theorem B. ∎

$\mathrm{ESPACE}\subseteq\mathrm{EXP}$ follows from $\mathrm P=\mathrm{PSPACE}$ by padding and is not known to be false. The theorem is the PSPACE analogue of Gurevich's result that flat distributions are not DistNP-complete unless $\mathrm{DEXP}=\mathrm{NEXP}$, and of the corresponding fact for uniform-shape distributions of bounded bilinear systems.

## Open questions

1. Does $\mathrm{QPROM}_{O(N)}$-gap (equivalently the paper's instance family) lie in PSPACE? Prove Conjecture D′.
2. Sharp approximation threshold. Under $\mathrm{QPROM}_{O(N)}$, hardness holds at $2^{N^{1/4-o(1)}}$ and triviality at $2^{O(N)}$. Is the gap problem PSPACE-hard at $2^{N^{1-\varepsilon}}$? This needs reductions with working precision $n^{1+o(1)}$.
3. Bound $\Sigma(N)$, the near-collision Liouville function. Is it polynomial, exponential, or uncomputable in growth? This decides whether the literal problem is in EXP.
4. Is the problem EXP-hard on $\mathrm{QPROM}_{O(N)}$? Exponential Taylor budget gives room to simulate exponential time, but energy and phase-space constraints for three bodies may prevent it.
5. Verify low-space implementability of the reduction (Theorem F's hypothesis), which would give an unconditional $N^{1/8-\varepsilon}$ space lower bound.
6. Average case on natural distributions. Is there a samplable distribution of bounded "complexity density" (non-flat but natural, e.g. uniform over the paper's parameter box) on which the problem is hard? Theorem H says flat ones need a collapse.

## Credits

- I. Doron-Arad and E. Mossel, *The Three-Body Problem is Computationally Hard*, arXiv:2612.22767 (2026): Theorem 1, Lemmas est:grid, est:return, physical-instances, return-clear, Corollary cor:average, and all facts (L1)–(L4).
- M. Sudan, L. Trevisan, S. Vadhan (2001), and L. Trevisan, S. Vadhan (2007): instance checkers and the code used in the average-case corollary.
- Y. Gurevich, *Average case completeness* (JCSS 1991): flat-distribution obstruction. L. Levin (1986): distributional reductions.
- N. Müller (1987); A. Pouly and D. Graça (TCS 2016); D. Graça, N. Zhong, J. Buescu (computability of ODE solutions): Taylor-method complexity of analytic and polynomial ODEs.
- W. Hesse, E. Allender, D. Mix Barrington (2002): division in uniform $\mathrm{TC}^0$.
- OpenAI (October 2026), refutation of ETH (deterministic #$k$-SAT in $2^{O(n\log\log n/\sqrt{\log n})}$), also accepted in arXiv:2611.02650.
- Space hierarchy theorem; the TQBF reduction as in Sipser's textbook.
