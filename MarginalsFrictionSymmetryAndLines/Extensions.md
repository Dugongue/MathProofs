# Sparse observations and optimal friction

These seven notes develop two questions about what a family of measurements determines. Each contains an informal proof. The comparisons below identify nearby results and the scope of the arguments. They do not establish priority or independent peer review.

## Entropy

**Can a stationary process have no entropy production while looking completely random on specified sets of sites?** On every countably infinite amenable group, the answer for independent fair bits is yes exactly when the family of test sets has uniformly zero upper Banach density. This is a joint-law statement on each whole test set, which may be infinite.

| Proof | Result and scope |
| --- | --- |
| [Which observations can conceal all entropy?](Sparse.md) | The criterion extends to local observations of finite-range Markov random fields of positive observed entropy. Every rate down to zero is possible with the same support. For iid input one gets exact independence beyond an order-dependent separation and Brownian limits in every deterministic ordering. |
| [Mixing and word growth](Mixing.md) | For primitive finite-state hidden Markov models on the integers, one can instead attain zero topological entropy and exponential mixing at each fixed order and window size. With fixed-order matching, word growth must beat every polynomial but can lie below any prescribed superpolynomial bound. Polynomial rates of mixing admit polynomial word growth. |

**Which properties hold together?** A fair-bit process with full support has positive topological entropy even if its measure entropy vanishes. The second proof uses a different construction for zero topological entropy. The Brownian limits concern deterministic arrays. The mixing estimates have constants that depend on the size and number of windows.

**Prior work.** [Flaminio](https://doi.org/10.1090/S0002-9939-1993-1154245-2) already gives mixing and fixed-order independence at entropy zero. [Courbage and Hamdan](https://doi.org/10.4064/cm90-2-2) and [Hamdan](https://doi.org/10.1016/S0019-3577(02)80028-3) treat the finite marginals of Markov processes. [Pavlov](https://arxiv.org/abs/2308.08013) obtains arbitrary assignments along a sparse set in a minimal subshift of zero entropy. The questions pursued here concern exact projected probability laws for a family, arbitrary observation entropy, and the additional restrictions imposed by quantitative mixing. We do not prove minimality.

## Friction

**How much can one learn from the asymptotic variance at every positive scalar friction?** Let $H(z)$ be half the variance of the normalized time integral at friction $z$. The common starting point for position observables is

$$
H(z)=Az+\int_{[0,\infty)}\frac{z}{z^2+t}\,d\nu(t).
$$

For a nonzero centered observable the slope is positive and the measure is finite and positive. The [original article in this collection](Friction.md) proves the representation under the geometric assumptions of [Ye, Wang and Zhang](https://arxiv.org/abs/2611.40263). The Gaussian inverse theorem proves it separately in its setting.

| Proof | Result and scope |
| --- | --- |
| [Prescribing all optimal frictions](InfiniteFriction.md) | A nonempty set occurs as the exact minimum set in the finite or countable oscillator class precisely when its sum is finite. The proof also prescribes contact orders, the minimum and two large-friction coefficients. Infinite equality profiles require infinitely many coordinates. |
| [One sine and infinitely many reversals](Resonance.md) | In two oscillators, the same sine observable has linear small-friction behavior at almost every frequency ratio but oscillates between lower limit zero and upper limit infinity on a dense countable intersection of open sets. These are local extrema. |
| [Gaussian realization](Realization.md) | One Gaussian system with linear and quadratic observations reproduces the full matrix of integrated responses for any finite list covered by the manifold theorem. The stiffness operator may have continuous spectrum. The sharp lower bound on equal-time covariance is twice the measure's total mass. |
| [First integrals and dimension](Spectral.md) | Two small-friction limits are characterized by transport equations. On round spheres of dimension at least two, positive optimal friction exists exactly when the smooth centered observable has a nonzero even part. A separate criterion treats asymmetric single wells. |
| [Exact scaling constants](SpectralScaling.md) | Rescaling velocity gives a limiting equation with Lebesgue measure in the fibres. Its energy gives the leading constants in dimensions two and three, completing the equivalents for odd sphere observables. |

**Which models are finite dimensional?** Every finite prescribed set of positive optima is attainable in finite dimension. The countable construction settles the infinite case with freely chosen stiffnesses in a bounded positive interval. For an infinite set of global optima in finite dimension, the sharp equality profile is excluded. The unrestricted finite-dimensional question is left open. Uniform approximation of a variance profile need not preserve its exact minimizers.

**Prior work.** [Chak, Kantas, Lelièvre and Pavliotis](https://arxiv.org/abs/2112.06844) study friction optimization, including Gaussian examples and odd polynomials in one dimension. [Skeel and Hartmann](https://arxiv.org/abs/2106.11597) study harmonic correlations through Hermite modes. [Duncan, Lelièvre and Pavliotis](https://arxiv.org/abs/1506.04934) use a spectral representation for irreversible perturbations of overdamped dynamics. The results here concern prescribed sets of scalar minimizers, realization of the entire matrix response, and small-friction asymptotics for degenerate velocity dissipation. The oscillator realization does not give equality of stochastic processes.
