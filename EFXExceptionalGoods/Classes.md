# Complete EFX with several exceptional goods

Suppose some goods can have extremely high values, and agents may disagree about which of these goods are most valuable. We assign the exceptional goods by a maximum-weight matching. The prices supporting that matching determine how many ordinary goods each agent receives. The main difficulty is that those numbers must be integers and the goods used to pay them can differ in value.

We give a sufficient condition for any number of agents and any number of ordinary goods. A second result allows completely different rankings of the goods. The general additive EFX problem remains open.

## The guarantee

There are $n\ge 2$ agents with nonnegative additive values. We write $v_i(g)$ for the value of a single good. A complete allocation partitions all goods into bundles $B_i$. It is EFX if

$$
v_i(B_i)\ge v_i(B_j\setminus\{g\})
\qquad\text{for all }i,j\text{ and all }g\in B_j.
$$

There are $r\ge 1$ ordinary goods in a set $R$. Write

$$
\ell_i=\min_{g\in R}v_i(g)>0,\qquad
M_i=\max_{g\in R}v_i(g),\qquad
\Delta_i=M_i-\ell_i,\qquad
\mu_i=v_i(R)/r.
$$

**Theorem 1.** Suppose there are at most $n$ exceptional goods, each worth at least $\ell_i$ to each agent $i$. Assume

$$
M_i\le \left(1+\frac{1}{3n^2}\right)\ell_i
\qquad\text{for every }i.
$$

Suppose the agents agree on an ordered list of $\min(r,n-1)$ ordinary goods at the bottom of the entire inventory. In other words, every listed good is weakly below every unlisted good in every row, and the same listing is weakly decreasing for all agents.

Then a complete EFX allocation exists.

The value of each exceptional good can be arbitrarily high, even for several agents competing for it. No preference order outside the indicated list is required. For instance, the list may consist of identical copies of a cheapest good, with every other ordinary good of a different type. The numerical bound is independent of $r$.

The proof also gives a version for more than $n$ exceptional goods by grouping them into lots. We specify the additional price condition below.

## Rounding ordinary goods with prescribed bundle sizes

**Lemma.** Let $P$ be a nonempty set of ordinary goods. Let $q_1,\ldots,q_n$ be nonnegative integers summing to $|P|$. There is a partition into sets $P_j$ of sizes $q_j$ such that

$$
\left|v_i(P_j)-q_j\frac{v_i(P)}{|P|}\right|\le n\Delta_i
\qquad\text{for all }i,j.
$$

**Proof.** Start with the fractional matrix having entry $q_j/|P|$ in row $j$ and column $g\in P$. Keep each column sum one and each row sum $q_j$. Initially preserve all $n$ value sums on every row as well. Integral entries are fixed permanently. A row may later lose its value constraints, but keeps its cardinality constraint.

Suppose there are $F>0$ strictly fractional entries in $C$ columns and $A+B$ rows, with $A$ of these rows still retaining their value constraints. If the homogeneous constraints on these entries admit a nonzero direction, move along it until another entry reaches zero or one. Otherwise the rank bound gives

$$
F\le C+A+B-1+nA.
$$

Indeed, the row and column sum equations have one common dependence. Every fractional column and row contains at least two fractional entries since its residual sum is integral. In particular $2C\le F$, so

$$
F\le 2(n+1)A+2B-2.
$$

It follows that $A>0$ and some row still retaining its value constraints has at most $2n+1$ fractional entries. Drop its value constraints. Each step either fixes an entry or drops a row's value constraints, so the procedure terminates.

At the moment a row is dropped, let its $s\le 2n+1$ fractional entries sum to $k$. The final row selects exactly $k$ of those entries. The total mass moved from the other entries to the selected entries is at most $\min(k,s-k)\le n$. Moving one unit of mass changes the value in row $i$ of the valuation profile by at most $\Delta_i$. This proves the bound. $\square$

## Matching, prices and integer quotas

Form $n$ lots $H_j$ by putting one exceptional good in each of as many lots as needed and leaving the rest empty. Normalize the bids by the observer's own mean ordinary value,

$$
w_{ij}=v_i(H_j)/\mu_i.
$$

Choose a bijection $a$ from agents to lots maximizing $\sum_i w_{i,a(i)}$. There are real prices $p_j$ satisfying

