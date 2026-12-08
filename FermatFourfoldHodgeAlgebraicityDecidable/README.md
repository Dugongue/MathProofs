# Algebraicity of Hodge classes on the Fermat fourfolds is decidable, given the Heavy Sack bound

**Status: written proof, not independently audited. The geometric input (the Heavy
Sack theorem, hexagon 2612.00772) is itself unaudited, so every step that uses it is
CONDITIONAL. The decidability wrapper is unconditional and elementary.**

Let `X = X⁴_m ⊂ P⁵` be the Fermat fourfold `z₀^m + … + z₅^m = 0`. Write
```
  Hdg(X) = H^{2,2}(X) ∩ H⁴(X, Z)      (the integral Hodge classes),
  Alg(X) = image of cl : CH²(X) → H⁴(X, Z)   (the algebraic classes, Alg ⊆ Hdg).
```
The decision problem **HodgeAlg(X)**: given `α ∈ Hdg(X)` by integer coordinates in a
fixed computable basis of `H⁴(X,Z)`, decide whether `α ∈ Alg(X)` (is `α` algebraic?).

The Heavy Sack theorem (arXiv:2612.00772, hexagon, CONDITIONAL — "not refereed by a
human expert") proves: the integral Hodge conjecture `Alg = Hdg` holds for
`m ∈ {6,8,9,10,12,14,15,20}`, for `m = 5ℓ` with `ℓ` prime `≥ 7`, and for `m = 44` with
`Z[1/11]`-coefficients; and (its Theorem F) in every even dimension and degree `m`
satisfying a glue-reachability hypothesis, `Hdg/Alg(X)` is a **finite** group whose
order has only prime factors dividing `m` (in dimension 4 the only exceptions below
`m = 64` are `m = 44, 52`). It also exhibits explicit generators of `Alg` (Shioda
images of products of Fermat curves, tropes, half-pushes at `m = 12`, Aoki cycles, and
a new divisor pull-back at the prime `ℓ` of `X⁴_{5ℓ}`).

We show these two facts make HodgeAlg decidable, and we pin down the modulus.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | For a smooth projective `X`, if an explicit basis of `Hdg(X)` and an explicit finite generating set of `Alg(X)` are given, HodgeAlg(X) is decidable by integer-lattice membership (Smith/Hermite normal form). | PROVED (unconditional) |
| Thm 2 | For every `X⁴_m` in the Heavy Sack list, HodgeAlg(X) is decidable. In the integral-Hodge range (`m = 6,8,9,10,12,14,15,20`, `m = 5ℓ`) the decision is the constant **"yes"**. | PROVED, CONDITIONAL on 2612.00772 |
| Thm 3 | For every `X⁴_m` (indeed `Xⁿ_m`) satisfying Theorem F's hypothesis, let `e = exp(Hdg/Alg)` (so every prime of `e` divides `m`). Then `e·Hdg ⊆ Alg ⊆ Hdg`, and `α ∈ Alg ⟺ (α mod e·Hdg) ∈ Alg/(e·Hdg)` — a finite-group membership test; the answer depends only on `α mod e`. | PROVED, CONDITIONAL on 2612.00772 (Thm F) |
| Thm 4 | The Hodge lattice `Hdg(X⁴_m)` has an explicit computable basis (Pham / Aoki–Shioda character-eigenspace description), so the input convention of HodgeAlg is effective. | PROVED (unconditional) |
| Rem 5 | HodgeAlg is exactly deciding membership in the image of the degree-2 cycle-class map; this is a decidable *island* for these Fermat fourfolds, conditional on Heavy Sack, within the generally undecidable cycle-class landscape. | REMARK |

## Known versus new

* KNOWN / cited: the Heavy Sack theorem and its explicit cycles and Theorem F bound
  (2612.00772, CONDITIONAL, unaudited); the Pham / Aoki–Shioda description of the
  cohomology and Hodge classes of Fermat hypersurfaces; decidability of subgroup
  membership in a finitely generated free abelian group via normal forms.
* NEW (this note): assembling these into the decision procedure for HodgeAlg, the
  modulus reduction `e·Hdg ⊆ Alg` (Thm 3) with the explicit finite-group test and the
  `α mod e` dependence, and the identification (Rem 5) of a decidable cycle-class
  island conditional on Heavy Sack.

## Open questions

* `m = 44` integrally (only `Z[1/11]` is known ⟹ the 11-primary part of the decision
  is open) and `m = 52`; the Theorem-F-failing degrees.
* Can decidability of HodgeAlg for these `m` be obtained **unconditionally**? For the
  listed `m` this is exactly the integral Hodge conjecture, so it is as hard as proving
  Heavy Sack by audited means.
* Uniformity in `m`: is there one algorithm, with `m` as input, that decides
  HodgeAlg(X⁴_m) for all Theorem-F degrees?

## Credits

* "The Heavy Sack Theorem: the integral Hodge conjecture for the Fermat fourfolds …",
  arXiv:2612.00772 (hexagon; states it has not been refereed by a human expert).
* Companion hexagon input "The Piggy Bank Theorem", arXiv:2612.00291 (the primes not
  dividing `m`), cited by Heavy Sack; used only as quoted.
* Classical: Shioda (inductive structure and Hodge classes of Fermat varieties),
  Aoki, Lefschetz `(1,1)`.

Full argument in [Proof.md](Proof.md).
