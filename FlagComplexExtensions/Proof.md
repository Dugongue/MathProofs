# A single finite test for persistent realization of diagrams

The size of the worst column neighborhood needed to realize diagrams by planar minima has a graph-theoretic characterization. It suffices to test **one discrete diagram** depending only on the indexing category. From any realization of that diagram we obtain realizations of all diagrams of finite flag complexes with uniform persistence under slack. The proof needs control over the maps, even at configurations other than the minima.

## 1. Three costs

Take any nonempty finite category $\mathcal A$, writing $gh$ for $g$ after $h$. A diagram assigns a finite flag complex $K_p$ with at least one vertex to each object and a simplicial map $f_c:K_p\to K_q$ to each arrow $c:p\to q$. Identity and composition laws hold. A flag complex has a face on every clique. Write $X_p=|K_p|$.

The test diagram $E$ assigns to $q$ the discrete space of **all arrows ending at $q$**, with sources distinguished. Its maps act by postcomposition. In particular distinct parallel arrows give distinct maps, by evaluating at an identity.

Define
$$
g(\mathcal A)=1+\min_H\max_p\Delta(H_p).
$$
Here $H$ is a faithful contravariant functor from $\mathcal A$ to finite nonempty connected graphs, with edges allowed to collapse to vertices. Equivalently take reflexive graphs and ignore loops when counting degrees. Faithful means distinct maps on distinct parallel arrows. These functors always exist. Use complete graphs on the arrows starting at $p$ and act by precomposition.

For a matrix $M$ on a nonempty column set $J$ define
$$
D_M(u)=\max_i\left\|\sum_{j\in J}M_{ij}u_j\right\|_2,
\qquad
Y_s(M,t)=\{u\in(S^{s-1})^J\mid C D_M(u)\le1+t\}/O(s).
$$
Use finite matrices with entries zero or $1/C$, each column having $C^2$ nonzeros and at least one private singleton row, and row sizes at most $L$. Here $C,L$ are positive integers common to a realization. Require minimum $1/C$ for planar units. An arrow $c:p\to q$ acts by a column function $J_q\to J_p$, contravariantly functorial, which sends every nonsingleton row injectively onto a row. Reindexing configurations therefore acts on all the spaces $Y_s(M_p,t)$ for $t\ge0$. Exact realization means a homeomorphism of diagrams with the planar minima at $t=0$.

Measure the cost by
$$
1+C^2(L-1).
$$
Write $e(\mathcal A)$ for the minimum cost of exact realization of $E$. Write $w(\mathcal A)$ for the supremum, over all diagrams, of their minimum costs for exact realization with the following additional properties, with an absolute $\varepsilon>0$ chosen in the proof.

1. On $0\le t\le\varepsilon$ the original diagram inside $Y_2(M_p,t)$ has objectwise retractions with compatible homotopies on strings of arrows of all lengths. In particular the inclusions split up to homotopy on homotopy limits and homotopy colimits, simultaneously on all subcategories.
2. There are also strict retractions equivariant under each object automorphism group. Inclusion into $Y_3(M_p,0)$ is homotopic through maps of diagrams to compatible constant maps.

The first two retraction assertions persist for perturbed matrices $N_p$ with
$\xi=C\max_{p,i}\sum_j\lvert(N_p-M_p)_{ij}\rvert\le\varepsilon/2$
at levels $\xi\le t\le\varepsilon-\xi$, provided the column maps still act on these sublevels. Under the same condition in dimension three the constant homotopy remains in the corresponding sublevels.

**Theorem.** For absolute constants $A,L_0$,
$$
g(\mathcal A)\le e(\mathcal A)\le w(\mathcal A)\le A g(\mathcal A).
$$
In the upper bound one can use $L\le L_0$ and $C^2\le A g(\mathcal A)$ for all diagrams. Neither the number of arrows nor the number of factorizations of an arrow enters the bound. No bound on the total number of columns is asserted.

In particular a family of finite categories admits uniform row width, column support and normalization for all these persistent realizations if and only if its graphs can be chosen with uniformly bounded degree. The theorem concerns column maps respecting individual rows. It is not a lower bound on realizations by arbitrary continuous maps between solution spaces.

