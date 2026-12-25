# Congruences for labelled graph classes closed under homomorphic equivalence

## 0. Notation

All graphs are finite and simple. A *labelled graph on $[n]$* has vertex set $[n]=\{1,\dots,n\}$; $[0]=\varnothing$ and the *null graph* is the graph on $[0]$. $G\to H$ means that there is a homomorphism (a vertex map sending edges to edges); $G\leftrightarrow H$ means $G\to H$ and $H\to G$. $K_1$ is a vertex, $K_2$ an edge, $E_m$ the edgeless graph on $m$ vertices, $C_\ell$ the cycle of length $\ell$, and $e(G)$ the number of edges.

A class $\mathcal C$ of graphs (of all orders) is *$\leftrightarrow$-closed* if $G\leftrightarrow H$ implies ($G\in\mathcal C\iff H\in\mathcal C$). It is *preimage-closed* if $G\to H\in\mathcal C$ implies $G\in\mathcal C$; this implies $\leftrightarrow$-closed. Isomorphic graphs are homomorphically equivalent, so a $\leftrightarrow$-closed class is closed under relabelling. Write
$$c(n)=\#\{G\in\mathcal C\ \text{on}\ [n]\},\qquad c^{\pm}(n)=\sum_{G\in\mathcal C\ \text{on}\ [n]}(-1)^{e(G)} .$$
$[X]$ is $1$ if $X$ holds and $0$ otherwise.

For a prime $p$ and a set $S\subseteq\mathbb Z_p\setminus\{0\}$ with $S=-S$, the *circulant* $\Gamma_S$ has vertex set $\mathbb Z_p$ and $x\sim y$ iff $y-x\in S$. For a graph $H$ on $[m]$, a set $T\subseteq[m]$ and such an $S$, let $H\oplus_T\Gamma_S$ be the graph on $[m]\sqcup\mathbb Z_p$ consisting of $H$, $\Gamma_S$ and all edges $tx$ with $t\in T$, $x\in\mathbb Z_p$. We write $H\sqcup\Gamma_S$ for $H\oplus_\varnothing\Gamma_S$. A set $S$ is *sum-free* if $S\cap(S+S)=\varnothing$.

## 1. Lemmas

**Lemma 1 (orbits).** Let a group of prime order $p$ act on a finite set $X$, let $A\subseteq X$ be invariant and let $w:A\to\mathbb Z$ be constant on orbits. Then $\sum_A w\equiv\sum_{x\in A,\ x\ \text{fixed}}w(x)\pmod p$.

*Proof.* Orbits have size $1$ or $p$; an orbit of size $p$ contributes $p$ times one value. ∎

**Lemma 2 (twins fold).** If $x_1,\dots,x_k$ are pairwise non-adjacent vertices of $G$ with the same neighbourhood, then $G\leftrightarrow G-\{x_2,\dots,x_k\}$.

*Proof.* The inclusion of $G-\{x_2,\dots,x_k\}$ is a homomorphism. Conversely, send every $x_i$ to $x_1$ and fix all other vertices: an edge $x_iy$ has $y\notin\{x_1,\dots,x_k\}$ and goes to $x_1y$, an edge because $N(x_i)=N(x_1)$. ∎

**Lemma 3 (fixed graphs of a $p$-cycle).** Let $n\ge p$, $m=n-p$. Identify the last $p$ labels with $\mathbb Z_p$ and let $\sigma$ act on labelled graphs on $[n]$ by $x\mapsto x+1$ on $\mathbb Z_p$ and trivially on $[m]$. A labelled graph $G$ on $[n]$ is $\sigma$-fixed iff $G=H\oplus_T\Gamma_S$ for some graph $H$ on $[m]$, some $T\subseteq[m]$ and some $S=-S\subseteq\mathbb Z_p\setminus\{0\}$; the triple $(H,T,S)$ is unique.

