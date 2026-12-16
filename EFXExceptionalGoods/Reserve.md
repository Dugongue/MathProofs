# Removing all ranking agreement from the exceptional-goods construction

**Theorem.** Let $n\ge2$ agents have nonnegative additive valuations. Partition the goods into a nonempty set of ordinary goods and at most $n$ exceptional goods. Write $\ell_i>0$ and $M_i$ for the minimum and maximum ordinary values in row $i$, and let $H=2^{n-1}-1$. Assume

$$
 M_i-\ell_i\le\frac{\ell_i}{n(3n+4H)}
$$

and that each agent values every exceptional good at least as much as her most valuable ordinary good. Then there is a complete EFX allocation.

There is no bound on the number of ordinary goods or on the exceptional values. Agents may disagree on every comparison between ordinary goods and on every comparison between exceptional goods. The assumption that the two sets have a common boundary is important. The proof also applies to more than $n$ exceptional goods under the condition on lots stated below.

Here EFX means that each agent values her own bundle at least as much as any other bundle after any single deletion. Allocations assign each good once. We give an existence proof without a running time claim.

## Where rounding causes difficulty

Use the matching, price and quota construction in [Classes](Classes.md), through the choice of the number $t$ of spare goods. We recall the needed bounds to make the rest of the argument explicit. Write $\Delta_i=M_i-\ell_i$ and let $\mu_i$ be the mean ordinary value in row $i$.

Group the exceptional goods into $n$ labeled lots, including empty lots, at most one good in each. Match them to the agents to maximize the sum of the winning bids, where agent $i$ bids the lot's value divided by $\mu_i$. Let $a(i)$ be her matched lot. Choose supporting prices $p_j$ and a level $\lambda$ as in the linked proof. Set

$$
 q_j=\max(0,\lfloor\lambda-p_j\rfloor).
$$

Lots with $p_j\le\lambda$ are eligible. Call their number $L$ and the agents initially matched to them active. If $r$ is the number of ordinary goods, the excess $t=r-\sum_j q_j$ satisfies $0\le t<L\le n$. Every ineligible lot is a singleton and stays with its original owner throughout. For the version with more exceptional goods one may start with any partition into $n$ lots provided that each ineligible lot is a singleton.

Set aside **any** $t$ ordinary goods. Use the rounding lemma from the linked proof to attach the other ordinary goods to the lots in the prescribed counts. Call the resulting bundles bases. Let $B_j^0$ be the initial base with label $j$. For every eligible $j$ and every observer $i$,

$$
v_i(B_j^0)-v_i(B_{a(i)}^0)
\le
\begin{cases}
(1-1/n)\mu_i+(3n-1)\Delta_i & i\text{ active},\\
-\mu_i/n+(3n-1)\Delta_i & i\text{ inactive}.
\end{cases} \tag{1}
$$

Indeed the normalized price comparison has upper bound $1-1/n$ for an active agent and $-1/n$ otherwise. Rounding two rows costs at most $2n\Delta_i$. Removing the reserve changes the mean by at most $t\Delta_i/r$, multiplied by a quota difference of at most $r$. If there are no goods to round, all quotas are zero.

The difficulty is that giving an arbitrary extra good to a base can break EFX for an observer receiving no extra good. We select those observers first. Each chooses a base taking account of all changes a later recipient might make, including the effect of a deletion.

## Choice with replacements

If $t=0$, (1) already proves EFX. Suppose $t>0$. We make $s=L-t\le n-1$ commitments, assigning one active agent a final bundle at each step. The other $t$ active agents will receive one extra good each. At a step with $u$ commitments still to make, including the current one, allow

$$
 K=2^{u-1}
$$

ordinary replacements. This equals one plus the sum of all later allowances. The sum of the allowances over the entire proof is $2^s-1\le H$.

Each remaining agent provisionally owns one remaining eligible base. For each such agent $i$ and each such base $B$, consider the best value she could get from $B$ by replacing at most $K$ of its ordinary goods, one for one, with ordinary goods from the other remaining bases or the reserve. The exceptional lot stays fixed. These are hypothetical choices. Different agents may be considering the same goods.

Each agent points to the provisional owner of a base maximizing her best attainable value. A finite directed graph with one outgoing arrow at each vertex has a cycle, possibly a loop. Rotate provisional ownership along one such cycle so each participant receives the base she pointed to. Choose one participant to commit. Carry out **only her** preferred replacements. Return one displaced ordinary good to the origin of each incoming good, including the reserve when appropriate. The committed agent and her resulting bundle now leave the procedure.

