# Index: shrinking the special-linear tensor isomorphism question (OQ 1.9)

Status: informal, not independently audited. This index covers nine packages written in one campaign, which aimed the fixed-object, rank-law, decidability, logic and arithmetic methods of this repository at one problem. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135) is not solved.** It asks whether special-linear 3-tensor isomorphism TI_SL reduces in polynomial time to ordinary tensor isomorphism TI over the same field. What the campaign did is two things:
- prove a decomposition with a theorem on every edge, ending in a small explicit residual;
- prove general laws that close whole method classes around that residual.

## The question in one paragraph

TI ≤ TI_SL over every field by zero padding, so "TI_SL = TI" means "TI_SL ≤ TI". For a pair T′ = g₀T write d_i = det g₀,ᵢ. On strongly rigid tensors (almost all n×n×n tensors over F_q for n ≥ 8), TI_SL asks whether the charge (d₁, d₂, d₃) is trivial in Q = F_q^* × (ℤ/γ)², γ = gcd(n, q − 1). The F_q^* coordinate is the **geometric part** d₁d₂d₃; the (ℤ/γ)² coordinate is the **Kummer part** (d₁, d₂ mod n-th powers). An unconditional "no" would prove P ≠ NP (ChargePseudorandomnessForSpecialLinearTI). The realistic targets are therefore a positive reduction, a conditional one, or sharper barriers.

## The residual speck

> **Speck.** For every format and every q: OQ 1.9 ⟺ GEO ≤ TI and KUM ≤ TI.
> - GEO: is there a transporter with d₁d₂d₃ = 1?
> - KUM: special-linear isomorphism under the GEO promise.
>
> On almost every orbit (n ≥ 8), given a TI oracle and an isomorphic generic pair, the open part is:
> - (G) compute d₁d₂d₃. Over large fields this is one invariant-equality test f(T′) = f(T), with f of weight prime to q − 1.
> - (K) only if gcd(n, q − 1) > 1: compute the gcd(n, q − 1)-th power-residue symbol of d₁.
>
> Moreover, (G) over F_q is implied by OQ 1.9 on the rigid core over any one field F_{q^{mn}}. So in the coprime regime gcd(n, q − 1) = 1, the whole rigid-core question over a small field follows from the question over a larger field.

Every other branch is closed by a theorem, equivalent to (G) or (K), or of measure zero. The worst case does **not** shrink to the generic core: strong rigidity is not known to be testable with a TI oracle, and equivariant constructions cannot rigidify a tensor.

## The surviving method class

Combining the barriers proved here and earlier, any polynomial-time positive reduction must have all of the following properties.
- It reads coordinates of T′ non-generically. This puts it outside:
  - model S (Theorem G);
  - model C (covariant marks);
  - the generic-action world;
  - every one-sided structure-query algorithm below q^{Θ(n)} queries.
- For (K):
  - it is not an algebraic construction (Kummer conservation);
  - it is not an algebraic transport into a fixed orbit;
  - it is not a change of field or ring acting by a coefficient homomorphism;
  - it is not a field-uniform procedure whose TI queries have connected automorphism schemes.

  So it must use TI queries on structures with disconnected stabilisers (pins chosen from data) or q-specific arithmetic.
- For (G) when gcd(n, q − 1) > 1, it is not an algebraic covariant of degree < q (Theorem M5).
- Its correctness proof, if formalised in PV, converts TI transporters into an SL³ transporter (KPT witnessing).

## Packages