*Proof.* Let $G$ be fixed. For $t\in[m]$ the set $N(t)\cap\mathbb Z_p$ is invariant under $x\mapsto x+1$, hence is $\varnothing$ or $\mathbb Z_p$; let $T$ be the set of $t$ for which it is $\mathbb Z_p$. A pair $\{x,y\}\subseteq\mathbb Z_p$ is an edge iff $\{x+1,y+1\}$ is, so with $S=\{d:\{0,d\}\in E(G)\}$ the pair $\{x,y\}$ is an edge iff $y-x\in S$, and $S=-S$. Put $H=G[[m]]$. The converse and uniqueness are clear. ∎

**Lemma 4 (circulants of prime order).** Let $p$ be prime and $\varnothing\ne S=-S\subseteq\mathbb Z_p\setminus\{0\}$.

- (a) For $s\in S$ the vertices $0,s,2s,\dots,(p-1)s$ are distinct and consecutive ones are adjacent, so $\Gamma_S$ has a Hamiltonian cycle (for $p=2$, $\Gamma_S=K_2$).
- (b) $\Gamma_S$ is triangle-free iff $S$ is sum-free.
- (c) If $S$ is sum-free then $|S|\le p/2$.
- (d) For $p\ge5$ every pair $\{\pm s\}$ is sum-free. For $p=3$ there is no sum-free $S$; for $p=5$ and $p=7$ the sum-free $S$ are exactly the $(p-1)/2$ pairs $\{\pm s\}$, and then $\Gamma_S\cong C_p$. For $p=11$ there are exactly $10$ sum-free $S$: the $5$ pairs $\{\pm s\}$ (with $\Gamma_S\cong C_{11}$) and the $5$ sets $u\cdot\{\pm1,\pm3\}$, $u\in\mathbb Z_{11}^\times$.

*Proof.* (a) $p$ is prime. (b) A triangle $x,y,z$ gives $y-x,\ z-y,\ z-x=(y-x)+(z-y)\in S$. Conversely if $a,b,a+b\in S$ then $0,a,a+b$ is a triangle (its vertices are distinct because $a,b,a+b\ne0$). (c) For $s\in S$ the translate $S+s$ has $|S|$ elements and is disjoint from $S$. (d) If $2s\in\{\pm s\}$ then $s=0$ or $3s=0$; so for $p\ge5$ the pairs are sum-free. For $p=3$ the only $S$ is $\{1,2\}\ni 1+1$. For $p=5$ the only larger set is $\mathbb Z_5\setminus0\ni1,1+1$. For $p=7$: $\{\pm1,\pm2\}\ni1,1+1$; $\{\pm1,\pm3\}\ni3,3+3=-1$; $\{\pm2,\pm3\}\ni2,2+2=-3$; larger sets violate (c). For $\{\pm s\}$ the circulant is the cycle $0,s,2s,\dots$, so $\Gamma_S\cong C_p$.

For $p=11$, by (c) a sum-free symmetric $S$ is a single pair or a union of two pairs. The group $\mathbb Z_{11}^\times/\{\pm1\}$ is cyclic of order $5$ and permutes the five pairs $\{\pm1\},\dots,\{\pm5\}$ transitively, so each nonidentity element acts on them as a $5$-cycle and fixes no set of two pairs. Hence the group acts freely on the $10$ two-pair sets, with two orbits of size $5$. Multiplication by $u$ preserves sum-freeness. The set $\{\pm1,\pm2\}$ is not sum-free ($1+1=2$); multiplying by $6=2^{-1}$ gives $\{\pm6,\pm1\}=\{\pm1,\pm5\}$, so this orbit contains $\{\pm1,\pm2\}$ and $\{\pm1,\pm5\}$. The set $\{\pm1,\pm3\}$ is sum-free: its sums of two elements are $0,\pm2,\pm4,\pm6=\mp5$, none in the set. Its orbit contains $4\cdot\{\pm1,\pm3\}=\{\pm4,\pm1\}$. Since each orbit of size 5 contains exactly two sets containing $\pm1$, these are the two orbits. ∎

