# The transport dictionary: details and proofs

Tags: KNOWN (cited), PROVED (argued here), RECALLED (literature recalled from memory, to be checked against the
source), (AS) / (abc_K) conditional as named.

## 1. The function-field proofs, decomposed

- Denef (1979): H10(F_q[t]) undecidable, via Pell equations x² − (t² − 1)y² = 1 whose solutions are indexed by Z.
- Pheidas (1991, q odd) and Videla (1994, q even): H10(F_q(t)) undecidable with t in the language. Architecture
  (RECALLED): integers are read as orders at a place (valuation rings defined by quadratic or norm forms, where odd
  characteristic is used); the relation "b = p^s a" between orders is read from p^s-th powers, which are
  characterised by Artin–Schreier conditions at the two places 0 and ∞ of t (telescoping plus a pole count, see
  AdamsFrobeniusDescentAndTheArchimedeanGap §1); the positive-existential theory of (N; 0, 1, +, |_p) is undecidable.
- Shlapentokh, Eisenträger, Kim–Roush, Moret-Bailly: extensions to all global function fields and to rings of
  S-integers, adding norm equations, Riemann–Roch with the Weil bound (places of every large degree, functions with
  prescribed divisors) and elliptic curves with rank control.
- Eisenträger–Shlapentokh (2017): function fields of characteristic p whose constant field does not contain F̄_p
  (RECALLED). H10 over F̄_p(t), and over C(t), is open.

## 2. The dictionary

The (AS) properties, named once:

- AS-F: Frobenius endomorphisms F_m (m ≥ 1, F_m F_n = F_mn, "degree m") of an object 𝒳 over Spec O_K.
- AS-P: an additive Artin–Schreier operator F_m − id on 𝒳 whose image obeys an integer pole law at every place.
- AS-∞: integer orders at the archimedean places of 𝒳, compatible with addition (requirements G1, G2 of
  AdamsFrobeniusDescentAndTheArchimedeanGap).
- AS-D: a derivation N on 𝒳 with N F_m = m F_m N (Cartier-type relation; A3 of
  AbsoluteShtukaRequirementsAndCandidates).
- AS-W: a trace formula and a Riemann–Roch bound with height control on 𝒳 (A1, A2 there).
- AS-KS: a non-vanishing absolute Kodaira–Spencer map for stable curves over O_K with the function-field degree
  bound and explicit constants, for every number field (A4 there).
- AS-Def: an existential definition in K, produced from 𝒳, of the exponent relation D_m(𝔭) of §3.

