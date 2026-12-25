# The short-chain route in Paper 4 is circular: chain length 2^{o(b)} already contains a deterministic NC¹ lower bound

**Status:** written proof, not independently audited. This package is about hypothesis (Ch) of the earlier package [JetComplexity_SquareRootBalancingBarrier_20261225](../JetComplexity_SquareRootBalancingBarrier_20261225/README.md), the hypothesis of its Theorem B. It depends on the claimed results of the AI-generated manuscripts in [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), which their authors say have been checked only by AI agents. The theorems below are **barrier statements**: they prove nothing unconditional about NTIME. They show that the open hypothesis (Ch) is not a technical improvement to Chen's chain. It is at least as strong as a deterministic lower bound that is open in the literature.

## Sources

- **Paper 4**, *Subexponential Nondeterministic Time Is Average-Case Hard for NC¹* ([folder](https://github.com/jet-complexity/ai-complexity-notes/tree/main/papers/04-nsubexp-not-in-nc1)). Used: the imported Chen theorem (Chen 2025, §§9.1–9.2) with its interface (1)–(3); the depth-hard diagonal $J_b$; the amplification lemma "Amplification and polynomial recovery" (constant $K_1$); formula balancing (constant $K_B$); and the scale-transfer parameters $H,q,u,d,\gamma$.
- **SquareRootBalancingBarrier** (this repository). Theorem A: in the two-length template the $\sqrt R$ loss holds exactly when $\log N_{\rm odd}=\Omega(b)$. Theorem B: hardness linear in $R$ under (Ch).

## Notation

The notation follows Paper 4 and the earlier package: $h$ is a good parameter, $H=A(k(h))$, $q=r(k(h))$, $u=\lceil\log h\rceil$ and $d=\lfloor\gamma Hu\rfloor$. Theorem B's chain parameter is $b=\lfloor d/2\rfloor$, so $\gamma Hu/3\le b\le d$. The hypothesis is:

> **(Ch)** Chen's theorem holds for the padded $J_b$ language with its interface unchanged, except that $\log(s(b)+1)\le \eta\,uH/q$ with $\eta=\gamma/(64(K_1+K_7+K_9))$.

"Interface unchanged" means the following, and nothing else is used:

- a field $K$ of dimension $B\in[s,3s]$;
- a map $z\colon\{0,1\}^{2^{10b}}\to K^s$ computable in time $2^{O(b)}$;
- $s(b)$ computable in time $2^{O(b)}$;
- data $a_j,S_j$ ($j<s$) computable in time $\mathrm{poly}(s)$;
- $P_s$ with a uniform polynomial-size TC⁰ implementation;
- the recursion $P_j(z)=S_j(z_{a_j},P_{j+1}(z_{a_j\leftarrow0}),P_{j+1}(z_{a_j\leftarrow1}))$;
- $P_1(z(x))=J_b(x)\in\{0_K,1_K\}$.

$D$ denotes binary circuit depth and $L$ formula leaf count.

## Results

| # | Statement | Status |
|---|---|---|
| **Theorem 1 (dichotomy)** | Assume (Ch) for an unbounded rate ($q\to\infty$). Then for infinitely many $b$ at least one of the following holds. **(i)** One fixed total uniform language $\mathcal L\in\mathsf{DSPACE}[m^{O(1)}]$ has $D(\mathcal L_m)>3q\log m$ at an input length $m=m(b)$ with $\log m\le b/(6q)$. **(ii)** One fixed language $Z\in\mathsf E=\mathsf{DTIME}[2^{O(n)}]$ has $D(Z_{12b})>b/2$, which is depth greater than $n/24$ at length $n=12b$. | proved, given P4's Chen import |
| Cor. 1.1 | (Ch) implies that $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$ or that $\mathsf E\not\subseteq\mathsf{DEPTH}[n/24]$ infinitely often. In particular it implies $\mathsf{EXP}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$. | proved |
| Cor. 1.2 | If in addition the encoder $z$ has depth at most $b/2$, then branch (i) holds, and (Ch) implies $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$. Depth $b/2$ is $\Omega(\log)$ of the instance length with a large constant, so this case covers any projection encoder and any NC¹ encoder. | proved |
| **Theorem 2 (average case for free)** | In either branch, the worst-case bound upgrades without the two-length machinery. In branch (i), some $\mathcal V\in\mathsf{DTIME}[2^{O(N)}]$ has, at infinitely many $N$, correlation at most $N^{-\Omega(q)}$ with every $G$ of depth at most $\Omega(q)\log N$, and hence with every $G$ with $L(G)\le N^{\Omega(q)}$. In branch (ii), some language in $\mathsf E$ has correlation $2^{-\Omega(n^{1/c})}$ against depth $\Omega(n^{1/c})$, for an absolute $c$. | proved, using P4's amplification lemma |
| Remark 3 (converse) | Suppose some $\mathcal L\in\mathsf{PSPACE}$ is average-case hard against depth $q\log m$ with correlation $2^{-q\log m}$. Applying Chen's theorem to $\mathcal L$ gives a chain with $\log s=O(\log m)=O(b/q)$, where $b=q\log m$. So (Ch), stated for a general hard function in place of $J_b$, is equivalent to such a PSPACE lower bound, up to constants and the encoder. That lower bound already separates deterministic time $2^{O(N)}$ from $N^{\Omega(q)}$-leaf formulas by padding alone. | sketch |
| **Conclusion** | By Theorem A of the earlier package, the two-length template loses $\sqrt R$ unless the odd length is $2^{o(b)}$, that is, unless (Ch) holds. By Theorem 1, (Ch) carries a deterministic lower bound that none of Papers 1–4 provides: P4 gives only nondeterministic separations, and P1's $\mathsf E^{\mathsf{NP}}$ bound concerns polynomial-size formulas and uses an oracle. So removing the square root this way is not easier than proving PSPACE ⊄ NC¹/poly or a linear-depth bound for E. Relative to current knowledge, the $\sqrt R$ in P4 is a genuine limit of the method. | consequence |

$\mathsf{EXP}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$ is open in the literature. It would also follow from P4's own main claim, because NSUBEXP ⊆ EXP. The disjunction in Cor. 1.1 follows from no claim of Papers 1–4. Both of its branches, PSPACE ⊄ NC¹/poly and "E needs depth Ω(n)", are open. The only known result in this direction is uniform NC¹ ⊆ L ⊊ PSPACE.

## Proof of Theorem 1

Fix a large good $h$ with its $b$ and $q$, and write $s=s(b)$ and $m_0=sB$.

**Step 1 (decomposition).** Let $\ell_0$ be a coordinate where $1_K$ has bit $1$ in the fixed basis. Define $F_b\colon\{0,1\}^{m_0}\to\{0,1\}$ by setting $F_b(w)$ to bit $\ell_0$ of $P_1(w)$, reading $w$ as a point of $K^s$. Define $z'\colon\{0,1\}^{10b}\to\{0,1\}^{m_0}$ by $z'(x)=z(x0^{2^{10b}-10b})$. By the interface, $J_b=F_b\circ z'$. Composing circuits adds their depths, so
$$D(J_b)\le D(F_b)+\max_{\ell\le m_0}D(z'_\ell).$$
By definition $J_b$ has correlation at most $2^{-b}<1$ with every depth-$b$ function, so $D(J_b)>b$. Hence either $D(F_b)>b/2$ or some output bit satisfies $D(z'_\ell)>b/2$.

**Step 2 (branch (i): $D(F_b)>b/2$).** Define a total language $\mathcal L$.

- *Format.* An instance has the form $1^{\beta}0\,\langle\sigma\rangle\langle\beta'\rangle\,w$, where $\langle\cdot\rangle$ is a self-delimiting binary code (bits doubled, terminated by $01$). The instance is rejected unless $|w|=\sigma\beta'$.
- *Field.* The field of dimension $\beta'$ is found by exhaustive search for an irreducible polynomial, which takes space $O(\beta'^2)$.
- *Chain data.* The chain procedures of Chen's interface run with parameters $(\beta,\sigma)$, each clocked at $\sigma^{c_0}$ steps, where $c_0$ is the interface's absolute exponent. The instance is rejected if a clock expires.
- *Output.* The output is bit $\ell_0$ of $P_1(w)$, evaluated by the recursion depth-first. A level-$j$ stack frame stores the old value of coordinate $a_j$, one returned field element and a flag, which is $O(B)$ bits. $P_\sigma$ is evaluated by its polynomial-size uniform circuit.

The space used is $O(\sigma\beta')+\mathrm{poly}(\sigma,\beta')+O(\beta)$, which is polynomial in the instance length $m$. So $\mathcal L\in\mathsf{DSPACE}[m^{O(1)}]$, and $\mathcal L$ is total and uniform. The value $s(b)$, which costs time $2^{O(b)}$, is never computed; the header supplies it. This is why the space bound stays polynomial in $m$ even when $s\ll2^b$.

At instance length $m=b+1+|\langle s\rangle|+|\langle B\rangle|+sB$, fixing the header to $1^b0\langle s\rangle\langle B\rangle$ restricts $\mathcal L_m$ to $F_b$. Hence $D(\mathcal L_m)\ge D(F_b)>b/2$.

Since $B\le3s$, we have $m\le 5(b+1)(s+1)^2$, so $\log m\le\log(b+1)+2\log(s+1)+3$. By (Ch) and $b\ge\gamma Hu/3$,
$$2\log(s+1)\le 2\eta uH/q\le\frac{6\eta}{\gamma}\cdot\frac bq=\frac{6}{64(K_1+K_7+K_9)}\cdot\frac bq\le\frac{b}{10q}.$$
Moreover $b/q\ge\gamma u/3=\Omega(\log h)$ while $\log(b+1)=O(\log\log h)$, so $\log(b+1)+3\le b/(30q)$ for large $h$. Hence $\log m\le b/(6q)$, and therefore $D(\mathcal L_m)>b/2\ge3q\log m$.

**Step 3 (branch (ii): $D(z'_\ell)>b/2$ for some $\ell$).** Let $Z$ be the following language at length $12b$. Its instances are pairs $(x,\ell)$ with $|x|=10b$ and $\ell$ written in $2b$ bits; this suffices because $\log(sB)\le b/(10q)+2\le2b$. On an instance, compute $s(b)$ and $B$ in time $2^{O(b)}$. Reject if $\ell\ge sB$; otherwise output bit $\ell$ of $z(x0^{2^{10b}-10b})$, again in time $2^{O(b)}$. Reject at every other length. Then $Z\in\mathsf{DTIME}[2^{O(n)}]$, and fixing $\ell$ restricts $Z_{12b}$ to $z'_\ell$. So $D(Z_{12b})>b/2=n/24$.

**Step 4 (conclusion).** Steps 2–3 apply at every large good $h$. Since $b\to\infty$ as $h\to\infty$, infinitely many distinct $b$ occur, and one of the two branches occurs for infinitely many of them. This gives Cor. 1.1:

- in branch (i), $q\to\infty$ gives $\mathcal L\notin\mathsf{DEPTH}[O(\log m)]$, which equals $\mathsf{NC}^1/\mathrm{poly}$ by balancing;
- in branch (ii), depth $n/24$ is far beyond $O(\log n)$;
- both $\mathcal L$ and $Z$ lie in EXP.

For Cor. 1.2, if $\max_\ell D(z'_\ell)\le b/2$ then branch (ii) cannot occur. ∎

## Proof of Theorem 2

**Branch (i).** Let $m$ and $\mathcal L_m$ be as above, so $D(\mathcal L_m)>3q\log m$.

1. *Polynomial.* Take the field $K'$ of order $2^{B'}$ with $B'=\lceil\log(m+2)\rceil$, and let $P$ be the multilinear extension of $\mathcal L_m$ over $K'$. Then $P$ has total degree at most $m$, $2^{B'}-1\ge m+1$ and $B'\le3m$, so P4's amplification lemma applies with $s:=m$.
2. *Amplified function.* Put $e=\lfloor q\log m/(2K_1)\rfloor$ and $t=512(e+1)(m+1)^2$, and set $\mathcal V'=\Phi_P^{\oplus t}$ on $M=t(m+1)B'=\mathrm{poly}(m)$ bits. Each value of $P$ is a sum of $2^m$ terms, each needing one call to $\mathcal L_m$. So $\mathcal V'$ is computable in space $\mathrm{poly}(m)$, and hence in time $2^{\mathrm{poly}(m)}$.
3. *Hardness.* On Boolean points $P=\mathcal L_m$, so $D_*(P)\ge D(\mathcal L_m)>3q\log m$. By the lemma, $\rho(\mathcal V',Q)>2^{-e}$ would imply $D_*(P)\le D(Q)+K_1(e+\log(m+1))$. Hence every $Q$ with
$$D(Q)\le 3q\log m-\tfrac12q\log m-K_1\log(m+1)-1$$
satisfies $\rho(\mathcal V',Q)\le2^{-e}$. For large $m$ this includes every $Q$ of depth at most $2q\log m$.
4. *Padding.* Pad to length $N=M^{c}$, where the absolute constant $c$ makes the running time $2^{O(N)}$. Then $\log M=\Theta(\log N)$, and $\mathcal V$ has correlation $N^{-\Omega(q)}$ against depth $\Omega(q)\log N$. By balancing, this also covers every $G$ with $L(G)\le N^{\Omega(q)}$.

**Branch (ii).** Apply the same construction to $Z_{n}$ with $n=12b$ and $e=\lfloor b/(8K_1)\rfloor$. The multilinear-extension sum has $2^{n}$ terms, each computable in time $2^{O(n)}$, so the amplified language stays in $\mathsf E$. Its length is $\mathrm{poly}(b)$, and it has correlation $2^{-\Omega(b)}$ against depth $b/2-b/8-K_1\log(n+1)-1\ge b/4$. ∎

## Remark 3 in more detail

Paper 4 states Chen's theorem for a padded PSPACE language at input length $m=2^{10b}$, with $s<2^{Cb}=m^{C/10}$. For a general PSPACE language at length $m$, the same import gives $s\le m^{O(1)}$, so $\log s=O(\log m)$. Suppose such a language is average-case hard against depth $b:=q\log m$. Then $\log s=O(b/q)$, which is (Ch) with a general function in place of $J_b$; this assumes that Theorem B's proof needs only the hardness of $P_1\circ z$ at the even length. But padding that PSPACE language into $\mathsf{DTIME}[2^{O(N)}]$ is already the lower bound. So the route assumes what it would prove, up to the encoder and constant factors. This remark is a sketch, and its exact constants are not checked.

## Open questions

1. Is Chen's encoder $z$ a projection, or NC¹-computable, in the original construction? If so, Cor. 1.2 says (Ch) is exactly as hard as PSPACE ⊄ NC¹/poly in average-case form.
2. Theorems A and 1 together cover every route that keeps the two-length template. Could a template that avoids the Chen chain altogether beat $\sqrt R$? One example would certify $J_b$ directly by sample-tested formulas, with no downward self-reduction. Any such template must still evaluate an object of depth hardness $\omega(\log N_{\rm odd})$ at the odd length. No general barrier for this is known to us.

## Credits

Chen's chain and the constants $\gamma,\eta,K_1,K_7,K_9,K_B$ come from Chen (2025) and from the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), cited as lab manuscripts (`acn2026ntime`, `acn2026formulas`). Hypothesis (Ch) and Theorem A are from the earlier package SquareRootBalancingBarrier. The decomposition, the header trick, the dichotomy and the reduction to deterministic lower bounds are written for this package.

Authored by AI; not verified by humans.
