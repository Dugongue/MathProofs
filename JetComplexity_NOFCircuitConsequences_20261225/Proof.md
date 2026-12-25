# Consequences of polynomially-many-player NOF hardness: PTFs, sparse polynomials, ACC⁰, a pseudorandom generator, and simultaneous hardness

**Status:** written derivations, not independently audited. They are conditional on the theorems of three AI-generated manuscripts from the repository [jet-complexity/ai-complexity-notes](https://github.com/jet-complexity/ai-complexity-notes) (JetBrains Research, Algorithms and Complexity Theory Lab, December 2026), whose authors describe them as checked only by AI agents:

* **P3**: *Number-on-the-Forehead Lower Bounds in $\mathsf{E}^{\mathsf{NP}}$ for Polynomially Many Players* (Hexagon 2612.07901);
* **P1**: *Superpolynomial Lower Bounds in $\mathsf{E}^{\mathsf{NP}}$ for Boolean Formulas and Near-Linear-Width Branching Programs* (Hexagon 2612.07881).

The derivations here are short and use only classical tools: Fourier analysis, Beigel–Tarui, Nisan–Wigderson, and Håstad–Goldmann.

Notation. $\log$ is binary. Correlation means $\mathrm{corr}(f,c)=|\mathbb{E}_{x\sim U}[(-1)^{f(x)+c(x)}]|$. Write $\mathsf{SYM}\circ\mathsf{FUN}_{t}[S]$ for the class of functions $x\mapsto g\big(\sum_{j=1}^Sh_j(x)\big)$ with $g:\{0,\dots,S\}\to\{0,1\}$ arbitrary and each $h_j:\{0,1\}^N\to\{0,1\}$ depending on at most $t$ variables.

## 0. The input theorem

**P3, Theorem 7.3(2)** (as stated there). There are an absolute integer $A\ge1$ and one language $L\in\mathsf{E}^{\mathsf{NP}}$ such that for every fixed $\gamma>\log 10$, for all large $N$ and every $k$ with
$$2A\lceil\log N\rceil\le k\le(2^{-232}N/\lceil\log N\rceil^6)^{1/(1+\gamma)},\tag{R}$$
setting $b=\lfloor 2^{-230}N/k^{1+\gamma}\rfloor$, every $C\in\mathsf{SYM}\circ\mathsf{FUN}_{k-1}[S]$ with $\log(S+1)\le b/64$ satisfies $\mathrm{corr}(L_N,C)\le 2^{-b/32}$.

Here $\ell=\lceil\log N\rceil$ in P3's notation. Two regimes are used below:

* **polynomial**: $k=\lfloor N^\delta\rfloor$, $\delta<1/(1+\gamma)$, so $b=\Theta(N^{1-(1+\gamma)\delta})$;
* **polylog**: $k=\lceil(\log N)^K\rceil$ for any fixed $K\ge1$, so $b=\Theta(N/(\log N)^{K(1+\gamma)})$, i.e. $b=N/\mathrm{polylog}\,N$.

Both satisfy (R) for large $N$.

---

## 1. Weighted polynomials and PTFs

**Theorem 1.** Let $k,b$ be as in (R). Let $P(x)=\sum_jc_jm_j(x)$ with integers $c_j$ and functions $m_j:\{0,1\}^N\to\{0,1\}$ each depending on at most $k-1$ variables (for example monomials of degree $<k$). Put $W=\sum_j|c_j|$. If $\log(W+1)\le b/64$, then for every $g:\mathbb{Z}\to\{0,1\}$, $\mathrm{corr}(L_N,g\circ P)\le 2^{-b/32}$.

*Proof.* For $c_j<0$ write $c_jm_j=|c_j|(1-m_j)-|c_j|$. Then $P=\sum_j|c_j|m'_j-C_0$ with $m'_j\in\{m_j,1-m_j\}$ (still depending on at most $k-1$ variables) and the integer $C_0=\sum_{c_j<0}|c_j|$. Listing each $m'_j$ with multiplicity $|c_j|$ gives $S=W$ functions $h_1,\dots,h_W$ with $P=\sum_ih_i-C_0$, and $g\circ P=g'(\sum_ih_i)$ with $g'(y)=g(y-C_0)$. Apply P3 Theorem 7.3(2). $\square$

**Corollary 1.1.**
(a) *PTFs.* $L$ has correlation $2^{-\Omega(N^{1-(1+\gamma)\delta})}$ with every polynomial threshold function $\mathrm{sgn}(P)$ of degree $<N^\delta$ and integer weight $W\le 2^{cN^{1-(1+\gamma)\delta}}$ (for a suitable absolute $c>0$). In the polylog regime it has correlation $2^{-N/\mathrm{polylog} N}$ with every PTF of polylog degree and weight $2^{N/\mathrm{polylog} N}$.
(b) *Sparse polynomials modulo $m$.* For any $g$ and any modulus $m\ge2$: if $P$ has $s$ monomials of degree $<k$ with coefficients in $\{0,\dots,m-1\}$, then $W\le ms$. So $L$ has correlation $\le2^{-b/32}$ with $g(P\bmod m)$ whenever $\log(ms+1)\le b/64$. (Use $g\circ P$ with $g(y)=g_0(y\bmod m)$.)

---

## 2. $\mathsf{ACC}^0$, with nearly optimal correlation

**Beigel–Tarui** (with Yao, Allender–Gore and Green–Köbler–Regan–Schwentick–Torán): for each depth $d$ and modulus $M$ there is $c=c_{d,M}$ such that every depth-$d$ $\mathsf{ACC}^0[M]$ circuit of size $s$ on $N$ inputs computes a function in $\mathsf{SYM}\circ\mathsf{FUN}_{(\log s)^c}[2^{(\log s)^c}]$, with ANDs at the bottom. The statement is existential, which suffices for non-uniform circuits.

**Theorem 2.** Fix $d,M$ and $c=c_{d,M}$.
(a) For every fixed $K'$, every depth-$d$ $\mathsf{ACC}^0[M]$ circuit of size $s\le 2^{(\log N)^{K'}}$ has correlation at most $2^{-N/(\log N)^{O_{d,M,K'}(1)}}$ with $L_N$, for all large $N$.
(b) If $0<\varepsilon<1/(c(2+\log 10))$, every depth-$d$ $\mathsf{ACC}^0[M]$ circuit of size $s\le 2^{N^\varepsilon}$ has correlation at most $2^{-\Omega(N^{1-(1+\gamma)c\varepsilon})}$ with $L_N$, for any fixed $\gamma>\log 10$ with $(2+\gamma)c\varepsilon<1$.

*Proof.* (a) Take $k=\max(2A\lceil\log N\rceil,\lceil(\log N)^{cK'}\rceil+1)$, which is in the polylog regime. Then $k-1\ge(\log s)^c$, and $\log(2^{(\log s)^c}+1)\le(\log N)^{cK'}+1\le b/64$ for large $N$, because $b=N/\mathrm{polylog}$. Apply Section 0.
(b) Put $\delta=c\varepsilon$ and $k=\lfloor N^\delta\rfloor+1$. We need $(\log s)^c=N^{\delta}\le k-1$ and $N^\delta+1\le b/64=\Theta(N^{1-(1+\gamma)\delta})$. The latter holds for large $N$ iff $\delta<1-(1+\gamma)\delta$, i.e. $(2+\gamma)\delta<1$. Since $\gamma>\log 10$ can be taken arbitrarily close to $\log 10$, the hypothesis on $\varepsilon$ allows this. $\square$

So $\mathsf{E}^{\mathsf{NP}}$ contains a single language with correlation $2^{-N^{1-o(1)}}$ against quasipolynomial-size $\mathsf{ACC}^0$ of every depth and modulus, at all large lengths. The trivial limit is $2^{-N}$. For comparison, see the algorithmic-method average-case $\mathsf{ACC}^0$ bounds for $\mathsf{E}^{\mathsf{NP}}$ of Chen–Lyu–Williams (2020) and Chen–Ren (2020). We have not checked whether they already reach $2^{-N^{1-o(1)}}$. This derivation adds no new technique: its strength is entirely that of P3.

---

## 3. A pseudorandom generator for $\mathsf{SYM}\circ\mathsf{FUN}_{\mathrm{polylog}}$ and $\mathsf{ACC}^0$

**Closure facts** for $\mathcal{C}_{t,S}=\mathsf{SYM}\circ\mathsf{FUN}_t[S]$:
(i) fixing input variables to constants maps $\mathcal{C}_{t,S}$ into $\mathcal{C}_{t,S}$ on the remaining variables;
(ii) negation maps $\mathcal{C}_{t,S}$ to itself ($g\mapsto1-g$);
(iii) replacing each input variable by a function of at most $a$ new variables maps $\mathcal{C}_{t,S}$ into $\mathcal{C}_{ta,S}$.

**NW designs** (Nisan–Wigderson 1994). For all $m$ and $n\le 2^m$ there are sets $S_1,\dots,S_n\subseteq[d]$ with $|S_i|=m$, $|S_i\cap S_j|\le\lceil\log n\rceil$ for $i\ne j$, and $d=O(m^2/\log n)$, found greedily in time $\mathrm{poly}(n)2^{O(d)}$.

**Theorem 3.** Let $t_D,S_D,n$ be given and $0<\epsilon<1$. Put $k=\max(t_D\lceil\log n\rceil+1,\,2A\lceil\log m\rceil)$ and choose $m$ minimal with $k$ in range (R) at length $m$ and
$$b(m):=\lfloor2^{-230}m/k^{1+\gamma}\rfloor\ \ge\ \max\big(64\log(S_D+1),\ 32\log(2n/\epsilon)+32\big).$$
Let $G(u)=(L_m(u|_{S_1}),\dots,L_m(u|_{S_n}))$ for $u\in\{0,1\}^d$. Then for every $D\in\mathcal{C}_{t_D,S_D}$ on $n$ inputs,
$$\big|\Pr[D(G(U_d))=1]-\Pr[D(U_n)=1]\big|\le\epsilon .$$

*Proof.* Suppose not. The standard hybrid argument gives an index $i$ and a fixing of the seed bits outside $S_i$ and of the hybrid's uniform bits $r_{i+1},\dots,r_n$, and a bit $\beta$, such that
$$P(x)=D\big(y_1(x),\dots,y_{i-1}(x),\beta,r_{i+1},\dots,r_n\big)\oplus\beta\oplus1$$
predicts $L_m(x)$, for $x=u|_{S_i}$ uniform on $\{0,1\}^m$, with probability $\ge1/2+\epsilon/n$. Then $\mathrm{corr}(L_m,P)\ge2\epsilon/n$ (the fixing is chosen by averaging, and $P$ or its negation is the predictor). Each $y_j(x)=L_m(u|_{S_j})$ depends only on the at most $\lceil\log n\rceil$ bits of $x$ in $S_i\cap S_j$. By (i)–(iii), $P\in\mathcal{C}_{t_D\lceil\log n\rceil,S_D}\subseteq\mathcal{C}_{k-1,S_D}$ on $m$ variables. Section 0 gives $\mathrm{corr}(L_m,P)\le2^{-b/32}\le\epsilon/(2n)<2\epsilon/n$, a contradiction. $\square$

**Corollary 3.1 (ACC⁰ generator).** Fix $d,M,c'$. There are a seed length $d(n)=(\log n)^{O(1)}$ and a generator $G_n:\{0,1\}^{d(n)}\to\{0,1\}^n$, computable in time $2^{(\log n)^{O(1)}}$ with an $\mathsf{NP}$ oracle, that $1/n$-fools every depth-$d$ $\mathsf{ACC}^0[M]$ circuit of size $n^{c'}$. Consequently the acceptance probability of such circuits can be approximated to $\pm1/n$ deterministically in quasipolynomial time with an $\mathsf{NP}$ oracle.

*Proof.* By Beigel–Tarui, $t_D,\log S_D\le(\log n)^{O(1)}$. In Theorem 3, $k=(\log n)^{O(1)}$, so $m=O(k^{1+\gamma}(\log S_D+\log n))=(\log n)^{O(1)}$ and $d=O(m^2/\log n)=(\log n)^{O(1)}$. Each output is one evaluation of $L_m$, which costs $2^{O(m)}$ time with an $\mathsf{NP}$ oracle because $L\in\mathsf{E}^{\mathsf{NP}}$. The design costs $\mathrm{poly}(n)2^{O(d)}$. Averaging $D$ over the $2^{d}$ seeds gives the approximation. $\square$

---

## 4. The oracle-free P3 language versus $\mathsf{ACC}^0$

**P3, Theorem 8.1** (informal Theorem 1.2). Let $K(N)=2^{(\lceil\log\log N\rceil)^2}$. There are an oracle-free language $L'\in\mathsf{NTIME}[2^{2^{O(\sqrt{\log N})}}]$ and an infinite set $I$ such that for $N\in I$, every $2\le k\le K(N)$ and every partition of $[N]$ into $k$ blocks of size $\ge\lfloor N/k\rfloor$, every $k$-player NOF protocol of cost $\le K(N)$ has correlation $\le2^{-K(N)}$ with $L'_N$.

**Theorem 4.** For $N\in I$, every $C\in\mathsf{SYM}\circ\mathsf{FUN}_{k-1}[S]$ with $2\le k\le K(N)$ and $k\lceil\log(S+1)\rceil+1\le K(N)$ has $\mathrm{corr}(L'_N,C)\le2^{-K(N)}$. In particular, for every fixed $d,M$ and $K'$, depth-$d$ $\mathsf{ACC}^0[M]$ circuits of size $2^{(\log N)^{K'}}$ have correlation $\le2^{-(\log N)^{\Omega(\log\log N)}}$ with $L'_N$ for all large $N\in I$.

*Proof.* (Håstad–Goldmann.) Fix a balanced partition into $k$ blocks. Each $h_j$ misses some block $i(j)$, so player $i(j)$ sees all of $h_j$'s variables. Players $1,\dots,k$ in turn write $\sum_{j:i(j)=i}h_j(x)$ in $\lceil\log(S+1)\rceil$ bits, and the last player outputs $g$ of the total. This is a deterministic NOF protocol computing $C$ exactly, of cost $\le k\lceil\log(S+1)\rceil+1\le K(N)$, so P3 Theorem 8.1 applies.

For $\mathsf{ACC}^0$: by Beigel–Tarui, $k-1=(\log N)^{cK'}$ and $\log S=(\log N)^{cK'}$. Since $K(N)=(\log N)^{\Theta(\log\log N)}$ eventually exceeds $(\log N)^{2cK'+2}$, the cost condition holds. Finally $2^{-K(N)}=2^{-(\log N)^{\Omega(\log\log N)}}$. $\square$

Context. Murray–Williams (2018) proved worst-case $\mathsf{NQP}\not\subseteq\mathsf{ACC}^0$, and $\mathsf{NQP}$ is a smaller class than $\mathsf{NTIME}[2^{2^{O(\sqrt{\log N})}}]$. Theorem 4 instead gives average-case hardness with super-quasipolynomially small correlation, infinitely often. It also covers $\mathsf{SYM}\circ\mathsf{FUN}$ with bottom fan-in up to $K(N)^{1/2}=(\log N)^{\Theta(\log\log N)}$, which is beyond any $\mathsf{ACC}^0$ simulation.

---

## 5. One $\mathsf{E}^{\mathsf{NP}}$ language hard for several classes at once

**Lemma 5 (XOR on disjoint blocks).** Let $\mathcal{F}$ be a family of Boolean functions closed under fixing variables. Suppose $f:\{0,1\}^p\to\{0,1\}$ has $\mathrm{corr}(f,c)\le\epsilon$ for every $c\in\mathcal{F}$ on $p$ variables. Then for every $h:\{0,1\}^q\to\{0,1\}$, the function $F(y,z)=f(y)\oplus h(z)$ has $\mathrm{corr}(F,c)\le\epsilon$ for every $c\in\mathcal{F}$ on $p+q$ variables.

*Proof.* $\big|\mathbb{E}_{y,z}(-1)^{f(y)+h(z)+c(y,z)}\big|\le\mathbb{E}_z\big|\mathbb{E}_y(-1)^{f(y)+c(y,z)}\big|\le\epsilon$, since each $c(\cdot,z)\in\mathcal{F}$. $\square$

**Theorem 5.** Let $L_1\in\mathsf{E}^{\mathsf{NP}}$ be the language of P1 Theorem 1.1 and $L$ the language of P3. Define $L^\ast$ on length $N$ by $L^\ast(y,z)=L_1(y)\oplus L(z)$ with $|y|=\lfloor N/2\rfloor$ and $|z|=\lceil N/2\rceil$. Then $L^\ast\in\mathsf{E}^{\mathsf{NP}}$, and for all large $N$ simultaneously:

* every Boolean formula with at most $(N/2)^{\frac1{12}\frac{\log\log(N/2)}{\log\log\log(N/2)}}$ leaves has correlation $\le2^{-N^{1-o(1)}}$ with $L^\ast_N$ (P1 Theorem 1.1);
* the same holds for every class of P1 that is closed under fixing variables: the wide-gate bounded-depth circuits of P1 Theorem 1.3 and the (non-oblivious) branching programs of P1 Theorem 1.2, at the parameters stated there for length $\lfloor N/2\rfloor$;
* every $C\in\mathsf{SYM}\circ\mathsf{FUN}_{k-1}[S]$ with $k$ in (R) at length $\lceil N/2\rceil$ and $\log(S+1)\le b/64$ has correlation $\le2^{-b/32}$. Hence so do quasipolynomial $\mathsf{ACC}^0$, PTFs and sparse polynomials (Sections 1–2) at length $\lceil N/2\rceil$;
* every deterministic oblivious branching program of width $\le N^{c}$ and length $\le\lfloor(N/2)^{\delta}\rfloor\lfloor7N/16\rfloor$, with $\delta<1/\log40$ and one bit or parity per layer, has correlation $2^{-N^{\Omega(1)}}$ (P3 Theorem 7.3(1)).

*Proof.* Membership is clear. Each listed family is closed under fixing variables: formulas, circuits and branching programs become such objects of no larger size, length or width; $\mathsf{SYM}\circ\mathsf{FUN}$ by (i); an oblivious program stays oblivious, with a query of a fixed bit becoming a constant transition and a parity becoming a parity of the free bits XOR a constant. Apply Lemma 5 with $(f,h)=(L_1,L)$ for the P1 families and with the roles swapped for the P3 families. $\square$

Lemma 5 does **not** apply to the NOF statement of P3 Theorem 7.2 itself, because fixing variables can destroy the block-size condition. It also does not give hardness against *mixtures* such as $\mathsf{SYM}$ of formulas; each class is handled separately.

---

## 6. Open questions

1. A PRG with seed $N^{o(1)}$ fooling $\mathsf{SYM}\circ\mathsf{FUN}_{N^{\Omega(1)}}$. The NW route in Theorem 3 needs $k\ge t_D\log n$ at length $m$ with $m^{\delta}\ge k$, so the seed $m^2/\log n$ exceeds $n$ once $t_D\ge n^{\delta/2}$.
2. An oracle-free $L'$ hard at *all* large lengths (P3 asks this). Combined with Theorem 4, it would give an all-lengths average-case $\mathsf{ACC}^0$ lower bound for an $\mathsf{NSUBEXP}$ language.
3. Does Theorem 2's correlation bound extend to $\mathsf{ACC}^0\circ\mathsf{THR}$? Known simulations (Williams 2014, Murray–Williams) give $\mathsf{SYM}\circ\mathsf{THR}$-type forms, not $\mathsf{SYM}\circ\mathsf{FUN}_{\mathrm{polylog}}$, so P3 Theorem 7.3(2) does not apply directly. The low-rank affine-view version (P3 Theorem 7.2(2)) might.

## Credits

Input theorems: P3 and P1 (JetBrains Research, Algorithms and Complexity Theory Lab, AI-generated manuscripts in `ai-complexity-notes`). Classical tools: Beigel–Tarui, Yao, Allender–Gore, Green–Köbler–Regan–Schwentick–Torán, Håstad–Goldmann, Nisan–Wigderson.
