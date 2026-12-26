# Minimal cyclic presentations with shared names and rational tensor subspaces

A root can have arbitrarily many syntactically reachable states whose effects cancel. Even the first depth at which the entire presentation stabilizes need not be a root invariant. We build a canonical form from the surviving orbits, minimizing simultaneously the number of orbit representatives, local vertices, matrix rows and distinct columns in the explicit model below.

Background includes well-pointed coalgebras [A], height ordering for acyclic records [G, Corollary 7.1] and graph comparison on shared names [C, Sections 2 and 13]. The efficient canonization bound for general graphs assumes [C, Theorem 4.3]. The edgeless version is independent of that theorem.

## Presentations

Fix finite permutation groups $H$ of incoming movements and $K$ of private movements on disjoint ordered reference domains. Use left actions. A type $\tau$ specifies a homomorphism $\phi_\tau:H\times K\to H$. The groups, type system and reference domains are common across comparisons. A presentation has $s$ written states, each standing for one representative together with all its $H$-translates. The root is a translate of a state.

A state carries a finite vertex-colored simple graph. Each vertex has a type, an optional static record acted on by $H\times K$, and a rational matrix with finitely many distinct column labels. A label is a finite ordered word of translated states $(g,i)$ with $g\in H$ and $i$ a state symbol. The lengths may vary. Rows, columns and words are explicit. The row space is what matters. One unit row on a one-letter word gives an ordinary pointer. Words of length $j$ index the elementary tensors of degree $j$ in the tensor algebra of the free vector space on successor values.

For an $H$-set $X$, let $F(X)$ consist of these graphs with vertex subspaces of the finitely supported vector space on words $X^*$. Identify graphs by color- and type-preserving isomorphism and one common private movement $k\in K$ acting by $(1,k)$ on static data and $\phi_\tau(1,k)$ on all letters at a vertex of type $\tau$. Incoming $h$ acts by $(h,1)$ and the corresponding type maps. This is well defined because the two factors commute. Each new state occurrence has its own private choice.

An equivariant map $f:X\to Y$ induces $F(f)$ by replacing every letter with its image, adding coefficients of coincident words and taking the image subspace. Direct images compose. An equivariant injection induces an injection under $F$ since words stay distinct and private actions preserve the embedded subset. The support of a subspace consists of words with a nonzero coordinate in at least one vector. For $z\in F(X)$ let $S(z)$ be the union of the $H$-orbits of all letters in those supports over the graph. This is independent of representatives and constant on incoming orbits. For invariant $Y\subseteq X$, the element comes from $F(Y)$ exactly when $S(z)\subseteq Y$.

On $P=H\times [s]$ with regular action in the first factor the graphs extend equivariantly to $c:P\to F(P)$. Put $v_0$ constant into a singleton and $v_{d+1}=F(v_d)c$. Equality at every depth defines the semantics. Comparisons can be made on disjoint unions.

## Theorem 1. Exact simultaneous minimization

There is a unique reachable, separated pointed core up to pointed equivariant isomorphism. Quotient for equality at all depths and then retain the support closure of the root orbit. Separated means distinct points differ at some finite depth. The minimum number of written states for this pointed behavior is the number of core orbits. For one representative per core orbit add up graph orders, dimensions of vertex spaces and numbers of supported words respectively. These are simultaneous minima for total vertices, total matrix rows and total written columns.

**Proof.** The kernels of the $v_d$ descend by truncation, using the unique map to the singleton initially. For any equivariant $v$ the kernel of $F(v)$ depends only on the kernel of $v$, by factoring out the kernel and using preservation of injections. Thus repetition of a kernel implies stability. Finiteness gives a stable quotient $p:P\to Q$. The rule $c_Q(p(x))=F(p)c(x)$ is well defined by stability. Its observations pull back to those on $P$, so it is separated.

Start with the orbit of the image of the root and repeatedly include $S(c_Q(x))$ for retained points $x$. The resulting invariant set $R$ inherits a unique structure by the injection and support properties. All observations are preserved. In the stable quotient of the disjoint union of two presentations, their individual stable quotients embed, since their finite-depth equalities are unchanged. These embeddings preserve local structures and supports exactly. Equal roots therefore generate identical cores in the common quotient. Any isomorphism between separated cores must preserve each finite-depth value, so there is at most one such map.

Choose one representative per orbit in $R$. Write every point used in a supported word as a translate of its representative. Use consistent lifts of the points, one column per supported word and a row basis for the resulting subspace. The new presentation maps equivariantly onto $R$ by evaluation of its translates and this map respects every local structure by construction. It realizes the desired values by induction on depth.

