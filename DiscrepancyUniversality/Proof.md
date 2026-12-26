# Polish diagrams and the cohomology of projected discrepancy spaces

With blocks of dimension three, one planar system of exact log discrepancies realizes every countable diagram of Polish spaces and continuous maps. One real parameter selects each object. Two fixed restrictions generate the arrows on the selected spaces. A version with only closed incidences works for compact metrizable diagrams.

With blocks of dimension two, compact solution spaces have a classification by binary clauses on circles and bits. Every component has the integral Čech cohomology ring of a flag toric complex. The tori may attach at different values of the same coordinate.

## 1. Model and results

Use a finite or countably infinite list of **slots**. Each slot has two identified copies of a vector space of dimension $d\ge2$, called blocks. Use these spaces as complex linear forms in independent coordinates, with a fixed real basis in each. For each nonempty finite sublist of slots let $V$ be the direct sum of its blocks, $n=\dim V$, and $b$ the number of blocks.

Take normalized divisorial valuations centred at the origin on the function fields of all such sublists. Require invariance under complex conjugation and compatibility by literal restriction. For a nonzero space $P$ of linear forms let $A_v(P)$ denote the log discrepancy in the affine coordinates of a basis of $P$, keeping the scale of the restricted valuation. Require on every sublist, for its blocks $U$ and pair diagonals $\Delta$,
$$
 A_v(V)=n+b,\qquad A_v(U)=\dim U+1,\qquad A_v(\Delta)=\dim\Delta+1. \tag{1}
$$
Allow countably many additional tests
$$
 A_v(P)=\dim P+e_P                                                 \tag{2}
$$
on real-defined subspaces supported on at most two blocks. Call $e_P$ the excess. Use the topology of the linear spaces underlying the first blowup centres on all sublists, in the ordinary Grassmannians. Section 2 verifies linearity. The test graph joins blocks used together in two-block tests, including diagonals. Total discrepancies in (1) are separate normalization conditions.

**Theorem A.** For every positive integer $h$ there is one system with $d=3$, a designated block and two injections of the slot list into itself with these properties.

1. The test graph is planar, bipartite, of maximum degree three and girth at least $h$. This remains true upon contracting the diagonal edges. All tests other than total ones have excess one and dimension at most three. Bases of the tested spaces have entries $0,1,-1$.
2. Require the form $[1:t:0]$ in the designated block to have value two, for $t\in[0,1]$. Write $X(t)$ for the full solution space. For every countable diagram of Polish spaces $Y_i$ with continuous arrows one can choose $t_i$ and homeomorphisms $Y_i\cong X(t_i)$ under which each arrow is restriction along a word in the two injections with the canonical coordinate renaming. This includes all composition identities on the selected spaces.
3. A second fixed system has the same properties for compact metrizable diagrams using only closed incidences on the variable lines. Every fibre of this version is compact.

The parameter test is additional to the fixed alphabet. Restriction along either injection preserves the unpinned solution space. The injections need not be graph embeddings. Every full solution space for (1) and (2) is Polish, so part 2 has exact topological scope. Polish means separable and completely metrizable.

**Theorem B.** With $d=2$, arbitrary real data and arbitrary excesses, the compact spaces obtained are exactly the following up to homeomorphism. In a finite or countable product of circles and two-point sets, called bits, impose any countable list of single-coordinate pins and clauses
$$
 x_i=a\quad\text{or}\quad x_j=b.                                \tag{3}
$$
Every such presentation occurs with only closed incidences and excess one. In the presentation obtained by the proof, every circle has full range on the whole space and the components are exactly the nonempty fibres of the bit coordinates.

On a component $K$, retain the nonconstant circle coordinates in this description. Join two by an edge when the projection to them is the full two-torus. Then
$$
 \check H^*(K;\mathbb Z)\ \simeq\
 \bigwedge_{\mathbb Z}(u_i)\big/(u_i u_j\mid i\ne j,\ ij\text{ is not an edge}),
 \qquad |u_i|=1 .                                                 \tag{4}
