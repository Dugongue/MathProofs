# Paper 4's Chen import: an audit, a hard-function version of the short-chain theorem, and a bootstrapping contraction

**Status:** written proof, not independently audited. Theorem 1 is an audit and a corollary. Theorem 2 is **conditional** on an average-case depth lower bound for PSPACE that is open. Theorem 3 is a meta-statement about a proof template. No new unconditional lower bound is claimed. Everything here depends on Paper 4 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), *Subexponential Nondeterministic Time Is Average-Case Hard for NC¹*. That manuscript is AI-generated, and its authors say it has been checked only by AI agents.

## What this package answers

The earlier package [JetComplexity_ProjectionEncoderEquivalence_20261225](../JetComplexity_ProjectionEncoderEquivalence_20261225/README.md) (PEE) left three points open.

1. Its Cor. A.1 says that Theorem A, a classical TQBF chain with a projection encoder, can replace Paper 4's import of Chen (2025, §§9.1–9.2) "up to P-uniformity", and adds: "We have not audited every use."
2. Its open question 1 asks whether Theorem B of [JetComplexity_SquareRootBalancingBarrier_20261225](../JetComplexity_SquareRootBalancingBarrier_20261225/README.md) (SRBB) needs the literal diagonal $J_b$ or only *some* hard function.
3. Its §5 item 3 leaves the nondeterministic "bootstrapping" case of its Theorem C open. In that case the depth-hard object depends on guessed witness tables.

| # | Statement | Kind |
|---|---|---|
| **Theorem 1** (audit) | Paper 4 instantiates the Chen interface at seven sites. At every one it uses only a weaker interface (I′): the field arithmetic, $P_s$ and the $S_j$ are evaluable in time $\mathrm{poly}(s)$, and they have **nonuniform** circuits of binary depth $O(\log(s+1))$ and size $\mathrm{poly}(s)$, with absolute constants. The word "uniform" in items (2)–(3) of the imported theorem is never used. PEE's Theorem A satisfies (I′) for each of Paper 4's three padded languages ($J_b$, $J^W_b$, $J^{\rm size}_b$), with $C=10c_L+1$. So the substitution in PEE Cor. A.1 is complete, and no uniformity caveat remains. | audit; corollary of PEE Thm A |
| **Theorem 2** (hard-function transfer) | Suppose a fixed $L\in\mathsf{DSPACE}[n^k]$ has correlation at most $m^{-\lambda(m)}$ with every $G$ of depth at most $\lambda(m)\log m$, for **all** large $m$. Then for every scale satisfying Paper 4's table hypothesis $\mathsf T(\alpha)$ and every rate $r$, some oracle-free $U\in\mathsf{NTIME}[2^{N^{R(N)/\Psi(N)}}]$ has, on an infinite set of lengths, correlation at most $N^{-\mu(N)}$ against depth $\mu(N)\log N$. Here $\mu(N)=\min\{\theta\,\lambda(\lceil N^{\theta}\rceil),\ c_1R(N)\}$, for constants $\theta,c_1>0$. | **conditional** |
| Cor. 2.1 | Answer to question 2. SRBB's Theorem B does not need the literal $J_b$: Case 2 never uses the hard function, and Case 1 needs only average-case hardness of $P_1\circ z$ at the even length. The real requirement is **alignment**: the function must be hard at the scale tied to every large good $h$. $J_b$ is hard at every scale, and an only infinitely-often-hard function is not enough. | proved |
| Cor. 2.2 | When $\lambda\ge R/\theta$ and $R=\Psi$ (the largest rate), the conclusion of Theorem 2 already follows, deterministically, from padding the hypothesis. The template gains over padding only when $R\ll\Psi$, by a factor of order $\Psi/\max(\lambda,R)$, and the price of that gain is nondeterminism. | proved; honest comparison |
| **Theorem 3** (bootstrapping contraction) | Feed the single-valued output of Paper 4's own template (its Theorems 5.3–5.4) back in as a new family of witness tables. The proven table ratio becomes $H'=O(\sqrt{H})$, and the next output ratio is $O(H^{1/4})$. Every template in SRBB's Theorem A class maps proven input ratio $H$ to output ratio $O(\sqrt H)$ when $\log N_{\rm odd}=\Omega(b)$. So self-bootstrapping strictly loses, and after $t$ rounds the ratio is $O(H^{2^{-t}})$. | proved (meta) |

