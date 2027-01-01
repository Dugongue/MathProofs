# Entire diagrams from right triangles, optimal colourings and state restrictions

Fix any finite colouring of the positive integers. Let $P$ be a finite poset. Let $V$ be **any** diagram of finitely generated abelian groups on $P$, including its homomorphisms. Alternatively take finite-dimensional vector spaces over a prime field. Fix $q\ge1$.

**Theorem.** There is one finite monochromatic set $L$ of distinct positive integers and, for each $p\in P$, a multiplicative character $\chi_p\colon\mathbb Q_{>0}\to\mathbb Z$ in additive notation. Retain $L_p=\{x\in L\mid \chi_p(x)=0\}$. These sets increase in $p$. From each obtain a simplicial complex by any of the following rules, using the same labels.

1. Draw arrows from each leg to the hypotenuse in all right triangles in $L_p$. Take the chains under reachability.
2. Use a single connected noncomplete double-critical graph with one marked vertex per label in $L$. Take all subsets of $L_p$ that can simultaneously be singleton colour classes in an optimal colouring. There is **no secondary maximization**.
3. Use one factorial extension fibre, one observer per label and one quantum register per $p$. Take all subsets of $L$ unable to distinguish any two inputs differing only on register $p$ with other registers held in a fixed product state. Every other subset can recover the full register.

The three complexes are identical at every stage. Their $q$th homology diagram with the chosen coefficients is isomorphic to $V$, including all structure maps. In fact the first two constructions work for the entire topology of any prescribed finite simplicial filtration by subcomplexes, up to compatible homeomorphisms. The third works as well, allowing one unused observer when needed.

The arithmetic input is [the grid theorem](../SingleTests/Grid.md) using the positive recurrence assertion communicated by Leng. Rule 2 uses [Okechukwu, Theorem 1.2](https://hexagonmath.org/pdf/2612.10134v1). Rule 3 uses [the observation theorem](Observers.md) conditional on Kennedy. Omitting a rule removes its additional input. Compare the realization of persistence modules and interleavings in [Lesnick](https://arxiv.org/abs/1106.5305). The simultaneous representation is the point here.

## One set of labels

Take a finite simplicial complex $X$ and nested subcomplexes $X_p$ for comparable indices. On the vertex set of $X$ use the cubical realization
$$
 \{x\in[0,1]^t\mid \max_i x_i=1,\ \operatorname{supp}x\in X\}.
$$
Division by the sum or by the maximum gives inverse homeomorphisms with the usual realization, compatible with subcomplexes. Cubes are words in $0,1,*$ having a fixed one and with the set of nonzero symbols a face. A star means a free interval. Use an extra isolated vertex in $X$ outside all $X_p$ if necessary.

Choose a grid row $(a_i,b_i,c_i)$ per vertex, with degree two and height three in the grid theorem. Give a cube the product of its letters, using these entries respectively for $0,1,*$. The labels are distinct by multiplicative independence and have one colour. By the induced triangle statement, the two legs of a right triangle resolve one star in the hypotenuse to its two endpoints, and all such resolutions occur. Hence reachability is the cubical face order. Its order complex is the barycentric subdivision.

For a general filtration a subcomplex need not be induced. **First barycentrically subdivide** $X$ and the $X_p$ simultaneously before making the cubical construction. Now each $X_p$ is induced on its vertex set $I_p$, since chains of its nonempty faces are exactly the chains in the ambient face poset using those faces. On the free multiplicative basis extending the grid entries give $b_i,c_i$ weight one for $i\notin I_p$ and give all other basis elements weight zero. This defines $\chi_p$. Its value on a label counts forbidden coordinates in the cube support, so its zero test selects precisely the desired cubes. All resolutions of selected cubes remain selected. Thus no comparison between retained faces is lost. The characters may even be taken to use finitely many prime valuations, by truncating to primes occurring in the finite set of labels.

## A single graph and a single state space

Use the comparability graph of the ambient cubical face poset on the marks. In Okechukwu's deletion theorem take the family of **all** cliques. Every clique $C$ gives chromatic loss $|C|$ on deletion, so it can be made singleton classes by restoring it with fresh colours. Conversely simultaneous singleton classes form a clique, since a nonadjacent pair could be merged. These cliques are exactly the chains. The argument works after every restriction of the allowed marks, without changing the ambient optimum.

For each $p$ declare the authorized sets to be the complement, among all subsets of $L$, of the chain complex at $p$. These families are increasing in the observer set. Each excludes the empty set and contains the full set because of the extra vertex. Apply [the observation theorem](Observers.md), ignoring any further observers. In fact every minimal witness here has size one or two. A single forbidden mark suffices, or an incomparable pair. Thus an arbitrary homology diagram is possible with only these two kinds of recovery. The same encoding realizes all the joint marginals, including correlations among registers authorized by different witnesses.

## Realizing the input diagram

Here are details so that the assertion for arbitrary finite indexing posets does not require an extension theorem. Give a generator born at $p$ for each of finitely many chosen generators of $V(p)$. At stage $r$ include all generators born at $p\le r$, mapped into $V(r)$ by the structure maps. At each $r$ choose finitely many generators of the kernel of this surjection and introduce them as relations born at $r$. Old relations remain valid by functoriality, so this presents exactly the desired diagram. For rational coefficients clear denominators per relation and for prime characteristic use integer lifts.

Start with one basepoint and wedge on a $q$-sphere at the birth of each generator. For each relation attach a $(q+1)$-cell at its birth by a map from a $q$-sphere with the prescribed integer degrees on those summands. Pinching to a wedge and using degree maps does this, or use a word of loops when $q=1$. Cellular homology gives the stated quotient naturally at every stage.

For a finite simplicial version triangulate the wedge once and use simplicial approximations from separately subdivided attaching spheres into the relevant subwedges. One can model the mapping cylinders simultaneously as follows. Take the face poset of the wedge, and for each relation a separate face poset of its source sphere. Order a target face below a source face when it lies in its image under the simplicial map. Keep different sources incomparable. Take the order complex and cone off each source copy separately. Before coning, the map sending source faces to their images and fixing the target is a retraction pointwise below the identity. The order homotopy is relative to the target and works at every stage. Under this retraction the source inclusions are precisely the subdivided attaching maps up to homotopy. The relative homology sequence for the cones therefore gives the same quotient in degree $q$, using reduced homology of the connected source spheres. Include a source and its cone exactly from the relation's birth. This is the desired finite filtration, with every identification natural in $P$.
