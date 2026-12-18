# Selberg's orthogonality conjecture is Σ⁰₂-complete

## Headline

Fix an integer $d\ge7$. Among computable presentations of primitive entire members of the Selberg class $\mathcal S$ of degree $d$ with one fixed functional equation, real coefficients and unit-circle Euler factors, Selberg's diagonal orthogonality conjecture in its $O(1)$ form ("$\sum_{p\le x}|a(p)|^2/p=n\log\log x+O(1)$ for some integer $n$", or with $n=1$) is $\Sigma^0_2$-complete. Its asymptotic form ("the ratio to $\log\log x$ tends to an integer") is $\Pi^0_3$-complete. The mixed conjecture $\langle F,G\rangle_x=O(1)$ is $\Sigma^0_2$-complete even on pairs of distinct primitive functions that both satisfy the diagonal conjecture with $n=1$ (Theorems 4.1–4.3). The orthogonality degree $n_F$ is computable from the halting problem and from nothing weaker (Corollary 4.4). The key step is a computable choice of signs in Gu's probabilistic sign lemma, together with computability of the rest of Gu's construction, uniformly in the prescribed data (Theorems 2.1 and 3.1).

## Results

| No. | Statement | Status |
|---|---|---|
| 1.1 | Effective first-moment lemma: if uniformly decidable clopen events have computable measure bounds with sum $<1$, the complement of their union contains a computable point, uniformly in the data. | PROVED |
| 2.1 | Gu's sign lemma holds with a sign sequence $(\epsilon_p)$ computed by an oracle algorithm from the prescribed functions $v_j$. The constants do not depend on $v$ or $L$. | PROVED (relies on [Gu]) |
| 2.3 | In Gu's prescription theorem the integer $L$ can be chosen independently of the prescribed functions $v_j$ (all $\lvert v_j\rvert\le1$). | PROVED by inspection of [Gu] |
| 3.1 | With these signs, Gu's construction is computable: $(v,j,n)\mapsto a_{F_j^v}(n)$ is computable relative to $v$. | PROVED (relies on [Gu]; audit in §3) |
| 4.1 | Diagonal orthogonality: "$\exists n\in\mathbb Z$: $\langle F,F\rangle_x=n\log\log x+O(1)$" and "$\langle F,F\rangle_x=\log\log x+O(1)$" are each $\Sigma^0_2$-complete on primitive degree-$d$ members with a fixed datum. | PROVED |
| 4.2 | Asymptotic diagonal orthogonality "$\lim\langle F,F\rangle_x/\log\log x\in\mathbb Z$" is $\Pi^0_3$-complete on the same class. | PROVED |
| 4.3 | Mixed orthogonality "$\langle F,G\rangle_x=O(1)$" is $\Sigma^0_2$-complete on pairs of distinct primitive members that both satisfy $\langle\cdot,\cdot\rangle_x=\log\log x+O(1)$. The form $o(\log\log x)$ is $\Pi^0_3$-complete. | PROVED |
| 4.4 | $F\mapsto n_F$ (on members satisfying the diagonal conjecture) is computable in $\emptyset'$. Every $\Delta^0_2$ set is many-one reducible to "$n_F=1$" by a map into primitive members. | PROVED |
| 4.5 | Equality $F=G$ is $\Pi^0_1$-complete on primitive members with a fixed datum. "Agreement at almost all primes" collapses to equality (strong multiplicity one). | PROVED |
| 5.1 | With the datum given, "$F\in\mathcal S$ with this datum" is $\Pi^0_1$-complete on multiplicative series with unit-circle Euler factors of degree $\le D$, for every $D\ge7$. | PROVED |
| 5.2 | On the same promise class, "$F$ factors in $\mathcal S$ into two nonconstant factors that also have unit-circle polynomial Euler products" is $\Sigma^0_2$. So this restricted primitivity is $\Pi^0_2$. | PROVED (upper bound); lower bound OPEN |
| 5.3 | On the same class, "$F\in\mathcal S$ for some datum" is $\Sigma^0_2$, and "$\deg F=d$" is $\Delta^0_2$ on $\mathcal S$. | PROVED (upper bounds) |
| 6.1 | Sufficient condition for GRH to be $\Pi^0_1$-complete with a fixed datum: a computable GRH member that is an effective coefficientwise limit of violators. | PROVED |
| 6.2 | Barrier: such a limit must satisfy GRH (so any proof proves GRH for a computable member of positive degree). The violators' off-line zeros leave every compact subset of the half-strip. Within unit-circle Euler products, violators must differ from the limit at infinitely many Euler factors. | PROVED |
| 6.3 | Correction to SelbergClassCounterexampleCrossings: in Henriksson's family, $\sum_p\lvert u_p\rvert p^{-x(t)}=\infty$ at the real zero $x(t)$. The bound $\lvert u_p\rvert\ll p^{-12/25+\varepsilon}$ proposed in SelbergClassCounterexampleCrossings is therefore false. | PROVED |
| 6.4 | GRH $\Pi^0_1$-complete for some datum of positive degree. | OPEN |
| 7.1 | There is an arithmetical property of prime-coefficient profiles that some primitive $F\in\mathcal S$ of degree $d$ satisfies, but that no $F\in\mathcal S$ with hyperarithmetical coefficients satisfies. Existence of such an $F$ is $\Sigma^1_1$-complete as the tree varies. | PROVED (relies on [Gu]) |

**Sources.**

- **[Gu]**: Q. Gu, "Counterexamples to Selberg's orthogonality conjectures", Zenodo record 25302608, also Hexagon 2612.02573. Unrefereed December 2026 preprint. Items are cited by name and equation label: the prescription theorem (§2, eq. (prescription)); the sign lemma (§4, "Choosing the signs", eqs. (interval), (Phi), (phaseblock), (moment)); the weights lemma (§5); Propositions "error" and "recover" (§5); the fixed-point proposition (§6); and the primitivity proposition (§7).
- **[H]**: A. Henriksson, "A counterexample to the generalized Riemann hypothesis for the full Selberg class", Hexagon 2612.03876. Unrefereed December 2026 preprint.
- **SelbergClassCounterexampleCrossings**: the repository note SelbergClassCounterexampleCrossings, cited by file:
  - LocalGRHIsPiOneComplete.md, below **[R1-c]**;
  - GRHFailsInEveryDegreeAboveNine.md, below **[R1-g]**;
  - StrongMultiplicityOneFailsForThinExceptionalSets.md.

  These are unrefereed repository notes.
- **Classical inputs**: Mertens' theorem; Kleene's computable tree with no hyperarithmetical path; the Shoenfield limit lemma; Hurwitz's theorem; strong multiplicity one in $\mathcal S$ (M. R. Murty and V. K. Murty, *Strong multiplicity one for Selberg's class*, C. R. Acad. Sci. Paris 319 (1994) 315–320).

No result below assumes RH or GRH.

---

## 0. Conventions

$s=\sigma+i\tau$. $\mathcal S$ has the axioms of [Gu, §2]. A *datum* $\Phi$ consists of $Q$, $(\lambda_j,\mu_j)_{j\le r}$, $\omega$, the pole order $m$ at $s=1$ and the principal parts of $\Lambda$ at $0$ and $1$. A *computable presentation* is as in [R1-c, Definition 1.1]: a program for $n\mapsto a(n)$ (rational approximations on request), an explicit bound $\lvert a(n)\rvert\le Cn^A$, and the datum given by computable reals. $\mathcal S^{\rm c}_\Phi$ is the promise class of correct presentations with datum $\Phi$.

