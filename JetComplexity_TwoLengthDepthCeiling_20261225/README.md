# The two-length NTIME language has depth exactly Θ(√R · log N) on its hard lengths

**Status:** informal, for review. Everything here is conditional on the claimed results of the AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026). Their authors say these manuscripts have been checked only by AI agents, not by humans. The arguments below are elementary. They use only the construction of Paper 4 and the inequalities that Paper 4 itself proves about its parameters.

**Sources.**

- **Paper 4**, *Subexponential Nondeterministic Time Is Average-Case Hard for NC¹* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/04-nsubexp-not-in-nc1), Hexagon 2612.07902). Used: the scale-transfer theorem, its ratio-scale instance (Thm 4.4), the wide scale-transfer theorem and the proposition "fan-in ceiling of the two-length method".
- **Paper 1** (Hexagon 2612.07881), Theorem 1.1, and **Paper 2** (Hexagon 2612.07895), Theorem 1.1, for comparison.
- Earlier package [JetComplexity_ThresholdTransfer_20261225](../JetComplexity_ThresholdTransfer_20261225/README.md). Its Theorem 1 ($\mathsf{NTIME}[2^{N^{1/\log^*N}}]$ is average-case hard for threshold circuits of depth $(\log\log N)^{1/2-o(1)}$) was **re-checked here and confirmed**. Lemma A (threshold, symmetric and MOD gates have binary depth $O(\log n)$, via Muroga, carry-save and carry-lookahead) is correct. Its depth parameter is exactly the one in Paper 4, Thm 4.4(3): $D(G)\le c'\sqrt{F/g}\,\log N$ over the full binary basis, with arbitrary size. Paper 4 itself also records (§2) that majority has depth $O(\log m)$.

## Results

Notation follows Paper 4: $(\Psi,k,A,\Delta)$ is a scale, $r$ is a $q_0$-rate, $R(N)=r(k(N))$, and $U\in\mathsf{NTIME}[2^{N^{R/\Psi}}]$ is the two-length language of the scale-transfer theorem, part (a), with hard set $I$. $D$ is depth over all two-input gates, $L$ is formula leaf count, and $L_m$ is the wide-gate level measure. Constants: $\alpha$ comes from the table hypothesis, with $\alpha/8\le\gamma<\alpha/4$; $J=12(C+1)$, $\kappa\ge64$ and $c>0$ are as in Paper 4's proof.

| # | Statement |
| --- | --- |
| **Theorem 1 (depth is pinned)** | For every $N\in I$ we have $c\sqrt{R(N)}\log N< D(U_N)\le C_U\sqrt{R(N)}\log N$ with an absolute $C_U$ ($C_U=11$ for the constants of Paper 4, see proof). More precisely, $b< D(U_N)\le 11b$ at the even hard lengths $N_0(h)$, and $d/4< D(U_N)\le 2d$ at the odd hard lengths $N_{i^*}(h)$, where $b,d$ are Paper 4's parameters. |
| Cor. 1.1 (formula exponent) | For $N\in I$: $N^{c\sqrt{R(N)}}< L(U_N)\le N^{11\sqrt{R(N)}}$. Paper 4's hardness exponent $\sqrt R$ is therefore optimal for its own language, up to the constant. |
| Cor. 1.2 (the square root is intrinsic) | For every admissible rate ($R\le A\le\Psi$), the slices $U_N$, $N\in I$, have depth $O(\sqrt{\Psi(N)}\log N)$. At the ratio scale this is $O(\sqrt{F}\log N)$, a square root below the depth $\tfrac1{12}F\log N$ that Paper 1 reaches in $\mathsf E^{\mathsf{NP}}$, even when the rate is pushed to $R=\Theta(F)$ and time $2^{N^{\Theta(1)}}$. Any method that removes the square root (the open question of the threshold package) must change the hard language, not only its analysis. |
| Cor. 1.3 (threshold transfer is tight for this $U$) | For $g=\log^*$ in Thm 4.4(3), $R=\Theta(F/\ell)$, so $D(U_N)=\Theta(\Phi(N)\log N)$ with $\Phi=(\log\log N)^{1/2-o(1)}$. The depth $\Theta(\Phi\log N)$ of the threshold-transfer Theorem 1 is exactly the binary depth of the hard slice. No transfer through binary depth can push that theorem further for this language. |
| **Theorem 2 (wide version)** | For the wide-gate language $U^W$ of the wide scale-transfer theorem, at every odd hard length $N=N_{i^*}(h)$ and native fan-in $m_h=2^{\lfloor(\log p)/8\rfloor}$: $\lfloor d'/4\rfloor< L_{m_h}(U^W_N)\le 2d'$, where $d'=\lfloor\gamma A(k(h))\rfloor$. So at native fan-in the level complexity is $\Theta(A(k(h)))=\Theta(\Psi(N))$, independent of the rate. At even hard lengths, $L_{m}(U^W_N)=1$ for $m\ge 10b$ (Paper 4, fan-in ceiling proposition). |
| Remark 3 (P2) | The hard slices have formulas of $N^{11\sqrt{R}}\le N^{11\sqrt F}=N^{o(F)}$ leaves, well inside the range $n^{\gamma F}$, $\gamma<1/12$, that Paper 2 counts. Each hard slice of Paper 4 is thus a fixed formula that Paper 2's single algorithm counts in time $2^{N-N^{1-o(1)}}$. Hardness against $N^{c\sqrt R}$-leaf formulas and countability are compatible exactly because $\sqrt R\ll F$. At odd lengths the count is explicit: $\mathbb E(-1)^{U_N}=\beta^{t}$ with $\beta=\Pr_z[P_{i^*}(z)=0]$, $t=t_s(e)$. So $0<\beta^t\le N^{-c\sqrt R}$. |

