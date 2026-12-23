# Imperfect parity information suffices for ordinary monadic universality

Graphs are finite, simple and undirected. We use monadic second-order logic on vertices (MSO) with no edge-set variables, counting predicates or built-in orders. A transduction here guesses finitely many unary predicates, takes a definable vertex subset and defines edges by a fixed formula. We say a class transduces all graphs if every nonempty finite graph appears up to isomorphism.

## The defect criterion

For a binary adjacency matrix $A$ on $m$ vertices put
$$
 L_A=\{(x,Ax): x\in\mathbb F_2^m\}.
$$
Fix an MSO formula $R(X,Y)$, possibly with additional unary parameters. Each set represents one binary vector. Call its relation an **enclosure** if it is a linear subspace containing $L_A$, with defect $\dim R-m$. This condition is mathematical. The transduction need not verify it.

Construct a circle graph $J_n$ with vertex set consisting of $W$ of size $n$ and an extra vertex $b_{ij}$ for each unordered pair of distinct $i,j\in W$. Draw $n$ pairwise disjoint chords cutting off disjoint small arcs. Use one more chord between each pair of arcs, its endpoints interior to those arcs, ordering endpoints on each arc by the other arc's index. Intersection of chords is adjacency. Each $b_{ij}$ has precisely the neighbors $i,j$ in $W$. Extra adjacencies among pair vertices are allowed.

**Theorem.** Suppose graphs in a class $\mathcal C$ have induced subgraphs $H$ with parameter assignments and integers $n$ such that $H$ has $J_n$ as a vertex-minor, the same formula $R$ gives an enclosure on $H$ of defect $d$, and $n-d$ is unbounded over these witnesses. Then $\mathcal C$ transduces all finite graphs in ordinary MSO. Its satisfiability problem is undecidable.

