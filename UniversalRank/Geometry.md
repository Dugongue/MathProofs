# Undecidable existence of a global quotient in a smooth family of stable bundles

## 1. Two local quotients and a global decision problem

Fix the smooth projective surface

$$
B=E\times\mathbf P^1,\qquad
E\colon y^2=x(x-1)(x-3)
$$

over $\mathbb Q$, with the point at infinity $O$ as origin on the smooth projective model. Fix also the parameter line $C=\mathbf P^1$ with its usual integer points. A subset of the integers is computably enumerable if there is an algorithm that halts precisely on its members.

**Theorem A.** There is one smooth polarized projective surface $(S,H)$ over $\mathbb Q$, simply connected over $\mathbb C$, with the following property. For every computably enumerable set $D\subseteq\mathbb Z$ there are a vector bundle $\mathcal G$ on $S\times C\times B$ and a Hilbert polynomial $P$ with these properties.

* For every field $k$ of characteristic zero and $e\in C(k)$, the family $\mathcal G_e$ on $S_k\times B_k$ has a quotient flat over $B_k$ with fibre polynomial $P$ **if and only if** $e$ is the image of an integer in $D$.
* There is no additional condition on the quotient. The source and every possible geometric quotient target of this fibre polynomial are slope-stable vector bundles on $S$ after scalar extension. Every geometric quotient kernel has maximal degree for its rank.
* A quotient exists on each of the two opens obtained from $B$ by deleting respectively $(O,0)$ and $(O,\infty)$. These local choices work over the whole parameter line simultaneously. Thus the family even has a rational quotient regular away from one fixed point for every input.
* The relative Quot scheme $Y$ over $C\times B$ is smooth, geometrically integral and projective over $\mathbb Q$. It has geometrically connected fibres over $C\times B$ and is a product with a fixed power of $E$ over the complement of $C\times\{O\}\times\mathbf P^1$. All but finitely many parameter fibres $Y_e$ over $C$ are smooth and geometrically integral. We make no assertion of smoothness of $Y\to C\times B$ over the indicated divisor of the base.
* Both $C\times B$ and $Y$ are entire connected components of projective Gieseker moduli schemes on $(S,H)$, via the source and target bundles respectively. The full determinantal Hom locus on their product is the graph of the projection $Y\to C\times B$.

Here the fibre polynomial is computed on $S$ using $H$. The polynomial on the larger product $S\times B$ is allowed to vary. Prescribing that extra polynomial would change the decision problem. A quotient as in the first assertion means a surjection of coherent sheaves on the whole product, equivalently a section of $Y_e\to B_k$. Its target is locally free by flatness and local freeness on the fibres.

**Theorem B.** In the construction the scheme of global quotients with the parameter allowed to vary is a disjoint union of reduced rational points. More precisely, for a Diophantine presentation

$$
D=\{n\in\mathbb Z\mid \exists m\in\mathbb Z^l,\ f(n,m)=0\}
$$

one gets exactly one point above $n$ for every such witness $m$, with no other points. For some fixed choices of $\mathcal G,P$, the decision on integer inputs is computably enumerable complete even over $\mathbb C$, and no computable function of the input bounds the least degree of a successful section. This holds even on a computable sequence of parameters for which $Y_e$ is smooth and geometrically integral.

**One fixed family suffices on integer inputs.** One can fix $\mathcal G,P$ once so that every computably enumerable subset of $\mathbb Z$ is realized on some arithmetic progression $e=2^j(2m+1)$ with $m\in\mathbb Z$. Each such progression can be chosen to consist entirely of parameters with smooth geometrically integral $Y_e$.

