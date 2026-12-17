# Complete additive EFX under uniform replication

**A separation theorem for indivisible goods with arbitrary multiplicities**

## Result

Fix $n\ge 2$ agents with nonnegative additive valuations. A type is a column of the valuation matrix. There can be any finite number of types. Different copies are separately allocable, with no constraint on how many copies one person can receive. An allocation $(B_i)$ is complete if it partitions the goods. We require
$$
 v_i(B_i)\ge v_i(B_j\setminus\{g\})
 \qquad(i,j,\ g\in B_j).
$$
This is the strong form of envy-freeness up to any good (EFX), including deletions worth zero to the observer.

**Theorem 1.** Suppose the largest positive item value divided by the smallest positive item value in each nonzero row is at most $K\ge1$. Set
$$
 H=2^n,\qquad \delta=(200n^4H)^{-1},\qquad
 \xi=\delta/(4nK(10n^5)^n),\qquad
 F=\left\lceil 10^6 n^{12}HK/\xi^2\right\rceil .
$$
A complete EFX allocation exists if each type has at least $F$ copies. The threshold is independent of the number of types, the relative supplies, the number of zero entries and the separation between different preferences. For rational inputs the construction runs in polynomial time with the goods listed individually.

**Corollary.** For every fixed finite nonnegative additive valuation matrix, *every* multiplicity vector in a sufficiently far positive orthant admits complete EFX. In particular every sufficiently large replication works, without a divisibility condition.

In fact only a small collection of types needs the abundance hypothesis. Discard zero rows and all-zero columns temporarily. Normalize each remaining row $a_i$ to have maximum one. Put $A=10n^5$. At radius $s$ join agents whose rows have sup distance at most $s$. Among the $n$ successive intervals from $\xi$ to $A^n\xi$, with endpoints in ratio $A$, choose a pair $(s,As)$ for which the component partition is identical at both endpoints. Such a pair exists because there can be at most $n-1$ strict coarsenings. Use those components as the groups.

**Theorem 2.** It suffices to have $F$ copies of each type in the following list.

* For each agent take one type attaining her maximum and one attaining her **minimum positive** value.
* For each pair in different groups take one type on which their normalized values differ by more than $As$ in absolute value.

Thus at most $2n+\binom n2$ types need large supplies. All other types may occur once. There is also a version where every column may be different, given in Section 7.

The proof is constructive and gives strict envy-freeness between different groups of nonzero agents. A good valued by somebody is assigned to a person who values it positively. Inside a group we protect every deletion by balancing the supply of goods near the minimum. The agents need not agree on which goods attain that minimum.

For example, the conclusion for a four-agent profile with three goods types applies simultaneously to every large triple of supplies, including triples with three different remainders modulo four. This does not decide all small or mixed supplies. The constants below are deliberately generous.

## 1. A strict fractional allocation without waste

Consider divisible goods of unit mass, each with a positive supporter. Suppose at most $n$ agents have nonnegative rows $b_i$ of sum one. Within groups Euclidean distances are at most $d/2$ and across groups at least $d>0$. Then there is a fractional allocation $x$, assigning each good only to positive supporters, such that
$$
 b_i\cdot(x_p-x_j)\ge d^2/(8n)
$$
whenever $p$ belongs to the group of $i$ and $j$ does not. Members of one group are assumed to have the same support.

**Proof.** The one-group case is immediate. Otherwise give nonnegative weights $z_{ipj}$ of total sum one to the indicated triples. Define rows
$$
 r_h=\sum_{i,p,j}z_{ipj}(\mathbf1_{p=h}-\mathbf1_{j=h})b_i.
$$
The largest weighted sum of the requested differences over allowed allocations is $\rho=\sum_g\max_{h:b_{hg}>0} r_{hg}$ by sending each good to a maximizing supporter. Each column sums to zero. Nonsupporters have nonpositive entries because $p$ shares the support of $i$. Thus each maximum is nonnegative and $\sum_h\|r_h\|_1\le2n\rho$. Expanding squares gives
$$
 \begin{aligned}
 3d^2/4
 &\le\sum_{i,p,j}z_{ipj}(\|b_i-b_j\|_2^2-\|b_i-b_p\|_2^2)\\
 &=2\sum_h r_h\cdot b_h-\sum_h\Big(\sum_g r_{hg}\Big)\|b_h\|_2^2\\
 &\le3\sum_h\|r_h\|_1\le6n\rho .
 \end{aligned}
