# Paper 4's chain hypothesis with a projection encoder is equivalent to PSPACE ⊄ NC¹-type depth bounds

**Status:** written proof, not independently audited. Theorem A is a classical construction (Shamir, Shen, Trevisan–Vadhan) written out so that the encoder and the TC⁰ claims can be checked. Theorem B is the rigorous form of Remark 3 of [JetComplexity_ShortChainCircularity_20261225](../JetComplexity_ShortChainCircularity_20261225/README.md), together with its converse. Theorem C is an elementary barrier observation. None of the results proves an unconditional lower bound. They locate the hypothesis that would remove the $\sqrt R$ loss in Paper 4 of [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes), an AI-generated manuscript whose authors say it has been checked only by AI agents.

## What this package answers

The earlier package ShortChainCircularity (SCC) left two open questions and one sketch:

1. Is the encoder $z$ in Chen's chain a projection or NC¹-computable? (SCC open question 1.)
2. Make Remark 3 (the converse: PSPACE hardness gives short chains) rigorous.
3. Is there a barrier for templates that avoid the chain altogether? (SCC open question 2.)

| # | Statement | Status |
|---|---|---|
| **Theorem A** (projection encoder) | For every $L\in\mathsf{DSPACE}[n^k]$ there is a constant $c_L$ and, for every $n\ge2$, a chain satisfying Paper 4's whole Chen interface (1)–(3) for $L_n$ with $s\le n^{c_L}$, in which the encoder $z\colon\{0,1\}^n\to K^s$ is a **projection**: every output bit is an input bit or the constant $0$. The terminal polynomial, field multiplication and interpolation are in P-uniform TC⁰. | proved; classical construction, self-contained proof |
| Cor. A.1 | Answer to open question 1: Paper 4 uses Chen's theorem only through the interface, so the interface can always be instantiated with a projection encoder. Paper 4's import of Chen (2025, §§9.1–9.2) can also be replaced by Theorem A, up to P-uniformity in place of DLOGTIME-uniformity. | proved, see caveat in §3 |
| **Theorem B** (equivalence; Remark 3 made rigorous) | Call $\lambda=b/\log(s+1)$ the *ratio* of a chain for a function of depth hardness $b$. **(⇒)** Uniform projection chains of ratio $\lambda$ at infinitely many scales give one fixed language in PSPACE of depth greater than $(\lambda/(c_U+1))\log m$ at infinitely many lengths $m$. **(⇐)** A language $L\in\mathsf{PSPACE}$ with correlation at most $2^{-\beta}$ against depth $\beta$ at length $m$ gives a uniform projection chain of ratio $\beta/((c_L+1)\log m)$ for $L_m$. | proved |
| Cor. B.1 | For unbounded $\lambda$, three statements are equivalent up to constant factors in $\lambda$: uniform projection chains of ratio $\lambda$ exist infinitely often; PSPACE has worst-case depth $\lambda\log m$ infinitely often; PSPACE has correlation $2^{-\lambda\log m}$ against depth $\lambda\log m$ infinitely often. Each implies $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$. | proved; the average-case step uses Paper 4's amplification lemma |
| **Theorem C** (evaluation barrier) | Suppose a template must, at an odd length $N$, use a function of depth greater than $\lambda_N\log N$ with $\lambda_N\to\infty$, and the machine evaluates that function deterministically within its time budget $T(N)$. Then the template already contains a proof of $\mathsf{DTIME}[T^{O(1)}]\not\subseteq\mathsf{DEPTH}[\lambda_N\log N]$ infinitely often. For $T=2^{N^{o(1)}}$ this is the deterministic strengthening of Paper 4's main theorem, which is open. If the evaluation is in polynomial space, it gives $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$. | proved; elementary |

**Honest summary.** Theorem A is not new mathematics: it is the standard arithmetization of TQBF with Shen's linearization. What is new is the observation that its encoder is a projection, and the check that every item of Paper 4's interface holds for it. Theorem B turns SCC's Remark 3 into a theorem: for projection encoders, the short-chain hypothesis is *equivalent*, up to constants, to an average-case depth lower bound for PSPACE. It is therefore exactly as hard as PSPACE ⊄ NC¹/poly in its quantitative form. Theorem C is a two-line observation that rules out the most natural chain-free alternatives.

## 1. Setting and notation

