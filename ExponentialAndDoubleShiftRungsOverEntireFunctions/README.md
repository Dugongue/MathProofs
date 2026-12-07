# Exponential and double-shift rungs over entire functions

**Status: written proof, not independently audited.** The undecidability theorems rest on one cited result (Laczkovich 2003, used as stated in its abstract); everything else is elementary.

## Question

Hilbert's tenth problem for the ring O(C) of entire functions in the language {0, 1, +, ·, z} is open. An earlier package (OperatorLadderOverEntireFunctions) showed that adding d/dz, a non-root-of-unity dilation, f(z^d), sin(πz) or 1/Γ makes it undecidable, and left open: a named e^z, the shift f(z + 1), and composition with non-monomial polynomials. This package settles the named exponential and the two-shift case, and isolates why one shift is harder.

## Results

| Addition to (O(C), +, ·, z) | Verdict | Where |
|---|---|---|
| named e^z | undecidable | Thm 1.1(a) |
| named e^{h(z)}, h a nonconstant algebraic polynomial; named e^{az}, a ≠ 0 algebraic | undecidable | Thm 1.1(b),(d) |
| named sin z | undecidable | Thm 1.1(c) |
| two shifts f(z + 1), f(z + τ), τ algebraic, τ ∉ Q | undecidable; also defines the family {(c, e^{cz})} | Thm 2.2 |
| named cos z | open | Rem 1.3 |
| one shift f(z + 1) | open; exact obstruction and four sufficient conditions | Prop 3.1, Obstruction 3.2, Reduction 3.3 |

## The mechanism

Over O(C), divisibility by z − c is evaluation at c, and the constants are Diophantine by Picard's theorem. So a named e^z puts the whole complex exponential field (C, +, ·, exp) inside the Diophantine sets of constants: r = e^c iff (z − c) divides e^z − r. Laczkovich proved that the existential theory of the complex exponential field is undecidable (Z is existentially definable there). Hence O(C) with e^z is undecidable. The earlier attempt went through the periods 2πiZ and needed a generator ±2πi; that question becomes unnecessary.

Two shifts with an irrational ratio of periods have only constants as common fixed points, and their common eigenfunctions are exactly the exponentials a·e^{νz} (Lemma 2.1, a Laurent-coefficient argument). Normalising u(0) = 1, the pair (u'(0), u(1)) = (ν, e^ν) runs through the graph of exp, and the same transfer applies.

With one shift every eigenfunction carries an arbitrary periodic factor, the fixed ring is a copy of O(C*), and the derivative at a point no longer reads off the exponent. One shift becomes undecidable as soon as any of: the exp graph on constants, e^{±2πiz}, Z, or the family {e^{νz}} is Diophantine (Reduction 3.3).

## Known versus new

- KNOWN: Laczkovich (2003): the existential theory of (C, +, ·, exp) is undecidable; Z is existentially definable there (as cited by Kirby, arXiv 1407.1068). Borel's theorem on vanishing sums of entire units.
- NEW as far as we found (not found in the literature): the transfer to O(C) with named e^z, e^{h}, sin z; the two-shift theorem and the common-eigenfunction lemma; the Borel computation {u unit : (u − 1)/(e^z − 1) unit} = {e^{±z}}. They are short consequences of the cited theorem and of standard function theory.

## Open questions

1. O(C) with the single shift f(z + 1) (or with shifts by commensurable periods only). Is any of the four sets in Reduction 3.3 Diophantine?
2. O(C) with named cos z.
3. An explicit existential definition of ±2πi in (O, z, e^z), not passing through the cited theorem.

## Credits

M. Laczkovich, *The removal of π from some undecidable problems involving elementary functions*, Proc. Amer. Math. Soc. 131 (2003) 2235–2240. J. Kirby, *The rational field is not universally definable in pseudo-exponentiation*, arXiv 1407.1068. É. Borel (vanishing sums of units). Matiyasevich, Robinson, Davis, Putnam (DPRM).
