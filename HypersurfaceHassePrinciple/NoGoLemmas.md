# Part 3: explicit instances and uniform local solvability (2026-12-06)

## Verdict

No explicit smooth hypersurface or smooth complete intersection over Q of dimension at least 3 with adelic points and no rational point was found. This part gives five statements: a trivial affine instance, a trivial uniform local-solvability device, and three no-go lemmas. Together they show where any explicit instance must get its proof that there are no rational points. Nothing in this report uses Bhargava–Burungale.

Throughout, "CI" means a smooth complete intersection in P^N over Q, geometrically integral. For a CI X of dimension n:
- if n ≥ 2, then H^1(X, O_X) = 0 and X-bar is simply connected (weak Lefschetz);
- if n ≥ 3, then Pic X-bar = Z·H and Br X = Br Q, so X(A)^{ét,Br} = X(A) (Poonen, *Rational Points on Varieties*, Thm 8.6.12, read by Part 1).

## 1. The affine instance (trivial)

Let U ⊂ A^{n+2} be the hypersurface 2z^2 = y^4 − 17, with x_1, …, x_n not appearing in the equation.
- U is smooth: the partial derivatives 4z and −4y^3 vanish together only at (0, 0), which is not on U.
- U is everywhere locally soluble, and U(Q) is empty, because U is the product of A^n with the affine Lind–Reichardt curve.
- The obstruction to closing U up is Lemma A below. U maps dominantly to a curve of genus 1, so no smooth compactification of U has q = 0. Hence U is not an open subset of any smooth hypersurface or CI of dimension at least 2. The same holds for every affine Hasse failure whose emptiness is proved through a map to a curve of positive genus.

## 2. Uniform local solvability (trivial device)

**Lemma.** Let S ⊂ P^N be a curve with S(A) nonempty and S(Q) empty, for example the Lind–Reichardt curve or Selmer's curve 3x^3 + 4y^3 + 5z^3 = 0. Then every variety X ⊂ P^N containing S is everywhere locally soluble.

*Proof.* Functoriality of local points.

**Existence of smooth such X.** If S is smooth and 2·dim S < N, then a general member of |I_S(d)| is smooth for every d ≥ d_0(S). This is the Bertini theorem for the linear system |I_S(d)| (Altman–Kleiman; cited, not re-read). A member defined over Q exists because Q-points are Zariski dense in the parameter space.

So every degree d ≥ max(d_0, N + 1) and every N ≥ 4 give smooth hypersurfaces of general type or Calabi–Yau type with X(A) nonempty. Local solvability is therefore never the obstacle. For such X, "X fails the Hasse principle" is equivalent to X(Q) ⊆ S, and proving that inclusion is the whole problem. Part 4 reached the same conclusion (its T1(b)).

## 3. No-go lemmas

**Lemma A (unconditional).** Let X be smooth, projective and geometrically integral over a field of characteristic 0, with H^1(X, O_X) = 0. Then every rational map from X to a smooth projective curve C of genus g ≥ 1 is constant. In particular this holds for every CI of dimension at least 2.

*Proof.*
1. Work over the algebraic closure and fix an Abel–Jacobi embedding j: C → J.
2. A rational map from a smooth variety to an abelian variety extends to a morphism (Weil; Milne, *Abelian Varieties*, Thm 3.1).
3. Up to translation, a morphism X → J factors through Alb X. In characteristic 0, Alb X has dimension h^1(O_X) = 0.
4. So j∘φ is constant, and since j is injective, φ is constant.

*Consequences.*
- The genus-two guard z^2 = h(cG^2) and the elliptic guard z^3 + z = c^2 G^2 of RationalPointDecision both map dominantly to their curves. So no smooth compactification of either is a hypersurface or CI of dimension at least 2. Smoothing their closures is impossible, not merely hard (flagged for Part 2).
- The same argument kills any reduction whose soundness step reads "a rational point of X gives a rational point of a positive-genus curve".

**Lemma B (étale-Albanese inaccessibility, unconditional).** Let X be smooth projective over Q with X-bar simply connected and q(X) = 0. Let X ⇢ Y be dominant, with Y projective, and let Y~ be a resolution. Then:
- π_1^ét(Y~-bar) is finite, of order at most the number of geometric components of the generic fibre of X~ → Y~;
- every connected finite étale cover Y' → Y~-bar has q(Y') = 0.

*Proof.*
1. Let X~ → Y~ resolve the map. X~ is simply connected, because π_1 is a birational invariant of smooth proper varieties in characteristic 0.
2. The pullback of Y' → Y~ to X~ is finite étale, so it splits. This gives a lift X~ → Y'.
3. The lift is surjective. Its image is closed, irreducible and of full dimension, because Y' → Y~ is finite and X~ → Y~ is surjective.
4. Hence the degree of Y' over Y~ is at most the number of components of the generic fibre, which proves the first claim.
5. The composite X~ → Y' → Alb Y' is constant by step 3 of Lemma A. Its image generates Alb Y', so Alb Y' = 0, which proves the second claim.

*Meaning.* The unconditional finiteness tools for rational points of positive-dimensional varieties are Faltings for curves and for subvarieties of abelian varieties, combined with Chevalley–Weil descent. None of them can be pulled back to X through a dominant map. Part 4 proved the orbifold version, Darmon versus Campana, separately.

