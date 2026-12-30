# Local permutation groups from quotient modules

Use [the modular vertex flag](../ModularVertexFlags/Flags.md) with source coordinate module $V$, target points $f^{-1}e_y$, centralizer algebra $E$ and radical $J$. Let $L$ be any $E$-submodule. On $M=V/L$ take the sets of distinct projected points on both sides. A true map induces a bijection between these sets because units preserve $L$ in both directions. We may ignore point multiplicities locally and restore them in the word lists.

Fix a constant $b$. In the radical flag of $M$ call a simple type $S_j=M_{d_j}(K_j)$ large if $d_j>b$. First assume

$$
\prod_{\text{large types occurring in }M} |\mathrm{GL}_{d_j}(K_j)|
$$

is polynomial. Count each type once even if repeated across layers. Enumerate one joint tuple of units of those types. This is polynomial since the entire simple algebra has size at most four times its unit group by the usual general linear group order formula, and the number of large factors is logarithmic. Invertibility is tested by linear equations.

At every split for a large type, use its chosen linear part and allow arbitrary translations between child sets. Trying each target image of one origin suffices. At small types allow independent affine maps as in [local transport](../ModularVertexFlags/Algorithm.md). For each fixed tuple combine allowed child permutations bottom up. The maps for a fixed tuple, if any, form a coset of the source group for the identity tuple. This follows by composition on differences, which cancels the common linear parts. The identity group excludes a fixed large alternating section since large steps use only translations and the small steps have the earlier bound.

Taking the union over tuples gives a coset under the analogous source group allowing all tuples. Indeed witnessed maps compose and invert with their tuples, even if a map admits several witnesses. Hence generators can be extracted from the identity group and representative ratios. The identity group has polynomial index because each tuple contributes at most one coset.

## Using only observed differences

One may replace the product bound by a bound on the number of determining observations. For each large type gather all differences of siblings, tagged by their step in the flag. The linear action of a type is shared across all occurrences. Greedily select differences that decrease the common evaluation kernel in the direct sum of the large simple algebras. Stop when the kernel annihilates every observed difference. If the total selected is bounded, try all images among target sibling differences at the same steps, at most the square of the point count per selection.

Solve the joint linear equations. Every solution determines the images of all observed differences. Require equality of the transported and target difference sets at each step and a reverse solution on those images. As in the column-span argument for local transport, concatenate the columns across every occurrence of each type. The forward and reverse solutions give mutually inverse maps of the spans, so there is an invertible extension for each type. This also works for an empty span. The resulting action on observations suffices for the child tests. There are polynomially many trials, and the identity-on-observations group again acts by translations at large steps. For the source self-group use the same determining observations. Agreements, inverses and compositions are on all observed sets, so the same coset and index argument applies.