| Package | Headline | Status |
|---|---|---|
| SpecialLinearTensorIsomorphismReductionTree | The tree with a theorem on every edge. Splitting theorem in every format: OQ 1.9 ⟺ GEO ≤ TI ∧ KUM ≤ TI. Closed leaves: q = 2; a mode of dimension 1; concise cubes of F_q-rank n (Jennrich + Kruskal, no oracle, det Aut ⟨n⟩ = {XYZ = ±1}); classes with algebraic stabilisers. Rigid core: TI_SL = TI ∧ [π = 1] ∧ [d₁, d₂ ∈ F*ⁿ]; KUM reduced to one mode. Schwartz–Zippel caveat: the invariant form of GEO is a large-field statement. | proved / cited edges |
| ScalarAbsorptionLawForSpecialLinearOrbitProblems | General law: for any multigraded action of ∏GL_{n_i}, the SL-versus-GL charge is a quotient of a format group computed by Smith normal form. Pairwise coprime formats are Kummer-free for every q. Partial SL is pure Kummer. Non-concise modes are free. If stabilisers are unit groups of algebras, the SL problem is easy given search, so SL-isomorphism of quiver representations (SL-conjugacy and SL-equivalence of matrix tuples) is in randomised polynomial time. | proved; quiver corollary modulo cited module-isomorphism algorithms |
| NormalSubgroupOrbitLaw | General law for N ⊴ G with abelian quotient: structure queries see the charge only through controllers (one query) or marks (bounded leak). So the mark index decides. Index n for S_n gives even-GI ≤ GI and special code equivalence ≤ code equivalence. Index [n]_q for SL_n(q)³ gives structure-query complexity q^{Θ(n)} for TI_SL. TI_SL vs TI is the q-analogue of even-GI vs GI. "Reducible iff search + stabiliser" is sufficient, not necessary. | proved; lower bound modulo Cor G2 |
| ChargeTransportIntoAFixedOrbit | Fixed-object (Murphy-type) universality cannot concentrate OQ 1.9. Every algebraic equivariant map into a single orbit transports only algebraic characters, as a semi-invariant ratio, and never Kummer parts. γ > 1: no algebraic fixed orbit works. γ = 1: fixed-orbit universality is exactly evaluating one semi-invariant ratio. Also for alternating forms and class-2 groups. | proved |
| GenericActionWorldsForSpecialLinearTensorIsomorphism | Relativising the reduction is degenerate (a failing world exists iff OQ 1.9 is false). Relativising the action gives two real worlds: with TI queries of size ≤ 2^{n/2}/q, q^{n−1}/(12γ) − 1 calls are needed even with unbounded computation; one exterior-algebra controller of size 3·2^n + 1 suffices. Every GL_n(q)³-set of size < [n]_q factors through det. | proved; fail world rests on Cor G1 |
| ProvabilityOfTensorIsomorphismReductions | OQ 1.9 is Σ⁰₂ and absolute. A PV refutation gives a PV proof of P ≠ NP. An S²₂ refutation yields an FP^NP refuter. PV-provable reductions between NP problems are witness-producing (KPT). Zero padding is PV-provable. | proved (standard witnessing theorems cited) |
| MethodEliminationLadderForSpecialLinearTI | Every known route and barrier placed on the fidelity hierarchy and the elimination ladder. Tower theorem: field-uniform procedures with connected-stabiliser TI queries are base-change stable, so none reads the Kummer part. Explicit NO-over-F_q / YES-over-F_{q^k} pairs. Natural fidelity-0 realisations need controller size. | proved (general-G form sketched) |
| SpecialLinearChargeUnderChangeOfScalars | Transfers between fields and rings: TI and TI_SL descend along every regular extension (F_q(t)); F_q^* ⊆ F_{q^n}^{*n}, so GEO over F_q is TI_SL over F_{q^{mn}} on rational pairs; TI over F_{q^k} ≤ TI over F_q; hence OQ 1.9 over F_{q^{mn}} ⇒ GEO over F_q. Lifts to F_q[ε], ℤ/p² add an orthogonal additive charge. Kummer conservation under every coefficient homomorphism; absolute values are trivial on F_q-charges. | proved; Thm 4 modulo the CGQTZ Thm 4.1 compiler |
| GlobalSpecialLinearTensorIsomorphismByReductionModPrimes | Outside the Grunwald–Wang special case a nontrivial rigid charge over a global field is detected at places of density ≥ 1/(nφ(n)). OQ 1.9 over all finite fields ⇒ OQ 1.9 over F_q(t) on uniformly rigid pairs, with every oracle call a TI query over F_q(t); number fields under GRH. Explicit n = 8 pairs: over ℚ the charge (16, 1/16, 1) is invisible modulo every odd prime; over ℚ(√7) TI_SL fails the Hasse principle. | proved; height promise and GRH (number fields) as stated |

## General theorems (beyond TI)

| Law | Package | Other corollaries |
|---|---|---|
| Two-channel law for N ⊴ G, abelian quotient | NormalSubgroupOrbitLaw | even-GI ≤ GI; special code equivalence; diagonal code automorphisms = matroid-component scalars |
| Scalar-absorption / Smith-format law | ScalarAbsorptionLaw… | SL quiver representations in randomised P; Kummer-free formats |
| Fixed-orbit transport theorem | ChargeTransportIntoAFixedOrbit | alternating forms, class-2 p-groups; det on matrices as the only cheap shape |
| Action-relativised worlds; G-sets below the minimal index factor through det | GenericActionWorlds… | any GL_n(q)-refinement problem |
| Σ⁰₂ form, witnessing for NP reductions | ProvabilityOfTensorIsomorphismReductions | every reduction question between NP problems |
| Tower theorem (connected G, N with torus quotient) | MethodEliminationLadder… | SL_n^d on d-tensors |
| Regular descent; coefficient Kummer conservation; TI over extensions ≤ TI over base | SpecialLinearChargeUnderChangeOfScalars | any smooth group acting on tensors (Sp, O, monomial) |
| Density of detecting places for rigid charges | GlobalSpecialLinearTI… | any rigid charge sequence 1 → (F^*/F^{*n})^r → Q → F^* → 1 |