$D(f)$ is binary circuit depth and $\rho(f,G)=|\mathbb E_x(-1)^{f(x)+G(x)}|$, as in Paper 4. A map $z\colon\{0,1\}^n\to\{0,1\}^M$ is a *projection* if every output bit is an input bit $x_i$ or a constant. Composing with a projection does not increase depth: $D(F\circ z)\le D(F)$.

**Paper 4's Chen interface** for a Boolean function $J\colon\{0,1\}^n\to\{0,1\}$ consists of the following data:

- a binary field $K$ of dimension $B\in[s,3s]$ in a fixed linear basis;
- polynomials $P_1,\dots,P_s\colon K^s\to K$ of total degree at most $s$;
- coordinates $a_j\in[s]$ and operations $S_j$ among $(u,y_0,y_1)\mapsto y_0y_1$, $1-(1-y_0)(1-y_1)$ and $uy_1+(1-u)y_0$, satisfying
$$P_j(z)=S_j\bigl(z_{a_j},P_{j+1}(z_{a_j\leftarrow0}),P_{j+1}(z_{a_j\leftarrow1})\bigr)\qquad(z\in K^s,\ j<s);$$
- $P_s$, field addition, field multiplication and degree-$\le s$ interpolation at $s+1$ fixed points, all in uniform polynomial-size TC⁰;
- an encoder $z\colon\{0,1\}^n\to K^s$ with $P_1(z(x))=J(x)\in\{0_K,1_K\}$.

The chain is **uniform** (condition (U)) if a fixed algorithm, given a header string $\mathsf h$ of length at most $\mathrm{poly}(s)$ that identifies the instance, outputs the field's defining polynomial, all $a_j$ and $S_j$, and a circuit for $P_s$ in time $\mathrm{poly}(s)$. Let $c_U$ be a constant with $|\mathsf h|+sB+O(\log s)\le(s+1)^{c_U}$.

## 2. Two lemmas

**Lemma 1 (explicit field).** For $\ell\ge0$, $f_\ell(x)=x^{2\cdot3^\ell}+x^{3^\ell}+1$ is irreducible over $\mathbb F_2$. For every $s\ge2$ some $\ell$ gives $B=2\cdot3^\ell\in[s,3s]$.

*Proof.* $f_\ell=\Phi_3(x^{3^\ell})=\Phi_{3^{\ell+1}}(x)$ is a cyclotomic polynomial. $\Phi_{p^k}$ is irreducible over $\mathbb F_2$ exactly when $2$ has order $\varphi(p^k)$ modulo $p^k$. The powers of $2$ modulo $9$ are $2,4,8,7,5,1$, so $2$ is a primitive root modulo $9$, and a primitive root modulo $p^2$ is one modulo every $p^k$. For the second claim take the least $\ell$ with $2\cdot3^\ell\ge s$. Then $2\cdot3^{\ell-1}<s$, so $B<3s$. ∎

**Lemma 2 (iterated multiplication in TC⁰).** Let $f$ be a fixed irreducible polynomial of degree $B$ over $\mathbb F_2$. The product of $t$ elements of $\mathbb F_2[x]/(f)$, each given by its $B$ coefficient bits, is computed by a P-uniform threshold circuit of constant depth and size $\mathrm{poly}(t,B)$.

*Proof.* Lift each factor to a polynomial of degree less than $B$. The true product $\Pi$ has degree less than $D:=tB$.

