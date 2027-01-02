# Reciprocal witnesses with prescribed degrees

For each of graph isomorphism, ordinary dense tensor isomorphism and determinant-one dense tensor isomorphism, **yes-instances can serve as one another's certificates**. In a single language the relation can be symmetric and irreflexive. Across the three languages one can use a linear tripartite hypergraph. In either version one can prescribe the degree at every instance to be its number of actual isomorphisms. There is a polynomial-time translation in both directions between incident edges at an instance and its actual maps.

We use labeled adjacency matrices and explicit dense three-tensors in three named positive-dimensional spaces over an explicit finite field. Malformed comparisons have degree zero. The theorem works with each field fixed or with the field part of the input. The certificate property concerns the actual encodings, including an ample collection of easily recognized yes-instances.

## 1. A general extension theorem

Use a fixed number $r\ge 2$ of colors. Color $i$ has a language $L_i$, a polynomially balanced polynomial-time relation $R_i(x,w)$ accepting it by existence, and an injection $E_i$ from binary strings into $L_i$. Its range $D_i$ is polynomial-time recognizable. Encoding and decoding take polynomial time. On $D_i$ assume that one can find the exact number $f_i(x)$ of witnesses, index them from zero, and translate either way between witnesses and indices in polynomial time. We use the same notation $f_i$ for the count everywhere, without requiring it to be efficiently available elsewhere.

**Theorem.** There is a simple $r$-partite hypergraph, with all strings available in each color, satisfying the following properties.

* Its edges have one vertex of each color. Any two differently colored vertices lie on at most one common edge. One can decide this and recover the edge in polynomial time.
* At $(i,x)$ the incident edges are in polynomial-time bijection with the $R_i$ witnesses. In particular the nonisolated vertices of color $i$ are exactly $L_i$.
* If all languages, relations and encodings coincide, there is also a one-color version with ordinary undirected edges of size two, no loops and the same local bijections.

**Construction.** Call the strings outside $D_i$ ordinary. Direct every edge from one parent to $r-1$ children. A child of color $b$ is always in $D_b$ and has one of two descriptions as its payload under $E_b$.

* A first child of an ordinary vertex $(a,x)$ has payload encoding $(a,x,w)$ followed by the bit zero. Require $a\ne b$ and $x\notin D_a$. Use a unique length-delimited tuple encoding.
* A child of an easy vertex $(a,E_a(u))$ has payload given by the concatenation

$$
 u\,\Vert\,\mathrm{bin}(j)\,\Vert\,0\,\Vert\,1^{|\mathrm{bin}(j)|}\,\Vert\,\mathrm{color}(a)\,\Vert\,1 .
$$

Here $a\ne b$, the color field has fixed width, and $j\ge0$ has a canonical nonempty binary expansion. Parse from the right. The payload $u$ is arbitrary and strictly shorter. In particular the extension does not recursively length-encode the previous payload.

Both descriptions specify a **candidate** incoming edge. A failed parse means no incoming edge. An ordinary vertex sends one edge for each valid witness $w$, using the first description in all other colors. This makes the incoming flag of a first child exactly $R_a(x,w)$. Given the incoming flag $e\in\{0,1\}$ of an easy vertex $v$, it sends one edge for each

$$
 0\le j<f(v)-e
$$

using the second description in all other colors. A child has incoming flag one precisely when its candidate index is legal. This rule applies even at vertices with no incoming edge. It gives every easy vertex exactly its promised degree since $f(v)\ge1$.

To test activity, first strip successive suffixes, then walk forward reconstructing the easy vertices. Their lengths are polynomial in the given vertex length by the polynomial bounds on $E_i$ and its inverse. At each step the preceding flag and the easy degree determine the legal indices. No degree at an ordinary vertex is needed. The candidate parent links define a depth even if their edges are inactive, since they lead to a shorter payload or to an ordinary vertex.

To find a common edge of two vertices, test the incoming edge of each when present. On a common edge at least one is a child. Two children have equal depth and each has only one incoming edge. A parent and a child have distinct consecutive depths. These facts also prove linearity. At an easy vertex reserve witness index zero for the incoming edge when present and give the outgoing edges indices $j+e$. The ordinary edge already records its witness. The length of a child is polynomial in its parent length since one appends only one index or witness of polynomial bit length. These procedures give the two local translations. For the uncolored version omit colors, attach a single child at every step and use the same recursion. Depth increases strictly along each parent-child pair. This proves the theorem.

