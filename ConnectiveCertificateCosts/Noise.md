# Which observation laws survive lies and erasures?

Let $Q$ be a finite set of binary questions, $X$ a set of admissible worlds, $b(x)\in\{0,1\}^Q$ their true answers, and $A$ a finite nonempty output alphabet. World $x$ accepts a nonempty set $G(x)\subseteq A$. Query each selected coordinate once. Up to $s$ replies can be visibly erased and up to $t$ other bits can be flipped, for fixed nonnegative integers $s,t$. A fixed set $S\subseteq Q$ is **sufficient** if one can return an acceptable output on every possible transcript. This is a worst-case guarantee.

For a hypergraph $\mathcal E$ on $Q$ call $S$ a $d$-cover if $|S\cap E|\ge d$ for every $E\in\mathcal E$. We classify the exact families $\mathcal F$ of sufficient sets, treating the nonconstant case $\varnothing\ne\mathcal F\ne\mathcal P(Q)$. The two constant cases mean respectively that even full observation can fail, or that one output is universally valid.

## 1. Classification

**Theorem.** For arbitrary finite output contracts the realizable nonconstant families are exactly the families of $(s+1)$-covers of some hypergraph subject to the additional requirement that their smallest member have size at least $t+s+1$. For Boolean decisions with a unique required bit in each world, the realizable nonconstant families are exactly the families of $(2t+s+1)$-covers of some hypergraph.

The first size requirement is a property of the whole cover family. Finite world sets suffice in both statements.

**Necessity for general contracts.** Let $\mathcal H$ denote the family for $t$ flips and no erasures. It is upward closed, since extra replies may be ignored. If $|T|\le t$, then every transcript on $T$ can come from every world, so $T\notin\mathcal H$ in the nonconstant case. An observation set $S$ belongs to $\mathcal F$ precisely when
$$
 S\setminus D\in\mathcal H\quad\text{for all }D\subseteq S,\quad |D|\le s.
$$
Indeed, one can condition a decoder on the displayed erasure positions, and conversely the adversary can erase any such set. Thus $|S|\ge t+s+1$. Take as edges the complements of maximal subsets outside $\mathcal H$. Membership in $\mathcal H$ is hitting every edge, so survival of all the deletions is exactly $(s+1)$-coverage.

An alternative description constructs edges directly from the output contract. For every answer $a$ independently choose $x_a$ rejecting $a$ and a full bit vector $z_a$ within Hamming distance $t$ of $b(x_a)$. Take the edge of coordinates nonconstant among the $z_a$. These edges again describe $\mathcal H$ by ordinary hitting. Indeed, missing an edge gives a common transcript that rules out every answer. Conversely an unanswerable transcript supplies one compatible rejecting world per answer and its corrupted replies can be extended by honest bits off the observed set. This description permits repeated or empty edges.

**Sufficiency for general contracts.** Let $\mathcal F$ be the prescribed family of $(s+1)$-covers and assume the size requirement. Define $\mathcal H$ to be the ordinary covers of the same edges with size at least $t+1$. Its members survive all deletions of at most $s$ coordinates exactly in the sense that
$$
 \mathcal F=\{S:S\setminus D\in\mathcal H\text{ whenever }D\subseteq S,\ |D|\le s\}.
$$
Use all binary strings $x$ on $Q$ as worlds, observed directly. Outputs are pairs $(R,p)$ where $R\in\mathcal H$ and $p\in\{0,1\}^R$. A pair is valid at $x$ exactly when $d_H(x|_R,p)\le t$. Every world admits an output. A surviving set $T\in\mathcal H$ with replies $y$ allows $(T,y)$. For $T\notin\mathcal H$ consider any $y$ on $T$ and any proposed answer $(R,p)$. We have $R\setminus T\ne\varnothing$ by upward closure. Choose $x$ disagreeing with $p$ on all of $R\setminus T$ and on at least $\min(t,|R\cap T|)$ coordinates of $R\cap T$, changing at most $t$ bits of $y$ on $T$. To do this, take any such number of coordinates of the intersection, set them opposite to $p$, and retain $y$ elsewhere on $T$. Then
$$
 d_H(x|_R,p)\ge |R\setminus T|+\min(t,|R\cap T|)>t.
