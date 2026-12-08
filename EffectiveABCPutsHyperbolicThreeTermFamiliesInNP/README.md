# Effective abc puts hyperbolic three-term families in NP, and some in P

Status: **conditional on effective abc (explicit computable C(ε)); Theorem 6 additionally on uniform effective abc over number fields of bounded degree (Vojta/Masser height form); Theorem 5 uses the effective form of the modified Szpiro inequality, which is a cited consequence of effective abc. Informal, not independently audited.** Nothing here is claimed unconditionally unless a row says "unconditional".

> **Correction (2026-12-08), to row 6′ and to the end of Theorem 6.** Two statements about BLIN_2 need changing. (1) The Pell-in-residue-class branch is not open: it is in NP unconditionally (TwoLeftUnknownBilinearSystemsAreNPComplete, `c7a092c`, Result 3, from compact representations). The congruence-free core is Lagarias's theorem, since substituting a = a₀ + Qs, b = b₀ + Qt turns the branch into a binary quadratic Diophantine equation in (s, t). So "BLIN_2 ∈ NP iff the Pell branch has short certificates" resolves positively, and abc is not needed there. (2) The count "7 of 8 branches under effective abc" silently uses the announced plane-curve height bound for the branch of irreducible factors of degree ≥ 4. There the degree is part of the input, and Theorem 6 is for fixed degree only; no standard form of abc is known to give height bounds polynomial in the degree. Correct statement: the cubic branch is in NP under effective abc over Q alone, through the Hessian syzygy and the Hall-type bound of Theorem 4. BLIN_2 is NP-complete under one hypothesis, polynomial height bounds for Thue equations with the form in the input. That hypothesis follows from the announced plane-curve bound, or from uniform effective abc over number fields with a constant polynomial in the degree. See CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses and ManinLawsAndAbcCorrectionsLedger.

The finiteness consequences of abc used below are classical (Lang, Elkies, Langevin, Oesterlé, Overholt, Dąbrowski; see Credits). What this package adds is the **complexity reading**: one compression inequality with an explicit threshold, and for each family the exact class that effective abc delivers, set against the best unconditional class.

## The hypothesis, exactly

For real η ≥ 1 and K ≥ 1, write **abc(η, K)** for the statement:

> for all nonzero coprime integers A, B, C with A + B = C, max(|A|, |B|, |C|) ≤ K · rad(ABC)^η.

- *abc (ineffective):* for every ε > 0 there is K with abc(1 + ε, K).
- *Effective abc:* additionally ε ↦ K(ε) is computable. This is the form needed for every class statement below; ineffective abc gives only "finitely many solutions for each input", which by itself places none of the languages below in any complexity class (they stay merely computably enumerable).
- *Uniform effective abc over number fields* (Theorem 6 only): for a number field L of degree ≤ D and a, b, c ∈ L with a + b + c = 0, h(a : b : c) ≤ (1 + ε)(log N(rad(a,b,c)) + log |D_L|)/[L : Q] + C(ε, D), with C computable (Vojta 1987; Masser 2002; Elkies 1991 uses this form).

Bit length of the input is n throughout; log is natural.

## Results

