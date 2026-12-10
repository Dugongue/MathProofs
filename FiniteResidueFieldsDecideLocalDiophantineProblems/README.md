# Finite residue fields decide local Diophantine problems

**Status: informal, not independently audited.** Theorems 1 and 2 are proved. Theorem 1 uses only Artin's approximation theorem (Publ. Math. IHES 36, 1969, Theorem (1.10), opened) and compactness. Theorem 2 also uses the existence of strong Artin functions for complete local rings (Pfister–Popescu 1975, Popescu 1986), which we cite in the form of Rond's survey arXiv 1506.04717, Theorem 3.16; the originals were not opened. *Revised 12-10:* the Hensel-data witness (clearing denominators, shrinking to a standard étale neighbourhood) is now written out in full as Lemma H (Proof, §1A), from Stacks Project tags 04GN, 04AX, 00UB, 00UE and 04GG, all opened.

## Setting

X is a scheme of finite type over ℤ, given by equations, and P is a closed point of X. Its residue field κ(P) is finite. O^h_{X,P} is the henselization and Ô_{X,P} the completion of the local ring. For a ring A among these, H10(A) means: systems of polynomial equations whose coefficients are polynomials in the coordinate functions of X (equivalently, in a fixed finite set of generators of the maximal ideal and in ℤ) are to be solved in A. Only equations are allowed, no inequations.

Examples: ℤ_p[[x_1, …, x_n]] (X = 𝔸^n_ℤ, P = (p, x)); O_K ⊗ ℤ_p and O_v[[x]] for a finite place v of a number field; ℤ_p[[x, y]]/(f) for every polynomial f; complete local rings of arithmetic surfaces at singular points; F_q[[x_1, …, x_n]] (X over F_p).

## Main results

**Theorem 1 (decidability).** For every (X, P) as above, a system has a solution in Ô_{X,P} iff it has one in O^h_{X,P}, and this is decidable, uniformly in the presentation of (X, P). In particular H10(ℤ_p[[x_1, …, x_n]]; p, x_1, …, x_n) is decidable for every prime p and every n.

**Theorem 2 (computable Artin functions).** For every (X, P) and every system f with coefficients in O_{X,P}, the optimal strong Artin function of f over Ô_{X,P} is computable from (X, P, f):

β_f(c) = the least b ≥ c such that every ȳ with f(ȳ) ≡ 0 mod m^b is congruent mod m^c to an exact solution.

So in mixed characteristic with finite residue field the Artin function, whose existence is the Pfister–Popescu theorem, is recursive. In equal characteristic over infinite fields, recursivity is Lascar's theorem.

**Theorem 3 (residue-field principle, local form).** For a closed point P of a finite-type scheme over ℤ the local Diophantine problem is decidable (Theorem 1). For a closed point P of a variety over a field k with κ(P)/k separable it is Turing-equivalent to H10(κ(P)) (CompletionCollapseAndWeilRestriction `e2c1ce7`, revised `77161db`). In both cases the formal and henselian neighbourhoods see only the residue field.

## Corollary table

| Prior result | Relation |
|---|---|
| CompletionCollapseAndWeilRestriction (`e2c1ce7`, revised `77161db`), Question 2: is H10(ℤ_p[[x]]; p, x) decidable? | **Answered: yes**, for every n (Theorem 1) |
| Matiyasevich (DPRM): H10(ℤ) undecidable; Denef: H10(ℤ[x]; x) undecidable | Every completion of Spec ℤ[x_1..x_n] at a closed point has decidable H10. Undecidability over arithmetic schemes is global. |
| Ax–Kochen–Ershov: Th(ℚ_p) decidable | The case X = Spec ℤ, n = 0 of Theorem 1 (H10(ℤ_p) decidable) is recovered by a two-line argument that needs no model theory. |
| Bhargava–Burungale (2611.16130, 2612.08971): H10(ℚ) undecidable | Contrast (Theorem 3): at the *non-closed* point (x_1, …, x_n) of 𝔸^n_ℤ, whose residue field is ℚ and whose completed local ring is ℚ[[x]], the local problem is undecidable. Decidability of the local problem is exactly decidability of the residue field. |
| Pfister–Popescu, Popescu: strong Artin functions exist for complete local rings (Rond Thm 3.16) | Theorem 2: computable when the residue field is finite and the ring comes from a finite-type ℤ-scheme |
| Lascar 1978: recursive uniform Artin function over fields (Rond Rem. 3.19) | Mixed-characteristic counterpart, non-uniform in f, for finite residue fields (Theorem 2) |
| **New.** H10 of every complete or henselian local ring of a finite-type ℤ-scheme at a closed point is decidable | Theorem 1 |

## Open questions

1. Infinite residue fields in mixed characteristic: is H10(W(F̄_p)[[x]]; p, x) decidable? Is H10(W(k)[[x]]) ≡_T H10(k) for perfect k, uniformly? Truncations reduce to H10(k) through Witt coordinates (Greenberg's functor), but the solvable side needs Hensel data over W(k), which is not a finite object over k.
2. Inequations: is the existential theory (≠ allowed) of ℤ_p[[x]] with parameters p, x decidable? Theorem 1's unsolvability search does not extend: "every solution has y = 0" is a Π₁ condition over the compact solution set. For F_p[[t]] the parameter version is the Denef–Schoutens problem (decidable modulo resolution of singularities).
3. The localisation step: is H10(ℂ[t]_{(t)}; t) decidable? It is c.e., because solvability means existence of polynomial data over ℂ with a denominator not vanishing at 0, and existential sentences over ℂ are decidable. Denef's Pell-equation method fails because the Pell conic has a rational point over ℂ(t) and hence a dense set of points regular at t = 0. The question remains open.

## Credits

Artin (approximation, 1969); Pfister, Popescu (strong approximation for complete local rings); Rond (survey 1506.04717); Lascar; Greenberg; Krull; Matiyasevich, Robinson, Davis, Putnam; Denef; Ax, Kochen, Ershov; Bhargava, Burungale; Denef, Schoutens; the Stacks Project (henselization as a colimit of étale algebras).
