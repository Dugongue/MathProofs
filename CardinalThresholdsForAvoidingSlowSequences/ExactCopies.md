# Exact copies of slow sequences and the cofinality of the null ideal

We prove that the threshold for exact dilates centred at a prescribed point, in sets of density one there, is exactly $\operatorname{cof}(\mathcal N)$ (Theorem D), and that the threshold $\kappa_1$ for exact affine copies satisfies $\max\{\mathfrak d,\operatorname{cov}(\mathcal N)\}\le\kappa_1\le\operatorname{cof}(\mathcal N)$ (Theorem C). Consequently $\kappa_1$ can be strictly larger than the near-affine threshold $\mathfrak d$ of [Near-affine copies](NearAffineCopies.md).

Notation is as in [Near-affine copies](NearAffineCopies.md): $\mathcal S$ is the set of slow sequences, $\mathcal L$ the set of null sequences with $\liminf a_{n+1}/a_n>0$, $\kappa_C$ the thresholds, and $\widehat{\mathcal D}$, $N_g$ the fixed dominating family and its block function. We put $L_k=(2^{-k-1},2^{-k}]$ for $k\ge0$.

## 1. Cardinal characteristics and slaloms

$\mathcal N$ is the ideal of Lebesgue-null subsets of $\mathbb R$. $\operatorname{cov}(\mathcal N)$ is the least number of null sets covering $\mathbb R$, and $\operatorname{cof}(\mathcal N)$ the least size of a family of null sets such that every null set is contained in one of them. A set $X\subset\mathbb R$ has *strong measure zero* if for every sequence $\epsilon_n>0$ there are intervals $J_n$ with $|J_n|\le\epsilon_n$ and $X\subset\bigcup_nJ_n$; $\operatorname{non}(\mathcal{SN})$ is the least size of a set of reals without strong measure zero. Countable sets have strong measure zero, so $\operatorname{non}(\mathcal{SN})\ge\aleph_1$. From Cichoń's diagram we use $\mathfrak d\le\operatorname{cof}(\mathcal N)$ and $\operatorname{cov}(\mathcal N)\le\operatorname{cof}(\mathcal N)$ (see Bartoszyński and Judah, *Set Theory: On the Structure of the Real Line*, A K Peters 1995, Chapter 2).

Let $I$ be a countable index set and $h:I\to\{1,2,\dots\}$ a function with $\{i:h(i)\le M\}$ finite for every $M$. An *$h$-slalom* with values in a countable set $Y$ is a map $S$ on $I$ with $S(i)\subset Y$ and $|S(i)|\le h(i)$. It *captures* $f:I\to Y$ if $f(i)\in S(i)$ for all but finitely many $i$.

**Theorem 1.1 (Bartoszyński).** $\operatorname{cof}(\mathcal N)$ is the least size of a family of slaloms $S$ on $\{1,2,\dots\}$ with $|S(n)|\le n$ that captures every $f:\{1,2,\dots\}\to\mathbb N$.

See T. Bartoszyński, *Combinatorial aspects of measure and category*, Fund. Math. 127 (1987) 225–239; Bartoszyński and Judah, op. cit., Section 2.3; and A. Blass, *Combinatorial cardinal characteristics of the continuum*, in Handbook of Set Theory, Springer 2010, Section 5.

**Lemma 1.2.** For every $I$, $h$ and $Y$ as above, $\operatorname{cof}(\mathcal N)$ is the least size of a family of $h$-slaloms with values in $Y$ capturing every $f:I\to Y$.

*Proof.* Enumerating $I$ and $Y$ we may assume $I=\{1,2,\dots\}$, $Y=\mathbb N$ and $h(n)\to\infty$. For such $h$ let $\mu(h)$ be the least size in question; Theorem 1.1 says $\mu(\mathrm{id})=\operatorname{cof}(\mathcal N)$. It suffices to show $\mu(h)\le\mu(h')$ for all $h,h'\to\infty$. Choose $1=g(1)<g(2)<\dots$ with $h(i)\ge h'(j)$ for all $i\ge g(j)$. Code $f$ by $f^*(j)=f|_{[g(j),g(j+1))}$, a function into the countable set of finite sequences. Take a family of size $\mu(h')$ of $h'$-slaloms with values in finite sequences capturing every $f^*$. For each member $S^*$ define $S(i)=\{\sigma(i-g(j)):\sigma\in S^*(j)\}$ for $g(j)\le i<g(j+1)$. Then $|S(i)|\le h'(j)\le h(i)$, and if $S^*$ captures $f^*$, then $S$ captures $f$. ∎

