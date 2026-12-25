# Topology and information in the minimal graph spectrum

A graph spectral point is a normalized positive evaluation of nonempty finite graphs additive under disjoint union, multiplicative under strong product and monotone under maps preserving distinct nonadjacent pairs. Thus $`1\le f(G)\le |V(G)|`$. Write $`X`$ for their compact space in pointwise topology and $`M`$ for its pointwise minimal elements. The [context theorem](Contexts.md) identifies their role in ordinary capacity comparisons.

We prove three results.

* $`M`$ is a completely metrizable absolute retract containing a retract homeomorphic to the Hilbert cube.
* The uniform capacity function and supplying a dense sequence in $`M`$ are equivalent under uniform oracle reductions.
* One fixed graph takes prices of every Turing degree on $`M`$. For each set $`B`$ computing the halting set we can even arrange for the **entire** evaluation to have precisely degree $`B`$, already visible on this graph. The points all minimize the same product objective. That objective itself has integer capacity.

## Extension theorem

Suppose more generally that $`X`$ is a nonempty compact subset of $`\prod_{i\ge1}[1,b_i]`$ such that for $`f,g\in X`$ and $`0\le t\le1`$ some $`h\in X`$ satisfies

```math
h_i\le f_i^{1-t}g_i^t\quad\text{for all }i .
\tag{1}
```

