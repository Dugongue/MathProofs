# Choosing a geodesic ray on one smooth quartic is closed choice on Baire space

**Theorem.** Fix the smooth Fano quartic and the plane conic of *One smooth quartic with analytically complete geodesic rays over both the reals and the rationals*. Given a real point on the conic with a geodesic ray of real lines starting there, output any such ray. This problem is strongly Weihrauch equivalent to closed choice on Baire space. The same holds when the input may be any real point of this quartic, and when one asks for an infinite simple chain instead. No Borel selection exists even on the conic with the relative Borel structure on the promised domain.

The upper bound holds for every fixed projective variety given by rational equations. The lower bound concerns one smooth hypersurface of degree four and one real input parameter.

## Conventions

Closed choice on Baire space takes an enumeration of basic open cylinders covering exactly the complement of a nonempty closed subset of $\mathbb N^\mathbb N$, and returns any element of that subset. A strong Weihrauch reduction computes an instance of the target problem from the input, then converts any answer to a solution using just the answer. Both computations act on names. See [Brattka, de Brecht and Pauly on closed choice](https://arxiv.org/abs/1002.2800).

Use fast Cauchy names of the entries of an orthogonal projection matrix to represent a real projective point or a projective line. These are respectively rank-one and rank-two symmetric idempotents. Ranks here are traces. Use sequences of the point and line names for the output. A ray requires distance $j-i$ between vertices of indices $i<j$. For a simple chain require distinct vertices and distinct consecutive lines. Each joining line contains its two indicated endpoints and lies on the variety.

## Upper bound

All local incidence tests are polynomial. In particular a homogeneous polynomial $f$ vanishes along the line represented by $L$ just when all coefficients of $f(Lz)$ vanish. For a given $k$, distance at most $k$ is expressed by equality or a finite disjunction of formulas for the existence of at most $k$ lines with junctions. Real quantifier elimination gives an effective semialgebraic test. Thus a sequence is valid precisely when it passes a computable list of finite semialgebraic tests and begins at the given point. To test the metric condition we already have the proposed consecutive lines, so it suffices to rule out all shorter chains between each pair.

Encode possible output names together with auxiliary integers as elements of Baire space. For each test use disjunctive normal form, recording a chosen disjunct and replacing each strict inequality $h>0$ in it by $h\ge 2^{-n}$ with a recorded natural $n$. Equalities and weak inequalities require no margin. Name each coordinate by rational approximants with successive differences at most $2^{-j-1}$ at step $j$, which give an effective tail bound.

The valid augmented names form a closed set with an effectively enumerable open complement relative to the supplied input. A failed Cauchy bound, bad disjunct code, strict violation of a weak inequality or nonzero difference in an equality is detected by a finite prefix, using interval estimates on polynomials. This includes comparison with the given initial point. Dovetail the finite tests over prefixes. Every solution admits such a name, so the promise ensures nonemptiness. Closed choice supplies a name from which simply dropping the extra integers gives the required output.

## Lower bound

Given an enumeration of forbidden cylinders, with blanks allowed, form a tree $T$ by retaining a string $\sigma$ if none of the first $|\sigma|$ entries forbids a prefix of $\sigma$. It is prefix closed and its branches are exactly the allowed sequences. Its membership bits $b_j$ in the fixed string enumeration are computable from the input. Form
$$
 w=\sum_{j\ge0}2b_j3^{-j-1},\qquad u=(1+w)/2.
$$
This map to the marked point $p(u)$ is computable by the geometric tail bound and the rational parametrization of the conic.

Recall why the decoding is uniform. In the quartic construction any simple chain from this mark passes through a state every four lines. Each such state in the affine chart is a stereographic encoding of a bounded vector of registers with a control coordinate in a fixed finite set. Division by the nonzero chart coordinate, followed by inverse stereographic projection, is computable on these states. For example, if $P$ is the point projector and the chart coordinate is $s$, the affine coordinates are the entries $P_{js}/P_{ss}$. The separated control tags are then computably readable. Every successful choice is validated by doubling a saved dyadic number until one is reached. The separate counting phase records the chosen integer by that many doublings. Every infinite simple chain completes infinitely many such phases, and the prefix tests use precisely the input tree encoded in $w$.

Read each completed count in turn from the control tags. This yields a branch of $T$ from the output alone. A branch always provides a geodesic ray by the construction, so the promised instances map to promised instances. The same decoding works for simple chains and uses only the fixed conic inputs even when the geometric problem accepts arbitrary starting points.

## Absence of Borel selection

The viable subset of the conic is complete analytic, hence non-Borel. The set of valid pairs of starting points and outputs is Borel by the countable semialgebraic tests above. A relatively Borel selector on the viable subset would extend to a Borel function on the entire conic into the ambient sequence space. Indeed, for each bounded real output coordinate approximate the function on its domain by dyadic step functions, extending each finite Borel partition to the whole conic by choosing Borel representatives and disjointifying. Use the limit where it exists and zero elsewhere. The preimage of the valid-pair relation under the resulting graph map would then be Borel and equal to the viable subset, a contradiction.

*Status.* Written proof using the stated quartic construction.

