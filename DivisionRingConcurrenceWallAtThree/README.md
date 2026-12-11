# The concurrence wall at three over division rings

Status: informal, not independently audited.

## Question

The source package DesarguesForcingAndTheConcurrenceWallAtThree proves the following for every infinite field K: faithful realisability of point–line schemes with every point on exactly 3 lines is equivalent to Th_∃⁰(K), and degree ≤ 2 is linear. Does the same hold for non-commutative coordinates? In other words, is realisability in the Desarguesian plane P²(D) over a division ring D equivalent to the existential theory of D, that is, to solvability of systems of **non-commutative** polynomial equations? Where does commutativity enter?

## Answer

Yes, for every infinite division ring, in every characteristic, including those with finite centre. The wall is at 3 again. Commutativity enters the field proof in exactly one place: the cross-ratio input (Pappus). It is removed by measuring values with an **affine ratio** relative to one global, virtual line at infinity.

| | Statement | Status |
|---|---|---|
| Lemma 1.1, 1.3 | Desargues forcing is sound in P²(D) for every division ring, and completable over every infinite D without genericity arguments (only "avoid finitely many lines") | proved |
| Lemma 2.2, 2.3 | ρ(A,B;C) = (s_B − s_A)⁻¹(s_C − s_A) is an honest element of D, preserved by parallel projections; four collinear points multiply: ρ(A,B;Q) = ρ(A,B;P)·ρ(A,P;Q) | proved |
| §2 | The cross-ratio is defined only up to conjugacy over non-commutative D (the stabiliser of 0, 1, ∞ is x ↦ cxc⁻¹). This is the sole use of commutativity in the field proof | proved |
| Thm A | For every infinite division ring D: schemes with every line of exactly 3 points (points ≤ 8 lines) ≡ Th_∃⁰(D), polynomial-time, uniform in D | proved |
| Thm B | **Every point on exactly 3 lines** (lines ≤ 8 points) ≡ Th_∃⁰(D), via duality P²(D)* = P²(D^op) and word reversal | proved |
| Prop 4.1 | Point-degree ≤ 2 is linear-time in **every** infinite projective plane, Desarguesian or not | proved |
| Cor 5.1 | Quaternions: Real_{Δ=3}(P²(ℍ)) is ∃ℝ-complete, hence decidable | proved |
| Cor 5.2 | Rational quaternions (−1,−1)_ℚ: Σ⁰₁-complete | proved (uses Bhargava–Burungale) |
| Cor 5.3 | One explicit degree-3 scheme is realisable over D iff D is not commutative | proved |
| Cor 5.5 | Domains: realisability over R is Th_∃⁰(Frac R), not Th_∃⁰(R). For O_K with K not totally real, the ring version is equivalent to H10(K) (open, e.g. ℚ(i)) | proved; one cell open |

**How it works.**
1. **Gadget.** Desargues' theorem holds in every P²(D). With right scalars, p′ = p + o·a, and so on. The three meets are p a⁻¹ − q b⁻¹, q b⁻¹ − r c⁻¹ and r c⁻¹ − p a⁻¹, which sum to zero. So the gadget is unchanged.
2. **Wiring.** The degree-4 input (BoundedDegreeConcurrenceUniversality) carries values as cross-ratios through chains of perspectivities. Over a skew field these values are conjugacy classes only.
3. **The replacement.**
   - Put every relay centre on one line ℓ_∞. This line is never declared; a Desargues chain forces it.
   - Every relay is then a parallel projection.
   - On an affine line the coordinates are defined up to s ↦ λs + ν, and (s_B − s_A)⁻¹(s_C − s_A) is invariant under such changes.
   - So wires are 3-point lines, and four points on one (virtual) line give an honest product.
   - All declared lines have exactly 3 points. A short argument shows that faithfulness keeps every node point off ℓ_∞.
4. **Completeness without Zariski density.** The centre of D can be finite. So every variable occurrence gets its own offset, and every requirement becomes linear in the newest parameter. Each requirement then excludes finitely many values.

## Relation to the Desargues Δ = 3 theorem

Theorem B is the source theorem with K replaced by any infinite division ring. Over fields our proof is a second proof: it uses no cross-ratio and has smaller wires. Desargues is the only closure theorem needed. Pappus, which is equivalent to commutativity, is never used. It reappears only as the content of the scheme C_comm. Under the coordinatisation dictionary, Desarguesian planes correspond to division rings, and the analogue holds across that whole class.

## Prior art

- Kühne–Pendavingh–Yashfe, *Von Staudt constructions for skew-linear and multilinear matroids* (arXiv 2012.07361, opened).
  - Theorem 3.5 relates non-commutative polynomial systems to representability over division rings of a finite *family* of von Staudt matroids, with unbounded degree.
  - Theorem 4.1 gives undecidability results, among them a division ring with undecidable representability.
  - Our contribution is the single polynomial-time scheme, the bounded degree (exactly 3), faithfulness for line-schemes, and the affine-ratio wiring.
- Classical: Hilbert and von Staudt (coordinatisation of Desarguesian planes by division rings), Hessenberg (Pappus implies Desargues), the equivalence of Pappus with commutativity, Mnëv.
- Our own: DesarguesForcingAndTheConcurrenceWallAtThree; BoundedDegreeConcurrenceUniversality, whose program layout and relay idea are reused here with affine instead of projective values; LineSchemeRecognitionDichotomy.

## Open

1. Bidegree (3,3) over D, as over fields.
2. Products and Hjelmslev planes over local rings: is realisability over a finite product of infinite fields, or over a projective Hjelmslev plane, equivalent to the existential theory of the ring? Projections to factors give only weak realisations, so the soundness argument does not transfer.
3. H10(K) for number fields K that are not totally real decides the ring version for O_K (Cor 5.5).

## Credits

G. Desargues; K. G. C. von Staudt; D. Hilbert; G. Hessenberg; N. Mnëv; L. Kühne, R. Pendavingh, G. Yashfe; M. Bhargava and A. Burungale; P. Koymans and C. Pagano.