## 2. Exact degrees for the three comparisons

Take as $R$ the ordinary verifier of a single map in a canonical encoding. For graphs encode a payload of length $m$ by a comparison of a labeled path with itself on $2m+2$ vertices. Start the path at label one and end it at the largest label. Between these, put the consecutive pairs $(2,3),(4,5),\ldots,(2m,2m+1)$ in that order, reversing each pair according to the corresponding bit. Read from vertex one. The two maps are the identity and the reversal, including for the empty payload.

For either tensor problem use one fixed field in the allowed family and a comparison of a $1\times1\times(m+2)$ tensor with itself. Its vector is $v=(1,u,0)$ with binary payload $u$ in the field. Use the basis starting with $v$ and continuing with the remaining standard basis vectors. Put $d=m+1$. In this basis the stabilizing triple has first two entries $\alpha,\beta$ and last entry

$$
 \begin{pmatrix}(\alpha\beta)^{-1}&z\\0&B\end{pmatrix}.
$$

In the ordinary case $\alpha,\beta$ are arbitrary nonzero scalars, $z$ is a free row and $B\in\mathrm{GL}_d$. In the special case $\alpha=\beta=1$ and $B\in\mathrm{SL}_d$. These are complete parametrizations by equality of the transformed vector.

For clarity, one can rank bases by choosing each new column in coordinates extending the columns so far by a deterministic greedy completion. After $k$ columns, the first $k$ coordinates are arbitrary and the remaining block is nonzero. This gives a mixed radix with $q^d-q^k$ choices, with field elements numbered by their defining polynomial coordinates. For determinant one stop before the final column, choose its first $d-1$ coordinates freely, and use the unique last coordinate giving determinant one. This includes $d=1$. All ranks, products and inverse translations have polynomial cost. The extra row and scalar choices are independent.

Apply §1 with the three colors. Each actual map at any vertex labels one triple, with the other two vertices each individually sufficient to recover that map given the original vertex. Conversely each incident pair in the indicated color classes determines the whole triple and the maps at all three ends. No map between unlike mathematical objects is required. In particular the construction does not decide existence of a neighbor in polynomial time.

## 3. SelfNP, PermUP and restricted acceptance

Use the definitions of [Homan and Thakur](https://www.sciencedirect.com/science/article/pii/S0022000003000680). In SelfNP the witness set taken over all inputs is exactly the language accepted. In PermUP the verifier is unambiguous and the witness function permutes the language. Witness strings here have variable polynomially bounded length. A machine can guess them without a length prefix in its nondeterministic choices whenever they belong to a prefix-free syntax, as in self-delimiting graph and tensor encodings. In the relation convention one simply tests the pair. For a computation-path convention fix self-delimiting instance encodings and reject any noncanonical strings. A bound on the guessed length follows from §1.

**Corollary.** Each comparison is in SelfNP, even requiring a symmetric loop-free certificate relation with degree equal to the actual map count. For each of these languages $L$,

$$
 L\in\mathrm{UP}
 \quad\Longleftrightarrow\quad
 L\in\mathrm{PermUP}
 \quad\Longleftrightarrow\quad
 \text{it has a PermUP verifier whose witness map is a fixed-point-free involution}.
$$

Indeed, in the uncolored construction the set of vertices of positive degree is exactly $L$. If given a UP verifier, first replace its behavior on the recognizable $D$ by a single canonical witness. Then §1 gives degree exactly one on $L$ and zero elsewhere. The unique-neighbor operation has the required property. The reverse implications are immediate.

More generally let $T$ be a fixed nonempty set of positive integers. If $L$ admits zero witnesses off $L$ and a count in $T$ on $L$, the same can be required of a symmetric loop-free SelfNP verifier. Use a fixed member of $T$ on $D$, with consecutive indices as witnesses. The degrees elsewhere are preserved exactly. Thus the [restricted counts](Counts.md), including powers, factorials and prime-exponent Mersenne numbers, admit this extra symmetry under their respective hypotheses. One can also use the same easy-set replacement for an arbitrary NP verifier, without a count restriction. In particular, on the complementary languages the SelfNP condition is equivalent to membership in NP, and PermUP is equivalent to UP. For the requisite easy negative encodings use the paths versus empty graphs on the same vertices, or the nonzero vectors above versus zero.

These implications exploit the presence of easy instances in the **same** language. They give no general implication from SelfNP to UP, and changing the verifier on the easy set need not preserve actual map counts. The exact map result of §2 uses the original verifier throughout.
