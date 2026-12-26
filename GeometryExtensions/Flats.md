# A planar dichotomy for piercing by flats

Let $d\ge2$. Consider a finite family of at least four nonempty closed convex sets in $\mathbb R^d$, each containing an affine $(d-2)$-flat. Suppose among every four members some three contain a **common** such flat. A piercing family consists of flats such that each member contains at least one of them.

For each member $C$ let $N_C$ be the orthogonal complement of its translation-invariance space. Let $V$ span all $N_C$.

* If $\dim V\le2$, the piercing number equals the ordinary point piercing number of the projections onto any plane containing $V$.
* If $\dim V>2$, the piercing number is exactly **two**.

Thus the worst case in each dimension is precisely the planar closed convex $(4,3)$ number. Planar examples lift by taking cylinders, and two disjoint clusters of identical disks already require two points (one can vary the radii to obtain distinct sets, taking one disk in one cluster and three in the other). No numerical planar bound is used. For context see [Lee on the planar problem](https://arxiv.org/abs/2612.11695).

## Reduction

A line in $C$ gives translation invariance along it. Indeed if $y+\mathbb R v\subset C$ and $x\in C$, then $(1-1/n)x+(y+ntv)/n$ tends to $x+tv$ in the closed set. Thus each normal space has dimension at most two. A subfamily is good, meaning it shares a flat, exactly when it intersects and its normal spaces together span at most two dimensions. Necessity follows from invariance, and sufficiency follows by translating a common point along the orthogonal complement.

When the normals lie in a plane, every member is the full inverse image of its projection. Points lift to flats and each piercing flat projects to a set from which any one point serves all members it pierces. This proves the first assertion. Also, a family of at least three members whose every triple is good is good. Otherwise three independent normal vectors could be witnessed by at most three members, or planar Helly would give an empty triple.

We use one observation. In a pairwise intersecting triple, if two members have combined normal dimension at most one, all three intersect. For a common normal axis the two are inverse images of intervals. Those intervals and the projection of the third set meet pairwise, so share a point. Zero normal space means the whole ambient space.

## A member of normal dimension two

Assume $\dim V>2$. Let $A$ have normal plane $U$. Call members with normals in $U$ insiders and the rest outsiders. There is an outsider $B$. No good triple contains $A$ and an outsider. Hence two outsiders with any third member other than $A$ form a good triple, by adjoining $A$. In particular the outsiders are good as a family, using a fourth member if there are only two outsiders. Two insiders other than $A$ meet by adjoining $A,B$.

If $A$ meets every insider, the insiders meet pairwise. In a nonintersecting insider triple each pair would span $U$ by the observation. Adjoining $B$ would then leave no good triple. Planar Helly gives one flat for the insiders.

Otherwise let $D$ be an insider disjoint from $A$. For every outsider $B$ and every fourth member $X$, the triple $B,D,X$ must be good. Thus $N_D$ is a line, since $D$ is proper and cannot span $U$ with an outsider present in a good triple. Each insider other than $A$ has normals in that line, since together with $D$ it cannot span $U$. These insiders meet pairwise and hence jointly by interval Helly. One outsider and two such insiders intersect by the observation, and their normals span at most two dimensions by goodness of the pair $B,D$. Triples with two outsiders were handled above. Consequently the family without $A$ is good, and $A$ takes the second flat.

## Only slabs and whole spaces

Choose three independent normal directions $a,b,c$. Every other nonzero direction lies in one of the three pair planes by the four-member hypothesis. Directions off the axes cannot occur in two different pair planes. For instance if $u$ lies strictly off the axes in the $a,b$ plane and $v$ similarly in the $b,c$ plane, every triple of $a,u,v,c$ is independent. After relabeling, all directions therefore lie in $U=\operatorname{span}(a,b)$ or along $c$.

Parallel slabs meet because we can adjoin two members whose directions together with theirs are independent, forcing the good triple to include the parallel pair. Nonparallel slabs meet automatically. The $c$ slabs share a flat by interval Helly. A nonintersecting triple in $U$ would again have every pair spanning $U$, impossible upon adjoining a $c$ slab. Thus the other members share a flat as well. A single flat would force $\dim V\le2$, proving exactness.
