# Exact coverage of fixed-home rotary rules

The Manin project’s fixed-start planning result measures how many continuous local rules are needed to select paths from a common start. The goals here form a finite graph, the visible orientation is a point of the circle, and an unwrapped shaft coordinate must lie in a given interval. With no handoff there is a polynomial-time exact test. With approved handoffs a witness-driven bounded search finds a least-cost feasible set. [Farber, continuous local motion rules](https://arxiv.org/abs/math/0111197)

## Model and one-rule test

Let I be the closed interval of usable unwrapped shaft positions, with home h in I. The visible orientation of a position s is its class in R/Z. The map f from the goal graph to R/Z is specified on vertices and by a rational increment d(e) along each oriented edge whose parameter t runs from 0 to 1. The recorded endpoint headings agree with that increment modulo one.

A continuous fixed-home rule selects for every goal x a path in I starting at h and ending at some position over f(x). Evaluating its endpoint gives a continuous lift s of f into I. Conversely a continuous lift gives a continuous rule by the line segment from h to s(x). Each segment lies in I by convexity.

For an uncut edge from u to v, every lift satisfies s(v) − s(u) = d(e). Indeed the difference of the lift and s(u) + t d(e) is continuous and integer-valued, so it is identically zero. Conversely this relation suffices for extending a lift from the two endpoints over the edge by that affine formula. In each component, assign the root its heading in [0,1) and propagate all oriented differences through a tree. A violated remaining edge closes a walk whose increment is a nonzero integer. The signed increments certify the violation. If the relations are consistent, every other lift is obtained by adding a single integer to all coordinates in that component.

For raw limits L and U and declared reserve r, use a = L + r and b = U − r. If the propagated minimum and maximum are m and M, the allowable integer offsets form exactly

~~~text
ceil(a − m) <= k <= floor(b − M).
~~~

The extrema of affine edge segments are attained at their endpoints. An empty offset interval certifies a travel-limit conflict. The ordered pair of extrema and their connecting tree path give the relative increment between those coordinates. If a feasible offset exists, minimize the largest command distance from home by choosing the feasible integer closest to h − (m + M)/2, checking both nearest choices and clipping to the feasible offset interval. The maximum distance is (M − m)/2 plus the distance to the midpoint shift. The graph search visits each vertex and edge a constant number of times. The bit lengths of propagated rational sums are polynomial in the rational input size.

## Approved, overlapping handoffs

An eligible cut on an edge has a center c and positive half-width w with 0 < c − w < c + w < 1. Replace the edge by two separate segments, the left interval from 0 to c + w and the right interval from c − w to 1. The two new endpoints are leaves with the appropriately scaled increments, while the original vertices keep their incidences. The one-rule test on this branched model enforces the bounds on both copies of the overlap. Their commands differ by a constant integer. Each local path starts at h regardless of which copy supplies the command.

A feasible cut set supplies at most two open rule domains in the original graph. The first is the complement of the selected centers and uses the left or right branch on its respective side of each removed center. The second is the union of the open handoff windows and uses the left branch on each window. These open sets cover the graph. The stored extra range of the right branch is available throughout the same open window. Each rule is continuous on its own domain. The number of approved handoff sites can exceed the number of open rule domains.

For fixed cuts the test is exact because its graph is precisely the union of selected edge copies and shared vertices with the required increments. If a cycle witness fails, an extension of the cut set must cut at least one uncut edge of the witness. Otherwise the same closed walk and sum remain. If an offset witness fails, at least one edge of the tree path between the extreme coordinates must be cut. Otherwise the endpoints still have their stated orientation classes and their relative increment is preserved, regardless of the rest of the graph. Existing overlap leaves and arcs stay fixed, so only previously uncut eligible edges of the witness are search branches. Empty witness branches rule out every additional approved cut set.

The search prioritizes total cost, number of cuts, and sorted cut names. Every proper subset of a candidate has a strictly smaller priority, since costs are nonnegative and the count increases when a zero-cost cut is added. Every feasible extension has a chain of witness-following subsets leading to it. The first feasible state is consequently optimal within budget even if other states remain queued. Completing the search with no feasible state rules out all plans within budget. The state limit can end search early. The number of cut sets can grow exponentially if the budget may grow.

## Travel reserve and continuous calibration

Suppose the actual orientation map is continuous and its circular distance from the nominal map f is everywhere at most epsilon, with epsilon strictly less than half a turn. There is a unique signed correction in [−epsilon, epsilon], varying continuously with the goal, obtained by taking the unique real representative in the arc of length less than one centered at zero. Adding that correction to each certified branch yields lifts of the actual orientation map. Thus a reserve of at least epsilon proves that continuously recalibrated rules still exist in the raw travel interval. In an overlap both branches get the same correction. Starting each new route at the known home and taking the line segment again keeps all commands in the interval. The correction preserves winding on an uncut loop, since it has one value at the goal where the loop starts and finishes. Feedback accuracy is external to this model.
