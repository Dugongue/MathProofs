# Prime-shift exclusion with nilpotent kernels

AI-assisted informal proofs for review. The result is a reduction. It leaves the unambiguous negative certificate open.

## Theorem

The following are equivalent.

1. Graph isomorphism belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
2. The language of graphs with **nilpotent full automorphism group** belongs to $\mathsf{UP}$.
3. [Prime-shift exclusion](../PrimeShiftCertificates/Shift.md) belongs to Promise-UP even under the additional promises that the supplied kernel $K$ is nilpotent, $K$ contains an involution, and the full group is nilpotent exactly on exclusion instances. Both sides have solvable full groups.
4. Nonisomorphism of two colored graphs with their exact nilpotent automorphism groups supplied belongs to Promise-UP.

The same equivalence holds with GI in coNP in item 1 and NP or Promise-NP in the remaining items. For the unrestricted language in item 2 the complement already has ordinary NP witnesses. Two noncommuting elements of prime-power orders for distinct primes suffice, by the finite-group criterion for nilpotence. The theorem concerns uniqueness on the difficult side.

## Proof

From item 1 one can compute the full automorphism group along a unique certified transcript. For each point in a stabilizer chain ask which images are possible with earlier points fixed. Find a representative by successively fixing the least possible next image. These are colored GI decisions, with colors encodable by private paths. Certify every answer by the appropriate verifier in a deterministic query order with fixed padding. A first false answer cannot certify. The representatives generate the group by stabilizer decomposition. Test nilpotence by testing normality of its Sylow subgroups. This proves item 2. With GI in coNP use ordinary NP witnesses for positive comparisons and the hypothesized witnesses for negative comparisons, dropping uniqueness.

Item 2 gives item 3 by the promise. To get item 4 from item 3, first encode the colors of the two input graphs, preserving exact groups by unique extensions. Unequal orders of the vertex sets after encoding rule out isomorphism directly. To guarantee nontrivial even groups without introducing other symmetries, one may instead first append a disjoint edge with both endpoints in one new common private color on each side, then encode all colors. This multiplies each group by a direct factor $C_2$. Use this latter convention throughout. The resulting graphs $A,B$ have no isolated vertices. Trivial small cases may be handled directly.

Apply the [prime-shift construction](../PrimeShiftCertificates/Shift.md) with these graphs. It gives an explicit kernel

$$
K\cong (H_A^{p-1}\times H_B)^2,\qquad H_A=\operatorname{Aut}(A),\quad H_B=\operatorname{Aut}(B).
$$

The groups $H_A,H_B$ are nilpotent and $p$ is an odd prime greater than their permutation degrees. Thus $K$ is nilpotent of square order prime to $p$ and contains an involution supported inside a single attachment, including its private extensions. All generators are available by replication. The size, connectivity, diameter, primality, spanning-tree parity and phase promises follow unchanged from the cited construction.

If $A\not\cong B$, the full group is $K$. Otherwise an order-$p$ shift conjugates the indicated involution to one supported in a different phase, so they do not commute. The full group is then nonnilpotent but solvable because its quotient by $K$ is cyclic. In fact **every** order-$p$ element fails to commute with that involution. This proves the extra promise and item 4.

Finally the [Sylow partition construction](Tower.md) takes any comparison with exact groups supplied to one comparison with exact nilpotent groups supplied. Apply it separately to each query in the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md). Briefly, when the group fixing the first $i$ vertices is known, test an image $y>i$ of vertex $i$ by also trying a preimage $z>i$ of $i$. Pin the earlier vertices and compare the ordered pins $(i,z)$ to $(y,i)$. Both full groups are known by point stabilization. Extra matched pins find representatives, which together with the previous group generate the group fixing just the first $i-1$ points. This builds both input groups and allows the final comparison.

Negative answers now have the stipulated certificates. For positive answers check the least isomorphism in its coset by successive orbit minimization using the supplied group. Deterministic ordering and fixed encodings give one transcript for each input, since after a correct prefix the next query always satisfies the promise. Accept according to either desired answer. This proves item 1, and dropping uniqueness proves the coNP version.

## Scope

The reduction from unrestricted GI uses adaptive promised comparisons. It does not give an unconditional many-one reduction from arbitrary graph pairs with unknown groups. Nilpotence of a supplied group alone does not identify the matching between its orbits and those of another graph. The trivial group is already nilpotent.
