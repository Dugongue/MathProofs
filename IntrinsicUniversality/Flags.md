# A sharp number of nested observations for universal rank geometry

A term uses only subspace sum and intersection. Observe only the dimensions of the listed terms on arbitrary assignments of finite-dimensional subspaces over a fixed field. Take their closed conical hull, then normalize the last dimension to one. A flag is a list of terms nested on **all** assignments.

**Theorem 1.** For every $d\ge1$ the optimal number of flag terms for universal realization of convex co-c.e. closed subsets of $[0,1]^d$ as whole exposed faces, up to rational affine isomorphism, is $d+2$. Five variables suffice and are necessary. More explicitly, given a nonempty such set $P$, one can effectively produce a flag
$$
 A\subseteq B_1\subseteq\cdots\subseteq B_d\subseteq D
$$
and a positive integer $b$, working simultaneously over every field. Always $2\dim A\ge\dim D$. On the normalized section the minimizing face for the **first dimension alone** is exactly
$$
 \left\{\left(\frac12,\frac12+\frac{x_1}{2b},\ldots,
 \frac12+\frac{x_1+\cdots+x_d}{2b},1\right):x\in P\right\}.
$$
This face is proper. No bound on term length is asserted.

The reduction below also treats arbitrary finite systems of linear dimension constraints. It preserves the individual finite solutions at the level of observed dimensions as well as the limiting solutions, with no additional coordinates. The previous [flag realization](../UniversalSpectra/Arrangements.md) used $d+3$ terms. Its two defect coordinates are replaced by one modular inequality at equality.

## 1. A compression that detects both defects

Start with terms $L\subseteq F_1\subseteq\cdots\subseteq F_d\subseteq G\subseteq V$, with $d=0$ allowed. Add arbitrary variables $Y,Z$. For any $S$ between zero and $G$ put
$$
 T(S)=V+(Y\cap(S+Z)).
$$
Take $A=T(L)$, $B_i=T(F_i)$, $D=T(G)$. Write $v=\dim V$, $a=\dim A$, $h=\dim D$. Then
$$
 h-a\le \dim G-\dim L\le v\le a.
$$
Indeed the map $S\mapsto S+Z$, intersection with a fixed space, and addition of a fixed space each preserve nesting and cannot increase the difference of dimensions of nested spaces, by injection or surjection of their quotients.

Put $\Delta=2a-h$. The losses in this chain are nonnegative and sum to $\Delta$. In particular
$$
 \dim L+v-\dim G\le\Delta,\qquad
 0\le a-v\le\Delta,\qquad
 0\le\dim F_i-\dim L-(\dim B_i-a)\le\Delta .
$$
The last bound follows by splitting the first loss at $F_i$. Hence if $\Delta/h\to0$ with $h>0$, then $v/h\to1/2$ and $\dim B_i/h$ differs from $1/2+\dim F_i/(2v)$ by a quantity tending to zero. At exact equality $L=0$, $G=V$, $h=2v$ and $\dim B_i=v+\dim F_i$.

Conversely embed the original assignment in a larger ambient space, take $Y$ a disjoint copy of $V$ and $Z$ the graph of an isomorphism $V\to Y$. Then $\dim T(S)=v+\dim S$ for every $S$. Thus both exact and asymptotic conditions transfer in reverse. Direct sums of assignments add dimension profiles. Consequently every point of a closed cone with positive normalizing coordinate is approximable by individual normalized profiles, by rational approximation to conical combinations and clearing denominators. This justifies the limit argument for the entire face.