**Lemma 5.** Let $\ell$ be odd. If $C_\ell\to X$, then $X$ contains an odd cycle of length at most $\ell$.

*Proof.* The image is a closed walk of odd length $\ell$. A closed odd walk that is not a cycle repeats a vertex and splits there into two shorter closed walks, one of which is odd; induct. ∎

**Lemma 6.** The circulant $\Gamma=\Gamma_{\{\pm1,\pm3\}}$ on $\mathbb Z_{11}$ has no homomorphism to $C_5$.

*Proof.* First, $\Gamma$ has no independent set of size $5$. An independent set $I$ contains no two cyclically consecutive residues, so the cyclic gaps between consecutive elements of $I$ are $\ge2$; five gaps summing to $11$ are four $2$'s and one $3$, and a gap of $3$ is a difference $\pm3$, an edge. Now suppose $\varphi:\Gamma\to C_5$ with $V(C_5)=\mathbb Z_5$. For each $i$, the vertices $i$ and $i+2$ of $C_5$ are non-adjacent, so $\varphi^{-1}(i)\cup\varphi^{-1}(i+2)$ is independent in $\Gamma$. Summing over $i\in\mathbb Z_5$ counts every vertex twice: $22\le 5\cdot4=20$, a contradiction. ∎

## 2. The master congruence

**Theorem 1.** Let $p$ be prime, $\mathcal C$ a $\leftrightarrow$-closed class, $n\ge p$ and $m=n-p$. For $\varnothing\ne S=-S\subseteq\mathbb Z_p\setminus\{0\}$ put
$$N_S(m)=\#\{(H,T):H\ \text{a graph on}\ [m],\ T\subseteq[m],\ H\oplus_T\Gamma_S\in\mathcal C\}.$$
Then
$$c(n)\equiv c(n-p+1)+\sum_{S}N_S(m)\pmod p .$$
If $p$ is odd, also $c^\pm(n)\equiv c^\pm(n-p+1)+\sum_S(-1)^{|S|/2}N^\pm_S(m)\pmod p$, where $N^\pm_S(m)=\sum(-1)^{e(H)+|T|}$ over the same pairs $(H,T)$.

*Proof.* Let $\sigma$ be as in Lemma 3. The set $\mathcal C_n$ of members of $\mathcal C$ on $[n]$ is $\sigma$-invariant, and $e(\cdot)$ is constant on orbits. By Lemma 1, $c(n)$ and $c^\pm(n)$ are congruent modulo $p$ to the corresponding sums over the fixed members $G=H\oplus_T\Gamma_S$ (Lemma 3).

*$S=\varnothing$.* The $p$ vertices of $\mathbb Z_p$ are pairwise non-adjacent with common neighbourhood $T$, so by Lemma 2, $G\leftrightarrow G':=G[[m]\cup\{0\}]$, a graph on $m+1$ vertices (relabel $0$ as $m+1$). Hence $G\in\mathcal C\iff G'\in\mathcal C$. The map $(H,T)\mapsto G'$ is a bijection onto all graphs on $[m+1]$ (recover $H=G'[[m]]$ and $T=N_{G'}(m+1)$). So these graphs contribute $c(m+1)$. For the signs, $e(G)=e(H)+p|T|$ and $e(G')=e(H)+|T|$ have the same parity when $p$ is odd.

*$S\ne\varnothing$.* These contribute $\sum_SN_S(m)$ by definition, and for odd $p$, $e(H\oplus_T\Gamma_S)=e(H)+p|T|+p|S|/2\equiv e(H)+|T|+|S|/2\pmod 2$. ∎

## 3. Two labels: parity

**Theorem 2.** Let $\mathcal C$ be a $\leftrightarrow$-closed class of triangle-free graphs. For every $n\ge3$,
$$c(n)\equiv c(n-1)+c(n-2)+[K_1\in\mathcal C]+[K_2\in\mathcal C]\pmod 2 .$$