Choose the replacements so that every displaced good is worth at most every incoming good to the committing agent. This is possible by taking the cheapest goods of her chosen base out, the best available goods in, and making only strictly beneficial exchanges. All ordinary counts and the size of the reserve are preserved. No committed bundle is touched again.

At the end append a different reserve good to each of the $t$ remaining bases, in any order, and leave them with their provisional owners.

## Why the earlier choices suffice

Fix an agent $i$ at her commitment step and another base $B$ that will eventually receive a bonus. Look at its final bundle with one good deleted. It suffices to consider deletions of ordinary goods because all exceptional goods are worth at least as much as every ordinary good to $i$, and the bonus is ordinary.

Such a remainder contains the same exceptional lot and the same number of ordinary goods as $B$ had when $i$ chose. We claim its value to $i$ is at most what she could have attained from $B$ at that step.

First compare with the state of $B$ **just after** her own exchanges. Every later exchange can introduce at most one new good into $B$ per replacement. The final bonus introduces at most one more. Therefore the remainder contains at most $K$ ordinary goods outside that post-exchange base.

Now undo the effect of her own exchanges on the comparison. Each displaced good she sent into $B$ that is still in the remainder can be replaced, for this comparison only, by the corresponding good she took from $B$. That good is in her fixed bundle and so cannot already occur in the remainder. These replacements are distinct and weakly increase the remainder's value to her. The resulting hypothetical bundle has at most $K$ ordinary goods outside the **pre-exchange** base $B$. They were all available at her step, since earlier committed bundles and ineligible lots never move. Thus it was among her possible choices. She took a maximizing choice, proving the claim.

In particular, every committed agent passes all deletion comparisons to every eventual bonus recipient. This part used no bound on the spread of ordinary values.

## Paying for changes in the other comparisons

Write $B_j$ for a final base before bonuses, and $C_i$ for the final base held by agent $i$, also before bonuses. For each observer $i$, any one labeled base changes in value by at most $H\Delta_i$ over the procedure. For a provisional owner, a rotation can cost at most $K\Delta_i$ in her own row. Indeed her chosen base with its best replacements is at least as good as keeping her current base, and realizing those replacements adds at most $K\Delta_i$. The actual exchanges by the committing agent can cost her at most another $K\Delta_i$. Thus

$$
 v_i(C_i)\ge v_i(B_{a(i)}^0)-2H\Delta_i.
$$

Inactive agents never lose anything. Combining these estimates with (1) gives, for every eligible label $j$,

$$
 v_i(B_j)-v_i(C_i)\le
 \begin{cases}
 \ell_i-\Delta_i & i\text{ active},\\
 -\Delta_i & i\text{ inactive}.
 \end{cases} \tag{2}
$$

For the first line use $\mu_i\le\ell_i+\Delta_i$ and $(3n+4H)\Delta_i\le\ell_i/n$. For the second use $\mu_i\ge\ell_i$.

A deletion from a base with no bonus reduces its value by at least $\ell_i$ whenever a deletion is possible. A deletion from a base with a bonus leaves at most its base value plus $\Delta_i$. Thus (2) protects all observers against bases without bonuses and all inactive observers against bases with bonuses. An observer who receives a bonus gains at least $\ell_i$, enough by (2) even against another bonus recipient. The remaining comparisons are exactly the ones proved by the choice argument. Ineligible singletons leave nothing after deletion.

All goods have been assigned, proving complete EFX. The size of the replacement allowances explains the stronger spread assumption relative to the common-bottom-list theorem. The argument does not settle unrestricted additive EFX.

## More exceptional goods

The condition on ineligible lots has a useful consequence that can be checked directly on values, without choosing prices first. Keep the ordinary spread bound and the requirement that all exceptional goods rank above or tie every ordinary good. Allow any number of exceptional goods. Partition them into $n$ lots such that for every lot $A$ containing at least two goods and every agent $i$,

$$
 v_i(A)\le \lfloor r/n\rfloor\,\mu_i.
$$

There is still no upper bound on the values of singleton lots. Under these hypotheses complete EFX exists. For instance one can put as many as $n-1$ exceptional goods of unrestricted value into singleton lots and put the remaining exceptional goods together if they meet the displayed bound.

To see this, normalize the minimum supporting price to zero. The owner of any lot in the matching could instead demand a zero-price lot of nonnegative value. Thus the price of her matched lot cannot exceed her own normalized bid. Every nonsingleton lot has price at most $\lfloor r/n\rfloor$. In the residue class of levels used in the quota construction, take the first level at least $\lfloor r/n\rfloor$. It is strictly below $\lfloor r/n\rfloor+1$, so no quota exceeds $\lfloor r/n\rfloor$ and their sum is at most $r$. The chosen level is at least this large. Every nonsingleton lot is therefore eligible, as required.
