# Higher homology as a lower bound on independent threshold factors

Fix $n\ge1$. Take $n$ finite Boolean matrices with nested row neighborhoods, take their entrywise AND on independent pairs of indices (the Boolean Kronecker product), and then restrict to arbitrary lists of joint rows and columns. Equivalently the resulting relation has a representation

$$
a\sim b\quad\Longleftrightarrow\quad a_i\le b_i\quad(1\le i\le n)
$$

for finite lists $A,B$ in $\mathbb R^n$. Indeed order each factor's rows from largest to smallest neighborhood and use the last allowed row as column threshold. Conversely compress each finite coordinate alphabet by rank. This is an intersection of $n$ Ferrers relations.

The row Dowker complex has as nonempty faces the subfamilies of rows with a common allowed column. Ignore isolated rows. All homology below uses integer coefficients. For background see [Dowker nerves](https://doi.org/10.1007/s41468-019-00028-9) and the related order-dimension bound for finite lattices of [Reiner and Welker](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/ReinerVictor/Reiner26.pdf#page=1).

**Sharp thresholds over the indicated family**

| Phenomenon | Least number of factors |
|---|---|
| Nonzero reduced $H_j$, $j\ge0$ | $j+2$ |
| Nontrivial torsion in $H_j$, $j\ge1$ | $j+4$ |
| Nonzero cup product of $k$ classes of positive degree, $k\ge1$ | $k+2$ |

The first threshold already holds for powers of the same three-entry binary triangle. For the other two the finite threshold alphabet may grow. Every finite abelian group occurs as a direct summand in the torsion construction.

## The projection argument

Assume there is an edge. Put $X=\uparrow A\cap\downarrow B$, a finite union of compact boxes $[a,b]$ for comparable pairs. Cover it by the sets $X_a=\{x\in X:x\ge a\}$. Each nonempty intersection is star-shaped at the coordinatewise maximum of the participating rows. Indeed a point lies below some allowed column and the segment down to the maximum stays below that column. The nerve is precisely the row complex. The finite polyhedral nerve lemma applies after common subdivision.

Project along the all-ones vector onto $H=\{z : \sum z_i=0\}$. Over $z$ the allowed offsets form the interval with endpoints

$$
\min_{a\in A}\max_i(a_i-z_i),\qquad
\max_{b\in B}\min_i(b_i-z_i)
$$

when the first is at most the second. Both are continuous. The midpoint defines a section, and linear motion in each fibre gives a deformation retraction to its graph. Thus the row complex has the homotopy type of a compact polyhedron in $\mathbb R^{n-1}$.

For $n=1$ it is contractible when nonempty. Otherwise Alexander duality in the one-point compactification gives vanishing of reduced homology in degrees at least $n-1$. The degree $n-2$ group is free with rank the number of bounded complementary components. The degree $n-3$ group, when applicable, is torsion-free as it comes from first cohomology of the complement. This proves both homology lower bounds. Universal coefficients also give vanishing of cohomology in degrees at least $n-1$, bounding positive-degree cup length.

## Sharpness for holes

Use the binary triangle with only $11$ forbidden. Joint indices are subsets of $[n]$ and adjacency is disjointness. Retain the singleton subsets on both sides. A row family has a common neighbor exactly when it misses some element. This gives the boundary of the $(n-1)$-simplex. More generally every finite simplicial complex on $n$ vertices is obtained using singleton rows and columns complementary to facets.

For a fixed nonrectangular nested matrix, choose two distinct nonempty nested rows, a common column and a distinguishing column. The resulting triangle in each copy gives exactly the same onset $j+2$.

## Realizing retracts

Let $K$ be a compact subset of $H$ admitting a neighborhood retraction. Cover $K$ by finitely many small closed axis-aligned boxes $[a_l,b_l]$ in $\mathbb R^n$, each meeting $K$, with side lengths at most $\delta$. Use all their lower and upper corners as the two lists. Then $K\subseteq X$. For $a_i\le x\le b_j$, the coordinate sum of $x$ lies between $-n\delta$ and $n\delta$. Since $x-a_i$ is nonnegative, its sup norm is at most $2n\delta$. Thus $x$ lies within $(2n+1)\delta$ of $K$, even for cross pairs of corners. For sufficiently small $\delta$ the retraction restricts to $X\to K$. Homology of $K$ splits off that of $X$, and its cohomology ring injects. The nerve equivalence transfers both conclusions. The corners use only finitely many levels, so the same sufficiently large finite triangular matrix can be used in every factor.

For any $m\ge2$ embed the mapping cone of the degree-$m$ map of the circle in the four-sphere. Use

$$
S^4\cong\partial(D^2\times D^3)=(S^1\times D^3)\cup(D^2\times S^2).
$$

In the first piece take $(z^m,(tz,0))$ for $|z|=1$ and $0\le t\le1$, identifying $\mathbb R^3$ with $\mathbb C\times\mathbb R$. This is the mapping cylinder since exactly the bottom fibres are identified. In the second piece cap the outer circle by $(w^m,(w,\sqrt{1-|w|^2}))$ for $|w|\le1$. The disk is embedded by its second component and meets the cylinder exactly in the common boundary. The compact union is the asserted cone, with $H_1=\mathbb Z/m$ by the cellular boundary map. Remove an outside point to embed in $\mathbb R^4$. Suspending $j-1$ times embeds a space with $H_j=\mathbb Z/m$ in $\mathbb R^{j+3}$. These spaces are homeomorphic to finite polyhedra and hence are neighborhood retracts in Euclidean space. Disjoint small copies realize any finite direct sum. Apply the construction with $n=j+4$.

For cup length embed the $k$-torus as a hypersurface in $\mathbb R^{k+1}$. Start from a plane circle. A smooth orientable hypersurface in one extra ambient dimension has a trivial rank-two normal bundle, so the boundary of a small tubular neighborhood is its product with a circle. This proves the embedding by induction. The product of the $k$ coordinate classes is nonzero. Apply the retraction with $n=k+2$.

## Computational meaning

Nested row neighborhoods make the nonempty row complex a simplex, since the smallest nonempty neighborhood gives a common column. Therefore any of the nonvanishing witnesses above forces incomparable rows. Two such rows and distinguishing columns give a disconnected two-entry restriction and hence multiplication in [the support comparison model](Invariant.md).

If restrictions are allowed, this is already exact in reduced degree zero. A relation has incomparable row neighborhoods exactly when some restriction has nonzero reduced $H_0$. Higher classes certify a minimum number of nested factors needed to realize the relation. They do not by themselves imply a higher quantifier complexity. A triangle square already reaches existential universality.