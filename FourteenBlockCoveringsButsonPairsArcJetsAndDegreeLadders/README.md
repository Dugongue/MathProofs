# Fourteen-block coverings, unbiased Butson pairs, monomial arc jets and the degree-set ladder

Status: Informal, for review.

Four checks on new preprints, each re-proved here and crossed with existing notes in this repository. Where a step rests on a cited theorem, the citation is given and the status says so.

* **(A) Fourteen-block coverings.** Valiyaparampil (Hexagon 2612.04153) classifies the equality cases of the first Mills number on fourteen vertices: the only optimum is Barker's covering of 69 points by fourteen 21-sets. We determine the whole integer function. Let $F(k)$ be the largest number of points that fourteen blocks of size at most $k$ can cover with every pair of points in a common block. For all sufficiently large $k$,
$$F(k)=\Big\lfloor \tfrac{23k}{7}\Big\rfloor-\varepsilon(k),\qquad \varepsilon(k)=\begin{cases}1,& k\bmod 21\in\{1,2,6,7,11,14,15,18,19\},\\ 0,&\text{otherwise.}\end{cases}$$
Thus $F(k+21)=F(k)+69$ eventually, with least period 21. The lower bound $F(k)\ge\lfloor 23k/7\rfloor-\varepsilon(k)$ holds for every $k\ge 28$ by explicit constructions. Equivalently, for large $k$, the covering number satisfies $C(v,k,2)\le 14$ exactly when $v\le\lfloor 23k/7\rfloor-\varepsilon(k)$. For every number $b$ of blocks, the analogous function is eventually quasi-linear.
* **(B) Unbiased Butson pairs.** Schumer (Hexagon 2612.04056) constructs $BH(106,6)$ and $BH(118,6)$. No two sixth-root Butson matrices of order $n$ are mutually unbiased unless $n=a^2-ab+b^2$. This rules out every $n\equiv 2\pmod 4$, including 6, 106, 118 and every order $2p$ of Szöllősi's conjecture. In any family of mutually unbiased bases containing the standard basis, at most one other basis is sixth-root Butson in a common frame. A robust version gives explicit distance-to-grid thresholds.
* **(C) Monomial arc jets.** For $f=\prod x_i^{a_i}$ we count the connected components $c_m$ of the restricted contact loci studied in the arc-Floer setting (Hexagon 2612.04147): $\sum_m c_mz^m=\gcd(a)\prod_i z^{a_i}/(1-z^{a_i})$. This recovers the multiset $\{a_i\}$. We also give the class in $K_0(\mathrm{Var}_{\mathbb C})$, the identity $c_m=\chi_c(R_m/T_a)$ and the asymptotics.
* **(D) Degree-set ladder.** Peng (Hexagon 2612.03117) shows that the degree sets of closed three-manifolds into the Heisenberg manifold $Y_e$ are exactly the c.e. sets $B$ with $B=\{0\}\cup\{k^2t:k\in\mathbb Z,\,t\in B\}$. Peng's paper cites five notes of this repository. Ganz (Hexagon 2612.01545) builds on five notes of this repository. Crossing Peng's result with the nine- and ten-dimensional universal targets gives a ladder. There is no universal target in dimensions 1 and 2. In dimension 3 a universal target would have to be a nontrivial connected sum whose prime factors all have infinitely many self-degrees (modulo Derbez–Sun–Wang). Peng's targets are saturated with self-degree monoid the squares.

## Results

