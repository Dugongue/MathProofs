# Transfinite tests on actual finite submatrices

The extension depth in [Depth.md](Depth.md) has a topological counterpart that uses all finite submatrices as tests. This matters because a special exhaustion might otherwise artificially delay failure.

Fix $k\ge1$ and $n=k+2$. In a countable zero-one matrix mark an identity block of size $n$ and let $D$ be the sphere of disjoint-support pairs on that block. At a fixed $0\le t<1/n$ let $Y_I$ be the expected-cost sublevel on a finite rectangular submatrix $I$ containing the block. Start with $E^0(I)$ equal to the homotopy classes of retractions of $Y_I$ to $D$ through retractions. Set

$$
E^{\alpha+1}(I)=\bigcap_{J\supseteq I}
\mathrm{res}^J_I E^\alpha(J),\qquad
E^\lambda(I)=\bigcap_{\alpha<\lambda}E^\alpha(I)
$$

at successor and nonzero limit stages respectively. The larger rectangles in the first formula are all finite.

**Theorem.** For every countable ordinal $\xi$ there is such a matrix for which the unique class on the marked block survives through stage $1+\xi$ and is absent at stage $(1+\xi)+1$. The same matrix works for all $0\le t<1/n$. The number of zeros per row and column is bounded by a constant depending only on $k$. Every finite rectangle containing the block admits a retraction. The full norm sublevel admits none.

## Two comparison principles

**Cofinal stages.** Suppose a directed system of restriction sets is tested by the displayed rule. Restricting the test to a cofinal directed subsystem leaves the survivors at retained indices unchanged. One inclusion follows by dropping tests. For the other, by induction every survivor in the cofinal subsystem restricts to a survivor at every smaller index in the full system. At a successor, given any requested larger index, take a cofinal index above both that request and the current cofinal index. Extend there at the preceding stage and restrict using induction. Limits follow by intersection.

**Direct limits of groups.** Let $H_i$ be a directed system of finitely generated abelian groups with direct limit $G$. Test the restriction sets $\operatorname{Hom}(H_i,\mathbb Z)$ by the same rule. Put $A_i=\mathrm{im}(H_i\to G)$. At every stage $\alpha\ge1$ the survivors at $i$ are exactly the pullbacks of $C^\alpha_G(A_i)$ as defined in [Depth.md](Depth.md).

To prove this at stage one, a survivor kills the kernel of $H_i\to G$ because each kernel element dies at some later index. For any finitely generated $K\le G$ containing $A_i$ choose $j\ge i$ with $K\subseteq A_j$. The kernel of $H_j\to G$ is finitely generated, so some $l\ge j$ kills that kernel simultaneously. An extension to $H_l$ pulls back to $H_j$ through $A_j$, giving the requested extension to $K$. Conversely an extension over each $A_j$ pulls back to an extension on $H_j$. After stage one all maps factor through the images. At successors use the same cofinality of the $A_j$ among finitely generated overgroups of $A_i$ and restriction stability. At limits use uniqueness of the factorization. This proves the principle. If all indices carry one compatible distinguished element and every functional must take value one on it, simply intersect the answer with that condition. Every extension of a normalized map is already normalized.

## Sphere models on the cofinal pieces

Take the group presentation of [Depth.md](Depth.md) for the decreasing-sequence tree of type $\xi$, with prime two. Use the bounded-incidence construction of [AllFinite.md](AllFinite.md) with the matrix recurrence as described at the end of [Prime.md](Prime.md). Each scalar generator is a sphere, the connecting graph is a tree, and each scalar equation is imposed by one $(k+1)$-cell with the prescribed degree coefficients. Use the root sphere for the marked block.

Choose cofinal finite pieces as follows. Take finitely many nodes and for each a finite prefix of its two-coordinate recurrences, including the terminal column and the equation $x_v=e u_{v,0}$. Include the referenced children with their initial columns, and include the finite connecting paths. Prefixes of length zero are allowed. Such pieces exhaust the construction. They can be chosen connected by adding finite paths in the tree and the finitely many intermediate nodes and columns they meet. In particular no further recurrence is required at a child added solely for its symbol.

Let $K_i$ be the resulting finite complex and $H_i=H_k(K_i;\mathbb Z)$. This group has exactly the retained presentation. The connecting graph collapses to a point and the homology boundary coefficients of the attached cells are the listed equation coefficients. The direct limit is $G$ since every generator and relation eventually occurs.

The finite presentations have independent relation rows and free cokernel. Indeed, retain the terminal column at each node as two free generators. Work upwards from child subtrees. Each preceding column is defined uniquely by its next column and previously determined child symbols, after which the initial column defines $x_v$. These successive definitions are integral eliminations with unit pivots. Isolated extra sphere generators, if any, are free. The root element is primitive, since the finite equations admit an integer functional taking it to one by [Prime.md](Prime.md).

For $k\ge2$ each such complex has the homotopy type of a wedge of $k$-spheres with the root as a specified summand. To justify this, its cell model is $(k-1)$-connected and has reduced homology only in degree $k$ by the row independence. Choose a basis of $H_i$ starting with the root. Represent it by maps of spheres using Hurewicz, with the actual root inclusion as the first one. The resulting map of a wedge induces an isomorphism on homology and is a homotopy equivalence by the simply connected homology form of Whitehead's theorem. Hence classes relative to the target are exactly the integer functionals on $H_i$ taking value one at the root. The comparison of pairs in [Classes.md](Classes.md) justifies passing through a homotopy equivalence on the total space and the root. For $k=1$ use $[K_i,S^1]=H^1(K_i;\mathbb Z)$. Maps agreeing with the identity on the root and inducing the same functional are homotopic relative to it, since their quotient lifts to a real-valued function which can be taken zero on the connected root circle. Existence with the required restriction follows by homotopy extension.

Now use the nonincidence matrix with all nonempty faces as columns. The simultaneous pair comparisons of [Spectra.md](Spectra.md) and [Classes.md](Classes.md) identify the retraction classes on the cofinal submatrices with these normalized functionals. The identification is natural because it is induced on homology by row projection and inclusion. Add the marked block itself to the cofinal family. Its row complex is the boundary sphere, its group is infinite cyclic, and its class is the functional of value one.

By the two comparison principles, its survival is exactly the intrinsic survival for the root in [Depth.md](Depth.md). That theorem gives the stated two stages. In particular stage one proves the assertion for every finite rectangle. A retraction on the complete space would give compatible classes surviving all stages by restriction, contradicting the specified failure. All dimensions, coefficients and template sizes other than the fixed $k$ are bounded independently of the chosen ordinal.
