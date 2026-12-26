# The exact threshold three for fractional Haemers bounds is not semidecidable

**Theorem.** For each fixed field $k$ of characteristic different from two there is no algorithm accepting exactly the finite simple graphs $G$ with
$$
\mathcal H_f(G;k)\le3.
$$
The same holds for $\xi_f(\overline G)\le3$, with complex projective rank $\xi_f$. This remains true on a common effective family of graphs with an independent triple. On this family either all these infima equal three or all are strictly larger than three. For each of these parameters there is no computable positive lower bound in terms of graph order for the excess over three whenever the excess is positive.

A separate question is whether the infimum, given to equal three, has a finite witness. Here we distinguish the values themselves. We do not assert hardness of distinguishing values across a fixed positive gap.

We use O. G. Kharlampovich's [finitely presented solvable group with unsolvable word problem](https://doi.org/10.1070/IM1982v019n01ABEH001405). The use of this group for approximate games goes back to William Slofstra, [The set of quantum correlations is not closed](https://arxiv.org/abs/1703.08618), Theorem 1.2. We use a direct sign construction for arbitrary words and the rank metric, which lets the argument work uniformly over fields of odd and zero characteristic.

## 1. Testing nonidentity of an arbitrary word by involutions

Fix a finite presentation $\Gamma=\langle g_1,\ldots,g_a\mid r_1,\ldots,r_b\rangle$ as above. Given a word $w$, use two involutions $s_i,t_i$ for each generator, writing $X_i=s_it_i$. Evaluate inverses by reversing these two factors. Add involutions $F,B,A,J_0,C$ and impose
$$
B=w(X) F w(X)^{-1},\qquad BF=FB,\qquad A=BF,
$$
$$
C=J_0 A J_0,\qquad CA=AC=-I .
$$
Also require $r_j(X)$ to commute with every $s_i,t_i$ and with $F$. All these requirements are conjugacies of involutions or commuting products of involutions with sign prescribed. A conjugation by a word of involutions is expressed by naming its successive intermediate conjugates. An isolated commutation can equivalently be imposed by naming the commuting product.

If $w$ is identity in $\Gamma$, the system has no solution in **any nonzero unital algebra** over $k$. Indeed the word is a product of conjugates of relators and their inverses. The evaluated relators commute with the generators and $F$, so $w(X)$ commutes with $F$. Hence $B=F$ and $A=I$. Then $C=I$ contradicts $CA=-I$.

Suppose instead that $w$ is nonidentity. Since $\Gamma$ is solvable it is amenable. By the Følner criterion choose nonempty finite subsets with relative boundary tending to zero for the generators and their inverses. On each set of size $d$ let $X_i$ be a permutation agreeing with left multiplication by $g_i$ wherever that multiplication stays inside. Such partial bijections extend to permutations on the set. Each fixed word agrees with left multiplication away from $o(d)$ points, by the union bound along its finitely many letters. In particular $r_j(X)$ differs from identity in $o(d)$ columns while $W=w(X)$ has $o(d)$ fixed points. Each $X_i$ factors into two involutions by reflecting its individual cycles. Thus all required relator commutations have error rank $o(d)$.

### Balancing the sign

Duplicate this permutation model once for every assignment of signs to its $d$ points. On each copy use the corresponding diagonal sign matrix $F$ and put $B=WFW^{-1}$ and $A=BF$ exactly. All copies together have dimension $D=d2^d$. At each point moved by $W$, exactly half of the assignments give negative sign in $A$, because two distinct independent signs are multiplied. At a fixed point all signs in $A$ are positive. Therefore the two sign multiplicities differ by $o(D)$.

Take $J_0$ to exchange as many positive and negative coordinates as possible in pairs and fix the remainder. Then $C=J_0 A J_0$ is diagonal, commutes with $A$, and $CA+I$ has rank $o(D)$. All involutions used here, including intermediate conjugates, are symmetric signed permutations. Duplicating the relator errors preserves their vanishing relative ranks. These arguments work over all indicated fields with the same permutations and signs. The construction requires no assumption on the order of $w$.

## 2. Passing to partitions and three colors

Call an equation asymptotically valid if its residual rank divided by the ambient dimension tends to zero. For a sequence of matrix rings, sequences of such negligible rank form a two-sided ideal in the product. Its quotient is nonzero since the identity has relative rank one. Transpose acts on the quotient. All fixed polynomial manipulations pass to this quotient.

We spell out the exact interfaces of the algebraic constructions used here.

