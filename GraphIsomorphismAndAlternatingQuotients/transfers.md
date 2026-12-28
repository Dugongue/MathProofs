# What comparison-preserving reductions must pay for vertex permutations

## 1. A distinction between decisions and actions

For a graph on $n$ ordered vertices, an even comparison is a graph isomorphism of sign $+1$. One can decide its existence by a polynomial number of ordinary graph isomorphism queries. Find one comparison by individualizing vertices in turn, then find automorphism generators along a stabilizer chain by the same procedure. A transporter of negative sign can be corrected exactly if one generator has negative sign. Conversely adjoining two isolated vertices lets either sign occur whenever the original graphs are isomorphic, by swapping the two new points and cancelling equal isolated components.

The [alternating quotient bound](alternating.md) addresses a different task. Suppose a construction assigns a relational structure to every graph and sends **all** comparisons of the assigned structures to even comparisons of the original graphs, preserving composition and identities and hitting every such comparison. Apply it to the empty graph on $n$ vertices. On automorphisms this is an epimorphism onto $A_n$. For binary structures, the output therefore has at least $\binom n{\lfloor n/2\rfloor}$ points for $n\ge20$, even with completely unrestricted extra symmetries in the kernel. This reasoning also covers a graph-dependent construction and requires no distinguished copy of the vertices. It applies when each even comparison has a unique lift and when the number of lifts varies between different inputs.

For general arity $r$ the point cost is at least the minimum in Theorem 1 of the alternating quotient bound, with $d=\lfloor(n-5)/r\rfloor$. In particular a polynomial point budget forces $r=\Omega(n)$. Indeed if the budget is $O(n^c)$, take a fixed integer $j>c$. For large $n$, $d+1\ge j$ would give a lower bound at least $\binom n j$, impossible. Thus a growing but sublinear arity is insufficient. This is a bound on points even if relations of large cardinality can be described cheaply. The [arity construction](orientations.md) attains the optimal leading coefficient for each integer polynomial exponent.

The conclusion applies to any graph encoding of the volume-preserving comparisons in the [hypersurface construction](geometry.md) over characteristic zero. On the empty input graph the smooth hypersurface with its specified volume form has precisely $A_n$ as its group of form-preserving birational maps. Any assignment with the indicated comparison-surjectivity back to these maps has exponential point cost at bounded arity.

There is an elementary tensor version over $\mathbb F_3$. Write the pointwise multiplication of $\mathbb F_3^n$ and the adjacency operator of the graph as two named tensors on the same space, using the natural and dual slots. The primitive nonzero idempotents are precisely the individual coordinate indicators. Hence the simultaneous general-linear comparisons are exactly the graph permutations, and the simultaneous special-linear comparisons are exactly the even ones. Thus even these particular special-linear comparisons cannot be preserved by a polynomial-vertex binary encoding in the above sense. This does not exclude a many-one reduction of the decision problem, or a reduction into ordinary tensor isomorphism.

## 2. A different size obstruction for finite groups

**Proposition.** Suppose $H$ is a finite group and $A_n$, $n\ge5$, is a section of $\operatorname{Aut}(H)$, meaning the quotient of some subgroup. Then
$$
                         \log_2|H|=\Omega(n).
$$
In particular this is necessary if an automorphism subgroup maps onto $S_n$, or if such a section occurs in $\operatorname{Out}(H)$. The conclusion for solvable $H$ uses only elementary representation theory.

**Proof.** Use a characteristic series with characteristically simple factors, obtained by repeatedly taking a minimal nontrivial characteristic subgroup and continuing in the quotient. Such a subgroup is characteristically simple because a characteristic subgroup of it is characteristic in the ambient group. The common kernel on the factors is solvable. Induct on the series, observing that automorphisms trivial on both a normal subgroup and its quotient form an abelian group. Indeed their displacements $g\mapsto \alpha(g)g^{-1}$ belong to the center of the subgroup by comparing conjugations on it, and compose pointwise in that center.

If a subgroup surjects onto a nonabelian simple group, the image of its intersection with any ambient normal subgroup is trivial or full. Thus the section occurs either in that normal subgroup or in the quotient. Applying this observation down the series of projections shows that $A_n$ is a section of the automorphism group of one factor.

A nonabelian factor $T^t$ with $T$ simple has automorphism group $\operatorname{Aut}(T)\wr S_t$ by permutation of the minimal normal subgroups. Either $t!\ge n!/2$, or $|\operatorname{Aut}(T)|\ge n!/2$. Since a nonabelian simple group is generated by two elements, the latter order is at most $|T|^2$. See for example [Guralnick, Kantor, Kassabov and Lubotzky, Theorem A](https://arxiv.org/pdf/0711.2817#page=2). Either case suffices.

For an elementary abelian factor of dimension $s$ over $\mathbb F_p$, take $\ell=3$ if $p\ne3$ and $\ell=2$ otherwise. Disjoint three-cycles, or independent double transpositions on disjoint sets of four letters, give a subgroup of $A_n$ elementary abelian of rank at least $\lfloor n/4\rfloor$ at $\ell$. The Sylow $\ell$-subgroup of its inverse image in a subgroup of $\mathrm{GL}_s(p)$ realizing the section maps onto this elementary abelian group, by the order formula.

Every finite $\ell$-subgroup in this cross characteristic has a monomial basis over the algebraic closure. For completeness split into irreducibles by averaging. On each irreducible pass to the faithful image. For a nonabelian image choose an element outside the center central modulo the center, and take the abelian normal subgroup generated with the center. Its weight spaces are permuted transitively by irreducibility, and there is more than one since the chosen element cannot act by scalars. The stabilizer of one acts irreducibly on that space, since translates of a proper nonzero invariant subspace would give one in the original representation. Induct on group order and transport the resulting monomial basis across the spaces. An abelian image already diagonalizes.

The diagonal kernel needs at most $s$ generators as a subgroup of a product of $s$ cyclic groups. The permutation image needs at most $\nu_\ell(s!)\le s$ generators. Therefore the elementary abelian quotient has rank at most $2s$, giving $2s\ge\lfloor n/4\rfloor$. This proves the bound. $\square$

## 3. Sharpness for ordinary graph comparisons

A construction from ordinary graphs to groups that recovers every graph automorphism through a surjective homomorphism from group automorphisms, or even from a subgroup of outer automorphisms, therefore requires order $2^{\Omega(n)}$ on the empty graph. This is sharp in the exponent. The earlier construction *Linear log order, exact outer comparisons and table groups*, Sections 1 and 3, applies the shortened bilinear comparison construction to the pointwise product and adjacency operator above over $\mathbb F_3$. It produces a centerless solvable group of order $2^{O(n)}$ with the graph isomorphisms exactly its outer comparisons, and composition-preserving lifts.

In particular such an encoding can have short group coordinates, but cannot in general write out a polynomial-size Cayley table. This conclusion concerns the specified behavior on automorphisms. A decision reduction may discard that behavior.
