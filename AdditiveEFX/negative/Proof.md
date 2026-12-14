# When can a complete EFX partition be chosen before the last valuation is known?

Even when a complete EFX allocation always exists, the partition may have to depend on the last agent's valuation. We give the exact threshold for a single universal partition, a test for families of partitions, and a finite four-agent calculation. The unrestricted additive EFX existence question remains open here.

## 1. The quantifiers

There are $n$ agents and $m$ distinct goods. Valuations are nonnegative, normalized at the empty set and monotone under inclusion. A complete partition consists of $n$ bundles, with empty slots allowed. Its **residuals** are all sets $B\setminus\{g\}$ for a part $B$ and $g\in B$. A part is acceptable to an agent if its value is at least the value of every residual. This includes removing goods worth zero. Assignment to acceptable parts is exactly complete EFX in the strong convention.

Fix $n-1$ valuations. Call a part **available** if the known agents can be matched to acceptable parts leaving that part for the last agent. A menu is a finite family of complete partitions, fixed before the last valuation is revealed. A menu works if every allowed last valuation admits a choice of one of the partitions and an EFX assignment. Both the partition choice and the assignment can depend on that valuation.

For a menu of size one, this is related to [Arunachaleswaran, Barman and Rathi's secretive-agent model](https://arxiv.org/abs/1811.10859). Here the mechanism may assign the last agent an acceptable alternative even when that agent would choose a different favorite. This distinction matters for singleton parts.

**Lemma 1.** A single partition works for every strictly positive additive last valuation if and only if at least one part is available and every part containing at least two goods is available. In that event it also works for every monotone last valuation.

*Proof.* If a nonsingleton $B$ is unavailable, let the last agent put weight $m+1$ on one good in $B$ and weight one elsewhere. Removing a different good from $B$ still leaves more than the value of every other part. Conversely, choose a most valuable available part. Each residual either is empty or comes from an available part, and hence is worth at most the chosen part. Complete the witnessing matching. $\square$

**Lemma 2.** A finite menu works for every monotone last valuation if and only if it has a nonempty subfamily with at least one available part in total and with every residual of that subfamily contained in an available part somewhere in the subfamily.

*Proof.* Sufficiency follows by maximizing the last valuation over all those available parts. For necessity, first discard partitions with no available part. Whenever a remaining partition has a residual contained in no remaining available part, remove the partition and record that residual. At a nonempty fixed point the conclusion holds. If all partitions were removed, let $R_1,\ldots,R_t$ be the residuals in order of removal. Define

$$
v(S)=\max(\{t+1-i:R_i\subseteq S\}\cup\{0\}).
$$

Each recorded residual is nonempty because some available part still existed. Thus $v$ is normalized and monotone. Every available part of partition $i$ contains none of $R_1,\ldots,R_i$, so is valued strictly below $R_i$. This defeats the menu. The case with no initial available parts is immediate. $\square$

For an additive counterexample the removal process must therefore exhaust **all** partitions for **each** choice of the hidden agent. There is also an exact additive test for a fixed choice. For every partition $P$ with available parts, select one residual $R_P$. A defeating additive valuation exists precisely when some such selection admits a common vector $w\geq0$ satisfying

$$
w\cdot(\mathbf1_{R_P}-\mathbf1_A)\geq 1
\qquad\text{for all available } A \text{ of }P.
$$

Indeed, a defeating valuation can select a maximum-value residual in each partition and scale the finitely many strict gaps. Conversely the inequalities give strict defeat. A partition with available parts but no residual forbids a selection. A selected family is infeasible precisely when some nonnegative coefficients, not all zero, combine its difference vectors into a coordinatewise nonpositive vector (linear alternatives). Equivalently, normalize the coefficients to sum to one and intersect the convex hull with the nonpositive orthant. If disjoint, strict separation gives a nonnegative normal and a positive margin. This explains why the monotone obstruction produced by deletion alone need not be additive.

## 2. A sharp threshold

**Theorem.** For every $n\geq3$, every profile of $n-1$ monotone valuations admits a single partition working for all monotone last valuations when $m\leq n+2$. For every $m\geq n+3$, there are $n-1$ strictly positive additive valuations for which a single partition fails even for strictly positive additive last valuations. The examples admit a menu of exactly two partitions for all monotone last valuations.

### Upper guarantee

For $m\leq n$ use singleton and empty parts. For $m=n+1$ or $n+2$, let the known agents take turns picking a favorite remaining individual good. Write $s_i$ for the good picked by agent $i$ and $T$ for the set left over. Every known agent weakly prefers its singleton to any individual good of $T$. When $|T|=2$, leave $T$ available. The same construction works when $|T|=3$ if each agent weakly prefers its singleton to each pair from $T$.

Otherwise, some agent $i$ strictly prefers a pair $D\subset T$ to its singleton. Draw an arrow $a\to b$ between known agents if $a$ strictly prefers $s_b$ to $s_a$. Arrows go to earlier pickers. Choose a directed path from an indegree-zero vertex $r$ to $i$, allowing length zero. No agent strictly prefers $s_r$ to its own singleton. Make the partition with two pairs

$$
D,\qquad C=\{s_r\}\cup(T\setminus D)
$$

and all singletons other than $s_r$. Both pairs are available.

* To leave $D$, give $C$ to $r$ and keep the remaining singletons in place.
* To leave $C$, transfer to each path vertex before $i$ the original singleton of its successor, give $D$ to $i$, and leave all off-path agents in place.

Each known agent weakly improves on its own singleton, which already dominates all residuals of this partition. Apply Lemma 1.

### Six goods force a choice

For goods $A,B,C,D,E,F$ take two known additive rows

$$
u=(3,11,1,3,7,6),\qquad v=(3,1,6,11,7,1).
$$

An empty part cannot work for a strictly positive last agent because some other part then contains at least two goods. The following is the full count of unlabeled nonempty partitions by shape and number of **available nonsingletons**.

| Shape | 0 | 1 | 2 | 3 |
|---|---:|---:|---:|---:|
| 1,1,4 | 15 | 0 | 0 | 0 |
| 1,2,3 | 46 | 14 | 0 | 0 |
| 2,2,2 | 1 | 10 | 4 | 0 |

This small enumeration is part of the proof. To reproduce it, choose each successive part to contain the first unused good, leaving enough goods for the remaining parts. Test all six orders of each partition. Mark the last part whenever the first two pass all single-good deletion inequalities for $u,v$ respectively. Count each marked nonsingleton once. The function `core_test` in [Check.py](Check.py) implements these loops. Every row falls short of the count required by Lemma 1.

Yet two partitions suffice. In the table, each ordered pair gives the assignments to $u,v$ that leave the indicated part available.

| Partition | Available part | Assignment |
|---|---|---|
| $AB,CE,DF$ | $CE$ | $AB,DF$ |
| $AB,CE,DF$ | $DF$ | $AB,CE$ |
| $AB,CD,EF$ | $AB$ | $EF,CD$ |
| $AB,CD,EF$ | $EF$ | $AB,CD$ |

All residuals are covered. In particular, $A,B$ are covered via the second partition and $C,D$ via the first. Apply Lemma 2.

### Extension to every larger size

Add $n-3$ goods $h_j$ and as many new known agents $j$. Add a set $L$ of $m-n-3$ further goods. Each original known row retains the six displayed weights and assigns strictly positive weights totaling less than $1/2$ to all added goods, when present. New agent $j$ assigns $h_j$ weight one and strictly positive weights totaling less than $1/2$ to everything else.

In a universal single partition, every $h_j$ must stand alone. If bundled, its part must be available by Lemma 1, yet agent $j$ would reject every remaining part after deleting a different good from that bundle. With these singletons fixed, at least one of the three remaining parts has at least two original goods. Its residuals force both original known agents to reject every $h_j$ singleton and every part with no original good. Thus in any matching leaving a nonsingleton with at least two original goods available, the new agents occupy the $h_j$ singletons and the original agents each receive an original good.

Strip all added goods. The three core parts are nonempty. Every core nonsingleton was available before stripping and remains available, since a failed core inequality would have a gap of at least one, too large for the added weights to repair. For this argument use the same deleted core good before and after stripping. This contradicts the table.

For the two-partition upper bound, keep each $h_j$ with $j$, append $L$ to $DF$ in the first partition and to $EF$ in the second, and use the same assignments as in the preceding table. Deleting an added good can expose an entire original pair. In the first partition $u(AB)=14>u(DF)=9$ and $v(CE)=13>v(DF)=12$. In the second $u(AB)=14>u(EF)=13$ and $v(CD)=17>v(EF)=8$. When the augmented pair is itself assigned to a known agent, its own residuals are harmless by monotonicity. All other comparisons against residuals of the augmented pairs have sufficient slack by these same inequalities. Both augmented parts are available, so all their residuals are covered. The other residuals are still covered and Lemma 2 applies. $\square$

The threshold concerns the order of the quantifiers. [Mahara](https://arxiv.org/abs/2107.09901) proved ordinary complete EFX existence through $n+3$ goods for general monotone valuations. Our obstruction already occurs inside that range. A counterexample search that only defeats fixed partitions can therefore give a false signal even for additive goods.

## 3. Four agents and ten goods

[Alkassar, Fouz and Mehlhorn](https://arxiv.org/abs/2608.08590) report complete additive EFX through nine goods for four agents. We tested a restricted family at ten goods, leaving the fourth valuation completely free.

**Finite claim.** Let $c$ range over the 80 integer vectors generated by `centers()` in [Check.py](Check.py). Each of the first three agents may independently choose a center, with repetitions allowed, and any additive valuation satisfying $|v(g)-c(g)|\leq1/20$ on every good. A complete EFX allocation exists for every normalized monotone fourth valuation. The same holds on multiplying any known row by a positive scalar.

The list is deterministic and deliberately includes variants of the six-good obstruction, rows with widely varying scales and rows with similar orders. Each coordinate $j$ numbered from zero has the form $1024a_j+2^j$. Distinct subset sums have distinct residues modulo 1024. The sign of every comparison between distinct subsets persists throughout the box since the perturbation changes the difference by at most $10/20$. Consequently the calculation applies throughout the corresponding strict subset-order regions, including independent perturbations of repeated rows.

There are 88,560 unordered triples with repetitions. Of these **86,845** admit a single universal partition and **1,715** require exactly two. No additive defeating fourth row exists in this family.

**Reproduction.** Run `python -B Check.py` with Python 3.10 or later. The program uses integer arithmetic and the standard library.

1. Enumerate all 34,105 partitions into four nonempty parts. Empty parts cannot witness a single universal partition for positive additive rows. Nonempty partitions alone suffice for the upper bounds.
2. For each row and each slot store a bit per partition indicating acceptability. For a nonempty set $X$ and a new good $g$, the highest residual value of $X\cup\{g\}$ is the maximum of $v(X)$ and the sum of $v(g)$ with the highest residual value of $X$. A singleton has residual value zero.
3. For each triple, compute each slot's availability by taking the union of the six matchings to the other three slots, using intersections of the relevant acceptability masks. Test Lemma 1 against the slots of size at least two.
4. For every failed triple, the checker tests two partitions directly using the original deletion inequalities. It tries each of the last four goods as a singleton and appends the other three to $DF$ and $EF$ as above. At least one such choice passes the residual containment test for every failed triple.

The centers are a designed family, with no representativeness assumption. The test excludes a continuum of instances but does not decide unrestricted four-agent existence. In particular, two partitions have not been shown to suffice in general.