**Lower bounds.** For any realization of $E$, let $H_p$ have the columns as vertices and join two if some row uses both. The column functions are graph maps. They distinguish parallel arrows since their induced maps on the minima do. Every $H_p$ is connected. Otherwise rotate all the planar units in one component of a minimizing configuration independently. A dot product with a unit in another component takes infinitely many values, contradicting finiteness of $E(p)$. Finally each column has at most $C^2(L-1)$ neighbors. This gives $g\le e$. Since a discrete complex is flag, $e\le w$.

We prove the converse by distributing a variable over a connected graph of bounded degree, one graph for each use type. Copying equal values along a long path would in general lose uniform control under perturbation. A second coordinate of the construction restores a uniform positivity test independently of path length.

## 2. A graph of addresses

Choose $H$ attaining the minimum and write $D=\max_p\Delta(H_p)$. For each positive integer $m$ build a new contravariant graph diagram $T_m$. At $p$ its vertices are
$$
(v_1,\ldots,v_m,i)\in V(H_p)^m\times[m].
$$
At fixed tuple join consecutive indices $i$. At fixed index $i$ allow the $i$-th entry alone to change along an edge of $H_p$. Use also every loop. The graph is connected by changing the entries successively, and has degree at most $D+2$ ignoring loops. A map $H(c)$ acts coordinatewise, keeping the index. This is a graph map including when an edge collapses.

For each $q$ list the vertices $z_1,\ldots,z_m$ of $H_q$ once each, with $m$ depending on $q$. For each arrow $h:p\to q$ use the address
$$
v_h=(H(h)z_1,\ldots,H(h)z_m,1)\in T_m(p).
$$
For fixed $p,q$ these are distinct by faithfulness. Under $c:p'\to p$ the map $T_m(c)$ carries $v_h$ to $v_{hc}$. Thus we have a full list of addresses for each hom-set, with compatible maps even when the arrows merge. Use a common integer $N\ge1$ at least as large as the diameters of these finitely many graphs.

## 3. Distributing the inputs

We use the local construction of *Persistent planar minima over finite categories*, Sections 2–5. We specify its input, all changes, and why the uniform estimates continue to hold.

At $p$ one uses a block for each $h:p\to q$, with a template depending on $q$. It represents a point of $X_q$ by variables $x_v^h\in[0,1]$ indexed by vertices of $K_q$, with maximum one and support a face. Divide by the sum to recover ordinary barycentric coordinates. The maximum is imposed by a binary tree with root one and relation $z=\max(x,y)^2$ at a parent. The support condition forbids simultaneous positivity at nonadjacent distinct vertices. For every arrow $a:q\to r$ one requires that the normalized point in block $k=ah$ be $f_a$ of the point in block $h$. Impose also the redundant positivity exclusions across the two blocks for all vertices $v,w$ with $f_a(v)$ distinct and nonadjacent to $w$.

The exact map equations use cross multiplication, padded averages and products. Equal copies on lists give a separate scalar input for every occurrence. For the positivity exclusions there is a chain of successive square roots from each vertex variable, with one slot for each symbolic end of an exclusion. The exclusion multiplies its two assigned outputs and requires zero. Incoming slots at a target are indexed by the arrow $a$ and the occurrence within its tests. For fixed $a$ an incoming slot at $k$ is used once for each $h$ with $ah=k$. There is also a frame equality from the source block to the target for each arrow application. These are the **only** uses of possibly unbounded incidence in the template, since the arithmetic is private to its test, and separate incoming roles and outgoing roles are used even for endomorphisms.

Modify every incoming scalar slot of this kind as follows. In block $k:p\to r$, for an incoming slot for $a:q\to r$, take the graph $T_m(p)$ from Section 2 for $q$. Designate as root
$$
o_k=(H(k)z,\ldots,H(k)z,1)
$$
with $z$ any fixed vertex of $H_r$ chosen once for $r$. This root, like the addresses, is preserved under relabeling to $kc$. Write $x$ for the original scalar slot value at $k$.

