# Spectral geometry, computation and invisible loops

Eight written research notes, December 2026. Two questions connect them. How much discrete information can a single analytic measurement retain? What can escape every measurement in a given family? These are proposed mathematical arguments with an internal review. They carry no independent verification or priority claim.

## Heat and covering spaces

* [One heat value and the word problem](Heat.md). For a compact nonsingular real algebraic manifold with induced metric, the diagonal of the universal-cover heat kernel at one computable point and one positive computable time has exactly the Turing degree of the fundamental group word problem. So does the trace per fundamental domain. A version for a union of sheets recovers its membership degree.
* [All enumerable degrees on one hyperbolic surface](Covers.md). Regular covers of a fixed genus-eight surface realize every computably enumerable degree at every positive computable time. They have a common positive lower spectral bound and no nontrivial intermediate finite cover.
* [Recognition and quantitative filling](Spheres.md). Using the particular balanced presentations of MacManus and Vankov, topological recognition of the four-sphere is enumerable complete even for real algebraic hypersurfaces with smooth complex projective closure, integral sphere homology and trivial finite-dimensional representation functors. On the positive examples no recursive degree bound controls the Lipschitz cost of filling loops. The universal heat value has a sharp dimension-four threshold for noncomputability.
* [Simple curve orbits](Curves.md). With Peng's projective group theorem, one fixed very ample curve in a fixed surface carries a simple curve whose iterates can have any admissible sequence of orders in the ambient group. At each Johnson depth two mapping classes suffice to produce all schedules by conjugation. All finite and linear representations miss them.
* [Projective heat and finite approximations](ProjectiveHeat.md). Conditional on the same projective input, a smooth projective surface over the algebraic numbers has universal heat of halting degree. The normalized traces on all finite covers stay a positive distance above it on compact positive time intervals. A connected lift of a very ample curve already carries the degree.

## Dirichlet spectra and limit sets

* [Joint Weyl remainders on Jordan drums](Drums.md). Realize arbitrary compact connected sets in an open ball of simultaneous second-order Dirichlet remainders. Keep area and leading inner and full tube volumes fixed. For the full family of area-preserving stretches, an affine copy of the Hilbert cube supplies arbitrary metrizable continua of uniform limits.
* [Computable spectra and uncomputable coefficients](SpectralLimits.md). On the same drums the individual eigenvalues are uniformly computable. Their second coefficient can have any degree below the halting degree, including that degree itself. Convergence is complete at the third universal level of the arithmetical hierarchy on an explicit total family.
* [A classification and two transfers](Correspondence.md). In fixed finite measurement coordinates the possible compact connected limits, within a fixed calibrated cube and with computable spectral data, are exactly the sets effectively closed relative to the halting problem. The construction also realizes the joint spectra of invariant charges and compares effective convex sets with sections of linear rank cones.

## Dependencies

The heat-value argument and regular hyperbolic covers can be read without accepting a recent universality preprint. The drum construction takes its geometric starting point from Endo and proves the variable-shape estimates separately. The algebraic four-sphere recognition theorem and projective examples use different external inputs. See [proof checks and literature boundaries](Review.md) for the exact distinctions. A claim about a topological sphere here never identifies its smooth structure.