| # | Statement | Status |
|---|---|---|
| A1 | $F(k)=\lfloor 23k/7\rfloor-\varepsilon(k)$ for all $k\ge k_0$ (ineffective $k_0$). | PROVED modulo Valiyaparampil (Hexagon 2612.04153, Thm 1; Project Lemma 001), plus an exact finite enumeration (C++ program included) |
| A2 | $F(k)\ge\lfloor 23k/7\rfloor-\varepsilon(k)$ for every $k\ge 28$, by explicit constructions. | PROVED (constructions checked directly for $28\le k\le 400$ by an independent program; linear in $k$ beyond) |
| A3 | $F(k+21)=F(k)+69$ for $k\ge k_0$, and 21 is the least period. Increments $F(k+1)-F(k)\in\{2,3,4\}$; the increment is $2$ exactly when $k\equiv 0,5\pmod{21}$. | PROVED (from A1) |
| A4 | Covering numbers: for $k\ge k_0$ and $v\ge k$, $C(v,k,2)\le 14\iff v\le \lfloor 23k/7\rfloor-\varepsilon(k)$. | PROVED (from A1) |
| A5 | Stability: for $k\ge k_0$ every optimal configuration is a Barker copy with multiplicities $k m^B/21+O(1)$, plus at most 13 points with non-Barker patterns (at most 6 if $\varepsilon(k)=0$). Every block has size at least $k-13$. | PROVED (from the proof of A1) |
| A6 | For every number $b$ of blocks, $F_b(k)=\tau_b k-\rho_b(k)$ with $\tau_b$ the reciprocal first Mills number and $\rho_b$ bounded and eventually periodic. The generating function is rational with denominator $(1-z)(1-z^{P})$, up to a polynomial. | PROVED (Presburger definability) |
| B1 | If $H,K$ are $n\times n$ matrices over $\mu_q$ and $\mu_r$ with $|(H^*K)_{ij}|^2=n$ for all $i,j$, then $n=z\bar z$ for some $z\in\mathbb Z[\zeta_L]$, $L=\mathrm{lcm}(q,r)$. For $L\mid 6$: $n=a^2-ab+b^2$. For $L=4$: $n$ is a sum of two squares. For $L\le 2$: $n$ is a square. | PROVED |
| B2 | No two $BH(n,3)$ or $BH(n,6)$ are unbiased when some prime $\equiv 2\pmod 3$ divides $n$ to odd order; in particular for every $n\equiv2\pmod4$ (6, 106, 118, all $2p$). Nearest Eisenstein norms: $(4,7)$, $(103,108)$, $(117,121)$. | PROVED |
| B3 | In a family of mutually unbiased bases of $\mathbb C^n$ containing the standard basis, with $n$ as in B2, at most one other basis can be put into sixth-root Butson form by one common row rescaling and individual column phases. For example, at most one basis of a hypothetical complete set of seven MUBs in $\mathbb C^6$. | PROVED |
| B4 | Robust form. Let $H,K$ have unimodular entries, each within chord distance $\varepsilon$ of $\mu_6$, and $|(H^*K)_{ij}|=\sqrt n$. Then $2n\varepsilon\ge\delta(n)$, where $\delta(n)$ is the distance from $\sqrt n$ to the nearest $\sqrt N$, $N$ an Eisenstein norm. For entries that are not unimodular the condition is $n(2\varepsilon+\varepsilon^2)\ge\delta(n)$. | PROVED (statement for non-unimodular entries corrected) |
| C1 | $\sum_m c_m z^m=\gcd(a)\prod_i z^{a_i}/(1-z^{a_i})$; $c_m=\gcd(a)\cdot\#\{n\in\mathbb Z_{\ge1}^r:\sum a_in_i=m\}$. | PROVED |
| C2 | $(c_m)_m$ determines the multiset $\{a_1,\dots,a_r\}$, and nothing more. | PROVED |
| C3 | $[R_m]=g(\mathbb L-1)^{r-1}\sum_{n}\mathbb L^{rm-\lvert n\rvert}$ in $K_0(\mathrm{Var}_{\mathbb C})$, and $c_m=\chi_c(R_m/T_a)$ for the torus $T_a=\ker(\chi_a)^\circ$. Over $\mathbb F_q$ the point count is a quasi-polynomial in $q$ of period $g$, not a polynomial. | PROVED |
| C4 | For $g\mid m$, $c_m=\dfrac{g^2}{(r-1)!\prod a_i}m^{r-1}+O(m^{r-2})$; $c_m=0$ otherwise. | PROVED (Schur's denumerant asymptotics) |
| D1 | Citations: Peng 2612.03117 cites five notes of this repository (its refs. [15]–[19]). Ganz 2612.01545 states its starting arguments came from five notes of this repository (ref. [9]), supplemented by four more ([23]–[26]). | VERIFIED from the PDFs |
| D2 | A universal target $N$ (degree sets exactly the c.e. sets containing 0) has $D(N,N)=\{0,1\}$. There is none in dimension 1 or 2. | PROVED |
| D3 | A universal closed 3-manifold target must be non-prime, and each prime factor $R$ must have $\lvert D(R,R)\rvert=\infty$. Peng's $Y_e$ are prime and saturated with monoid $\{k^2\}$, so they cannot be universal. | PROVED modulo Derbez–Sun–Wang (arXiv:1010.1638, Thm 1.2) |
| D4 | The ladder: universal targets are known in dimensions 9, 10 and 13 (this repository); dimension 7 is known for symmetric sets and dimension 8 for one-signed sets; no universal target is known in dimensions 3–8, 11, 12 or $\ge 14$. | Survey of what is proved |

---

## A. Fourteen-block coverings

### A.0 Setup and cited input

Fix fourteen blocks, labelled by $V=\{0,\dots,13\}$. A point is described by its *pattern*, the set of blocks containing it. A configuration with every pair of points in a common block is a function $m\colon\mathcal S\to\mathbb Z_{>0}$ on a family $\mathcal S$ of nonempty, pairwise intersecting patterns. Two points with the same pattern share a block automatically. The block sizes are the *loads* $\ell_v=\sum_{A\ni v}m_A$. So
$$F(k)=\max\Big\{\textstyle\sum_A m_A:\ \mathcal S\ \text{intersecting},\ m\ge 0\ \text{integral},\ \ell_v\le k\ \forall v\Big\}.$$

Cited results (Valiyaparampil):

* **(V1)** (Project Lemma 001, cited in Hexagon 2612.04153.) For every intersecting family, the fractional maximum of $\sum w_A$ subject to loads $\le 1$ is at most $23/7$, and $23/7$ is attained.
* **(V2)** (Hexagon 2612.04153, Theorem 1.) Every fractional optimum has positive support equal, after relabelling, to Barker's fourteen patterns $B$, with weights $m^B_A/21$. Here $m^B$ is $5$ on nine four-patterns, $3$ on two four-patterns and $6$ on three five-patterns.
* **(V3)** (Same paper, (4) and §4.1.) Give the split vertices $0,13$ price $3$, the outside triple $\{5,7,11\}$ price $6$, and the other nine vertices price $5$; the total is $69$. Every set meeting all members of $B$ has price $\ge 21$, with equality exactly on $B$.

In the paper's numbering the Barker masks ($\sum_{v\in A}2^v$) are 7680, 2209, 4152, 4544, 804, 2132, 1122, 1164, 9489, 658, 2314, 8777, 12295, 10400. Our program re-derives these facts from the masks alone: the patterns pairwise intersect, the incidence matrix $M$ is invertible, $M m^B=21\cdot\mathbf 1$, and all fourteen prices are $21$. Of the $2^{14}$ masks, 9002 meet every Barker pattern; the non-Barker ones have price $\ge 24$. Only 37 compatible patterns have price exactly $24$.

### A.1 Theorem A1 and its proof

Write $\tau(k)=2k\bmod 7\in\{0,\dots,6\}$ and $E=\{1,2,6,7,11,14,15,18,19\}$.

**Theorem A1.** There is $k_0$ such that $F(k)=\lfloor 23k/7\rfloor-[k\bmod 21\in E]$ for all $k\ge k_0$.

*Step 1: a near-optimal support contains a Barker copy.* There are finitely many intersecting families on $V$. For each, let $\lambda(\mathcal S)$ be its fractional maximum. By (V1), $\lambda\le 23/7$. By (V2), $\lambda(\mathcal S)=23/7$ forces $\mathcal S$ to contain a relabelled copy of $B$. Let $g>0$ be the gap between $23/7$ and the largest $\lambda(\mathcal S)$ over families with no Barker copy. Take a configuration with $N\ge\lfloor 23k/7\rfloor-1\ge 23k/7-13/7$ points. Then $m/k$ is fractionally feasible on its support with mass $\ge 23/7-13/(7k)$. For $k>13/(7g)$ the support therefore contains a Barker copy; relabel it as $B$.

*Step 2: the price identity.* Every support pattern $P$ meets every member of $B$, so $c(P)\ge 21$ by (V3), with equality iff $P\in B$. Double counting gives $\sum_v p_v\ell_v=\sum_P m_Pc(P)$. Put $s_v=k-\ell_v\ge 0$ and $N=\lfloor 23k/7\rfloor-d$. Since $21(23k/7-\lfloor 23k/7\rfloor)=3(23k\bmod 7)=3\tau(k)$,
$$\sum_{P\notin B}m_P\,(c(P)-21)\;+\;\sum_v p_v s_v\;=\;3\tau(k)+21d.\tag{★}$$
The left side is a sum of nonnegative terms, so $d\ge 0$, which is (V1) again. Each extra point costs at least $3$.

*Step 3: integrality.* Let $x$ be the load vector of the non-Barker points and $u=s+x\in\mathbb Z_{\ge0}^{14}$. The Barker multiplicities are forced: $m|_B=M^{-1}(k\mathbf 1-u)=k\,m^B/21-M^{-1}u$. So they are integral iff
$$u\equiv k\mathbf 1\pmod{M\mathbb Z^{14}}.$$
The common denominator of $M^{-1}$ is $63$. The class of $\mathbf 1$ in $\mathbb Z^{14}/M\mathbb Z^{14}$ has order exactly $21$, since $M^{-1}\mathbf 1=m^B/21$ and the entries of $m^B$ have gcd $1$. So the condition depends only on $k\bmod 21$, and so does $\tau(k)$.

Conversely, take any multiset of extra patterns that pairwise intersect and meet every member of $B$, and any slack $s\ge0$, satisfying (★) and the congruence. For every $k$ in the residue class with $M^{-1}(k\mathbf 1-u)\ge 0$, this gives a valid configuration. Its loads are $k-s_v\le k$, all its patterns pairwise intersect, and by (★) it has exactly $\lfloor 23k/7\rfloor-d$ points. Since $m^B>0$, every such solution is valid for all large $k$ in its class.

*Step 4: finite enumeration.* For $d=0$ the budget in (★) is $3\tau\le 18$, so there are at most six extra points. For each residue $r=k\bmod 21$ the program searches exhaustively. It runs over every multiset of compatible non-Barker patterns that pairwise intersect and have total extra price $\le 3\tau$. For each, it checks every slack vector with $\sum p_vs_v$ equal to the remaining budget against the congruence. All arithmetic is integer. A solution exists **iff $r\notin E$**. The witnesses are:

| $r$ | witness (extra patterns as vertex sets; slack) |
|---|---|
| 0 | none; $s=0$ |
| 3, 4, 8, 12, 16, 20 | $s_{13}=6,1,2,3,4,5$ respectively |
| 5 | extras $\{0,3,5,6,9\},\{0,3,6,7,9\},\{0,3,6,9,11\}$ |
| 9 | extras $\{0,3,5,6,9\},\{0,1,4,7,9\},\{0,3,6,7,9\},\{0,3,6,9,11\}$ |
| 10 | extras $\{0,3,5,6,9\},\{0,3,6,7,9\},\{0,3,6,9,11\}$, each twice |
| 13 | $s_4=s_8=s_{10}=1$ |
| 17 | $s_5=s_7=s_{11}=1$ |

For $r\in E$, $d=1$ is attainable (budget $3\tau+21$):

| $r$ | witness |
|---|---|
| 2, 6, 7, 11, 15, 19 | $s_{13}=11,12,7,8,9,10$ |
| 1 | extras $\{0,1,2,5,6,9\},\{0,1,4,7,9\},\{0,3,6,7,9\},\{0,3,6,9,11\}$; $s_3=s_{12}=1$ |
| 14 | extras $\{0,3,5,6,9\}^2,\{0,1,4,7,9\},\{0,3,6,7,9\}^2,\{0,3,6,9,11\}^2$ (seven points; no witness with $\le 4$ extras exists) |
| 18 | extras $\{0,1,2,5,6,9\},\{1,3,4,7,9\},\{0,3,6,7,9\},\{0,3,6,9,11\}$; $s_{12}=1$ |

Together with Step 1 this proves A1. $\square$

**A2 (explicit range).** Each witness gives nonnegative multiplicities from the first $k$ in its class listed below, and linearity in $k$ keeps them nonnegative afterwards:

0:21, 1:22, 2:44, 3:24, 4:4, 5:26, 6:48, 7:28, 8:8, 9:30, 10:31, 11:32, 12:12, 13:13, 14:35, 15:36, 16:16, 17:17, 18:18, 19:40, 20:20.

So $F(k)\ge\lfloor 23k/7\rfloor-\varepsilon(k)$ for all $k\ge 28$. A separate program builds the point multisets for every $28\le k\le 400$ and checks directly that every pattern is nonempty, all patterns pairwise intersect, every load is $\le k$, and the point count equals the formula. There are no failures.

**A3.** The values $G(r)=\lfloor 23r/7\rfloor-\varepsilon(r)$ for $r=0,\dots,21$ are
0, 2, 5, 9, 13, 16, 18, 22, 26, 29, 32, 35, 39, 42, 45, 48, 52, 55, 58, 61, 65, 69.
So the increments over one period are 2,3,4,4,3,2,4,4,3,3,3,4,3,3,3,4,3,3,3,4,4, summing to 69. The offset $23k/7-F(k)$ is not 7-periodic: it is $1+2/7$ at $k\equiv1$ and $2/7$ at $k\equiv 8$. It is not 3-periodic, since its fractional part $\tau(k)/7$ is not. Hence the least period is 21. The eventual generating function is
$$\sum_{k} F(k)z^k\equiv\frac{(1-z)\sum_{r=0}^{20}G(r)z^r+69z^{21}}{(1-z)(1-z^{21})}\pmod{\text{polynomials}}.$$

**A4.** For $v\ge k$, blocks of size $\le k$ can be enlarged to size exactly $k$ by adding points, so $C(v,k,2)\le 14\iff v\le F(k)$.

**A5.** In (★) the budget is $\le 18+21=39$ and every extra point costs $\ge 3$. That gives at most 13 extras, and $s_v\le 39/3=13$. Then $m|_B=k m^B/21-M^{-1}u$ with $\lVert u\rVert_\infty\le 26$.

**Remarks.** The constructions use one split block shortened, or a few extra five-point patterns of price $24$, and are valid from $k=28$ (an earlier formulation, using two modifications of the Barker design, needed $k\ge 49$). The least $k_0$ for the upper bound is not determined, because Step 1 is a compactness argument.

### A.6 Every number of blocks: eventual quasi-linearity

**Theorem A6.** For every $b\ge1$ there are $P\ge1$ and $k_1$ such that $F_b(k+P)=F_b(k)+P\tau_b$ for $k\ge k_1$. Here $\tau_b=\max_{\mathcal S}\lambda(\mathcal S)$ is the reciprocal first Mills number of $b$.

*Proof.* $F_b(k)=\max_{\mathcal S}\mathrm{IP}_{\mathcal S}(k)$ over the finitely many intersecting families on $b$ vertices. Each relation $N\le \mathrm{IP}_{\mathcal S}(k)$ is the Presburger formula $\exists m\in\mathbb N^{\mathcal S}\,(M_{\mathcal S}m\le k\mathbf 1\wedge \sum m\ge N)$. Hence $k\mapsto F_b(k)$ is Presburger-definable. Every Presburger-definable function $\mathbb N\to\mathbb N$ is eventually, on each residue class modulo some $P$, of the form $(\alpha k+\beta)$ with rational $\alpha,\beta$ (quantifier elimination). On each class $F_b(k)/k\to\tau_b$. The upper bound is $\mathrm{IP}\le k\lambda$. For the lower bound, take $k$ divisible by the denominators of a rational optimal vertex. So all classes have slope $\tau_b$, and $\rho_b=\tau_bk-F_b$ is bounded and eventually periodic. $\square$

The **PresburgerLatticeSeries** adapter computes exactly this kind of rational series. For $b=14$, Theorem A1 makes $P=21$ and $\rho$ explicit.

---

## B. Unbiased Butson pairs

### B.1 The norm obstruction

**Theorem B1.** Let $H$ have entries in $\mu_q$ and $K$ entries in $\mu_r$, both $n\times n$, with $|(H^*K)_{ij}|^2=n$ for some $(i,j)$. Then $n\in\mathcal N_L=\{z\bar z:z\in\mathbb Z[\zeta_L]\}$, $L=\mathrm{lcm}(q,r)$.

*Proof.* $(H^*K)_{ij}=\sum_l\overline{h_{li}}k_{lj}$ is a sum of $L$-th roots of unity, so it lies in $\mathbb Z[\zeta_L]$. $\square$

For $L\mid 6$, $\mathbb Z[\zeta_L]\subseteq\mathbb Z[\omega]$ and $z\bar z=a^2-ab+b^2$. An integer is of this form iff every prime $\equiv 2\pmod 3$ divides it to even order. This holds because such primes are inert in $\mathbb Z[\omega]$, while $3$ and primes $\equiv1\pmod3$ are norms. For $L=4$ one gets the sums of two squares; for $L\le 2$, the squares (the classical square-order condition for unbiased real Hadamard matrices).

**Corollary B2.** If a prime $\equiv2\pmod3$ divides $n$ to odd order, no $BH(n,6)$ is unbiased to any $BH(n,6)$ or $BH(n,3)$. Since $2\equiv 2\pmod 3$, this covers every $n\equiv2\pmod4$. In particular it covers the Fourier matrix $F_6$ and all of $BH(6,6)$, Schumer's $BH(106,6)$ and $BH(118,6)$, and every $BH(2p,6)$ of Szöllősi's conjecture. The nearest Eisenstein norms are $4<6<7$; $103<106<108$ ($104=2^3\cdot13$, $105=3\cdot5\cdot7$, $107$ prime $\equiv2$ excluded); and $117<118<121$ ($119=7\cdot17$, $120=2^3\cdot15$ excluded).

The mixed case $L=12$ is not obstructed at $n=6$: $z=(1+i)\sqrt3=(1+i)(\zeta_{12}+\zeta_{12}^{-1})\in\mathbb Z[\zeta_{12}]$ has $z\bar z=6$. The condition in B1 is a property of $\mathbb Z[\zeta_L]$, not of $n$ alone.

**Corollary B3.** Let $\mathcal B_0,\dots,\mathcal B_t$ be mutually unbiased bases of $\mathbb C^n$ with $\mathcal B_0$ standard and $n$ as in B2. Write $\mathcal B_j$ as the columns of $H_j/\sqrt n$, with $H_j$ a complex Hadamard matrix. Then there are no $j\ne j'$, diagonal unitaries $D_j,D_{j'}$ (choices of unit representatives) and a common diagonal unitary $\Lambda$ (which fixes $\mathcal B_0$ up to phases) such that $\Lambda H_jD_j$ and $\Lambda H_{j'}D_{j'}$ both have entries in $\mu_6$. Indeed $(\Lambda H_jD_j)^*(\Lambda H_{j'}D_{j'})=D_j^*H_j^*H_{j'}D_{j'}$ has entries of modulus $\sqrt n$, contradicting B2. Row permutations can be absorbed in the same way. So in a hypothetical complete set of seven MUBs in $\mathbb C^6$, at most one of the six non-standard bases is sixth-root Butson in a common frame. This is a structural constraint on the hypothetical families treated in **CompleteSevenMUBDegreeFiveParent**.