## What is closed, exactly

- **Closed classes (polynomial reductions or algorithms):**
  - q = 2;
  - a mode of dimension 1;
  - non-concise tensors, reduced to their concise cores;
  - partial SL with dimensions prime to q − 1;
  - concise cubes of F_q-rank n;
  - Kummer-free formats, reduced to GEO;
  - classes with algebraic stabilisers and search;
  - earlier repository classes: two commutative modes, torus kernels, the characteristic-p torus hinge, and norm chains for Galois multiplication tensors over number fields.

  Decidability over ℚ is trivial (Sarkisyan).
- **Closed method classes (barriers):**
  - model S, at every subexponential size (Theorem G);
  - algebraic covariants of degree < q when γ > 1 (M5);
  - model C (covariant marks);
  - one-sided structure queries below q^{Θ(n)};
  - the generic-action world;
  - for the Kummer part: algebraic constructions, algebraic fixed-orbit transports, coefficient-homomorphism changes of field or ring, and field-uniform connected-stabiliser procedures;
  - natural fidelity-0 realisations below the controller threshold.
- **Transfers proved:**
  - large field ⇒ small field, for GEO;
  - finite fields ⇒ F_q(t);
  - F_q ⊂ F_q(t) as the constant slice.
- **Open:**
  - (G) and (K) on the generic core;
  - the worst case outside the generic core;
  - fixed n ≤ 7 over large q;
  - n×n×2 pencils;
  - small q where every fixed semi-invariant may vanish;
  - the controller-size exponent in [n/2 − log₂ q, n + log₂ 3].

## Adversarial check

Every claimed reduction of the campaign was checked against Theorem G, Corollary C, Theorem M5, Proposition M3, the CP ⇒ P ≠ NP chain and the containment results.
- **Coordinate reading.** Edge M, Law 4 and SL matrix tuples read coordinates (Jennrich, module isomorphism) on tensors with non-central automorphism groups. Theorem G, which assumes central Aut, does not apply to them.
- **Consistency of query bounds.** The pin upper bound q^{O(n)} and the 3·2^n + 1 controller are consistent with Cor G1 and with Theorem G's 2^{n/2}/q.
- **Nothing violates the barriers.** No package claims a negative answer. No package relies on containment-constrained TI, which is NP-complete, except as a sufficient edge.

Three caveats were posted and are reflected here:
- The tower theorem's witness should use a tensor whose automorphism *scheme* is Z (geometric and infinitesimal rigidity), so that the query TI(T, T′) is itself admissible.
- The fixed-orbit "universality exists" for γ = 1 is a large-field statement, the same Schwartz–Zippel caveat as the tree's edge F.
- The splitting theorem's γ² Kummer representatives need a power nonresidue: randomised, or deterministic for p ≤ poly or under ERH.

## Most likely wrong

1. Theorem 5 of NormalSubgroupOrbitLaw and the fail world of GenericActionWorlds… rest on Cor G1/G2 of TensorStructureQueriesSeeOnlyDeterminants (informal; Landazuri–Seitz step audited once).
2. Theorem 4 of SpecialLinearChargeUnderChangeOfScalars and Cor 2.5 of NormalSubgroupOrbitLaw rest on the fixed-signature compiler applied to systems with a growing number of tensors and pins. It was checked once, in NormChainReductionForSpecialLinearTI.
3. The function-field transfer assumes a degree bound for rigid transporters (stated as a promise) and the uniform-rigidity hypothesis.
4. The general-G form of the tower theorem is a sketch. The 3-tensor and d-tensor forms are proved.

## Credits

X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (OQ 1.9, the TI_G framework, Theorem 4.1). V. Futorny, J. A. Grochow, V. V. Sergeichuk. Z. Ji, Y. Qiao, F. Song, A. Yun. S. Lang; D. Hilbert; W. Grunwald, S. Wang; N. Chebotarev; J. C. Lagarias, A. M. Odlyzko; A. Weil; R. A. Harshman, J. B. Kruskal; J. Krajíček, P. Pudlák, G. Takeuti; S. Buss; R. Parikh; V. Landazuri, G. M. Seitz. Earlier repository packages: SpecialLinearTensorIsomorphismIndex and its fourteen packages, SpecialLinearTensorIsomorphismOverInfiniteFields, CoprimeInvariantDegreesOfCubeTensors, ContainmentConstrainedTensorIsomorphism, CovariantMarkQueriesForTensorSearch.

How the pieces assemble: [Proof.md](Proof.md).