These statements distinguish rational sections from regular ones. The work of Kim and Roush on rational sections over a complex function field of two variables is described in [Poonen's account](https://math.mit.edu/~poonen/papers/Kim-Roush.pdf). Here the generic fibre is always split. Two blowups over two points of a fixed surface impose the arithmetic constraint on extending a section everywhere. In particular, the proof does not require any undecidability conjecture over the rationals.

### Plan and realization theorem

Sections 10–12 give the section construction, including the argument that no unintended quotients or infinitesimal motions remain. They can be read first using the following realization theorem. Its proof occupies Sections 2–9. The geometric step also retains information in mixed characteristic, which explains why we state it over an arithmetic base.

There is an integer $N_0>0$ and one smooth projective polarized surface $(S,H)$ over $A=\mathbb Z[1/N_0]$ with geometrically connected fibres and simply connected complex fibre for which the following statements hold. Put $U=\operatorname{Spec} A$. We can and do take $N_0$ to be the product of the primes up to some fixed bound at least five.

**Theorem 1. Realization in mixed characteristic.** Let $B,X,Y$ be projective $U$-schemes with morphisms $X\to B$ and $Y\to B$. Let $R$ be any closed subscheme of $X\times_B Y$. There is a bundle $G_0$ on $S$, slope-stable and rigid on every geometric fibre, with three Hilbert polynomials such that

$$
\operatorname{Quot}^{P_B}_{S/U}(G_0)\simeq B,\qquad
\operatorname{Quot}^{P_X}_{S/U}(G_0)\simeq X,\qquad
\operatorname{Quot}^{P_Y}_{S/U}(G_0)\simeq Y .
$$

These are the whole relative Quot schemes, with every coherent quotient of the given polynomial allowed. The three pairwise flag schemes, in the indicated order, are the graphs of the two morphisms to $B$ and the prescribed relation $R$. The three-step flag scheme is $R$ as well. The identifications respect projections and arbitrary base change. No flatness assumption is made on any input.

All geometric quotient targets are slope-stable bundles, and the kernels have maximal degree among subsheaves of their ranks. The target maps identify the three schemes with open and closed subschemes of the respective **relative projective Gieseker moduli schemes**. On each pair of these loci the full determinantal locus of nonzero maps, from the earlier bundle to the later one, is exactly the specified flag scheme. Every nonzero geometric map there is surjective and unique up to scalar.

In particular, every projective $U$-scheme occurs as an entire Quot scheme and as an open and closed moduli locus on this fixed surface. This includes vertical schemes with arbitrary powers of primes in their structure sheaves. For instance $\operatorname{Spec}(A/p^m)$ at any prime $p\nmid N_0$ gives an isolated geometrically rigid stable bundle in the special fibre that lifts through $p^m$ but cannot lift through $p^{m+1}$. Indeed the moduli point of any lift over a local Artin ring must stay in its open and closed locus, and the universal quotient supplies the lifts that exist. Thus even at a point with zero tangent space over the residue field, the obstruction to lifting in mixed characteristic can first appear at any prescribed order.

For the application one needs the following consequence over $\mathbb Q$. Every morphism $Y\to L$ between projective schemes over $\mathbb Q$ is the entire relative Quot projection of a family of stable bundles over $L$ on the same surface $S_{\mathbb Q}$. To see this, extend its graph to a projective model over $U$ by taking its scheme-theoretic closure in the product of projective embeddings and use projection to the closure of $L$. In Theorem 1 use this last closure for the base, the graph closure for the first scheme above it, and the base itself for the other scheme above it. Take their full relative product for the relation. Restrict to the generic fibre. The two-step flags starting with the universal quotient over $L$ represent precisely the relative Quot functor of that universal quotient. They form the given graph. The corresponding open and closed loci in moduli and the Hom graph restrict as claimed. Here one can use the stable moduli presentation under base change, with closedness in the projective moduli space also following from properness of the parameter schemes. The surface was fixed before choosing the morphism. In Sections 2–9 the letters $B,X,Y$ have the local meanings of Theorem 1.

For comparison [Ganz](https://hexagonmath.org/2612.01901v1) treats stable components over the complex numbers on varying surfaces. For the use of quiver Grassmannians see [Reineke](https://arxiv.org/abs/1204.5730) and [Hille](https://arxiv.org/abs/1505.06008).

We work over $A$. A subspace in families is a locally direct summand with locally free quotient. Geometric fibre arguments use an algebraically closed field $\Omega$. All finite lists of equations defining projective schemes can be taken with integer coefficients by clearing powers of $N_0$, which are units in $A$.

## 2. Three ranks and all incidences

Embed $B,X,Y$ in projective spaces of lines in $U_B,U_X,U_Y$. After high Veronese embeddings their own equations can be taken quadratic and those of the three desired pairwise relations bilinear. Indeed, choose homogeneous equations and use the Segre embedding for equations in a product. Multiply each by all monomials needed to reach the chosen degrees in its blocks. This preserves ideal sheaves because on each standard open one multiplier is a unit in the local trivialization. The resulting equations become linear or bilinear in the new coordinates. Replace each linear equation by all its products with coordinates. The Veronese ideal is generated by quadrics since products of degree-$d$ monomials with the same multidegree are related by exchanges between pairs of factors, and grouping by multidegree gives every relation.

### Equations by arrows

For a scheme in $\mathbf P(V)$ given by quadrics take vertices $V$ and $V\otimes V$. Include arrows from the second to the first contracting either factor against every coordinate functional. Add a one-dimensional sink, with one arrow from the second vertex to the sink for each equation. Use a linear functional evaluating to the quadratic on $v\otimes v$, without any division by two. With ranks one at the first two vertices and zero at the sink the resulting subrepresentations are precisely the desired scheme. Indeed, if the first line is $x$, the other must lie in the intersection of $V\otimes x$ and $x\otimes V$. By splitting locally this is $x\otimes x$, and inclusion of two subbundles of equal rank is equality. The arrow conditions at the sink are exactly the quadrics. Keeping the whole tensor module and using a sink ensures that imposing equations commutes with nonflat base change.

Use these vertices for $B,X$ with a common sink. To impose the graph equations for $X\to B$ add a vertex $U_B\otimes U_X$ with contractions to both spaces and arrows to the sink evaluating all bilinear equations. When both variables are active use a line at this vertex. It is forced to be the product of the two lines by the same argument. For $Y$ use the dual of the construction for an individual scheme, with its own sink, reversing arrows and dualizing spaces. Taking annihilators gives hyperplanes at the two main vertices and the full space at the dual sink.

For both $i=B,X$ add $P_i=U_i\oplus U_Y^*$ with arrow $U_i\hookrightarrow P_i$. Also add $Q_i^*$ with $Q_i=U_Y\oplus U_i^*$ and arrow $Q_i^*\twoheadrightarrow U_Y^*$ dual to the natural inclusion. For each bilinear equation $b$ on $i\times Y$ defining the graph of $Y\to B$ or the relation $R$ respectively, introduce a fresh copy of $P_i$ with arrows

$$
Q_i^*\xrightarrow{T_b^{-1}}P_i^{\rm copy}\xrightarrow{1}P_i,\qquad
T_b(u,\alpha)=(b(u,-)+\alpha,u)\in U_Y^*\oplus U_i.
$$

This is invertible even when $b=0$. Use three rank vectors.

* At level $B$ activate only the $B$ lines and their added line in $P_B$ and all its copies. Give every other vertex rank zero.
* At level $X$ keep both sinks at rank zero and activate both the $B,X$ lines, the graph lines joining them and their added lines in both $P_i$ and all copies. Use rank zero on the dual side.
* At level $Y$ use the full spaces on the $B,X$ side including their sink and both $P_i$, apart from the fresh copies. Use hyperplanes at all fresh copies, at $Q_i^*$ and at the main dual vertices, and the full space at the dual sink.

At either lower level each active copy is forced equal to its line by the identity arrow. At the top level the subspace at $Q_i^*$ is the inverse image of the hyperplane $y^\perp\subset U_Y^*$, and each copy has exactly its image under $T_b^{-1}$. Thus inclusion at that copy imposes $b(x_i,y)=0$. The three subrepresentation schemes are $B,X,Y$. Containment from $B$ to $X$ imposes the graph by equality of the shared lines. From $B$ to $Y$ it imposes exactly the graph equations. From $X$ to $Y$ it imposes $R$ and equality of the two base images, already true on $R$ as a scheme. The middle point of a compatible pair at levels $X,Y$ determines a unique base point. All arguments work in families. Add isolated one-dimensional vertices of subranks $(0,1,1),(0,0,1),(0,0,0)$ to make all rank increases strict and leave an unused dimension.

### From many vertices to two operators

Order the vertices. For each vertex space $V_i$ take a distinct prime $\ell_i$, set $w_i=\ell_i-1$ and require

$$
w_i>\sum_{j<i} w_j\dim V_j .
$$

Also require $w_i$ at least the number of arrows from $i$ to any single other vertex. There are no loops. On the direct sum of $V_i\otimes C_i$ with

$$
C_i=A[t]/(1+t+\cdots+t^{\ell_i-1})
$$

let $A_0$ be multiplication by $t$. For $B_0$ use the diagonal block which takes the last coefficient in the power basis to the first position. On an off-diagonal block assign the different arrows distinct input positions and add their outputs in the first target position.

The polynomials are pairwise comaximal. In a common quotient $t$ has both prime powers $t^{\ell_i},t^{\ell_j}$ equal to one, hence $t=1$ and both distinct primes vanish. The Chinese remainder projections split every invariant subbundle, including its quotient. On each block the powers of $t$ applied to the first vector give a basis. The last-coordinate functional precomposed with those powers gives a dual-space basis by triangularity after reversing order. Thus the diagonal block and powers generate every matrix unit on $C_i$ by projection and composition. The invariant pieces are exactly $W_i\otimes C_i$ for subbundles $W_i\subset V_i$. The off-diagonal blocks say exactly that the arrows preserve the $W_i$. The total rank determines all the subranks by inspecting the last differing digit. These operations preserve and reflect inclusions. Write $d$ for the ambient dimension and $0<a_0<a_1<a_2<d$ for the three total ranks.

## 3. A tensor square forces rigid integral coordinates

We need one finite graph of maps with relations between integer linear combinations of paths, independent of the ranks, coefficients and residue characteristics. Use a distinguished line $o$, a vertex $W$ of rank $N$ and a vertex $T$ of rank $N^2$. The following construction supplies any fixed number of prescribed permutations and diagonal subset projections on $W$. Their choices can vary with the data. We prove rigidity over an arbitrary local Artin $A$-algebra, allowing mixed characteristic.

Use a list of operators $P$ on $W$ consisting of the forward shift $S_+$, the backward shift $S_-$ and all the desired permutations and projections. Shifts have zeros at their ends. For each $P$ include two operators $P_1,P_2$ on $T$. Use maps

$$
e:o\to W,\quad f:W\to o,\quad
i_1,i_2,\delta:W\to T,\quad h:T\to o .
$$

Impose the following relations for every $P$ and every pair $P,Q$ in the list.

$$
P_1Q_2=Q_2P_1,\qquad P_j i_j=i_jP\quad(j=1,2),
\qquad i_1e=i_2e=\delta e,\qquad
\delta P=P_1P_2\delta .
$$

Also impose

$$
fe=1,\qquad fS_+=0,\qquad hi_1e=1,\qquad
h(S_+)_1=h(S_+)_2=0 .
$$

For our integral solution use the coordinate basis $v_0,\dots,v_{N-1}$ of $W$, $e(1)=v_0$, $T=W\otimes W$, and let $P_j$ act on the $j$th factor. Insert $W$ in the respective factor by $i_j$, using $v_0$ in the other. Set $\delta(v_i)=v_i\otimes v_i$ and use the first coordinate rows for $f,h$. All relations hold since the chosen matrices send each basis vector to a basis vector or to zero.

In a deformation, choose a generator of $o$ and write $v_i=S_+^i e(1)$ for $0\le i<N$. These vectors form a basis by reduction. The $N^2$ vectors

$$
t_{ij}=(S_+)_1^i(S_+)_2^j i_1e(1),\qquad 0\le i,j<N,
$$

likewise form a basis. In these frames $P_1$ acts on the first index by the matrix of $P$. Indeed commute it past $(S_+)_2^j$ and use $P_1i_1=i_1P$. The same proof works for $P_2$ using $i_2e=i_1e$. This identifies the two actions even before the matrix of the shift is known. Also $\delta(v_i)=t_{ii}$ by iteration. For a column $Pv_i=\sum_j a_jv_j$ the relation for $\delta P$ gives

$$
\sum_j a_j t_{jj}=\sum_{j,l} a_ja_l t_{jl}.
$$

Each $a_j$ is idempotent, hence equals its prescribed zero or one in a local ring. This works also for the last column of the forward shift. The frames determine $i_1,i_2,\delta$, and the last row equations determine $f,h$. Every matrix is now fixed. A change of the generator of $o$ rescales both frames by the same scalar.

These vertices are generated by $o$. Conversely a subrepresentation missing $o$ vanishes on both vertices because the rows $f S_-^i$ and $h(S_-)_1^i(S_-)_2^j$ extract every coordinate. This distinction will ensure that the degree equality case recovers precisely a freely chosen invariant subspace.

### Producing arbitrary integer matrices

Let $C$ be any integer matrix of size $d$ and allow padding to size $N$. Use one position, called a wire, for each of the $|C_{ij}|$ copies of the contribution from coordinate $j$ to coordinate $i$. Order the input positions in $d$ consecutive groups, one per column, and the output positions in $d$ consecutive groups, one per row. Include one unused position for each empty group and add unused positions to reach the same $N$ on each side. We may take $N$ arbitrarily large above these two requirements, assigning extra positions to the last group.

In either ordering let $F$ project onto the first positions of the groups and let $P$ permute the first $d$ standard vectors onto these positions in order. The matrix

$$
R_F=(1-(1-F)S_+)^{-1}FP
$$

repeats the first $d$ input coordinates on their groups and ignores the others. Indeed the defining recursion restarts at each first position and copies the preceding value elsewhere. The inverse exists because the shift with resets is strictly lower triangular. Using $S_-$ and $P^{-1}$ gives the transpose explicitly as $P^{-1}F(1-S_-(1-F))^{-1}$. Choose a permutation $J$ taking input wires to the corresponding output wires, matching the unused positions arbitrarily. Let $E_+,E_-$ be diagonal projections selecting the positive and negative output wires, with no unused positions selected. Then

$$
R_{\rm out}^{\,t}(E_+-E_-)J R_{\rm in}
$$

is $C$ padded by zeros. This formula uses a fixed number of projections, permutations and inverse variables. Every integer in an entry of $C$ is accounted for by repeated wires. Only the dimensions and the rigid choices depend on $C$.

Apply the formula twice on $W$ to $A_0,B_0$, whose matrices have integer entries by the power basis and the choice of equations. Take $N>2d$ sufficiently large. Treat all inverse variables by imposing both inverse identities, and all expressions as equations defining the output operators. For a rigid projection $J_0$ onto the final $N-d$ coordinates, use as our list of five operators

$$
A_1,\quad B_1,\quad J_0,\quad J_0 S_+J_0,\quad J_0 S_-J_0 ,
$$

where the first two are the computed matrices padded by zeros. The projection splits an invariant subbundle and the two shifts on the last block generate all matrix units there. Indeed one minus the forward shift times the backward shift on the block selects its first position. Thus this block is either absent or full on each fibre. At the three ranks in Section 2 it must be absent, including over nonreduced tests by local freeness of the summands.

Include one final vertex $Z'$ with an arrow $\pi:W\to Z'$ and five loops. For each operator $A$ in the list and its loop $A'$ require $\pi A=A'\pi$. For an invariant space $K$ let $M_K$ be the representation with $Z'=W/K$, $\pi$ the natural quotient, and the induced loops. All choices outside this vertex are the same. In particular $M_0$ uses the identity. The representations are generated by $o$.

The map $\pi$ stays surjective on deformations, so the only data left after fixing the frame are its invariant kernel. This gives a natural bijection between isomorphism classes of deformations of $M_K$ over local Artin rings and deformations of $K$ as invariant subspace. In particular $M_0$ is rigid. The universal quotients give actual families over $A$. In a common frame a morphism $M_K\to M_{K'}$ over such a ring is exactly a scalar $z$ satisfying

$$
zK\subset K'.
$$

Indeed the map on $o$ determines all others by generation, and conversely that scalar induces the required maps. A unit scalar gives a surjection at each vertex and exists exactly for an inclusion. Every subrepresentation of $M_0$ missing $o$ is zero except at $Z'$, by the return maps above. It is precisely the kernel of $M_0\to M_K$ for an invariant space $K$.

The list of operators requested on $W$ has fixed length. Every expression involved uses fixed equations, even though their chosen solutions depend on the input. In particular the lengths of the paths used to prove generation need never enter the defining equations.

## 4. From equations to a fixed poset

We will use diagrams on finite posets, with one map for each comparable pair, preserving identities and composition. Some maps are marked and required to be isomorphisms. We require the following generation property. A subdiagram preserved also by the inverses of the marked maps and containing the distinguished line is the whole diagram.

### Removing addition

Convert the system of Section 3 to relations $gf=h$ on arrows, allowing identities. Introduce intermediate arrows for products. Move negative terms across each equality and perform addition two terms at a time. For $a,b:U\to V$ use an extra vertex of dimension $2\dim U$ with arrows $i_j:U\to U\oplus U$ and $p_j:U\oplus U\to U$ for $j=1,2$. Impose $p_j i_j=1$ and $p_j i_k=0$ for $j\ne k$. Every zero arrow is represented by a composite through a vertex of dimension zero. The combined inclusions and projections are inverse by the dimension choice, also over local Artin rings since a square matrix with a left inverse is invertible. Impose $p_j\Delta=1$ and $r i_1=a,\ r i_2=b$. Then $r\Delta$ supplies $a+b$. Equality of two arrows is composition with an identity. The extra spaces and maps are determined up to canonical isomorphism given the original representation. The new vertices are generated by the inclusions, so generation is retained.

### Three levels

Make three vertices $x_0,x_1,x_2$ for each vertex $x$. For each arrow $a:x\to y$, including one identity at each vertex, make edges $a_{ij}:x_i\to y_j$ for $0\le i<j\le2$. Mark the identity edges as invertible. For each equation $ba=c$ make a triangle with edges $a_{01},b_{12},c_{02}$ and impose commutativity. Include also triangles for the two unit laws for every arrow, including identities. Identifying the three copies along the marked edges is consistent by the identity triangles. The two unit triangles give equality of the three copies of each arrow. We recover exactly the original system. This construction uses distinct edges even when their endpoints agree.

Let $P$ be the poset of all these vertices, edges and triangles ordered by face inclusion. A triangle has three distinct vertices and three distinct edges, by level. No identification merges two faces of a single triangle. Its lower interval is therefore the usual nonempty face poset of a triangle. Assign to a cell the space of its last vertex, meaning the vertex of largest level. For each face inclusion use the map between the two last vertices in the larger cell, or the identity if they agree. These maps compose by commutativity. Mark all inclusions from the last vertex to its cell and the inclusions from the initial vertex to an identity edge.

Conversely, in a diagram on $P$ identify each cell with its last vertex via the marked map. The other endpoint of an edge supplies its arrow. In particular, for an identity edge both endpoint inclusions are marked, so the recovered arrow is invertible. In a triangle with vertices $x_0,y_1,z_2$ the two edges ending at $z_2$ map by the identity into the triangle after identification. The remaining edge maps by $b_{12}$, as follows by composing from $y_1$. Composing from $x_0$ gives precisely $b_{12}a_{01}=c_{02}$. Thus no additional arrows are free. A subdiagram preserved by marked inverses corresponds to subspaces at the original vertices preserved by the original arrows. The generation property follows, using $o_0$ for the distinguished line.

All identifications above are functorial up to isomorphism, use finite diagrams independent of the dimension choices, and work over arbitrary local Artin test rings. Marked maps remain invertible under any deformation. In particular the point separation and deformation conclusions of Section 3 hold for the diagrams on $P$ even when taking deformations in the category of all diagrams.

## 5. Boolean diagrams and a rank estimate

Write $\mathcal K$ for the poset of nonempty chains in $P$, ordered by inclusion. Its elements have sizes one, two or three and will be called vertices, edges and triangles in this section. It is an order-convex subset of the Boolean lattice on the elements of $P$. Pull back a diagram along the maximum map $\sigma\mapsto\max\sigma$. Thus for a chain $\sigma$ the inclusion of the singleton $\{\max\sigma\}$ into $\sigma$ gives an isomorphism.

This step is reversible on deformations. Identify each chain with its maximum by that isomorphism. From the edge $\{x,y\}$ recover the arrow $x\to y$ when $x<y$ in $P$. Composing into $\{x,y,z\}$ from each vertex for $x<y<z$ forces the maps on its faces and exactly the composition law for this triple, just as in Section 4. In particular marked comparisons of $P$ can be recognized on these edges.

### Morphisms and subobjects

Each change of diagram so far preserves and reflects all morphisms between the objects under consideration, also over local Artin rings. In the addition step commuting with the inclusions forces the direct sum of the old maps on the extra vertex. All composites commute automatically. In the remaining steps the isomorphisms to chosen copies or last vertices force the maps on those copies, and commutation on the remaining edges is exactly the original requirement. In particular all steps preserve vertexwise surjections and their kernels. For subdiagrams the same reverse procedure works provided the identifications restrict to isomorphisms, including the inverses of the marked arrows. At an addition vertex the projections and inclusions then force exactly the direct sum of the two subspaces.

### Weights on chains

First give each triangle weight $-2$ and each edge weight $-4$. Assign positive contributions to the singleton weights as follows.

* For each triangle add two to its last vertex.
* For each edge $x<y$ unmarked in $P$, add four to $y$.
* For each marked edge add two to each endpoint.
* Add one to the distinguished vertex $o_0$.

Call the resulting singleton weights $t_x$, allowing zero. The total weight times dimension, summed over all chains, is one by cancellation on the indicated isomorphisms.

For a subdiagram, pair each negative contribution of two with its positive counterpart at a singleton. Each pair gives a nonpositive sum. Indeed the indicated map from the singleton to the chain is an isomorphism on the full spaces. If the weighted sum of subdimensions is positive, integrality forces the distinguished line to be present and every paired dimension to agree. The subspaces on chains are then identified with their last vertices. Subspaces at vertices respect all arrows of $P$ and the inverses of its marked maps, since both endpoints of each marked edge give equalities. Generation implies fullness. Thus every proper subdiagram has weighted sum at most zero. Moreover every pair has even contribution. Equality at zero therefore requires absence of the distinguished line and equality in every pair. Equivalently we have a subrepresentation of the original system missing $o$, pulled through the steps above.

### Making the weights affine on a Boolean lattice

The surface construction will allow only weights of the form $\theta_I=\theta_*+\sum_{i\in I}u_i$. We enlarge the lattice by a fixed finite number of coordinates. Choose an integer $l$ so large that

$$
4l+2-2\deg(x)\ge t_x+2
$$

for every singleton, where $\deg(x)$ counts incident edges of $\mathcal K$. On the original coordinates use the weight $6l+4-(2l+2)|I|$, giving $4l+2,2l,-2$ on the three sizes.

For each edge $e=\{x,y\}$ introduce a fresh coordinate $k_e$ of coefficient $-(4l+4)$. Add copies of $\{x\},\{y\},e$ with $k_e$ adjoined, copying their diagram and using identity vertical arrows. The weights in the copy are $-2,-2,-2l-4$. This changes the effective edge weight to $-4$ and lowers the singleton weights by twice their degrees. For each singleton add one more private coordinate and just the copy of that singleton with identity vertical arrow. Choose the coefficient so that the copy has weight $t_x-(4l+2-2\deg(x))\le -2$. The effective weights are now precisely those above.

The enlarged set of indices is order-convex. An interval ending at a copy and starting at an original index lies entirely in the original downset of that cell and its copy. Indices with distinct private coordinates are incomparable. Extend the diagram by zero everywhere else in the full Boolean lattice. Order-convexity ensures functoriality. No new deformation parameters occur. Zero spaces stay zero and each vertical isomorphism persists, forcing the copied maps by commutativity. This gives one fixed number $m$ of Boolean coordinates and fixed integral affine weights. Neither depends on the input. Morphisms and vertexwise surjections are preserved and reflected as before via the identity vertical maps.

For any subdiagram the dimensions on a copy dominate those below it, and every copy weight is strictly negative. Hence its weighted sum is bounded above by that on the original chains with the effective weights. If the original part is full then so are all copies. We conclude, for every diagram $V$ constructed above,

$$
\sum_I\theta_I\dim V_I=1,\qquad
\sum_I\theta_I\dim W_I\le0\quad\text{for every proper subdiagram }W_\bullet.
$$

Equality at zero for a proper subdiagram requires equality also in every comparison with a copy, since all copy weights are negative. Thus the equality subdiagrams of $M_0$ are exactly the kernels of $M_0\to M_K$ from Section 3 transported through the diagram construction.

### Arbitrary subspaces

For arbitrary subspaces $W_I\subseteq V_I$ and each cover arrow $I\to J$ put

$$
\delta_{IJ}=\dim((f_{IJ}(W_I)+W_J)/W_J),\qquad
\Delta=\sum_{I\to J}\delta_{IJ}.
$$

Generate a subdiagram $\widehat W$ by taking at each vertex the sum of the images from all smaller or equal vertices. On one directed path the image of the initial subspace modulo the final subspace has dimension at most the sum of the arrow discrepancies along the path. This follows by induction since postcomposition cannot increase the dimension of an error space. There is just one composite for each comparable pair. Thus $\dim\widehat W_I-\dim W_I\le 2^m\Delta$. For a proper collection of subspaces, meaning at least one is proper, we obtain

$$
\sum_I\theta_I\dim W_I\le B\Delta,\qquad
B=1+2^m\sum_I|\theta_I|.
$$

Indeed when $\Delta=0$ we have a proper subdiagram. Otherwise the generated subdiagram has weighted sum at most one, and $1\le\Delta$. This estimate is independent of every vertex dimension.

## 6. A fixed surface for a Boolean diagram

In this section we work on geometric fibres over $\Omega$. A Boolean diagram consists of spaces $V_I$ indexed by subsets of $\{1,\ldots,m\}$ and maps $f_{IJ}$ along arrows $I\to J=I\cup\{i\}$, with every square commuting. Take $m\ge2$, adding unused coordinates if necessary. The number of axes and the integer weights

$$
\theta_I=\theta_*+\sum_{i\in I}u_i
$$

are fixed. All ranks may vary. We give the geometric construction and a uniform slope estimate.

### The line bundles and the cuts

Let $T$ be the blowup of the plane at three distinct points. Write $P$ for the pullback of a line and $E_i$ for the exceptional curves. Put

$$
L=\mathcal O_T(E_1-E_2-E_3),\qquad A=tP-2E_1-E_2-E_3,
$$

where $t$ is large enough that $A$ is ample, by relative ampleness of the negative weighted exceptional divisor. Then $A\cdot c_1(L)=0$. Neither $L$ nor its inverse has sections. Indeed any effective divisor of zero $P$-degree is supported on the exceptional curves. Serre duality gives vanishing of both second cohomology groups, since $K_T\pm c_1(L)$ have negative $P$-degree. As $T$ is rational, $\chi(\mathcal O_T)=1$ and the higher cohomology of $\mathcal O_T$ vanishes. Using $c_1(L)^2=-3$ and $K_T\cdot c_1(L)=1$, Riemann–Roch gives $\chi(L)=-1$ and $\chi(L^{-1})=0$. Thus $L$ has just one cohomology group of dimension one, in degree one, and $L^{-1}$ is acyclic.

On $X=T^m$ take $A_X=\sum_i\operatorname{pr}_i^* A$ and set $L_I=\bigotimes_{i\in I}\operatorname{pr}_i^*L$. Künneth gives

$$
\operatorname{Ext}^k_X(L_I,L_J)=
\begin{cases}
\Omega & I\subseteq J,\ k=|J|-|I|,\\
0 & \text{otherwise}.
\end{cases}
$$

Cut successively by smooth connected divisors of sufficiently large degrees in the indicated ample class to reach a smooth projective surface $S$. Denote the restricted class by $C=A_X|_S$, and continue to write $L_I$ for restrictions. At every cut $Y\subset Z$ down to and including the surface, the groups $H^j(Z,L_I^\vee\otimes L_J(-Y))$ vanish for $j\le2$, by Serre duality and Serre vanishing since $\dim Z\ge3$. Choose the degrees in succession for this finite list and apply Bertini. Thus restriction preserves Hom and $\operatorname{Ext}^1$ and injects $\operatorname{Ext}^2$. One further large degree $b$ with $bC$ very ample can be fixed so that restriction from $S$ to any smooth connected $\Gamma\in|bC|$ preserves Hom and injects $\operatorname{Ext}^1$ for these pairs, using the same argument with $j\le1$.

Put $B_i=c_1(L_{\{i\}})|_S$. On $S$ we have $B_i\cdot C=0$ and $B_i\cdot B_j=0$ for $i\ne j$, while $B_i^2=-\lambda$ for a common positive integer $\lambda$. Indeed the surface class on $X$ is a positive multiple of $A_X^{2m-2}$, so a mixed pairing includes the factor $A\cdot c_1(L)=0$, and the diagonal includes $c_1(L)^2=-3$ with a common positive coefficient. Choose a fixed ample integral class

$$
D=t'C-\sum_i u_i B_i
$$

by taking $t'$ large. For any positive integer $M$, the polarization $H=MC+D$ then satisfies

$$
\deg_H L_I=\lambda(\theta_I-\theta_*).
$$

Indeed $B_i\cdot D=\lambda u_i$ and $B_i\cdot C=0$. The constant shift is common to all factors. The freedom in $M$ will permit a single stability estimate independent of the ranks.

### From diagrams to vector bundles

Write $\mathcal B$ for the Boolean lattice of subsets of $\{1,\ldots,m\}$, with arrows adding a single element and all squares commuting. Use its incidence algebra $\Lambda$ with basis $e_{IJ}$ for $I\subseteq J$, multiplying $e_{IJ}e_{JK}=e_{IK}$ and setting noncomposable products to zero. A diagram is a right $\Lambda$-module $V$, with $V_I=V e_{II}$. Denote the simple supported at $I$ by $D_I$.

Choose a nonsplit extension on $T$

$$
0\longrightarrow L\overset{\iota}{\longrightarrow} Q\longrightarrow\mathcal O_T\longrightarrow0.
$$

On $X=T^m$ let $Q_I$ be the external product with $L$ in the factors indexed by $I$ and $Q$ in the others. On $\mathcal P_X=\bigoplus_I Q_I$ let $e_{IJ}$ act from $Q_J$ to $Q_I$ by $\iota$ in the changed coordinates and the identity elsewhere, acting as zero on the remaining summands. This makes $\mathcal P_X$ a left $\Lambda$-bundle. Define

$$
\Phi_X(V)=V\otimes_{\Lambda}\mathcal P_X,\qquad
\mathcal P=\mathcal P_X|_S,\qquad \Phi(V)=V\otimes_{\Lambda}\mathcal P.
$$

These functors are exact. Indeed, for a single factor the left module is the inclusion $L\hookrightarrow Q$. Locally on $T$ it splits as the sum of the identity arrow on a free rank-one module and the inclusion of zero into a free rank-one module. These are the two indecomposable projectives extended from the ground field. External products of the projectives give projectives for the tensor product algebra $\Lambda$. The same local descriptions hold on restriction to $S$. In particular, the construction takes families of diagrams with locally free vertex spaces to families of bundles and commutes with arbitrary base change. It sends $e_{II}\Lambda$ to $Q_I$ and $D_I$ to $L_I$ on $X$, and likewise on $S$ after restriction. For the latter assertion use $Q/L=\mathcal O_T$ on each coordinate outside $I$. The nonsplit two-vertex diagram on an edge $I\to I\cup\{j\}$ gives the displayed extension in factor $j$ tensored with the unchanged line bundles. Its class is nonzero on $X$ by Künneth and remains nonzero on $S$ by the choice of cuts. For arbitrary vertex spaces the class is this generator tensored with the arrow matrix, by reducing the matrix to identity and zero blocks in suitable bases.

The cohomology of $L$ and $L^{-1}$ and the nonzero connecting map $\operatorname{Hom}(L,L)\to\operatorname{Ext}^1(\mathcal O_T,L)$ give

$$
\operatorname{Hom}_X(Q_I,L_J)=
\begin{cases}
\Omega & I=J,\\
0 & I\ne J,
\end{cases}
\qquad
\operatorname{Ext}^k_X(Q_I,L_J)=0\quad(k>0).
$$

Indeed, on one factor $\operatorname{Hom}(Q,\mathcal O_T)$ and $\operatorname{Hom}(L,L)$ are one-dimensional. All other Ext groups, including the other Hom groups for these sources and targets, vanish. Künneth gives the formula. The assertions in degrees zero and one hold on $S$ too. For the negative-twist vanishings in the cuts, $Q_I^\vee\otimes L_J$ has a filtration with factors $L_K^\vee\otimes L_J$, so the same finite list of vanishings suffices.

Consequently, for every finite-dimensional diagram the following adjunction map is an isomorphism and the displayed extension group vanishes

$$
V\overset{\sim}{\longrightarrow}\operatorname{Hom}_S(\mathcal P,\Phi(V)),
\qquad
\operatorname{Ext}^1_S(\mathcal P,\Phi(V))=0.
$$

Here the map sends $v$ to $u\mapsto v\otimes u$, and the right action on the Hom space is by precomposition. For $D_I$ its nonzero component is the natural quotient $Q_I|_S\to L_I|_S$. The general statement follows by induction on a composition series using exactness and the long exact sequence. In particular $\Phi$ is fully faithful by adjunction.

### The surface over the arithmetic base

Sections 6 and 7 first describe the geometric fibres. The choices below are made once for the fixed Boolean lattice and weights. Use the blowup at the three coordinate points over $\mathbb Q$ and take smooth cuts over $\mathbb Q$ by density. The extension defining $Q$ can be chosen rationally by cohomology under field extension. The complex surface is simply connected since the blowup and its products are simply connected and the homotopy Lefschetz hyperplane theorem preserves the fundamental group at every cut down to dimension two.

Spread the product, cuts, extension and polarizations over $\mathbb Z[1/N_0]$. Smoothness of all fibres of all cuts, very ampleness of the required multiples, ampleness of $D$ and nonvanishing of the extension class persist after excluding finitely many primes by openness, properness and cohomology and base change. More explicitly the extension line is locally free after shrinking and the chosen generic class is a basis after shrinking further. Include the finite lists of negative-twist vanishings of Section 6 by upper semicontinuity, including those on the surface for the chosen $b$. The restriction isomorphism on constants ensures geometric connectedness. The intersection numbers are unchanged by the product computation. Thus the same integer $M$ works throughout. General curves for Section 7 are only needed over algebraically closed fields. Increase the bound in the primorial defining $N_0$ to include all the excluded primes and five.

This choice precedes the input to Theorem 1. There is no circular dependence since the relations in Sections 3–5 and the number of operators to be supplied there are fixed. The functor $\Phi$ is defined over $A$ by the same extension and locally projective tensor construction. In particular it sends each family of diagrams to bundles compatibly with base change.

### The inverse on mixed-characteristic deformations

Let $D'$ be a local Artin $A$-algebra with residue field $\kappa$, and put $S'=S\times_U\operatorname{Spec}D'$. The adjunction and vanishing on the fibre over $\kappa$ hold by extension to an algebraic closure and faithful flatness. For a flat deformation $\mathcal E$ over $S'$ of a bundle $\Phi(V)$ on that fibre put

$$
N=\operatorname{Hom}_{S'}(\mathcal P_{D'},\mathcal E).
$$

This is a right module over the incidence algebra with coefficients in $D'$, free as a $D'$-module, with reduction $V$. To see this, induct on length. For a small extension $D'\to D''$ with kernel $J$ annihilated by the maximal ideal, flatness gives kernel $J\otimes_\kappa\Phi(V)$ in the restriction to $D''$. Applying Hom from $\mathcal P_{D'}$ gives an exact sequence

$$
0\longrightarrow J\otimes_\kappa V\longrightarrow N\longrightarrow N''\longrightarrow0
$$

by the vanishing of $H^1(S_\kappa,\mathcal P_\kappa^\vee\otimes\Phi(V))$ on the fibre. The left map sends $j\otimes v$ to $j$ times any lift of $v$. Lifts of a basis generate by induction and the sequence. Equality of lengths makes them a free basis, and reduction recovers $N''$. The evaluation

$$
N\otimes_{\Lambda_{D'}}\mathcal P_{D'}\longrightarrow\mathcal E
$$

is an isomorphism on the residue fibre, hence surjective with zero kernel by Nakayama and flatness of the target. Conversely for any deformation of $V$ with free vertex modules, the unit of adjunction into Hom from $\mathcal P_{D'}$ after applying $\Phi$ is an isomorphism between free modules by reduction and the preceding argument. The functors are thus inverse on these families and their morphisms. This also gives compatibility with base change by evaluation and the unit. No coefficient field in $D'$ was assumed.

## 7. Uniform slope stability in all dimensions of the diagram

We use the exact realization $\Phi$ of Boolean diagrams by bundles on $S$. The features needed here are that the simple at $I$ goes to $L_I$, and for an arrow $I\to J$ the corresponding two-vertex representation gives an extension of $L_I\otimes V_I$ by $L_J\otimes V_J$ with class a fixed nonzero element of $\operatorname{Ext}^1(L_I,L_J)$ tensored with $f_{IJ}$.

Suppose the diagrams satisfy $\sum_I\theta_I\dim V_I=1$ and, for all collections of subspaces $W_I\subseteq V_I$ with at least one proper inclusion,

$$
\sum_I\theta_I\dim W_I \le
B\sum_{I\to J}\dim\big((f_{IJ}(W_I)+W_J)/W_J\big)
$$

for one fixed $B\ge0$. We prove that all the realized bundles are slope-stable for a common $M$.

### Filtrations and degree losses

Let $F\subset\Phi(V)$ be a coherent subsheaf of strictly positive rank less than that of $\Phi(V)$. Choose any order of the vertices with larger subsets listed first whenever comparable. Each initial segment is upward closed and determines a subdiagram with the full spaces there and zero elsewhere. Its image under $\Phi$ is a subbundle with bundle quotient. This gives a filtration whose successive terms in the associated graded are $L_I\otimes V_I$. Intersect $F$ with the filtration. Its successive quotients are of the form $L_I\otimes U_I$, with $U_I$ a torsion-free subsheaf of the trivial bundle with fibre $V_I$. Set $r_I=\operatorname{rk} U_I$. The divisor class $-c_1(U_I)$ is effective or zero, by taking a nonzero coordinate of the determinant inclusion off a finite set and extending across that set on the smooth surface. In particular

$$
d_I=-bC\cdot c_1(U_I)\ge0,\qquad
d=\sum_I d_I=-bC\cdot c_1(F).
$$

The total $d$ is independent of the order. The formula for the degrees and the ampleness of $D$ give

$$
\deg_H F+\lambda\theta_*\operatorname{rk}F
\le \lambda\sum_I\theta_I r_I-\frac M b\,d.
$$

Restrict to a general smooth $\Gamma\in|bC|$. This may depend on $F$, but $b$ was fixed beforehand. The filtration intersections and all the induced injections restrict correctly for every order at once. Indeed there are finitely many relevant exact sequences, and one avoids the associated points of all their cokernels when choosing the defining section, so that multiplication by the section on each cokernel is injective. One also avoids the finite sets where torsion-free sheaves in these sequences fail to be locally free. In particular each restricted $U_I$ has degree $-d_I$. Below we suppress the restriction symbol.

For a rank-$r$ subsheaf $U\subset V\otimes\mathcal O_\Gamma$ of degree $-e$, the space of constant sections in $U$ has dimension at least $r-e$. The smallest constant space containing $U$ has dimension at most $r+e$. To see this, saturate $U$ to a subbundle of degree $-e'$ with $0\le e'\le e$. Its dual and its quotient in the trivial bundle are globally generated of degree $e'$. For a globally generated bundle of rank $h$ and degree $e'$ on a smooth connected curve, $h^0\le h+e'$ by choosing $h$ generically independent sections and taking the torsion cokernel. Applying this to the dual bounds the dimension of the constant span, which is the rank of the restriction map on constant linear forms. Applying it to the quotient gives at least $r-e'$ constant sections of the saturation. At most $e-e'$ are lost on passing back to $U$.

### The cost of changing order

Fix one reference order. For each order take the subspaces $W_I\subseteq V_I$ obtained by evaluating the corresponding $U_I$ at a common general geometric point of $\Gamma$, so $\dim W_I=r_I$. We compare the subspaces on swapping adjacent incomparable vertices $I,J$. In the quotient by the filtration portion preceding this pair the two-step piece is the direct sum $L_I\otimes V_I\oplus L_J\otimes V_J$, since the diagram on this pair is a direct sum. Inside it the induced sheaf from $F$ is the same for both orders. The two possible subsheaves at $I$ after untwisting are the intersection $U_I^-$ with that summand and the projection $U_I^+$ onto it. Thus $U_I^-\subseteq U_I^+$, and likewise for $J$.

Projection and choice of a lift give the canonical map

$$
L_I\otimes U_I^+ \longrightarrow
L_J\otimes((V_J\otimes\mathcal O_\Gamma)/U_J^-)
$$

with kernel $L_I\otimes U_I^-$. Write $d_I^+,d_J^-$ for the losses in the order giving these two terms. Take the constant sections in $U_I^+$ and project the target modulo the constant span of $U_J^-$. The resulting map is zero by the Hom vanishing between the distinct lines on $\Gamma$. Thus the generic rank of the displayed map is at most $d_I^++d_J^-\le d$. Indeed the constant source has codimension at most $d_I^+$ in the generic fibre, and the target discarded in the projection has generic rank at most $d_J^-$. Interchanging the letters yields the same bound for the change at $J$. The fibres at the general point therefore change by nested inclusions of codimension at most $d$.

Any arrow $I\to J$ can be made consecutive, with $J$ first, in some order. For instance list all strict supersets of $I$ other than $J$ first in an admissible order, then $J,I$, then the rest. Any two orders are connected by at most $N^2$ adjacent incomparable swaps for $N=2^m$, by moving successively the next desired vertex to the front of the remaining list.

### The contribution of an arrow

In the consecutive order just chosen, the two-step piece on $\Gamma$ is the extension for $f_{IJ}$ with nonzero scalar class, by injectivity of restriction on $\operatorname{Ext}^1$. The subsheaf induced by $F$ projects onto $L_I\otimes U_I$ with kernel $L_J\otimes U_J$. Let $P_I\subseteq W_I$ be the constants in $U_I$ and $R_J\supseteq W_J$ the constant span of $U_J$. Pull the extension back to $L_I\otimes P_I$ and push it out modulo $L_J\otimes R_J$. The subsheaf just described gives a splitting, since its local lifts agree modulo the kernel. The resulting class is the same nonzero scalar class tensored with the map $P_I\to V_J/R_J$ induced by $f_{IJ}$. Hence $f_{IJ}(P_I)\subseteq R_J$ and

$$
\dim\big((f_{IJ}(W_I)+W_J)/W_J\big)\le d_I+d_J\le d.
$$

A swap alters this dimension by at most $2d$, since the source and target subspaces each change by a nested inclusion of codimension at most $d$. Consequently in the one reference order every arrow contributes at most $(1+2N^2)d$. With $a$ arrows in the full lattice, the assumed inequality now gives $\sum_I\theta_I r_I\le Ba(1+2N^2)d$ for this order. At least one $W_I$ is proper by the smaller rank of $F$.

Choose $M>b\lambda Ba(1+2N^2)$. Then $\deg_H F+\lambda\theta_*\operatorname{rk}F\le0$ by the degree estimate. In comparison $\deg_H\Phi(V)+\lambda\theta_*\operatorname{rk}\Phi(V)=\lambda>0$. This proves strict slope stability for every diagram in the family, with the same surface and polarization throughout.

## 8. From deformations to full arithmetic components

Each of $B,X,Y$ carries an actual family of diagrams with one dimension vector. Distinct geometric points in a fibre give nonisomorphic diagrams. By Sections 2–5 the family identifies local Artin deformations of a point over $U$ with isomorphism classes of deformations of its diagram. Applying $\Phi$ gives slope-stable bundles with the same deformation property by Sections 6–7. Their Hilbert polynomial is fixed by the dimension vector since the classes on fibres are sums of classes of the relatively defined lines with their indicated multiplicities, and each line has constant Hilbert polynomial over the connected base. These families give morphisms to the corresponding projective moduli schemes of Gieseker-semistable sheaves. They land in the stable open loci by slope stability and are injective on geometric points by full faithfulness.

We use [Langer, Theorem 0.2 and the discussion following it](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p04.pdf#page=3). The base ring is Nagata, the morphism projective with geometrically connected fibres, and $H$ relatively ample. One may take a very ample multiple without changing stability. On the stable locus the framed Quot presentation is a principal projective linear group bundle in the flat topology. We only need this stable presentation under base change.

Here are details for the local rings. The base is Jacobson with finite residue fields at closed points. All schemes here are of finite type over this base. For a closed point of a source and its image the finite residue extension is trivial by geometric injectivity and perfectness of finite fields. On a local Artin test with the same residue field, the torsor for the framed presentation admits a section. On the residue field the given bundle with a frame of sections of a sufficiently positive twist supplies a section, and the torsor is smooth so the section lifts. Two lifts differ by a projective change of frame, lifting to a linear one since the test ring is local. Conversely every flat deformation admits a frame for this twist by vanishing and base change. Flat deformations of a bundle remain locally free by lifting bases and using flatness to kill the kernel. The choice of identification on the residue fibre causes no ambiguity for isomorphism classes since the automorphisms are scalars and lift. Thus maps into the stable moduli scheme centered at the given point classify exactly these deformations.

Consequently the maps on completed local rings are isomorphisms, by testing all local Artin $A$-algebras with the given residue identification. For clarity, each morphism is proper by projectivity of the source over $U$ and separatedness of the target. It is quasi-finite by geometric injectivity, hence finite. At each closed image point the completion of the finite direct image algebra is the completed local ring of the unique point above it. Thus the map from the target structure sheaf to this algebra is an isomorphism near each such point by faithful flatness of completion and coherence. These neighbourhoods cover the closed image, since its nonempty closed subsets have closed points. Finiteness then shows that the morphism is an open and closed immersion.

The same comparison shows that $G_0=\Phi(M_0)$ is slope-stable and rigid on every geometric fibre. Indeed the kernel of the identity quotient has rank zero, so no first-order deformation remains after fixing the frame.

## 9. The equality case and the entire Quot scheme

Use $G_0=\Phi(M_0)$, denoting also by $M_K$ its diagram after Sections 4 and 5. For $\dim K=t$ the bundle $\Phi(M_K)$ has a Hilbert polynomial $P_t$ depending only on $t$. Indeed the dimension vector is a fixed vector minus $t$ times a fixed nonnegative vector $\rho$. Before the diagram construction only the dimension of $Z'$ changes. Each new vertex is a copy, a direct sum or zero. Some copy of $Z'$ remains, so $w=\sum_I\rho_I>0$. The class of the bundle is the sum of the classes of the lines with their respective multiplicities. Define $P_t$ by this sum of Hilbert polynomials even for ranks with no invariant subspace. Each vector of multiplicities is nonnegative for $0\le t\le d$ since $N>d$. Take $P_B,P_X,P_Y$ to be $P_{a_0},P_{a_1},P_{a_2}$, respectively. The natural quotient from $G_0$ has kernel of rank $wt$ and weighted degree zero, where we write

$$
\partial F=\deg_H F+\lambda\theta_*\operatorname{rk} F .
$$

Indeed $\partial G_0=\partial\Phi(M_K)=\lambda$. Every subsheaf of intermediate rank has $\partial F\le0$ by Section 7. This proves maximal degree and gives the slope formula $-\lambda\theta_*+\lambda/\operatorname{rk}$ for all four bundles. As $N$ increases the coordinate vertex $W$ alone forces their ranks to infinity. The fixed surface and all constants of Section 7 are unchanged.

We show that these are **all** quotients of polynomial $P_t$ for $t=a_0,a_1,a_2$. Work first at a geometric point and let $F\subset G_0$ be the kernel of any such quotient. Rank and $H$-degree are determined by the two highest coefficients of the Hilbert polynomial by Riemann–Roch on a smooth surface. Thus $\operatorname{rk}F=wt$ and $\partial F=0$. The strict choice of $M$ in Section 7 forces the total loss $d$ of that section to vanish. Each graded subsheaf $U_I\subset V_I\otimes\mathcal O_S$ is therefore a constant subspace $W_I$ off a finite set. In detail, the nonzero coordinate of the determinant inclusion has an effective zero divisor of $C$-degree zero, hence no zeros. It trivializes the determinant. All Plücker coordinates are then constant regular functions, and the inclusion has full rank wherever $U_I$ is locally free. This proves the assertion, with the zero rank case automatic.

The subspaces $W_I$ form a subdiagram by the arrow estimate at $d=0$ and their weighted sum is zero by the degree formula. The equality analysis of Section 5 identifies this subdiagram with the kernel diagram of $M_0\to M_K$ for an invariant subspace $K$. Comparing ranks gives $\dim K=t$.

There is no freedom to move the filtration inside $G_0$. In fact the composite

$$
F\longrightarrow G_0\longrightarrow\Phi(M_K)
$$

is filtered with zero associated graded, by the definition of the $W_I$ and exactness on diagrams. Induct on the filtration steps of $F$. If the preceding step maps to zero, the next graded piece maps to the preceding portion of the target filtration. Such a map vanishes since its source is a sum of copies of $L_I$ off a finite set, whereas every earlier target factor is a sum of copies of a different $L_J$. A map between these lines off finitely many points extends by normality and is zero by Section 6. The target is torsion-free, so vanishing on that open suffices. This proves the induction. Thus $F$ lies in the indicated bundle kernel. Their Hilbert polynomials agree. A nonzero coherent cokernel would have positive Hilbert polynomial for large twists, so they coincide. In particular no torsion quotient or point modification was discarded.

### Deformations and flags

Each of $B,X,Y$ maps to its Quot scheme by the universal family, bijectively on geometric points by the preceding argument and the uniqueness of $K$. Over a local Artin base any deformation of a quotient has target a deformation of the target bundle. By Sections 3–6 it is isomorphic to the bundle from a unique deformed invariant space. The map from $G_0$ is a scalar times the canonical quotient, since its source corresponds to $M_0$. The scalar must be a unit by reduction and is absorbed by an automorphism of the target. Conversely every such invariant space gives that quotient. This is a natural identification on local Artin tests. The finite morphism and completion argument of Section 8 now gives isomorphisms onto the entire Quot schemes. As there, the residue fields at closed points agree since they are finite and the geometric fibres contain only one point.

Over the product the flag condition is the vanishing of the map from the first kernel to the second quotient. On local Artin tests it says precisely that a map of the two targets compatible with the maps from $G_0$ exists. By Section 3 this is the scalar $1$ condition, or $K\subset L$. Thus each flag subscheme equals the corresponding incidence from Section 2. Here equality on all local Artin tests at closed points suffices for equality of closed subschemes, by testing the successive maximal-ideal thickenings inside each subscheme and using the Krull intersection theorem.

### The determinantal scheme

On the product for any two of the three moduli loci, in order, take the universal bundles supplied by the two quotients. Locally the derived direct image of $E^\vee\otimes F$ from the product with $S$ is represented by a complex of finite free modules starting in degree zero, compatible with derived base change. This is the standard cohomology and base change complex for a projective flat family and a vector bundle. Equivalently use perfection for smooth proper projection and split off any negative terms locally by fibrewise vanishing. The determinantal locus uses the maximal minors of the first differential, of size the rank of its source, and is unchanged by invertible row and column operations or adjoining contractible summands. Trivializing any parameter line twists gives the same ideals.

At a geometric point the kernel has dimension zero or one by the scalar formula. In the former case the ideal is the unit ideal. In the latter case an invertible minor splits off an identity block leaving a single column, possibly with zero rows. The determinantal ideal is generated by the remaining entries. On a local Artin test these entries vanish exactly when the kernel contains a vector nonzero modulo the maximal ideal. By base change this means that some morphism of bundles reduces to a nonzero map. Under full faithfulness and Section 3 its scalar must be a unit, so the condition is exactly $K\subset L$. Therefore this determinantal scheme, with all its nilpotents, is again the prescribed incidence. In particular one must distinguish a map with nonzero reduction from a nonzero map killed by the maximal ideal.

### Relative flags

Consequently the entire two-step flags recover the three inclusions of Section 2. In a chain of three quotients the intermediate maps are unique because the maps from $G_0$ are surjective. Thus the whole three-step flag is the fibre product of the two consecutive flags over the middle Quot scheme. This gives $R$ with its specified map to $B$.

On any test scheme over $B$ a quotient of the pulled-back universal bundle $\mathcal G$ is exactly the second step of a flag starting at $G_0$ with prescribed first step. The corresponding statement holds for longer flags. This proves the relative assertions, without assuming any flatness of $X,Y,R$ over $B$. The determinantal complexes and their minors commute with base change as well. The relative product over $B$ is closed in the absolute product and already contains $R$ scheme-theoretically. For the degree assertion, if a source bundle has $\partial=\lambda$ then any quotient target in the construction also has $\partial=\lambda$. Its kernel has $\partial=0$, maximal by Section 7 applied to the source. This includes quotients of the intermediate sources and proves Theorem 1. $\square$

## 10. A projective morphism whose sections detect integer solutions

Work henceforth over $\mathbb Q$ or a field of characteristic zero. Return to $B=E\times\mathbf P^1_s$ and the parameter line $C=\mathbf P^1_e$. By the [Davis–Putnam–Robinson–Matiyasevich theorem](https://math.mit.edu/~poonen/papers/aws2003.pdf), take an integer polynomial $f(n,m_1,\ldots,m_l)$ as in Theorem B. The integer convention follows from coding signs and using four squares for nonnegativity. Put $r=l+2$.

### Encoding a polynomial condition by tangent directions

Let $L=C\times B$. Start with the trivial family with fibre $E^r$ over $L$. Think of the first factor $E$ of $B$ as the domain and $E^r$ as the possible values of a map. Choose a local parameter $t$ at $O$ and use the same parameter $z_j$ on the $j$th output copy of $E$ for $0\le j<r$. In the product of domain and outputs blow up their common origin,

$$
Z=\operatorname{Bl}_{(O,O^r)}(E\times E^r).
$$

Denote its exceptional divisor by $D_0=\mathbf P^r$, and the strict transform of $\{O\}\times E^r$ by $A_0$. The affine chart in $D_0$ with nonzero domain direction has coordinates

$$
x_j=z_j/t,\qquad 0\le j<r .
$$

It is precisely $D_0\setminus A_0$. A graph through the origin has lifted point on this chart given by its derivatives. This follows by dividing each output parameter by the domain parameter, which generates the pullback of the ideal of the origin.

In $C\times D_0$ take the reduced closure $W$ of the following locus on the finite parameter chart and the affine direction chart. Write $x=(x_0,\ldots,x_l,z)$, where $z$ denotes the last direction coordinate here.
$$
x_0=e,\qquad
(2z-1)\big(1+f(x_0,\ldots,x_l)^2\big)=1 .
\tag{10.1}
$$
On the affine direction chart this locus is already closed even over the whole parameter line, since $x_0=e$ in homogeneous parameter coordinates forbids $e=\infty$. It is smooth there. Indeed $1+f^2$ must be invertible and the two remaining coordinates $e,z$ are then uniquely determined. It is the graph over the open $1+f^2\ne0$ of affine $(l+1)$-space.

The extra coordinate is useful for two reasons. First the centre is smooth throughout the chart regardless of the singularities of the original polynomial. Second, on integer tuples the positive integer $1+f^2$ divides one exactly for $f=0$, in which case $z=1$. Thus the integer directions of $W$ above $e$ are precisely the desired witnesses with the extra last coordinate one. The zero direction never satisfies (10.1).

### How to require the lifted graph to meet the centre

Form

$$
Z'=\operatorname{Bl}_{W}(C\times Z)
$$

and denote by $D',A'$ the strict transforms of $C\times D_0,C\times A_0$. In $Z'\times\mathbf P^1_s$ blow up the union of the two disjoint closed centres

$$
D'\times\{0\},\qquad A'\times\{\infty\}.
\tag{10.2}
$$

Write $Y_0$ for the result. All these constructions are projective and preserve geometric integrality by the Rees algebra description of a blowup inside a domain. The projection and blowdowns give a morphism from $Y_0$ to $L$. Take a projective resolution $Y\to Y_0$ that is an isomorphism over the smooth locus, as provided by [Kollár, Theorem 27](https://arxiv.org/pdf/math/0508332#page=19). We only need this resolution to obtain a smooth total space. No calculation below depends on the singularities of the closure of $W$ at infinity.

Here is the elementary obstruction used by (10.2). Suppose a map from a smooth integral surface pulls the ideal of a blowup centre back at one point to the ideal $(t,s)$ of a pair of regular parameters. It cannot lift through the blowup. The transformed ideal on the blowup is invertible. Its image after pullback, being locally generated by one element, would make $(t,s)$ principal. This contradicts the two-dimensional cotangent space. The same reasoning uses $1/s$ near infinity. Conversely an invertible ideal on the source gives a unique lift by the [universal property of the blowup](https://stacks.math.columbia.edu/tag/0806).

Let $k$ be a characteristic-zero field, $e\in C(k)$ and suppose there is a section of $Y_e\to B_k$. Compose with all blowdowns to get a morphism
$$
B_k\longrightarrow E_k^r .
$$
Every morphism from a projective line to an elliptic curve is constant by Riemann–Hurwitz in characteristic zero. So our map factors as $g:E_k\to E_k^r$ after projection. For example take its restriction at $s=0$ and use equality on geometric points and reducedness. Every intermediate lift, when it exists, is uniquely fixed by its value on the dense open $t\ne0$ near the origin and by the graph off the origin, by separatedness.

There are three possibilities.

1. If $g(O)\ne O^r$, the graph at $O$ is in $A_0$ away from $D_0$. Locally the blowup of $W$ changes nothing. The ideal of $A'\times\{\infty\}$ pulls back at $(O,\infty)$ to $(t,1/s)$. This is impossible.
2. If $g(O)=O^r$, the graph lifts to $Z$ in the domain-direction chart. If its direction together with $e$ misses $W$, the second blowup again changes nothing locally and the ideal of $D'\times\{0\}$ pulls back at $(O,0)$ to $(t,s)$. This is impossible.
3. If $g(O)=O^r$ and the specified direction lies in $W$, the pullback of the ideal of $W$ is precisely $(t)$ near $O$, independently of $s$. In fact the ideal is generated there by $t$ and lifts of the two affine equations in (10.1), and those equations vanish at $O$. The graph lifts to the $t$-chart of $Z'$, which is disjoint from $D'$. Indeed the strict transform of $t=0$ has zero homogeneous coordinate for $t$ in the blowup coordinates. It misses $A'$ as well, since it was already away from $A_0$ over $O$. Therefore the last two centres do not meet this graph. Its image lies in the smooth locus of $Y_0$, since the earlier blowups along the graph have smooth centres in smooth ambient spaces. It lifts uniquely to $Y$.

This proves the criterion for sections for every parameter. In using it we always lift a map into the actual total spaces over $C$. There is no presumption that taking the blowup of a special fibre gives the fibre of the blowup.

### Reading off the integers

Each component of $g$ carrying $O$ to $O$ is an elliptic curve endomorphism by the rigidity lemma for abelian varieties. In the present case every such endomorphism is an integer multiplication. Indeed the Legendre parameter three gives
$$
j(E)=256\frac{(1-3+3^2)^3}{3^2(1-3)^2}=\frac{21952}{9}.
$$
This is not an algebraic integer. The [integrality theorem for complex multiplication](https://math.mit.edu/classes/18.783/2013/LectureNotes22.pdf#page=2) excludes complex multiplication. Over $\mathbb C$ the endomorphism ring is therefore $\mathbb Z$. The statement over every characteristic-zero field follows by taking a finitely generated subfield of definition of the map, embedding that subfield in $\mathbb C$ and descending equality of morphisms. The derivative at the identity of multiplication by $n$ is $n$ in our common coordinates, by the group law. Thus the direction vector of $g$ is exactly a tuple of integers, and each integer tuple gives a unique $g$.

By the preceding three cases a section exists precisely for

$$
e=n,\qquad g=([n],[m_1],\ldots,[m_l],[1]),\qquad
f(n,m_1,\ldots,m_l)=0 .
$$

All such sections are defined over $\mathbb Q$ for their respective integer parameters.

### Local sections and smoothness

Over the complement of $(O,0)$ use $g=0$. It lifts through the origin blowup with direction zero and misses $W$ for every $e$. It avoids $A'$ and meets $D'$ only over $O$, so on this open the graph avoids both centres (10.2). Over the complement of $(O,\infty)$ take $g$ constant with first coordinate the nonidentity rational point $(0,0)$ of $E$ and the other coordinates $O$. It avoids the first two centres and meets $A'$ only over $O$. Both graphs lie in the smooth locus along their respective opens and work over the whole parameter line. Thus a fixed two-open cover always has local sections.

The morphism $Y\to L$ is projective. Off $C\times\{O\}\times\mathbf P^1_s$ it is the original product. Every geometric fibre is connected. In fact the composite to the initial smooth product $L\times E^r$ is a proper birational morphism to a normal variety and has connected fibres by Stein factorization, also after extending the ground field to an algebraically closed field. The remaining projection is proper with connected fibres, so the composite has the same property.

By generic smoothness and properness the map $Y\to C$ has smooth fibres away from a finite closed subset. Each such geometric fibre is connected, by the preceding connectedness and connectedness of $B$, and hence integral by smoothness. The total space $Y$ is smooth projective and geometrically integral by construction. Smoothness of the total space here imposes no flatness requirement on the projection to $L$.

## 11. The entire section scheme

Consider the scheme $\mathcal T$ over $C$ whose points consist of a parameter $e$ and a section over $B$ at that parameter. On a test scheme $T\to C$ these are maps $B\times T\to Y$ over $L$ using the specified parameter. This scheme is locally of finite type over $\mathbb Q$. Indeed it is the usual relative scheme of sections, obtained by the graph construction on the Hilbert schemes of $Y/C$ using the open locus where the projection of the universal subscheme onto $B$ is an isomorphism. One takes all graph polynomials. We now prove
$$
\mathcal T\simeq
\coprod_{\substack{(n,m)\in\mathbb Z^{1+l}\\ f(n,m)=0}}
\operatorname{Spec}\mathbb Q
$$
over $C$, each indicated point mapping to $n$.

It remains to check scheme structure. Work at a section over an algebraically closed field $k$ and deform both it and its parameter over $k[\epsilon]/(\epsilon^2)$. After blowing down, the deformed map to $E^r$ still carries the entire subscheme $\{O\}\times\mathbf P^1_s$ to the identity, including over the dual numbers. In fact the original section uses the domain-direction chart of the first blowup over this subscheme, so the deformation does as well. In that chart $z_j=t x_j$, forcing all output parameters to vanish at $t=0$.

Two lifts to $E^r$ of the original map differ to first order by a global section of the pulled-back tangent bundle. This is a trivial bundle, and all global regular functions on the smooth connected projective $B_k$ are constant. Since the difference vanishes above $O$, it is zero. Thus the map to $E^r$ is unchanged. The direction coordinates are unchanged too, since $t$ is a nonzerodivisor even over the dual numbers. On the second blowup the deformation remains in the $t$-chart near that subscheme. The equation $x_0-e$ is a multiple of $t$ there. Restriction to $t=0$ forces the parameter deformation to vanish.

Finally the whole section is unchanged off $\{O\}\times\mathbf P^1_s$ because the blowdowns are isomorphisms there. That open is schematically dense even after extension to the dual numbers, as follows again from the nonzerodivisor property. Separatedness gives equality everywhere. The tangent spaces of $\mathcal T$ are zero. Each closed point is rational by the section classification, and in any finite-type affine open every local ring at a closed point is therefore a field by Nakayama. Such an affine open is a finite disjoint union of reduced rational points, proving the displayed formula.

## 12. From sections to stable quotients

Apply the consequence of Theorem 1 to $Y\to L=C\times B$ over $\mathbb Q$. This identifies the whole morphism with the relative Quot projection for one family $\mathcal G$ of stable bundles on $S$, with polynomial $P$ independent of $e$. Both $L$ and $Y$ are geometrically connected, hence their open and closed images are whole connected moduli components. The exact Hom graph and the degree and stability properties follow from the same theorem. The identification of functors holds over arbitrary bases. In particular $\mathcal T$ from Section 11 is the scheme of global quotients of the indicated relative polynomial, with parameter allowed to vary. This proves Theorem A and the geometric claims of Theorem B.

### Computability and a degree obstruction

For the one-family assertion enumerate programs on signed integer inputs with repetitions, giving every program arbitrarily large indices $j\ge0$, for instance by appending ignored instructions to its code. Use Theorem A with the single computably enumerable set
$$
D_*=\{2^j(2m+1):m\in\mathbb Z,\ \text{program }j\text{ halts on }m\}.
$$
Each nonzero integer determines $j,m$ uniquely by its two-adic valuation and its signed odd part. Given any computably enumerable predicate choose an index of its program so large that $2^j$ exceeds the absolute values of all exceptional integral parameters of Section 10. This works since there are finitely many and the family for $D_*$ is already fixed. No value on the progression is exceptional. Only the integer input is being reindexed here. The assertion about the entire geometric parameter line in Theorem A still refers to the original $D_*$.

Choose a program for a complete computably enumerable predicate. The same fixed family gives completeness on all integer inputs and even along a progression with smooth geometrically integral $Y_e$. The progression exists with a fixed integer $j$, without any need to compute a resolution uniformly in the program.

The upper bound in computability has a general form. For any fixed projective morphism defined over $\mathbb Q$ as here, the integer parameters admitting a regular section over $\mathbb C$ form a computably enumerable set. Indeed a section over $\mathbb C$ yields a point of some finite-type open in the scheme of sections and hence a point over a number field. Enumerate finite affine covers of the domain by principal opens in its standard charts, choices of target charts, and regular coordinate formulas on those opens over number fields. Test coverage, the equations, the projection identity and agreement on overlaps by polynomial ideal computations, using localization for denominators. These tests are effective by the Nullstellensatz and Gröbner bases. Every section over a number field has such a finite description by quasi-compactness, so this procedure eventually finds one when it exists. Together with Theorem A this gives exactly all computably enumerable sets on the integer parameters, even with the stipulated local sections and stable moduli realizations.

Fix the curve $E\times\{1\}$ in $B$ and measure degree there with a fixed very ample line bundle on $Y$. We may take a very ample bundle tensored with the pullbacks of a globally generated positive-degree line bundle on each output copy of $E$ under the blowdown. For this choice the degree of a section is at least
$$
n^2+\sum_{i=1}^l m_i^2+1
$$
since the degree of multiplication by a nonzero integer $a$ is $a^2$ and a constant map contributes zero. A computable upper bound on the minimum successful degree would let us decide membership by testing a bounded finite list of integer witnesses. This is impossible for the chosen $D$, including on the smooth sequence. The same absence of a bound holds for any other fixed ample bundle, since a sufficiently high power of it tensored with the inverse of our chosen bundle is ample.

The obstruction is global regularity on the surface $B$. A quotient exists on each of the two stated open pieces for every parameter. Agreement on their intersection is the global issue. No inequality, exclusion of a boundary or prescribed behaviour at a point is part of the quotient question. $\square$