### B.2 Robust form

**Theorem B4.** Let $H,K$ be $n\times n$ with $|(H^*K)_{ij}|=\sqrt n$ for some $(i,j)$. Suppose every entry is within distance $\varepsilon$ of $\mu_6$, and let $H_0,K_0$ be the roundings. Put $\delta(n)=\min\{|\sqrt n-\sqrt N|:N\in\mathcal N_6\}$, which is positive when $n\notin\mathcal N_6$.

1. If the entries of $H,K$ are unimodular (so $\varepsilon$ is chord distance on the circle), then $2n\varepsilon\ge\delta(n)$.
2. In general, $n(2\varepsilon+\varepsilon^2)\ge\delta(n)$.

*Proof.* $(H_0^*K_0)_{ij}\in\mathbb Z[\omega]$ has modulus $\sqrt N$ with $N\in\mathcal N_6$, so it differs in modulus from $\sqrt n$ by at least $\delta(n)$. Also $|\bar h k-\bar h_0k_0|\le|h-h_0||k|+|h_0||k-k_0|$, which is $\le 2\varepsilon$ for unimodular entries and $\le\varepsilon(1+\varepsilon)+\varepsilon$ in general. Summing over $n$ terms bounds the change of the entry. $\square$

The threshold $\varepsilon<\delta/(2n)$ is correct for unimodular entries, which complex Hadamard matrices have. For arbitrary entries the $\varepsilon^2$ term is needed. Numerically $\delta(6)/12=0.01668$, $\delta(106)/212=4.56\cdot10^{-4}$ and $\delta(118)/236=1.95\cdot10^{-4}$. An unbiased pair in these orders cannot have both members this close to the sixth-root grid in one frame.