*Proof.* Apply Theorem 1 with $p=2$. The only $S$ is $\{1\}$, $\Gamma_S=K_2$, and $m=n-2\ge1$. If $T\neq\varnothing$, then $H\oplus_T K_2$ has a triangle and is not in $\mathcal C$. So $N_S(m)=\#\{H\ \text{on}\ [m]:H\sqcup K_2\in\mathcal C\}$. If $H$ has an edge $uv$, then $H\sqcup K_2\leftrightarrow H$ (map the extra edge onto $uv$). If $H=E_m$ then $H\leftrightarrow K_1$ and $H\sqcup K_2\leftrightarrow K_2$. Hence $N_S(m)=c(m)-[K_1\in\mathcal C]+[K_2\in\mathcal C]$. ∎

**Corollary A.** Let $\mathcal C$ be preimage-closed with $K_2\in\mathcal C$ and $K_3\notin\mathcal C$. Then for every $n\ge1$, $c(n)$ is odd if and only if $n\not\equiv2\pmod 3$. This applies to:

- labelled bipartite graphs ($\mathcal C=\{G:G\to K_2\}$);
- labelled triangle-free graphs ($\{G:K_3\not\to G\}$);
- labelled $H$-colourable graphs, for every triangle-free graph $H$ with at least one edge;
- labelled graphs with no odd cycle of length $\le 2r+1$, for each $r\ge1$ ($\{G:C_3,C_5,\dots,C_{2r+1}\not\to G\}$, using Lemma 5).

*Proof.* $\mathcal C$ is triangle-free: if $G\in\mathcal C$ had a triangle, then $K_3\to G$ would force $K_3\in\mathcal C$. Every graph on at most 2 vertices maps to $K_2$, so $K_1\in\mathcal C$, $c(1)=1$ and $c(2)=2$. The correction term is $1+1\equiv0$, so the parities satisfy $c(n)\equiv c(n-1)+c(n-2)$ from $1,0$: they run $1,0,1,1,0,1,\dots$ with period $3$. Each listed class is preimage-closed, contains $K_2$ and not $K_3$. ∎

**Corollary B.** Let $\mathcal C$ be a $\leftrightarrow$-closed class of triangle-free graphs with no bipartite member. Then $c(n)$ is even for every $n\ge1$. Examples: for every triangle-free non-bipartite $H$, the number of labelled graphs on $[n]$ homomorphically equivalent to $H$ (equivalently, with the same core as $H$); for each $r\ge3$, the number of labelled triangle-free graphs on $[n]$ of chromatic number $r$.

*Proof.* $K_1,K_2\notin\mathcal C$, so $c(1)=0$, and $c(2)=0$ because $E_2\leftrightarrow K_1$. The correction term is $0$, so every $c(n)$ is even. The class $\{G:G\leftrightarrow H\}$ is $\leftrightarrow$-closed, triangle-free (as $G\to H$ and $K_3\not\to H$) and has no bipartite member (as $H\not\to K_2$). Chromatic number and triangle-freeness are $\leftrightarrow$-invariant ($G\to H$ gives $\chi(G)\le\chi(H)$, and $K_3\to G\to H$ gives a triangle in $H$). ∎

## 4. Odd primes

**Theorem 3 (triangle-free classes).** Let $p$ be an odd prime and $\mathcal C$ a $\leftrightarrow$-closed class of triangle-free graphs. For $n\ge p$, $m=n-p$,
$$c(n)\equiv c(n-p+1)+\sum_{S\ \text{sum-free}}\#\{H\ \text{on}\ [m]:H\sqcup\Gamma_S\in\mathcal C\}\pmod p,$$
and $c^\pm(n)\equiv c^\pm(n-p+1)+\sum_{S\ \text{sum-free}}(-1)^{|S|/2}\sum_{H:\,H\sqcup\Gamma_S\in\mathcal C}(-1)^{e(H)}\pmod p$. Here $S$ runs over the nonempty symmetric sum-free subsets of $\mathbb Z_p\setminus\{0\}$.