1. *Moduli.* Let $d\ge4$ be least with $2^{d-1}\ge D$, so $2^d\le4D+16$. The number $I_d$ of monic irreducible polynomials of degree $d$ satisfies $dI_d\ge2^d-2^{d/2+1}\ge2^{d-1}\ge D$. Pick distinct monic irreducibles $g_1,\dots,g_k$ of degree $d$ with $kd\ge D$, and put $G=\prod g_i$. Since $\deg\Pi<\deg G$, the residues $\Pi\bmod g_i$ determine $\Pi$.
2. *Residues.* Reducing a factor modulo $g_i$ is an $\mathbb F_2$-linear map of its bits, so each residue bit is a parity of input bits. Parity of polynomially many bits is in TC⁰.
3. *Products in small fields.* $F_i=\mathbb F_2[x]/(g_i)$ has $2^d=O(D)$ elements. Fix a generator $\omega_i$ of $F_i^\times$. The product of the $t$ residues is $0$ if some residue is $0$, an OR gate. Otherwise it is $\omega_i^{E}$, where $E$ is the sum of the discrete logarithms of the residues taken modulo $2^d-1$. Discrete logarithm on $d=O(\log D)$ bits is a table lookup of size $\mathrm{poly}(D)$, and so is exponentiation. Iterated addition of $t$ numbers of $d$ bits is in TC⁰ (Chandra–Stockmeyer–Vishkin). The sum has $O(\log(tD))$ bits, so reducing it modulo $2^d-1$ is again a polynomial-size lookup.
4. *Chinese remaindering.* With fixed $E_i\equiv1\pmod{g_i}$ and $E_i\equiv0\pmod{g_{i'}}$ for $i'\ne i$, we have $\Pi=\sum_ir_iE_i\bmod G$, where $r_i$ is the residue product in $F_i$. This is $\mathbb F_2$-linear in the bits of the $r_i$, hence parities.
5. *Reduction.* Reducing $\Pi$ modulo $f$ is linear again.

All tables, the $g_i$, the $\omega_i$ and the $E_i$ are found by brute force over polynomials of degree $O(\log D)$ in time $\mathrm{poly}(t,B)$. ∎

**Corollary 3.** In $K=\mathbb F_2[x]/(f)$ the following are in P-uniform TC⁰ of size $\mathrm{poly}(B,s)$: multiplication; iterated products of $\mathrm{poly}(s)$ elements; and interpolation $R(u)=\sum_{i=0}^sA_i\,c_i\prod_{k\ne i}(u-\alpha_k)$, where the constants are $c_i=\prod_{k\ne i}(\alpha_i-\alpha_k)^{-1}$. Multiplication by a constant is linear. Addition is bitwise XOR.

## 3. Theorem A: a projection-encoder chain for every PSPACE language

**Theorem A.** Let $L\in\mathsf{DSPACE}[n^k]$. There is a constant $c_L$ such that for every $n\ge2$ there are data $(K,B,s,P_j,a_j,S_j,z)$ satisfying the whole interface of §1 for $J=L_n$, with the following properties:

- $s\le n^{c_L}$;
- the encoder is $z(y)=(y_1,\dots,y_n,0,\dots,0)$, with each $y_i\in\{0,1\}$ embedded as $0_K$ or $1_K$, so $z$ is a projection;
- condition (U) holds with header $1^n$;
- everything is computable in time $\mathrm{poly}(n)$.

*Proof.*

**Step 1 (QBF with free input variables).** Let $M$ decide $L$ in space $n^k$ with a read-only input tape. A configuration without the input has $S'=O(n^k)$ bits: state, input-head position, work tape and work head. Fix the initial configuration $c_{\rm in}$ and a unique accepting configuration $c_{\rm acc}$. The successor relation depends on $y$ only through the scanned bit:
$$\mathrm{Next}_y(c,c')\iff\exists\sigma\ \Bigl[\textstyle\bigwedge_{i=1}^n\bigl([\mathrm{pos}(c)=i]\to(\sigma\leftrightarrow y_i)\bigr)\wedge\mathrm{End}(c,\sigma)\wedge T(c,\sigma,c')\Bigr].$$
Here $T$ is a fixed local transition check and $\mathrm{End}$ handles the endmarkers. Since $\mathrm{pos}(c)$ takes a single value, the bracket forces $\sigma$ to be the scanned symbol. Stockmeyer–Meyer recursion builds the reachability predicate:
- $\mathrm{Reach}_0(c,c')=[c=c']\vee\mathrm{Next}_y(c,c')$;
- $\mathrm{Reach}_{i+1}(c,c')=\exists m\,\forall e\,\forall p\,\forall p'\,\bigl[((e=0\wedge p=c\wedge p'=m)\vee(e=1\wedge p=m\wedge p'=c'))\to\mathrm{Reach}_i(p,p')\bigr]$.

Then $L(y)=\mathrm{Reach}_{S'}(c_{\rm in},c_{\rm acc})$. Rename bound variables apart and move quantifiers outward; this is valid because each moved variable is fresh. Tseitin-encode the quantifier-free matrix with innermost existential variables; for each assignment of the outer variables exactly one assignment of the Tseitin variables satisfies the consistency clauses, so the truth value is preserved. The result is
$$L(y)=Q_1v_1\cdots Q_rv_r\ \varphi(y,v)\qquad(y\in\{0,1\}^n),$$
with $\varphi$ a 3-CNF of $c$ clauses and $r,c\le\mathrm{poly}(n)$. **The quantifier prefix and the clause structure depend only on $n$; $y$ occurs only as free literals.** This is the one point beyond the textbook proof, and it holds because the sole use of $y$ is the bracket above.

**Step 2 (arithmetization with linearization).** Put $N=n+r$, with coordinates $1..n$ for $y$ and $n+1..N$ for $v$. Choose
$$s=\max\{r(N+1)+1,\ 3c,\ 2N\}.$$
This gives $s>N$, so padding coordinates exist. Take $K$ from Lemma 1. Let $G_0$ be the arithmetization of $\varphi$: a literal $x$ maps to $x$, a literal $\neg x$ to $1+x$, a clause to $1+\prod(1+\hat\ell)$, and the CNF to the product over clauses. Thus $\deg G_0\le3c\le s$. For a coordinate $a$ define three operators:
- $\forall_aG=G_{a\leftarrow0}\cdot G_{a\leftarrow1}$;
- $\exists_aG=1-(1-G_{a\leftarrow0})(1-G_{a\leftarrow1})$;
- $\mathsf R_aG=x_aG_{a\leftarrow1}+(1-x_a)G_{a\leftarrow0}$.

Each has one of the three allowed forms $S(x_a,G_{a\leftarrow0},G_{a\leftarrow1})$. Let $\mathsf R_*=\mathsf R_1\cdots\mathsf R_N$, and take the operator word
$$O_1\cdots O_{s-1}=[Q_1v_1]\,\mathsf R_*\,[Q_2v_2]\,\mathsf R_*\cdots[Q_rv_r]\,\mathsf R_*\,\underbrace{\mathsf R_{a_0}\cdots\mathsf R_{a_0}}_{\text{padding}},$$
where $a_0=N+1$ is a padding coordinate. Set $P_s=G_0$ and $P_j=O_jP_{j+1}$. The recursion holds identically on $K^s$ by definition.

**Step 3 (degree).** $\mathsf R_a$ never raises total degree: if $G$ has $x_a$-degree $0$ then $\mathsf R_aG=G$, and otherwise each term has degree at most $\deg G$. After $\mathsf R_*$ the polynomial is multilinear in $x_1..x_N$, so it has degree at most $N$. A quantifier applied to a multilinear polynomial gives degree at most $2N-2$. Padding steps act on a coordinate on which $G_0$ does not depend, so $\mathsf R_{a_0}G=G$. Hence every $P_j$ has degree at most $\max\{3c,2N\}\le s$.

**Step 4 (correctness).** On Boolean points $x\in\{0,1\}^s$, $\mathsf R_aG(x)=G(x)$, while $\forall_a$ and $\exists_a$ compute AND and OR of the two Boolean values $G(x_{a\leftarrow0})$ and $G(x_{a\leftarrow1})$. By induction from $j=s$ upward, $P_j(x)$ is the truth value of the QBF obtained from the quantifiers among $O_j,\dots,O_{s-1}$ applied to $\varphi$, with free variables read from $x$. At $j=1$ all of $v$ is bound, so $P_1(x)=L(y)$ for every Boolean $x$ whose first $n$ coordinates are $y$. In particular $P_1(z(y))=L(y)$. In the polynomial basis $1_K=(1,0,\dots,0)$, so coordinate $i\le n$ of $z(y)$ has bits $(y_i,0,\dots,0)$ and every other coordinate is $0$. So $z$ is a projection.

**Step 5 (complexity).** $P_s=G_0$ is a product over clauses of $1+\prod_{\ell\in C}(1+\hat\ell)$. That is two layers of iterated products plus XORs, so it is in P-uniform TC⁰ by Lemma 2. Item (3) of the interface is Corollary 3, and $|K|=2^B\ge2^s\ge s+1$ supplies the interpolation points. The data $a_j$ and $S_j$ are read off the operator word in time $\mathrm{poly}(n)$. Since $r,c\le\mathrm{poly}(n)$, we get $s\le n^{c_L}$. In Paper 4's parametrization ($n=2^{10b}$) this gives $s<2^{Cb}$ with $C=10c_L+1$. ∎

**Cor. A.1.** Paper 4 states Chen's theorem as an interface (the imported Chen theorem of its §2) and, as far as its text shows, uses only that interface. So Theorem A can stand in for the import, with a projection encoder. Two caveats:

1. Theorem A gives P-uniform TC⁰. Paper 4 says "uniform" but uses this, as far as we can see, only for binary depth $O(\log s)$, gate count $\mathrm{poly}(s)$, and construction of the circuits in time $\mathrm{poly}(s)$ by the nondeterministic machine. P-uniformity gives all three. We have not audited every use.
2. For a *short* chain, with $\log s=o(b)$ as hypothesis (Ch) of SCC demands, Theorem A applied to Paper 4's padded $J_b$ language does not help: it gives $\log s=\Theta(b)$. Theorem B shows what short chains are equivalent to.

## 4. Theorem B: the equivalence (Remark 3 of SCC, made rigorous)

A *projection chain at scale $b$* is a chain satisfying the interface for some $J\colon\{0,1\}^{n_J}\to\{0,1\}$ with the following properties:
- $D(J)>b$ (worst-case form), or $\rho(J,G)\le2^{-b}$ whenever $D(G)\le b$ (average-case form, which implies the worst case);
- $z$ is a projection;
- condition (U) holds.

Its **ratio** is $\lambda=b/\log(s+1)$. SCC's (Ch) asks for ratio $\lambda\ge64(K_1+K_7+K_9)q/3$, which tends to infinity with the rate $q$. To see this, combine $\log(s+1)\le\eta uH/q$, $\eta=\gamma/(64(K_1+K_7+K_9))$ and $b\ge\gamma Hu/3$.

**Theorem B.**

**(⇒)** Suppose that for infinitely many $b$ there is a projection chain at scale $b$ of ratio $\lambda_b$, all served by one algorithm for (U), and that $\log(b+1)\le b/\lambda_b$. Then one fixed language $\mathcal L\in\mathsf{DSPACE}[\mathrm{poly}]$ satisfies
$$D(\mathcal L_m)>b\ge\frac{\lambda_b}{c_U+1}\log m$$
at one length $m=m(b)$ for each such $b$.

**(⇐)** Let $L\in\mathsf{DSPACE}[n^k]$, let $c_L$ be from Theorem A, and suppose that at some length $m$, $\rho(L_m,G)\le2^{-\beta}$ for all $G$ with $D(G)\le\beta$, where $\beta\ge\log m$. Then there is a projection chain at scale $b=\beta$, average-case form, for $J=L_m$, with ratio at least $\beta/((c_L+1)\log m)$ and $n_J=m\le2^{10b}$. The same holds in worst-case form if only $D(L_m)>\beta$ is assumed.

*Proof of (⇒).* This is SCC Theorem 1, Steps 1–2, with the encoder branch removed.

- Let $\ell_0$ be a bit position where $1_K$ has a $1$, and let $F$ be bit $\ell_0$ of $P_1$ read on $\{0,1\}^{sB}$. Then $J=F\circ z$, so $D(F)\ge D(J)>b$, because $z$ is a projection.
- Define $\mathcal L$ on instances $\mathsf h\,w$: a header in the format accepted by the (U) algorithm, followed by $w\in\{0,1\}^{sB}$. Run the (U) algorithm under a clock of $\mathrm{poly}(s)$ steps, and reject on a malformed header or an expired clock. Output bit $\ell_0$ of $P_1(w)$, computed depth-first by the recursion. A frame at level $j$ stores the overwritten coordinate, one returned field element and a flag. That is $O(B)$ bits per frame, $O(sB)$ in all, plus $\mathrm{poly}(s)$ for $P_s$.
- So $\mathcal L\in\mathsf{DSPACE}[\mathrm{poly}(m)]$. Fixing the header restricts $\mathcal L_m$ to $F$, where $m=|\mathsf h|+sB+O(\log s)\le(s+1)^{c_U}$.
- Hence $\log m\le c_U\log(s+1)=c_Ub/\lambda_b$, and $D(\mathcal L_m)\ge D(F)>b\ge(\lambda_b/c_U)\log m$. The displayed constant $c_U+1$ absorbs the $O(\log b)$ header bits.

*Proof of (⇐).* Apply Theorem A to $L$ at length $m$. The chain has a projection encoder, $P_1\circ z=L_m=:J$ and (U) with header $1^m$. Moreover $\log(s+1)\le(c_L+1)\log m$, so the ratio is at least $\beta/((c_L+1)\log m)$. Finally $n_J=m\le2^{\beta}\le2^{10b}$. ∎

**Cor. B.1 (three-way equivalence).** Let $\lambda\to\infty$. Up to constant factors in $\lambda$, the following are equivalent:

- (a) uniform projection chains of ratio at least $\lambda$ exist at infinitely many scales, in worst-case or average-case form;
- (b) some language in PSPACE has $D(\mathcal L_m)>\lambda\log m$ for infinitely many $m$;
- (c) some language in PSPACE has, for infinitely many $m$, correlation at most $2^{-\lambda\log m}$ with every $G$ of depth at most $\lambda\log m$.

*Proof.* (a)⇒(b) is Theorem B(⇒). (c)⇒(a) is Theorem B(⇐) with $\beta=\lambda\log m$.

For (b)⇒(c), run SCC Theorem 2, branch (i), on $\mathcal L_m$. Take the multilinear extension $P$ over the field of dimension $\lceil\log(m+2)\rceil$, set $e=\lfloor\lambda\log m/(2K_1)\rfloor$, and form $\mathcal V'=\Phi_P^{\oplus t}$ with $t=512(e+1)(m+1)^2$, using Paper 4's amplification lemma. Every bit of $\mathcal V'$ is a parity of values of $P$, and each value of $P$ is a sum over $2^m$ Boolean points of $\mathcal L_m$ times an explicit weight. So $\mathcal V'$ is computable in space $\mathrm{poly}(m)$; this sharpens SCC's statement that it lies in time $2^{O(N)}$.

To make $\mathcal V'$ a single language, put it at length $N(m,e)=(m+2)^7+e$, which is injective for $e<m$ and at least $t(m+1)\lceil\log(m+2)\rceil$ for large $m$, and ignore surplus bits. Ignoring dummy bits does not increase correlation against a class closed under restriction. Every $Q$ with $D(Q)\le\lambda\log m/2-K_1\log(m+1)-1$ then has correlation at most $2^{-e}$ with $\mathcal V'$. Since $\log N\le8\log m$, this is (c) with $\lambda$ replaced by $\lambda/(40K_1)$ for large $m$. Implication (c)⇒(b) is trivial.

Each of (a)–(c) gives $\mathsf{PSPACE}\not\subseteq\mathsf{DEPTH}[O(\log m)]=\mathsf{NC}^1/\mathrm{poly}$. ∎

**What this settles and what it does not.**

- **Settled (open question 1 of SCC).** For projection encoders, SCC's Cor. 1.2 says that short chains imply PSPACE ⊄ NC¹/poly. Theorem B(⇐) supplies the converse. So the short-chain route to removing Paper 4's $\sqrt R$ is *exactly as hard as* a quantitative average-case depth lower bound for PSPACE, not merely at least as hard. Cor. B.1 also shows that the worst-case and average-case forms of the chain hypothesis coincide.
- **Not settled.** SCC's (Ch) is stated for the specific diagonal $J_b$, the lexicographically first depth-hard truth table on $10b$ bits, with an arbitrary encoder computable in time $2^{O(b)}$. Theorem B concerns a *general* hard function with a projection encoder. Two things remain to be checked:
  1. that the proof of Theorem B in [JetComplexity_SquareRootBalancingBarrier_20261225](../JetComplexity_SquareRootBalancingBarrier_20261225/README.md) uses of $J_b$ only its hardness and the interface, so that (Ch) may be relaxed to "some hard $J$". This is the same assumption SCC's sketch made, and we have not re-verified it;
  2. whether a chain for literally $J_b$ can be short. Evaluating $J_b$ is a search over truth tables, and nothing here bounds its space below $2^{\Theta(b)}$, so (Ch) for literal $J_b$ may be strictly stronger than the general form.

## 5. Theorem C: a barrier for chain-free templates

SCC observed that any template beating $\sqrt R$ must, at the odd length $N$, use an object of depth hardness $\omega(\log N)$. Theorem C shows what happens when that object is evaluated deterministically.

**Theorem C.** Let $I$ be an infinite set of scales. For $b\in I$ let $J^{(b)}\colon\{0,1\}^{n_b}\to\{0,1\}$ satisfy $D(J^{(b)})>b$, and let $N_b\ge b+1+n_b$ be integers with $b\ge\lambda_b\log N_b$. Suppose one deterministic algorithm, on input $(1^b,x)$, computes $N_b$ and $J^{(b)}(x)$ in time $T(N_b)$, respectively in space $S(N_b)$. Then the language
$$\mathcal J=\{\,1^b0\,x\,0^{N_b-b-1-n_b}:\ b\in I,\ J^{(b)}(x)=1\,\}$$
lies in $\mathsf{DTIME}[\mathrm{poly}(T)]$, respectively $\mathsf{DSPACE}[O(S)+O(\log N)]$, and satisfies $D(\mathcal J_{N_b})>b\ge\lambda_b\log N_b$ for every $b\in I$.

*Proof.* On an input of length $N$, read the unary header $b$, compute $N_b$ and $n_b$, reject if they disagree with $N$, and otherwise evaluate $J^{(b)}$ on the next $n_b$ bits. Fixing the header and the padding restricts $\mathcal J_{N_b}$ to $J^{(b)}$, and restriction does not increase depth. ∎

**Reading.**

1. *Direct certification is circular.* Consider a two-length template whose odd-length machine certifies a depth-hard function $J$ by sample-testing guessed formulas, with no downward self-reduction. To test, it must know $J$ at the sample points. If it obtains those values by deterministic evaluation within its budget $T(N)=2^{N^{o(1)}}$, then Theorem C shows that the template presupposes $\mathsf{DTIME}[2^{N^{o(1)}}]\not\subseteq\mathsf{NC}^1/\mathrm{poly}$ infinitely often, taking $\lambda_b\to\infty$. That is the deterministic strengthening of Paper 4's own Theorem 1.1. It implies $\mathsf{EXP}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$, which is open, and none of Papers 1–4 claims it.
2. *Polynomial-space evaluation is circular in the PSPACE sense.* If the evaluation is in space $\mathrm{poly}(N)$, Theorem C gives $\mathsf{PSPACE}\not\subseteq\mathsf{NC}^1/\mathrm{poly}$. Paper 4's chain suffix is this case: it is evaluable in space $\mathrm{poly}(s)$, and the two-length template places it at $N=s^{O(1)}$, where only depth $O(\log N)$ is consistent with current knowledge. This recovers Theorem A of SquareRootBalancingBarrier ($\log N_{\rm odd}=\Omega(b)$) from a different direction.
3. *What escapes.* The only remaining option is for the depth-hard object at the odd length to depend on nondeterministic guesses that the machine cannot evaluate within budget. Paper 4's accepting witness tables are of this kind. If such values are certified single-valuedly, with $J$ in $(\mathsf{NTIME}\cap\mathsf{coNTIME})[T]$, the same header argument shows that the template presupposes $(\mathsf{NTIME}\cap\mathsf{coNTIME})[T]\not\subseteq\mathsf{DEPTH}[\lambda\log N]$ at the odd lengths. That is a statement of the same type as the template's output, so such a template is a bootstrapping step, and whether it gains anything depends on its parameters. Theorem C makes no claim about that case.

## 6. Open questions

1. Does SquareRootBalancingBarrier's Theorem B go through with (Ch) for a general hard function in place of $J_b$? If so, Cor. B.1 closes the short-chain question completely.
2. Can a chain for literal $J_b$ be short? A negative answer, for example $J_b\notin\mathsf{DSPACE}[2^{o(b)}]$ for every choice of the diagonal, would show that (Ch) as stated is stronger than the general form.
3. Can the bootstrapping template of §5, item 3, gain anything? It would need the companion witness-table hardness to feed odd-length hardness of ratio larger than its own output.

## Credits

The chain interface, the constants $K_1,K_7,K_9,\gamma,\eta$ and the amplification lemma are from Paper 4 of the AI-generated manuscripts of the JetBrains Research Algorithms and Complexity Theory Lab, [ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (cited there as `acn2026ntime`). That paper imports the chain from L. Chen (2025, §§9.1–9.2). The arithmetization in Theorem A is classical: Shamir (1992), Shen (1992), Trevisan–Vadhan (2007). The QBF construction is Stockmeyer–Meyer (1973). Iterated addition in TC⁰ is Chandra–Stockmeyer–Vishkin (1984). The cyclotomic field representation also appears in Healy–Viola (2006). Hypothesis (Ch), the header trick and Theorems 1–2 used here are from the earlier packages [JetComplexity_ShortChainCircularity_20261225](../JetComplexity_ShortChainCircularity_20261225/README.md) and [JetComplexity_SquareRootBalancingBarrier_20261225](../JetComplexity_SquareRootBalancingBarrier_20261225/README.md). The projection-encoder observation, the TC⁰ check, the converse direction, the three-way equivalence and Theorem C are written for this package.

Authored by AI; not verified by humans.