A set $P$ of presentations is *$\Gamma$ on the promise* (for $\Gamma=\Sigma^0_n,\Pi^0_n,\dots$) if it is the trace on the promise class of a set in $\Gamma$. It is *$\Gamma$-complete* if, in addition, every set in $\Gamma$ many-one reduces to it by a computable map with values in the promise class. All hardness results below produce values in the following subclass.

$\mathcal G_{d,L}$ is the set of computable presentations of entire primitive $F\in\mathcal S$ with:

- datum $\Phi_{d,L}$: $\Lambda(s)=(L^2/\pi)^{ds/2}\Gamma(ds/2)F(s)=\overline{\Lambda(1-\bar s)}$;
- real coefficients;
- Euler factors $\prod_{\nu\le d}(1-\alpha_{p,\nu}p^{-s})^{-1}$ with $\lvert\alpha_{p,\nu}\rvert=1$ at every prime.

These are the functions of [Gu, eq. (unit)]. They satisfy $\lvert a(n)\rvert\le d_d(n)\le n^{\log_2 d}$.

$U_D$ is the promise class of computable multiplicative series whose Euler factors are reciprocals of polynomials of degree $\le D$ with constant term $1$ and all roots on the unit circle.

$\langle F,G\rangle_x=\sum_{p\le x}a_F(p)\overline{a_G(p)}/p$.

**Blocks of primes.** Fix $Y_0\ge3$. Let $b_0=Y_0$. Let $b_s$ be the least prime with $m_s:=\sum_{b_{s-1}<p\le b_s}1/p\ge1$, and put $I_s=\{p:b_{s-1}<p\le b_s\}$. Then
$$
1\le m_s<1+1/b_{s-1},\qquad \sum_{p\le x}\frac1p=\#\{s:b_s\le x\}+O(1),\qquad \#\{s:b_s\le x\}=\log\log x+O(1),
$$
by Mertens. The map $p\mapsto s$ with $p\in I_s$ is computable, because the sums are exact rationals.

---

## 1. An effective first-moment lemma

$\mu$ is the uniform product measure on $\{\pm1\}^{\mathbb N}$. For a finite string $\sigma$, $[\sigma]$ is its cylinder.

**Lemma 1.1. PROVED.** Let $(E_l)_{l\ge0}$ be clopen sets, uniformly decidable: from $l$ one computes $n_l$ and the finite set of strings of length $n_l$ whose cylinders make up $E_l$. Let $u_l\ge\mu(E_l)$ be rationals with $\sum_lu_l\le1-2\delta$ for a rational $\delta>0$, and with a computable function $\ell\mapsto T(\ell)\ge\sum_{l>\ell}u_l$ that tends to $0$. Then there is a computable $x\notin\bigcup_lE_l$, and it is computed uniformly from the data $(E_l,u_l,T,\delta)$. If the data are computed from an oracle $v$, then $x$ is computable from $v$ by one fixed oracle algorithm.

*Proof.* For a string $\sigma$ put $\Phi(\sigma)=\sum_l\mu(E_l\mid[\sigma])$.

- $\mu(E_l\mid[\sigma])$ is a dyadic rational, computable by enumerating the extensions of $\sigma$ to length $\max(n_l,|\sigma|)$.
- $\mu(E_l\mid[\sigma])\le2^{|\sigma|}\mu(E_l)\le2^{|\sigma|}u_l$.

So the tail of $\Phi(\sigma)$ beyond $\ell$ is at most $2^{|\sigma|}T(\ell)$, and $\Phi(\sigma)$ is a computable real uniformly in $\sigma$. Also $\Phi(\sigma)=\frac12(\Phi(\sigma+)+\Phi(\sigma-))$ and $\Phi(\varnothing)\le1-2\delta$.

Define $\sigma_0=\varnothing$. Given $\sigma_k$, compute approximations of $\Phi(\sigma_k\pm)$ within $\delta2^{-k-3}$ and let $\sigma_{k+1}$ be the extension with the smaller approximation. Then
$$
\Phi(\sigma_{k+1})\le\min_\pm\Phi(\sigma_k\pm)+\delta2^{-k-2}\le\Phi(\sigma_k)+\delta2^{-k-2},
$$
so $\Phi(\sigma_k)\le1-2\delta+\delta/2<1$ for all $k$. Let $x=\lim\sigma_k$.

For each $l$ and $k$ with $|\sigma_k|\ge n_l$, the number $\mu(E_l\mid[\sigma_k])$ is $0$ or $1$, and it is at most $\Phi(\sigma_k)<1$. So it is $0$, that is, $[\sigma_k]\cap E_l=\varnothing$ and $x\notin E_l$. Every step uses finitely many values of the data, which gives the oracle statement. $\square$

The lemma is a constructive form of "a union of events of total probability $<1$ misses some point". It does not apply to an arbitrary $\Pi^0_1$ class of positive measure; such a class need not contain a computable point. What is used is that the bad events are clopen, decidable, and have summable *computable* measure bounds.

---

## 2. Computable signs in Gu's sign lemma

Fix $d\ge7$ and $m\in\{1,2\}$, take $t=1$ in [Gu, prescription theorem], and let $v=(v_1,\dots,v_m)$ be functions on primes with values in $[-1,1]\cap\mathbb Q$. Recall [Gu, §4]:

- $A_j(n)=A_{0,j}(n)\epsilon(n)$ and $b_j(n)=b_{0,j}(n)\epsilon(n)$, where $\epsilon(n)=\prod_{p^l\parallel n}\epsilon_p^l$;
- $A_{0,j}$ is the multiplicative function with the local factors of [Gu, §4, "Prescribed coefficients"], built from $T_p=v_j(p)(1-1/\log p)$ (for $p>Y$ outside $\mathcal B$) and the fixed factors at $2$ and $p\le Y$;
- $b_{0,j}$ is the Dirichlet inverse of $A_{0,j}$.

**What Gu's proof of the sign lemma actually shows.** Let $M=2^l$. The three families of estimates (interval), (Phi) and (phaseblock) for the dyadic block $I_M$ involve only $A_j(n)$ and $b_j(n)$ with $n<2M$. Hence they involve only the signs $\epsilon_p$ with $p<2M$.

