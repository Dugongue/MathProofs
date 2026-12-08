# Full Symmetric Monodromy of K3 Rational Sections as a Genericity Certificate

**Status.** Written proof. The input — that the geometric monodromy of primitive
rational hyperplane sections of genus-5 and genus-6 K3 surfaces is the *full* symmetric
group — is taken from a December 2026 preprint (arXiv:2612.00698) and is **not
independently audited**; all consequences drawn here are standard and are ours.
Mixed positive (genericity/Hilbert-irreducibility ingredient) and **negative**
(it is *not* an undecidability reduction).

## What this is

The cited preprint computes the geometric monodromy groups of the primitive rational
hyperplane sections of complex K3 surfaces of genera 5 and 6 to be the full symmetric
groups `S_N` with `N = 176256` and `N = 1073720`. We ask what this maximal-monodromy
fact buys the enumerative-over-a-family / scheme-of-lines line and the Manin-family
line, and we draw the honest line between what it does and does not give.

It **does** give, for a model over a number field: equal arithmetic and geometric
monodromy `S_N`; a Hilbert-irreducibility statement that specialised members have
Galois group `S_N` and a single curve has field of definition of degree `N` with
`S_N` Galois closure; and a *genericity certificate* — the `N`-fold cover has no
definable block system or proper invariant, so no algorithm can split the enumerative
correspondence into definable pieces over the generic point.

It **does not** give undecidability: a single family yields one maximal *finite*
Galois group, with no unbounded parameter encoding a recursion; full monodromy is an
irreducibility ingredient, not a Turing-encoding device.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1 | For a number-field model, arithmetic monodromy = geometric monodromy = `S_N`. | PROVED (from the geometric input) |
| 2 | Hilbert irreducibility: outside a thin set of specialisations the fibre Galois group is `S_N`; a single section curve has field of definition of degree `N` with Galois closure `S_N`. | PROVED (from the input) |
| 3 | The `N`-fold enumerative cover has no non-trivial definable block system or proper Galois-invariant subset; hence the enumerative correspondence admits no definable splitting over the generic point (genericity / no-collapse certificate). | PROVED |
| 4 | Full symmetric monodromy of this (or any single) family is **not** an undecidability reduction: it produces a maximal but finite Galois group with no unbounded recursion parameter. | PROVED (negative, with the precise obstruction) |
| 5 | As an ingredient: a full-`S_N` auxiliary cover forces, via Hilbert irreducibility, specialisations of a Manin-style family whose fibre data is irreducible of controlled large degree — certifying that a sub-family does not accidentally acquire a small rational section. | PROVED (conditional on the input) |

## Open questions

* Is there a *uniform-in-genus* arithmetic link between the `S_{N_g}` covers that could
  turn the sequence of maximal finite monodromies into an unbounded encoding? (We find
  none; stated as the obstruction in Result 4.)
* Does the cuspidal-divisor "exactly two sections coalesce" local model give a usable
  transposition generator for an explicit Hilbert-set construction over `Q`?

## Credits

The monodromy computation `= S_{176256}, S_{1073720}` is due to arXiv:2612.00698 and is
used as a black box. Hilbert's irreducibility theorem and the arithmetic/geometric
monodromy comparison are classical. Errors are ours.
