# A recurrent matrix class even in the antichain case

We give a sufficient reduction for the strong, transduction version of Seese's problem. It does not require decidability to pass to arbitrary subclasses. All graphs are finite. Universality means ordinary vertex-set MSO transduction of every nonempty finite simple graph, allowing finitely many unary parameters and fixed finite copying.

Regard a zero-one matrix as a bipartite graph with its two sides named. Width means clique-width of that graph. Separate permutations of the rows and columns do not change the pattern. Containment means deletion of rows and columns, with empty sides allowed. An ordered sum with bits $(p,q)$ places matrices $A,B$ on the diagonal, fills the rectangle from rows of $A$ to columns of $B$ by $p$ and the other rectangle by $q$.

## Reduction theorem

If a graph class has unbounded width and is not universal, it MSO-transduces a hereditary family $\mathcal B$ of matrices of unbounded width, where hereditary means closed under submatrices. There is a sequence $G_n\in\mathcal B$ of widths tending to infinity and a hereditary matrix class $\mathcal D$ with all of the following properties.

1. A pattern belongs to $\mathcal D$ exactly when it occurs in all sufficiently late $G_n$. Every other pattern occurs only finitely often.
2. For any fixed finite list of patterns from $\mathcal D$, any fixed number of colors, and any fixed deletion budget, sufficiently late $G_n$ still have the following property after any deletion of at most that many vertices. In every coloring of the two sides, one row color and one column color induce a rectangle containing **all** listed patterns. These rectangles can be required to have width exceeding any prescribed constant.
3. If $\mathcal D$ has unbounded width, the same coloring conclusion holds **inside** $\mathcal D$. For every finite list, color bound and deletion budget there is one matrix in $\mathcal D$ witnessing that conclusion, also allowing a prescribed width threshold.
4. To each member $A$ of $\mathcal D$ one can assign a bit per row and a bit per column. Then $\mathcal D$ is closed under ordered sums of arbitrary finite lists of members with the following rule. Each earlier row sends its bit to every later column, and each earlier column sends its bit to every later row. If $\mathcal D$ has unbounded width, a **single** pair of constant bits $(p,q)$ works throughout.
5. Every pattern of $\mathcal D$ extends in $\mathcal D$ to a matrix distinguishing every pair of its original rows and every pair of its original columns by their respective neighborhoods.
6. Either $\mathcal D$ is a minimal hereditary class of unbounded width, or it has bounded width, has no finite forbidden submatrix basis, and the sequence can be thinned to an induced antichain of unbounded width.

In particular a sufficient test for universality at unbounded width is to rule out all hereditary subfamilies of the bipartite encoding below which satisfy the applicable extension and sum properties and are either minimal of unbounded width or infinitely based of bounded width. In the unbounded branch a finite obstruction to each of the four possible constant sum operations may use four different pairs of matrices.

