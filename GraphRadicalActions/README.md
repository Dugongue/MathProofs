# Unambiguous graph comparison with a transitive solvable radical

These informal proofs give several sufficient conditions for recovering the full automorphism group and the entire comparison coset, including emptiness, with a unique successful polynomial-time transcript. On the stated two-sided promises both isomorphism and nonisomorphism belong to UP. The input consists of graphs or explicit fixed-arity tables. The hidden groups and partitions are not supplied.

Write $G$ for the full automorphism group on $n$ points and $R$ for its solvable radical, the largest solvable normal subgroup. The full group can be nonsolvable. These results do **not** place unrestricted graph isomorphism in FewP or settle every transitive radical.

## Results without an arithmetic restriction on the degree

| Hypothesis | Conclusion and proof |
| --- | --- |
| $R$ is transitive and all subgroups of its Sylow subgroups have bounded generator number | Promise $\mathsf{UP}\cap\mathsf{coUP}$ by [Sylow](Sylow.md). The actual condition asks for short generating tuples acting transitively on certain orbits, with a version varying the witnessing group by block and prime. |
| Some transitive solvable normal subgroup has no consecutive steps of the same prime in any maximal invariant chain | Promise $\mathsf{UP}\cap\mathsf{coUP}$ by [Chains](Chains.md). Prime powers of unrestricted size and separated repetitions are allowed. A weighted condition and a version with supplied invariant partitions are included. |
| $G$ is primitive affine and each simple constituent for the radical of its linear point stabilizer has bounded multiplicity over the prime field | Promise $\mathsf{UP}\cap\mathsf{coUP}$ by [Multiplicity](Multiplicity.md). The number of different types can grow. Section 7 gives examples with imprimitive radical, including simple graphs. |

The first two proofs use different methods of counting possible chains. The first counts restrictions of partitions to a single Sylow orbit. The second counts choices of the next subgroup relative to simultaneous Hall complements. The third recovers translations from primitivity and uses normalizers of homogeneous actions on repeated simple modules.

## Joint bounds for hidden chains

[Combined](Combined.md) proves a promise FewP result with a quadratic charge at imprimitive steps and an additional charge for the number of possible next blocks. It gives unambiguous comparison when the extra cubic cost on one maximal chain fits the stated budget. Only steps where the local radical image acts regularly and the prime exponent exceeds one incur this last cost.

[Translations](Translations.md) supplies the underlying recovery argument. For a proposed local group $S$ containing the true radical image, put $P=O_p(S)$ and $Q=P_x$. On a true primitive step with nonregular radical image, the translations are exactly $[P,C_{S_x}(Q)]$. The chapter also gives a sufficient test using the Frattini quotient and a point stabilizer order. These results remove the need to supply the radical order in the stated ranges of the [earlier recovery problem](../GraphLocalActions/Radical.md).

## Dependencies and verification

The chapters link the earlier group lemmas they use, especially [Envelopes](../GraphLocalActions/Envelopes.md), [Local radicals](../GraphLocalActions/LocalRadicals.md) and the [tuple intersection procedure](../GraphLocalActions/Verification.md). The general theorem in Multiplicity uses the prescribed-target string algorithm of [Ye, Chu and Lin](https://xuda-ye-math.github.io/Graph-Isomorphism/Paper/main.pdf) as presented by [Ye](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). The precise use and a version avoiding that input are in Sections 5–6. The other four chapters do not require this manuscript input. These are mathematical arguments for review with no formal verification or priority claim.
