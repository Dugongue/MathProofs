# A six-dimensional companion family and its descent

Five research drafts for independent checking. The target is [Mazur's 1993 Conjecture 1, §5, p. 10](https://arxiv.org/pdf/math/9307231#page=10). Given a smooth projective variety over $\mathbb Q$, must there be only finitely many rational isomorphism classes of varieties isomorphic to it over every completion? Such varieties are called companions.

## Main argument

1. [A six-dimensional test for finiteness of companions](Sixfold.md) proposes a negative answer. Blow up the product of three copies of a K3 surface at a point and a disjoint surface, then twist by three quadratic characters. Each completion leaves one factor free to change the parameter. Globally the action on divisor classes forces any comparison to change the parameter by a root of unity. The sequence indexed by powers of two remains pairwise distinct over every odd-degree extension.
2. [An explicit one-node triquadric](GeoCheck.md) supplies the equations. **Use the second model in §6** for the specified twists $13,17,221$. Its resolution has good reduction at 13 and 17. The general construction in the first paper also works without this explicit choice.
3. [A normal form for every companion](NormalForm.md) uses that second model. It reduces all companions to finitely many choices of characters and one scale, with a precise local test. Each companion has a rational point and exactly four rational automorphisms. Computing the full group of admissible scales remains open here.

The shortest route for checking the proposed counterexample is the first paper alone. The key steps are its invariant subspace identity, recovery of the two centers under arbitrary abstract isomorphism, and the passage from Galois equivariance to finite order on each factor.

## Separate constructions

4. [Classifying all companions in the three-character construction](DescentCheck.md) treats the **earlier projective bundle**. Under its specified character conditions the full companion set is indexed bijectively by the integers. It also identifies the singleton cases.
5. [Simultaneous conjugacy in finite quotients and rational isomorphism](UniversalCheck.md) treats the **universal construction**. It gives an elementary replacement for the group argument and compares conjugacy of the supplied descent data in all finite quotients with abstract conjugacy. It uses the earlier geometric realization.

The classification by integers and the undecidability statements belong to their respective models. These papers use no provisional arithmetic claims. They have not been independently refereed or formally verified.