1. Section 3 of [Undecidable attainment of fractional Haemers bound four](../UndecidableFractionalHaemers/README.md) reproduces the two enlargements of Slofstra's Lemma 4.4 and Proposition 4.2. They convert conjugacies and commuting product equations on involutions to commuting product equations alone. Any model of the enlarged equations gives the original involutions **by identities in the algebra**, and conversely two doublings by block matrices give the enlargement. The formulas preserve transpose symmetry for symmetric inputs.
2. In the same section commuting products become partitions of identity by idempotents, with specified pairs required to have both products zero. The binary events of $X$ are $(I\pm X)/2$ and the events for each product equation are products of its commuting sign events. Section 1 there reduces partitions to lists of size at most three by adding suffix sums and copies. Each direction uses only algebra identities.
3. Sections 2 and 3 of [the three-color construction](../HaemersThreeAttainment/README.md) give a graph $X$ whose three-color model assigns a partition of identity into three idempotents to each vertex, with equal-color events annihilating one another in both orders along edges. Such a model gives the partition instance in a **nonzero corner**. Indeed the palette triangle splits identity into six orthogonal permutation idempotents. At least one is nonzero. The prism commutations let the binary vertices restrict to that corner, and the event enforcing a triple is determined there by the triangle sums. This reasoning uses no finite-dimensional trace, positivity or choice of matrix basis. Conversely the construction from partitions uses a scalar palette, copies, complements and sums.

In particular these reductions apply in the rank quotient. The two fixed doublings do not affect vanishing of relative errors. For $w=1$ in $\Gamma$, a three-color model in any nonzero unital algebra would give the impossible involutions in a nonzero corner, with that corner's idempotent as its identity. For $w\ne1$, Section 1 gives three-color models modulo negligible rank, symmetric in the real case. The formulas also give these models over the prime field for every indicated characteristic.


## 3. From incidence constraints to the threshold itself

Let $H$ have vertices $(x,i)$ where $x$ is a vertex of $X$ and $i$ is one of three colors. Make the three vertices of each $x$ a triangle and join equal colors of adjacent vertices. Put $G=\overline H$.

A representation of $H$ of type $(n,l)$ consists of rank-$l$ idempotents in dimension $n$ annihilating each other in both orders on edges. The fractional Haemers bound of $G$ is the infimum of $n/l$. To see the equivalence with fitting rank, factor a block matrix having diagonal blocks $I_l$ and zeros on edges of $H$, and take each vertex column block times its corresponding row block. Conversely factor the idempotents through their images. For projective rank use complex orthogonal projections. The triangles force $n/l\ge3$.

If a sequence of representations has $n/l\to3$, then the three idempotents on each triangle sum to identity modulo negligible rank. Indeed their sum is idempotent of rank $3l$. Thus the rank quotient has a three-color model of $X$, which Section 2 forbids for $w=1$. This proves the strict lower bound in that case, including for projective rank.

Conversely, for $w\ne1$ take the three-color models of Section 2 modulo negligible rank, in dimensions $p$. We give the details of passing to honest representations.

* Replace each event matrix $P$ by an idempotent agreeing with it on $\ker(P^2-P)$ and vanishing on a chosen complement. This kernel is invariant and has codimension $o(p)$. In the real model first symmetrize and then choose the orthogonal complement. Symmetrizing also costs rank $o(p)$ by symmetry in the quotient.
* The ranks of the three events of each vertex sum to $p+o(p)$. The lower bound follows from the sum relation. For the upper bound intersect each event image with the kernels of the other two. This loses at most the sum of their product ranks, which is $o(p)$. The three remaining subspaces are independent by applying the event idempotents.
* At each $(x,i)$ form the direct sum of the three events for $x$ cyclically starting at $i$. These idempotents in dimension $3p$ have ranks $p+o(p)$ and product ranks $o(p)$ along edges of $H$. Intersect each image with the kernels of its neighbors. The loss is $o(p)$ since the graph is fixed. Choose subspaces of the common minimum remaining dimension $l=p+o(p)$ and project onto them after applying the original idempotents. This gives exact annihilation on all edges. For orthogonal projections the chosen subspaces are already mutually orthogonal on edges.

Consequently the two infima equal three. For field representations this construction needs only the prime field. For projective rank the real construction can use rational matrices throughout. Orthogonal projection onto a rational subspace has rational entries by the inverse Gram matrix formula for a rational basis.

## 4. The decision consequences

The trivial words in the fixed presentation are recursively enumerable by enumerating products of conjugates of relators. Their complement is not recursively enumerable because the word problem is undecidable. Our threshold test accepts exactly this complement. The reduction gives the same conclusion for equality to three on the family since all values are at least three.

Suppose a computable positive rational $\delta(v)$ lower-bounded the positive excesses for graphs in the family of order $v$, for one of the stated parameters. Enumerate representations over the prime field for the field parameter, or rational orthogonal projections for projective rank, looking for ratio less than $3+\delta(v)$. Each candidate can be checked by exact finite equalities over its field. For nontrivial words Section 3 guarantees success. For trivial words the gap excludes any such witness, because prime-field witnesses extend to the given field and rational orthogonal witnesses extend to complex space. This would semidecide nontriviality. Any positive computable real bound would yield a positive rational lower estimate by successive approximation. This proves the theorem. $\square$
