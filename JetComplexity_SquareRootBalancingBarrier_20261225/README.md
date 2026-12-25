# Where Paper 4's square root comes from: a barrier for every parametrisation, and how short chains would remove it

**Status:** written proof, not independently audited. Everything here depends on the claimed results of the AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes). Their authors say the manuscripts have been checked only by AI agents. Theorem A is a statement about a proof template, not a new lower bound. Theorem B is **conditional** on a hypothesis (Ch) about chain length that we do not prove. No new unconditional separation is claimed.

**Sources.**

- **Paper 4**, *Subexponential Nondeterministic Time Is Average-Case Hard for NC¹* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/04-nsubexp-not-in-nc1)). Used: Definition 4.1 (scale, rate, table hypothesis), Theorem 4.3 (scale-transfer theorem) and its proof, Theorem 4.4 (ratio scale), the imported Theorem "explicit unary verifier" ($p=h+C_0\lceil\log(h+1)\rceil$), Lemma "minimum wide-gate and depth hardness", the imported Chen chain (Chen, §§9.1–9.2) with its depth-drop inequality, the amplification, sampling and suffix-soundness lemmas, and Lemma "formula balancing".
- Earlier packages [JetComplexity_TwoLengthDepthCeiling_20261225](../JetComplexity_TwoLengthDepthCeiling_20261225/README.md) (P4's own language has depth $\Theta(\sqrt R\log N)$ on its hard lengths) and [JetComplexity_ThresholdTransfer_20261225](../JetComplexity_ThresholdTransfer_20261225/README.md).

## Results

Notation is Paper 4's: $h$ is a good parameter, $H=A(k(h))$, $q=r(k(h))$ with $q\le R(N)\le 2q$ at every valid length of $h$, $u=\lceil\log h\rceil$, $d=\lfloor\gamma Hu\rfloor$, $e=\lfloor d/(4K_1)\rfloor$, and $\alpha/8\le\gamma<\alpha/4$. $s=s(b)$ is the length of the Chen chain $P_1=J_b,\dots,P_s$, and $D_j=D_*(P_j)$. The **depth ratio** of a length $N$ is the certified average-case depth bound divided by $\log N$.

| # | Statement | Kind |
| --- | --- | --- |
| §0 | The theorem numbers cited in the TwoLengthDepthCeiling package are correct: Thm 4.3 is the scale-transfer theorem, Thm 4.4 is the ratio-scale theorem and has parts (1)–(3), Lemma 6.1(3) is the wide-gate composition rule, Thm 6.4 is the wide scale-transfer theorem, Prop. 6.6 is the fan-in ceiling. | check |
| **Theorem A (barrier, any parametrisation)** | Take any version of P4's two-length construction. The free choices are the even length $N_0$, the chain parameter $b$, the threshold $d\le\alpha Hu$ and the odd length $N_{\rm odd}$. Suppose the version keeps P4's two features: the machine at $N_0$ guesses an explicit $2^p$-bit table, and its correctness rests only on the Case 1/Case 2 dichotomy. Then for large good $h$ the better of the two cases has depth ratio at most $1+\sqrt{23\,\alpha\,q\,b/\log N_{\rm odd}}$. With P4's own choice $\log N_{\rm odd}\ge Jb$, this is $1+\sqrt{23\alpha q/J}=O(\sqrt R)$. The bound holds for every choice of $a,b,\kappa$ and for any number of $b$-values per $h$. | proved (meta) |
| Cor. A.1 | So in this template the square root holds exactly when $\log N_{\rm odd}=\Omega(b)$. Neither a different balance of $a$ against $b$ nor several chain parameters can remove it. The only possible lever is an odd length much shorter than $2^{b}$, and that needs a chain whose length $s(b)$ is $2^{o(b)}$. | proved (meta) |
| **Theorem B (short chains remove the square root)** | Assume (Ch): the Chen chain import holds unchanged except that, for the parameters below, $\log(s(b)+1)\le\eta\,uH/q$ with $\eta=\gamma/(64(K_1+K_7+K_9))$ (roughly, $s(b)\le 2^{O(b/q)}$). Then for every $q_0$-rate there is an oracle-free $U\in\mathsf{NTIME}[2^{N^{R/\Psi}}]$ and an infinite set $I$ such that for $N\in I$, every $G$ with $D(G)\le c_1R(N)\log N$ or $L(G)\le N^{cR(N)}$ satisfies $\rho(U_N,G)\le N^{-c_1R(N)}$. Here $c_1=\gamma/(160K_1\kappa)$ and $c=c_1/(2K_B)$. The exponent is linear in $R$, not $\sqrt R$. | conditional |
| Cor. B.1 | Under (Ch) at the ratio scale with the largest rate $r=A_{\rm rat}$ (so $R=\Theta(F)$ and $R/F\le1$): $\mathsf{NTIME}[2^N]$ is average-case hard for formulas of $N^{cF(N)}$ leaves and for depth $c_1F(N)\log N$ at infinitely many lengths. This is the nondeterministic analogue of Paper 1's $\mathsf E^{\mathsf{NP}}$ bound. Through the threshold-transfer lemma it also gives polynomial-size threshold circuits depth $\Omega(F)$ there. | conditional |
| Remark C | (Ch) is not ruled out by the depth-drop inequality: that inequality only forces $s\log s\gtrsim b$, and (Ch) asks for $\log s=O(b/q)$, which is compatible whenever $q\ll b/\log b$. Whether such chains exist is open. They would be downward-self-reducible sequences for a depth-hard function whose length is subexponential in its input length. | discussion |

## Proofs

### §0. Numbering

In Paper 4 the preamble numbers every theorem-like environment on one counter per section (`\theHtheorem` = section.theorem for lemma, corollary, proposition, definition and remark). Section 4 contains, in order, Definition (scale), Lemma (criterion for S4), Theorem (scale transfer), Theorem (formal ratio version, with parts (1)–(3)) and Remark (slower scales), numbered 4.1–4.5. Section 6 contains Lemmas "closure, band grouping, regrouping", "wide-gate amplification…", "wide-gate diagonal", Theorem "wide scale-transfer", Theorem "wide-gate lower bounds at the ratio scale" and Proposition "fan-in ceiling", numbered 6.1–6.6. The citations Thm 4.4, Thm 4.4(3), Lemma 6.1(3), Thm 6.4 and Prop. 6.6 are therefore correct. Caveat: the shared style file is not in the source folder, so this rests on the `\theH…` declarations, which force a shared per-section counter for the hyperlinks.

### Theorem A

Fix a large good $h$ and one parameter choice. Two facts about actual depth bound every certified depth from above.

*Case 1.* At $N_0$ the language is the junta $J_b(x')$ on $10b$ bits. Any $n$-bit function has depth at most $n+\lceil\log n\rceil$ (as a DNF), so $D(U_{N_0})\le 11b$. A lower-bound proof cannot certify more than the true depth, so the ratio is $r_1\le 11b/\log N_0$.

*Time forces $\log N_0$.* At $N_0$ the machine writes a guessed table of $2^p$ bits with $p\ge h$ (Paper 4: $p=h+C_0\lceil\log(h+1)\rceil$). Its running time is therefore at least $2^h$, so $N_0^{R/\Psi}\ge h$, i.e. $\log N_0\ge(\Psi(N_0)/R(N_0))\log h$. We have $R(N_0)\le 2q$, and $\Psi(N_0)\ge H$ at the ratio scale ($F$ is eventually nondecreasing and $F(h)\ge A_{\rm rat}(k_{\rm rat}(h))$ by (S3); for a general scale, assume $\Psi(N_0)\ge A(k(h))$). Hence $\log N_0\ge (H/2q)\log h\ge Hu/(2q)-o(Hu/q)$, and so $r_1\le (22+o(1))\,qb/(Hu)$.

*Case 2.* At $N_{\rm odd}$ the language is $\bigoplus_{\tau\le t}\langle P_{i^*}(z^{(\tau)}),y^{(\tau)}\rangle$ with $D(P_{i^*})\le d$. An XOR of $t$ inner products of length $B$ has depth $1+\lceil\log(tB)\rceil$ over the bits of $P_{i^*}$'s outputs and $y$. The $tB$ bits lie inside the input, so $\log(tB)\le\log N_{\rm odd}$. Hence $D\le d+2+\log N_{\rm odd}$, and $r_2\le (d+2)/\log N_{\rm odd}+1$.

*Soundness caps $d$.* The suffix test is sound only when $d+K_9(\log(s+1)+\log(p+1))<\min_{w}D(w)$, and on the good $h$ that P4 obtains this minimum is $\Theta(\alpha H\log h)$. Take $d\le\alpha Hu$ as the template constraint.

*Balance.* For $x,y\ge0$, $\min(x,y+1)\le\min(x,y)+1\le\sqrt{xy}+1$. With $x=r_1$ and $y=(d+2)/\log N_{\rm odd}$:
$$\min(r_1,r_2)\le 1+\sqrt{\frac{(22+o(1))\,qb}{Hu}\cdot\frac{\alpha Hu+2}{\log N_{\rm odd}}}\le 1+\sqrt{23\,\alpha\,q\,\frac{b}{\log N_{\rm odd}}}.$$
The bound does not depend on $a$, $\kappa$ or $d$. Each $b$-value in a multi-parameter variant gives one such pair, and each pair obeys the same bound. P4 takes $\log N_{\rm odd}\ge Jb+1$, which gives $1+\sqrt{23\alpha q/J}$. $\square$

Cor. A.1 is a restatement. In any variant that feeds whole blocks $(z,y)\in K^s\times\{0,1\}^B$ (with $B\ge s$), we also have $\log N_{\rm odd}\ge\log s(b)$. So the square root can only be avoided when $\log s(b)=o(b)$.

### Theorem B

Keep P4's $H,q,u,d,e,a=\kappa u\lceil H/q\rceil$, the even lengths $N_0(h)=2(2^a+h)$, the table, the samples and the machine. Change two things.

1. **Chain parameter.** Set $b=\lfloor d/2\rfloor$, so $\gamma Hu/3\le b\le d$ for large $h$.
2. **Odd lengths.** Set $E=2\max\{a,\;4\lceil\log(s+1)\rceil+\lceil\log(e+1)\rceil+12,\;u+1\}$ and $N_i(h)=2(2^E+h\,2^{E/2}+i)+1$ for $1\le i\le s$.

*Decoding and injectivity.* From an odd $N$, read $E$ as the leading exponent of $\lfloor N/2\rfloor$. Reject unless $E$ is even, then set $h=\lfloor{\rm rem}/2^{E/2}\rfloor$ and $i={\rm rem}\bmod 2^{E/2}$. Because $h<2^{u}\le 2^{E/2-1}$ and $i\le s<2^{E/2}$, distinct pairs $(h,i)$ give distinct $N$. Compute $H,q,u,a,b,d,e$ in time ${\rm poly}(h)$. Reject unless $2a\le E\le 20\kappa(C+1)Hu$. Only then compute $s(b)$, in time $2^{O(b)}$, and check that $E$ equals its defining value and that $1\le i\le s$. After the cheap checks, $N$ lies in the (S4) window of $h$ for $K_{\rm len}=20\kappa(C+1)+1$. There P4's estimate $(R\log N)/\Psi\ge qa/(\Delta H)\ge22u$ gives $2^{O(b)}\le 2^{N^{R/\Psi}}$ (as $b=O(Hu)$ and $2^{22u}\ge h^{22}$). Rejected lengths cost ${\rm poly}(N)$, as in P4.

*Sizes.* Under (Ch), $\log(s+1)\le\eta uH/q\le a/8$ and $\log(e+1)\le\log(Hu)\le a/64$. So the middle term of $E$ is at most $a$, and $E=2a$ once $a\ge u+1$. Hence $a+1\le\log N_0\le a+2$ and $2a+1\le\log N_{\rm odd}\le 2a+2$. Input room at odd lengths: $t_s(e)(s+1)B\le 512(e+1)(s+1)^2\cdot 3(s+1)^2\le 2^{11+\log(e+1)+4\log(s+1)}\le 2^{E}$. At even lengths, $10b<2^a$. Both lengths satisfy $\log N\ge a$, so P4's running-time argument ($2^{h^{21}}\le 2^{N^{R/\Psi}}$) applies unchanged. Also $\log N\le 5\kappa uH/q\le 10\kappa\Psi(h)\log h$, so (S4) gives $k(h)\le k(N)\le k(h)+1$ and $q\le R(N)\le 2q$.

*P4's three inequalities.* These are the only places where P4 uses $\log(s+1)\le Cb$. By (Ch), $K_9\log(s+1)\le(\gamma/64)Hu\le(\gamma/32)H\log h$ and $(K_1+K_7)\log(s+1)\le(\gamma/64)Hu$. So
(i) $d+K_9(\log(s+1)+\log(p+1))\le 2\gamma H\log h+(\gamma/32)H\log h+2K_9\log h<\alpha H\log h$;
(ii) $K_7\log(s+1)\le d$;
(iii) $(K_1+K_7)\log(s+1)\le d/4$.
Everything else in the proof of Theorem 4.3 (suffix soundness, the depth-drop inequality, amplification) is used verbatim.

*Case 1* (all $D_j\le d$; this is possible because $D(J_b)>b$ and $b\le d/2$). At $N_0$, $U=J_b(x')$, and $\rho(U_{N_0},G)\le 2^{-b}$ for $D(G)\le b$. Here $b\ge\gamma Hu/3$ and $\log N_0\le a+2\le 3\kappa uH/q$. Hence $b\ge(\gamma q/9\kappa)\log N_0\ge(\gamma/18\kappa)R\log N_0$.

*Case 2.* As in P4, at $N_{i^*}$, $\rho(U,G)\le 2^{-e}$ for $D(G)\le d/4$, using (ii) and (iii). Here $e\ge d/(8K_1)\ge\gamma Hu/(16K_1)$ and $\log N_{\rm odd}\le 2a+2\le5\kappa uH/q$. Hence $e\ge(\gamma q/(80K_1\kappa))\log N\ge c_1R\log N$, where $c_1=\gamma/(160K_1\kappa)$.

In both cases, at the chosen length, every $G$ with $D(G)\le c_1R\log N$ has $\rho\le 2^{-c_1R\log N}=N^{-c_1R}$. Formula balancing turns $L(G)\le N^{cR}$ into $D(G)\le K_B(1+cR\log N)\le c_1R\log N$. $\square$

*Cor. B.1.* With $r=A_{\rm rat}$ (an admissible $q_0$-rate: nondecreasing, $A_{\rm rat}(i+1)\le 2A_{\rm rat}(i)$), $R(N)=A_{\rm rat}(k_{\rm rat}(N))$, which lies between $F(N)/3$ and $F(N)$ by (S3)–(S4). So $R/\Psi\le 1$ and $U\in\mathsf{NTIME}[2^N]$. The threshold statement uses the transfer lemma of the ThresholdTransfer package: a threshold circuit of size $N^{O(1)}$ and depth $D'$ has binary depth $O(D'\log N)$.

## Open questions

1. Does some depth-hard function (depth $>b$ on $O(b)$ bits, with correlation $2^{-b}$) have a chain with Chen's interface properties and length $2^{o(b)}$? By Theorem B, this is the precise missing ingredient for $\mathsf{NTIME}[2^N]\not\subseteq$ average-case depth $\Omega(F\log N)$ by P4's method.
2. Can the explicit-table guess at the even length be avoided? Theorem A's time constraint $\log N_0\gtrsim (H/q)\log h$ comes only from writing a $2^{\Omega(h)}$-bit table.

## Credits

The construction, the imported theorems and every constant ($\gamma,\kappa,J,C,K_1,K_7,K_9,K_B$) are due to the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), cited as lab manuscripts (`acn2026ntime`, `acn2026formulas`). The chain is Chen's. The barrier analysis, the reparametrisation under (Ch) and the numbering check are written for this package.

Authored by AI; not verified by humans.
