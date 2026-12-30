# Cubic parametrizations on higher-genus curves by degeneration to graphs

Let $Y=V(f)\subset\mathbb P^{n-1}$ be any smooth cubic over an algebraically closed field of characteristic zero. For a smooth projective connected curve $C$ and a line bundle $L$ of degree $e$, consider the **full coefficient scheme**
$$
 Z(C,L)=\{x\in H^0(C,L)^n\mid f(x)=0\text{ in }H^0(C,L^3)\}.
$$
The zero tuple and tuples with base points are included.

**Theorem.** For a general pair $(C,L)$ of genus $g$ and degree $e$ in the following ranges, $Z(C,L)$ is an integral complete intersection with rational singularities.

| Genus | Degree | Number of variables |
|---|---|---|
| $g=1$ | $e\ge3$ | $n\ge53$ |
| $g=2$ | $e\ge5$ | $n\ge95$ |
| $g\ge3$ | $e\ge3g-3$ | $n\ge95$ |

Its dimension is
$$
 D=n(e+1-g)-(3e+1-g).
$$
Every ordinary jet scheme of length $N$ is integral of dimension $ND$. The projective coefficient scheme and the space of morphisms to $Y$ with pullback hyperplane bundle isomorphic to $L$ have rational singularities and dimension $D-1$. In genus one, for each fixed degree in the table the assertion holds on a general elliptic curve for **every** line bundle of that degree.

These are sufficient bounds. The lower-dimensional genus-zero case is treated in [Binary cubic maps](../BinaryCubicMaps/README.md). Here it is important to control the additional equations that close cycles. We do this by a dimension estimate for a graph with a distinguished vertex and its neighbours. The result concerns fixed-domain coefficients and the indicated morphism spaces. It does not assert rational singularities for the full higher-genus stable-map compactification.

## 1. Cubic equations on a graph

Write $T$ for the symmetric trilinear form defining $f$. For a finite simple graph $\Gamma$ with $v$ vertices and $a$ edges take one vector $x_i\in k^n$ per vertex. Impose the $c=v+2a$ equations
$$
 f(x_i)=0,\qquad
 T(x_i,x_i,x_j)=T(x_i,x_j,x_j)=0\quad(ij\text{ an edge}).
$$
We allow disconnected graphs. Suppose the maximum valence is at most $\Delta$ and
$$
 n>6\Delta^2+12\Delta+4 .
$$
We claim the scheme is an integral complete intersection with rational singularities. This gives the thresholds $53$ and $95$ for $\Delta=2,3$.

Write $B_N=k[t]/(t^N)$, where $N\ge1$. We count solutions with vectors in $B_N^n$ using cost to mean codimension in the ambient affine space of coefficients. We will prove cost at least $cN$, with strict inequality for jets whose centre has Jacobian rank below $c$.

We recall the homogeneous comparison used in [Cubic path jets, §1](../CubicPathJets/README.md). For homogeneous equations every component contains zero, so restricting to a linear subspace can only decrease the cost. Adding $s$ homogeneous scalar equations increases the cost by at most $s$. For possibly inhomogeneous equations, the cost is at least the cost of their highest homogeneous parts by projective closure and intersection with infinity. These statements also apply to positive weights, by replacing each scalar coordinate of weight $w$ by the $w$-th power of a variable of weight one, a finite surjective substitution.

We use one consequence repeatedly. If the graph bound $cN$ holds and the first $b$ coefficients of each vector in a vertex subset $S$ are prescribed, the cost in the remaining coefficients is at least
$$
 cN-3b\sum_{i\in S}(1+\deg_\Gamma(i)).
 \tag{1}
$$
Indeed write each prescribed vector as its prefix plus $t^b$ times a free vector. In each row count the occurrences $q$ of prescribed vectors, with multiplicity. The highest parts in the free variables include the original row at length $(N-bq)_+$, since all $q$ occurrences must use their free term. Extra coefficients beyond the lengths of the free vectors are unused and can be formally restored. Compared with full length, we discarded at most $bq$ scalar equations. The vertex row contributes three occurrences at a vertex, and the two rows of an incident edge contribute three there as well. This proves (1), including for adjacent prescribed vertices.

## 2. The cost of a relation at a vertex

Distinguish a vertex of degree $d$ with vector $x$ and neighbour vectors $y_1,\ldots,y_d$. There are $s=2d+1$ equations involving $x$. Their Jacobian with respect to $x$ alone has rows, up to nonzero constants,
$$
 T(x,x,-),\qquad T(x,y_i,-),\qquad T(y_i,y_i,-)\quad(1\le i\le d).
$$
For a solution in $B_N$ let $b$ be the largest of its $s$ Smith orders, counting a zero row in Smith form as order $N$. The numerical hypothesis ensures $s\le n$.

If $b\ge1$, the prefixes of length $b$ of $x,y_1,\ldots,y_d$ admit a primitive linear relation over $B_b$ among the displayed rows. Normalize one unit coefficient to one. There are finitely many choices of this index and at most $(s-1)b=2db$ parameters. For any fixed normalized relation, its vanishing imposes at least $n\lceil b/2\rceil$ conditions on those prefixes.

