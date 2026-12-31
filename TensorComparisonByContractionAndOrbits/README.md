# Tensor comparison by contraction and orbits

Informal, AI-assisted proofs for review. No formal verification or priority claim. We study dense three-tensors over explicitly presented finite fields, with independent changes of basis on three named slots. GL uses invertible maps and SL uses determinant-one maps. Counts include zero. A total $\mathsf{FUP}$ computation has one accepting polynomial-time transcript for every input. Consequently either decision about zero versus positive has a one-sided unambiguous verifier.

**Unrestricted $\mathsf{UP}\cap\mathsf{coUP}$ is not established here.** The results below have different dependencies.

## Exact algorithms independent of the preliminary space simulation

* [Ordered restrictions](Ordered.md) computes the exact GL, SL and prescribed-determinant counts in deterministic time polynomial in input size and the smallest possible maximum successive orbit size for a specified collection of intrinsic tests. Greedy selection attains the optimum threshold. The final test checks all slices with a common pair of endpoint maps. A family with scalar centroid has bounded successive orbit sizes and exponentially large total orbit in the number of summands.
* [Two local indices](Prices.md) gives total unambiguous counting on a test domain with a fixed correspondence of intrinsic blocks. It bounds the number of distinct next local problems and the number of new shared projective options over one solution. The total number of projective choices may be exponential.
* [Moving blocks](Exterior.md) gives total unambiguous counts when the shared blocks can also permute under the stated tests. It allows cycles of arbitrary length, higher-dimensional shared spaces, large symmetric actions and private matrix diagrams. It corrects scalar and determinant discrepancies through a quotient of a permutation module.

These are sufficient conditions with tests on the actual input. The three approaches use different restrictions. Their local algebra, permutation and earlier comparison dependencies are indicated in each proof.

## What a single digit would give

[One digit of a positive count](Digit.md) uses $m=\lfloor D_{\max}^{1/12}\rfloor$ for largest output dimension $D_{\max}$. The tested predicate is the parity of $\lfloor z/q^m\rfloor$. On appropriately restricted formats a verifier for just one fixed side of that predicate suffices. The unrestricted statements are equivalences of computational tasks.

| Desired total $\mathsf{FUP}$ computation | Integer $z$ for the one-sided test |
|---|---|
| Ordinary stabilizer orders | Ordinary orders on consecutive prime-field formats with scalar pairwise adjoints |
| Exact SL comparison counts | Number of SL elements taking $X$ into $\{X,Y\}$ on formats prime to the characteristic with scalar pairwise adjoints |

The second statistic includes the self-comparisons. This guarantees positivity even for inequivalent tensors. The two complementary queries in the proof have identical formats. The reduction uses the earlier diagram encodings and does not assume a full-order verifier. No general one-sided digit verifier is obtained here.

## What the space simulation supplies

The [preliminary manuscript of Cheraghchi and Lyu](https://hexagonmath.org/2612.12960v1) computes accepting-count bits in reduced deterministic space. [Counting](Counting.md) realizes the quotient digit by one such bit and gives a test using exact local rank factorizations, with the freedom to change factorizations at different primes.

[Weighted contraction](Network.md) uses the manuscript's underlying lemmas to give a time bound for integer networks with large table entries. For total bit width $H$, polynomial-size outside data of length $N$ and maximum incident width $O(\sqrt H)$, the bound is $\operatorname{poly}(N)2^{O(H/\sqrt{\log H})}$. With bounded simple degree and sparse quotients along an order, the exponent improves to $O(H/\log H)$. Forbidden permutation patterns or a direct search for the hierarchy give sufficient tests. The logarithmic saving becomes polynomial time at $H=O(\log N\log\log N)$ under the stronger conditions. This last implication inherits the preliminary status of the compression proof. It gives no such width bound for arbitrary tensor pairs.
