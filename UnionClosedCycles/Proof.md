# Cyclic rules giving rank injections in union-closed families

Let $V$ be finite. Consider rules of the following form on $X\subseteq V$,

$$
v\in X\quad\Longrightarrow\quad X\cap B\ne\varnothing,
\qquad B\subseteq V\setminus\{v\}.
$$

Call $v$ the root and $B$ the stem. Take $\mathcal F$ to be all solutions of any list of rules. This is a union-closed family containing the empty set. Conversely, for any such family and each nonmember $X$, the union of all members inside $X$ omits some $v\in X$. Impose the rule with root $v$ and stem $V\setminus X$. It excludes $X$ and preserves every member, proving representability.

Complementing the members gives the rooted-set formulation used by [Hachimori and Kashiwabara](https://arxiv.org/abs/2511.19833). Their Conjecture 6.1 asks for an average bound with at most one rule per root. We allow arbitrarily many rules at the same root subject to an order condition. Our method is cyclic parenthesis matching, related to the Boolean lattice chain construction of Greene and Kleitman, *Strong versions of Sperner's theorem*, J. Combinatorial Theory A 20 (1976), 80–88.

## The test

Choose a nonempty cyclically ordered subset $T$ of $V$, of size $m$. Suppose that for every rule rooted at $v\in T$, **some** initial segment of the successors of $v$ in $T$ has a strict majority of its points in the stem. In symbols, for each such rule there exists $1\le r<m$ with

$$
2|B\cap\{v+1,\ldots,v+r\}|>r,
$$

where addition denotes steps around the cycle. Each rule can use its own $r$. There is no restriction on the other roots.

**Theorem 1.** For each $k<m/2$ there is an injection from members having exactly $k$ points of $T$ into members having exactly $m-k$ points of $T$. Each image contains its source and agrees with it off $T$. The same map works simultaneously for every system passing the test for this cycle.

Thus for any nonnegative weights $a(X)$ increasing under inclusion within each fixed outside trace,

$$
\sum_{X\in\mathcal F} a(X)(2|X\cap T|-m)\ge0.
$$

Indeed pair each lower member with its image and keep the nonnegative contributions of all unpaired members. In particular Frankl's conclusion holds with a point in $T$. Every upper subfamily inherits the injections.

## Proof

Write the trace on $T$ as a circular binary word, with one denoting membership. Repeatedly cancel an adjacent $10$ in the remaining circular word until there is no such pair. The positions left are independent of cancellation order. Two different available pairs are disjoint and deleting one preserves the other, so induction on length, comparing through the word after both deletions, proves uniqueness. A surviving word is constant since any mixed circular word has a $10$ transition.

For a lower trace the survivors are exactly $m-2k$ zeros. Flip all these zeros to ones in the original word to get the proposed image. The very same cancellations are still possible since no canceled bit changed. The survivors are now all ones, so these are all the cancellations needed. By uniqueness we can recover the source by flipping the surviving ones back. This proves injectivity on the full layer.

Immediately after any flipped position, **every prefix of the next $m-1$ bits in the image has at least as many ones as zeros**. Indeed cut just after that surviving position. No canceled pair straddles the cut. For each canceled zero its partner one occurs earlier, and every uncanceled bit is a one. Thus a prefix of length $r$ has at most $r/2$ zeros. The stem promised by the test must hit the image within that prefix. This verifies every rule at a newly included position. All requirements of previously selected vertices remain satisfied by enlargement, even outside $T$. This proves Theorem 1.

The same proof allows the cycle order on a fixed $T$ to depend on the outside trace. In a given trace, discard every requirement at a root in $T$ whose stem already meets the selected outside points. It suffices that the remaining requirements pass the test in the order chosen for that trace.

**Theorem 2.** For a single rule rooted on $T$, the prefix condition is exact for preservation by this map on all lower traces with empty outside part.

If the test fails at $v$, form an upper word by selecting $v$ and all its successors outside the stem. After $v$ each prefix has at least as many ones as zeros. Cancel every zero against a previous available one in this linear order, leaving $v$ untouched. This is possible by stack matching, since no prefix runs out of ones and matching the nearest available one gives an adjacent pair after the intervening pairs have been erased. The survivors therefore include $v$ and are all ones. Flip the survivors to zeros. This lower word satisfies the rule because it omits $v$, but its image is the upper word violating the rule.

## Several rules at a root

Take $T=V$ on a cycle of $m\ge13$ points. Require each selected point other than zero to have at least one of its next four successors selected. Require zero, when selected, to have at least two of its next three successors selected by imposing a hit on each pair of the three. All rules pass the test, using $r=1$ away from zero and $r=3$ at zero. The stems at zero have empty common intersection. Every nonempty member has size at least $\lceil m/4\rceil$ since cyclic distances between consecutive selected sites are at most four.

There is no representation of this family on the same points with at most one rule per root. For each pair $P$ of the first three successors of zero, $V\setminus P$ fails but $(V\setminus P)\setminus\{0\}$ succeeds, since only three points are missing. Any rule violated on the former must have root zero, since a different selected root would still violate it on the latter. Its stem must be contained in $P$. A single rule at zero would therefore have empty stem, contradicting viability of the whole cycle.

This gives families with growing minimum nonempty size outside the one-rule class. The argument does not settle the unrestricted conjecture.