Conversely each core orbit must be hit by at least one distinct written state of any presentation. Passing from that graph to its image preserves graph order. Direct images can only lower dimension and the number of supported words. Each output word requires an input column mapping to it. Summing gives the lower bounds. These counts concern explicit local data without inter-matrix sharing. They make no claim about minimum bit length. $\square$

For example with trivial groups, the row with coefficients $1,-1$ on two distinct but behaviorally equal states contributes zero after quotienting. Those states may point into arbitrarily large identical systems. A search on original nonzero entries alone can retain all of them.

## Theorem 2. An intrinsic depth budget

Let $R$ be the core with $m$ orbits. Choose representatives $x_i$ and let $A_i=H_{x_i}$. Write $\ell(A_i,H)$ for the longest number of strict inclusions from $A_i$ up to $H$. All points of $R$ are distinguished by depth

$$
m-1+\sum_{i=1}^m\ell(A_i,H)
\ \le\ m-1+\sum_{i=1}^m\lfloor\log_2[H:A_i]\rfloor.
$$

The right side is an intrinsic bound computable from the orbit sizes. For comparison of two cores take their disjoint union and the same right side with both lists concatenated. The bound then detects all admissible movements between the roots.

**Proof.** Track the partition of representatives by membership in the same orbit of depth values. It splits strictly at most $m-1$ times. At each representative the stabilizers of its depth values form a descending chain from $H$ containing $A_i$. The movements between two representatives giving equal values form either the empty set or a coset of the source stabilizer. These sets descend. If no class splits and no stabilizer shrinks, every movement set is unchanged by cardinality. These sets determine the kernel on every pair of translates, so stability follows. The index bound follows from index at least two per strict inclusion. This works before quotienting too, with a trivial lower subgroup at each written state. $\square$

Adding arbitrarily many silent states or enlarging a group by a direct factor acting trivially on the entire core leaves the index budget unchanged.

## Theorem 3. Canonical minimum presentations without orbit expansion

Suppose static records are explicit combinatorial objects of [SW, Theorem 17] with the given action on names. Supply groups by generators and homomorphisms by generator images. Let $b$ bound the largest orbit on the original name domains. Let $r$ bound the rank-width of the state graphs. For input length $N$ a canonical minimum presentation with the placement coset of the root can be obtained in time

$$
2^{2^{O(r+1)}+O(b)}N^{O(1)}
$$

using the hierarchy theorem [C, Theorem 4.3]. For edgeless graphs only [SW] is required and the time is $2^{O(b)}N^{O(1)}$. Neither includes a factor for enumerating the orbit of a word, a state or a subspace. Word lengths, dimensions and number of states are unbounded.

### One-layer operation

For a colored rank-width $r$ graph carrying concrete combinatorial records on a common domain under a group of orbit bound $b$, canonize jointly under graph permutations and that group, retaining the full coset of name movements to the canonical image. Here is the transfer argument.

Use minimum rank-width rounded up to one, found as in [C, Corollary 4.4]. The hierarchy of [C, Definition 4.1 and Theorem 4.3] has size $2^{O((r+1)^2)}N^{O(1)}$ and name and port blocks of size $2^{O(r+1)}$. Process the upper tree from its leaves. At each upper node expose the external names and its port block. In a trial keep all path name blocks exposed until the corresponding internal nodes are assembled. At a trial leaf combine the upper child's descriptor with all functions from its ports to parent ports and path labels before hiding the child ports. At an internal trial node combine its tables and unordered multiset of children before hiding the local names. At the upper node combine the multiset of trials. A descriptor consists of the canonical one-layer code as fixed tag and the coset taking it back to the input on exposed names. Encode the inverse as a labeling coset. Hiding a private block projects the placement coset, keeping its tag. Unused blocks act freely. Each joint layer uses [SW, Theorem 17] on the product of exposed groups with multiset entries paired with multiplicities. Sort and intern tags by syntax height with the sorted dictionary retained, so a common child is never expanded across trials. Every occurrence is matched under an isomorphism by equivariance, making the dictionaries invariant. A match in the reverse direction lifts through any matched trial at each upper node since children partition its vertices and path labels determine crossing adjacency. Projection is exact because each projected element has a private lift.

This gives a complete invariant. Repeatedly mark the next vertex minimizing this invariant, keeping earlier marks. Ties are related by a joint symmetry. Finally canonize the ordered record tuple under the name group. To recover the full name coset, test each possible image of the next name point along a stabilizer chain by appending a common ordered tuple of marked names to the records and comparing invariants. For a nonempty graph this forces precisely the indicated images. For an empty graph all movements work. Each successful partial test can be completed by successive tests, giving transversals and a representative. Edgeless graphs can instead use [SW] directly on their multiset of colored records.