---

## C. Arc jets of monomials

Setting as in Hexagon 2612.04147: $V_m=(t\mathbb C[t]/(t^{m+1}))^r$ and $R_m=\{\gamma\in V_m: f(\gamma)\equiv t^m\pmod{t^{m+1}}\}$, for $f=\prod_{i=1}^r x_i^{a_i}$ with all $a_i\ge1$. Put $g=\gcd(a)$ and $\chi_a(c)=\prod c_i^{a_i}$.

**Theorem C1.** $R_m$ is the disjoint union, over $n\in\mathbb Z_{\ge1}^r$ with $\sum a_in_i=m$, of the open and closed pieces $R_{m,n}=\{\operatorname{ord}\gamma_i=n_i\}$. Each piece satisfies $R_{m,n}\cong\ker\chi_a\times\mathbb A^{rm-|n|}$, where $\ker\chi_a\cong\mu_g\times\mathbb G_m^{r-1}$. Hence $c_m=g\cdot\#\{n\}$ and $\sum_m c_mz^m=g\prod_i z^{a_i}/(1-z^{a_i})$.

*Proof.* Write $\gamma_i=c_it^{n_i}+\dots$. Then $f(\gamma)=t^{\sum a_in_i}(\chi_a(c)+O(t))$, so $\gamma\in R_m$ iff $\sum a_in_i=m$ and $\chi_a(c)=1$. Coordinates vanishing mod $t^{m+1}$ give $f\equiv0$ and are excluded. The coefficients of $\gamma_i$ in degrees $n_i+1,\dots,m$ are free, giving the affine factor of dimension $\sum(m-n_i)$. Choose $A\in GL_r(\mathbb Z)$ with $aA=(g,0,\dots,0)$; then $\ker\chi_a\cong\mu_g\times\mathbb G_m^{r-1}$, which has $g$ components. Each $\{\operatorname{ord}\gamma_i\ge n_i\ \forall i\}$ is closed. In a limit of points of $R_{m,n}$ inside $R_m$ the orders can only rise, and $\sum a_in_i'=m=\sum a_in_i$ with $n'\ge n$ forces $n'=n$. So each piece is closed in $R_m$; there are finitely many, so each is also open. $\square$