Use fresh scalar variables $y_{t,v}$ for $0\le t\le N$ and every graph vertex $v$. Require $y_{0,o_k}^2=x$ for a positivity slot, or $y_{0,o_k}=x$ for the other slots, and equalities along the graph on layer zero. Use both orientations of each edge and include loops. For $t<N$ impose
$$
y_{t+1,w}^2=y_{t,v}
\qquad (v,w\text{ an ordered edge, loops included}).
$$
For incoming slots used in the exact map arithmetic use equality instead of the square equation at every step. The test indexed by $h$ now reads the slot at $y_{N,v_h}$. For direct frame ties give each incoming role an additional such graph with a constant zero input, and use its last-layer address for the tie. In particular, the latter sites carry frames even when no numerical input is required.

At exact solutions all new variables are unique. The value read is either $x$ or an iterated square root of $x$. For the exclusion tests this preserves precisely whether the value vanishes. Thus the exact solutions at $p$ still correspond continuously and bijectively to $X_p$ using the identity block. All other blocks are forced by the arrows, and composition gives consistency.

At every graph scalar there are at most a constant times $D+3$ incidences. Indeed each adjacent layer contributes at most $D+3$ per role, the initial layer uses at most twice this for equality, and among all $h$ with $ah=k$ each final address is used at most once. Each directed edge test has its own auxiliary variables. All templates transport along $c$ using $k\mapsto kc$, $h\mapsto hc$ and $T_m(c)$. Include also the equality tests for initial-layer loops even though tautological. This ensures all edge tests have an image when their endpoints coalesce.

## 4. Passing to normalized matrices

The planar arithmetic used in the cited paper has a variable site and a relation site with ordered planar frames, and bounded lists of integer equations and pair tests on unit vectors. A relation site matches the frames of the input sites. The primitive templates above are exactly of the types used there. Keep the frame paths joining the **original** sites of each template. Do not order the new graph sites in a path. Their frame connectivity follows instead from their own relations. The initial-layer equality connects the graph to the original block and the loops connect the successive layers. Include a constant site in the old template for each extra frame-tie input. Direct frame ties now link all blocks to the identity block. This ensures exact frame agreement without making a nonfunctorial choice of graph edges.

For clarity, the local conclusions of that arithmetic construction are as follows.

* At planar row bound one before division by $C$, the logical assignments with a common frame give exactly the configurations, uniquely and continuously up to the simultaneous orthogonal action. Scalars have local continuous readouts in $[0,1]$ using dot products.
* A primitive test uses an absolute number of columns and rows beyond its input sites. Its integer terms have separate occurrence columns tied to the appropriate master by private equations. Such an equation uses a triple at the test site and the occurrence and master, which have distinct roles. Hence identification of input sites never repeats a column inside any row or increases the width. A master column has occurrence count bounded by an absolute constant times one plus its variable incidence.
* In dimension three the comparison multipliers can all be moved from one to zero using the same extra direction. One then moves all system scalars linearly to zero while recomputing the arithmetic private to each comparison. This produces a homotopy from the exact planar solutions to compatible constants. It respects reindexing of templates, since both the comparison release and the scalar path are identical on all occurrences.

Apply these rules to all variables and all ordered edge relations, including the repeated-input ones. Relabeling sites and tests as in Section 3 sends each nonsingleton row injectively onto a row. The resulting width is absolute, and the maximum number of occurrences of a column is at most $A_0(D+3)$ for an absolute $A_0$. Choose the first positive integer $C$ with $C^2>A_0(D+3)$ and complete each column by private singleton rows to $C^2$ occurrences. Divide by $C$. This gives the required normalization, minimum and cost bounds.

## 5. Uniform persistence through the graph

For the slack assertion the maximum tree and positivity tests suffice. Use the following local errors on the readouts.

* Use the root errors, the differences from $\max(x,y)^2$ at parents, and the differences from $x=y^2$ on chains, all in absolute value.
* Include the analogous error on the graph input at its designated root and on every oriented layer equation for a distributed positivity slot.
* Count the minimum of the two readings at every tested exclusion.

Each error is at most $1/16$ for some absolute unscaled slack $\varepsilon>0$. Indeed it is read from a bounded number of complete site and relation templates on which the error vanishes at exact bound. The variables are unit vectors on finitely many columns, and there are finitely many possible templates even after input identifications. Compactness gives the uniform assertion by taking a minimum over those templates. Neither global frame accuracy nor small cumulative error in the long map equations is needed.

