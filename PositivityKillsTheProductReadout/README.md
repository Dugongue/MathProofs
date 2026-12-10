# Positivity kills the product readout

Status: informal, not independently audited. Elementary. The universal side uses DPRM over ℕ only.

## Why a mathematician outside logic should care

Nonnegative factorisations are central in data analysis: nonnegative matrix and tensor factorisation, topic models, and counting problems. Over the integers, completing a partial table to rank three is undecidable, and completing a partial three-way array to rank two is too. With nonnegative integer factors, every rank is decidable and in NP, and the same holds for arrays of every order. The threshold phenomenon is a phenomenon of signed arithmetic. One minus sign in one equation brings back full undecidability, already in rank one.

## Results

**Theorem 1.1.** Over every bilinear interface with nonnegative structure constants, systems of equations Σ α_k B(u_{i_k}, v_{j_k}) = c with unknowns in ℕ and positive coefficients α_k are decidable (NP), for every rank and every number of terms, with any pins.

**Corollary 1.2.** Nonnegative integer matrix completion is decidable at every rank, while over ℤ it is undecidable from rank 3. The same holds for nonnegative 3-tensor completion at every rank, while over ℤ it is undecidable from rank 2. No fixed nonnegative pattern is universal.

**Theorem 2.1.** Signed two-term rank-one systems over ℕ have one fixed universal pattern (every c.e. set). The proof uses J. Robinson's identity, which over ℕ needs only one shifted copy.

**Proposition 3.1 (test of the unified law).** Over ℕ the third coordinate and the units give nothing, and a second term is universal iff it carries a sign. So the product readout must be *cancellative*: the linear transport must have infinite fibres. A readout such as (0, 1, s)·(y, w, 1) = w + s exists over ℕ, yet the problem is decidable. Any formulation of the unified law must therefore require the readout conditions to live in an abelian group.

## Corollary / test table

| setting | over ℤ | over ℕ |
|---|---|---|
| one-term, rank 2 (matrices) | decidable (NP-complete) | decidable (NP) |
| one-term, rank ≥ 3 (matrices) | universal | **decidable (NP)** |
| 3-tensors, rank 2 | universal | **decidable (NP)** |
| two terms, rank 1, positive coefficients | universal (signed) | **decidable (NP)** |
| two terms, rank 1, signed coefficients | universal | **universal, fixed pattern** |

## Open

1. One-term systems over ℕ-vectors for forms with structure constants of both signs (u_1v_1 − u_2v_2, diag(1, 1, −1)). Conjecture: universal exactly when a pinned readout meets a negative constant, from rank 3.
2. Nonnegative rational completion (ℚ_{≥0}): fibres are bounded but infinite, and the units are infinite.

## Credits

J. Robinson (definition of addition from multiplication and successor); Matiyasevich, Robinson, Davis, Putnam (DPRM).
