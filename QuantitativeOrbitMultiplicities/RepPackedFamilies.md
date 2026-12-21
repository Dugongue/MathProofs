# Families of padded forms at the fifth-power threshold

Use [the packet construction](RepPacked.md), including its notation $S,U,c_h$. Its multiplicity comparison at $n\ge C r^{5/2}$, $m^2\le r$, holds unchanged for any invariant closed cone $Z$ of padded forms as there, under the following size condition. Let $Z'$ be the closure of the restrictions to the first $r+1$ variables. Suppose
$$
                \dim \mathbb C[Z']_j\le(j+1)^{4r^2}
                \qquad (j\ge n).
$$

Indeed the restriction argument for small $U$ applies to every member simultaneously since its determinant family does not depend on the form being tested. For $U>C_0 r^{5/2}$ we can assume $S>n$, since for $S\le n$ the [trace argument](../PaddedMultiplicityComparison/RepWeights.md) already gives entire ambient multiplicity. Removing the common power of the leading coefficient as in [the short basis bound](../PoweringAndDeterminantMultiplicities/RepSharper.md) gives
$$
                    M_Z(\lambda)\le(S+1)^{4r^2}.
$$
If $S+1\le(U+1)^2$, the main packet argument exceeds this bound without modification.

Otherwise $S+1>(U+1)^2$, so $S=\Omega(r^5)$ and some $h\le5$ has $c_h\ge S/30$. Use $K=100r^2$ algebraically independent functions of rectangular tail height $h$ on a determinant family with leading coefficient one. We record why these fit despite the larger number of functions.

* For $h=1$ use the $K$ even widths through $2K$ from [the elementary multiplicity argument](../PaddedMultiplicityComparison/RepMultiplicity.md). The binary test forms with those coefficients independent are determinants on $2K+1$ vertices by the rooted tree construction in [Section 1 of the packet proof](RepPacked.md), taking the single-variable path.
* For $2\le h\le5$ use the word basis and evaluations from [the short basis bound](../PoweringAndDeterminantMultiplicities/RepSharper.md), choosing $K$ monomials of degrees $7$ through $b=O(K^{1/h})$. There are sufficiently many by the fixed-dimensional binomial count. The entire test family with unrestricted coefficients of degrees at most $b$ in the transverse directions uses $O(b^h)=O(K)$ vertices by the same tree construction. The determinant denominators there are cleared with exponent $O(b)$ per function since $h$ is bounded, giving widths and degrees $O(b)$.

Thus total widths and total degrees are $O(K^2)=O(r^4)$ in all cases. Take products with exponents through $\lfloor S^{1/10}\rfloor$. Their widths and degrees are $O(r^4 S^{1/10})$, less than $c_h/2$ and $d/4$ for sufficiently large $C_0$, since $d\ge S/\sqrt r$ and $S+1>(C_0 r^{5/2}+1)^2$. Pigeonholing widths gives more than $(S+1)^{4r^2}$ independent monomials of a common tail. Complete the weight exactly as in Section 2 of the packet proof.

For bounded $r$ the family statement follows by the small-dimension adjustment in [the short basis bound](../PoweringAndDeterminantMultiplicities/RepSharper.md), taking its auxiliary dimension at least $16m$. If enlarging the dimension for its constructions, one keeps the original upper bound on restrictions to the original $r+1$ variables. This completes the proof.
