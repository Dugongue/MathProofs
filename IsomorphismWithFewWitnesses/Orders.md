# Upper order certificates on graphs with large orbits

Fix rationals $0<\delta<\epsilon<1$ and an integer $k\ge1$. Polynomial degrees can depend on these fixed parameters. Write $a(Z)=|\operatorname{Aut}Z|$.

## Theorem

Each condition is equivalent to $\mathrm{GNI}\in\mathsf{FewP}$ and hence to the [adaptive containment](Reduction.md).

1. There is a promise FewP test on a graph $Z$ on $N$ vertices with a supplied subgroup $J\le\operatorname{Aut}Z$. Accept at equality. Reject if the index is $d^t$ for integers $d\ge2$ and $t>N^{1-\epsilon}$. Neither integer has to be supplied.
2. There is a polynomial-time test taking $Z$ and a polynomial-length proof word, returning an integer estimate $U$ on acceptance. Every accepted estimate satisfies $U\ge a(Z)$. The number of accepting **words** satisfying
   $$
   U\le 2^{\lfloor N^{1-\epsilon}\rfloor} a(Z)
   $$
   is between one and a polynomial in $N$. There is no ambiguity restriction on larger estimates.

Both tests need only work on connected plain graphs of diameter at most two and minimum degree at least $N/2$ with these properties of the full group.

* There are at most $N^\epsilon$ orbits on ordered $k$-tuples, repetitions allowed. Each orbit has size greater than $N^{1-\epsilon}$.
* The rational span of the permutation matrices on vertices has dimension at least $(1-N^{-\delta})N^2$.

For item 1 one may require both promises of $J$ as well. The same equivalences hold with a unique word in place of polynomially many words and UP in place of FewP. Dropping the multiplicity bound gives equivalence to GNI in NP.

## Amplifying one proposed table

The [earlier large gap test](../GraphIsomorphismAndOrderBits/Certificates.md) repeats independently marked pairs. For bounded ambiguity we amplify the index of a **single proposed table** and permit the copies themselves to move.

To test fullness of a proposed $H\le G=\operatorname{Aut}X$, replace the colored graph $X$ by a connected plain graph $A$ whose automorphisms are precisely the unique extensions of those of $X$. For example add two differently colored dummy vertices, remove colors by the private paths of [Theorem 1](Reduction.md) and add a universal vertex. No old vertex was universal because it missed a private endpoint at another vertex. Extend the generators of $H$ by the same construction. Let $s=|A|>1$.

Take $t$ disjoint copies of $A$, add $u$ isolated vertices, and complement the whole graph to form $Z$. Its full group and the subgroup supplied to the test are respectively
$$
 (G^t\rtimes S_t)\times S_u,\qquad J=(H^t\rtimes S_t)\times S_u.
$$
Indeed the components before complementation determine the copies. Consequently
$$
 [\operatorname{Aut}Z:J]=[G:H]^t.
$$
The group $J$ has explicit polynomial-size generators, using generators on one copy and the two symmetric groups. For $u\ge st$ we have $N=st+u$, diameter at most two and minimum degree at least $N/2$.

The copy permutations and permutations of singletons alone give each $k$-tuple orbit size at least $\min(t,u)$. A pattern of equalities of component indices together with the $k$ local positions determines the orbit under these permutations, using a special local position for a singleton. Thus even $J$ has at most $k^k(s+1)^k$ tuple orbits.

On the singleton block the differences of permutation matrices span the matrices with all row and column sums zero. Interchanging the images of $j$ and $u$, initially $i$ and $u$, gives the difference
$$
 (e_i-e_u)(e_j-e_u)^{\mathsf T}\quad (i,j<u)
$$
up to sign, with zero on the rest. This gives dimension at least $(u-1)^2$ for the span on all vertices.

Choose positive integers $b,c$ with
$$
 b(1-\epsilon)<c<c+1<b(1-\delta),\qquad b\epsilon>k.
$$
This is possible for sufficiently large $b$. Put $t=(s+C)^c$ and $u=(s+C)^b$ for a sufficiently large constant $C$. Since $N\le 2u$, these strict inequalities ensure
$$
 t>N^{1-\epsilon},\qquad k^k(s+1)^k\le N^\epsilon,\qquad
 N^2-(u-1)^2\le2N(st+1)\le N^{2-\delta}.
$$
The large span thus coexists with uncertainty about a much smaller part of the graph.

Item 1 now certifies fullness with a single use of its verifier. For item 2 accept just the words with
$$
 U\le |J|\,2^{\lfloor N^{1-\epsilon}\rfloor}.
$$
At equality these are exactly the words with controlled ambiguity. At a proper subgroup the true order already exceeds the cutoff. The proposed subgroup itself supplies the lower estimate. The fixed rational exponent permits the floor to be computed by integer power comparisons.

Conversely, from GNI in FewP, [Theorem 1](Reduction.md) certifies a unique table with polynomially many auxiliary proofs. Compare that table with $J$ for item 1 or return its order for item 2. This preserves the other two multiplicity conventions.

## Cyclic motion of the copies

If the span and higher tuple conditions are omitted, one can retain large vertex orbits with just a cyclic group moving the copies. Give $A$ a new root adjacent to all its vertices. Arrange $t\ge3$ copies along a directed cycle of the new roots, using fresh colors for their roles. Encode each directed edge by a path with two internal vertices with distinct source and target colors. Remove the constant palette by identical rules in each phase. The exact order is $t|G|^t$ and the supplied group has order $t|H|^t$. Every added vertex also has orbit at least $t$. The size is $O(st)$, so a sufficiently large polynomial $t$ again gives $t>N^{1-\epsilon}$. Complementation gives diameter at most two and minimum degree at least half the order, since the maximum degree before complementation is $O(s)$ and any two vertices then have a common nonneighbor. This version uses no symmetric group on isolated vertices.
