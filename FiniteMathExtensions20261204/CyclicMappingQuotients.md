# Rotation quotients of finite-circle mapping spaces

Let $C_j$ denote the face poset of a cycle of length $j$ with its downset topology. Let $m,n\ge4$, and consider the realization of the pointwise order poset of maps $C_m\to C_n$. A map has a winding number $w$ defined by its induced map of order complexes. The cyclic groups of rotations of the source and target act on the mapping space by precomposition and postcomposition.

**Theorem.** At every winding $w$ such that $|nw|<m$, the ordinary rotation quotient has the homotopy type of a circle. The homotopy quotient has type $S^1\times B(\mathbb Z/\delta)$, where $\delta=\gcd(m,nw)$. Every stabilizer is cyclic of order dividing $\delta$, and one of order exactly $\delta$ occurs at a vertex. When $|nw|=m$, the ordinary quotient is a point up to homotopy and the homotopy quotient has type $B(\mathbb Z/m)$. Here $B$ denotes the classifying space of a discrete group.

The same $\delta$ controls an exact character-weighted count of the rotation orbits of vertex labelings. For a residue $r$ modulo $m$, count the orbits for which the source projection of the stabilizer is annihilated by the character $b\mapsto\exp(2\pi i br/m)$. Put $k=m+nw$. If $\gcd(3,\delta)=1$, this count equals the number of words $(u_i)_{i=0}^{m-1}$ over $\{0,1,2\}$ with $\sum_i u_i=k$ and $\sum_i i u_i\equiv r\pmod m$. This includes every residue, winding and target length whenever $3\nmid m$. [Yoshise on homotopy classes of maps between finite circles](https://doi.org/10.2206/kyushujm.79.93) · [Dougherty-Bliss and Elizalde on weighted necklaces](https://arxiv.org/abs/2603.15830)

## Cubes and winding lifts

View a target vertex or edge as its set of incident vertices. An order map of face posets assigns target cells to the source vertices. For each source edge, replace its image by the union of the images of its two endpoints. This union lies in the original target cell and is a cell. The replacement is an idempotent order map on the mapping poset, below the identity and equivariant for both rotation groups. The comparison gives a deformation retraction on realization by the order-complex prism homotopy. The resulting poset is the face poset of the following cubical space $Q$: at each source vertex choose a target vertex or edge, with the union of the choices at every adjacent pair contained in a target edge or vertex. Its cubes are products of the chosen cells. Thus it suffices to compute the quotients of $Q$.

At a vertex of $Q$, consecutive labels differ by $-1,0,$ or $1$ modulo $n$. These increments have unique integer representatives and their sum is $nw$. They describe the degree of the resulting map of circles. For a fixed $w$, use the cubical space $K$ of integer heights with

$$
h_{i+m}=h_i+nw,\qquad |h_{i+1}-h_i|\le1 .
$$

The coordinates are $h_0,\ldots,h_{m-1}$, and we use all product unit cubes whose corners are admissible. Projection modulo $n$ gives the winding part $Q_w$ after quotienting by height translation by $n$. Indeed vertex labels lift after specifying one height, and each cube then lifts uniquely. On a source edge the choices in a cube lie in one target cell, and the two lifted coordinates occupy the unique compatible lift of that cell. This also shows that winding is constant throughout cubes.

If $|nw|<m$, the height graph is connected. To see this, for two heights $h,h'$ let $M=\max(h,h')$ coordinatewise, again admissible. From either height raise a pending coordinate by one when it has no lower neighbor. If this is impossible and a raise remains pending, each pending coordinate has a lower neighbor. That neighbor is pending, since $M$ changes by at most one across an edge. Following lower neighbors would give a directed cycle among pending coordinates. Such a cycle cannot backtrack, as the lift strictly decreases at every step. Hence it traverses the entire source cycle in one direction, and the lift changes by $m$ in absolute value, contrary to $|nw|<m$. Each successful raise decreases the finite sum of the remaining increments, so both heights connect to $M$.