*Proof.* In Theorem 1, if $S\ne\varnothing$, $s\in S$ and $t\in T$, then $t,0,s$ is a triangle; so only $T=\varnothing$ contributes, and then $\Gamma_S$ must be triangle-free, i.e. $S$ sum-free (Lemma 4(b)). ∎

**Corollary 4 (large odd girth).** Let $p$ be an odd prime and $\mathcal C$ a $\leftrightarrow$-closed class none of whose members has an odd cycle of length $\le p$. Then for all $n\ge p$,
$$c(n)\equiv c(n-p+1),\qquad c^\pm(n)\equiv c^\pm(n-p+1)\pmod p .$$
So $(c(n)\bmod p)_{n\ge1}$ and $(c^\pm(n)\bmod p)_{n\ge1}$ are purely periodic with period dividing $p-1$.

*Proof.* For $S\ne\varnothing$, $H\oplus_T\Gamma_S$ contains the $p$-cycle of Lemma 4(a), so all $N_S(m)=N_S^\pm(m)=0$ in Theorem 1. ∎

**Corollary 5 (bipartite graphs).** Let $b(n)$ be the number of labelled bipartite graphs on $[n]$. For every odd prime $p$, $b(n)\bmod p$ is purely periodic on $n\ge1$ with period dividing $p-1$; hence $p\mid b(n)$ iff $n\equiv k\pmod{p-1}$ for some $1\le k\le p-1$ with $p\mid b(k)$. In particular:

1. $b(n)\equiv1\pmod3$ for odd $n$ and $\equiv2\pmod 3$ for even $n$;
2. $b(n)$ is never divisible by $5$;
3. $7\mid b(n)$ if and only if $n\equiv3\pmod6$;
4. $b(n)\bmod 6$ is periodic with period $6$, with values $1,2,1,5,4,5$ for $n\equiv1,\dots,6\pmod 6$.

Statements 1 and 4 hold for every preimage-closed class $\mathcal C$ with $K_2\in\mathcal C\not\ni K_3$ (all classes of Corollary A).

*Proof.* Bipartite graphs have no odd cycles, so Corollary 4 applies for every odd $p$.

Let $\mathcal C$ be as in Corollary A. It is triangle-free, i.e. has no odd cycle of length $\le3$, so Corollary 4 with $p=3$ gives $c(n)\equiv c(n-2)\pmod 3$, with $c(1)=1$ and $c(2)=2$. This is statement 1. Combining it with Corollary A: for $n\equiv1,\dots,6\pmod6$ the parity of $c(n)$ is odd, even, odd, odd, even, odd and the residue modulo $3$ is $1,2,1,2,1,2$, so the residue modulo $6$ is $1,2,1,5,4,5$. This is statement 4.

For 2 and 3 we need $b(1),\dots,b(6)$. Let $a(n)=\sum_k\binom nk2^{k(n-k)}$, the number of pairs (graph on $[n]$, proper colouring of it by the two colours $1,2$): choose the colour class of $1$ and any set of edges between the classes. A connected bipartite graph has exactly two proper 2-colourings, so by the exponential formula [St, Cor. 5.1.6] the exponential generating functions satisfy $\sum a(n)x^n/n!=\big(\sum b(n)x^n/n!\big)^2$, i.e. $a(n)=\sum_{k=0}^n\binom nk b(k)b(n-k)$. One has $a(1),\dots,a(6)=2,6,26,162,1442,18306$, and solving $a(n)=2b(n)+\sum_{k=1}^{n-1}\binom nkb(k)b(n-k)$ successively gives $b(1),\dots,b(6)=1,2,7,41,376,5177$; for instance $162=2b(4)+2\cdot4\cdot b(1)b(3)+6b(2)^2=2b(4)+56+24$, $1442=2b(5)+2\cdot5\cdot41+2\cdot10\cdot2\cdot7$, and $18306=2b(6)+2\cdot6\cdot376+2\cdot15\cdot2\cdot41+20\cdot49$. Modulo $5$, $b(1),\dots,b(4)\equiv1,2,2,1$, none zero, which gives 2. Modulo $7$, $b(1),\dots,b(6)\equiv1,2,0,6,5,4$, which gives 3. ∎

