# Cancellation of complex catalysts in box experiments

Let $d\ge 1$. A table $T$ assigns a complex number to each tuple in a product of $d$ finite, nonempty alphabets. Its modes are labelled. Products $T\boxtimes U$ multiply entries and pair the alphabets mode by mode.

A local choice selects a subset of an alphabet, with the same choice reused in many tests. Allow the observers also to merge sites. For any partition of the modes into blocks, each block has the product alphabet of its modes. Each block receives a question and answers with a subset of that alphabet. The joint reading is the sum of the entries inside the resulting box. The questions and answer functions may be arbitrary. A table $U$ simulates $T$ if every such table of readings for $T$ is attainable from $U$ with the same grouping and question sets. No requirement connects answers for different groupings. Restricting to a specified set of joint questions makes no difference, since answers can be extended by empty subsets.

This is the finite array version of the weighted sample order in the anonymous project [*gln*, Image](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) and [Classes](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Classes.lean). For a finite sample with one partition per site, use the tuple of local partition classes as its label, summing weights at identical tuples. A box is the intersection of the inverse images of local sets, as follows by taking its local projections. Merging sites gives the common refinement of the corresponding partitions. A row partition at a block means precisely that rows in a class ask the same question. Unused observers can suppress whole rows independently of the sample. The proofs here use only the unmerged experiments in the necessary direction.

Call two nonzero slices in one mode *parallel* when one is a nonzero real multiple of the other. For a nonzero nonnegative table $A$, discard zero slices, group parallel slices in each mode, and sum entries over the resulting product blocks. Write $A^\flat$ for this table. Write $\cong$ for equality up to independent permutations of the labelled alphabets.

**Theorem.** Let $A,B$ be nonzero nonnegative real tables and $C$ any nonzero complex table, all of order $d$. Let $m\ge 1$ be an integer.

1. If $A^{\boxtimes m}\boxtimes C$ and $B^{\boxtimes m}\boxtimes C$ simulate each other, then $A^\flat\cong B^\flat$.
2. If neither input has parallel or zero slices, such mutual simulation holds exactly when $A\cong B$.
3. Suppose corresponding alphabets have equal sizes and each single-mode flattening of $A$ and $B$ has full row rank, with that mode indexing the rows. Then simulation in **either one direction** suffices for $A\cong B$.

The second conclusion allows linearly dependent slices. For instance a matrix with rows $(1,0),(0,1),(1,1)$ has this property. The catalyst may have repeated slices, arbitrary dependencies, phases, negative weights and total mass zero.

## Recovering the finite choices

For a mode $i$ of $T$, quotient the real coordinate space on its alphabet by the kernel of contraction with $T$, taking the target of contraction as a real vector space of complex arrays. Write $V_i(T)$ for the quotient and $v_{ix}$ for its coordinate images. Put

$$
P_i(T)=\left\{\sum_{x\in S}v_{ix}\ \middle|\ S\subseteq X_i\right\}.
$$

Repetitions are forgotten. The complex-valued real multilinear form $t$ of the table descends to these quotients and has zero kernel in each argument. The sets $P_i(T)$ span their spaces and contain zero.

If $U$ simulates $T$, use all subsets as the simultaneous questions at each unmerged mode, asking for themselves on $T$. For each point in $P_i(T)$ choose one representative subset. Reading the corresponding answers on $U$ gives maps $f_i:P_i(T)\to P_i(U)$ such that

$$
t(p_1,\ldots,p_d)=u(f_1(p_1),\ldots,f_d(p_d)).
$$

Each map is injective. Equal images would give equal readings against every tuple of points in the other spanning sets, and thus equal points by the kernel condition. Under mutual simulation these finite injections are bijections. The same follows under one-way simulation whenever the corresponding cardinalities agree.

Any such bijections extend to real linear isomorphisms. Indeed a linear relation among points on one side yields zero against all other arguments on the other side, because the maps there are onto spanning sets. The kernel condition carries the relation across, and the inverse bijections give the converse. These linear maps identify the multilinear forms.

## What the edges retain

For a nonzero complex table $T$ take the convex hull of each $P_i(T)$. It is the sum of segments $[0,v_{ix}]$. For every line $L$ supporting nonzero generators, choose one such generator $v$ on it and write all the generators on it as $a_xv$. Set