The two extra variables cost nothing in the variable count. The [cyclic substitution](../UniversalSpectra/Arrangements.md#five-variables-suffice) realizes **every** list of raw subspaces by terms on five variables inside a common coordinate copy. On arbitrary five inputs it just returns an assignment of raw subspaces. Thus the attainable profiles agree exactly before closure. One must substitute after introducing $Y,Z$.

Apply this argument to the terms $L,F_i,G,V$ supplied by the [previous flag theorem](../UniversalSpectra/Arrangements.md), which uses [Chen, Corollary 8](https://arxiv.org/pdf/2612.24922#page=20). That theorem gives exactly the required partial sums at $\dim G-\dim L=\dim V$ in the normalized limit. Taking all five inputs equal to the same line gives first coordinate one, so the new minimizing face is proper.

## 2. Sharpness

A proper face of a normalized region on $m$ observations has dimension at most $m-2$. Even if the whole region is admitted as a face, $d+1$ observations cannot work universally. In a flag the all-ones point is realized by equal line inputs, and lies at a corner of the containing normalized simplex. In full dimension it has $d$ linearly independent supporting normals in the normalized affine space. For $d\ge2$ no ellipsoid has such a boundary point. For $d=1$ use an interval with two distinct computable irrational endpoints inside the unit interval. A rational affine isomorphism cannot send either endpoint to one. With four variables even unrestricted term lists give finitely generated cones by [the four-subspace theorem](../RankObservationThresholds/Proof.md), Theorem 1, so a compact normalization is a rational polytope. This proves both lower bounds.

## 3. Exact and limiting constraint systems

**Theorem 2.** Take arbitrary terms on any finite nonempty variable list, write $W$ for the sum of all variables, and impose finitely many rational homogeneous linear inequalities on dimensions of terms, including $W$. Select $d\ge0$ output terms $U_i$. In the construction of Theorem 1 one can instead prescribe the following two sets at once.

* For the closed cone, take as $P$ all output ratios $\dim U_i/\dim W$ on the normalized closed input profile cone satisfying the inequalities. The half-height section above is exactly the stated image of $P$, possibly empty.
* On actual assignments with $h>0$, $2a=h$, the attainable integer profiles are exactly
$$
 \left(bw,bw+u_1,\ldots,bw+\sum_{i=1}^d u_i,2bw\right)
$$
for actual solutions with $w=\dim W>0$ and $u_i=\dim U_i$. The integer $b$ is effective and field independent.

Here closed input profiles record all dimensions occurring in the system. No claim that exact solutions are dense in limiting ones is needed.

**Proof.** Clear denominators and move negative terms across the inequality, repeating terms according to multiplicity. Use one fresh slot per occurrence on either side of every comparison and one more per output. A slot is a space $W_j$ intended as a disjoint copy of $W=W_1$. Include the original space among the $b$ spaces. Write $V=\sum_jW_j$. Require each slot independent of the sum of preceding spaces. In each triple $W,W_j,R_j$ with $j>1$ take a fresh variable $R_j$ intersected with $W+W_j$, require pairwise zero intersections and require every pair to span the third. Copy a term $U$ into its slot as $W_j\cap(R_j+U)$.

Tests will be containments and zero intersections. Their costs are respectively $\dim(A+B)-\dim B$ for $A\subseteq B$, and $\dim(A\cap B)$ for independence. If all costs are $o(v)$ then all slot dimensions are $w+o(v)$ by comparing the three pair sums, and $v=bw+o(v)$. The copy of $U$ has dimension $\dim U+o(v)$ since $R_j\cap U$ is small and $W_j+R_j$ misses only $o(v)$ dimensions in $W+W_j$. Sums across distinct slots add dimensions up to $o(v)$ by successive independence. These conclusions are exact at zero cost.

For an inequality let $P',Q'$ be the two sums of copied terms in disjoint slots, left and right respectively. Add a fresh variable $R$ restricted by intersection to $P'+Q'$. Require
$$
 R\cap P'=R\cap Q'=0,\qquad P'\subseteq Q'+R .
$$
At small costs $\dim P'\le\dim R+o(v)\le\dim Q'+o(v)$ by small overlap of the two sides and independence of $R$ from $P'$. Conversely with disjoint slots take $R$ the graph of an injection from a subspace of $P'$ of dimension $\min(\dim P',\dim Q')$ into $Q'$. Only the positive part of the dimension difference is lost. An empty left side needs no test and an empty right side requires zero left side.

Combine the tests as in the previous flag construction. For each containment $A'\subseteq B'$ choose a fresh variable $C$ restricted to $V$, put $(A'+B')\cap C$ on a bad list and $B'+C$ on a good list. The dimension of the bad term plus the codimension in $V$ of the good term bounds the containment cost, by expanding the dimension of $A'+B'+C$. Taking a complement of $B'$ achieves the cost with full good term. Add each tested intersection and each required zero space directly to the bad list. Let $L$ be the sum of bad terms and $H$ the intersection of good terms. Use a fresh variable intersected with $V$ for an empty bad list, chosen zero in lifts, and $V$ for an empty good list.

Put $G=L+H$ and $F_i=L+(H\cap S_i)$ where $S_i$ sums the first $i$ output copies. Small normalized defect $\dim L+v-\dim G=o(v)$ forces $\dim H=v-o(v)$ and all costs small. Thus the output dimensions are the desired partial sums up to $o(v)$, and passing to a subsequence of the bounded original normalized profiles gives the claimed constraints. Conversely approximate any constrained point by original normalized assignments. Take the slots and their identification graphs exactly, then use the injections and complements above. All costs are $o(v)$ and the finite sum of bad dimensions is $o(v)$, while $H=V$. Exact solutions give zero losses. Applying Section 1 proves both assertions. $\square$

## 4. Consequences

* **A two-term problem.** It is not semidecidable whether the closed dimension cone of a pair of nested terms on five variables is the entire fixed wedge $a\le h\le2a$, even promised containment in the wedge. Given a machine, specify the co-c.e. closed interval $[0,1]$ until it halts, shrinking to $\{1\}$ if it halts. This is one effective negative description. Use Chen's Corollary 8 to realize the scaled interval as one output of a normalized rank cone with homogeneous linear constraints. Require that output to vanish and use Theorem 2 with no selected outputs. The ray $h=2a>0$ occurs exactly for nonhalting. The other ray $a=h>0$ always occurs by equal line inputs. The same reduction works over every field.
* **Five observations for path spaces.** Use the three-dimensional [witness body](../ExtremalCrossings/Witnesses.md) with height first. Among extreme points of the half-height face, the second normalized dimension $1/2+2^{-e-1}/(2b)$ selects a computably homeomorphic copy of the entire effective path space of index $e$. This is optimal for this task on a **proper** face, since extreme points of compact convex sets of dimension at most two are closed and their coordinate fibers cannot be the full Baire space.
* **Six observations for arithmetic.** Apply Theorem 1 to the four-dimensional [arithmetic body](Lattices.md) of §1 there, rescaled into the unit cube. On one fixed half-height face over every field, adjacency of extreme points by ordinary edges relative to that face interprets full second-order arithmetic without parameters. This uses affine invariance of the face order. No claim about the least dimension for this interpretation is required.

These proofs are informal. The constraint transfer in Theorem 2 uses only the elementary cyclic substitution from the preceding work. The co-c.e. applications use the cited realization theorem.

