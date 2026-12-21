# Higher derivatives, tensor projections and local prediction

All circuit bounds here are over the complex numbers for division-free arithmetic with free affine combinations, binary nonscalar products, arbitrary fan-out and cancellation.

* [Arbitrary projections](Projection.md) give $\Omega(r^{3/2})$ products for every nonzero equation of the three-tensor border-rank-$r$ cone and for every nonlinear IPS refutation of an infeasible length-$r$ list, independently of format.
* [Higher derivatives](Derivatives.md) give $\Omega_k(r^{k+1/2})$ independent partials at each fixed positive order $k$, and exponential counts near the middle. A superpolynomial size conclusion applies to sums with a specified bound on the number of linear forms read per term.
* [Simultaneous flats](Flat.md) improve the multiplication bounds on thin tensors and determinant restrictions by killing all higher Taylor terms together.
* [Both pencil slices](PencilJets.md) sharpen the lower bound for the family with exponential proof degree by examining the entire perturbation polynomial.
* [Local scores](LocalScores.md) construct a two-query parity-complete PSPACE language with constant discrepancy against bounded-incidence local tests and give a sufficient simulation criterion for separating P from PSPACE.

These are informal mathematical proofs. The unrestricted size bounds are polynomial. The simulation premise of the separation criterion is unproved.
