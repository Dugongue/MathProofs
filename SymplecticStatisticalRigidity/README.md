# Statistical tests for symplectic rigidity

This gives a mathematical answer to [Dinov, Problem 4.11](https://arxiv.org/html/2607.07851v1#S4.SS4) in linear, local nonlinear, and global Gaussian covariance models. The distinction matters because the covariance of a nonlinear image records the image law, whereas the limiting covariance of shrinking probes records the derivative.

| Setting | Exact conclusion |
| --- | --- |
| Linear maps with absolute volume normalization, $n\ge2$ | Exactly three positive-definite covariance probes are necessary and sufficient to recover the symplectic or antisymplectic class from the smallest symplectic eigenvalue. The same optimum holds for the full spectrum and for the sum of its squares. |
| $C^1$ diffeomorphisms, local limiting covariance | The smallest symplectic eigenvalue and full spectrum have the same preserver class, $f^*\omega=\pm\omega$ on a connected domain. Three profiles at each point suffice with volume normalization. One calibrated signed lag at a point selects the symplectic sign once the common sign is known. |
| Global covariance of Gaussian image laws | The smallest symplectic eigenvalue and full spectrum both characterize affine symplectic or antisymplectic maps. With volume preservation, even a uniform one-sided bound over Gaussian probes at one common center suffices. |
| Labeled within-pair uncertainty at equilibrium | Two probes are optimal for linear maps. For nonlinear maps the exact normal form is a blockwise area-preserving linear map composed with a volume- and individual-action-preserving diffeomorphism, and a translation. The optimal number of centered equilibrium probes is $n$. |
| Relative-phase and mean-action summaries | Identical summaries can have different values of all three diagnostics, even for arbitrarily angle-concentrated Gaussians. Full joint phases and mean actions suffice for Gaussians, and the proofs give exact Fourier requirements for synchronized action and phase measurements in a calibrated repeat-measurement model. |

Of the three candidates in Problem 4.11, the capacity alone gives the same local rigidity as the entire spectrum. The directional test has an incomparable preserver class. Static covariance is insensitive to the global symplectic sign. A signed time-lag covariance is a separate measurement that can detect it. The Gaussian identification theorem uses full phases or specified finite features, and the general tomography theorem specifies the observation channel and the synchronized data it requires.

## Proofs

- [Minimum-capacity preservers](Preservers.md) gives the optimal three-probe test and a quantitative rigidity theorem. The large-condition-number leading coefficient is the operator-norm distance of the transported skew matrix to the scalar multiples of the canonical one.
- [Directional uncertainty and signed lags](Directional.md) classifies directional linear tests, gives the optimal three-probe quadratic test, and proves the signed time-lag criterion.
- [Local and global nonlinear classification](Nonlinear.md) gives the limiting covariance theorem, global Gaussian affine rigidity, and the exact nonlinear equilibrium normal form.
- [Tomographic identification](Tomography.md) gives indistinguishability examples, Gaussian recovery, calibrated Fourier identification, and finite-sample bounds.
- [Neighboring problems](RelatedProblems.md) identifies the published answer to Problem 3.17 and proves that the functional in Problem 3.19 cannot satisfy its universal covariance comparison in dimension at least four.

The full-family linear capacity characterization is classical. The finite-probe optimum, quantitative estimates, nonlinear covariance results, and tomography statements are given with written proofs. [The Lean file](RigidityAlgebra.lean) has independent kernel and axiom checks of three supporting algebraic identities using Lean 4.33.0 and Mathlib. The analytical, probabilistic, and geometric theorems are verified here by written argument.
