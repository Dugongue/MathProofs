# Isomorphism from sparse relations preserved by a hidden group

Let $X,Y$ be explicitly listed graphs on $n\ge2$ vertices. The argument allows an arbitrary table of colors on ordered vertex pairs, with named vertex colors as well. Write $G=\operatorname{Aut}(X)$ and $\mathcal I=\operatorname{Iso}(X,Y)$. A relation in this chapter is a simple undirected graph on the same vertices. It need not be a subgraph of $X$. A group preserves a list of relations if it preserves **each** one. All logarithms are binary.

For a group $J$ on the vertices let $U_d(J)$ be the union of those orbits of $J$ on unordered pairs of distinct vertices which, regarded as graphs, have maximum degree at most $d$. Equivalently this is the union of all $J$-invariant relations of maximum degree at most $d$. Indeed every such relation is a union of pair orbits, each with the same degree bound. Fix $d$ independently of the input size.

**Results.**

1. Suppose $G$ has at most a fixed number of vertex orbits and preserves a relation of maximum degree at most $d$ with at most a fixed number of connected components. Then the full group has an unambiguous polynomial-time certificate with guaranteed existence on this promise. In particular comparison is in promise UP. With the same promise on both sides comparison is in promise UP intersect coUP and the exact count is unambiguously computable. The relation and the orbits are hidden.
2. If that relation has at most $h$ components, the number of positive paths can instead be bounded by $2^{O(h^2\log^2 n)}$ with the same fixed bound on vertex orbits. This gives quasipolynomial ambiguity for polylogarithmic $h$.
3. Now allow arbitrarily many preserved relations of degree at most $d$. Suppose polynomial-time procedures give subgroups of the two automorphism groups, each with at most $r$ vertex orbits. If $U_d(G)$ has $h$ components, comparison has a verifier with at most $2^{O(r\log^2 n+h\log n)}$ accepting paths. This verifier works on all inputs, with $r,h$ the actual parameters on positives. It does not need the values or the preserved relations. A sharper estimate below can give polynomial ambiguity.

The hypotheses in item 3 need no transport compatibility, normality or small index of the two subgroups. For example one may use any two explicitly exhibited transitive subgroups, independently. With $r=1$, connectivity may require logarithmically many relations even when each selected relation has degree one.

## 1. Fixing a list of relations

Suppose $R_1,\ldots,R_k$ and $S_1,\ldots,S_k$ are given on the two inputs, with maximum degree at most $d$ separately in each relation. The list lengths are polynomially bounded. Choose one root in every component of the union of the $R_i$ and prescribe its image, using one vertex in every component of the target union. In polynomial time we can compute the entire coset of comparisons carrying each $R_i$ to $S_i$ and respecting these roots. We can also compute that coset without prescribed roots if the number of components is bounded by a fixed constant.