**C2.** Put $P(z)=\sum c_mz^m$. The lowest term is $gz^{|a|}$, which gives $g$ and $|a|$. Then $\prod_i(1-z^{a_i})=gz^{|a|}/P(z)$ is known, and the multiset is read off inductively: the least $a$ with a nonzero coefficient beyond the constant term, together with that coefficient, gives the smallest part and its multiplicity; divide it out and repeat. Permuting coordinates gives isomorphic loci, so the multiset is all that can be recovered.

**C3.** From C1, $[R_m]=g(\mathbb L-1)^{r-1}\sum_n\mathbb L^{rm-|n|}$. Let $T_a=(\ker\chi_a)^\circ\cong\mathbb G_m^{r-1}$ act by $\gamma_i\mapsto\lambda_i\gamma_i$. This preserves $R_m$ and acts freely on the $\ker\chi_a$ factor of each piece. So $R_{m,n}/T_a$ is a vector bundle over $\mu_g$ and $\chi_c(R_m/T_a)=c_m$. Equivalently, $c_m$ is $[R_m]/(\mathbb L-1)^{r-1}$ evaluated at $\mathbb L=1$. Over $\mathbb F_q$, $\#R_m(\mathbb F_q)=\gcd(g,q-1)(q-1)^{r-1}\sum_nq^{rm-|n|}$, a quasi-polynomial in $q$ of period $g$. Contrast this with **ToricMotivicSpectraClassIsHPolynomial**, where the class of a smooth complete toric variety is its counting polynomial in $\mathbb L$. Here the factor $\mu_g$ prevents a counting polynomial unless $q\equiv1\pmod g$. The series $\sum_m[R_m]\mathbb L^{-rm}T^m=g(\mathbb L-1)^{r-1}\prod_i\mathbb L^{-1}T^{a_i}/(1-\mathbb L^{-1}T^{a_i})$ is the classical Denef–Loeser monomial computation.

