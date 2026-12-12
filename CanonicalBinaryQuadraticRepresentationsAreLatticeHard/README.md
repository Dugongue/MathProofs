# Canonical representations by x² + f²y² are as hard as lattice problems, even with the factorisation given

**Status: written proofs, not independently audited.** Theorem A uses the announced `ExtendedRiemannHypothesis` (statement 1 of the December 2026 statements of L. Alpöge and coauthor), only to bound the running time of a prime sampler. Theorem B is unconditional.

## Summary

Consider the natural relation on representations of integers by the binary quadratic form x² + f²y²:

  (f, n, F, x, y) ~ (f, n, F, x′, y′)  ⟺  both are solutions of x² + f²y² = n,

where F is the factorisation of n and f. The complete invariant (f, n, F) is trivial to compute. Deciding whether a class is nonempty is NP-complete under Las Vegas reductions (Theorem R★; Adleman–McCurley problem O33b). The question is whether, given one representation, one can compute a canonical one: a representation depending only on (f, n, F).

We show that **every** canonical map for this relation is hard, not only the lexicographic one. Randomized maps that are canonical with probability 2/3 are included. The factorisation of n and f is in the input, so the hardness is not about factoring.

- For squarefree conductors f, a canonical form solves the short integer solution problem SIS on uniformly random instances, and hence approximates the shortest independent vectors problem SIVP within Õ(m) on every m-dimensional lattice, in probabilistic polynomial time.
- For f = 3^k, a canonical form finds collisions in the Impagliazzo–Naor subset-sum hash modulo 3^{k−1}, unconditionally.
- Conversely, for f of polynomial size (in particular for every fixed f) there is a deterministic polynomial-time canonical form.

The mechanism: the representations of a suitably built n correspond exactly to the solutions of a signed subset sum in the class group of ℤ[fi], whose prime classes we prescribe. We plant one solution at random. Given (f, n, F), the planted representation is uniform among all representations, so a canonical form returns a different one with probability 1 − q^m/2^r, and the difference of the two is a short SIS vector.

## Results

| # | Statement | Status |
|---|---|---|
| A | Let q be an odd prime and r ≥ m log₂ q + λ. A randomized canonical form for the relation (squarefree f) gives a probabilistic polynomial-time solver for SIS_{q,m,r,2√r} with success ≥ 2/3 − 2^{−λ} on uniform instances. With q ≈ m²: SIVP_{Õ(m)} ∈ BPP (via Gentry–Peikert–Vaikuntanathan 2008) | PROVED (unaudited), using announced ERH for Hecke L-functions of ℚ(i) (prime sampling only); the SIS ⇒ SIVP step is KNOWN (cited, recalled) |
| B | For f = 3^k: a randomized canonical form solves random signed subset-sum collisions modulo 3^{k−1} at every density r ≥ log₂ 3^{k−1} + λ | PROVED (unaudited), unconditional (prime sampling by Thorner–Zaman, as in R★) |
| C | Lemma 2: for the constructed n, the representations are exactly ±β_ε for ε in the solution set of a signed subset sum in a subgroup H of odd order of the class group, decodable in polynomial time | PROVED |
| D | For odd f and n coprime to f, a deterministic canonical form runs in time polynomial in log n + f (given the factorisation). So every fixed f, and every family with f ≤ (log n)^{O(1)}, is in CF | PROVED |
| — | NP-type collapse (CF for this relation ⇒ P = NP, NP = ZPP or NP = coNP) | OPEN; Proof.md §7 explains why the planted-anchor method cannot give it and why Ganz's padded anchors do not apply (the relation is polynomially balanced) |

## Prior art and relation to the question

- Fortnow–Grochow (Inform. and Comput. 209, 2011) introduced the classes LexEq ⊆ CF ⊆ Ker ⊆ PEq. Their Prop. 1.7 gives a natural relation in Ker whose canonical forms factor integers: squares modulo N. Their Prop. 4.12 does the same for kernels of collision-free hash functions. Theorem A is in this cryptographic tradition. What is new is the relation: a classical Diophantine one, whose decision problem is NP-complete and where the factorisation is supplied, so factoring and discrete logarithms are both unavailable as the source of hardness. The obstruction is a lattice problem living in the class group of ℤ[fi].
- D. Ganz (Hexagon 2612.00981) proved that CF = Ker ⇔ P = NP relative to every oracle, with padded anchors. Those relations have unbounded length spread. The relation here is polynomially balanced, so that argument does not apply.
- Adleman–Manders (Berkeley TR M78/30, 1978) gave the split-discriminant prototype of the subset-sum embedding. Theorem R★ (definite case, unconditional) is in BinaryQuadraticEquationsNPHardForEveryDiscriminantType and its precursor notes.
- For f = 1 without the factorisation, canonical forms are equivalent to splitting n: CanonicalRepresentationsByBinaryQuadraticFormsSplitTheRepresentedInteger. Proposition D shows that the class group, not factoring, is what remains once the factorisation is given.

## Open questions

1. Is there a reduction from SAT to canonizing this relation (deterministic or Las Vegas)? Equivalently, does a canonical form imply P = NP or NP = ZPP? The planted method cannot give this (heuristic barrier, Proof.md §7.2). Fortnow–Grochow's balanced oracle excludes only generic arguments.
2. Theorem A without ERH. A random pool of conductor primes together with Thorner–Zaman's Landau–Page form should work, as in the R★ notes (route 2). The constants are unchecked.
3. Lexicographically least representation (a specific canonical map): is it NP-hard to compute from one representation? It couples the class-group subset sum with an archimedean subset sum of arguments.
4. A fixed ternary form, for example sums of three squares. There the primitive representations form a torsor under a class group, so canonization may be easy given the factorisation.

## Self-score

5/10. This is a natural classical relation separating Ker from CF under a standard lattice assumption, with the factorisation given and the decision problem NP-complete. The NP-type collapse that the Fortnow–Grochow and Blass–Gurevich line asks for remains open.

## Credits

- L. Fortnow and J. A. Grochow; A. Blass and Y. Gurevich; D. Ganz (Hexagon 2612.00981).
- L. Adleman and K. Manders; L. Adleman and K. McCurley.
- J. Thorner and A. Zaman (Chebotarev density); J. C. Lagarias and A. M. Odlyzko (effective Chebotarev under GRH).
- C. Gentry, C. Peikert and V. Vaikuntanathan; D. Micciancio and O. Regev (SIS); R. Impagliazzo and M. Naor (subset-sum hashing); A. Flaxman and B. Przydatek.
- R. Schoof (deterministic square roots); D. A. Cox (ring class groups).
- J. Feigenbaum and L. Fortnow; A. Bogdanov and L. Trevisan (worst-case to average-case barriers).
- L. Alpöge and coauthor, announced statements, December 2026 (ExtendedRiemannHypothesis).

Full proofs: [Proof.md](Proof.md).
