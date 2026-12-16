# One variable entry and the geometry of optimal tensor witnesses

*Research proofs for independent review*

Fix the dimensions of an integer tensor and all its entries except one. Can that last entry determine whether a decomposition of length $r$ exists? We give a family for which the answer encodes the halting problem, although the minimum is always $r$ after inverting any prime. At the lower bound every integral decomposition contains a distinguished term recording a solution. Its possible values also connect this problem to graph capacity, ordinal ranks and moduli of vector bundles.

## Four results

1. [Integral tensor rank with one variable entry](Pencil.md) gives a pencil $T(e)$ with ranks $r$ and $r+1$. It proves the assertion over every subring of the rationals strictly containing the integers, and every nonzero commutative local ring. It also treats arbitrary grouped products and shows that the smallest factor heights on successful inputs can have no computable worst-case bound.
2. [Limits and ordinal heights](Limits.md) realizes enumerated sets of rational scores, classifies supremum attainment and closedness, and gives an exact ordinal law under grouped powers. It also characterizes computability of graph Shannon capacity by a uniform height bound for near-optimal certificates.
3. [Projective schemes as all optimal subspaces](Subspaces.md) identifies the entire scheme of minimum subspace witnesses in a border-rank formula. Arbitrary projective schemes over the integers occur, with at most four ones per slice. The graph construction retains a constant approximation gap with prescribed geometry up to disjoint copies.
4. [Arbitrary Hom relations on one polarized surface](Surface.md) realizes prescribed relations between entire unions of stable components with one fixed surface and polarization. This part depends on the full construction in *One polarized surface for all projective schemes over algebraic numbers*, Sections 3–8.

## A simultaneous realization theorem

The four constructions can use the same family of equations. We state the connection precisely because passing from integers to complex points can change feasibility.

**Theorem.** There is one pencil $T(e)$ as in the first paper with all the following properties.

- Deciding whether its integral rank is $r$ is computably enumerable complete. This remains true at the corresponding bound for every fixed positive power.
- On an explicit computable subfamily the optimum is known and attained. Read the ratio of two designated entries in the unique pivot matrix of each optimal decomposition, as in the first paper. As the parameter ranges over the subfamily, the sets of possible ratios run through all computably enumerable subsets of $\mathbb Q\cap[0,1]$ containing zero. For a fixed list of these parameters, grouped products give the exact Cartesian product of the score sets.
- There is one fixed binary tensor $B$ having at most four ones per slice and with ordinary and geometric border ranks equal over the rationals. Its entire optimal quotient scheme has an affine open over $\mathbb Z$ with a regular integer parameter. The integral points in each fibre encode precisely the normalized witnesses of $T(e)$. In particular testing nonemptiness of those integral fibres is undecidable. Here the quotient scheme is the determinantal scheme of the subspace formula, without a condition that every quotient give an exact decomposition.
- On a single fixed polarized surface the graph of the same parameter on that affine open, after complex base change, is the restriction of a full determinantal Hom relation on unions of whole stable components. Any fixed finite list of powers, parameter maps and coordinate relations can be realized together using just two ranks for the two sides. The ranks may depend on the list.

**Proof.** Take a computably enumerable relation with two output coordinates. At $e=2i$ for $i\ge0$, allow $(0,1)$ exactly when program $i$ halts on its own index. At $e=2i+1$ for $i\ge0$, allow $(0,1)$ unconditionally and all pairs $(b,d)$ printed by program $i$ with $0\le b\le d$ and $d>0$. Use no outputs for negative inputs. Apply Theorem 1 of the first paper. On odd inputs a decomposition of length $r$ can be found by enumeration. Both output coordinates are multiplied by three, which cancels in their ratio. The product statement follows from the unique pivot extraction and completion. The construction of the second paper applies verbatim on the odd branch. In particular one fixed odd input yields first stabilization of the derivatives of the score closure exactly at $\omega_1^{\mathrm{CK}}$, the supremum of computable ordinals. This complexity persists even though feasibility on the odd branch is trivial.

Let $Z$ be the affine scheme defined by the cleared circuit equations of the first paper with $e$ now a variable, including the equation $\iota=e$. Write $\pi$ for its projection to the parameter line. Its fibres represent the normalized rank-one chart, by the coordinate identities of Section 4 there. The product chart for any list of inputs is the product of the fibres. This argument uses the cleared equations themselves, including the auxiliary variables. Forgetting them need not preserve the scheme.

Take the scheme-theoretic closure $X$ of $Z$ in projective space over $\mathbb Z$ using the standard affine embedding. It has a rational point from Section 3 of the first paper. Apply the projective construction of the third paper, ordering its pairs at this point. Its universal rank-two quotient locus is $X$ and higher quotient loci are empty. This gives the claimed $B$ and affine open. After base change, the same open appears on every copy of $X$ in the graph construction over the complex numbers. The approximation gap there concerns a varying family of tensors with a supplied threshold.

For the last assertion take $X$ and the projective line over the algebraic numbers, and the scheme-theoretic closure of the graph of $\pi$ in their product. Apply the fourth paper. Restricting to $Z$ and the affine line recovers the graph, including the ideal defining it. For finite lists use products, disjoint copies and scheme-theoretic closures of the desired relations. This completes the proof.

The integral obstruction concerns the specified arithmetic model. In particular, the complex Hom loci do not decide integral feasibility. The rank gap with threshold equal to the largest flattening, and the computability of unrestricted graph capacity, remain separate questions.

[Finite checks with executable source](Checks.md)
