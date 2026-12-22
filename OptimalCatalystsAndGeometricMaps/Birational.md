# Arbitrary projective schemes at a single quartic rank drop

A concise affine-linear quartic family can have **one** exceptional parameter where both border ranks fall by two. Even then the limits of the unique shortest schemes carry arbitrary projective schemes in a fixed locus, with all their nilpotents. The Euler characteristic of the **entire** exceptional fibre is #P-hard to compute. The family comes with its exact two-valued rank function.

We work over the complex numbers. Our inputs are the [mixed-product and graph theorems, Theorems 1, 4 and 5](../CatalystBoundsAndGeometricRealizations/Tensors.md) and [the section construction](../CubicSectionsAndQuadraticFlows/Sections.md). Compare [Ganz on computational universality and cubic rank](https://hexagonmath.org/2612.05202v1). We use the conventions for [blowing up](https://stacks.math.columbia.edu/tag/01OF) and [normal cones](https://stacks.math.columbia.edu/tag/062Z).

## A single exceptional parameter

Let $X\subseteq\mathbf P^n$ be given by forms $F_1,\ldots,F_s$ of the same degree $D\ge1$. This includes every projective scheme. Multiply homogeneous generators by all monomials needed to reach a common degree, which does not change the ideal sheaf on any standard chart. Write $x$ for coordinates on $\mathbb A^{n+1}$. Use a row
$$
 g=(F_1,\ldots,F_s,\ M_1,\ldots,M_l),
$$
where the $M$ are the degree $D+1$ monomials, or just the distinct $x_i^D x_j$ for all ordered pairs including repetitions of the index. Either list embeds $\mathbf P^n$, since on each pure-power chart all coordinate ratios occur.

Use the single-row quartic construction of the mixed-product theorem. It gives an affine-linear family of concise quartics with common symmetric and ordinary border rank $R+2$ off the origin and $R$ at the origin. Indeed the row vanishes exactly there. The shortest embedded schemes are unique at every point. The graph closure $Y$ of the generic shortest schemes is, over the parameter space, the closure of the graph
$$
 x\longmapsto [U:V]=[F(x):M(x)] .
$$
These identifications hold simultaneously in both slot conventions, for both middle flattening image graphs, and for every positive grouped power with ranks raised to that power. We study the scheme fibre $E=Y_0$. It parametrizes limits of schemes of generic length, longer than the shortest scheme at zero.

**Theorem 1.** Parameter dilation induces an action on $Y$ with a union of fixed components in $E$ isomorphic as a scheme to $X$. This part is selected by $V\ne0$. Its attracting scheme on $Y$ for dilation toward zero is the total space of the tautological line on $X$.

**Proof.** The action is $(x,[U:V])\mapsto(ax,[U:aV])$ for $a\ne0$, by density. On $V\ne0$ the projective direction of $V$ belongs to the monomial embedding by closure, so pure-power charts cover. On the chart $V_{x_i^{D+1}}=1$ put $t=x_i$ and let $z$ denote the affine direction coordinates, with $z_i=1$. The chart ring is
$$
 B[t,I/t]\subset B[t,t^{-1}],\qquad B=\mathbb C[z_j:j\ne i],\quad I=(F_j(z))_j .
$$
Indeed on the dense graph $x=tz$, $V=M(z)$, and $U_j=F_j(z)/t$, and these functions generate the displayed ring. The fibre is given by $t=0$. The action weights on $t,z,U$ in point coordinates are $1,0,-1$. Setting $U=0$ gives exactly $(B/I)[t]$: the relations $tU_j=F_j(z)$ give one inclusion and reducing Laurent coefficients modulo $I$ gives the converse. Fixed points impose also $t=0$. These charts glue by the usual line transitions. The complementary projective block $V=0$ is closed and invariant and cannot approach this part. More explicitly, an orbit over a test scheme extending into the selected chart at zero has its base point in the same chart locally, and the negative Laurent coefficients $U_j$ must vanish even on nonreduced tests. This proves the attracting assertion. $\square$

**Theorem 2.** The open subscheme $E\cap\{V\ne0\}$ is the normal cone of $X$ in $\mathbf P^n$ with its fibre coordinates twisted by the dual tautological line. More precisely, in local trivializations it has graded ring $\bigoplus_{k\ge0} I^k/I^{k+1}$ and its point coordinates are divided by the radial coordinate as above. For a regular immersion of codimension $c$ it is a vector bundle of rank $c$.

**Proof.** In the chart ring a coefficient at $t^{-k}$ for $k\ge0$ belongs to $I^k$, and every such coefficient occurs separately. Modulo $t$ it is determined precisely modulo $I^{k+1}$, while all positive powers disappear. Multiplication agrees with the associated graded product. On changing charts the local vector represented by the normal displacement is divided by the coefficient of the radial vector in the chosen tautological frame. This is the change rule for a linear map from that line to the normal direction. For a regular immersion the associated graded is the symmetric algebra of the conormal sheaf by the regular sequence theorem, giving the vector bundle. $\square$

## Whole fibres

**Theorem 3.** Suppose $F_1,\ldots,F_c$ cut out a nonempty complete intersection of codimension $c\ge1$ in $\mathbf P^n$. In the Grothendieck ring of varieties, using reductions and writing $\mathbb L$ for the affine line,
$$
 [E]=[\mathbf P^{c-1}]+\mathbb L^c[X].
$$
For integral singular cohomology $H^k(E)$ agrees with $H^k(\mathbf P^{c-1})$ below degree $2c$ and with $H^{k-2c}(X)$ from degree $2c$ onward, as groups.

**Proof.** The complement of the open in Theorem 2 is contained in the pure $U$ space $\mathbf P^{c-1}$. Every such direction occurs. Indeed at any closed point of $X$ the normal vector bundle has all $c$ coordinates free in the chart, so scaling the vector to infinity fills this projective boundary. The class follows by cutting and pasting. Compactly supported cohomology of the open bundle is shifted by $2c$ by the complex Thom isomorphism since $X$ is compact. The boundary has cohomology only through degree $2c-2$. The exact sequence of the closed boundary and its open complement gives both assertions. $\square$

**Theorem 4.** For $n\ge1$ and one nonzero form $F$ of degree $D$ with the full monomial list, $E$ is scheme-theoretically the projective cone with one vertex over the degree $D+1$ embedding of $V(F)$, including nonreduced hypersurfaces.

**Proof.** Put $S=\mathbb C[x]$, $\mathfrak m=(x)$ and $J=(F)+\mathfrak m^{D+1}$. The fibre algebra is $\bigoplus_k J^k/\mathfrak m J^k$. At power $k$, terms $F^{k-j}P$ with $P$ homogeneous of degree $(D+1)j$ have distinct ordinary degrees $Dk+j$ as $j$ varies. In this degree, membership in $\mathfrak m J^k$ for $j>0$ is exactly divisibility by $F^{k-j+1}$. Indeed only lower indices contribute and the index $j-1$ supplies every such multiple of the specified degree. At $j=0$ none contribute. Cancellation in $S$ identifies the fibre algebra with the polynomial extension by $U$ of the degree $D+1$ Veronese subring of $S/(F)$, with $U$ and the Veronese generators in degree one. Taking Proj proves the assertion. $\square$

**Theorem 5.** Classes of these single-drop fibres generate the whole localized Grothendieck ring of complex varieties as a ring after adjoining $\mathbb L^{-1}$. In fact $\mathbb L[X]$ for every projective variety is an integral linear combination of such fibres and the point.

**Proof.** For hypersurfaces this follows from Theorem 3 with $c=1$, also valid for an empty hypersurface in $\mathbf P^0$ by direct inspection. Write any proper nonempty closed projective subvariety as an intersection of finitely many hypersurfaces. Inclusion-exclusion for intersections expresses its class as an integral linear combination of classes of their nonempty-index unions, each again a hypersurface by multiplying equations. Projective space itself can be taken as a hyperplane. Finally a variety can be stratified into finitely many affine pieces by Noetherian induction and each piece is a difference of projective classes by projective closure. This proves generation. $\square$

## Counting without selecting a fixed locus

**Theorem 6.** Computing the topological Euler characteristic of the entire fibre $E$ is #P-hard under polynomial-time Turing reductions, even with rational affine quartic families, their exceptional parameter and their full border-rank function supplied. The same applies to the flattening image graphs.

**Proof.** Start from a simple graph $G$ on $n\ge1$ vertices. For $k=2,\ldots,n+2$ join $G$ to a clique on $k$ new vertices, including all cross edges, obtaining $H$ with $N=n+k$ vertices. Use the single equation
$$
 F=\prod_{ij\in E(H)}(x_i-x_j)
$$
in $\mathbf P^{N-1}$, orienting edges arbitrarily. Use the short monomial list. Theorem 3 gives $\chi(E)=1+\chi(V(F))$.

For each edge subset $A$ the corresponding hyperplane intersection has Euler characteristic equal to the component count $b(A)$ including isolated vertices, since it is projective space of dimension $b(A)-1$. Inclusion-exclusion gives
$$
 N+1-\chi(E)=\sum_A(-1)^{|A|}b(A)=P_H'(1),
$$
where $P_H$ is the chromatic polynomial, by inclusion-exclusion on the forbidden equalities for colorings. But
$$
 P_H(q)=q(q-1)\cdots(q-k+1)P_G(q-k).
$$
Thus division by $(-1)^{k-2}(k-2)!$ recovers $P_G(1-k)$. Interpolation at these $n+1$ arguments recovers $P_G(3)$, the #P-hard proper three-coloring count by [Dyer and Greenhill](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf) applied to the unlooped triangle.

The short monomial list has at most $N^2$ entries. Every row entry is a product of polynomially many linear forms, so no expansion of $F$ is necessary. In the affine pencil linearization a product is an entry of the inverse of a unit upper bidiagonal matrix with negatives of those forms on the superdiagonal. Use a separate such block per product, picking its first row and last column by constant selectors in the Schur complement. Hence the pencil and quartic have polynomial size and bit length, with the number of added unit pivots known. One may adjoin redundant unit triangular blocks carrying each parameter to ensure injectivity. The interpolated integers have polynomial bit length by the subset formula and the factorial bounds. This proves the reduction. $\square$

The hardness concerns the space of limiting schemes over a known rank drop. Neither computing the rank at the exceptional parameter nor counting the shortest schemes there is needed.
