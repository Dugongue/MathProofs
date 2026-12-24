# Finite symmetry and a global interpretation

### Theorem 1. Polynomial Cayley realization

Every simple graph $`X`$ on $`n\ge1`$ vertices has a realization $`G`$ of order $`O(n^8)`$ on an elementary abelian 2-group. It is vertex-transitive, regular, triangle-free, of diameter two and chromatic number four, with 3-extension. At **every** vertex a single fixed interpretation reads $`X`$ with four names plus the vertex variable. Thus each four-name sentence on $`X`$ has a five-name translation with an absolute additive increase in quantifier rank. All the outputs have identical four-name theory.

**The labels.** Make a bipartite graph $`R`$ with three principal vertices $`U_x,V_x,W_x`$ for each $`x`$. Connect $`U,V`$ in that triple by paths of lengths 1 and 5, $`U,W`$ by paths of lengths 1 and 3, and $`V,W`$ by a path of length 2. All interiors are private. For $`x\sim y`$ add $`U_xV_y`$ in both orientations of the input edge. Put $`U`$ on the left and $`V,W`$ on the right and extend along paths. There are $`m=10n`$ vertices. The principal vertices are exactly those of degree at least three. They have respective incident pairs of long lengths $`(3,5),(2,5),(2,3)`$ with degree-two interiors. Length five matches $`U`$ to $`V`$. Read adjacency on the $`U`$ vertices by incidence to the matched $`V`$ of the other, excluding equality. These tests use four names. A walk without immediate reversal can keep the target and the previous, current and next vertices, with degree tests local. Each interior forces the onward step. This also proves $`\operatorname{Aut}(R)\simeq\operatorname{Aut}(X)`$, since every path interior is forced by its endpoints and length.

Use an elementary abelian group $`B`$ of order $`q\ge64`$ and distinct nonzero labels $`b_i`$ for the vertices of $`R`$. Put
```math
D=\{b_i:i\in R\}\ \cup\ \{b_i+b_j:ij\in E(R)\}.
```
Require distinct entries and that the only triples of distinct entries of $`D`$ summing to zero are the endpoints of an edge together with their sum. For a small choice take two binary spaces of dimension $`1+\lceil\log_2 m\rceil`$ and their direct sum. Label each part injectively by vectors in its own space with first bit one. The leading bits of entries are $`10,01,11`$. A zero triple needs one of each, and projection to the two spaces forces the endpoints. Here $`q\le16m^2`$.

**The matrix.** Use indices $`A=B^4`$. Set $`M(x,y)=1`$ if $`x+y`$ is axial (at most one nonzero coordinate) or is $`\delta(d)=(d,d,d,d)`$ for $`d\in D`$. The [matching graph](Base.md) has order $`4q^4`$. Its adjacency depends only on differences in $`A\times\mathbb F_2^2`$, proving the Cayley assertion.

Each support lies on five lines, containing all four axial lines through its center. Any four of the five directions are independent, meaning that a zero sum using each at most once is trivial. Inspect a coordinate missed by the axes if the diagonal occurs. Against three other indices some axial line through a given index contains none of their centers. It loses at most 15 points to their supports. Each line in one of the five directions meets a line of direction $`(t,t,0,0)`$ in at most one point. Four supports therefore leave at least $`q-20`$ available points on that line. To find a center whose support is disjoint from two given supports, choose its coordinates so that after adding either center the four coordinates are nonzero and pairwise distinct. At each step at most eight values are forbidden. There are at least two choices of center. Such differences cannot be sums of two permitted steps, since two axial steps leave zeros and a diagonal plus an axial step leaves three equal entries. This proves all support hypotheses. The same arguments work for infinite $`B`$.

**Polarity.** After [decoding](Base.md), relate two indices on a side by $`J`$ if they have three distinct common opposite indices of incidence. Then
```math
M(x,y)=1\quad\Longrightarrow\quad J(x,y)
\quad\Longrightarrow\quad x+y\text{ lies on an axis or the full diagonal}.
```
The first implication holds on axial lines. For a diagonal step $`d`$ take a zero triple $`d,a,b`$, possible since $`R`$ has no isolates. Offsets $`0,\delta(d),\delta(a),\delta(b)`$ give four common indices. Outside the five directions, independence gives at most one decomposition into two allowed steps up to exchange, proving the other implication.

An opposite pair represents the same index precisely if every neighbor of the second under incidence is $`J`$-related to the first. This holds at equality. Outside the five directions use the second index itself to refute it. For nonzero differences on one direction move from the second index along a different axial direction, giving a difference outside all five. This recovers equality across sides and hence $`M`$ on the quotient with four representatives per index. Three common indices cost five names, using quotient inequality.

