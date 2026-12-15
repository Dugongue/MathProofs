# Binary fields, modular tensors and Polynomial Calculus

These three written proofs answer different questions raised by Kaiyi Zhang’s [binary-field discrete logarithm preprint](https://hexagonmath.org/2612.02048v1), manuscript v1.2, 14 December 2026. Hexagon lists the work as withdrawn for security reasons. All three proofs stand independently of the proposed algorithm.

| Question | Result |
| --- | --- |
| [Can one construct and count diagram isomorphisms with linked determinants?](Transport.md) | Over explicit finite commutative algebras over the two-element field, the combined task of counting, returning a transporter with exponent witnesses, and generating the constrained automorphism group is polynomial-time Turing equivalent to binary-field orders and logarithms. The reverse reduction uses the exponent witnesses. |
| [Which forms on modular kernels extend?](Restriction.md) | At each prime component either one kernel vanishes or all but at most one must split. The proof also computes the full restriction map and gives a lattice certificate for equality on the kernels. |
| [How many parameter values change a Polynomial Calculus refutation?](Specialization.md) | A single determinant bounds the exceptional set at a fixed degree cap. Quadratic systems attain the bound in every characteristic, with dynamic degree two and static degree $s+1$ for chains of length $s$. |

The first result includes strict matrix pencils, simultaneous conjugacy and code multipliers with a fixed coordinate permutation. The second checks a proposed tensor comparison on constrained inputs. The third applies to parameterized matrix and tensor equations. They leave unrestricted tensor isomorphism open.

## What the formal evidence establishes

The released bit-level statement fixes a finite deterministic transition table, alphabet and exponent before quantifying over arbitrary input words. Valid degree-$n$ data have $3n+1$ bits. The answer includes the exact order of the base and either the least logarithm or a nonmembership conclusion. The machine must also halt and reject invalid encodings. The bound is $(|w|+2)^k$ individual single-tape steps for some fixed $k$.

A local Lean 4.36.0 kernel replay accepted the released proof export for `BitDLP.polynomial_time : BitDLP.PolynomialTime`. The standalone export matched its prefix byte for byte. The axiom records were `propext`, `Classical.choice` and `Quot.sound`. The SHA-256 digest of the uncompressed proof was `24545301b7776740045c127a5fbe7c9a0140d6f2d4735fb0c20dfa844787384a`.

This check concerns the exported proposition. It does not constitute a fresh build of the entire source tree or verification of the separate multitape estimates of $\widetilde O(n^{14})$ time and $\widetilde O(n^9)$ space. Accepting the bit-level theorem gives a polynomial-time corollary for the combined diagram problem by composition. The reduction makes no claim to preserve those exponents.

The new proofs are informal except for the explicitly marked integer lemma in the restriction argument. No claim of priority is made.
