# Appendix on turning signs into graphs

For use in the accompanying proofs we reproduce the algebraic conversion from the earlier increasing-functions argument. This appendix makes no novelty claim. Fix a field of characteristic different from two. The fractional Haemers bound of a graph is the infimum of the rank of a fitting matrix divided by its common block size. Such matrices have identity diagonal blocks and zeros at distinct nonadjacent pairs. Equivalently use the infimum of ambient dimension per common rank for idempotents annihilating one another on those pairs. Indeed factor the matrix into blocks $V_iU_j$ and use $U_iV_i$ as idempotents. Conversely factor each idempotent in this form with $V_iU_i=I$.

## Upper endpoints

A system consists of finitely many signs (matrix involutions) and noncommutative polynomial equations over $\mathbb Z[1/2]$, including their word reversals. Write $*$ for formal reversal fixing each sign. An event is $(1+s)/2$ for a sign $s$. For an assignment of actual involutions in dimension $D$, let $\eta$ be the maximum residual rank, with empty maximum zero. An **upper endpoint** $x\in[0,1]$ has a system with a distinguished event $E$ such that

$$
\operatorname{rank}E\le xD+C\eta
$$

for a finite constant independent of the assignment, and assignments exist with $D\to\infty$, $\eta=o(D)$ and $\operatorname{rank}E/D\to x$. No transpose condition is imposed. Conjugation allows the distinguished event to be coordinate in these witnesses. Taking many copies of a good witness and filling a remainder smaller than one copy with identity signs gives witnesses in all sufficiently large dimensions with errors tending to zero relatively, by choosing successive accuracy thresholds.

## From an upper endpoint to a graph

For completeness we give the algebraic conversion. For any upper endpoint $x$ and positive integer $m$ it gives a graph of value $N_0-mx$. All arguments take place over the single field $k$.

**Partitions.** Use finite lists of idempotents summing to identity and pairwise annihilating within each list. Additional conflicts require both products of a pair to vanish. A binary partition represents a sign by the difference of its parts. Commuting signs with restrictions on their joint assignments can be imposed by a partition indexed by allowed assignments, conflicting each part with inconsistent binary parts. Summing shows that the binary parts are the corresponding sums of assignment parts. Conversely use products of the commuting parts. This also names unions of assignments by binary signs. Constants use the singleton partition and a conflicting zero part. Make every part belong to a partition.

We first allow conjugacies $iji=k'$ between signs. Expand each equation as a sum of signed words after clearing powers of two, double it, and pad with cancelling pairs to a common number $p=2^a$ of terms. Within an equation pad words by identity to equal length. Introduce sign pairs $(Z_j,F_j)$ for $1\le j\le a$ commuting across pairs and with all original signs, with $F_j Z_j F_j=-Z_j$. Let $E_s$ be the joint $Z$ parts indexed by binary strings and $Q$ the all-positive $F$ part. Products of flips permute the sectors transitively and fix $Q$ on both sides. Therefore $QE_sQ=Q/p$. Also $E_sQE_s=E_s/p$ by expanding $Q$ as the average of all flip products, since every nonidentity flip pattern changes the sector.

For the words $w_s$ use at each letter position a sign commuting with the $Z$ signs and equal within sector $s$ to the indicated signed letter. This is imposed by conflicts between its joint sector parts and the inconsistent letter parts. Multiplying the partition sums on both sides by the sector gives the claimed equality there. The product of these signs is $W=\sum_s E_s w_s$. Successive conjugacies form the sign $2WQW^{-1}-I$. Conflict its positive part with $Q$, giving $QWQ=QW^{-1}Q=0$. The first compression is $(\sum_s w_s)Q/p$. Sandwiching by each $E_t$ and summing yields the equation. The second gives the reversed equation. Conversely duplicate a solution on $p$ copies, taking the usual diagonal sector signs and coordinate flips and choosing the indicated letters blockwise. Both compressions vanish precisely as required.

