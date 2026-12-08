# Threshold gates in the sum-product counting engine of "The Exponential Time Hypothesis is False"

Status: written proof, not independently audited.

Throughout, "the paper" is OpenAI, *The Exponential Time Hypothesis is False* (17/25 October 2026). Its Theorem 1.1 and its internal statements are used as named hypotheses. Everything marked PROVED is proved here, either from scratch or from the named statements of the paper.

## 0. The engine being used

The paper's counting routine (its Section 3 and Section 4) is the following.

**Engine (paper, Proposition 3.4 with Lemmas 4.7 and 4.8).** Let $\mathcal A$ be a commutative $\mathbb Q$-algebra and let $(\Phi_f)_{f\in\mathcal F}$ be polynomial factors, factor $f$ reading the variables $I_f\subseteq[n]$. Give every incidence $(f,v)$ its own indeterminate $Y_{f,v}$ and let $d$ bound the total degree of $\prod_f\Phi_f((Y_{f,v})_{v\in I_f})$ over $\mathcal A$ (paper (3.2)). Put $w=\max|I_f|$, $b=\max_v\#\{f: v\in I_f\}$, $M=\sum_f|I_f|$ with $n\le M\le bn$. Choose integers $r\ge2$, $1\le R<Q$, $0<\tau\le1/2$, $D=r^{2Q}$ with
$$2(b+w)D^2\le M,\qquad 2Qr^2\le n,\qquad \Pr[\mathrm{Bin}(Q,\tfrac{r-1}{2r})\notin\mathcal I]\le \tfrac{\tau}{rb}$$
for an interval $\mathcal I$ of $R$ consecutive integers. Then
$$Z=\sum_{x\in\{0,1\}^n}\prod_f\Phi_f(x_{I_f})$$
is computed by examining at most $2QrC_q(2D+1)^{2\tau n}2^{2n/r}$ Boolean vectors, where $q=\lfloor dR/Q\rfloor$ and $C_q=\sum_{s\le\min(q,n)}2^s\binom ns$ (paper (3.5), (3.14)). Per vector, each factor is evaluated once in $\mathcal A[z]/(z^{q+1})$ at a non-Boolean point. With the parameters of Lemma 4.8 ($r\asymp\sqrt{\log n}/(\log\log n)^2$, $Q\asymp\log n/\log\log n$, $R\asymp\sqrt{\log n}$, $\tau=1/(r\lceil\log_2n\rceil)$) and $d=O(n)$ the cost is $2^{O(n(\log\log n)^2/\sqrt{\log n})}$ (paper (3.16), (4.18)). Variables of large incidence are removed by branching, at a cost of $2^{n/\sqrt{\log n}}$ branches (paper Section 5.5).

Nothing in Proposition 3.4 refers to clauses, to $\mathbb F_2$ or to bounded width. Clauses and $\mathbb F_2$ enter only through the factors chosen in Sections 5 and 6 of the paper.

## 1. A threshold gate is one factor, with no auxiliary variables

A threshold gate $G(x)=[\sum_{i\in I}a_ix_i\ge\theta]$ has integer weights. Write $A=\sum_i|a_i|$ for its weight sum and $w=|I|$ for its fan-in. Let $\widetilde G$ be its multilinear extension over $\mathbb Q$.

**Lemma 1.1 (PROVED).** Let $\mathcal R$ be a commutative $\mathbb Q$-algebra. For $y\in\mathcal R^I$, $\widetilde G(y)$ can be computed with $\mathrm{poly}(w,A)$ operations in $\mathcal R$. Its degree is $\deg\widetilde G\le w$.

*Proof.* First make every weight nonnegative: if $a_i<0$, substitute $x_i\mapsto1-x_i$ and $\theta\mapsto\theta-a_i$. This substitution is affine, so it preserves multilinearity and degree. Now let $U$ be a fresh indeterminate and put
$$P(U)=\prod_{i\in I}\bigl(1-y_i+y_iU^{a_i}\bigr)\in\mathcal R[U],\qquad \widetilde G(y)=\sum_{s\ge\theta}[U^s]P(U).$$
The right-hand side is multilinear in $y$. On a Boolean $y$ we get $P=U^{\sum a_iy_i}$, so it equals $G(y)$. A multilinear polynomial is determined by its values on the cube, so the right-hand side is $\widetilde G$. The product has degree at most $A$ in $U$ and is formed with $O(wA)$ ring operations. $\square$