**Corollary 6 (triangle-free graphs).** Let $t(n)$ be the number of labelled triangle-free graphs on $[n]$, $t(0)=1$, and let $s_p$ be the number of nonempty symmetric sum-free subsets of $\mathbb Z_p\setminus\{0\}$. For every odd prime $p$ and $n\ge p$,
$$t(n)\equiv t(n-p+1)+s_p\,t(n-p)\pmod p .$$
Here $s_3=0$, $s_5=2$, $s_7=3$, $s_{11}=10$. Thus $t(n)\equiv t(n-2)\pmod 3$, $t(n)\equiv t(n-4)+2t(n-5)\pmod5$, $t(n)\equiv t(n-6)+3t(n-7)\pmod 7$, $t(n)\equiv t(n-10)+10\,t(n-11)\pmod{11}$; in particular $11\mid t(11)$.

*Proof.* For sum-free $S$, $H\sqcup\Gamma_S$ is triangle-free iff $H$ is (including the null graph), so each sum-free $S$ contributes $t(m)$ in Theorem 3. The values of $s_p$ are Lemma 4(d). Finally $t(11)\equiv t(1)+10\,t(0)=11\equiv0\pmod{11}$. ∎

**Corollary 7 (no bipartite members).** Let $\mathcal C$ be $\leftrightarrow$-closed with no bipartite member, and suppose every member has odd girth $\ge g$. Then every odd prime $p<g$ divides $c(n)$ and $c^\pm(n)$ for all $n\ge1$; if $g\ge5$, also $2\mid c(n)$. For example, for $k\ge2$ the number of labelled graphs on $[n]$ whose core is $C_{2k+1}$ (equivalently, which are homomorphically equivalent to $C_{2k+1}$) is divisible by every prime less than $2k+1$ — by $6$ for $C_5$ and by $30$ for $C_7$. Moreover, if $p\ge5$ is prime,
$$c_{\leftrightarrow C_p}(n)\equiv c_{\leftrightarrow C_p}(n-p+1)+\tfrac{p-1}2\,c_{\to C_p}(n-p)\pmod p\qquad(n\ge p),$$
where $c_{\to C_p}(m)$ counts labelled graphs on $[m]$ with a homomorphism to $C_p$ ($c_{\to C_p}(0)=1$).

*Proof.* For odd $p<g$ Corollary 4 applies. A graph on $k\le p-1<g$ vertices with odd girth $\ge g$ has no odd cycle, so it is bipartite and not in $\mathcal C$; hence $c(k)=c^\pm(k)=0$ for $1\le k\le p-1$, and by periodicity for all $k\ge1$. If $g\ge5$ the class is triangle-free and Corollary B gives evenness. The class $\{G:G\leftrightarrow C_{2k+1}\}$ has no bipartite member and, by Lemma 5 (an odd cycle $C_\ell\to C_{2k+1}$ forces $\ell\ge 2k+1$, as $C_{2k+1}$ has no shorter odd cycle), odd girth $\ge 2k+1$.

