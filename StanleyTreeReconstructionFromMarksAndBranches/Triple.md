# Three identical marks and a longest path

Consider a positively integer-weighted tree with $k\ge3$ identical marks, at most one on each vertex. In its spanning-forest polynomial record every component by its weight and its number of marks. Assume every edge has a side containing at most one mark. This is automatic for three marks.

Let $c$ be the unique vertex whose deletion leaves at most one mark per component, and call each marked component an arm. For a mark at $c$ use an empty arm. For each arm let $q_i$ be its total weight and $\lambda_i$ the weight of the path from the mark to $c$, excluding $c$. Empty arms have both numbers zero.

**Theorem.** If the same arm is the unique maximum of both $q_i$ and $\lambda_i$, the polynomial determines the marked weighted tree provided the maximum arm path uses the fewest vertices possible for its weight among submultisets of the vertex weights. This last condition is automatic for unit weights. There is no restriction on the trees hanging off the paths or at the center. With unit weights the two statistics are the order of the arm and the distance of its mark from the center.

The information used first is especially small. We read one linear form from the two layers with all marks together or one mark apart. The proof then uses the singleton layer to restore the remaining arms, as in [the shared-arm lemma](Arms.md). For three marks there are no higher intermediate layers.

## The leading term at zero

Use the notation of [the forest layers](Arms.md). Write $s$ for the center weight variable, $x_j$ for an unmarked component of weight $j$, and $T_j$ for a component of weight $j$ with a single mark. The known form is

$$
P_1=\sum_i B_i/A_i.
$$

Here $A_i$ counts forests on an arm including its attachment edge with the mark connected to $c$, and $B_i$ counts those with it detached. The power of $s$ counts only arm weight attached to $c$.

Write $\mathcal D_i$ for the multiset of rooted branches hanging from the arm path, with roots nearest that path. If $F_D(s)$ records the weight of the root component by the exponent of $s$ and other components by the $x$ variables, and $U_D$ is the ordinary weighted forest polynomial, then

$$
 A_i=s^{\lambda_i}\prod_{D\in\mathcal D_i}(U_D+F_D(s)).
$$

All path edges are forced. For nonempty arms $B_i(0)$ is the complete forest polynomial of the arm with the mark recorded by $T$, since the attachment edge must be cut. Denote this polynomial by $M_i(T)$. Thus the leading Laurent term of the response $B_i/A_i$ at zero is

$$
 s^{-\lambda_i}\frac{M_i(T)}{\prod_{D\in\mathcal D_i}U_D}.
$$

The terms of maximal pole order cannot cancel, by positivity at $x_j=T_j=1$. An empty arm contributes zero.

Let $q$ be the highest $T$ index present in $P_1$. The coefficient of $s^{-q}$ at infinity in $[T_q]P_1$ gives the number of arms of weight $q$ by monicity of their denominators. This is one under the hypothesis. The denominator $A$ of this unique arm is the reciprocal of $[T_q]P_1$, since detaching the entire arm intact is the only way to give $T_q$. Its valuation at zero gives the path weight $\lambda$, and its leading coefficient gives the product of $U_D$ on this arm.

## Excluding hidden ties

The rival necessarily has a unique maximum-weight arm with this same denominator. Its path weight is maximal, since the pole order of $P_1$ is known. We must exclude additional arms of this path weight in the rival.

The denominator recovers the full multiset $\mathcal D$ on the maximum arm. Indeed at $s=1$ every factor is monic linear in $x_{w(D)}$, with all other variables of smaller index. Its part of weight below $w(D)$ is the rooted polynomial omitting the root component. Unique factorization and recursion as in [Section 2](Arms.md) recover the rooted branches.

Now put $x_j=T_j=1$ in the leading coefficient of the Laurent expansion. If the arm has $n$ vertices, its numerator has value $2^{n-1}$. Its denominator at the leading order has value $\prod_D2^{|V(D)|-1}$. The multiset of vertex weights of the whole tree is known from the forest with the most components. In the rival the path needs at least as many vertices for its weight by the minimality hypothesis, and all off-path branches in this arm are already fixed by $A$. Thus the maximum arm alone contributes at least as much as in the original. Any extra tied path would strictly increase the coefficient, which is impossible.

## Locating the attachment

We can therefore multiply the known leading coefficient by $\prod_{D\in\mathcal D}U_D$ and recover $M(T)$ of the unique maximum arm. This determines the arm rooted at the marked tip. Indeed setting every $T_j=1$ gives the rooted forest polynomial omitting the root component, and the total weight is $q$.

The attachment to the center may be at the other end of a path in this rooted tree. To find that path, keep the known multiset $\mathcal D$ of off-path branches and the remaining path weight. When the current vertex uses the entire remaining path weight, stop. Otherwise one child continues the path. Two nonisomorphic choices of child cannot give the same off-path multiset. Cancel first all child subtrees other than those two. Of the two alternatives choose a child of larger or equal total weight. When this child lies off the path it occurs whole. When it continues the path, all later off-path branches inside it are strictly smaller. The other child, even in a weight tie, has different rooted type. This contradicts equality of the two residual multisets.

Thus the continuation is unique up to permuting isomorphic children. Subtract the current vertex weight, remove the other child trees from the multiset and repeat. The recovered arm including the attachment gives a common maximum response, so the shared-arm lemma finishes the reconstruction.

## Ordinary trees

Choose any three vertices of an arbitrary unit-weight tree. The three connecting paths have a unique median $c$, which can itself be chosen. If the unique farthest chosen vertex lies in the uniquely largest marked arm at $c$, attach $b-1$ leaves at each of the three sites and $a-1$ at every other site. For $a\ge3$, $b\ge2$, $b\ne a$, or for $a=2$, $b\ge4$, the ordinary chromatic symmetric function distinguishes the result among all trees by [the two-count extraction theorem](SiteCounts.md) and the argument above. For example, $a=3,b=6$ has complete residue collision. Unmarked branches at $c$ may be much larger than all the marked arms.
