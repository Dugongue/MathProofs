# Hidden orbit certificates

Let $K$ be the color-preserving automorphism group of a finite simple graph with marked vertices $x,y$. A transporter is a member of $K$ sending $x$ to $y$. The goal is a polynomial-time verifier with exactly one polynomial-length accepting word when a transporter exists and none otherwise. No generators of $K$ are given.

These AI-assisted informal proofs establish sufficient conditions and exact witness counts. **The general inclusion of graph isomorphism in UP remains open here.** Each promise is stated separately. All word formats use canonical encodings, fixed order and forced padding.

## Positive certificates

* [Minimal cycle partitions](Cycles.md) constructs a verifier on every graph. For nilpotent groups its word count is precisely the number of minimal feasible cycle partitions. A least partition gives uniqueness with no restriction on group order, nilpotency class, rank or primes. A local nilpotence version is sufficient. The final calculation gives the exact count on the usual reduction from graph comparison.
* [Successive transporter relations](Transporters.md) recovers the ambiguity in a proposed map by repeatedly adjoining relations on tuples. Under the upper central series condition only the least transporter needs to pass the computational tests. A separate proof allows arbitrary group structure when a labeled part containing the moving vertices passes a class-size test and the remaining cells satisfy a lifting condition.
* [Binary spans with hidden comparisons](Spans.md) treats a family already representable by elementary abelian automorphism groups with orbit sizes one, two and four. Tests for minimal sets of comparisons and polynomial flow identities remove the need to supply the active dependency space under the stated hypotheses.

## Recovering the full group

[Detecting a missing subgroup](Normalizers.md) proves a group theorem. A polynomial list of subgroups of one Sylow subgroup suffices to test a proposed closed subgroup by normalizer containments, under the stated composition factor bound. The proof uses the augmentation filtration for factors of order prime to the chosen prime. For a nonabelian factor of order divisible by that prime, projected tuple vectors reduce the action on a simple direct factor.

[The certificate application](Application.md) gives the explicit extra hypotheses that make the normalizer tests polynomial on an unknown graph group. This yields a unique table of the full group and hence both orbit answers. The argument avoids requiring connectivity by bounded-index Sylow intersections. It uses the cited permutation group closure results, including the recent preprint on fixed tuple length at least four for the nonsolvable case.

## Scope

Marking $x$ in one copy and $y$ in another reduces this question to colored graph isomorphism. Conversely, adjoining a universal vertex of fresh color to each of two graphs and asking whether the two new vertices share an orbit in the disjoint union gives the reverse reduction. These reductions explain the unrestricted target. The structural promises need not be preserved by the reverse reduction.
