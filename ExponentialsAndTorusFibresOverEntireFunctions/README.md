# Exponentials, torus fibres and rigidity over entire functions

**Status: written proof, not independently audited.** Light literature search only; no novelty is claimed for the ingredients (Borel, Green, Picard).

Setting: Hilbert's tenth problem over the ring O(C) of entire functions of one variable, language {0, 1, +, ·, z}, coefficients in Z[z] or Q̄[z]. Whether it is decidable is open. Earlier packages showed that systems whose generic fibre has dimension ≤ 1 are decidable (modulo cited function-field results), so any undecidability has to come from fibres of dimension ≥ 2. This package asks what such fibres must do.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Exponential criterion.** If E = {(c, e^{cz}) : c ∈ C} is Diophantine in O(C), then Z is Diophantine and H10 over O(C) is undecidable. Proof: c ∈ Z iff (e^z − 1) divides (e^{cz} − 1). The same holds if the graph of h ↦ e^h is Diophantine. | Proved (elementary; DPRM cited) |
| Thm 2 | **Monomial cosets.** For meromorphic t_1, …, t_N with finitely many zeros and poles, the Zariski closure of t over C(z) is the coset {τ^m = t^m, m ∈ M_t}, M_t = {m : t^m rational}, a saturated lattice. | Proved, given Borel's theorem with rational coefficients |
| Cor 3 | **Unit systems collapse.** A polynomial system all of whose unknowns are units of O(C) is solvable iff it is solvable in nonzero algebraic constants. This holds in every fibre dimension (unit equations, P² minus lines, coupled split tori). It is decidable. | Proved |
| Thm 4 | **Non-rigidity.** If a Diophantine set D has a transcendental element x whose witness is of monomial type (Laurent polynomials over C(z) in such t_i), or of transcendence degree 1 of line or torus type, then D contains elements x' ≠ x with the same jets as x at any prescribed finite set. | Proved (curve cases use companion results) |
| Cor 5 | Every Diophantine definition of E needs, over each c ≠ 0, witnesses of transcendence degree ≥ 2 that are neither of monomial type nor of line or torus type. Hyperbolic witnesses are also excluded, under the family big Picard theorem in higher dimension. | Proved / conditional (hyperbolic part) |
| Cor 6 | Split tori, unit equations and their polynomial couplings cannot define any finitely determined set with a transcendental member, such as E, the exponential graph, or a Denef-type set of transcendental Pell solutions. | Proved, a no-go for these routes |

## What this means

The search for an undecidability proof over O(C) now has a sharp target. Defining e^{cz} from c in one existential formula is enough: divisibility in O(C) acts as infinitely many evaluations at once. The familiar witnesses (units, split tori, Pell equations, lines) always come in infinite-dimensional families, so they can never pin down one function. Any definition must use rigid entire sections on fibres of dimension ≥ 2 that are neither tori nor hyperbolic.

## Open questions

- Is E (or the exponential graph) Diophantine in O(C)?
- Twisted tori of rank ≥ 2 (norm-one tori of non-split extensions of C(z)): is the closure of an entire section a coset, and are such systems decidable? This needs Borel's theorem for algebroid functions.
- A¹-ruled fibres that are not products (Danielewski-type surfaces), non-torus fibres of log Kodaira dimension 0 or 1, and semi-abelian fibres in non-isotrivial families: can any of them carry rigid entire sections?
- Is there a Diophantine set in O(C) that is finitely determined and contains a transcendental function?

## Credits

- É. Borel (1897), unit theorem; M. Green, "Some Picard theorems for holomorphic maps to algebraic varieties", Amer. J. Math. 97 (1975), closures of entire curves in tori; small-function form as in C.-C. Yang and H.-X. Yi, *Uniqueness Theory of Meromorphic Functions*.
- D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, arXiv 2004.00612: undecidability for rings of exponential polynomials via Pell equations. H. Pasten, arXiv 2406.12791: bounded-order entire functions; constants are Diophantine by Picard.
- T. Pheidas and X. Vidaux, arXiv 1711.09412, Hilbert's tenth problem for several complex variables.
- J. Denef (Pell method over polynomial rings); Davis, Putnam, Robinson and Matiyasevich (DPRM theorem).
- Companion packages in this repository: EntireSolutionsOfTranscendenceDegreeOne, PellEquationsOverEntireFunctions, PolynomialSectionsOfHyperbolicCurveFamilies.

## Files

- [Proof.md](Proof.md): statements and proofs.
