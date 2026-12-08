# The GRH dependency table: which conditional results rest on which Riemann hypothesis

## 0. Inputs and classes

- **(a) DGRH-Lean.** L. Alpöge with Claude, Lean proof of RH and GRH for Dirichlet L-functions, November 2026 (Lean-verified, not human-checked). Via Kronecker–Weber (on paper) this covers every Hecke/Artin L-function of an extension that is abelian over Q (package ArtinAndHeckeGRHFromAnnouncedERH, Proposition F).
- **(b) ERH-ann.** L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz, `ExtendedRiemannHypothesis.lean` (statement released without proof). By ArtinAndHeckeGRHFromAnnouncedERH, Theorems A, B and Proposition E, ERH-ann alone gives GRH for every finite-order Hecke L-function, confines zeros and poles of every Artin L-function in Re s > 0 to the critical line, and gives every effective Chebotarev and effective prime-ideal-theorem bound of Lagarias–Odlyzko type. (b+) marks a use that also needs the announced Artin holomorphy statement.
- **(c)** GRH for L(E,s), modular / automorphic L-functions or Grössencharacters of infinite type: given by neither input.

Method. A full-text search of all written results of this repository for GRH, ERH, generalized Riemann hypothesis, Dedekind GRH, Hecke GRH, Koiran, Lagarias–Odlyzko, effective Chebotarev, Hooley, Artin holomorphy / Artin's conjecture and GRH for L(E,s), followed by reading the cited argument (not the label) to decide which L-functions' zeros actually enter. The earlier discharge analysis of the November 2026 Dirichlet release is incorporated and extended. Classification test: which L-functions appear in the explicit formula or least-prime bound of the argument.

## 1. Rules used to classify

R1. Characters modulo n, quadratic / r-th power nonresidues modulo a prime, primes in progressions, subgroups of (Z/n)^× (Ankeny, Bach, Miller, Adleman–Manders–Miller, Lamzouri–Li–Soundararajan): (a).

R2. Chebotarev in an extension abelian over Q, prime counts in abelian number fields, "solvable splitting detected through the abelianisation": (a).

R3. Prime ideal theorem with GRH error for a non-Galois field Q[X]/(f) (Koiran), Chebotarev in non-abelian splitting fields (Lagarias–Odlyzko), Kummer fields Q(ζ_n, a^{1/n}) (Hooley, Lenstra, Moree–Stevenhagen): (b), ERH-ann alone (Proposition E: GRH for ζ_L of the relevant field suffices; no Artin holomorphy).

R4. Class-group characters, ray-class and ring-class characters of a field K ≠ Q, power-residue symbols over Q(ζ_r), nonresidues in F_{p^k} (Bach class-group generation, Buchmann, Hafner–McCurley, Belabas–Diaz y Diaz–Friedman, Buchmann–Shoup, Rónyai): finite-order Hecke, hence (b) by Theorem A. Note: even for quadratic K this is NOT (a), since ring and ray class fields of quadratic fields are generalized dihedral over Q; only the genus (2-torsion) part is Dirichlet.

R5. L(E,s), GL₂ twists, symmetric powers: (c).

## 2. The table

Package names refer to packages of this repository; statements without a package are quoted from the cited literature.

### (a) Resting on the Lean-verified Dirichlet theorem (no announced statement needed)

