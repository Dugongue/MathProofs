# Crossed hypothetical worlds: exact consequences and scope

## 1. Sound abstraction closes a mathematical world

Let `X` be a set of mathematical configurations, `Y` a set of abstract assignments, `R(x)` the property defining the mathematical world, and `A(y)` the property defining its abstraction. Suppose there is a map `e : X → Y` such that `R(x) ⇒ A(e(x))` for every `x`. If `A(y)` is impossible for every `y`, then no `x` satisfies `R(x)`: a supposed witness `x` would yield the forbidden assignment `e(x)`.

The converse use of an abstract model is invalid without a realization argument. For example, let `X` be empty, let `Y` have one element, and let `A` hold on that element. The abstract world is satisfiable while the mathematical world has no witness. This distinction applies whenever hypothetical worlds are represented by Boolean constraints.

## 2. A finite complexity band needs uniform growth premises

For a fixed object and fixed numbers `s`, `c`, and `b`, the inequalities `s < c ≤ b` give a finite band. They do not by themselves say that a circuit family is superpolynomial or subexponential. Even a band holding for every `n ≥ 2` does not force superpolynomial growth: `s(n)=n`, `c(n)=n²`, and `b(n)=n³` satisfy it while `c` is polynomial.

A sufficient uniform statement is this: if `s(n) < c(n) ≤ b(n)` for all sufficiently large `n`, `s(n)` eventually exceeds every polynomial, and `log b(n) = o(n)`, then `c(n)` is superpolynomial and subexponential. The lower conclusion follows from `c(n)>s(n)`; the upper follows from `log c(n) ≤ log b(n) = o(n)`. In particular, a uniform bound `b(n)=n^{O(√n)}` supplies the upper premise because `√n log n = o(n)`.

## 3. An explicit error gap in a dimension-six symmetry world

For four orthonormal bases `B₀,…,B₃` of `ℂ⁶`, define their mutual-unbiasedness error

`E(B₀,…,B₃) = Σ_{r<s} Σ_{i,j=1}^6 (|⟨bᵣᵢ,bₛⱼ⟩|² − 1/6)²`.

**Theorem.** If one antiunitary involution fixes every ray of two of the bases individually, then `E≥1/108`, regardless of the other two bases. If it fixes every ray of all four bases, then `E≥1/18`.

**Proof.** First, no real `6×6` Hadamard matrix exists. If a matrix with entries `±1` had orthogonal rows, change column signs to make its first row all `+1`. Every other row would have exactly three negative entries. For two such rows, their negative-position sets `A,B` are three-element subsets of a six-element set; `|A△B|=6−2|A∩B|` is even. Their inner product is `6−2|A△B|`, so orthogonality would require `|A△B|=3`, a contradiction.

If the involution `C` fixes the ray of `v`, write `Cv=λv`, where `|λ|=1`. Choose `μ` of modulus one with `μ²=λ`; then `C(μv)=μv`. Phase changes do not alter squared inner products. Make the vectors in the raywise-fixed bases `C`-fixed this way. Relative to one fixed orthonormal basis, `C` acts by coordinatewise complex conjugation, so every vector fixed by `C` has real coordinates. The transition matrix between any two raywise-fixed bases is therefore `U∈O(6)`.

For such a matrix put `q(U)=Σᵢⱼ(Uᵢⱼ²−1/6)²`. Choose signs `σᵢⱼ∈{−1,1}` matching the nonzero entries of `U`, and set `Vᵢⱼ=σᵢⱼ/√6` (either sign at a zero entry). Since

`|Uᵢⱼ−Vᵢⱼ| = |Uᵢⱼ²−1/6|/(|Uᵢⱼ|+1/√6) ≤ √6 |Uᵢⱼ²−1/6|`,

we have `‖U−V‖²_F ≤ 6q(U)`. Because a real `6×6` Hadamard does not exist, some two distinct rows `r,s` of `V` have nonzero inner product. Such an inner product is a multiple of `1/3`, so its absolute value is at least `1/3`. The corresponding rows of `U` are orthogonal, while the rows of `V` and `U` each have norm one. By Cauchy–Schwarz,