To prove the last assertion, restrict $x,y_i$ to constant scalar multiples of the same vector $w\in B_b^n$. The resulting relation becomes a scalar series times $T(w,w,-)$. Its constant coefficient as a scalar is a quadratic polynomial in the chosen multipliers, with the distinct monomials indexed by $x^2,xy_i,y_i^2$. It is nonzero as a polynomial by primitivity. Choose multipliers making the scalar series a unit. Smoothness of the projective cubic gives $T(z,z,-)\ne0$ for every nonzero $z\in k^n$. Hence $T(w,w,-)=0$ modulo $t^b$ is equivalent on points to $\operatorname{ord} w\ge\lceil b/2\rceil$. Homogeneous restriction gives the assertion. After allowing the relation to vary, the joint prefix cost is at least
$$
 n\lceil b/2\rceil-2db .
 \tag{2}
$$
There is no rank assumption on any individual polar quadric of $f$.

## 3. The remaining coefficients

Fix the neighbours completely and the prefix of $x$ of length $b$. On the stratum of largest Smith order $b$ the $s$ equations involving $x$ cost at least
$$
 s(N-2b)_+
 \tag{3}
$$
in the remaining coefficients of $x$. We give the lifting argument, since counting only equations with unit Jacobian could lose this estimate.

If $N\le2b$ the assertion is empty. Otherwise write $x=x_{<b}+t^b z$ and let $F(x)$ denote the $s$ equations, with neighbours fixed. Let $J_0$ be the derivative at $x_{<b}$. Work with arbitrary power-series lifts and put $J_0$ in Smith form by invertible row and column operations over $k[[t]]$. Its diagonal orders, truncated at $b$, are $a_i\le b$ since the derivative modulo $t^b$ is fixed by the prefix. Here truncation records every missing pivot as $b$ and when $b=0$ all $a_i$ are zero. After the row operation each row of $J_0$ is divisible by $t^{a_i}$.

Apply the same row operation to $F(x_{<b}+t^b z)$. In row $i$ all terms varying with $z$ are divisible by $t^{b+a_i}$, since the quadratic and higher Taylor terms are divisible by $t^{2b}$. If a solution exists, the constant term in that row is divisible by $t^{b+a_i}$ as well. Divide the row by this power and keep the common length $N-2b$. The resulting Jacobian in $z$ at any solution of the stratum has independent rows modulo $t$. Indeed its rows are those of the transformed derivative at $x$, divided by $t^{a_i}$. The original derivative has Smith orders exactly the $a_i$ since its truncation agrees with $J_0$ and none exceeds $b$. The minimal valuation of its maximal minors is therefore $\sum_i a_i$ on power-series lifts. Removing the row powers gives a unit minor. This use of minors is over the power-series ring, even if their original valuations exceed $N$. Individual Smith orders below $N$ are fixed by reduction modulo $t^N$.

Consequently the first layer of the divided equations cuts codimension $s$ at these centres and each following layer imposes $s$ independent linear conditions on the new coefficients. Only the first $N-2b$ layers of $z$ are needed. This proves (3).

## 4. Induction on the graph

The empty graph has cost zero. On a graph with at least one vertex the jets with centre of full Jacobian rank cost $cN$ wherever they exist. If the centre has deficient rank, choose a nonzero relation among all the scalar Jacobian rows there. Some row with nonzero coefficient belongs to a vertex equation or an edge equation. Choose that vertex or either endpoint of that edge. Restricting the relation to derivatives in this vector alone gives a nontrivial relation among the $s$ rows of §2. Thus the corresponding $b$ is at least one. It suffices to bound these finitely many choices of vertex and order.

First count the joint prefixes in (2). Next delete the distinguished vertex and count all remaining graph coefficients subject to the smaller graph equations and the prescribed neighbour prefixes. By induction and (1) their cost in these remaining variables is at least
$$
 (c-s)N-3b\sum_{i\sim x}\deg_\Gamma(i)
 \ \ge\ (c-s)N-3bd\Delta .
$$
Here the degree in the deleted graph has dropped by one at every neighbour. Finally the rest of $x$ costs at least (3). The total is at least
$$
 cN+n\lceil b/2\rceil-
 b(2d+3d\Delta+2s)
 \ \ge\ cN+b\big(n/2-3\Delta^2-6\Delta-2\big)>cN.
$$
This completes the induction. The subtraction of prefix losses is valid for all orders, including $b=N$.

