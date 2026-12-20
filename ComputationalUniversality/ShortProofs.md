# Short proofs and what they save

A shorter proof is useful when it identifies an assumption one can remove, a calculation one can avoid or a stronger statement that follows from the same argument. The comparisons below count the inputs used on both sides. No claim of bibliographic priority is intended.

## 1. Complex tensor border rank

[The stability proof](Stability.md) recovers the relative perturbation conclusion of [Ganz, Theorem 1.1](https://hexagonmath.org/pdf/2612.02657v1#page=3) at every fixed rational factor below $250/249$ and above one. It uses the explicit graph gap of §10. The simplification is in the transfer from graph hardness to distance from the low-rank locus. A common subspace needs a left inverse of the top block. Its last row need not vanish at the reference input. This permits independent cube roots of unity, a singular value cutoff and the determinantal rounding of Ganz's Lemma 14.2. The proof yields a uniform estimate for arbitrary orientations, with an additional bound depending on the tail of the degree distribution.

[The clause proof](ClauseGap.md) is a second, independent entry point for the combinatorial part. It gives a qualitative constant gap from the bounded-occurrence satisfiability theorem using a triangle per clause. It also supplies the finite algebra factorization used in the stability proof. In particular the number of unavoidable clause failures is exactly an additive rank defect. When separate messages encode different formulas, the price after optimal linear erasures is the sum of the cheapest surviving costs.

## 2. Manin’s integral bilinear problem

[Differences of pairings](Differences.md) gives a lattice proof of the integral case of [Ganz, Theorem 2.7](https://hexagonmath.org/pdf/2612.00484v2#page=8). A scalar rank calculation determines an unknown additive origin and reciprocal eigenvalues recover an integral frame. This avoids working over general finitely generated rings. It retains the number-field input and the adjoint-center method. Only differences of two values occur. The set of allowed offsets is a single pairing table, and the compiled equations always have solutions modulo every positive integer.

## 3. Determinising weighted automata

[The residual-line argument](Determinisation.md) gives the PSPACE upper bound for the determinisation half of [Guttenberg, Lhote, Shirmohammadi and Worrell](https://arxiv.org/abs/2612.22120). One projective orbit supplies the witness and symmetric powers bound the search. The argument bypasses a general theorem on semigroup quotients and extends to circuit-specified rational functions. The unambiguity problem in the source is outside this proof.

## 4. Selection and reflexivity

[The convex selection proof](ConvexSelection.md) starts with a direct diagonal construction of a closed relation defeating random selectors. A bounded affine encoding of probabilities transfers it to every separable nonreflexive real Banach space. This gives a characterization of reflexivity and an example where every countable collection of random rules simultaneously has zero success mass on a Cantor set of inputs. The positive direction uses compact-section selection. This chapter addresses a classical selection problem alongside the recent complexity results.

## Common principle

In each argument the decisive observation has a small description. For the tensor it is a two-row determinant, for pairings a relative reading, for automata a pair of residuals, and for selection a prefix mass. The proof has to show that this observation detects every relevant failure. That is where a rank estimate, a frame, a pumping argument or a closed embedding enters. These are different sufficient mechanisms within the [computational universality framework](README.md).