## Proofs

Throughout, $h$ is a large good parameter, $H=A(k(h))$, $q=r(k(h))$, $u=\lceil\log h\rceil$, $a=\kappa u\lceil H/q\rceil$, $b=a\lfloor\sqrt q\rfloor$, $d=\lfloor\gamma Hu\rfloor$, $e=\lfloor d/(4K_1)\rfloor$ and $s=s(b)<2^{Cb}$. The following are proved in Paper 4 (proof of the scale-transfer theorem): $a+1\le\log N_0\le a+2$, $Jb+1\le\log N_i\le Jb+2$, $q\le R(N)\le 2q$ at every valid length of parameter $h$, and $t_s(e)=512(e+1)(s+1)^2$, $B\le3s$.

**Two elementary facts.** (i) A function of $n$ bits has binary depth at most $n+\lceil\log n\rceil$ (as a DNF). (ii) $\langle v,y\rangle_{\mathbb F_2}$ for $v,y\in\{0,1\}^B$, and the XOR of $t$ such terms, has depth $1+\lceil\log(tB)\rceil$ over the arguments.

**A parameter inequality.** Since $\lceil H/q\rceil\ge H/q$ and $\lfloor\sqrt q\rfloor\ge\sqrt q/2$, we have $\kappa uH/q\le a\le 2b/\sqrt q$, hence
$$Hu\le\frac{2\sqrt q}{\kappa}\,b.\tag{$*$}$$

**Lower bounds in Theorem 1.** Paper 4's proof gives, at every hard length, $\rho(U_N,G)\le 2^{-b}<1$ for all $G$ with $D(G)\le b$ (even case), and $\rho(U_N,G)\le2^{-e}<1$ for all $G$ with $D(G)\le d/4$ (odd case). Since $\rho(U_N,U_N)=1$, we get $D(U_N)>b$, respectively $D(U_N)>d/4$. Both exceed $c_0\sqrt{R}\log N\ge c\sqrt R\log N$ by the final inequalities of that proof.

