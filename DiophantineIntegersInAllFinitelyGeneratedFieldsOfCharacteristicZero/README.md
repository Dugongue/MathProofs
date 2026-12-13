# Diophantine integers in every finitely generated field of characteristic zero

Let $F$ be a finitely generated field of characteristic zero. **One polynomial with integer coefficients defines $\mathbb Z$ in every unital subring of $F$**, including $F$ itself. At each integer input the polynomial has integer witnesses.

There is also a separate result with a weaker arithmetic input. **The relative algebraic closure of $\mathbb Q$ in $F$ is Diophantine in $F$** using the rational predicate of [Jaswal and Ryan, Lemma 2.10(b)](https://hexagonmath.org/pdf/2612.01489v1). For this result we do not use their abc argument.

The [proof](Proof.md) converts a test for poles of odd order into an obstruction to nonconstant rational functions. Over a curve of genus at most $g$, among $4g+1$ suitably chosen quadratic twists of one elliptic curve, at least one has only constant points over the function field. That twist forces a candidate function to have even ramification indices over too many values for Riemann–Hurwitz. Rational inputs still have witnesses by simultaneous approximation near the identity on the twists. Hyperplane sections then handle arbitrary transcendence degree, including varieties with no rational points.

| Conclusion | Inputs and scope |
|---|---|
| Diophantine constant field | Jaswal–Ryan Lemma 2.10(b) and classical facts on curves and abelian varieties |
| Diophantine integers in all subrings | Additionally a Diophantine definition in the number field of constants, supplied by Jaswal–Ryan Theorem A |
| Uniformity | Fixed constant field and bounded sectional genus, with no fixed bound on transcendence degree |
| Undecidability | One reduction per computably enumerable set for all unital subrings of the given field |

**Status.** Written proof using the indicated preprint results as named inputs. Jaswal and Ryan's general number-field theorem relies on the preprint proof of an abc inequality. No formal verification, independent audit or priority claim is made.

For context, [Garcia-Fritz and Pasten](https://arxiv.org/abs/2208.11616) studied the constants in $\mathbb Q(t)$ via conjectures on elliptic surfaces. The argument here uses the arithmetic predicate from [Jaswal and Ryan, §2.4](https://hexagonmath.org/pdf/2612.01489v1) in place of those conjectures. The geometric part also separates the present statement from undecidability alone. It defines the ordinary integers inside the given field.
