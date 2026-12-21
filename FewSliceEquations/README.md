# Five slices suffice for the sharp degree bound and for arbitrary affine schemes

Over any algebraically closed field, in format $5\times r\times r$, defining the border rank at most $r$ locus set-theoretically requires and suffices to use degree $\exp(\Theta(r^2))$. With four slices the lower bound proved here is $\exp(\Omega(r^{1/3}))$. These estimates address the degrees needed for the whole zero set.

* [The field-independent argument](AllFields.md) uses a transverse Schubert intersection and a weighted Hamiltonian cycle coefficient. The degree lower bounds also apply to the larger border cactus locus.
* [The circuit construction](SecCircuits.md) realizes arbitrary systems of division-free circuit equations at linear cost in matrix side. Its proof includes the ring calculation preserving nilpotents.
* [The five-slice theorem](SecFive.md) combines both conclusions in every characteristic. It also gives $\exp(\Omega(r^4))$ independent local generators requiring superpolynomial border arithmetic circuit size, using the external arithmetic theorem cited in the field-independent proof.
* [Four slices](FourSlices.md) use a moving plane of bounded degree and a grid of collisions between spectra.
* For the explicit complex points of [the earlier construction](../SharpSegreDefiningDegree/DetSegre.md), the border cactus versions of the individual separator bounds follow as well. The [finite algebra compression argument](../SharpSegreDefiningDegree/SecQuiverGenerators.md) gives the same necessary condition there. The planes used for the lower bounds lie in the smaller secant locus. Thus the points remain exterior and the individual lower bounds for degree and sums of products of powers persist in those formats.

These are informal mathematical proofs. The unrestricted circuit conclusion concerns generators of the ideal. It does not cover every individual equation separating an exterior point.