**Honest summary.** Theorem 1 closes a bookkeeping gap. Paper 4's dependence on Chen (2025) can be removed completely, and nothing in its proofs needs DLOGTIME- or P-uniform TC⁰. Theorem 2 shows what SRBB's Theorem B really needs: a PSPACE language that is average-case hard at every length. With that, Paper 4's machinery moves PSPACE hardness into nondeterministic time $2^{N^{R/\Psi}}$ with linear rather than square-root dependence on $R$. Cor. 2.2 is the sobering part. At the largest rate, deterministic padding of the same hypothesis already gives at least as much, so in that case the route contains nothing beyond the hypothesis. Theorem 3 rules out the obvious "nondeterministic escape" from PEE's Theorem C: iterating Paper 4 on its own output contracts the ratio.

## Notation

The notation is Paper 4's. $D$ is binary depth, $\rho(f,G)=|\mathbb E(-1)^{f+G}|$, and $h$ is a good parameter of $\mathsf T(\alpha)$, so $W_h\ne\varnothing$ and $D(w)\ge\alpha H\log h$ for all $w\in W_h$. Further, $H=A(k(h))$, $q=r(k(h))$, $u=\lceil\log h\rceil$, $a=\kappa u\lceil H/q\rceil$, $d=\lfloor\gamma Hu\rfloor$ and $e=\lfloor d/(4K_1)\rfloor$, with $\alpha/8\le\gamma<\alpha/4$. Every valid length $N$ of $h$ satisfies $q\le R(N)\le2q$. The constants $K_1$ (amplification), $K_5$ (Nisan–Wigderson samples), $K_7$ (depth drop), $K_T,K_9$ (suffix soundness) and $K_B$ (balancing) are Paper 4's. The *ratio* of a length is the certified average-case depth divided by $\log N$.

## Theorem 1: the uniformity audit

**The weak interface (I′).** We are given a field $K$ of dimension $B\in[s,3s]$ in a fixed linear basis, polynomials $P_1,\dots,P_s\colon K^s\to K$ of total degree at most $s$, data $(a_j,S_j)$ satisfying the downward recursion, and an encoder $z$ with $P_1(z(x))=J(x)$. We require:

- (E) $s$, the field, all $(a_j,S_j)$ and $z(x)$ are computable in time $2^{O(b)}$. Field addition, multiplication, interpolation at $s+1$ fixed points, each $S_j$ and $P_s$ are evaluable in time $\mathrm{poly}(s)$ on explicit arguments.
- (D) There are absolute constants $c_D,c_S$ such that $P_s$, each $S_j$, field multiplication and interpolation have nonuniform circuits of binary depth at most $c_D\log(s+1)$ and size at most $(s+1)^{c_S}$.

Paper 4's imported theorem asks for "uniform polynomial-size TC⁰" in items (2)–(3). It turns this into (D) through its remark that majority has logarithmic binary depth.

**The seven sites.** Below, each site of Paper 4 that cites the imported theorem is listed with what it uses.

