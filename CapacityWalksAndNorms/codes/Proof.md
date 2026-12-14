# A square-root gap after any fixed prefix of the independence series

## 1. Result

For a finite simple graph $G$ let $a_j(G)=\alpha(G^{\boxtimes j})^{1/j}$ and $\Theta(G)=\sup_j a_j(G)$. An independent code is a set of words in which each pair has some position with distinct nonadjacent symbols. This is the independence condition in the strong power.

[Alon and Lubetzky, Question 5, §4](https://arxiv.org/pdf/cs/0608021#page=8) ask whether, for any fixed $k\ge2$, the largest of the first $k$ terms approximates $\Theta(G)$ within $n^{1/k+o(1)}$ on $n$ vertices. **The answer is negative.** The construction disproves this for every fixed $k\ge3$. It leaves $k=2$ undecided.

**Theorem.** Along a sequence of orders $n\to\infty$, there are connected graphs $G,H$ of order $n$, an integer $T=n^{o(1)}$ and lengths $k\to\infty$ such that
$$
 \alpha(G^{\boxtimes j})=\alpha(H^{\boxtimes j})=T^j\quad(1\le j\le k),
 \qquad \Theta(H)=T,\qquad \Theta(G)\ge n^{1/2-o(1)}.
$$
Both graphs can have diameter two. No specific growth rate for $k$ as a function of $n$ is asserted. The exponent in the capacity lower bound is not claimed optimal. This does not address the proposed linear or polynomial prefix lengths in Conjectures 3 and 4 of the same paper. Nor is it a large jump between two consecutive terms.

The construction uses a different low-rank certificate for each short selection of channels, as in the modular method of [Alon and Lubetzky on privileged users](https://arxiv.org/abs/math/0608083). The extra step is to transmit a large collection of independent messages by polynomial evaluations. Failure to distinguish a pair would produce a single polynomial whose values satisfy incompatible divisibility conditions. The proof uses the classical Subspace Theorem. Section 6 gives a separate elementary disproof of Question 5.

## 2. Divisibility at evaluation points

Let $D,k$ be positive integers and $m=D+k$. Label each $k$-subset $S$ of $[m]$ by a distinct fixed prime $p_S$. Choose
$$
 \frac{D}{D+1}<a<1,\qquad
 M_S=p_S^{\lceil a\log_{p_S} L\rceil}.
$$
Thus $L^a\le M_S\le p_SL^a$. For each fixed $C>0$, once the integer $L$ is sufficiently large, there is **no** nonzero integer polynomial $f$ of degree $<D$ and coefficient sup norm at most $CL$ satisfying
$$
 \text{for every }i\in[m]\text{ there exists }S\ni i\text{ with } M_S\mid f(i). \tag{1}
$$

**Proof.** Suppose otherwise along an unbounded sequence of $L$. Fix one witnessing assignment $i\mapsto S(i)$ independent of $L$ by taking a subsequence. The groups $I_S=\{i:S(i)=S\}$ have size at most $k$. Omitting any one group leaves at least $D$ distinct evaluations, which span the dual of the rational space of polynomials of degree $<D$ by interpolation.

Choose a rational linear subspace $V$ of smallest dimension $t$ containing examples for unbounded $L$. Here $1\le t\le D$. Express the polynomials by integral coordinate vectors $x$ in a fixed lattice basis of $V\cap\mathbb Z^D$, identifying polynomials with coefficient vectors. Then $\|x\|_\infty=O_V(L)$. On $V$, let $r_S$ be the rank over the rationals of the evaluation forms belonging to $I_S$. We have
$$
                         \sum_S r_S\ge t+1.
$$
Indeed some group has positive rank, and after omitting it the remaining forms still span $V^*$.

At $p_S$ take $r_S$ independent forms from that group and extend to a basis of the dual by coordinate forms. These forms have integer coefficients in the chosen lattice basis. At the real place take the coordinate forms. Write $\ell_{v,j}$ for the resulting $t$ forms at each place. The chosen evaluations have $p_S$-adic absolute value at most $M_S^{-1}$, with normalization $|p|_p=p^{-1}$. The other finite-place factors are at most one. Therefore
$$
 \prod_v\prod_{j=1}^t |\ell_{v,j}(x)|_v
 \le \|x\|_\infty^t L^{-a\sum r_S}
 \ll_V L^{t-a(t+1)}\le \|x\|_\infty^{-\epsilon}
$$
for sufficiently large $L$ after absorbing the fixed constant, for any $0<\epsilon<a(t+1)-t$. For $t=1$ this is impossible since the product on nonzero integers is bounded below by a positive constant by the product formula. For $t\ge2$ the $p$-adic Subspace Theorem of Schlickewei, in the integer form of [Bilu, Theorem 2.3](https://arxiv.org/pdf/0907.2098#page=4), places all such vectors in finitely many proper rational subspaces. One contains examples for unbounded $L$, contradicting minimality. This proves the claim.

## 3. Short codes

Fix positive integers $k,d$, put $D=2d-1$, $m=k+2d-1$, and fix an alphabet size $Q\ge2$. Set
$$
 B=1+(Q-1)\sum_{h=0}^{d-1}m^h .
$$
Form a graph $F$ as a disjoint union of $m$ channels. Each channel has all words in $\{0,\ldots,B-1\}^L$ as vertices. Distinct words $u,v$ of channel $i$ are adjacent if **at least one** $S\ni i$ satisfies
$$
                     M_S\mid R(u,v),\qquad
 R(u,v)=\sum_{\ell=1}^L(u_\ell-v_\ell)^2.
$$
Equality also satisfies all those congruences. The order is $N=mB^L$.

For every $S\ni i$ there is a fitting matrix in characteristic $p=p_S$. Specifically take the indicator of $M_S\mid R(u,v)$, including the diagonal. It vanishes on all distinct nonadjacent pairs. Its rank is at most
$$
                   R_S^*=\binom{L+2(M_S-1)}{2(M_S-1)}.
$$
To see this, put $M=M_S$. The indicator modulo $p$ is
$$
                       \binom{R(u,v)+M-1}{M-1}\pmod p.
$$
In fact, in the expansion of $(1+z)^{R+M-1}$ over $\mathbb F_p$ the factors $(1+z)^M=1+z^M$ can be suppressed for the coefficient of $z^{M-1}$. The remaining exponent modulo $M$ gives coefficient one exactly when $M\mid R$. Over the rationals the binomial expression is a polynomial of total degree at most $2(M-1)$ in $u$ for fixed $v$. Counting monomials bounds the rational matrix rank. All evaluated entries are integers, so reduction modulo $p$ cannot increase rank by the minor criterion. This argument requires no division by factorials in finite characteristic.

For $j\le k$ split a code into at most $m^j$ classes by channel sequence. Each class uses channels contained in a common $k$-set $S$, even with repetitions. Tensor the $j$ matrices over the same field. On that class of codewords the resulting submatrix is the identity because of the distinguishing position for each pair. Hence
$$
 \alpha(F^{\boxtimes j})\le (m\max_S R_S^*)^j=N^{o(1)}
 \qquad(1\le j\le k).
$$
Indeed $\log R_S^*=O(L^a\log L)=o(L)$ for fixed parameters. The same argument bounds the entire capacity of the union of **any** $k$ channels by $N^{o(1)}$, as all lengths in that union use the same prime.


## 4. A long code

A message is a sequence of $L$ polynomials $P_\ell(X)$ of degree $<d$ with coefficients in $\{0,\ldots,Q-1\}$. At position $i$ of a length-$m$ code send
$$
                  (P_1(i),\ldots,P_L(i))\quad\text{in channel }i.
$$
The alphabet bound holds by the definition of $B$. For two distinct messages $P,P'$ form
$$
                   f(X)=\sum_{\ell=1}^L(P_\ell(X)-P'_\ell(X))^2 .
$$
This polynomial is nonzero because at least one summand is a nonzero real square polynomial, with positive leading coefficient. It has degree $<D$, and each coefficient is bounded in magnitude by $Ld(Q-1)^2$. If the two codewords were equal or adjacent in the strong power, every position would satisfy (1). Section 2 excludes this for all sufficiently large $L$. Thus the code has size $Q^{dL}$ and
$$
 \Theta(F)\ \ge\ a_m(F)\ \ge\ Q^{dL/m},
 \qquad \liminf_{L\to\infty}\frac{\log\Theta(F)}{\log N}
             \ge\frac{d}{k+2d-1}\frac{\log Q}{\log B}.          \tag{2}
$$

For fixed $k,d$, the last logarithmic ratio tends to one as $Q\to\infty$. For fixed $k$, the first factor tends to $1/2$ as $d\to\infty$. In particular for any fixed $k\ge3$ one can first choose $d$ with $(k-2)d>k-1$, then choose $Q$ so that the right side is strictly greater than $1/k$, and finally let $L$ grow. This alone disproves Question 5.

## 5. Two exactly identical prefixes

Take
$$
 T=2+\sum_{r=1}^k\binom kr\alpha(F^{\boxtimes r})=N^{o(1)}.
$$
Let $G$ be the complete join of $F$ and an independent set of size $T$, so all cross edges are present. For $j\le k$ and a code in $G^{\boxtimes j}$, write $A(w)$ for the positions of a word $w$ taken from $F$. For each word $z$ entirely in the independent set, call $w$ compatible if it agrees with $z$ outside $A(w)$. Give each compatible word weight $T^{-|A(w)|}$.

At a fixed $z$, if $z$ itself occurs in the code, it is the only compatible word. Otherwise each compatible word has nonempty support $A(w)$. Those with fixed support $A$ number at most $\alpha(F^{\boxtimes |A|})$, since the remaining coordinates are fixed. The total weight is at most $\sum_{r=1}^j\binom jr\alpha(F^{\boxtimes r})/T<1$. Summing over $z$ counts each codeword with weight one. The code bound is $T^j$, attained by all pure independent-set words. The long code of Section 4 remains valid by inclusion.

Set $n=N+T$ and let $H$ be a disjoint union of $T$ nonempty cliques on $n-1$ vertices with one extra universal vertex added. It has an independent set of size $T$ and a partition into $T$ cliques, by adding the extra vertex to any clique. This gives $\alpha(H^{\boxtimes j})=T^j$ at every length. Both graphs have diameter two. Since $\log n\sim\log N$, the lower exponent in (2) is unchanged.

To obtain the theorem take $k$ increasing, choose $d$ then $Q$ for each $k$ to give exponent greater than $1/2-1/k$, and take $L$ sufficiently large for that fixed choice, with $n$ strictly increasing, $\log_n T<1/k$ and $\log_n\Theta(G)>1/2-2/k$. This diagonal argument uses no uniformity in the Subspace Theorem.

## 6. Independent elementary disproof for $k=5$

The following variant dispenses with approximation theorems in Diophantine geometry. Use $k=5$, $d=2$, $m=8$ and $Q=2^{16}$. Thus $B=1+9(Q-1)<2^{20}$ and $2\log Q/(8\log B)>1/5$. Replace the moduli by distinct primes selected uniformly without replacement from $[L^{9/10},2L^{9/10}]$, one per five-set. The rank proof is unchanged.

For fixed distinct messages the difference polynomial is a nonzero sum of squares of linear polynomials. Hence it has at most one distinct real zero. All eight values are nonnegative and at most $CL$ for fixed $C$. A nonzero such value can have at most one prime divisor in our interval for large $L$. Suppose a witnessing assignment as in (1) exists.

* If a group has at least three points, its prime divides every coefficient by interpolation modulo that prime. At least three points lie outside this group. Each outside value would be divisible by two distinct primes, forcing it to be zero, impossible.
* Otherwise at least seven nonzero values are covered by groups of size at most two. At least four distinct groups must each use a prescribed prime. There are $\gg L^{9/10}/\log L$ primes available by the prime number theorem, so for each fixed polynomial and assignment this has probability $O(L^{-36/10}(\log L)^4)$.

There are only $O(L^3)$ possible coefficient triples and a constant number of assignments. The union bound tends to zero. Thus suitable primes exist for every sufficiently large $L$, giving the same strict violation at $k=5$. This argument controls all pairs simultaneously by enumerating the possible polynomials, without a union bound over exponentially many messages.

## Scope and checks

The bound $1/2-o(1)$ in the theorem is a lower bound on a separation exponent. It does not settle the largest possible gap between one-shot independence and capacity, or decide whether capacity is computable. The examples concern graphs of increasing order. The first $k$ observations do not determine capacity well even when they are exact and all equal after taking roots.

[Check.py](Check.py) checks the modular rank identity, the polynomial encoding, the deletion and rank conditions, the finite counting step in the elementary proof, and the exact-prefix construction on a small graph. These checks are independent diagnostics. The proofs above supply the asymptotic claims.