The height graph is isometric in the integer grid with its sum-of-coordinate-distances metric. For two heights, the preceding paths to their maximum together have exactly the sum of their coordinate differences in absolute value. Coordinatewise medians preserve the inequalities, including the boundary inequality with twist $nw$. They therefore give medians of triples in this isometric subgraph. Its cubes are the unit product cubes, since every square in the integer grid consists of moves on two different coordinates and the square faces of a higher cube enforce the same coordinate directions. The median graph characterization now makes $K$ a CAT(0) cube complex. In particular $K$ is contractible and complete in its cubical metric, since it is a locally finite cube complex of bounded dimension with unit cubes. [Chepoi, Theorem 6.1](https://doi.org/10.1006/aama.1999.0677)

## Ordinary and homotopy quotients

On the height lift let $\theta$ add one to every height and let $\rho$ take $(h_i)_i$ to $(h_{i+1})_i$. These cubical isometries commute and $\rho^m=\theta^{nw}$. The displayed relation generates their relations when $|nw|<m$. In fact there exists an increment word of period exactly $m$ with the prescribed sum. For nonzero winding use one contiguous block of $|nw|$ increments of the appropriate sign, with the remaining increments zero. For zero winding use a single $1$, a single $-1$ and zeros elsewhere. If $\rho^b$ acts as a common height translation on every configuration, it fixes the increment word of this configuration, so $m\mid b$. The remaining relation is exactly the displayed one.

The resulting group of lifts is

$$
\Gamma=\mathbb Z^2/\langle(-nw,m)\rangle
\cong \mathbb Z\oplus\mathbb Z/\delta .
$$

Its quotient by $\langle\theta^n\rangle$ is the product of the two rotation groups. The action of $\Gamma$ on $K$ is proper because $\langle\theta^n\rangle$ has finite index and its nonidentity elements move all the height coordinates by unbounded distances as their exponent grows. An element fixing a point must have finite order. Otherwise some positive power lies in $\langle\theta^n\rangle$ and acts as a nonzero translation. Let $T$ be the finite torsion subgroup of $\Gamma$. It fixes a point of $K$ by the finite-group fixed-point theorem for complete CAT(0) spaces. Geodesic contraction toward this fixed point is $T$-equivariant, so $K/T$ is contractible. The residual infinite cyclic group acts freely and properly on $K/T$. Indeed, a lift of any point stabilizer can be modified by an element of $T$ to fix a point of $K$, in which case it already belongs to $T$. The quotient therefore has a contractible universal cover and fundamental group $\mathbb Z$, giving the ordinary homotopy type $S^1$. These cubical quotients have CW type after barycentric subdivision. [Bridson and Haefliger, CAT(0) geometry](https://doi.org/10.1007/978-3-662-12494-9)

Let $A$ be the finite group of source and target rotations and $EA$ a contractible free $A$-space. The homotopy quotient is $(EA\times K)/\Gamma$, using the projection to $A$ in the first factor. This space has a contractible free cover $EA\times K$, because the kernel $\langle\theta^n\rangle$ acts freely on $K$. It is thus a classifying space of $\Gamma$, with the claimed product type. At $|nw|=m$ there are $n$ labelings with all increments of the same sign, and no nontrivial cubes. The rotations act transitively and the stabilizer is the graph of a homomorphism from the source rotation group into the target rotation group. This gives the two types in the saturated case.

## Stabilizers and residue counts

At a vertex the source projection of its joint stabilizer is the cyclic group of rotations preserving its increment word. Each such rotation has a unique compensating target rotation, since specifying one label and all increments fixes the entire labeling. If the increment word repeats $s$ identical blocks, then $s$ divides both $m$ and its total increment $nw$. Conversely a block of length $m/\delta$ and total increment $nw/\delta$ can be chosen and repeated $\delta$ times. This gives a vertex with largest stabilizer. The point stabilizers of the action on the whole cubical model are likewise subgroups of $T$: lift an element fixing a point and then adjust it by a deck translation so that it fixes a point in $K$. This proves the stabilizer assertion throughout the space.

Quotienting labelings by target rotations identifies them with increment words. Adding one to each increment gives weight $k$ on ternary words. At a word fixed by a source rotation of order $d$, the fixed-word generating polynomial is $(1+X^d+X^{2d})^{m/d}$, with degrees divisible by $d$. Weighted Burnside averaging with the character $\exp(-2\pi i br/m)$ counts exactly the orbits with stabilizer annihilated by that character. The ordinary residue filter for ternary words gives, for the same character of order $d$, the polynomial

$$
\left(\prod_{\zeta^d=1}(1+\zeta X+\zeta^2X^2)\right)^{m/d}.
$$

It also has degrees divisible by $d$, since multiplication by a $d$-th root permutes the factors. If $3\nmid d$, the polynomial inside the power is
$(1-X^{3d})/(1-X^d)=1+X^d+X^{2d}$, because cubing permutes the $d$-th roots. When $\gcd(3,\delta)=1$, every order contributing at weight $k$ is coprime to three, since $d\mid\gcd(m,k)=\delta$. The two character averages therefore agree at that weight.
