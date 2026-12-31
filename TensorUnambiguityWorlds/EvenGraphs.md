# Even graph isomorphism, odd automorphisms and rigidity

Let $I$ denote GI, $E$ the existence of an **even vertex permutation** between graphs on ordered vertex sets, $O$ existence of an **odd** vertex automorphism and $F$ existence of a nonidentity automorphism. Graphs are simple. The first two are orbit questions under the symmetric and alternating groups. The phrase “special-linear GI” can be misleading. Over odd characteristic a permutation matrix has determinant one precisely for an even permutation. In characteristic two every permutation matrix has determinant one. Allowing arbitrary special-linear matrices changes the action entirely. The parity here is on vertices, independent of the sign of an induced edge permutation.

## 1. A chain with a count-preserving last step

$$
             F\le_m^p I\le_m^p O\le_m^p E\le_m^p S .
$$

For $F$ take the OR over the polynomial list of tests sending a vertex to a different vertex in a self-comparison, using colors. To combine comparisons under OR, represent an ordered pair of colored graphs by their disjoint union with two separate colors for the roles, refined by the old colors, and one new uniquely colored universal root. This is connected and comparisons are componentwise. Given tests $x\sim y$ and $u\sim v$, compare disjoint unions of the pair objects
$$
              \{(x,u),(y,v)\}\quad\text{and}\quad\{(x,v),(y,u)\}.
$$
The two matchings give precisely the two alternatives. Use a balanced tree and erase colors once at the end by [the leaf construction](Graphs.md). Total size is polynomial by constant factor growth per level and polynomially many distinct colors.

For $I\le_m^p O$, on graphs with $n\ge1$ add a private leaf to each vertex, a root adjacent to every old vertex, and two separate paths on three and five new vertices attached by an endpoint to the root. The root is the unique vertex of degree $n+2$. Deleting it leaves the two distinct odd path components and doubled old components of even sizes. The root neighborhoods identify the old vertices there. Each old isomorphism extends uniquely, acting with its sign squared under consistent orderings. Every internal automorphism is even. The connected encoding has odd size $2n+9$.
 The disjoint union of two encodings admits an odd automorphism exactly when they are isomorphic, since a swap by an isomorphism and its inverse is odd. For $O\le_m^p E$ compare the graph with its relabeling by a transposition. Exceptional small or mismatched sizes in these reductions are decidable directly.

For $E\le_m^p S$ over any odd field, take the split coordinate algebra $k^n$ with multiplication and its adjacency matrix as a named linear operator. All comparisons permute primitive idempotents and are precisely the graph isomorphisms. Apply the [diagram construction](../PrimeFieldsAndTensorStabilizerOrders/Components.md), Sections 2–7, with two separately pinned lines first and the coordinate algebra space third. Include duals as there. Choose $s$ prime to the characteristic and $q-1$ as in [Ratio](Ratio.md). Then $D=sr_1$ and $M'=sr_2$ are prime to $q-1$. The first two determinant equations force the two free scalars to be one. The last equation is $(\operatorname{sgn}\pi)^{w_3}=1$ with $w_3$ prime to $q-1$, exactly the even condition. The special comparison count is the number of even isomorphisms, while the ordinary count is $(q-1)^2$ times the total number. Empty instances are handled separately, using three pinned lines for a count of one. For a no instance one can use inconsistent pins between diagrams.

There is an extra edge $O\le_m^p A$, for the [homogeneous determinant problem](Determinants.md). Use the same construction over $\mathbb F_3$ for a self-comparison and ask for third determinant $-1$ with $\ell=2,j=1$. Thus the intermediate problem $A$ contains both ordinary tensor comparison and odd graph automorphism.

## 2. The status rules

Both $O$ and $E$ are in $\mathsf P^I$. Use [graph search and generators](Graphs.md) with an ordinary oracle. An odd generator exists precisely when some automorphism is odd. In a nonempty transporter either both signs occur or one representative gives the only sign. Hence
$$
 I\in\mathsf{coUP}\iff O\in\mathsf{coUP}\iff E\in\mathsf{coUP}
 \iff I,O,E\in U,\qquad U=\mathsf{UP}\cap\mathsf{coUP}.
$$
These also give both polarities for $F$. The reverse implication from $F$ to $I$ is not used.