**Reading the diagonal.** In the loopless part of $`M`$ each clique through a pair lies on one line by independence of three directions. An axial pair extends to a clique of five. At an origin $`p`$ the diagonal neighbors have induced graph on $`D`$ joining entries whose sum belongs to $`D`$. By the triple condition this is $`R`$ with a new vertex on each edge joined to both ends while retaining that edge. Its clique number is three by bipartiteness. Hence a diagonal pair cannot extend to a clique of five. This separates axial from diagonal pairs with five names. Within the diagonal neighborhood original labels have degree at least four, added labels degree two. Keep vertices of degree at least three, giving $`R`$, and then read $`X`$ as above. All degree and walk tests use at most four names besides $`p`$, and atomic matrix tests can locally rebind $`p`$ when unused. Quantify $`p`$ once for sentences. Fixed interpretations on individual representatives add bounded rank as in the elementary map lemma. This proves Theorem 1.

### Theorem 2. Global recovery with five names

There is also a parameter-free interpretation on ordered pairs with **all domain, equality and adjacency formulas** of width five. Its elements are invariant under every translation. The sentence translation of Theorem 1 uses the local copy to avoid paying two names per quantified input.

**Proof.** Use pairs $`(x,y)`$ in which $`y`$ represents a $`U`$ label at $`x`$. On arbitrary diagonal pairs compare displacements. Let $`A_0`$ be axial adjacency or equality, and $`D_0`$ diagonal adjacency, excluding equality. Start $`Q_0(x,y,u,v)`$ with equality of the ordered pairs of indices. Define
```math
Q_{i+1}(x,y,u,v)=
\exists z\,\big(A_0(x,z)\land
\exists w\,(A_0(y,w)\land D_0(z,w)\land Q_i(z,w,u,v))\big).
```
Crucially the inner binder can reuse $`x`$. Thus five names suffice. Each step preserves displacement since a sum of two axial steps cannot be a nonzero diagonal. Conversely equal displacements connect in four such steps, translating both entries one coordinate at a time. Hence $`Q_4`$ gives the equality test. For adjacency take a representative $`w`$ at $`x`$ of the displacement of $`(u,v)`$ and apply the local adjacency test to $`y,w`$ at $`x`$. These are five names. Translations preserve displacements and every label occurs everywhere. $`\square`$

### Theorem 3. Exact symmetry, and the cost of equivariance

Use the free binary space on $`m`$ labels or its quotient by the span of the all-ones word. Then
```math
\operatorname{Aut}(G)\simeq
\big(B^4\rtimes(S_4\times\operatorname{Aut}(X))\big)\times C_2^2.
```
Isomorphisms of inputs lift functorially and graph isomorphism is reflected. The folded space has dimension $`m-1`$, least possible for distinct vector labels permitting **every** permutation of the $`m`$ labels to extend linearly.

**Proof.** Neither space has a relation on at most six distinct labels since $`m\ge10`$. A zero triple of entries thus has even multiplicity at every label. Besides an edge with its endpoints the only possibility would be three edges forming a triangle. This proves the triple condition.

An automorphism induces an automorphism of $`M`$ and independent global permutations of sides and bits by the support lemma and polarity. Conversely those choices act and determine it. The axial graph is the Hamming graph. Its maximal cliques are coordinate lines. Parallelism is generated by relating lines containing opposite edges of induced quadrilaterals. Indeed such squares alternate two coordinates by coordinate cancellation and absence of chords, and parallel lines can be connected by changing the other coordinates successively. After translation and permuting axes an automorphism acts by four bijections $`f_j`$ fixing zero, one per coordinate, because changing other coordinates preserves the given output coordinate. Diagonal adjacency forces
```math
f_j(t+d)+f_j(t)
```
to agree for all $`j`$ and all $`t`$ for each $`d\in D`$, by varying the coordinates independently. Since $`D`$ spans, the maps are a common linear bijection preserving $`D`$. Its restriction to the link recovers a permutation of the original labels preserving $`R`$. Conversely all such permutations act, including on the folded space. This proves the formula. Relabeling acts on all the path positions and the two spaces compatibly with composition.

For the bound, a nonempty proper subset summing to zero could be transposed at one inside and one outside label. Adding the two relations would identify distinct vectors. Only the full relation can survive. This proves the claimed minimum under the stated full permutation hypothesis. Even just equivariance on empty $`n`$-vertex inputs forces dimension at least $`n-1`$ by the same argument on the $`U`$ labels. These are bounds for linear label actions. $`\square`$

### Theorem 4. A complete invariant by distributions of small graphs

For the polynomial version choose injections on the two parts uniformly and independently. The resulting laws on isomorphism types coincide for isomorphic inputs and have disjoint supports for nonisomorphic inputs. In fact **every** graph in the support decodes the original type.

**Proof.** Relabeling an input bijects the two sets of injections while preserving the labeled matrix after transport of the injections. Conversely Theorem 2 recovers the input type from any output. This gives the dichotomy even between different orders. The assertion concerns the entire law. It supplies no efficient deterministic comparison of laws. $`\square`$
