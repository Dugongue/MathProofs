# The third term for sums of permutation prefixes

Let $p(k)$ be the largest $N$ for which the prefix sets of $k$ permutations of $[N]$ add to the entire group
$$
    G=\mathbb F_2^N/\langle\mathbf1\rangle.
$$
A prefix is identified with its indicator. Let $B_k$ be the larger real root of $B_k=k\log_2 B_k$ and $L=\log_2 k$.

**Theorem.** As $k\to\infty$,
$$
 p(k)=B_k-\frac{(1+o(1))k}{L\ln2}.
\tag{1}
$$
Consequently the upper limit $2$ for the normalized deficit of the Banach dimension in [the sign-count estimates, §3](ExtremalSigns.md) can be replaced by $1$. We prove (1) for the prefix problem itself, without assuming the Banach dimension equals $p(k)$.

The issue is that many pairs of prefix choices inevitably give the same sum. We remove choices that can be simplified by changing two adjacent cuts, and estimate collisions among what remains. Use natural logarithms in estimates below.

## 1. Local cancellations

For each permutation there are $N$ cuts numbered $0,\ldots,N-1$. The prefix of length $N$ agrees with the empty prefix in $G$, so we can think of cuts cyclically. Moving a cut one step toggles the letter passed. Its two incident letters are those toggled by moving backward or forward.

Call a tuple of cuts admissible if the backward letter in each coordinate does not occur among the incident letters in any later coordinate. For weak admissibility omit this test at cut zero. Every group element reached by the sum has a weakly admissible representative. Indeed a lexicographically least representative cannot fail a test, since moving that coordinate backward and the later coordinate across the same letter leaves the sum unchanged.

Uniformly in the permutations, when $k=o(N)$ the number of admissible tuples is at least
$$
 N^k\exp\{-k^2/N-O(k^3/N^2+k/N)\}
\tag{2}
$$
and the number of weakly admissible tuples is at most
$$
 N^k\exp\{-k^2/N+O(k^3/N^2+k/N)\}.
\tag{3}
$$
The lower bound follows by choosing cuts from last to first, with at least $N-2j$ choices after $j$ cuts. For the upper bound make the same choices uniformly among the weakly allowed cuts. The expected product of the successive numbers of choices equals the total number of weakly admissible tuples, by cancellation of path probabilities.

Count a step as a repetition if an incident letter has been seen at an earlier step of this procedure. Its conditional probability is at most $4k/(N-2k)$, since each letter is incident to two cuts. If $R$ is the total number of repetitions then after $j$ cuts there are at least $2j-2R$ distinct letters. The next step has at most $N-2j+2R+1$ choices, the extra one allowing cut zero. Thus the product is at most $N^k\exp(-k^2/N+O(k/N)+2kR/N)$. By successive conditioning,
$$
 \mathbb E e^{2kR/N}\le
 \left(1+\frac{4k}{N-2k}(e^{2k/N}-1)\right)^k
 \le \exp(O(k^3/N^2)).
$$
This proves (3).

Take $N=B_k-c k/(L\ln2)+O(1)$ for constant $c$. Then
$$
 k\ln N-N\ln2=(c+o(1))k/L,\qquad k^2/N\sim k/L .
\tag{4}
$$
For $c<1$ the count (3) is smaller than $|G|$. Deleting letters preserves the covering property, so this proves the upper bound on $p(k)$.

## 2. Random permutations and close collisions

For $c>1$ take $N$ as in (4), rounding to an odd integer. Reserve $t=\lceil L^3\rceil$ permutations for the end. Let $r=k-t$, and take $r$ independent uniform permutations. In (4) one may replace $k$ by $r$ on the left without changing the asymptotic estimates on the right.

Write $A$ for the number of admissible tuples and $Z$ for the number of ordered pairs of admissible tuples giving equal sums. We will prove
$$
 \mathbb E(Z-A^2/|G|)\le
 N^r\exp\{-r^2/N+o(r^2/N)\}
   +\frac{N^{2r}}{|G|}\exp(-\Omega(r)).
\tag{5}
$$
For two tuples let $d_i$ denote the cyclic distance in coordinate $i$, $D=\sum d_i$ and $a=\#\{i:d_i>0\}$. Call them close if $D\le\eta N$, for a sufficiently small fixed $\eta>0$.

For fixed cuts the shorter intervening arcs give independent uniform subsets of sizes $d_i$. In the close case their symmetric difference must be empty for a collision, since their union cannot contain all $N$ letters. Moreover two singleton arcs cannot carry the same letter when both tuples are admissible. Indeed in the earlier of the two coordinates one endpoint cut has this backward letter, and in the later coordinate the letter is incident at either endpoint. Thus a collision has at most $D/2$ singleton arcs, so $a\le3D/4$.

For $D>0$ the probability of even multiplicities is at most
$$
 (D/(N-D))^{D/2}.
$$
Odd $D$ is impossible. Otherwise pair equal occurrences in at most $D^{D/2}$ ways. For each prescribed pairing expose the letters successively, drawing without replacement within each arc. The second occurrence of each pair has conditional probability at most $1/(N-D)$ of matching. Independently the unchanged coordinates must be mutually admissible. Their permutations are independent of the arcs on changed coordinates, and their admissibility probability is bounded by (3) divided by $N^{r-a}$ with $k=r-a$. Indeed fixed cuts in independent uniform permutations have the same incidence law as independent random cuts.

