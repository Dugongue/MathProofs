# From diagrams to all edge orbits

We use the [graph and auxiliary interpretation](Universe.md) and the [geometry proof](Geometry.md). The goal is a pair of parameter-free first-order formulas on the endpoints of two edges. Even the domain test will simply be adjacency.

## Orbit data

For an edge record its kind, axial or diagonal, and its nonzero displacement $`t=(S,F)`$. The latter is a structure on the support $`U=S\cup\bigcup F`$ with one unary predicate $`S`$ and one undirected relation $`F`$. No ambient labels outside $`U`$ are retained.

Two edges lie in the same orbit exactly when their kinds agree and these structures are isomorphic. Necessity follows from the automorphism theorem. Conversely extend a support isomorphism by the two swaps of the geometry proof. If necessary interchange the two axes, and translate one endpoint onto the desired endpoint. The second endpoint is forced by the displacement. This works with either ordering of the edges. A support isomorphism can be tested by a cross relation in the auxiliary interpretation. Denote this graph formula by $`\operatorname{Eq}(e,f)`$.

In particular every edge orbit has a representative through every vertex. We next give a definable way to put membership on **all** these orbits. An auxiliary set interpretation is already available, so here we can work in ordinary set theory with a precise link back to the graph.

## A set invariant without choosing a copy

An abstract record consists of a kind, a set $`U`$, a subset $`S`$ and a simple edge set $`F`$ on $`U`$. Require $`U=S\cup\bigcup F\ne\varnothing`$ and for diagonal kind also $`F\subseteq[S]^2`$. Use a fixed set coding of tuples and two fixed finite ordinals for the kinds. All such records occur, since their underlying sets can be used as sets of labels.

Use Scott's trick. For a record $`b`$ define $`K(b)`$ to be the set of all isomorphic records of minimum rank, preserving the kind. A minimum exists by bounding the initial search by the rank of $`b`$, and Separation in a sufficiently high rank segment collects the copies of that rank. The resulting set is nonempty and is identical for two records exactly when the records are isomorphic. Let $`\mathcal K`$ be the definable class of these keys, a subclass of $`V`$.

There is a first-order graph formula relating an actual edge to its unique key in the auxiliary copy of $`V`$. Quantify an abstract record in that copy and a bijection between the actual support and the children of the code for its underlying set. Check the kind and both predicates, using the collapse values of the children in the abstract record, as in the [comparison with label data](Universe.md). Then ask inside the interpreted membership structure that the proposed key be the minimum-rank collection just defined. All choices give the same set. This procedure never takes a set of all representatives of an orbit in the class graph.

## An injection from sets to keys

For a set $`a`$ take $`T`$ to be the transitive closure of $`\{a\}`$. Use one main label $`m_u`$ for each $`u\in T`$ and put exactly these labels into the unary predicate $`S`$. For each $`u\in v`$ with $`v\in T`$ introduce three new labels $`p_{uv},q_{uv},r_{uv}`$ and put into $`F`$ the four edges of
```math
m_u\;-\;p_{uv}\;-\;q_{uv}\;-\;m_v,
\qquad q_{uv}\;-\;r_{uv}.
```
Here the dashes denote edges. Distinct roles and indices have distinct labels, given by ordinary tagged tuples. There are no other edges. Use axial kind. This includes the case $`a=\varnothing`$ with one marked point and no edges.

In the complement of the main labels, the three roles have degrees two, three and one respectively in the full graph. Thus every isomorphism preserves the direction of each arrow from a child to its parent. The root is the unique main label without an outgoing arrow. Indeed every other member of $`T`$ lies on a finite membership chain to $`a`$, and Foundation excludes an arrow out of $`a`$ within $`T`$. The directed structure and its root therefore recover $`a`$ by well-founded collapse. Taking the key of this record gives a parameter-free definable injection
```math
j:V\longrightarrow\mathcal K.
```
The construction uses the unary predicate of a general displacement, which need not contain the endpoints of its edges. Axial moves allow exactly this freedom.

## Membership on the entire edge domain

For clarity we give the class version of the Cantor–Bernstein construction explicitly. Define
```math
P=\{j^n(a):n\in\omega,\ a\notin\mathcal K\}.
```
This is a first-order class definition by finite sequences. Define $`b:V\to\mathcal K`$ by $`b(a)=j(a)`$ on $`P`$ and $`b(a)=a`$ otherwise. Its values lie in $`\mathcal K`$ since every non-key is in $`P`$. Its two branches have disjoint images because $`j[P]\subseteq P`$. Each branch is injective. A key outside $`P`$ is fixed, while a key in $`P`$ necessarily occurs at a positive iterate and so is the image of its preceding iterate. This proves bijectivity without a class choice principle.

Let $`L(e,a)`$ mean that the edge key is $`b(a)`$ inside the auxiliary universe. It is first-order by the preceding comparisons. Now define
```math
\operatorname{Mem}(e,f)
\quad\Longleftrightarrow\quad
\exists a\,\exists c\ \bigl(L(e,a)\land L(f,c)\land a\in c\bigr),
```
where the quantifiers and membership on the right are those of the auxiliary interpretation. Each edge has a unique value up to auxiliary equality. Every set occurs. Equality of values is exactly $`\operatorname{Eq}`$, so this gives the asserted isomorphism. The elementary injection by the marked membership diagrams suffices if one wants only a definable subdomain of edges. The bijection is what removes even this restriction.

The isomorphism from the edge quotient to the universe has a definable graph in set theory. There is no need for a definable choice of an edge for each set. Indeed a parameter-free graph definition selecting one edge per orbit would make each selected edge invariant under every translation, which is impossible.

## All finite tuples

Fix $`n\ge 1`$. For an ordered tuple $`(v_0,\ldots,v_{n-1})`$ temporarily order the two directions. For each $`i>0`$ take the two ordered coordinate displacements from $`v_0`$ to $`v_i`$, by line pairs. Include zero displacements. On the union of their supports keep a separate unary predicate and binary relation for each of the $`2(n-1)`$ entries. For $`n=1`$ the data are empty. Changing the temporary choice interchanges the two directions simultaneously in every pair.

Two tuples are in the same orbit exactly when these structures are isomorphic up to the simultaneous interchange. The necessity follows from the action on displacements. An isomorphism extends by the same two swaps, followed by the indicated axis choice and translation of $`v_0`$. Every other tuple entry then matches. The support union is a set of labels specified by finitely many entry tests. A single cross relation tests isomorphism for all entries at once. Trying both directions is first-order, which proves the tuple assertion.

There is an exact description of parameter-free definability as well. Give a tuple the minimum-rank key of these finite data allowing both orientations in the isomorphism test. A parameter-free set-theoretic property of this key translates to a graph formula by the same comparison with the auxiliary universe. Conversely for a parameter-free graph formula on tuples, ask in set theory whether some tuple of the specified key satisfies the formula translated by the definition of the graph. All tuples with that key agree by the orbit test. Thus the two descriptions give the same relations at every fixed finite arity. The translation is formula by formula.