If the errors in the relevant blocks and between them are at most $\eta\le1/16$, a leaf of value greater than $4\eta$ stays above that threshold along the square-root chain. Indeed the next square is greater than $3\eta\ge(4\eta)^2$. The same holds from its assigned slot into the designated graph root by the extra square root at its input. From that root to any last-layer address there is a path using exactly $N$ edges, by the diameter bound and the loops. Positivity above $4\eta$ therefore persists to **every** final address. This uses no bound on $N$. At least one leaf of each block has value at least $1/2$ by descending the maximum tree from the root, since $\sqrt{1/2-1/16}>1/2$.

Here is why the same splitting argument applies with no loss from counting merged arrows. In each block take the maximum of the internal errors, including all of its distributed positivity networks. For an arrow applied to a block use as cross error the maximum of its cross exclusion errors, zero for an empty list. The internal maximum may change under precomposition, since the graph of addresses can change with the source. To obtain the required face identities, always measure the error of a block $h:p\to q$ by the internal error in the **identity block at $q$ after column pullback along $h$**. Likewise measure the cross error for $a$ after this pullback. Each measured quantity is still bounded by $1/16$.

For a particular comparison from $h$ to $ah$ we need the layer path ending at the address for $h$ in the block $ah$. Use the entire graph in the block $a$ after pullback along $h$, starting at its designated root and ending at the address for $1_q$. Include the maximum error of all those layer and root equations **in the cross error of $a$ at $q$**. This graph has a path of length $N$ to the required address, and its image in the graph at $p$ has precisely the desired endpoints. The root input slot of block $a$ after pullback is read from the same original chain as that in the target identity block after pullback along $ah$. Hence the measured errors suffice to give the following conclusion.

Subtract $4\eta$ from the leaf coordinates of a block, take positive parts and divide by their sum, which is at least $1/4$. Denote the result by $D_h(\eta)$. For $\eta$ dominating the internal error this belongs to the indicated complex. For $\eta$ also dominating the target internal error and cross error, the supports of $f_a D_h(\eta)$ and $D_{ah}(\eta)$ together span a face. Indeed otherwise a tested exclusion would have both inputs above $4\eta$, by the path argument. These statements use flagness.

For a string $p_0\to\cdots\to p_k$ let $a_{ij}$ denote its composites and $h_i=a_{0i}$. With simplex masses $t_i$ put
$$
r_i=t_i/\max_j t_j,\qquad
\lambda_i=\frac{(r_i-1/2)_+}{\sum_j(r_j-1/2)_+},
\qquad \eta=\max_{i\le j}\min(1,2r_i,2r_j)e_{ij},
$$
where $e_{ii}$ is the measured internal error at $h_i$ and $e_{ij}$ for $i<j$ the measured cross error for $a_{ij}$ out of $h_i$. The maps
$$
\sum_i\lambda_i f_{a_{ik}}D_{h_i}(\eta)
$$
are continuous, are valid by pairwise compatibility of every two positive terms, and satisfy the face identities. In particular removing an initial zero mass now uses equality of errors by literal composition of column functions. The formulas agree with the original composite on exact configurations and give retractions on strings of length zero.

For homotopy limits and colimits apply the weighted cut of Section 5 of *Persistent planar minima over finite categories*. The hypotheses there are exactly these face identities, including strings with identities, and the value on the exact diagram. In the fat simplex models cut the masses at their median and normalize each half. For the colimit apply the displayed map on the initial substring to the input and use the resulting point on the final substring. For the limit use the family value on the initial substring as input to the displayed map on the final substring. The face identities agree at a cut boundary and the resulting trims are homotopic to identity on the exact diagram by linear interpolation of the weights. The formulas restrict to every subcategory.

To obtain an equivariant retraction at one object, use the maximum of the measured internal and cross errors over its automorphism group and average $f_{h^{-1}}D_h(\eta)$ over that group. All supports are pairwise compatible by the comparison for $h'h^{-1}$ out of block $h$. The maximum and average respect right translation of all block labels. This gives the asserted strict equivariance. Finally $C|D_{N_p}-D_{M_p}|\le\xi$ puts every permitted perturbed space between the embedded exact space and the space at slack $\varepsilon$. All maps and homotopies restrict as claimed. This proves the theorem. $\square$