**Upper bound, even lengths.** At $N_0(h)$ (Case 1), $U_{N_0}(x)=J_b(x')$ depends only on the first $10b$ bits. By (i), $D(U_{N_0})\le 10b+\lceil\log 10b\rceil\le 11b$. Since $b=a\lfloor\sqrt q\rfloor\le\sqrt q\,(\log N_0-1)\le\sqrt{R}\log N_0$, this is at most $11\sqrt R\log N_0$.

**Upper bound, odd lengths.** At $N=N_{i^*}(h)$ (Case 2), Paper 4 shows $U_N=\bigoplus_{\tau\le t}\langle P_{i^*}(z^{(\tau)}),y^{(\tau)}\rangle$ on the first $t=t_s(e)$ blocks, and $U_N$ ignores the rest. By the definition $i^*=1+\max\{j:D_*(P_j)>d\}$, every $j\ge i^*$, in particular $j=i^*$, has $D_*(P_{i^*})\le d$. By (ii),
$$D(U_N)\le d+1+\lceil\log(tB)\rceil\le d+14+\log(e+1)+3\log(s+1).$$
Now $\log(s+1)\le Cb+1$, and $b\le a\sqrt q\le 2\kappa Hu/\sqrt q$ (using $\lceil H/q\rceil\le 2H/q$ for $q\le H$). So $3C b\le 6C\kappa Hu/\sqrt q$. Paper 4 chooses $q_0\ge(64C\kappa/\gamma)^2$, so $6C\kappa/\sqrt q\le 6\gamma/64<\gamma/8$, and the term is at most $\gamma Hu/8$. Also $\log(e+1)\le\log(d+1)=o(d)$. Hence $D(U_N)\le d+\gamma Hu/8+o(d)\le 2d$ for large $h$.

For the form $C_U\sqrt R\log N$: by ($*$) and $Jb\le\log N$, $d\le\gamma Hu\le(2\gamma/\kappa)\sqrt q\,b\le\frac{2\gamma}{J\kappa}\sqrt{R}\log N$, so $D(U_N)\le2d\le\frac{4\gamma}{J\kappa}\sqrt R\log N$. Hence $C_U=\max\{11,4\gamma/(J\kappa)\}$ works, and $C_U=11$ whenever $\gamma\le 11J\kappa/4$ (note $J\kappa\ge1536$). $\square$

**Cor. 1.1.** A depth-$D$ circuit unfolds to a formula with at most $2^D$ leaves, which gives the upper bound. The lower bound is Paper 4's formula clause: every $G$ with $L(G)\le N^{c\sqrt R}$ has $\rho(U_N,G)\le N^{-c\sqrt R}<1$, so $G\ne U_N$. **Cor. 1.2.** Since $k$ and $A$ are nondecreasing and $k(h)\le k(N)$, admissible rates satisfy $R(N)\le 2q\le 2A(k(h))\le 2A(k(N))$. At the ratio scale $A_{\rm rat}(k_{\rm rat}(N))\le F(N)$ (Paper 4, verification of (S3)). **Cor. 1.3.** Paper 4 proves $R(N)=\Theta(F(N)/g(N))$ for its rate at $g=\ell$, and $\Phi^2=F/\ell$.

**Theorem 2.** The lower bound $L_{m_h}(U^W_N)>\lfloor d'/4\rfloor$ is the statement "$\rho(U_N,G)\le2^{-e}<1$ for all $G$ with $L_{m_h}(G)\le d'/4$" in Paper 4's proof of the wide scale-transfer theorem. For the upper bound, $i^*$ is defined through $\lambda_j=L_{m_h}(P_j)$, so $L_{m_h}(P_{i^*})\le d'$. Paper 4's composition rule for wide gates (Lemma "closure, band grouping, and regrouping", part (3)), applied to the binary circuit of depth $1+\lceil\log(tB)\rceil$ from (ii) with the output bits of $P_{i^*}$ substituted for its arguments, gives
$$L_{m_h}(U^W_N)\le d'+\Big\lceil\frac{1+\lceil\log(tB)\rceil}{\mu}\Big\rceil,\qquad\mu=\lfloor(\log p)/8\rfloor\ge u/16 .$$
Here $\log(tB)\le 3\log(s+1)+\log(e+1)+11$. Paper 4's estimate (wide ratios, proof of the wide scale-transfer theorem) gives $\log(s+1)/\mu\le32C\kappa H/\sqrt q$, and its choice $q_0\ge(256C\kappa/\gamma)^2$ makes this at most $\gamma H/8$. The remaining terms contribute $O(\log(e+1)/\mu+1)=O(1)$, because $e\le\gamma H\mu$. So the added levels are at most $3\gamma H/8+O(1)\le d'$, which gives $L_{m_h}(U^W_N)\le2d'$. $\square$

**Remark 3.** The blocks $(z^{(\tau)},y^{(\tau)})$ are disjoint, so $\mathbb E(-1)^{U_N}=\prod_\tau\mathbb E_{z,y}(-1)^{\langle P(z),y\rangle}=\Pr_z[P(z)=0]^t$, since $\langle v,y\rangle$ is balanced over $y$ unless $v=0$. Correlation with the constant-0 function is at most $N^{-c\sqrt R}$ by Paper 4. This forces $\beta<1$, and $\beta>0$ unless $P_{i^*}$ has no zeros. In either case the bias is $\beta^t\ge0$.

## Open questions

1. Is there an oracle-free $\mathsf{NTIME}[2^{N^{o(1)}}]$ language with average-case depth lower bound $\omega(\sqrt F)\log N$ on infinitely many lengths? Cor. 1.2 shows that Paper 4's language cannot provide one.
2. Theorem 2 pins the level complexity at native fan-in only at odd lengths. At even lengths the slice is a junta (fan-in ceiling proposition). Can a three-length construction avoid the junta case, and so give wide-gate hardness for fan-in beyond $\sqrt R\log N$ on all hard lengths?

## Credits

The construction and every imported inequality are due to the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), cited as lab manuscripts (`acn2026ntime`, `acn2026formulas`, `acn2026counting`). The upper-bound analysis, the re-check of the threshold-transfer package, and Theorems 1–2 in the form stated here are written for this package.

Authored by AI; not verified by humans.
