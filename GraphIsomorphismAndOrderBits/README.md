# Graph isomorphism and bits of the automorphism order

**Status.** AI-assisted mathematical proofs for review, not formalized. No priority claim. These results leave unrestricted GI membership in UP, coUP and P unresolved.

For a finite simple graph $X$ put $a(X)=|\operatorname{Aut}X|$. Let $L$ test if $a(X)$ is a square. Then

$$
 \mathrm{GI}\in\mathsf{coUP}
 \iff \mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}
 \iff L\in\mathsf{UP}
 \iff L\in\mathsf{coUP}.
$$

The same result holds for the parity of the exponent of two in $a(X)$. One direction has a short explanation. Two graphs with automorphism orders $a,b$ give a graph with order $(ab)^2$ if they differ up to isomorphism and $2(ab)^2$ if they agree. Tagging extra copies cancels both unknown orders modulo squares. To prove the converse we certify the least isomorphism by certifying the infeasibility of every earlier prefix.

| Proof | Result |
| --- | --- |
| [Order tests](Order.md) | Perfect powers and nonconstant fixed prime-exponent residue tests are complete for polynomial time with logarithmically many adaptive GI queries. The reductions preserve hardness on highly connected graphs of diameter two with an odd spanning-tree count. |
| [Certificates and rigidity](Certificates.md) | Two pins reduce GI to comparisons with both exact groups supplied. Unique negative certificates suffice even across an exponential gap in orders. Cyclic actions on vertex orbits allow a smart reduction to rigid GI without supplied generators. |
| [Bilinear algebras](Algebras.md) | With nondegenerate trace, commutative unital algebras of bounded associator dimension are GI-equivalent over each fixed finite field. Dimension one already preserves every graph isomorphism. Low-rank and small-codimension algorithms give deterministic positive cases. |
| [Diagonal and adjacency slices](GraphSlices.md) | Recover the graph from arbitrary changes of basis, recognize the image and compute the precise scalar multiplicity of each isomorphism. |

## What information suffices?

The number of prime factors of $a(X)$ counted with multiplicities, supplied correctly for the source alone, gives unambiguous positive verification. The number takes logarithmically many bits but depends on the instance. The proof does not supply these bits for arbitrary graphs.

A uniquely certified canonical form would suffice for both answers. The order and two-pin approaches avoid asking for such a form. They still require a negative certificate. In particular, computing a least element of a coset with generators supplied does not certify that the group used is the whole automorphism group. Nor does a density bound on an ambient space force a reduction to meet its favorable subset. The algebra construction has trace seed equal to the unit on every instance.

For context see [Arvind and Kurur on SPP](https://doi.org/10.1016/j.ic.2006.02.002), [Allender et al. on smart reductions](https://pages.cs.wisc.edu/~dieter/Papers/gi-mktp-note.pdf), and [Drecun on certificates of group generation](https://arxiv.org/abs/2610.28928). The deterministic time estimate in [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2612.39483) is not a premise of these proofs.
