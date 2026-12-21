# Hadamard worlds and real mutual unbiasedness

The general **Hadamard conjecture** says that a real sign matrix `H∈{−1,1}^{n×n}` with `HHᵀ=nI` exists for every positive `n` divisible by four. A [2026 survey](https://arxiv.org/abs/2610.27175) and a [December 2026 partial-matrix result](https://arxiv.org/abs/2612.12372) still formulate the unrestricted conjecture as open. This is a new axis relative to the older 116-proposition HypoWorlds atlas. It is different from the circulant Hadamard conjecture and from the dimension-six complex MUB question.

For each `n`, let `qₙ(U)=Σᵢⱼ(Uᵢⱼ²−1/n)²` on `O(n)` and let `δₙ=min_{U∈O(n)} qₙ(U)`. Compactness ensures that this minimum exists. The following three statements are equivalent:

1. A real Hadamard matrix of order `n` exists.
2. `δₙ=0`.
3. Two orthonormal bases of `ℂⁿ` exist that are mutually unbiased and whose rays are individually fixed by one antiunitary involution.

For `1⇒2`, take `U=H/√n`. If `δₙ=0`, a minimizing orthogonal `U` has every entry equal to `±1/√n`, so `√n U` is a Hadamard matrix. A Hadamard matrix gives the two bases as the standard basis and the columns of `H/√n`, both fixed by standard complex conjugation. Conversely, rephase individually fixed rays to vectors fixed by their common involution. Relative to the first fixed basis, the second basis has real coordinates, so its transition matrix lies in `O(n)`; mutual unbiasedness makes `qₙ=0`.

The **true Hadamard world** therefore has `δₙ=0` and a common-conjugation MUB pair at every order divisible by four. The **false world** supplies at least one such order with `δₙ>0`: compactness and the equivalence show a positive error floor for every pair in this symmetry sector at that order. More explicitly, for even `n`, a sign matrix with no orthogonal row system has two rows with normalized overlap at least `2/n`. Round each entry of `U∈O(n)` to its sign divided by `√n`, obtaining `V`. Since `‖U−V‖²_F≤n qₙ(U)` and `2/n≤√(2‖U−V‖²_F)`, one gets `qₙ(U)≥2/n³` whenever no real Hadamard matrix of order `n` exists. Thus the false world has a quantitative floor at its first missing order.

This crossover characterizes the real or common-conjugation sector. Complex MUB pairs exist in every dimension by Fourier matrices, regardless of the Hadamard conjecture. The equivalences and error floor are informal arguments; no new Lean certificate is claimed.
