# Rosenfeld's generalization of Vizing's theorem: proofs

Status: written proof, not independently audited.

## 0. Definitions

Let $d\ge 2$ and let $\mathcal H$ be a simple $d$-uniform hypergraph (a finite set of $d$-subsets of a finite set $V$). Its *codegree* is
$$r(\mathcal H)=\max_{T\subseteq V,\ |T|=d-1}\#\{e\in\mathcal H: T\subseteq e\}.$$
Two distinct edges $e,e'$ *conflict* if $|e\cap e'|=d-1$. Since $e\ne e'$ and $|e|=|e'|=d$, $|e\cap e'|\le d-1$, so "share at least $d-1$ vertices" and "share exactly $d-1$ vertices" coincide. Write $\chi_R(\mathcal H)$ for the least $k$ such that the edges can be coloured with $k$ colours with conflicting edges coloured differently. Rosenfeld's conjecture (Open Problem Garden) asserts
$$\chi_R(\mathcal H)\le r(\mathcal H)+d-1 .\tag{R}$$

**Facet hypergraph.** Let $\mathcal D(\mathcal H)$ be the hypergraph whose vertices are the $(d-1)$-subsets of $V$ and whose edges are the sets $\partial e=\{e\setminus\{x\}:x\in e\}$, $e\in\mathcal H$.

**Lemma 0.1.** $\mathcal D(\mathcal H)$ is $d$-uniform and linear, its maximum degree is $r(\mathcal H)$, and $e,e'$ conflict iff $\partial e\cap\partial e'\neq\emptyset$. Hence $\chi_R(\mathcal H)=\chi'(\mathcal D(\mathcal H))$, the chromatic index of a linear $d$-uniform hypergraph of maximum degree $r$.

*Proof.* $|\partial e|=d$. Two distinct $(d-1)$-sets $T,T'\subseteq e$ satisfy $T\cup T'=e$, so they lie in at most one common edge: linear. The degree of $T$ in $\mathcal D$ is the number of edges containing $T$. If $|e\cap e'|=d-1$ then $e\cap e'\in\partial e\cap\partial e'$; conversely a common facet $T$ gives $T\subseteq e\cap e'$. $\square$

**Elementary bounds.** $\chi_R\ge r$ (the edges through one $(d-1)$-set pairwise conflict). Each edge conflicts with at most $r-1$ others through each of its $d$ facets, so greedy colouring gives
$$\chi_R(\mathcal H)\le d(r-1)+1 .\tag{G}$$
For $r\le 2$, (G) gives $\chi_R\le d+1\le r+d-1$, so (R) holds for $r\le 2$; for $r=2$ it is attained by $K^{(d)}_{d+1}$ (all $d$-subsets of a $(d+1)$-set: $d+1$ pairwise conflicting edges).

## 1. Hamming-grid hypergraphs

Fix $d\ge 2$, $n\ge 2$, $\Omega=[n]^d$, $K=n^{d-1}$, $N=n^d$. A *line* is a set $\{x\in\Omega: x_j=a_j\ (j\ne i)\}$ for a direction $i$ and values $(a_j)_{j\ne i}$; there are $dK$ lines, each of size $n$. Let $H=H(d,n)$ be the Hamming graph on $\Omega$: $x\sim y$ iff $x,y$ differ in exactly one coordinate, i.e. iff $x\ne y$ lie on a common line. Write $\ell_i(x)$ for the line through $x$ in direction $i$.

For $A\subseteq\Omega$ let $\mathcal H_A$ be the $d$-uniform hypergraph on $V=[d]\times[n]$ with edges $e_x=\{(i,x_i):i\in[d]\}$, $x\in A$.

**Lemma 1.1.** (a) $x\mapsto e_x$ is injective and $|e_x\cap e_y|=d-\mathrm{dist}(x,y)$; so $e_x,e_y$ conflict iff $x\sim y$, and $\chi_R(\mathcal H_A)=\chi(H[A])$.
(b) $r(\mathcal H_A)=\max_{\text{lines }\ell}|\ell\cap A|$.

*Proof.* (a) $(i,x_i)\in e_y$ iff $x_i=y_i$. (b) A $(d-1)$-set $T$ lies in some $e_x$ only if its first coordinates are distinct, i.e. $T=\{(j,a_j):j\ne i\}$; then $T\subseteq e_x$ iff $x\in$ the line $\{x_j=a_j,\ j\ne i\}$. Other $(d-1)$-sets lie in no edge. $\square$

