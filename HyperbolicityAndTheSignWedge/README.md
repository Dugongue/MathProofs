# Hyperbolicity and the Permanent–Determinant Sign Wedge: a Negative Analysis

**Status.** Written proof; self-contained, unconditional, not independently audited.
Mixed **negative** (hyperbolicity is not a usable lower-bound instrument for the sign
wedge) and a positive consistency observation.

## What this is

The permanent and determinant agree except on the sign character:
`per = |·|⁺ + |·|⁻`, `det = |·|⁺ − |·|⁻`, so `per − det = 2|·|⁻` (the odd-permutation
sum), and Valiant's conjecture is equivalent to `|·|⁻ ∉ VP`. A recent preprint
(arXiv:2612.00707) proves the Blekherman–Lindberg–Shu conjecture on hook-shaped
hyperbolic polynomials and classifies degree-losing `0`-sum hyperbolicity preservers.
We ask whether this now-settled hyperbolicity theory gives the sign wedge a lower-bound
instrument.

**Answer: no.** We show that hyperbolicity is *sign-sensitive* on the permanent–
determinant pencil (the determinant endpoint is hyperbolic, the permanent endpoint is
not — with an explicit exact witness), so it is not a sign-blind instrument; but it is
nonetheless **logically independent of VP-membership**, hence cannot certify
`per ∉ VP`, and it is a `0/1` predicate rather than a subadditive measure, so it lies
outside the instrument class the sign wedge reduces to `|·|⁻`. The one positive note:
hyperbolicity independently singles out the determinant as the special point, the same
point the complexity wedge singles out.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | `det` restricted to real symmetric matrices is hyperbolic with respect to the identity `I`. | PROVED (classical, spectral theorem) |
| 2 | `per` restricted to real symmetric matrices is **not** hyperbolic for `n ≥ 3`: for `X =` the triangle adjacency matrix, `per(X − tI) = −(t³ + 3t − 2)`, discriminant `−216 < 0`, two non-real roots. | PROVED (explicit exact witness) |
| 3 | On the symmetric pencil `|·|⁺ + t|·|⁻` (`det` at `t=−1`, `per` at `t=+1`), hyperbolicity is sign-sensitive: the hyperbolic endpoint is `det`, coinciding with the complexity wedge's isolated easy point. Hyperbolicity is therefore **not** a sign-blind instrument. | PROVED |
| 4 | Hyperbolicity is logically independent of VP-membership (a product of `n` linear forms is hyperbolic and in VP of size `O(n)`; `x₁x₂ + x₃x₄` is non-hyperbolic and in VP). Hence hyperbolicity places no lower bound on circuit size and cannot witness `per ∉ VP`. | PROVED |
| 5 | Hyperbolicity is a `0/1` predicate, not a subadditive complexity measure, so it is outside the instrument class the sign wedge reduces to `|·|⁻`; and the BLS degree-losing-preserver no-extension phenomenon (`d ≥ 5`) is a local-to-global obstruction to any "restrict-to-the-cone preserver" reduction. | PROVED (5a) / heuristic caution (5b) |

## Open questions

* Is there a *weighted* or *log-* version of a hyperbolicity-cone functional that is
  subadditive and hence admissible as a wedge instrument? (We expect not, but have no
  proof of impossibility.)
* Does the BLS classification of `0`-sum preservers have a `per`/`det`-flavoured
  analogue on the hyperplane `|·|⁺ = 0` or `|·|⁻ = 0`?

## Credits

The hook-shaped hyperbolic polynomial theorem and the preserver classification are due
to arXiv:2612.00707 (proving the Blekherman–Lindberg–Shu conjecture) and are used only
as context. The permanent/determinant sign split is from our sign-wedge development.
The spectral-theorem hyperbolicity of symmetric determinants is classical. Errors are
ours.