| Result | Package / source | Mechanism | Note |
|---|---|---|---|
| Rational isomorphism of multiplication tensors of products of abelian fields: decided from prime counts at p ≤ C log²(2D), deterministic polynomial time; sharp joint-prime hierarchy b_k with effective cutoff; shortest distinguishing prime tuple | AlpogeGrochowFourEngines, RiemannGrochowTransfers, ExactMatrixProofDegrees, DirichletGrochowPrimeTests, AlpogeGrochow | R2 | cutoff and algorithm new under (a); thresholds unconditional before |
| Special-linear tensor isomorphism over Q on odd cyclic étale isotopes in deterministic polynomial time | RiemannGrochowTransfers | R1, R2 | |
| Determinant-constrained module isomorphism: local–global with primes ≤ C4^s log²(2^{s+1}B), polynomial-size IPS refutations | DirichletGrochowPrimeTests | R2 (abelian field Q(ζ_{2^{k+1}}, √c), the Kummer field is deliberately avoided) | |
| Squarefree extension-degree spectra: counting error X^{11/35+ε}, square-root variance law | RiemannGrochowTransfers | RH only | "equivalent to RH" became a theorem |
| Deterministic L^{O(log L)} transporter search / factoring over every finite field (Evdokimov after reduction to the prime field) | RiemannGrochowTransporters | R1 | requires the reduction F_{p^m} → F_p; direct use over F_{p^m} would be (b) |
| Oriented and cyclotomic transport, deterministic polynomial time | DirichletGrochowPrimeTests | R1 | |
| NP-completeness of the prime-existence problem at the sharp bound C4^r log²(2D) | RiemannGrochowTransfers | R1 | |
| Quaternion SL panels, matrix-congruence witness lists, bilinear-form criterion, common reduction prime, non-abelian genus panel (fixed D₈ field unconditional + Legendre probes) | AlpogeGrochow, ExactMatrixProofDegrees | R1, R2 | |
| Abelian prime-selection counts in finite-prime circuit transfers | GRHValiantTransfers | R2 | parts 2–3 are (b), below |
| Non-abelian Frobenius tensor comparison when the squared character difference factors through the abelianisation | AlpogeGrochowFurtherTransfers | R2 | general case (b) |
| Brauer–Manin non-emptiness for conic bundles y² − az² = f(t) NP-complete (running time of the reduction), and the hyperelliptic transfer (Theorem H) | BinaryQuadraticsAndBrauerManinHardness | R1 | |
| Imaginary quadratic fields with class-group exponent dividing e: log D ≤ c(1 + e log(e+1)) (Weinberger), so bounded exponent forces bounded class number | ArtinAndHeckeGRHFromAnnouncedERH, Proposition G | R1 (one split prime ≪ log² D) | used in the binary-quadratic easy cases |
| Hilbert's Nullstellensatz restricted to instances whose solution components are abelian over Q: AM | (cited from the project's earlier Koiran analysis) | R2 | general HN is (b) |
| Miller's deterministic primality test, deterministic Miller–Rabin, φ(n) ⇒ factoring, deterministic r-th roots mod p (Adleman–Manders–Miller with a Bach nonresidue) | literature | R1 | external, now unconditional-modulo-Lean |
| Logical form: GRH-type hypotheses are Π₁ | LogicalFormOfDecidabilityQuestions | — | applies to both inputs |
| Three-product / product×Pell searches: the parts that use only Dirichlet primes and prime fibres | ThreeProductSearchBoundsAndGRH, FreeThreeProductSystemsDecidable | R1 | prime-fibre existence was unconditional (Dirichlet's theorem); GRH only bounds the search |

### (b) Conditional only on the announced ERH (Artin holomorphy never needed)

| Result | Package / source | Mechanism |
|---|---|---|
| Koiran: Hilbert's Nullstellensatz over C is in AM (hence Π₂^p) | HilbertNullstellensatzInAMUnderAnnouncedERH; Koiran 1996 | R3 (ERH for one non-Galois Q[X]/(f) per instance) |
| Downstream of Koiran: tensor isomorphism over C in AM (Grochow–Qiao); tensor orbit-closure intersection in AM and not coNP-hard unless PH collapses; Holant and bounded-degree homomorphism indistinguishability in AM; compact (orthogonal / unitary) tensor isomorphism in AM; tensor rank over C (Shitov) and the submodule-variety problem in AM; the degeneration problem in AM once its dimension bound is polynomial | project notes on tensor isomorphism, representation theory and degenerations | R3 |
| Bürgisser: VP = VNP over a field of characteristic 0 ⇒ PH ⊆ NC/poly (non-uniform); the char-0 Cook–Valiant transfer; the GRH-repaired char-0 step of the algebraic CSP trichotomy; Chatterjee–Tengse (succinct hitting sets ⇒ VP ≠ VNP or a uniform TC⁰ lower bound) | literature, used in the VP/VNP notes | R3 (constants eliminated by prime counts in arbitrary number fields) |
| Necessary-and-sufficient modular criterion for VP_C circuits; binary univariate polynomials of degree O(s log s) with no size-s circuit | GRHValiantTransfers (parts 2–3) | R3 |
| Non-abelian Frobenius tensor tests (general case); prime-field SZK protocol from two moments (signed-permutation Galois groups); square-zero Peirce tests with equal sign characters and dihedral image | AlpogeGrochowFurtherTransfers, ComplexityLensERH | R3, R4 |
| Effective Chebotarev with exclusions in the tensor-isomorphism atlas | TISLWorlds500 | R3 |
| Unmarked prime tests for multiplication tensors of arbitrary degree-e fields (smoothed Dedekind explicit formula); logarithmic-square marked-field test, optimal prime panels, Frobenius tensor promises (previously from Axiom's totally real / CM release, now for all fields) | GrochowDedekindTransfers, AxiomERHConsequences, ComplexityLensERH | R3 |
| "Solvable modulo all primes below B" for a fixed system is in P^FACTORING (small primes suffice by effective Chebotarev in a bounded-degree splitting field) | project note on modular solvability | R3 |
| Artin-type hypothesis (H) (near-primitive roots with Frobenius condition) ⇒ product×Pell non-Lucas branches decidable | ProductPellArtinHypothesisFromAnnouncedERH, ProductPellArtinHypothesisUnderAnnouncedERH, ProductPellNonLucasBranches, ProductPellNonLucasBadPrimes | R3 (Kummer fields; Hooley–Lenstra–Moree–Stevenhagen) |
| Hooley's quantitative Artin primitive-root conjecture | literature | R3 |
| Class groups: Bach generation by primes ≤ 12 log²|D|, Buchmann / Hafner–McCurley subexponential algorithms, "h_F ≥ m" certificates, norm-form computations | ClassGroupsNormEquationsAndTheTwoRiemannHypotheses; literature | R4 |
| Exact algebraic ranks from 2-descent rank-upper-bound certificates whose only analytic input is the Belabas–Diaz y Diaz–Friedman class-group test: previously only for positive discriminant without rational 2-torsion (totally real cubic field), now for every curve over Q carrying such a certificate, whatever the sign of its discriminant (complex cubic fields; quadratic fields for curves with rational 2-torsion) | AxiomERHConsequences (extension) | R4 — the descent is algebraic; no L(E,s) enters |
| Pell-type m = x² − dy² (d non-square) NP-complete under Las Vegas reductions; n = x² + f²y² NP-complete (squarefree conductor); prime classes generating a subgroup of exponent dividing 4 in P given (L) | BinaryQuadraticsAndBrauerManinHardness | R4 (ray classes of Q(√2), Q(i); running time only) |
| Binary-representation 1-in-3 reduction via prime ideals in prescribed ray classes of Q(i) (expected polynomial sampling) | project note on representation hardness | R4 |
| Buchmann–Shoup nonresidues in F_{p^k}; Rónyai's factoring for degrees with a small prime factor; Adleman–Lenstra irreducible polynomials (degrees not a power of 2) | literature | R4 / R3 |
| Deterministic polynomial-time factoring over F_p, as claimed by an unrefereed November 2026 companion preprint, whose analytic input is a zero-free strip for finite-order Hecke L-functions over cyclotomic fields | literature | R4; conditional also on the unrefereed algebraic reduction |
| Serre-type effective bounds via Chebotarev in division fields (exceptional primes, Lang–Trotter upper bounds) | literature | R3; the Murty–Murty–Saradha refinement is (b+) |

### (b+) Needing the announced Artin holomorphy statement as well

None of the project's results. Only the external refinement of Murty–Murty–Saradha (error |C|^{1/2} instead of |C| in effective Chebotarev) and results built on it.

### (c) Needing GRH for L(E,s) / automorphic L-functions — given by neither input

| Statement | Where | Note |
|---|---|---|
| Analytic rank bounds a(E) ≪ log N / log log N (Mestre-type), average analytic rank in families (Brumer, Heath-Brown, Young) | weak-BSD notes, calibration only | no project theorem depends on it |
| Every E/Q has infinitely many quadratic twists of analytic rank 2 or 4 (assuming GRH for all twists) | cited literature (2026 preprint) | not used |
| Moments of L(E × χ, 1/2) over Dirichlet χ | cited | GL₂ twists, not Dirichlet |
| Analytic rank of the curves with exact algebraic rank certificates | AxiomERHConsequences | algebraic rank is (b); analytic rank needs (c) and more |
| Hilbert's tenth problem results via GRH and automorphy for L(E,s) (Murty–Pasten type) | literature | not used by this repository's decidability results |

## 3. Consequences of the table

**Theorem 1 (collapse of the hypotheses).** Every GRH-type hypothesis used by a result in this repository's written decidability and complexity work, among those found by the search of §0, is implied by DGRH-Lean or by ERH-ann alone. None needs the announced Artin holomorphy statement, and none needs GRH for L(E,s), automorphic L-functions or Grössencharacters of infinite type; those appear only in calibration remarks and cited literature. Status: PROVED for the results listed (by the classification of each argument above and Theorems A, B, Proposition E of ArtinAndHeckeGRHFromAnnouncedERH); the completeness of the list is only as good as the search.

**Corollary 2 (the exact remaining gap for the Lean-verified input).** A result in class (b) moves to (a) exactly when the fields whose Dedekind zeta (or Hecke L-functions) enter are abelian over Q. For the three most-used class-(b) mechanisms the obstruction is structural, not technical:
- Koiran's HN ∈ AM: the counted fields Q[X]/(f) are generic, with Galois group S_n; restricting to abelian components gives the (a) variant, and for non-solvable components the counting is genuinely non-abelian (derangement classes).
- Class groups of quadratic fields: class-group characters are dihedral over Q; only the genus part is Dirichlet.
- Artin-type (H) and Hooley: Kummer fields Q(ζ_n, a^{1/n}) are non-abelian for n ≥ 3.
So no further result of the repository becomes Lean-verified-conditional without a new idea that avoids non-abelian Chebotarev (as was done, for example, for the determinant-constrained module test by working in the abelian field Q(ζ_{2^{k+1}}, √c)).

**Corollary 3 (complexity classes under the two inputs).** Under (a): every tensor-isomorphism / prime-panel algorithm of class (a) is deterministic polynomial time; factoring over finite fields is deterministic quasi-polynomial. Under (b), additionally: HN_C ∈ AM ⊆ Π₂^p, so every problem of the repository shown many-one equivalent to HN_C (tensor rank over C, submodule varieties, orbit-closure intersection, complex tensor isomorphism) lies in AM and is not coNP-hard unless PH collapses to Σ₂^p; and, granting the unrefereed reduction, factoring over F_p is deterministic polynomial time.

**Remark (Axiom's totally real / CM release).** Results previously derived from it (the 1,263 rank certificates, marked-field prime tests) stay valid under that input and are extended to all fields under ERH-ann; Axiom's input is strictly weaker than ERH-ann and strictly stronger than DGRH-Lean in scope.

## 4. Self-check

- Each (a) entry was checked for a hidden non-abelian field: the only borderline cases are the transporter search (needs the prime-field reduction; otherwise R4) and the non-abelian genus panel (fixed field, unconditional Chebotarev with fixed constants).
- Each (b) entry was checked for Artin holomorphy: Lagarias–Odlyzko and Koiran use ζ of one field; class-group algorithms use unramified Hecke characters (Theorem A for the Hilbert class field); Hooley/Lenstra use ζ of Kummer fields. None uses holomorphy of a non-monomial Artin L-function.
- The rank-certificate extension: the Belabas–Diaz y Diaz–Friedman test assumes GRH for Hecke L-functions of the cubic (or quadratic) field; that is R4, so ERH-ann suffices for every sign of discriminant. The certificate's other inputs (descent, independently verified points) are unchanged.
- Weakest step: completeness of the search (a result whose GRH use is unlabelled would be missed), and for several literature rows, the reading of the hypothesis from secondary sources (Bürgisser 2000, Chatterjee–Tengse, Adleman–Lenstra, the unrefereed factoring companion).
