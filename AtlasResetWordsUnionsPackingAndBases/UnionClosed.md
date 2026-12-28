# Counting failed deletions in union-closed families

Let a finite family be generated under unions by nonempty sets $B_i$ with nonempty ground set equal to their union. An abundant element belongs to at least half the members. A system is linear if distinct generators intersect in at most one element.

**Theorem 1.** There is an abundant element in every linear system with each element in at most three generators. More generally, merge elements having identical sets of incident generators. Write $b_i=|B_i|$ after merging. For element degrees at most three and $b_i\ge3$, it suffices that for every ordered pair of distinct generators with $c=|B_t\cap B_s|\ge2$,

$$
2(b_t-c)/(b_t-1)\ge b_s/(b_s-1).
$$

**Theorem 2.** There is also an abundant element in a linear system where all generators have the same size $4\le b\le9$ and every element belongs to between two and four generators inclusive.

## Common counting framework

Include the empty union, since removing it only helps. Merging preserves member counts and frequencies. A singleton member gives abundance by adjoining it to each set missing it. For a pair, adjoining it injects sets containing neither into sets containing both, so the two frequencies sum to at least one. This handles small generators in Theorem 1. In Theorem 2 no merging is needed by linearity and the lower degree bound.

Use generator indices as vertices and $E_x=\{i:x\in B_i\}$ as distinct edges. States $U$ are unions of edges, including the empty union. They correspond bijectively to family members by sending $U$ to the union of generators outside $U$. Exactly the elements with $E_x\subseteq U$ are absent, and their edges recover $U$. Conversely the absent edges for any member avoid all indices used to generate it, so the inverse recovers that member.

Call contained edges live and write $d_i$ for their incidence count at $i$. Every vertex of $U$ has $d_i\ge1$. Vertices of degree one are leaves. A vertex $i\in U$ is blocked if deleting it destroys validity, equivalently some $t\ne i$ in $U$ has every live incident edge containing $i$. Call $t$ a witness. Deleting an unblocked $i$ injects these states into states omitting $i$, hence under the uniform distribution

$$
2\Pr(i\in U)\le 1+\Pr(i\text{ blocked}).
$$

Choose positive weights $w_i$. It suffices to pay every blocked vertex $w_i$ across all states from supplies $2w_i(b_i-d_i)/b_i$ at vertices in $U$. Indeed the inequality above then gives $\sum_i 2w_i\mathbf E d_i/b_i\le\sum_i w_i$. Since $\mathbf E d_i/b_i$ is the average absence frequency on $B_i$, some element is abundant.

## Proof of Theorem 1

Set $\delta_i=1/(b_i-1)$ and $w_i=1+\delta_i$. A leaf supplies two. On an edge with one leaf pay one to each other endpoint. With two leaves pay both their full weights and one to any remaining endpoint, costing at most four. With three leaves pay all their weights. A blocked leaf must have another leaf as witness, since every live edge through its witness contains it. This covers blocked leaves and leaves at most $\delta_i$ unpaid at blocked nonleaves having a leaf witness.

A nonleaf witness $t$ can witness only one vertex $s$, since two distinct edges of size at most three cannot share three vertices. Use it only for a blocked $s$ with no leaf witness, choosing one witness per such $s$. Then $d_t\le c$ and its supply covers $w_s$ by hypothesis. Also $d_t\le b_t-2$ since $2/(b_t-1)\le1<w_s$. A paying witness cannot have a leaf witness itself, since that leaf would witness $s$ as well.

A nonleaf $i$ with a leaf witness and $d_i<b_i$ can pay the residual $\delta_i$ from its own supply. When $d_i=b_i$, choose one witnessing edge and delete all its leaves. Only this edge ceases to be live and every surviving endpoint has another live edge. The resulting state has $d_i'=b_i-1\ge2$. Charge $\delta_i$ to that state at $i$. Its unique missing incident edge determines the original state by adjoining that edge, so at most one incoming charge occurs there. This vertex cannot be a paying nonleaf witness by the degree bound just proved. Its own and incoming charges total at most $2\delta_i$, as required.

## Proof of Theorem 2

Use unit weights. By linearity a witness must be a leaf. At each nonleaf put $I=b-d$, let $m$ count incident live edges containing leaves, and put $h=d-m$. In this section sums over nonleaves range over all states and vertices of degree at least two. Write $Q=\sum I$.

Each leaf supplies $2(b-1)/b$. On each live edge containing leaves pay one per leaf if there are at least two leaves, and pay $2(b-1)/(3b)$ per nonleaf. One leaf has at most three other endpoints to pay. Two leaves have at most two nonleaves and $2-4/b\ge4(b-1)/(3b)$ remains after paying themselves. Three or more leaves have at most one nonleaf and suffice as well. This pays all blocked leaves. Pooling the remaining payments, it suffices after scaling by $b/2$ to show

$$
Q\ge\sum\left(\frac b2\mathbf1_{m>0}-\frac{b-1}{3}m\right).
$$

Count the missing incidences at nonleaves, of which there are $Q$. We claim

$$
Q\ge\sum\left(m\mathbf1_{d\ge3}
+h2^{h-b}\mathbf1_{h\ge2,\,m=1}
-\frac h2\mathbf1_{d=2}\right).
$$

First, for each live edge with leaves delete all its leaves. As before, only this edge is lost. Charge one to its missing incidence at each former endpoint of degree at least three. The new state and lost edge determine the original state.

Second, fix a cyclic order on each edge. At a nonleaf $j$ with $m_j=1$ and $h_j\ge2$, delete $j$ and all leaves on edges through it. Every other nonleaf loses at most one edge by linearity, and all surviving leaves retain their edge. For each formerly live leaf-free edge $E$ through $j$, charge $2^{h_j-b}$ at its cyclic successor to $j$ for the missing incidence of $E$, skipping successors of former degree two. Such a successor exists since every edge has size at least two. Skipped charges total at most $h/2$ per degree-two vertex in the original state, since the predecessor is unique and $h_j\le b-1$.

In the resulting state $E$ lacks just $j$. Exactly $h_j$ edges lack just $j$ among those through it, since each would have been live before deletion and the edge with leaves lost additional vertices. This recovers $h_j$. Each of the other $b-h_j$ incident edges either regains all its missing vertices or regains only $j$ when reconstructing the original state, by linearity. Thus at most $2^{b-h_j}$ antecedents charge this incidence and their total is at most one. A first-type charge to this incidence would restore $j$ as a leaf, impossible since at least two edges would be restored. This proves the claim.

Combine the claimed lower bound with $Q=\sum I$, giving the claim coefficient $\alpha=2/5$ for $4\le b\le7$ and $\alpha=1/2$ for $8\le b\le9$. We check domination of the target term by term. For $d=2$ the combined term is $(1-\alpha)(b-2)-\alpha h/2$, nonnegative even at $h=2$. Only $m=1$ requires a positive target, and then $h=1$ and this expression is at least $(b+2)/6$ by the stated ranges. For $d\ge3$ again only $m=1$ needs checking. We require

$$
(1-\alpha)I+\alpha\left(1+\frac{b-I-1}{2^{I+1}}\right)\ge(b+2)/6.
$$

For $I\ge3$ the first term plus $\alpha$ suffices. For $I=0,1,2$ respectively the left sides are $\alpha(b+1)/2$, $1+\alpha(b-2)/4$ and $2-\alpha+\alpha(b-3)/8$. Subtracting the target gives affine expressions nonnegative at both endpoints of each stated range. This proves the inequality and the theorem.
