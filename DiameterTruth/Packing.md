# A fixed positive gap after all changes of coordinates

There is an absolute $\eta>0$ with the following property in every infinite Hilbert dimension $\kappa$. For each simple graph $R$ on $\kappa$ there is a single vertex $f_R$ of [the diameter graph](Poles.md). Isomorphic graphs give orthogonally equivalent functions. Conversely if for some surjective affine isometry $A$

$$
\| f_R-f_S\circ A\|_\infty<\eta
\quad\text{or}\quad
\| f_R-(1-f_S\circ A)\|_\infty<\eta,
$$

then $R$ and $S$ are isomorphic. Even an abstract automorphism of the diameter graph taking $f_R$ to $f_S$ implies isomorphism. Consequently there are exactly $2^\kappa$ vertex orbits and one can select that many representatives separated by $\eta$ even after arbitrary realignments and output complements.

## A uniform polynomial test

Use the original Hilbert coordinates without the scale factor of [Frames](Frames.md). Put $u=\|x\|^2$ and

$$
B=(u-1)^2+\sum_i x_i^2(x_i-1)^2,
$$

$$
M_R=(u-1/2)^2+\sum_i x_i^2(x_i-1/2)^2+
\sum_{\{i,j\}\notin R,\ i\ne j}x_i^2 x_j^2.
$$

Use each unordered pair once. Let $L_R=B M_R$ and take

$$
f_R(x)=a(1-\exp(-L_R(x))).
$$

The series is entire by absolute majorants. A common positive $a<1/4$ suffices for the Lipschitz bound. Indeed the multilinear estimates in [Frames](Frames.md) give uniform polynomial bounds on the derivative, while $L_R\ge(u-1)^2(u-1/2)^2$. Thus $\exp(-L_R)\|\nabla L_R\|$ is bounded independently of $R$ and $\kappa$.

Its zero set $Z_R$ consists exactly of the basis points and the midpoints for edges of $R$. These are also the only points of approach to zero in the following uniform sense. For every $\epsilon>0$ there is $\eta_\epsilon>0$ independent of dimension and graph such that

$$
f_R(x)<\eta_\epsilon\quad\Longrightarrow\quad d(x,Z_R)<\epsilon .
$$

Otherwise take a sequence of counterexamples with function values tending to zero, varying the graph and dimension freely. On a subsequence either $B$ or $M_R$ tends to zero. In either case write $b=1$ or $1/2$ respectively. Then $u\to b$ and $\sum_i x_i^2(x_i-b)^2\to0$. Outside the indices with $|x_i-b|<b/2$ the squared mass tends to zero. Inside there are boundedly many indices and every retained value approaches $b$ uniformly. Thus their number is eventually $1/b$. In the second case the retained pair must be an edge since otherwise the last sum stays bounded below. This proves the assertion without compactness of a varying unit ball.

## Recovering the graph across a perturbation

Distinct members of $Z_R$ are separated by at least $1/\sqrt2$. All squared distances are multiples of $1/4$ between zero and two. Choose $\epsilon$ with $2\epsilon$ smaller than both the separation and the least positive difference between the square roots of these finitely many multiples. Use $\eta=\min(1/4,\eta_\epsilon)$. Complementation is impossible at this tolerance by the ranges. Uniform closeness makes every point of $A Z_R$ within $\epsilon$ of a unique point of $Z_S$ and conversely. These correspondences are inverse by separation. Distances must agree exactly by the finite gap.

In this metric a point is a basis point exactly when it is not the midpoint of two distinct points of the set. The basis points are extreme by their own coordinates. Every included midpoint is recognized by equality in the triangle inequality and equal half-distances. Thus the isometry recovers the incidence graph. Conversely a graph isomorphism permutes coordinates. For an abstract diameter graph automorphism the [pole theorem](Poles.md) gives the same conclusion directly. The poles containing $f_R$ record precisely its nonempty zero set on one sign and nothing on the other, forcing the matching sign for $f_S$.

## Counting

There are $2^\kappa$ isomorphism types of simple graphs on $\kappa$. For detail, color an initial ordinal of size $\kappa$ by an arbitrary subset. Replace each ordered comparison $i<j$ by a fresh length-three path from $i$ to $j$. Attach two leaves to its first interior point and three to its second. Attach four or five leaves to each original vertex according to its color. Deleting the degree-one vertices leaves original vertices of infinite degree and interior vertices of degree two. The original leaf counts give directions and colors. An isomorphism would preserve the well-order, whose only automorphism is the identity. The upper bound on the number of functions follows from values on a dense set of size $\kappa$. This completes both counts.

The positive gap concerns the chosen representatives under domain isometries. The larger abstract automorphism group is used only for the exact orbit statement.
