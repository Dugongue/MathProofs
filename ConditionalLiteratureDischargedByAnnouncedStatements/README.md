# Conditional literature discharged by the announced Alpöge statements

**Status:** literature catalogue, informal, not independently audited. It assumes that all 41 statements announced by L. Alpöge and a coauthor in December 2026 are true (alpo.ge/statements_only.tar.gz; Lean statements only, full proofs not yet public). Every "now proved" in this package means *proved given those announced statements*.

## What this is

A large part of the literature proves theorems of the form "assuming abc / GRH / Bombieri–Lang / Vojta / uniform boundedness / Zilber–Pink / decidability of Skolem's problem, X holds". This package collects **286 such results**. For each one it records:

- the source;
- the exact hypothesis the source uses;
- the announced statement or statements that discharge it.

Each result is also checked against the exact Lean definition of the announced statement: which fields it covers, whether it is effective, which constants it gives, and what it is uniform in. Each entry is then put in one of these classes:

| Class | Meaning |
|---|---|
| MATCH | The announced statement implies the hypothesis exactly as the source uses it. The result is now proved. |
| MATCH VIA CHAIN | The hypothesis follows from the announced statements by a known implication, which the entry names. |
| PARTIAL | The announced form is weaker than what the source needs. The entry says which part still holds. |
| NOT DISCHARGED | A natural near miss that needs something outside the announcement. These are listed at the end of each part. |

| Part | Announced statements | Entries | MATCH | VIA CHAIN | PARTIAL | Near misses |
|---|---|---|---|---|---|---|
| [I](Part1.md) | abc (Q, fields, relative), Szpiro (+ sharp), FourTermEquation, PolynomialValues | 66 | 58 | 4 | 4 | 14 |
| [II](Part2.md) | ExtendedRiemannHypothesis, ArtinHolomorphy, DedekindConjecture, ClassGroupsAndFields | 88 | 59 | 27 | 1 | 16 |
| [III](Part3.md) | Effective/uniform/sharp Mordell, Bombieri–Lang (4 forms), Vojta, effective Faltings/Roth/Ridout/Subspace/Shafarevich, HeightConjecture | 60 | 42 | 15 | 3 | 12 |
| [IV](Part4.md) | Torsion, Serre uniformity, Lang–Silverman, Zilber–Pink (+ heights), Skolem, Positivity, BMY, Erdős–Szemerédi, Fueter–Pólya | 72 | ≈26 | ≈31 | ≈11 | 17 |

Section 0 of each part states what the Lean files for that part actually assert.

## What the announced statements give at the level of hypotheses

- **ExtendedRiemannHypothesis** is RH for the Dedekind zeta of every number field. Taking F = Q gives the Riemann Hypothesis itself.
  - Dedekind zetas of abelian extensions factor into Hecke L-functions. So it also gives GRH for every Dirichlet L-function and every finite-order Hecke L-function.
  - Adding **ArtinHolomorphy** gives GRH for every Artin L-function, because ζ_L = ∏ L(s,ρ)^{dim ρ}.
  - It does **not** give GRH for L(E,s), GL₂ forms, symmetric powers, Rankin–Selberg L-functions or infinite-order Hecke characters.
- **AbcInequalityRationals** is ε-abc over Q with an explicit tower constant. **AbcInequalityFields (a)** is the bounded-degree uniform abc of Vojta and Mochizuki, with explicit constants.
- **ClassGroupsAndFields** states several conjectures over Q directly: the ℓ-torsion conjecture |Cl_K[ℓ]| ≪ D^ε, Duke's discriminant-multiplicity conjecture, the weak Malle upper bound and N_n(X) ≪ X^{1+ε}.
- **UniformMordellCountSharp** gives #C(K) ≤ ack(11, g+[K:Q]+5). This is uniform in the genus and the degree.
- **SkolemProblem** gives decidability for all integer linear recurrence sequences. **SkolemPositivity** decides Positivity only for simple sequences and for "tame" dominant classes.
- **SerreUniformityQuestion** gives only astronomical bounds: p > 2^2^161 over Q, and p > c·d⁴ over fields of degree d.

## Headline consequences (all MATCH or MATCH VIA CHAIN)

**Analytic number theory and algorithms (Part II)**
- RH-equivalent statements become theorems:
  - Robin's inequality σ(n) < e^γ n log log n for n > 5040;
  - Lagarias's harmonic-number criterion;
  - Nicolas's primorial inequality;
  - de Bruijn–Newman constant Λ = 0 (with Rodgers–Tao);
  - von Koch's bound |π(x) − li(x)| ≪ √x log x;
  - Cramér's bound for prime gaps, O(√p log p).
- Artin's primitive root conjecture holds with Hooley's density, together with the Hooley-method family from Moree's survey.
- Weinberger: if a number field has infinitely many units, O_K is Euclidean iff it is a PID. Lenstra's Euclidean S-integers and Euclidean ideal classes also follow.
- Deterministic algorithms:
  - the Miller primality test with bases up to 2 log² n;
  - deterministic polynomial-time square roots and r-th roots mod p;
  - Evdokimov's quasi-polynomial factoring over F_q.
- The least prime in a progression mod q is below 2(q log q)². Bach's 12 log²|d_K| bound holds for generators of class groups, so class groups certified "under GRH" are now proved.
- Hilbert's Nullstellensatz over C is in AM ⊆ Π₂^p (Koiran).
- Serre's open-image theorem with an explicit bound (Mayle–Wang form). Cyclicity of E(F_p) has the expected density (Serre; Cojocaru–Murty).
- Brumer–Silverman: there are ≪ N^ε elliptic curves over Q of conductor N. Mordell's equation y² = x³ + k has ≪ |k|^ε integer solutions.
- Landau–Siegel zeros are ruled out, and Siegel's theorem becomes effective.

