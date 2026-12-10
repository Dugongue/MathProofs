# Operation laws: index

**Status:** informal, not independently audited. This index collects eleven law packages on one question: how does the *structure of the operations* in a signature fix decidability and complexity, and what happens when specific operations are combined? The starting point is the closing-algebra and ignition laws of LawsOfTheManinProgramme (`7787540`): undecidability ignites when the atoms x + y = z and xy = z are forceable and gluable.

## 1. The packages

### Axis I: where undecidability enters (discrete structures)

| Package | Commit | Law in one line | Instances (summary) | Status |
|---|---|---|---|---|
| [GrowthAndGapsDoNotDecidePresburgerExpansions](../GrowthAndGapsDoNotDecidePresburgerExpansions/) | `cb38e5a` | **Negative.** No invariant of counting function, consecutive ratios or gaps decides Th(N, +, R). Twin sets with identical growth data fall on opposite sides, e.g. 4^N ∪ {4^c + 2^c} (decidable) vs 2^N ∪ 3^N (undecidable). a^N ∪ b^N is decidable iff a, b are multiplicatively dependent. | Büchi, Semenov, Cobham–Semenov, Hieronymi–Schulz, KLNOW, squares, primes (Nieuwveld, unconditional), polynomial sets | proved, with cited black boxes; two conjectures |
| [IgnitionDepthOfArithmeticExpansions](../IgnitionDepthOfArithmeticExpansions/) | `f49ab54` | Ignition depth ι, the least n with undecidable Σ_n-theory. A Σ_k quadratic germ gives ι ≤ k. Extremal operators (lcm, successor in a set) are Π₁, so classical full-theory ignitions sit at depth ≤ 2. Depth 1 needs Büchi-type Diophantine rigidity. 𝔹[Z] has undecidable full theory with ι ≤ 3. | J. Robinson (N, +, \|) and (N, S, \|), squares, polynomial sets, Lipshitz, Büchi's problem, the rank-one open cases | proved; one theorem conditional on Büchi_p |
| [CentralBilinearReadOutLawForMaltsevAlgebras](../CentralBilinearReadOutLawForMaltsevAlgebras/) | `7b4cf4f` | Mal'tsev form. Abelian implies linear and decidable. A pp-definable central bilinear read-out of infinite order implies a Σ⁰₁-hard Diophantine problem. Rings with f.g. additive group are decidable iff R² is finite. F.g. torsion-free nilpotent groups are decidable iff abelian. SL_n(Z), n ≥ 3, is Σ⁰₁-complete. | Herrmann–Gumm, Heisenberg/nilpotent groups, rings of integers, SL_n(Z), free/hyperbolic groups, RAAGs | proved, using Manin 7.2 |
| [InterfaceDegreeLawForCombinedOperationTheories](../InterfaceDegreeLawForCombinedOperationTheories/) | `b732726` | **Combination law.** At the ∃-level, a combination of linear theories stays decidable iff the interface has degree ≤ 1. Degree ≤ 1 covers locally finite free sharing (Nelson–Oppen, Tinelli–Ringeissen, Ghilardi) and affine gluing. Any pp-generated biadditive map of infinite order gives Σ⁰₁-completeness. The law is exact for polynomial interfaces between lattices. | Nelson–Oppen, Ghilardi, Robinson–Matiyasevich (+ with ×), Manin 7.2, Theorem A of 33720e7, Semenov's 2^x, Villemaire | proved for polynomial interfaces; one conjecture |

### Axis I′: where undecidability enters (fields and analytic operations)