For a fixed first tuple, the number of second tuples at given $D,a$ is at most $\binom ra 2^a\binom{D-1}{a-1}$. Hence all close collisions, including identical pairs, contribute in expectation at most
$$
 N^r e^{-r^2/N+O(r^3/N^2+r/N)}
 \left[1+\sum_{1\le D\le\eta N}\sum_{1\le a\le\min(r,3D/4)}
 \binom ra 2^a\binom{D-1}{a-1} e^{2ra/N}
 (D/(N-D))^{D/2}\right].
$$
For $D\le r$ the inner sum is at most $(C(r/D)^{3/4}\sqrt{D/N})^D$ for an absolute $C$, by $\binom ra\le(er/a)^a$ and monotonicity of $(er/a)^a$ for $a\le r$. The logarithm of this bound is $O(r^3/N^2)$ by maximizing $(D/4)\ln(C^4r^3/(N^2D))$. For $D>r$ the inner sum is at most $(C'\sqrt{D/N})^D$ by the crude binomial bounds. Choose $\eta$ so this decays geometrically. Since $\ln r+r^3/N^2=o(r^2/N)$, we have the first term of (5).

## 3. Distant pairs

The characters of $G$ are indexed by even subsets $S\subseteq[N]$. Write $s=\min(|S|,N-|S|)$. Since $N$ is odd, $s\ge1$ for every nontrivial character. Character orthogonality gives $Z-A^2/|G|$ by summing the nontrivial characters of the differences of admissible pairs and dividing by $|G|$. The close part is bounded above by the close collision count. We bound the distant part in absolute value after expectation.

We use an elementary parity estimate. In a population of $m$ items, $b$ marked, let $H$ count the marks in a uniform sample of size $d$ without replacement. Then for an absolute $c_0>0$,
$$
 |\mathbb E(-1)^H|\le
 \exp(-c_0\min(b,m-b)\min(d,m-d)/m).
\tag{6}
$$
By complementing and by symmetry of intersection size we can assume $d\le b\le m/2$. For $d>0$, draw $d$ disjoint random pairs and independently select one item per pair. A mixed pair makes the conditional parity mean zero. At each of the first $\lceil d/4\rceil$ pairs at least $b/2$ marked and $m/4$ unmarked items remain, so the conditional probability of a mixed pair is at least $b/(4m)$. This proves (6), including the trivial cases.

Fix both cut tuples. In each permutation expose the incident letters at both cuts, at most four positions. Admissibility of the two tuples is now decided. Remaining random orders in different coordinates are conditionally independent. Within one coordinate the still unexposed positions of the shorter arc form a uniform sample from the remaining population. Its size and its complementary size are both at least $(d_i-4)_+$. For $s\ge8$ each color count remaining is at least $s/2$. By (6) the absolute conditional character mean for this coordinate is bounded by
$$
 \exp(-c_1 s(d_i-4)_+/N).
\tag{7}
$$
For $1\le s<8$ the same holds unless an exposed position meets the smaller color class, which has probability $O(1/N)$. Since the exposures for fixed cuts are independent across permutations, after taking absolute values we can discard the admissibility indicators and multiply these bounds, adding $O(1/N)$ per factor for $s<8$.

Average over the two independent uniform cut tuples. Distances are independent, with probability at most $2/N$ for each value. Each factor averages to at most $\min(\rho,C_1/s)$ for some $\rho<1$ and finite $C_1$, by summing the geometric series and also using that $d_i\ge N/4$ with probability bounded below. This remains true for large $N$ with the small-$s$ errors. For $s\ge N/16$, retain half of the exponent in (7) before averaging. Since $D>\eta N$ and $r=o(N)$, this gives an additional factor $\exp(-c_2 N)$ with $c_2>0$ depending on $\eta$, while each remaining factor still averages at most $C_2/N$.

The sum over nontrivial characters of the resulting absolute bounds is therefore at most
$$
 2N^{\sqrt N+1}\rho^r+
 2^{1+0.4N}(C_1/\sqrt N)^r+
 2^N e^{-c_2N}(C_2/N)^r .
$$
Here the ranges are $s\le\sqrt N$, $\sqrt N<s<N/16$ and $s\ge N/16$. This is $\exp(-\Omega(r))$ by (4). Restoring the factor $N^{2r}/|G|$ proves (5).

## 4. Covering all classes

For any outcome let $D_0$ be the fraction of the group missing from the image of admissible tuples. By Cauchy–Schwarz, $Z\ge A^2/((1-D_0)|G|)$, so
$$
 D_0\le |G|(Z-A^2/|G|)/A^2.
$$
The deterministic lower bound (2), estimates (4)–(5) and $c>1$ give
$$
 \mathbb E D_0\le\exp(-(c-1+o(1))k/L).
$$
Fix an outcome with this bound. The expected number of classes missed by $t$ independent uniform translates of its image is $|G|D_0^t<1$. Each translating vector is a prefix of a suitable extra permutation. Using one such prefix and the other empty prefixes realizes every translate in the full sumset. This completes (1).
