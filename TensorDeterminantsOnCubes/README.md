# Tensor determinants on cubes and under changes of basis

Write $S$ for three-tensor comparison by three independent determinant-one maps and $G$ for ordinary comparison by invertible maps. The question is a polynomial-time reduction from $S$ to $G$ over the **same field**, with the input dimensions unrestricted. These informal proofs give reformulations and several reductions on restricted domains. They leave [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) unresolved.

## Results for unrestricted inputs

* [Six-cycle construction](Cycles.md). Over **every field**, a single cube preserves the entire set of determinant triples up to an explicit invertible monomial transformation, simultaneously over every extension. For cubes the transformation is the identity and side growth is linear. The outputs have scalar pair adjoints and only singular contractions. The proof also gives the group factors and counts for both actions.
* [Product tests](Products.md). Over each fixed characteristic, with the finite field degree unrestricted, it suffices to remove the single equation $\det g_1\det g_2\det g_3=1$ on prime-sided cubes with the preceding structural properties. The translation uses polynomially many nonadaptive tests combined by conjunction. With both characteristic and degree unrestricted, one additional determinant equation suffices. The proof gives explicit test counts and larger regimes where just the product suffices.

The second result is an equivalence for the reduction question. If each remaining test reduced to ordinary TI, one could combine the resulting ordinary instances into one.

## Cases with an ordinary target

| Proof | Deterministic reduction over explicitly presented finite fields |
| --- | --- |
| [Flags on endomorphisms](Transport.md) | One ordinary comparison when conjugation respects complete flags on the endomorphism spaces. Also covers one flagged label space with an invertible first slice and full generated matrix algebra. |
| [Alternating forms](Det.md) | One ordinary comparison under the stated intrinsic pencil conditions. This removes the cycle-length bound for the earlier alternating family after independent changes in all six slots. Section 7 gives an adaptive reduction with weaker structural conditions for polynomially bounded characteristic. |
| [Symmetric forms in characteristic two](Fields.md) | One ordinary comparison on independently disguised symmetric forms with logarithmic partial diagonal defect and no cubic obstruction in the centroid determinant quotient. The perfect case includes additional arithmetic regimes by the matching corollary. The general perfect case reduces to determinant tests over the four-element field. |

The last proof includes an explicit graph isomorphism reduction into its single-query domain. None of the constructions assumes access to an ordinary tensor isomorphism witness.
