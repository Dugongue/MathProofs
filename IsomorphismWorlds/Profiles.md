# Counting the joint profiles and locating contradictions

Use the seven cuts of [Implications](Implications.md), each measured in the original three positions $G,T,S$. Write $A=\mathrm{EP}\cap\mathrm{MNP}$. A cut of two means that exactly the first two positions pass the indicated test.

| Cut | Test at position $X$ |
| --- | --- |
| $p$ | $X\in\mathsf P$ |
| $q$ | $X\in\mathsf{QP}$ |
| $u$ | $X\in\mathsf{UP}$ |
| $v$ | $\bar X\in\mathsf{UP}$ |
| $a$ | $\bar X\in A$ |
| $e$ | $\bar X\in\mathrm{EP}$ |
| $c$ | $\bar X\in\mathsf{NP}$ |

**Theorem.** The membership profiles left by the chain, positive unique maxima in the abstract model, the graph rule $v>0\Rightarrow u>0$, and $q\ge1$ number exactly **531**. Every one occurs for abstract equivalence problems in one relativized world. The same upper bound applies to the three actual problems using only the positive $A$ placements, their reductions, and the two graph facts. No unique maximum theorem for actual tensors is needed.

Indeed the complete constraints for this projection are
$$
 0\le p\le u\le3,\qquad p\le v\le a\le e\le c\le3,\qquad
 \max(1,p)\le q\le3,\qquad v>0\Rightarrow u>0 .
$$

Necessity was proved in [Implications](Implications.md). To realize a numerical choice, merge the first $p$ positions if $p>0$. Leave all other boundaries strict at **every** reduction strength. On the resulting degrees set all $h_j=1$ when $p>0$ and all $h_j=0$ otherwise. Every cut is now at a boundary or zero. All constraints of [Realization, including Section 5](Realization.md) hold in the merged indexing. Repeating the first degree in the original positions gives the required values. This proves sufficiency for the abstract model.

For fixed $v$ there are $\binom{6-v}{3}$ weakly increasing triples $(a,e,c)$ above it. For each $u$ allowed by the graph rule, the number of pairs $(p,q)$ is

$$
 \sum_{p=0}^{\min(u,v)}(4-\max(1,p)).
$$

This gives the following direct count.

| $v$ | Choices of $(u,p,q)$ | Choices of $(a,e,c)$ | Product |
| --- | --- | --- | --- |
| 0 | $4\cdot3$ | 20 | 240 |
| 1 | $3\cdot6$ | 10 | 180 |
| 2 | $6+8+8$ | 4 | 88 |
| 3 | $6+8+9$ | 1 | 23 |

The sum is 531. The [158 reduction diagrams](Degrees.md) are a different projection of the joint theorem. Multiplication of the two totals would ignore the compatibility constraints. For instance $p=3$ forces just one many-one degree, self-complementary, whereas $v=0$ forbids any P position.

## All partial assignments, without enumerating cases

Use a vertex $d_i$ for the assertion that cut $d$ reaches position $i$, for $1\le i\le3$. Draw the downward implications $d_3\to d_2\to d_1$. At each position draw
$$
 p_i\to u_i,\quad p_i\to q_i,\quad
 p_i\to v_i\to a_i\to e_i\to c_i.
$$
Add $v_1\to u_1$ and make $q_1$ mandatory.

**Corollary.** A partial yes/no assignment on these 21 assertions is impossible in the abstract model exactly when a required yes, including the mandatory one, reaches a required no. For a consistent assignment the forced yes answers are precisely the vertices reachable from required yes answers. Forced no answers are precisely the vertices from which a required no is reachable.

In fact the reachable vertices alone, with all others false, give the least completion. The vertices unable to reach a forbidden vertex give the greatest completion. Both satisfy all implications and hence are realized by the theorem. Thus even if dozens of proposed conclusions are considered together, a contradiction in this projection always has a certificate involving at most one positive and one negative assumption. This completeness statement is limited to the indicated abstract model.

For example the single fact $\bar S\in\mathsf{UP}$ forces $u_1$ and all three positions of $v,a,e,c$. It does not force $u_2$ in this model. Conversely $\bar G\notin\mathrm{EP}$ kills every position of $e,a,v,p$ but leaves the entire positive UP cut free. A proposed failure of exact two-test transcript simulation at $T$ together with $\bar S\in\mathsf{UP}$ is impossible by $v_3\to v_2\to a_2$ and [Acceptance](Acceptance.md).

## What a fixed reduction diagram changes

Now prescribe the signed degrees and both oracle partitions. First identify identical many-one positions. Use the rules in [Realization](Realization.md), in merged indices. All constraints except the endpoint condition for $\min(u,v)$ are individual implications or fixed values. For instance $h_u\le v$ gives $u_i\to v_{h_i}$ when $h_i>0$. For time or counting cuts that must end an adaptive block, a yes at its first level forces yes throughout the block.

For $\min(u,v)$ add one rule per adaptive block $[i,j]$,

$$
 u_i\ \text{and}\ v_i\quad\Longrightarrow\quad u_j\ \text{and}\ v_j.
$$

Saturating the yes implications still gives the least completion unless a no is reached. Necessity follows by propagation and sufficiency follows by setting every remaining assertion false and applying the joint realization theorem. To test a forced no, adjoin its positive assertion and use the same criterion. A single path need no longer suffice. For instance two levels can have equal adaptive degree but distinct many-one degrees, with $h$ identically zero and both in QP. At the first level either one polarity by itself is compatible with losing that polarity at the second level in the general chain model. Both together forbid either loss. Here the example uses the general model without the extra graph rule.

These rules address membership and reductions. Additional hypotheses such as $\mathsf{UP}=\mathsf{coUP}$ or NP-hardness impose further implications as in [Implications](Implications.md).
