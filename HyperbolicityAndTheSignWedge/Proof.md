# Hyperbolicity and the Permanent–Determinant Sign Wedge: a Negative Analysis

## 0. Background and notation

For an `n × n` matrix `A = (a_{ij})` over a commutative ring write
`|A|^s = Σ_{σ : sign σ = s} ∏_i a_{i,σ(i)}` for the sum over permutations of a fixed
sign `s ∈ {+1,−1}`. Then
`det A = |A|⁺ − |A|⁻`, `per A = |A|⁺ + |A|⁻`, so `per A − det A = 2|A|⁻`.
The sign wedge records that `|·|⁻` (the **odd-permutation sum**) is a Valiant witness:
`per ∉ VP ⟺ |·|⁻ ∉ VP`, and along the pencil `P(t) = |·|⁺ + t·|·|⁻` the determinant
(`t = −1`) is an isolated easy point.

A homogeneous `p ∈ R[x_1,…,x_m]` of degree `d` is **hyperbolic** with respect to a
direction `e` if `p(e) ≠ 0` and, for every `x ∈ R^m`, the univariate polynomial
`t ↦ p(x − t e)` has only real roots. We restrict `per` and `det` to the space
`Sym_n(R)` of real symmetric matrices (an `R`-subspace of the `n²` entries), with
distinguished direction the identity `I`.

> **Context input** [arXiv:2612.00707]: the Blekherman–Lindberg–Shu conjecture on
> hook-shaped symmetric hyperbolic polynomials is true (slice criterion: `d` real
> roots, at least `d−1` of one sign), with a classification of degree-losing `0`-sum
> hyperbolicity preservers and, for `d ≥ 5`, preservers with no linear
> hyperbolicity-preserving extension. We use this only as the backdrop that makes the
> hyperbolicity question about `per`/`det` worth asking; our arguments do not depend on
> it.

## 1. The determinant endpoint is hyperbolic (Result 1)

**Result 1.** `det : Sym_n(R) → R` is hyperbolic with respect to `I`.

*Proof.* For `X ∈ Sym_n(R)`, `det(X − tI) = ∏_{i=1}^{n} (λ_i(X) − t)`, where the `λ_i(X)`
are the eigenvalues of `X`. By the spectral theorem a real symmetric matrix has only
real eigenvalues, so all roots `t = λ_i(X)` are real; and `det(I) = 1 ≠ 0`. ∎

## 2. The permanent endpoint is not hyperbolic (Result 2)

**Result 2.** For `n ≥ 3`, `per : Sym_n(R) → R` is **not** hyperbolic with respect to
`I`.

*Proof.* Take `n = 3` and the symmetric matrix `X` with zero diagonal and all
off-diagonal entries `1` (the adjacency matrix of the triangle `K_3`):
`X = [[0,1,1],[1,0,1],[1,1,0]]`. Expanding the permanent of `X − tI` directly from the
six permutations of `{1,2,3}`,
```
per(X − tI) = (−t)(−t)(−t) + (−t)·1·1 + 1·1·(−t) + 1·1·1 + 1·1·1 + 1·(−t)·1
            = −t³ − 3t + 2
            = −(t³ + 3t − 2).
```
The cubic `t³ + 3t − 2` has discriminant `Δ = −4·3³ − 27·(−2)² = −108 − 108 = −216 < 0`,
so it has exactly one real root and a pair of complex-conjugate non-real roots. Hence
`t ↦ per(X − tI)` is not real-rooted, and `per` fails hyperbolicity at `X`.

For `n > 3`, embed `X` block-diagonally with an `(n−3)×(n−3)` identity block `I_{n−3}`
to get `X' ∈ Sym_n`. Since the permanent is multiplicative on block-diagonal matrices
with a square block,
`per(X' − tI) = per(X − tI_3) · per(I_{n−3} − tI_{n−3}) = −(t³+3t−2)·(1−t)^{n−3}`,
which still has the same non-real root pair. So `per` is non-hyperbolic on `Sym_n` for
every `n ≥ 3`. ∎

*(The witness and discriminant are exact integers; a reader checks the six-term
permanent expansion and `Δ = −216` by hand.)*

## 3. Hyperbolicity is sign-sensitive and corroborates the wedge (Result 3)