**Lemma C (pencil guard; unconditional in the split case).** Let X ⊂ P^N_Q be a smooth hypersurface with N ≥ 4. Let π: X~ → P^1 be a resolution of a pencil on X such that:
- the generic fibre is geometrically integral;
- every fibre contains a component of multiplicity 1;
- every fibre over a closed point that is not Q-rational is split.

If X(A) is nonempty, then for every finite subgroup B of Br(π^{-1}(U)) there exist c ∈ U(Q), arbitrarily close to any given local data, such that X~_c is smooth and X~_c(A)^B is nonempty. Here U is the open set of split fibres. If non-split fibres over non-rational points are allowed, the same holds assuming Harpaz–Wittenberg Conjecture 9.1.

*Proof.*
1. X~(A) is nonempty: smooth local points of X lift to X~ by the implicit function theorem.
2. Br X~ = Br X = Br Q, by birational invariance and Lefschetz. So every adelic point is orthogonal to (B + π^*Br(η)) ∩ Br X~.
3. Move a split fibre to infinity and take M = P^1 minus U. M consists of Q-points, so the polynomials P_i are linear and M' is empty.
4. Apply Harpaz–Wittenberg Thm 9.17. The input it requires, Conjecture 9.1 with k = k_i = Q, is Matthiesen's theorem (HW Thm 9.14).

Source: Harpaz–Wittenberg, arXiv 1409.0993.

*Consequences for the pencil route.*
- **dim X ≥ 4.** The good fibres X~_c are smooth CIs of dimension at least 3 (for a general pencil, X~ is the blow-up of X along the base locus, so X~_c ≅ X ∩ {A = cB}). Proving X~_c(Q) empty is the original problem again, for a CI in one dimension lower. The route is circular.
- **X ⊂ P^4.** The fibres are CI surfaces with q = 0 and π_1 = 1, so Lemmas A and B apply to them as well. A pointless, everywhere locally soluble fibre needs a Brauer–Manin obstruction on that fibre. By Lemma C, that obstruction cannot come from a fixed finite subgroup of Br of the open total space; it has to depend on the fibre (classes from Picard jumps, or transcendental classes not specialised from the generic fibre).
- This residual is not killed. HW Prop 4.1 (uniform specialisation of Brauer groups on a Hilbert set) needs H^2(O) = 0 on the fibres. That fails here: X has degree d ≥ 5 (required, since d ≤ N = 4 is the Fano range where the Hasse principle is expected), and K of a fibre is O(d + e − 5), so p_g > 0. I know of no construction of this type.

## 4. The remaining obstruction (one paragraph)

Local solvability is free (Section 2). The circle method and Colliot-Thélène's conjecture restrict the degree to d ≥ N + 1. On X itself, Lefschetz removes every cohomological obstruction. Lemmas A and B remove every guard that factors through a dominant map to a variety with nontrivial étale Albanese, which covers everything built from Faltings, Chevalley–Weil, Darmon–Granville, and the guards of RationalPointDecision. Lemma C removes pencils whose rational fibres are all locally insoluble (unconditionally when the non-split fibres are rational, and under HW Conjecture 9.1 in general), and makes higher-dimensional pencils circular.

What survives:
- **(i)** a 3-fold in P^4 (or a CI 3-fold) whose locally soluble rational pencil fibres are all obstructed by fibre-dependent Brauer classes;
- **(ii)** Lang-type input (Sarnak–Wang, degree 1130 in P^4, conditional; cited via Part 1 and Smeets, not read by me);
- **(iii)** a proof that X(Q) ⊆ S for an embedded pointless S, which requires a genuinely new rational-point tool.

The undecidability route (Part 2) needs a soundness mechanism, and the same lemmas constrain it: the reduction cannot pass through a dominant map to an input variety with nontrivial étale Albanese.

## Prior art and citations

- **Read:** Harpaz–Wittenberg 1409.0993: Thms 9.14, 9.17, 9.22, Cor 9.23, Prop 4.1.
- **RationalPointDecision:** PROOF.md, LocalHasse.md, NormGuard.md and AlgebraicLemmas.md, read from the local clone.
- **Via Part 1's log, not read by me:** Poonen book Thm 8.6.12 (the Lefschetz reduction); the statement that no smooth hypersurface of dimension ≥ 3 is known to fail the Hasse principle (Kebekus–Pereira–Smeets 1905.02795, §1.1; Poonen's book).
- **Standard facts used:** Lemma A is classical (Albanese). Lemma B is a routine combination of Albanese and étale covers; I do not claim it is new.
- **Not re-read:** the Altman–Kleiman Bertini theorem, and Milne Thm 3.1.

## Weakest step

Lemma C relies on my reading of HW Thm 9.17:
- it places no hypothesis on the fibres beyond a geometrically irreducible generic fibre and a multiplicity-one component in every fibre;
- B may be any finite subgroup of Br(π^{-1}U).

Checked against the extracted text. The identification X~_c ≅ X ∩ {A = cB} assumes a general pencil, with a smooth base locus of codimension 2.
