# Partial notes: missing directions in union-closed families, and a check of a pair-separation theorem

Frankl's union-closed sets conjecture is open, and it is not settled here. These are short notes from work that was stopped early. They contain small lemmas about an open strengthening of Reimer's average size theorem, and a proof check of one theorem in a recent preprint. There is no new case of Frankl's conjecture.

Let F be a nonempty union-closed family of m subsets of an n-point set V. For S in F let E(S) be the set of j outside S with S∪j not in F, and let U be the sum of |E(S)| over all members. The open inequality is

  U ≤ m·log₂(2ⁿ/m).  (∗)

It was stated as an open question in the package [FranklReimerBoundaryAndSymmetry](../FranklReimerBoundaryAndSymmetry/README.md).

## Status of each item

| | Statement | Status |
|---|---|---|
| Lemma 1 | If S ⊆ T are members, then E(T) ⊆ E(S). The whole interval from S to V∖E(S) lies in F. | proved |
| Prop 2 | (∗) says: the average over S in F of the number of j in V with S∪j in F is at least log₂ m. | proved (a reformulation) |
| Prop 3 | The stronger inequality Σ 2^\|E(S)\| ≤ 2ⁿ is false. | proved |
| Prop 4 | Exact formula for the change of U under one up-compression. It shows where a proof of (∗) by compression loses. | proved |
| Check 5 | Theorem 1.5 of Bai's preprint (families in which all pairs of elements are separated) is correct. | checked by hand, given his Theorem 2.1(a) |
| (∗) | in general | **conjecture, not proved**; known for m ≥ 2^(n−1) |

Details are in [Proof.md](Proof.md). Everything is by hand and has not been independently audited.

## Not checked

* Bai's local theorem with constant 1/4 (his Theorem 1.3) was read but not verified. His density result 83/384 depends on it, so it is not verified here either.
* The literature was not searched for Lemma 1 and Propositions 2 to 4. They are elementary and may be known. No novelty is claimed.

## Credits

* D. Reimer, *An average set size theorem* (Combin. Probab. Comput. 12, 2003), for the average size theorem and the use of up-compressions.
* I. Karpas, arXiv:1708.01434. His Conjecture 6.1 would follow from (∗), as explained in FranklReimerBoundaryAndSymmetry. The case m ≥ 2^(n−1) of (∗) is also there and rests on his remark that a set outside F is S∪j for at most one member S.
* X. Bai, *The union-closed sets conjecture for dense families* (22 December 2026, DOI 10.5281/zenodo.25519906), for the theorem checked in item 5.
