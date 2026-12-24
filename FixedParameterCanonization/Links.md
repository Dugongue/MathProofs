[Proof index](README.md) · [Sources](Sources.md)

<a name="sec-nonab"></a>

# 4.1 · Removing a nonabelian normal subgroup

We give a canonical version of the reduction by links in [YCL, Chapter 9](Sources.md#ycl). There are two points where the distinction between comparison and canonization matters. A comparison of two pointed objects must be replaced by a common choice of model for a whole orbit of pointed objects. Also, the maps extending a root map need not be unique if the target labels themselves have yet to be chosen. We deal with this freedom by normalizing the labels on a tree after choosing a rooted object.

## The reduction and its groups

Write $`G`$ for the current group, $`K`$ for its normal subgroup fixing the original blocks, and $`P=G/K`$. The current row set $`I`$ is acted on through $`P`$, possibly with a kernel. We use the following data from the original presentation. There is a group $`K_0`$ mapping onto $`K`$ and a family of normal subgroups $`F_\alpha`$ of $`K_0`$ satisfying

```math
\bigcap_\alpha F_\alpha=1,\qquad |K_0/F_\alpha|\le M_\alpha .
```

For a single action on blocks one can take $`M_\alpha=|L_\alpha|`$, where $`L_\alpha`$ is the local group on the block. For a paired action one can take $`M_\alpha=|L_\alpha|^2`$. These inequalities apply to the original kernels even when the images of the kernels in $`K`$ have nontrivial intersection. We assume $`G\in\widehat\Gamma_d`$ and $`d\ge5`$. All groups can be given as permutation quotients.

A tuple $`x=(x_i)_{i\in I}`$ has one atom over each row. A move $`g`$ carries the atom $`x_i`$ to $`x_i^g`$ over $`i^g`$. Within one orbit of atoms fix a model atom over $`i_0`$, with stabilizer $`L\le G_{i_0}`$. An atom of this type has coordinates $`La`$ over $`i_0^a`$. Its type includes the name of this model. Throughout, the data specifying an action and the underlying orders on its finite domains are fixed when comparing $`x`$ with $`x^g`$.

<a name="lem-nonab"></a>

### Lemma 4.2 · Nonabelian reduction

Suppose $`K\ne1`$ has trivial solvable radical. There is a nontrivial $`S\triangleleft G`$ contained in $`K`$ with the following reduction for canonizing $`x`$. One obtains either the canonical image and its transporter and stabilizer, or a reduction to the orbit of a transported tuple under a proper subgroup, or a single descent to a tuple over $`G/S`$. In the last alternative the tuple over $`G/S`$ is not fixed by all of $`G/S`$. A canonical image with transporter and stabilizer there gives a reduction to a proper subgroup here. In fact any equivariant restriction to a proper coset there pulls back to such a restriction here.

The descended tuple has either $`|I|`$ or at most $`\log_2|K|`$ rows, still acted on through $`P`$. Local canonization requests are on subgroups of groups $`H_D`$ satisfying, for some original block $`\alpha`$,

```math
|H_D|\le |P|M_\alpha,\qquad H_D\hookrightarrow P\times\operatorname{Sym}(Y_D),\qquad |Y_D|\le 3d\log_2 d\cdot\log_2 M_\alpha .
```

Here $`H_D`$ is a section of $`G`$. The number and explicit sizes of the local requests are polynomial in the presentation size and $`d`$. Work outside these requests and the descent costs $`2^{O(\log^2(d+2))}N^{O(1)}`$ for total input length $`N`$.

By an equivariant restriction we mean a nonempty coset of moves $`R(x)`$ with $`R(x^g)=g^{-1}R(x)`$ and with common target subgroup $`R(x)^{-1}R(x)<G`$. Indeed, choosing any $`a\in R(x)`$ leaves the orbit of $`x^a`$ under that subgroup independent of this choice and of the initial tuple in its orbit. The stabilizer of $`x`$ preserves $`R(x)`$ by left multiplication, so the restriction retains every symmetry. If an equivariant function of $`x`$ takes values in an action of $`G/S`$, the full preimage of a restriction for that function has these properties. The same holds for the coset of all moves sending a nonfixed function to its canonical image.

**Proof.** For each minimal normal subgroup $`D`$ of $`K`$ put

```math
C_D=C_K(D),\qquad Q_D=K/C_D .
```

Let $`\mathcal D`$ consist of all such $`D`$ maximizing $`|Q_D|`$, and set $`S=\prod_{D\in\mathcal D}D`$. Each $`D`$ is a power $`T^r`$ of a nonabelian simple group, with its factors permuted transitively by $`K`$. Distinct minimal normal subgroups commute, and the product is direct because their centers are trivial. Conjugation by $`G`$ preserves $`\mathcal D`$, and $`K`$ fixes its members. In particular $`S`$ is normal in $`G`$ and $`|\mathcal D|\le\log_2|K|`$.

We recall the two order arguments of [YCL, Lemma 9.2](Sources.md#ycl). In the conjugation action of $`Q_D`$ on $`D`$, each nontrivial normal subgroup contains $`\operatorname{Inn}(D)`$. Indeed its intersection with $`\operatorname{Inn}(D)`$ is trivial or full by minimality, and in the first case it centralizes $`\operatorname{Inn}(D)`$ and is trivial since $`D`$ is centerless. Consequently any surjection onto $`Q_D`$ kills at least one member of a finite nonempty family of normal subgroups with trivial intersection. If all images contained $`\operatorname{Inn}(D)`$, an iterated commutator of these images would still contain the perfect group $`\operatorname{Inn}(D)`$, whereas the corresponding commutator of the subgroups lies in their intersection. Applying this argument to $`K_0\to Q_D`$ and the $`F_\alpha`$ gives

```math
|D|\le |Q_D|\le M_\alpha .
```

Also there is no surjection $`K/S\to Q_D`$. Otherwise the surjection from $`K`$ would factor through some $`Q_E`$ by applying the same argument to the centralizers of all minimal normal subgroups $`E`$ of $`K`$. Their intersection is trivial, as a nontrivial intersection would contain a minimal normal subgroup and centralize it. Maximality now gives $`|Q_E|=|Q_D|`$, so $`E\in\mathcal D`$ and the induced map is an isomorphism, impossible since $`E`$ is killed by passage to $`K/S`$.

Write $`G_D`$ for the stabilizer of $`D`$ and $`H_D=G_D/C_D`$. It acts jointly on the blocks and on $`D`$ by conjugation, with kernel $`Q_D`$ on projection to $`P`$. Write $`g_D\colon D\to D^g`$ for conjugation by $`g`$. Use the faithful domains $`Y_D`$ of [YCL, Lemma 9.3 and Proposition 4.18](Sources.md#ycl) for the isomorphisms between isomorphic products $`D`$. The maps are represented by bijections respecting composition and inversion on $`r`$ copies of a common domain for $`T`$, of total size at most $`3rd\log_2 d`$. This proves the local bounds since $`r\le\log_2|D|`$. Only the joint image of $`G_D`$ is used. In particular one need not place the whole symmetric group on the factors in $`\widehat\Gamma_d`$. The minimal normal subgroups, their decompositions, the centralizers and the maps on these domains are available by [YCL, Propositions 4.17–4.18 and Lemma 9.3](Sources.md#ycl). We use fixed choices from the group data, independent of $`x`$.

#### Two operations on atoms.

If $`B`$ is normal in $`G`$ and fixes the rows, replacing $`La`$ by its $`B`$-orbit amounts to the atom $`(LB/B)\bar a`$ in $`G/B`$, retaining the original orbit name. A tuple of such atoms permits a separate correction in $`B`$ at each row. Whether the tuple is fixed by the whole group can be tested on generators by coset membership. Whenever it is not fixed, descent gives a proper restriction by the preceding observation. We shall use this with $`B=S`$.

The second operation converts a family of pointed objects into atoms. Suppose $`w_D`$ over $`D\in\mathcal D`$ varies equivariantly with $`x`$, and $`C_D`$ acts trivially on the objects over $`D`$. For each orbit of vertices fix a reference vertex $`D_*`$ and $`t_D`$ taking $`D_*`$ to $`D`$. Bring $`w_D`$ back by $`t_D^{-1}`$. Canonize it under $`H_{D_*}`$, and use the canonical model together with $`D_*`$ as its orbit name. If the stabilizer of this model lifts to $`M\le G_{D_*}`$, and $`a\in G_{D_*}`$ carries the model to the object brought back, then the atom is

```math
M a t_D .
```

This includes exactly the moves taking the model to $`w_D`$. Thus the family has become a tuple of atoms under $`G`$, with its original equality and action, independent of witnesses. In particular pointed objects with distinct canonical models never have to be identified by a comparison across different vertices.

We first test the tuple of original atoms modulo $`S`$. If it is not fixed we descend and stop. Henceforth for every $`g\in G`$ and every $`i`$ there exists $`s(i)\in S`$ with

<a name="eq-nonab-correction"></a>

**(4.3)**

```math
x_i^{s(i)g}=x_{i^g}.
```

The assertion is invariant along the orbit of $`x`$.

#### The individual tests.

Over $`D`$ take $`U_D`$ to be the whole tuple of $`C_D`$-orbits of its atoms, permitting a separate adjustment at each row. This is equivariant since $`C_D^g=C_{D^g}`$. It is a local tuple for $`H_D`$. Explicitly, first restrict to $`G_D`$. For an atom $`La`$, the $`G_D`$-orbit within its old type is determined by the $`L`$-orbit of $`D^{a^{-1}}`$. Choose its least representative $`E`$ and fix $`b`$ with $`E^b=D`$. Write $`a=lbh`$ with $`l\in L`$, $`h\in G_D`$, using orbit transport in $`L`$. Then the new model is $`Lb`$, its stabilizer is $`(L_E)^b`$, and the representative is $`h`$. Taking images of this subgroup and representative in $`H_D`$ gives the required $`C_D`$-orbit. This restriction uses only orbits on $`\mathcal D`$ and kernels.

Convert the $`U_D`$ into atoms by the pointed operation and test their tuple modulo $`S`$. If it is not fixed we descend and stop. Otherwise each $`U_D`$ separately has a prescribed $`S`$-orbit independent of the input in its $`G`$-orbit. For clarity, a canonical choice inside any such orbit of an atom $`Ma`$ can be made as follows. Choose the least lift $`z`$ of an element of $`MaS`$ using the ordered permutation cover and the full preimage of that coset, and also write $`z`$ for its image in $`G`$. Successive point stabilizers compute this lift. Find $`m\in M`$ with $`\bar z=\bar m\bar a`$ in $`G/S`$ by lifting inside $`M`$. Then

```math
s=a^{-1}m^{-1}z\in S,\qquad Ma s=Mz .
```

Only the $`D`$-coordinate of $`s`$ affects $`U_D`$ since all other coordinates belong to $`C_D`$. Multiplying the chosen coordinates over all vertices therefore gives a common move to a canonical tuple of the $`U_D`$. If this tuple has proper stabilizer in $`G`$, the moves to it give the desired restriction. The stabilizer is available by compatible-table matching [YCL, Corollary 24.12](Sources.md#ycl), since for two atoms $`La,Lb`$ the transporter is $`a^{-1}Lb`$ and unlike types have empty transporter. We continue only if the original tuple of the $`U_D`$ was already fixed by $`G`$.

#### Links.

We give the argument of [YCL, Lemmas 9.8–9.9](Sources.md#ycl) in terms of the current atoms. Put

```math
K_i=K\cap\Stab_G(x_i),\qquad J_i=K_i\cap S .
```

The two fullness conditions give $`K_iS=K`$ and $`K_i C_D=K`$ for all $`i,D`$. Thus $`K_i`$ maps onto $`Q_D`$ with the image of $`J_i`$ a normal subgroup contained in $`\operatorname{Inn}(D)`$. A trivial image would give a surjection $`K_i/J_i\simeq K/S\to Q_D`$. The image must therefore be all of $`\operatorname{Inn}(D)`$, and $`J_i`$ projects onto $`D`$.

By the description of subdirect products of nonabelian simple groups [YCL, Proposition 4.4](Sources.md#ycl), $`J_i`$ is a product of diagonals on classes of simple factors of $`S`$, with isomorphisms identifying the factors within each class. No two factors in the same vertex are identified. Thus identifications between the factors of two vertices $`D,E`$ form a partial matching. The matching is preserved by $`K_i`$, which is transitive on the factors of each vertex since it maps onto $`Q_D`$ and $`Q_E`$. Any nonempty matching therefore uses all factors of both vertices. The projection of $`J_i`$ to $`D\times E`$ is either full or the graph of an isomorphism $`\theta_e\colon D\to E`$. In the latter case draw a directed edge $`e=(i,D,E)`$ with this label and the reverse edge with the inverse label. We obtain

```math
J_i=\{s\in S\mid p_E(s)=p_D(s)\theta_e \text{ for every edge }e=(i,D,E)\},
```

where $`p_D`$ denotes projection onto $`D`$. These projections are available on generators of the direct product. Orders distinguish the two cases, and lifting generators in a graph gives the isomorphism on those generators. The graph of an isomorphism between centerless groups is self-normalizing in their product, since a pair normalizing the graph induces corresponding inner automorphisms. The displayed characterization therefore gives $`N_S(J_i)=J_i`$, including the case of no edges at row $`i`$.

The unlabeled graph is common to all tuples in the orbit, with row and vertex indices retained. Indeed [4.3](Links.md#eq-nonab-correction) gives a separate adjustment for each row by $`S`$, which fixes all indices and conjugates each factor internally. Also every $`g\in G`$ acts on the graph by $`e\mapsto e^g=(i^g,D^g,E^g)`$, taking labels of $`x`$ to labels of $`x^g`$ by

<a name="eq-nonab-label"></a>

**(4.4)**

```math
\theta_e(x)\,g_E=g_D\,\theta_{e^g}(x^g).
```

Within this orbit the labels determine the tuple. If two tuples give the same labels, corresponding atoms are in the same $`S`$-orbit and have the same $`J_i`$. A move in $`S`$ between them belongs to $`N_S(J_i)=J_i`$ and fixes the atom.

#### A model for the pointed graph.

For each vertex $`D`$ consider its connected component with root $`D`$. Retain the vertex and edge indices. Identify two labelings $`\theta,\theta'`$ if there are automorphisms $`\phi_E`$ of the vertices as groups, with $`\phi_D=1`$, such that

```math
\theta_e\phi_F=\phi_E\theta'_e \qquad(e\colon E\to F).
```

Write $`V_D`$ for the resulting class. We call the maps $`\phi_E`$ changes of coordinates. By [4.4](Links.md#eq-nonab-label) this family is equivariant, and its transport by $`g`$ depends only on the permutation of the indices and $`g_D`$. The conjugations at other vertices are absorbed into the changes of coordinates. In particular $`C_D`$ acts trivially on $`V_D`$.

We explain precisely how to canonize $`V_D`$ under $`H_D`$ with transporter and full stabilizer. This is the canonical counterpart of the extension tests in [YCL, Lemma 9.11](Sources.md#ycl). At each vertex $`F\ne D`$ select a fixed incoming edge from the preceding distance layer, using the orders of the indices. These edges form a tree. For each such edge, from $`E`$ to $`F`$, fix a reference isomorphism $`E\to F`$ using the common simple group models, independently of the labels. Each class has a unique representative on which the tree edges carry these maps. Indeed, starting with $`\phi_D=1`$, an equation along a tree edge prescribes the next coordinate map uniquely. Thus a class is an explicit finite object. The tree is used to represent the class, and need not be invariant under $`H_D`$.

Adjoin one distinguished identity loop at each vertex. For $`j\ge0`$ let the partial object consist of all edges with tails at distance less than $`j`$ from $`D`$, modulo the same coordinate changes on the ball of radius $`j`$. It has a unique tree representative by the same construction. The partial object at $`j=0`$ is empty. Suppose we have carried the partial object at $`j`$ to a canonical one and retained its full stabilizer $`B\le H_D`$. Carry the entire input by the same move and express it in tree coordinates. Its restriction then equals the chosen partial representative. For $`h\in B`$ there are unique maps $`\phi_E(h)\colon E\to E^h`$ on this ball starting at $`\phi_D(h)=h_D`$ and satisfying

<a name="eq-nonab-extension"></a>

**(4.5)**

```math
\theta_e\phi_F(h)=\phi_E(h)\theta_{e^h} \qquad(e\colon E\to F\text{ in the partial object}).
```

Existence follows from equality of classes, and uniqueness follows along the tree, even if its image uses different edges. Composition of two such families satisfies the same equations for the product, so uniqueness gives the action law. These maps use only the canonical partial object and $`h`$. They can be computed by following the tree for each generator of $`B`$.

Consider now all edges $`e`$ with tails $`E`$ at distance at most $`j`$. For each take the pairs $`(e,a)`$ with $`a\in Y_E`$. On ordered pairs of these pairs with common head put the binary string

<a name="eq-nonab-bit"></a>

**(4.6)**

```math
c\big((e,a),(f,b)\big) ={\mathbf{1}}\{a\theta_e=b\theta_f\}.
```

The action on the pairs is $`(e,a)^h=(e^h,a\phi_E(h))`$. By the action law this is an explicit permutation action of $`B`$. The string is well defined on extensions of the canonical partial class represented in its fixed coordinates. At any new head, changing coordinates postcomposes all incoming maps by the same bijection, preserving equality. At all old vertices the coordinates are fixed by the partial representative, since a change preserving it and fixing the root is the identity.

The string determines the extension class. At an old head compare each arriving letter with every letter of the identity loop there. At a new head compare it with every letter on the chosen incoming tree edge, whose map in tree coordinates is prescribed. In both cases these comparisons recover the arriving letter uniquely, and faithfulness recovers every label. The distinguished loops allow this argument also at the root. Furthermore, transporting an extension by $`h`$ and restoring the partial representative uses exactly the maps [4.5](Links.md#eq-nonab-extension) at the old vertices. The maps at common heads cancel from the equality test, proving equivariance of [4.6](Links.md#eq-nonab-bit).

Canonize this string under $`B`$ by a local request. A string is a tuple of atoms with trivial changes of color within a fiber. Use the returned move on the extension and restore tree coordinates. The string stabilizer is exactly the stabilizer of the new partial class inside $`B`$ by injectivity. It is also the full stabilizer inside $`H_D`$ since the new partial class restricts to the previous one. Any two choices of a move to the previous canonical partial class differ on the target by $`B`$, so the new partial class is canonical. Iteration through the last sphere, including the round with tails in that sphere, gives the claimed model for $`V_D`$ and the complete coset of moves to it. The construction includes a component consisting of a single vertex.

#### Returning from the pointed objects.

Convert the $`V_D`$ into atoms by the pointed operation. If the tuple of their $`S`$-orbits is not fixed by $`G`$, descend on this tuple and stop. Otherwise we finish without descent. In each component take its least vertex $`D`$ as root. Its class $`V_D`$ has a fixed $`S`$-orbit throughout the input orbit. Use the least lift in the coset $`MaS`$ as above to select one member of this orbit, realized by a move in $`S`$. Keep only its $`D`$-coordinate, since the other coordinates change only nonroot charts or other components. The product over the chosen roots therefore realizes all these classes together. The component and root choices use the common indexed graph, so these target classes are the same for every input in the orbit.

It remains to choose actual labels in the selected classes by moves in $`S`$. In each component use the fixed tree directed out from the chosen root. Traverse it away from the root. On an edge $`e\colon E\to F`$ choose the least bijection in

```math
\theta_e\operatorname{Inn}(F)
```

on the ordered letter domains. This choice depends only on the orbit of the original tuple. Indeed at a fixed edge, the row atoms of any two tuples in that orbit differ by an element of $`S`$. Their labels therefore differ by inner automorphisms on the two sides, and $`\operatorname{Inn}(E)\theta_e=\theta_e\operatorname{Inn}(F)`$. The least bijection is found by successive point stabilizers. Lift the required inner automorphism to $`F`$ and apply it as the $`F`$-coordinate in $`S`$. This alters no previously fixed tree edge and preserves the chosen rooted class. Apply these actual moves to the tuple, with all changes in its labels given by [4.4](Links.md#eq-nonab-label).

Afterward, two possible results have equal rooted classes and equal tree labels in every component. The changes of coordinates relating their labels fix the root and hence are the identity along the tree. Consequently all labels agree, and the original atoms agree by self-normalization. We have obtained a canonical tuple and an explicit move to it. Its full stabilizer follows by compatible-table matching as before.

#### Size and number of calls.

The tests for being fixed by the whole group are invariant under change of input within its orbit. No descent is used in a successful fullness test. The first failed test modulo $`S`$ ends the reduction with a single descent. Its rows are $`I`$ or $`\mathcal D`$ and its atoms are ordinary cosets in $`G/S`$. Each local tuple for $`U_D`$ uses $`|I|`$ rows. Each local calculation for $`V_D`$ has at most $`|\mathcal D|+1`$ rounds with at most $`|I||\mathcal D|^2+ |\mathcal D|`$ directed edges including loops, and at most the square of this number times $`\max_E|Y_E|^2`$ string positions. There are at most $`|\mathcal D|`$ pointed calls of each kind.

For compactness, before handing off a tuple one sorts its distinct orbit names and replaces them by their ranks, keeping the dictionary at the calling level. The set of names is unchanged along the orbit. Model stabilizers and cosets are stored by their full preimages in the original cover, using fixed generating lists for subgroups and least lifts for representatives whenever their descriptions enter a name. For instance a subgroup has a fixed generating list given by the least transporters for the successive basic orbits in an ordered stabilizer chain. Thus a row passed down contains a rank, a model row, a subgroup and a representative, with no nested copies of earlier models. All tests on subgroups and lifts, including the compatible-table calls, have the stated cost by [YCL, Chapters 3–4 and Corollary 24.12](Sources.md#ycl). This proves the lemma.

∎

[Next proof](Recursion.md)
