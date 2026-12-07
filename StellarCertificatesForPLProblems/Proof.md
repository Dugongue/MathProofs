# Stellar certificates for PL embedding and PL homeomorphism: proofs

Status: written proof, not independently audited.

## Input

**Theorem K** (Kominers, Hexagon 2612.00685, Theorem 1.1). Let X, Y be finite geometric simplicial complexes and f : |X| → |Y| a PL map. Then there are stellar refinements X′ of X and Y′ of Y such that f : X′ → Y′ is simplicial.

For PL homeomorphisms and PL embeddings, Theorem K also follows from the common-stellar-refinement theorem of Adiprasito and Pak. Hexagon 2612.00685 explains the homeomorphism case in its comparison paragraph, and the embedding case is the same argument applied to f(|X|) ⊆ |Y|.

## Abstract stellar moves

Let K be a finite abstract simplicial complex and σ ∈ K. The *stellar subdivision of K at σ* removes the open star of σ and adds a new vertex v together with the join v ∗ ∂σ ∗ lk(σ). If K is geometrically realized and p is any point of the relative interior of |σ|, the geometric stellar subdivision at p (as in 2612.00685) is a realization of this abstract complex. Its combinatorial type depends only on the carrier face σ, not on p. A *stellar sequence* of length ℓ is a sequence of ℓ such moves. At each step there are finitely many choices, so for a fixed complex there are finitely many stellar sequences of length ≤ ℓ, and they can be listed effectively.

## 1. Embeddings

**Theorem 1.** Let K be a finite simplicial complex and d ≥ 1. Then |K| admits a PL embedding into ℝᵈ if and only if there are stellar sequences turning K into K′ and the d-simplex Δᵈ into D′ such that K′ is isomorphic to a subcomplex of D′.

*Proof.* (⇐) Realize D′ geometrically inside a d-simplex in ℝᵈ, choosing any centers in the required relative interiors. The isomorphism of K′ onto a subcomplex gives a simplicial, hence PL, embedding |K′| → ℝᵈ. Also |K′| = |K| as polyhedra, since K′ is realized as a geometric stellar refinement of a realization of K.

(⇒) Realize K geometrically and let g : |K| → ℝᵈ be a PL embedding. Its image is compact, so it lies in the interior of a geometric d-simplex Δ. Apply Theorem K to g : |K| → |Δ|. This gives stellar refinements K′ of K and D′ of Δ with g : K′ → D′ simplicial. An injective simplicial map is injective on vertices and maps no simplex to one of lower dimension, so it maps K′ isomorphically onto the subcomplex g(K′) of D′. Passing to combinatorial types gives the abstract statement. ∎

So PL embeddability has certificates that are purely combinatorial: two words of stellar moves and a vertex map. No coordinates and no recognition of balls or spheres is involved. This contrasts with certificates of the form "some triangulation of the d-ball contains K", which cannot be checked combinatorially because triangulated 5-balls are not algorithmically recognizable.

**Theorem 2 (no computable bound on certificate length).** Fix d ≥ 5. For an embeddable (d−1)-complex K, let s(K) be the least ℓ such that a pair of stellar sequences of total length ℓ certifies embeddability of K in ℝᵈ as in Theorem 1. Let S(n) = max{s(K) : K embeddable, at most n simplices}. Then S is not bounded above by any computable function.

*Proof.* By Matoušek, Tancer and Wagner (*Hardness of embedding simplicial complexes in ℝᵈ*, J. Eur. Math. Soc. 13 (2011)), PL embeddability of finite (d−1)-complexes in ℝᵈ is algorithmically undecidable for d ≥ 5. Suppose S(n) ≤ B(n) with B computable. Then the following procedure decides embeddability. Given K with n simplices, list all pairs of stellar sequences on K and Δᵈ of total length ≤ B(n). There are finitely many. For each pair, test by brute force whether the resulting K′ is isomorphic to a subcomplex of the resulting D′. Answer "yes" iff some test succeeds. Correctness follows from Theorem 1 and the bound. This contradicts undecidability. ∎

The same argument applies to every pair (k, d) for which embeddability of k-complexes in ℝᵈ is undecidable. Filakovský, Wagner and Zhechev extend the undecidable range to (2d−2)/3 ≤ k ≤ d, d ≥ 5. Theorem 1 does not use any particular encoding. In particular, in every reduction that makes PL embeddability hard (including reductions from Hilbert's tenth problem), each "yes" instance has a stellar certificate, and the length of that certificate admits no computable bound in the instance size.

## 2. PL homeomorphism

**Theorem 3.** Two finite simplicial complexes K, L have PL homeomorphic polyhedra if and only if there are stellar sequences turning K into K′ and L into L′ with K′ ≅ L′. (This is Alexander's conjecture, proved by Adiprasito and Pak; it also follows from Theorem K.)

*Proof via Theorem K.* Realize K and L geometrically and let f : |K| → |L| be a PL homeomorphism. Theorem K makes f simplicial K′ → L′. A simplicial homeomorphism is injective on vertices and nondegenerate on simplices. Its image simplices are simplices of L′ whose union is |L′|, so every simplex of L′ is an image. Hence f is a simplicial isomorphism. The converse is clear. ∎

**Theorem 4.** For a triangulated PL 5-sphere K, let t(K) be the least total length of stellar sequences making K and ∂Δ⁶ isomorphic. Let T(n) = max{t(K) : K a triangulation of a PL 5-sphere with ≤ n simplices}. Then T is not bounded by any computable function. The same holds in every dimension ≥ 5.

*Proof.* By Novikov's theorem (in the form of Volodin, Kuznetsov and Fomenko), there is no algorithm that decides, for a finite simplicial complex that is a PL 5-manifold (indeed a homology 5-sphere), whether it is PL homeomorphic to S⁵. This is a promise problem (the input is promised to be a triangulated PL 5-manifold), and the argument only needs the promise version. If T ≤ B with B computable, then for a promised input K with n simplices, enumerate all stellar sequence pairs of total length ≤ B(n) on K and ∂Δ⁶ and test isomorphism. By Theorem 3 and the bound, a test succeeds iff K is a PL 5-sphere. This decides the promise problem, a contradiction. In dimension m ≥ 5 use ∂Δ^{m+1} and the corresponding undecidability of PL Sᵐ recognition. ∎

Remark. For bistellar (Pachner) moves the analogous non-computability is well known, following Nabutovsky and Weinberger. Theorem 4 is the corresponding statement for stellar subdivisions *without inverses*, which is meaningful only now that Theorem 3 holds.
