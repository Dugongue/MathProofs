# Tensor comparison with few witnesses, entropy tests and short query lists

These are informal mathematical arguments for ordinary and special-linear three-tensor isomorphism over explicitly presented finite fields. The three spaces are named, with independent changes of variables. Input length $N$ charges the dense entries and field representation. Quasipolynomial ambiguity here means polynomial time per certificate, zero accepting words on negatives and between one and $2^{(\log(N+2))^{O(1)}}$ on positives. A promise bound applies only on its stated domain.

## Principal results

1. [Eliminating two matrices](Slice.md) gives joint bounds on the geometric component count and infinitesimal directions by taking a section along two pair adjoint groups. Its parameter $t$ is computed by linear equations and is at most $r^2$ for minimum flattening rank $r$. It may also be small at unbounded ranks.
2. [Ambiguity and smart queries](Bounds.md) gives polynomial-time verification with quasipolynomial ambiguity when $t$ and the degree over the prime field are polylogarithmic. This includes every prime field for polylogarithmic $r$. A smooth ordinary stabilizer removes the extension-degree restriction. A separate fixed-map test gives descent on long extensions. For polylogarithmic $t$ there are polylogarithmically many smart Unique-SAT queries over **any** explicit finite field, without smoothness. These conclusions use prior verifier results as specified below.
3. [Entropy tests](Entropy.md) gives total languages in $\mathsf{NISZK}\cap\mathsf{coNP}$. Let $b_X$ be the stabilizer index remaining after removing the product of the three ordinary slot kernels, intersected with the actual acting group. For any polynomially bounded integer threshold $B$, the predicates
$$
                  b_X\le B,\qquad b_X b_Y 2^{[X\simeq Y]}\le B
$$
have these two upper bounds. There is a list version. A separate random marking result places comparison itself in coNISZK on families where marked orders have small expected log error and a noticeable fraction of markings match.
4. [Connected orders](Connected.md) computes the order of the rational points of the reduced identity component from torus and reflection data, even when the selected torus has no rational chamber. Under a polynomial local nilpotence bound it gives deterministic inverse-polynomial precision in the logarithm over all fields. This allows use of the rational component index in the entropy tests.
5. [Overlapping subgroups](Advice.md) gives a sufficient condition for UP/poly from singly and doubly marked orders, with an exchange version for both polarities. It combines a Gram matrix lower bound with divisibility of stabilizer reports.
6. [Powers of linear groups](Powers.md) gives unique recovery of a hidden maximal étale algebra under a power hypothesis. It gives exact unambiguous counts for large free linear actions on one label space, and a different criterion with examples having no Singer cycle.

## Dependencies and scope

The geometric estimates and the total index thresholds require neither the unique-maximum assertion nor the finite simple group frame selectors. The geometric ambiguity application uses the earlier [identity-component verifier](../TensorAmbiguityAndWidths/Certificates.md), including its structural prerequisites. The smart and advice deductions use the [full-order construction](../TensorUniqueMaxima/FullOrder.md). See also the preprints [Power-of-two witnesses](https://hexagonmath.org/2612.11552v1) and [Unique maximum certificates](https://hexagonmath.org/2612.12930v1). The connected-order algorithm instead uses earlier maximal torus and reflection arguments. The notes state which results depend on which inputs. They do not independently audit those entire preprints.

On unrestricted inputs the index threshold tests include the unknown stabilizer indices in the predicate. A small number of queries to a promise oracle also does not bound the number of ordinary certificates. These arguments do not establish unrestricted quasipolynomial ambiguity, FewP, UP/poly, coNISZK or polylogarithmic smart query bounds for either comparison problem. No claim of historical priority is made.
