# Manin–Ganz · Extension, arithmetic and infinite witnesses

Six papers on decision problems. The first three give different representations of the **same space of solutions**, using a common integer parameter. The last three isolate changes of decidability in group theory and arithmetic geometry. The arguments are written proofs for review.

## Start with sphere extension

[Exact homotopy classes of extensions to the two-sphere](Covers.md) gives a fixed finite four-complex with fundamental group $\mathbb Z$. Mark two spheres in its universal cover with degrees $(1,e)$. Every compact part admits an extension. The space of relative homotopy classes on the entire cover is homeomorphic to the branch space of the primitive recursive tree indexed by $e$. In particular this space may be empty, a singleton, countably infinite, or uncountable. A pair of private spheres per equation removes the ambiguity from choosing nullhomotopies.

Theorem D gives a dimension and parity threshold. For a fixed finite-dimensional CW pair with a finite wedge of marked $k$-spheres, $k\ge2$, and target $S^k$, the extendible vectors form a finite union of cosets if $k$ is odd or the dimension is below $2k$. For even $k$ there is a fixed universal cover at dimension $2k$ with a $\Sigma^1_1$-complete test. There is also a closed smooth example in dimension $2k+2$. The closed example gives a retract on classes. Exact classification for $k=2$ holds on the complex and on a smooth six-manifold with boundary.

## How the same witnesses reappear

| Paper | Input and conclusion |
| --- | --- |
| [One free integer at each step](Infinite.md) | A single free successor coordinate suffices for universal infinite computations even with smooth rational finite windows. Fair continuations for one binary prefix language have the same witnesses. A coefficient ring's rank condition decides which side of a regularity dichotomy is possible. |
| [Arithmetic from a single braid gate](Complexity.md) | Finite systems using $ab^{-1}a$, equality and four pins on $\mathrm{SL}_3$ realize every affine scheme of finite type over $\mathbb Z$, preserving solutions over every commutative ring. Integral solvability changes from decidable at matrix size two to computably enumerable complete at three. |

Use §1–3 of the integer paper for the computational part of the cover theorem. The matrix paper is needed for the repeated matrix diagram in §6. The binary language proof is independent of the matrix construction. Degree sequences, anchored trajectories, anchored matrix solutions and fair continuations of $0^e1$ are computably interconvertible. The matrix systems permit shared variables. The conclusion concerns constraint networks.

## Independent decision problems

| Paper | Main result |
| --- | --- |
| [Quandle orbit stabilization and membership](Topology.md) | Undecidable stabilization in a fixed finitely presented torsion-free group with linear word problem. A separate fixed torsion-free hyperbolic group has a computably enumerable complete terminal orbit at depth two. |
| [The arithmetic of the reflected heptagon graph](Arithmetic.md) | Short realizations and decidable first-order linear arithmetic with direction multiplication. Applying a direction to an arbitrary point gives the complexity of true arithmetic. |
| [Full first-order arithmetic of directions reduces to finite graph realization](Fields.md) | For the specified localized CM fields, graph realization, the first-order theory and complete finite direction lists are Turing equivalent. A conditional effective hyperplane argument gives an algorithm. |

## Assumptions

The general algorithm in the last paper uses the announced effective Subspace Theorem of Alpöge and collaborator, with the precise statement isolated there. The equivalences and the heptagon algorithm do not use it. The omega-rule comparison at the end of the integer paper uses Peng's preprint. The geometric interpretation by all regular invariants uses Fei's preprint over the complex numbers. The graph homomorphism lower bound in the heptagon paper uses Fei, Minzer and Wang. Each use is identified in the relevant paper. The Lean proof of the signed countdown in §1 of the integer paper covers that lemma alone.
