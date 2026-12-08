# Auxiliary prime choices in the Manin / Hilbert-tenth series and the two Riemann hypotheses: proofs

**Status: written proof, not independently audited; conditional results depend on the cited GRH statements.**
Informal mathematics; no computation.

Labels. **[D-GRH]**: GRH for Dirichlet L-functions, Lean-verified (L. Alpöge with Claude, November 2026), not
human-checked. **[ERH]**: CONDITIONAL on the announced statement ExtendedRiemannHypothesis.lean (L. Alpöge and
coauthor, December 2026; statement released without proof): RH for every Dedekind zeta function.

## 1. Census

Every place in the series where a proof picks an auxiliary prime, with what the prime must satisfy and what each
hypothesis changes. "Input-dependent" means the modulus or field grows with the instance.

| # | package, step | prime needed | kind | what GRH changes |
|---|---|---|---|---|
| 1 | FreeThreeProductSystemsDecidable, Lemma B (fibre value gP) | P ≡ b mod M | input-dependent, abelian | least P: M^5 (Linnik–Xylouris) → (φ(M) log M)² [D-GRH]; exponent only (ThreeProductSearchBoundsAndGRH) |
| 2 | ThreeProductTernaryFibresDecidable, Lemma 3 | Schur prime r | elementary | none (ThreeProductSearchBoundsAndGRH, Lemma 1.1) |
| 3 | ThreeProductTernaryRealQuadraticCase, inert prime ℓ_0 | (δ/ℓ_0) = −1 | input-dependent, one character | poly → O(log²) [D-GRH]; size only |
| 4 | ProductPellBrauerManinAndDivisorClasses Lemma B3; ProductPellLucasBranches | Frobenius class in K(η^{1/2^u})·Q(ζ_M) | input-dependent, non-abelian Kummer | §4: doubly exponential → polynomial in M, 2^ν [ERH]; [D-GRH] useless |
| 5 | DegreeSetUnionsOverAsphericalTargets, Lemma 8 | no root of x⁴ − x + 1 mod p | one fixed S_4 field | none; replaced by an exact law (SelfDegreesOfAQuarticMappingTorusAreNorms) |
| 6 | TwoProductsCannotDefineTheNaturals, ellipse/parabolic sieve | two prescribed quadratic characters | qualitative density only | none for the theorem; [D-GRH] would make a density rate uniform in the conductor (not worked out) |
| 7 | GaloisSourcesOfUndecidability, Construction 2.2 | q_m ≡ 2 mod all earlier q_n | sequence by CRT + Dirichlet | §2: forces log q_m ≥ 2^{m−1} log 3 under any hypothesis; removable |
| 8 | HilbertTenthIndexSetsAndDegreeSpectra, coding step | r_e least prime ≡ 1 mod ℓ_e | Linnik-type | removable (§2) |
| 9 | AlgebraicFieldsHilbertTenthSpectrum, coding step; HilbertTenthResidueCores (3) | q with √q outside finitely many fields | elementary (finitely many quadratic subfields excluded) | none |
| 10 | TameFieldsHilbertTenthTransfer, u_p | non-square unit at p, 1 mod other q | CRT, no prime needed | none |
| 11 | FrickeTwistsSeventeenHasseFailures, Cor 8 / Cor 10 | q in fixed classes mod 68 / fixed ray class of Q(√17) | fixed modulus | none for existence or asymptotic counts (≫ X/log X failures up to X); error terms only |
| 12 | Product thresholds H_n ≥ 99, Q_k ≥ 51; sign-selecting degree sets | none (Sun's system uses no auxiliary prime; primes in SignSelectingDegreeSets are example sets) | — | none |

**Theorem 1.1 (classification).** Each auxiliary prime of the series is of one of four kinds: (I) elementary or
removable (rows 2, 7–10); (II) in one fixed field or modulus, where only constants depend on any RH (5, 11);
(III) input-dependent in an abelian (Dirichlet) family, where [D-GRH] improves an exponent and nothing qualitative
(1, 3, 6); (IV) input-dependent Kummer–cyclotomic Chebotarev (4), where only [ERH] helps and the prime is used
existentially. Consequently no decision procedure of the series changes complexity class through its auxiliary
primes under either hypothesis. PROVED (as a census of the packages listed; the census is by search of the series'
proofs for prime choices, and could miss an unflagged one).

## 2. Galois sources without Dirichlet's theorem

GaloisSourcesOfUndecidability fixes odd primes q_0 < q_1 < … with q_n ∤ q_m − 1 (m ≠ n), chosen by q_m ≡ 2
(mod ∏_{n<m} q_n), and uses L_n = Q(ζ_{q_n}, 2^{1/q_n}).

**Proposition 2.1 (size of the CRT sequence).** Any sequence with q_m ≡ 2 mod ∏_{n<m} q_n satisfies
log q_m ≥ Σ_{n<m} log q_n, hence log q_m ≥ 2^{m−1} log 3. Taking the least admissible prime, log q_m ≤ (6 + o(1))^m
unconditionally (Linnik–Xylouris, exponent 5) and ≤ (3 + o(1))^m under [D-GRH] (exponent 2). PROVED.
*Proof.* q_m > ∏_{n<m} q_n since q_m ≡ 2 and q_m ≠ 2. With Q_m = ∏_{n<m} q_n: log Q_{m+1} ≥ 2 log Q_m, and
log Q_{m+1} ≤ (L + 1 + o(1)) log Q_m for a least-prime exponent L. ∎
So the reduction m ↦ "∃x x^{q_m} = 2" has instance size exponential in m whatever RH is assumed.

**Proposition 2.2 (removal).** Let q_0 < q_1 < … be any odd primes (e.g. all of them) and C_n the unique subfield of
degree q_n of Q(ζ_{q_n²}) (cyclic of degree q_n; Gal(Q(ζ_{q²})/Q) ≅ Z/q(q−1) is cyclic), g_n the minimal polynomial
of the Gaussian period generating C_n. Replacing L_n, x^{q_n} − 2 by C_n, g_n, Construction 2.2 and Theorem 2.5 of
that package hold verbatim, with no prime in a progression; g_n is computable in time polynomial in q_n, so
m ↦ "∃x g_m(x) = 0" is a polynomial-time 1-reduction in unary m. PROVED.
*Proof.* Let E'_n be the compositum of finite Galois extensions of degree prime to q_n. C_n ∩ E'_n = Q, since it is
a Galois subfield of C_n of degree dividing both q_n and a number prime to q_n; and C_m ⊆ E'_n for m ≠ n. So
τ_n := (id on E'_n, a generator on C_n) exists (fibre product over Q), τ_n|M = id whenever q_n ∤ [M : Q], and
τ_X = lim τ_{n_1}⋯τ_{n_k} exists as before. τ_X|C_m is a generator iff m ∉ X. Since C_m/Q is Galois and any root
of g_m generates C_m, g_m has a root in Q̄(τ_X) iff τ_X|C_m = id iff m ∈ X. The bound "only q_n ≤ B matter for
deg f ≤ B" is unchanged ([M_f : Q] divides B!). Lemma 2.3 (pseudo-finite realisation) uses only qualitative
Chebotarev and is unaffected. The period has absolute value ≤ q_n − 1 at each conjugate, so the coefficients of g_n
are at most q_n^{q_n} in size. ∎
The same replacement (conductor ℓ_e² instead of a prime r_e ≡ 1 mod ℓ_e) removes the Linnik prime of row 8;
alternatively any prime factor other than ℓ of Φ_ℓ(2) is ≡ 1 mod ℓ, which already makes that search terminate
without Dirichlet's theorem. (Sections 3–4 of GaloisSourcesOfUndecidability use the radicals 2^{1/q_n} over a
totally real base and are not touched by this remark.)

## 3. Finding the prime, not just bounding it (KNOWN-IMPLICATION)

For rows 1 and 3, where a solution of an instance is to be output, the prime must be found.
(a) Under [D-GRH], π(x; q, a) ≥ x/(2φ(q) log x) for x ≥ C q² (log q)^6, uniformly (explicit form of
ψ(x; q, a) = x/φ(q) + O(√x log² x)). Sampling a + kq, 0 ≤ k < x/q, and testing primality succeeds with probability
≫ 1/log x per trial: a Las Vegas algorithm in time polynomial in log q. Miller's deterministic primality test is
itself justified by [D-GRH] (Ankeny–Bach witness bound), or AKS is used unconditionally.
(b) Unconditionally, a possible exceptional zero β of a real character mod q depletes the classes with χ(a) = 1 by
a factor ≍ (1 − β) log q (Deuring–Heilbronn), so the per-trial success bound is only q^{−1/2+o(1)} effectively,
≫_ε q^{−ε} ineffectively (Siegel). To our knowledge no unconditional polynomial Las Vegas bound for a single
arbitrary modulus is known.
(c) Deterministic: the least such prime has size q^{1+o(1)} at best, so exhaustive search is exponential in log q
under any hypothesis; a deterministic polynomial-time algorithm is OPEN even under [D-GRH] (it contains the
deterministic prime construction problem).
In the series this step is never the bottleneck: the decision procedures test local conditions and do not need P.

## 4. The Kummer–Chebotarev primes of product × Pell

In ProductPellBrauerManinAndDivisorClasses Lemma B3 one needs a prime ℓ ≡ c mod M := lcm(m, 2^{s+1}) whose Frobenius
in LF is the class of ρ, where L = Q(ζ_{2^s}, η^{1/2^u}), η = 1 + √2, F = Q(ζ_M), u ≤ s − 2. Here n := [LF : Q] =
2^u φ(M) and LF is unramified outside 2M (η is a unit and Q(√2) ⊆ Q(ζ_8) ⊆ F).

**Proposition 4.1.** (a) [ERH] The least such ℓ is ≤ C (log d_{LF} + n)² ≤ C′ (2^u φ(M) log(2^u M))², polynomial
in M and 2^u ≤ max(2M, 2^ν). CONDITIONAL (Lagarias–Odlyzko / Bach–Sorenson, which need RH only for ζ_{LF}).
(b) Unconditionally the best general bound is d_{LF}^{C} (Lagarias–Montgomery–Odlyzko; explicit exponents by
Zaman, Thorner–Zaman, Kadiri–Ng–Wong), i.e. exp(O(2^u φ(M) log(2^u M))): doubly exponential in the bit length of M.
(c) [D-GRH] gives nothing here: LF/Q is non-abelian for u ≥ 1 (√η generates a non-abelian extension), so ζ_{LF} is
not a product of Dirichlet L-functions.
*Proof of the discriminant bound.* For Galois LF, log d_{LF} ≤ (n − 1)Σ_{p | 2M} log p + n log n (Serre,
Prop. 6 of "Quelques applications du théorème de densité de Chebotarev"), and Σ_{p|2M} log p ≤ log(2M). ∎
The prime is used only existentially (to show certain fibres are solvable), and solutions contain Pell solutions of
exponential size anyway, so no complexity class moves; the statement records the size of the auxiliary data.

## 5. Weakest steps

- Theorem 1.1 is a census by search; an auxiliary prime chosen without the words "prime", "Dirichlet",
  "Chebotarev" in the proof could be missed.
- §3(b) "no unconditional polynomial Las Vegas bound is known" is a literature statement, not proved.
- §4(a): the exact hypothesis of Bach–Sorenson (RH for ζ_{LF}) is quoted, not re-read.
- Row 6 rate under [D-GRH] is not worked out.

## 6. Sources

Linnik; T. Xylouris (2011); Y. Lamzouri, X. Li, K. Soundararajan (2015); E. Bach, J. Sorenson (Math. Comp. 1996);
J. Lagarias, A. Odlyzko (1977); J. Lagarias, H. Montgomery, A. Odlyzko (1979); A. Zaman; J. Thorner, A. Zaman;
H. Kadiri, N. Ng, P.-J. Wong; J.-P. Serre (Publ. IHÉS 54, 1981); N. Ankeny, E. Bach (least non-residue / Miller);
M. Deuring, H. Heilbronn, C. L. Siegel (exceptional zeros); M. Agrawal, N. Kayal, N. Saxena.