$$
e_{iL}=\left(\sum_{x:v_{ix}\in L,\ v_{ix}\ne0}|a_x|\right)v .
$$

Up to sign these are exactly the displacement vectors of the one-dimensional exposed faces. In fact a functional maximizes independently on each segment, leaving free exactly the segments in its kernel. A functional vanishing on $L$ and on no other generator line exists by avoiding finitely many proper subspaces in the annihilator of $L$. In dimension one take the zero functional and the whole segment. Conversely a one-dimensional maximizing face has all its free nonzero generators on one line. This recovers the combined length in each direction even when the generators are dependent.

Evaluate $t$ on the tuples of these edge vectors and take absolute values, obtaining a nonnegative table $D(T)$. This is well defined up to permutations. It is nonzero since the edge vectors span. The linear identifications above imply $D(T)\cong D(U)$ in the bijective case. For nonnegative $A$ the coefficients within each line have the same sign when expressed in a generator from that line, so $D(A)=A^\flat$ up to relabelling.

A nonzero mode slice of $A\boxtimes C$ is a product $a\otimes c$ of a real nonnegative slice with a complex slice. Two such products are parallel exactly when their two factors are respectively parallel over the reals. Indeed nonzero pure tensors proportional over the complexes have proportional factors, and the proportionality on the real nonnegative factors must be positive real. The other proportionality is then real as well. Thus the lines are indexed by pairs of lines. Relative to a chosen pair of representative slices, the absolute coefficients on that product line are pairwise products of the absolute coefficients on the two lines. Their sum factors. Evaluating on the representative coordinate images in each argument gives

$$
D(A\boxtimes C)\cong A^\flat\boxtimes D(C).
$$

Here using real kernels throughout keeps the signs as the only edge ambiguity.

## Cancelling the resulting tables

For a finite $d$-partite multihypergraph $H$ with one vertex of each sort per edge, let $h_H(W)$ be the sum over all sort-preserving assignments to the alphabets of $W$ of the products of the assigned edge entries. Allow isolated vertices and parallel edges. These numbers multiply under $\boxtimes$. They are strictly positive for every nonzero nonnegative $W$, since a whole sort can be sent to one coordinate of a fixed positive entry.

Under mutual simulation the edge construction and the product formula give

$$
h_H(A^\flat)^m h_H(D(C))=h_H(B^\flat)^m h_H(D(C)).
$$

Cancellation and positive roots give equal moments for all $H$. To see directly that these determine the table, isolated vertices give the alphabet sizes. Group assignments by the partitions of their sorts into equal-image classes. Subtracting the injective sums on proper quotient hypergraphs inductively recovers the injective sums. Now take the vertex sets to have the common alphabet sizes. Varying the edge multiplicities gives the sum of every monomial over all independent permutations of the table. Polynomials distinguish two disjoint finite real orbits, for example by multiplying the squared Euclidean distances to each point of one orbit. Hence the orbits coincide. This proves the first assertion, and the second follows since relabellings work with all groupings.

For the last assertion write $F=A^{\boxtimes m}$ and $n_i$ for its alphabet size at $i$. Its slices there are real linearly independent, since tensor products of independent families are independent. The contraction space of $F\boxtimes C$ at $i$ is therefore a direct sum of $n_i$ real copies of the slice space of $C$. One can apply real dual functionals to the $F$ coordinates to separate these summands, acting on real and imaginary parts separately. A subset of the paired alphabet chooses a subset independently in every copy. Thus

$$
|P_i(F\boxtimes C)|=|P_i(C)|^{n_i}.
$$

The sizes agree for both products. Even one-way simulation gives bijections, so the same proof applies. $\square$

## Why parallel slices matter

In one mode take $A=(1,3)$, $B=(1,1,1,1)$, $C=(1,1)$. The first two tables have different subset-sum sets. Both products have every integer from zero through eight as subset sums, hence simulate each other. Both compressed tables consist of the single entry four. The example also works in higher orders by adjoining singleton alphabets.

These arguments concern exact finite experiments. They imply no assertion about approximate simulation or asymptotic conversion rates. This is an informal mathematical proof.
