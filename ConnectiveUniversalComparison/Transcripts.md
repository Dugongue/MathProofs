# The largest fixed price of a bounded adaptive strategy

Take a finite collection of binary observations of possible worlds. A world admits a nonempty subset of a finite output alphabet. Every question is available once per branch, at unit cost. Replies may suffer up to $s$ visible erasures and up to $t$ additional flips, where $s,t$ are fixed nonnegative integers. A valid strategy must produce an allowed output even under these errors. Denote the minimum worst-case number of questions by $D$ and the minimum size of a sufficient set of questions fixed in advance by $P$.

## The extremal law

Let $L_{s,t}(d)$ be the largest $P$ among contracts with $D\le d$. Then
$$
 L_{s,t}(d)=(1+o(1))\,2^{d-s}\binom ds
 \qquad(d\to\infty).
$$
For $s=0$ the exact value is $2^d-1$ whenever $d>t$. Arbitrary finite output alphabets are allowed. In particular the fixed number of flips does not affect the leading term. The visible erasures contribute a polynomial factor, even though one can tolerate only a bounded number of them.

### Upper bound

The union of questions at the internal nodes suffices. Given their corrupted replies, follow the tree using those replies. The path incurs no more errors than the whole fixed set. At depth $i$, a reachable transcript has at most $s$ erasures. It is specified by their positions and the other bits. Consequently
$$
 P\le \sum_{i=0}^{d-1}\sum_{j=0}^{\min(i,s)}\binom ij 2^{i-j}.
$$
This is exactly $2^d-1$ for $s=0$. For fixed $s$ the top term $j=s$ contributes at most $2^{d-s}\binom ds$ since $\sum_{i<d}2^i<2^d$. Each lower term is $O_s(2^d d^{s-1})$ for $s\ge1$.

### A contract that forces every address-specific question

Write $d=m+h$, with $h>0$, and assume $m-s>t$. Start with $m$ binary address coordinates. For every $s$-subset $S$ of the address positions and every bit pattern $y$ on their complement, supply a separate full binary tree of depth $h$. Each internal node in each of these trees has its own fresh binary coordinate. Let all strings on all coordinates be admissible worlds, with the corresponding bit readouts.

Every output specifies bits on a subset $R$ of coordinates and is valid at exactly the worlds disagreeing with those bits on at most $t$ positions of $R$. Allow the following outputs.

* For any set of fewer than $s$ omitted address positions, allow every bit pattern on the rest of the address, with no further coordinates specified.
* For any pair $(S,y)$ as above and any root-to-leaf path in its tree, specify $y$ on the surviving address and the successive branch bits on that path's internal nodes.

At least one output is available at each world. The strategy asks the whole address, then uses the first type if fewer than $s$ erasures occurred. Otherwise use the tree indexed by the erased positions and the remaining replies. Erasures are exhausted. Follow its replies to a leaf and return the second type. Every discrepancy with the true world is a flip among the replies, so this works in depth $d$.

**Transcript lemma.** For any observed set $T$ of surviving replies and pattern $z$ there, an output specifying more than $t$ positions is valid for all compatible worlds exactly when every specified position lies in $T$ and agrees with $z$.

Indeed let $u$ count positions of $R$ outside $T$ and let $v$ count disagreements on $R\cap T$. The maximum disagreement with the output over compatible worlds is
$$
 \min\{|R|,u+v+t\}.
$$
Set all hidden specified bits opposite to the proposed output, keep the $v$ disagreements and flip up to $t$ further matching bits. All these choices are available because the world space is the full cube. This proves the lemma.

Now let a fixed query set omit the question at a node of the tree indexed by $(S,y)$. Erase every queried address coordinate in $S$. On the other queried address coordinates reply according to $y$. On queried ancestors of the missing node reply in the direction leading to the node. Give arbitrary bits elsewhere. The transcript is realizable and has at most $s$ erasures.

No output of the first type can work, since at most $m-s$ address coordinates are visible. A working output of the second type would have to specify precisely the $m-s$ coordinates outside $S$, all of which must be present, and give their actual replies by the lemma. This forces $(S,y)$. The same lemma forces its path to follow the visible ancestor bits. An earlier missing ancestor would already prevent success. At the missing node the required bit is unavailable. Thus the fixed set fails.

It follows that
$$
 P\ge \binom ms 2^{m-s}(2^h-1).
$$
Take $h$ tending to infinity with $h=o(d)$, proving the claimed asymptotic equality. For $s=0$ use just one binary tree of depth $d$ without address coordinates and allow its paths as outputs. Each path specifies $d>t$ bits, so the same transcript lemma forces every internal node to be queried in advance. $\square$

## Inverting the law

Let $d_{s,t}(p)$ be the smallest adaptive depth at which some contract forces at least $p$ fixed observations. Taking base-two logarithms of the extremal law gives
$$
 d_{s,t}(p)=\log_2 p-s\log_2\log_2 p+O_{s,t}(1).
$$
Indeed $\log_2 L_{s,t}(d)=d+s\log_2 d-s-\log_2(s!)+o(1)$, and the values at successive integers differ by $1+o(1)$ on this scale. Thus one may keep the visible erasure term even when inverting an integer-valued budget.

For exactly $n$ available coordinates the greatest ratio $P/D$ over nonconstant solvable contracts is
$$
 (1+o(1))\,\frac{n}{\log_2 n}.
$$
For the upper bound combine $P\le n$ with the preceding depth estimate, using that $p/\log_2 p$ is eventually increasing. For the lower bound choose $d=\lceil\log_2 n\rceil+s+2$ and use the construction with $h=\lfloor\sqrt d\rfloor$. There is room for at least $n-m$ internal nodes. Prune the individual trees to leave exactly $n-m$ internal nodes altogether, repeatedly replacing two sibling leaves by their parent. Trees of depth zero are allowed. Every path output still specifies at least $m-s>t$ positions for large $n$. The missing-node proof applies without change, so $P\ge n-m$ while $D\le d$. This establishes the claim.