### Coding depth values

At depth zero every point has the same tag and placement $H$. At each depth encode an incoming orbit by a fixed tag for a canonical member $u$ and a point by its placement $\{g\in H:g u=x\}$. For a translate multiply the placement on the left. Only written representatives require storage. Serialize cosets by the least permutation and the right subgroup's point-stabilizer chain with the least lift for every possible next image. These data are independent of generators and available by ordinary orbit and stabilizer operations.

Replace every letter by its depth descriptor. Merge equal words by adding columns, discarding zero columns. For a row basis $B$ on the remaining words form the rational projection

$$
P=B^{\mathsf T}(BB^{\mathsf T})^{-1}B,
$$

using zero for rank zero. This is the unique orthogonal projector onto the space, extended by zeros on unused words. It transforms under relabeling by conjugation by the coordinate permutation. The set of nonzero entries, encoded by rational value and ordered pair of word descriptors, is a complete equivariant record. A word is an ordered tuple of its letters with a length tag. The size is polynomial. Exact bit lengths are polynomial by clearing denominators and bounding minors, as basis rows can be selected from the aggregated input. Each round starts from the written matrices.

To act through the type maps append one fresh copy of the incoming domain per type and use the graph of all the homomorphisms together with the original $H\times K$ action. This group is generated by the tuples of generators and their images. Each new orbit lies in an old $H$-orbit. Extend inverse placement labeling cosets to the whole domain by unconstrained labelings on unused blocks, with fixed output ranges per block. Thus all record actions are simultaneous even when homomorphisms differ. Apply the one-layer operation and project the inverse name transporter to $H$. The canonical graph and records give the tag and the projection gives precisely the placements for its value modulo private movements. Keep the full canonical graph and records in the tag up to references to preceding tags. A subsequent movement on the left of a placement has the intended effect on each letter by construction.

For each depth intern all distinct new orbit tags by sorting their serializations with earlier tags replaced by ranks. This preliminary pass is internal to a single presentation. Equality of concrete descriptors is exactly equality of points at that depth, and the cosets give all comparisons of translates. By Theorem 2 at most $s-1+s\lfloor\log_2|H|\rfloor$ rounds suffice. Compute the stable support closure on orbit indices using the surviving words of the original graphs evaluated with those final placements. Restrict to that core using Theorem 1. Numerical ranks from this first pass are discarded.

### Normalization of the core

Rerun the depth construction on the core alone for the right-hand budget of Theorem 2, using one arbitrary representative per orbit. At every depth the observed orbit tags are now intrinsic. Equivariant isomorphisms of cores match all orbits and changing an orbit representative only translates its placement. Thus sorting distinct tags at each level gives identical dictionaries for equivalent cores. No irrelevant subpresentation can affect the ordering.

At the final depth the depth map on the core is injective. For each orbit there is exactly one point whose depth placement contains the identity. Choose it by translating the stored representative using the inverse of any member of its placement. This is independent of the member by injectivity. Order the orbits by their distinct final tags. Every concrete point now has coordinates given by the orbit number and a left coset of the stabilizer of the chosen point.

Read each chosen point's local graph in these coordinates and canonize it once under graph permutations and private $K$ only. Use the same projector encoding and type maps restricted to this group. Recover the support from the nonzero rows of the projected matrix, put the words in serialized order, and take the unique reduced row echelon basis of its image using the rows of the symmetric projector. For each letter use the least representative of its placement. The resulting graph and matrices are a literal presentation of the core with the minima of Theorem 1. Retain the root orbit and its placement, choosing its least member to write a pointed root. For equality up to incoming movement use only the root orbit in the code while returning the placement separately.

All choices in this output are invariant by the intrinsic ordering and the one-layer canonizations. Conversely equality of the output realizes equality of behaviors by Theorem 1. With common canonical coordinates and root placements $P,Q$ in the same orbit the full set of incoming movements is $QP^{-1}$. Every call manipulates one layer of polynomially many records per state and there are polynomially many rounds. No enumeration of the stable quotient's individual points is needed. $\square$

## References

- [A] J. Adámek, S. Milius, L. S. Moss and L. Sousa, [Well-Pointed Coalgebras](https://arxiv.org/abs/1305.0576).
- [G] D. Ganz, [Deterministic graph canonization in graphs excluding a topological clique](https://hexagonmath.org/pdf/2612.06960v1), Corollary 7.1.
- [C] [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), contributed by R. Curticapean without a claim of authorship.
- [SW] P. Schweitzer and D. Wiebking, [A unifying method for the design of algorithms canonizing combinatorial objects](https://arxiv.org/abs/1806.07466), Theorem 17.