So $\mathcal H_A$ refutes (R) as soon as $\chi(H[A])>\max_\ell|\ell\cap A|+d-1$. Since $\chi\ge|A|/\alpha$, it suffices that
$$\frac{|A|}{\alpha(H[A])}>\max_\ell|\ell\cap A|+d-1.\tag{1.1}$$
For $A=\Omega$ this fails: $\alpha(H)=K$ ($x\mapsto(x_1,\dots,x_{d-1})$ is injective on independent sets, and $\{x : \sum x_i\equiv 0\bmod n\}$ attains it), so $|A|/\alpha=n$ equals the line load $n$. The point is that a *random* subset $A$ of density $p$ has line loads $\approx pn$ but, when $d$ is large, independence number only $\approx pK$, so $|A|/\alpha\approx n\approx r/p$.

**Lemma 1.2 (supersaturation).** For every nonempty $B\subseteq\Omega$, $H[B]$ has a vertex of degree at least $d(|B|/K-1)$.

*Proof.* $\deg_B(x)=\sum_{i}(|\ell_i(x)\cap B|-1)$. For fixed $i$ the lines in direction $i$ partition $\Omega$ into $K$ classes, so by Cauchy–Schwarz $\sum_{x\in B}|\ell_i(x)\cap B|=\sum_{\ell}|\ell\cap B|^2\ge|B|^2/K$. Summing over $i$, $\sum_{x\in B}\deg_B(x)\ge d|B|^2/K-d|B|$; the maximum is at least the average. $\square$

**Lemma 1.3 (containers).** Let $0<\varepsilon\le 1$ and $K>d$. Fix a total order on $\Omega$. For every independent set $S$ of $H$ there is $F\subseteq S$ with
$$|F|\le f:=\frac{K}{d}\ln\frac{n}{\varepsilon}+1$$
and a set $C(F)\subseteq\Omega$, depending only on $F$, with $|C(F)|\le(1+\varepsilon)K$ and $S\subseteq F\cup C(F)$.

*Proof.* Run: $B\leftarrow\Omega$, $F\leftarrow\emptyset$. While $|B|>(1+\varepsilon)K$: let $v$ be the first vertex of maximum degree in $H[B]$; if $v\in S$, put $v$ in $F$ and set $B\leftarrow B\setminus(\{v\}\cup N(v))$; otherwise $B\leftarrow B\setminus\{v\}$. Output $C(F)=B$.

Invariant $S\subseteq F\cup B$: a removed neighbour of $v\in S$ is not in $S$. Since $F\subseteq S$ and each vertex is chosen at most once, "$v\in S$" equals "$v\in F$" at every step, so the run, hence $B$, is determined by $F$.

Write $|B|=\beta K$. At an $F$-step, by Lemma 1.2, $|B|$ drops by at least $d(\beta-1)$, so $\beta-1$ is multiplied by at most $1-d/K$; other steps only decrease $\beta$. Initially $\beta-1=n-1<n$. Before the $t$-th $F$-step $\varepsilon<\beta-1\le n(1-d/K)^{t-1}\le n e^{-(t-1)d/K}$, so $t-1<(K/d)\ln(n/\varepsilon)$. $\square$

**Chernoff bounds used.** If $X$ is a sum of independent $\{0,1\}$ variables and $\mu\ge\mathbb E X$, then for $0<\delta\le 1$: $\Pr[X\ge(1+\delta)\mu]\le e^{-\delta^2\mu/3}$; and if $\mu=\mathbb EX$, $\Pr[X\le(1-\delta)\mu]\le e^{-\delta^2\mu/2}$.

## 2. Main theorem

**Theorem A.** For every $d\ge 10^8$ there is a simple $d$-uniform ($d$-partite) hypergraph $\mathcal H$ with codegree $r$ such that
$$\chi_R(\mathcal H)\ \ge\ \frac{d}{54000\,\ln^2 d}\cdot r\ >\ r+d-1 .$$
Concretely $\mathcal H=\mathcal H_A$ with $n=d^4$ and $A\subseteq[n]^d$ of density $p=1200\ln(10n)\ln(e n d)/d$; then $r<1.1pn$ and $\chi_R\ge 0.737\,n$.

So (R) fails for every $d\ge 10^8$, and fails by a multiplicative factor $\tilde\Omega(d)$, which matches the greedy bound (G) up to the factor $O(\ln^2 d)$.