**C4.** $\#\{n\ge1:\sum a_in_i=m\}=p_a(m-|a|)$, the denumerant. By Schur's theorem, $p_a(m)=0$ unless $g\mid m$, and then $p_a(m)=p_{a/g}(m/g)\sim m^{r-1}g/((r-1)!\prod a_i)$. Multiplying by $g$ gives C4.

---

## D. Mapping degree sets: citations and the dimension ladder

$D(M,N)$ is the set of degrees of maps $M\to N$ between closed connected oriented manifolds of equal dimension. Call $N$ **universal** if $\{D(M,N)\}_M$ is exactly the family of c.e. subsets of $\mathbb Z$ containing $0$. Call $N$ **saturated** if $\{D(M,N)\}_M=\{B\text{ c.e.}:0\in B,\ D(N,N)\cdot B\subseteq B\}$. Löh–Uschold show that every degree set is c.e. Composition with self-maps gives $D(N,N)\cdot D(M,N)\subseteq D(M,N)$ (**FixedTargetDegreeSetsAreClosedUnderSelfDegreesAndAreSubgroupsForTori**). So the right-hand family always contains the left.

**D1 (citations, read from the PDFs).** Peng, *Mapping degrees to the Heisenberg manifold and undecidability of three-manifold domination* (Hexagon 2612.03117), cites five notes of this repository as refs. [15]–[19]: undecidable extension between fixed three-manifolds; degree sets as value sets on homomorphism varieties; universal realization of degree sets; the fixed nine-dimensional target; degree sets for a fixed product of 2-spheres. Peng's Theorem 1.3 states, for $Y_e$ the circle bundle of Euler number $e\ge1$ over $T^2$ ($Y_1$ is the Heisenberg manifold), that $B=D(M,Y_e)$ for some closed 3-manifold $M$ iff $B$ is c.e. and $B=\{0\}\cup\{k^2t:k\in\mathbb Z,t\in B\}$, and that hyperbolic sources suffice. Ganz, *Computing bounds for p-adic closures of rational points* (Hexagon 2612.01545), says "The starting arguments were supplied in five MathProofs notes" (its ref. [9]) and cites four further notes ([23]–[26]).