$$
If the compact convex set of difference vectors were disjoint from the translated positive orthant with lower bound $d^2/(8n)$, strict separation would supply a nonnegative separating normal, normalized to the weights just ruled out. $\square$

## 2. Reserving margins between groups

Work with the nonzero rows and nonzero types. With none the claim is trivial. Within groups sup distances are at most $ns\le\delta/(4K)$. Every positive entry is at least $1/K$, so group members have the same support.

Take the maximum witnesses and separating witnesses without duplicates as a set $W$ of at most $n^2$ types. On $W$ put $b_i=a_i/\sum_{g\in W}a_{ig}$. Each denominator lies between one and $n^2$. Since $a_i|_W=b_i/\|b_i\|_\infty$, the triangle inequality gives
$$
 \|(a_i-a_j)|_W\|_\infty\le2n^2\|b_i-b_j\|_\infty .
$$
Hence across groups the distances of $b$ are at least $d=As/(2n^2)$ in Euclidean norm. Within groups the $\ell^1$ distances are at most $2n^3s$ by normalizing two vectors of sums at least one. This is at most $d/2$. On $F/2$ fractional copies of every witness in $W$ use the allocation of Section 1. Split the remaining supply of every type uniformly among its supporters. For any observer $i$, this uniform part gives every member of her group the same value and every outsider at most that value. Averaging bundles within each group therefore gives fractional bundles $x_i$ identical inside groups, with
$$
 a_i\cdot(x_i-x_j)\ge L=F\xi^2/(64n^5)
$$
across groups, since $d\ge\xi/(2n^2)$ and the normalization denominators are at least one. Every supporter retains at least $F/(2n)$ fractional copies of each chosen extreme type.

## 3. Rounding and preparing the groups

We use an elementary rounding observation. Distribute finitely many items fractionally into at most $n$ boxes. There are at most $n$ observer rows with item values in $[0,1]$. Keep at most $n$ further linear equalities per box and retain the observer totals on each box. Keep all item sums one and prescribed zeros fixed. An extreme point has at most $2n^2$ split items. Indeed there are at most the number of items plus $2n^2$ positive entries by the rank bound on basic solutions, and every split item uses at least one extra entry. Rounding these items to allowed boxes changes each observer total and each indicator count by at most $2n^2$. If all boxes are allowed and integral quotas have been included as extra equalities, round to these quotas by filling residual integer vacancies. In this case for a row of spread $\Delta$ the value change is at most $2n^2\Delta$, by subtracting the row minimum.

Round the fractional allocation on individual copies, requiring the chosen minimum-type count for each agent in her own box and retaining support zeros. Pool all boxes within each group. Thus for a group of size $k$ each observer, including outsiders, values the average bundle within $2n^2$ of its previous fractional value. Every good in the pool has strictly positive value for every group member.

Fix a group. Call a good ordinary if its value for every member $i$ is at most $(1+\delta)\ell_i$, where $\ell_i$ is her minimum positive normalized item value. Each member's chosen minimum type is ordinary. Indeed the within-group sup distance is at most $\delta/(4K)$, so the minima differ by at most this amount and the chosen item is within $\delta/(2K)$ of the minimum in any other member's row. The group contains at least $F/(2n)-2n^2$ copies of each such type. Denote the ordinary supply by $r$ and its row means by $\mu_i$.

Split the other goods into $k$ labelled lots $P_j$ by rounding the equal fractional split, so their values to every observer differ from the group average for those goods by at most $2n^2$. Empty lots are allowed.

## 4. Prices and integer quotas

Match the members bijectively to lots maximizing the sum of bids $w_{ij}=a_i(P_j)/\mu_i$, where $a_i(S)$ denotes the value of a bundle. Call the assignment $h(i)$. There are prices satisfying
$$
 w_{i,h(i)}-p_{h(i)}\ge w_{ij}-p_j .
$$
Indeed draw arcs from $h(i)$ to $j$ of length $w_{ij}-w_{i,h(i)}$. No cycle has positive sum by optimality. Maximum path lengths from an extra source with zero arcs to all lots are suitable prices. Since every lot has an owner and each row's lot values differ by at most $4n^2$, the price spread is at most $4n^2K$.

Choose $\lambda$ so that all fractional parts of $\lambda-p_j$ lie in $[0,1-1/k]$. Rotate the circle of the $k$ points $-p_j$ so the first point after a gap of size at least $1/k$ is zero. Shift $\lambda$ by an integer to obtain
$$
 q_j=\lfloor\lambda-p_j\rfloor,\qquad 0\le t=r-\sum_j q_j<k.