1. *Depth-drop inequality* (eq. `chen-drop`): $\mathcal C_*(P_s)\le K_7\log(s+1)$ and $\mathcal C_*(P_j)\le\mathcal C_*(P_{j+1})+K_7\log(s+1)$. In mode 0 this uses depth (D). In mode 1 it uses size (D): two evaluations of $P_{j+1}$ followed by a $\mathrm{poly}(s)$-size circuit for $S_j$. The constant $K_7$ must be absolute, and it is, because $c_D,c_S$ are. Uniformity is not used.
2. *Suffix soundness, item (3)* (complexity of $Q_{\rm test}$). The statement that $Q_{\rm test}$ has $\mathcal C\le d+K_T\log(s+1)$ is an existence claim about a circuit, so (D) suffices. The second sentence, "evaluated deterministically in time polynomial in $s$ and $2^d$", uses (E). Uniformity is not used.
3. *Suffix soundness, items (1), (2) and (4).* These use only the recursion, the degree bound and $|K|=2^B\ge2^s$.
4. *Scale-transfer machine* (Theorem 4.3). It computes $s(b)$, the sequence data and $z(x')$ in time $2^{O(b)}$, and it runs $Q_{\rm test}$ on explicit descriptions. That is (E). The length encoding $N_i=2(2^{Jb}+h2^{Cb}+i)+1$ needs $s<2^{Cb}$.
5. *Wide-gate soundness* (Lemma 6.2(3)). The bounds on $L_m(P_s)$ and $L_m(P_j)$ are derived from binary depth $O(\log(s+1))$ and the regrouping rule, so (D) suffices.
6. *The wide diagonal $J^W_b$* (Lemma 6.3) and *the size diagonal $J^{\rm size}_b$* (Lemma 7.4). Both apply the imported theorem to a padded language in space $2^{O(b)}$ at length $2^{10b}$. Each uses (E) and (D) exactly as in sites 1–4.
7. *Single-valuedness* (Proposition 5.2) and *the two-mode machine* (§7.2). These reuse sites 2–4 verbatim.

No site uses DLOGTIME-uniformity, logspace-uniformity, or any uniformity of the TC⁰ circuits. The machine never builds those circuits: wherever it needs a value, it computes it directly under (E).

**Theorem 1.** For $L\in\{J_b\text{-padded},\ L^W,\ L^{\rm size}\}$, the chain of PEE's Theorem A at length $n=2^{10b}$ satisfies (I′) with $s\le n^{c_L}$, hence $s<2^{Cb}$ for $C=10c_L+1$, and with a projection encoder. So Theorems 4.3, 4.4, 5.3, 5.4, 6.4, 6.5, 7.7, 7.8 and 7.10 of Paper 4 hold with PEE's Theorem A in place of Chen (2025), and no other change is needed.

*Proof.* Each of the three padded languages lies in $\mathsf{DSPACE}[2^{O(b)}]=\mathsf{DSPACE}[n^{O(1)}]$ at length $n=2^{10b}$, as Paper 4's own lemmas show. Its value at that length is all Theorem A needs, because Theorem A builds a chain for $L_n$ alone. Take PEE's Theorem A at that length.

(E): Theorem A's data are computable in time $\mathrm{poly}(n)=2^{O(b)}$. $P_s=G_0$ is the explicit arithmetized CNF, and field operations in $\mathbb F_2[x]/(f_\ell)$ take time $\mathrm{poly}(B)$.

(D): PEE's Lemma 2 and Corollary 3 give threshold circuits of constant depth and size $\mathrm{poly}(t,B)$ with an absolute exponent. In $P_s$ there are $t\le c\le s$ clauses, and interpolation has $s+1$ terms. Paper 4's majority remark converts these into binary depth $O(\log(s+1))$ and size $\mathrm{poly}(s)$ with absolute constants. $S_j$ is at most one multiplication and two additions.

Degree: every $P_j$ has degree at most $s$ (PEE, Step 3). $B=2\cdot3^\ell\in[s,3s]$, $s\ge2n\ge8$, and $P_1(z(y))=L(y)\in\{0_K,1_K\}$. For $J^{\rm size}_b$ the input $x\in\{0,1\}^{10b^2}$ is padded with zeros to length $2^{10b}$, which a projection does. ∎

*Remark.* PEE Cor. A.1 hedged on P-uniformity. That hedge can now be dropped: P-uniformity is more than Paper 4 uses. TC⁰ is also more than it uses. Any family of $O(\log s)$-depth circuits for iterated multiplication in $K$ would do, for example the classical NC¹ bounds. Iterated multiplication is still needed, because the interpolant must be evaluated at a random point, which requires the powers $u^k$, and Frobenius linearity only gives $u^{2^j}$.

## Theorem 2: the hard-function transfer

**Hypothesis $(\mathrm P_\lambda)$.** $L\in\mathsf{DSPACE}[n^k]$ is fixed. $\lambda\colon\mathbb N\to\mathbb N$ is nondecreasing and computable in time $\mathrm{poly}(m)$. For all sufficiently large $m$ and every $G\colon\{0,1\}^m\to\{0,1\}$ with $D(G)\le\lambda(m)\log m$, we have $\rho(L_m,G)\le m^{-\lambda(m)}$.

**Theorem 2.** Assume $(\mathrm P_\lambda)$, a scale $(\Psi,k,A,\Delta)$ satisfying $\mathsf T(\alpha)$, and any rate $r$ (nondecreasing, $r\le A$, $r(i+1)\le2r(i)$). Then there are constants $\theta,c_1>0$, an oracle-free $U\in\mathsf{NTIME}[2^{N^{R(N)/\Psi(N)}}]$ and an infinite set $I$ such that, for $N\in I$ and every $G$ with $D(G)\le\mu(N)\log N$, $\rho(U_N,G)\le N^{-\mu(N)}$. Here
$$\mu(N)=\min\{\theta\,\lambda(\lceil N^{\theta}\rceil),\ c_1R(N)\},\qquad c_1=\frac{\gamma}{160K_1\kappa}.$$

*Proof.* The proof is SRBB's Theorem B with $J_b$ replaced by $L_m$ and Chen's chain replaced by PEE's Theorem A. Put $\eta'=\gamma/(64(K_1+K_7+K_9))$ and let
$$\theta_0=\min\Bigl\{\frac{\eta'}{4c_L\kappa},\ \frac1{16c_L}\Bigr\},\qquad m=m(h)=2^{\lfloor\theta_0a\rfloor},\qquad \theta=\theta_0/2 .$$

*Chain.* Theorem A gives a chain for $L_m$ with a projection encoder and $\log(s+1)\le c_L\log m+1\le c_L\theta_0a+1$. Since $a\le2\kappa Hu/q\le2\kappa Hu$, this gives $\log(s+1)\le\eta'Hu/2+1\le\eta'Hu$ and also $\log(s+1)\le a/8$ for large $h$. Then Paper 4's three inequalities hold, since they need only $(K_1+K_7+K_9)\log(s+1)\le(\gamma/64)Hu$:

- (i) $d+K_9(\log(s+1)+\log(p+1))<\alpha H\log h$;
- (ii) $K_7\log(s+1)\le d$;
- (iii) $(K_1+K_7)\log(s+1)\le d/4$.

*Lengths.* The even lengths are $N_0(h)=2(2^a+h)$. The machine reads the first $m<2^a$ input bits $x'$, and the encoder is $z(x')=(x',0,\dots,0)$. The odd lengths are SRBB's, $N_i(h)=2(2^E+h2^{E/2}+i)+1$ with $E=2\max\{a,4\lceil\log(s+1)\rceil+\lceil\log(e+1)\rceil+12,u+1\}$. Since $\log(s+1)\le a/8$ and $\log(e+1)\le a/64$, $E=2a$ for large $h$. Decoding and injectivity are as in SRBB. The machine computes $m(h)$ and $s$ only after the $\mathrm{poly}(N)$-time format checks. Both cost $\mathrm{poly}(m)=2^{O(a)}$, which is within budget because $\log N\ge a$.

*Machine and running time.* The machine is Paper 4's: guess $w$, check $w\in W_h$, guess depth-$d$ descriptions, run the suffix test on every Nisan–Wigderson sample from $w$, and output $[A_1(z(x'))=1_K]$ at $N_0$ or the XOR of inner products at $N_i$. The sample length is $M=sB$, so $\log M=O(a)=o(p)$. Paper 4's bound $2^{h^{21}}\le2^{N^{R/\Psi}}$ applies unchanged, because it needs only $\log N\ge a$ and $\log(sB)=o(h)$.

