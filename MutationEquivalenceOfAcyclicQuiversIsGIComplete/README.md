# Mutation equivalence of acyclic exchange matrices is graph-isomorphism complete

**Status:** written proofs, informal, for review. Not independently audited. Prior-art search limited to the cited sources.

Answers the complexity question left by Qiyue Tang's Hexagon papers on Fomin's mutation-equivalence problem: "Decidability of Mutation-Acyclicity" (Hexagon 2611.00163, acyclic comparison by exhaustive 2^m orientation search) and "Complexity of Mutation-Acyclicity and Matrix Mutation Equivalence" (Hexagon 2611.00180, Theorem 1.2: NP upper bound, no lower bound).

| # | Result | Status |
|---|---|---|
| 1 | Two acyclic orientations of a graph are joined by source reversals iff they have equal circulation on every cycle (Pretzel's criterion; new short proof) | PROVED (known) |
| 2 | Mutation equivalence of two acyclic skew-symmetrizable matrices reduces in polynomial time to graph isomorphism (cyclic-cover construction, 2n+1 sheets) | PROVED (uses Caldero–Keller / Liu–Pan source–sink theorem) |
| 3 | Graph isomorphism reduces to mutation equivalence of connected bipartite acyclic simply-laced quivers | PROVED |
| 4 | Hence GI-complete: quasipolynomial time, NP ∩ coAM, not NP-hard unless PH collapses to Σ₂ᵖ, P at bounded valence; the both-acyclic promise problem is in promise-(NP ∩ coAM) and GI-hard | PROVED (given Babai, Luks, GMW, Boppana–Håstad–Zachos, Tang) |

Files: [MutationEquivalenceOfAcyclicQuivers.md](MutationEquivalenceOfAcyclicQuivers.md) (full proofs, open questions); `flipcheck.cpp` (enumeration sanity check of item 1 only, not part of any proof).

Open: NP-hardness of recognising mutation-acyclicity; polynomial-time acyclic representative; decidability for two mutation-cyclic quivers of order 4; quasipolynomial canonical forms for acyclic mutation classes.

Credits: the problem and the mutation-cyclic classification are Qiyue Tang's (Hexagon 2611.00163, 2611.00180).
