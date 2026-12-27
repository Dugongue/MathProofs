# Adversarial audit of the uniform SPP proof for tensor isomorphism

**Verdict.** Four internal mathematical reviews found no fatal flaw in the proposed result
$$
 \mathrm{TI}_{\mathrm{fin}},\qquad \mathrm{TI}_{\mathrm{SL},\mathrm{fin}}
 \quad\in\quad\mathrm{SPP}.
$$
The signed witness sum is exactly one on positive instances and zero on negative instances. The finite field is part of the input, specified by a binary prime and a dense monic irreducible polynomial. There is no stabilizer promise. The model charges the dimensions and stores the entries and slot lists explicitly.

The [revised proof](proof.md) incorporates the repairs and simplifies the integer weights. It is a proof for external review. Four internal checks do not establish external acceptance or priority.

## What changed under review

| Possible failure | Resolution |
| --- | --- |
| Orbits of chains need not have equal size. | The common-normalizer weight cancels the orbit size. The revised proof uses [Steinberg’s matching](https://arxiv.org/pdf/2303.07882#page=4) on normal chains and verifies closure of the restricted family under that matching. |
| An arbitrary triangularization, factorization or scalar root could create additional signed witnesses. | The [subgroup proof](subgroups.md) now includes the canonical defining-characteristic basis and column reduction. The [field proof](fields.md) fixes towers by sorted lists and aligns the base embeddings before comparing weights. |
| A local calculation could implicitly presume deterministic field factorization in binary characteristic. | Every needed factorization has a uniquely checked transcript. The verifier works deterministically given that transcript. This distinction also applies when a local test returns no. |
| Graded solutions could count many lifts or lose valid ones. | The [graded argument](defining.md) corrects determinant targets, works with prime-field projections and proves equality of projected solution sets after changing each table separately. Only graded solutions are counted. |
| The correction could require division of a GapP function or exponentially many copies. | [Sections 4–6](proof.md) identify the exact surviving multiplicity, perform the division on explicit integers and bound the expanded witness length. |
| Earlier size estimates used bounded tensor order. | The product of slot field degrees is at most the size of the corresponding dense array. This also permits explicitly listed variable order. Succinct tensors remain outside the statement. |

The previous version used two decorations in the normalizer quotient to obtain $v^{2t}$, and included a separate selector for $h$. With $t$ the number of primes under consideration, the revised proof needs only one decoration inside the quotient. It obtains $v^t$ and records the Sylow valuation on the same branch. For each large prime the surviving contribution changes from $u_\ell^2 v_\ell^{2t}$ to $u_\ell^2 v_\ell^{t-1}$. The inverse used for that contribution changes from the inverse of $v_\ell^{2t+2}$ to that of $v_\ell^{t+1}$. Both corrections are integral. The shorter one is used consistently in the revised theorem.

## Reading order

1. [Main proof and witness-size argument](proof.md)
2. [Subgroup and normalizer codes](subgroups.md)
3. [Uniform fields and simultaneous scalar equations](fields.md)
4. [Lifting in the defining characteristic](defining.md)
5. [Priority review and comparison with related results](priority.md)

Three additional reports record the challenges to the initial proof. They retain the original weight convention so that the first version can be checked separately. The reports cover [orbit cancellation and arithmetic](audit-algebra.md), [canonical coding and normalizers](audit-arithmetic.md), and [field sections and lifting](audit-geometry.md). The last report also treats Frobenius-twisted slots. The main theorem is independent of the earlier restricted results on general matrix predicates.

## Interpretation

The SPP assertion supplies a single GapP characteristic function. In particular it implies lowness for GapP and PP and gives a normalized witness count modulo an arbitrary supplied binary integer. It neither evaluates that gap in deterministic polynomial time nor resolves special-linear versus ordinary tensor comparison by an oracle reduction.

The most important unresolved literature question concerns the companion manuscript *Graph and Tensor Canonisation by Modular Counting*, identified in [Goenka and Thakkar’s bibliography](https://arxiv.org/pdf/2611.29358#page=23). No accessible copy was located. The exact gap does not rely on its contents. The available sources do not justify a first-result claim.