**abc consequences (Part I)**
- The generalised Fermat (Fermat–Catalan) equation has finitely many primitive solutions, so Beal's equation has finitely many counterexamples (Darmon–Granville).
- Pillai's conjecture holds.
- There are infinitely many non-Wieferich primes, including in progressions and in number fields (Silverman and successors).
- Squarefree values of polynomials have the expected density (Granville, Poonen).
- Brocard–Ramanujan has finitely many solutions (Overholt).
- Weak Hall conjecture.
- Erdős–Woods for k = 3.
- P(2ⁿ − 1) ≫ n^{2−ε} (Murty–Wong).
- Asymptotic Fermat holds over number fields (Browkin).
- Erdős problems #145, #208(i), #364, #366, #373, #393, #936, #937 and #977.

**Diophantine geometry (Part III)**
- Erdős–Ulam: there is no dense rational-distance set in the plane (Shaffaf, Tao; also Pasten via abc).
- Büchi's n-squares problem holds with M = 8 over every number field (Vojta).
- There is no polynomial bijection Q × Q → Q (Bresciani).
- Uniform Mordell (Caporaso–Harris–Mazur, Pacelli, Abramovich) holds with explicit Ackermann-type bounds. Rational Diophantine m-tuples have bounded size.
- Effective versions of Mordell, Siegel (all hyperbolic affine curves), Mordell–Lang for abelian varieties, Roth, n-variable S-unit equations and norm-form equations. Explicit Mahler ‖(r/s)ⁿ‖ bounds also follow.
- The Shafarevich conjecture holds for hypersurfaces (Javanpeykar–Loughran) and for canonically polarised varieties. Frey's height conjecture holds.
- Vojta-conditional theorems: gcd bounds (Silverman, Yasufuku, Huang) and level-structure bounds (Abramovich–Várilly-Alvarado, Abramovich–Madapusi Pera–Várilly-Alvarado).

**Uniformity, unlikely intersections, decidability, combinatorics (Part IV)**
- Skolem's problem is decidable, and so are the subspace orbit problem in every dimension and Positivity for simple linear recurrence sequences of every order.
- Zilber–Pink holds for mixed Shimura varieties, effectively. Through Gu–Huang it covers semiabelian varieties, which includes the CIT and the Bombieri–Masser–Zannier conjecture. Fully effective André–Oort follows.
- Kirby–Zilber: ECF axiomatises the pseudo-exponential field.
- Uniform torsion for abelian varieties holds, with explicit bound(g, [K:Q]). The uniform Rasmussen–Tamagawa conjecture follows.
- Isogeny degrees are uniformly bounded, with p ≤ c·d⁴ for non-CM curves.
- Lang's height lower bound holds, uniformly in the field.
- Erdős problem #52 (sum–product) holds over Z.
- The Fueter–Pólya conjecture holds. There is a polynomial injection Q² → Q (Poonen's question), and no polynomial maps Z² onto N.

## Where the announcement is too weak (selected)

- **Granville–Stark (abc ⇒ no Siegel zeros):** not discharged through the abc or Vojta statements. Their all-degree forms carry large discriminant coefficients and degree-dependent error terms. The conclusion follows from ExtendedRiemannHypothesis anyway.
- **Lagrange-constant computation (Ouaknine–Worrell):** needs Positivity at order 6 on exactly the class the announcement excludes.
- **Sharp Serre uniformity (p > 37):** not given. Zywina's classifications and the related lists stay conditional.
- **Results needing GRH for L-functions the announcement does not cover:**
  - Ono–Soundararajan on Ramanujan's ternary form;
  - Hooley's Hasse principle for nonary cubic forms;
  - effective Sato–Tate;
  - Mestre's rank bound, which also needs BSD.
- **Elliptic-curve ranks:** ClassGroupsAndFields with 2-descent gives only rank E(Q) = o(log N_E), not the O(log N/log log N) bound. The exact form of the 2-descent inequality has not been checked against Ellenberg–Venkatesh.
- **Results needing Baker's explicit abc:** Laishram's full ideal Waring, the complete list of Goormaghtigh solutions, and Shorey–Tijdeman's Erdős–Woods for all k. (Correction: Goormaghtigh finiteness needs only ε-abc; see [AbcImpliesGoormaghtighFiniteness](../AbcImpliesGoormaghtighFiniteness/).)
- **Sum–product over R or C:** not covered. It is false in that generality (Bloom–Sawin–Schildkraut–Zhelezov 2026). The announced statement is only for number fields of bounded degree.
- **Zagier's x⁷ + 3y⁷ injectivity** is not covered.
- **Existence of a perfect cuboid** stays open. Bombieri–Lang gives only non-density.

## Caveats

- The search was cut short by a search budget in all four parts. Citations that could not be re-checked are marked "(citation unverified)" or "(from memory)" in place, and so are a few near-miss lines.
- Some chains were assembled for this catalogue rather than quoted from a source. These are flagged in place: Part II #74 and #79, and Part I #55–57.
- Entries overlap between parts in a few places, for example Erdős–Ulam (I #53, III #11) and Mordell's equation (I, II #73). They are cross-referenced, not merged.
- This package does not establish the announced statements. It only records what follows from them.

## Credits

The conditional theorems are due to the authors cited in each entry. The announced statements are due to L. Alpöge and a coauthor (December 2026).