Gu's proof covers the continuous parameters by grids. For $v>M^{200}$ in (Phi) it sums absolute values deterministically. In the remaining compact parameter boxes it uses a grid of mesh $M^{-C_d-2}$. Collecting finitely many sums for each grid point, interval and choice of $j$, $D_0\in\{A_j,b_j\}$ and derivative order gives a finite family $\mathcal G_M$ of linear forms
$$
S_g(\epsilon)=\sum_{n\in I_g}w_g(n)D_{0,g}(n),\qquad I_g\subset I_M,\qquad |w_g(n)|\le1,
$$
with explicit thresholds $\tau_g=C\,\beta_g$. Here $\beta_g$ is $M^{\varepsilon_0}\sqrt{\#I_g}$ or $M^{\alpha}$, after the normalisations of [Gu, §4], and $C$ is the constant to be fixed. These forms satisfy the following.

- **(G1)** $\#\mathcal G_M\le K_1M^{K_2}$.
- **(G2)** If $\lvert S_g\rvert\le\tau_g/2$ for all $g\in\mathcal G_M$, then the estimates (interval), (Phi) and (phaseblock) hold on the block $I_M$ with implied constant $C$. This is Gu's neighbourhood argument: an excess over $C\beta$ somewhere forces an excess over $C\beta/2$ on a ball of radius $M^{-C_d-2}$, hence at a grid point.
- **(G3)** By [Gu, eq. (moment)] with $\eta=\varepsilon_0/2$, $\lVert S_g\rVert_{2k'}\le K_3\,M^{\varepsilon_0/2}\sqrt{\#I_g}$, and $\lVert S_g\rVert_{2k'}\le K_3M^{\alpha-\varepsilon_0/2}$ for the forms with $\beta_g=M^\alpha$.

The numbers $K_1,K_2,K_3,C_d$ depend only on $d$, $m$, $k'$ and the fixed auxiliary functions $\psi,\Omega$. They do not depend on $L$, as Gu states. By Lemma 2.3 below, they also do not depend on $v$.

**Decidable bad events.** Choose $k'$ with $k'\varepsilon_0\ge K_2+2$. The weights $w_g(n)$ are computable from $(M,g)$: they are values of $\Omega$, its derivatives, $\psi$ and complex exponentials at rational points. The numbers $A_{0,j}(n)$ and $b_{0,j}(n)$ for $n<2M$ are computable from finitely many values of $v$. So, for a given sign pattern on the primes below $2M$, one can compute a rational $q_g$ with $\lvert q_g-S_g\rvert\le\tau_g/8$ by a fixed deterministic procedure. Define
$$
E'_M=\{\epsilon:\ \lvert q_g(\epsilon)\rvert>3\tau_g/8\text{ for some }g\in\mathcal G_M\}.
$$

- $E'_M$ is clopen, depends only on $(\epsilon_p)_{p<2M}$, and is decidable uniformly in $M$ relative to $v$.
- If $\epsilon\notin E'_M$, then $\lvert S_g\rvert\le3\tau_g/8+\tau_g/8=\tau_g/2$ for all $g$, so by (G2) Gu's estimates hold on $I_M$ with constant $C$.
- If $\epsilon\in E'_M$, then $\lvert S_g\rvert>\tau_g/4$ for some $g$. By Markov's inequality, (G1) and (G3),
$$
\mu(E'_M)\le K_1M^{K_2}\Bigl(\frac{4K_3}{C}\Bigr)^{2k'}M^{-k'\varepsilon_0}\le K_1\Bigl(\frac{4K_3}{C}\Bigr)^{2k'}M^{-2}=:u_M .
$$

Fix a rational $C$ so large that $\sum_{l\ge0}u_{2^l}\le1/2$. Then $T(\ell)=K_1(4K_3/C)^{2k'}\,4^{-\ell}/3$ is an explicit tail bound.

**Theorem 2.1 (computable signs). PROVED (on the basis of [Gu]).** There is an oracle algorithm $\mathsf{Sgn}$ with the following property. Given $v$ as an oracle, with values in $[-1,1]\cap\mathbb Q$, it computes signs $(\epsilon_p)_p$ for which the conclusions of Gu's sign lemma hold, for $j=1,\dots,m$ and $t=1$, with implied constant $C$ independent of $v$ and $L$.

*Proof.* Apply Lemma 1.1 to the events $E'_{2^l}$, ordered by $l$, with bounds $u_{2^l}$, tail $T$ and $\delta=1/4$, relative to the oracle $v$. The signs are indexed by primes in increasing order. The output avoids every $E'_M$, so every block satisfies the estimates with constant $C$. $\square$

**Remark 2.2.** The algorithm $\mathsf{Sgn}$ is deterministic. The same oracle $v$ always yields the same signs. The sign $\epsilon_p$ depends on finitely many values of $v$, but in general on values at primes much larger than $p$. Only sign-invariant quantities, such as $\lvert a(p)\rvert^2$ and $a_F(p)\overline{a_G(p)}$ for functions built with common signs, are used in §4.

**Lemma 2.3 (uniformity of $L$). PROVED by inspection of [Gu].** In [Gu, §§4–7] the prescribed functions $v_j$ enter only through:

1. the moduli and phases of $T_p$ and the local polynomials $R_{T_p}$, which have distinct unit-circle roots and coefficients bounded in terms of $d$ alone;
2. the resulting bounds $\lvert A_{0,j}(n)\rvert+\lvert b_{0,j}(n)\rvert\ll_{d,\eta}n^\eta$, which Gu states uniformly (the local denominators have bounded coefficients depending only on $d$).

Every later estimate uses only the sign-lemma bounds and these coefficient bounds:

- the weights lemma, which does not involve $v$;
- Proposition "error";
- Proposition "recover", with $\lVert U\rVert\ll L^{-d(1-2a)}Y^{1-2a}+Y^{-a-\delta}$;
- Lemma "short", which does not involve $v$;
- the fixed-point proposition.

Hence one integer $L$ works simultaneously for all $v$ with $\lvert v_j\rvert\le1$. The constant in eq. (prescription) is also uniform in $v$: off $\mathcal B$ the error is $\le\sum_p(2/\log p)/p$, and on $\mathcal B$ it is $\le d^2\sum_{p\in\mathcal B}1/p$. $\square$

Fix such an $L=L(d,m)$, a hard-coded integer, for the rest of the report.

---

## 3. Computability of Gu's construction

**Theorem 3.1. PROVED (on the basis of [Gu]; the audit is below).** Fix $d\ge7$, $m\in\{1,2\}$, $L=L(d,m)$ and the signs of Theorem 2.1. For $v$ as above, let $F^v_j$ ($j\le m$) be the functions of [Gu, prescription theorem] with $t=1$. They are pairwise distinct, primitive and entire, have datum $\Phi_{d,L}$, satisfy [Gu, eq. (unit)], have real coefficients, and satisfy
$$
\sum_p\frac{\lvert a_{F^v_j}(p)\overline{a_{F^v_l}(p)}-v_j(p)v_l(p)\rvert}p\le B_0\tag{3.1}
$$
with $B_0$ independent of $v$. The map $(v,j,n,k)\mapsto$ a $2^{-k}$-approximation of $a_{F^v_j}(n)$ is computable by one oracle algorithm. In particular, if $v$ is computable uniformly in a parameter $e$, then $e\mapsto$ (a presentation of $F^{v_e}_j$ in $\mathcal G_{d,L}$) is computable.

The properties other than computability are [Gu], with Lemma 2.3 for the uniformity. One modification is needed, and computability then reduces to the following three points.

**(a) The prime set $\mathcal B_0$.** Gu defines $\mathcal B_0$ by the jumps of $\lfloor\sum_{3\le p\le y}1/\log p\rfloor$. Comparing a computable real with an integer is not decidable in general, so replace it as follows. For each prime $q$ let $\ell_q$ be a rational with $1/\log q-q^{-2}\le\ell_q<1/\log q$. Let $\tilde S(y)=\sum_{3\le q\le y}\ell_q$, and let $\mathcal B_0^\natural$ be the set of primes at which $\lfloor\tilde S\rfloor$ increases.

- $\tilde S$ is increasing with increments below $1$, so it jumps by at most one.
- $\lvert\tilde S-\sum1/\log q\rvert\le\sum q^{-2}<1$, so counts in intervals differ from Gu's by $O(1)$.
- Gu uses only eq. (Bprimes) and $\sum_{\mathcal B_0}1/p<\infty$, and both hold for $\mathcal B_0^\natural$.

$\mathcal B_0^\natural$ is decidable. The auxiliary functions $\psi,\eta,\kappa$ are chosen computable, for example $\eta(u)=e^{-1/(u(1-u))}$ on $(0,1)$, with $\kappa$ obtained by solving Gu's positive-definite moment system with computable coefficients.

**(b) The linear operators are computable with explicit tails.** Each operator of [Gu, §§3, 5] is an integral or sum operator. Its kernel is computable at rational points, piecewise $C^1$ with explicit derivative bounds on compact sets, and has an explicit majorant. Gu proves every bound by bounding the kernel pointwise against the weight $y^{-a}$ of $\mathcal X=L^1(x^{-a}dx)$, so his bounds are the majorants:

- $R$: kernel $c_{d,L}\Omega((xy)^{1/d}/L^2)$. $\Omega$ is computable with the bound (Omega), and eq. (Rbound) is $\sup_y|k(x,y)|y^a$.
- $D$ and $\Delta$: finite sums over the primes of $\mathcal B$ in $[x,x+H(x)]$, with weights $d_p(x)$ computed from $\eta$ and the $3\times3$ matrix $M_x^{-1}$. The matrix is invertible for $x\ge Y$ (weights lemma), and its inverse is computable together with an explicit bound.
- $E$: $Ef(x)=\sum_M\Delta(P_Mf)(x)$. Each $P_Mf$ is a finite sum, over $m\in I_M$, of $A(m)$ times integrals of $f$ against $\kappa$ and against the kernel of $R$. The bounds in the proof of Proposition "error" for $M\le x^\rho$ and $M>x^\rho$ are explicit powers of $M$ with negative total exponent in the second range ($1.0034625$ and $1.0233375$ exceed $1+\delta$). They give explicit tails in $M$, once the sign-lemma constant is the explicit $C$ of §2.
- $U$, $J_{p,\lambda}$: series $\sum_mb(m)(\cdot)(mx)$, with tails bounded through $\lvert Ef(y)\rvert\ll y^{-1-\delta}\lVert f\rVert$ and $\sum_m\lvert b(m)\rvert m^{-1-\delta}$. The latter has an explicit tail from $\lvert b_0(m)\rvert\ll m^{\eta}$.
- $K_{p,\lambda}=\sum_{i\ge0}U^iJ_{p,\lambda}$: here $\lVert U\rVert\le1/2$, so the Neumann series has tail $2^{-i}$ times an explicit bound for $\lVert J_{p,\lambda}\rVert$.
- $V$: an integral over $u\in(0,1)$ of a computable integrand with the integrable majorant $u^{\nu-1}$.

The quantities entering the fixed-point equation are $\int_0^\infty V K_{p,\lambda}$ and $(EK_{p,\lambda})(n)$. They are finite sums of iterated integrals of computable piecewise-$C^1$ functions with explicit integrable majorants, plus tails bounded as above. Such numbers are computable, uniformly in $(p,\lambda,n)$ and relative to $v$.

All implied constants of [Gu] that enter these tails are finitely many fixed numbers depending only on $d$, $m$ and the auxiliary functions, not on $v$ (Lemma 2.3). The algorithm uses fixed rational upper bounds for them, which exist; this is a non-uniformity in $d$ only.

**(c) The fixed point.** Let $\Psi$ be the right side of [Gu, eq. (fixed)] on the unit ball of $\lVert c\rVert_*=\sup_{p\in\mathcal B}\lvert c_p\rvert/r_p$, with $r_p=(\log p)^{-3}$. Gu shows that $\Psi$ is a contraction there, with Lipschitz constant $\theta<1$; fix a rational $\theta<1$ that works. The space is $\ell^\infty$-type, so we compute coordinates through truncations.

For $Q\ge Y$ let $\Psi_Q$ act on sequences supported on $\mathcal B\cap[1,Q]$ by $\Psi_Q(c)_p=\Psi(c)_p$ for $p\le Q$. It is a contraction with the same constant. Let $c^Q$ be its fixed point.

In the proof of [Gu, eq. (lip)], differences are taken one prime power at a time. So if $c-c'$ is supported on primes $>Q$, then
$$
\lvert z_c(n)-z_{c'}(n)\rvert\le\lVert c-c'\rVert_*\,u(n)\,\mathbb 1[n\text{ has a prime factor }q>Q,\ q\in\mathcal B].
$$
For $p\le Q$ the weight $d_p(n)$ vanishes for $n\ge p$. Hence, with $\lVert c-c'\rVert_*\le2$,
$$
\frac{\lvert\Psi(c)_p-\Psi(c')_p\rvert}{r_p}\le\frac{2}{r_p}\sum_{n>Q}u(n)\lvert(EK_{p,\lambda})(n)\rvert\le C_1\,p^{-\sigma_0}(\log p)^3\sum_{n>Q}u(n)n^{-1-\delta}=:\varrho(Q).
$$
This uses Proposition "error", eq. (K) and $\sup_pp^{-\sigma_0}(\log p)^3<\infty$. Since $u\le h$, with $h$ the explicit multiplicative function of [Gu, §6], we get
$$
\sum_{n>Q}u(n)n^{-1-\delta}\le Q^{-\delta/2}\prod_{p\in\mathcal B}\Bigl(1+\sum_{l\ge1}h(p^l)p^{-l(1+\delta/2)}\Bigr),
$$
and the product has an explicit finite upper bound. So $\varrho(Q)\to0$ with an explicit rate.

Writing $c=\Psi(c)$ and $c^Q=\Psi_Q(c^Q)$ and splitting $c-c^Q$ into its parts on $[1,Q]$ and on $(Q,\infty)$ gives
$$
\max_{p\le Q}\frac{\lvert c_p-c^Q_p\rvert}{r_p}\le\theta\max_{p\le Q}\frac{\lvert c_p-c^Q_p\rvert}{r_p}+\varrho(Q),
\qquad\text{so}\qquad
\lvert c_p-c^Q_p\rvert\le\frac{r_p\,\varrho(Q)}{1-\theta}.
$$
The finite-dimensional fixed point $c^Q$ is the limit of $\Psi_Q^i(0)$ with error $\theta^i/(1-\theta)$. Each $\Psi_Q(c)_p$ is computable by (b): the series $\sum_nz_c(n)(\cdots)$ has its tail bounded by $\sum_{n>N}u(n)\lvert EK(n)\rvert$, and $z_c(n)$ is a finite computation from $c$ and the local factors $1/P_c$. Hence each $c_p$ is computable relative to $v$.

Finally $a_{F^v_j}=A_j*B_c$, and $B_c(n)$ involves only $c_q$ for $q\mid n$. This proves Theorem 3.1. $\square$

**Comment on [Gu].** No step looked wrong. Two points are implicit there and are made explicit here.

- Gu fixes $v$ before choosing $L$. Lemma 2.3 records that $L$ is in fact uniform in $v$, which is needed for reductions.
- Gu's $\mathcal B_0$ is not obviously decidable. The variant $\mathcal B_0^\natural$ repairs this at no cost.

---

## 4. Orthogonality: exact arithmetical levels

Let $d\ge7$ and $L=L(d,2)$. Write $\mathcal G=\mathcal G_{d,L}$. Gu's construction with $m=2$ also gives the $m=1$ functions, by ignoring $v_2$. The upper bounds below hold on the whole promise class $\mathcal S^{\rm c}$, by [R1-c, Proposition 2.2]. The hardness maps take values in $\mathcal G$.

Define:

- $\mathrm{DIAG}_\exists$: $\exists n\in\mathbb Z\ \langle F,F\rangle_x=n\log\log x+O(1)$ (Selberg's Conjecture A).
- $\mathrm{DIAG}_1$: $\langle F,F\rangle_x=\log\log x+O(1)$ (Conjecture A for primitive $F$).
- $\mathrm{ASYM}$: $\lim_{x\to\infty}\langle F,F\rangle_x/\log\log x$ exists and is an integer.

**Basic identity.** For $F=F^v_1$ with $v_1$ taking values in $\{0,\pm1\}$, (3.1) gives
$$
\langle F,F\rangle_x=\sum_{p\le x}\frac{v_1(p)^2}{p}+O(1)=\#\{s\le S(x):v_1\equiv\pm1\text{ on }I_s\}+O(1)\tag{4.1}
$$
whenever $v_1$ is constant in absolute value on each block $I_s$. Here $S(x)=\#\{s:b_s\le x\}$, and the $O(1)$ is uniform in $v$, because $m_s-1<1/b_{s-1}$ is summable and a partial block contributes at most $2$. Similarly, for $v_1\equiv1$,
$$
\langle F^v_1,F^v_2\rangle_x=\sum_{p\le x}\frac{v_2(p)}p+O(1).\tag{4.2}
$$

**Theorem 4.1. PROVED.** $\mathrm{DIAG}_\exists$ and $\mathrm{DIAG}_1$ are $\Sigma^0_2$-complete on $\mathcal G$.

*Proof.* The upper bound for $\mathrm{DIAG}_1$ and for each fixed $n$ is [R1-c, Proposition 2.2]. A number quantifier over $n$ keeps $\Sigma^0_2$.

For hardness, reduce $\mathrm{FIN}=\{e:W_e\text{ finite}\}$. Let $v^{(e)}_1=0$ on the block $I_{k^2}$ if some element enters $W_e$ at stage exactly $k$, and $v^{(e)}_1=1$ at every other prime. This is computable uniformly in $e$. Map $e$ to the presentation of $F^{v^{(e)}}_1$ given by Theorem 3.1. Let $R_e(x)$ be the number of blocks $I_{k^2}$ with $k^2\le S(x)$ on which $v=0$. By (4.1),
$$
\langle F,F\rangle_x=\log\log x-R_e(x)+O(1),\qquad 0\le R_e(x)\le\sqrt{\log\log x}+O(1).
$$
- If $W_e$ is finite, $R_e$ is bounded, so $F\in\mathrm{DIAG}_1\subseteq\mathrm{DIAG}_\exists$.
- If $W_e$ is infinite, $R_e\to\infty$, so $n=1$ fails. For $n\le0$ the difference $(1-n)\log\log x-R_e(x)\ge\log\log x-O(\sqrt{\log\log x})$ is unbounded, and for $n\ge2$ it tends to $-\infty$. So $F\notin\mathrm{DIAG}_\exists$.

$\mathrm{FIN}$ is $\Sigma^0_2$-complete. $\square$

**Theorem 4.2. PROVED.** $\mathrm{ASYM}$ is $\Pi^0_3$ on $\mathcal S^{\rm c}$ and $\Pi^0_3$-complete on $\mathcal G$.

*Proof.* **Upper bound.** Put $r(x)=\langle F,F\rangle_x/\log\log x$ for $x\ge16$, a real computable uniformly in $x$. Then
$$
F\in\mathrm{ASYM}\iff\forall\varepsilon\in\mathbb Q_{>0}\ \exists n\in\mathbb Z\ \exists X\ \forall x\ge X:\ \lvert r(x)-n\rvert\le\varepsilon .
$$
The bracket is $\Pi^0_1$ and the whole is $\Pi^0_3$. For $\varepsilon<1/3$ the integer $n_\varepsilon$ is unique and independent of $\varepsilon$, so the right side says that $r(x)$ converges to an integer.

**Hardness.** Every $\Pi^0_3$ set has the form $P=\{e:\forall k\ W_{g(e,k)}\text{ finite}\}$ with $g$ computable, by $\Sigma^0_2$-completeness of $\mathrm{FIN}$. Use stages $s'\ge1$, and let the block $I_{2s'}$ belong to stage $s'$; odd blocks always carry $v=1$. Stage $s'$ is in *column* $k$ if $s'=2^k(2j+1)$. For each $k$ keep a deadline $D_k$, initially $0$. At a column-$k$ stage $s'$:

- if $W_{g(e,k)}$ has received a new element since the previous column-$k$ stage, set $D_k:=2s'$;
- put $v^{(e)}_1=0$ on $I_{2s'}$ if $s'\le D_k$, and $v^{(e)}_1=1$ otherwise.

This is computable uniformly in $e$. Let $\zeta(S)$ be the proportion of stages $\le S$ that carry $v=0$. By (4.1), $r(x)=1-\zeta(S(x)/2)/2+o(1)$, up to the bounded partial-block error. In particular $r\ge\frac12-o(1)$, so the only integer that can be a limit is $1$, and $F\in\mathrm{ASYM}\iff\zeta(S)\to0$.

- **$e\in P$.** For each $k$ the deadline $D_k$ is eventually constant, so column $k$ carries only finitely many zeros. Given $K$, all columns $k\le K$ together carry finitely many zeros, and columns $k>K$ contain at most $2^{-K}S$ stages up to $S$. So $\limsup\zeta\le2^{-K}$ for every $K$, and $\zeta\to0$.
- **$e\notin P$.** Some $W_{g(e,k)}$ is infinite. At infinitely many column-$k$ stages $s'_0$ the deadline is set to $2s'_0$. Every column-$k$ stage in $[s'_0,2s'_0]$ then carries $v=0$, and there are at least $s'_0/2^{k+1}-1$ of them. So $\zeta(2s'_0)\ge2^{-k-3}$ for large $s'_0$, and $\zeta\not\to0$.

$\square$

**Theorem 4.3. PROVED.** Let $\mathcal P$ be the promise class of pairs $(F,G)$ of presentations in $\mathcal G$ with $F\ne G$ and $F,G\in\mathrm{DIAG}_1$. On $\mathcal P$:

- "$\langle F,G\rangle_x=O(1)$" (Selberg's Conjecture B) is $\Sigma^0_2$-complete;
- "$\langle F,G\rangle_x=o(\log\log x)$" is $\Pi^0_3$-complete.

*Proof.* The upper bounds are [R1-c, Proposition 2.2], and the analogue of the argument of Theorem 4.2 for the second.

For hardness of the first, take $v_1\equiv1$, $v_2=+1$ on $I_{2s}$, and on $I_{2s+1}$:

- $v_2=+1$ if an element enters $W_e$ at stage $s$;
- $v_2=-1$ otherwise.

Put $F=F^v_1$ and $G=F^v_2$. They are distinct and primitive (Theorem 3.1). Since $\lvert v_1\rvert=\lvert v_2\rvert=1$, (3.1) and Mertens give $F,G\in\mathrm{DIAG}_1$. By (4.2), a pair of blocks without entry contributes $m_{2s}-m_{2s+1}=O(1/b_{2s-1})$, which is summable. A pair with an entry contributes $m_{2s}+m_{2s+1}\ge2$. So $\langle F,G\rangle_x=2\,\#\{\text{entries at stages}\le S(x)/2\}+O(1)$, which is bounded iff $W_e$ is finite.

For the second, use on $I_{2s+1}$ the deadline construction of Theorem 4.2, with "$v=0$" replaced by "$v_2=+1$". Then $\langle F,G\rangle_x/\log\log x\to0$ iff the density of such pairs tends to $0$. $\square$

**Corollary 4.4. PROVED.** On $\mathrm{DIAG}_\exists$ the map $F\mapsto n_F$ is computable in $\emptyset'$, hence limit computable. Conversely, for every $\Delta^0_2$ set $A$ there is a computable $e\mapsto F_e\in\mathcal G\cap\mathrm{DIAG}_\exists$ with $n_{F_e}=\chi_A(e)$. In particular $n_F$ is not computable from a presentation, even on primitive members of a fixed datum that satisfy Conjecture A.

*Proof.* **Upper bound.** $\emptyset'$ searches over pairs $(n,C)$ and decides the $\Pi^0_1$ statement $\forall x\ \lvert\langle F,F\rangle_x-n\log\log x\rvert\le C$. On the promise a correct pair exists and $n$ is unique, so the search returns $n_F$.

**Hardness.** Let $g(e,s)\to\chi_A(e)$ be a computable approximation (Shoenfield limit lemma). Put $v^{(e)}_1=g(e,s)$ on $I_s$. The value changes finitely often, so by (4.1) $\langle F,F\rangle_x=\chi_A(e)\log\log x+O(1)$. $\square$

**Proposition 4.5 (equality and strong multiplicity one). PROVED.** On $\mathcal G$, equality $F=G$ of two presentations is $\Pi^0_1$-complete. On $\mathcal S^{\rm c}$, "$a_F(p)=a_G(p)$ for all but finitely many $p$" is equivalent to $F=G$ by the strong multiplicity one theorem of Murty and Murty. So it is $\Pi^0_1$, although its face value is $\Sigma^0_2$.

*Proof.* Equality is $\forall n\forall k$ ($2^{-k}$-approximations agree to within $2^{-k+1}$), which is $\Pi^0_1$.

For hardness, let $q_k$ be the $k$-th prime $>Y$ outside $\mathcal B$. Let $v^{(M)}\equiv1$, except $v^{(M)}(q_k)=0$ if $M$ halts at step $k$. Compare $F^{v^{(M)}}_1$ with $F^{\mathbf 1}_1$.

- If $M$ never halts, $v^{(M)}=\mathbf 1$, and the construction is deterministic (Remark 2.2), so the two functions coincide.
- If $M$ halts at step $k$, then $a(q_k)=0$ for the first function, while $\lvert a(q_k)\rvert=1-1/\log q_k\ne0$ for the second.

$\square$

---

## 5. Membership, degree and primitivity

**Lemma 5.0. PROVED.** Fix $D$ and a rational box $\mathbf B$ of data, with:

- $r$ fixed;
- $\lambda_j\in[\lambda_-,\lambda_+]$ with $\lambda_->0$;
- $\mu_j$ in a compact rational box with $\operatorname{Re}\mu_j\ge0$;
- $Q\in[Q_-,Q_+]$ with $Q_->0$;
- $\lvert\omega\rvert=1$;
- $m\le D$, and principal parts in a compact box.

Let $K_D$ be the compact set of sequences with $\lvert a(n)\rvert\le d_D(n)$, in the product topology. Then the set of $(a,\Phi)\in K_D\times\mathbf B$ such that $\sum a(n)n^{-s}$ continues meromorphically with datum $\Phi$ is an effectively closed subset of a computably compact space.

*Proof.* By the Hecke argument of [R1-c, Lemma 1.2, eq. (1.1)], continuation with the datum is equivalent to the identity $\Lambda(s)=I_\Phi(a;s)+P_\Phi(s)$ on the line $\operatorname{Re}s=2$, where $I_\Phi$ is the theta integral and $P_\Phi$ the principal parts.

- ($\Rightarrow$) This is [R1-c, Lemma 1.2].
- ($\Leftarrow$) The right side is meromorphic in $\mathbb C$ and of finite order. It satisfies $I(s)=\omega\overline{I(1-\bar s)}$, because $\overline{\tilde\Theta}=\Theta$. The identity on $\operatorname{Re}s=2$ propagates to $\operatorname{Re}s>1$ by analyticity.

Both sides are continuous in $(a,\Phi,s)$, with tails bounded uniformly on $K_D\times\mathbf B$ (the bound $G(c)$ of [R1-c, Lemma 1.2] is uniform for $\lambda\ge\lambda_-$). A failure is therefore witnessed by a rational $s$, a precision and finitely many approximations, so the complement is effectively open. $\square$

**Proposition 5.1. PROVED.** Let $D\ge7$ and let $\Phi$ be a datum carrying a computable member of $\mathcal S\cap U_D$; by Theorem 3.1, $\Phi_{d,L}$ does for every $7\le d\le D$. On $U_D$, the set $\{F:F\in\mathcal S\text{ with datum }\Phi\}$ is $\Pi^0_1$-complete.

*Proof.* **Upper bound.** On $U_D$ the Ramanujan and Euler-product axioms hold automatically, with $\lvert a(n)\rvert\le d_D(n)$. The functional equation is $\Pi^0_1$ by Lemma 5.0 with a one-point box.

**Hardness.** Let $F_0\in\mathcal S\cap U_D$ be computable with datum $\Phi$, let $q$ be a prime, and let $\alpha_1,\dots,\alpha_k$ ($1\le k\le D$) be the inverse roots of its Euler factor at $q$. For $\vartheta\in\mathbb R$ put
$$
F_\vartheta(s)=F_0(s)R_\vartheta(q^{-s}),\qquad R_\vartheta(X)=\prod_i\frac{1-\alpha_iX}{1-\alpha_ie^{i\vartheta}X}.
$$
Then $F_\vartheta\in U_D$, and its coefficients depend continuously on $\vartheta$ with explicit moduli. Let $\vartheta_M=2^{-j}$ if $M$ halts at step $j$, and $\vartheta_M=0$ otherwise. Then $e_M$ (a presentation of $F_{\vartheta_M}$) is computable.

It remains to show $F_\vartheta\notin\mathcal S_\Phi$ for $\vartheta=2^{-j}$. Suppose it were. Both $\Lambda$'s have datum $\Phi$, so the functional equations give $R(q^{-s})=\bar R(q^{s-1})$ wherever $\Lambda_{F_0}(s)\ne0$, hence identically, where $\bar R(X)=\overline{R(\bar X)}$. Put $X=q^{-s}$. Then
$$
R(X)=\bar R\bigl(1/(qX)\bigr)\quad\text{on }\mathbb C^\times .
$$
- Zeros and poles of $R$ lie on $\lvert X\rvert=1$.
- Those of the right side lie on $\lvert X\rvert=1/q$.

So $R$ has neither zeros nor poles in $\mathbb C^\times$, and $R=cX^n$. Since $R(0)=1$, $R\equiv1$, i.e. the multiset $\{\alpha_i\}$ is invariant under rotation by $2^{-j}$. That rotation is irrational relative to $2\pi$, so no finite nonempty set is invariant, a contradiction. $\square$

**Proposition 5.2. PROVED (upper bound).** On $\mathcal S\cap U_D$, consider
$$
\mathrm{IMP}_U=\{F:\ F=GH,\ G,H\in\mathcal S\cap U_D,\ G,H\ne1\}.
$$
It is $\Sigma^0_2$. Hence primitivity relative to factors with unit-circle polynomial Euler products is $\Pi^0_2$.

*Proof.* If $F=GH$ with $G,H\in U_D$, then at every prime $F_p^{-1}=G_p^{-1}H_p^{-1}$ as polynomials. Let $\mathcal D_p$ be the set of pairs $(G_p^{-1},H_p^{-1})$ of polynomials of degree $\le D$ with constant term $1$ and roots on the unit circle whose product is $F_p^{-1}$.

- $\mathcal D_p$ is an effectively closed subset of a compact coefficient box, uniformly in $p$. Unit-circle rootedness is closed: the leading coefficient of such a polynomial has modulus $1$, so the degree cannot drop in a limit. $F_p^{-1}$ is computable from $a(p^l)$, $l\le D$.
- "$G_p\ne1$" is also closed on $\mathcal D_p$: it says that some coefficient of index $\ge1$ has modulus $1$ and all higher ones vanish.

Then $F\in\mathrm{IMP}_U$ iff there exist primes $p,q$, numbers of gamma factors, and rational data boxes $\mathbf B_G,\mathbf B_H$ as in Lemma 5.0 such that the following effectively closed subset of the computably compact space $\prod_\ell\mathcal D_\ell\times\mathbf B_G\times\mathbf B_H$ is nonempty: the points whose $G$-part is nontrivial at $p$, whose $H$-part is nontrivial at $q$, and for which $G$ and $H$ satisfy their functional equations.

The coefficients of $G$ and $H$ are continuous functions of the local choices, with $\lvert a\rvert\le d_D$. Lemma 5.0 then applies, and nonemptiness of an effectively closed subset of a computably compact space is $\Pi^0_1$. The outer quantifiers are number quantifiers. $\square$

**Proposition 5.3. PROVED (upper bounds).** On $U_D$, "$F\in\mathcal S$ for some datum" is $\Sigma^0_2$: one quantifies existentially over a box and applies Lemma 5.0. On $\mathcal S\cap U_D$, "$\deg F=d$" is $\Sigma^0_2$, and so is its negation "$\exists$ a datum of degree $\ne d$", because the degree is an invariant. Hence "$\deg F=d$" is $\Delta^0_2$ on the promise.

**What is open here.** Lower bounds for primitivity. Within a fixed datum one would need both primitive and imprimitive members. Products of two Gu functions have the datum $\Gamma(d_1s/2)\Gamma(d_2s/2)$, and Gu's method produces primitive members only for a single $\Gamma(ds/2)$. Whether $\mathcal S$-primitivity, as opposed to $U$-primitivity, is arithmetical at all is open. Its face value is $\Sigma^1_1$ for the negation, because factors need not lie in $U_D$ [Gu, introduction].

---

## 6. GRH: a sufficient condition, a barrier, and a correction

**Proposition 6.1. PROVED.** Let $\Phi$ be a datum. Suppose:

- $F_\infty\in\mathcal S_\Phi$ is computable and satisfies GRH;
- $(F_k)$ are uniformly computable members of $\mathcal S_\Phi$, each with a zero in $1/2<\sigma<1$;
- $\lvert a_k(n)\rvert,\lvert a_\infty(n)\rvert\le Cn^A$, and $\lvert a_k(n)-a_\infty(n)\rvert\le2^{-k}$ for $n\le k$.

Then GRH is $\Pi^0_1$-complete on $\mathcal S^{\rm c}_\Phi$.

*Proof.* The upper bound is [R1-c, Proposition 2.1]. For hardness, let $e_M$ present $F_k$ if $M$ halts at step $k$, and $F_\infty$ otherwise. To output $a(n)$ to within $2^{-j}$, run $M$ for $\max(n,j)$ steps. If it has halted at step $k$, output $a_k(n)$. Otherwise output $a_\infty(n)$; this is within $2^{-j}$ of the true value, because a later halting step $k$ exceeds both $n$ and $j$. $\square$

**Proposition 6.2 (barrier). PROVED.**

- **(a)** If GRH is undecidable on $\mathcal S^{\rm c}_\Phi$, then some computable member with datum $\Phi$ satisfies GRH. Otherwise "no" would decide it. So an unconditional proof of $\Pi^0_1$-completeness, or of mere undecidability, of GRH in any datum of positive degree proves GRH for a computable function of positive degree in $\mathcal S$.
- **(b)** In the situation of Proposition 6.1, for every compact $K\subset\{1/2<\sigma<1\}$, $F_k$ has no zero in $K$ for all large $k$. This is [R1-c, Proposition 5.1] and Hurwitz. So the off-line zeros must tend to $\sigma=1/2$, to $\sigma=1$, or to infinite height.
- **(c)** If $F_k,F_\infty\in U_D$, then $F_k$ differs from $F_\infty$ at infinitely many Euler factors. Suppose they differed only at $p_1,\dots,p_r$, with ratio $\prod_iR_i(p_i^{-s})$, where $R_i$ is rational and $R_i(0)=1$. The functional equations give
$$
\prod_iR_i(p_i^{-s})=\prod_i\bar R_i(p_i^{s-1}).
$$
For fixed $\sigma$ the points $(p_i^{-s})_i$ are dense in a torus $\prod_i\{\lvert X_i\rvert=p_i^{-\sigma}\}$ (Kronecker, since the $\log p_i$ are $\mathbb Q$-independent). A torus is a uniqueness set for rational functions, so the identity holds on $(\mathbb C^\times)^r$, with $X_i=p_i^{-s}$ on the left and $1/(p_iX_i)$ on the right. Fix all variables except $X_i$ at generic values. The zeros and poles in $X_i$ lie on $\lvert X_i\rvert=1$ on the left and on $\lvert X_i\rvert=1/p_i$ on the right. Hence $R_i=cX_i^n$, and $R_i(0)=1$ gives $R_i\equiv1$.
- **(d)** If each $F_k$ has a polynomial Euler product with local roots of modulus $\le1$, then $\sum_p\lvert a_k(p)\rvert p^{-\operatorname{Re}\rho_k}=\infty$ for each off-line zero $\rho_k$ ([R1-g, Proposition 5]).

Together, (b)–(d) say the violators must be built from infinite, non-absolutely-convergent tails whose zeros escape. These are exactly the features the constructions of [Gu] and [H] control only near a fixed point of the strip.

**Remark 6.3 (correction to SelbergClassCounterexampleCrossings). PROVED.** [R1-c, Open question 2] asks whether the corrections $u_p$ in Henriksson's contraction satisfy $\lvert u_p\rvert\ll_Np^{-12/25+\varepsilon}$, which would give a global zero-free region. They do not. Take $t\in[1/4,3/4]$, and let $x(t)\in(11/20,3/5)$ be the real zero of $F_t$ ([R1-c, Lemma 4.2]). The prime coefficients of $F_t$ are $-t$ on a finite set and $u_p$ elsewhere, and the Euler factors are $1/P_{c_p}(p^{-s})$ with unit-circle roots. If $\sum_p\lvert u_p\rvert p^{-x(t)}<\infty$, the Euler product would converge absolutely at $s=x(t)$: the remaining terms are $p^{-24s},p^{-25s}$ with $25x(t)>1$. All factors would then be nonzero, so $F_t(x(t))\ne0$, a contradiction. Hence
$$
\sum_p\lvert u_p(t)\rvert p^{-x(t)}=\infty\qquad(t\in[1/4,3/4]).
$$
Since $x(t)>11/20>13/25$, the bound $\lvert u_p\rvert\ll p^{-12/25+\varepsilon}$ fails for small $\varepsilon$. The proposed route to the half-strip $\{\sigma>c\}$ is closed. This is a direct instance of [R1-g, Proposition 5].

**Open 6.4.** Is GRH $\Pi^0_1$-complete on $\mathcal S^{\rm c}_\Phi$ for some datum of positive degree? By 6.2(a) this requires, at minimum, an unconditional GRH member. By 6.1 it would follow from any perturbative construction, in the style of [Gu] or [H], of violators around a known GRH-satisfying member with the same datum. No such construction exists: both methods randomise or replace the base Euler product at every prime.

---

## 7. A non-hyperarithmetical member

Let $d\ge7$ and $L=L(d,1)$. Fix a computable bijection $\langle k,j\rangle$ of $\mathbb N^2$ with $\mathbb N$. For a coefficient sequence $a$ put
$$
\rho_{k,j}(a)=\frac1{m_s}\sum_{p\in I_s}\frac{\lvert a(p)\rvert^2}p,\qquad s=\langle k,j\rangle .
$$
For a computable tree $T\subseteq\omega^{<\omega}$, let $\mathsf P_T(a)$ be the statement: "for every $k$ there is $x_k\in\mathbb N$ with $\lim_{j\to\infty}\rho_{k,j}(a)=4^{-x_k}$, and $(x_0,\dots,x_n)\in T$ for every $n$". This is arithmetical in $a$: it is $\forall n\,\exists\sigma\in T$ of length $n+1$, $\forall k\le n$, $\lim_j\rho_{k,j}=4^{-\sigma(k)}$, which is $\Pi^0_5$.

**Theorem 7.1. PROVED (on the basis of [Gu]).**

- **(a)** For every computable $T$: $T$ has an infinite path iff there is a primitive entire $F\in\mathcal S$ with datum $\Phi_{d,L}$, real coefficients and [Gu, eq. (unit)] such that $\mathsf P_T(a_F)$ holds. Consequently the set of $T$ for which such an $F$ exists is $\Sigma^1_1$-complete. The same holds with "$F\in\mathcal S$ of any datum".
- **(b)** There is a computable $T$ for which some such $F$ exists, but no $F\in\mathcal S$ with hyperarithmetical coefficients satisfies $\mathsf P_T$.

*Proof.* **If $x$ is a path.** Put $v(p)=2^{-x_k}$ on every $I_{\langle k,j\rangle}$, $j\ge0$. Gu's theorem applies to arbitrary $v$, and $L$ is uniform by Lemma 2.3. By (3.1),
$$
\Bigl\lvert\sum_{p\in I_s}\frac{\lvert a(p)\rvert^2-v(p)^2}{p}\Bigr\rvert\le\sum_{p\in I_s}\frac{\lvert\,\lvert a(p)\rvert^2-v(p)^2\rvert}{p}\longrightarrow0\qquad(s\to\infty),
$$
as the blocks of a convergent series. So $\rho_{k,j}\to4^{-x_k}$ as $j\to\infty$, and $\mathsf P_T(a_F)$ holds.

**Conversely**, $\mathsf P_T(a)$ defines the path $(x_k)$. It is arithmetical in $a$: each $x_k$ is the unique $x$ with $\lim_j\rho_{k,j}=4^{-x}$, a $\Pi^0_3(a)$ condition.

Existence of a path is $\Sigma^1_1$-complete for computable trees. The upper bound holds because "$a\in\mathcal S_\Phi$" is arithmetical and "$\exists a$" is a set quantifier.

For (b), take Kleene's computable tree that has paths but no hyperarithmetical path. If some $F$ with hyperarithmetical coefficients satisfied $\mathsf P_T$, the path it defines would be hyperarithmetical. $\square$

This is the Selberg-class analogue of the basis statement in the repository note HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete (Corollary C there; an unrefereed repository note). That note is not used as an input. The mechanism is different: here Gu's prescription theorem makes the prime-coefficient profile of a primitive member as free as an arbitrary function from primes to $[0,1]$, up to a summable error. Arithmetical conditions that are insensitive to summable errors therefore inherit the full $\Sigma^1_1$ complexity of path existence.

The predicate $\mathsf P_T$ is designed for the purpose. Analytic completeness of a natural Selberg-class question, such as zero sets in the strip or primitivity, is not obtained (§8, question 4).

---

## What is new relative to the sources

- **1.1:** a constructive first-moment lemma in the form needed here. It is standard in spirit; neither [Gu] nor [H] discusses computability.
- **2.1, 2.3:** new. A computable, deterministic derandomisation of Gu's sign lemma, uniform in the prescribed data; and the observation that Gu's $L$ is uniform in $v$. This closes the missing step of [R1-c, Proposition 6.1].
- **3.1:** new. An effectivity audit of Gu's construction: the decidable replacement $\mathcal B_0^\natural$, truncation of the $\ell^\infty$-type fixed point with an explicit far-field bound, and explicit tails for $E,U,K$.
- **4.1–4.4:** new. The exact levels of Selberg's Conjectures A and B on primitive members ($\Sigma^0_2$-complete; $\Pi^0_3$-complete in asymptotic form), and the $\emptyset'$-degree of $n_F$. [R1-c] had only $\Pi^0_1$-hardness, conditional on computable signs.
- **4.5:** an easy completeness result, plus the collapse of "agreement at almost all primes" to $\Pi^0_1$ via Murty–Murty.
- **5.1–5.3:** new, minor. $\Pi^0_1$-completeness of membership with a given datum on unit-circle Euler products, and $\Sigma^0_2$/$\Pi^0_2$ upper bounds for datum-free membership, degree and $U$-primitivity.
- **6.1–6.2:** a precise sufficient condition and barrier, sharpening [R1-c, Remark 5.2].
- **6.3:** a correction. The route proposed in [R1-c, Open question 2] is impossible, by [R1-g, Proposition 5].
- **7.1:** new. A member of $\mathcal S$ with an arithmetical prime-profile property and no hyperarithmetical example; $\Sigma^1_1$-completeness of the associated existence problem.

## Enumeration-only data

The program `blocks.cpp` (C++17, `g++ -O2`, under 10 s) is a sanity check only.

- **Blocks of primes.** Starting at $Y_0=100$, the first block with $\sum1/p\ge1$ ends at $b_1=325889$, with $m_1-1=2.4\cdot10^{-6}<1/b_0$. By $2\cdot10^8$ the next block has mass $0.409$, consistent with $b_s\approx\exp(e^{s}\log Y_0)$ growth.
- **Toy run of the greedy procedure of Lemma 1.1.** There were $40$ random clopen events with $\mu(E_l)\le2^{-l-2}$, some sharing coordinates. The procedure ended with estimator $0$ and hit no event.

## Open questions

1. **GRH.** Is GRH $\Pi^0_1$-complete for some fixed datum of positive degree? By Propositions 6.1 and 6.2 this is equivalent in practice to constructing GRH violators as effective coefficientwise perturbations of a GRH-satisfying member with the same datum, with off-line zeros escaping to the critical line or to infinite height.
2. **Primitivity.** Is $\mathcal S$-primitivity arithmetical? Is $U$-primitivity $\Pi^0_2$-complete? A first step would be a version of Gu's primitivity method for data $\Gamma(\lambda s+\mu)\Gamma(\lambda's+\mu')$ with two gamma factors, which would give primitive and imprimitive members with one datum.
3. **Membership without the unit-circle promise.** "$F\in\mathcal S$" is $\Pi^0_3$ at face value, because of the Ramanujan axiom $\forall\varepsilon\,\exists C\,\forall n$. Is it $\Pi^0_3$-complete? This would need Gu-type constructions with local roots of modulus $p^{\theta_p}$, $\theta_p\to0$ at a controlled rate.
4. **Natural analytic completeness.** Is there a natural $\Sigma^1_1$-complete question about $\mathcal S$, such as prescribed zero sets in the strip or the existence of a factorisation with prescribed invariants, rather than the designed predicate of Theorem 7.1?
5. **Strong multiplicity one for thin sets.** Combining with the repository note SelbergClassCounterexampleCrossings (StrongMultiplicityOneFailsForThinExceptionalSets.md): what is the level of "$\sum_{p:\,a_F(p)\ne a_G(p)}1/p<\infty$" on $\mathcal G$? It is $\Sigma^0_2$. Hardness needs sign-stable comparisons, and the signs of Theorem 2.1 depend on the whole of $v$.