`1/3 ≤ |⟨Vᵣ,Vₛ⟩| ≤ ‖Vᵣ−Uᵣ‖+‖Vₛ−Uₛ‖ ≤ √(2‖U−V‖²_F) ≤ √(12q(U))`.

Therefore `q(U)≥1/108`. One raywise-fixed pair gives `E≥1/108`; if all four bases are raywise fixed, all six pairs contribute and `E≥6/108=1/18`. ∎

This excludes every quartet world with at least two bases raywise fixed by the same involution and gives a quantitative optimization gap there. It does not by itself address quartets with no pair of bases raywise fixed by a common involution. Separate 2026 preprints report computer-assisted proofs excluding four unrestricted MUBs in ℂ⁶; this elementary bound is an independent quantitative refinement of one sector. [OpenAI](https://github.com/openai/math/tree/main/preprints/The-maximum-number-of-mutually-unbiased-bases-in-dimension-six-September-24-2026); [Cárdenes Wuttig and Tindall](https://arxiv.org/abs/2611.06917). The qualitative prohibition of a `4×3` real submatrix of a `6×6` complex Hadamard matrix was already proved by [Liang, Hu, Sun, and Chen, Lemma 5(v)](https://arxiv.org/html/1904.10181v1). The quantitative bound above is derived here. The proof is informal; no Lean kernel audit is claimed.

**General form.** For every `n>2` with `n≡2 (mod 4)` and every `U∈O(n)`,

`Σᵢⱼ(Uᵢⱼ²−1/n)² ≥ 2/n³`.

Indeed, a real Hadamard matrix of such order is impossible by the same parity argument: after normalizing the first row, each other row has `n/2` negative entries, an odd number, whereas the symmetric difference of two such equal-size sets is even. Rounding `U` to signs divided by `√n` gives `‖U−V‖²_F ≤ n q_n(U)`. Two sign rows have nonzero overlap of absolute value at least `2/n`, so `2/n ≤ √(2n q_n(U))`, yielding the bound. For `m` bases in `ℂⁿ`, define `Eₙ,ₘ=Σ_{r<s}Σ_{i,j=1}^n(|⟨bᵣᵢ,bₛⱼ⟩|²−1/n)²`. If all their rays are individually fixed by one antiunitary involution, each of the `m(m−1)/2` basis pairs has error at least `2/n³`, so `Eₙ,ₘ≥m(m−1)/n³`. This specializes to `m=4`, `n=6`, and `1/18`.

[Liang, Hu, Sun, and Chen, Lemma 5(iv)](https://arxiv.org/html/1904.10181v1) established the qualitative absence of three fully real columns in a complex Hadamard matrix of order `2 mod 4`.

**Partial fixed-ray extension.** The same `2/n³` lower bound applies to a basis pair when the involution fixes every ray of the first basis and at least **three** rays of the second. After fixing phases, those three vectors give three real orthonormal columns in the first basis's coordinates. Their `n×3` sign rounding cannot have all three columns orthogonal when `n≡2 (mod 4)`: normalize the first sign column to all `+1`; the negative-position sets of the other two have odd size `n/2`, while their symmetric difference is even. Some pair of sign columns therefore has overlap at least `2/n` in absolute value. Applying the same Frobenius estimate to the three-column submatrix gives error at least `2/n³` among its entries, hence at least that much in the full basis-pair error. In dimension six, a basis with six fixed rays paired with one having four fixed rays is covered.

The matrix estimate also applies whenever a complex transition matrix can be made real by multiplying its rows and columns by unit phases. Such phase changes leave the squared moduli, and hence the error, unchanged. A common antiunitary fixing the two bases' rays is one sufficient way to obtain this real-equivalent transition; the quantitative bound depends only on that transition property.

The threshold of three fixed rays is exact for this sign-parity mechanism. In dimension six, the flat real vectors `(1,1,1,1,1,1)/√6` and `(1,1,1,−1,−1,−1)/√6` are orthonormal, so two fixed rays alone do not create the contradiction used above.

### An independent six-dimensional fixed-ray proof

The earlier `4×3` real-block exclusion in [Liang et al., Lemma 5(v)](https://arxiv.org/html/1904.10181v1) already covers this `4+4` profile: its real `4×4` block contains a real `4×3` block. The proof below is an independent derivation of that known consequence, included to expose the rank and parity mechanism.

**Theorem.** Two mutually unbiased bases in `ℂ⁶` cannot each have four rays fixed individually by the same antiunitary involution. No assumption is made on the remaining two rays of either basis.

**Proof.** Adjust phases of the four fixed vectors in each basis so the involution fixes the vectors. Their `4×4` cross-inner-product block is real, and mutual unbiasedness would make it `S/√6` for a sign matrix `S∈{−1,1}^{4×4}`. Express the four fixed vectors of the second basis in all six coordinates of the first basis. Orthogonality of these columns gives `M=6I₄−SᵀS=R*R`, where `R` is the `2×4` matrix of remaining coordinates after multiplication by `√6`. Hence `M` is positive semidefinite and has rank at most two.

Every diagonal entry of `M` is two, so positivity implies `|Mᵢⱼ|≤2`. Change column signs to make the first row of `S` all `+1`; this conjugates `M` by a diagonal sign matrix and preserves its positivity and rank. Each column now has a three-bit sign pattern. Equal columns would have inner product four, violating `|Mᵢⱼ|≤2`, so the four patterns are distinct. Two such columns have inner product `4−2d`, where `d∈{1,2,3}` is their Hamming distance. Thus their inner product is nonzero exactly when the two three-bit patterns have opposite parity.

Since `M/2` is a positive semidefinite matrix of rank at most two with diagonal entries one, it is the Gram matrix of four unit vectors in `ℂ²`. Its off-diagonal entries lie in `{−1,0,1}`. An entry of absolute value one means the corresponding vectors lie on the same complex line, so this nonzero-inner-product relation is transitive. If both parity classes occur among the four sign patterns, one class contains at least two patterns; each is related to a pattern in the other class, but the two in the same class have inner product zero, contradicting transitivity. If all four patterns have the same parity, all off-diagonal entries of `M/2` vanish, making its rank four. Both cases contradict rank at most two. ∎

This independently excludes the `(4,4)` fixed-ray profile for a basis pair and any quartet containing such a pair. The exclusion already follows from Liang et al., Lemma 5(v). The proof is informal and has not been Lean audited.

## 4. A newly surveyed open world: four MUBs in dimension ten

Let `A₁₀` assert the existence of four pairwise mutually unbiased orthonormal bases of `ℂ¹⁰`. As of December 2026, only three such bases are reported constructed and `A₁₀` remains unresolved. A November 2026 preprint proves that no quartet contains a pair equivalent to the standard/Fourier pair under a common unitary or antiunitary map, ray phases, and relabeling or three product bases relative to one common `ℂ²⊗ℂ⁵` factorization. [Yang, Liu, Li, and Deng, *No complete set of mutually unbiased bases in dimension ten contains the Fourier pair or three product bases*](https://arxiv.org/abs/2611.21188).

The `A₁₀` **true world** must avoid three distinct restricted sectors. The new elementary sector here is any quartet with a basis pair whose transition is equivalent, by row and column phases, to a real orthogonal matrix: the `n=10` case of the theorem above gives that pair error at least `2/10³=1/500`, contradicting exact unbiasedness. The cited paper separately excludes a standard/Fourier pair and any three product bases relative to one common `ℂ²⊗ℂ⁵` factorization. The Fourier-pair and real-equivalent-transition sectors are distinct: if the Fourier transition in dimension ten were phase-equivalent to a real orthogonal matrix, scaling it by `√10` would give a real Hadamard matrix of order ten, forbidden by the parity argument. Thus the union of these three sectors is a **sufficiently specified class of impossible quartets**. In particular, a true `A₁₀` world can contain at most two product bases for each fixed `ℂ²⊗ℂ⁵` factorization, but this restriction alone does not settle it.

In the `A₁₀` **false world**, every triple of MUBs fails to extend to a fourth full basis. This does **not** say that every triple has no common unbiased ray; a ray and an entire orthonormal basis are different extension targets. Our real-transition gap is compatible with either truth value of `A₁₀`: it closes only its stated sector. No unrestricted `A₁₀` verdict follows from this crossover.

