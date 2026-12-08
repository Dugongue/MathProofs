# Uniform abc over number fields, the curve layer, and infinite algebraic towers

**Status: conditional on the uniform abc conjecture over number fields (Vojta's form with
discriminant term), effective version where stated; informal, not independently audited.** Every
further hypothesis (finiteness of Tate–Shafarevich groups, the announced Diophantine definition of ℤ
in ℚ) is named separately where it is used. Statements marked *unconditional* use no form of abc.

> **Corrections (2026-12-08).** (1) §4 derives d(ℤ) ≤ 8 from Matiyasevich's nine-unknown theorem. That theorem is about unknowns ranging over the *nonnegative* integers, and restoring nonnegativity over ℤ (e.g. by four squares) raises the dimension. Over ℤ the best published bound is eleven unknowns (Z.-W. Sun), which gives d(ℤ) ≤ ν(ℤ) − 1 ≤ 10. The justified statements are 1 ≤ d(ℤ) ≤ 10 unconditionally and 2 ≤ d(ℤ) ≤ 10 under effective abc. Whether d(ℤ) ≤ 8 holds is open. (2) Proposition C2 (uniform abc over quadratic fields needs the discriminant term) has prior art: Masser (2002) and, in this repository, ArithmeticKodairaSpencerSzpiroAbc (result 5) and UniformDefinitionsOfIntegersAndInfiniteAlgebraicFields (Proposition 2.2(a)). The witness family y² = x⁶ + 1 is a different example of the same fact. No package of the repository uses the discriminant-free form. All corrections are collected in ManinLawsAndAbcCorrectionsLedger.

This package asks what abc does to Hilbert's tenth problem and to rational points over number fields
and over infinite algebraic extensions of ℚ, and places the answer against the field laws of the
programme (`62fe6c4`: transparency, local–global transfer, residue inheritance). The short answer:

- abc acts on exactly one coordinate of the field laws: the **curve layer of non-large fields**;
- on that coordinate it acts with **slack equal to minus the Euler characteristic**. It decides every
  hyperbolic curve and stops exactly at genus one and at the torus;
- in every infinite algebraic field containing all quadratic (or all real quadratic) fields it is
  vacuous, and the discriminant term is what makes it consistent there.

## Results

