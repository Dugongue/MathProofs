# Curved incidence: the concurrence wall moves to two, and it sees square classes

**Status: informal, not independently audited.** Written proofs in `Proof.md`. No
computation used as proof. Undecidability over Q is unconditional: it uses that Z is
Diophantine in Q (Bhargava–Burungale, arXiv:2611.16130), so H10(Q) is undecidable
(Σ⁰₁-complete). The F_p(t) cases are classical.

The concurrence dichotomy (RealisabilityRecognitionDichotomy, f85aaa9) and its every-rank
form (ModularCutConcurrenceWallInEveryRank, 5e724bc) put the wall for **linear** incidence
at the third object through a point. This note adds conics and quadrics and asks where the
wall sits. The answer: two objects, as soon as two objects can meet in a residually
quadratic way and the field has a non-square in its prime field. For quadratically closed
fields the wall is back at three. So the threshold is a function of the Bezout residual
degree and of the square classes of the field, not of dimension or object degree.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Curved island.** Programs with lines, conics through five points and only *residually linear* line·conic steps (the line meets the conic in a known point plus one more), with no assertion, realise as PGL_3(k) × U(k), with U open in parameter space and defined over the prime field. Realisability is decidable and characteristic-only over infinite fields. | proved |
| 2 | **Wall at two.** If some element of the prime field is a non-square in k (char 0 or ≥ 5), then for every f ∈ Z[t] there is an assertion-free program with exactly one residual-degree-2 step (a point on the parabola yz = x² and on the horizontal line y = b·f(t)², with b a non-square) whose realisations are PGL_3(k) × {f = 0}. | proved |
| 3 | Hence assertion-free curved programs ≡_m H10(k). They are undecidable over F_p(t) (p ≥ 5, Pheidas) and over Q, unconditionally, since Z is Diophantine in Q (Bhargava–Burungale, arXiv:2611.16130). | proved |
| 4 | **Quadratically closed fields.** Conic steps of any residual degree add nothing: assertion-free curved programs are realisable over k iff over k̄, which is decidable. The wall returns to three. | proved |
| 5 | **Threshold formula.** τ = 3 if all two-object steps are residually linear or k is quadratically closed; τ = 2 if a residual-degree-2 step is present and the prime field has a non-square in k. The same holds for points, lines and quadrics of P^N (using the cone over the parabola). | proved |

## Open questions

1. Fields where the prime field consists of squares but k is not quadratically closed
   (Q^ab, the compositum of all quadratic fields, F_p(t) over F_{p²}): can residual-degree-2
   steps still carry H10? An existential program cannot force a non-square.
2. Irreducible curves of degree ≥ 3: is there a residual-quadratic gadget without
   reducible members?
3. Characteristic 2 (Artin–Schreier instead of square classes) and characteristic 3.
4. Real analogue: over R the gadget is x² = −f², which is the existential theory of the
   reals. Is the curved wall at two already ∃R-complete with a *bounded* number of
   residual-degree-2 steps and bounded triple points? Compare TriplePointSlicewiseRealisability
   (15fb9dd), where bounded triple points are first-order.

## Credits

Extends RealisabilityRecognitionDichotomy (f85aaa9), ConcurrenceDegreeMasterTheorem
(aa09927) and ModularCutConcurrenceWallInEveryRank (5e724bc); compared with
TriplePointSlicewiseRealisability (15fb9dd). Classical inputs: von Staudt, Bezout,
Chevalley, Pheidas and Videla (H10 over F_p(t)), Sturmfels (rational realisability ≡ H10(Q)),
Bhargava–Burungale (Z is Diophantine in Q, arXiv:2611.16130; hence H10(Q) is undecidable).

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
