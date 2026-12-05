# Height-six Frankl majorities with missing co-pairs

Let $\mathcal F$ be a finite union-closed family of nonempty subsets with nonempty union $U$, and suppose its height is at most six. Assume all the nonempty complements of singletons are in $\mathcal F$. Write $n=|U|$. Each of the following conditions suffices for a point of $U$ to belong to strictly more than half the members of $\mathcal F$.

1. The graph of missing co-pairs is triangle-free. Its edges are the pairs $e\subset U$ for which $U\setminus e\notin\mathcal F$.
2. With $E$ present co-pairs, $E\ge6b^2 n$, where $b\ge 2$ bounds the sizes of the rank-two sets in $\mathcal G=\{U\setminus A:A\in\mathcal F\}$. Rank counts strict inclusions in a longest chain from $\varnothing$ in $\mathcal G$.

Condition 1 allows up to $\lfloor n^2/4\rfloor$ missing co-pairs. For example, the missing pairs may form a complete bipartite graph. Condition 2 requires only a linear number of present co-pairs for fixed $b$ and permits rank-two members with more than two points. The earlier published working note required every nonempty co-triple as well as all the co-pairs. [Earlier co-triple theorem](https://raw.githubusercontent.com/Aafimalek/novel-discoveries/main/frankl-height-six/README.md)

## Complement families and their moments

If $n\le12$, apply the known 12-element theorem to $\mathcal F\cup\{\varnothing\}$. Its conclusion gives a strict majority in $\mathcal F$. Below $n\ge13$. [Vučković and Živković, *The 12-Element Case of Frankl's Conjecture*](https://ipsitransactions.org/journals/papers/tir/2017jan/fullPaper.pdf#page=67)

The family $\mathcal G$ is closed under intersections, excludes $U$, and contains $\varnothing$ and every singleton. For any $W$ contained in some member, the intersection of all the members containing $W$ is denoted by $\operatorname{cl}(W)$. If $P\in\mathcal G$ has rank $r$, the number of members containing $P$ is at most
$$
 \sum_{j=0}^{5-r}\binom{n-|P|}{j}. \tag{1}
$$
Indeed, each member $C\supseteq P$ has a smallest generator $W\subseteq C\setminus P$ with $\operatorname{cl}(P\cup W)=C$. Adding the elements of $W$ one by one increases the closure strictly, since a redundant step could be omitted without changing the final closure. These steps extend a longest chain to $P$, so $|W|\le 5-r$. Each $W$ determines only one $C$.

For a contradiction suppose every point occurs in at least half the members of $\mathcal G$. Let $A=1+n+E$ count its members of size at most two, $D$ count the others, and $M=A+D$. The total size of the members of size at most two is $n+2E$. Since $nA>2(n+2E)$, we have $D>0$ and the mean size of the larger members is at least $a=n(D+B)/(2D)>n/2$, where
$$
 B=A-2(n+2E)/n=n-1+E(1-4/n).
$$
For $j=3,4$, write $I_j=\sum_{C\in\mathcal G,\ |C|\ge 3}\binom{|C|}{j}$. The real polynomial $\binom zj=z(z-1)\cdots(z-j+1)/j!$ is increasing and convex for $z\ge3$ for these two values of $j$. Thus $I_j\ge D\binom aj$. A stronger integer lower bound is $D\binom qj+r\binom q{j-1}$, where $\lceil n(D+B)/2\rceil=qD+r$ and $0\le r<D$. This follows by balancing the integer sizes, since the discrete first differences of $\binom{x}{j}$ are nondecreasing.

At least $Q=E-n+2$ members of size at most two avoid both of any given two points. Among the pairs avoiding both, at most the total number of missing pairs can be absent. Adding the empty set and the $n-2$ other singletons gives $Q=1+(n-2)+\binom{n-2}{2}-(\binom n2-E)$. Inclusion–exclusion therefore gives
$$
 f_{xy}\ge f_x-M/2+Q,\qquad f_x\ge M/2, \tag{2}
$$
where $f_x$ and $f_{xy}$ count members containing $x$ and containing both $x,y$, respectively.

## Triangle-free missing co-pairs

Let $m=\binom n2-E$. Mantel's theorem gives $m\le\lfloor n^2/4\rfloor$, and any three points contain a present pair. For completeness, in a triangle-free graph on $k$ vertices the endpoint degrees sum to at most $k$ on every edge. Summing on edges gives $\sum_v d(v)^2\le k m$, and Cauchy–Schwarz gives $\sum_v d(v)^2\ge 4m^2/k$. This proves the bound, including the case $m=0$.

Every defined triple closure has rank at least three. Set $V=1+(n-3)+\binom{n-3}{2}$ and $T=\binom n3 V$. Equation (1) gives $I_3\le T$. For a rank-three member $P$ of size $s$, every proper closed subset of $P$ has size at most two. Thus for any $x\notin P$,
$$
 \sum_{y\in P} f_{xy}\le 2f_x+(s-2) f_{Px},
$$
where $f_{Px}$ counts members containing $P\cup\{x\}$. If its closure exists it has rank at least four and size at least $s+1$, so $f_{Px}\le n-s$ by (1), including when this count is zero. Applying (2) yields
$$
 sQ-M\le (s-2)(n-s). \tag{3}
$$

A second bound on $s$ comes from summing frequencies of the points of $P$. The shallow members contribute $sn-\delta(P)$, where $\delta(P)$ is the sum over points in $P$ of their missing-pair degrees. The other members contribute at most $2D+(s-2)f_P$, where $f_P$ counts members containing $P$. Hence
$$
 (s-4)M+4A-2sn+2\max(0,m-\lfloor(n-s)^2/4\rfloor)
 \ \le\ 2(s-2)\left(1+n-s+\binom{n-s}{2}\right). \tag{4}
$$
Here (1) bounds $f_P$, and Mantel's bound outside $P$ shows that at least $m-\lfloor(n-s)^2/4\rfloor$ missing edges meet $P$, each contributing at least one to $\delta(P)$.

Let $S\ge3$ be any upper bound for rank-three sizes. For a missing pair $e$, (2) ensures $f_e\ge Q>n-2$, using $n\ge13$ and $E\ge n^2/4-n/2$. Its closure has size at least three and rank at least three. Rank at least four would give $f_e\le n-2$ by (1), so $\operatorname{cl}(e)$ has rank three. For each of the at least $n-S$ points $x\notin\operatorname{cl}(e)$, the triple $e\cup\{x\}$ either has no closure or has closure strictly above $\operatorname{cl}(e)$, with rank at least four and size at least four. At most two missing pairs belong to any triple. We obtain
$$
 I_3\le T_* := T-\left\lceil m(n-S)/2\right\rceil (V-(n-3)). \tag{5}
$$
Each marked triple contributes at most $n-3$ occurrences in place of $V$.

Every four-subset with defined closure has rank at least three. The rank-at-least-four ones give at most $H=\binom n4(n-3)$ incidences by (1). If a four-subset has rank-three closure, each of its four triples has the same closure. For a specified triple and containing family member, there are at most $S-3$ fourth points within that closure. It follows that
$$
 I_4\le H+(S-3) I_3/4. \tag{6}
$$

For $13\le n\le34$, the accompanying exact scan takes each $0\le m\le\lfloor n^2/4\rfloor$, each $D\le\lfloor T/\binom{\lfloor n/2\rfloor}{3}\rfloor$, and computes $S$ from (3) and (4). The moment lower bounds contradict (5) or (6) in every case. For $35\le n\le127$ the scan uses (3) and $I_3\le T$. For fixed $n,D$ these weaker bounds are most permissive at maximal $m$. The mean lower bound is decreasing in $m$, and the left side of (3) is decreasing in $m$ by $s-1$ per missing pair. Two exact scans use, respectively, the balanced-integer lower bound and the cross-multiplied rational Jensen bound. [Exact arithmetic replay](#exact-arithmetic-replay)

For $n\ge128$, $T\le n^5/12$, $a-2\ge15n/32$, and $I_3\ge D(a-2)^3/6$ imply $D<5n^2$ and $M<(89/16)n^2$. Since $Q-n\ge(7/32)n^2$, (3) implies $s(Q-n)\le M$, so $S=25$ is valid. We also have $B\ge(31/128)n^2$, by substituting $E\ge n^2/4-n/2$. With $u=D/B>0$, the arithmetic–geometric mean inequality applied to $1,u/3,u/3,u/3$ gives
$$
 Da^4 = Bn^4(u+1)^4/(16u^3)\ge (16/27)Bn^4.
$$
Since $a-3\ge (29/32)a$ and $(29/32)^4>2/3$, this gives $I_4>(31/324)n^6/24$ by $I_4\ge D(a-3)^4/24$. On the other hand (6), $I_3\le T$, and $S=25$ give $I_4\le 12n^5/24$, a contradiction for $n\ge128$.

## Bounded rank-two sizes

Now assume only that rank-two sets have size at most $b$ and $E\ge 6b^2n$. As $E\le n^2/2$ and $b\ge2$, we have $n\ge 12b^2\ge48$.

Distinct rank-two members intersect in at most one point. If their intersection had two points it would have rank at least two using a singleton, so it could be a subset of both only by equaling both. The number of triples with rank-two closure is at most
$$
 \sum_{P\colon\operatorname{rank}(P)=2}\binom{|P|}{3}
 \le \frac{b-2}{3}\binom n2.
$$
The last inequality holds because no pair is in two different rank-two members. By (1), each such triple occurs in at most $n^3/6$ members. For example $1+k+\binom k2+\binom k3=(k^3+5k+6)/6\le n^3/6$ at $k=n-3$. Other triples occur at most $n^2/2$ times. Therefore $I_3\le(b+1)n^5/36$. As $a-2\ge11n/24$, we get $D<7(b+1)n^2/4$ and $M<2(b+1)n^2$.

For a rank-three $P$ of size $s>b$, each member intersects $P$ in at most $b$ points or contains $P$. A proper closed subset of $P$ has rank at most two, and all rank-one members are singletons. The proof of (3) with $b$ in place of 2 gives $sQ-bM/2\le(s-b)(n-s)$, so $s(Q-n)\le bM/2$. As $Q-n\ge E-2n\ge(11/2)b^2n$ and $b+1\le 3b/2$, every rank-three size is at most $S=3n/11$, including those $s\le b$.

A quadruple with rank-three closure has at least three triples with that closure. If two of its triples had rank-two closure, their common pair would force the two closures to coincide, giving a rank-two closure for the full quadruple. The fourth points extending a rank-three triple this way lie in its closure. For a quadruple of rank-two closure, all four triples have that same closure because each triple has rank at least two. Such extensions have at most $b-3$ choices per triple if this type is present. Separate the two types of triple incidences. The coefficient for the rank-three incidences is at most $(S-3)/3$, and for rank-two incidences it is at most $\max(0,b-3)/4$. Both coefficients are at most $S/3\le n/11$. Thus
$$
 I_4\le H+(n/11) I_3,\qquad H=\binom n4(n-3).
$$

We can bound $I_3$ in terms of $I_4$ by weighting the mean size by the monotone weights $C\mapsto\binom{|C|}{3}$ for $|C|\ge3$. This weighted mean is at least the unweighted mean because $(|C|-|C'|)(\binom{|C|}{3}-\binom{|C'|}{3})\ge0$ for each $C,C'$. Hence
$$
 I_4=\frac14\sum_{C\in\mathcal G,\ |C|\ge3} (|C|-3)\binom{|C|}{3}
      \ge\frac{a-3}{4}I_3\ge\frac{7n}{64}I_3 .
$$
It follows that $I_4\le(77/13)H\le(77/13)n^5/24$.

By $B\ge(11/12)E$, $a-3\ge(7/8)a$, and $(7/8)^4>7/12$, the arithmetic–geometric mean bound above gives
$$
 I_4>\frac{77}{243}\,\frac{E n^4}{24}
     \ge \frac{77\cdot24}{243}\,\frac{n^5}{24},
$$
since $E\ge 6b^2n\ge24n$. This contradicts the upper bound.

## Exact arithmetic replay

Both scans use integers throughout.

```python
"""Two exact arithmetic replays for the height-six Frankl bounds."""

from math import comb, isqrt, prod


def lower_moments(n, bias, deep, balanced):
    numerator = n * deep + bias
    if balanced:
        quotient, remainder = divmod((numerator + 1) // 2, deep)
        return tuple(
            (deep * comb(quotient, j) + remainder * comb(quotient, j - 1), 1)
            for j in (3, 4)
        )
    denominator = 2 * deep
    return tuple(
        (
            deep * prod(numerator - denominator * i for i in range(j)),
            (6 if j == 3 else 24) * denominator**j,
        )
        for j in (3, 4)
    )


def verify_size(n, missing, sharpen, balanced):
    present = comb(n, 2) - missing
    shallow = 1 + n + present
    bias = n * shallow - 2 * (n + 2 * present)
    omit_pair = present - n + 2
    triple_fiber = 1 + (n - 3) + comb(n - 3, 2)
    triple_cap = comb(n, 3) * triple_fiber
    good_quadruple_cap = comb(n, 4) * (n - 3)
    max_deep = triple_cap // comb(n // 2, 3)

    passed = 0
    for deep in range(1, max_deep + 1):
        (num3, den3), (num4, den4) = lower_moments(n, bias, deep, balanced)
        if num3 > triple_cap * den3:
            continue
        size = shallow + deep
        linear = omit_pair - n - 2
        discriminant = linear**2 + 4 * (size - 2 * n)
        rank_three_cap = max(3, min(n - 1, (isqrt(discriminant) - linear) // 2))
        sharper_triples = triple_cap
        if sharpen:
            for candidate in range(rank_three_cap, 3, -1):
                outside = n - candidate
                forced_missing_degrees = max(0, missing - outside**2 // 4)
                rank_three_fiber = 1 + outside + comb(outside, 2)
                if (
                    (candidate - 4) * size + 4 * shallow - 2 * candidate * n
                    + 2 * forced_missing_degrees
                    <= 2 * (candidate - 2) * rank_three_fiber
                ):
                    rank_three_cap = candidate
                    break
            else:
                rank_three_cap = 3
            good_triples = (missing * (n - rank_three_cap) + 1) // 2
            sharper_triples -= good_triples * (triple_fiber - (n - 3))
        if num3 > sharper_triples * den3:
            continue
        passed += 1
        if 4 * num4 <= (
            4 * good_quadruple_cap + (rank_three_cap - 3) * sharper_triples
        ) * den4:
            raise ValueError(
                f"Numerical survivor: n={n}, missing={missing}, deep={deep}"
            )
    return passed


def main():
    original_count = sum(verify_size(n, 0, False, False) for n in range(13, 64))
    print(f"Original full-pair range, rational scan: {original_count} candidates.")
    for balanced in (True, False):
        count = 0
        for n in range(13, 128):
            sharpen = n <= 34
            maximum = n**2 // 4
            # Above 34 the unsharpened bounds relax as missing co-pairs increase.
            budgets = range(maximum + 1) if sharpen else (maximum,)
            for missing in budgets:
                count += verify_size(n, missing, sharpen, balanced)
        label = "balanced integer" if balanced else "rational Jensen"
        print(f"Triangle-free range, {label} scan: {count} candidates excluded.")


if __name__ == "__main__":
    main()
```
