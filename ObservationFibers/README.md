# What can one velocity observation distinguish?

Consider a finite set of equally excited horizontal velocity fields in three-dimensional unforced Navier–Stokes flow. A single scalar reading can leave many inputs indistinguishable. The **fiber** of an input is the set of real unit directions giving the same limiting observation. A path inside a fiber changes the input continuously while keeping the observation fixed.

## A sharp threshold for approximate canonical forms

[Two sharp approximation thresholds](Phase.md) uses a single family of fields. The admissible inputs have vertical velocity $O(t^{-2})$ at the origin as $t\to\infty$. Two such inputs agree if their readings approach one another as $t\downarrow0$.

An answer may be an arbitrary explicitly supported unit vector, including one outside the fiber. Ask for squared correlation at least $f$ with a best direction in the fiber and absolute correlation at least $g$ between answers on equivalent inputs. Alternatively, in both requirements use only the path component of the input in that fiber.

For $f+g\le1$ a fixed extra direction suffices. For fixed rational $f,g$ with $f+g>1$ the following are exact criteria for polynomial-time answers, relative to every decision oracle. For randomized answers the bounds are in expectation on independent runs.

| Answers | Whole fiber | Path component |
| --- | --- | --- |
| Deterministic, or perfect agreement | $\mathsf P=\mathsf{NP}$ | $\mathsf P=\mathsf{PSPACE}$ |
| Randomized with $f,g<1$ | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{BPP}=\mathsf{PSPACE}$ |
| Randomized with $f=1$ and $g<1$ | $\mathsf{RP}=\mathsf{NP}$ | $\mathsf{ZPP}=\mathsf{PSPACE}$ |

[Canonization and finite cancellation](Cancellation.md) gives the underlying finite graphs, the exact finite-output problems and a further divisibility law. For each $d\ge2$ there are two recognizable lists whose $m$ tagged copies can be matched in polynomial time in both directions inside the components exactly when $d\mid m$ or $\mathsf P=\mathsf{PSPACE}$.

## Connected fibers and infinite chains

[One observation and the fundamental group](Continuum.md) gives a separate band-limited construction using only the limit at infinity. Compact connected one-dimensional fibers with identical Čech cohomology can have exactly two finitely supported directions. Deciding whether they can be joined inside the fiber is $\Sigma^1_1$-complete. The fundamental group records the number of infinite chains on one cubic. In a family where the two names can always be joined, no Borel choice of paths exists.

[The exact cost of approximate agreement](Approximate.md) proves the whole-fiber threshold even on a family of path-connected curves, still using that single limit.

[Isomorphic local towers](Towers.md) proves the arithmetic choice result. Every finite chain problem in the tower is integrally soluble, with compatible local isomorphisms of entire towers. On a Cantor slice all infinite solution spaces are homeomorphic to Baire space, yet even the third destination prime admits no Borel choice. The construction transfers to every nonzero integral bilinear pairing.

## A sharp spatial classification

[Exact exceptional sets](TraceSets.md) characterizes all sets of unbounded vertical trace at time zero for arbitrarily small horizontal data in $H^s$, $1/2\le s<1$. They are precisely the $G_\delta$ sets of zero $2(1-s)$-dimensional Hausdorff measure. A joint inverse theorem prescribes spatial behavior at zero together with the decay tests at infinity. The solutions are regular at all positive times.

These six informal proofs build on [Two ends of one observation](../CubicChainsAndFluidTraces/TwoEnds.md). The complexity statements concern finite names. They neither separate complexity classes nor assume a procedure for measuring an infinite-time limit.