The graph spectrum satisfies (1) by [Vrana's convex interpolation](https://arxiv.org/abs/1903.01857). The interpolated log value is a maximum over distributions of an affine interpolation, bounded by the same interpolation of the separate maxima. On vertex-transitive graphs equality holds since uniform distributions maximize both.

The nonminimal points are a countable union of compact sets. Witness $`g\le f`$ with $`g_i\le f_i-1/n`$ and project the corresponding closed set in $`X^2`$. Thus $`M`$ is a $`G_\delta`$ in a compact metric space and is completely metrizable.

For any $`u`$ in the ambient box and real $`p\ge1`$ minimize

```math
F_{p,u}(f)=\sum_{i\ge1} c_i(f_i/u_i)^p,\qquad c_i=2^{-i} b_i^{-i}.
```

Continuity is joint for bounded $`p`$ by a geometric tail after $`i\ge p`$. The minimizer $`R(p,u)`$ is minimal and unique. Strict improvement decreases the sum. For distinct minimizers use (1) at their midpoint and strict arithmetic-geometric mean in a differing coordinate. Compactness and uniqueness give continuity. When $`u`$ dominates some point of $`X`$, comparison against it gives

```math
R(p,u)_i\le u_i\big((\sum_j c_j)/c_i\big)^{1/p}.
\tag{2}
```

Let $`A`$ be a nonempty closed subset of a metric space $`Y`$ and $`a:A\to M`$ continuous. For each $`y`$ outside $`A`$ put $`d(y)=\operatorname{dist}(y,A)`$ and choose $`x_y\in A`$ at distance less than $`2d(y)`$ from $`y`$. Use a locally finite partition of unity on the complement subordinate to the balls of radii $`d(y)/4`$, by the partition of unity theorem for metric spaces. Associate each partition element to a center $`y`$ of a containing ball. At $`z`$ outside $`A`$ take the coordinatewise geometric average $`u(z)`$ of the corresponding $`a(x_y)`$ with these weights. It is continuous, and repeated application of (1) supplies a competitor below it. As $`z`$ approaches $`x\in A`$, all contributing $`x_y`$ tend uniformly in distance to $`x`$, hence $`u(z)\to a(x)`$ coordinatewise.

Use $`R(1+1/d(z),u(z))`$ outside $`A`$ and $`a`$ on $`A`$. By (2) every cluster point at $`x`$ lies below $`a(x)`$ and must equal it. This proves continuous extension. For empty $`A`$ use a constant. This is the absolute extensor property for metric spaces, giving the claimed absolute retract and in particular contractibility.

## A dense sequence with the power of the capacity oracle

Enumerate all nonempty finite graphs, put $`b_i=|V(G_i)|`$, and take all $`R(p,u)`$ with integer $`p`$ and rational centers on a finite initial segment, equal to $`b_i`$ thereafter. These are dense in $`M`$. Given $`f\in M`$, choose increasing initial segments and rational centers converging to $`f`$ from above, allowing equality. Let $`p`$ tend to infinity. Inequality (2) forces convergence to $`f`$.

A capacity oracle supplies each of these points uniformly. Finite partial sums are rational positive combinations of powers of graph evaluations. Their minima are ordinary capacities divided by an integer after clearing denominators, by [Zuiddam's theorem](https://arxiv.org/abs/1807.00169). The uniform tail computes the minimum of $`F_{p,u}`$. This recovers the unique point. Indeed the spectrum is a closed subset of a product of rational intervals given by enumerable closed conditions. The defining identities and each witnessed monotonicity relation give such conditions. Empty intersection with an additional effectively closed condition is recognizable by a finite subcover of the box by excluded rational cylinders. Coverage by finitely many such cylinders is decidable by subdivision in the finitely many affected coordinates. The objective sublevel at the known minimum is another closed condition relative to its value oracle. To approximate a coordinate of its unique point search for an open rational interval of the required width with empty remaining intersection outside it. Conversely a dense sequence gives decreasing upper approximations to the minimum of every graph evaluation, since a minimizing point can be chosen minimal. Finite codes give increasing lower approximations. This proves the oracle equivalence.

## A Hilbert cube of minimal points

Use the infinite sequence of transitive pairs and the prices $`U_i,V_i`$ of [the realization theorem](Spectra.md). Use a separate index $`j`$ for the graph enumeration in the preceding section. For every $`x\in[0,1]^{\mathbb N}`$ there are points satisfying

```math
\log U_i=x_i,\qquad \log V_i=-x_i\qquad(i\ge1).
\tag{3}
```

Indeed the finite realizations give the finite intersection property. Each such fiber is compact, stable under the interpolations in (1) coming from Vrana's theorem, and closed downward within the spectrum because $`U_iV_i\ge1`$. Use the strictly increasing objective

```math
F(f)=\sum_{j\ge1}2^{-j} f(G_j)/|V(G_j)|.
```

It has a unique minimizer $`s(x)`$ on the fiber by the midpoint argument, and this point belongs to $`M`$.

Restrict to $`x_i=1/2+2^{-i-2}z_i`$ for $`z\in[0,1]^{\mathbb N}`$. If $`x,y`$ are in this smaller box and $`t=4\|x-y\|_\infty>0`$, then $`t\le1`$ and $`w=x+(y-x)/t`$ belongs to the full cube. Interpolate $`s(x)`$ with a point over $`w`$ in proportion $`t`$. Equality of log interpolation for the transitive tests gives a point over $`y`$, and (1) and arithmetic-geometric mean give

```math
F(s(y))\le (1-t)F(s(x))+t .
```

In particular the optimal value has modulus $`4\|x-y\|_\infty`$ by symmetry. On the smaller box the sup norm induces the product topology. A convergent sequence of centers can have only the required minimizer as cluster point of its chosen points by continuity of value, closedness of (3) and uniqueness. This proves continuity of the section. The map reading $`\log U_i`$, subtracting $`1/2`$, multiplying by $`2^{i+2}`$ and clipping to $`[0,1]`$ is a continuous left inverse. Composing with the section gives a retraction, even from the full spectrum.

Every point of this copy minimizes $`P_i\boxtimes Q_i`$ for **every** $`i`$, since the product price is $`N_i`$ and a diagonal code attains it. Its price on the fixed graph $`Q_1`$ is $`b_1 2^{1/2+z_1/8}`$. Thus every Turing degree occurs on that single coordinate. For a set $`B`$ one may take $`z_1=\sum_{e\in B}2\cdot 3^{-e-1}`$ and the other $`z_i=0`$. There is a strict gap at each step in reading the ternary digits with the preceding digits known.

## The information cost of the section

For centers in the smaller box the section is uniformly computable from $`z`$ and the halting set together. Indeed approximate the center in sup norm by rational centers with an eventually constant tail $`1/2`$, using the shrinking widths. For each such rational center the fiber (3) is effectively closed uniformly, with no oracle. The primes in the complementary construction can be fixed by choosing the least successively larger primes satisfying the explicit strict rational inequalities there, after exponentiation. Its minimum of $`F`$ is lower semicomputable by the finite subcover argument applied to rational sublevels. A halting oracle therefore approximates it, uniformly in these rational centers. The modulus just proved transfers these approximations to the desired center. The fiber at that center is effectively closed relative to $`z`$, and adjoining the optimum sublevel recovers the unique point by the same interval argument as before.

Consequently every degree above or equal to the halting degree occurs as the degree of a whole minimal spectral point. Here computation of a point means the ability to approximate prices on arbitrary finite graphs to arbitrary specified precision. In fact the section on the entire Hilbert cube and its inverse give reductions with just the fixed halting oracle on the forward side. Choosing $`z`$ to carry halting information places it in a minimizing evaluation. The ordinary minimum of the product is still the integer $`N_i`$ and the ordinary minimum of $`Q_1`$ is $`b_1`$ by the opposing price construction.