| # | Statement | Hypothesis | Status |
|---|---|---|---|
| A | For every number field K (given by a minimal polynomial) and every curve X/K: X(K) is computable if g ≥ 2; integral points of every affine curve over O_{K,S} are decidable and, when finite, computable; and Rat_curves(K) ≡_T Rat_{genus 1}(K), uniformly in K | uniform effective abc | proved (Elkies plus classical cases) |
| A′ | Adding finiteness of Ш(E/K) for all elliptic curves E/K makes rational points on all curves over all number fields decidable | uniform effective abc + Ш finite | proved from cited results |
| B | Slack law: on a Belyi map of degree n from (X, D), abc yields (−χ(X∖D) − ε(n + χ(X∖D)))·h(P) ≤ (1+ε) d_K + O_ε(1), with −χ = 2g − 2 + #D. It bounds points exactly when −χ > 0; the two cases −χ = 0 are elliptic curves (g = 1, D = ∅) and 𝔾_m (g = 0, #D = 2) | uniform abc | proved (reformulation of Elkies/Vojta) |
| C1 | Every hyperelliptic curve over ℚ has infinitely many points over every field containing all quadratic fields (ℚ^(2), ℚ^ab, ℚ̄); every y² = f(x) with f ∈ ℤ[x] squarefree and f positive somewhere has infinitely many points with coordinates in ℤ^tr | none | proved, unconditional |
| C2 | Uniform abc over quadratic fields *without* the discriminant term is false | none | proved, unconditional (via Elkies's argument and C1) |
| C3 | Over ℚ^(2), ℚ^ab, ℚ^tr and every large field, no consistent form of abc implies finiteness or decidability of points on any curve with a point | none | proved, unconditional |
| D | Field-law table under abc: transparency and residue inheritance unchanged; local–global transfer (large fields) untouched since abc is vacuous there; only the algebraic coordinate of non-large fields moves, and only in dimension 1 | uniform effective abc | proved row by row |
| E | Dimension of undecidability: under uniform effective abc, every undecidable family of rational-point or integral-point problems over a number field has fibres of dimension ≥ 2 (rational points: given Ш finite) | uniform effective abc (+ Ш finite) | proved |

Conventions. h is the absolute logarithmic Weil height. For a number field K, d_K = log|D_K|/[K:ℚ]
is the logarithmic root discriminant. Uniform abc (Vojta's form): for every d and ε > 0 there is
C(ε, d) such that, for every number field K of degree ≤ d and every a, b, c ∈ K^× with a + b = c,

h(a : b : c) ≤ (1 + ε)(N_K(a, b, c) + d_K) + C(ε, d),

where N_K(a, b, c) = [K:ℚ]^{-1} Σ log 𝐍𝔭 over the primes 𝔭 at which the valuations of a, b, c are not
all equal. *Effective* means C(ε, d) is computable. *Large* (Pop) means every curve over K with a
smooth K-point has infinitely many K-points.

## 1. The curve layer over number fields

**Theorem A (conditional on uniform effective abc).** Uniformly in a number field K and a curve X/K:

1. if the normalisation of X has genus ≥ 2, X(K) is finite and computable;
2. for every affine curve U over O_{K,S}, existence of an S-integral point is decidable, and the set of
   S-integral points is computable whenever it is finite;
3. deciding X(K) ≠ ∅ for arbitrary curves is Turing-equivalent, uniformly in K, to deciding it for
   smooth projective genus-one curves over K.

*Proof.* (1) is Elkies's theorem (*ABC implies Mordell*, 1991). Its proof is uniform in K and X: it
computes a Belyi map X → ℙ¹ and turns the abc constants into an explicit height bound (see Theorem B).
For singular or reducible X, pass to the normalisation of each geometric component. Components not
defined over K contribute only the finitely many points in their intersections with their conjugates.
Singular points are finitely many and checked directly.

(2) Write g for the genus of the smooth completion of a component and s for the number of geometric
points at infinity. If g ≥ 2, the integral points lie in X(K), which is computable by (1). If g = 1 and
s ≥ 1, or g = 0 and s ≥ 3, the integral points are effectively computable unconditionally: Baker and
Coates for genus one, and Baker's method for the S-unit equations in genus zero. If g = 0 and s = 1, the
curve is a form of 𝔸¹ with a K-rational point at infinity, hence 𝔸¹ over K, and integral points are
values of a polynomial parametrisation with bounded denominators, which is decidable. If g = 0 and
s = 2, the curve is a form of 𝔾_m, and integral points are solutions of a norm-form equation
N_{L/K}(x) = c in a quadratic L/K or a split torus. Existence is decidable by the classical reduction
modulo the unit group (a finite fundamental domain), and finiteness is decidable from the unit rank.

(3) Given X, compute its components and genera. Genus 0: decide by Hasse–Minkowski for conics, which
is computable over any number field. Genus ≥ 2: by (1). Genus 1: one oracle call. Conversely, genus-one
curves are curves. ∎

**Corollary A′ (conditional on uniform effective abc and on finiteness of Ш(E/K) for every elliptic
curve E over every number field K).** Rational points on curves over number fields are decidable,
uniformly in the field.

*Proof.* By Theorem A (3) it suffices to decide genus one. For a genus-one C/K, local solubility is
decidable. If C is everywhere locally soluble, its class lies in Ш(J/K) for J = Jac(C), and J(K) is
computable when Ш(J/K) is finite: n-descent terminates. Finiteness of Ш(J/K)[n^∞] means it has no
nonzero divisible elements. So a nonzero class of period n fails to lift to the n^k-Selmer group modulo
the Kummer image for k large, which descent detects. If the class is zero, a search finds a point.
Run both searches in parallel; one terminates. (This is the standard argument; see Cassels, and Poonen's
and Stoll's expositions.) ∎

**Theorem B (slack law; conditional on uniform abc).** Let X be a smooth projective curve over K of
genus g, D ⊂ X a finite set of s geometric points, and f : X → ℙ¹ a Belyi map of degree n with
D ⊆ f^{-1}{0, 1, ∞}. For P ∈ X(L), [L : K] ≤ e, not in f^{-1}{0, 1, ∞}, and S-integral with respect to D
when s > 0, write h_X(P) for a height of degree one on X. Then

(2g − 2 + s) h_X(P) ≤ ε (n + 2 − 2g − s) h_X(P) + (1 + ε) d_L + O_{X, f, S, ε, e}(√h_X(P) + 1).

*Proof (sketch; Elkies's computation in Vojta's language).* Put t = f(P) and apply uniform abc to
(t, 1 − t, 1) over L. Then h(t) = n h_X(P) + O(√h_X(P) + 1) (Néron–Tate comparison on X). By
Riemann–Hurwitz, f^{-1}{0, 1, ∞} has exactly n + 2 − 2g geometric points R. The conductor N_L(t, 1 − t, 1)
is at most Σ_{Q ∈ R} of the truncated counting function of P at Q, up to O(1) from the bad primes of f.
Each truncated counting function is at most h_X(P) + O(√h + 1). For the s points Q ∈ D, S-integrality
makes the counting function O(1), which removes s copies. So N ≤ (n + 2 − 2g − s) h_X(P) + O(√h + 1).
Inserting this into abc and cancelling n h_X(P) gives the displayed inequality. ∎

So abc bounds the height of points of bounded degree by A·d_L + B exactly when
−χ(X ∖ D) = 2g − 2 + s > 0, i.e. on hyperbolic curves. The two cases with −χ = 0 are:

- g = 1, s = 0: elliptic curves and their torsors, where existence is the Ш question and abundance is
  the Mordell–Weil rank;
- g = 0, s = 2: 𝔾_m and its twists, where existence is a norm-form question and abundance is the unit
  rank (Pell).

These are exactly the two non-hyperbolic channels through which all known Diophantine undecidability
over rings of integers runs. The Pell channel gives MRDP. Elliptic curves of rank one with stable rank
in a quadratic extension give the recent unconditional undecidability of H10(O_K) for every number
field (Koymans–Pagano 2024; Alpöge–Bhargava–Ho–Shnidman 2025). The slack law explains in one line why
abc could not have given those results and cannot undo them. Theorem 3.1 of
`ABCLogicalStrengthAndDecisionBarrier` (soundness barrier) is the formal counterpart.

## 2. Infinite algebraic extensions

**Proposition C1 (unconditional).**

1. Let L ⊇ ℚ contain every quadratic field (for example ℚ^(2), the compositum of all quadratic fields,
   or ℚ^ab, or ℚ^(d) for d ≥ 2, or ℚ̄). Then for every squarefree f ∈ ℚ[x] of degree ≥ 5, the
   hyperelliptic curve y² = f(x) of genus ≥ 2 has infinitely many L-points. If f ∈ ℤ[x], it also has
   infinitely many points with coordinates in O_L.
2. Let L ⊇ ℚ contain every real quadratic field (for example ℚ^tr, the field of totally real numbers).
   Then for every squarefree f ∈ ℤ[x] taking a positive value at some real number, y² = f(x) has
   infinitely many points with x ∈ ℤ and y ∈ O_L. Example: y² = x⁶ + 1 (genus 2) has the points
   (m, √(m⁶ + 1)) for every m ∈ ℤ.

*Proof.* For x₀ ∈ ℚ, y₀ = √f(x₀) generates a field of degree ≤ 2 over ℚ, hence lies in L. If f(x₀) > 0,
ℚ(y₀) is real quadratic or ℚ, hence totally real. A positive value at a real number gives an interval
of positivity, which contains infinitely many integers if f has positive leading coefficient, and
infinitely many rationals in any case. Integrality is clear for x₀ ∈ ℤ and f ∈ ℤ[x]. ∎

**Proposition C2 (unconditional).** The statement "for every ε > 0 there is C(ε) with
h(a : b : c) ≤ (1 + ε) N_K(a, b, c) + C(ε) for all quadratic fields K and all a + b = c in K^×" is false.

*Proof.* Take X: y² = x⁶ + 1 (g = 2, s = 0) and a Belyi map f of degree n. By Theorem B's computation
without the d_L term, the displayed inequality would read (2 − ε(n − 2)) h_X(P) ≤ O(√h + 1) for every
quadratic point P. With ε < 2/(n − 2) this bounds h_X(P) uniformly. By Northcott's theorem in degree 2,
X would have finitely many quadratic points, contradicting C1. ∎

So the discriminant term in Vojta's form is forced, already for quadratic fields. On the points of C1
it is large. Under ineffective abc, Granville's theorem (1998) says the squarefree part of f(m) is
≫_ε |m|^{deg f − 2 − ε}, so d_{ℚ(√f(m))} grows like a positive multiple of h_X(P). That is exactly
enough to make Vojta's form consistent there and useless for finiteness. (That the discriminant term
is necessary is known in the literature on abc for algebraic numbers, e.g. Vojta 1998 and Masser 2002.
The point here is the explicit uniform witness family.)

**Corollary C3 (unconditional).** Let L be ℚ^(2), ℚ^ab, ℚ^tr, any field containing all quadratic
fields, or any large field of characteristic 0. Then no true statement of abc type over L implies
finiteness of X(L) for any curve X of genus ≥ 2 with infinitely many L-points. Over large fields that is
every curve with a smooth L-point. In particular no form of abc can contribute to H10(L) through the
curve layer.

*Proof.* Any implication "abc_L ⇒ X(L) finite" with abc_L true would contradict C1, or the definition of
largeness. ∎

**The towers, row by row.**

| Field | H10 status (unconditional) | What uniform abc adds |
|---|---|---|
| ℚ̄, ℤ̄ | decidable (algebraically closed; Rumely 1986 for ℤ̄) | nothing |
| ℚ^tr | full theory decidable (Fried–Haran–Völklein 1994); ℚ^tr is large (pseudo real closed, Pop 1996) | nothing: vacuous by C3 |
| ℤ^tr | first-order theory undecidable (J. Robinson); H10 not settled here | nothing: integral points on y² = x⁶ + 1 infinite (C1) |
| ℚ^(2), ℤ^(2) | first-order undecidable (Martínez-Ranero, Utreras, Videla); H10 open | nothing: C1 |
| ℚ^ab, ℤ^ab | H10 open; largeness of ℚ^ab open | nothing: C1. Note: C1 shows ℚ^ab behaves "large" on every hyperelliptic curve defined over ℚ |
| cyclotomic ℤ_p-extension ℚ_∞ (p odd) | contains no quadratic field; E(ℚ_∞) finitely generated for E/ℚ (Kato, Rohrlich) | Theorem B gives h(P) ≤ A_n d_{ℚ_n} + B_n on X(ℚ_n), with constants depending on the degree p^n; no uniform conclusion. Open: does any consistent abc form decide X(ℚ_∞)? |
| number fields K | H10(O_K) undecidable for all K (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman); H10(K) open for K ≠ ℚ; H10(ℚ) undecidable if ℤ is Diophantine in ℚ (announced) | Theorem A: curve layer decided up to genus one; Theorem E |

## 3. The field laws under abc

The field laws (`62fe6c4`, built on `dbed916`, `8391868`, `6b99cfd`, `b1ce8fd`) have three mechanisms
(transparency, local–global transfer, residue inheritance) and three coordinates (algebraic, local,
residue/Brauer).

| Law | Under uniform effective abc |
|---|---|
| Transparency for algebraic K: Root(K) ≤₁ H10(K) ≤_e Root(K) (`dbed916`) | unchanged: both bounds are unconditional reductions; abc changes neither Root nor the enumeration |
| Local–global transfer for pseudo-S-closed fields: H10 ≡_tt LData (`8391868`) | untouched: pseudo-S-closed fields are large, so abc is vacuous there (C3) |
| Residue inheritance H10(F) ≤ H10(L) for L with residue field F; ℚ((t)), fields between ℚ and ℚ((t)) (`6b99cfd`) | unchanged: unconditional reductions. Their undecidability, if ℤ is Diophantine in ℚ, is out of reach of abc by the soundness barrier |
| Algebraic coordinate of a non-large field (number fields, function fields) | moves in dimension 1 only: Theorem A (and A′ with Ш) |

So abc lives on a single cell of the field-law grid. The cell is non-large fields, algebraic
coordinate, dimension one.

## 4. Dimension of undecidability

**Theorem E (conditional on uniform effective abc; for rational points also on Ш finite).** Let K be a
number field and (V_a)_{a ∈ ℕ} a computable family of varieties over K (or of affine schemes over
O_{K,S}). If {a : V_a(K) ≠ ∅} (respectively {a : V_a has an S-integral point}) is undecidable, then
infinitely many V_a have dimension ≥ 2. More precisely, the restriction of the problem to
{a : dim V_a ≥ 2} is already undecidable.

*Proof.* The set {a : dim V_a ≤ 1} is computable. On it the problem is decidable by Theorem A (2), or by
Corollary A′ for rational points. ∎

**Placement.** Let d(K) and d(O_K) be the least fibre dimension of an undecidable computable family.

- Over O_K: under uniform effective abc, d(O_K) ≥ 2. It is finite unconditionally, since H10(O_K) is
  undecidable. For K = ℚ, Matiyasevich's nine-unknown theorem gives d(ℤ) ≤ 8. So 2 ≤ d(ℤ) ≤ 8 under
  effective abc; unconditionally only 1 ≤ d(ℤ) ≤ 8 is known.
- Over ℚ: under uniform effective abc and Ш finite, d(ℚ) ≥ 2. If ℤ is Diophantine in ℚ (announced),
  then d(ℚ) is finite. The known definitions are built from conic and quaternion norm-form families,
  which are rational surfaces fibred over the parameter. That is consistent with the lower bound and
  with the special-core picture (`46e6077`): undecidability needs special fibres of dimension ≥ 2.

## What abc cannot reach here

1. Genus one: existence of rational points on genus-one curves (slack zero, Theorem B). Ш finiteness
   is an independent input.
2. The torus: norm-form and Pell abundance (slack zero). This is the MRDP channel.
3. Every infinite algebraic field containing all quadratic fields or all real quadratic fields, and every
   large field (C1–C3).
4. Every undecidability already established through elliptic curves of stable rank (H10(O_K) for all K)
   or through quadratic-form definitions (ℤ in ℚ, announced).

## Open questions

1. Is there a form of abc, consistent with C1, that decides X(ℚ_∞) for curves over the cyclotomic
   ℤ_p-extension? A degree-uniform version of Vojta's form with the discriminant term is not refuted by
   C1, and on ℚ_∞ it would give h(P) ≪ n log p on X(ℚ_n).
2. Is ℚ^ab large? C1 gives the hyperelliptic-over-ℚ case unconditionally.
3. Is d(ℤ) = 2 under effective abc, i.e. is there an undecidable family of integral-point problems on
   surfaces?
4. Is d(ℚ) finite without the announced definition of ℤ in ℚ, assuming only abc and Ш?

## Credits

N. D. Elkies, *ABC implies Mordell* (1991). P. Vojta, *Diophantine approximations and value
distribution theory* (1987), *A more general abc conjecture* (1998). D. W. Masser, *On abc and
discriminants* (2002). A. Granville, *ABC allows us to count squarefrees* (1998). A. Baker and
J. Coates (integral points on genus-one curves, 1970). J. W. S. Cassels (descent, Ш). B. Poonen and
M. Stoll (expositions of algorithms for rational points). R. Rumely (1986). M. Fried, D. Haran,
H. Völklein (1994). F. Pop (*Embedding problems over large fields*, 1996). J. Robinson (totally real
integers). C. Martínez-Ranero, J. Utreras, C. Videla (undecidability of ℚ^(2)). K. Kato and D. Rohrlich
(Mordell–Weil over the cyclotomic ℤ_p-extension). P. Koymans and C. Pagano (2024); L. Alpöge,
M. Bhargava, W. Ho, A. Shnidman (2025). Yu. Matiyasevich (nine unknowns). Programme packages are
cited by short commit hash. What is new here is the slack-law formulation as the dividing line, the
explicit uniform refutation of discriminant-free abc via y² = x⁶ + 1, the tower table under abc, the
placement of abc in a single cell of the field laws, and the dimension bounds d(O_K), d(ℚ) ≥ 2.
