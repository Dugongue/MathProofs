# Simultaneous choice and parallel truth from one finite-height tree copy

This gives the missing lower bound in [Cipriani and Pauly, Theorem 4.44(i) and Question 5.6](https://arxiv.org/pdf/2305.00935#page=37). Write $T_{2k+1}$ for the full countably branching tree of height $k$, with edges between a string and each immediate extension. The ordinary subgraph copy task returns a copy retaining host vertex names, with no embedding map required. For every $k\ge2$ and all four name conventions,
$$
 \mathrm{S\text{-}Copy}_{T_{2k+1}}
 \equiv_{\mathrm W}
 \Pi^0_{2k}\text{-}\mathrm C_{\mathbb N}
 \ \times\ \widehat{\mathrm{LPO}^{(2k-3)}} .
$$
The first factor chooses an element of a nonempty $\Pi^0_{2k}$ subset of the naturals. The second decides a sequence of $\Pi^0_{2k-2}$ tests in parallel. We use the usual finite jump normal form here: LPO decides a universal clopen test up to flipping the answer, and each jump replaces the input bits by limits. Equivalently parallel LPO with $r-1$ jumps is parallel $\Pi^0_r$ truth, by the iterated limit lemma (see also Lemma 4.42 of the cited paper). Concretely an outer universal quantifier on a predicate decidable in the $(r-1)$st jump uses the iterated limit names of the predicate bits. Conversely the convergent limit names yield their bits in that jump, leaving just this outer quantifier. All tests and constructions below are relative to the supplied names. For $k=1$ the product with a negative jump is unnecessary: only $\Pi^0_2$ choice is needed.

## A unique certificate for each successful prefix

Let $r\ge1$. Given a $\Pi^0_r$ condition $B$, a claimed truth bit can be verified by a $\Pi^0_r$ test on the bit and an extra natural number so that **exactly one pair** passes. For true require code zero and $B$. For false write $B=\forall j\,D(j)$ with $D$ of class $\Sigma^0_{r-1}$ (clopen at zero), and require the least failing $j$. Its failure and all earlier successes form a $\Pi^0_r$ test. Always use unique tuple encodings.

Given $P=\forall i\,\exists j\,R(i,j)$ with $R$ of class $\Pi^0_r$, associate to each $m$ a certificate for the first $m$ requirements. For each $i<m$ supply the least successful $j$, testing $R(i,j)$ and supplying the unique false certificates just described for every earlier candidate. This gives one valid certificate per successful prefix and none otherwise. The test remains $\Pi^0_r$ because the conjunctions are uniformly finite. We may append the unique truth bits and certificates for the first $m$ members of **any independent sequence** of $\Pi^0_r$ tests without changing these counts.

Consequently the set of valid coded records is infinite iff $P$ holds, and every infinite subset supplies all the independent truth bits by looking at unbounded prefix lengths. This uniqueness prevents a single successful short prefix from supplying infinitely many children.

## Realizing the records by ordinary trees

Let $R_0(v)$ mean vertexhood and $R_{s+1}(v)$ mean that infinitely many neighbors satisfy $R_s$. On a tree with only parent-child edges a single parent cannot affect any test of infinitude. In a tree of height at most $s$, only the root can satisfy $R_s$ for $s>0$. A root satisfies this test precisely when it supports a full height-$s$ tree. These facts follow inductively using the children.

Uniformly realize a $\Pi^0_{2s}$ condition at a root of a tree of height at most $s$ with characteristic name computable from the input. At $s=1$ write the condition as $\forall i\,\exists j\,D(i,j)$ with clopen matrix. Add a child for each prefix annotated by the least witnesses, checking minimality directly. At $s>1$ use the certificate construction with $r=2s-2$ and no independent tests. Attach one child per candidate record with the recursively constructed height-at-most-$(s-1)$ tree for record validity. Invalid codes can simply carry the false test. Membership of every finite named node is decidable relative to the input, since only clopen predicates decide actual inclusion at the bottom. The rank calculation proves the required equivalence.

## One copy solves both tasks

For the lower bound put $r=2k-2$. Given choice tests $P_n$ of class $\Pi^0_{2k}$ and independent tests $B_i$ of class $\Pi^0_r$, make one component per $n$. At its root take children indexed by the augmented records for $P_n$ including the $B_i$ track. Each child supports the height-at-most-$(k-1)$ coding tree for its $\Pi^0_r$ validity. Include $n$ and the child's record in the names below that child. The result is a characteristic host, with a copy because some $P_n$ holds.

Every returned copy is connected and lies in one component. Its central vertex must be that component's root, by $R_k$. Every edge of the copy incident to this root leads to a valid record because its child supports a full height-$(k-1)$ subtree there. An enumeration of the returned edges suffices: read $n$ from a vertex and wait for root edges with records long enough for each requested bit. Root edges are recognizable from the vertex codes. The records have unbounded lengths by uniqueness. This decoder uses no original input. For $k=1$ use the clopen prefix construction on each choice candidate directly.

For the upper bound $R_1$ is $\Pi^0_2$ even on an enumerated host, by requiring arbitrarily many distinct witnessed neighbors. Induction gives $R_j$ of class $\Pi^0_{2j}$ for $j>0$. Choose a root satisfying $R_k$ and obtain all lower positive ranks in parallel, independently of the root. Embed the full tree one vertex at a time in parent-first order, searching the host for a neighbor of the required lower rank with name above all names already chosen. At level zero only positive evidence of adjacency is needed. Infinitude guarantees termination. Keep just the chosen edges. Since vertex names increase, this produces even a characteristic copy. Together the reductions prove the product formula.