The minimal versus antichain distinction is classical. See [Dawar and Sankaran, Section 3](https://arxiv.org/abs/2011.02894). The point here is obtaining asymptotic recurrence and ordered sums in both cases, including when the eventual finite patterns have bounded width.

## Encoding and partition argument

Take a left and a right copy of each vertex, joining across the copies according to adjacency. Additionally join each vertex's two copies by a private path of length three, with the two new tag sorts on the appropriate sides. This is a fixed transduction. The original graph can be recovered given the four unary sorts by matching along the private paths. Thus the encodings have unbounded width, because finite unary coloring and fixed MSO transductions preserve bounded clique-width by the [tree-transduction characterization](https://www.cambridge.org/core/books/graph-structure-and-monadic-secondorder-logic/64B5637C839631A748DA06DD5BFBE52F). Take all submatrices to get $\mathcal B$. Any universal transduction on any subfamily composes with this construction to give universality on the original class. Arbitrary extra outputs can be symmetrized and stripped of loops. Consequently no subfamily is universal.

We use the [joint bounded-width result](../SeeseOneSided/Covers.md). For fixed positive integers $c,w$ there is a bound on the widths of matrices of $\mathcal B$ admitting a partition into at most $c$ row classes and at most $c$ column classes such that every resulting rectangle has width at most $w$. Indeed mark the classes by colors, and on the common domain take a graph relation for each rectangle, with other vertices isolated. Each relation has bounded clique-width, and their union recovers the matrix. If the union had unbounded width on these instances the cited theorem would imply universality. The bound remains true if first deleting a bounded number of vertices, since adding these back increases width by a bounded function. For example one can refine all construction labels by neighborhoods in the deleted set and join back each deleted vertex separately.

## Greedy selection

Enumerate all finite matrices up to isomorphism. Start with $\mathcal B_0=\mathcal B$. At stage $i\ge1$ examine matrix $F_i$. If excluding it from $\mathcal B_{i-1}$ leaves unbounded width, do so to get $\mathcal B_i$. Otherwise keep the class unchanged. All stages are hereditary and of unbounded width. This is an existence argument, with no decidability test assumed. Put $\mathcal D=\bigcap_i\mathcal B_i$.

A retained pattern $F_i$ belongs to $\mathcal D$. At stage $i$ its avoiders have bounded width, so every later stage contains a matrix containing it, and hence the pattern itself. Excluded patterns do not belong. For every finite list from $\mathcal D$ there is therefore a stage and a constant above which every matrix at that or any later stage contains the entire list. Choose $G_n\in\mathcal B_n$ of width greater than $n$. This proves the first assertion. Apply the partition bound with $w$ larger than all the list's avoidance bounds and the requested width threshold. Every sufficiently late $G_n$ has a rectangle wider than $w$ after the allowed deletion and coloring. The rectangle belongs to the same stage by heredity. This proves the second assertion.


Every finite list from $\mathcal D$ embeds jointly in a member of $\mathcal D$. Take one occurrence of each in each sufficiently late matrix and restrict to the union. Its size is bounded by the sum of their sizes. A single isomorphism type occurs infinitely often and thus belongs to $\mathcal D$.

If $\mathcal D$ itself has unbounded width, the same proof of assertion 2 works with arbitrarily wide matrices of $\mathcal D$ in place of $G_n$. This proves assertion 3.

## Ordered sums

Fix $A,B\in\mathcal D$. In each sufficiently late matrix choose an occurrence of $A$. Delete it and color all remaining rows and columns by their adjacency vectors into it. By assertion 2 a single rectangle contains $B$. The induced union gives an ordered sum in which the earlier bits depend only on the individual rows and columns of $A$. There are only finitely many possible bit vectors, so one resulting sum recurs infinitely often and belongs to $\mathcal D$.

For fixed $A$, one vector works for every $B$. Otherwise take one failing $B$ per candidate vector and embed these finitely many matrices jointly in one member of $\mathcal D$. The vector that works for this member also works for each failing matrix by restriction, a contradiction. Choose such a vector for each pattern, using a fixed representative of each isomorphism type. Arbitrary finite sums follow by constructing the suffix first and adjoining the first matrix.

In the unbounded branch, replace $A$ by an internal coloring witness from assertion 3 for $A$ with two colors per side. Apply the preceding construction and color this earlier witness by its assigned bits. There is a copy of $A$ with constant row bit and constant column bit. Restricting proves the constant-bit claim for the prescribed pair $A,B$. If no pair of bits worked globally, choose a failing pair of matrices for each of the four candidates, jointly embed the first matrices in one member and the second matrices in another, and apply the result to these two members. Restriction again contradicts a failure.

## Separating extensions and the two branches

We may take $G_n$ free of duplicate rows and duplicate columns. Keep one row and column per equality class. This does not identify distinct retained rows or columns. Restoring duplicates does not increase clique-width. Replace each leaf by a disjoint union of copies with its label, giving them exactly the same exterior adjacency. Within a late matrix extend a prescribed occurrence by a distinguishing column per pair of original rows and a distinguishing row per pair of original columns. The size is bounded in terms of the pattern, so stabilization gives assertion 5.

If $\mathcal D$ has unbounded width, any proper hereditary subclass omits a retained pattern and hence has bounded width by the avoidance bound. Otherwise choose a subsequence of strictly increasing widths exceeding the bound of $\mathcal D$. Each chosen matrix is absent eventually as a submatrix by assertion 1, so recursive thinning makes the sequence an antichain. If $\mathcal D$ had a finite forbidden submatrix basis then all sufficiently late matrices would avoid that entire basis, contradicting their widths. This proves assertion 6.

These arguments establish the sufficient reduction stated above. They do not exclude all recurrent classes. In particular we do not infer an internal coloring property from finite pattern stabilization alone, and no decision procedure on the original class was used to decide any arbitrary subclass.
