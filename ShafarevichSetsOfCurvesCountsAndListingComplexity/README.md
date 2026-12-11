# ShafarevichSetsOfCurvesCountsAndListingComplexity

**Status: informal, not independently audited.**

**Label.** Results marked "given 18" or "given 34" hold given the 41 announced statements (Alpöge, Dec 2026; proofs not public). They use statement 18, `EffectiveShafarevich.lean` (`Statement`, i.e. `SmallModel (fun b => ack 28 (b + 5))`), and statement 34, `ClassGroupsAndFields.lean` (`UnramifiedOutsideWith`). The derivations are proved. Results marked "unconditional" need nothing announced.

## Question

Shafarevich's conjecture for curves (Faltings 1983) says that for fixed g ≥ 2, number field K and finite set S of primes, the set Sh_K(g, S) of K-isomorphism classes of smooth projective geometrically integral genus-g curves over K with good reduction outside S is finite. Faltings' proof gives no bound on its size and no algorithm. Statement 18 announces small plane models. How large is Sh_K(g, S), and how hard is it to list?

Equivalently, #Sh_Q(g, S) counts the S-integral points of the moduli space M_g. This is a count of integral points on a moduli space as the set of "allowed bad primes" grows, the analogue of the Brumer–Silverman count on the j-line.

## Notation

N_S = ∏_{𝔭∈S} N𝔭, s = |S|, d = [K:Q], D_K = discriminant, cs(K, S) = 1 + (log N_S)/d + log|D_K| (the `conductorSize` of the Lean file). M = M(g) = (8g−7)(4g−3) is the number of monomials of total degree ≤ 8g−8 in two variables. A = ack(28, g + d + 5) (Mathlib's Ackermann function). Sh^hyp ⊂ Sh is the hyperelliptic part.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Polynomial count.** #Sh_K(g, S) ≤ (2d²·2^{(d+1)(d+2)})^M · exp(M·d(d+1)·A·cs(K,S)). Over Q: #Sh_Q(g, S) ≤ 128^M e^{2MA} · N_S^{2MA}, with A = ack(28, g+6). So for each fixed g the count is polynomial in N_S, but the exponent 2M·ack(28, g+6) is not an elementary function of g | PROVED given 18 |
| 2 | **Twist lower bound.** If S contains 2 and every prime dividing 2g+1, then #Sh_Q(g, S) ≥ (4g+2)^{s} / (42(g−1)). The curves y² = x^{2g+1} − λ, λ ∈ Z_S^×, give this. For S = {p ≤ y}: #Sh_Q(g, S) ≥ N_S^{(log(4g+2) − o(1))/log log N_S} | PROVED, unconditional |
| 3 | **Hyperelliptic part is subpolynomial.** For 2 ∈ S and every ε > 0: #Sh^hyp_Q(g, S) ≤ C(g, ε)·N_S^ε. In particular #Sh_Q(2, S) ≤ C(ε) N_S^ε (genus 2 analogue of Brumer–Silverman). Unconditionally, the same proof gives #Sh^hyp_Q(g, S) ≤ C_g N_S^{κ_g} with κ_g explicit | PROVED given 34 (Beukers–Schlickewei unit-equation count and Robin's bound on ω cited by name); unconditional form PROVED (Schmidt's field count cited by name) |
| 4 | **Two-sided window for the hyperelliptic count.** For S = {p ≤ y} and g ≥ 2: N_S^{c₁(g)/log log N_S} ≤ #Sh^hyp_Q(g, S) ≤ C(g, ε) N_S^ε | from 2 and 3 |
| 5 | **Listing complexity.** Fix g. Input: S as a list of primes, n = Σ_{p∈S} ⌈log₂ p⌉ bits. The finite candidate set of models has 2^{O_g(n)} members (from 1), so Sh_Q(g, S) is computable from S. Every listing algorithm needs time ≥ #Sh_Q(g, S) ≥ 2^{c_g n/log n} on S = {p ≤ y} (from 2). So listing Shafarevich sets is exponential in the input length, up to the log factor in the exponent | candidate bound PROVED given 18; lower bound PROVED unconditional; per-candidate tests (good reduction at given primes, isomorphism of curves) decidable by standard algorithms, cost not analysed |
| 6 | **Ackermann versus elementary in g.** The hyperelliptic part can be listed in time elementary in (g, N_S). This was known: effective Shafarevich for hyperelliptic curves via S-unit equations (von Känel; Evertse–Győry). Given 16 (the Siegel clause of `EffectiveMordellSharp.lean`), the unit-equation step even has polynomial height bounds. For general (non-hyperelliptic) curves, the only bound derivable from the 41 statements has ack(28, g + 6) in the exponent | PROVED (hyperelliptic, assembled); general: OPEN whether elementary |

## Corollaries

- (Integral points on M_g.) Given 18, the number of Z_S-points of the coarse moduli space of genus-g curves that come from curves over Q with good reduction outside S is at most N_S^{O_g(1)}. On the hyperelliptic locus it is N_S^{o(1)} given 34, and it is never below N_S^{c/log log N_S}.
- (Decision version.) "Is Sh_Q(g, S) ≠ ∅?" is trivially YES once S ⊇ {2} ∪ {p | 2g+1}, by y² = x^{2g+1} − 1. For other S it is decidable given 18 (finite candidate set).

## Prior art

Faltings (finiteness). Brumer–Silverman (elliptic curves: N_S^ε given ℓ-torsion bounds; in this repository: EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds). Effective Shafarevich for hyperelliptic curves: von Känel; Evertse–Győry on binary forms of given discriminant. Unit-equation count: Beukers–Schlickewei. Earlier package ShapeOfTheAnnouncedShafarevichBoundsForHypersurfaces treats the hypersurface statement. To our knowledge, the polynomial count for all genus-g curves (1), the twist lower bound in this explicit form (2) and the N_S^ε hyperelliptic count (3) are not in the literature. The twist construction itself is elementary and may be folklore.

## Open questions

1. Is #Sh_Q(g, S) ≤ C(g, ε) N_S^ε for non-hyperelliptic curves (g ≥ 3)? Neither the plane-model route (1) nor the Jacobian route via `HeightConjecture.lean` (where the Ackermann constant is only additive) gives this.
2. Can Sh_Q(g, S) be listed in time elementary in g? Via `HeightConjecture.lean` plus Torelli, the exponent of N_S would be elementary in g. The additive constant ack(28, g + n + 6), exponentiated, still enters the running time.
3. Close the window of 4: is log #Sh^hyp_Q(g, {p ≤ y}) ≍ y/log y, as the twist family suggests?

## Credits

Statements: L. Alpöge and coauthor (announced Dec 2026). Classical inputs: Faltings, Brumer–Silverman, Beukers–Schlickewei, W. M. Schmidt (number-field counts), Robin (bound on ω), Serre (discriminant bound for local fields), von Känel, Evertse–Győry.