**Result 3.** On the pencil `P(t) = |·|⁺ + t·|·|⁻` restricted to `Sym_n` (`det = P(−1)`,
`per = P(+1)`), the endpoint `t = −1` (`det`) is hyperbolic with respect to `I` and the
endpoint `t = +1` (`per`) is not (`n ≥ 3`). In particular hyperbolicity **distinguishes**
`det` from `per`, so — unlike the sign-blind measures the wedge warns about — it is a
sign-*sensitive* property. The unique hyperbolic endpoint is exactly the complexity
wedge's isolated easy point.

*Proof.* `P(−1) = |·|⁺ − |·|⁻ = det` and `P(+1) = |·|⁺ + |·|⁻ = per`; apply Results 1
and 2. Sign-sensitivity is the statement that the two endpoints, which differ precisely
by the sign character `2|·|⁻`, receive different hyperbolicity verdicts. ∎

This is a genuine but modest positive: an independent real-rootedness criterion
singles out the same special point (`det`) that circuit complexity singles out. It is a
**consistency** observation, not a separation — nothing in it bounds circuit size.

## 4. Hyperbolicity is independent of VP-membership (Result 4)

Despite being sign-sensitive, hyperbolicity carries no complexity information.

**Result 4.** The predicate "hyperbolic" and the predicate "`∈ VP`" are logically
independent:

* **hyperbolic and easy:** `ℓ_1 ⋯ ℓ_n`, a product of `n` real linear forms, is
  hyperbolic with respect to any `e` off the hyperplanes `ℓ_i = 0`
  (`p(x − te) = ∏_i(ℓ_i(x) − tℓ_i(e))`, roots `t = ℓ_i(x)/ℓ_i(e)` real) and is computed
  by a circuit of size `O(n)`;
* **non-hyperbolic and easy:** `x_1 x_2 + x_3 x_4` is a rank-4 quadratic form of
  signature `(2,2)`, hence not hyperbolic (a hyperbolic quadratic must have Lorentzian
  signature `(1, m−1)`), yet is computed by a circuit of size `O(1)`.

Consequently neither "hyperbolic" nor "non-hyperbolic" implies any bound on circuit
size. In particular the non-hyperbolicity of `per` (Result 2) is **not** a proof that
`per ∉ VP`, and no hyperbolicity test can witness `per ∉ VP`. ∎

This is the crux of the negative verdict: the BLS theory, however sharp, is about
real-rootedness of slices, a property orthogonal to the circuit-size question that the
sign wedge turns on.

## 5. Hyperbolicity is outside the wedge's instrument class (Result 5)

**Result 5a.** The sign wedge reduces every **subadditive complexity measure** `μ`
(`μ(f+g) ≤ μf + μg + O(1)`, `μ(c·f) ≤ μf + O(1)`) to a statement about `|·|⁻`: a measure
blind to the sign cannot separate `per` from `det`, and every subadditive measure's
separating power is, up to a constant, its value on `|·|⁻`. Hyperbolicity is a `{0,1}`
predicate, not an `R_{≥0}`-valued subadditive measure (it is not even monotone under
addition: a sum of two hyperbolic polynomials is usually non-hyperbolic, and conversely).
Therefore hyperbolicity is **not an instrument of the kind the wedge governs**; the
wedge neither subsumes it nor draws strength from it.

*Proof.* Immediate: subadditivity requires an `R_{≥0}`-valued functional, which a
`0/1` hyperbolicity predicate is not, and the failure of closure under addition shows it
cannot be coerced into one by thresholding a subadditive quantity. ∎

**Result 5b (heuristic caution).** One might try to use a `0`-sum hyperbolicity
*preserver* — a linear map preserving real-rootedness on a hyperplane — as a reduction
"restrict to the hyperbolicity cone, transport by the preserver." The BLS result that
for every degree `d ≥ 5` there exist diagonal `0`-sum preservers with **no** linear
hyperbolicity-preserving extension (diagonal or not) is a local-to-global obstruction:
such preserver data does not globalise to a single linear map on the whole space. Since
VP lower bounds via reductions need *global* linear (or `p`-projection) reductions, the
preserver route cannot supply them in high degree. We state this as a structural caution,
not a theorem. ∎

## 6. Verdict

Hyperbolicity is sign-sensitive on the permanent–determinant pencil and independently
pins the determinant as the special point (Results 1–3) — a pleasing corroboration of
the complexity wedge from the real-rootedness side. But it is logically independent of
VP-membership (Result 4) and is not a subadditive measure, so it is outside the class of
instruments the wedge reduces to the odd-permutation sum (Result 5). **The now-proven
BLS hyperbolicity theory does not hand the sign wedge a lower-bound instrument.** The
honest contribution is negative, with one exact witness (Result 2) and one consistency
observation (Result 3).
