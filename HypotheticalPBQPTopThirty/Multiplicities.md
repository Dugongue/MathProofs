# Representation-theoretic multiplicities under a hypothetical P = BQP

**Status.** Theorem W, Proposition E and Lemma B1: written proofs, not independently audited. Theorem A: independently audited: correct; known in substance (see §2). Theorem B: GAP (conditional on one character-sum estimate). Statements marked "(cited from memory, not re-checked)" rely on literature that was not re-read for this manuscript.

**Hypotheses.** (L) $\mathsf P=\mathsf{BQP}$ for languages; (Pr) $\mathsf{PromiseP}=\mathsf{PromiseBQP}$; (S) classical sampling of quantum output distributions. Verdict tags: SOUND, GAP, OPEN.

**Portfolio entries.** Result #28 in the MathProofs top-thirty list ([Panova's central rectangular Kronecker asymptotic](../CentralKroneckerAsymptotics)) and result #29 ([maximal diagonal plethysm growth](../NamedResearchTargets/Plethysm.md)); also results #6 ([determinant border partition rank](../HeadlineResearchProofs/DeterminantBorderRank.md)) and #17 ([exact matrix and diagram proof degrees](../MatrixInverseAxioms/RESULTS.md)), and the GCT approach to determinant versus permanent.

**Quantum algorithms considered.** The estimators of Bravyi–Chowdhury–Gosset–Havlíček–Zhu (BCGHZ, [arXiv:2302.11454](https://arxiv.org/abs/2302.11454): Lemma 1, $g=\mathrm{Tr}\,P/(d_\lambda d_\mu d_\nu)$; Corollaries 1–2, scaled Kronecker coefficients in #BQP and positivity in QMA; Lemma 2, a sampler for $p(\nu)=g\,d_\nu/(d_\lambda d_\mu)$, where additive error $\varepsilon$ gives $g\pm\varepsilon\,d_\lambda d_\mu/d_\nu$), Ikenmeyer–Subramanian ([arXiv:2307.02389](https://arxiv.org/abs/2307.02389): Kronecker and plethysm coefficients in #BQP), Larocca–Havlíček ([arXiv:2407.17649](https://arxiv.org/abs/2407.17649): Theorem 1 with cost $(d_\lambda/d_\mu)^2$, Theorem 3, Conjecture 1 on a plethysm speedup, Conjecture 2 on Kronecker coefficients, since disproved), Panova ([arXiv:2502.20253](https://arxiv.org/abs/2502.20253): Theorem 1.1, Kronecker coefficients in $\tilde O(n^{4k^2+1})$ when $f^\lambda\le n^k$), and Christandl–Harrow–Panova–Posta–Walter (CHPPW, [arXiv:2602.08441](https://arxiv.org/abs/2602.08441): branching multiplicities for products of GL are in #BQP and in GapP).

## 0. Results

| Item | Statement | Hypotheses | Status |
| --- | --- | --- | --- |
| W | GCT padded-permanent windows are invisible to every dimension-normalised quantum estimator: total weight $\exp(-\Omega(dn))$. | (Pr), even (S) | SOUND |
| A | The maximal two-row diagonal plethysm (equivalently, the maximal two-row square Kronecker coefficient) is $\sim\frac{3\sqrt2}{\pi\sqrt e}\,4^n n^{-7/2}$, with maximisers one standard deviation below the centre. | none | independently audited: correct; known in substance |
| B | The BCGHZ window for square-rectangle Kronecker coefficients is empty: $\max_\nu g(R,R,\nu)d_\nu/d_R^2\to0$ superpolynomially. | (Pr) | GAP: one explicit character-sum estimate |
| E | Rounding lemma: (L), not (Pr), suffices for exact multiplicities wherever the quantum additive error is below the integer spacing. Kronecker coefficients are in $\mathsf{FP}$ on $\lbrace d_\lambda d_\mu\le n^kd_\nu\rbrace$, strictly beyond Panova's $f^\lambda\le n^k$. | (L) | SOUND (immediate from BCGHZ; the regime extension is new) |

## 1. Theorem W: quantum invisibility of the GCT padded window

**Setting.**
- Geometric complexity theory compares the $\mathrm{GL}_{n^2}$-orbit closures of $\det_n$ and of the padded permanent $z^{n-m}\mathrm{perm}_m$ inside $\mathrm{Sym}^n(\mathbb C^{n^2})$.
- Kadish–Landsberg (cited from memory, not re-checked): every $\lambda\vdash dn$ occurring in $\mathbb C[\overline\Omega(z^{n-m}\mathrm{perm}_m)]_d$ has $\lambda_1\ge d(n-m)$. Define the window $W_{KL}=\lbrace\lambda\vdash dn:\lambda_1\ge d(n-m),\ \ell(\lambda)\le n^2\rbrace$. Every multiplicity obstruction for "$z^{n-m}\mathrm{perm}_m\in\overline\Omega(\det_n)$" sits at some $\lambda\in W_{KL}$.
- The multiplicities involved are bounded above by:
  - (i) the plethysm coefficient $a_\lambda(d[n])$, the multiplicity in $\mathrm{Sym}^d(\mathrm{Sym}^n\mathbb C^{n^2})$, since $\mathbb C[\overline\Omega]_d$ is a quotient of it;
  - (ii) for the determinant, the symmetric rectangular Kronecker coefficient $sk(\lambda,n^d)\le g(\lambda,n^d,n^d)$ (Bürgisser–Landsberg–Manivel–Weyman, cited from memory, not re-checked).
- The quantum algorithms listed above estimate exactly the following dimension-normalised weights to additive $1/\mathrm{poly}$ (for exact sampling see BCGHZ Lemma 2 and Larocca–Havlíček Theorem 1):
  - (K) $p(\lambda)=g(\lambda,n^d,n^d)\cdot d_\lambda/d_{n^d}^2$, the weight of the $\lambda$-isotypic part of $V_{n^d}\otimes V_{n^d}$ on the $S_N$ side, $N=dn$;
  - (GL) $w(\lambda)=a_\lambda(d[n])\cdot\dim S_\lambda(\mathbb C^k)/\dim\mathrm{Sym}^d(\mathrm{Sym}^n\mathbb C^k)$, with $k=n^2$. This is the CHPPW acceptance probability on the maximally mixed state, without the fixed-basis-state check.

**Theorem W.** Let $C\ge1$ be fixed, and suppose $m\le n/\log^2n$ and $16\le d\le n^C$. Then
- (K) $\sum_{\lambda\in W_{KL}}p(\lambda)\le\exp\big(-2dn\log(\min(n,d)/(2e))+3dm\log(dn)+O(dm)\big)$;
- (GL) $\sum_{\lambda\in W_{KL}}w(\lambda)\le\exp\big(-dn(\log\min(n,d)-1.7-o(1))\big)$.

Both are $\exp(-\Omega(dn\log n))$ for $d\ge n^{\Omega(1)}$, and $\exp(-\Omega(dn))$ for every $d\ge16$.

**Proof of (K).**
1. Kronecker coefficients are symmetric, so $g(\lambda,R,R)$ is the multiplicity of $V_R$ in $V_R\otimes V_\lambda$. Hence $g(\lambda,R,R)\le d_Rd_\lambda/d_R=d_\lambda$, and $p(\lambda)\le d_\lambda^2/d_R^2$.
2. Put $s=N-\lambda_1\le dm$. Branching from $S_N$ to $S_{\lambda_1}\times S_s$ gives $d_\lambda\le\binom Ns d_{\bar\lambda}\le\binom Ns\sqrt{s!}\le(eN/s)^ss^{s/2}$. Here $\bar\lambda$ is $\lambda$ with its first row removed, and $d_\mu\le\sqrt{\lvert\mu\rvert!}$.
3. Every hook of the rectangle $n^d$ is at most $n+d-1$, so $\log d_R\ge\log N!-N\log(n+d)\ge N\log(N/(e(n+d)))\ge N\log(\min(n,d)/(2e))$.
4. Hence $\log p(\lambda)\le2s\log(eN/s)+s\log s-2N\log(\min(n,d)/(2e))$.
5. The number of $\lambda$ in $W_{KL}$ is at most $\sum_{s\le dm}p(s)\le e^{O(\sqrt{dm})}$, where $p(s)$ is the partition number. Bounding the $s$-terms by $3dm\log(dn)$ ($s\le dm$, $N=dn$) gives (K).

**Proof of (GL).**
1. *Multiplicity.* $a_\lambda$ is at most the multiplicity of the weight $\lambda$ in $\mathrm{Sym}^d\mathrm{Sym}^n\mathbb C^k$. That equals the number of multisets of $d$ degree-$n$ monomials with product $x^\lambda$.
   - Strip $x_1$: such a multiset is determined by its multiset of non-constant $x_1$-free cofactors, which multiply to $x^{\bar\lambda}$ of degree $s$.
   - The number of such factorisations is at most the number of maps from the $s$ letters of $x^{\bar\lambda}$ to $d$ slots.
   - So $a_\lambda\le d^s$.
2. *Dimension.* By Pieri, $\lambda/\bar\lambda$ is a horizontal strip of size $\lambda_1$, so $S_\lambda\subset\mathrm{Sym}^{\lambda_1}\otimes S_{\bar\lambda}\subset\mathrm{Sym}^{\lambda_1}\otimes(\mathbb C^k)^{\otimes s}$. Hence $\dim S_\lambda\le\binom{\lambda_1+k-1}{k-1}k^s\le(e(1+n/d))^{dn}k^s$, using $\lambda_1\le dn$ and $k-1<n^2$.
3. *Ambient.* $\dim\mathrm{Sym}^d(\mathrm{Sym}^n\mathbb C^k)\ge Q^d/d!$ with $Q=\binom{n+k-1}{n}\ge(k/n)^n=n^n$.
4. Hence $\log w\le s\log(dk)+dn(1+\log(1+n/d))+d\log d-dn\log n$.
   - **$d\ge n$:** $\log(1+n/d)\le\log2$. With $s\le dm$, $m\le n/\log^2n$ and $\log d\le C\log n$, the terms $s\log(dk)$ and $d\log d$ are $o(dn)$. So $\log w\le-dn(\log n-1-\log2-o(1))$.
   - **$16\le d<n$:** $\log(1+n/d)\le\log(2n/d)$. So $\log w\le-dn(\log d-1-\log2)+3dm\log n+d\log d=-dn(\log d-1.7-o(1))$.
5. Summing over the $e^{O(\sqrt{dm})}$ labels gives (GL). ∎

**Consequences.**
- **(i) Under (Pr).** Run the BCGHZ, Larocca–Havlíček or CHPPW estimators deterministically at any additive accuracy $1/\mathrm{poly}(n)$. On every $\lambda$ that could carry a padded multiplicity obstruction, the output is consistent with 0. So the hypothesis supplies no information toward certifying or refuting any multiplicity obstruction for $\det$ versus padded $\mathrm{perm}$.
- **(ii) Under (S).** Even exact classical sampling of these distributions hits $W_{KL}$ with probability $\exp(-\Omega(dn))$.
- **(iii) Scale $n\asymp m^3$.** At $m=n^{1/3}\le n/\log^2n$, Theorem W applies with exponent $-\Omega(dn\log n)$ for polynomial $d$. This is the scale of a cubic lower bound $\underline{dc}(\mathrm{perm}_m)=\Omega(m^3)$ on border determinantal complexity. Such a bound has been announced; here it is treated only as an assumption. If it holds, P = BQP (in any of the forms (L), (Pr), (S)) can neither re-derive nor contradict it through GCT multiplicities. This is consistent with such a bound being geometric rather than representation-theoretic.
- **(iv) Variants.** The same proof works with $n^d$ replaced by any rectangle whose hooks are $\le n+d$, and for the multiplicities of the $\det$-orbit (not its closure), which are bounded by (i) and (ii).

**Scope.**
- The Kadish–Landsberg $\lambda_1$ bound and the inequality $sk\le g$ are used as quoted (cited from memory, not re-checked; both standard).
- Only dimension-normalised estimators are covered. An estimator normalised by something other than the dimension of the ambient isotypic space, for example by restricting to a small subrepresentation, is not excluded. No such efficient algorithm for orbit-closure multiplicities is known; the coordinate ring of an orbit closure has no known group-theoretic BQP description.

## 2. Theorem A: the maximal two-row square coefficient

**Attribution.** Theorem A is an explicit corollary of Melczer–Panova–Pemantle, [arXiv:1805.08375](https://arxiv.org/abs/1805.08375), Corollary 6 (taken with $p_j\equiv1/2$). The identification of result #28 with the length-two case of result #29 is stated in Panova's survey, [arXiv:2305.02553](https://arxiv.org/abs/2305.02553), §6.3. The underlying rectangle identity is due to Pak–Panova (as stated there). What is ours is only the explicit constant $3\sqrt2/(\pi\sqrt e)$ and the maximiser location $u=1/\sqrt6$ (one standard deviation below the centre), each a one-line calculus step from the local limit profile. An independent audit confirmed the statement and proof as correct and known in substance.

**Identity.** For $\lambda=(n^2-r,r)$ with $0\le r\le n^2/2$,
$$a_\lambda(h_n[h_n])=P_r-P_{r-1}=g((n^n),(n^n),\lambda),$$
where $P_r$ counts partitions of $r$ inside an $n\times n$ box. The first equality is Cayley–Sylvester; the second is the Pak–Panova rectangle identity used in result #28. So result #28 is the central value of the length-two family of result #29. A C++ computation verified the identity exactly for every $r$ at $R=2^2,3^3,4^2,4^3,4^4,5^5,6^4,6^5$.

**Theorem A.** Put $\Phi(u)=\frac{6\sqrt3}{\pi}\,u\,e^{-3u^2}$. Then, uniformly in $1\le r\le n^2/2$,
$$P_r-P_{r-1}=4^nn^{-7/2}\Big[\Phi\Big(\frac{n^2/2-r+1/2}{n^{3/2}}\Big)+o(1)\Big].$$
Consequently
$$M_2(n):=\max_{\lambda\vdash n^2,\ \ell(\lambda)=2}a_\lambda(n[n])=\frac{3\sqrt2}{\pi\sqrt e}\,4^nn^{-7/2}(1+o(1))\approx0.8191\cdot4^nn^{-7/2},$$
and every maximiser has $r=n^2/2-n^{3/2}/\sqrt6+o(n^{3/2})$, that is, one standard deviation $\sigma_n=n\sqrt{(2n+1)/12}$ below the centre. The same holds for the maximal two-row Kronecker coefficient of two $n\times n$ squares.

**Proof.** We use the notation and estimates (2)–(7) of the [proof of result #28](../CentralKroneckerAsymptotics/PROOF.md).
1. **Exact integral.** For $r\le n^2/2$ set $\varepsilon=n^2/2-r$. The derivation of equation (2) there, with the central offset replaced by $\varepsilon$, gives exactly
   $$D_r:=P_r-P_{r-1}=4^n(2\pi)^{-2}\iint w(t)\,F_n(a,t)\,da\,dt,$$
   where $w(t)=\cos(\varepsilon t)-\cos((\varepsilon+1)t)=2\sin((2\varepsilon+1)t/2)\sin(t/2)$. For all real $t$, $\lvert w(t)\rvert\le\lvert t\rvert$.
2. **Tail.** On $\lvert t\rvert\ge1/n$, estimate (6) gives $\lvert F_n\rvert\le e^{-n/20}$ ($n\ge4$). With $\lvert w\rvert\le2$ the contribution to $n^{7/2}4^{-n}D_r$ is $O(n^{7/2}e^{-n/20})$, uniformly in $r$.
3. **Rescaling.** On $\lvert t\rvert\le1/n$ substitute $a=x/\sqrt n$ and $t=y/n^{3/2}$. Put $u=(\varepsilon+1/2)/n^{3/2}$ and $y_n=2n^{3/2}\sin(y/(2n^{3/2}))$. Then $n^{3/2}w=\sin(uy)\cdot y_n$ exactly, and $\lvert y_n-y\rvert\le\lvert y\rvert^3/(24n^3)$. So
   $$n^{7/2}4^{-n}D_r=(4\pi^2)^{-1}\iint_{\text{box}}\sin(uy)\,y_n\,F_n(x/\sqrt n,\,y/n^{3/2})\,dx\,dy+O(n^{7/2}e^{-n/20}).$$
4. **Uniform limit.** Let $G=e^{-x^2/4-y^2/12}$. Since $\lvert\sin\rvert\le1$, the distance from $\Phi(u)=(4\pi^2)^{-1}\iint y\sin(uy)\,G$ is at most
   $$(4\pi^2)^{-1}\iint\Big[\lvert y\rvert\cdot\lvert1_{\text{box}}F_n-G\rvert+\lvert y_n-y\rvert\cdot\lvert F_n\rvert\Big]+\text{tail}.$$
   - This bound does not depend on $r$.
   - It tends to 0 by dominated convergence: the pointwise limit is (7), and the dominating function is $\lvert y\rvert(e^{-\gamma(x^2+y^2)}+G)$ by (5).
5. **Evaluating $\Phi$.** $\int y\sin(uy)e^{-y^2/12}dy=6\sqrt6\cdot\sqrt{2\pi}\cdot u\,e^{-3u^2}$ and $\int e^{-x^2/4}dx=2\sqrt\pi$. Hence $\Phi(u)=\frac{6\sqrt3}{\pi}u\,e^{-3u^2}$.
6. **Maximum.** On $u>0$, $\Phi$ has a unique maximum, at $u=1/\sqrt6$, with value $\frac{6\sqrt3}{\pi}\cdot\frac1{\sqrt6}\,e^{-1/2}=\frac{3\sqrt2}{\pi\sqrt e}$. The grid $\lbrace u_r\rbrace$ has mesh $n^{-3/2}\to0$ and covers $(0,\sqrt n/2]$. Uniform convergence therefore gives both claims. Near $u\to0$ this recovers the near-central formula of result #28. ∎

**Numerics.** An exact big-integer computation gives the ratio of $M_2(n)$ to the prediction as 0.9893 at $n=100$, 0.9973 at $n=400$ and 0.9982 at $n=600$; the deviation is about $1.075/n$. At $n=100$ the centre offset of the maximiser divided by $\sigma_n$ is 1.0042.

**What this adds.** Result #29's length-two statement is sharpened from $\log M_2=2n\log2+O(\log n)$ to an asymptotic equivalence with explicit maximisers; both refinements were listed as open in that write-up. The hypothesis plays no role: all two-row values are classically exact in $\mathrm{poly}(n)$.

## 3. Theorem B: the square-rectangle Kronecker window is empty (GAP)

Let $R=(m^m)$, $N=m^2$, $\mathrm{Pl}(\nu)=d_\nu^2/N!$ (Plancherel measure), and $p_R(\nu)=g(R,R,\nu)d_\nu/d_R^2$, the BCGHZ distribution.

**Lemma B1 (SOUND, exact).**
- Let $r(\sigma)=\chi_R(\sigma)/d_R$ and $f=r^2$. Then $f$ is a class function with $f=\sum_\nu(p_R(\nu)/d_\nu)\chi_\nu$.
- Parseval gives
  $$\chi^2(p_R\Vert\mathrm{Pl})=\sum_\nu p_R^2/\mathrm{Pl}-1=\sum_{\sigma\neq e}r(\sigma)^4=N!\cdot g(R,R,R,R)/d_R^4-1.$$
  Here $g(R,R,R,R)$ is the dimension of the degree-$m^2$ $\mathrm{SL}_m^{\times4}$-invariants of $(\mathbb C^m)^{\otimes4}$.
- Cauchy–Schwarz gives, for every $\nu$, $p_R(\nu)\le\mathrm{Pl}(\nu)+\sqrt{\mathrm{Pl}(\nu)\cdot\chi^2(p_R\Vert\mathrm{Pl})}$.

**Input B2 (Vershik–Kerov, cited from memory, not re-checked).** $\max_\nu\mathrm{Pl}_N(\nu)\le e^{-c\sqrt N}=e^{-cm}$.

**Theorem B (conditional).** If $\chi^2(p_R\Vert\mathrm{Pl})\le e^{o(m)}$, then $\max_\nu p_R(\nu)\le e^{-(c/2-o(1))m}$.
- Under (Pr), the deterministic BCGHZ estimator then returns approximately 0 at **every** $\nu$.
- So for square rectangles the hypothesis yields no relative approximation of $g(R,R,\nu)$ at any $\nu$ through this route.
- These are exactly the $n=d$ coefficients bounding $\det_n$-orbit multiplicities.

**The gap.**
- Prove $\sum_{\sigma\neq e}(\chi_R(\sigma)/d_R)^4\le e^{o(m)}$, or equivalently $g(R,R,R,R)\le e^{o(m)}\,d_R^4/N!$.
- Partial progress:
  - Transpositions contribute 0, because the content sum of the square is 0. Every odd $\sigma$ contributes 0, because $R$ is self-conjugate ($\chi_R=\mathrm{sgn}\cdot\chi_R$).
  - For $\lvert\sigma\rvert\le cN^{2/3}$: the Féray–Śniady bound $\lvert r(\sigma)\rvert\le[a\cdot\max(m/N,\lvert\sigma\rvert/N)]^{\lvert\sigma\rvert}$ (cited from memory, not re-checked) and $\#\lbrace\sigma:\lvert\sigma\rvert=k\rbrace\le\binom N2^k/k!$ give a contribution $O(1/N)$. The count holds because every $\sigma$ with $\lvert\sigma\rvert=k$ has at least $k!$ minimal factorisations, since $\ell^{\ell-2}\ge(\ell-1)!$.
- The open range is $N^{2/3}\lesssim\lvert\sigma\rvert\le N-1$. Féray–Śniady is too weak there; a Larsen–Shalev-type bound with an exponent that stays useful when there are linearly many fixed points is needed.

**Data.** Exact $g$ was computed in C++ by CRT over three primes, with a clean check against a third prime.

| $R$ | $\max p_R$ | $\max\mathrm{Pl}$ | $\mathrm{TV}(p_R,\mathrm{Pl})$ | $\chi^2(p_R\Vert\mathrm{Pl})$ |
| --- | --- | --- | --- | --- |
| $3^3$ | 0.136 | 0.129 | 0.401 | 1.68 |
| $4^4$ | 0.0559 | 0.0636 | 0.090 | 0.0759 |
| $6^4$ | 0.0227 | 0.0222 | 0.057 | 0.0263 |
| $5^5$ | 0.0184 | 0.0193 | 0.048 | 0.0168 |
| $6^5$ | 0.0119 | 0.0131 | 0.041 | not computed |

Between $m=4$ and $m=5$, $\chi^2$ falls by a factor of 4.5, inflated by the $m=4$ mid-range bump below. The $\lvert\sigma\rvert=2$ part falls like $N^{-1.3}$, consistent with the expected $O(1/N)$. The argmax shapes are staircase-like (for example $(8,6,4,3,2,1,1)$ at $5^5$), that is, Plancherel-typical.

Split of $\sum_{\sigma\neq e}r^4$ by $k=\lvert\sigma\rvert=N-\#\text{cycles}$:
- $4^4$: $k=2$: 0.0292; $k=4$: 0.0018; $k=6$: 0.0006; $k=8$: 0.0376; $k=10$: 0.0028; $k=12$: 0.0039.
- $5^5$: $k=2$: 0.0165; $k=4$: 0.00036; $k=6$: $1.4\times10^{-5}$; $k=12$: $9.4\times10^{-6}$; everything else below $10^{-6}$.

So at $m=5$ the divergence is almost entirely the $\lvert\sigma\rvert=2$ classes (3-cycles and double transpositions), that is, $O(1/N)$. The mid-range bump seen at $m=4$ has disappeared. The open range of the gap is numerically negligible at $m=5$, but this is not a proof.

**Remark (LU invariants).** $g(R,R,R,R)$ in Lemma B1 counts local-unitary-invariant polynomials of degree $m^2$ for four qudits of dimension $m$. The data say $N!\,g(R^4)/d_R^4\to1$, that is, these invariants are equidistributed. This may connect to LU and SLOCC invariant counting ([UnbiasednessAndLU.md](UnbiasednessAndLU.md)).

## 4. Proposition E and the (L)/(Pr) bookkeeping

**Proposition E (rounding lemma, SOUND under (L)).**
- *Statement.* Suppose $F(x)\in\mathbb Z$ with $\lvert F\rvert\le2^{\mathrm{poly}}$, $\mathrm{Reg}$ is a predicate decidable in $\mathsf P$, and some BQP algorithm outputs $F(x)$ with probability $\ge2/3$ whenever $\mathrm{Reg}(x)$ holds. Then under (L), $F$ restricted to $\mathrm{Reg}$ is in $\mathsf{FP}$.
- *Proof.* The language $\lbrace(x,i):\mathrm{Reg}(x)\text{ and bit}_iF(x)=1\rbrace$, with a sign bit, is a total BQP language: take a majority vote of the outputs and reject deterministically off $\mathrm{Reg}$. (L) puts it in $\mathsf P$. ∎
- *Use.* Additive estimation of $p(\nu)$ to $\pm\varepsilon$ is a PromiseBQP task, so it needs (Pr). (S) is never needed: BCGHZ Lemma 2 is used only through its estimator.

**Corollaries under (L).**
- **Kronecker.** Kronecker coefficients are in $\mathsf{FP}$ on $\mathrm{Reg}_k=\lbrace d_\lambda d_\mu\le n^kd_\nu\rbrace$: BCGHZ with $\varepsilon=1/(4n^k)$ gives $g\pm1/4$. Panova's Theorem 1.1 covers only $\min f\le n^k$. $\mathrm{Reg}_k$ also contains the "fine-tuned" triples with all three dimensions exponential, which Larocca–Havlíček say escape Panova's disproof.
- **Plethysm.** Plethysm coefficients are in $\mathsf{FP}$ on the Larocca–Havlíček regime ($c\le\mathrm{polylog}\,n$, dimension ratio $\ge1/\mathrm{poly}$). So their Conjecture 1 is false under the hypothesis (trivially).
- **Branching multiplicities.** The same holds for CHPPW branching multiplicities wherever $\dim(\text{ambient})/\dim(\text{irrep})\le\mathrm{poly}$.
- **None of these regimes meets the windows of results #28, #29 or $W_{KL}$:**
  - for result #28, $\log p\approx-2m^2\log m$; more precisely $\log p=-2m^2\log m+(5\log2-1)m^2+O(m\log m)$ (a C++ computation gives $-13366$ at $m=50$ against a predicted $-13396$, with an $O(m\log m)$ error whose ratio is stable);
  - for result #29 at fixed length $k$, $D_k(n)/\dim S_\lambda$ is exponential, so the exact regime is missed even though the maximisers have weight $\ge1/(2(n^2+1)^k)$ in the CHPPW window; they are already computable exactly in classical polynomial time (weight dynamic programming plus Weyl alternation);
  - for $W_{KL}$, see Theorem W.

**Positivity.** Kronecker and plethysm positivity are NP-hard (Ikenmeyer–Mulmuley–Walter; Fischer–Ikenmeyer) and in QMA (BCGHZ, Ikenmeyer–Subramanian, CHPPW). (L) does not collapse QMA, so nothing changes. The GCT6 positivity-in-P hypotheses remain refuted (NP-hard), independently of the hypothesis.

**Consistency with lower-bound programmes.** Lower bounds such as VP ≠ VNP or a cubic border determinantal complexity bound for the permanent are not representation-theoretic statements, and nothing here assumes or uses them. The only representation-theoretic route through which (L) or (Pr) could bear on them is GCT multiplicities. Theorem W shows that every $\lambda$ relevant to padded-permanent obstructions has exponentially small quantum weight, and Theorem B (conditionally) shows that even unpadded square-rectangle Kronecker coefficients are invisible. So a P = BQP world neither proves nor contradicts such bounds through these estimators.

A possible tension was examined and rejected: "(Pr) ⇒ Kronecker coefficients in #P, contradicting a remark of Ikenmeyer–Subramanian". (Pr) gives additive estimates of $\langle x\vert E\vert x\rangle$ only, not the exact diagonal values that a #P expression would need, so there is no implication.
- **OPEN:** does (Pr) imply $\#\mathsf{BQP}=\#\mathsf P$? No route was found.

## 5. Entries the hypothesis does not move

- **Result #6 (border partition rank of the determinant).**
  - The statements are exact ranks over every field and a rigidity classification; there is no algorithmic threshold.
  - (L) gives deterministic polynomial identity testing, which only makes verification of circuit-presented border decompositions deterministic. Explicit decompositions were already deterministic.
  - The analytic rank of a 3-tensor over $\mathbb F_2$ is $-\log(\text{bias})$. The bias is the CCZ amplitude with no internal Hadamards (Montanaro normalisation $2^l$), so the BQP additive estimate equals classical Monte Carlo and the hypothesis adds nothing.
- **Result #17 (Polynomial Calculus degrees).** The degree formulas are already polynomial-bit-time. Conjugacy and congruence are decidable in $\mathsf P$ (canonical forms), and the proof-size bounds are unconditional.
- **Result #28.** Exact values are $\mathrm{poly}(m)$-time (box dynamic programming); the BCGHZ weight is super-exponentially small (§4).
- **Result #29.** At fixed length, exact classical $\mathsf P$ (Fischer–Ikenmeyer: constant $\ell(\lambda)$), although the maximisers lie in the CHPPW window. Unrestricted: the window is not reached ($e^{\Theta(n)}$ labels). **OPEN:** whether some $\lambda$ has weight $\ge1/\mathrm{poly}$.

## References

- S. Bravyi, A. Chowdhury, D. Gosset, V. Havlíček, G. Zhu, *Quantum complexity of the Kronecker coefficients*, [arXiv:2302.11454](https://arxiv.org/abs/2302.11454), PRX Quantum 5, 010329.
- C. Ikenmeyer, S. Subramanian, [arXiv:2307.02389](https://arxiv.org/abs/2307.02389).
- M. Larocca, V. Havlíček, [arXiv:2407.17649](https://arxiv.org/abs/2407.17649).
- G. Panova, [arXiv:2502.20253](https://arxiv.org/abs/2502.20253); *Complexity and asymptotics of structure constants*, [arXiv:2305.02553](https://arxiv.org/abs/2305.02553).
- M. Christandl, A. Harrow, G. Panova, P. Posta, M. Walter, *Plethysm is in #BQP*, [arXiv:2602.08441](https://arxiv.org/abs/2602.08441).
- S. Melczer, G. Panova, R. Pemantle, *Counting partitions inside a rectangle*, SIAM J. Discrete Math. 34 (2020), [arXiv:1805.08375](https://arxiv.org/abs/1805.08375).
- I. Pak, G. Panova, two-row rectangular Kronecker identity, as stated in Panova, arXiv:2305.02553, §6.3.
