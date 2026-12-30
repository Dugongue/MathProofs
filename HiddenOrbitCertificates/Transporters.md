# Enlarging a transporter by its relations

Let $K$ be the automorphism group of the vertex-colored graph $X$ on $n$ ordered vertices. Put $L=K_x$ and $T=\{g\in K\mid gx=y\}$. When nonempty $T=gL$. We want only a positive certificate. Use the empty certificate for $x=y$ and assume $x\ne y$ below. All words here are single permutations in fixed encoding, checked for membership in $T$.

## Successive relations remove the commutativity requirement

Fix a constant tuple length $b\ge1$ and a polynomial-time choice of an integer $c\ge 1$ of polynomial magnitude depending only on input size. Write $Z_0(A)=1$ and $Z_{i+1}(A)/Z_i(A)=Z(A/Z_i(A))$ for the upper central series.

Start with $W_0=1$. Given a proposed $g$, form for $1\le j\le b$ the relations on ordered tuples
$$
R_{i,j}=\{(u,gw u)\mid u\in\Omega^j,\ w\in W_i\}.
$$
These are explicit by orbit traversal. For $i=0,\ldots,c-1$, compute $W_{i+1}$ as the full group of the original colored graph with these relations added. Replace the previous relations at each step. Use the polynomial test below, rejecting if it fails. Finally require $g$ to be the lexicographically least member of $g(W_c\cap L)$. The subgroup in parentheses is obtained by a point stabilizer in $W_c$. To minimize, keep the coset realizing the successive smallest attainable images, by orbit and stabilizer operations.

**Theorem 1.** Suppose $L\le Z_c(K)$. On positive inputs assume the group computations succeed for the least element of $T$. This suffices for exactly one accepting word. There is no success assumption on any other transporter, and no assumption is needed on negative inputs.

Indeed $Z_i(K)\le W_i$ by induction along every successful computation. If $h\in Z_{i+1}(K)$, conjugation by $h$ sends each $gw$ to $gw$ times an element of $Z_i(K)\le W_i$. It therefore preserves all the current relations, proving the next inclusion. Thus $W_c\cap L=L$ on every passing computation. Only the true least transporter can pass, and it does by hypothesis.

One can take $c=n^2$ to include nilpotent groups of arbitrary class, since each strict increase at least doubles the order and $|K|\le n!$. The method also works if only $L$ is in the hypercenter. At $c=1$ it is enough that $L$ commute with every member of $T$, since the first relation on singletons is the graph of $g$.

**Relative version.** On positive inputs set $A=\langle T\rangle=\langle g,L\rangle$. Suppose $L\triangleleft A$ and $L\le Z_c(A)$. Individualize $x$ in every group computation. Then $W_i\le L$ and $Z_i(A)\cap L\le W_i$. Indeed, for $h\in Z_{i+1}(A)\cap L$ the correction to $gw$ under conjugation lies both in $Z_i(A)$ and in $L$ by normality. This proves the same conclusion. No conditions on the rest of $K$ enter this relative argument.

### One explicit group test

For each new structure use fixed bounded class exposure as in [the relational exposure proof](../TwoStepReturnsAndOrbitCertificates/Separation.md). Start with no exposed vertices. Group remaining vertices by labels and full profiles of relation entries against exposed coordinates. Expose every class of size at most a fixed $d$ and iterate. Require exhaustion. The whole group can then be computed in polynomial time. One keeps the permutations of exposed points, imposing the multiset of remaining profiles as a hypergraph constraint. Lift by all bijections inside new classes, then restrict by the relations on ordered tuples. The kernels added are products of symmetric groups of degree at most $d$. The restricted composition factor algorithms in [Neuen, Theorems 1.1 and 2.4](https://arxiv.org/pdf/2002.06997) apply at each stage. The arities are fixed. Every genuine automorphism survives and the final relations enforce equality with the full group. This is a sufficient test. One may also use additional fixed intrinsic labels obtainable in polynomial time.

## Looking only at moving vertices

Assume every member of $L$ commutes with every transporter. This holds in particular for abelian $K$. For a candidate $g$ put $S=\operatorname{supp}(g)$. Thus $S$ is $L$-invariant. In this variant even arbitrarily complicated fixed parts of the graph need not pass the group test.

Use polynomial-time labels on the vertices intrinsic to $(X,x,g)$, including original colors and the mark at $x$. On $S$ compute the full group of the induced labeled graph with the relation $u\mapsto gu$ by the bounded class test. Form cells outside $S$ by identical label and identical neighborhood in $S$. For each position $i\in S$ in input order impose the following additional requirements on the group on $S$.

* Fix earlier vertices of $S$ individually.
* Carry the cell profiles to one another, preserving labels, sizes and the numbers of edges between each pair of different cells. Here a neighborhood subset is carried by the permutation of $S$.
* Fix each cell containing an earlier outside vertex setwise.

Call the resulting group $U_i$. These restrictions are polynomial-time hypergraph stabilizations under the computed group. Encode a profile by the subset of $S$ together with fixed markers for labels, size and whether it contains a particular earlier vertex. Encode ordered pairs of distinct profiles by their subsets on two tagged copies of $S$ with coordinate-tagged labels, sizes and earlier-vertex markers, together with an edge-count marker. Include the original point domain as well. The action on the tagged copies is simultaneous. The profile determines the cell, so these conditions are exact.

Require for each $i\in S$ that
$$
g(u i)\ge g(i)\qquad\text{for every }u\in U_i .
$$
Check this by one orbit. Any earlier transporter $gh$ would give a first difference at a point $i$ with $h$ fixing the preceding points. If $i$ were outside $S$, then $hi$ would also lie outside, so $g(hi)=hi\ge i=g(i)$. Thus $i\in S$. The restriction of $h\in L$ belongs to $U_i$ and violates the test. This proves uniqueness.

**Theorem 2.** It suffices that for the actual least transporter the computation on $S$ succeeds, edges between each pair of distinct outside cells are uniform, and cells of equal size and label induce isomorphic colored graphs. No verification of the last promise is required.

Indeed every member of $U_i$ then extends to an automorphism fixing $x$ and the earlier points. Use identity on fixed cells and any isomorphisms on transported cells. Uniformity and the edge counts handle all edges between cells, and the neighborhood masks handle edges to $S$. Thus a strict improvement at the least transporter is impossible. This proves existence. The choices of extensions never enter the word.

### A version with arbitrary ambient group

Use any fixed polynomial-time labeling intrinsic to $(X,x)$ instead. Let $S$ be the union of all label classes meeting the support of the proposed $g$. This is $L$-invariant for every group. Drop the relation $u\mapsto gu$ from the group computation on $S$. The same proof now works with **no commutativity condition**, under the same success and exterior-cell hypotheses on this enlarged $S$ for the least candidate. The labels on the exterior must likewise be intrinsic to $(X,x)$. This trades a group restriction for a possibly larger induced graph.

For example, take two copies of a connected core with corresponding points given matching colors, all distinct within one copy. Mark corresponding vertices in different copies. Add an arbitrary graph of a single fresh color, attaching every one of its vertices to both copies of the same specified nonempty subset of the core. The full group is the product of the core swap group and the entire automorphism group of the added graph. The least transporter fixes that graph pointwise because the exterior permutation is independent of the forced core swap. With the original colors and the mark as labels, $S$ consists just of the cores, the bound two works there, and there is a single outside cell. This includes connected inputs with arbitrary exterior automorphism groups.
