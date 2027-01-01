# Reducing the cost of high contact multiplicity

We combine [Geometry, Theorem 1](Geometry.md) with [Hajiaghayi and JafariRaviz, version 1](https://arxiv.org/abs/2612.39483v1). We use their preprint claim of deterministic isomorphism, including generators, in time
$$
               2^{O(f(v))},\qquad
 f(v)=\frac{\log_2^2(v+2)}{(\log_2\log_2(v+4))^{1/6}}
$$
on graphs of order $v$. This section is independent of the original bound in Geometry except for the reduction to contact sets. In particular no other chapter needs the additional graph isomorphism bound.

## 1. Lifting several independent actions

Suppose we have a complete comparison on a set of names and that each name carries a local structure for which all pairwise comparisons are available. Restrict the name comparison to match local types by string transport. In each type choose coordinates by comparison with a fixed reference. Lift each remaining map on names by keeping these coordinates and adjoin independent local automorphisms.

If the group on names and all local groups have series as in [Transport, Theorem 1](Transport.md) of bounded lengths with common parameter $t$, the resulting group also has such a series. Indeed pad every local series with trivial terms so all have the same types at the same levels. For instance a sufficiently long alternating sequence contains every shorter sequence as a subsequence. Use the same series on all copies of the same reference. The product of corresponding terms is normal, since the name lifts only permute identical copies and the local series are normal. Append the lifted series for the name action. This permits arbitrary additional relations of fixed arity by string transport, including relations identifying occurrences that must agree. Restrictions and projections inherit the series. One can also keep the original names as a separate sort.

## 2. The local point sets

Use the distance hierarchy and the notation $A,C,M(C),\delta$ of [Geometry, Sections 1–2](Geometry.md). In a step adjoining new children group them by identical tags and contact sets. For each resulting nonempty family $F$ write $M_F$ for that common nonempty set of old points. For each $a\in M_F$ put
$$
               P(F,a)=\bigcup_{C\in F}\{x\in C : \|x-a\|=\delta\}.
$$
Let $v$ be an upper bound for
$$
                   \min_{a\in M_F}|P(F,a)|
$$
over all such families, nodes, starting children and distance layers of both inputs. Set $v=1$ if there are no families. We may take the exact maximum because all these data depend only on the two hierarchies and the types of the smaller children already compared. One can also use the largest value encountered as a cost parameter.

**Theorem 1.** Under the stated preprint inputs the complete isometry problem of Geometry has a deterministic bound
$$
             2^{O(\log^2(d+2)+ f(v))} L^{O(1)} .
$$
Jointly ranked distances still suffice. No bound on the number of old points with which a new child is incident is required.

**Proof.** Match the family of tags and contact sets with multiplicities as in Geometry. The surviving old-point maps act on the families $F$, since each family is specified by a distinct tag and contact set. For each family retain **all** minimizers $a$ in the displayed minimum. Record on each $(F,a)$ for $a\in M_F$ whether it is retained. Require transport of these bits by string comparison. The old-point group, a group of isometries of a subset, is in $\mathcal C_1(t)$ for $t=\max(5,10^{10}\max(1,d)^2)$ by [Linear, Theorem 1](Linear.md).

On each retained pair place the local point set $P(F,a)$, with distances, point colors and the equivalence relation of belonging to the same child. Compare all such structures, including those on the same side, by the graph isomorphism bound above. These structures have polynomial-size simple graph encodings in their **own** order, even if the original distance ranks have large names. In a comparison of two of them first replace the union of their color alphabets by common ranks. Use one vertex per point and one additional vertex for each unordered pair joined to its endpoints. Give distinct color sorts to points and pairs, encoding on pairs both distance and the equivalence bit. Remove colors by attaching to an old vertex of color number $i\ge1$ exactly $i+2$ private leaves. The old vertices are exactly the nonleaves and the number of leaves recovers the color. This realizes exactly the given comparisons after projection, and works on singletons. The graph order is polynomial in $v+2$, so the exponential factor is $2^{O(f(v))}$. Each induced local group on points is in $\mathcal C_1(t)$ by the same dimension bound.

Use Section 1 to adjoin a private copy of each of these local point sets at its retained pair. Across all these copies impose the equivalence relation that two occurrences come from the same new child. Every new child occurs, since every retained $a$ in its family touches it. Thus this comparison induces a coset on the old points and all new child names by projecting and taking the induced maps on equivalence classes. Necessity holds even when no minimizer is individually fixed, since all minimizers were included. Every genuine isometry extends to the private copies by its action on points.

Use Section 1 a second time to adjoin the actual children from their previously computed comparisons. Impose all original distances and point colors. This removes every spurious map, since the output is required to be an actual isometry respecting the child partition and layers. The maps on the auxiliary copies need no further consistency with the output once these checks are imposed. The new group projected to actual points is again in $\mathcal C_1(t)$, so only a constant number of series concatenations is charged per step.

The rest of the computation is that of Geometry. There are polynomially many steps and comparisons in the input size. No smaller isometry problem is solved again within a recursion branch. This proves the bound. $\square$

## 3. A refinement using small orbits

The following variant applies even if a single point has many contacts in every child. In each $C\in F$ use the already recovered group of $C$ on its points. Suppose the smallest orbit of this group has size at most $s$. There is a uniform bound as in Theorem 1 with $v$ replaced by $ms$, where $m$ is the maximum number of children sharing a tag and contact set in any step. It suffices to assume the orbit bound in families having more than one child.

Indeed, for each child type choose one smallest orbit in the reference child. Carry it to every child of the type using the stored isometries. This set is independent of the chosen isometry since the reference automorphism group preserves the entire orbit. The reference choice is made jointly on the inputs and self-comparisons needed at this stage. It may be arbitrary. Use one local point set per family of size greater than one, namely the union of its chosen orbits with distances and the child equivalence relation. It has size at most $ms$. A singleton family already specifies its only child. The remainder is identical. The selection inside an isomorphism type imposes no restriction on isometries of that type. One may also use, for each family, whichever of the two bounds is smaller by recording which construction is used as another invariant bit.

In particular if $s\le 2^{O(d+1)}$, packing gives $ms\le 2^{O(d+1)}$. The same estimate holds directly when $v\le 2^{O(d+1)}$, for example for a uniform bound on the number of points in each child touching one old point. In either case the bound becomes
$$
          2^{O((d+1)^2/(\log(d+2))^{1/6})}L^{O(1)} .
$$
Consequently in these cases one can take
$$
             d=O\!\left(\sqrt{\log n}\,(\log\log n)^{1/12}\right)
$$
for polynomial time on graph inputs of size polynomial in $n$, with the usual adjustment for bounded $n$. This applies to the selected spectral clouds in [Geometry, Corollary 4](Geometry.md) whenever they satisfy the stated conditions. The general bound of Geometry still applies without them.