## 2. The density-one threshold

Let $\mathfrak D$ be the family of measurable $E\subset(0,\infty)$ with $|E\cap(0,r)|/r\to1$ as $r\downarrow0$. Let $\kappa_0$ be the least size of a family $F\subset\mathcal S$ such that every $E\in\mathfrak D$ contains a dilate $sa$ $(s>0)$ of some $a\in F$.

Every $E\in\mathfrak D$ contains a slow sequence (Lemma 1.1 of [Near-affine copies](NearAffineCopies.md) at the point $0$), so $\kappa_0\le2^{\aleph_0}$.

**Theorem D.** $\kappa_0=\operatorname{cof}(\mathcal N)$. Moreover, if $F\subset\mathcal S$ and $|F|<\operatorname{cof}(\mathcal N)$, then some $E\in\mathfrak D$ contains no dilate of any tail of any member of $F$.

### 2.1 Upper bound

Let $\mathcal A$ be the countable algebra of finite unions of intervals with rational endpoints (of all types, including single rational points and $\emptyset$). For $g\in\widehat{\mathcal D}$ put $h_g(k,n)=2^{\,n+N_g(k)}$ on $\mathbb N\times\mathbb N$; for each $M$ only finitely many $(k,n)$ have $h_g(k,n)\le M$. By Lemma 1.2 there is a family $\mathcal C_g$ of $h_g$-slaloms with values in $\mathcal A$, of size at most $\operatorname{cof}(\mathcal N)$, capturing every $f:\mathbb N\times\mathbb N\to\mathcal A$. For $S\in\mathcal C_g$ let
$$Q_{g,S}=(0,1]\setminus\bigcup_{k,n}\ \bigcup\big\{A\cap L_k:\ A\in S(k,n),\ |A\cap L_k|\le8^{-n-N_g(k)}|L_k|\big\}.$$
The part of $L_k$ removed has relative measure at most $\sum_n2^{n+N_g(k)}8^{-n-N_g(k)}\le2\cdot4^{-N_g(k)}\to0$. Summing over the $L_{k'}$ with $k'\ge k$ shows $Q_{g,S}\in\mathfrak D$. Fix a slow sequence $a^{g,S}\subset Q_{g,S}$, and let $F$ be the set of all tails of all $a^{g,S}$. Then $|F|\le\mathfrak d\cdot\operatorname{cof}(\mathcal N)\cdot\aleph_0=\operatorname{cof}(\mathcal N)$.

Let $E\in\mathfrak D$. Then $|L_k\setminus E|/|L_k|\to0$. Choose $G$ strictly increasing with $|L_k\setminus E|<8^{-N}|L_k|$ for all $k\ge G(N)$, and $g\in\widehat{\mathcal D}$ with $g(N-1)\ge G(N)$ for all large $N$. Then $|L_k\setminus E|<8^{-N_g(k)}|L_k|$ for all large $k$, since $k\ge g(N_g(k)-1)$.

For such $k$ choose an open $O_k\supset L_k\setminus E$ with $|O_k|<8^{-N_g(k)}|L_k|$, write $O_k=\bigcup_iJ_i$ with open intervals $J_i$ with rational endpoints, and choose $i_0<i_1<\dots$ with $|O_k\setminus\bigcup_{i\le i_n}J_i|\le8^{-(n+1)-N_g(k)}|L_k|$. Put $f(k,0)=\bigcup_{i\le i_0}J_i$ and $f(k,n)=\bigcup_{i\le i_n}J_i\setminus\bigcup_{i\le i_{n-1}}J_i$ for $n\ge1$. Then $f(k,n)\in\mathcal A$, $|f(k,n)|\le8^{-n-N_g(k)}|L_k|$ and $\bigcup_nf(k,n)=O_k$. For the remaining $k$ put $f(k,n)=\emptyset$.

Some $S\in\mathcal C_g$ captures $f$, so there is $k_1$ with $f(k,n)\in S(k,n)$ for all $k\ge k_1$ and all $n$. For these $k$ the set $f(k,n)\cap L_k$ is removed in the definition of $Q_{g,S}$, so $Q_{g,S}\cap L_k\subset L_k\setminus O_k\subset E$. Hence a tail of $a^{g,S}$, which belongs to $F$, is contained in $E$. So $\kappa_0\le\operatorname{cof}(\mathcal N)$. ∎

### 2.2 The bound $\kappa_0\ge\mathfrak d$

Let $F\subset\mathcal S$ with $|F|<\mathfrak d$, and take $m$ and the gap functions $g_a$ from §2 of [Near-affine copies](NearAffineCopies.md), so that $m$ is strictly increasing and $m(i)\ge g_a(i)$ for infinitely many $i$, for every $a\in F$. Let $p_i=2^{-m(i)}$ and
$$E=(0,\infty)\setminus\bigcup_{i\ge1}\big(p_i,(1+2^{-i})p_i\big).$$
For $r>0$ let $i$ be least with $p_i<r$. The part of $(0,r)$ missing from $E$ has measure at most $\sum_{l\ge i}2^{-l}p_l\le2^{1-i}p_i<2^{1-i}r$, and $i\to\infty$ as $r\to0$; so $E\in\mathfrak D$.

Suppose $E$ contains $s\cdot(a_n)_{n\ge n_0}$ with $a\in F$, $s>0$. Take $i$ large with $m(i)\ge g_a(i)$ and the last $n\ge n_0$ with $sa_n\ge(1+2^{-i})p_i$. Then $sa_{n+1}<(1+2^{-i})p_i$, and as $sa_{n+1}$ is not in the removed interval, $sa_{n+1}\le p_i$. For $i$ large, $n$ is large, so $a_n\le2a_{n+1}\le2p_i/s$ and
$$\frac{a_n-a_{n+1}}{a_n}\ge\frac{2^{-i}p_i}{2p_i}\ge4^{-i},$$
while $a_n\le2p_i/s\le2^{i-g_a(i)}$ for $i$ large. This contradicts the definition of $g_a(i)$. ∎

### 2.3 A hashing lemma

For $j\ge1$ let $C_j=\{q/(4j):q\in\mathbb Z,\ -4j\le q<8j\}$, a set of $12j$ numbers in $[-1,2)$.

**Lemma 2.1.** Let $j,b\ge1$ and $M\in\mathbb N$. There are a finite interval of integers $J$ with $\min J\ge M$ and functions $c_v:J\to C_j$ $(0\le v<b)$ with the following property. Put $H^v=\bigcup_{k\in J}\big(k+c_v(k),\,k+c_v(k)+1/j\big)$. If $A\subset\mathbb R$ meets every open interval $(y,y+\frac12)$ with $y\ge\min J-j$, then at most $j$ indices $v<b$ satisfy
$$(A+\sigma)\cap H^v=\emptyset\quad\text{for some }\sigma\in[-j,j). \tag{2.1}$$

*Proof.* Let the values $c_v(k)$ be independent and uniform on $C_j$. A *datum* consists of distinct $v_0,\dots,v_j<b$, integers $n_0,\dots,n_j\in[-j,j)$ and integers $q_0,\dots,q_j\in\{0,\dots,4j-1\}$. Call $\varkappa\in\mathbb Z$ *good* for a datum if $\varkappa+n_i\in J$ and $c_{v_i}(\varkappa+n_i)=(2i+q_i-1)/(4j)$ for $0\le i\le j$; these values lie in $C_j$ because $-1\le2i+q_i-1\le6j-2$. If $[\varkappa-j,\varkappa+j]\subset J$, then $\varkappa$ is good with probability $(12j)^{-j-1}$, as the $v_i$ are distinct, and for values of $\varkappa$ differing by multiples of $2j+1$ these events are independent. There are at most $b^{j+1}(2j)^{j+1}(4j)^{j+1}$ data. So if $|J|$ is large enough, then with positive probability every datum has a good $\varkappa$; fix such $c_v$.

Suppose (2.1) holds for distinct $v_0,\dots,v_j$ with $\sigma_0,\dots,\sigma_j$. Put $n_i=\lfloor\sigma_i\rfloor$, $\vartheta_i=\sigma_i-n_i\in[0,1)$, $q_i=\lfloor4j\vartheta_i\rfloor$, and let $\varkappa$ be good for this datum. The set $H^{v_i}-\sigma_i$ contains the interval $(\varkappa+z_i,\varkappa+z_i+1/j)$ with
$$z_i=c_{v_i}(\varkappa+n_i)-\vartheta_i=\frac{2i-1}{4j}+\Big(\frac{q_i}{4j}-\vartheta_i\Big)\in\Big(\frac{i-1}{2j},\ \frac{i}{2j}-\frac1{4j}\Big],$$
so it contains $[\varkappa+\frac i{2j},\varkappa+\frac{i+1}{2j}]$. These intervals for $0\le i\le j$ cover $[\varkappa,\varkappa+\frac12]$. But $A$ is disjoint from every $H^{v_i}-\sigma_i$, so $A\cap(\varkappa,\varkappa+\frac12)=\emptyset$, although $\varkappa\ge\min J+j$. This contradiction proves the lemma. ∎

### 2.4 Lower bound $\kappa_0\ge\operatorname{cof}(\mathcal N)$

Let $F\subset\mathcal S$ be such that every $E\in\mathfrak D$ contains a dilate of a member of $F$, and let $\lambda=|F|$. By §2.2, $\lambda\ge\mathfrak d$; in particular $\lambda$ is infinite.

Let $b\in\mathbb N^{\{1,2,\dots\}}$ with $b(j)\ge1$. Using Lemma 2.1 choose successively, for $j=1,2,\dots$, intervals $J_j$ and functions $c^j_v$ $(v<b(j))$ with $\min J_j\ge\max J_{j-1}+4j+4$, and let $H^v_j$ be the corresponding sets. For $u\in\prod_jb(j)$ (that is, $u(j)<b(j)$ for all $j$) put
$$E_u=\Big\{z>0:\ \log_2(1/z)\notin\bigcup_jH_j^{u(j)}\Big\}.$$
Each component interval of $H^v_j$ has length $1/j$ and lies in $(k-1,k+3)$ for some $k\in J_j$. By the separation of the $J_j$, each interval $[k,k+1]$ meets at most $4$ such components, all with the same $j$, and this $j$ tends to $\infty$ with $k$. The map $z\mapsto\log_2(1/z)$ sends $L_k$ onto $[k,k+1)$ with derivative of absolute value at least $2^k/\ln2$. So $|L_k\setminus E_u|\le4\ln2\cdot2^{-k}/j$, the relative measure of $L_k\setminus E_u$ tends to $0$, and $E_u\in\mathfrak D$.

For $a\in F$ let $A=\{\log_2(1/a_n)\}$. Since $a$ is slow, consecutive points of $A$ eventually differ by less than $\frac12$, and $A$ is unbounded above; so there is $j_a\ge2$ such that $A$ meets $(y,y+\frac12)$ for every $y\ge\min J_{j_a}-j_a$. For $j\ge j_a$ let
$$S_a(j)=\{v<b(j):\ (A+\sigma)\cap H^v_j=\emptyset\text{ for some }\sigma\in[-j,j)\},$$
and $S_a(j)=\emptyset$ for $j<j_a$. Since $\min J_j-j$ is increasing in $j$, Lemma 2.1 gives $|S_a(j)|\le j$.

Every $u\in\prod_jb(j)$ is captured by some $S_a$: $E_u$ contains $sa$ for some $a\in F$ and $s>0$. With $\sigma=\log_2(1/s)$ this says $(A+\sigma)\cap H^{u(j)}_j=\emptyset$ for all $j$, so $u(j)\in S_a(j)$ for all $j\ge j_a$ with $|\sigma|<j$.

Now let $b$ range over a dominating family of size $\mathfrak d$ (made positive). For every $f\in\mathbb N^{\{1,2,\dots\}}$ there is such a $b$ with $f(j)<b(j)$ for all large $j$; then $f$ agrees for large $j$ with an element of $\prod_jb(j)$ and is captured by some $S_a$ (built from this $b$). This gives a family of at most $\mathfrak d\cdot\lambda=\lambda$ slaloms of width $j$ capturing every function. By Theorem 1.1, $\operatorname{cof}(\mathcal N)\le\lambda$. ∎

*The tail version.* If $F\subset\mathcal S$ and $|F|<\operatorname{cof}(\mathcal N)$, let $F'$ be the set of all tails of members of $F$. Since $\operatorname{cof}(\mathcal N)$ is uncountable, $|F'|<\operatorname{cof}(\mathcal N)$, and $F'\subset\mathcal S$. By what was just proved, some $E\in\mathfrak D$ contains no dilate of any member of $F'$. This completes the proof of Theorem D. ∎

## 3. Exact affine copies

**Theorem C.** $\max\{\mathfrak d,\operatorname{cov}(\mathcal N)\}\le\kappa_1\le\operatorname{cof}(\mathcal N)$. Moreover, if $F\subset\mathcal L$ and $|F|<\operatorname{cov}(\mathcal N)$ or $|F|<\operatorname{non}(\mathcal{SN})$, then for every $\eta>0$ some compact $E\subset[0,1]$ with $|E|>1-\eta$ contains no affine copy of any tail of any member of $F$.

*Upper bound.* Let $F$ be the family of §2.1. If $E$ has positive measure and $x$ is a density point of $E$, then $(E-x)\cap(0,\infty)\in\mathfrak D$, so it contains $sa$ with $a\in F$, $s>0$, and $x+sa\subset E$. So $\kappa_1\le|F|\le\operatorname{cof}(\mathcal N)$.

*The bound $\kappa_1\ge\mathfrak d$* is Theorem A of [Near-affine copies](NearAffineCopies.md).

*Fewer than $\operatorname{cov}(\mathcal N)$ sequences.* The random set $\mathbf E$ of Theorem 2.5 of [A random avoiding set](RandomAvoidingSet.md) is a function on the probability space $X=\prod_{j,l}\prod_{c\in\Omega_j}(0,Q^{(j,l)}_c)$ with normalised product Lebesgue measure. This is a standard atomless probability space, so it is isomorphic modulo null sets to $[0,1]$ with Lebesgue measure, and fewer than $\operatorname{cov}(\mathcal N)$ null subsets of $X$ do not cover $X$. Let $F\subset\mathcal L$ with $|F|<\operatorname{cov}(\mathcal N)$. For $a\in F$ let $X_a$ be the set of points of $X$ for which $\mathbf E$ contains an affine copy of a tail of $a$; it is null by Theorem 2.5. A point outside $\bigcup_{a\in F}X_a$ gives a compact set of measure $>1-\eta$ that avoids all tails of all $a\in F$. Taking $F\subset\mathcal S$ gives $\kappa_1\ge\operatorname{cov}(\mathcal N)$.

*Fewer than $\operatorname{non}(\mathcal{SN})$ sequences.* Use the construction of §3 of [A random avoiding set](RandomAvoidingSet.md), but with $\theta_j=\frac14$ for all $j$. For stage $j$ let $[k_0,k_1]$ be the range of $k$ given by Proposition 2.2 (it is the same for $l=0,-1$), and let $\mathcal P_j$ be the compact space of pairs $(P^0,P^{-1})$ with $P^l=(p_k)\in\prod_{k_0\le k\le k_1}I^{(j)}_k$. For each $P\in\mathcal P_j$ there are vectors $R^{(0)},R^{(-1)}$ such that (2.2) holds for $(R^{(l)},P^l)$, $l=0,-1$, because each fails with probability at most $\frac14$. For fixed $R^{(l)}$ the set of $P$ for which this holds is open (Proposition 2.2). By compactness there is a finite list of pairs of vectors, indexed by $v<b(j)$, such that every $P\in\mathcal P_j$ is served by one of them. Let $\Delta^v_j=\Delta_{j,0}\cup\Delta_{j,-1}$ be the deleted set formed from the $v$-th pair as in Theorem 2.5 (with the phases chosen as there). It is relatively open in $[0,1]$ with $|\Delta_j^v|<8\tau_j$.

Since $\operatorname{non}(\mathcal{SN})$ is uncountable, replacing $F$ by the set of all tails of its members keeps $|F|<\operatorname{non}(\mathcal{SN})$; so it suffices to avoid affine copies of the members themselves. For $a\in F$ and all large $j$ let $P\in\mathcal P_j$ consist of terms $p_k=\Lambda_j^{\,l}a_n\in I_k^{(j)}$ chosen as in the proof of Theorem 2.5, and let $u_a(j)$ be an index $v$ that serves $P$; for the remaining $j$ let $u_a(j)=0$. The last paragraph of the proof of Theorem 2.5 needs only one $j$, large in terms of $a$ and $s$, for which (2.2) holds for both $l$. Hence:
$$\text{if }v\in\textstyle\prod_jb(j)\text{ and }v(j)=u_a(j)\text{ for infinitely many }j,\text{ then }[0,1]\setminus\bigcup_j\Delta_j^{v(j)}\text{ contains no affine copy of }a. \tag{3.1}$$

It remains to find one $v$ with $v(j)=u_a(j)$ for infinitely many $j$, for all $a\in F$ simultaneously. Choose $d_j$ with $2^{d_j}\ge b(j)$ and map $\prod_jb(j)$ into $2^{\mathbb N}$ by concatenating binary codes of length $d_j$ of the values $u(j)$. Let $Y$ be the image of $\{u_a:a\in F\}$; then $|Y|<\operatorname{non}(\mathcal{SN})$.

*Claim: for every $f:\mathbb N\to\mathbb N$ there are binary words $\sigma_n$ of length $f(n)$ such that every element of $Y$ extends some $\sigma_n$.* Let $\beta:2^{\mathbb N}\to[0,1]$, $\beta(y)=\sum_iy(i)2^{-i-1}$. Then $|\beta(Y)|<\operatorname{non}(\mathcal{SN})$, so $\beta(Y)$ has strong measure zero. Put $L_n=\max(f(2n),f(2n+1))$ and cover $\beta(Y)$ by intervals $J_n$ with $|J_n|<2^{-L_n}$. The image under $\beta$ of the set of sequences extending a word of length $L$ is a closed dyadic interval of length $2^{-L}$, and an interval of length $<2^{-L}$ meets at most two such closed intervals. So $\beta^{-1}(J_n)$ is contained in the set of sequences extending one of two words $\tau_n,\tau'_n$ of length $L_n$. Let $\sigma_{2n},\sigma_{2n+1}$ be the initial segments of $\tau_n,\tau'_n$ of lengths $f(2n),f(2n+1)$. This proves the claim.

Partition $\{1,2,\dots\}$ into infinitely many infinite sets $B_1,B_2,\dots$. For each $i$, the claim (applied along an enumeration of $B_i$) gives words $\pi_j$ $(j\in B_i)$ of length $d_1+\dots+d_j$ such that each element of $Y$ extends some $\pi_j$ with $j\in B_i$. Let $v(j)$ be the value coded by the last $d_j$ digits of $\pi_j$, and $v(j)=0$ if these digits code no value below $b(j)$. Then for each $a\in F$ and each $i$ there is $j\in B_i$ with $v(j)=u_a(j)$, so $v(j)=u_a(j)$ for infinitely many $j$. By (3.1) the compact set $[0,1]\setminus\bigcup_j\Delta_j^{v(j)}$, of measure $>1-\sum_j8\tau_j=1-\eta/2$, avoids all $a\in F$. ∎

**Remark 3.1.** By a theorem of Fremlin and Miller (D. H. Fremlin and A. W. Miller, *On some properties of Hurewicz, Menger and Rothberger*, Fund. Math. 129 (1988) 17–33), $\operatorname{non}(\mathcal{SN})=\operatorname{cov}(\mathcal M)$, which is at most $\mathfrak d$. So for slow sequences the $\operatorname{non}(\mathcal{SN})$ part of Theorem C adds nothing to $\kappa_1\ge\mathfrak d$. It does add information for families in $\mathcal L$, such as families of geometric sequences, to which Theorem A does not apply.

## 4. Consequences for the size of the thresholds

The following facts about forcing models are standard; see Bartoszyński and Judah, op. cit., Chapter 7, or Blass, op. cit., Section 11.

1. **$\kappa_1$ can exceed the near-affine threshold.** Add $\aleph_2$ random reals to a model of CH. In the extension $\mathfrak d=\aleph_1$ and $\operatorname{cov}(\mathcal N)=\aleph_2=2^{\aleph_0}$. By Theorems A and C, $\kappa_C=\aleph_1$ for every $C>1$, while $\kappa_1=\aleph_2$. So there are $\aleph_1$ slow sequences such that every set of positive measure contains a copy of one of them of distortion at most $1.000001$, yet any $\aleph_1$ slow sequences are avoided, as exact affine copies, by one compact set.
2. Under CH, or under Martin's axiom, $\mathfrak d=\operatorname{cof}(\mathcal N)=2^{\aleph_0}$, so all thresholds equal $2^{\aleph_0}$.
3. **Independence.** The statement "some $\aleph_1$ slow sequences cannot be avoided together by exact affine copies" is independent of ZFC together with $\neg$CH. Under Martin's axiom with $\neg$CH it fails, since $\kappa_1\ge\mathfrak d=2^{\aleph_0}>\aleph_1$. In the Sacks model $\operatorname{cof}(\mathcal N)=\aleph_1<2^{\aleph_0}$, so $\kappa_1=\kappa_0=\aleph_1$ and it holds.