$$
Thus no answer works for this transcript. The construction realizes $\mathcal H$ and hence $\mathcal F$. In fact, at every transcript sufficiency depends only on the set of coordinates that survived.

**Boolean decisions.** For each pair of worlds requiring opposite outputs take its disagreement set as an edge. Two such worlds can produce a common transcript on $S$ exactly when they differ on at most $2t+s$ selected coordinates. They can erase up to $s$ disagreements and split the remaining ones into two sets of size at most $t$, corrupting one set in each world. Conversely the triangle inequality on the surviving coordinates gives the bound. A transcript is unanswerable exactly when both outputs are forced by some respective compatible worlds. Thus the stated multicover condition is necessary. For sufficiency require zero at the zero string and one at each edge indicator. These are the only worlds needed. $\square$

In particular the arithmetic multiple-coverage theorem applies to both classifications. For a $d$-cover family on edges of maximum size $N$, assign independent prime square roots to the coordinates. Use the product of the fields belonging to the edges, acting with multiplicities $2^{N-|E|}$ on their regular representations. The minimum number of fixed observations is the base-two logarithm of the least field degree reducing the probe threshold to at most $2^{N-d}$. This is a statement about a faithful encoding of fixed observation sets. An adaptive tree has a different price, as Section 3 illustrates.

## 2. The number of outputs is a covering-array invariant

Let $n=|Q|\ge t+s+1$ and $k=t+1$. Consider the particular family
$$
 \mathcal F=\{S:|S|\ge k+s\}.
$$
A binary covering array of strength $k$ on $n$ columns is a list of rows in $\{0,1\}^n$ whose projections on any $k$ columns contain every binary pattern.

**Theorem.** The least possible number of output symbols in a contract realizing this family equals the least possible number of rows in a binary covering array of strength $k$ on $n$ columns.

*Proof.* In any realization choose one rejecting world for each answer, possible since the empty set fails. Take its bit vector as a row. Every $k$-set $T$ suffices under $t$ flips alone, since one can extend it by $s$ coordinates and erase those. If some pattern were missing among the rows on $T$, its bitwise complement would be within $k-1=t$ flips of every chosen rejecting world. The common transcript would admit no answer. Thus the rows form the required array.

Conversely, make one world and one answer per row. Each world rejects just its own answer. At least $2^k$ rows are necessary, so each world accepts some answer. Given any surviving $k$ coordinates, choose a row projecting to the complement of the replies there. This row's world is impossible, so its answer is valid throughout the compatible worlds. Fewer than $k$ surviving coordinates allow every world. This proves the result. $\square$

**Sharp boundary for the smallest alphabet.** For $k\ge2$, the lower bound $2^k$ is attained precisely for $n\le k+1$. Use all $k$-bit strings and, when needed, append their parity bit. Conversely equality forces every $k$-column projection to be a bijection. Index the rows by their first $k$ bits. Each extra column must flip whenever any one indexing bit is flipped, by replacing that column of the index by the extra column and using bijectivity. Hence each extra column is parity or its complement. Two extra columns cannot coexist since their joint projection misses two patterns. For $k=1$ two rows, all zeros and all ones, work at every length.

## 3. Adaptive questions can avoid almost all of the fixed cost

Fix $s\ge1$ and $t\ge0$. Take $m\ge t+1$ groups, each with one question $x_i$ and $h$ disjoint sets $Y_{ij}$ of $s$ private questions each. All questions cost one. Put
$$
 E_{ij}=\{x_i\}\cup Y_{ij},\quad 1\le i\le m,\quad 1\le j\le h.
$$
Use the full-cube contract from Section 1 for these edges. Each edge has size $s+1$, so every fixed sufficient set must contain all $m(1+hs)$ questions.

Ask all $x_i$. For each erased $x_i$, visit every $Y_{ij}$ of that group and ask new questions from it until one survives. At least one survives since the group has already incurred an erasure at $x_i$. The surviving questions hit every edge and number at least $m\ge t+1$. The full-cube rule therefore gives a valid answer even under $t$ flips. There are at most $s$ affected groups, at most $sh$ successful private replies and at most $s$ extra erasures. Thus adaptive price is at most $m+sh+s$. Taking $m=h$ arbitrarily large gives an unbounded ratio at fixed noise budgets.