**D2.** If $N$ is universal, then $\{0,1\}=D(M,N)$ for some $M$, so $D(N,N)\subseteq\{0,1\}$. It contains $1$ (the identity) and $0$ (a constant map), so $D(N,N)=\{0,1\}$. Conversely, a saturated $N$ with $D(N,N)=\{0,1\}$ is universal. In dimension 1 the only target is $S^1$, and $D(S^1,S^1)=\mathbb Z$. In dimension 2 every closed oriented surface has an orientation-reversing diffeomorphism, so $-1\in D(N,N)$. Neither dimension has a universal target.

**D3.** Let $N$ be a universal closed 3-manifold. It realizes an infinite degree set, so by Derbez–Sun–Wang (arXiv:1010.1638, Thm 1.2) every prime factor $R$ of $N$ has $|D(R,R)|=\infty$. If $N$ were prime, this would contradict $D(N,N)=\{0,1\}$ from D2. So $N=R_1\#\cdots\#R_s$ with $s\ge2$ and every $|D(R_i,R_i)|=\infty$, while $D(N,N)=\{0,1\}$. A finite self-degree set for such a sum is possible: Derbez–Sun–Wang note $|D(T^3\#T^3)|<\infty$. Peng's theorem says each $Y_e$ is saturated with monoid $D(Y_e,Y_e)=\{k^2\}$ (Sun–Wang–Wu–Zheng), so Peng's targets are the prime, square-saturated end of the ladder. Pinching gives degree-one maps $N\to R_i$, so $D(M,N)\subseteq\bigcap_i D(M,R_i)$ for every $M$. For a sum of Heisenberg-type factors $Y_{e_i}$, every degree set of $N$ is therefore contained in a square-closed c.e. set.

