# Confinement and the concurrence wall

Status: informal, not independently audited. Theorems A, B(i), C and D are proved in full in `Proof.md` (elementary). Theorem B(ii) uses one published theorem, the completeness of the theory of open projective planes (Hyttinen–Paolini, arXiv 1811.03351, Theorem 1.1 and Corollary 1.4, opened). Theorem E quotes the field case of the concurrence wall from DesarguesForcingAndTheConcurrenceWallAtThree (with the corrections recorded in FieldClassificationOfTheConcurrenceWallAtThree).

## Question

Faithful realisability of a point–line scheme (declared incidences hold, declared non-incidences fail, distinct elements stay distinct) is linear-time when every point lies on at most 2 lines, and as hard as the existential theory Th_∃⁰(K) when every point lies on exactly 3 lines (DesarguesForcingAndTheConcurrenceWallAtThree, Theorem B). Why is the wall at 3, and is it a property of the field or of incidence geometry itself? We ask the same question in an arbitrary projective plane Π.

## Answer

The wall at 3 is Marshall Hall's **confinement threshold**, and the hardness above it is the **coordinatising field**. Below 3 nothing depends on Π. At 3 and above, a plane with no closed configurations (an open plane, e.g. a free plane) has no wall at all: realisability there is the 3-core test on the incidence graph, linear time at every degree. In a Pappian plane P²(K) the same degree-3 schemes carry all of Th_∃⁰(K).

A finite partial plane C is *confined* if every point of C lies on at least 3 lines of C and every line of C carries at least 3 points of C. A partial plane is *open* if it has no finite confined subconfiguration (Hall). The *3-core* of a finite scheme S is the largest subconfiguration in which every element has at least 3 incidences; it is obtained by repeatedly deleting elements with at most 2 incidences.