| Package | Commit | Law in one line | Instances (summary) | Status |
|---|---|---|---|---|
| [DiscreteTrapLaw](../DiscreteTrapLaw/) | `86ecd8f` | Over any characteristic-0 field, a definable infinite finitely generated additive subgroup (a trap) ignites: it gives a definable order in a number field and an undecidable theory, and a Σ⁰₁-hard ∃-theory when the trap is ∃-definable. Finite generation, not discreteness, is the invariant. In R a discrete set whose consecutive ratios tend to 1 gives Z (via Hieronymi), so Bessel, Airy, Hardy-Z, total 1/Γ and total ζ define Z; sin∘log is the borderline. Multiplicative traps are inert in characteristic 0 and ignite in characteristic p. | Tarski, sin, Richardson, Wang, Laczkovich (2003, 2025), C_exp, Wilkie, Macintyre–Wilkie, van den Dries–Speissegger, J. Robinson, van den Dries 2^Z, van den Dries–Günaydın, Mariaule, Pheidas, Gitin, Fornasiero–Hieronymi–Miller, Hieronymi–Walsberg–Xu (22 rows) | Theorems A, B, C(i) proved; three conjectures |
| [ComparisonLawForIndependentScales](../ComparisonLawForIndependentScales/) | `d1a51e5` | Two independent scales ignite the full theory iff the ambient defines a comparison map (an order, or a valuation reading both scales discretely). The exception is the automatic (quadratic, Ostrowski) case in purely additive ordered ambients. Multiplication removes the exception, and ∃-fragments are scale-blind. New: the spiral γ^Z is stable in C but defines Z in R². A logarithm on the scale's domain makes (Q_p^an, (1+p)^Z) undecidable although both parts are tame. | Villemaire, Hieronymi–Schulz, KLNOW, Nieuwveld, Hieronymi 2010 and 2016, Hieronymi–Nguyen–Pak, van den Dries–Günaydın, Mariaule 2017 and 2019, Kannan–Lipton, Skolem order ≤ 4 (20 rows) | Theorems 1, 2 proved; four conjectures |

### Axis II: complexity below the wall

