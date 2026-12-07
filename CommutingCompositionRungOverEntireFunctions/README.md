# The commuting-composition rung over entire functions

**Status: written proof, not independently audited.** Uses Ritt's and Julia's classification of commuting polynomials as stated by them, and an included proof of the classical fact that entire functions commuting with a polynomial are polynomials.

## Question

Hilbert's tenth problem for the ring O(C) of entire functions in the language {0, 1, +, ·, z} is open. An earlier package (OperatorLadderOverEntireFunctions) showed that the composition operator f ↦ f(z^d) makes it undecidable, via the equation f(z^d) = f(z)^d, and noted that for a polynomial P not conjugate to a monomial the analogous equation f∘P = f^d has only constant solutions. Does composition with such a P, e.g. f ↦ f(z² + z) or f ↦ f(T_d(z)), make the problem undecidable?

## Results

| Addition to (O(C), +, ·, z) | Verdict | Where |
|---|---|---|
| f ↦ f(z² + z), and every quadratic polynomial with a fixed point of multiplier 1 | undecidable; N = second Taylor coefficients at 0 of entire f with f(z² + z) = f² + f, f(0) = 0 | Thm 3.1, Cor 3.2 |
| f ↦ f(T_d(z)), Chebyshev, d ≥ 2 | undecidable; {f'(1) : f commutes with T_d, f(1) = 1} = {n²} | Thm 4.1 |
| f ↦ f(P(z)), P algebraic of degree ≥ 2 with a fixed point whose multiplier is a root of unity | undecidable (uses the structure of polynomial centralisers) | Thm 5.1 |
| f ↦ f(P(z)), general P (all fixed-point multipliers non-roots of unity) | open; the centraliser gives (N, +) and multiplier powers, not multiplication | Rem 5.2 |

## The mechanism

The equation f∘P = P∘f is quantifier-free with the operator f ↦ f∘P, because P∘f is a polynomial in f. Its entire solutions are polynomials (a growth comparison, Lemma 1.1), and by Ritt's theorem, for non-exceptional P, the nonconstant polynomial solutions are essentially the iterates of P. For P = z² + z the solutions vanishing at 0 are exactly 0 and the iterates P^{∘k}, which we verify directly with the Böttcher coordinate at infinity. At the parabolic fixed point 0, P^{∘k}(z) = z + k z² + O(z³): the iteration count is the second Taylor coefficient, and Taylor coefficients at a point are Diophantine over O(C). This is the additive counterpart of the eigenvalue mechanism of the earlier ladder. At a repelling or attracting fixed point one only sees ρ^k, a multiplicative datum, which is why the general case stays open.

For Chebyshev polynomials all T_n commute with T_d, they fix 1, and T_n'(1) = n².

## Known versus new

- KNOWN: Ritt (1923) and Julia (1922): classification of commuting polynomials and rational functions. Baker: a polynomial of degree ≥ 2 commutes with no transcendental entire function (our Lemma 1.1, proof included). Böttcher coordinates. DPRM.
- NEW as far as we found (not found in the literature): the use of the commuting equation as a Diophantine definition of the iterates inside O(C) with a composition operator; the parabolic extraction of N; the Chebyshev extraction of squares; Theorem 5.1.

## Open questions

1. f ↦ f(P(z)) for P with no fixed point of root-of-unity multiplier, e.g. z² + 1 (multipliers 1 ± i√3): is multiplication on the iteration counts Diophantine?
2. Composition with a fixed transcendental entire function (e.g. f ↦ f(e^z)).
3. Periodic points of root-of-unity multiplier (not fixed points) should work the same way with P^{∘m}; not written out.

## Credits

J. F. Ritt, *Permutable rational functions*, Trans. Amer. Math. Soc. 25 (1923). G. Julia, *Mémoire sur la permutabilité des fractions rationnelles*, Ann. Sci. ÉNS 39 (1922). I. N. Baker, *Permutable entire functions*, Math. Z. 79 (1962). L. van den Dries and A. Günaydın (fields with a distinguished multiplicative group). Matiyasevich, Robinson, Davis, Putnam (DPRM).
