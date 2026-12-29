# Primitive angular products and a bound of 55/97 for noncyclic planar orders

Write $v(n)=n^2+n+1$. An abelian planar difference set of order $n\ge2$ consists of $n+1$ points in a finite abelian group of order $v(n)$, representing every nonzero difference once. Its numerical multipliers are the scalar units modulo the group exponent carrying it to a translate.

**Theorem.** The number of orders $n\le X$ admitting such a set with noncyclic numerical multiplier group is
$$
 O_\epsilon(X^{55/97+\epsilon})
$$
for every $\epsilon>0$.

This strengthens the [four-sevenths bound](../FourSeventhsPlanar/FourSevenths.md) on [ProofAtlas 441](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The prime-power question remains open. The main new device is to choose one prime above every split rational prime before taking high angular moments. This keeps multiplicities at divisor size at every fixed moment order. For seven factors we group the six longest intervals into two balanced triples, so a sixth derivative bound can be used even on the shortest interval.

## 1. The threshold

Use the setup and estimates of [the four-sevenths argument, Section 1](../FourSeventhsPlanar/FourSevenths.md), based on [Five Eisenstein angles](../FiveEisensteinAngles/PlanarAngles.md) and [Cinna Davis and OpenAI, Numerical multipliers of abelian planar difference sets](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/). We now also use their [Sylow-three count](https://itsdavis.com/solved-conjectures/results/abelian-planar-difference-sets/counting/) $O(Y^{1/3}\log Y)$ for orders at most $Y$ admitting a noncyclic numerical Sylow three-subgroup. Call a fixed plane of order at least two bad if it has such a subgroup, good otherwise.

On $X\le n<2X$ put $N=\sqrt{v(n)}$ and measure exponents in units of $1/97$. Write $Z=X^{1/97}$, so an exponent $a$ means size comparable to $Z^a$. The exact exponents below use base $N^{1/97}$, comparable to $Z$ by fixed constants. The target exponent is $55$. An upper bound at cost $a$ allows $Z^{a+o(1)}$, absorbing dyadic and divisor losses.

The line fixed groups from a rank-two elementary abelian multiplier group have plane orders $m_i$, with
$$
 v(n)=b\prod_{i=1}^k h_i,\qquad
 v(m_i)=b h_i,\qquad
 h_1>\cdots>h_k>1,\quad k\ge3,
$$
where the $h_i$ are pairwise coprime and each has a prime factor not dividing $b$. Also $b=v(d)$, $b/3\le m_i\le\sqrt n$. Write
$$
 B=97\log_N b,\qquad A_i=97\log_N h_i,\qquad r_i=(B+A_i)/2 .
$$
Then $B+\sum_i A_i=194$ and $m_i\asymp Z^{r_i}$.

A subproduct $b\prod_{i\in J}h_i$ of exponent $a$ in $[84,110]$ suffices, since the subproduct count and the root count cost $a/2+\max(97-a,0)\le55$. Exclude all such subproducts. Then $B+A_i<84$ since the individual norms are $O(N)$.

Suppose $A_1+A_2\ge110$. Then $A_2>26$. If the first two planes are good, choosing the complementary subproduct and $b$ costs at most $42$, and the two-factor divisor estimate finishes. If the first is bad, choosing $m_1$ and counting roots of $v$ modulo $v(m_1)$ costs $97-5r_1/3\le97-5\cdot110/12<55$. If the first is good but the second is bad, choose the complementary subproduct with $b$, then $m_2$, and use the one-good-factor estimate. This costs
$$
 (194-A_1-A_2-B)/2+(A_2+B)/6
 \le97-5(A_1+A_2)/12<55 .
$$

We may therefore take $A_1+A_2<84$ by complementary exclusion. If $B+A_1+A_2>110$ then $B>26$. Choosing $b$, $m_1$ with $b\mid v(m_1)$ and then $n$ by the root count costs
$$
 B/2+r_1-B+97-A_1-B
 \le97-110/4-3B/4<55.
$$
Hence $B+A_1+A_2<84$.

## 2. Five, six or seven

An index is large if $A_i\ge26$. Starting with $b h_1h_2$, multiplying in all remaining small factors keeps the exponent below $84$ since no step can cross the excluded interval. The remaining large factors have exponent at most $A_2<42$, so at least three more are needed. Since $8\cdot26>194$, the number $l$ of large factors is five, six or seven. Put $U=\sum_{i>l} A_i$. Thus
$$
 B+U+A_1+A_2<84,\qquad A_3+\cdots+A_l>110.
\tag{1}
$$
Any subproduct of exponent less than $84$ involving only large indices stays below $84$ when the small factors are included.

**Five.** Now $A_2>110/3$, $B+U<32/3$, and
$$
 A_5>194-2\cdot84+B+U=26+B+U.
$$
Any triple of large indices with $b$ has exponent greater than $110$. If one of the five planes is bad, choose that order $m_i$, a divisor $b$ of its norm and the two smallest other large orders $m_j,m_k$ subject to divisibility of the norms by $b$. The triple leaves only a divisor loss for $n$. Even using the weaker square-root bound on bad orders, the cost is at most
$$
 r_i/2+r_j+r_k-2B\le\tfrac12\sum_{u=1}^5 r_u-2B
 \le97/2 .
$$

**Six.** Either all triples of large indices with $b$ have exponent above $110$, or at least one has exponent below $84$. In the first case two disjoint triples give $194+B-U>220$, hence $B>26$. Choose $b$ and the three smallest large orders, with their norm congruences modulo $b$. The cost is at most
$$
 B/2+\sum_{i=4}^6 (A_i-B)/2\le (194-B)/4-B<55 .
$$
In the second case some low triple excludes index one, by taking the smallest three. All triples excluding index one are low, since one can pass between them by single replacements, each changing the exponent by at most $A_2-A_6<16$. Thus
$$
 B+U+A_2+A_3+A_4<84,\qquad B+U<6,\qquad B+A_2<32 .
$$
Every triple containing index one is high by complementation of a low triple with the small factors included. We have $r_1<29$ and $r_i<16$ for $2\le i\le6$. If any of these planes is bad, choose a high triple containing it, specifying the bad order and a divisor $b$ of its norm first. Even at square-root cost on the bad order this costs at most $\max(29/2+32,29+16+8)<55$.

**Seven.** Every large triple with $b$ is low since the other four factors have exponent at least $104$ together. Hence $B+U+A_1+A_2+A_3<84$. Averaging over all triples gives $B+U<3/2$. Also $A_2+A_3\ge(194-B-U-A_1)/3$, so $B+U+A_1<29$. Every four large factors with $b$ have exponent greater than $110$ by exclusion. A bad large plane now allows selection of four orders including it at cost at most $3.5\cdot14.5<55$, taking $b$ among the divisors of the bad norm.

## 3. Rigidity and moment bounds

All large planes left to count are good. Put $\omega=(-1+i\sqrt3)/2$. For each large index, $m_i-\xi_i$ divides $n-\omega$ for a choice $\xi_i=\omega$ or $\bar\omega$. As in the [four-sevenths proof, Section 3](../FourSeventhsPlanar/FourSevenths.md), pairwise norm gcds give an Eisenstein integer $z$ with
$$
 z\prod_{i=1}^l(m_i-\xi_i)=b^{l-1}(n-\omega),\qquad
 |z|^2=b^{l-1}\prod_{i>l}h_i.
$$
The bounds just obtained give
$$
 A_l-(l-2)B-U>1
$$
in all three cases. For five use $26-2B>1$, for six $26-4(B+U)>1$, and for seven $26-5(B+U)>1$. Thus $|\operatorname{Im}z|\ll |z|/m_l\ll Z^{-1/2}$, making $z$ a rational integer for large $X$. It divides $b^{l-1}$ by the coefficient of $\omega$. Each $h_i$ has a prime divisor away from $b$, so $k=l$. Hence $z=b^{(l-1)/2}$ by its norm and positive real part.

The product of the $l$ factors equals $b^{(l-1)/2}(n-\omega)$. No rational prime other than three divides the product as a rational integer, since all factors divide $n-\omega$, coprime to its conjugate away from three. Thus $b\in\{1,3\}$ since nine never divides $v(d)$.

Take dyadic intervals $[M_i,2M_i)$ for the orders with $M_1\ge\cdots\ge M_l$, $\prod_i M_i\asymp X$. Below write $M_i=Z^{r_i+o(1)}$ and absorb $O(1/\log X)$ changes to exponents, so $\sum_i r_i=97$. For fixed signs $\epsilon_i$ chosen by $\arg(m_i-\xi_i)=2\pi\epsilon_i f(m_i)$ the relevant tuples satisfy
$$
 \left\|\sum_i\epsilon_i f(m_i)\right\|_{\mathbf R/\mathbf Z}\ll X^{-1},\qquad
 f(x)=\frac1{2\pi}\arg(x-\omega).
$$
Each tuple, sign list and $b$ determine at most one $n$. Write $e(x)=\exp(2\pi\mathrm i x)$. Let $S_i(j)$ be the sum of $e(j\epsilon_i f(m))$ over the indicated interval or a specified subset. For any integer $Q=o(X)$ the number of relevant tuples using these subsets is bounded by
$$
 \frac{2}{Q}\sum_{|j|<Q}\prod_i |S_i(j)|
\tag{2}
$$
by the Fejér kernel. With measure $1/Q$ per frequency in (2), use the following moment estimates.

* For $M_i^3\ll Q$,
$$
 \|S_i\|_4\ll M_i^{1/2}X^{o(1)} .
\tag{3}
$$
This is the [Robert–Sargos reciprocal spacing estimate applied in the four-sevenths proof, Section 4](../FourSeventhsPlanar/FourSevenths.md). The proof by counting pairs of sums in the same grid cell works for subsets as well.
* At each split prime dividing any relevant norm, designate one of the two Eisenstein primes above it. Restrict a chosen set of indices to values $m$ for which $m-\xi_i$ uses only designated primes away from three. If $I$ is any fixed list of restricted indices, repetitions allowed, then
$$
 \left\|\prod_{i\in I}S_i\right\|_2\ll X^{o(1)}\prod_{i\in I}M_i^{1/2}
 \qquad\left(\left(\prod_{i\in I}M_i\right)^2\ll Q\right).
\tag{4}
$$

Indeed products of the Eisenstein factors in (4) have lengths $O(\prod M_i)$ and no rational integer common divisor of their two coordinates other than bounded powers of three. To see this, each individual factor has primitive coordinates and norm divisible by at most one power of three. No inert prime occurs, and the designation prevents split prime pairs. Thus a fixed argument specifies only boundedly many possible products. Each product has at most $X^{o(1)}$ ordered factorizations by the divisor bound. Distinct arguments modulo $2\pi$ are separated by $\gg(\prod M_i)^{-2}$, by the area of a fundamental parallelogram. The grid argument of [Section 4 of the four-sevenths proof](../FourSeventhsPlanar/FourSevenths.md), based on [the GLn additive large sieve](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/RankTwo/Automorphic/FourthMoment/LargeSieve/BesselAdditiveLargeSieve.lean#L100-L126), now gives (4). This use of grouped angles extends the fourth moment method of *A univalent function with just one centre of absolute Taylor convergence*.

Restrictions of this kind cost only $X^{o(1)}$ in counting. Choose the designations independently and uniformly. Every valid tuple survives with probability at least $X^{-o(1)}$, since all its factors divide $n-\omega$ and the number of choices it prescribes is at most the number of distinct prime factors of $v(n)$. Use $2^{\#\{q\ \mathrm{prime}:q\mid v(n)\}}\le\tau(v(n))$. Thus uniform estimates after the restriction imply the claimed estimates by averaging.

## 4. The five-factor range

Here $M_1 M_2\ll Z^{42}$, by (1) and bounded $b$. Take $M=M_1$ and $Q=\lfloor M Z^{42}\rfloor$. This is $o(X)$ since $r_1\le(84-110/3)/2+o(1)$. Use unrestricted intervals. For $|j|\le cM^2$ with $c$ small, summation by parts as in [the four-sevenths proof, (11)](../FourSeventhsPlanar/FourSevenths.md) gives
$$
 \sum_{|j|\le cM^2}|S_1(j)|\ll M^2\log M.
$$
Thus this part of (2) costs $O(X M\log M/Q)$, at most $Z^{55+o(1)}$.

For $cM^2<|j|<Q$ use
$$
 |S_1(j)|\ll X^{o(1)} M^{1/2} Z^{42\cdot13/84}
 = X^{o(1)} M^{1/2} Z^{13/2}.
$$
Indeed, with $u\in[1,2]$, the phase after removing its sign has magnitude scale $T=C|j|/M$ with $C=\sqrt3/(4\pi)$. Its normalization is $-1/u+O(M^{-1})$, with the same size error after any fixed number of differentiations, by expansion of the arctangent. In particular the normalized derivative is a perturbation of $u^{-2}$. Thus [Bourgain, Theorem 6](https://arxiv.org/pdf/1408.5794#page=20) applies with exponent pair $(13/84+\epsilon,55/84+\epsilon)$ when $T\ge M$, giving $O_\epsilon(M^{1/2}T^{13/84+\epsilon})$. Since $T\ll Z^{42}$ this suffices. For $T<M$ still in this range we have $T\asymp M$, giving $O(M^{1/2})$ by the second derivative bound.

Now $M_i^3\ll Q$ for all $i\ge2$ since $M_2^3/M\le M M_2$. Hölder and (3) on these four intervals give a contribution at most
$$
 X^{1/2+o(1)}Z^{13/2}=Z^{55+o(1)} .
$$

## 5. The six-factor range

Take $Q=\lfloor Z^{96}\rfloor$, restricting indices two through six by the prime designations. Here $M_1^3\ll Q$ and $M_i^6\ll Q$ for $2\le i\le6$ since $r_1<29$ and $r_i<16$. Use Hölder in (2) with exponents $4,6,6,6,6,12$. Apply (3) at index one, and (4) with three copies of a single index to give sixth norms $O(M_i^{1/2}X^{o(1)})$ on the others. The twelfth norm on the final interval is bounded by $O(M_6^{3/4}X^{o(1)})$ by interpolation with the trivial supremum bound. Thus the cost is at most
$$
 97/2+r_6/4\le 97/2+4<55 .
$$

## 6. The seven-factor range

Restrict the first six indices by the prime designations. Take
$$
 M=M_7,\quad Q=(M_1M_3M_5)^2,\quad
 q=2(r_1+r_3+r_5).
$$
All $r_i$ are between $13$ and $14.5$ up to the dyadic errors, so $Q=o(X)$ and $M^6\le Q$. We have, suppressing $o(1)$ errors,
$$
 q=97-r_7+(r_1-r_2)+(r_3-r_4)+(r_5-r_6)
 \le 97-r_7+r_1-r_6\le194-8r_7.
\tag{5}
$$
The last step uses $r_1+6r_7\le97$ and $r_6\ge r_7$. This is the benefit of balancing the two triples.

In (2) use the trivial bound at $|j|\le M^{5/2}$. Since $q\ge97-r_7$ and $r_7\le97/7$ up to $o(1)$, the cost is at most
$$
 97+\tfrac52r_7-q\le\tfrac72r_7\le97/2 .
$$
At higher frequencies use (4) and Cauchy–Schwarz on the two triples. Their $L^2$ norms have product $O((X/M)^{1/2}X^{o(1)})$.

It remains to bound the unrestricted last sum. We use [Heath-Brown, Theorem 1](https://arxiv.org/pdf/1601.04493#page=3). If the $d$th derivative has magnitude comparable to $\lambda$ and constant sign, $d\ge3$, then
$$
 |S_7(j)|\ll X^{o(1)} M
 \left(\lambda^{1/[d(d-1)]}+M^{-1/[d(d-1)]}
 +M^{-2/[d(d-1)]}\lambda^{-2/[d^2(d-1)]}\right).
$$
For our phase $\lambda=|j|M^{-d-1}$ by the differentiable expansion used above. Use $d=3$ between $M^{5/2}$ and $M^3$, then $d=4$ up to $M^4$. Here $M^{-d/2}\le\lambda\le M^{-1}$, giving a bound $O(M^{1-1/12}X^{o(1)})$. After the two triple bounds the cost is at most $97/2+(1/2-1/12)\cdot14.5<55$.

Above $M^4$ use $d=6$. Then $M^{-3}\le\lambda\le Q/M^7$, and $Q/M^7$ lies between $M^{-1}$ and $Z^{-1+o(1)}$ by (5) and $r_7\ge13$. Thus
$$
 |S_7(j)|\ll X^{o(1)} M(Q/M^7)^{1/30}.
$$
With the two triple bounds the cost is at most
$$
 \frac{97}{2}+\frac{r_7}{2}+\frac{q-7r_7}{30}
 \le \frac{97}{2}+\frac{194}{30}<55.
$$

This treats all size ranges. Averaging the designations and summing over dyadic boxes, then over the order ranges, proves the theorem.