For the last formula apply Theorem 3 to $\mathcal C=\{G:G\leftrightarrow C_p\}$. If $H\sqcup\Gamma_S\leftrightarrow C_p$, then $\Gamma_S\to C_p$ by some $\varphi$; its restriction to the Hamiltonian $p$-cycle of $\Gamma_S$ (Lemma 4(a)) is a homomorphism $C_p\to C_p$. It is bijective: otherwise its image is a proper subgraph of $C_p$, hence a disjoint union of paths and bipartite, while an odd cycle has no homomorphism to a bipartite graph. So $\varphi$ is injective and $\Gamma_S$ is isomorphic to a spanning subgraph of $C_p$ containing a $p$-cycle, i.e. $|S|=2$. Conversely, for $S=\{\pm s\}$ we have $\Gamma_S\cong C_p$ and $H\sqcup C_p\leftrightarrow C_p$ iff $H\to C_p$. There are $(p-1)/2$ such $S$. ∎

**Theorem 8 ($K$-colourable graphs).** Let $K$ be a graph and $p$ an odd prime such that no neighbourhood $K[N(v)]$ contains an odd cycle of length $\le p$. Let $c_K(n)$ count labelled graphs on $[n]$ with $G\to K$ ($c_K(0)=1$) and $h_p(K)=\#\{\varnothing\ne S=-S:\Gamma_S\to K\}$. Then for $n\ge p$
$$c_K(n)\equiv c_K(n-p+1)+h_p(K)\,c_K(n-p)\pmod p,$$
and $c_K^\pm(n)\equiv c_K^\pm(n-p+1)+\Big(\sum_{S:\,\Gamma_S\to K}(-1)^{|S|/2}\Big)c^\pm_K(n-p)\pmod p$. The hypothesis holds for every odd $p$ when $K=K_3$ or $K$ is triangle-free.

*Proof.* $\{G:G\to K\}$ is preimage-closed. In Theorem 1 let $S\neq\varnothing$, $T\ni t$, and $\varphi:H\oplus_T\Gamma_S\to K$. All vertices of $\mathbb Z_p$ are adjacent to $t$, so $\varphi$ maps $\Gamma_S$ into $K[N(\varphi(t))]$; since $\Gamma_S$ contains $C_p$, Lemma 5 gives an odd cycle of length $\le p$ in that neighbourhood, a contradiction. So $T=\varnothing$, and $H\sqcup\Gamma_S\to K$ iff $H\to K$ and $\Gamma_S\to K$, i.e. $N_S(m)=[\Gamma_S\to K]\,c_K(m)$; the signed case is identical. For $K_3$ the neighbourhoods are single edges, for triangle-free $K$ they are edgeless. ∎

**Corollary 9 (3-colourable graphs: Padovan modulo 3).** Let $c_3(n)$ be the number of labelled 3-colourable graphs on $[n]$. Then
$$c_3(n)\equiv c_3(n-2)+c_3(n-3)\pmod 3\quad(n\ge3),$$
so $c_3(n)\bmod 3$ is periodic with exact period $13$, and $3\mid c_3(n)$ iff $n\equiv4,8,9,11\pmod{13}$. Also $c_3(n)\equiv c_3(n-4)+2c_3(n-5)\pmod5$ and $c_3(n)\equiv c_3(n-6)+3c_3(n-7)\pmod 7$.

*Proof.* Theorem 8 with $K=K_3$. For $p=3$ the only $S$ is $\{1,2\}$, $\Gamma_S=K_3\to K_3$, so $h_3(K_3)=1$. For $p=5$ the circulants are $C_5,C_5,K_5$, so $h_5(K_3)=2$. For $p=7$ the three cycles $C_7$ map to $K_3$. The three two-pair sets are unit multiples of each other ($2\cdot\{\pm1,\pm2\}=\{\pm2,\pm3\}$ and $3\cdot\{\pm1,\pm2\}=\{\pm3,\pm1\}$), so their circulants are all isomorphic to $\Gamma_{\{\pm2,\pm3\}}$, which is the complement of $C_7$, whose independence number is $2$, so its chromatic number is $\ge 7/2$, i.e. $\ge4$; and $K_7$ is not 3-colourable. Hence $h_7(K_3)=3$. With $c_3(0),c_3(1),c_3(2)=1,1,2$ the recurrence mod 3 gives, for $n=0,1,\dots,15$,
$$1,1,2,2,0,1,2,1,0,0,1,0,1,\ 1,1,2,$$
so the sequence repeats from $n=13$. The minimal period divides $13$ and the sequence is not constant, so it is $13$. The zeros in one period are at $n=4,8,9,11$. ∎

