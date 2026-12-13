# Computability, convex geometry, transport and spectral recovery

[Catalogue of 1,000 questions](Open-problems.csv) · [Offline searchable edition](Open-problems.html) · [Cubic construction](Cubic.md)

Download the HTML file and open it locally to search by topic or problem number. The December 12 catalogue preserves its original, provisional status labels. The notes below include a correction for problem 711.

## Three proposed answers

| ID | Result | What makes the argument work |
|---|---|---|
| 453 | [Cyclic monotonicity does not imply optimality](Transport.md) | Every finite collection expands under free translations, yet a probability measure stays invariant. For three marginals a plan costs ½ and passes every rearrangement test while another costs zero. That gap is sharp when costs lie in [0,1]. |
| 746 | [Nearest-point strata can have infinitely many components](Convex-sites.md) | Three balls force a fourfold tie onto a line. Cutting the fourth ball lets exactly a prescribed compact set of ties survive. Section 1 gives a short standalone counterexample. |
| 752 | [The Steklov spectrum determines a cuboid](Steklov-cuboids.md) | A spectral coefficient measures the multiplicity of the shortest side and gives the volume. Subtracting known modes recovers subsequent lengths even when periods coincide. A separate finite search recovers lengths from approximate eigenvalue queries. |

These are written mathematical arguments pending external review. No claim of priority or new Lean verification is made. The most direct place to start checking is Section 1 of the convex geometry note. The most delicate analytic step is the sum over dual lattice modes in Section 2 of the cuboid note.

## Where the Manin and Ganz methods enter

* **Connectivity.** Section 4 of the geometry note embeds the marked cubic graph as a nearest-point stratum of four fixed smooth congruent bodies in five dimensions. Integer marks keep their original equivalence classes. A separate construction in three dimensions gives opposite computability tests on two strata of one configuration.
* **Local witnesses.** Section 5 of the transport note encodes integral solvability despite compatible witnesses at every modulus. Under the stated representation by Hausdorff approximations of closed sublevels, deciding whether the diagonal plan is optimal is undecidable even with every finite test promised to pass. The elementary counterexample itself uses a free group action.
* **Effective recovery.** The cuboid proof uses separation of variables and stationary phase. Its computability component obtains positive lower and upper size bounds from finitely many queries, then eliminates cells of a compact parameter space. It does not use a cubic reduction.

## Two partial results and one status correction

* [204 · Shannon capacity](Capacity.md). A coarse multiplicative approximation on dense diameter-two Cayley graphs of alternating groups would give arbitrary accuracy on every finite graph. Equivalently one needs a computable path bound for particular marked pairs on a cubic, under a specified capacity gap. Existence of this bound remains open.
* [954 · Factorial subsums](Factorial-sums.md). For the fixed start 1 and prime 47, the valuation reaches at least **11,013,546,096**. The [first verifier](lift.cpp) and [independent implementation](verify6.cpp) both covered all 10,779,215,329 residues. A large set of compatible 47-adic starts follows. No fixed positive integer with infinite excess is established.
* [711 · Distance distributions](Convex-sites.md). [Thäle and Tuchel, Theorem 1.1](https://arxiv.org/pdf/2608.28330#page=2) already imply an affirmative answer. Section 6 of the geometry note concerns the different decision problem obtained by removing the support promise.
