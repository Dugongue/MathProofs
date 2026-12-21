# A dimension-fourteen maximum-MUB axis and a quantified symmetry sector

Let `μ(14)` be the maximum number of pairwise mutually unbiased orthonormal bases in `ℂ¹⁴`. Its exact value remains listed as an open problem by [Open Quantum Problem 13 in Formal Conjectures](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/OpenQuantumProblems/%C2%AB13%C2%BB/). This source does not establish the separate status of the four-base existence question, so no claim about that narrower status is made here.

Whatever value `μ(14)` takes, no pair of mutually unbiased bases can have a common antiunitary involution fixing at least twelve rays of one basis and at least three rays of the other. The fixed rays can be rephased to fixed unit vectors, and their transition block is real. The general `(n−2)×3` error theorem in [An explicit error gap for a near-full real transition block](NearFullQuantitative.md) gives the pair error

`E_pair ≥ 4(√2−1)²/(9·14³) > 16/617400 > 0`,

contradicting exact mutual unbiasedness. This excludes a fully specified symmetry sector for *every* hypothetical value of `μ(14)`; it does not determine that value. If the involution additionally permutes each basis ray set, its induced permutation has order at most two, so the number of fixed rays in a fourteen-ray basis is even. Under that separate premise, the bound excludes the `12+4` fixed-ray profile.

For attribution, [Liang, Hu, Sun, and Chen, Lemma 5(iv,v)](https://arxiv.org/html/1904.10181v1) already exclude three fully real columns in order `2 mod 4` and a `4×3` real block in order six. The displayed dimension-fourteen bound is derived from the accompanying self-contained informal proof; no novelty or Lean kernel verification is claimed.

## Crossing dimension-ten and dimension-fourteen count worlds

Let `μ(10)` and `μ(140)` be the analogous maximum counts. The tensor-product lower-bound mechanism is standard; see, for example, [Cárdenes Wuttig and Tindall, Eq. (2)](https://arxiv.org/html/2609.40311). For every positive integer `k`, the implication `μ(10)≥k ∧ μ(14)≥k ⇒ μ(140)≥k` holds: given `k` bases `Bᵣ` in `ℂ¹⁰` and `k` bases `Cᵣ` in `ℂ¹⁴`, use the `k` tensor-product bases `Bᵣ⊗Cᵣ` in `ℂ¹⁴⁰`. Each is orthonormal, and for distinct `r,s` the squared cross-overlaps factor as `(1/10)(1/14)=1/140`. Thus the `μ(140)<k` world is incompatible with the intersection `μ(10)≥k ∧ μ(14)≥k`. For `k=4`, this crosses the still-open four-base axis in dimension ten from [Crossed hypothetical worlds](PublicMath.md) with one branch of the open maximum-count problem in dimension fourteen. It asserts no truth value for either branch and supplies no converse.