| # | tool over F_q(t) | counterpart over K (number field) | over K unconditionally? | (AS) needed |
|---|---|---|---|---|
| T1 | constant field F_q, finite, x^q = x | {0} ∪ μ(K) = F_{1^N}-points, finite | yes (finite sets) | none |
| T2 | valuation rings at finite places | O_𝔭 existentially definable in K (J. Robinson for Q; Rumely, Shlapentokh) | yes | none |
| T3 | the place ∞ with integer order; F_q[t] = poles only at ∞ | archimedean places, real-valued log size only | no: integer order with additive compatibility impossible (Theorem 5.1 of the companion) | AS-∞ |
| T4 | product formula Σ deg(v) v(x) = 0 in Z | Σ_p v_p(x) log p = log|x|_∞ in R | real version yes; integer version no (no q > 1 has every prime as a power) | AS-∞ |
| T5 | absolute Frobenius x ↦ x^p, additive | x ↦ x^m, a monoid endomorphism (Deitmar's F₁ Frobenius), never additive; no ring endomorphism is an exact m-th power on an element of positive height (Theorem 2.1 of the companion) | no | AS-F, off K only |
| T6 | Artin–Schreier ℘, pole law at every place | no additive group obeys an integer pole law at an archimedean place; finite places force m divides e(v) (companion §5) | no | AS-P + AS-∞ |
| T7 | exponent structure (N, +, \|_p) | (N, +) via v_𝔭 (§3); \|_m is the relation D_m(𝔭) | (N, +) yes; \|_m unknown for K not totally real | AS-Def |
| T8 | derivation d/dt, K^p = ker d (Cartier); Mason–Stothers | no nonzero additive derivation of O_K (K2 of ObstructionsAbsoluteFrobeniusDerivation); Buium p-derivations, one prime at a time | no | AS-D |
| T9 | Riemann–Roch + Weil bound (places of every large degree, prescribed divisors) | Chinese remainder theorem + Minkowski; primes in progressions; Chebotarev density | yes, qualitatively | AS-W only for ERH-type uniformity |
| T10 | elliptic curves with rank control | rank-stable elliptic curves over O_K (Mazur–Rubin conditional on Sha; Koymans–Pagano unconditional for O_K) | yes for rings of integers | none |
| T11 | Hasse norm principle, quaternion algebras | Hasse–Minkowski, Albert–Brauer–Hasse–Noether | yes | none |
| T12 | constant-field extension F̄_q(t) | Q^ab = Q(μ_∞) = Q ⊗ F_{1^∞} | — | see §5 |

**A1 (PROVED).** Rows T1, T2, T9, T10, T11 exist unconditionally over every number field (KNOWN results cited in
the table). Rows T3, T5, T6 are impossible inside any number field by Theorems 2.1, 5.1 and Proposition 5.2 of
AdamsFrobeniusDescentAndTheArchimedeanGap, and T8 by K2. T4 exists only in real-valued form: an integer-valued
version would require deg: primes → Z and q > 1 with p = q^{deg p} for all p, impossible since 2 and 3 are
multiplicatively independent. ∎

So the transport problem is concentrated in four rows (T3/T4, T5, T6, T8), all of which are "Frobenius or
integer order at infinity", plus the read-out relation T7.

## 3. The one-relation reduction (A2)

Let K be a number field, 𝔭 a finite prime, v = v_𝔭, and

    D_m(𝔭) = {(x, y) ∈ (K^×)² : v(y) = m^s v(x) for some s ≥ 0},
    M(𝔭)   = {(x, y, z) ∈ (K^×)³ : v(z) = v(x) v(y)}.

**Fact P (RECALLED; Pheidas 1991, building on Denef).** For the primes p covered there, the positive-existential
theory of (N; 0, 1, +, |_p), with a |_p b meaning b = p^s a for some s ≥ 0, is undecidable.

**Theorem A2.** (i) If M(𝔭) is existentially definable in K (with parameters), then H10(K) is undecidable.
(ii) If D_m(𝔭) is existentially definable in K for a prime m covered by Fact P, then H10(K) is undecidable.

*Proof.* O_𝔭 is existentially definable in K (KNOWN, row T2). Fix a uniformiser π ∈ K as a parameter. On K^×
the relations v(x) ≥ 0 (x ∈ O_𝔭), v(x) = v(y) (x/y ∈ O_𝔭 and y/x ∈ O_𝔭), v(z) = v(x) + v(y) (v(z) = v(xy)), and
v(x) = 0, v(x) = 1 (v(x) = v(1), v(x) = v(π)) are existential. So (N; 0, 1, +) is existentially interpretable in
K, with domain {x : v(x) ≥ 0} modulo the existential equivalence v(x) = v(y), and every positive-existential
sentence over (N; 0, 1, +, R) with R = · (case (i)) or R = |_m (case (ii)) translates effectively into an
existential sentence over K with the same truth value. Case (i): the positive-existential theory of (N; 0, 1, +, ·)
is undecidable (MRDP). Case (ii): Fact P. The parameter π is algebraic and can be removed (algebraic parameters
are removable for algebraic fields: HilbertTenthResidueCores). ∎

Remarks. For K = Q, both relations are existentially definable by arXiv 2612.08971 (Z is then existentially
definable, and every recursively enumerable relation on orders is). For totally real K the same holds. For other
K, (ii) isolates the exact output the Frobenius channel would have to supply. AS-F, AS-P and AS-∞ are useful for
H10(K) only through AS-Def, because by requirement G3 of the companion package no Frobenius descends to K.

## 4. Which conclusions follow from which (AS) properties (A3, A4)

| target | status today | what suffices | label |
|---|---|---|---|
| H10(Q) | undecidable | nothing: arXiv 2612.08971 + MRDP | theorem |
| H10(O_K), every K | undecidable | nothing: Koymans–Pagano (2024); Alpöge–Bhargava–Ho–Shnidman | theorem |
| H10(K), K totally real | undecidable | nothing: arXiv 2612.08971 | theorem |
| H10(K), K multiquadratic | conditional on abc_K | AS-KS ⇒ abc_K ⇒ Z existentially definable in K (MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc) | (AS-KS); the step AS-KS ⇒ abc_K is the known-implication chain arithmetic BMY ⇒ Szpiro ⇒ abc cited in AbsoluteShtukaRequirementsAndCandidates, not rechecked here |
| H10(K), K of prime degree | conditional | AS-KS ⇒ abc_K, plus the Mazur–Rubin hypothesis over auxiliary fields (PrimeDegreeFieldsAndTheReachOfRankStability) | (AS-KS) + MR |
| H10(K), general K | open | AS-Def (Theorem A2(ii)); AS-F, AS-P, AS-∞ only via AS-Def | (AS-Def) |
| H10(Q^ab) | open | none of the listed properties (§5) | heuristic barrier |
| ERH and its consequences | announced | AS-W + AS-D ⇒ class-wise Stepanov upper bounds ⇒ ERH (K5 of ObstructionsAbsoluteFrobeniusDerivation) | (AS-W, AS-D); the Stepanov step itself is the open analytic heart (K3, K4 there) |

A3 (PROVED). H10(Q) undecidable is a theorem, so it is not AS-conditional. An AS-based proof would run through
T5/T6 on an auxiliary object and come back through D_m (Theorem A2), and D_m is already existentially definable in
Q unconditionally.

## 5. The Q^ab column (A5)

KNOWN/PROVED facts:

1. Q^ab = Q(μ_∞) (Kronecker–Weber) is the base change of Q to F_{1^∞} = {0} ∪ μ_∞ in the Kapranov–Smirnov
   sense, as F̄_q(t) = F_q(t) ⊗ F̄_q. Gal(Q^ab/Q) ≅ Ẑ^× corresponds to Gal(F̄_q/F_q) ≅ Ẑ.
2. Br(Q^ab) = 0. Proof: a class comes from Br(K) for a finite abelian K, with finitely many non-zero local
   invariants of order dividing n. Adjoin i (killing real invariants) and, for each finite place involved, a
   cyclotomic field in which that place has local degree divisible by n (a prime ℓ ≡ 1 mod n with the residue
   characteristic of order divisible by n modulo ℓ exists by Dirichlet and Chebotarev). The restriction has all
   invariants zero, hence vanishes by Albert–Brauer–Hasse–Noether. ∎ On the other side, Br(F̄_q(t)) = 0 by Tsen.
   So the quaternion and norm-form definitions of valuation rings (row T2, row T11) die on both sides.
3. The Adams Frobenius reaches Q^ab only as Galois action with finite orbits (Theorem 3.1 of the companion): it is
   the analogue of the arithmetic Frobenius acting on the constants F̄_q, not of the absolute Frobenius x ↦ x^p
   used in Pheidas's proof.
4. Over F̄_q(t) the absolute Frobenius and the Artin–Schreier operator are still available, and H10 is still open.
   The known proofs fail at the steps that need a non-closed constant field (RECALLED: Eisenträger–Shlapentokh
   2017).

Heuristic barrier (not a theorem). A transport argument for Q^ab would use tools from the F̄_q(t) column of the
dictionary. That column already has more tools than Q^ab (it keeps the absolute Frobenius), and H10 is open there.
So the F₁-dictionary predicts that no AS property on the list settles H10(Q^ab). The same bookkeeping, for C(t)
in place of F̄_q(t), is in MasonStothersWorldFunctionFieldComparison §4.

## References

Denef (1978, 1979); Pheidas (1991); Videla (1994); Shlapentokh (book, 2007); Eisenträger (2003); Kim–Roush (1992);
Moret-Bailly (2005); Eisenträger–Shlapentokh (2017); J. Robinson (1949); Rumely (1980); Mazur–Rubin (2010);
Koymans–Pagano (2024); Alpöge–Bhargava–Ho–Shnidman (2025); arXiv 2612.08971; Borger (2009); Kapranov–Smirnov
(1995); Deitmar (2005); Tsen (1933).
