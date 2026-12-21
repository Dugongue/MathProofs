# Defining equations of orbit closures and secants

The main claims concern three separate measures. **Degree** can be forced for every polynomial detecting one exterior point. **Generator count** can be forced at one point on the variety. **Unrestricted circuit size** can be forced simultaneously for many generators, using an external arithmetic lower bound. A short circuit can have enormous degree, and equations with the right zero set can generate too small an ideal for the third argument.

## Results over the complex numbers

In each row $s$ is the indicated size, sufficiently large. A separator is an equation of the variety nonzero at the chosen exterior point. The second column is a lower bound on the degree of every such separator. The third counts linearly independent members required in **each** polynomial family generating the ideal locally at a suitable point. Different conclusions may use different witnesses.

| Variety and parameter $s$ | Separator degree | Generators with large circuits |
|---|---|---|
| Determinant of size $s$, including the border determinantal complexity locus for polynomials of degree at most four in $2s+1$ variables | $\exp(\Omega(s^2))$ | $\exp(\Omega(s^5))$ |
| Matrix multiplication of size $s$ and full matrix algebra laws | $\exp(\Omega(s^2))$ | $\exp(\Omega(s^5))$ |
| Any fixed simple graph with a cycle, uniform bond $s$ and physical dimension $s^{\deg v}$ | $\exp(\Omega(s^2))$ | $\exp(\Omega(s^5))$ |
| Border rank at most $s$ in cubic format of side $s$ | $\exp(\Omega(s))$ | $\exp(\Omega(s^{5/2}))$ |
| Border cactus rank at most $s$ in the same format | $\exp(\Omega(\sqrt s))$ | $\exp(\Omega(s^{5/2}))$ |

For the third column each indicated member needs border arithmetic circuit size at least
$$
                 \exp\left(\Omega((\log s)^2/(\log\log s)^2)\right).
$$
This is superpolynomial in $s$. The full determinant coefficient count is exponential in $s\log s$, so in that space only the **degree** and **count** estimates here are superpolynomial in the ambient dimension. The restriction to degree at most four has polynomially many coefficients.

Start with [the simultaneous lower bound](HardGenerators.md) and [the transfer principle](Transfer.md). A finite family of choices forces graphs on which every equation must vanish. At a common point the scheme structure certifies that many independent products of the corresponding linear conditions are needed. Each nonzero direction in a quotient of the local ideal gives the permanent by two limits of linear substitutions. The circuit estimate uses OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, Theorem 1.1, November 24, 2026. The geometric degree estimates and generator counts are independent of this external result.

## Proofs by variety

* The [determinant construction](DetDegrees.md) encodes incidence of subspaces in a quartic. [Schubert intersections](SchubertLines.md) give [an explicit integral exterior point](DetExplicit.md). [Local incidence](DetCircuits.md) gives the permanent, [affine linear sections](DetSections.md) realize systems of circuits with their nilpotents, and [specialization](DetGenerators.md) produces a power of a maximal ideal. [Two earlier Boolean families](DetBoolean.md) instead have polynomial-degree separators, whose circuit sizes this argument does not control.
* [Matrix product sections](MatrixProducts.md) implement arithmetic circuits inside degenerations of algebras with radical cube zero. [Orthogonal configurations](MatrixDegrees.md) give a one-entry pencil. [Repeated scalar tests](MatrixGenerators.md) yield the generator count. A [local retraction on induced subgraphs](GraphEquations.md) carries these arguments into networks.
* [Commutator compression](SecLinear.md) gives exponentially many intersections already in format $13\times s\times s$. [Branching programs and Fitting ideals](SecProduct.md) realize products with multiplicity for border rank and border cactus rank. [Simultaneous outputs](SegreGenerators.md) give the number of generators. The finite-section arguments use [Ganz's two-sided extension](https://hexagonmath.org/pdf/2612.02199v1), which already gives unconditional defining-degree lower bounds. See also [the concise variant](https://hexagonmath.org/pdf/2612.04058v1).

## Individual equations

[Symbolic powers and reductions](SecSlack.md) gives extensions and an individual circuit bound within an interval of restricted degrees. [A three-parameter test](DetProducts.md) and [a Wronskian argument for limits](DetBorder.md) give exponential bounds for **every** separator at certain determinant and matrix multiplication points in the model of sums of products of powers. That model permits unbounded exponents and charges for summands and distinct base degrees. The same result applies to the graph construction since the embedding of those tables is affine-linear.

[Ganz, Theorem 15.1](https://hexagonmath.org/pdf/2612.02001v1), conditional on $\mathrm{coNP}\not\subseteq\exists\mathrm{BPP}$, concerns the binary description length of every rational circuit separator at some particular negative instances. The results here leave that exact unconditional assertion open. They also leave open the unrestricted circuit size of arbitrary individual separators at the new points without an order or degree condition.

These are informal proofs for independent review. No claim of priority or formal certification is made.
