# Logical complexity of the announced Diophantine statements

**Status: informal, not independently audited.**

**Label.** Unconditional (a statement about the announced statements, not a consequence of them). It concerns the conjunction of the announced Alpöge statements (Dec 2026; proofs not public) used jointly: 1, 2, 3, 4, 11, 23, 25, 28, 32, 33, 34, 36, 37, 38. Proved.

## Question

The 41 announced statements are stated with explicit Ackermann-type constants, which makes many of them look finitely refutable. Which of them are actually Π⁰₁, so that a false one would be refuted by a finite computation? Where does the conjunction leave arithmetic? And can its truth value depend on set theory (forcing, V = L)?

## Results

Complexities are upper bounds *at face value*, for the Lean formulations as written. We read only the clauses listed. The other clauses (5–10, 12–22, 24, 26, 27, 29–31, 35, 39–41) were not classified.

| Statement (clause) | Upper bound | Reason |
|---|---|---|
| 1 ERH; 2 Dedekind (both clauses); 3 Artin | Π⁰₁ | A zero off the line, or a pole, is certified by a finite argument-principle computation on a rational rectangle (Hecke/Brauer continuation is known and effective) |
| 4 abc over ℚ; 11 EffectiveRoth | Π⁰₁ | Strict inequalities between explicit algebraic quantities; no equality cases (Lindemann) |
| 23 UniformMordellCountSharp `Count` | Π⁰₁ | Genus of a plane curve is decidable; a counterexample is a finite list of points |
| 32 `Torsion`; 33 `LargeImageAbove`; 34 counts; 36 `InjectiveFrom 421` | Π⁰₁ | A counterexample is finite data whose hypotheses are decidable (abelian variety by equations, non-CM, mod-p image, field lists, two rational pairs) |
| 25 `BombieriLang` (qualitative) | Π⁰₃ (if general type is Σ⁰₁, see Theorem 2) | ∀V [¬GT(V) ∨ ∀F ∃G ∀x …] |
| 28 `Count` | Π⁰₃ (same proviso) | Its hypothesis "every point generates a field of general type" is Π⁰₂ |
| 37 `NoIntPairing`, `NoRatPairing`; 38 `FewIfBelow` | Π⁰₃ | f(ℤ²) = ℕ is Π⁰₂; boundedness below and the Landau count are Σ⁰₂ |
| 25 `HyperbolicFinite` | Σ¹₁ | The Brody hypothesis quantifies over entire curves. Its negation is a single existential over a real (Taylor coefficients) |
| 38 `SectorPacking` | Π¹₁ | Quantifies over all real slopes α (and real coefficients) |

**Theorem 1 (joint form).** The conjunction Φ of the classified clauses is ZFC-provably equivalent to Π⁰₁-core ∧ (three Π⁰₃ sentences) ∧ σ ∧ π, with σ Σ¹₁ and π Π¹₁. Consequently:
- (a) Φ is absolute between V and every transitive model of ZF containing ω, in particular L and every forcing extension (Mostowski). No announced statement in this list can be settled, or made independent, by forcing or by V = L.
- (b) If the Π⁰₁ core is false, its negation is provable in Robinson arithmetic Q, by exhibiting the counterexample. Hence the core is true as soon as it is consistent with PA. The same holds with Q replaced by ZFC.

**Theorem 2 (where the jump happens).** For curves (statement 23) the hypothesis "genus ≥ 2" is decidable, so 23 is Π⁰₁. For 28 the hypothesis "every subvariety is of general type" (hereditarily of general type, HGT) is Π⁰₂: ∀ subvarieties ∃ a pluricanonical certificate. Being of general type is Σ⁰₁ for the standard notion: there is an m with |mK| birational on a resolution, and resolution is constructive (Hironaka, in the algorithmic versions of Villamayor and Bierstone–Milman; cited by name). So 28 is Π⁰₃ at face value. It drops to Π⁰₁ on any subclass where HGT is decidable, e.g. curves (genus ≥ 2) and products of such curves (always HGT, by subadditivity over a base of general type).

**Corollary.** A false 28 need not be refutable by a finite computation, unlike 23. Whether it is depends on the open question of whether HGT is decidable, or at least Π⁰₁. The Brody clause of 25 is the only classified clause that leaves arithmetic and sits at Σ¹₁. Turning it into an arithmetical statement is equivalent to an arithmetical description of Brody hyperbolicity for projective varieties over number fields, not known to us.

## Why the statements are needed jointly

Theorem 1 is a statement about the conjunction. Its content is that the explicit statements form a Π⁰₁ core while three qualitative clauses (25, 28, 37/38) and two analytic clauses (25 Brody, 38 sectors) leave Π⁰₁. Only the last two leave arithmetic. The absoluteness claim (a) needs every conjunct classified, not just the core.

## Prior art

Π⁰₁-ness of RH (folklore; e.g. via the Lagarias or Davis–Matijasevič–Robinson reformulations, cited by name). Mostowski and Shoenfield absoluteness (Jech, Set Theory, cited by name). Kreisel's observation that Π⁰₁ statements are "true if consistent" (cited by name). Algorithmic resolution of singularities (Villamayor; Bierstone–Milman; cited by name).

## Open questions

1. Is HGT (hereditarily of general type) decidable for projective varieties over ℚ̄?
2. Is Brody hyperbolicity of projective varieties over ℚ̄ arithmetical? Is it decidable? This would make the Brody clause of 25 Π⁰₃ or better.
3. Classify the remaining clauses, in particular 10 (BMY, "computable, unwritten" constant: Σ⁰₃ at face value), 24 (Vojta) and 29/30 (Zilber–Pink with hand-made Shimura data).

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (Lean statements only). A. Mostowski, J. Shoenfield, G. Kreisel; E. Hecke, R. Brauer; H. Hironaka, O. Villamayor, E. Bierstone, P. Milman. E. Viehweg (subadditivity, cited by name).

Proofs: [Proof.md](Proof.md).
