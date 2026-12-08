# Twisted one-sided prime counts are equivalent to ERH: the arithmetic twist step

Status: written argument, not independently audited; the main conjectures (abc, ERH, ...) remain OPEN unless this
package states a complete proof. This package does NOT prove ERH. It proves an equivalence and isolates the step of a
Stepanov-type argument at which Siegel zeros must be excluded.

Context: L. Alpöge and coauthor announced (December 2026, statements only, alpo.ge/statements_only.tar.gz) a proof of
ERH "via Stepanov". No proof has been released; the announced statements are used here only as motivation, never as
premises. Bombieri's version of Stepanov's method over a finite field proves an UPPER bound for point counts and gets
the lower bound by a twist trick (upper bounds for all twisted forms plus the exact count q+1 of the base P^1). This
package works out what the twist trick becomes over Z.

## Results

| # | Statement | Status |
|---|-----------|--------|
| A | For L/Q Galois with group G and θ ∈ [1/2,1): one-sided bounds ψ(x;C) ≤ (\|C\|/\|G\|)x + O(x^θ log^k x) for EVERY conjugacy class C (or ≥ for every C) imply ζ_L(s) ≠ 0 and L(s,χ) holomorphic and non-vanishing on Re s > θ for every nontrivial irreducible χ of G | PROVED (uses Brauer meromorphy, Landau's theorem, ζ(σ) < 0 on (0,1)) |
| A' | Converse: ζ_L(s) ≠ 0 on Re s > θ implies the two-sided bounds with error O(x^θ log^2 x) | KNOWN-IMPLICATION (Lagarias–Odlyzko 1977 method, Deuring reduction) |
| A'' | Hence ERH_θ for all number fields ⇔ one-sided twisted bounds for all Galois L/Q and all classes | PROVED from A and A' |
| B | Untwisted bounds: (B1) ψ_L(x) ≤ x + O(x^θ log^k x) ⇒ ζ_L has no zeros with real part > max(θ, largest real zero in (θ,1)); (B2) if all zeros of ζ_L in Re s > θ are real then ψ_L(x) ≤ x + O(x^{θ+ε}). So untwisted bounds for all fields follow from "ERH except real zeros" and can never exclude Siegel zeros | PROVED |
| C | Sign lemma: for χ ≠ 1, a lower bound ψ(x,χ) ≥ −O(x^θ log^k x) excludes real zeros of L(s,χ) in (θ,1); an upper bound excludes real poles | PROVED |
| D | ERH_θ (all fields) ⇒ every Artin L-function is holomorphic and non-vanishing on Re s > θ (and, for θ = 1/2, holomorphic off the critical line) | KNOWN-IMPLICATION (folklore; proof written out) |
| E | Calibration: an auxiliary-function argument that delivers twisted one-sided bounds with saving x^α (error x^{1−α}) proves a zero-free half-plane Re s > 1−α; any α > 0 would be new | PROVED (from A) |
| F | The twisted upper bound has leading constant 1; by the known link between the Brun–Titchmarsh constant and exceptional zeros, no sieve-weight argument can be the source | KNOWN barrier (Selberg parity; Motohashi; Iwaniec), recalled not rechecked |

## What is new versus known

Known: Landau's theorem on Mellin transforms of non-negative functions; Lagarias–Odlyzko effective Chebotarev under
GRH; Brauer's theorem; the fact that RH for ζ_L implies Artin L-functions are analytic off the critical line.

New here (to our knowledge; the arguments are short and may exist in the literature): the exact equivalence A'' in
one-sided form, its proof that the base of the twist step can be Q itself (the role of Bombieri's exact count q+1 is
played by the elementary fact ζ(σ) < 0 on (0,1)), the characterisation B showing that untwisted Stepanov bounds can
never exclude Siegel zeros while twisted ones always do, and the calibration E. This corrects an earlier
reconstruction in this series which asserted that the twist step needs an "exact-count absolute base object".

## Consequence for any Stepanov proof of ERH

A Stepanov-type proof must produce an UPPER bound for the TWISTED counts ψ(x;C), for non-identity classes C, with
leading constant exactly |C|/|G| and power saving. Bounding ψ_K(x) for all fields K is not enough (B). Nothing beyond
the field L and Q is needed for the lower-bound step.

## Weakest steps

1. A' relies on the Lagarias–Odlyzko argument, recalled from the 1977 paper; the general-θ version is the same
   argument with 1/2 replaced by θ (zero counting N(T) ≪ T log(d_L T) and the truncated explicit formula).
2. F is quoted from memory (Brun–Titchmarsh constant 2 − δ excludes exceptional zeros); not rechecked against a source.
3. Landau's theorem is applied to G(x) defined only for x ≥ x_0; the finite piece contributes an entire function,
   which is routine but should be checked by an auditor.

## Open questions

- Is there a one-sided version for zero-free REGIONS (not half-planes), e.g. matching Vinogradov–Korobov? Landau's
  argument is a half-plane argument; regions need one-sided oscillation theorems (Pintz-type).
- Can the twisted classes be reduced to cyclic L/Q (Dirichlet characters) plus a formal step, as Deuring's reduction
  suggests?

## Credits

E. Landau; A. E. Ingham; R. Brauer; E. Artin; J. C. Lagarias and A. M. Odlyzko (1977); M. Deuring; E. Bombieri
(Séminaire Bourbaki 430, 1973); S. A. Stepanov; A. Selberg; Y. Motohashi; H. Iwaniec. L. Alpöge and coauthor,
announcement and statements, December 2026, alpo.ge/statements_only.tar.gz (statements only, cited as motivation).

Proof: [Proof.md](Proof.md).