To remove conjugacies we use the doubling construction of [Slofstra, Section 4](https://arxiv.org/abs/1703.08618). Write $D(u,v)$ for the block diagonal and $J(u,v)$ for the off-diagonal matrix with upper right $u$ and lower left $v$. Require commuting products

$$
x=y_x z_x=f w_x,\quad [y_x,z_{x'}]=0,\quad f y_x f=z_x
$$

for the old signs, using a shared $f$. Replace $aba=c$ by $w_a y_b w_a=z_c$. Conjugating by $f$ and multiplying the two equations gives $w_a b w_a=c$, hence $aba=c$. The extension duplicates old signs and takes $y_x=D(x,I)$, $z_x=D(I,x)$, $f=J(I,I)$, $w_x=J(x,x)$. Every remaining conjugacy $iji=k'$ has $j$ commuting with $k'$. Impose six commuting triples of product identity

$$
(i,u_1,u_2),\ (j,u_2,u_3),\ (u_3,u_4,u_5),\
(i,u_5,u_6),\ (k',u_6,u_7),\ (u_1,u_4,u_7).
$$

Indeed $iji=u_1u_2u_2u_3u_5u_6=u_1u_4u_6=u_7u_6=k'$. A second doubling duplicates old signs and assigns in order

$$
J(i,i),\ J(I,I),\ J(j,j),\ J(ji,ij),\ D(jij,i),\ D(jk',I),\ D(j,k').
$$

Each squares to identity and multiplying the first two entries of each triple gives the third, by $iji=k'$ and $jk'=k'j$. Thus all are assignment constraints. The readout has been repeated diagonally at each enlargement.

**Finite penalty.** In the conflict graph include the within-partition edges. An algebraic packing assigns idempotents mutually annihilating along edges, without requiring full partition sums. Let $\Delta$ be the sum over partitions of their rank deficits from $D$. Each missing sum has rank at most $\Delta$ because the sum of annihilating idempotents is idempotent. All algebraic deductions above remain valid up to rank $O(\Delta)$: each uses a fixed finite number of additions and multiplications of equations over $\mathbb Z[1/2]$, which preserve such bounds. Equivalently these identities hold in the free algebra modulo the two-sided ideal of the relations. Use twice each positive binary event minus identity as its sign, so all signs are actual involutions. Consequently the readout rank is at most $xD+C'\Delta$.

Conversely take upper endpoint witnesses. In the algebra of matrix sequences modulo sequences of rank $o(D)$ the relations hold exactly, since the discarded sequences form a two-sided ideal. Apply the explicit extensions there. Fixed block enlargement preserves relative rank errors tending to zero. For representatives of the resulting events first repair idempotence on the invariant kernel of each square-minus-self defect, setting zero on a complement. Products along edges now have rank $o(D)$. Intersect each image with neighboring kernels and postcompose each idempotent by a projection of its old image onto this intersection. The rank loss is at most the sum of the conflicting product ranks, and each new kernel contains the old kernel. This gives exact packings with $\Delta=o(D)$ and readout fraction tending to $x$. Symmetry is unnecessary.

Give each vertex weight $K$ times its partition multiplicity and add $m$ at the readout, where $K$ is an integer greater than $mC'$. With $b'$ partitions the supremum of the weighted rank sum divided by dimension is $Kb'+mx$ by the two estimates. Replace a vertex of weight $w'$ by $w'$ independent twins, joining all corresponding pairs across old edges. The unweighted supremum is the same by duplicating idempotents in one direction and taking a maximum-rank twin in the other. Write $B$ for the resulting graph, $n$ for its order, $s$ for this supremum.

**Equal ranks.** Form a graph with $n$ clique anchors and $n$ layers each inducing $B$. Vertex $(i,l)$ conflicts with all anchors except $l$, and across layers exactly with vertices of different first index. Its complement has fractional Haemers bound $2n-s$. Indeed a packing in dimension $d$ with ranks $r_i$ yields equal ranks $d$ by taking one ambient copy per anchor and a private summand of dimension $d-r_i$ per index $i$. At $(i,l)$ use the old idempotent on copy $l$ and identity on its private summand. This gives the upper bound.

Conversely for equal ranks $d$ the anchor images split off with a common remainder of dimension $f$. Factor each layer idempotent as $U_aV_a$ with $V_aU_a=I_d$ for $a=(i,l)$. Images and tests use only the corresponding anchor and the remainder. The block matrix of pairings through the remainder alone has rank at most $f$ and zero blocks whenever both indices differ.

Restrict the block inputs and row tests to kill this matrix at total codimension at most $nf$. While its row space contains a nonzero vector supported on a single first index, restrict each of that index's input blocks to the kernel of its component. This costs at most $n$ dimensions per rank drop. At remaining rank $r'$ deletion of any one first index is injective on the row space. For fixed first index the row groups indexed by layers have disjoint supports after that deletion, so the sum of their individual ranks is at most $r'$. Restricting the row tests to kill all remaining rows therefore costs at most $nr'$, proving the budget.

At position $a$ with total input and test loss $d_a$, the retained pairing through the anchor has rank at least $d-d_a$, since before restriction the full pairing was identity. Choose dual subpairs there of the retained rank. They give idempotents inside the anchor, with all within-layer conflicts preserved because the remainder pairings vanished. Some layer has total loss at most $f$, giving $s\ge n-f/d$. Thus the equal-rank ratio $n+f/d$ is at least $2n-s$, as claimed. This yields $N_0=2n-Kb'$ and finishes the proof.