$$
w_{i,a(i)}-p_{a(i)}\ge w_{ij}-p_j
\qquad\text{for all }i,j.
$$

Indeed, draw an arc from $a(i)$ to $j$ of weight $w_{ij}-w_{i,a(i)}$. No cycle has positive weight, since cyclic reassignment would improve the matching. Give every vertex a zero-weight incoming arc from a new source. Maximum path weights from this source are finite and satisfy the desired inequalities.

On the circle of circumference one, the $n$ fractional parts of $-p_j$ have an empty gap of length at least $1/n$. Rotate the points so the first point after this gap is zero. Thus for some $\lambda$ all the fractional parts

$$
f_j=\lambda-p_j-\lfloor\lambda-p_j\rfloor
$$

belong to $[0,1-1/n]$. Changing $\lambda$ by an integer preserves this property. Choose the largest such integer shift for which

$$
q_j=\max(0,\lfloor\lambda-p_j\rfloor),\qquad \sum_j q_j\le r.
$$

Call a lot eligible if $\lambda-p_j\ge0$. Let $L$ be the number of eligible lots, and let $t=r-\sum_j q_j$. Increasing $\lambda$ by one would increase the sum by exactly $L$, including one unit for each eligible lot currently at zero. Therefore

$$
0\le t<L\le n.
$$

For every target lot $j$ that is eligible, the normalized comparison satisfies

$$
w_{ij}+q_j-w_{i,a(i)}-q_{a(i)}
\le
\begin{cases}
1-1/n &\text{if }a(i)\text{ is eligible},\\
-1/n &\text{otherwise}.
\end{cases}
$$

For the first case the price inequality bounds the left side by $f_{a(i)}-f_j$. For the second, $\lfloor\lambda-p_{a(i)}\rfloor\le-1$, and replacing this negative integer by zero improves the observer's position by at least one. In particular, an ineligible lot cannot be empty since there is an eligible lot and bids are nonnegative.

## Allocating the ordinary goods

Set aside the last $t$ ordinary goods of the common list. More generally, once $t$ is known it suffices to have any set of $t$ ordinary goods weakly below all goods outside the set in every row. No internal order is needed within this particular set.

Write $P$ for the remaining $r-t$ ordinary goods. Apply the lemma with quotas $q_j$ and attach $P_j$ to $H_j$. If $P$ is empty all quotas are zero and the ordinary parts are empty. When $P$ is nonempty,

$$
\left|\frac{v_i(P)}{|P|}-\mu_i\right|\le \frac{t}{r}\Delta_i.
$$

This follows by expressing the full mean as the weighted average of the two means, with the case $t=0$ immediate. Consequently the actual value difference between any two bundles differs from its prediction with ordinary goods valued at $\mu_i$ by at most

$$
(2n+t)\Delta_i\le (3n-1)\Delta_i\le \frac{\ell_i}{n}-(1-1/n)\Delta_i.
$$

The $2n$ term pays for rounding two rows. The $t$ term uses $|q_j-q_{a(i)}|\le r$. The final inequality follows from $3n^2\Delta_i\le \ell_i$.

Let agent $i$ receive the augmented lot indexed by $a(i)$. For every target that is eligible, the preceding estimates give

$$
v_i(B_j^{\rm lot})-v_i(B_i)\le
\begin{cases}
\ell_i &\text{if }a(i)\text{ is eligible},\\
0 &\text{otherwise},
\end{cases}
$$

where $B_j^{\rm lot}=H_j\cup P_j$. Indeed, in the first case the upper bound is $(1-1/n)\mu_i+(2n+t)\Delta_i\le\ell_i$. In the second case it is $-\mu_i/n+(2n+t)\Delta_i\le0$. Deletion from an eligible bundle removes at least $\ell_i$. Every ineligible bundle is a singleton, so the allocation so far is EFX.

Among the agents holding eligible lots, draw an arc from each observer to every agent whose bundle she strictly prefers to her own. Rotate bundles along any directed cycle so that every participant strictly improves. The collection of eligible bundles is unchanged and no agent loses value. Thus the displayed bounds persist. This reaches an acyclic graph since there are finitely many permutations.