| # | Problem | Unconditional class (best known to us) | Under effective abc | Status |
|---|---|---|---|---|
| 1 | Compression inequality for a x^p + b y^q = c | — | log H ≤ (log K + η log abc)/(1 − η(1/p + 1/q)) whenever η(1/p+1/q) < 1 | PROVED from abc(η, K) |
| 2 | PPD: is k a difference x^p − y^q of perfect powers, (p, q) ≠ (2, 2)? | computably enumerable; decidability open (would need an effective Pillai conjecture) | **NP**, witness of bit length ≤ 13.2·n + O(1) | PROVED from effective abc |
| 3 | BROC: does n! + A = y² (or y^m, m ≥ 2) have a solution? | non-square A: decidable (Dąbrowski's residue argument); square A, e.g. A = 1 (Brocard's problem): decidability open | **P**: every solution has n ≤ max(3300, 6 log abs(A) + 4 log K(1/2) + 1) | PROVED from effective abc |
| 4 | MORD: does y² = x³ + k have an integer point? | decidable (Baker, Stark); witness bit length exponential in n, so NEXP; not known in NP | **NP**, every solution has log abs(x) ≤ (2 + O(ε)) log abs(k) + O_ε(1) | PROVED from effective abc |
| 5 | ELLCOND: is N the conductor of an elliptic curve over Q? | decidable; EXP via modularity and modular symbols; not known in NP | **NP**, certificate = minimal model + factored discriminant | PROVED from effective modified Szpiro (cited consequence of effective abc) |
| 6 | THUE_d: does F(x, y) = m have an integer solution (F a binary form of fixed degree d ≥ 3, part of the input)? | decidable (Baker); bounds exponential in the height of F, so witnesses of exponential bit length | **NP** | SKETCH (standard Siegel-identity argument) from uniform effective abc over fields of degree ≤ d(d−1)(d−2) |
| 6′ | Cubic Thue branch of BLIN_2 | open (FewLeftUnknownsFeasibilityTable) | **NP**; BLIN_2 is then in NP on 7 of its 8 branches, the remaining one being the Pell-in-residue-class branch, where abc is vacuous | from Theorem 6, d = 3 |
| 7 | SUNIT: do S-units u, v satisfy αu + βv = γ (S given as a list of primes)? | decidable (Baker; Győry–Yu); integers in the bounds have exponential bit length; NP-membership not known to us | **NP**; **P** for each fixed number of primes s | PROVED from effective abc |
| 8 | Pillai with given bases: a^x − b^y = c? | **P** (Laurent's two-logarithm bound) | P (abc changes only the constant) | control row; unconditional |

The extremes: row 3 takes a language whose decidability is unknown (it contains Brocard's problem) all the way to P; row 2 takes a merely c.e. language to NP; rows 4 and 5 move decidable problems from NEXP or EXP down to NP. Row 8 is the control: when Baker's method already gives bounds linear in n, abc changes nothing.

## Theorem 1 (compression inequality)

Assume abc(η, K) with η ≥ 1. Let p, q ≥ 2, let a, b, c be nonzero integers, and let x, y be nonzero integers with a x^p + b y^q = c. Put H = max(abs(a x^p), abs(b y^q)) and σ = 1/p + 1/q. If ησ < 1 then

  H^{1 − ησ} ≤ K · abs(abc)^η, that is, log H ≤ (log K + η log abs(abc)) / (1 − ησ).

*Proof.* Let A = a x^p, B = b y^q, C = c and g = gcd(A, B), which also divides C. The integers A/g, B/g, C/g are nonzero, coprime and satisfy A/g + B/g = C/g. Their radical divides rad(a)·rad(x)·rad(b)·rad(y)·rad(C/g), so it is at most abs(a)·abs(b)·abs(x)·abs(y)·abs(c)/g. Their maximum is at least H/g. So H/g ≤ K (abs(abc)·abs(x)·abs(y)/g)^η, hence H ≤ K g^{1−η} (abs(abc)·abs(xy))^η ≤ K (abs(abc)·abs(xy))^η since η ≥ 1. Finally abs(x)^p ≤ abs(a x^p) ≤ H gives abs(x) ≤ H^{1/p}, and likewise abs(y) ≤ H^{1/q}. Substituting, H ≤ K abs(abc)^η H^{ησ}. ∎

**Threshold.** If ησ ≥ 1 the final inequality holds for every large H and nothing follows. Under effective abc η may be taken as close to 1 as we like, so the families controlled are exactly those with σ < 1: the hyperbolic signatures 1/p + 1/q < 1. The Euclidean signature (2, 2) (Pell, conics, x² − y² = k) is never controlled; this is the same trichotomy as Darmon–Granville's for generalized Fermat equations.

**Uniform version.** Every hyperbolic pair (p, q) has σ ≤ 1/2 + 1/3 = 5/6. Taking ε = 1/10 and K = K(1/10): 1 − (11/10)(5/6) = 1/12, so for all hyperbolic (p, q) simultaneously

  log H ≤ 12 log K(1/10) + 13.2 log abs(abc).   (U)

## Theorem 2 (perfect-power differences in NP)

PPD = { k ≠ 0 : there are integers x, y ≥ 2 and p, q ≥ 2 with (p, q) ≠ (2, 2) and x^p − y^q = k }.

Under effective abc, PPD ∈ NP. *Proof.* Apply (U) with a = 1, b = −1, c = k: every solution has log max(x^p, y^q) ≤ 12 log K(1/10) + 13.2 log abs(k). Hence p, q ≤ log₂ of that bound, and x, y are below it. The witness (x, y, p, q) has O(n) bits; verification computes x^p and y^q with early abort once the bound is exceeded. ∎

Unconditionally PPD is computably enumerable. Its decidability is open: for fixed (p, q) Baker's method decides the equation, but no effective bound on p and q in terms of k is known in general (this is Pillai's conjecture; k = 1 is Mihăilescu's theorem). Ineffective abc gives finitely many solutions for each k (classical), which does not decide PPD. NP-hardness of PPD is open.

## Theorem 3 (Brocard–Dąbrowski equations in P)

BROC = { A ∈ Z : n! + A = y² for some integers n ≥ 1, y }, and BROC^pow = { A : n! + A = y^m for some n ≥ 1, m ≥ 2, y }.

Under effective abc, BROC and BROC^pow are in P. More precisely, every solution with y ≠ 0 has

  n ≤ max(3300, 6 log abs(A) + 4 log K(1/2) + 1)  (A ≠ 0).

*Proof.* The cases A = 0 (n! = y^m forces n = 1 by Bertrand's postulate) and y = 0 are immediate. Suppose n! ≥ 2 abs(A) (otherwise n ≤ log₂(2 abs(A)) + 1 and there is nothing to prove). Put Y = y^m with m ≥ 2, so Y ≥ n!/2. Let g = gcd(n!, A); it divides Y. The triple n!/g + A/g = Y/g is coprime; its radical is at most rad(n!)·rad(y)·abs(A)/g ≤ e^{θ(n)}·abs(y)·abs(A)/g, where θ is Chebyshev's function, and its maximum is at least Y/g. With η = 3/2 and K = K(1/2), and abs(y) ≤ Y^{1/2}:

  Y ≤ K (e^{θ(n)} Y^{1/2} abs(A))^{3/2}, so Y^{1/4} ≤ K e^{1.5 θ(n)} abs(A)^{3/2}, so log Y ≤ 4 log K + 6 θ(n) + 6 log abs(A).

Using log Y ≥ log n! − log 2 ≥ n log n − n − 1 and θ(n) < 1.01624 n (Rosser–Schoenfeld):
n (log n − 7.1) ≤ 4 log K + 6 log abs(A) + 1. For n ≥ 3300 we have log n − 7.1 ≥ 1. ∎

The algorithm tries each n up to the bound (O(n_bits) values), computes n! + A (O(L log L) bits for L = input length), and tests for a perfect m-th power for each m ≤ log₂(n! + A): polynomial time.

Unconditionally: for A not a perfect square (including all negative A) the equation has finitely many solutions, effectively, because n! ≡ 0 forces A to be a quadratic residue modulo every prime p ≤ n not dividing A (Dąbrowski 1996); the bound comes from the least prime at which A is a non-residue, which is exponential in n by Burgess and polynomial under GRH. For square A the question is open; A = 1 is Brocard's problem. Overholt showed that a weak form of abc gives finiteness for A = 1. **The step from "decidability unknown" to P is the largest drop obtained here.** The reason is that the witness set {n!} is lacunary: only O(n_bits) candidates lie below the abc height bound, while rad(n!) = e^{O(n)} is exponentially smaller than n! = e^{n log n − O(n)}.

## Theorem 4 (Mordell curves in NP, with Hall's exponent)

Under effective abc, every integer point of y² = x³ + k (k ≠ 0, xy ≠ 0) satisfies log abs(x) ≤ (2 + O(ε)) log abs(k) + O_ε(1), so MORD ∈ NP.

*Proof.* Theorem 1 with a = 1, b = −1, (p, q) = (3, 2), c = −k, η = 1 + ε: σ = 5/6, so log H ≤ (log K + (1+ε) log abs(k))/(1/6 − 5ε/6) = (6 + O(ε)) log abs(k) + O_ε(1), and abs(x)³ ≤ H. ∎

This is the abc ⇒ weak Hall implication (classical); the exponent 2 cannot be lowered in a bound valid for all solutions, because Danilov (1982) and Elkies (2000) give infinitely many solutions with abs(x) ≫ abs(k)². Whether the *least* witness can be shorter than 2n bits is open. Unconditionally the best bounds (Baker 1968, Stark 1973: log max(abs(x), abs(y)) ≪_ε abs(k)^{1+ε}) have exponential bit length, which gives NEXP and no more.

## Theorem 5 (elliptic conductors in NP)

ELLCOND = { N ≥ 1 : some elliptic curve over Q has conductor N }.

Under effective abc, ELLCOND ∈ NP. *Proof.* Effective abc implies the effective modified Szpiro inequality max(abs(c₄)³, c₆²) ≤ K′(ε) N^{6+ε} for the minimal model (Oesterlé; the standard derivation applies abc to c₄³ − c₆² = 1728Δ and is effective when abc is). Hence the minimal model's coefficients have O(n) bits. The certificate is the model together with the prime factorization of Δ (each prime with a Pratt certificate); Tate's algorithm at each prime of Δ runs in polynomial time and returns the conductor exponents. ∎

(We checked the gcd step only at primes p ≥ 5, where minimality gives ord_p gcd(c₄³, c₆²) ≤ 11; at 2 and 3 we rely on the cited derivation.) Unconditionally ELLCOND is decidable and in EXP: by modularity, curves of conductor N correspond to rational weight-2 newforms of level N, which modular symbols compute in time polynomial in N. NP-membership is not known unconditionally; the obstruction is precisely that no polynomial bound on the height of a curve in terms of log N is known, which is the content of the Frey–Szpiro direction of abc. Membership in coNP is open even under abc.

## Theorem 6 (Thue equations of fixed degree; the cubic branch of BLIN_2)

Fix d ≥ 3. THUE_d: input an irreducible binary form F ∈ Z[x, y] of degree d and m ≠ 0; question: is F(x, y) = m solvable in integers? Under uniform effective abc over number fields of degree ≤ d(d−1)(d−2), THUE_d ∈ NP.

*Sketch.* Reduce to primitive solutions (gcd(x, y)^d divides m). Write F = a₀ ∏(x − θᵢ y), let L = Q(θ₁, θ₂, θ₃), and use Siegel's identity β₁ + β₂ + β₃ = 0 with βᵢ = a₀(θⱼ − θₖ)(x − θᵢ y), (i, j, k) cyclic. (i) Every prime of L at which the βᵢ do not all have the same valuation divides some βᵢ, hence lies over a rational prime dividing a₀·m·disc(F), because ∏ᵢ a₀(x − θᵢ y) taken over all d roots equals a₀^{d−1} m. So log N(rad) ≤ [L : Q] log abs(a₀ m disc F). (ii) log abs(D_L) = O_d(log abs(a₀ disc F)). (iii) Recovering x and y from two of the λᵢ = x − θᵢ y, together with Mahler's root-separation bound, gives h(β₁ : β₂ : β₃) ≥ log max(abs(x), abs(y)) − O_d(n). The gcd ideal of the βᵢ divides a fixed power of a₀ disc(F) because (x, y) = 1. Combining (i)–(iii) with uniform abc over L gives log max(abs(x), abs(y)) = O_d(n). ∎ (Standard; cf. Bombieri, van Frankenhuysen. The constants have not been tracked.)

For d = 3, [L : Q] ≤ 6. This closes the cubic Thue branch left open in FewLeftUnknownsFeasibilityTable: under uniform effective abc over sextic fields, BLIN_2 ∈ NP on 7 of its 8 branches. The last one, Pell orbits in a residue class, has signature (2, 2), where Theorem 1 is vacuous (Pell equations have infinitely many solutions unconditionally, so no form of abc can bound them). Hence **BLIN_2 ∈ NP under effective abc if and only if the Pell-in-residue-class branch has polynomial certificates**, a question about compact representations of units that abc does not touch. Since BLIN_2 is NP-hard and not in coNP unless NP = coNP, this would make it NP-complete.

## Theorem 7 (S-unit equations)

SUNIT: input primes p₁, …, p_s (in binary; primality checkable in P) and nonzero integers α, β, γ; question: are there u, v ∈ Z_S^× (signed rationals with S-smooth numerator and denominator) with αu + βv = γ?

Under effective abc, SUNIT ∈ NP, and for each fixed s it is in P. *Proof.* Write u = u₁/u₂ and v = v₁/v₂ in lowest terms and clear denominators: A + B = C with A = α u₁ v₂, B = β v₁ u₂, C = γ u₂ v₂. Every prime dividing ABC is in S or divides αβγ, so after dividing by g = gcd(A, B, C), abc gives max(abs(A/g), abs(C/g)) ≤ K (N_S abs(αβγ))^{1+ε}, with N_S = p₁⋯p_s. Since αu/γ = A/C, h(u) ≤ log K + (1+ε)(log N_S + log abs(αβγ)) + log abs(αγ); likewise for v. So every exponent of u and v is O(n), the exponent vectors form an O(n log n)-bit certificate, and verification is exact rational arithmetic on O(n)-bit numbers. For fixed s the number of candidate exponent vectors is O(n)^{2s}. ∎

Unconditionally, effective bounds (Győry–Yu 2006 and predecessors) are exponential in s and polynomial in the largest prime of S, so the integers involved may have exponential bit length; we know of no unconditional NP certificate when S is part of the input.

## Theorem 8 (control: Pillai with given bases is already in P)

Input a, b ≥ 2 and c ≠ 0; question: a^x − b^y = c for some x, y ≥ 1? Unconditionally in P: with Λ = x log a − y log b and abs(Λ) ≪ abs(c)/a^x, Laurent's lower bound for linear forms in two logarithms gives x log a ≤ log abs(c) + O(log a · log b · (log x)²), so x and y are polynomial in n, and the search over them takes polynomial time. Effective abc gives x log a ≤ (1 + ε) log(ab·abs(c)) + O(1), which is the same class. **Lesson:** abc lowers complexity only where the unknowns are bases. Where the unknowns are exponents over fixed bases, linear forms in logarithms already do the job.

## What abc does not do here

- **No lower bounds.** Every class above is an upper bound. NP-hardness of PPD, MORD, ELLCOND, THUE_d and SUNIT is open; none of them has a self-bounding gadget in the sense of BooleanGadgetTransferLaw.
- **No coNP.** abc certifies sizes, not absence: in no row does it produce a short certificate of non-solvability, except where the whole candidate set is polynomial (row 3, and SUNIT with fixed s).
- **No effect at signature (2, 2) or with four or more terms.** See the companion package DividingLinesOfComplexityUnderABC.

## Open questions

1. Is PPD NP-hard, or in coNP, under effective abc? Is MORD?
2. Is the least integer point of y² = x³ + k always of bit length ≤ (2 − δ) n for some δ > 0? (All points cannot be, by Danilov.)
3. Under effective abc, does ELLCOND have coNP certificates? A natural candidate would be an abc-bounded list of all curves of conductor dividing N.
4. Does effective abc give polynomial-size certificates for THUE_d with d part of the input?
5. Is SUNIT NP-hard when S is part of the input?

## Credits

The abc conjecture: Masser and Oesterlé. Effective Mordell from abc via Belyi: N. Elkies. abc and Hall's conjecture: S. Lang; Danilov's and Elkies's families of large Hall solutions. abc and Pillai's conjecture: classical. Brocard's equation under abc: M. Overholt; the general n! + A = y² and the residue argument: A. Dąbrowski. Modified Szpiro and its equivalence with abc: J. Oesterlé, G. Frey, L. Szpiro. Uniform abc over number fields: P. Vojta, D. Masser. Siegel's identity: C. L. Siegel. Linear forms in logarithms: A. Baker, H. Stark, M. Laurent; S-unit bounds: K. Győry and K. Yu. Chebyshev bound: J. B. Rosser and L. Schoenfeld. Darmon–Granville trichotomy: H. Darmon and A. Granville. BLIN_2 branch table: FewLeftUnknownsFeasibilityTable (this repository). Primality: Agrawal–Kayal–Saxena; Pratt certificates.