$$
The classes come from the circles. Every clique gives a coordinate torus retract, including infinite cliques. Every countable simple graph occurs. The covering dimension of $K$ is the supremum of the finite clique sizes, including zero. In particular a nondegenerate compact interval is impossible.

These results refine *Projective schemes and compact diagrams from projected log discrepancies* and *The sharp block dimension for schemes of projected discrepancies*. We give the needed arguments here. The binary projection argument is the majority case of the principle of Baker and Pixley, *Polynomial interpolation and the Chinese remainder theorem for algebraic systems* (1975). For the common-basepoint toric complexes compare [Papadima and Suciu](https://arxiv.org/abs/0801.3626). Our classification must handle open deletions in the original tests and multiple attachment values in the compact spaces.

## 2. The lines determined by a divisor

First, restriction to a nonzero linear projection is divisorial up to a positive integer multiple. Indeed the value group of the restriction is a nonzero subgroup of $\mathbb Z$. For $s=\dim P$ the residue transcendence degree is $s-1$. The upper bound follows by adjoining an element of positive value to lifts of independent residues. The full residue field has transcendence degree $n-1$ and adds at most $n-s$, since a polynomial relation on lifts over the smaller function field can be divided by a coefficient of least value and reduced.
 The $s-1$ independent residue lifts and the positive-value element generate a rational subfield over which the extension is finite. On it the valuation is a multiple of order at the last coordinate divisor. Normalization in the finite extension gives the same valuation ring by domination at the generic point. Passing to the graph closure over the original affine space retains that point since the coordinates are regular there.

On a smooth space discrepancy in the log convention is at least the codimension of the centre. Take regular parameters at a general smooth point, beginning with equations of the centre. Their volume form has order equal to the log discrepancy when pulled back to a logarithmic differential basis at the generic point of the divisor. A function of value $a$ has differential of order at least $a$ there, by writing it as a unit times the $a$th power of a uniformizer and allowing a logarithmic pole. This proves the bound and also gives $A_v(P)\ge s\min_{u\in P\setminus0}v(u)$. For a normalized divisor equality with the codimension $c$ forces ordinary order at the centre. In codimension one use domination. Otherwise blow up the centre where smooth. The discrepancy decreases by $(c-1)$ times the positive value of the exceptional divisor by the blowup Jacobian. The new centre must therefore be the entire exceptional divisor.

Under (1) each block has least value one since $2d>d+1$. Blow up the origin and let $C\subset V^*$ be the affine cone on the centre in the exceptional projective space. The discrepancy bound on the blowup gives
$$
 n+b\ge (n-1)+1+\operatorname{codim} C.
$$
For a projection of least value one the closure of the projection of $C$ is its corresponding cone. This follows by taking the residues of coordinate ratios with denominator of value one, which give the generic direction in a blowup chart. Each block cone $C_i$ is proper since an entire exceptional divisor would give ordinary order, of discrepancy $d$. Thus $C\subseteq\prod C_i$ forces equality, each cone having codimension one, by irreducibility and the dimension bound. The discrepancy bound is sharp, so the divisor is ordinary order at that centre on the blowup.

The diagonal test projects this product to the sum of the two cones. The image contains a nonzero vector, so this projection too has least value one. The closure of the sum is therefore proper. Being irreducible and containing both hypersurfaces, it equals both. These equal cones are closed under addition and scalar multiplication, hence are linear hyperplanes.

Let $L_i\subset V_i$ be their annihilator lines, equal in pairs. The resulting valuation assigns weight two to a generator of each $L_i$ and one to each complementary basis vector. Indeed in the blowup chart of a complementary variable $z$, the transverse parameters are $z$ and the line generators divided by $z$, and the other ratios are independent residue variables. Distinct coordinate monomials remain distinct in this substitution, so the ordinary order at the centre is the minimum monomial weight. Conversely this construction gives a normalized divisor for every such tuple. Adapt a basis of $P$ to $P\cap H$ for $H=\bigoplus_i L_i$. Its leading forms are independent weight-two variables and independent weight-one combinations, so the restriction remains monomial. The same blowup computation gives
$$
 A_v(P)=\dim P+\dim(P\cap H). \tag{5}
$$
This also holds when all weights agree by scaling ordinary order.

Here $V_i$ denotes block $i$ and the sum ranges over all blocks. The description commutes with restriction to sublists, since each block retains a weight-one coordinate. Conjugation invariance says precisely that every line has a real generator. The cone of the centre is the annihilator of $H$. Direct sums and annihilators are continuous and individual lines are read on single slots. Thus the solution space uses ordinary product topology on the real projective variables. Each exact rank condition in (5) is locally closed, hence a countable intersection of opens. The whole space is Polish. Indeed embed this intersection as a closed graph by adjoining reciprocal distances to the nonempty closed complements, in a countable product with real lines.

A one-block test of excess one puts its line inside the specified subspace. For a linear map $F$ use its graph in two blocks. Excess one says exactly
$$
 F(L_i)\subseteq L_j .                                            \tag{6}
$$
The quotient map on the two lines sends $(u,w)$ to $w-Fu$ and already has rank at least one. The inclusion allows $F$ to kill the source line. Both types of incidence are closed.

## 3. From planes to binary clauses

Each variable is a projective line $S=\mathbb{RP}^1$, a circle. For a test supported on two blocks $U,W$ let $\alpha,\beta$ be their maps to $(U\oplus W)/P$. By (5) the columns $\alpha x,\beta y$ for generators of the variable lines must have rank $2-e_P$. A single-block test is similar with one column. The closed conditions are unary linear equations and bilinear equations from two-row minors. The open conditions exclude algebraic subsets of at most two variables.

Each nonzero bilinear equation either factors into linear forms or is the graph of a projective isomorphism. Indeed an invertible coefficient matrix determines the kernel line in the other plane by an invertible linear map. Eliminate the graph **equations** along a spanning tree in each connected component of such equations, retaining one root variable. Every substitution follows a finite path. This gives a homeomorphism, even for infinitely many variables. Residual isomorphism equations on a single root are identities or homogeneous quadratics. The remaining closed tests are unary restrictions to sets of size at most two and clauses (3). Open conditions still exclude algebraic subsets of at most two roots. For an empty space use contradictory pins and henceforth assume nonemptiness.

Take three solutions. In each root coordinate keep the majority value if two agree, and allow **any** value of $S$ if all three are distinct. The entire product of choices satisfies the closed tests. In a binary clause one literal held at least twice. A unary restriction to two values leaves no tie.

Every open test holds on a dense open subset of this product. If both concerned coordinates are fixed by majority, some one original solution agrees on both. If one is fixed and one free, choose a solution agreeing on the fixed one. If neither is fixed use any original pair. Thus the excluded algebraic set is proper on the finite product of free circles in that test and has empty interior there, by polynomial identities in affine charts. This covers unary tests too. Baire gives simultaneous solutions dense in the product of choices. Compactness makes the solution set closed. Hence **every choice is a solution**, even with open tests.

The property passes to all coordinate projections by lifting three points. Each coordinate range is either a point, a bit, or a full circle. Remove constants. The space is determined by its binary and unary projections. Indeed any proposed finite tuple permitted by those projections is realized by induction on its length. For length at least three lift the tuples obtained by omitting separately the first, second and third coordinates. Taking majorities realizes the tuple. Compactness handles countably many coordinates.

Within the coordinate ranges the binary projections have these possibilities.

* Two bits admit any subset, described by forbidding missing pairs via clauses.
* In a circle direction any section with two distinct values fills the circle. Use a third solution with still a different value. The other coordinate, repeated twice, stays fixed. Hence for a circle and bit, one section is full and the other full or a singleton.
* With two circles some section in the first direction must be full. Otherwise every such section is a singleton and choosing three different first coordinates gives three different second coordinates. Free choices give the full product. Likewise there is a full section in the second direction. Their union is a cross as in (3). One point outside this cross gives a second full parallel section, hence the whole product.

Conversely a bit is a circle restricted to two points by a clause using the same variable twice. Pins are one-block tests. To realize $x=a$ or $y=b$, use (6) from the second variable to the first with a rank-one map of kernel $b$ and image $a$, using paired copies for repeated variables. This proves the space classification.

## 4. Components and their rings

Fix the bits at values occurring together in the description derived above. The nonempty fibre still satisfies the majority property with unrestricted ties on circles. Each coordinate now has range a point or a full circle. Indeed a circle can take any value compatible with all its bit projections, by the finite tuple argument and compactness applied to this partial assignment. Each such bit condition is a singleton or unrestricted. Remove constant coordinates.

Finite projections of this fibre are described by cross clauses on full circles. Forgetting one coordinate has connected fibres, each a single point or the full circle by those clauses. Induction gives connectedness, since a separation of a compact space with connected fibres would separate its image. The countable fibre is connected as well. A separation into two compact sets would separate their projections on sufficiently many coordinates. This proves the assertion about components since no bit varies on a connected set.

For a clique $I$ the full product on $I$ occurs by binary determination. Choose three solutions distinct in each coordinate of $I$. Use unrestricted choices there with a single fixed majority output elsewhere. This supplies a section with constant complementary coordinates and hence a torus retract. In a finite projection subdivide each circle at all clause values and enough further points to have at least four vertices. The space is a finite cubical subcomplex, since each test is a union of coordinate subcomplexes. The varying directions of each cube form a clique. This bounds its dimension by the largest clique size. In the infinite space refine any finite open cover by finitely many basic cylinders, refine the corresponding cover on a common finite projection and pull back. This proves the covering dimension upper bound. Closed subtori give the lower bound.

Prove (4) first for a finite projection $X$. The asserted generators obey the relations since projection to a nonedge lies in two circles meeting in a point. Clique products are independent by restricting to the corresponding tori with constant complementary coordinates. To prove generation we must account for different attachment values.

Delete one circle $x$, writing $p:X\to Y$ for the projection. Let $B\subseteq Y$ be the set over which $x$ is unrestricted. It is obtained by fixing each coordinate in a cross with $x$ at the value required to free $x$. This follows directly from the clauses. It is nonempty by the clique assertion for $\{x\}$. The remaining coordinates are exactly the neighbours of $x$ in the full-pair graph. Their ranges and their graph in $B$ are unchanged. Indeed any clique among them together with $x$ has a torus with constant complementary coordinates and its projection belongs to $B$. This verifies all singletons and edges. Nonedges cannot become edges. The majority property holds on $B$ because it is a slice of $Y$ by pins.

Use integral cohomology of finite polyhedra. We have $p^{-1}B=B\times S^1$ and a homeomorphism
$$
 X/(B\times S^1)\ \longrightarrow\ Y/B ,
$$
by compactness and one-point fibres off $B$. Both pairs are subcomplex pairs after subdivision. Thus pullback is an isomorphism on relative cohomology. By induction the cohomology of $B$ is generated by the coordinate classes and comes from $Y$. By the circle product formula every class on $B\times S^1$ is the restriction of a sum of pullbacks from $Y$ and such pullbacks multiplied by $u_x$. Subtract such a sum from an arbitrary class on $X$ matching its restriction. The difference comes from relative cohomology, hence from $Y$ by the relative isomorphism and naturality. Induction on $Y$ proves generation, starting with a point.

For countably many circles Čech cohomology is the direct limit over finite coordinate images. Indeed the cylinder covers above are cofinal and lifting a cover from an image preserves its nerve. Finite projections retain the induced graph and pullback keeps the indicated generators. This gives (4), with only finite sums of monomials. Every graph occurs by using one common pin per coordinate in clauses on the nonedges. These clauses permit full variation on each clique with the other coordinates pinned. Finally any nonsingleton connected example has a circle retract. This proves Theorem B.

## 5. Coding all the transitions by a closed relation

Let $Q=[0,1]^{\mathbb N}$, $Q^+=(0,1]^{\mathbb N}$. Every compact metrizable space embeds closed in $Q$ by scaled distances to a dense sequence. Every Polish space embeds closed in $Q^+$. To see this choose a bounded complete metric and embed by distances as before. In the closure $D$ of the image, a point belongs to the image exactly when the infimum of its coordinates is zero. Indeed a sequence tending to that point in the cube is then Cauchy by the triangle inequality, using for each tolerance a coordinate with small limiting distance. So the image is a countable intersection of relatively open sets in $D$. Move its coordinates to $[1/2,1]$ by an affine change and append the distances in $D$ to the nonempty closed complements, bounded by one. This graph is closed relative to $Q^+$, since at a limit every appended distance stays positive. Empty spaces cause no difficulty.

Use the binary tree with vertices the finite words, including the empty word. At each vertex the state is $(t,x)\in [0,1]\times Q$. We describe a single closed condition on a parent and its two ordered children. In the Polish version require in addition $x\in Q^+$ everywhere.

Assign arrow indices $j=0,1,\ldots$ the prefix-free words $w_j=1^j0$. Give each object a distinct nonnegative integer $i$. Form tags $(i,p)$ for all such integers, used or unused, and proper prefixes $p$ of the words, including the empty word. Add a sink tag and take the one-point compactification $T$ of this discrete list. Write $W=T\times Q$.

A binary sequence $z$ codes a closed subset $C_z\subseteq W^3$ by deleting those basic open sets of a fixed countable base whose bits are one. Every closed set is represented and membership is closed jointly in the sequence and the triple. Encode $(z,\tau)$ in the product of the sequence space and $T$ by a real $t(z,\tau)$ homeomorphically onto a closed subset of $[0,1]$. For instance use singleton indicator sequences for isolated tags and the zero sequence for the compactifying point, interleaving with $z$ as Cantor digits zero and two.

Require that the three real coordinates encode valid pairs with the same $z$, and that the decoded triple of tags with their $Q$-coordinates belongs to $C_z$. This gives a fixed closed condition by compactness.

Given a diagram embed the objects closed in $Q^+$ or in $Q$ as appropriate. At tag $(i,p)$ allow points of $Y_i$ only, none for unused indices. At the sink use just the all-ones point. Upon reading the bit $a$ at a finite tag, use these transitions.

* If $pa$ is a proper prefix, keep the object and point and change the prefix to $pa$.
* If $pa=w_j$ and arrow $j$ goes from $i$ to $k$, give the child tag $(k,\varnothing)$ and apply that arrow to the point.
* Otherwise go to the sink, which remains there on both inputs.

Take the closure in $W^3$ of the resulting transition triples and choose a code $z$ for it. No new valid transition at an isolated parent tag appears. Indeed the domain there is relatively closed in the allowed state space, the parent tag is isolated and its two transitions are continuous. In the Polish version this uses the additional positivity requirements on the state coordinates.

Pin the root to $t_i=t(z,(i,\varnothing))$ in its first coordinate. Every allowed point there extends to one tree. The inverse of reading the root point is continuous because every descendant is obtained by a finite transition sequence. Reading the tree at prefix $w_j$ gives precisely the arrow on the appropriate fibre. Thus the two operations of reading the subtrees at 0 and 1 suffice. It remains to implement these operations by actual restrictions with the prescribed planar tests.

## 6. Scalar tests and finite values

All slots now have dimension three per block. Scalars are lines constrained to the first two coordinates, written $[1:x:0]$ on the finite chart. Pin $0,1,-1$ by one-block tests. A free triple $[a:b:c]$ stores two finite inputs $x,y$ by (6) requiring
$$
 (a,b)\in\langle(1,x)\rangle,\qquad (a,c)\in\langle(1,y)\rangle ,
$$
where images have third coordinate zero. Necessarily the triple is $[1:x:y]$. Sending $(a,b+c)$ to a scalar line produces the sum. For multiplication use instead
$$
 (a,b)\in\langle(1,x)\rangle,\qquad (b,c)\in\langle(1,y)\rangle .
$$
These force $b=ax,\ c=by$, hence the triple $[1:x:xy]$, and $(a,c)$ gives the product. All outputs are unique, even at zero. Two scalar lines can also cross in a planar drawing. Store both inputs in one triple and read them back by the two projections to opposite outputs. This is a planar four-arm star, with unique extension when the inputs are finite.

To force a scalar $s_0$ into $[0,1]$ use an infinite sequence of scalar lines with
$$
 s_i=\phi(s_{i+1}),\qquad \phi([r:s])=[r^2+s^2:2s^2]
$$
in two-coordinate notation. For an input $[r:s]$, impose $(a,b),(b,c)\in\langle(r,s)\rangle$ on a triple. This forces $[r^2:rs:s^2]$ also when $r=0$, directly by the two equations. Project to $(a+c,c)$ and double the resulting finite scalar by addition. The rule maps the projective line onto $[0,2]$. It is increasing on nonnegative finite inputs and
$$
 u-\phi(u)=u(u-1)^2/(1+u^2).
$$
The iterated images shrink to $[0,1]$ since the upper endpoints decrease to one. Every coordinate of an infinite solution thus belongs to this interval and the restriction of $\phi$ there is a homeomorphism onto it. Each initial value has a unique extension continuous in that value. These tests draw as a ray of successive two-terminal operations, with parallel connections to a repeated input.

Express the fixed closed relation of Section 5 in the three state cubes by forbidding a countable list of rational balls in finite coordinate projections. Each prohibition becomes $g\ge0$ for an integer polynomial after clearing denominators. Fix for each prohibition a positive integer $M$ larger than the sum of the absolute coefficients of $g$. Introduce a new scalar $s$ in $[0,1]$ with $g=Ms$. This exactly imposes the inequality, with unique continuous auxiliary value. Repeat the same list at every vertex.

Call the state coordinates and these new scalars the inputs. Give every input its own interval ray. Test the polynomial equalities using the preceding operations. For each required positivity test in the Polish version, put a fresh fixed line $L$ in another block and take
$$
 P=\ker(b)\oplus L ,
$$
where $b$ is the second coordinate in the scalar block. Excess one forces the scalar line to avoid $\ker(b)$, precisely positivity on the interval. All these projections have bases over $0,1,-1$ as claimed. This is the only extra use of an open condition.

## 7. A planar system with spare coordinates

Planarizing a drawing of one transition at a time could leave infinitely many crossings on individual connections between transitions. There is also a difficulty with restrictions. A crossing may create a new variable with no corresponding variable in a shifted copy. The following construction handles both issues.

Before drawing, add countably many separate computations of **every ordered pair of integer polynomials in finitely many inputs**. For each occurrence store both results in one new triple. Mark these triples as reserves. They require no additional choices. Each countable list here is fixed independently of the pins. Choose the fixed auxiliary line for positivity to be $[1:0:0]$.

Enumerate all inputs and all finite tasks, namely polynomial tests, positivity tests and reserve computations. Place the inputs along a horizontal axis at successive positive integers. Draw their interval rays downwards in disjoint strips, identically for each input. All further work takes place above the axis. Carry scalar copies upwards along vertical lines by identity tests. Schedule one task in each successive unit-height band, using only finitely many lines in that band for the task. All other lines continue straight through.

Here are explicit drawing conventions. A task reaches only a finite initial segment of the vertical lines. Make as many copies there as needed by branching and carry the continuing copies as well. Evaluate a finite arithmetic circuit in order, using additional horizontal levels in the band. Move scalar positions into the required order by successive swaps of adjacent positions. At a swap use the star above, with both incoming positions below both outgoing positions. At a calculation bring its inputs next to one another and use the three-arm star for the operation. Constants can start at any level. Check equalities at adjacent positions by an identity test. Positivity and final storage use terminal positions. Return the continuing copies to their initial order. Any finite number of positions fits by compressing their spacing in the strip, leaving all lines beyond it unchanged. Thus the drawing is locally finite, every connection is finite and the calculations proceed upwards in finite steps. Induction over levels from the interval rays proves finiteness at every crossing and every operation. The apparent possibility of a zero image at a crossing therefore creates no extra solutions.

Split a multiple occurrence of a slot in a small disk into a path of copies joined by identities. Give each incident connection a distinct copy in cyclic order around the disk, so this preserves planarity and gives degree at most three. Subdivide every connection into a path of the same even length at least $\max(4,h)$, by adding copies of one endpoint along the path, using the original test once. This removes parallel edges, gives bipartiteness and forces the girth bound on slots. These operations preserve all choices. Use identical subdivisions and splitting on the rays. For clarity, connect the top of each ray to its input by an extra identity wire, so that the entire ray below this connection has fixed shape.

Finally expand each slot into its paired blocks with a diagonal edge. Distribute its incident edges between the two blocks in groups of at most two. Such a split of at most three incidences respects the planar order. The graph remains subcubic. Give the two blocks of each original path endpoint opposite colours. Along each subdivided connection propagate colours so external edges join opposite colours. At an interior slot the two external edges can use either the same block or different blocks. Changing this choice at one interior slot adjusts parity to fit the final endpoint. Thus the expanded graph is bipartite as well. A cycle contracts to a nonempty closed trail, so its length still meets the bound. The choices on paired blocks do not affect their common line.

## 8. Reading all the slots after a shift

On legal state trees, every slot above the rays, including all copies, carries
$$
 [1:f:g]
$$
for integer polynomials $f,g$ in finitely many inputs. This follows by induction through the drawing, including the stars at crossings. For a scalar $g=0$. In this statement treat the initial scalars themselves as inputs and put the other ray slots, including the internal operations for $\phi$, in the identical ray lists. The top connecting wire can use copies of the initial scalar. Fix a reserve representative for each marked triple after splitting it.

A shift by one bit, reading the subtree at that bit, reindexes inputs injectively by prefixing their vertex words, keeping their coordinate or prohibition indices. This holds also for the inequality auxiliaries by uniqueness and the common choice of $g,M$ at every vertex. Map each ray list identically onto the corresponding shifted ray list. For each remaining physical slot, substitute shifted input indices into its pair of polynomials. Map the slot to a reserve representative for this resulting pair. Choose distinct representatives in order through the list, possible since each pair has infinitely many. This includes slots that are themselves reserves. The two assignments together are a fixed injection of all slots. They work on every legal tree, since the expressions for every individual slot were fixed before choosing representatives.

By (5) and the weight description, restriction to the selected pairs with basis renaming gives exactly the family of valuations encoded by the shifted tree. No further reconstruction of auxiliary lines is needed after restriction. Conversely reading all state slots from a solution gives a legal tree. The inverse is continuous coordinate by coordinate, using the interval inverses on rays, the unique inequality auxiliaries and finite arithmetic elsewhere. This gives a homeomorphism also in the noncompact case. Pinning the first coordinate of the root state uses the one-dimensional test in Theorem A, since a linear form has value two exactly on the designated line in its block. Section 5 now gives every arrow by restriction. The closed version omits the positivity tests and has compact solution space by the closed conditions in Section 2. This proves Theorem A.