The length-one estimate and the number of equations give pure expected codimension and a complete intersection. At length two the strict bound over deficient centres forces singular codimension at least two, since the tangent fibre there has dimension at least one more than expected. Serre's criterion gives normality. Homogeneity gives connectedness, hence integrality. For every length the smooth-centre jets are irreducible of expected dimension, and the strict bound excludes any further component. The jet scheme is a generically smooth complete intersection, hence reduced. By [Mustaţă's jet criterion](https://arxiv.org/abs/math/0008002) the original graph scheme has rational singularities.

## 5. Producing curves and line bundles

Choose a connected simple graph with $e$ edges, maximum valence at most three and first Betti number $g$. Use a cycle for $g=1$, so the maximum valence is two. For $g=2$ use the complete graph on four vertices with one edge removed, giving five edges. For $g=3$ begin with the complete graph on four vertices. Replacing a trivalent vertex by a triangle with its three outgoing edges attached separately increases the genus by one and the edge count by three. This produces trivalent simple graphs with $3g-3$ edges for all $g\ge3$. Subdividing edges increases the edge count one at a time with no genus change. In all these constructions the valences are two or three.

Use one copy of $\mathbb P^1$ of line-bundle degree one for each edge. At a bivalent vertex identify the two corresponding endpoints to make a node. At a trivalent vertex insert another projective line of degree zero and attach the three corresponding endpoints at distinct points on it. The resulting connected nodal curve $C_0$ has arithmetic genus $g$ by its dual graph. Let $L_0$ have the specified multidegrees, with compatible fibre identifications at the nodes. A global section is freely specified by one scalar at each graph vertex. Indeed it is constant on the inserted components, and on each edge line the two endpoint values determine a unique linear section. For $L_0^3$ there are in addition two interior coefficients on each edge. Thus
$$
 h^0(L_0)=v=e+1-g,\qquad
 h^0(L_0^3)=v+2e=3e+1-g .
$$
Both first cohomology groups vanish by Riemann–Roch. In these coordinates the coefficient equations on $C_0$ are exactly the graph equations, with the two mixed polar terms on each edge up to nonzero scalars. The graph estimate applies to this entire affine scheme.

## 6. Passing to a general pair

The nodal pair admits smoothings with its line bundle. For instance add distinct smooth markings to stabilize all components. Deformations of the pointed nodal curve are unobstructed with independent node smoothing parameters, and the obstruction group $H^2(C_0,\mathcal O_{C_0})$ for the bundle vanishes. Use an irreducible smooth chart of the stack of these pointed curves with a line bundle near the chosen pair. Its smooth-curve locus dominates the moduli of smooth pairs: the chart can be taken smooth over the stack, and the smooth-pair stack is irreducible by irreducibility of the moduli of smooth curves and the smooth relative Picard space with irreducible degree-$e$ fibres. For genus one keep a marking before forgetting the auxiliary markings. Forgetting the markings is smooth and surjective on smooth curves. These are the usual deformation and irreducibility results for [moduli of curves](https://stacks.math.columbia.edu/download/moduli-curves.pdf).

By the two vanishings in §5, the spaces of sections form vector bundles of the displayed ranks after shrinking the chart. Their cubic coefficient equations vary algebraically and remain homogeneous. At each fixed length $N$ the conditions defining the jets, with or without the maximal Jacobian minors at the centre, are homogeneous in the jet variables. Relative projectivization bounds the dimensions at the geometric generic point by those on the special graph. In particular the geometric generic point satisfies **all** the estimates of §4. That argument gives geometric integrality, the complete intersection property and rational singularities there.

We explain why the statement holds on a nonempty Zariski open, without intersecting infinitely many jet conditions. Shrink the base so that the affine coefficient family is flat with geometrically integral fibres of the indicated dimension. This follows by generic flatness and constructibility of geometric integrality, and the equation count gives the complete intersection property. Take a projective resolution of its generic fibre and spread it out over a further open. After shrinking, the source is smooth over the base with geometrically integral fibres and the map is proper and birational on every fibre, by spreading out the isomorphism on dense opens. On the generic fibre the pushforward of the structure sheaf is the structure sheaf and all higher direct images vanish. These properties hold over a smaller open by coherence, properness of the resolution over the coefficient scheme and constructibility of the images of the finitely many supports in the base.

For the fibre assertion one can work over an affine open of the base trivializing the coefficient bundles. The target is affine over it. Take a finite affine cover of the resolution, with affine intersections by separatedness. The Čech complex of the structure sheaf consists of flat modules over the base since the source is smooth there. Its only cohomology is the coordinate ring of the coefficient family in degree zero, flat over the base. Thus tensoring with each residue field preserves this description by the bounded flat complex calculation. On each affine target fibre this is exactly the required vanishing and structure-sheaf equality. This proves rational singularities over an open. The image of this open in smooth-pair moduli contains a nonempty open, and the conclusions on jets then follow from the jet criterion and the complete intersection property.

A general $L$ in the ranges of the theorem is generated by global sections. For instance $L_0$ is generated by the endpoint description, and this property persists by properness and base change. Two general sections then have no common zero on the smooth curve. The cubic $Y$ contains a line: through a fixed smooth point the tangent directions satisfying the remaining quadratic and cubic conditions form a nonempty projective intersection by dimension. Composing the pencil with such a line gives a basepoint-free tuple, so the morphism open of the projective coefficient scheme is nonempty. The same torus product argument as in [Binary cubic maps, §3](../BinaryCubicMaps/README.md) gives the projective and morphism assertions. Finally on an elliptic curve translations act transitively on degree-$e$ line bundles, since multiplication by $e$ on the elliptic curve is surjective. Thus once one such pair on the curve works, every line bundle of that degree works.
