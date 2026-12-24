[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-records"></a>

# 7.1 · Canonizing families of boundary maps

An attachment to a set of vertices may specify a prescribed order on its boundary, or it may allow a group of changes to that order. The supports of two boundary maps may coincide or intersect, and a single permutation on the vertices must act on all the maps. We first give the reduction from this problem to Theorem [6.7](Subsets.md#thm-subset). We use the marks of Ye, Chu and Zhang [YCZ, Sections 6–8](Sources.md#ycz). The new step here is to choose a common numbered image of all occupied cosets at every refinement, carrying the full family of maps to that image.

## Conventions for the reduction

Let $`[s]=\{1,\ldots,s\}`$, with $`[0]=\varnothing`$. Use right actions and compose maps from left to right. An injection $`x\colon[s]\to U`$ defines a record $`\Theta x=\{\theta x\mid\theta\in\Theta\}`$ for a group $`\Theta\le S_s`$ on its positions. Its support is $`x([s])`$. In products involving $`x^{-1}`$, the inverse is defined on this support. Two such records for the same group are equal exactly when their supports agree and $`xy^{-1}\in\Theta`$, where $`x,y`$ are the respective representatives. The lexicographically least representative of a record can be found in polynomial time by successive point stabilizers. At each position choose the least attainable value consistent with the previous choices. Injectivity identifies that value with a unique position of the original list.

<a name="thm-records"></a>

### Theorem 7.2 · Records on varying supports

Let $`H\le\operatorname{Sym}(U)`$ be in $`\widehat\Gamma_t`$, with $`t\ge2`$. A type $`i`$ specifies a fixed name, a length $`s_i\le b`$ and a group $`\Theta_i\le S_{s_i}`$. A record of type $`i`$ is a pair $`(i,\Theta_i x)`$ with $`x\colon[s_i]\to U`$ injective. Under the action

```math
(i,\Theta_i x)^g=(i,\Theta_i xg), \qquad g\in H,
```

a finite multiset of records admits deterministic canonization in

```math
F(t)2^{O(\log^2(b+2))}N^{O(1)}
```

bit operations for total explicit length $`N\ge2`$. We obtain a transporter and generators of the full stabilizer. The multiplicities may be given in binary.

We use the time convention from [Section 5.7](Recursion.md#sec-fast), and every polynomial exponent below is independent of $`t`$ and $`b`$. The restriction on $`H`$ concerns the point set $`U`$. The groups on the positions need satisfy no condition except their degree bound. Only types of positive multiplicity need be processed. The data of the type, including the subgroup on the ordered positions, are fixed under the action on $`U`$.

We recall some elementary conventions for using Theorem [6.7](Subsets.md#thm-subset). A family of numberings of $`A`$ onto $`[|A|]`$ is a coset $`\alpha H`$ with $`H`$ acting on the target. We call these target positions slots. For an isomorphism $`f`$ carrying $`A`$ to $`A'`$ we call two such families covariant if

<a name="eq-core-covariance"></a>

**(7.3)**

```math
\mathcal L'=(f|_A)^{-1}\mathcal L .
```

In particular their target groups agree. To process an additional datum $`B`$ on $`A`$, canonize $`B^\alpha`$ under $`H`$. If $`gH'`$ is the family of all maps in $`H`$ to the chosen image, keep $`\alpha gH'`$. Replacing $`\alpha`$ by $`\alpha h`$ replaces $`gH'`$ by $`h^{-1}gH'`$ and hence leaves the new family unchanged. This operation preserves covariance when the data correspond under the isomorphism. When the action uses an auxiliary domain, always take the full preimage of the resulting coset, including the kernel. One can retain a disjoint copy of the original points to make the action faithful.

We use fixed orders on named sets. For every group on such a set, one can choose the same generators from any presentation. In the pointwise stabilizer chain in point order, take at each level the least permutation taking the next point to each attainable image. Successive orbit tests compute these permutations in polynomial time, and the coset decomposition at each level proves generation. We normalize target groups and the groups on labeled positions this way whenever making a choice that must depend only on the subgroup. In particular deterministic algorithms on such normalized data give identical results at corresponding stages. We use the standard permutation group operations, including images, kernels and lifts for explicit actions, as in [YCZ, Section 3](Sources.md#ycz).

The following uses of the subset algorithm will be convenient. We use canonical images in the original domains, with a map to each image. If the stabilizer is needed separately, it is available by self-comparison using [YCZ, Proposition 3.8](Sources.md#ycz).

**1.** Give each fixed color a separate marker and adjoin its marker to each member of that color. Equal sets can first be merged, using their total positive multiplicity as a further color. Only the different values present are needed. They are invariant as a set under a change of point names. Ordered strings on a domain are encoded by colored singletons, and indicators directly by subsets.

**2.** Encode an ordered tuple $`(a_1,\ldots,a_r)`$ by the subset of pairs $`(j,a_j)`$ for $`1\le j\le r`$, with a length marker if needed. The group moves the letters and leaves the positions fixed. This uses a number of slots polynomial in the written data even when the full tuple space would be much larger.

**3.** To canonize a multiset of sets of tuples, first canonize the union of the tuples that occur. List the distinct tuples of the canonical union in order. Its stabilizer acts by lookup on these names. Transport the original sets to subsets of this list and canonize that family under the induced action. Retain any individual tags by separate markers. Equal canonical data at the second step give equal actual sets of tuples because the list at the first step is fixed. Every transporter of the original data to their chosen image preserves the first step, since the union is determined by the data. Taking full preimages therefore retains every transporter.

These constructions have polynomial overhead. The group on the auxiliary domain is always an image of a subgroup of the original group, so the composition bound is unchanged.

## The mark used in a refinement

We state precisely the external group-theoretic input. Here the parameter is the number of positions, independently of the number of records on the ambient point set.

<a name="prop-core-mark"></a>

### Proposition 7.4 · Mark construction of Ye, Chu and Zhang

For $`\Theta<R\le S_s`$ on the fixed label set $`[s]`$, one can deterministically construct an explicit finite $`R`$-set $`\Omega`$ and a set $`Z`$ of ordered tuples of elements of $`\Omega`$ with

<a name="eq-core-mark"></a>

**(7.5)**

```math
\Theta\le J=\Stab_R(Z)<R .
```

A marked subset is allowed as a set of one-letter tuples. The size of the domain, the generator actions and the total written length of the tuples, as well as the construction time for compressed input generators, are bounded by $`2^{O(\log^2(s+2))}`$.

This is the mark of [YCZ, Definition 6.3](Sources.md#ycz). To identify the hypotheses of the construction, choose a chief series $`1=R_0<\cdots<R_e=R`$ of $`R`$ and the least $`j`$ with $`\Theta R_j=R`$. In $`K=R/R_{j-1}`$ the subgroup $`M=R_j/R_{j-1}`$ is minimal normal, and $`P_0=\Theta R_{j-1}/R_{j-1}`$ is a proper supplement of $`M`$. By [YCZ, Lemma 6.6](Sources.md#ycz) it suffices to take a $`K`$-action with a mark fixed by $`P_0`$ and moved by some element of $`M`$. This is [YCZ, Corollary 7.10](Sources.md#ycz) for elementary abelian $`M`$ and [YCZ, Corollary 8.4](Sources.md#ycz) for nonabelian $`M`$. Pulling the action back to $`R`$ proves [7.5](Graphs.md#eq-core-mark). The construction here is applied to the two groups on $`[s]`$ alone, whose compressed presentations have length polynomial in $`s+2`$. We do not need a canonical choice of mark under conjugation of the two groups. We need the same choice for literally identical groups on fixed slots.

For clarity, $`J`$ itself can be obtained by subset self-comparison using [YCZ, Proposition 3.8](Sources.md#ycz) on the tuple encoding above, retaining the original $`s`$ points. The acting group on the enlarged domain is an image of $`R\le S_s`$. It belongs to $`\widehat\Gamma_{\max(2,s)}`$, regardless of $`|\Omega|`$. Consequently the cost, including computation of $`J`$, is still $`2^{O(\log^2(s+2))}`$. The mark construction is used only on the local position groups. At the next step the group moving the marked copies will come from the ambient point group.

## Refining the occupied cosets

**Proof of Theorem [7.2](Graphs.md#thm-records).** Process the types in their fixed order. After completing a type transport all pending records by the chosen map and continue in the stabilizer of the completed types. This is the successive operation in [7.3](Graphs.md#eq-core-covariance). Fix one type, suppress its name, and put $`s=s_i`$ and $`\Theta=\Theta_i`$. The case $`s=0`$ only records a multiplicity.

For $`\Theta\le R\le S_s`$, replace each $`\Theta x`$ by its *parent* $`Rx`$, adding multiplicities of equal parents. Start with $`R=S_s`$. The parents at this level are exactly the supports, so the subset algorithm supplies a canonical multiset, a transporter and the residual point group. Apply the transporter to the actual records, including their position lists. At each later stage the multiset of occupied $`R`$-parents in the current coordinates is already canonical, and the current point group $`P`$ is its full stabilizer inside the previously allowed action. All later refinements keep track of their coarser parents because coarsening is a well-defined equivariant function.

If $`R=\Theta`$ the type is finished. Otherwise choose the mark of Proposition [7.4](Graphs.md#prop-core-mark). For each distinct occupied parent $`C=Rx`$, let $`\rho_C`$ be its least injection. The list of parents, ordered by these injections, is fixed in the current coordinates. For $`g\in P`$ put

<a name="eq-core-change"></a>

**(7.6)**

```math
k_C(g)=\rho_C g\rho_{Cg}^{-1}\in R .
```

The support of $`Cg`$ is the image of the support of $`C`$, so the inverse is used only on its domain. Membership in $`R`$ follows from $`R\rho_Cg=R\rho_{Cg}`$. These elements satisfy

```math
k_C(gu)=k_C(g)k_{Cg}(u).
```

Thus $`P`$ acts on the disjoint union of copies $`\Omega_C`$ by sending $`(C,a)`$ to $`(Cg,a^{k_C(g)})`$. Give each parent a marker which also moves by $`C\mapsto Cg`$.

In these coordinates encode a finer parent by

<a name="eq-core-coset-code"></a>

**(7.7)**

```math
Jx\longmapsto \bigl(C,Z^{x\rho_C^{-1}}\bigr), \qquad C=Rx,
```

placing the tuple set in the copy $`\Omega_C`$. This uses the local coordinates of [YCZ, Lemma 6.4](Sources.md#ycz) for injections with possibly different supports. For two lists in the same parent,

```math
(x\rho_C^{-1})(y\rho_C^{-1})^{-1}=xy^{-1}.
```

Consequently their marks agree precisely when $`xy^{-1}\in J`$. Different parents have different markers. This proves that [7.7](Graphs.md#eq-core-coset-code) is well defined and injective. In particular, replacing $`x`$ by a different representative of the input record has no effect since $`\Theta\le J`$. Equivariance follows from

```math
(x\rho_C^{-1}) k_C(g) = xg\rho_{Cg}^{-1}.
```

Canonize the multiset of these encoded pairs under $`P`$ by the two subset operations for sets of tuples. In the second operation include each moving parent marker in the subset for the record. The tuple names are taken from the disjoint copies and the parent markers lie in a separate domain. This also handles an empty tuple set. The image action belongs to $`\widehat\Gamma_t`$ because it comes from $`P`$. Lift the answer to the original points and apply the transporter to the actual lists. By equivariance and injectivity, in the fixed parent coordinates the resulting multiset of $`J`$-parents is uniquely determined by the chosen image. It can be read from the transported lists, so no inversion of a mark is necessary. Conversely every point map taking the finer parents to this image necessarily takes the old parents to their chosen image and transports the encoded pairs. Thus the lifted answer retains the entire coset. Replace $`R`$ by $`J`$ and repeat.

Every stage uses a single action on the original points. In particular a point common to the supports of several records has one image, even if different local coordinates are used above the different parents. The procedure never chooses independent permutations on the copies of $`\Omega`$.

There are at most $`\log(s!)`$ strict decreases for the type. The number of occupied parents is at most the number of written records. Parent representatives are found by the least-list rule, and each $`k_C(g)`$ can be evaluated on $`\Omega`$ by constructive membership in $`R`$. Normalize generators and rebuild the copies from the original lists in their current positions at each stage. The explicit size at any stage is $`2^{O(\log^2(b+2))}N^{O(1)}`$. This bound is in the original input length since the auxiliary domains of previous stages are discarded. Multiplicities need at most the bit length of the sum of the input counts. The tuple encoding, the two subset calls and all lifts cost $`F(t)2^{O(\log^2(b+2))}N^{O(1)}`$ per stage. The number of types and stages contributes only a polynomial factor, proving the claimed bound.

∎

<a name="sec-cores"></a>

# 7.8 · Canonizing graphs through invariant cores

<a name="thm-graph"></a>

### Theorem 7.9 · Graph reduction before the cubic refinement

Let $`h\ge3`$. A simple undirected graph on $`n`$ vertices, possibly with vertex colors, excluding a subdivision of $`K_h`$ admits a deterministic canonical labeled copy and the coset of all labelings to it in $`F(O(h^5))(n+2)^{O(1)}`$ time, plus polynomial time for reading and restoring color names. The parameter need not be supplied.

We now deduce Theorem [7.9](Graphs.md#thm-graph) from Theorem [6.7](Subsets.md#thm-subset). The graph decomposition is the one of Ye, Chu and Zhang [YCZ, Sections 4 and 5](Sources.md#ycz). We use their rule for choosing the core and their observation that only the last expansion of the core requires trials. The two structural inputs to that rule are due to Grohe, Neuen and Wiebking [GNW](Sources.md#gnw) and to Neuen [NeuenTopo](Sources.md#neuentopo). We give the details needed to turn the decomposition into a canonization algorithm.

The distinction between a candidate numbering and a labeling of a canonical graph will be important. Color refinement gives candidate numberings of the core. These can include maps that fail to preserve adjacency, and even an automorphism of the induced core may fail to extend to the graph. We first impose the actual core data. We then encode each component outside the core by its canonical marked graph and a single injection into the core, taken up to a group on the positions of the injection. Theorem [7.2](Graphs.md#thm-records) canonizes all these injections under one action on the core. This enforces compatibility even when several components meet overlapping sets of core vertices.

## Refinement and small classes

Throughout this section graphs are finite, undirected and simple. When colors are present, a vertex carries a color and the two orientations of an edge may carry different colors. Colors take values in fixed ordered alphabets and are preserved by isomorphisms. Given a partition $`\mathcal P`$ of the vertices of $`P`$, the next refinement retains the old class of $`v`$ and records, for $`B\in\mathcal P`$ and oriented colors $`a,b`$, the numbers

<a name="eq-core-counts"></a>

**(7.10)**

```math
m_v(B,a,b)= \bigl|\{w\in B\cap N_P(v): \eta(v,w)=a,\ \eta(w,v)=b\}\bigr|,
```

where $`\eta`$ is the oriented edge coloring. Vertices are in the same new class precisely when these data, including the old class, agree. The uncolored case has one oriented color. In particular, the definition works on a complete graph whose oriented colors encode both presence and absence of edges of another graph.

Fix an integer $`t\ge2`$. Start with the vertex color classes, giving each seed in a set $`A`$ its own singleton class disjoint from all other classes. Refine to stability by [7.10](Graphs.md#eq-core-counts). Then split every class of size between $`2`$ and $`t`$ into singletons. Continue alternating these operations until neither changes the partition. The *closure* is the set of vertices in final singleton classes. Write $`\operatorname{cl}_t(P,A)`$ for this operation on the underlying uncolored graph. We will specify separately when using additional colors.

The final partition is the coarsest refinement of the initial one stable under both operations. Indeed, suppose a jointly stable partition refines the current one. Counts into a current class are sums of counts into its finer classes, so the stable partition still refines the next color refinement. Every class of the stable partition inside a current class of size at most $`t`$ must be a singleton. Thus it also refines the result of each small split. This proves the claim by induction. In particular, closure is equivariant, increases under inclusion of seed sets, and is idempotent. For idempotence, the final partition already refines the initial one obtained by making its entire singleton set the seeds. The coarsest refinement property and monotonicity give equality. There are at most $`|V(P)|-1`$ strict refinements for a nonempty graph.

<a name="lem-core-refine"></a>

### Lemma 7.11 · Numbering the closure

Suppose the seed set has a covariant family of numberings with target group in $`\widehat\Gamma_t`$. In time $`F(t)(n+2)^{O(1)}`$ on an $`n`$-vertex graph with colors compressed to ordered ranks, one can construct a covariant family of numberings of the closure with target group in $`\widehat\Gamma_t`$. The numbering of the seeds induced by each output map, using the inherited seed slots, belongs to the original family.

**Proof.** Carry a family of numberings of the *classes* of the current partition. Its target group will preserve class sizes. Initially canonize the vertex colors on the seed slots by Theorem [6.7](Subsets.md#thm-subset). Give each nonempty remaining color class a fixed additional slot in increasing color order. This preserves the seed restriction and is covariant.

Consider one refinement. For a new class $`C`$ and any $`v\in C`$ form a subset of a tagged domain recording the following data.

**1.** Include the old slot of the parent class of $`C`$ with a parent tag.

**2.** For each old class $`B`$ and oriented color pair $`(a,b)`$ include a point consisting of a count tag, the slot of $`B`$, the pair $`(a,b)`$ and the value $`m_v(B,a,b)`$.

**3.** Include a size tag with the value $`|C|`$.

These subsets have polynomial explicit size since the values range from $`0`$ to $`n`$ and the colors have been compressed. The first two parts distinguish the classes. The last part ensures that the sizes are visible in the image. The old target group acts diagonally on the copies of the old slots, fixing every tag, color and numerical value. It therefore gives a group in $`\widehat\Gamma_t`$ on the tagged domain.

Choose an old numbering. Canonize the family of subsets by Theorem [6.7](Subsets.md#thm-subset) and take the full preimage of the answer in the old target group. List the distinct canonical subsets in lexicographic order. The resulting transporter gives a numbering of the new classes by this list, and the stabilizer of the canonical family permutes their names by lookup. Every element has a unique induced permutation because the subsets are all distinct. This induced group belongs to $`\widehat\Gamma_t`$ by closure under subgroups and images.

To check covariance, choose corresponding old numberings using the isomorphism $`f`$ in [7.3](Graphs.md#eq-core-covariance). The two families of subsets are identical and corresponding classes have identical subsets. The full transporter therefore gives corresponding numberings of the new classes. Changing the old numbering merely translates the transporter. The parent tags ensure that the action on previously distinguished singleton classes is inherited from an allowed old action.

For a small split, replace each affected slot by a consecutive interval of length equal to the class size. Give each unaffected slot an interval of length one. Place these intervals in the old slot order. A new numbering over an old one may use every bijection within a split class. Lift each generator of the old target group by matching the corresponding intervals in order, and adjoin the symmetric group on each split interval independently. These give the full group of lifts. Its kernel on the old slots is the product of the new symmetric groups, each of degree at most $`t`$. Closure of $`\widehat\Gamma_t`$ under extensions proves the group bound. The use of all bijections ensures covariance even though no ordering within a split class was given.

At termination, the singleton slots are determined by the target size data. Restrict to those slots and number them in increasing order. At every step the images of earlier seed classes form a specified set of slots by the parent indicators and the interval construction. Following these identifications gives the stated seed property. The number of steps and the sizes of all subset families are polynomial in $`n+2`$. Compress generators after each projection or lift. This proves the time bound.

∎

As a first consequence, suppose some ordered tuple of $`r`$ distinct vertices gives full closure when used as seeds. Try every such tuple, with its prescribed order, testing for full closure first. For a successful tuple, canonize the actual vertex colors and colored adjacency on the resulting slots under the target group. This is a string problem on the vertices and ordered pairs, with a separate symbol for a nonedge. Take the least labeled graph over successful trials and retain all maps giving it. The result is invariant because isomorphisms biject the trials and transport their families. Every automorphism takes a minimizing labeling to another such labeling, so the answer is the full labeling coset. The cost is $`F(t)(n+2)^{r+O(1)}`$. In a connected graph of maximum degree $`d`$, one seed suffices for $`t=\max(2,d)`$. Each neighbor of a singleton must, after stable refinement, lie in a class contained in its neighborhood, of size at most $`d`$. Repeated splits propagate along paths. This gives a bound of $`F(d)(n+2)^{O(1)}`$ for canonization of connected graphs with maximum degree $`d`$.

## Structural inputs and choice of the core

For a graph $`P`$ and a vertex set $`Z`$, write $`N_P(Z)`$ for the vertices outside $`Z`$ having a neighbor in $`Z`$. We choose the cuts using only the underlying uncolored graph. Two different closure operations enter the construction. Ordinary closure controls the size of $`N_P(Z)`$. The other closure lets us number a large set starting from a single distinguished vertex.

For the second operation, let $`W`$ be a nonempty connected graph. Use three-dimensional Weisfeiler–Leman refinement on $`W`$. Initially color an ordered triple by its equality and adjacency pattern. At a round with coloring $`\xi`$, retain the color of $`(x,y,z)`$ and append the multiset of triples

```math
\bigl(\xi(u,y,z),\,\xi(x,u,z),\,\xi(x,y,u)\bigr), \qquad u\in V(W).
```

The same $`u`$ occurs in all three entries. Order the signatures by sorting each multiset and comparing the resulting data lexicographically. Assign consecutive color names in this order. At the first stable partition write $`\xi_\infty`$ for the coloring and put $`\chi_W(v,w)=\xi_\infty(v,w,w)`$. A diagonal class is a fiber of $`v\mapsto\chi_W(v,v)`$. Define $`\operatorname{cl}_t(W,\chi_W,A)`$ by using the complete graph with vertex colors $`\chi_W(v,v)`$ and, on distinct ordered pairs, arc colors

```math
\bigl(\mathbf 1_{\{v,w\}\in E(W)},\chi_W(v,w)\bigr).
```

Thus nonneighbors also contribute to [7.10](Graphs.md#eq-core-counts) in this operation.

<a name="prop-core-structure"></a>

### Proposition 7.12 · Structural inputs

Suppose $`P`$ has no subdivision of $`K_h`$, where $`h\ge3`$.

**1.** If $`t\ge3h^3`$ and $`D=\operatorname{cl}_t(P,A)`$ for any $`A`$, then $`|N_P(Z)|<h`$ for every component $`Z`$ of $`P-D`$.

**2.** There is an absolute constant $`c`$ such that, for $`t\ge ch^5`$ and every nonempty connected induced subgraph $`W`$ of $`P`$, some diagonal class $`X`$ satisfies

<a name="eq-core-anchor"></a>

**(7.13)**

```math
X\subseteq\operatorname{cl}_t(W,\chi_W,\{v\}) \quad\text{for every }v\in X.
```

The first such class in diagonal color order can be found in polynomial time.

The first assertion is [GNW, Theorem 4.1](Sources.md#gnw) in the form of [NeuenTopo, Theorem 3.3](Sources.md#neuentopo). For the second, apply [NeuenTopo, equation (1), Theorem 4.1 and Corollary 4.2](Sources.md#neuentopo) to $`W`$, which inherits the exclusion. We spell out why the stopping rule for refinement causes no change to these applications, following [YCZ, Proposition 4.6](Sources.md#ycz). Continuing to joint stability can only increase the singleton set, so [7.13](Graphs.md#eq-core-anchor) persists. For the first assertion, use the final singleton set $`D`$ itself as the seed set in the cited theorem. By idempotence even joint stability from $`D`$ gives no additional singletons, so any earlier termination has exactly the same singleton set. The color order of diagonal classes is invariant. The triple coloring stabilizes in polynomially many rounds, and testing [7.13](Graphs.md#eq-core-anchor) for all the classes uses at most $`|V(W)|`$ computations of closure.

<a name="def-core-rule"></a>

### Definition 7.14 · Pieces and expansion

A piece $`(P,S)`$ is a nonempty connected induced graph with its original colors and a marked subset $`S`$ called its old boundary. Isomorphisms must carry the marked subset onto the marked subset. The interior is $`V(P)\setminus S`$. Fix $`b\ge2`$ and $`t=b^5`$. Start with the connected components as pieces with empty old boundary. In each piece proceed as follows.

**1.** Initialize $`D=\operatorname{cl}_t(P,S)`$.

**2.** While $`|D|\le b`$ and $`P-D`$ has exactly one component, put $`W=P-D`$. Take the first diagonal class $`X`$ satisfying [7.13](Graphs.md#eq-core-anchor). If none exists, declare failure. Otherwise replace $`D`$ by $`\operatorname{cl}_t(P,D\cup X)`$. Record the set before each expansion and the class that was added.

**3.** Require $`D\ne\varnothing`$. For each component $`Z`$ of $`P-D`$ put $`U_Z=N_P(Z)\subseteq D`$. Require

<a name="eq-core-size"></a>

**(7.15)**

```math
|U_Z|\le b,\qquad |Z\cup U_Z|<|V(P)|.
```

If any check fails, declare failure. Otherwise $`D`$ is the core and we continue recursively on the children

```math
(P[Z\cup U_Z],\, U_Z).
```

The child carries the original colors and its new mark $`U_Z`$. The old mark $`S`$ is retained on the parent core.

<a name="lem-core-search"></a>

### Lemma 7.16 · Uniform parameters

Try $`b=2,4,8,\ldots`$ with $`t=b^5`$ until the construction succeeds on the entire input. The search takes polynomial time and its result is invariant. For every $`h\ge3`$ such that the graph excludes a subdivision of $`K_h`$, the selected parameters satisfy $`b=O(h)`$ and $`t=O(h^5)`$. At most $`n^2`$ pieces occur in any attempt on an $`n`$-vertex graph.

**Proof.** This is the single input version of the construction in [YCZ, Definition 4.7, Lemmas 4.8, 5.8 and 9.1](Sources.md#ycz). Isomorphisms preserve ordinary closure, the ordered list of candidate classes in each connected remainder and the test in [7.13](Graphs.md#eq-core-anchor). Hence the entire sequence of expansions, including the children or the event of failure, is invariant. Each expansion adds a nonempty set disjoint from the old core, so there are at most $`n`$ expansions in a piece.

Take $`b\ge h-1`$ and $`b^5\ge\max\{3h^3,ch^5\}`$. Proposition [7.12](Graphs.md#prop-core-structure) supplies an eligible class whenever needed. If the initial $`D`$ is empty, the piece is connected and nonempty, so an expansion takes place. The final $`D`$ is always an ordinary closure. The first part of the proposition gives $`|U_Z|\le h-1`$. If at least two components remain, each child omits the vertices of all the other components. If exactly one remains, the loop ended with $`|D|>b`$, so the child omits a vertex of $`D`$. This proves the strict decrease in [7.15](Graphs.md#eq-core-size). Every child is connected since each vertex of $`U_Z`$ has a neighbor in $`Z`$. It inherits the exclusion, so induction proves success. The first power of two satisfying these sufficient conditions is $`O(h)`$.

A child has interior $`Z`$, contained in the interior of the parent since $`S\subseteq D`$. Siblings have disjoint interiors. Thus at any depth there are at most $`n`$ pieces, and strict decrease gives at most $`n`$ depths. These bounds apply to failed attempts as well, since the tests precede recursion. Once $`t\ge n`$, the initial closure is full at every root. Consequently only $`O(\log(n+2))`$ polynomial-time attempts are necessary. The algorithm need not know $`h`$ or $`c`$.

∎

## Numbering a core from the last expansion

<a name="lem-core-trials"></a>

### Lemma 7.17

For a successful piece $`(P,S)`$ we can produce a nonempty list of at most $`|V(P)|+1`$ trials. Each trial gives a candidate family of numberings of $`D`$ with target group in $`\widehat\Gamma_t`$. Every marked isomorphism bijects the trials and transports corresponding families as in [7.3](Graphs.md#eq-core-covariance). The work is $`F(t)(n+2)^{O(1)}`$ per piece.

**Proof.** We adapt the last expansion argument of [YCZ, Proposition 4.9](Sources.md#ycz). If there was no expansion, the single trial uses all bijections of $`S`$ onto $`[|S|]`$ as seed family. Since $`|S|\le b\le t`$, its target group is allowed. Apply Lemma [7.11](Graphs.md#lem-core-refine) to the ordinary closure.

Otherwise let $`D_0`$ be the set just before the last expansion, let $`W=P-D_0`$ and let $`X`$ be the class added in that expansion. Then

```math
|D_0|\le b,\qquad D=\operatorname{cl}_t(P,D_0\cup X).
```

For every $`v\in X`$ make a trial. Use Lemma [7.11](Graphs.md#lem-core-refine) on the pair coloring of $`W`$ with just $`v`$ as seed. By [7.13](Graphs.md#eq-core-anchor) its closure contains $`X`$. Canonize the indicator of $`X`$ on the closure slots by Theorem [6.7](Subsets.md#thm-subset), then restrict the resulting family to $`X`$ and renumber in induced order. This gives a covariant family for corresponding pointed inputs. Take its product with all numberings of $`D_0`$ into a separate interval. The sets $`D_0`$ and $`X`$ are disjoint, and the product group belongs to $`\widehat\Gamma_t`$. A final application of Lemma [7.11](Graphs.md#lem-core-refine) to ordinary closure now gives the required family on $`D`$.

All earlier expansions enter this computation only through the invariant set $`D_0`$. Its size permits us to start afresh with the symmetric group there. In particular, there is no product of numbers of trials over successive expansions. The asserted bound follows from the two refinement calls and one subset call per trial.

∎

## Boundary records and extension of core maps

Process the pieces from smaller to larger, with $`b,t`$ fixed throughout the successful decomposition. At a piece we will return an actual labeled marked graph, one labeling to it and generators of its full marked automorphism group. A canonical graph here retains the original vertex and arc colors and the boundary indicator. We use a fixed serialization of such graphs, including their orders, to compare them. All occurrences of the same marked isomorphism type therefore have the same canonical graph once the induction has been proved.

For a child indexed by $`Z`$, let $`\lambda_Z`$ be its labeling to its canonical graph $`T_Z`$. For a fixed occurring type $`T`$, write $`B_T`$ for the marked set in $`T`$, set $`s_T=|B_T|`$, and let $`\beta_T\colon[s_T]\to B_T`$ list the marked vertices in increasing order. Put

```math
\Theta_T=\{\theta\in S_{s_T}: \beta_T a=\theta\beta_T\text{ for some }a\in\operatorname{Aut}(T)\}.
```

Here $`\operatorname{Aut}(T)`$ preserves the mark setwise. Compute $`\Theta_T`$ by restricting generators, retaining access to lifts. If $`T_Z=T`$, set

<a name="eq-core-row"></a>

**(7.18)**

```math
y_Z=\beta_T\lambda_Z^{-1}\colon [s_T]\longrightarrow D.
```

Its image is $`U_Z`$. The record of the child on $`D`$ is $`(T,\Theta_T y_Z)`$. Indeed, replacing $`\lambda_Z`$ by $`\lambda_Z a`$ precomposes $`y_Z`$ by the inverse of the induced permutation on $`[s_T]`$. All such permutations occur. Thus the record is independent of the child labeling, even when very few permutations of $`U_Z`$ extend to automorphisms of the child. Write $`\mathcal R`$ for the multiset of these records, including each child once.

<a name="lem-core-extension"></a>

### Lemma 7.19 · Extension criterion

Suppose child labeling cosets have been obtained for two marked pieces with their respective cores. Let $`f\colon D\to D'`$ be an isomorphism of their colored induced cores carrying $`S`$ onto $`S'`$. Then $`f`$ extends to a marked isomorphism of the pieces if and only if $`\mathcal R^f=\mathcal R'`$. Any matching of equal records after the action of $`f`$ can be used to construct an extension.

**Proof.** An extension sends components of $`P-D`$ to components of $`P'-D'`$. It carries their boundaries with them. On matched children $`Z,Z'`$ of type $`T`$ its restriction, expressed using $`\lambda_Z`$ and $`\lambda_{Z'}`$, is an automorphism of $`T`$. Its restriction to the boundary gives

<a name="eq-core-transport"></a>

**(7.20)**

```math
y_Z f=\theta y_{Z'} \qquad(\theta\in\Theta_T).
```

This proves necessity, including multiplicities.

Conversely choose a matching and for each matched pair use [7.20](Graphs.md#eq-core-transport). The two injections determine $`\theta`$ uniquely. Lift it to $`a\in\operatorname{Aut}(T)`$ with $`\beta_T a=\theta\beta_T`$. The map $`\lambda_Z a\lambda_{Z'}^{-1}`$ agrees with $`f`$ on $`U_Z`$ by [7.18](Graphs.md#eq-core-row) and maps the interior bijectively onto $`Z'`$. All these maps agree on overlaps because their boundary values come from the same $`f`$. They combine with $`f`$ to give a bijection. Every edge with an endpoint outside the core is in the child of that endpoint. There are no edges between different interiors or from an interior to core vertices outside its boundary. Thus the bijection preserves edges, nonedges and the colors in both directions. The old mark lies in $`D`$, so it too is preserved.

∎

## Canonizing a trial and recovering its group

Fix a trial of Lemma [7.17](Graphs.md#lem-core-trials). Under its candidate family canonize the induced graph on $`D`$, including original colors and the indicator of $`S`$. Use the string action on vertices and ordered pairs described after Lemma [7.11](Graphs.md#lem-core-refine). Keep the full family $`\alpha H`$ giving this image. The group $`H`$ belongs to $`\widehat\Gamma_t`$. On the numbered core form the records

```math
\bigl(T_Z,\Theta_{T_Z} y_Z\alpha\bigr) \qquad (Z\text{ a component of }P-D).
```

Use Theorem [7.2](Graphs.md#thm-records) with point group $`H`$ and parameter $`t`$. It allows the groups $`\Theta_T`$ to be unrestricted. Write $`\gamma L`$ for the resulting family of numberings of $`D`$, so $`\gamma\in\alpha H`$ and $`L\le H`$ is the stabilizer of the chosen record multiset on the target slots. With no children this step leaves $`\alpha H`$ unchanged. Both the core image and the multiset image are independent of representatives by [7.3](Graphs.md#eq-core-covariance) and the definition of a record.

#### A labeled piece.

Place the core first in its selected slots. For every record take the lexicographically least representative $`x`$ of its injection orbit. Successive point stabilizers compute this representative in polynomial time by choosing at each position the least attainable value while fixing the earlier choices. Order the records by $`(T,x)`$. For each in turn take a copy of $`T`$, identify its marked vertex $`\beta_T(i)`$ with core vertex $`x(i)`$, and give its unmarked vertices the next consecutive slots in their order in $`T`$. The mark of this copy is used only for identification. The output mark is the image of $`S`$ on the core. Keep the original colors everywhere, and record an edge on the core only once. The identifications agree there since they arise from actual child labelings. Copies with identical records give the same labeled graph in any order.

To see explicitly that the output is attained, match each actual child with the copy for its record in the numbering $`\gamma`$. If $`x=\theta y_Z\gamma`$, lift $`\theta`$ to $`a\in\operatorname{Aut}(T)`$ as above and replace $`\lambda_Z`$ by $`\lambda_Z a^{-1}`$. The injection computed from this new labeling is $`x`$ in core coordinates. Thus the assembled graph comes with a labeling $`\ell`$ from the original piece restricting to $`\gamma`$ on $`D`$.

#### All maps within the trial.

Work on the original piece and put $`L_D=\gamma L\gamma^{-1}`$. Every element of $`L_D`$ preserves the marked core and $`\mathcal R`$. The group

```math
F=\{a\in\operatorname{Aut}(P,S):D^a=D,\ a|_D\in L_D\}
```

maps onto $`L_D`$ by Lemma [7.19](Graphs.md#lem-core-extension). The family $`F\ell`$ consists of all labelings onto the assembled graph whose core restriction lies in $`\gamma L`$. Indeed every member has such a restriction. Conversely a labeling $`\ell'`$ to this graph with such a restriction satisfies $`\ell'\ell^{-1}\in F`$. Here and below $`\operatorname{Aut}(P,S)`$ means the color-preserving automorphisms stabilizing $`S`$ setwise.

We construct generators of $`F`$ without listing the family of labelings.

**1.** For each generator of $`L_D`$ match equal records after applying that generator. Lift the matched maps by Lemma [7.19](Graphs.md#lem-core-extension). This gives one extension for each generator of the image.

**2.** For each child take generators of the pointwise stabilizer of its boundary in its marked automorphism group. Extend by the identity elsewhere. These maps preserve the entire piece because the interior has no other neighbors.

**3.** Within each class of identical records on $`D`$, fix one child. For every other child in the class choose an isomorphism from the fixed child to that child equal to the identity on their common boundary. Such an isomorphism is furnished by [7.20](Graphs.md#eq-core-transport) with $`f`$ the identity. Exchange the two interiors using this map and its inverse and fix all remaining vertices.

For completeness, composing an element of $`F`$ with a suitable product of inverses of the first lifts leaves an element fixing $`D`$ pointwise. Such an element can permute interiors only within classes of equal records. The exchanges in the third step generate the entire symmetric group in each class. After cancelling the induced permutations, what remains acts independently within each child and fixes every boundary point. These are precisely the actions supplied by the second step. Thus the displayed group and the family $`F\ell`$ are computed exactly.

#### Combining trials.

Minimize the entire labeled marked graph over the trials. This comparison uses only the output graph and its colors and mark. A marked isomorphism takes trials to corresponding trials. It carries the initial core families onto the corresponding families, and the record multiset is transported because child labelings are complete by induction. Hence the successive canonizations give identical images in corresponding trials. The assembly from those images is deterministic, and the description of $`F\ell`$ by its core restriction shows that the trial families are transported as well.

It follows that the minimum is canonical. To prove completeness of the maps to it, choose a winning labeling $`\ell_0`$. For any $`a\in\operatorname{Aut}(P,S)`$, covariance applied to $`a^{-1}`$ puts $`a\ell_0`$ in a winning family. Conversely any labeling to the same minimum differs from $`\ell_0`$ by an element of $`\operatorname{Aut}(P,S)`$. Thus the union of the winning families is exactly $`\operatorname{Aut}(P,S)\ell_0`$. For every winning family $`F_i\ell_i`$ take generators of $`F_i`$ and add $`\ell_i\ell_0^{-1}`$. These permutations generate $`\operatorname{Aut}(P,S)`$ by the union identity. Conjugating to the labeled graph gives the group needed at the next level. No restriction on its composition factors is necessary. Only the candidate action used within an individual trial had to satisfy the group bound.

## Proof of the graph theorem

**Proof of Theorem [7.9](Graphs.md#thm-graph).** Use Lemma [7.16](Graphs.md#lem-core-search) and process the resulting pieces in increasing order of size. The trial argument proves the induction claim for each piece, starting with the case of an empty attachment multiset. Sort the connected components by their complete canonical graphs and give them consecutive intervals. In addition to the internal generators use exchanges of equal components via their canonical labelings. As in the kernel argument above, these yield the full automorphism group. The empty graph has the empty labeling and the trivial group.

Order the original color names once, work with their ranks and retain the inverse dictionary for the final output. In particular, children are compared using the same color names throughout. The sizes of the resulting graphs, tables and permutation domains are polynomial in $`n+2`$. At a piece there are at most $`n+1`$ trials. Each has a polynomial number of applications of Lemma [7.11](Graphs.md#lem-core-refine), Theorem [6.7](Subsets.md#thm-subset) and Theorem [7.2](Graphs.md#thm-records). The point group parameter is $`t`$, and all record lengths are at most $`b`$. The inputs to these results have polynomial size. A type can be stored as the actual labeled child graph with its mark. Its group is stored by compressed generators. Neither the comparison nor the extension of a boundary map calls the child algorithm again. Computing restrictions, pointwise kernels and lifts and compressing generating sets are polynomial permutation group operations. Thus each piece costs $`F(t)(n+2)^{O(1)}`$, including recovery of the output group.

There are at most $`n^2`$ pieces and the search for parameters costs polynomial time. Since $`t=b^5`$ and $`b=O(h)`$, the total time is $`F(O(h^5))(n+2)^{O(1)}`$, with polynomial overhead for reading and restoring the original color names. This proves the theorem.

∎

In fact, success of the construction at any $`b`$ certifies a $`F(b^5)(n+2)^{O(1)}`$ bound on that input, even if no excluded subdivision is specified. The structural results were used only to guarantee success by a given parameter value. All properties needed for canonization at a successful value were checked in the construction.

[Next proof](Cubic.md)
