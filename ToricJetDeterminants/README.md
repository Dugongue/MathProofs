# Toric jet determinants, Hermite flags, and finite Weil transforms

The corrected determinant is obtained from a filtered lattice of Hasse evaluation functionals. Its log norm is the integrated prime-ideal Chebyshev function. Over any number field $F$, an eventual upper bound
$$
 \log N\det H_F(x)^\vee\le -\tfrac12 x^2+O_{F,\varepsilon}(x^{3/2+\varepsilon})
 \qquad(\varepsilon>0)
$$
implies the Riemann hypothesis for $\zeta_F$. Under that hypothesis the log norm differs from $-x^2/2$ by $O_F(x^{3/2})$. Repeated Hermite layers weighted by residue degrees give a base-field lattice whose determinant detects the zeta function of a finite extension, and thereby yields criteria sufficient for finite-order Hecke GRH.

The full split-torus invariant derivation jet lattice has exact Bhargava factorial valuations. Finite differences and Möbius inversion recover the individual prime-power ideals from its complete determinant sequence. Its Mellin transform carries a multiplicity factor $\zeta(s)$. The Hermite flag changes the local weights and removes this factor.

The finite comparison uses actual torsion evaluation and a finite restriction of the local Weil Fourier operator. A tensor power of the finite Fourier transform on a cyclic group of order three gives exact integral saturation and a mean logarithmic height excess of order $O(x)$ for a specified choice of $x$ columns. The global mixed-theta identification and the unconditional normalized determinant bound remain open.

| File | Contents |
| --- | --- |
| [Arithmetic.md](Arithmetic.md) | Split-torus jets, exact local Smith forms, local realizations, and changes of residue domain |
| [Recovery.md](Recovery.md) | Exact determinant-ideal inversion and the two Mellin transforms |
| [Analytic.md](Analytic.md) | Hermite flag, Dedekind criterion, and finite-order Hecke consequences |
| [Comparison.md](Comparison.md) | Integral finite Fourier comparisons and cubic saturation heights |
| [ToricJetRecovery.lean](ToricJetRecovery.lean) | Lean formalization of finite differences and arithmetic-function inversion |

Nine theorems on finite differences and arithmetic-function inversion passed independent kernel and transitive-axiom checks. The number-field lattice formulas, comparison theorems, and analytic criteria have written proofs. See the [verification record](Verification.json) for the exact formal scope. The analytic equivalence builds on prior smoothed prime-ideal criteria. The cyclic Fourier calculation overlaps classical cyclotomic integral diagonalizations. Each chapter gives its sources.
