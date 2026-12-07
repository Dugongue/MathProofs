# Étale Brauer–Manin failure on smooth hypersurfaces: decidability, reductions and no-go results

> **Status.** Informal written proofs, self-checked and checked once more by hand, not independently audited. The headline problem is **still open**: no smooth hypersurface or smooth complete intersection over a number field is known to fail the étale Brauer–Manin obstruction, and none is constructed here.

**The question.** Is there a smooth projective hypersurface X ⊂ P^N over Q with X(A_Q)^{ét,Br} ≠ ∅ but X(Q) = ∅? For dimension ≥ 3 this is exactly a failure of the Hasse principle, because X̄ is simply connected and Br X = Br Q (Poonen, *Rational Points on Varieties*, Thm 8.6.12; Poonen–Voloch, Appendix A). Poonen's book, Poonen–Voloch (Rem. 3.7) and Kebekus–Pereira–Smeets (arXiv 1905.02795, §1.1) state that no example is known.

## Results

1. **Local solvability is decidable** (unconditional). For a smooth hypersurface V(F) ⊂ P^N over Q, deciding X(A_Q) ≠ ∅ is effective: Tarski–Seidenberg at the real place, a smoothness certificate M·x_i^e ∈ (∂F), Deligne's bound for every prime p ∤ M with p > b^{2/n}, and a finite search plus Hensel at the remaining primes. [Decidability](Decidability.md), Theorem 1.
2. **Undecidability forces failures** (unconditional). In any decidable class of smooth projective varieties, either rational-point existence is decidable or the everywhere locally soluble pointless members form a non-c.e. set. So if rational points on smooth hypersurfaces of some fixed degree D in P^N are undecidable, there are infinitely many Hasse failures there (up to Q̄-isomorphism), all defeating étale Brauer–Manin; they need N+1 ≤ (D−1)2^D (Birch), and D ≥ N+1 under Colliot-Thélène's conjecture. [Decidability](Decidability.md), Theorem 2 and Corollary 4.
3. **The missing input is Poonen's open question.** The required undecidability is Poonen, JEMS 11 (2009), §12, question (iii): is rational-point existence on smooth projective hypersurfaces as hard as Hilbert's tenth problem? A positive answer, with the Bhargava–Burungale Diophantine definition of Z in Q, gives non-constructive existence of étale Brauer–Manin failures on smooth hypersurfaces (Corollary 5). The contrapositive "Hasse principle on a class ⇒ decidability on the class" is classical; it had not been stated for hypersurfaces in the sources found. [Literature](Literature.md), §5.
4. **No guard through a curve or an abelian variety** (unconditional, standard). A smooth projective variety with q = 0 has no nonconstant rational map to a curve of genus ≥ 1; smooth complete intersections of dimension ≥ 2 have q = 0, and those of dimension ≥ 3 admit no nonconstant morphism to any curve (Pic = Z·H). Hence the Faltings guards of the smooth affine reduction in [RationalPointDecision](../RationalPointDecision/PROOF.md) have no smooth complete-intersection compactification, and every known étale Brauer–Manin counterexample (all fibred over a curve) is excluded on the hypersurface itself. Extended to guards through dominant maps to varieties with nontrivial étale covers. [NoGoLemmas](NoGoLemmas.md), Lemmas A–B; [Literature](Literature.md), §3.
5. **Local solvability is never the obstacle.** A hypersurface containing a curve C with C(A_Q) ≠ ∅ = C(Q) (Lind, Selmer) is everywhere locally soluble, and smooth ones exist by Bertini; for these, failing the Hasse principle means exactly X(Q) ⊆ C. [NoGoLemmas](NoGoLemmas.md); [LinesAndConics](LinesAndConics.md), Lemma B.
6. **Pencils with a fixed Brauer group fail** (unconditional, from Harpaz–Wittenberg Thm 9.17 and Matthiesen). For a suitable pencil on a smooth threefold in P^4 and any fixed finite subgroup B of the Brauer group of the open total space, some smooth rational fibre has B-unobstructed adelic points. [NoGoLemmas](NoGoLemmas.md), Lemma C.
7. **Lines and conics, not points.** Using hexagon:2612.00619: for any nice V with V(A)^{ét,Br} ≠ ∅ = V(Q), there are smooth hypersurfaces H ⊂ P^N (N ≥ 5, all large degrees) whose scheme of lines is V, and whose two-point conic evaluation fibre is V. This is in substance already in hexagon:2612.00619. Nothing transfers to rational points of H, which are degree-zero data that the embedding does not control. [LinesAndConics](LinesAndConics.md).

## Killed routes

Faltings and genus-one guards; fibrations; Darmon points (the Faltings cover is étale, impossible on a simply connected variety); confinement by local conditions (local points are Zariski dense); sum-of-squares and norm encodings (they put the encoded points at singular points); Poonen's Châtelet-fibre mechanism (forces the Fano range); transfer of curve-space failures to points.

## Open

- The problem itself, and Poonen's question 12(iii).
- A fibre-dependent (Picard-jump or transcendental) Brauer–Manin obstruction on infinitely many pencil fibres of a threefold in P^4 of degree ≥ 5: the fibres have p_g > 0, so Harpaz–Wittenberg's Prop. 4.1 does not exclude it. No precedent is known.
- Lang-type inputs: Sarnak–Wang (degree 1130 in P^4, conditional on Lang), Poonen 2001, Campana-point finiteness (abc).

## Files

- [Literature.md](Literature.md): known examples, the Lefschetz reduction, degree constraints, the exact open statement, remarks on undecidability, and a scan of the hexagonmath.org listing.
- [Decidability.md](Decidability.md): Theorems 1–2, Corollaries 4–5, and the four killed reduction routes.
- [NoGoLemmas.md](NoGoLemmas.md): Lemmas A–C, the affine fallback and uniform local solvability.
- [LinesAndConics.md](LinesAndConics.md): the curve-space version and the Darmon-point route.