| Package | Commit | Law in one line | Instances (summary) | Status |
|---|---|---|---|---|
| [IdempotenceCapsOnlyThroughClosure](../IdempotenceCapsOnlyThroughClosure/) | `cb1d013` | An idempotent operation caps complexity only as a polymorphism (closure), by descent to the greatest solution. One-sided systems over 𝔹[G] are in P^{WP(G)} although 𝔹[Z²] bilinear is Σ⁰₁-complete. A finite max-closed language on N is Σ⁰₁-complete. Products of unknowns are never closed, so idempotence in the signature caps nothing. | Bulatov–Zhuk (semilattice polymorphism), tropical linear systems / mean-payoff games, residuated lattices, Boolean group semirings (13 rows) | proved |
| [CliffordLawForLinearMonoidEquations](../CliffordLawForLinearMonoidEquations/) | `e9857e1` | Linear systems over f.g. commutative monoids are in P for unions of groups (Clifford) and NP-complete when there is a homomorphism onto T = {0, 1, ∞}. The two cases are disjoint and give a complete classification for cancellative monoids. Positivity, not cancellation or idempotence, is the line. | Klíma–Tesson–Thérien (finite case), groups, semilattices, (Z/n, ·) (P iff n squarefree), Minkowski-set systems | proved; general dichotomy conjectured |
| [PositiveShadowCancellationLaw](../PositiveShadowCancellationLaw/) | `1090147` | The support map S[x] → 𝔹[N^n] is a homomorphism iff S is positive (zero-sum-free and entire). Over positive semirings support complexity is universal: 2^Ω(n) for the perfect-matching support versus O(n⁴) for det over Z, the zero test is linear (versus PIT), and the coefficient test is NP-complete (versus coC=P). | Valiant, monotone/tropical circuit lower bounds, Jerrum–Snir, PIT, GapP | proved; one step relies on a cited lemma |
| [TermConditionsVersusPolymorphismConditions](../TermConditionsVersusPolymorphismConditions/) | `8e4dd73` | Term identities (Mal'tsev, NU, semilattice, cyclic, Taylor) never tame the Diophantine problem. A Mal'tsev polymorphism is equivalent to affine, hence linear. The trivial idempotent clone is shared by NP-complete, ∃R-complete and Σ⁰₁-complete problems: polymorphisms see complexity, not decidability. | Bulatov–Zhuk, Bodirsky–Pinsker, McKenzie–Valeriote, (N, +) versus (Z, +, ×) | proved, except the non-medial Mal'tsev case |

## 2. One picture: operations ⇒ decidability ⇒ complexity

**(a) Ignition is a closing pair acting on an infinite finitely generated additive read-out.** In a discrete base (N, Z, f.g. rings, groups) the read-out is free. Ignition then needs a *degree-2 interface*: a pp-generated biadditive map with infinite-order values (InterfaceDegree, CentralBilinearReadOut). In a field the closing pair is free, so ignition needs a *trap*: a definable f.g. additive subgroup (DiscreteTrap). The two packages are the two halves of one statement. Manin 7.2, + with ×, Theorem A of the closing-algebra law, sin, C_exp and the differential residue groups are all instances.

**(b) Scales are a separate, weaker mechanism.** A single multiplicative or numeration scale (2^x, V_k, α^Z, orbits) never ignites in characteristic 0. Two independent scales ignite only through *comparison* (an order or a discrete valuation), and only for the full theory: ComparisonLaw, and GrowthAndGaps' "a^N ∪ b^N decidable iff dependent". This mechanism is invisible to growth data (GrowthAndGaps) and to the interface-degree test (InterfaceDegree marks Villemaire and Semenov as its limits).

**(c) The ∃/full split detects which mechanism is at work.** Degree-2 interfaces and ∃-definable traps ignite at depth 1. Scale interference and extremal operators (lcm, successor-in-set) ignite at depth 2–3 (IgnitionDepth). Every proved ∃-fragment with only scales is decidable (KLNOW, Nieuwveld, ComparisonLaw clause 5). The ignition-depth trichotomy conjecture and the scale-blind ∃ conjecture are the same prediction, seen from N and from the reals.

**(d) Below the wall, the operations fix complexity through closure and positivity.** Inverses and idempotence are both tame when they act on *solutions*: normal forms in the first case, descent to a greatest solution in the second (IdempotenceCaps, Clifford). Hardness enters through positivity, the Boolean/T-weight shadow, when unknowns are combined by a non-closed operation (Clifford, PositiveShadow). Polymorphisms detect exactly this split and nothing about decidability (TermConditions).

**(e) Combination.** Disjoint signatures over a locally finite shared part combine safely (Nelson–Oppen, Ghilardi). Sharing a *field sort* does not. R_exp and (R, 2^Z) are both tame and together define Z, and Q_p^an and (Q_p, (1+p)^Z) do the same, because the shared field carries a logarithm that converts a scale into a trap. The interface-degree law says when a shared operation is harmless (degree ≤ 1) and when it is fatal (degree 2, infinite order).

## 3. Refuted candidate laws

| Candidate | Refutation | Package |
|---|---|---|
| Sparse vs dense growth (counting, ratios, gaps) decides Th(N, +, R) | twin sets with identical growth data on opposite sides; a computable R ⊆ 2^N with Σ⁰₁-complete ∃-theory | GrowthAndGaps |
| Sparse ⇒ tame (density form) | E ∪ 2E (sums of distinct powers of 4 and their doubles) has density 0, is a basis of order 2, and is decidable; squares have density 0 and are undecidable | DiscreteTrap §7 |
| The ∃/full separation in (N, +, 2^N ∪ 3^N) comes from a missing extremal operator | successor and nearest-power maps are ∃-definable there, yet ι ∈ {2, 3} | IgnitionDepth |
| A semilattice polymorphism implies decidability | a finite max-closed language on N is Σ⁰₁-complete | IdempotenceCaps |
| Idempotence in the signature caps complexity | products of unknowns are never closed | IdempotenceCaps |
| Cancellation (or idempotence) is the complexity line for monoid equations | positivity (a T-weight) is the line; groups, semilattices and Clifford gluings are all P | Clifford |
| Non-abelian ignites; rank-2 abelian ignites | free and hyperbolic groups; RAAGs | CentralBilinearReadOut |
| Term conditions tame the Diophantine problem; Birkhoff-type correspondence without ω-categoricity | expansion argument; (N, +) versus (Z, +, ×) share the trivial clone | TermConditions |
| An infinite discrete set gives Z; discreteness is the invariant; dense data are tame | (R, 2^N) decidable; Q_p traps are never discrete; (R, Z + Z√2) defines Z[√2] | DiscreteTrap |
| One scale never ignites | real spiral; characteristic-p Frobenius (Pheidas, Gitin) | Comparison, DiscreteTrap |
| Two independent scales always ignite | (R, <, +, Z, √2Z) decidable; (Q_p, p^Z, (1+p)^Z) does not interpret PA | Comparison |
| Ignition depends only on the set | γ^Z is stable in C and defines Z in R² | Comparison |
| Tame + tame over a shared field is tame | R_exp with 2^Z; Q_p^an with (1+p)^Z | Comparison |

Corrections carried from earlier runs and respected here: there is no idempotence wall; locally finite does not imply decidable; the wall is the ∃⁰-theory of the base; NP comes only from certificate length; the tensor join is exact.

## 4. Top 10 conjectures

1. **Depth trichotomy** (IgnitionDepth): ι ∈ {1, 2, ∞} for natural expansions of (N, +). It predicts that (N, +, 2^N, 3^N) is Σ₂-undecidable.
2. **∃ is scale-blind** (Comparison, Conjecture 2): with only scales and no ∃-definable additive trap, the existential theory is decidable. Tests: ∃(Z, <, +, 2^N, 3^N, 5^N); ∃(R, +, ·, 2^Z, 3^Z).
3. **One top-order scale ⇒ decidable** (GrowthAndGaps, scale conjecture). It matches the comparison law.
4. **Polynomial density + gaps → ∞ ⇒ undecidable** (GrowthAndGaps, Conjecture 6).
5. **Complex split scales are stable** (Comparison, Conjecture 1): (C, +, ·, α^Z, β^Z) with separate predicates is stable and decidable, in contrast with R.
6. **Clifford dichotomy** (Clifford): every f.g. commutative non-Clifford monoid has a T-weight, so linear systems are in P or NP-complete.
7. **Polycyclic dichotomy** (CentralBilinearReadOut): the Diophantine problem of a polycyclic group is decidable iff the group is virtually abelian.
8. **Exponential-polynomial interfaces** (InterfaceDegree, Conjecture I): the degree law extends to interfaces such as x·2^x.
9. **Trivial idempotent clone ⇒ NP-hard** (TermConditions, Conjecture T).
10. **Skolem is decidable**, in its first-order form (Comparison, Conjecture 3; DiscreteTrap, Conjecture 3): no ∃-ignition without an ∃-definable trap. The real-analytic version: expansions of R by computable analytic operations have decidable ∃-theory, modulo Schanuel, unless an additive trap is ∃-definable.

## 5. Strongest laws and weakest patterns

The strongest results are the interface-degree law with its Mal'tsev form, the discrete-trap theorem with its existential clause over every field of characteristic 0, and the Clifford classification. Each is a theorem with a single invariant and proofs in both directions on its stated domain. Their authors flag these patterns as the ones most likely to fail: the depth trichotomy; polynomial density ⇒ undecidable (there is no structure theorem for Semenov-definable sets); scale-blindness of ∃ in the real field (it would need an effective subspace theorem); the general Clifford dichotomy; and Conjecture T.

## 6. Credits

All classical results are credited inside the packages, notably Presburger, Skolem, Tarski, Robinson, J. Robinson, Lipshitz, Büchi, Semenov, Cobham, Villemaire, Bès, Point, Hieronymi (with Schulz, Walsberg, Xu, Nguyen, Pak, Fornasiero, Miller), Karimov–Luca–Nieuwveld–Ouaknine–Worrell, Nieuwveld, van den Dries, Günaydın, Wilkie, Macintyre, Speissegger, Mariaule, Pheidas, Gitin, Richardson, Laczkovich, Nelson–Oppen, Tinelli–Ringeissen, Ghilardi, McKenzie–Valeriote, Herrmann, Gumm, Bulatov, Zhuk, Bodirsky–Pinsker, Klíma–Tesson–Thérien, Valiant, Matiyasevich, Davis–Putnam–Robinson and Koymans–Pagano.
