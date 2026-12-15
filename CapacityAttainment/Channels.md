# Zero-error communication against a library of state sequences

A state sequence fixes the channel used in every position. The sender knows the list of possibilities. How many codewords survive if the receiver also lacks the identity of the sequence?

For deterministic channels we give a finite-length bound in terms of a single optimization over input marginals. Its error is sublinear whenever the logarithm of the list size is sublinear. We then study a channel carrying a visible tag and a conditionally visible payload. For this channel we obtain a sharp worst-case loss on the moderate-deviation scale, an expansion through the logarithmic term for exponentially many states in a low-rate range, and the exact threshold at which the payload ceases to contribute positive rate. Beyond that threshold, a sequence of further transitions governs the exact limiting number of payloads per tag.

All alphabets are finite. All logs are natural. A library $\mathcal L\subseteq S^n$ of size $L\ge1$ is fixed before the code is chosen. The adversary may choose any member for each message. We allow arbitrary libraries, including ones with no constant sequences. There is no feedback.

## 1. Bounds for general deterministic observations

At coordinate $i$, state $s$ gives the receiver $f_{i,s}(x_i)$ in a common alphabet $Y$ of size $d$. Write $F_\sigma(x)$ for the resulting word under $\sigma\in\mathcal L$. A code is **blind** if distinct codewords have disjoint sets of possible output words. It is **informed** if every $F_\sigma$ is injective on the code. In the latter case the receiver knows the schedule. The two maxima are $M_b,M_i$. The distinction is essential even for compound channels, as explained by [Nayak and Rose](https://web.ece.ucsb.edu/publications/rose/pubs/pub15-T-IT12-01.pdf).

For a probability law $p$ write $f_*p$ for its image and $H$ for entropy. Define

$$
B=\max_{p_1,\ldots,p_n}\min_{\sigma\in\mathcal L}
\sum_{i=1}^n H((f_{i,\sigma_i})_*p_i).
$$

**Theorem 1.** With $u=\sqrt{2nd\log(2L)}$,

$$
B-u-\log(2L^2)\le\log M_b\le\log M_i\le B.
$$

For $\log M_i$ the lower bound improves to $B-u-\log(2L)$. In particular $B/n$ determines both per-use rates up to $o(1)$ whenever $\log L=o(n)$ for fixed $d$. The conclusion applies even when the rates oscillate.

**Proof.** Under the uniform law on an informed code each schedule gives an output of entropy $\log M_i$ if the code is optimal. Entropy subadditivity gives the upper bound at its input marginals.

Draw the input independently with maximizing marginals. In a fixed schedule its output has product law $Q_\sigma$. Each coordinate contributes $Z=-\log p(Y')$ where $Y'$ has law $p$ on at most $d$ letters. The inequality $x\log^2 x\le4/e^2<1$ on $(0,1]$ gives $\mathbb E Z^2\le d$. For $a\ge0$ use $e^{-aZ}\le1-aZ+a^2Z^2/2$ and $1+x\le e^x$ to get

$$
\mathbb E e^{a(\mathbb E Z-Z)}\le e^{a^2d/2}.
$$

Independence and Markov's inequality with $a=u/(nd)$ give probability at most $e^{-u^2/(2nd)}$ that $-\log Q_\sigma(F_\sigma(X))<B-u$. A union bound leaves probability at least $1/2$ on words passing all tests.

Select a passing word and remove every passing candidate with any output in common with it. Each of at most $L$ chosen outputs has passing preimages of mass at most $e^{-B+u}$ per candidate schedule, including when that output was produced by a different schedule. Thus a step removes mass at most $L^2e^{-B+u}$. Informed decoding requires just the $L$ equal-schedule comparisons. Iterating proves the bounds. $\square$

For a time-independent menu of maps and a library containing every constant schedule, concavity on the average input law and then taking all marginals equal give exactly

$$
B=n\max_p\min_s H((f_s)_*p).
$$

In particular the fixed-state answer survives arbitrary subexponential additions to this menu, even when the receiver observes only the output. The order of optimization matters if constant schedules are absent.

## 2. A channel with a selectively revealed payload

Let $A$ be a set of $m$ tags. A zero-one matrix $R$ on $A\times S$ has the same fraction $\beta\in(0,1)$ of ones in each row and in each column. Each input is $(a,x)$ with $x$ one of $q\ge2$ payload symbols. The output is $(a,x)$ if $R(a,s)=1$, and $(a,*)$ otherwise. The erasure mark is separate from the payload alphabet. The simplest example takes $A=S=\{0,1\}$ and reveals the payload when tag and state agree.

For a fixed tag word $a$, write $J_\sigma(a)$ for the set of positions where the payload is visible and $k_\sigma(a)=|J_\sigma(a)|$. A payload code works exactly when its projection onto each $J_\sigma(a)$ is injective. Indeed equal received words force equal tags and equal visible sets. The two schedules involved in a blind comparison thus read the same coordinates. It follows that $M_b=M_i=M$, and $M$ is the sum of the optimal payload code sizes over the tag words.

Put

$$
W(n,L)=\min_{1\le|\mathcal L|\le L} M(\mathcal L),\qquad
D(x\Vert y)=x\log(x/y)+(1-x)\log((1-x)/(1-y)).
$$

The minimum allows fewer than $L$ tracks, so repeated draws can always be discarded. For any library containing the constant schedules the entropy value $B$ of Theorem 1 is $n(\log m+\beta\log q)$. Uniform independent tags and payloads attain it. Conversely, averaging over constant states bounds the tag entropy by $\log m$ and the mean payload contribution by $\beta\log q$ at every coordinate.

Define

$$
x_*=\frac{\beta}{\beta+q(1-\beta)},\qquad
\rho_*=D(x_*\Vert\beta),\qquad
\rho_0=(1-1/q)\log\frac1{1-\beta}.
$$

**Theorem 2.** The following worst-case laws hold.

* If $\log n=o(\log L)$ and $\log L=o(n)$, then

$$
\log W(n,L)= n(\log m+\beta\log q)
 -(1+o(1))\log q\,\sqrt{2\beta(1-\beta)n\log L}.
$$

* Fix $0<\rho<\rho_*$. Let $\delta\in(x_*,\beta)$ be the unique solution of $D(\delta\Vert\beta)=\rho$, and let $\lambda=\log(\beta(1-\delta)/(\delta(1-\beta)))$. Then

$$
\log W(n,\lceil e^{n\rho}\rceil)
=n(\log m+\delta\log q)+\frac{\log q}{2\lambda}\log n+O(1).
$$

* For fixed $\rho\ge0$, the lower limit of $n^{-1}\log W(n,\lceil e^{n\rho}\rceil)$ exceeds $\log m$ exactly when $\rho<\rho_0$. At and above $\rho_0$ the rate converges to $\log m$.

For binary tags with equality as the reveal rule and $q=2$, $\rho_*=\log2-H(1/3,2/3)$ and $\rho_0=(\log2)/2$. A library of order $2^{n/2}$ already removes the entire exponential gain from the payload. The lower-rate expansion does not determine the full tradeoff between its range and the collapse threshold.

### 2.1. Two finite bounds

For each $a$ the single most restrictive projection permits at most $q^{\min_\sigma k_\sigma(a)}$ payloads. In the other direction a greedy step on the whole payload cube removes a fraction at most $\sum_\sigma q^{-k_\sigma(a)}$ of its original size. If $a$ is uniform, each $k_\sigma(a)$ has the binomial law $K\sim\operatorname{Bin}(n,\beta)$ by column regularity. For any integer $r$ with $L\Pr(K<r)<1$, discarding tags with a smaller projection and using Cauchy–Schwarz on the rest gives

$$
\frac{W(n,L)}{m^n}\ \ge\
\frac{(1-L\Pr(K<r))^2}
 {L\mathbb E[q^{-K}\mathbf1_{\{K\ge r\}}]} .
\tag{1}
$$

Indeed, the retained fraction is at least the quantity in parentheses. On these tags the sum of the removed fractions, averaged over all tags with zero on discarded ones, is at most the denominator. In particular, replacing the denominator by $Lq^{-r}$ is valid.

For an upper bound draw $L$ schedules independently and uniformly, with replacement. By row regularity, for any fixed $a$ the projection sizes are independent copies $K_1,\ldots,K_L$ of $K$. Averaging over libraries gives

$$
\frac{W(n,L)}{m^n}\le \mathbb E q^{\min_i K_i}.
\tag{2}
$$

These bounds use no independence across tag words. For binary equality, $k_\sigma(a)$ is the Hamming distance to the complemented schedule. The closest projection thus leads to a covering problem, as in the [survey of Cohen, Karpovsky, Mattson and Schatz](https://sites.bu.edu/mark/files/2018/02/78-covering-radius.pdf). Equation (2) needs an exponential moment of the nearest distance.

### 2.2. Moderate deviations

Write $b=\sqrt{2\beta(1-\beta)n\log L}$. For fixed $c>0$, with $r=\lfloor n\beta-cb\rfloor$,

$$
\log\Pr(K\le r)=-(c^2+o(1))\log L.
$$

Indeed the probability at $r$ has log $-nD(r/n\Vert\beta)+O(\log n)$ by Stirling's formula. All smaller masses are at most this one, and Taylor expansion at $\beta$ gives the assertion.

For $c>1$ apply (1) with the weaker denominator. The cost $\log L$ is $o(b)$. For $0<c<1$ use (2), bounding the expectation by

$$
q^r+q^n\exp(-L\Pr(K\le r)).
$$

The second term tends to zero because $\log L/\log n\to\infty$. Let $c$ approach one on each side. In this range one can insist that the library include every constant schedule by using $L-|S|$ random draws for the upper bound and adding the constants. This proves the sharp order of the square-root error in Theorem 1 for these library sizes.

### 2.3. Why there is a logarithmic correction

Let $L=\lceil e^{n\rho}\rceil$ in the low-rate range. Put

$$
r_n=\left\lfloor n\delta+\frac{\log n}{2\lambda}\right\rfloor,\qquad
p_j=\Pr(K=j).
$$

Stirling's formula gives $L p_{r_n}$ bounded above and below by positive constants. Indeed the prefactor is of order $n^{-1/2}$ and the derivative of $D(x\Vert\beta)$ at $\delta$ is $-\lambda$. The quadratic error in the exponent is $O((\log n)^2/n)$. The ratios

$$
\frac{p_{j+1}}{p_j}=\frac{(n-j)\beta}{(j+1)(1-\beta)}
$$

decrease in $j$ and tend to $e^\lambda$ at $j=r_n+O(1)$. By $\delta>x_*$ we have $1<e^\lambda<q$.

Choose a fixed integer $C>0$ large enough that $r=r_n-C$ has $L\Pr(K<r)\le1/2$ for all large $n$. Such a choice follows by summing a decreasing geometric bound backwards from $r_n$. Forward from $r$, successive terms of $p_j q^{-j}$ have ratio bounded by a constant strictly below one. The denominator of (1) is thus $O(q^{-r_n})$, giving the lower bound.

For the upper bound choose $b>1$ and $\epsilon>0$ such that $p_{j+1}/p_j\ge b$ from $r_n$ through $r_n+\lfloor\epsilon n\rfloor$, for all large $n$. For $1\le s\le\lfloor\epsilon n\rfloor$ this gives

$$
\Pr(\min_i K_i\ge r_n+s)
\le\exp(-Lp_{r_n+s-1})\le\exp(-c b^{s-1})
$$

with $c>0$ independent of $n$. The sum of $q^s\exp(-c b^{s-1})$ converges. Larger offsets contribute at most $q^n\exp(-c b^{\lfloor\epsilon n\rfloor-1})$ to the expectation. Equation (2) is therefore $O(q^{r_n})$, proving the expansion.

### 2.4. A distance threshold for total payload loss

Write $p=1-1/q$ and $\gamma=-\log(1-\beta)$. For fixed tags $a$, let $P_a$ be the probability that two independent uniform payload words collide under some schedule from the library, including equality of the words. For each fixed first word the fraction of colliding second words is the same $P_a$, by independent coordinatewise relabelling of payload symbols. Greedy packing gives at least $1/P_a$ messages. Average over tags and apply Jensen. If the payloads differ at $j$ positions, then for any fixed schedule a random tag word hides every difference with probability $(1-\beta)^j$. Thus for $D_n\sim\operatorname{Bin}(n,p)$,

$$
\frac{W(n,L)}{m^n}\ge
\frac1{\mathbb E[\min(1,Le^{-\gamma D_n})]} .
\tag{3}
$$

In particular, for $L=\lceil e^{n\rho}\rceil$ the lower limit of the excess rate over $\log m$ is at least

$$
\min_{0\le x\le1}\bigl[D(x\Vert p)+\max(0,\gamma x-\rho)\bigr].
$$

This follows by bounding the binomial mass at $j$ by $e^{-nD(j/n\Vert p)}$, which follows by comparing to the binomial law with parameter $j/n$. The minimum is strictly positive for $\rho<\gamma p$ since the two nonnegative terms cannot vanish together.

Conversely fix $0\le k\le n$. For fixed $a$ and a set of $k$ positions, a uniform random schedule erases them all with probability $e^{-\gamma k}$. If

$$
L e^{-\gamma k}> n\log(2m),
\tag{4}
$$

then some library of at most $L$ schedules erases every such set for every tag word, with the witnessing schedule allowed to depend on the set and the tags. Indeed there are at most $(2m)^n$ requests, each missed with probability at most $\exp(-Le^{-\gamma k})$. Any payload code for this library has minimum distance at least $k+1$ for each tag word.

For completeness the elementary Plotkin bound for $N$ payloads of length $l$ and minimum distance $d>pl$ is $N\le d/(d-pl)$. The sum of ordered distances is at least $N(N-1)d$ and at most $lN^2p$ by Cauchy–Schwarz on the symbol counts. For $\rho>\gamma p$ choose $p<\xi<\min(1,\rho/\gamma)$ and $k=\lfloor n\xi\rfloor$. Condition (4) holds for all large $n$, giving $W(n,L)=O(m^n)$.

At equality $\rho=\gamma p$ use $k=\lfloor np-2\log(n)/\gamma\rfloor$ for large $n$. Fix the first $\lceil 3\log(n)/(\gamma p)\rceil$ payload symbols to a most frequent prefix. The retained subcode has lost at most a polynomial factor and its remaining length $l$ satisfies $k+1-pl\ge1$ for large $n$. Plotkin now leaves at most $n+1$ retained words. This proves $W(n,L)\le m^n n^{O(1)}$. Sending only the tags gives $W(n,L)\ge m^n$, completing the proof. $\square$

For positive $\rho$ the same optimal exponential threshold holds if all constant schedules are required, by reserving $|S|$ slots in (4). Above the threshold the count of useful additional payload bits is bounded, while at the threshold the argument gives at most logarithmically many.

## 3. Counting the payload messages after the rate collapses

The vanishing excess rate conceals sharp transitions in the actual number of messages. For $k\ge2$ let $p_k$ be the fraction of unordered pairs separated by a most balanced colouring of $k$ points with $q$ colours. Writing $k=aq+b$ with $0\le b<q$ gives

$$
p_k=1-\frac{b\binom{a+1}2+(q-b)\binom a2}{\binom k2} .
$$

Moving one point from a larger class to a smaller one decreases the number of equal-colour pairs if the sizes differ by at least two. Hence this is the maximum separated fraction. Restricting a colouring to a uniformly random subset of size $k-1$ preserves the fraction in expectation when $k\ge3$, so $p_k$ is nonincreasing. It equals one through $k=q$ and decreases to $p=1-1/q$. More precisely $p_k=p+(pk-b(1-b/q))/(k(k-1))>p$.

**Theorem 3.** Let $k$ be fixed, $\gamma=-\log(1-\beta)$ and $L=\lceil e^{n\rho}\rceil$. Then

$$
\begin{aligned}
\rho<\gamma p_k &\implies W(n,L)/m^n\ge k-o(1),\\
\rho>\gamma p_k &\implies W(n,L)/m^n\le k-1
\quad\text{for all sufficiently large }n .
\end{aligned}
$$

Consequently, if $\rho>\rho_0$ avoids the countable set of thresholds $\gamma p_k$, then

$$
\lim_{n\to\infty}\frac{W(n,L)}{m^n}
=\max\bigl(\{1\}\cup\{k\ge2\mid\rho<\gamma p_k\}\bigr).
$$

At $\rho=\rho_0$ the ratio diverges, though at most polynomially by Theorem 2. The exact constants at the other threshold points are left open in general.

**Proof.** Make $k$ payload words by using as columns all permutations of one balanced colouring, cycling through this fixed list. Each pair differs on at least $np_k-k!$ positions by symmetry. For any fixed library the fraction of tag words for which this payload code fails is at most

$$
\binom k2 L \exp(-\gamma(np_k-k!)).
$$

Use the code on every other tag. This proves the first implication. Conversely, any $k$ words have a pair differing on at most $\lfloor np_k\rfloor$ coordinates, by averaging the separated fraction over columns. Apply (4) with that many positions. The resulting library defeats every $k$-word payload code on every tag. This proves the second implication, including $p_k=1$ when the hypothesis holds. The assertions about limits follow by using successive values of $k$. $\square$

For binary equality with $q=2$, $p_3=p_4=2/3$ and $p_5=p_6=3/5$. Thus for $(3/5)\log2<\rho<(2/3)\log2$ the worst code has $(4+o(1))2^n$ words. For $(2/3)\log2<\rho<\log2$ it has $(2+o(1))2^n$.

### Exact saturation in the binary equality model

Here $m=2$ and $q$ is arbitrary. Each schedule erases exactly one entire tag word, namely its complement. On every remaining tag the $q$ constant payloads work. Therefore

$$
W(n,L)\ge q2^n-(q-1)L,\qquad 1\le L\le 2^n .
$$

For $\rho>\gamma p_{q+1}$ and $L=\lceil e^{n\rho}\rceil\le 2^n$, equality holds for all sufficiently large $n$. Indeed the upper construction of Theorem 3 forbids $q+1$ payloads on every tag. Pad the library to size $L$ with distinct additional schedules if necessary.

There is also a finite test for equality for a given size-$L$ library. On each tag that is never completely erased, form the hypergraph on positions with edges $J_\sigma(a)$. The lower bound is attained exactly when **none** of these hypergraphs admits a colouring by $\binom{q+1}2$ colours with no monochromatic edge.

To prove the test, suppose $q+1$ payload words work at a tag. At each coordinate choose any pair of words agreeing there. The chosen pairs colour the coordinates, and a monochromatic edge would hide the distinction between its pair. Conversely, given a colouring by pairs, use at each position a column on $q+1$ rows with exactly that pair equal and every other symbol distinct. Each edge distinguishes every pair of rows because it contains at least two colours. This constructs $q+1$ payloads exactly when the test fails.

## 4. Few switches in arbitrary graph families

The placement of the schedules can also be decisive. For a nonempty fixed finite family of confusability graphs on $X$, let $M(k)$ be the largest code at length $k$ that works for every constant state, with the receiver informed. A pair of words works for a schedule if in some coordinate the letters are distinct and nonadjacent in that coordinate's graph.

**Theorem 4.** Give the adversary all schedules with at most $s_n=o(n)$ switches, where a switch means a change between successive coordinates. The zero-error rate still equals $\sup_k k^{-1}\log M(k)$. The result holds for arbitrary memoryless observation channels with a blind receiver as well, using their blind fixed-state code sizes in place of $M(k)$.

**Proof.** The constant schedules give the upper bound. Fix $k$ and use $N=\lfloor n/k\rfloor$ inner blocks carrying an alphabet of size $Q=M(k)$. If $Q=1$ the lower bound at this $k$ is trivial. At most $s_n$ blocks have internal switches on a schedule. For blind decoding, compare the two schedules that could be used by the two words. At most $2s_n$ blocks are spoiled by either one. On any other block distinct inner symbols are distinguishable even if the constant states there are different, by the blind fixed-state property.

Take an outer code of minimum Hamming distance greater than $t$, where $t=s_n$ for informed decoding and $t=2s_n$ for blind decoding. Then two words differ on at least one unspoiled block. Pad the unused suffix with a fixed input. Greedy deletion of radius-$t$ balls gives at least

$$
Q^N\left(\sum_{j=0}^t {N\choose j}(Q-1)^j\right)^{-1}
$$

words for all large $n$. The log of the denominator is $o(N)$ by $t=o(N)$ and the binomial entropy bound. Taking $n\to\infty$ first and then the supremum over $k$ proves the claim. $\square$

This argument also permits an additional $o(n)$ arbitrary coordinate changes to any such schedule, counting a whole block as spoiled for each changed coordinate. It does not extend Theorem 1's arbitrary subexponential-library conclusion to all graph channels.

## 5. Finite checks

Here are the exact values of $W(n,L)$ in the binary equality model with $q=2$, in order from $L=1$ to $2^n$.

| Length | Maximum code sizes for the worst libraries |
| --- | --- |
| 1 | 3, 2 |
| 2 | 9, 6, 5, 4 |
| 3 | 27, 14, 13, 12, 11, 10, 9, 8 |
| 4 | 81, 42, 35, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16 |

Save the block as `example.py` and run `python example.py` with Python 3.11 or later and assertions enabled. Enlarging a library cannot help the code, so enumeration uses exactly $L$ distinct schedules. XOR translation of payloads preserves every projection test, allowing the zero word to be included. The program checks (1)–(3) with exact rational arithmetic. These small calculations test the formulas only at finite lengths.

~~~python
from functools import cache
from itertools import combinations
from fractions import Fraction as F
from math import comb

def example(n):
    size = 1 << n
    cube = range(size)
    all_bits = size - 1

    @cache
    def maximum(differences):
        # By translations include the zero word.
        @cache
        def extra(C):
            if not C:
                return 0
            x, *rest = C
            return max(extra(tuple(rest)),
                       1 + extra(tuple(y for y in rest if x ^ y in differences)))
        opt = 1 + extra(tuple(sorted(differences)))
        return opt

    def count(library):
        total = 0
        for a in cube:
            allowed = frozenset(d for d in range(1,size)
                                if all(d & (all_bits ^ a ^ s) for s in library))
            total += maximum(allowed)
        return total

    values = []
    for L in range(1, size+1):
        W = min(count(C) for C in combinations(cube,L))
        # For binary equality both binomial laws are Bin(n,1/2).
        mass = [F(comb(n,j),size) for j in range(n+1)]
        c = F(W,size)
        for r in range(n+1):
            keep = 1 - L*sum(mass[:r])
            if keep > 0:
                assert c*L*sum(mass[j]/(1<<j) for j in range(r,n+1)) >= keep**2
        assert c <= 1 + sum((1<<(j-1))*sum(mass[j:])**L for j in range(1,n+1))
        assert c*sum(mass[j]*min(1,F(L,1<<j)) for j in range(n+1)) >= 1
        values.append(W)
    print(n,values,maximum.cache_info().currsize)

for n in (1,2,3,4):
    example(n)
~~~