Give one reserved good to each of the first $t$ agents in topological order. These recipients exist since $t<L$. No eligible nonrecipient previously envied a recipient, because an arc would run backwards in this order. No ineligible agent envied any eligible bundle. Each recipient gains at least $\ell_i$ in her own row, covering any earlier envy of an eligible bundle. Thus everyone now values her own share at least as much as each recipient's previous bundle. Deleting any one good from an augmented bundle leaves at most its previous value because the added good is weakly cheapest. Comparisons with untouched bundles remain valid. This proves the conclusion whenever the indicated reserve is available.

The order hypothesis can therefore be dropped whenever $t=0$. More generally the lots may themselves be arbitrary bundles of exceptional goods if every ineligible lot is a singleton. The same argument applies verbatim. For example, all lots are eligible if

$$
r\ge \sum_j\lceil p_{\max}-p_j\rceil,\qquad p_{\max}=\max_j p_j.
$$

Indeed, the first allowed shift with $\lambda\ge p_{\max}$ puts $\lambda$ strictly below $p_{\max}+1$, so each quota is at most the corresponding ceiling. The chosen shift is at least this large. This gives a sufficient supply condition with no bound on the number of exceptional goods.

## Different rankings with no common bottom list

The following test gives a larger permitted spread when integer quotas can balance the normalized bids directly.

**Theorem 2.** Allow any partition of the exceptional goods into $n$ lots, with empty lots permitted. Assume that each exceptional good is worth at least $\ell_i$ to each agent $i$. Suppose there is a bijection $a$ and nonnegative integer quotas $q_j$ summing to $r$. Define

$$
D_i=\max_j\left(w_{ij}+q_j-w_{i,a(i)}-q_{a(i)}\right).
$$

If $\mu_iD_i+2n\Delta_i\le\ell_i$ for every $i$, a complete EFX allocation exists. In particular, when all $D_i=0$, it suffices that $M_i\le(1+1/(2n))\ell_i$.

**Proof.** Apply the rounding lemma directly to $R$, with no reserve. The actual envy gap in row $i$ toward any other bundle is at most $\mu_iD_i+2n\Delta_i$. Deleting any good covers this gap. $\square$

**One exceptional good.** Suppose the largest and second largest of its normalized values are $w_1\ge w_2$. For any nonnegative integer $k$ with

$$
0\le d=nk-r\le k,\qquad w_2\le d\le w_1,
$$

give the good to an agent attaining $w_1$ with quota $k-d$ and give everyone else quota $k$. The owner values the exceptional good at least as much as the $d$ missing units of mean ordinary value. Every other agent values it at most that much in her own units. Thus all $D_i=0$ and the preceding spread bound suffices. The ordinary rankings can differ in every row, including at the very bottom.

For example, if $w_1-w_2\ge n$ and $r\ge(n-1)(w_2+n)$, take $k=\lceil(r+w_2)/n\rceil$. Then $w_2\le nk-r<w_2+n\le w_1$, while $(n-1)k\le r$. This gives an order-free range even when every agent values the same exceptional good very highly.

**Corollary for every supply size.** With one exceptional good, let $\rho=1+1/(2n)$ and assume $M_i\le\rho\ell_i$ in every row. If $w_1\ge\rho(w_2+n)$, complete EFX exists for any $r$ without any agreement on rankings.

**Proof.** The preceding choice of $k$ handles $r\ge(n-1)(w_2+n)$. Otherwise let the agent $h$ attaining $w_1$ take the exceptional good alone. The other $n-1$ agents draft ordinary goods in a fixed order, each picking a favorite remaining good on each turn. At the end, if only part of a round fits, give these final turns to the **last** agents of that order. After any deletion, each ordinary bundle contains at most $\lceil r/(n-1)\rceil-1$ goods. Its value to $h$ is therefore at most

$$
\frac{r}{n-1}M_h \le \rho(w_2+n)\mu_h\le w_1\mu_h.
$$

To verify EFX among the drafters, compare an observer to a longer bundle. She picked earlier in each full round, so her corresponding picks cover the retained goods. If a full-round pick was deleted, use its counterpart for the final extra pick. Against a bundle no longer than her own, cover each retained pick after round one with her pick of the preceding round. If the first pick survives, she has at least two unused picks to cover it since $M_i\le2\ell_i$. This proves the corollary. $\square$

These conditions do not settle additive EFX for unrestricted valuation profiles. The spread bound controls the loss when mean-value quotas are converted to indivisible goods. The bottom-list assumption in Theorem 1 is used only for the final remainder.