To see this, replace every vertex $v$ by a path $(v,0),\ldots,(v,k)$ with the positions as distinct colors. In layer $i$ for $1\le i\le k$ add exactly the edges of the relation with index $i$. Pin the prescribed roots at position zero. This bounded-degree graph has maximum degree at most $d+2$. Its color-preserving bijections correspond exactly to the bijections respecting the relations and the roots. Obtain their coset by bounded-degree isomorphism, using [Grohe, Neuen and Schweitzer, Section 8.1](https://arxiv.org/pdf/1802.04659#page=33) or the original [Luks algorithm](https://doi.org/10.1016/0022-0000%2882%2990009-5). Vertex colors can be implemented within a fixed degree increase.

Indeed add three leaves to each path-graph vertex and attach one further pendant path of length at least two encoding its color, with common codes on both sides. Only original vertices have degree at least four. The colors are recovered from the remaining path lengths after these vertices are removed, keeping track of the attachment points. To obtain a coset from decision, try images of points successively with corresponding new colors. In self-comparison find, for each point in order, representatives for all attainable images under the subgroup fixing the earlier points. These generate by successive cancellation.

Return to the original colored path graph. The group fixing its roots has composition factors of bounded order. Indeed the subgroup fixing everything through distance $i$ from the roots acts on the next layer through permutations of the sets of neighbors of fixed vertices, with kernel the subgroup fixing through distance $i+1$. Each quotient embeds in a product of symmetric groups of degree at most $d+2$. All subgroups of such products have bounded composition factors by successive projection to the individual coordinates. Every vertex lies in a rooted component.

Consequently we can impose the entire table $X$ by another polynomial computation, even if $X$ has unbounded degree. In a nonempty preliminary coset $uL$, pull the target table back along $u$ and compare strings under $L$ acting on ordered pairs. Vertex colors may be recorded on the diagonal together with any original diagonal data. This action is faithful. Its string-isomorphism problem is polynomial by [Luks](https://doi.org/10.1016/0022-0000%2882%2990009-5), with search and generators obtained by extra colors as before. Ordered pairs include the diagonal, so all induced permutations lift immediately. For a constant number of components, try all root-image tuples. If any succeed, the full source group is generated by the returned source stabilizers together with $u_0^{-1}u_i$ for the successful representatives $u_i$, where $u_0$ is any one of them. This follows by writing any solution as $u_i l$ in its own fiber.

## 2. Certifying the group without initial generators

Suppose $G$ has at most $r_0$ vertex orbits for a fixed $r_0$. Guess a subgroup $J\le G$ with at most $r_0$ vertex orbits, in its unique canonical table. Fix a vertex order. At every step record the lexicographically least element fixing the preceding points and realizing each possible next image, with blanks for unattainable images. Recompute the table of the subgroup generated by its entries, reject any discrepancy, and require every entry to preserve $X$. The table generates by successive cancellation. To minimize in a coset, take the least available next image using a point orbit and continue with a point stabilizer. These and all subsequent ordinary permutation group computations use [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

Enumerate every $J$-invariant relation of degree at most $d$. There are polynomially many. Each pair orbit occurring in a relation contributes at least one incident edge at a representative of some vertex orbit. The sum of the degrees at one representative per vertex orbit is at most $dr_0$. Thus it suffices to try unions of at most $dr_0$ of the at most $n^2$ pair orbits.

When the component bound $h_0$ is fixed, compute $\operatorname{Aut}(X,R)$ by Section 1 for each enumerated relation $R$ with at most $h_0$ components. Require that each returned group be contained in $J$. The table of $G$ passes every check. If a true preserved relation $R_*$ with these bounds exists, it appears in **every** trial list since $J\le G$. The corresponding group is $G$ itself, so only $J=G$ passes. This recovers the full group unambiguously on the promise.

For comparison, append the lexicographically least comparison in a right-action orbit $fJ$ to the guessed table, verifying both its validity and its minimality. On a positive pair each accepted table contributes exactly $[G:J]$ paths. On negatives no table contributes a path. Use single fixed-length encodings throughout. In particular the first claim follows.

**Both-input promise.** Suppose both graphs meet item 1. Recover both full groups on their unique accepting paths, retaining the original vertex orders. Enumerate on each side all invariant relations of degree at most $d$ with at most $h_0$ components, using the same orbit bound as before. For every pair of relations, compare the two expanded structures by Section 1 without prescribed roots. This entails only polynomially many deterministic computations. At least one relation exists on the source. Any genuine comparison sends it to an enumerated relation on the target, by conjugacy of the two full groups. Conversely a comparison of expanded structures always preserves the original data. Thus either output bit has an unambiguous verifier on this promise. The exact comparison count is also unambiguously computable, by returning zero for a negative answer and $|G|$ for a positive one.

For arbitrary component counts also run the rooted computation on every enumerated $R$, using the first vertex of each component in input order and fixing these roots. Require containment in $J$ for these groups too. The full table still passes. If $R_*$ has $h$ components, every accepted $J$ contains the **same** subgroup
$$
 K=G_{(P)},\qquad q=[G:K]\le n^h,
$$
where $P$ consists of the chosen roots of $R_*$. No canonical choice of $R_*$ among the true relations is needed for the bound.

There are at most $q^{\lfloor\log q\rfloor}$ intermediate groups $K\le J\le G$. Each can be generated over $K$ by at most $\lfloor\log q\rfloor$ elements since a strict enlargement at least doubles group order. Choose each generator from a fixed transversal for $G/K$ and pad by the identity. This counting argument does not require normality. Each table contributes at most $q$ comparison paths. This proves item 2. Neither the value of $h$ nor the actual preserved relation is needed by this verifier.

In particular any transitive graph with a connected bounded-degree invariant relation is covered by item 1. On a primitive action even one nonempty bounded-degree invariant relation suffices since its components form an invariant partition. A bounded number of individually preserved bounded-degree relations can always be replaced here by their union, increasing the fixed degree bound.

## 3. Many relations on the two sides

Let $K_X\le G$ and $K_Y\le\operatorname{Aut}(Y)$ be deterministically computed subgroups. On a positive pair let $r_X,r_Y$ be their numbers of vertex orbits. For a proposed comparison $f$ form the group
$$
 J=J_f=\langle K_X,f^{-1}K_Yf\rangle\le G.
$$
This is the group from the [two-sided coset test](../GraphPinsAndAmbiguity/History.md). We now use its pair orbits to enlarge the group available for minimization.

Start with the empty graph on $X$. Repeatedly choose a pair orbit $R_i$ of $J$ of maximum degree at most $d$ with some edge joining distinct current components. Add the whole orbit to the graph. Use a deterministic order for the choices. When no further choice exists the components are exactly those of $U_d(J)$. Their number $s$ is at most $h$, the component count of $U_d(G)$, since any $G$-invariant relation is $J$-invariant. Choose the first vertex in each final component as a root and let $L$ be the subgroup preserving $X$, each $R_i$, and fixing all roots. Section 1 computes $L$ in polynomial time.

Accept $f$ only when it is the least element of $f\langle J,L\rangle$. The least comparison in $\mathcal I$ passes since both groups preserve $X$. All negative pairs are rejected. This can be combined with the [short pin verifier](../GraphPinsAndAmbiguity/History.md) without any additional guesses. In that case use the least comparison extending the guessed pin images as $f$ and reject an empty fiber. The global least comparison is least in its own fiber, and a map can arise from only one pin tuple.

Group the accepted maps by the following three data.

* The ordered list of selected relations $R_i$ on $X$.
* The ordered list of their images $f(R_i)$ on $Y$.
* The ordered tuple of root images.

At most one accepted map has any given data. Indeed if two maps $f,f'$ share the data then $f^{-1}f'\in L$, with $L$ the same for both. The larger map cannot pass its own least-element test. This argument requires no agreement on the two candidate groups $J_f,J_{f'}$.

### Counting the orbit descriptions

We prove a bound for an arbitrary subgroup $K\le J$ with $r_K$ vertex orbits. For each $R_i$ count how many orbits of $K$ on unordered pairs it contains. The sum of these counts over the entire list is at most
$$
 d\,r_K(\log n+\log r_K).
$$
The same argument applies to the transported list under $fJf^{-1}$ with $K=K_Y$. It uses only that each addition is a single orbit joining different components.

At each stage the connected components are permuted by $J$. For each orbit $F$ of these components let $m_F$ be its number of components and let $w_F$ be the number of $K$-orbits on vertices in their union. These unions partition the vertex set and are $K$-invariant, so $\sum_F w_F=r_K$. There are two kinds of additions.

* **Within one component orbit $F$.** Every edge added lies between two different components of $F$, by invariance of the current partition and transitivity on the added edges. Every component of $F$ participates. Thus $m_F$ falls by at least a factor of two, with $w_F$ unchanged. The added edges contain at most $d w_F$ pair orbits of $K$, by counting incidences at one representative per vertex orbit.
* **Between two different component orbits $F,F'$.** All the added edges run between these two unions. Every component on each side participates. The new components on this part form one orbit, of size at most $\min(m_F,m_{F'})$, because each contains an old component from each side and $J$ was transitive on each side's components. Its weight is $w_F+w_{F'}$. Counting incidences on either side bounds the cost in pair orbits by $d\min(w_F,w_{F'})$.

The quantity $\sum_F w_F\log m_F$ never increases and drops by at least $w_F$ on the first kind of addition. It starts at most $r_K\log n$. For the second kind charge one unit to each vertex orbit of $K$ on a lighter side. The weight of its containing union at least doubles each time it is charged, so these charges total at most $r_K\log r_K$. This proves the asserted bound.

Each ordered list can therefore be described by at most $d r_K(\log n+\log r_K)$ pair-orbit names from a fixed alphabet of size at most $n^2$, with separators between nonempty groups of names. On the two sides these alphabets are obtained from $K_X,K_Y$ independently of the guessed map. Including root images gives the bound
$$
 2^{O_d((r_X+r_Y)\log^2 n+h\log n)}.
$$

For instance, consider the translation action on $\mathbb F_2^m$ and $d=1$. Its pair orbits are the matchings by nonzero differences. A list connects exactly when its differences span $\mathbb F_2^m$, requiring at least $m$ relations. This action is the full group of the table $A(x,y)=y-x$, since a map preserving the differences from zero is a translation. The example concerns the number of relations needed for connectivity.

## 4. A second count by split pair orbits

Write $\tau_d(A)$ for the number of orbits on unordered pairs of a permutation group $A$ which have maximum degree at most $d$. Call those the small pair orbits. If $A\le B$, each small pair orbit of $B$ is a union of small pair orbits of $A$, so $\tau_d(A)\ge\tau_d(B)$. Put $b=\tau_d(A)-\tau_d(B)$. There are at most $2b$ small pair orbits of $A$ that are **not** themselves orbits of $B$. Indeed, write $m_i$ for the number of pieces in the $i$th small pair orbit of $B$ and $z$ for the number of small pair orbits of $A$ outside all these unions. Then
$$
 b=z+\sum_i(m_i-1),\qquad
 z+\sum_{m_i>1}m_i\le 2b .
$$

**Two-sided bound.** On positive pairs put
$$
 b_X=\tau_d(K_X)-\tau_d(G),\qquad
 b_Y=\tau_d(K_Y)-\tau_d(G).
$$
The two full automorphism groups have equal $\tau_d$. Without knowing either difference, the verifier of Section 3 can also achieve the bound
$$
 n^h\big(1+2\min(b_X,b_Y)\big)^{2(b_X+b_Y)} .
$$
One may omit $n^h$ for $h$ bounded by any fixed constant incorporated in the verifier. In particular polylogarithmic $b_X,b_Y,h$ give quasipolynomial ambiguity without any hypothesis on the numbers of vertex orbits. For bounded $h$ and $b_X+b_Y=O(\log n/\log\log n)$ this gives polynomial ambiguity.

**Proof.** Also minimize using the subgroup $L'$ obtained from the entire list of small pair orbits of $J_f$. As before, fix one root per component of their union. When there are boundedly many components, take the whole group preserving $X$ and this list, without fixing roots. Use $\langle J_f,L,L'\rangle$ in the test. The global least comparison passes, and all previous bounds continue to hold.

Fix the two full groups for the counting argument. Every small pair orbit of $J_f$ which is a full $G$-orbit has an image independent of the chosen comparison. The remaining small pair orbits of $J_f$ are made entirely from the at most $2b_X$ exceptional small pair orbits of $K_X$ counted above. Their images under $f$ are likewise made from the at most $2b_Y$ exceptional small pair orbits on the other side, because being a full-group orbit is preserved under comparison.

Number these remaining relations in source order with labels from $1$ through $2\min(b_X,b_Y)$. For each exceptional pair orbit of $K_X$ and $K_Y$ write its label in the corresponding relation or image, and zero if unused. From these symbols we know all the exceptional relations and their images. We also know which full small orbits survive intact. A small full orbit survives precisely if it meets none of the labeled exceptional relations, since it is partitioned into small pair orbits of $J_f$. Its image is fixed. Thus these symbols specify the entire correspondence of the two lists, and we need at most $n^h$ extra root assignments in the rooted version. As in Section 3 two accepted comparisons with the same data would lie in the same coset of $L'$ and only its least map could pass. This proves the estimate.

## 5. An unambiguous certificate from one approximate statistic

Suppose the input includes an integer $t$ with
$$
 \tau_d(G)\le t\le \tau_d(G)+b
$$
for fixed $b$, or such an integer is computable deterministically in polynomial time on the promise. A two-sided additive estimate with fixed error can be shifted upward to meet this convention. If $U_d(G)$ has at most a fixed number of components, **the full source group and the comparison decision on positives have unique certificates**. No subgroups, individual relations or vertex orbit counts need be supplied. With $h$ components allowed, the comparison bound of Section 2 still holds.

Guess $J\le G$ in canonical form and require $\tau_d(J)\le t$. List its small pair orbits. Try every choice of at most $2b$ of them, deleting some of the chosen orbits and amalgamating the rest in every way. Leave all unchosen orbits intact. Retain only lists whose relations individually obey the degree bound. This enumeration is polynomial since $b$ is fixed. By the counting identity in Section 4, the entire true list of small pair orbits of $G$ occurs in these trials on every surviving branch.

As in Section 2, for each list compute the automorphism group preserving $X$ and each relation in the list, fixing one prescribed root in each component of the union. Also compute the unrestricted group preserving the list whenever the number of components is below or equal to the fixed cutoff. Require every returned group to lie in $J$. The full table passes. For the true list, the unrestricted test forces $G\le J$ when it is run, and the rooted test always forces the common subgroup of index at most $n^h$. The earlier path count applies verbatim. The statistic here refers only to one integer, but the promise on its accuracy is essential to this argument.

## Scope and prior work

The deterministic step for named auxiliary graphs is an application of classical bounded-degree methods. In particular the composition-factor argument does not assume a new general graph running-time theorem. The relation used to restrict the permutation group may be independent of every named color in the input. For comparison, [Babai and Luks, Section 4.4](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=10) study valence relative to specified vertex colors. Here the issues are how to certify **hidden** invariant relations and how to count the surviving correspondences when they are not unique. The subgroup-table argument also uses the general fact that an upper bound on the number of hidden vertex orbits can restrict guesses, as in [the primitive-orbit verifier](../GraphPinsAndAmbiguity/Coupled.md). The graph and its generated subgroups may be imprimitive throughout.

The two-sided comparison in Sections 3 and 4 is correct for arbitrary input pairs. Its stronger ambiguity conclusions depend on actual subgroups and on the component count. In particular when the only available subgroups are trivial, their numbers of vertex orbits can be $n$. These arguments give no general polynomial or quasipolynomial upper bound on ambiguity.

## 6. A linear exponent in the number of components

There is a sharper form of item 2. Under its fixed vertex orbit bound $r_0$ one can get
$$
                        2^{O(h\log^2 n)}
$$
accepting paths, without supplied subgroups. Use [Products, Section 6](Products.md) on proposed partitions of the ordered pairs. Keep proposals with at most $r_0$ diagonal orbits and enumerate all unions of at most $dr_0$ parts that yield symmetric loopless relations of degree at most $d$. For a realized partition this lists every preserved relation of the desired degree, by counting outgoing pairs at one representative in each vertex orbit. For each relation use the rooted computation of Section 2, including also the unrooted computation for boundedly many components. Generate $D$ from all resulting subgroups. Each permutation used preserves the input. Every surviving realized partition includes the true relation in its enumeration. Thus $D$ contains the common point stabilizer of the chosen roots for that relation, of index at most $n^h$. The claimed estimate follows from the pair partition bound. The same improvement works in Section 5 by carrying out its trials from the proposed pair partition, projecting ordered orbits to unordered ones and discarding duplicates.

In particular one can combine this argument with any other deterministic recovery rule of Products, Section 6, that applies on the same promise. Generate $D$ from both sets of outputs. If the two rules force respective subgroups $L_1,L_2$ on every surviving realized partition, the relevant index is at most $[G : \langle L_1,L_2\rangle]$, which can be smaller than either separate index.

