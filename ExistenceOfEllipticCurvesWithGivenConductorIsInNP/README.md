# Existence of an elliptic curve with given conductor is in NP

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

ELLCOND: given N (in binary), is there an elliptic curve over Q of conductor N? The problem is decidable (modular symbols for Γ_0(N) and modularity; or Shafarevich via Baker), but every known algorithm runs in time polynomial in N, i.e. exponential in the input length log N, and the best unconditional height bound for a curve of conductor N is h(E) ≤ (1/4)N(log N)² + 9 (von Känel), which gives certificates of exponential length. What do the announced Szpiro inequality and the announced class-group bounds (through Brumer–Silverman) give?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **ELLDISC ∈ NP.** "Is there E/Q whose minimal discriminant is Δ?" (Δ in binary) is in NP: the invariants (c_4, c_6) of a minimal model are an integral point on Y² = X³ − 1728Δ, hence have O(log\|Δ\|) bits | PROVED using announced EffectiveMordell (via GenusOneFibresHaveShortIntegralPoints) |
| 2 | **ELLCOND ∈ NP.** A curve of conductor N has a minimal model with log max\|a_i\| ≤ 12 log N + c_0 (c_0 an absolute constant of tower size); the certificate is that model plus the factorisation of N, and the conductor is verified in deterministic polynomial time (Ogg's formula, Tate's algorithm only at 2 and 3) | PROVED using announced SzpiroConjecture (OverRationals) |
| 3 | **Counting.** #ELL(N) = number of Q-isomorphism classes of E/Q with conductor N is a #P function (reduced minimal models are unique), with #ELL(N) ≤ C_ε N^ε (Brumer–Silverman). So the complete list of curves of conductor N is computable with 2^{εn}·poly(n) queries to an NP oracle, n = log N, for every ε > 0 | PROVED from 2 and the announced ClassGroupsAndFields (Brumer–Silverman: KNOWN-IMPLICATION) |
| 4 | Same for "conductor dividing N" and for "good reduction outside the primes of N" (Shafarevich sets): membership in NP, list size ≤ C_ε N^ε | PROVED from the same |
| 5 | coNP membership of ELLCOND; NP-hardness; P^FACT | OPEN |

## Known versus new

KNOWN: Szpiro's and Frey's conjectures would bound the height of a curve of conductor N by O(log N) (folklore consequence); Brumer–Silverman (1996) reduce the count to 3-torsion of class groups; Kraus's conditions for integral models with given (c_4, c_6); Ogg's formula; Tate's algorithm; modular-symbol algorithms (Cremona). The announced statements are by L. Alpöge and coauthor.

NEW, to our knowledge (a prior-art search found no complexity classification of ELLCOND): the NP statements 1, 2, 4 as complexity results, and the NP-oracle enumeration in 3.

## Weakest step

Result 2 uses the announced Szpiro statement in the form recorded in our catalogue (max(\|c_4\|³, c_6², 1728\|Δ\|) ≤ B¹² for a globally minimal model, B = 6(K(36N)^{1+ε})^{1/(2(1−5ε))}); the additive constant is of tower size, so "NP" is formal: the certificate length is 12 log N plus an astronomically large constant. Result 1 inherits the hypothesis-matching step of GenusOneFibresHaveShortIntegralPoints.

## Open questions

1. Is ELLCOND in coNP? A certificate of non-existence would have to exclude N^{o(1)} candidate discriminants and the integral points on each corresponding Mordell curve.
2. Is ELLCOND NP-hard, or factoring-hard? Is it in P given the factorisation of N?
3. The same over a fixed number field K: the announced OverField Szpiro bounds the norm of the minimal discriminant; balancing the archimedean sizes by units and handling non-principal minimal ideals should give NP for each fixed K.

## Credits

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz; full proof not yet public (SzpiroConjecture.OverRationals; EffectiveMordell CurveHeights.Plane; ClassGroupsAndFields).
- L. Szpiro; G. Frey; A. Brumer and J. H. Silverman; A. Kraus; A. P. Ogg; J. Tate; J. E. Cremona; R. von Känel; A. Wiles, R. Taylor, C. Breuil, B. Conrad, F. Diamond (modularity).
- Related packages: EllipticCurvesOfFixedConductorUnderAnnouncedClassGroupBounds, GenusOneFibresHaveShortIntegralPoints, TwoLeftUnknownBilinearSystemsAreNPComplete.

Full proofs: [Proof.md](Proof.md).
