# Partial planes in finite Desarguesian planes

Status: informal, not independently audited.

## The classical problem

**Erdős' question (EQ):** does every finite partial linear space (equivalently, every finite partial projective plane) embed in a finite projective plane? Hall's free closure embeds it in an infinite plane. The finite question is open. G. E. Moorhouse (slides, opened) shows that the weak and strong versions are equivalent, and that for each d some finite PLS embeds in no André plane of dimension d. He also shows that finding an embedding in a finite classical plane is at least as hard as factoring, and that the least such q can be doubly exponential. He asks for a good criterion for embeddability in a finite Desarguesian plane, and whether some PLS embeds in no translation net of dimension 2. In a poll he reports, conference participants believed the answer to EQ is yes, 22 to 2.

## The fit and its kill test

Our FreePlanesHaveNoConcurrenceWall shows that free planes realise exactly the open finite PLS and that Th_∃(π_n) is NP-complete. The brainstorm proposed: EQ ⟺ Th_∃(finite planes) = Th_∃(free planes), and asked whether the frame-scheme or ternary-ring machinery gives EQ for a restricted class.

**Kill test.** The proposed equivalence is **false as stated**, in both readings of Th_∃. The Fano plane is in a finite plane but in no free plane, and "five points with no three collinear" holds in free planes but not in PG(2, 2). The correct statement is EQ ⟺ Sat_∃(finite planes) = Sat_∃(all planes), where Sat_∃ means "true in some member". Free planes give exactly EQ restricted to open PLS. The machinery does give EQ for restricted classes: for every PLS realisable over a commutative field, and, up to a partial-spread completion step, for every PLS realisable over a skew field of finite degree.

## Results

| | Statement | Status |
|---|---|---|
| Prop 1.1 | Sat_∃(all planes) = sentences with a PLS diagram; NP-complete | proved |
| Thm 1.2 | EQ ⟺ Sat_∃(finite planes) = Sat_∃(all planes) | proved |
| Prop 1.3 | Free planes realise exactly the open PLS; "Th_∃(finite) = Th_∃(free)" is false in both readings; corrected: EQ for open PLS ⟺ Th_∃(π_4) ⊆ Sat_∃(finite planes) | proved |
| **Thm 2.2** | **Criterion.** Γ embeds strongly in some PG(2, q) ⟺ Γ embeds in P²(K) for some field K ⟺ 1 ∉ I_Γ in ℤ[X]. The set of characteristics is cofinite or finite | proved |
| Cor 2.3 | EQ holds for every PLS realisable in a Pappian plane | proved |
| Cor 2.4 | Embeddability in some finite Desarguesian plane is **decidable** (strong and weak) | proved |
| Thm 2.5 | That problem is polynomial-time equivalent to HN_ℤ ("does a ℤ-system have a zero modulo some prime?"), already for PLS with 3-point lines or with every point on 3 lines | ≤: proved; ≥: proved modulo the unaudited completeness of BoundedDegreeConcurrenceUniversality |
| Thm 3.2 | For every d, some finite PLS embeds in no generalized André plane of dimension ≤ d (this includes André and Dickson nearfield planes) | proved, by Moorhouse's argument unchanged |
| **Thm 4.1** | Every PLS realisable in the plane over a division ring of degree m embeds strongly in a **finite translation net** of dimension m | proved |
| Cor 4.2 | For such PLS, EQ follows if the resulting finite partial spread set extends to a spread set after extension of scalars | proved (reduction) |

**How it works.** Embedding in P²(K) is a system over ℤ with Rabinowitsch inequations. A nonzero finitely generated ℤ-algebra has a finite residue field, so "some field" equals "some finite field" (Theorem 2.2). For a skew field D of degree m, a splitting D ↪ M_m(K̄) turns the affine plane over D into a translation net in K̄^m × K̄^m. Nonzero elements of D become invertible matrices, which is exactly what keeps the embedding strong. The same ℤ-descent then lands in a finite net.

## Verdict on the fit

**Partial.** The equivalence is real only after correction, and free planes capture only the open half of EQ. The coordinate machinery settles EQ exactly where the plane has a commutative coordinate field (Cor 2.3), and makes that class decidable (Cor 2.4). For skew coordinates it reaches finite translation nets but not planes (Thm 4.1, Cor 4.2). Moorhouse's Ramsey argument rules out every family of planes with boundedly many coordinate twists (Thm 3.2). EQ itself is untouched.

## Prior art

- P. Erdős (question). M. Hall (free closure). G. E. Moorhouse, slides "Embedding finite partial linear spaces in finite projective planes" and "On the complexity of embedding configurations in finite planes" (with J. Williford, J. Hitchcock), opened: weak/strong equivalence, saturation, André no-go via Nešetřil–Rödl, factoring hardness of search, doubly exponential q, open questions.
- T. Hyttinen and G. Paolini (arXiv 1811.03351, opened): facts on open and free planes.
- H. Lüneburg (generalized André systems), by name. J. Nešetřil and V. Rödl (Ramsey classes), via Moorhouse.
- Own: FreePlanesHaveNoConcurrenceWall, DesarguesForcingAndTheConcurrenceWallAtThree (Theorems A, B and correction note), BoundedDegreeConcurrenceUniversality (input, completeness unaudited), BidegreeThreeConfigurationsHaveOneClosingEquation.
- The criterion of Thm 2.2 is a standard Nullstellensatz argument and may be folklore. We did not find it stated with the decidability consequence, nor Thm 4.1, in the sources we opened.

## Open questions

1. EQ.
2. Partial spread extension: is every finite set of m × m matrices over F_q with pairwise invertible differences contained in a spread set over some F_{q^k}? For m = 2 this would give EQ for all quaternion-realisable PLS.
3. Moorhouse: a PLS embeddable in no translation net of dimension 2. By Thm 4.1 it must be unrealisable over every field and every quaternion division ring.
4. Complexity of HN_ℤ, and hence of embedding in finite Desarguesian planes: is it in PSPACE?
5. EQ for open PLS (equivalently, does every existential sentence true in a free plane hold in some finite plane?), and its relation to EQ for confined PLS.

## Credits

P. Erdős; M. Hall; G. E. Moorhouse, J. Williford, J. Hitchcock; T. Hyttinen, G. Paolini; H. Lüneburg; J. André; L. E. Dickson; J. Nešetřil, V. Rödl; J. H. M. Wedderburn; Pappus of Alexandria; G. Desargues.
