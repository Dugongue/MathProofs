# Full stabilizer orders for tensor comparison

These informal proofs concern dense three-tensors over an explicitly presented common finite field, with independent changes in three named spaces. The special-linear action imposes determinant one in each space. Count rational points. Running times are polynomial in the explicit bit length unless otherwise specified. A total FUP calculation has exactly one accepting transcript producing the answer, including for an answer of zero. A promise version requires this only on its specified domain. Splitting the complete transcript by whether its count is positive gives both unambiguous decision polarities.

**Main result.** Project the ordinary stabilizer onto one specified mode of dimension $n$, obtaining $H\le\mathrm{GL}_n(q)$. Let $p$ be the characteristic. For any fixed positive integer-valued polynomial $P$ the condition
$$
          [\mathrm{GL}_n(q):H]_p\le P(\text{input length})
$$
is in UP. The subscript means the largest power of $p$ dividing the index. On qualifying sources the full ordinary and special-linear orders admit unique certificates. For pairs qualifying on both sides one obtains the exact comparison counts for both actions in promise FUP. This applies with an unknown projected group and no given flag. A fixed-field extension permits exponentially large $p$-parts of the index when the losses along a canonical flag are sufficiently separated.

| Proof | Contribution |
|---|---|
| [Irreducible groups](Irreducible.md) | An irreducible subgroup of $\mathrm{GL}_m(q)$ whose index has $p$-part below $q^{m^2/4096}$ contains $\mathrm{SL}_m(q)$. |
| [Flags](Flags.md) | Recover the projected group and force one complete flag, using a short list of fixed flags and a bound on coupled factors. |
| [Pencils](Pencils.md) | The tensor theorem, determinant counts, large fields and noninjective pencils. |
| [Separated intervals](Separated.md) | A fixed-field criterion extending to exponential index in the defining characteristic. |
| [Geometric components](Components.md) | For solvable connected part, known dimension and known polynomially bounded number of components, certify the full order and Frobenius cycle counts. A geometric equivalence promise gives rational comparison counts as well. |
| [Middle digit](Middle.md) | For either action, unambiguous verification of either value of the middle binary digit of the order is equivalent to total FUP recovery of the whole order. |
| [Local bounds](Local.md) | Certify exact orders from local orbit bounds even when their errors multiply exponentially. Identify the additional hypothesis used to convert two unrestricted order procedures into both comparison counts. |

## Dependencies and scope

The group arguments in the first two chapters are given directly. The tensor applications cite earlier mathematical arguments for marked slices, bounded diagonal blocks, graded sections and diagram encodings at their points of use. The binary-field case of the main result needs only the fixed-label matrix tuple and finite algebra algorithms in addition to the group arguments. The written proofs and cited project results are for independent review. No formal verification or priority claim is made.

In a polynomial-range unique maximum presentation $M$, a negative input has no accepted word. A positive input has exactly one word attaining the highest occupied score. Lower scores can have many words. The structural results above do not assume $M$. The numerical record method in the last chapter uses a stronger property when specified, namely divisibility of reported orders with uniqueness at the true order. The determinant application there explicitly uses a comparison theorem at known order for powered determinant conditions. Bare $M$ for the two decisions does not supply these interfaces.

These results leave unrestricted $\mathrm{TI}$ and $\mathrm{TI}_{\mathrm{SL}}$ in $\mathsf{UP}\cap\mathsf{coUP}$ open. The middle-digit theorem proves a reduction in both directions. It does not furnish an unrestricted verifier for the digit.

For context see [Arvind and Kurur on graph isomorphism and signed counting](https://www.sciencedirect.com/science/article/pii/S089054010600023X), [Grochow and Qiao on tensor reductions](https://arxiv.org/abs/2306.16317), [Chen, Grochow, Qiao, Tang and Zhang on classical group actions](https://arxiv.org/pdf/2306.03135#page=10) and [Qiao and Zhang, Theorem 1.2 on singly exponential tensor comparison](https://arxiv.org/pdf/2612.33273#page=6). The group order in a table model can be exponential in the size of a compact description. Polynomial time in that order would not suffice here.