*Proof.* Take $\varepsilon=1/10$, $n=d^4$, $K=n^{d-1}$, $N=n^d$. For $d\ge 10^8$: $\ln(10n)\le 5\ln d$ and $\ln(end)\le 6\ln d$, so $p\le 36000\ln^2 d/d<1$; also $p\ge 24000\ln^2 d/d$. Lemma 1.3 gives $f\le f_0:=\frac{2K}{d}\ln(10n)$ (since $\frac Kd\ln(10n)\ge 1$).

Choose $A$ by including each $x\in\Omega$ independently with probability $p$. Bad events:

* $E_1$: $|A|<0.9pN$. $\Pr\le e^{-0.005pN}<1/3$.
* $E_2$: some line has $|\ell\cap A|\ge 1.1pn$. Union over $dK$ lines: $\Pr\le dK\,e^{-pn/300}$. Here $pn\ge 24000\,d^3\ln^2 d$ while $\ln(3dK)\le \ln 3+\ln d+4d\ln d$, so $\Pr<1/3$.
* $E_3$: some $F\subseteq\Omega$ with $|F|\le f$ has $|A\cap C(F)|\ge 1.1p\cdot 1.1K$. For each $F$, $\mathbb E|A\cap C(F)|\le 1.1pK$, so $\Pr\le e^{-0.011pK/3}$. The number of $F$ is at most $\sum_{j\le f}\binom Nj\le (eN/f_0)^{f_0}\le (end)^{f_0}$ (as $(eN/x)^x$ increases for $x\le N$ and $eN/f_0\le end$). Now $0.011pK/3\ge 4.4\,\frac Kd\ln(10n)\ln(end)=2.2 f_0\ln(end)$, so $\Pr\le \exp(-1.2f_0\ln(end))\le e^{-2}<1/3$.

Hence some $A$ avoids all three. Fix it. Every independent set $S$ of $H[A]$ is independent in $H$, so $S\subseteq F\cup (A\cap C(F))$ and
$$\alpha(H[A])<f+1.21pK\le 0.01pK+1.21pK=1.22pK,$$
using $f\le f_0\le 0.01pK$ (equivalent to $p\ge 200\ln(10n)/d$, true). Therefore
$$\chi_R(\mathcal H_A)=\chi(H[A])\ge\frac{|A|}{\alpha}\ge\frac{0.9pN}{1.22pK}\ge 0.737\,n,\qquad r(\mathcal H_A)<1.1pn,$$
by Lemma 1.1. So $\chi_R/r>0.67/p\ge 0.67d/(36000\ln^2 d)\ge d/(54000\ln^2 d)$. For $d\ge10^8$, $d/(54000\ln^2d)\ge 10^8/(54000\cdot 340)>5$, and $r\ge 24000\ln^2 d\cdot d^3\ge d$, so $\chi_R>5r>r+d-1$. $\square$

**Remarks.** (i) The constants are not optimized; the threshold $10^8$ comes only from them. (ii) $\mathcal H_A$ has $d^5$ vertices and about $p\,d^{4d}$ edges. (iii) Theorem A is existential (probabilistic); no explicit construction is known.

## 3. The accepted Lean refutation, in clean mathematics