(As a consistency check, $c_3(3)=8\equiv2$ and $c_3(4)=2^6-1=63\equiv0$.)

**Corollary 10 (triangle-free versus $C_5$-colourable).** Let $d(n)$ be the number of labelled triangle-free graphs on $[n]$ with no homomorphism to $C_5$, and $c_{C_5}(n)$ the number of labelled graphs with a homomorphism to $C_5$. Then $210=2\cdot3\cdot5\cdot7$ divides $d(n)=t(n)-c_{C_5}(n)$ for every $n\ge1$. The prime $11$ fails: $d(11)\equiv5\pmod{11}$.

*Proof.* Let $\mathcal D=\{G\ \text{triangle-free}:G\not\to C_5\}$; both conditions are $\leftrightarrow$-invariant, so $\mathcal D$ is $\leftrightarrow$-closed and triangle-free, and it has no bipartite member. Note $c_{C_5}(n)$ counts triangle-free graphs only, since $C_5$ is triangle-free, so $d=t-c_{C_5}$.

*Small orders.* Every triangle-free graph $G$ on at most $6$ vertices maps to $C_5$, so $d(n)=0$ for $0\le n\le6$. If $G$ is bipartite this is clear. Otherwise a shortest odd cycle of $G$ has length $5$ (length $3$ is excluded and length $\ge7$ impossible); it is an induced cycle $v_0v_1v_2v_3v_4$, since a chord would create a shorter odd cycle. At most one vertex $u$ lies outside it. Its neighbours on the cycle are pairwise non-adjacent, so there are at most two, and if two, they are $v_{i-1},v_{i+1}$ for some $i$. Map the cycle identically onto $C_5$ and $u$ to $v_i$ in the first case, to $v_{j+1}$ if $u$ has the single neighbour $v_j$, and anywhere if $u$ is isolated.

*$p=2$.* By Theorem 2 with $[K_1\in\mathcal D]=[K_2\in\mathcal D]=0$ and $d(1)=d(2)=0$, every $d(n)$ is even.

*$p=3$.* $s_3=0$, so $d(n)\equiv d(n-2)\pmod3$ by Theorem 3, and $d(1)=d(2)=0$.

*$p\in\{5,7\}$.* By Lemma 4(d) every sum-free $\Gamma_S$ is $\cong C_p$, and $C_p\to C_5$. So $H\sqcup C_p$ is triangle-free iff $H$ is, and maps to $C_5$ iff $H$ does; hence $H\sqcup\Gamma_S\in\mathcal D$ iff $H\in\mathcal D$ (both fail for the null graph). Theorem 3 gives $d(n)\equiv d(n-p+1)+s_p\,d(n-p)\pmod p$, and the initial values $d(0),\dots,d(p-1)$ vanish. So $p\mid d(n)$ for all $n$.

*$p=11$.* By Lemma 4(d) the sum-free $S$ are five pairs, with $\Gamma_S\cong C_{11}\to C_5$, and five sets with $\Gamma_S\cong\Gamma_{\{\pm1,\pm3\}}$, which is triangle-free and does not map to $C_5$ (Lemma 6). For the first kind $H\sqcup\Gamma_S\in\mathcal D$ iff $H\in\mathcal D$; for the second kind iff $H$ is triangle-free. Theorem 3 gives $d(n)\equiv d(n-10)+5d(n-11)+5t(n-11)\pmod{11}$, so $d(11)\equiv d(1)+5d(0)+5t(0)=5$. ∎

## References

- [St] R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999.
