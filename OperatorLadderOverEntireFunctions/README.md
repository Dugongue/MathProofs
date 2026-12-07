# An operator ladder over entire functions

**Status: written proof, not independently audited.** Elementary proofs; cited results are used as stated by their authors.

## Question

Hilbert's tenth problem for the ring O(C) of entire functions of one variable, in the language {0, 1, +, ·, z}, is open. Which single additional operator, function or predicate is enough to make it undecidable, and which additions change nothing? The ladder below has the plain ring at the bottom.

## Results

| Addition to (O(C), +, ·, z) | Verdict | Where |
|---|---|---|
| derivative d/dz; or z·d/dz; or d/dz without the constant z; or g·d/dz for a nonzero polynomial g | undecidable | Thm 3.1, Cor 3.2 |
| dilation f ↦ f(az), a algebraic, not a root of unity | undecidable | Thm 3.3 |
| composition f ↦ f(z^d), d ≥ 2 (or with any polynomial affinely conjugate to z^d) | undecidable | Thm 3.4 |
| named sin(πz), cos(πz), e^{2πi h(z)} (h a nonconstant algebraic polynomial), 1/Γ(z) | undecidable | Thm 3.6 |
| predicate for C[z]; for entire functions of order ≤ ρ; for finite-order exponential polynomials | undecidable (Denef; Pasten; Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux) | Prop 3.8 |
| predicate "constant"; evaluation or j-th derivative at an algebraic point; value relation f(c) = r for constant c; ord_c ≥ m | equivalent to plain O(C) | Prop 2.1 |
| rotation f ↦ f(ωz), ω a root of unity | equivalent to plain O(C) | Prop 2.1(e) |
| shift f ↦ f(z + 1) | open | §4.1 |
| composition with a polynomial not conjugate to a monomial (e.g. z² + 1) | open | Rem 3.5, §4.2 |
| named e^z | open (gives 2πiZ and exp on constants; a generator of 2πiZ is missing) | Rem 3.7 |

## The mechanism

Everything undecidable here goes through one lemma (Lemma 1.2): if a Diophantine set contains all monomials z^n and only scalar multiples of monomials, then N is Diophantine, because the normalisation f(1) = 1 pins f = z^n and n is recovered as the value at 1 of (z^n − 1)/(z − 1). Divisibility by z − c is evaluation at c, and constants are Diophantine in plain O(C) by Picard's theorem, so the only thing O(C) lacks is an operator whose eigenfunctions are monomials: z·d/dz (eigenvalues N), dilation by a non-root of unity (eigenvalues a^N), the Böttcher equation f(z^d) = f(z)^d.

Two contrasts sharpen the picture. Dilation by a root of unity is equivalent to the plain ring (O(C) splits into finitely many copies of itself), while dilation by any other algebraic number is undecidable. And over the formal power series ring C[[z]] with d/dz, Denef and Lipshitz showed solvability is decidable: there z − 1 is a unit, so the normalisation at the point 1, which is the whole difference, is unavailable.

## Known versus new

- Known: Denef (C[z] undecidable); Denef–Lipshitz 1984 (formal power series solutions of algebraic ODE systems decidable; nonzero or convergent solutions undecidable); Pasten (bounded order); Chompitaki, Garcia-Fritz, Pasten, Pheidas, Vidaux (exponential polynomials); Picard. The eigenvalue argument for z f' = n f is folklore-level and is the evident mechanism behind the undecidability of nonzero solutions of differential equations.
- Not found in the literature: the ladder itself, in particular the undecidable rungs that involve no derivative (dilation, composition with z^d, named periodic functions or 1/Γ) and the root-of-unity / non-root-of-unity split for dilations.

## Open questions

1. The shift f ↦ f(z + 1): periodic functions act as a large field of constants and defeat all eigenvalue certificates tried (§4.1).
2. Composition with a non-monomial polynomial.
3. Is ±2πi (equivalently Z) existentially definable in (O(C), z, e^z)?
4. The bottom of the ladder, plain O(C), remains open.

## Credits

- J. Denef, Trans. AMS 242 (1978); J. Denef and L. Lipshitz, Power series solutions of algebraic differential equations, Math. Ann. 267 (1984), and Decision problems for differential equations, J. Symbolic Logic 54 (1989).
- H. Pasten, Hilbert's tenth problem for rings of holomorphic functions of bounded order, arXiv 2406.12791.
- D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, The Diophantine problem for rings of exponential polynomials, arXiv 2004.00612.
- Davis, Putnam, Robinson, Matiyasevich (DPRM theorem); É. Picard; G. Julia and J. F. Ritt (commuting polynomials).

## Files

- [Proof.md](Proof.md): statements and proofs.