$$
Each quota differs from $r/k$ by at most $4n^2K+2$. In particular each is at least $kH$, using $r\ge F/(2n)-2n^2$. The supporting inequalities give
$$
 a_i(P_j)+q_j\mu_i-a_i(P_{h(i)})-q_{h(i)}\mu_i
 \le(1-1/k)\mu_i .
$$

Seed every lot with $H$ separate ordinary items of each member's chosen minimum type, even when these choices overlap. This uses $k^2H$ items, available by the same bound. Set aside any $t$ other ordinary goods as a reserve. Distribute the remaining ordinary goods by rounding their proportional split to the residual quotas $q_j-kH$, preserving the quotas. Let the resulting bases be $B_j$. For any observer whose ordinary range has width $\Delta$ and mean $\mu$, the ordinary part of $B_j$ has value within $E\Delta$ of $q_j\mu$, with $E=5n^2H$. Indeed, seeding costs at most $kH\Delta$. For the other goods the change from using the reduced mean costs at most $(k^2H+t)\Delta$ since the retained quota is at most the remaining count. Rounding costs at most $2n^2\Delta$. For a member $i$ we have $\Delta_i\le\delta\ell_i$. Thus
$$
 a_i(B_j)-a_i(B_{h(i)})\le(1-1/k)\mu_i+2E\Delta_i .
$$

## 5. Giving out the last goods

If $t=0$, keep all bases with their matched owners. Otherwise make $k-t$ commitments. With $u$ commitments left including the current one allow $J=2^{u-1}$ replacements. This is one plus the sum of all later allowances. The sum of all allowances is at most $H-1$.

At each step every remaining member considers each remaining base and the best value she could obtain by replacing up to $J$ of its ordinary goods with the same number of ordinary goods from the other remaining bases or the reserve. The lot stays fixed. Each agent points to the provisional owner of a maximizing base. Rotate provisional ownership around one directed cycle, possibly a loop, so that each participant gets a maximizing base. Pick one participant to commit. Carry out **only her** optimizing replacements, returning one displaced ordinary good to the origin of each incoming one. She can use her cheapest outgoing goods and the best incoming goods, making only strict improvements and pairing each displaced item with a weakly preferred incoming item. Remove the committed agent and her base from further steps.

At the end append one distinct reserve item as a bonus to each remaining base. All goods have been assigned and all pre-bonus quotas preserved. Since there were at most $H-1$ replacements, every final base still contains a minimum item for every member of its group.

