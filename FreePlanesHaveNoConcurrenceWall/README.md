# Free planes have no concurrence wall

Status: informal, not independently audited.

## Question

Over every infinite field, and in fact over every infinite division ring (DivisionRingConcurrenceWallAtThree), faithful realisability of point–line schemes is linear-time at point-degree ≤ 2 and equivalent to the existential theory of the coordinates at degree 3. The proof needs a closure theorem, Desargues, to force undeclared collinearities. What happens in projective planes that are not Desarguesian, whose coordinates are only planar ternary rings? Does every plane have a wall, and is realisability always equivalent to the plane's existential theory?

## Answer

No. Free projective planes are the clean counterexample: realisability is linear-time at **every** degree, no configuration forces anything, and the existential theory of the plane is NP-complete. Desarguesian planes and free planes are opposite extremes.

| | Statement | Status |
|---|---|---|
| Thm 1.2 | In every free plane π_n (4 ≤ n ≤ ω), a finite scheme is faithfully realisable iff it is a partial plane with no confined subconfiguration (open). Linear time, any degrees | proved (from Hall's theorems as recalled and opened in Hyttinen–Paolini) |
| Cor 1.3 | **No forcing**: every realisable scheme has a realisation in which no undeclared line contains three declared points and no undeclared point lies on three declared lines. The Desargues gadget is realised with X, Y, Z non-collinear | proved |
| Cor 1.4 | **No wall**: d* does not exist for free planes | proved |
| Thm 2.1 | Th_∃(π_n) is NP-complete and the same for all n | proved |
| Cor 2.2 | Realisability ≡ Th_∃(π_n) would give P = NP. In contrast, in Desarguesian planes P²(D), realisability at degree 3 ≡ Th_∃(P²(D)) ≡ Th_∃⁰(D) | proved |
| Prop 3.1 | Octonion (Moufang) plane: Th_∃⁰(𝕆) is ∃ℝ-complete; Real(P²(𝕆)) ∈ ∃ℝ; the Desargues gadget is unsound there, even faithfully | (i), (ii) proved; (iii) proved in sketch |
| Prop 4.1 | Every finite plane, e.g. P²(R) or a Hjelmslev plane over a finite ring R: realisability is constant-time, while Th_∃⁰(R) is NP-complete for every finite commutative ring | proved |

**How it works.**
- Hall's free extension adds lines through two points and points on two lines, never more.
- By Hall, as recalled in Hyttinen–Paolini, free planes are open and every finite open partial plane generates a free plane. Free planes of all ranks embed in one another. So the realisable schemes are exactly the open partial planes.
- Openness is the emptiness of the 3-core of the incidence graph.
- The existential theory can, in addition, choose truth values of atoms: "p_i on ℓ" encodes any CNF.

## Relation to the Desargues Δ = 3 theorem

The wall at 3 is a property of the plane's closure theorems, not of incidence geometry as such.
- In a plane that satisfies Desargues, a degree-3 gadget forces collinearity. Faithful realisability then becomes as hard as the coordinates, and in fact as hard as the plane's full existential theory.
- In a free plane no finite configuration forces anything, so faithful realisability collapses to a linear-time combinatorial test. The plane's existential theory is still NP-complete, but only through its Boolean part.

Under Zilber's trichotomy, free planes are the "no algebra" side: non-Desarguesian, with free ternary rings and decidable stable theory (Hyttinen–Paolini). The conjectured analogue is "realisability of bounded-degree schemes in G(M) ≡ Th_∃(M)". It needs a forcing gadget, and its existence is exactly the content of a closure theorem.

## Prior art

- M. Hall (1943): free planes and free extensions; openness of free planes; free planes containing each other.
- T. Hyttinen and G. Paolini, *First-order model theory of free projective planes* (arXiv 1811.03351, opened): Facts 2.8, 2.10, 2.13 and 2.14 and Corollary 1.4 (elementary chain, decidable theory) are used here.
- Siebenmann; Kopeikina (open planes).
- R. Moufang; R. H. Bruck and E. Kleinfeld (coordinatisation of Moufang planes by alternative division rings).
- Our own:
  - DesarguesForcingAndTheConcurrenceWallAtThree;
  - DivisionRingConcurrenceWallAtThree;
  - LineSchemeRecognitionDichotomy. Degree ≤ 2 is linear in every infinite plane (Prop 4.1 of the division-ring package).

## Open

1. Is the conjunctive existential theory Th_∃^∧(π_n) in P, or NP-complete? Only merging choices remain.
2. Is Real_{Δ=3}(P²(𝕆)) ∃ℝ-hard? Equivalently, is there a bounded-degree forcing gadget in Moufang planes? Little Desargues needs one collinearity already given, so it cannot start a virtual line.
3. Which non-Desarguesian planes have a wall? Candidates are planes satisfying some closure theorem other than Desargues, for example translation planes with little Desargues on one line.
4. Weak (non-injective) realisability over finite planes and rings, as a constraint satisfaction problem.

## Credits

M. Hall; T. Hyttinen and G. Paolini; R. Moufang; R. H. Bruck and E. Kleinfeld; G. Desargues; B. Zilber.