**Corollary 1.2 (the seed is refuted).** The seed claimed that the engine can take a threshold gate only through $\Theta(n\log n)$ auxiliary Boolean variables. That is false. One threshold gate with polynomial weight sum is a single factor of the engine. It reads its $w$ input variables, introduces no new summation variable, and costs exactly $\deg\widetilde G\le w$ in the degree budget $d$. The paper's Appendix D, Theorem D.1 (tensor contraction), also takes it as one vertex of degree $w$, with arbitrary weights.

**Comparison with Tseitin encoding.** For majority gates, weights $\pm1$, an adder tree with $O(w)$ binary gates and the circuit-to-3-CNF reduction give $O(w)$ auxiliary variables. This is linear, not $\Theta(w\log w)$. For weights up to $n^{c}$, carry-save addition costs $O(w\log n)$ gates. The native factor saves exactly this $\log n$.

## 2. Depth-two threshold circuits with linearly many wires

A *wSYM∘THR circuit* has bottom threshold gates $G_1,\dots,G_s$ and a top gate that is an arbitrary function $\phi$ of the integer $\Sigma(x)=\sum_g\alpha_gG_g(x)$, with integer $\alpha_g$. Its bottom wire count is $W=\sum_g w_g$. Top AND, OR, MAJ, THR and SYM gates are the special cases.