In fact $F\in\mathsf{coUP}$ already implies $F\in U$. It is equivalent to promise coUP for rigid GI, and also to promise coUP for rigid even GI. For rigid sources and targets the doubled connected encodings above remain rigid, with every comparison even in corresponding orderings. Their disjoint union has a nonidentity automorphism just when they compare. Thus either $F$ in coUP or rigid even GI in promise coUP gives rigid GI in promise coUP. Rigid GI automatically has unique positive proofs. The [smart reduction of Allender et al.](https://arxiv.org/abs/1511.08189) now gives both polarities of $F$.

Explicitly, start with all vertices pinned and release one vertex $x$ at a time. Until the first symmetry appears the stabilizer before release is trivial. Any new symmetry moves $x$. Test all possible different images $y$ and different preimages $z$ of $x$ by requiring $x\mapsto y,z\mapsto x$ and retaining the remaining pins. Both sides individually pin $x$, so both are rigid. Stop at the first success. For rigidity-preserving color removal attach to each vertex three paths of pairwise distinct positive lengths encoding its color. Original vertices have degree at least three, auxiliary vertices at most two, and each color-preserving map extends uniquely. The same rigid queries recover the unique isomorphism between rigid graphs by successive pins and allow its sign to be checked. This completes the equivalences.

### Enumeration

Use the symbols of [the main table](README.md), with $B$ here meaning both polarities, $+$ positive only and $0$ neither. A triple lists $I,O,E$ in order. The column for $F$ lists possibilities conditional on the triple. These are upper lists of candidates from the proved implications.

| Tensor profiles | Triples | Options for $F$ | Number including $F$, per tensor profile |
|---|---|---|---|
| A, E, C1, C2, D1, D2 | BBB | B | 1 |
| B | BBB or +++ | B on BBB, otherwise B or + | 3 |
| C3 | BBB, +++, ++0, +00 | B on BBB, otherwise B or + | 7 |
| D3 | BBB, +++, ++0, +00, 000 | as above, additionally B, + or 0 on 000 | 10 |

Indeed the graph coUP equivalences eliminate negative-only behavior. If $I$ is positive only, the positive signs can only disappear along $I,O,E$. If $I$ lacks both then so do $O,E$. Along $F,I$ the same positive implication applies, with the independent rigid argument excluding negative-only $F$. Thus there are at most 15 combinations for the two tensor problems and $I,E$, at most 17 on adding $O$, and at most 26 on adding $F$. No realization of all these patterns by actual graph or tensor problems is asserted.

The family of graph questions can be narrower than the tensor family. If $I$ has both answers, even an adaptive reduction of a tensor problem lacking one answer to any of $I,O,E,F$ is impossible. If $I$ has only the positive answer while $E$ lacks it, then $E$ is a concrete language in $\mathsf P^I$ outside UP and coUP, and no many-one reduction $E\le_m^p I$ exists. The same observation works for each drop from positive only to neither.

## 3. Arbitrarily many coupled sign conditions

Consider isomorphism of explicitly listed colored relational structures of bounded arity with named sorts. Give each sort an order. Record the signs of the maps on the sorts as bits, and allow a specified binary linear map on these bits. This gives $k$ output bits. On a nonempty transporter the possible vectors form a coset $b+H$ in $\mathbb F_2^k$, since sign is multiplicative. In a self-comparison take $b=0$.

**Theorem.** If $E\in\mathsf{UP}$, comparison with a prescribed sign vector is in promise UP when $\dim H=O(\log n)$, even for polynomially many signs, with $n$ the explicit input length. For self-comparison $O\in\mathsf{UP}$ suffices. In either case a supplied subspace $H_0\subseteq H$ can first be quotiented out, so only $\dim(H/H_0)$ needs the bound. Empty cross-comparisons stay negative. For both polarities of GI the same decisions, without rank restrictions, follow by finding one map and generators and solving linear equations.

To see how to test one linear functional of the signs, encode sorts, tuple vertices and position incidences with distinct colors. A tuple has a vertex for the tuple and one per position, joined to the tuple and corresponding element. Every structure comparison has a unique extension. For every vertex sort whose permutation sign should not contribute, including auxiliary sorts, attach a tied copy in a separate color by a matching. Its sign now occurs twice. Use corresponding block orders on source and target. Erase colors by the path construction above with three **even** distinct lengths per color, choosing distinct triples. Each block substituted for one vertex has odd size, so the sign is unchanged. To test odd instead of even, transpose two labels on one side. For a self-test requiring odd use $O$ directly, and zero is always attainable in the homogeneous image. Handle degenerate sizes separately.

After any indicated quotient, let $\dim H\le r$ and still denote the dimension of the ambient space by $k$. If $v$ is outside the coset, the separating functionals satisfy $\chi(H)=0$ and $\chi(v+b)=1$. They form a nonempty affine subspace of codimension at most $r+1$ in the dual. The following polynomial list meets every such subspace.

For $k>0$ take a binary extension field $K$ of size strictly greater than $2^{r+2}k$ and at most twice that bound. Use all functionals with coefficient vectors
$$
                 (\operatorname{Tr}_{K/\mathbb F_2}(t s^i))_{0\le i<k}
                      \qquad (s,t\in K).
$$
A binary irreducible polynomial can be found by enumerating monic polynomials and testing irreducibility in this size range. For every nonzero binary vector the average of the associated sign character over the list has absolute value at most $(k-1)/|K|$. Averaging over $t$ kills every $s$ except roots of a nonzero polynomial of degree at most $k-1$, by trace nondegeneracy. The indicator of an affine subspace of codimension $a$ is a sum of $2^a$ signed characters each with coefficient magnitude $2^{-a}$, by multiplying the $a$ parity tests. Its list average therefore differs from $2^{-a}$ by less than $2^{-r-1}$ and is positive for $a\le r+1$.

Require the ordinary comparison and all the individual tests $\chi(v)$ in this list. If $k=0$ use just the ordinary test. A wrong vector fails some test, a right vector passes all. Polynomial conjunction preserves UP by taking all certificates in fixed order. No estimate of $b$ and no basis of the unknown image is used. For the unrestricted two-sided version the colored graph construction with uniquely extending paths turns graph generators into structure generators. Their images span $H$. This also explains why many coupled signs cost no extra complexity under the graph two-sided hypothesis.