**D4 (ladder).** Dimensions 1, 2: no universal target (D2). Dimension 3: no prime universal target; Peng gives saturated prime targets with monoid of squares; the non-prime case is open. Dimension 7: a fixed target for all symmetric c.e. sets (**AllSymmetricMappingDegreeSetsInDimensionSeven**). Dimension 8: symmetric and one-signed sets (Ganz 2612.00860, Thm 10.15; **OneSignedComputablyEnumerableDegreeSets**). Dimensions 9 and 10: universal targets (**OneAsphericalNineManifoldRealizesAllMappingDegreeSets**, **EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet**). Dimension 13: a universal target with source groups constrained inside one integral matrix group (**UniversalMappingDegreesInsideOneIntegralMatrixGroup**).

## Open questions

1. The least $k_0$ in A1. Step 1 is ineffective. An effective stability version of Valiyaparampil's equality argument would give it, and a finite computation would then settle all $k$.
2. Does the exceptional pattern persist for other Füredi parameters $b=q^2+q+2$? Concretely: the period and the exceptional residues for $b=8$ ($q=2$) and $b=22$ ($q=4$).
3. Is there a universal closed 3-manifold target? By D3 it must be a connected sum of factors with infinite self-degree sets and trivial self-degree monoid. The first candidates are sums of distinct $Y_{e_i}$ and $T^3$-type factors.
4. Is every dimension $\ge 9$ universal? That is, does a universal target in dimension $n$ give one in dimension $n+1$? Products with $S^1$ fail, because they add self-degrees.
5. For mixed orders ($L=12$), is there an unbiased pair of a $BH(6,4)$ and a $BH(6,6)$?

## Credits

* T. Valiyaparampil, *Uniqueness at the First Mills Number on Fourteen Vertices*, Hexagon 2612.04153; *The first Mills number on fourteen vertices*, Project Lemma 001. C. Barker's covering C(69,21,2) (La Jolla Coverings Repository). W. H. Mills, *Covering designs I*. Z. Füredi's conjecture.
* A. Schumer, *Butson Hadamard matrices BH(106,6) and BH(118,6)*, Hexagon 2612.04056. F. Szöllősi's conjecture.
* *Fusion product on compactly supported cohomology of arc contact loci*, Hexagon 2612.04147. Budur–de Bobadilla–Lê–Nguyen (arc-Floer conjecture). Denef–Loeser (motivic zeta functions). I. Schur (denumerant asymptotics).
* X. Peng, Hexagon 2612.03117. D. Ganz, Hexagon 2612.01545 and 2612.00860. P. Derbez, H. Sun, S. Wang, arXiv:1010.1638. H. Sun, S. Wang, J. Wu, H. Zheng, *Self-mapping degrees of 3-manifolds*. C. Löh, M. Uschold.

## Files

* `mills14.cpp`: exact enumeration for Theorem A1. Run without arguments for the full residue table; run with `k0 budget maxExtras` for a single search. Integer and exact rational arithmetic only.
* `verify14.cpp`: independent direct check of the constructions for $28\le k\le 400$.