**Corollary.** The conclusion holds if a family of induced subgraphs of members of $\mathcal C$ has unbounded rank-width and admits enclosures of uniformly bounded defect by one fixed formula. Indeed [Geelen, Kwon, McCarty and Wollan, Theorem 1.1](https://arxiv.org/abs/1909.08113) force every fixed circle graph as a vertex-minor for sufficiently large rank-width. One can equivalently use unbounded clique-width by the inequalities of Oum and Seymour, *Approximating clique-width and branch-width*, Journal of Combinatorial Theory B 96 (2006), 514–528.

## Proof by pinning output coordinates

Local complementation at $v$ toggles edges among its neighbors. A vertex-minor uses local complementations and deletions. All deletions can be postponed, since restriction commutes with local complementation at a retained vertex.

A sequence of local complementations changes $L_A$ to the final graph space by invertible two-by-two maps, one per vertex, acting on its own pair of bits. For one step put $a=A e_v$ with $e_v$ the standard basis vector. Then
$$
 A'=A+aa^\top+\operatorname{diag}(a).
$$
Use $x'_v=x_v+y_v$ and $y'_u=y_u+x_u$ for each neighbor $u$ of $v$, leaving every other bit unchanged. If $y=Ax$ then $a^\top x=y_v$, $a_v=0$, and
$$
 A'x'=Ax+a y_v+a y_v+\operatorname{diag}(a)x=y'.
$$
Invertibility gives equality of the two transformed spaces. Composition uses just one of six invertible matrices per vertex, selectable by a fixed number of unary predicates.

Choose these maps on $H$ to expose a copy of $J_n$ as an induced subgraph of the graph with adjacency matrix $B$. The transformed enclosure $R'$ is MSO-definable by applying the guessed inverse maps pointwise to its arguments. It has dimension $m+d$ and contains $L_B$. Projection onto its first vector is onto, so
$$
 K=\{y:(0,y)\in R'\}\quad\text{has dimension }d,\qquad
 R'(x)=Bx+K.
$$

Project $K$ to $W$, obtaining $K_W$ of dimension $s\le d$. Choose $P\subseteq W$ of size $s$ such that restriction to $P$ is injective on $K_W$, by taking pivot columns of a basis matrix. Guess $P$ by a unary predicate. For every pair $i,j\in W\setminus P$ the true output for input $e_{b_{ij}}$ is zero on $P$. Every possible output in the enclosure vanishing on $P$ has the **same restriction to $W$** as that true output, because their difference projects into $K_W$ with zero restriction to $P$.

Choose any nonempty vertex set $D\subseteq W\setminus P$. To realize a desired graph on $D$, mark exactly those $b_{ij}$ corresponding to the desired edges by a further predicate $M$. For distinct $i,j\in D$ define adjacency by
$$
 \exists b\in M\ \exists Y\ 
 \bigl(R'(\{b\},Y)\ \land\ Y\cap P=\varnothing\
                 \land\ i\in Y\ \land\ j\in Y\bigr).
$$
The common coordinates just proved force the intended graph. Any guesses produce a finite undirected graph because the formula is symmetric and the endpoint guard excludes loops. False guesses therefore cannot give spurious positive answers to the satisfiability problem over all finite nonempty graphs. Select the induced subgraph $H$ by a further unary predicate and relativize quantifiers to it. Since $|W\setminus P|\ge n-d$, the outputs are arbitrary graphs.

Given a graph sentence, substitute the transduction for its edge predicate, relativize individuals and sets to the nonempty domain and existentially quantify the parameters. This reduces finite graph satisfiability to satisfiability on $\mathcal C$. For undecidability one can start with Trakhtenbrot's theorem on a single binary relation. In a simple graph use four disjoint unary colors for individuals, tuple vertices and two port sorts. Read an ordered pair from a tuple via length-two paths through one port of each sort. Every relation has such a representation using fresh tuple and port vertices per pair, including loops. Guess the colors and require at least one individual. Every guess defines a finite relation.

The proof only uses $n-\dim K_W$ unbounded. In particular the total defect may be much larger than $n$.


## An ordinary MSO construction of enclosures

Fix $r$ and a finite list of MSO formulas for binary relations with auxiliary unary parameters. Call a subset orderable by the list if one of those relations, for some parameter assignment, restricts to a strict total order there. This is an MSO test. Parity of the intersection of such a subset with any set $X$ is definable. Restrict the witnessed order to that intersection, guess an alternating coloring of consecutive elements and compare the endpoint colors, treating emptiness separately. Different subsets can choose entirely different orders and assignments.

For every tuple of up to $r$ distinct vertices with indicator $u$, form $D_u$, the symmetric difference of their open neighborhoods. This set is definable by a fixed Boolean expression for each tuple length. Whenever it is orderable by the list, impose on $X,Y$ the equation
$$
 u^\top y=|D_u\cap X|\pmod 2.
$$
The bounded tuple gives the left side directly. Universal quantification over tuples followed by local quantification of the order witnesses gives one ordinary MSO formula. This relation is a linear enclosure. Its equations say $y-Ax\in U^\perp$ for the space $U$ spanned by the qualifying $u$. Thus its defect is exactly the codimension of $U$.

Here are concrete sufficient conditions for bounded defect on any family of induced subgraphs of unbounded rank-width.

* Join vertices whose neighborhood symmetric difference is orderable by the list. For $r\ge2$ it suffices that this auxiliary graph has a bounded number of components. Pair equations along paths span the even vectors on each component, giving defect at most the component count. A component containing any vertex with an orderable neighborhood contributes zero defect by including its singleton equation. Thus one may allow arbitrarily many components provided only boundedly many lack such a vertex. Any fixed bound on sizes of the symmetric differences can be used, since sets of bounded size are individually orderable by unary colors.
* More generally suppose vertices admit an enumeration in which, except at boundedly many indices, each neighborhood is the symmetric difference of at most $r-1$ earlier neighborhoods and one orderable set. The corresponding tuple vectors are independent by their distinct last positions. This enumeration, the choices of predecessors and the local orders need not be supplied as global parameters.

Even when no full neighborhood can be ordered by the list, the missing parities need not be computed. The pinning step uses just one set $P$ for all queried columns.


## Exact rank on the tested coordinates

There is a sharper way to evaluate the projected defect for these equations. Let $M$ denote the product of local two-by-two maps, writing
$$
 M(u,Au)=(v(u),Bv(u)).
$$
Then
$$
 n-\dim K_W=\dim\{v(u):u\in U,\ \operatorname{supp}v(u)\subseteq W\}.
$$
In particular a qualifying tuple need not yield a vector supported on $W$ by itself. Arbitrarily many tuples can cancel each other's contributions off $W$. It suffices that the vectors obtained **after cancellation** span spaces of unbounded dimension.

To see the formula, use the alternating form on pairs
$$
 [(x,y),(u,w)]=x^\top w+y^\top u.
$$
Every invertible two-by-two binary map has determinant one and preserves the two-coordinate alternating form. Thus $M$ preserves its direct sum. The original enclosure is precisely the orthogonal complement of the space of pairs $(u,Au)$ for $u\in U$. Consequently $K$ consists of those $y$ orthogonal in the ordinary dot product to every $v(u)$ with $u\in U$. The annihilator of its coordinate projection to $W$ is obtained by padding a functional on $W$ by zero elsewhere and checking membership in the double orthogonal complement. This proves the formula.

For example, choose a basis matrix with rows $v(u)$ for a basis of $U$. Deleting its columns in $W$ reduces its rank by precisely the displayed quantity. This test ignores all unconstrained directions supported entirely outside the observation set. No basis, rank computation, local complementation sequence or cancellation witness has to be guessed by the logic.

## Scope and precedents

[Courcelle and Oum](https://doi.org/10.1016/j.jctb.2006.04.003) established the parity-counting form of Seese's conjecture by vertex-minor methods. [Blumensath and Courcelle](https://www.labri.fr/perso/courcell/Textes1/BC-Blumensath%282014%29.pdf) study MSO-definable orderings. The result here allows separate local order witnesses and incomplete parity equations. It leaves open whether unbounded rank-width always supplies enough independent coordinates of this kind. In particular the existence of the circle graph vertex-minor by itself does not give the stated bound on the projected defect.
