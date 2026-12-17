# Exact rational optimization and analytically complete exposed points

**Theorem.** Fix a suitable number of subspaces, one valid integer linear rank inequality and one rational projection of its equality face on the normalized closed rank cone. The resulting planar convex body K works uniformly over every nonempty collection of fields.

* For each nonzero rational linear objective the entire maximizing face of K is computable exactly as a rational point or a segment with rational endpoints.
* Given a rational open interval I, each of three tests is lightface Σ¹₁-complete under computable many-one reductions. Is there an exposed point with irrational first coordinate in I? With transcendental first coordinate in I? Are there uncountably many extreme points with first coordinate in I?
* Some rational interval contains continuum many transcendental first coordinates of exposed points but no hyperarithmetical irrational one.

All statements concern the projection. They require neither unique lifts nor an algorithm for arbitrary objectives in rank coordinates.

## One tree for all instances

Take uniformly decidable trees T_e on natural numbers with a Σ¹₁-complete set of indices having infinite paths. For clarity, enumerate primitive recursive tests on strings and require every nonempty prefix to pass. To reduce any analytic predicate, write it as existence of a function satisfying an arithmetic formula. Skolemize existential number quantifiers by functions of preceding universal numbers and combine the functions into one. At prefix length n simulate the first n universal tests for n steps, ignoring attempts to query beyond the prefix. Reject on a detected false answer. Bounded simulation gives primitive recursive tests, and every failure is eventually detected. This construction retains the original function on a computable subsequence. Thus a tree with paths but no hyperarithmetical path occurs as well, by applying it to the path predicate of a Kleene tree. See G. E. Sacks, *Higher Recursion Theory*, for the Kleene tree theorem.

Join the trees under one root by prefixing each node of T_e with e. Encode streams by decimal digits at places n! for n starting at 2, all other places zero. Begin at the root with counter j = 0.

* Digit 0 increments j.
* Digit 1 or 2 appends j to the current node if the result belongs to the joined tree, resetting j to zero. The choice records a free bit.
* Digit 3 terminates the code and forces all later digits to be zero.

Let C be the compact set of legal values. Violations are finite and the coding is continuous. Every live prefix has rational minimum and maximum extensions, respectively all zeros and a 3 followed by zeros. Terminated prefixes are singletons. Cylinder order is lexicographic since the entire tail after position m contributes at most 10^(-m)/3.

Prescribe e zeros and then 1 at the available places. If m is the last prescribed position, put u = 10^(-m). The interval I_e = (u/2, 3u/2) selects exactly this cylinder. Earlier nonzero digits give at least 10u, a larger digit at m gives at least 2u, and an all-zero prefix gives at most u/3.

Streams with finitely many nonzero digits are rational. The others are irrational by unbounded zero gaps and failure of eventual zero. Truncation at n! gives denominator at most 10^(n!) and positive error at most 4 times 10^(-(n+1)!), proving transcendence by Liouville's theorem. Such streams decode infinite branches. Conversely each branch after e yields continuum many values in I_e by free bit choices. Decoding is computable from any irrational value since decimal comparisons avoid terminating boundaries. This gives the assertion for the Kleene instance.

## Geometry and optimization

Put p(t) = (t,t²) and K = conv p(C). This is compact by Carathéodory's theorem and has interior since C contains three distinct values. All extreme points belong to p(C) by the finite convex combination description. Conversely (x,y) ↦ 2tx − y uniquely exposes p(t) for t in C by completing the square. Hence each test on I_e says exactly that T_e has a path.

For arbitrary rational open intervals the first two tests have an existential stream witness with arithmetic checks. Uncountability is equivalent to a binary system of nested legal cylinders starting inside the interval with incomparable children of increasing prefix lengths. Indeed countably many cylinders cover the part inside the interval. Any cylinder containing uncountably many values has two incomparable such descendants, since otherwise a single chain would contain all but countably many values and intersect in at most one. The converse follows from distinct values on distinct branches. The system is a single real witness with arithmetic checks, proving the remaining upper bound.

To maximize ax + by maximize at + bt² on C. For b ≥ 0 compare global endpoints by convexity. For b < 0 seek the nearest values to the rational vertex −a/(2b). Outside the global range use the nearer endpoint. Inside, descend through the ordered child intervals bounded by their computable rational extrema. Stop at equality with an endpoint or in a gap, where only the two facing endpoints compete. Endless descent would make the rational vertex a legal value by shrinking diameters. Every rational legal stream eventually has a zero tail and reaches a cylinder minimum, a contradiction. Compare the candidates exactly and take the convex hull of the winners.

## Ranks and equations

Enumerate rational open boxes whose closures lie strictly beyond some rational support line of K using the optimizer. Strict separation and rational approximation ensure coverage of the complement. Apply Theorem 1.2 of [Universality and strict positivity in linear rank cones](https://hexagonmath.org/pdf/2612.03089v1) with m = 2 to this one enumeration. In its notation the form y − 2ax + a²τ + bδ, after clearing denominators, exposes a face projecting under z to K. The cone is the closed conic hull of dimension vectors of sums of subspaces, normalized on the base by total dimension one. Only the interval varies. Equivalently one can ask on the fixed face for a vector with z₂ = z₁² and irrational z₁ in I. Equality for the convex square forces all contributing parameters to coincide.

For an application take polynomial systems over entire functions of two complex variables with the coordinates and exp(2πi z_j) named as in D. Ganz, [Polynomial equations at the top of the analytical hierarchy](https://hexagonmath.org/pdf/2612.00734v1). Code unknowns by Taylor coefficients using fast rational Cauchy names. Entire convergence is arithmetic by boundedness of partial sums of absolute coefficients weighted by R to the total degree for every positive integer R. Coefficient equality for each equation is arithmetic by finite convolution and computability of the named coefficients. The prefix construction computes an interval where **each irrational contact computes a solution**, and each solution with coefficient names yields continuum many contacts by choosing auxiliary witnesses and free bits. The geometric completeness argument itself requires no undecidability assertion about equations.

Written proof using the cited rank representation theorem. Priority and formal verification are unclaimed.