*Case 1: $D_*(P_j)\le d$ for all $j$.* Completeness and soundness (Paper 4, Lemma 3.4(1),(4), using (i)) give $U_{N_0}(x)=P_1(z(x'))=L_m(x')$. Fixing the ignored bits does not increase depth. So every $G$ with $D(G)\le\lambda(m)\log m$ has $\rho(U_{N_0},G)\le2^{-\lambda(m)\log m}$. For large $h$, $\log m=\lfloor\theta_0a\rfloor\ge\theta\log N_0$, because $\log N_0\le a+2$. Monotonicity gives $\lambda(m)\ge\lambda(\lceil N_0^{\theta}\rceil)$. So $\rho\le N_0^{-\theta\lambda(\lceil N_0^\theta\rceil)}$ against depth $\theta\lambda(\lceil N_0^\theta\rceil)\log N_0$.

*Case 2: some $D_*(P_j)>d$.* This is Paper 4's Case 2 verbatim, and it uses only (ii), (iii) and the depth drop. **The function $L_m$ plays no role in it.** At $N_{i^*}$, every $G$ of depth at most $d/4$ has $\rho\le2^{-e}$. As in SRBB, $e\ge\gamma Hu/(16K_1)$ and $\log N_{i^*}\le2a+2\le5\kappa Hu/q$, so $e\ge c_1R(N)\log N$ with $c_1=\gamma/(160K_1\kappa)$, using $R\le2q$. Also $c_1R\log N\le d/4$.

In either case the chosen length works with $\mu(N)$ as stated. These lengths are at least $h$, so collecting them over all large good $h$ gives $I$. ∎

**Cor. 2.1 (answer to PEE open question 1).** Theorem 2's proof shows where the hard function enters SRBB's Theorem B. It enters only in Case 1, only through the average-case hardness of $P_1\circ z$, and only at the single even length tied to $h$. Two consequences follow.

- *Some hard $J$ suffices.* Any uniformly constructible family with Paper 4's interface, enough input room ($n_J<2^a$) and the short-chain bound replaces $J_b$.
- *Alignment is needed.* The good parameters $h$ come from the companion verifier and are only known to be infinite. A function that is hard only at infinitely many scales may miss all of them. $J_b$ avoids the problem by being hard at every $b$. The requirement can be weakened from "all large $m$" to a set of hard lengths that meets every window $[X^{\theta_0/2},X^{\theta_0}]$. For this, the machine handles every candidate $m$ with $\log m\in[\theta_0a/2,\theta_0a]$ on its own pair of lengths, encoding the index next to $h$. SRBB's Theorem A already allows several chain parameters per $h$. With the window, Case 1 loses a factor of 2 in $\theta$. We give this variant only as a sketch.

The literal-$J_b$ question (PEE open question 2) is therefore separate. For SRBB's Theorem B, $J_b$ matters only as one convenient function that is hard everywhere.

**Cor. 2.2 (comparison with padding).** Assume $(\mathrm P_\lambda)$ with $\lambda\ge c_1R/\theta$, so that $\mu=c_1R$.

- *At the largest rate*, $R=\Psi$, the time bound is $2^{N}$. Padding $L$ directly gives a language in $\mathsf{DTIME}[2^{O(N)}]$: put $L_m$ at length $N=m^k$, which is affordable because $L\in\mathsf{DSPACE}[m^k]\subseteq\mathsf{DTIME}[2^{O(m^k)}]$. Its ratio is $\lambda(m)\log m/\log N=\lambda/k\ge c_1\Psi/(k\theta)$. That is a *deterministic* statement at least as strong as Theorem 2 up to constants. So SRBB's Cor. B.1, in its hard-function form, follows from its own hypothesis without the two-length machinery.
- *At smaller rates*, $R\ll\Psi$, padding into time $2^{N^{R/\Psi}}$ needs $m^k\le N^{R/\Psi}$. That gives ratio $\lambda R/(k\Psi)$. Theorem 2 gives $\Theta(\min(\lambda,R))$, so it gains a factor of order $\Psi/\max(\lambda,R)$. That gain comes from the witness tables: the nondeterministic machine reaches $L_m$ at $m=N^{\Theta(1)}$, which deterministic time $2^{N^{R/\Psi}}$ cannot evaluate.

Under any reading, $(\mathrm P_\lambda)$ with $\lambda\to\infty$ already gives $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$, which is open.

## Theorem 3: bootstrapping contracts the ratio

PEE's Theorem C left open whether a template could gain by making its depth-hard object depend on guessed witness tables. The natural candidate is Paper 4 itself: its output is single-valued at its hard lengths. So the truth tables of its output can be certified nondeterministically and offered as a new witness family.

**Construction.** Let $G_1,G_0$ be the advice-free machines of Paper 4's Theorem 5.4 for a rate $r$, with agreement set $E$. For $N\in\mathbb N$ let $W'_N$ be the set of tables $w\colon\{0,1\}^N\to\{0,1\}$ for which there are accepting branches of $G_{w(x)}(x)$ for all $x$. A machine checks a guessed $w$ together with $2^N$ guessed branches in time $2^{N+N^{R/\Psi}}\le2^{O(N)}$ when $R\le\Psi$. For $N\in E$, complementary agreement forces $W'_N=\{U_N\}$, and Paper 4's Theorem 5.4(3) gives $D(w)\ge c\sqrt{R(N)}\log N$. So $W'$ satisfies a table hypothesis with **proven** ratio $H'(N)=c\sqrt{R(N)}\le c\sqrt{H}$, with $p=N$. Paper 4's machine guesses $w$ anyway, so nondeterministic verification within budget suffices: the deterministic-verification clause of the imported verifier theorem is used only through running time.

**Theorem 3.** Take any template in the class of SRBB's Theorem A, run on a witness family whose proven ratio is $H$ (so the soundness cap is $d\le\alpha Hu$), with rate $q\le H$ and $\log N_{\rm odd}\ge c_0b$. Its certified output ratio is at most $1+\sqrt{23\alpha q/c_0}=O(\sqrt H)$. Feeding the output back in through the construction above gives proven table ratio $H'=O(\sqrt H)$, and the next output ratio is $O(H^{1/4})$. After $t$ rounds the output ratio is $O(H^{2^{-t}})$ with constants depending on $t$. In particular, no finite iteration beats one direct application to the original family.

*Proof.* SRBB's Theorem A uses three facts:

- the explicit $2^p$-bit table is written within the time budget, so $\log N_0\gtrsim(H/2q)\log h$;
- the soundness cap is $d\le\alpha Hu$;
- in Case 1 the even-length language is a junta on $O(b)$ bits.

None of these depends on where the tables come from, so its bound applies to $W'$ with $H'$ in place of $H$ and $q'\le H'$. The first claim is that bound with $b/\log N_{\rm odd}\le1/c_0$. The second is the construction, and the third follows by induction. ∎

**Reading.**

1. The contraction is relative to *proven* hardness. The true depth of $U_N$ may exceed $c\sqrt R\log N$, but a template can use only what it can prove in the soundness step.
2. So the nondeterministic case of PEE's Theorem C does not help within the two-length template. Witness-dependent objects are just witness tables again, and the template loses a square root on each pass. Beating $\sqrt R$ needs a fresh table source of ratio $\gg R^2$ at the same parameters, or an odd length $2^{o(b)}$. By PEE's Theorem B and by Theorem 2 above, the latter amounts to a PSPACE average-case depth lower bound.

## Open questions

1. Can the alignment requirement in Theorem 2 be removed altogether? For example, could the companion verifier be modified to make its good parameters $h$ dense, which would let an infinitely-often-hard PSPACE language suffice?
2. Is there any template outside SRBB's Theorem A class, for example one that does not write an explicit $2^{\Omega(h)}$-bit table at the even length, for which Theorem 3's contraction fails?
3. In Cor. 2.2's regime $R\ll\Psi$, is the factor $\Psi/\max(\lambda,R)$ that Theorem 2 gains over padding the best possible, or can a deterministic argument match it?

## Credits

The template, the constants, the amplification, sampling and suffix-soundness lemmas, and Theorems 4.3, 5.3 and 5.4 are from Paper 4 of the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (cited there as `acn2026ntime`). That paper imports the chain from L. Chen (2025, §§9.1–9.2). The projection-encoder chain is PEE's Theorem A, a write-up of the classical arithmetization of Shamir, Shen and Trevisan–Vadhan. The two-length barrier and the reparametrisation under short chains are from [JetComplexity_SquareRootBalancingBarrier_20261225](../JetComplexity_SquareRootBalancingBarrier_20261225/README.md), and the circularity results are from [JetComplexity_ShortChainCircularity_20261225](../JetComplexity_ShortChainCircularity_20261225/README.md). The site-by-site audit, the hard-function transfer with its alignment condition, the comparison with padding and the bootstrapping contraction are written for this package.

Authored by AI; not verified by humans.