**Ordinary comparisons.** Let $B'_j$ be a final base before its bonus and $C_i$ the final pre-bonus base of member $i$. The value of any labelled base changes by at most $H\Delta_i$ to $i$. At a step with allowance $J$ the provisional value held by $i$ can fall by at most $J\Delta_i$ from the rotation, since the hypothetical improvement on her chosen base is at most this much and keeping her own base was an option. Actual replacements can cost at most another $J\Delta_i$. Thus $a_i(C_i)\ge a_i(B_{h(i)})-2H\Delta_i$, giving
$$
 a_i(B'_j)-a_i(C_i)
 \le(1-1/k)\mu_i+(2E+3H)\Delta_i
 \le\ell_i-\Delta_i .
$$
The last inequality uses $(2E+3H+2)\delta\le1/n$. Every deletion costs at least $\ell_i$ to $i$ because the group has common positive support. A bonus followed by a deletion raises the target value by at most $\Delta_i$. Consequently every observer passes the tests against unbonused bases, and every observer receiving a bonus passes all tests.

**The remaining comparisons.** Consider a committed member $i$ against a final bonus recipient's base $B$. The most demanding deletion may be taken to be of an ordinary item, since a seeded minimum survives. After that deletion the lot and ordinary count are exactly what they were at $i$'s step. Compare the remainder with $B$ just after $i$'s exchanges. At most $J$ of its ordinary goods can be new, by the later allowances and the bonus.

To compare with $B$ just before the exchanges, replace in the remainder each still present item sent into $B$ by $i$ with the corresponding item she took out of $B$. These comparison items are distinct, lie in her committed bundle and are weakly better for her. They were present in the pre-exchange base. The hypothetical remainder now differs from that pre-exchange base by at most $J$ replacements, using goods all available at her step. Her actual choice was at least as good. This proves the missing deletion comparisons.

## 6. Returning to all agents

For an arbitrary observer, even outside the group, every ordinary value lies in $[0,1]$. Each final bundle in the group differs from the fractional per-person value of this group to this observer by at most
$$
 D=2n^2+2n^2+E+(4n^2K+2)+H+1.
$$
These terms cover the initial rounding, the nonordinary lots, ordinary distribution at a fixed quota, the quota difference from the average, exchanges on a labelled base, and the bonus. Rotations only permute the labels. Since $L>2D$, every cross-group comparison is strictly envy-free, even before deletion.

Give nothing to all-zero agents. All-zero goods may be appended to a bundle nobody strictly envies. Such a bundle exists after rotating any strict envy cycles. Each rotation increases utilities of its participants and preserves EFX because the bundle collection is unchanged. Termination follows from finiteness. A directed cycle cannot cross groups since nonzero agents strictly prefer their own bundles to those of other nonzero groups and zero agents have no outgoing edges. The strict comparisons persist after rotations. Deleting any item of the enlarged bundle leaves at most its previous value to every observer. If all rows were zero any partition works. This completes both proofs.

For the running time, all fractional feasibility and extreme-point problems have polynomially many constraints and variables. They use rational linear programming, with a vertex obtainable by successive optimization over faces. The quota and assignment steps use ordinary rational arithmetic, weighted bipartite matching and paths without positive cycles. The large constants have polynomial bit length in $n$ and the encoding length of $K$. Each hypothetical replacement optimization sorts available values and uses at most the listed number of goods. One may clear final envy cycles by maximizing the sum of utilities over assignments of the existing bundles subject to each agent getting at least her current utility. A remaining strict cycle would improve that matching.

## 7. Replacing identical copies by sets of witnesses

The separation argument also gives a guarantee without any repeated column. Keep the normalization and groups of Theorem 2. Suppose each nonzero row attains its positive minimum on at least $F$ goods and its maximum on at least $2n^2HF$ goods. Suppose further that for each cross-group pair, at least $2n^2HF$ goods have absolute normalized value difference greater than $As$. Then complete EFX exists.

To see this, form disjoint sets of $F$ goods each for every maximum requirement and for every cross-group pair. Within a set require identical positive support and, for a pair, the same sign of the difference. Greedy selection works. Indeed for each requirement there are at most $2H$ support and sign patterns, so one has at least $n^2F$ goods and fewer than $n^2F$ have already been used, with at most $(n^2-1)F$ unavailable.

Use the mean column of each set to form $W$. These columns still capture each maximum and the across-group differences, and averaging cannot raise the within-group distances in sup norm. Apply Section 1 to the normalized mean columns. Apply the proportions for each mean column to half of each actual good in its set. Equal positive support within each set ensures that this wastes no goods. Split the remaining halves and all other goods uniformly among supporters. The resulting margins are the same as in Section 2. Count all goods attaining each agent's minimum when making the initial rounding constraint. Each member thus contributes at least $F/(2n)-2n^2$ such goods to her group. Every one is ordinary by the same within-group estimate. The seeding in Section 4 can use disjoint choices even if these sets overlap, since each set has size at least $k^2 H$. The rest of the proof applies unchanged.

## Context and limits

The general additive EFX question remains outside this result. In particular the bound depends on $K$. Allowing arbitrarily many zero entries is compatible with the bound because no bundle receives an item worthless throughout its group unless that item is universally worthless. The requirement on positive minima prevents using vanishingly small currency for arbitrarily expensive goods. The proof also does not extract a one-copy allocation by dividing a many-copy answer.

The relevant model permits multiple copies per agent. Gafni, Huang, Lavi and Talgam-Cohen's [work on copies](https://purehost.bath.ac.uk/ws/portalfiles/portal/303539554/Goods_with_Copies_for_TEAC_R_R_v2_August_Deadline_-2.pdf) studies the extra restriction of at most one copy of a type per agent. Such a restriction changes feasibility.

For other parameter regimes see Chaudhury, Garg and Mehlhorn on [three agents](https://arxiv.org/abs/2002.05119), Prakash HV and coauthors on [three types of agents](https://arxiv.org/abs/2410.13580), Davidiuk, Dementiev, Ignatiev and Sagunov on [two types of goods](https://arxiv.org/abs/2601.03438), and Atashbar on [finite three-type supplies](https://hexagonmath.org/2612.00537v1). The result here treats the opposite supply regime from a finite small-instance certificate, and makes no priority claim.

The price and replacement argument in Sections 4 and 5 adapts an earlier construction for exceptional goods. Its use here requires no global ordering between ordinary and other items. Seeding a separate surviving minimum for each observer is what permits that change. Together with the three-index separation bound, this removes a dependence on the number of types and the distance between nearly identical preferences.
