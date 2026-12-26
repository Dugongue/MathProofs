# A bounded-depth game for certifying robust bases

We give a singly exponential bound in a polynomial of the rank for deterministic matrix repair at the sharp mixed threshold. The improvement is at the certification stage, where exhaustive searches over subsets of large samples would give a doubly exponential parameter factor. A general result for hidden configurations of subspaces suffices.

## 1. A one-sided estimate of a transversal number

Suppose there are $n$ sites, an integer $r\ge1$, and a family $\mathcal B$ of acceptable sets of at most $r$ different sites. We can test membership of individual sets. Let $h$ be the fewest sites whose removal kills every acceptable set, with $h=0$ if the family is empty. Assume the empty set is not acceptable.

For any assignment of subspaces $V_i$ of a common space of dimension $j$ with $1\le j\le r$, let $d(V)$ be the minimum number of sites seen by a nonzero linear functional. A functional sees site $i$ if it does not vanish on $V_i$. Say the assignment is compatible if every spanning set of at most $r$ sites contains an acceptable set. This includes hidden configurations where all nontrusted sites have been replaced by zeros.

**Theorem 1.** Given $0<\epsilon\le1$, one can compute a rational $L$ satisfying
$$
 d(V)-\epsilon n\le L\le h
$$
simultaneously for all compatible assignments. No assignment need be supplied, and the assignments may use different fields and dimensions. The number of elementary operations and membership tests is at most
$$
 ((r+2)/\epsilon)^{O(r^3)}n^{O(1)}.
$$
It suffices to use a dyadic tolerance within a factor two below the input tolerance.

### The game on a small list

Consider first a list of $b$ positions, allowing repeated copies of sites and dummy zero positions. A set of positions wins if the real sites present contain an acceptable set. Call the local hitting cost $h_*$, counting copies separately.

For an integer $0\le c\le b$, declare a sequence of $r$ positions safe if it does not win. Define safety backwards. A shorter sequence is safe when at least $b-c$ of its one-position extensions are safe. Allow repetitions, including immediate repetition. Let $l_*$ be the least $c$ at which the empty sequence is safe. This exists by $c=b$.

If $c$ positions hit all wins, every sequence confined to the other positions is safe by backwards induction. Hence $l_*\le h_*$. Conversely take a compatible assignment with local minimum weight $d_*$. If $c<d_*$ and the empty sequence were safe, build a safe sequence increasing the span at each step until full. A proper span has at least $d_*$ positions outside it by applying a separating functional. At most $c$ extensions are unsafe. Thus a safe increase always exists. Full span is reached by depth $j\le r$, and a safe sequence can still be extended to depth $r$ since $c<b$. But a full-span sequence wins by compatibility, a contradiction. Hence
$$
 d_*\le l_*\le h_* .
$$
All the games can be evaluated in $(b+1)^{O(r)}$ operations and tests by traversing the sequence tree, testing the at most $2^r$ subsets of real sites at a leaf. There is no need to find an optimal hitting set.

### Keeping the sample size singly exponential

Use [Exact Rank Mixed Repair, Lemma 2](../ExactRankMixedRepair/ExactRank41.md) with tolerance $\alpha=\epsilon/C$, where $C$ is its absolute padding factor. It pads to $M\le Cn$ and gives one sample per padded site of common length $b$. Each padded site occurs $b$ times overall. For any assignment padded by zeros, the sum of local minimum weights divided by $b$ is at least $d(V)-\alpha M$, by subtracting the average mass of a largest proper flat from one.

We spell out the parameter cost implicit in that lemma. Its graph has fixed constant degree and centered norm at most $1/4$. The induction on flat dimension uses
$$
 \delta=\alpha/(4r),\qquad \rho=\delta/(16r).
$$
The base step needs $16^{-t}\le \rho\delta^2$. At dimension $l$ the list bound is $B=\delta^{-l}$. Given a working length $t$ for dimension $l-1$, enlarge it if needed to satisfy
$$
 16^{-t}/\delta^2<\rho\delta/8.
$$
The additional walk length $u$ need only satisfy
$$
 16^{-u}/(\delta/4)^2\le\rho/3,\qquad
 4^{-u}\sqrt B<\rho\delta/8.
$$
These are the exceptional-set and chosen-name estimates of that proof. Thus one can take total length $O(r^2\log((r+2)/\epsilon))$, including all induction steps. Enumerating all walks gives
$$
 b\le ((r+2)/\epsilon)^{O(r^2)}.
$$

Set $L$ equal to the sum of the game values divided by $b$. Deleting all copies of a globally optimal hitting set bounds this by $h$. The lower bound follows from the local inequalities and the sampling guarantee. The game bound and sample size prove the complexity assertion. $\square$

## 2. Consequences for simultaneous repair

**Theorem 2.** For symmetric bilinear arrays over any field, let $p$ sites admit unrestricted incident errors and let $a$ blocks per row site be wrong on the remaining trusted square. Let the ideal have rank at most $r$ and each nonzero row combination have site support at least $\Delta$. If
$$
 \Delta>\max\{3p,2p+2(r+1)a\},
$$
one can deterministically produce a symmetric matrix of the true rank agreeing simultaneously on every admissible trusted square in
$$
 (r+2)^{O(r^3)}N^{O(1)}
$$
operations. The equivariant version holds under the additional condition $\Delta>3p+2a$.

Use [Exact Rank Mixed Repair](../ExactRankMixedRepair/ExactRank41.md), replacing its sample hitting costs by the game above. More explicitly, fix a candidate and a requested site. Its pool has size $m\le r\Delta$. Acceptable sets are valid candidate bases whose verified domain contains that site. On a genuine candidate and trusted request the candidate row spans inside the trusted pool, with all other pool sites set to zero, form a compatible assignment. Indeed a spanning subfamily has a basis of at most the rank many sites, and every such trusted basis is valid for this request. Its minimum weight is at least $\Delta-p$ by the pool extraction. With $\epsilon=1/(8r)$, Theorem 1 gives
$$
 L\ge \Delta-p-\Delta/8>p.
$$
Conversely $L>p$ guarantees a basis contained in the unknown trusted set even for an arbitrary candidate, because its complement has size at most $p$. These are exactly the completeness and soundness properties used in the cited proof. All subsequent frame comparisons, products and the optional equivariant completion are unchanged. Validity tests and candidate generation cost $(r+2)^{O(r^2)}N^{O(1)}$ by the hidden span procedure and whole-site solves of [Rank-Only Mixed Repair, Section 1](../RankOnlyMixedRepair/RankOnly40.md). This yields the stated bound.

**Theorem 3.** In the rectangular model of [Rectangular Rank Repair](../RectangularRankRepair/RectRank42.md), let $p,q$ count row and column site omissions, $a,b$ the remaining errors per row and column site, and $D,E$ the lower bounds on nonzero column and row supports. Under
$$
 D>2p+2b,\qquad E>2q+2(r+1)a,\qquad
 (D>3p\ \text{or}\ E>3q),\qquad D>(2+\eta)p
$$
for $0<\eta\le1$, the analogous simultaneous rank-preserving output takes deterministic
$$
 ((r+2)/\eta)^{O(r^3)}N^{O(1)}
$$
operations.

Indeed the two requested sides use the same pool of size at most $rD$. Use $\epsilon=\eta/(8r)$. The completeness lower bound is $D-p-\eta D/8>p$, while the same hitting upper bound guarantees a genuine row basis for either requested side. The remaining proof and comparisons are unchanged. $\square$

The game permits different excluded positions after different prefixes. What makes that relaxation sufficient is the minimum support guarantee at every proper span, even one chosen adaptively.