**Theorem 2.1 (CONDITIONAL on the paper's Proposition 3.4, Lemma 4.7 and Lemma 4.8 together with its Appendix B bit-complexity bounds).** Fix $c>0$. Let $C$ be a wSYM∘THR circuit on $n$ variables with these properties:
- $\sum_g|\alpha_g|\le n^{O(1)}$;
- every bottom weight sum is at most $n^{O(1)}$;
- every bottom fan-in is at most $n^{0.9}$;
- $W\le cn$.

Then the whole distribution $(\#\{x:\Sigma(x)=j\})_j$, and hence $\#\{x:C(x)=1\}$, can be computed deterministically in $2^{O_c(n(\log\log n)^2/\sqrt{\log n})}$ time and polynomial space.

*Proof.* Replace each $G_g$ with $\alpha_g<0$ by $1-G_g$, which is again a threshold gate. This shifts $\Sigma$ by a known constant, so we may take $\alpha_g\ge0$. Put $S=\sum_g\alpha_g$ and $\mathcal A=\mathbb Q[Z]/(Z^{S+1})$. Use the factors
$$\Phi_g=1+(Z^{\alpha_g}-1)\,\widetilde G_g\qquad(g\le s),$$
together with the neutral factors $1$ on $\{v\}$ that the paper adjoins. On Boolean $x$, $\prod_g\Phi_g(x)=Z^{\Sigma(x)}$, so $Z=\sum_xZ^{\Sigma(x)}$ is the generating polynomial of the distribution. The product has degree $d\le\sum_g\deg\widetilde G_g\le W\le cn$, and $M\le W+n\le(c+1)n$.

Apply the branching step of Section 5.5 of the paper. Fix the $\le M/b_0\le n/\sqrt{\lambda}$ variables of fan-out above $b_0=\lceil M/n\rceil\lceil\sqrt\lambda\rceil$, where $\lambda=\lceil\log_2n\rceil$. On each branch $b\le b_0\le\lambda^2$ for large $n$. Lemma 4.8 of the paper uses the scope bound $w$ only in the inequality $2(b+w)D^2\le M$. Its $D$ satisfies $D^2\le 2^{\lambda/64}\le(2n)^{1/64}$, and $n'\ge n/2$ free variables remain, so $2(b+w)D^2\le M'$ holds for $w\le n^{0.9}$ and large $n$. The tail condition involves only $b$. Lemma 4.8 therefore supplies a design with the exponent bound (4.18), and Proposition 3.4 gives the cost $2^{O((d/n+1)n\nu^2/\sqrt\lambda)}$ per branch, with $\nu=\lceil\log_2\lambda\rceil$.

Each factor is evaluated by Lemma 1.1 in $\mathcal R=\mathcal A[z]/(z^{q+1})$ with $\mathrm{poly}(n)$ operations. Summing over the $2^{n/\sqrt\lambda}$ branches gives the bound. $\square$

**Status of Theorem 2.1.** The weakest step is bit complexity. The paper's Appendix B bounds coefficient sizes only for its own factors. For the factors here, the factor values are products of at most $w_g$ substituted linear forms with coefficients of $O(Q\log Q)$ bits, together with $U$-coefficients of size at most $2^{O(w_g\log n)}$. A routine repetition of Appendix B gives polynomial bit length, but that repetition is not written out here.

Theorem 2.1 also follows from the paper's Theorem D.1: one vertex per gate, the $V$-weight form of Appendix D.2, total edge count $n+W$. So it is a consequence of the asset rather than a new algorithm. Its interest is that it refutes ETH-style hardness for linear-wire depth-two threshold circuits with polynomial weights. The paper's own route, through Tseitin and Theorem 1.1, does not quite reach that class: it needs $O(W\log n)$ variables, which is superlinear when weights are polynomial.

Prior results in this regime are KNOWN, and Theorem 2.1 beats them on savings but not on size. Impagliazzo–Paturi–Schneider (FOCS 2013) treat depth-two threshold circuits with $cn$ wires. Chen–Santhanam–Srinivasan (CCC 2016) treat depth-$d$ threshold circuits with $n^{1+\varepsilon_d}$ wires. Both have savings far below $2^{\Omega(n)}$. Chen–Santhanam–Srinivasan reach polynomially more wires than Theorem 2.1.

## 3. A limit of the Section 3–4 routine: product degree $\Omega(n\sqrt{\log n})$ is fatal

**Theorem 3.1 (PROVED; a statement about the routine).** There are absolute constants $c_1>0$ and $Q_0$ with the following property. Run Proposition 3.4 with any design produced by Lemma 4.7, under that lemma's hypotheses, with $Q\ge Q_0$, using the paper's choice $q=\lfloor dR/Q\rfloor$. Then the routine performs at least $C_q$ restricted-sum evaluations, and
$$q\ \ge\ c_1\,\frac{d}{\sqrt{\log_2 M}}-1 .$$
Hence if $d\ge (n/3+2)\sqrt{\log_2M}/c_1$, the routine examines more than $2^{1.25n}/(n+1)$ Boolean vectors, which is more than exhaustive search.

*Proof.* (i) *Window width.* Lemma 4.7 requires an interval $\mathcal I$ of $R$ consecutive integers with $\Pr[W\notin\mathcal I]\le\tau/(rb)\le1/4$, where $W\sim\mathrm{Bin}(Q,p)$, $p=(r-1)/(2r)\in[1/4,1/2)$. So $\sigma^2=Qp(1-p)\ge3Q/16$. By the Berry–Esseen theorem, with absolute constant $C_{BE}$,
$$\Pr[W\in\mathcal I]\le\Pr[N(Qp,\sigma^2)\in[\min\mathcal I-\tfrac12,\max\mathcal I+\tfrac12]]+\frac{C_{BE}}{\sigma}\le\frac{R}{\sigma\sqrt{2\pi}}+\frac{C_{BE}}{\sigma}.$$
For $Q\ge Q_0$ the last term is at most $1/4$. Then $3/4\le R/(\sigma\sqrt{2\pi})+1/4$ gives $R\ge\sigma\sqrt{2\pi}/2\ge c_0\sqrt Q$.

(ii) *Few points.* Lemma 4.7 (through Lemma 4.5) requires $2(b+w)D^2\le M$ with $D=r^{2Q}\ge 2^{2Q}$. So $2^{4Q}\le M$, that is, $Q\le\tfrac14\log_2M$.

(iii) Combining (i) and (ii), $R/Q\ge c_0/\sqrt Q\ge 2c_0/\sqrt{\log_2M}$, so $q\ge dR/Q-1\ge 2c_0d/\sqrt{\log_2M}-1$. Take $c_1=2c_0$.

(iv) The routine (paper Section 3.4) evaluates one restricted sum for every pair $U\subseteq E\subseteq[n]$ with $|E|\le q$. Each evaluation examines at least one vector, so the count is at least $C_q$. If $q\ge n/3$, then
$$C_q\ge2^{\lceil n/3\rceil}\binom{n}{\lceil n/3\rceil}\ge\frac{2^{n/3}\,2^{H(1/3)n}}{n+1}\ge\frac{2^{1.25n}}{n+1},$$
because $H(1/3)>0.918$. $\square$

*Remarks.*
- For $M\le n^{O(1)}$ the threshold of Theorem 3.1 is $d=\Theta(n\sqrt{\log n})$. The paper's parameters reach $d$ up to $n\sqrt{\log n}/(\log\log n)^2$ with savings $2^{\Omega(n)}$. Retuning to $r=O(1)$ appears to reach $n\sqrt{\log n/\log\log n}$, but that retuning is not checked here. The gap to Theorem 3.1 is at most $\mathrm{poly}(\log\log n)$.
- Theorem 3.1 says nothing about other ways to build designs satisfying Definition 3.1. It also says nothing about Appendix D, whose tensor contraction carries its own $\sqrt{\log}$ loss.

## 4. Degree of threshold factors, including the mod-$2^\ell$ truncation

**Lemma 4.1 (KNOWN).** For odd $w$, $\mathrm{MAJ}_w$ has a nonzero Fourier coefficient on every odd-size set, including $[w]$ (O'Donnell, *Analysis of Boolean Functions*, Section 5.3). Hence $\deg_{\mathbb Q}\widetilde{\mathrm{MAJ}}_w=w$.

**Lemma 4.2 (PROVED).** Let $1\le\theta\le w$ and $T(x)=[\,|x|\ge\theta\,]$ on $\{0,1\}^w$. Then $\deg_{\mathbb F_2}T\ge 2^{a}>(w-\theta+1)/2$, where $2^a$ is the largest power of two with $2^a\le w-\theta+1$.

*Proof.* A symmetric function has an $\mathbb F_2$-representation $\sum_jc_je_j(x)$, and $e_j(x)\equiv\binom{|x|}{j}\pmod 2$. If the degree were below $2^a$, then by Lucas' theorem every $\binom{L}{j}\bmod2$ with $j<2^a$ depends only on $L\bmod 2^a$. So $T$ would satisfy $T(L)=T(L+2^a)$ whenever $0\le L<L+2^a\le w$, writing $T(L)$ for the value at weight $L$. Take $L=\theta-1$: then $T(L)=0$ and $T(L+2^a)=1$, a contradiction. $\square$

**Proposition 4.3 (PROVED).** Consider a one-factor-per-gate encoding of a wSYM∘THR or AND∘THR circuit: one factor per bottom gate, over $\mathcal A=\mathbb Q[Z]/(Z^{S+1})$ (or $\mathcal A=\mathbb Q$), each factor $1+(Z^{\alpha}-1)\widetilde G$ (or $\widetilde G$). Then the routine's degree parameter satisfies $d=\sum_g\deg\widetilde G_g$. This is $W$ when the bottom gates are majorities of odd fan-in.

Now suppose instead that one works over $\mathcal A_\ell=\mathbb Q[V]/(V^\ell)$, as in Lemmas 5.1 and 5.2 of the paper, with factors $B_g=\sum_{j<\ell}V^j\beta_{g,j}$. Suppose $\beta_{g,0}$ is an integer polynomial congruent on the cube to $G_g$ modulo 2. This is the defining property of the $h$-power form, where $V^j$-coefficients are divisible by $2^j$ at integer points. Then still $d\ge\sum_g\deg_{\mathbb F_2}G_g\ge\sum_g(w_g-\theta_g+1)/2$.

*Proof.* The incidence indeterminates of different factors are distinct, so the leading forms multiply in the integral domain $\mathbb Q[Y]$. In the first case each leading form is a unit of $\mathcal A$ times a nonzero rational form: $Z^\alpha-1$ has constant term $-1$, so it is a unit. Degrees therefore add. In the second case, the $V^0$-coefficient of the product is $\prod_g\beta_{g,0}$. Its degree is $\sum_g\deg\beta_{g,0}$. Reducing $\beta_{g,0}$ modulo 2 and multilinearising can only lower its degree, and doing so yields the $\mathbb F_2$-representation of $G_g$. Condition (3.2) bounds every $V$-coefficient, so $d\ge\deg\prod_g\beta_{g,0}$. Apply Lemma 4.2. $\square$

**Corollary 4.4 (PROVED: obstruction for the direct encoding).** Combine Theorem 3.1 with Proposition 4.3. Let $C$ be a MAJ∘MAJ, THR∘MAJ or AND∘MAJ circuit, or more generally one whose bottom thresholds satisfy $\sum_g(w_g-\theta_g+1)\ge 2W/K$. If its bottom wire count satisfies $W\ge C_K\,n\sqrt{\log n}$, then the Section 3–4 routine applied to its one-factor-per-gate encoding costs more than $2^n$. This holds with or without the $Z$-tracking and with or without the $V$-truncation.

In particular, every polynomial-size threshold class whose hard instances have $n^{1+\varepsilon}$ wires is out of reach of this route. That includes the current frontiers for THR∘THR and MAJ∘MAJ, and depth-two threshold circuits with $n^{1+\varepsilon}$ wires.

**What Corollary 4.4 does not cover (OPEN).** It does not cover encodings that are not one factor per gate. Examples are factors computing several gates jointly with shared incidences, auxiliary summation variables, or algebras with other nilpotent bookkeeping. A lower bound against all product representations $\sum_x\prod_f\Phi_f$ with small scopes and degree $o(n\sqrt{\log n})$ would itself be a lower bound for a restricted circuit model. It is not attempted.

## 5. Class-by-class verdict

| Class | Known before | What the engine gives | Verdict |
|---|---|---|---|
| SYM∘$k$-CNF, THR∘$k$-CNF, poly size $m=n^t$ | Sakai–Seto–Tamaki–Teruyama, ECCC TR15-136: SAT for SYM∘AND in $2^{n-n^{1/O(t)}}$, including Max-SAT with $n^t$ clauses; weighted symmetric version MFCS 2016. Single degree-$k$ PTF by memoisation, savings $\tilde\Omega(n^{1/k})$. Max-SAT with $cn$ clauses: Alman–Chan–Williams 2016, $2^{n-n/O(c^{1/3}\log^{7/3}c)}$ | Native clauses with $Z$-tracking: $d=km$, so nontrivial only for $m\le C n\sqrt{\log n}/k$. Disjoint sparsification preserves the satisfying set, not the number of satisfied clauses, so the paper's reduction to sparse formulas does not apply to a SYM or THR top | KNOWN in size; engine gives larger savings ($2^{o(n)}$ at $m=O(n)$, which already follows from Theorem 1.1 by Tseitin) but no new size range. KILLED for lower bounds |
| $k$-CNF∘THR, AC⁰∘THR, ACC⁰∘THR | Williams STOC 2014: ACC⁰∘THR of size $2^{n^\varepsilon}$, SAT in $2^{n-n^\delta}$ (contains $k$-CNF∘THR and AC⁰∘THR) | AND∘(OR$_k$∘THR) factors: $d\approx$ total wires $\le Cn\sqrt{\log n}$. The parity-test compression of the paper's Section 6 needs violation indicators of degree = fan-in (Lemma 4.2), so it does not help | KNOWN dominates. KILLED |
| THR∘THR, MAJ∘MAJ, poly size | Kane–Williams STOC 2016 lower bounds ($n^{1.5}$ gates, $n^{2.5}$ wires, for functions in P); Chen–Santhanam–Srinivasan algorithms at $n^{1+\varepsilon_d}$ wires; frontier per Chen–Tal–Wang ECCC TR26-039 (not re-read here) | Theorem 2.1 up to $W\approx n\sqrt{\log n}/\mathrm{polyloglog}$; Corollary 4.4 blocks $W\ge Cn\sqrt{\log n}$ | No new algorithm at polynomial size. Obstruction PROVED for the direct encoding |
| THR∘THR with $s\le\varepsilon n/\log n$ bottom gates, any wires, poly weights | Split-and-list on partial-sum vectors ($n^{O(s)}$ distinct values per half) gives $2^{(1/2+O(\varepsilon))n}$ (folklore) | The engine's measurements are the same idea; no gain | KNOWN |

## 6. Consequences for lower bounds: the exact gap

The Chen–Williams theorem (CCC 2019, Theorem 5) needs, for every polynomial size $n^c$, a $\delta$-CAPP algorithm for AND$_2$/OR$_2$/XOR$_2$∘THR∘THR (or Gap-UNSAT for AND$_3$∘THR∘THR) running in $2^n/n^{\omega(1)}$. The engine handles the top AND or XOR of a few copies without trouble, but only at bottom wire count $W\le Cn\sqrt{\log n}$. The missing factor is $n^{c-1}/\sqrt{\log n}$ in wires, for every $c$.

The Murray–Williams (NQP) and Chen–Lyu–Williams (almost-everywhere) versions need algorithms at every polynomial size, or beyond, as well. So **NEXP ⊄ THR∘THR is not advanced (OPEN)**.

What the engine does supply is a nontrivial algorithm for threshold circuits with $O(n\sqrt{\log n}/\mathrm{polyloglog})$ wires. Turning that into an E$^{\rm NP}$ wire lower bound for unbounded-depth threshold circuits requires the local-reduction bookkeeping of Williams 2013 and Jahanjou–Miles–Viola for wires rather than gates. That is not done here. For depth two, any such bound is weaker than the known Kane–Williams bounds, which hold for functions in P.

To close the gap through this engine, one would need a counter for $\sum_x\prod_f\Phi_f$ whose cost stays below $2^n/n^{\omega(1)}$ at product degree $d=n^{1+\varepsilon}$. Theorem 3.1 shows that the Taylor-recovery step of the paper cannot give this: it needs $q=dR/Q<n/3$, while $R/Q=\Omega(1/\sqrt{\log M})$.