| | Statement | Status |
|---|---|---|
| Thm A | **Plane-independent floor.** Let Π be any infinite projective plane (Desarguesian or not). A finite scheme with every point on at most 2 declared lines is faithfully realisable in Π iff it is a partial linear space. | proved |
| Thm B | **Free planes have no wall.** (i) For every finite open partial plane S, S is a subconfiguration of its free completion F(S), and F(S) is open (Hall's confinement lemma, reproved). (ii) Let Π be any open projective plane, for example any of Hall's free planes π_n (4 ≤ n ≤ ω). A finite scheme S is faithfully realisable in Π iff S is a partial linear space and S is open, iff the 3-core of S is empty. So realisability in Π is decidable in linear time for every bounded point-degree (in O(Δ·|I|) in general). | (i) proved; (ii) proved modulo Hyttinen–Paolini Thm 1.1 |
| Cor B.1 | Every (n_3) configuration (every point on 3 lines, every line with 3 points: Fano 7_3, Möbius–Kantor 8_3, Pappus 9_3, Desargues 10_3, all geometric 3-configurations) is confined, hence realisable in **no** open plane. Every exact point-degree-3 scheme whose declared lines all have ≥ 3 points is unrealisable in every open plane. | proved |
| Thm C | **Openness is not realisability over a field.** The *Pappus scheme with a short axis* (Pappus 9_3 with its ninth line replaced by a declared 2-point line through two of the three cross points, the third declared off it) is open, hence realisable in every free plane, but realisable in no Pappian plane P²(K). The Desargues analogue is open and realisable in no Desarguesian plane. | proved |
| Thm D | **Which core decides.** In every infinite projective plane, deleting an element with at most one incidence preserves realisability, so realisability is decided by the 2-core. In an open plane, deleting an element with two incidences also preserves it, so the 3-core decides. In a Pappian plane the 3-core reduction is false (Thm C). In any plane where 3-core reduction is valid, every open partial linear space is realisable; Thm C shows this fails in every Pappian plane. | proved |
| Thm E | **Pappian planes.** For P²(K), K an infinite field, exact point-degree-3 realisability ≡ Th_∃⁰(K) (cited); in an open plane the same class is linear-time and every instance with all lines of size ≥ 3 is a NO instance. The wall at 3 is plane-independent from below and field-dependent from above. | assembly (cited + Thm B) |

## How it works

- **Floor (Thm A).** With every point on ≤ 2 declared lines, choose the declared lines in general position (no three concurrent; possible in any infinite plane by avoiding finitely many points), then put every degree-2 point at the meet of its two lines and every degree-1 point at a fresh point of its line. Nothing is forced, so nothing can go wrong.
- **Confinement lemma (Thm B(i)).** In Hall's free completion every element is born incident with exactly two older elements and afterwards meets only younger ones. The youngest element of a finite subconfiguration outside S therefore has at most two incidences inside it. So F(S) contains no confined configuration that S does not contain.
- **Transfer (Thm B(ii)).** Realisability of a finite S is an existential sentence. It holds in the open plane F(S′) (S′ = S plus four free points); the theory of open projective planes is complete; so it holds in every open plane. Conversely a realisation of a non-open S would put a confined configuration into Π.
- **Pappus with a short axis (Thm C).** Pappus' theorem forces the third cross point onto the line through the first two, which is declared and declared not to contain it.

## Corollaries

| Prior result | How it appears here |
|---|---|
| Linear time for point-degree ≤ 2 over every infinite field (LineSchemeRecognitionDichotomy, quoted in DesarguesForcingAndTheConcurrenceWallAtThree) | Thm A: the same over every infinite projective plane, Desarguesian or not |
| Concurrence wall at 3 over every infinite field (DesarguesForcingAndTheConcurrenceWallAtThree, Thm B; corrected in FieldClassificationOfTheConcurrenceWallAtThree) | Thm E: the wall is the confinement threshold; in open planes it disappears |
| Hall (1943): free planes are open; Siebenmann: finite open partial planes are HF-constructible | Thm B(i) reproves the half used here in a few lines |
| Hyttinen–Paolini (1811.03351): the theory of open planes is complete, strictly stable and decidable | Thm B(ii): its existential part is the 3-core test, explicitly and in linear time |
| Pappus forcing gadget (MinimalCollinearityForcingGadgets) | Thm C: the gadget is an open configuration; its forcing is exactly the Pappus closure, absent in free planes |
| Geometric 3-configurations (Pisanski; Grünbaum, cited by name) | Cor B.1: no (n_3) is realisable in an open plane; their realisability is entirely a question about fields |

**New corollary (a reformulation that links two thresholds).** For one-term integral orthogonality systems (unknown primitive u, v ∈ ℤ³, constraints u·v = 0 and u·v ≠ 0, distinctness up to sign), the case where every u occurs in exactly 3 zero-constraints is Σ⁰₁-complete: projective points of P²(ℚ) are primitive integer vectors up to sign, and the field case of the wall applies over ℚ (Bhargava–Burungale). The same systems read in an open plane are linear-time. So the rank-3 pairing of the bilinear threshold and the projective plane of the concurrence wall are one structure, and the field enters through closed configurations.

## Prior art

- M. Hall, *Projective planes*, Trans. AMS 54 (1943): free completions, free planes, openness; free planes are open (Theorem 4.8 there, as quoted in Hyttinen–Paolini, Fact 2.10; not opened in the original).
- L. Siebenmann (1965): finite open partial planes are HF-constructible (as quoted in Hyttinen–Paolini, Fact 2.13).
- T. Hyttinen, G. Paolini, *First-order model theory of free projective planes*, arXiv 1811.03351 (opened): Theorem 1.1, Corollary 1.4.
- G. Paolini, D. E. Quadrellaro, arXiv 2411.10792 (opened, abstract and §3): the same for other open incidence structures of rank 2.
- Hilbert's coordinatisation (Desarguesian ⇔ division ring; Pappian ⇔ field): classical, cited by name.
- J. Baldwin, an almost strongly minimal non-Desarguesian projective plane (Trans. AMS 1994, cited by name, not opened): a Hrushovski-type plane interpreting no field, built from open configurations.

We found no statement of Theorem A for arbitrary infinite planes, nor of the 3-core characterisation of realisability in free planes; both are short consequences of the classical theory and may be folklore. The contribution is the explanation: the concurrence wall at 3 is the confinement threshold, and what makes degree 3 hard is the field, not incidence.

## Open questions

1. Moufang planes (octonions), Hughes planes, Moulton planes: where does exact-degree-3 realisability sit? The little Desargues theorem holds in Moufang planes; does a "little Desargues forcing" give the alternative-ring existential theory?
2. Does any open (free) projective plane interpret an infinite field, or even an infinite group, first-order? Hyttinen–Paolini show strict stability; the planar ternary ring is definable but is not a field.
3. Is there an infinite projective plane Π in which exact-degree-3 realisability is decidable but not linear-time, or undecidable while Π interprets no field (a Hrushovski-type wall)?

## Credits

M. Hall; L. Siebenmann; T. Hyttinen and G. Paolini; G. Paolini and D. E. Quadrellaro; D. Hilbert; G. Desargues; Pappus; J. Baldwin; T. Pisanski; B. Grünbaum; M. Bhargava and A. Burungale (ℤ Diophantine in ℚ). Earlier packages: DesarguesForcingAndTheConcurrenceWallAtThree, FieldClassificationOfTheConcurrenceWallAtThree, MinimalCollinearityForcingGadgets, LineSchemeRecognitionDichotomy.