The Lean file (statement by ishaanzee; proof by bufoproover, PR #198341, repackaged in PR #252142) proves exactly Theorem A's mechanism at one parameter set, with counting in place of probability.

Parameters: $d=D+1=2^{128}$, $n=2^{192}$, $v=2^{189}$ (so $n=8v$), $K=n^{d-1}=1024w$, $N=nK$.

1. **Containers in two regimes** (`near_averaging`, `certificates`, `prune_spec`). By Lemma 1.2 with $d=2^{128}$: if $|B|>M_1=2^{96}K$ some vertex has degree $\ge b_1=2^{223}$; if $|B|>M=1056w=1.03125K$, some vertex has degree $\ge b_2=2^{123}=d/32$. Run the algorithm of Lemma 1.3 with stopping size $M$; the potential $\mathrm{cost}(s)=b_2 s+b_1\min(s,M_1)$ drops by $\ge b_1b_2$ at each $F$-step, so $|F|\le N/b_1+M_1/b_2=K(2^{-31}+2^{-27})\le w/384$. Containers have size $\le 1056w$.
2. **A good half** (`select_half`, `tail_count`, `small_count`, `pair_avoid`). Count subsets $E\subseteq\Omega$. By the exponential-moment bound with $z=5/4$, for a fixed container $C$ the fraction of $E$ with $|E\cap C|\ge 576w$ is $\le(9/8)^{1056w}(4/5)^{576w}\le(9/10)^{32w}$; the number of fingerprints with $384|F|\le w$ is $\le 4^w$ (uses $(1+2^{-384})^{N}\le 2^w$, `exp_bound`), so at most a quarter of all subsets are bad here. With $z=2$, a line ($n=8v$ points) has $|E\cap\ell|\ge 6v$ for at most a $2^{-v}$ fraction, and there are $dK\le 2^{v-3}$ lines: at most $1/8$ bad. Fewer than half of all subsets are bad; closing the bad family under complement still leaves a good $E$ whose complement is good, and one of the two has size $\ge N/2$. Call it $A$.
3. **Conclusion** (`transfer`). In $\mathcal H_A$ the codegree is $r=6v=\tfrac34 n$; every colour class is an independent set, of size $\le |F|+|A\cap C(F)|<w/384+576w\le 608w=m$. With $r+d-1=6v+2^{128}-1$ colours, $(r+d-1)m<512nw\le|A|$, a contradiction.

Thus the refuting instance has $d=2^{128}$, vertex set $[2^{128}]\times[2^{192}]$ (the "grid of size $2^{192}$"), codegree $r=3\cdot 2^{190}$, and $\chi_R\ge|A|/m\ge\tfrac{16}{19}\,2^{192}\approx 1.12\,r$.

## 4. What survives: corrected statements

**Proposition 4.1.** (R) holds for $d=2$ (Vizing) and for $r\le 2$ (Section 0).

**Proposition 4.2 (asymptotic, fixed $d$).** By Lemma 0.1, $\chi_R(\mathcal H)=\chi'(\mathcal D)$ with $\mathcal D$ linear, $d$-uniform, of maximum degree $r$. The Pippenger–Spencer theorem (1989) gives, for each fixed $d$, $\chi'(\mathcal D)\le(1+o(1))r$ as $r\to\infty$ for $d$-uniform hypergraphs whose codegree is $o(r)$; here the codegree is $\le 1$. Hence for fixed $d$: $\chi_R\le(1+o(1))\,r$.

**Corollary 4.3.** The $o(1)$ in Proposition 4.2 cannot be uniform in $d$: by Theorem A, at $r\approx d^3\ln^2 d$ the ratio $\chi_R/r$ is at least $d/(54000\ln^2 d)$. Equivalently, if $\chi_R\le(1+\delta)r$ for all $r\ge r_0(d,\delta)$, then $r_0(d,\delta)$ exceeds the codegree $r<1.1pd^4=O(d^3\ln^2 d)$ of Theorem A whenever $d/(54000\ln^2 d)>1+\delta$.

**Linear hypergraphs.** If $\mathcal H$ is linear and $d\ge3$, no two edges conflict, so $\chi_R\le 1$: the linear case is vacuous.

## 5. Complexity

**Proposition 5.1.** Deciding $\chi_R(\mathcal H)\le k$ is in NP for all inputs, and NP-complete already for $k=r$, every fixed $d\ge2$.

*Proof.* Membership is clear. Hardness: for a cubic graph $G$, let $Z$ be a set of $d-2$ new vertices and $\mathcal H=\{e\cup Z:e\in E(G)\}$. Then $|(e\cup Z)\cap(e'\cup Z)|=d-1$ iff $|e\cap e'|=1$, so $\chi_R(\mathcal H)=\chi'(G)$. The $(d-1)$-sets in edges are $Z\cup\{u\}$ (degree $\deg_G u=3$) and $e\cup Z\setminus\{z\}$ (degree 1), so $r=3$. Deciding $\chi'(G)\le3$ is NP-complete (Holyer 1981). $\square$

At the threshold $k=r+d-1$ the question is trivial for $d=2$ (always yes) and its complexity for $d\ge3$ is open. Greedy (G) is a polynomial-time $d$-approximation, since $\chi_R\ge r$; for fixed $d$ the nibble proofs of Proposition 4.2 give $(1+o(1))$-approximation as $r\to\infty$. Theorem A shows that the certificate "$\chi_R\ge r$" can be off by $\tilde\Omega(d)$, so any approximation better than about $d/\ln^2 d$ when $d$ grows must use a lower bound other than codegree, e.g. $|A|/\alpha$ as here.

Contrast with approximate graph colouring: the conflict graphs here are induced subgraphs of Johnson graphs $J(m,d)$ (each edge is a $d$-subset, adjacency at distance one). Two vertices at distance two in $J(m,d)$ have exactly four common neighbours, so e.g. $K_{2,5}$ is not a conflict graph; the class is proper, and the general-graph hardness of approximate colouring does not transfer directly.
