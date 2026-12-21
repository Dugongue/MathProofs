# An explicit error gap for a near-full real transition block

Let `n=4m+2≥6`. Suppose an `n×n` unitary matrix has a real `(n−2)×3` submatrix `T`. Define its flatness error

`q(T)=Σ_{i=1}^{n−2}Σ_{j=1}^{3}(Tᵢⱼ²−1/n)²`.

The dimension-six qualitative obstruction is already [Lemma 5(v) of Liang, Hu, Sun, and Chen](https://arxiv.org/html/1904.10181v1): a `6×6` complex Hadamard matrix has no `4×3` or `3×4` real submatrix. Their Lemma 5(iv) also excludes three fully real columns when the dimension is `2 mod 4`. The bound below is derived here without a novelty claim.

**Theorem.** Every such block satisfies

`q(T) ≥ 4(√2−1)²/(9n³) > 16/(225n³)`.

**Proof.** Reorder rows and columns to put `T` at the upper left. Let `Vᵢⱼ=σᵢⱼ/√n`, where `σᵢⱼ` is the sign of `Tᵢⱼ` (either sign at zero). Entrywise,

`|Tᵢⱼ−Vᵢⱼ| = |Tᵢⱼ²−1/n|/(|Tᵢⱼ|+1/√n) ≤ √n |Tᵢⱼ²−1/n|`.

Consequently `‖T−V‖²_F≤nq(T)`. Write `k=n−2` and `V=S/√n` for a `k×3` sign matrix `S`. The three full unitary columns are orthonormal, so `G=I₃−TᵀT` is positive semidefinite and has rank at most two; it is the Gram matrix of their two remaining coordinate rows. Put `G₀=I₃−VᵀV`. Its diagonal entries are `2/n`.

We show `‖G−G₀‖op≥(2/n)(√2−1)`. If some two sign columns have inner product of absolute value at least four, the corresponding `2×2` principal block of `G₀` has a unit-vector Rayleigh value at most `−2/n`. Since `G` is positive semidefinite, the claimed lower bound follows. Otherwise every pair of sign columns has inner product in `{−2,0,2}`. For the spectral analysis of `G₀`, conjugate it by a diagonal sign matrix so that the first row of `S` becomes all `+1`; this leaves the spectrum of `G₀` unchanged and does not alter the original comparison `‖G−G₀‖op`. The remaining sign patterns are distinct because equal columns would have inner product `k>2`. As `k/2=2m` is even, two patterns of the same parity have sign-column inner product zero, while opposite parities give `±2`.

If all three patterns have one parity, `G₀=(2/n)I₃`. A unit vector in the kernel of rank-at-most-two `G` gives `‖G−G₀‖op≥2/n`. If both parities occur, two patterns have one parity and the third the other. Conjugating by a diagonal sign matrix makes `G₀` equal to `2/n` times the matrix with rows `(1,0,1)`, `(0,1,1)`, and `(1,1,1)`. Its eigenvalues are `1`, `1+√2`, and `1−√2`; positivity of `G` therefore gives `‖G−G₀‖op≥(2/n)(√2−1)`. This proves the lower bound in every case.

On the other hand,

`‖G−G₀‖op = ‖VᵀV−TᵀT‖op ≤ (‖V‖op+‖T‖op)‖V−T‖op ≤ 3√(nq(T))`.

Here `‖T‖op≤1` because it is a submatrix of a unitary matrix, while `‖V‖op≤‖V‖F=√(3(n−2)/n)<√3<2`. Combining the bounds and squaring yields the first inequality. The second follows from `√2−1>2/5`. ∎

**HypoWorlds consequence.** If a common antiunitary involution fixes at least `n−2` rays of one basis and at least three rays of another, phase changes make their selected transition block real. The full mutual-unbiasedness pair error `E_pair=Σ_{i,j=1}^{n}(|⟨bᵢ,dⱼ⟩|²−1/n)²` contains all terms of `q(T)` and is therefore at least `4(√2−1)²/(9n³)`. In the still-open four-MUB world in `ℂ¹⁰`, any candidate pair in the **8+3 fixed-ray** sector has `E_pair>16/225000`, so it cannot be unbiased. The current open status is recorded by [Yang, Liu, Li, and Deng](https://arxiv.org/abs/2611.21188). This is a self-contained informal proof; no Lean kernel audit is claimed.

**Fixed-count profile corollary.** Add the separate premise that the same antiunitary involution permutes the ray set of each basis individually. Its induced permutation on ten rays has order at most two, so each basis has an even number of fixed rays. A pair with fixed-ray counts at least `8` and `4` therefore lies in the `8+3` sector above and has `E_pair>16/225000`; in particular it cannot occur in a four-MUB set. This corollary concerns only bases whose ray sets are preserved by that involution. It does not assert that an arbitrary quartet has such a symmetry.

**Sharp column threshold.** The number three cannot be reduced to two, even when the ambient matrix is a complex Hadamard matrix. In the normalized Fourier matrix of any even order `n`, columns indexed by `0` and `n/2` have entries `1/√n` and `(−1)^j/√n` in row `j`. Both columns are entirely real and orthonormal, so they contain a real flat `(n−2)×2` block. Thus the three-column obstruction detects a genuine threshold within the exact mutual-unbiasedness class.
