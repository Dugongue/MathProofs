# Hasse principle densities for the quadric fibres of three-product systems

Status: **written proof, not independently audited; conditional results depend on the cited GRH statements.**
See [Proof.md](Proof.md).

H_3 asks for integer solutions of a linear system plus three constraints l·l' = l''. On its ternary stratum
γpq = L(x) + c₁, Q₃(x) = αp + βq + c (α ≠ 0), the fibres over q are affine ternary quadrics Q₃(Y) = h(q)/q², and
their integral points carry a genuine Brauer–Manin obstruction. Earlier packages decide the stratum by choosing one
fibre q = gP over a Dirichlet prime P. This package counts: how many fibres |q| ≤ X are locally soluble (N_loc),
how many are solvable (N_sol), and what the two GRH statements change.

GRH labels: **[D-GRH]** = uses GRH for Dirichlet L-functions, Lean-verified (Alpöge with Claude, Nov 2026), not
human-checked. **[ERH]** = conditional on the announced statement ExtendedRiemannHypothesis (Alpöge and coauthor,
Dec 2026; statement released without proof). [ERH] is not used.

## Results

| Statement | Status |
|---|---|
| Every fibre q ∉ E has admissible local points at every prime outside the bad set D, for every integer q, not only q = gP (elimination mod ℓ works for every valuation of q) | PROVED |
| N_loc(X) = c_loc·2X + O(1), c_loc a computable product of local densities at the primes of D | PROVED |
| Moving case (h₁ not a constant times a square): an obstructed fibre must have h₁(q) = u₀t², u₀ a signed squarefree D-unit; N_sol(X) = N_loc(X) − O(X^{1/2+ε}) (Bombieri–Pila) | PROVED, given Colliot-Thélène–Xu |
| Same, squarefree part of h₁ of degree ≥ 3 (includes the generic case αβ ≠ 0, h a squarefree cubic): only finitely many locally soluble fibres fail, effectively bounded (Baker) | PROVED, given Colliot-Thélène–Xu |
| A solvable fibre without any Dirichlet prime: \|q\| ≪ M^{2+ε}·2^{(2+ε)ω(D)}·H^{1+ε} unconditionally (M the local modulus); linear in M in the generic case. This matches the [D-GRH] prime bound (φ(M)log M)² with no hypothesis and beats Linnik's M⁵ | PROVED, unconditional |
| Real-place cases (j odd, or −dρ < 0): Hasse principle for every fibre on the selected half-line of q | PROVED, given Colliot-Thélène–Xu (other half-line OPEN) |
| Shape h = ρ(q − a)², Q(√δ) real: N_obs(X) ≤ #{n ≪ X with no inert prime factor outside D} ≍ X/√log X | KNOWN (Landau) applied, PROVED combination |
| Same, uniformly in the instance: N_obs(X) ≪ X(log log δ/log X)^{1/2}·log log 3D for X ≥ (log δ)^{10} | KNOWN-IMPLICATION, [D-GRH] (unconditionally effective only for log X ≫ (log δ)²) |
| Shape (ii) first solvable fibre: \|q\| ≤ M·ℓ₀·(\|E\| + 2) with ℓ₀ the least inert prime; ℓ₀ ≤ 2log²(δ rad D) under [D-GRH], ≪ (δ rad D)^{0.152+ε} unconditionally (Burgess) | PROVED / KNOWN-IMPLICATION [D-GRH] |
| Shapes h = ρ, ρq²: N_sol(X) = c_sol·2X + o(X), c_sol computable, and c_sol = 0 < c_loc occurs. This is the only regime where the Hasse principle fails on a positive proportion of fibres | PROVED, given Colliot-Thélène–Xu |
| Free stratum (\|S\| = 2, α ≠ 0, L ≠ 0): every locally soluble fibre is solvable; a solvable fibre with \|q\| ≤ M(\|E\| + 2) | PROVED, given Colliot-Thélène–Xu |
| Every Galois input in these strata is quadratic, so [D-GRH] covers every GRH-type refinement and [ERH] is never needed. [D-GRH] changes no density, no exponent of X and no decidability status; it only makes two thresholds polylogarithmic | PROVED (inspection) |

## Known vs new

Known: Colliot-Thélène–Xu strong approximation, spinor exceptions (for a fixed ternary form, locally but not
globally represented integers lie in finitely many square classes: Schulze-Pillot, Earnest–Hsia), Bombieri–Pila,
Baker, Landau–Selberg–Delange, Bach, Burgess. Counting Brauer–Manin failures over all coefficients of
ax² + by² + cz² = n: Mitankin, Santens. New: the fibre-family counts for the H_3 strata in each regime, the removal of
the Dirichlet-prime step by counting, and the accounting showing that GRH only touches effectivity thresholds.

## Weakest step

Colliot-Thélène–Xu and the Brauer generator, quoted as in the earlier packages; the model-theoretic step "definable
subsets of Q_ℓ are finite unions of balls up to finite sets" behind c_loc and c_sol; the integral-point count on
conics (k = 2) is stated, not written in coordinates.

## Open questions

- Asymptotic (not only upper bound) for N_obs in shape h = ρ(q − a)²: is it c X/√log X with c > 0 for some instance?
- The half-line of q not selected by the real-place argument.
- Densities on the residual cases h ≡ 0 (cone fibres) and α = β = 0, and for product × Pell, where the obstruction
 is a reciprocity condition on prime divisors of Pell sequences (densities there are Chebotarev densities in
 non-abelian Kummer fields, so [ERH] rather than [D-GRH]).

## Credits

- L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026.
- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (context; not used).
- J.-L. Colliot-Thélène and F. Xu (Compositio Math. 145, 2009); R. Schulze-Pillot; A. G. Earnest and J. S. Hsia.
- E. Bombieri and J. Pila; A. Baker; E. Landau, A. Selberg, H. Delange; E. Bach; D. A. Burgess; A. Macintyre; J. Denef.
- V. Mitankin (arXiv:1604.08510); T. Santens (arXiv:2010.11763); J.-P. Serre; D. Loughran and A. Smeets.
- Builds on FreeThreeProductSystemsDecidable, ThreeProductTernaryFibresDecidable, ThreeProductTernaryRealPlace,
 ThreeProductTernaryRealQuadraticCase, ThreeProductSearchBoundsAndGRH.
